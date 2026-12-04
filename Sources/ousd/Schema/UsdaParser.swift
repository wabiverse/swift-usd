/* ----------------------------------------------------------------
 * :: :  O  P  E  N  U  S  D  :                                  ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org.
 *
 *                   Copyright (C) 2016 Pixar. All Rights Reserved.
 *                              Copyright (C) 2024 Wabi Foundation.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

import Foundation

/// a value as it is written in a usda file.
indirect enum UsdaValue
{
  case string(String)
  case number(String)
  case asset(String)
  case path(String)
  case word(String)
  case list([UsdaValue])
  case tuple([UsdaValue])
  case dictionary([String: UsdaValue])

  var text: String?
  {
    switch self
    {
      case let .string(value), let .number(value), let .asset(value), let .path(value), let .word(value): value
      default: nil
    }
  }

  var texts: [String]
  {
    switch self
    {
      case let .list(values): values.compactMap(\.text)
      default: text.map { [$0] } ?? []
    }
  }

  subscript(key: String) -> UsdaValue?
  {
    guard case let .dictionary(values) = self else { return nil }

    return values[key]
  }
}

struct UsdaProperty
{
  var type: String
  var name: String
  var isUniform: Bool
  var value: UsdaValue?
  var metadata: [String: UsdaValue]
}

struct UsdaPrim
{
  var type: String?
  var name: String
  var metadata: [String: UsdaValue]
  var properties: [UsdaProperty]
}

enum UsdaError: LocalizedError
{
  case unexpected(String, line: Int)

  var errorDescription: String?
  {
    switch self
    {
      case let .unexpected(text, line): "unexpected '\(text)' on line \(line)"
    }
  }
}

/// reads the part of the usda format that schema files are written in.
struct UsdaParser
{
  private enum Token: Equatable
  {
    case word(String)
    case string(String)
    case asset(String)
    case path(String)
    case symbol(Character)
    case end
  }

  private var tokens: [(token: Token, line: Int)] = []
  private var index = 0

  static func parse(_ text: String) throws -> [UsdaPrim]
  {
    var parser = UsdaParser()
    parser.tokenize(Array(text))

    if parser.peek == .symbol("(") { _ = try parser.metadata() }

    var prims: [UsdaPrim] = []

    while parser.peek != .end
    {
      try prims.append(parser.prim())
    }

    return prims
  }

  /* ----- tokens. ----- */

  private mutating func tokenize(_ text: [Character])
  {
    var i = 0
    var line = 1

    func matches(_ other: [Character]) -> Bool
    {
      i + other.count <= text.count && Array(text[i ..< i + other.count]) == other
    }

    while i < text.count
    {
      let c = text[i]
      let start = line

      if c.isNewline
      {
        line += 1
        i += 1
      }
      else if c.isWhitespace || c == "," || c == ";"
      {
        i += 1
      }
      else if c == "#"
      {
        while i < text.count, !text[i].isNewline { i += 1 }
      }
      else if c == "\"" || c == "'"
      {
        let quote = matches([c, c, c]) ? [c, c, c] : [c]
        var value = ""
        i += quote.count

        while i < text.count, !matches(quote)
        {
          if text[i] == "\\", i + 1 < text.count
          {
            i += 1
            value.append(text[i] == "n" ? "\n" : text[i] == "t" ? "\t" : text[i])
          }
          else
          {
            value.append(text[i])
          }

          if text[i].isNewline { line += 1 }
          i += 1
        }

        i += quote.count
        tokens.append((.string(value), start))
      }
      else if c == "@" || c == "<"
      {
        let close: Character = c == "@" ? "@" : ">"
        var value = ""
        i += 1

        while i < text.count, text[i] != close
        {
          value.append(text[i])
          i += 1
        }

        i += 1
        tokens.append((c == "@" ? .asset(value) : .path(value), start))
      }
      else if "()[]{}=".contains(c)
      {
        tokens.append((.symbol(c), start))
        i += 1
      }
      else
      {
        var value = ""

        while i < text.count, !text[i].isWhitespace, !"()[]{}=,;\"'#@<".contains(text[i])
        {
          value.append(text[i])
          i += 1
        }

        // the brackets of an array type belong to its name
        if matches(["[", "]"]), !value.isEmpty
        {
          value += "[]"
          i += 2
        }

        if value.isEmpty { i += 1 }
        else { tokens.append((.word(value), start)) }
      }
    }
  }

  private var peek: Token
  {
    index < tokens.count ? tokens[index].token : .end
  }

  private mutating func next() -> Token
  {
    let token = peek
    index += 1

    return token
  }

  private func error(_ token: Token) -> UsdaError
  {
    .unexpected("\(token)", line: tokens[max(0, min(index, tokens.count) - 1)].line)
  }

  private mutating func expect(_ symbol: Character) throws
  {
    let token = next()

    if token != .symbol(symbol) { throw error(token) }
  }

  private mutating func word() throws -> String
  {
    let token = next()

    switch token
    {
      case let .word(value), let .string(value): return value
      default: throw error(token)
    }
  }

  /* ----- grammar. ----- */

  private mutating func prim() throws -> UsdaPrim
  {
    _ = try word()

    var type: String?

    if case let .word(value) = peek
    {
      type = value
      index += 1
    }

    var prim = try UsdaPrim(type: type, name: word(), metadata: [:], properties: [])

    if peek == .symbol("(") { prim.metadata = try metadata() }

    try expect("{")

    while peek != .symbol("}")
    {
      try prim.properties.append(property())
    }

    try expect("}")

    return prim
  }

  private mutating func property() throws -> UsdaProperty
  {
    var type = try word()
    var isUniform = false

    while ["custom", "uniform", "varying", "prepend", "append", "add", "delete", "config"].contains(type)
    {
      if type == "uniform" { isUniform = true }
      type = try word()
    }

    var property = try UsdaProperty(type: type, name: word(), isUniform: isUniform, value: nil, metadata: [:])

    if peek == .symbol("=")
    {
      index += 1
      property.value = try value()
    }

    if peek == .symbol("(") { property.metadata = try metadata() }

    return property
  }

  private mutating func metadata() throws -> [String: UsdaValue]
  {
    try expect("(")

    let values = try entries(until: ")", typed: false)
    try expect(")")

    return values
  }

  /// entries of a dictionary are written with their type in front, metadata is not.
  private mutating func entries(until close: Character, typed: Bool) throws -> [String: UsdaValue]
  {
    var values: [String: UsdaValue] = [:]

    while peek != .symbol(close)
    {
      // a string on its own is the documentation
      if case let .string(text) = peek, !typed
      {
        index += 1
        values["doc"] = .string(text)
        continue
      }

      var key = try word()

      if typed || ["prepend", "append", "add", "delete", "reorder"].contains(key) { key = try word() }

      try expect("=")
      values[key] = try value()
    }

    return values
  }

  private mutating func value() throws -> UsdaValue
  {
    let token = next()

    switch token
    {
      case let .string(text): return .string(text)
      case let .asset(text): return .asset(text)
      case let .path(text): return .path(text)
      case let .word(text): return Double(text) != nil ? .number(text) : .word(text)
      case .symbol("["): return try .list(values(until: "]"))
      case .symbol("("): return try .tuple(values(until: ")"))
      case .symbol("{"):
        let entries = try entries(until: "}", typed: true)
        try expect("}")
        return .dictionary(entries)
      default: throw error(token)
    }
  }

  private mutating func values(until close: Character) throws -> [UsdaValue]
  {
    var values: [UsdaValue] = []

    while peek != .symbol(close)
    {
      try values.append(value())
    }

    try expect(close)

    return values
  }
}

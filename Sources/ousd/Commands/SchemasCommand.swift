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

import ArgumentParser
import Foundation

/// Writes the swift side of every openusd schema from the schema files themselves.
struct SchemasCommand: AsyncCommand
{
  static let configuration = CommandConfiguration(
    commandName: "schemas",
    abstract: "Generate the Swift API of every OpenUSD schema."
  )

  @Option(
    name: [.customShort("d"), .customLong("directory")],
    help: "The directory of the swift-usd package.",
    transform: URL.init(fileURLWithPath:)
  )
  var packageDirectory = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)

  @Option(
    name: .customLong("packages"),
    help: "The directory the usd_* packages are in, by default the ones swift-usd has resolved.",
    transform: URL.init(fileURLWithPath:)
  )
  var packages: URL?

  func wrappedRun() async throws
  {
    let resolved = packageDirectory.appendingPathComponent(".build/checkouts")

    try Self.generate(packages: packages ?? resolved,
                      output: packageDirectory.appendingPathComponent("Sources/OpenUSDKit/Generated"),
                      tests: packageDirectory.appendingPathComponent("Tests/OpenUSDKitTests"))
  }

  static func generate(packages: URL, output: URL, tests: URL) throws
  {
    let model = try SchemaModel(packages: packages)

    guard !model.classes.isEmpty
    else
    {
      throw ValidationError("there are no schemas in \(packages.path)")
    }

    var writer = SchemaWriter(model: model)

    func write(_ text: String, _ name: String) throws
    {
      try text.write(to: output.appendingPathComponent(name), atomically: true, encoding: .utf8)
    }

    for library in model.libraries
    {
      try write(writer.schemas(of: library), "\(library)+Schemas.swift")

      if let tokens = writer.tokens(of: library)
      {
        try write(tokens, "\(library)+Tokens.swift")
      }
    }

    try write(writer.namespaces(), "Namespaces.swift")
    try write(SchemaWriter.values(), "Values.swift")

    try writer.tests().write(to: tests.appendingPathComponent("SchemaTests.swift"), atomically: true, encoding: .utf8)

    for reason in writer.skipped
    {
      log.warning("\(reason)")
    }

    log.info("wrote \(model.classes.count) schemas from \(model.libraries.count) libraries")
  }
}

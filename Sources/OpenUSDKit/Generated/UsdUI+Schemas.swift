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

// generated from the openusd schemas by `swift run ousd schemas`, edits here are lost

#if canImport(UsdUI)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdUI
  import Vt
#else
  import OpenUSD
#endif

/* ----- NodeGraphNodeAPI. ----- */

public typealias UsdUINodeGraphNodeAPI = Pixar.UsdUINodeGraphNodeAPI

public extension UsdUI
{
  /// This api helps storing information about nodes in node graphs.
  typealias NodeGraphNodeAPI = UsdUINodeGraphNodeAPI
}

public extension UsdUI.NodeGraphNodeAPI
{
  /// The values the schema allows for `ui:nodegraph:node:expansionState`.
  struct ExpansionState: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let open = Self("open")
    public static let closed = Self("closed")
    public static let minimized = Self("minimized")

    public static let allCases: [Self] = [.open, .closed, .minimized]
  }
}

private enum UsdUINodeGraphNodeAPIKeys
{
  static let ui_nodegraph_node_pos = Usd.UniformProperty<Gf.Vec2f?>("ui:nodegraph:node:pos", .float2, nil)
  static let ui_nodegraph_node_stackingOrder = Usd.UniformProperty<Int32?>("ui:nodegraph:node:stackingOrder", .int, nil)
  static let ui_nodegraph_node_displayColor = Usd.UniformProperty<Gf.Vec3f?>("ui:nodegraph:node:displayColor", .color3f, nil)
  static let ui_nodegraph_node_icon = Usd.UniformProperty<Sdf.AssetPath?>("ui:nodegraph:node:icon", .asset, nil)
  static let ui_nodegraph_node_expansionState = Usd.UniformProperty<UsdUI.NodeGraphNodeAPI.ExpansionState?>("ui:nodegraph:node:expansionState", .token, nil)
  static let ui_nodegraph_node_size = Usd.UniformProperty<Gf.Vec2f?>("ui:nodegraph:node:size", .float2, nil)
  static let ui_nodegraph_node_docURI = Usd.UniformProperty<String?>("ui:nodegraph:node:docURI", .string, nil)
}

extension UsdUI.NodeGraphNodeAPI: Usd.SingleApplySchema, Usd.Namespaces.HasUiNodegraphNode
{
  public static let schemaType = Tf.Token("NodeGraphNodeAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdUI.NodeGraphNodeAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Ui.Nodegraph.Node.Keys where Holder == UsdUI.NodeGraphNodeAPI
{
  /// Declared relative position to the parent in a node graph. X is the horizontal position. Y is the
  /// vertical position. Higher numbers correspond to lower positions (coordinates are Qt style, not
  /// cartesian).
  var pos: Usd.UniformProperty<Gf.Vec2f?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_pos
  }

  /// This optional value is a useful hint when an application cares about the visibility of a node
  /// and whether each node overlaps another.
  var stackingOrder: Usd.UniformProperty<Int32?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_stackingOrder
  }

  /// This hint defines what tint the node should have in the node graph.
  var displayColor: Usd.UniformProperty<Gf.Vec3f?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_displayColor
  }

  /// This points to an image that should be displayed on the node. It is intended to be useful for
  /// summary visual classification of nodes, rather than a thumbnail preview of the computed result
  /// of the node in some computational system.
  var icon: Usd.UniformProperty<Sdf.AssetPath?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_icon
  }

  /// The current expansionState of the node in the ui. 'open' = fully expanded 'closed' = fully
  /// collapsed 'minimized' = should take the least space possible
  var expansionState: Usd.UniformProperty<UsdUI.NodeGraphNodeAPI.ExpansionState?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_expansionState
  }

  /// Optional size hint for a node in a node graph. X is the width. Y is the height.
  var size: Usd.UniformProperty<Gf.Vec2f?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_size
  }

  /// A URI pointing to additional detailed documentation for this node or node type.
  var docURI: Usd.UniformProperty<String?>
  {
    UsdUINodeGraphNodeAPIKeys.ui_nodegraph_node_docURI
  }
}

/* ----- SceneGraphPrimAPI. ----- */

public typealias UsdUISceneGraphPrimAPI = Pixar.UsdUISceneGraphPrimAPI

public extension UsdUI
{
  /// Utility schema for display properties of a prim
  typealias SceneGraphPrimAPI = UsdUISceneGraphPrimAPI
}

private enum UsdUISceneGraphPrimAPIKeys
{
  static let ui_displayName = Usd.UniformProperty<Tf.Token?>("ui:displayName", .token, nil)
  static let ui_displayGroup = Usd.UniformProperty<Tf.Token?>("ui:displayGroup", .token, nil)
}

extension UsdUI.SceneGraphPrimAPI: Usd.SingleApplySchema, Usd.Namespaces.HasUi
{
  public static let schemaType = Tf.Token("SceneGraphPrimAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdUI.SceneGraphPrimAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Ui.Keys where Holder == UsdUI.SceneGraphPrimAPI
{
  /// When publishing a nodegraph or a material, it can be useful to provide an optional display name,
  /// for readability.
  var displayName: Usd.UniformProperty<Tf.Token?>
  {
    UsdUISceneGraphPrimAPIKeys.ui_displayName
  }

  /// When publishing a nodegraph or a material, it can be useful to provide an optional display
  /// group, for organizational purposes and readability. This is because often the usd shading
  /// hierarchy is rather flat while we want to display it in organized groups.
  var displayGroup: Usd.UniformProperty<Tf.Token?>
  {
    UsdUISceneGraphPrimAPIKeys.ui_displayGroup
  }
}

/* ----- Backdrop. ----- */

public typealias UsdUIBackdrop = Pixar.UsdUIBackdrop

public extension UsdUI
{
  /// Provides a 'group-box' for the purpose of node graph organization.
  typealias Backdrop = UsdUIBackdrop
}

private enum UsdUIBackdropKeys
{
  static let ui_description = Usd.UniformProperty<Tf.Token?>("ui:description", .token, nil)
}

extension UsdUI.Backdrop: Usd.ConcreteSchema, Usd.Namespaces.HasUi
{
  public static let schemaType = Tf.Token("Backdrop")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Ui.Keys where Holder == UsdUI.Backdrop
{
  /// The text label that is displayed on the backdrop in the node graph. This help-description
  /// explains what the nodes in a backdrop do.
  var description: Usd.UniformProperty<Tf.Token?>
  {
    UsdUIBackdropKeys.ui_description
  }
}

/* ----- AccessibilityAPI. ----- */

public typealias UsdUIAccessibilityAPI = Pixar.UsdUIAccessibilityAPI

public extension UsdUI
{
  /// This API describes Accessibility information on a Prim that may be surfaced to a given runtime's
  /// accessibility frameworks. This information may be used by assistive tooling such as voice
  /// controls or screen readers. Accessibility information is provided as a standard triplet of
  /// label, description and priority.
  typealias AccessibilityAPI = UsdUIAccessibilityAPI
}

public extension UsdUI.AccessibilityAPI
{
  /// The values the schema allows for `accessibility:__INSTANCE_NAME__:priority`.
  struct Priority: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let low = Self("low")
    public static let standard = Self("standard")
    public static let high = Self("high")

    public static let allCases: [Self] = [.low, .standard, .high]
  }
}

private enum UsdUIAccessibilityAPIKeys
{
  static let label = Usd.Property<String?>("accessibility:__INSTANCE_NAME__:label", .string, nil)
  static let description = Usd.Property<String?>("accessibility:__INSTANCE_NAME__:description", .string, nil)
  static let priority = Usd.Property<UsdUI.AccessibilityAPI.Priority>("accessibility:__INSTANCE_NAME__:priority", .token, .standard)
}

extension UsdUI.AccessibilityAPI: Usd.MultipleApplySchema
{
  public static let schemaType = Tf.Token("AccessibilityAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdUI.AccessibilityAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == UsdUI.AccessibilityAPI
{
  /// A short label to concisely describe the prim. It is not recommended to time vary the label
  /// unless the concise description changes substantially.
  var label: Usd.Property<String?>
  {
    UsdUIAccessibilityAPIKeys.label
  }

  /// An extended description of the prim to provide more details. If a label attribute is not
  /// authored in a given instance name, the description attribute should not be used in it its place.
  /// A description is an optional attribute, and some accessibility systems may only use the label.
  var description: Usd.Property<String?>
  {
    UsdUIAccessibilityAPIKeys.description
  }

  /// A hint to the accessibility runtime of how to prioritize this instance's label and description,
  /// relative to others.
  var priority: Usd.Property<UsdUI.AccessibilityAPI.Priority>
  {
    UsdUIAccessibilityAPIKeys.priority
  }
}

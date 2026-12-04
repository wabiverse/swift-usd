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

public extension Usd
{
  /// Which properties a schema has, by namespace.
  enum Namespaces
  {
    /// A schema with properties in `alpha`.
    public protocol HasAlpha: Usd.PropertyHolder
    {}

    /// A schema with properties in `collection`.
    public protocol HasCollection: Usd.PropertyHolder
    {}

    /// A schema with properties in `colorSpace`.
    public protocol HasColorSpace: Usd.PropertyHolder
    {}

    /// A schema with properties in `config`.
    public protocol HasConfig: Usd.PropertyHolder
    {}

    /// A schema with properties in `config:mtlx`.
    public protocol HasConfigMtlx: Usd.Namespaces.HasConfig
    {}

    /// A schema with properties in `depth`.
    public protocol HasDepth: Usd.PropertyHolder
    {}

    /// A schema with properties in `exposure`.
    public protocol HasExposure: Usd.PropertyHolder
    {}

    /// A schema with properties in `hydra`.
    public protocol HasHydra: Usd.PropertyHolder
    {}

    /// A schema with properties in `info`.
    public protocol HasInfo: Usd.PropertyHolder
    {}

    /// A schema with properties in `inputs`.
    public protocol HasInputs: Usd.PropertyHolder
    {}

    /// A schema with properties in `inputs:shadow`.
    public protocol HasInputsShadow: Usd.Namespaces.HasInputs
    {}

    /// A schema with properties in `inputs:shaping`.
    public protocol HasInputsShaping: Usd.Namespaces.HasInputs
    {}

    /// A schema with properties in `inputs:shaping:cone`.
    public protocol HasInputsShapingCone: Usd.Namespaces.HasInputsShaping
    {}

    /// A schema with properties in `inputs:shaping:ies`.
    public protocol HasInputsShapingIes: Usd.Namespaces.HasInputsShaping
    {}

    /// A schema with properties in `inputs:texture`.
    public protocol HasInputsTexture: Usd.Namespaces.HasInputs
    {}

    /// A schema with properties in `light`.
    public protocol HasLight: Usd.PropertyHolder
    {}

    /// A schema with properties in `lightFilter`.
    public protocol HasLightFilter: Usd.PropertyHolder
    {}

    /// A schema with properties in `lightList`.
    public protocol HasLightList: Usd.PropertyHolder
    {}

    /// A schema with properties in `lod`.
    public protocol HasLod: Usd.PropertyHolder
    {}

    /// A schema with properties in `lod:default`.
    public protocol HasLodDefault: Usd.Namespaces.HasLod
    {}

    /// A schema with properties in `lod:override`.
    public protocol HasLodOverride: Usd.Namespaces.HasLod
    {}

    /// A schema with properties in `luma`.
    public protocol HasLuma: Usd.PropertyHolder
    {}

    /// A schema with properties in `model`.
    public protocol HasModel: Usd.PropertyHolder
    {}

    /// A schema with properties in `motion`.
    public protocol HasMotion: Usd.PropertyHolder
    {}

    /// A schema with properties in `outputs`.
    public protocol HasOutputs: Usd.PropertyHolder
    {}

    /// A schema with properties in `outputs:ri`.
    public protocol HasOutputsRi: Usd.Namespaces.HasOutputs
    {}

    /// A schema with properties in `physics`.
    public protocol HasPhysics: Usd.PropertyHolder
    {}

    /// A schema with properties in `primvars`.
    public protocol HasPrimvars: Usd.PropertyHolder
    {}

    /// A schema with properties in `primvars:hdGp`.
    public protocol HasPrimvarsHdGp: Usd.Namespaces.HasPrimvars
    {}

    /// A schema with properties in `primvars:skel`.
    public protocol HasPrimvarsSkel: Usd.Namespaces.HasPrimvars
    {}

    /// A schema with properties in `radiance`.
    public protocol HasRadiance: Usd.PropertyHolder
    {}

    /// A schema with properties in `rotateXYZ`.
    public protocol HasRotateXYZ: Usd.PropertyHolder
    {}

    /// A schema with properties in `scale`.
    public protocol HasScale: Usd.PropertyHolder
    {}

    /// A schema with properties in `shutter`.
    public protocol HasShutter: Usd.PropertyHolder
    {}

    /// A schema with properties in `skel`.
    public protocol HasSkel: Usd.PropertyHolder
    {}

    /// A schema with properties in `translate`.
    public protocol HasTranslate: Usd.PropertyHolder
    {}

    /// A schema with properties in `trimCurve`.
    public protocol HasTrimCurve: Usd.PropertyHolder
    {}

    /// A schema with properties in `ui`.
    public protocol HasUi: Usd.PropertyHolder
    {}

    /// A schema with properties in `ui:nodegraph`.
    public protocol HasUiNodegraph: Usd.Namespaces.HasUi
    {}

    /// A schema with properties in `ui:nodegraph:node`.
    public protocol HasUiNodegraphNode: Usd.Namespaces.HasUiNodegraph
    {}
  }
}

public extension Usd.Properties
{
  /// The properties in `alpha`.
  struct Alpha: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasAlpha
{
  var alpha: Alpha
  {
    Alpha()
  }
}

public extension Usd.Properties
{
  /// The properties in `collection`.
  struct Collection: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasCollection
{
  var collection: Collection
  {
    Collection()
  }
}

public extension Usd.Properties
{
  /// The properties in `colorSpace`.
  struct ColorSpace: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasColorSpace
{
  var colorSpace: ColorSpace
  {
    ColorSpace()
  }
}

public extension Usd.Properties
{
  /// The properties in `config`.
  struct Config: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasConfig
{
  var config: Config
  {
    Config()
  }
}

public extension Usd.Properties.Config
{
  /// The properties in `config:mtlx`.
  struct Mtlx: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Config where Holder: Usd.Namespaces.HasConfigMtlx
{
  var mtlx: Mtlx
  {
    Mtlx()
  }
}

public extension Usd.Properties
{
  /// The properties in `depth`.
  struct Depth: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasDepth
{
  var depth: Depth
  {
    Depth()
  }
}

public extension Usd.Properties
{
  /// The properties in `exposure`.
  struct Exposure: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasExposure
{
  var exposure: Exposure
  {
    Exposure()
  }
}

public extension Usd.Properties
{
  /// The properties in `hydra`.
  struct Hydra: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasHydra
{
  var hydra: Hydra
  {
    Hydra()
  }
}

public extension Usd.Properties
{
  /// The properties in `info`.
  struct Info: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasInfo
{
  var info: Info
  {
    Info()
  }
}

public extension Usd.Properties
{
  /// The properties in `inputs`.
  struct Inputs: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasInputs
{
  var inputs: Inputs
  {
    Inputs()
  }
}

public extension Usd.Properties.Inputs
{
  /// The properties in `inputs:shadow`.
  struct Shadow: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Inputs where Holder: Usd.Namespaces.HasInputsShadow
{
  var shadow: Shadow
  {
    Shadow()
  }
}

public extension Usd.Properties.Inputs
{
  /// The properties in `inputs:shaping`.
  struct Shaping: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Inputs where Holder: Usd.Namespaces.HasInputsShaping
{
  var shaping: Shaping
  {
    Shaping()
  }
}

public extension Usd.Properties.Inputs.Shaping
{
  /// The properties in `inputs:shaping:cone`.
  struct Cone: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Inputs.Shaping where Holder: Usd.Namespaces.HasInputsShapingCone
{
  var cone: Cone
  {
    Cone()
  }
}

public extension Usd.Properties.Inputs.Shaping
{
  /// The properties in `inputs:shaping:ies`.
  struct Ies: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Inputs.Shaping where Holder: Usd.Namespaces.HasInputsShapingIes
{
  var ies: Ies
  {
    Ies()
  }
}

public extension Usd.Properties.Inputs
{
  /// The properties in `inputs:texture`.
  struct Texture: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Inputs where Holder: Usd.Namespaces.HasInputsTexture
{
  var texture: Texture
  {
    Texture()
  }
}

public extension Usd.Properties
{
  /// The properties in `light`.
  struct Light: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasLight
{
  var light: Light
  {
    Light()
  }
}

public extension Usd.Properties
{
  /// The properties in `lightFilter`.
  struct LightFilter: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasLightFilter
{
  var lightFilter: LightFilter
  {
    LightFilter()
  }
}

public extension Usd.Properties
{
  /// The properties in `lightList`.
  struct LightList: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasLightList
{
  var lightList: LightList
  {
    LightList()
  }
}

public extension Usd.Properties
{
  /// The properties in `lod`.
  struct Lod: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasLod
{
  var lod: Lod
  {
    Lod()
  }
}

public extension Usd.Properties.Lod
{
  /// The properties in `lod:default`.
  struct Default: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Lod where Holder: Usd.Namespaces.HasLodDefault
{
  var `default`: Default
  {
    Default()
  }
}

public extension Usd.Properties.Lod
{
  /// The properties in `lod:override`.
  struct Override: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Lod where Holder: Usd.Namespaces.HasLodOverride
{
  var override: Override
  {
    Override()
  }
}

public extension Usd.Properties
{
  /// The properties in `luma`.
  struct Luma: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasLuma
{
  var luma: Luma
  {
    Luma()
  }
}

public extension Usd.Properties
{
  /// The properties in `model`.
  struct Model: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasModel
{
  var model: Model
  {
    Model()
  }
}

public extension Usd.Properties
{
  /// The properties in `motion`.
  struct Motion: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasMotion
{
  var motion: Motion
  {
    Motion()
  }
}

public extension Usd.Properties
{
  /// The properties in `outputs`.
  struct Outputs: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasOutputs
{
  var outputs: Outputs
  {
    Outputs()
  }
}

public extension Usd.Properties.Outputs
{
  /// The properties in `outputs:ri`.
  struct Ri: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Outputs where Holder: Usd.Namespaces.HasOutputsRi
{
  var ri: Ri
  {
    Ri()
  }
}

public extension Usd.Properties
{
  /// The properties in `physics`.
  struct Physics: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasPhysics
{
  var physics: Physics
  {
    Physics()
  }
}

public extension Usd.Properties
{
  /// The properties in `primvars`.
  struct Primvars: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasPrimvars
{
  var primvars: Primvars
  {
    Primvars()
  }
}

public extension Usd.Properties.Primvars
{
  /// The properties in `primvars:hdGp`.
  struct HdGp: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Primvars where Holder: Usd.Namespaces.HasPrimvarsHdGp
{
  var hdGp: HdGp
  {
    HdGp()
  }
}

public extension Usd.Properties.Primvars
{
  /// The properties in `primvars:skel`.
  struct Skel: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Primvars where Holder: Usd.Namespaces.HasPrimvarsSkel
{
  var skel: Skel
  {
    Skel()
  }
}

public extension Usd.Properties
{
  /// The properties in `radiance`.
  struct Radiance: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasRadiance
{
  var radiance: Radiance
  {
    Radiance()
  }
}

public extension Usd.Properties
{
  /// The properties in `rotateXYZ`.
  struct RotateXYZ: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasRotateXYZ
{
  var rotateXYZ: RotateXYZ
  {
    RotateXYZ()
  }
}

public extension Usd.Properties
{
  /// The properties in `scale`.
  struct Scale: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasScale
{
  var scale: Scale
  {
    Scale()
  }
}

public extension Usd.Properties
{
  /// The properties in `shutter`.
  struct Shutter: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasShutter
{
  var shutter: Shutter
  {
    Shutter()
  }
}

public extension Usd.Properties
{
  /// The properties in `skel`.
  struct Skel: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasSkel
{
  var skel: Skel
  {
    Skel()
  }
}

public extension Usd.Properties
{
  /// The properties in `translate`.
  struct Translate: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasTranslate
{
  var translate: Translate
  {
    Translate()
  }
}

public extension Usd.Properties
{
  /// The properties in `trimCurve`.
  struct TrimCurve: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasTrimCurve
{
  var trimCurve: TrimCurve
  {
    TrimCurve()
  }
}

public extension Usd.Properties
{
  /// The properties in `ui`.
  struct Ui: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties where Holder: Usd.Namespaces.HasUi
{
  var ui: Ui
  {
    Ui()
  }
}

public extension Usd.Properties.Ui
{
  /// The properties in `ui:nodegraph`.
  struct Nodegraph: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Ui where Holder: Usd.Namespaces.HasUiNodegraph
{
  var nodegraph: Nodegraph
  {
    Nodegraph()
  }
}

public extension Usd.Properties.Ui.Nodegraph
{
  /// The properties in `ui:nodegraph:node`.
  struct Node: Usd.PropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.Properties.Ui.Nodegraph where Holder: Usd.Namespaces.HasUiNodegraphNode
{
  var node: Node
  {
    Node()
  }
}

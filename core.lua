local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local CollectionService = game:GetService("CollectionService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local AssetProps = {
	"SoundId", "AnimationId", "MeshId", "TextureId", "TextureID", "Texture", "Image",
	"ColorMap", "NormalMap", "MetalnessMap", "RoughnessMap",
}

local API_DATA = [==[@Data;Transform;Appearance;Behavior;Rewarded Video;State;Balance;Turn;Movement;AlignOrientation;TargetOrientation;Compliance;AlignmentMode;AlignPosition;Torque;Animation;Image;Playback;animation;Output;Derived Data;Derived World Data;Metering;State Editing;Permissions;Recording;Simulation;Emission;Interactions;Listening;Asset;Regions;BallSocket;Friction;Limits;TwistLimits;Part;Assembly;Collision;Surface Inputs;Surface;Pivot;Shape;Goals;Camera;Attachments;Input;Cylinder;AngularServo;AngularLimits;AngularMotor;Derived;Localization;Mapping;Tpose;Range;Size;Physics Response;Drag Directions;Dragged Amount;Mode Switching;Drag Limits;Mouth;Brows;Eyes;Jaw;Tongue;Settings;Selection;Haptic;Hinge;Servo;Motor;Jump Settings;Control;Game;Accessories;Scale;Body Parts;Clothes;Body Colors;Display;Text;Composite Directions;LineForce;Mode;Line;Plane;Vector;Material;Internal;Parts;Motion;Particles;Flipbook;EmitterShape;Control Points;Team;Reflection;RenderingTest;Thrust;Rod;Rope;Winch;Scrolling;Axes;Slider;Emitter;Routing;Teams;Forcefield;Spring;Sizing;Physics;Results;Individual Corners;Alignment;Universal;VectorForce;Video;Connections;AirProperties;Tuning
Accessory|Accoutrement|AccessoryType,AccessoryType,0,3
AccessoryDescription|Instance|AccessoryType,AccessoryType,0,3;AssetId,int64,0,3;Instance,Instance,0,3;IsLayered,bool,0,3;Order,int,0,3;Position,Vector3,0,3;Puffiness,float,0,2;Rotation,Vector3,0,3;Scale,Vector3,0,3
Accoutrement|Instance|AttachmentPoint,CFrame,1,3
Actor|Model|
AdGui|SurfaceGuiBase|AdShape,AdShape,0,3;EnableVideoAds,bool,0,3;FallbackImage,ContentId,2,3;FallbackImageContent,Content,2,1;Status,AdUnitStatus,3,5
AdPlacement|Instance|ActivationInstance,Instance,4,3;AdFormat,AdFormat,3,3;PlacementId,int64,4,3;RewardId,string,4,5;RewardImageContent,Content,4,5;RewardName,string,4,5;Visible,bool,4,5
AdPortal|Instance|PortalVersion,int64,5,6;Status,AdUnitStatus,3,5
AdvancedDragger|Instance|
AirController|ControllerBase|BalanceMaxTorque,float,6,3;BalanceSpeed,float,6,3;MaintainAngularMomentum,bool,7,3;MaintainLinearMomentum,bool,8,3;MoveMaxForce,float,8,3;TurnMaxTorque,float,7,3;TurnSpeedFactor,float,7,3
AlignOrientation|Constraint|AlignType,AlignType,9,3;CFrame,CFrame,10,3;LookAtPosition,Vector3,10,1;MaxAngularVelocity,float,11,3;MaxTorque,float,11,3;Mode,OrientationAlignmentMode,12,3;PrimaryAxis,Vector3,10,1;PrimaryAxisOnly,bool,9,3;ReactionTorqueEnabled,bool,9,3;Responsiveness,float,11,3;RigidityEnabled,bool,9,3;SecondaryAxis,Vector3,10,1
AlignPosition|Constraint|ApplyAtCenterOfMass,bool,13,3;ForceLimitMode,ForceLimitMode,11,3;ForceRelativeTo,ActuatorRelativeTo,11,3;MaxAxesForce,Vector3,11,3;MaxForce,float,11,3;MaxVelocity,float,11,3;Mode,PositionAlignmentMode,12,3;Position,Vector3,13,3;ReactionForceEnabled,bool,13,3;Responsiveness,float,11,3;RigidityEnabled,bool,13,3
AngularVelocity|Constraint|AngularVelocity,Vector3,14,3;MaxTorque,float,14,3;ReactionTorqueEnabled,bool,14,3;RelativeTo,ActuatorRelativeTo,14,3
Animation|Instance|AnimationContent,Content,0,1;AnimationId,ContentId,0,3
AnimationClip|Instance|GuidBinaryString,BinaryString,0,2;Length,float,0,7;Loop,bool,0,3;Priority,AnimationPriority,0,3
AnimationConstraint|Constraint|AngularDamping,float,11,3;AngularStrength,float,11,3;IsKinematic,bool,0,3;LinearDamping,float,11,3;LinearStrength,float,11,3;MaxForce,float,11,3;MaxTorque,float,11,3;Transform,CFrame,0,3
AnimationController|Instance|
AnimationGraphDefinition|AnimationClip|
AnimationNodeDefinition|Instance|InputPinData,BinaryString,0,2;NodeId,string,0,3;NodeType,AnimationNodeType,15,3
AnimationPlayer|Instance|AnimationContent,Content,16,1;AutoPlay,bool,17,3;CurrentFrame,int,17,1;Enabled,bool,17,3;IsPlaying,bool,17,7;Loop,bool,17,3;ParametersSerialize,BinaryString,0,2;Speed,float,17,3;TimePosition,double,17,1;Track,string,17,3
AnimationRigData|Instance|Generic,BinaryString,18,2;label,BinaryString,18,2;name,BinaryString,18,2,Name;parent,BinaryString,18,2,Parent;postTransform,BinaryString,18,2;preTransform,BinaryString,18,2;transform,BinaryString,18,2
AnimationValueNodeDefinition|Instance|NodeId,string,0,3;NodeType,AnimationValueNodeType,15,3
AnimationValueOutputDefinition|Instance|
Animator|Instance|EvaluationThrottled,bool,3,5;PreferLodEnabled,bool,3,3;RootMotion,CFrame,3,5;RootMotionWeight,float,3,5
Annotation|Instance|
ArcHandles|HandlesBase|Axes,Axes,0,3
Atmosphere|Instance|Color,Color3,5,3;Decay,Color3,5,3;Density,float,2,3;Glare,float,5,3;Haze,float,5,3;Offset,float,2,3
AtmosphereSensor|SensorBase|AirDensity,float,19,7;RelativeWindVelocity,Vector3,19,7
Attachment|Instance|Axis,Vector3,20,1;CFrame,CFrame,1,3;SecondaryAxis,Vector3,20,1;Visible,bool,2,3;WorldAxis,Vector3,21,1;WorldCFrame,CFrame,21,1;WorldSecondaryAxis,Vector3,21,1
AudioAnalyzer|Instance|PeakLevel,float,22,7;RmsLevel,float,22,7;SpectrumEnabled,bool,22,3;WindowSize,AudioWindowSize,5,3
AudioChannelMixer|Instance|Layout,AudioChannelLayout,5,3
AudioChannelSplitter|Instance|Layout,AudioChannelLayout,5,3
AudioChorus|Instance|Bypass,bool,5,3;Depth,float,5,3;Mix,float,5,3;Rate,float,5,3
AudioCompressor|Instance|Attack,float,5,3;Bypass,bool,5,3;Editor,bool,23,1;MakeupGain,float,5,3;Ratio,float,5,3;Release,float,5,3;Threshold,float,5,3
AudioDeviceInput|Instance|AccessType,AccessModifierType,24,3;Active,bool,25,3;IsReady,bool,25,7;Muted,bool,25,3;Player,Player,25,3;Volume,float,5,3
AudioDeviceOutput|Instance|Player,Player,5,3
AudioDistortion|Instance|Bypass,bool,5,3;Level,float,5,3
AudioEcho|Instance|Bypass,bool,5,3;DelayTime,float,5,3;DryLevel,float,5,3;Feedback,float,5,3;RampTime,float,5,3;WetLevel,float,5,3
AudioEmitter|Instance|AcousticSimulationEnabled,bool,26,3;AngleAttenuation,BinaryString,27,3;AudioInteractionGroup,string,28,3;DiffractionEnabled,SimulationMode,26,3;DistanceAttenuation,BinaryString,27,3;DistanceAttenuationBounds,NumberRange,27,3;DistanceAttenuationMode,DistanceAttenuationMode,27,3;OcclusionEnabled,SimulationMode,26,3;PositionInstance,Instance,27,3;PositionType,EmitterPositionType,27,3;ReverbEnabled,SimulationMode,26,3;SimulationFidelity,AudioSimulationFidelity,26,2
AudioEqualizer|Instance|Bypass,bool,5,3;Editor,bool,23,1;HighGain,float,5,3;LowGain,float,5,3;MidGain,float,5,3;MidRange,NumberRange,5,3
AudioFader|Instance|Bypass,bool,5,3;Volume,float,5,3
AudioFilter|Instance|Bypass,bool,5,3;Editor,bool,23,1;FilterType,AudioFilterType,5,3;Frequency,float,5,3;Gain,float,5,3;Q,float,5,3
AudioFlanger|Instance|Bypass,bool,5,3;Depth,float,5,3;Mix,float,5,3;Rate,float,5,3
AudioGate|Instance|Attack,float,5,3;Bypass,bool,5,3;Release,float,5,3;Threshold,NumberRange,5,3
AudioLimiter|Instance|Bypass,bool,5,3;Editor,bool,23,1;MaxLevel,float,5,3;Release,float,5,3
AudioListener|Instance|AcousticSimulationEnabled,bool,26,3;AngleAttenuation,BinaryString,29,3;AudioInteractionGroup,string,28,3;DiffractionEnabled,SimulationMode,26,3;DistanceAttenuation,BinaryString,29,3;OcclusionEnabled,SimulationMode,26,3;PositionInstance,Instance,29,3;PositionType,ListenerPositionType,29,3;ReverbEnabled,SimulationMode,26,3;SimulationFidelity,AudioSimulationFidelity,26,2
AudioPitchShifter|Instance|Bypass,bool,5,3;Pitch,float,5,3;WindowSize,AudioWindowSize,5,3
AudioPlayer|Instance|Asset,ContentId,30,3;AudioContent,Content,30,1;AutoLoad,bool,30,3;AutoPlay,bool,17,3;IsPlaying,bool,17,1;IsReady,bool,30,7;LoopRegion,NumberRange,31,3;Looping,bool,17,3;PlaybackRegion,NumberRange,31,3;PlaybackSpeed,double,17,3;TimeLength,double,30,7;TimePosition,double,17,3;Volume,float,5,3
AudioRecorder|Instance|IsRecording,bool,5,3;TimeLength,double,0,7
AudioReverb|Instance|Bypass,bool,5,3;DecayRatio,float,5,3;DecayTime,float,5,3;Density,float,5,3;Diffusion,float,5,3;DryLevel,float,5,3;EarlyDelayTime,float,5,3;HighCutFrequency,float,5,3;LateDelayTime,float,5,3;LowShelfFrequency,float,5,3;LowShelfGain,float,5,3;ReferenceFrequency,float,5,3;WetLevel,float,5,3
AudioSearchParams|Instance|Album,string,0,3;Artist,string,0,3;AudioSubType,AudioSubType,0,3;MaxDuration,int,0,3;MaxPageSize,int,0,3;MinDuration,int,0,3;SearchKeyword,string,0,3;SortType,AudioSortType,0,3;Tag,string,0,3;Title,string,0,3
AudioSpeechToText|Instance|Enabled,bool,5,3;Text,string,5,3;VoiceDetected,bool,5,7
AudioStreamReader|Instance|Layout,AudioChannelLayout,5,3;SampleFormat,AudioSampleFormat,5,7;SampleRate,int,5,7;WindowSize,AudioWindowSize,5,3
AudioStreamWriter|Instance|Layout,AudioChannelLayout,5,3;SampleFormat,AudioSampleFormat,5,7;SampleRate,int,5,7;WindowSize,AudioWindowSize,5,3
AudioTextToSpeech|Instance|AutoLocalize,bool,30,3;IsLoaded,bool,30,7;IsPlaying,bool,17,1;Looping,bool,17,3;Pitch,float,30,3;PlaybackSpeed,float,17,3;Speed,float,30,3;Text,string,30,3;TimeLength,double,30,7;TimePosition,double,17,3;VoiceId,string,30,3;Volume,float,5,3
AudioTremolo|Instance|Bypass,bool,5,3;Depth,float,5,3;Duty,float,5,3;Frequency,float,5,3;Shape,float,5,3;Skew,float,5,3;Square,float,5,3
AudioWindSynthesizer|Instance|Enabled,bool,5,3;PositionInstance,Instance,27,3;PositionType,AudioPositionType,27,3;Profile,WindSoundProfile,5,3;Volume,float,5,3
AuroraScript|LuaSourceContainer|AuroraScriptBindingsSerialize,BinaryString,0,2;EnableCulling,bool,0,3;EnableLOD,bool,0,3;LODCriticality,int,0,3;Priority,int,0,3;Source,ProtectedString,0,3
AvatarAbilityRules|Instance|CharacterControllerMode,AvatarSettingsCharacterControllerMode,0,3;EnableClimbing,bool,0,3;EnableCrouching,bool,0,3;EnableFallingDown,bool,0,3;EnableGettingUp,bool,0,3;EnableHolding,bool,0,3;EnableJumping,bool,0,3;EnableReaching,bool,0,3;EnableRunning,bool,0,3;EnableSitting,bool,0,3;EnableSprinting,bool,0,3;EnableSwimming,bool,0,3;EnableTurning,bool,0,3
AvatarAccessoryRules|Instance|AccessoryMode,AvatarSettingsAccessoryMode,0,3;BackAccessoryOverride,int64,0,3;CustomAccessoryMode,AvatarSettingsCustomAccessoryMode,0,2;CustomBackAccessoryEnabled,bool,0,2;CustomBackAccessoryId,int64,0,2;CustomFaceAccessoryEnabled,bool,0,2;CustomFaceAccessoryId,int64,0,2;CustomFrontAccessoryEnabled,bool,0,2;CustomFrontAccessoryId,int64,0,2;CustomHairAccessoryEnabled,bool,0,2;CustomHairAccessoryId,int64,0,2;CustomHeadAccessoryEnabled,bool,0,2;CustomHeadAccessoryId,int64,0,2;CustomNeckAccessoryEnabled,bool,0,2;CustomNeckAccessoryId,int64,0,2;CustomShoulderAccessoryEnabled,bool,0,2;CustomShoulderAccessoryId,int64,0,2;CustomWaistAccessoryEnabled,bool,0,2;CustomWaistAccessoryId,int64,0,2;EnableEmissives,bool,0,3;EnableSound,bool,0,3;EnableSpawnEffects,bool,0,3;EnableVFX,bool,0,3;FaceAccessoryOverride,int64,0,3;FrontAccessoryOverride,int64,0,3;HairAccessoryOverride,int64,0,3;HeadAccessoryOverride,int64,0,3;LimitBounds,Vector3,0,3;LimitMethod,AvatarSettingsAccessoryLimitMethod,0,3;NeckAccessoryOverride,int64,0,3;ShoulderAccessoryOverride,int64,0,3;WaistAccessoryOverride,int64,0,3
AvatarAnimationRules|Instance|AnimationClipsMode,AvatarSettingsAnimationClipsMode,0,2;AnimationPacksMode,AvatarSettingsAnimationPacksMode,0,3;ClimbAnimationOverride,int64,0,3;CustomClimbAnimationEnabled,bool,0,2;CustomClimbAnimationId,int64,0,2;CustomFallAnimationEnabled,bool,0,2;CustomFallAnimationId,int64,0,2;CustomIdleAlt1AnimationEnabled,bool,0,2;CustomIdleAlt1AnimationId,int64,0,2;CustomIdleAlt2AnimationEnabled,bool,0,2;CustomIdleAlt2AnimationId,int64,0,2;CustomIdleAnimationEnabled,bool,0,2;CustomIdleAnimationId,int64,0,2;CustomJumpAnimationEnabled,bool,0,2;CustomJumpAnimationId,int64,0,2;CustomRunAnimationEnabled,bool,0,2;CustomRunAnimationId,int64,0,2;CustomSwimAnimationEnabled,bool,0,2;CustomSwimAnimationId,int64,0,2;CustomSwimIdleAnimationEnabled,bool,0,2;CustomSwimIdleAnimationId,int64,0,2;CustomWalkAnimationEnabled,bool,0,2;CustomWalkAnimationId,int64,0,2;FallAnimationOverride,int64,0,3;IdleAltAnimationOverride,int64,0,3;IdleAnimationOverride,int64,0,3;JumpAnimationOverride,int64,0,3;MoodAnimationOverride,int64,0,3;RunAnimationOverride,int64,0,3;SwimAnimationOverride,int64,0,3;SwimIdleAnimationOverride,int64,0,3;WalkAnimationOverride,int64,0,3
AvatarBodyRules|Instance|AppearanceMode,AvatarSettingsAppearanceMode,0,2;AvatarType,GameAvatarType,0,3;BuildMode,AvatarSettingsBuildMode,0,3;CustomBodyBundleId,int64,0,2;CustomBodyType,AvatarSettingsCustomBodyType,0,2;CustomBodyTypeScale,NumberRange,0,2;CustomBuildBodyType,NumberRange,0,3;CustomBuildHead,NumberRange,0,3;CustomBuildHeight,NumberRange,0,3;CustomBuildProportions,NumberRange,0,3;CustomBuildWidth,NumberRange,0,3;CustomEyebrowEnabled,bool,0,2;CustomEyebrowId,int64,0,2;CustomEyelashEnabled,bool,0,2;CustomEyelashId,int64,0,2;CustomFaceEnabled,bool,0,2;CustomFaceId,int64,0,2;CustomHeadEnabled,bool,0,2;CustomHeadId,int64,0,2;CustomHeadScale,NumberRange,0,2;CustomHeight,NumberRange,0,2;CustomHeightScale,NumberRange,0,2;CustomLeftArmEnabled,bool,0,2;CustomLeftArmId,int64,0,2;CustomLeftLegEnabled,bool,0,2;CustomLeftLegId,int64,0,2;CustomMoodEnabled,bool,0,2;CustomMoodId,int64,0,2;CustomProportionsScale,NumberRange,0,2;CustomRightArmEnabled,bool,0,2;CustomRightArmId,int64,0,2;CustomRightLegEnabled,bool,0,2;CustomRightLegId,int64,0,2;CustomTorsoEnabled,bool,0,2;CustomTorsoId,int64,0,2;CustomWidthScale,NumberRange,0,2;CustomWorldHeight,NumberRange,0,3;HeadOverride,int64,0,3;KeepPlayerHead,bool,0,2;LeftArmOverride,int64,0,3;LeftLegOverride,int64,0,3;RightArmOverride,int64,0,3;RightLegOverride,int64,0,3;ScaleMode,AvatarSettingsScaleMode,0,3;TorsoOverride,int64,0,3
AvatarClothingRules|Instance|ClassicPantsOverride,int64,0,3;ClassicShirtOverride,int64,0,3;ClassicTShirtOverride,int64,0,3;ClothingMode,AvatarSettingsClothingMode,0,3;CustomClassicPantsAccessoryEnabled,bool,0,2;CustomClassicPantsAccessoryId,int64,0,2;CustomClassicShirtsAccessoryEnabled,bool,0,2;CustomClassicShirtsAccessoryId,int64,0,2;CustomClassicTShirtsAccessoryEnabled,bool,0,2;CustomClassicTShirtsAccessoryId,int64,0,2;CustomClothingMode,AvatarSettingsCustomClothingMode,0,2;CustomDressSkirtAccessoryEnabled,bool,0,2;CustomDressSkirtAccessoryId,int64,0,2;CustomJacketAccessoryEnabled,bool,0,2;CustomJacketAccessoryId,int64,0,2;CustomLeftShoesAccessoryEnabled,bool,0,2;CustomLeftShoesAccessoryId,int64,0,2;CustomPantsAccessoryEnabled,bool,0,2;CustomPantsAccessoryId,int64,0,2;CustomRightShoesAccessoryEnabled,bool,0,2;CustomRightShoesAccessoryId,int64,0,2;CustomShirtAccessoryEnabled,bool,0,2;CustomShirtAccessoryId,int64,0,2;CustomShortsAccessoryEnabled,bool,0,2;CustomShortsAccessoryId,int64,0,2;CustomSweaterAccessoryEnabled,bool,0,2;CustomSweaterAccessoryId,int64,0,2;CustomTShirtAccessoryEnabled,bool,0,2;CustomTShirtAccessoryId,int64,0,2;DressSkirtAccessoryOverride,int64,0,3;JacketAccessoryOverride,int64,0,3;LeftShoeAccessoryOverride,int64,0,3;LimitBounds,Vector3,0,3;PantsAccessoryOverride,int64,0,3;RightShoeAccessoryOverride,int64,0,3;ShirtAccessoryOverride,int64,0,3;ShortsAccessoryOverride,int64,0,3;SweaterAccessoryOverride,int64,0,3;TShirtAccessoryOverride,int64,0,3
AvatarCollisionRules|Instance|BodyPartsCollidableOnDeath,bool,0,3;CollisionMode,AvatarSettingsCollisionMode,0,3;HitboxSize,Vector3,0,3;LegacyCollisionMode,AvatarSettingsLegacyCollisionMode,0,2;SingleColliderSize,Vector3,0,3;TouchAndQueryDetectionMode,AvatarSettingsTouchAndQueryDetectionMode,0,3
AvatarEffectDescription|Instance|AssetId,int64,0,3;EffectType,AvatarEffectType,0,3
AvatarRules|Instance|AvatarType,GameAvatarType,0,2
Backpack|Instance|
BackpackItem|Model|TextureContent,Content,0,1;TextureId,ContentId,0,3
BallSocketConstraint|Constraint|LimitsEnabled,bool,32,3;MaxFrictionTorque,float,33,1;MaxFrictionTorqueXml,float,33,2,MaxFrictionTorque;Radius,float,2,3;Restitution,float,34,3;TwistLimitsEnabled,bool,34,3;TwistLowerAngle,float,35,3;TwistUpperAngle,float,35,3;UpperAngle,float,34,3
BasePart|PVInstance|Anchored,bool,36,3;AssemblyAngularVelocity,Vector3,37,1;AssemblyCenterOfMass,Vector3,37,5;AssemblyLinearVelocity,Vector3,37,1;AssemblyMass,float,37,5;AssemblyRootPart,BasePart,37,5;AudioCanCollide,bool,38,3;BackParamA,float,39,2;BackParamB,float,39,2;BackSurface,SurfaceType,40,3;BackSurfaceInput,InputType,39,2;BottomParamA,float,39,2;BottomParamB,float,39,2;BottomSurface,SurfaceType,40,3;BottomSurfaceInput,InputType,39,2;BrickColor,BrickColor,2,1;CFrame,CFrame,1,3;CanCollide,bool,38,3;CanQuery,bool,38,3;CanTouch,bool,38,3;CastShadow,bool,2,3;CenterOfMass,Vector3,36,5;CollisionGroup,string,38,3;CollisionGroupId,int,38,2;Color,Color3,2,1;Color3uint8,Color3uint8,2,2,Color;CurrentPhysicalProperties,PhysicalProperties,36,5;CustomPhysicalProperties,PhysicalProperties,36,3;EnableFluidForces,bool,3,3;ExtentsCFrame,CFrame,1,5;ExtentsSize,Vector3,1,5;FrontParamA,float,39,2;FrontParamB,float,39,2;FrontSurface,SurfaceType,40,3;FrontSurfaceInput,InputType,39,2;LeftParamA,float,39,2;LeftParamB,float,39,2;LeftSurface,SurfaceType,40,3;LeftSurfaceInput,InputType,39,2;Locked,bool,0,3;Mass,float,36,5;Massless,bool,36,3;Material,Material,2,3;MaterialVariant,string,2,1;MaterialVariantSerialized,string,2,2;PivotOffset,CFrame,41,3;Reflectance,float,2,3;ResizeIncrement,int,0,5;ResizeableFaces,Faces,0,5;RightParamA,float,39,2;RightParamB,float,39,2;RightSurface,SurfaceType,40,3;RightSurfaceInput,InputType,39,2;RootPriority,int,36,3;RotVelocity,Vector3,0,2;Rotation,Vector3,0,1;Size,Vector3,1,1;TopParamA,float,39,2;TopParamB,float,39,2;TopSurface,SurfaceType,40,3;TopSurfaceInput,InputType,39,2;Transparency,float,2,3;Velocity,Vector3,0,2;size,Vector3,36,2,Size
BaseRemoteEvent|Instance|
BaseScript|LuaSourceContainer|Disabled,bool,3,3;Enabled,bool,3,1;LinkedSource,ContentId,0,2;RunContext,RunContext,3,3
BaseWrap|Instance|CageMeshContent,Content,2,1;CageMeshId,ContentId,2,3;CageOrigin,CFrame,2,3;CageOriginWorld,CFrame,0,5;HSRAssetId,ContentId,0,3;HSRContent,Content,0,1;ImportOrigin,CFrame,2,3;ImportOriginWorld,CFrame,0,5;TemporaryCageMeshId,ContentId,2,2
Beam|Instance|Attachment0,Attachment,42,3;Attachment1,Attachment,42,3;Brightness,float,2,3;Color,ColorSequence,2,3;CurveSize0,float,42,3;CurveSize1,float,42,3;Enabled,bool,2,3;FaceCamera,bool,42,3;LightEmission,float,2,3;LightInfluence,float,2,3;Segments,int,42,3;Texture,ContentId,2,3;TextureContent,Content,2,1;TextureLength,float,2,3;TextureMode,TextureMode,2,3;TextureSpeed,float,2,3;Transparency,NumberSequence,2,3;Width0,float,42,3;Width1,float,42,3;ZOffset,float,2,3
BevelMesh|DataModelMesh|Bevel,float,0,2;Bevel Roundness,float,0,2;Bulge,float,0,2
BillboardGui|LayerCollector|Active,bool,0,3;Adornee,Instance,0,3;AlwaysOnTop,bool,0,3;Brightness,float,0,3;ClipsDescendants,bool,3,3;CurrentDistance,float,0,5;DistanceLowerLimit,float,0,2;DistanceStep,float,0,1;DistanceUpperLimit,float,0,2;ExtentsOffset,Vector3,0,3;ExtentsOffsetWorldSpace,Vector3,0,3;LightInfluence,float,0,3;MaxDistance,float,0,3;PlayerToHideFrom,Instance,0,3;Size,UDim2,0,3;SizeOffset,Vector2,0,3;StudsOffset,Vector3,0,3;StudsOffsetWorldSpace,Vector3,0,3
BinaryStringValue|ValueBase|Value,BinaryString,0,2
BindableEvent|Instance|
BindableFunction|Instance|
BlockMesh|BevelMesh|
BloomEffect|PostEffect|Intensity,float,5,3;Size,float,5,3;Threshold,float,5,3
BlurEffect|PostEffect|Size,float,5,3
BodyAngularVelocity|BodyMover|AngularVelocity,Vector3,43,3;MaxTorque,Vector3,43,3;P,float,43,3
BodyColors|CharacterAppearance|HeadColor,BrickColor,2,1;HeadColor3,Color3,2,3;LeftArmColor,BrickColor,2,1;LeftArmColor3,Color3,2,3;LeftLegColor,BrickColor,2,1;LeftLegColor3,Color3,2,3;RightArmColor,BrickColor,2,1;RightArmColor3,Color3,2,3;RightLegColor,BrickColor,2,1;RightLegColor3,Color3,2,3;TorsoColor,BrickColor,2,1;TorsoColor3,Color3,2,3
BodyForce|BodyMover|Force,Vector3,43,3
BodyGyro|BodyMover|CFrame,CFrame,43,3;D,float,43,3;MaxTorque,Vector3,43,3;P,float,43,3
BodyMover|Instance|
BodyPartDescription|Instance|AssetId,int64,0,3;BodyPart,BodyPart,0,3;Color,Color3,0,3;HeadShape,string,0,3;Instance,Instance,0,3
BodyPosition|BodyMover|D,float,43,3;MaxForce,Vector3,43,3;P,float,43,3;Position,Vector3,43,3
BodyThrust|BodyMover|Force,Vector3,43,3;Location,Vector3,43,3
BodyVelocity|BodyMover|MaxForce,Vector3,43,3;P,float,43,3;Velocity,Vector3,43,3
Bone|Attachment|Transform,CFrame,1,1;TransformedWorldCFrame,CFrame,21,5
BoolValue|ValueBase|Value,bool,0,3
BoxHandleAdornment|HandleAdornment|DoubleSided,bool,0,2;Shading,AdornShading,0,3;Size,Vector3,0,3
Breakpoint|Instance|
BrickColorValue|ValueBase|Value,BrickColor,0,3
BubbleChatMessageProperties|TextChatMessageProperties|BackgroundColor3,Color3,2,1;BackgroundTransparency,double,2,1;FontFace,Font,2,1;TailVisible,bool,2,1;TextColor3,Color3,2,1;TextSize,int64,2,1
BuoyancySensor|SensorBase|FullySubmerged,bool,19,3;TouchingSurface,bool,19,3
CFrameValue|ValueBase|Value,CFrame,0,3
CSGDictionaryService|FlyweightService|
Camera|PVInstance|CFrame,CFrame,0,3;CameraSubject,Instance,44,3;CameraType,CameraType,44,3;DiagonalFieldOfView,float,44,1;FieldOfView,float,44,3;FieldOfViewMode,FieldOfViewMode,44,3;Focus,CFrame,0,3;HeadLocked,bool,0,3;HeadScale,float,0,3;MaxAxisFieldOfView,float,44,1;NearPlaneZ,float,0,7;OrthographicMode,OrthographicMode,44,3;OrthographicSize,float,44,3;ProjectionType,ProjectionType,44,3;VRTiltAndRollEnabled,bool,0,3;ViewStretch,float,44,3;ViewportSize,Vector2,0,7
CanvasGroup|GuiObject|GroupColor3,Color3,2,3;GroupTransparency,float,2,3
CharacterAppearance|Instance|
CharacterMesh|CharacterAppearance|BaseTextureContent,Content,0,1;BaseTextureId,int64,0,3;BodyPart,BodyPart,0,3;MeshContent,Content,0,1;MeshId,int64,0,3;OverlayTextureContent,Content,0,1;OverlayTextureId,int64,0,3
ChorusSoundEffect|SoundEffect|Depth,float,5,3;Mix,float,5,3;Rate,float,5,3
ClickDetector|Instance|CursorIcon,ContentId,16,3;CursorIconContent,Content,16,1;MaxActivationDistance,float,0,3
ClimbController|ControllerBase|AccelerationTime,float,8,3;BalanceMaxTorque,float,6,3;BalanceSpeed,float,6,3;MoveMaxForce,float,8,3
Clothing|CharacterAppearance|Color3,Color3,2,3
Clouds|Instance|Color,Color3,5,3;Cover,float,2,3;Density,float,2,3;Enabled,bool,5,3
Color3Value|ValueBase|Value,Color3,0,3
ColorCorrectionEffect|PostEffect|Brightness,float,5,3;Contrast,float,5,3;Saturation,float,5,3;TintColor,Color3,5,3
ColorGradingEffect|PostEffect|TonemapperPreset,TonemapperPreset,5,3
CompositeValueCurve|Instance|CurveType,CompositeValueCurveType,0,3
CompressorSoundEffect|SoundEffect|Attack,float,5,3;GainMakeup,float,5,3;Ratio,float,5,3;Release,float,5,3;SideChain,Instance,5,3;Threshold,float,5,3
ConeHandleAdornment|HandleAdornment|DoubleSided,bool,0,2;Height,float,0,3;Hollow,bool,0,3;Radius,float,0,3;Shading,AdornShading,0,3
Configuration|Instance|
Constraint|Instance|Active,bool,3,5;Attachment0,Attachment,45,3;Attachment1,Attachment,45,3;Color,BrickColor,2,3;Enabled,bool,3,3;Visible,bool,2,3
ControlState|Instance|Owner,Player,0,3;StateSchema,BinaryString,0,2
Controller|Instance|
ControllerBase|Instance|Active,bool,0,5;BalanceRigidityEnabled,bool,6,3;MoveSpeedFactor,float,8,3
ControllerManager|Instance|ActiveController,ControllerBase,3,3;BaseMoveSpeed,float,3,3;BaseTurnSpeed,float,3,3;ClimbSensor,ControllerSensor,3,3;FacingDirection,Vector3,46,3;GroundSensor,ControllerSensor,3,3;MovingDirection,Vector3,46,3;RootPart,BasePart,3,3;UpDirection,Vector3,46,3
ControllerPartSensor|ControllerSensor|HitFrame,CFrame,19,3;HitNormal,Vector3,19,3;LadderSearchHeight,float,46,3;LadderSearchOffset,float,46,3;SearchDistance,float,46,3;SensedMaterial,Material,0,3;SensedPart,BasePart,19,3;SensorMode,SensorMode,46,3
ControllerSensor|SensorBase|
CornerWedgePart|BasePart|
CurveAnimation|AnimationClip|
CustomEvent|Instance|PersistedCurrentValue,float,0,2
CustomEventReceiver|Instance|Source,Instance,0,3
CustomLog|Instance|
CylinderHandleAdornment|HandleAdornment|Angle,float,0,3;DoubleSided,bool,0,2;Height,float,0,3;InnerRadius,float,0,3;Radius,float,0,3;Shading,AdornShading,0,3
CylinderMesh|BevelMesh|
CylindricalConstraint|SlidingBallConstraint|AngularActuatorType,ActuatorType,47,3;AngularLimitsEnabled,bool,47,3;AngularResponsiveness,float,48,3;AngularRestitution,float,49,3;AngularSpeed,float,48,3;AngularVelocity,float,50,3;CurrentAngle,float,51,7;InclinationAngle,float,47,3;LowerAngle,float,49,3;MotorMaxAngularAcceleration,float,50,3;MotorMaxTorque,float,50,3;RotationAxisVisible,bool,2,3;ServoMaxTorque,float,48,3;SoftlockAngularServoUponReachingTarget,bool,48,2;TargetAngle,float,48,3;UpperAngle,float,49,3;WorldRotationAxis,Vector3,51,7
DataModelMesh|Instance|Offset,Vector3,0,3;Scale,Vector3,0,3;VertexColor,Vector3,0,3
DataStoreGetOptions|Instance|UseCache,bool,0,3
DataStoreIncrementOptions|Instance|
DataStoreOptions|Instance|AllScopes,bool,0,3
DataStoreSetOptions|Instance|
DebuggerWatch|Instance|Expression,string,0,3
Decal|FaceInstance|AutoLocalize,bool,52,3;Color3,Color3,2,3;ColorMap,ContentId,2,1;ColorMapContent,Content,2,1;EmissiveMaskContent,Content,2,1;EmissiveStrength,float,2,3;EmissiveTint,Color3,2,3;LocalizedTextureContent,Content,2,1;MetalnessMap,ContentId,2,2;MetalnessMapContent,Content,2,1;NormalMap,ContentId,2,2;NormalMapContent,Content,2,1;ResampleMode,ResamplerMode,2,3;Rotation,float,2,3;RoughnessMap,ContentId,2,2;RoughnessMapContent,Content,2,1;Texture,ContentId,2,3;TextureContent,Content,2,1;TexturePack,ContentId,2,3;TexturePackContent,Content,2,1;TexturePackMetadata,string,2,2;Transparency,float,2,3;UVOffset,Vector2,2,3;UVScale,Vector2,2,3;ZIndex,int,2,3
DepthOfFieldEffect|PostEffect|FarIntensity,float,5,3;FocusDistance,float,5,3;InFocusRadius,float,5,3;NearIntensity,float,5,3
Dialog|Instance|BehaviorType,DialogBehaviorType,0,3;ConversationDistance,float,0,3;GoodbyeChoiceActive,bool,0,3;GoodbyeDialog,string,0,3;InUse,bool,0,1;InitialPrompt,string,0,3;Purpose,DialogPurpose,0,3;Tone,DialogTone,0,3;TriggerDistance,float,0,3;TriggerOffset,Vector3,0,3
DialogChoice|Instance|GoodbyeChoiceActive,bool,0,3;GoodbyeDialog,string,0,3;ResponseDialog,string,0,3;UserDialog,string,0,3
DigitsRigDescription|Instance|Index1,Instance,53,3;Index1TposeAdjustment,CFrame,54,3;Index2,Instance,53,3;Index2TposeAdjustment,CFrame,54,3;Index3,Instance,53,3;Index3TposeAdjustment,CFrame,54,3;IndexRange,Vector3,55,3;IndexSize,float,56,3;Middle1,Instance,53,3;Middle1TposeAdjustment,CFrame,54,3;Middle2,Instance,53,3;Middle2TposeAdjustment,CFrame,54,3;Middle3,Instance,53,3;Middle3TposeAdjustment,CFrame,54,3;MiddleRange,Vector3,55,3;MiddleSize,float,56,3;Pinky1,Instance,53,3;Pinky1TposeAdjustment,CFrame,54,3;Pinky2,Instance,53,3;Pinky2TposeAdjustment,CFrame,54,3;Pinky3,Instance,53,3;Pinky3TposeAdjustment,CFrame,54,3;PinkyRange,Vector3,55,3;PinkySize,float,56,3;Ring1,Instance,53,3;Ring1TposeAdjustment,CFrame,54,3;Ring2,Instance,53,3;Ring2TposeAdjustment,CFrame,54,3;Ring3,Instance,53,3;Ring3TposeAdjustment,CFrame,54,3;RingRange,Vector3,55,3;RingSize,float,56,3;Side,DigitsRigDescriptionSide,0,3;Thumb1,Instance,53,3;Thumb1TposeAdjustment,CFrame,54,3;Thumb2,Instance,53,3;Thumb2TposeAdjustment,CFrame,54,3;Thumb3,Instance,53,3;Thumb3TposeAdjustment,CFrame,54,3;ThumbRange,Vector3,55,3;ThumbSize,float,56,3
DistortionSoundEffect|SoundEffect|Level,float,5,3
DoubleConstrainedValue|ValueBase|MaxValue,double,0,3;MinValue,double,0,3;Value,double,0,1;value,double,0,2,Value
DragDetector|ClickDetector|ActivatedCursorIcon,ContentId,16,3;ActivatedCursorIconContent,Content,16,1;ApplyAtCenterOfMass,bool,57,3;Axis,Vector3,58,1;DragFrame,CFrame,59,3;DragStyle,DragDetectorDragStyle,3,3;Enabled,bool,3,3;GamepadModeSwitchKeyCode,KeyCode,60,3;KeyboardModeSwitchKeyCode,KeyCode,60,3;MaxDragAngle,float,61,3;MaxDragTranslation,Vector3,61,3;MaxForce,float,57,3;MaxTorque,float,57,3;MinDragAngle,float,61,3;MinDragTranslation,Vector3,61,3;Orientation,Vector3,58,3;PermissionPolicy,DragDetectorPermissionPolicy,3,3;ReferenceInstance,Instance,0,3;ResponseStyle,DragDetectorResponseStyle,3,3;Responsiveness,float,57,3;RunLocally,bool,3,3;SecondaryAxis,Vector3,58,1;TrackballRadialPullFactor,float,3,3;TrackballRollFactor,float,3,3;VRSwitchKeyCode,KeyCode,60,3;WorldAxis,Vector3,58,1;WorldSecondaryAxis,Vector3,58,1
Dragger|Instance|
DynamicRotate|JointInstance|BaseAngle,float,0,3
EchoSoundEffect|SoundEffect|Delay,float,5,3;DryLevel,float,5,3;Feedback,float,5,3;WetLevel,float,5,3
EqualizerSoundEffect|SoundEffect|HighGain,float,5,3;LowGain,float,5,3;MidGain,float,5,3
EulerRotationCurve|Instance|RotationOrder,RotationOrder,0,3
ExperienceInviteOptions|Instance|InviteMessageId,string,0,3;InviteUser,int64,0,3;LaunchData,string,0,3;PromptMessage,string,0,3
ExplorerFilter|Instance|
Explosion|Instance|BlastPressure,float,0,3;BlastRadius,float,0,3;DestroyJointRadiusPercent,float,0,3;ExplosionType,ExplosionType,0,3;Position,Vector3,0,3;TimeScale,float,0,3;Visible,bool,0,3
FaceControls|Instance|ChinRaiser,float,62,1;ChinRaiserUpperLip,float,62,1;Corrugator,float,63,1;EyesLookDown,float,64,1;EyesLookLeft,float,64,1;EyesLookRight,float,64,1;EyesLookUp,float,64,1;FlatPucker,float,62,1;Funneler,float,62,1;InternalOverrideFACSData,BinaryString,0,2;JawDrop,float,65,1;JawLeft,float,65,1;JawRight,float,65,1;LeftBrowLowerer,float,63,1;LeftCheekPuff,float,62,1;LeftCheekRaiser,float,64,1;LeftDimpler,float,62,1;LeftEyeClosed,float,64,1;LeftEyeUpperLidRaiser,float,64,1;LeftInnerBrowRaiser,float,63,1;LeftLipCornerDown,float,62,1;LeftLipCornerPuller,float,62,1;LeftLipStretcher,float,62,1;LeftLowerLipDepressor,float,62,1;LeftNoseWrinkler,float,63,1;LeftOuterBrowRaiser,float,63,1;LeftUpperLipRaiser,float,62,1;LipPresser,float,62,1;LipsTogether,float,62,1;LowerLipSuck,float,62,1;MouthLeft,float,62,1;MouthRight,float,62,1;Pucker,float,62,1;RightBrowLowerer,float,63,1;RightCheekPuff,float,62,1;RightCheekRaiser,float,64,1;RightDimpler,float,62,1;RightEyeClosed,float,64,1;RightEyeUpperLidRaiser,float,64,1;RightInnerBrowRaiser,float,63,1;RightLipCornerDown,float,62,1;RightLipCornerPuller,float,62,1;RightLipStretcher,float,62,1;RightLowerLipDepressor,float,62,1;RightNoseWrinkler,float,63,1;RightOuterBrowRaiser,float,63,1;RightUpperLipRaiser,float,62,1;TongueDown,float,66,1;TongueOut,float,66,1;TongueUp,float,66,1;UpperLipSuck,float,62,1
FaceInstance|Instance|Face,NormalId,0,3
Feature|Instance|FaceId,NormalId,0,3;InOut,InOut,0,3;LeftRight,LeftRight,0,3;TopBottom,TopBottom,0,3
FeatureMatchingTable|Instance|SchemaName,string,0,7
FileMesh|DataModelMesh|MeshContent,Content,0,1;MeshId,ContentId,0,3;TextureContent,Content,0,1;TextureId,ContentId,0,3
Fire|Instance|Color,Color3,0,3;Enabled,bool,0,3;Heat,float,0,1;SecondaryColor,Color3,0,3;Size,float,0,1;TimeScale,float,0,3;heat_xml,float,0,2,Heat;size_xml,float,0,2,Size
Flag|Tool|TeamColor,BrickColor,0,3
FlagStand|Part|TeamColor,BrickColor,0,3
FlangeSoundEffect|SoundEffect|Depth,float,5,3;Mix,float,5,3;Rate,float,5,3
FloatCurve|Instance|Length,int,0,7;ValuesAndTimes,BinaryString,0,2
FloorWire|GuiBase3d|CycleOffset,float,0,3;From,BasePart,0,3;StudsBetweenTextures,float,0,3;Texture,ContentId,2,3;TextureSize,Vector2,2,3;To,BasePart,0,3;Velocity,float,0,3;WireRadius,float,0,3
FluidForceSensor|SensorBase|BuoyancyForce,Vector3,19,7;BuoyancyTorque,Vector3,19,7;CenterOfPressure,Vector3,19,7;Force,Vector3,19,7;Torque,Vector3,19,7
FlyweightService|Instance|
Folder|Instance|ExplorerIconContent,Content,2,1;IconTint,Color3,2,3
FollowRotationBoneBehavior|Instance|CounterRotate,bool,3,3;Driver,Instance,3,3;Weight,float,3,3
FollowTwistBoneBehavior|Instance|Axis,Axis,3,3;AxisMode,FollowTwistBoneAxisMode,3,3;CounterRotate,bool,3,3;Driver,Instance,3,3;EndBone,Instance,3,3;StartBone,Instance,3,3;Weight,float,3,3
ForceField|Instance|Visible,bool,0,3
FormFactorPart|BasePart|formFactorRaw,FormFactor,36,2
Frame|GuiObject|Style,FrameStyle,0,3
FunctionalTest|Instance|Description,string,0,3;HasMigratedSettingsToTestService,bool,67,2
GeneratedFolder|Folder|
GetTextBoundsParams|Instance|Font,Font,0,3;RichText,bool,0,3;Size,float,0,3;Text,string,0,3;Width,float,0,3
Glue|JointInstance|F0,Vector3,0,3;F1,Vector3,0,3;F2,Vector3,0,3;F3,Vector3,0,3
GroundController|ControllerBase|AccelerationLean,float,6,3;AccelerationTime,float,8,3;BalanceMaxTorque,float,6,3;BalanceSpeed,float,6,3;DecelerationTime,float,8,3;Friction,float,8,3;FrictionWeight,float,8,3;GroundOffset,float,8,3;StandForce,float,8,3;StandSpeed,float,8,3;TurnSpeedFactor,float,8,3
GuiBase|Instance|
GuiBase2d|GuiBase|AbsolutePosition,Vector2,0,5;AbsoluteRotation,float,0,5;AbsoluteSize,Vector2,0,5;AutoLocalize,bool,52,3;RootLocalizationTable,LocalizationTable,52,3;SelectionBehaviorDown,SelectionBehavior,68,3;SelectionBehaviorLeft,SelectionBehavior,68,3;SelectionBehaviorRight,SelectionBehavior,68,3;SelectionBehaviorUp,SelectionBehavior,68,3;SelectionGroup,bool,68,3
GuiBase3d|GuiBase|Color3,Color3,2,3;Transparency,float,2,3;Visible,bool,0,3
GuiButton|GuiObject|AutoButtonColor,bool,0,3;HoverHapticEffect,HapticEffect,69,3;Modal,bool,0,3;PressHapticEffect,HapticEffect,69,3;Selected,bool,68,3;Style,ButtonStyle,0,3
GuiLabel|GuiObject|
GuiMain|ScreenGui|
GuiObject|GuiBase2d|Active,bool,0,3;AnchorPoint,Vector2,0,3;AutomaticSize,AutomaticSize,0,3;BackgroundColor3,Color3,0,3;BackgroundTransparency,float,0,3;BorderColor3,Color3,0,3;BorderMode,BorderMode,0,3;BorderSizePixel,int,0,3;ClipsDescendants,bool,3,3;Draggable,bool,3,2;GuiState,GuiState,5,7;InputSink,InputSink,0,1;Interactable,bool,0,3;LayoutOrder,int,0,3;NextSelectionDown,GuiObject,68,3;NextSelectionLeft,GuiObject,68,3;NextSelectionRight,GuiObject,68,3;NextSelectionUp,GuiObject,68,3;Position,UDim2,0,3;Rotation,float,0,3;Selectable,bool,68,3;SelectionImageObject,GuiObject,2,3;SelectionOrder,int,68,3;Sink,InputSink,0,2;Size,UDim2,0,3;SizeConstraint,SizeConstraint,0,3;Visible,bool,0,3;ZIndex,int,0,3
HandleAdornment|PVAdornment|AdornCullingMode,AdornCullingMode,0,3;AlwaysOnTop,bool,0,3;CFrame,CFrame,0,3;SizeRelativeOffset,Vector3,0,3;ZIndex,int,0,3
Handles|HandlesBase|Faces,Faces,0,3;Style,HandlesStyle,2,3
HandlesBase|PartAdornment|
HapticEffect|Instance|Looped,bool,0,3;Position,Vector3,0,3;Radius,float,0,3;Type,HapticEffectType,0,3;WaveformData,BinaryString,0,2
Hat|Accoutrement|
HeightmapImporterService|Instance|
HiddenSurfaceRemovalAsset|Instance|HSRData,BinaryString,0,2;HSRMeshIdData,BinaryString,0,2
Highlight|Instance|Adornee,Instance,0,3;DepthMode,HighlightDepthMode,0,3;Enabled,bool,0,3;FillColor,Color3,0,3;FillTransparency,float,0,3;OutlineColor,Color3,0,3;OutlineTransparency,float,0,3
HingeConstraint|Constraint|ActuatorType,ActuatorType,70,3;AngularResponsiveness,float,71,3;AngularSpeed,float,71,3;AngularVelocity,float,72,3;CurrentAngle,float,51,7;LimitsEnabled,bool,70,3;LowerAngle,float,34,3;MotorMaxAcceleration,float,72,3;MotorMaxTorque,float,72,3;Radius,float,2,3;Restitution,float,34,3;ServoMaxTorque,float,71,3;SoftlockServoUponReachingTarget,bool,71,2;TargetAngle,float,71,3;UpperAngle,float,34,3
Hint|Message|
Hole|Feature|
HopperBin|BackpackItem|Active,bool,0,3;BinType,BinType,0,3
Humanoid|Instance|AutoJumpEnabled,bool,73,3;AutoRotate,bool,74,3;AutomaticScalingEnabled,bool,75,3;BreakJointsOnDeath,bool,3,3;CameraOffset,Vector3,0,1;CollisionType,HumanoidCollisionType,3,2;DisplayDistanceType,HumanoidDisplayDistanceType,0,3;DisplayName,string,0,3;EvaluateStateMachine,bool,3,3;FloorMaterial,Material,74,5;Health,float,75,1;HealthDisplayDistance,float,0,3;HealthDisplayType,HumanoidHealthDisplayType,0,3;Health_XML,float,75,2,Health;HipHeight,float,75,3;InternalBodyScale,Vector3,0,2;InternalHeadScale,float,0,2;Jump,bool,74,1;JumpHeight,float,73,3;JumpPower,float,73,3;MaxHealth,float,75,3;MaxSlopeAngle,float,75,3;MoveDirection,Vector3,74,5;NameDisplayDistance,float,0,3;NameOcclusion,NameOcclusion,0,3;PlatformStand,bool,74,1;RequiresNeck,bool,3,3;RigType,HumanoidRigType,0,3;RootPart,BasePart,0,7;SeatPart,BasePart,74,5;Sit,bool,74,1;TargetPoint,Vector3,74,1;UseJumpPower,bool,73,3;WalkSpeed,float,75,3;WalkToPart,BasePart,74,1;WalkToPoint,Vector3,74,1
HumanoidController|Controller|
HumanoidDescription|Instance|BackAccessory,string,76,1;BodyTypeScale,float,77,3;ClimbAnimation,int64,15,3;DepthScale,float,77,3;EmotesDataInternal,string,0,2;EquippedEmotesDataInternal,string,0,2;Face,int64,78,3;FaceAccessory,string,76,1;FallAnimation,int64,15,3;FrontAccessory,string,76,1;GraphicTShirt,int64,79,3;HairAccessory,string,76,1;HatAccessory,string,76,1;Head,int64,78,1;HeadColor,Color3,80,1;HeadScale,float,77,3;HeightScale,float,77,3;IdleAnimation,int64,15,3;JumpAnimation,int64,15,3;LeftArm,int64,78,1;LeftArmColor,Color3,80,1;LeftLeg,int64,78,1;LeftLegColor,Color3,80,1;MoodAnimation,int64,15,3;NeckAccessory,string,76,1;Pants,int64,79,3;ProportionScale,float,77,3;RightArm,int64,78,1;RightArmColor,Color3,80,1;RightLeg,int64,78,1;RightLegColor,Color3,80,1;RunAnimation,int64,15,3;Shirt,int64,79,3;ShouldersAccessory,string,76,1;StaticFacialAnimation,bool,15,3;SwimAnimation,int64,15,3;Torso,int64,78,1;TorsoColor,Color3,80,1;UseAvatarSettings,bool,0,3;WaistAccessory,string,76,1;WalkAnimation,int64,15,3;WidthScale,float,77,3
HumanoidRigDescription|Instance|Chest,Instance,53,3;ChestRangeMax,Vector3,55,3;ChestRangeMin,Vector3,55,3;ChestSize,float,56,3;ChestTposeAdjustment,CFrame,54,3;HeadBase,Instance,53,3;HeadBaseRangeMax,Vector3,55,3;HeadBaseRangeMin,Vector3,55,3;HeadBaseSize,float,56,3;HeadBaseTposeAdjustment,CFrame,54,3;LeftAnkle,Instance,53,3;LeftAnkleRangeMax,Vector3,55,3;LeftAnkleRangeMin,Vector3,55,3;LeftAnkleSize,float,56,3;LeftAnkleTposeAdjustment,CFrame,54,3;LeftClavicle,Instance,53,3;LeftClavicleRangeMax,Vector3,55,3;LeftClavicleRangeMin,Vector3,55,3;LeftClavicleSize,float,56,3;LeftClavicleTposeAdjustment,CFrame,54,3;LeftElbow,Instance,53,3;LeftElbowRangeMax,Vector3,55,3;LeftElbowRangeMin,Vector3,55,3;LeftElbowSize,float,56,3;LeftElbowTposeAdjustment,CFrame,54,3;LeftHip,Instance,53,3;LeftHipRangeMax,Vector3,55,3;LeftHipRangeMin,Vector3,55,3;LeftHipSize,float,56,3;LeftHipTposeAdjustment,CFrame,54,3;LeftKnee,Instance,53,3;LeftKneeRangeMax,Vector3,55,3;LeftKneeRangeMin,Vector3,55,3;LeftKneeSize,float,56,3;LeftKneeTposeAdjustment,CFrame,54,3;LeftShoulder,Instance,53,3;LeftShoulderRangeMax,Vector3,55,3;LeftShoulderRangeMin,Vector3,55,3;LeftShoulderSize,float,56,3;LeftShoulderTposeAdjustment,CFrame,54,3;LeftToeBase,Instance,53,3;LeftToeBaseRangeMax,Vector3,55,3;LeftToeBaseRangeMin,Vector3,55,3;LeftToeBaseSize,float,56,3;LeftToeBaseTposeAdjustment,CFrame,54,3;LeftWrist,Instance,53,3;LeftWristRangeMax,Vector3,55,3;LeftWristRangeMin,Vector3,55,3;LeftWristSize,float,56,3;LeftWristTposeAdjustment,CFrame,54,3;Neck,Instance,53,3;NeckRangeMax,Vector3,55,3;NeckRangeMin,Vector3,55,3;NeckSize,float,56,3;NeckTposeAdjustment,CFrame,54,3;OriginOffset,CFrame,0,3;RightAnkle,Instance,53,3;RightAnkleRangeMax,Vector3,55,3;RightAnkleRangeMin,Vector3,55,3;RightAnkleSize,float,56,3;RightAnkleTposeAdjustment,CFrame,54,3;RightClavicle,Instance,53,3;RightClavicleRangeMax,Vector3,55,3;RightClavicleRangeMin,Vector3,55,3;RightClavicleSize,float,56,3;RightClavicleTposeAdjustment,CFrame,54,3;RightElbow,Instance,53,3;RightElbowRangeMax,Vector3,55,3;RightElbowRangeMin,Vector3,55,3;RightElbowSize,float,56,3;RightElbowTposeAdjustment,CFrame,54,3;RightHip,Instance,53,3;RightHipRangeMax,Vector3,55,3;RightHipRangeMin,Vector3,55,3;RightHipSize,float,56,3;RightHipTposeAdjustment,CFrame,54,3;RightKnee,Instance,53,3;RightKneeRangeMax,Vector3,55,3;RightKneeRangeMin,Vector3,55,3;RightKneeSize,float,56,3;RightKneeTposeAdjustment,CFrame,54,3;RightShoulder,Instance,53,3;RightShoulderRangeMax,Vector3,55,3;RightShoulderRangeMin,Vector3,55,3;RightShoulderSize,float,56,3;RightShoulderTposeAdjustment,CFrame,54,3;RightToeBase,Instance,53,3;RightToeBaseRangeMax,Vector3,55,3;RightToeBaseRangeMin,Vector3,55,3;RightToeBaseSize,float,56,3;RightToeBaseTposeAdjustment,CFrame,54,3;RightWrist,Instance,53,3;RightWristRangeMax,Vector3,55,3;RightWristRangeMin,Vector3,55,3;RightWristSize,float,56,3;RightWristTposeAdjustment,CFrame,54,3;Root,Instance,53,3;RootRangeMax,Vector3,55,3;RootRangeMin,Vector3,55,3;RootSize,float,56,3;RootTposeAdjustment,CFrame,54,3;Spine,Instance,53,3;SpineRangeMax,Vector3,55,3;SpineRangeMin,Vector3,55,3;SpineSize,float,56,3;SpineTposeAdjustment,CFrame,54,3;Waist,Instance,53,3;WaistRangeMax,Vector3,55,3;WaistRangeMin,Vector3,55,3;WaistSize,float,56,3;WaistTposeAdjustment,CFrame,54,3
IKControl|Instance|ChainRoot,Instance,3,3;Enabled,bool,3,3;EndEffector,Instance,3,3;EndEffectorOffset,CFrame,3,3;Offset,CFrame,3,3;Pole,Instance,3,3;Priority,int,3,3;SmoothTime,float,3,3;Target,Instance,3,3;Type,IKControlType,3,3;Weight,float,3,3
ImageButton|GuiButton|HoverImage,ContentId,16,3;HoverImageContent,Content,16,1;Image,ContentId,16,3;ImageColor3,Color3,16,3;ImageContent,Content,16,1;ImageRectOffset,Vector2,16,3;ImageRectSize,Vector2,16,3;ImageTransparency,float,16,3;IsLoaded,bool,16,5;LocalizedImageContent,Content,16,1;PressedImage,ContentId,16,3;PressedImageContent,Content,16,1;ResampleMode,ResamplerMode,16,3;ScaleType,ScaleType,16,3;SliceCenter,Rect,16,3;SliceScale,float,16,3;TileSize,UDim2,16,3
ImageHandleAdornment|HandleAdornment|DoubleSided,bool,0,2;Image,ContentId,0,3;ImageContent,Content,0,1;Size,Vector2,0,3
ImageLabel|GuiLabel|Image,ContentId,16,3;ImageColor3,Color3,16,3;ImageContent,Content,16,1;ImageRectOffset,Vector2,16,3;ImageRectSize,Vector2,16,3;ImageTransparency,float,16,3;IsLoaded,bool,16,5;LocalizedImageContent,Content,16,1;ResampleMode,ResamplerMode,16,3;ScaleType,ScaleType,16,3;SliceCenter,Rect,16,3;SliceScale,float,16,3;TileSize,UDim2,16,3
InputAction|Instance|DisplayName,string,81,3;Enabled,bool,3,3;PreferredBinding,InputBinding,0,7;Type,InputActionType,3,3
InputActionLabel|GuiObject|FontFace,Font,82,3;ImageColor3,Color3,16,3;ImageTransparency,float,16,3;InputAction,InputAction,0,3;ResolvedImageContent,Content,0,5;ResolvedText,string,0,5;TextColor3,Color3,82,3;TextSize,float,82,3;TextTransparency,float,82,3;TextWrapped,bool,82,3;TextXAlignment,TextXAlignment,82,3;TextYAlignment,TextYAlignment,82,3
InputBinding|Instance|Backward,KeyCode,83,3;ClampMagnitudeToOne,bool,83,3;Deadzone,NumberRange,3,3;DisplayImage,Content,81,1;DisplayName,string,81,3;Down,KeyCode,83,3;Forward,KeyCode,83,3;KeyCode,KeyCode,3,3;Left,KeyCode,83,3;PointerIndex,int,3,3;PressedThreshold,float,3,3;PrimaryModifier,KeyCode,3,3;ReleasedThreshold,float,3,3;ResponseCurve,float,3,3;Right,KeyCode,83,3;Scale,float,3,3;SecondaryModifier,KeyCode,3,3;Type,InputBindingType,3,3;UIButton,GuiButton,3,3;UIModifier,GuiButton,3,3;Up,KeyCode,83,3;Vector2Scale,Vector2,3,3;Vector3Scale,Vector3,3,3
InputContext|Instance|Enabled,bool,3,3;Priority,int,3,3;Sink,bool,3,3
Instance|Object|Archivable,bool,3,1;AttributesSerialize,BinaryString,0,2;Capabilities,SecurityCapabilities,24,1;DefinesCapabilities,bool,24,2;Name,string,0,3;Parent,Instance,0,1;Sandboxed,bool,24,1;SerializedOverrides,BinaryString,0,2;SourceAssetId,int64,0,2;UniqueId,UniqueId,0,1
InstanceAdornment|GuiBase3d|Adornee,Instance,0,3
IntConstrainedValue|ValueBase|MaxValue,int64,0,3;MinValue,int64,0,3;Value,int64,0,1;value,int64,0,2,Value
IntValue|ValueBase|Value,int64,0,3
InternalSyncItem|Instance|AutoSync,bool,0,3;Enabled,bool,0,3;Path,string,0,3;Target,Instance,0,1
IntersectOperation|PartOperation|
JointInstance|Instance|Active,bool,3,5;C0,CFrame,0,3;C1,CFrame,0,3;Enabled,bool,3,3;Part0,BasePart,0,3;Part1,BasePart,0,3
Keyframe|Instance|Time,float,0,3
KeyframeMarker|Instance|Value,string,0,3
KeyframeSequence|AnimationClip|AuthoredHipHeight,float,0,2
LayerCollector|GuiBase2d|Enabled,bool,0,3;InputSinkEnabled,RolloutState,0,3;ResetOnSpawn,bool,0,3;ZIndexBehavior,ZIndexBehavior,0,3
Light|Instance|Brightness,float,2,3;Color,Color3,2,3;Enabled,bool,2,3;Shadows,bool,2,3
LineForce|Constraint|ApplyAtCenterOfMass,bool,84,3;InverseSquareLaw,bool,84,3;Magnitude,float,84,3;MaxForce,float,84,3;ReactionForceEnabled,bool,84,3
LineHandleAdornment|HandleAdornment|Length,float,0,3;Thickness,float,0,3
LinearVelocity|Constraint|ForceLimitMode,ForceLimitMode,34,3;ForceLimitsEnabled,bool,85,3;LineDirection,Vector3,86,3;LineVelocity,float,86,3;MaxAxesForce,Vector3,34,3;MaxForce,float,34,3;MaxPlanarAxesForce,Vector2,34,3;PlaneVelocity,Vector2,87,3;PrimaryTangentAxis,Vector3,87,3;ReactionForceEnabled,bool,85,3;RelativeTo,ActuatorRelativeTo,85,3;SecondaryTangentAxis,Vector3,87,3;VectorVelocity,Vector3,88,3;VelocityConstraintMode,VelocityConstraintMode,85,3
LocalScript|Script|
LocalizationTable|Instance|Contents,string,3,2;SourceLocaleId,string,52,3
LuaSourceContainer|Instance|ScriptGuid,string,0,2
MakeupDescription|Instance|AssetId,int64,0,3;Instance,Instance,0,3;MakeupType,MakeupType,0,3;Order,int,0,3
ManualGlue|ManualSurfaceJointInstance|
ManualSurfaceJointInstance|JointInstance|
ManualWeld|ManualSurfaceJointInstance|
MarkerCurve|Instance|Length,int,0,7;ValuesAndTimes,BinaryString,0,2
MaterialVariant|Instance|AlphaMode,AlphaMode,2,3;BaseMaterial,Material,2,3;ColorMap,ContentId,2,3;ColorMapContent,Content,2,1;CustomPhysicalProperties,PhysicalProperties,89,3;EmissiveMaskContent,Content,2,1;EmissiveStrength,float,2,3;EmissiveTint,Color3,2,3;MaterialPattern,MaterialPattern,2,3;MetalnessMap,ContentId,2,3;MetalnessMapContent,Content,2,1;NormalMap,ContentId,2,3;NormalMapContent,Content,2,1;RoughnessMap,ContentId,2,3;RoughnessMapContent,Content,2,1;StudsPerTile,float,2,3;TexturePack,ContentId,90,2
MemoryStoreService|Instance|
MeshPart|TriangleMeshPart|DoubleSided,bool,2,3;HasJointOffset,bool,2,2;HasSkinnedMesh,bool,2,2;InitialSize,Vector3,0,2;JointOffset,Vector3,0,2;MeshContent,Content,2,1;MeshId,ContentId,2,3;PhysicsData,BinaryString,0,2;RenderFidelity,RenderFidelity,2,3;TextureContent,Content,2,1;TextureID,ContentId,2,3;VertexCount,int,2,2
Message|Instance|Text,string,2,3
Model|PVInstance|ExplorerIconContent,Content,2,1;LevelOfDetail,ModelLevelOfDetail,2,3;ModelMeshCFrame,CFrame,0,2;ModelMeshSize,Vector3,0,2;ModelStreamingMode,ModelStreamingMode,3,3;NeedsPivotMigration,bool,0,2;PrimaryPart,BasePart,41,3;ScaleFactor,float,41,2;WorldPivot,CFrame,41,1
ModuleScript|LuaSourceContainer|LinkedSource,ContentId,0,2;Source,ProtectedString,0,3
Motor|JointInstance|CurrentAngle,float,0,1;DesiredAngle,float,0,3;MaxVelocity,float,0,3
Motor6D|Motor|
MotorFeature|Feature|
NegateOperation|PartOperation|PreviousOperation,NegateOperationHiddenHistory,0,2
NoCollisionConstraint|Instance|Enabled,bool,3,3;Part0,BasePart,91,3;Part1,BasePart,91,3
Noise|Instance|NoiseType,NoiseType,0,3;Seed,int,0,3
NonReplicatedCSGDictionaryService|FlyweightService|
NumberPose|PoseBase|Value,double,0,3
NumberValue|ValueBase|Value,double,0,3
Object|<<<ROOT>>>|ClassName,string,0,5
ObjectValue|ValueBase|Value,Instance,0,3
OperationGraph|Instance|
PVAdornment|GuiBase3d|Adornee,PVInstance,0,3
PVInstance|Instance|
Pants|Clothing|PantsTemplate,ContentId,2,3;PantsTemplateContent,Content,2,1
ParabolaAdornment|PVAdornment|
Part|FormFactorPart|Shape,PartType,36,1;shape,PartType,36,2,Shape
PartAdornment|GuiBase3d|Adornee,BasePart,0,3
PartOperation|TriangleMeshPart|AssetId,ContentId,0,2;ChildData,BinaryString,0,2;ComponentIndex,int,0,2;FormFactor,FormFactor,0,2;InitialSize,Vector3,0,2;MeshData,BinaryString,0,2;OffCentered,bool,0,2;PhysicsData,BinaryString,0,2;RenderFidelity,RenderFidelity,2,3;SmoothingAngle,float,2,3;TriangleCount,int,0,3;UsePartColor,bool,0,3
PartOperationAsset|Instance|ChildData,BinaryString,0,2;MeshData,BinaryString,0,2
ParticleEmitter|Instance|Acceleration,Vector3,92,3;Brightness,float,2,3;Color,ColorSequence,2,3;Drag,float,93,3;EmissionDirection,NormalId,27,3;Enabled,bool,27,3;FlipbookBlendFrames,bool,94,3;FlipbookFramerate,NumberRange,94,3;FlipbookIncompatible,string,94,3;FlipbookLayout,ParticleFlipbookLayout,94,3;FlipbookMode,ParticleFlipbookMode,94,3;FlipbookSizeX,int,94,3;FlipbookSizeY,int,94,3;FlipbookStartRandom,bool,94,3;Lifetime,NumberRange,27,3;LightEmission,float,2,3;LightInfluence,float,2,3;LockedToPart,bool,93,3;Orientation,ParticleOrientation,2,3;Rate,float,27,3;RotSpeed,NumberRange,27,3;Rotation,NumberRange,27,3;Shape,ParticleEmitterShape,95,3;ShapeInOut,ParticleEmitterShapeInOut,95,3;ShapePartial,float,95,3;ShapeStyle,ParticleEmitterShapeStyle,95,3;Size,NumberSequence,2,3;Speed,NumberRange,27,3;SpreadAngle,Vector2,27,3;Squash,NumberSequence,2,3;Texture,ContentId,2,3;TextureContent,Content,2,1;TimeScale,float,93,3;Transparency,NumberSequence,2,3;VelocityInheritance,float,93,3;WindAffectsDrag,bool,93,3;ZOffset,float,2,3
ParticleEmitter2D|Instance|Acceleration,Vector2,92,3;Blend,float,2,3;Brightness,float,2,3;Color,ColorSequence,2,3;Drag,float,92,3;EmissionAngle,float,27,3;EmissionMode,ParticleEmitter2DEmissionMode,27,3;EmissionOffset,Vector2,27,3;EmissionSpread,Vector2,27,3;Enabled,bool,27,3;FlipbookBlendFrames,bool,94,3;FlipbookFramerate,NumberRange,94,3;FlipbookLayout,ParticleFlipbookLayout,94,3;FlipbookMode,ParticleFlipbookMode,94,3;FlipbookSizeX,int,94,3;FlipbookSizeY,int,94,3;FlipbookStartRandom,bool,94,3;Lifetime,NumberRange,27,3;LightInfluence,float,2,3;LockedToParent,bool,93,3;Rate,float,27,3;RotSpeed,NumberRange,27,3;Rotation,NumberRange,27,3;Size,NumberSequence,2,3;Speed,NumberRange,27,3;SpreadAngle,float,27,3;Squash,NumberSequence,2,3;TextureContent,Content,2,1;TimeScale,float,93,3;Transparency,NumberSequence,2,3;ZIndex,int,2,3
Path2D|GuiBase|Closed,bool,0,3;Color3,Color3,0,3;PropertiesSerialize,BinaryString,0,2;SelectedControlPoint,int,96,1;SelectedControlPointData,Path2DControlPoint,96,1;Thickness,float,0,3;Transparency,float,0,3;Visible,bool,0,3;ZIndex,int,0,3
Path3D|Instance|
PathfindingLink|Instance|Attachment0,Attachment,0,3;Attachment1,Attachment,0,3;IsBidirectional,bool,0,3;Label,string,0,3
PathfindingModifier|Instance|Label,string,0,3;PassThrough,bool,0,3
PhysicsActivitySensor|SensorBase|Active,bool,19,7;Position,Vector3,46,1;Size,Vector3,46,1
PitchShiftSoundEffect|SoundEffect|Octave,float,5,3
Plane|PlaneConstraint|
PlaneConstraint|Constraint|
Player|Instance|AccountAge,int,0,5;AgeChecked,AgeCheckStatus,0,1;AutoJumpEnabled,bool,0,3;CameraMaxZoomDistance,float,44,3;CameraMinZoomDistance,float,44,3;CameraMode,CameraMode,44,3;CanLoadCharacterAppearance,bool,3,1;Character,Model,0,3;CharacterAppearance,string,0,2;CharacterAppearanceId,int64,0,3;DevCameraOcclusionMode,DevCameraOcclusionMode,44,3;DevComputerCameraMode,DevComputerCameraMovementMode,44,3;DevComputerMovementMode,DevComputerMovementMode,74,3;DevEnableMouseLock,bool,44,3;DevTouchCameraMode,DevTouchCameraMovementMode,44,3;DevTouchMovementMode,DevTouchMovementMode,74,3;DeviceTrustLevel,PlayerDeviceTrustLevel,0,5;DisplayName,string,0,1;FollowUserId,int64,0,7;FrustumStreaming,FrustumStreamingMode,0,1;HasRobloxSubscription,bool,0,1;HasVerifiedBadge,bool,0,1;HealthDisplayDistance,float,44,3;InputLatency,int,0,3;MembershipType,MembershipType,0,5;NameDisplayDistance,float,44,3;Neutral,bool,97,3;RawJoinData,BinaryString,0,2;ReplicationFocus,Instance,0,3;RespawnLocation,SpawnLocation,0,3;Team,Team,97,3;TeamColor,BrickColor,97,3;TeleportedIn,bool,0,2;ThirdPartyTextChatRestrictionStatus,ChatRestrictionStatus,0,7;User,User,0,1;UserId,int64,0,1
PluginAction|Instance|ActionId,string,0,5;AllowBinding,bool,0,5;StatusTip,string,0,5;Text,string,0,1
PluginCapabilities|Instance|Manifest,string,0,3
PointLight|Light|Range,float,2,3
Pose|PoseBase|CFrame,CFrame,0,3
PoseBase|Instance|EasingDirection,PoseEasingDirection,0,3;EasingStyle,PoseEasingStyle,0,3;Weight,float,0,3
PostEffect|Instance|Enabled,bool,5,3
PrismaticConstraint|SlidingBallConstraint|
ProceduralModel|Model|Dirty,bool,3,2;GenerationError,string,3,7;Generator,ModuleScript,3,3;Size,Vector3,1,3
ProximityPrompt|Instance|ActionText,string,0,3;AutoLocalize,bool,52,3;ClickablePrompt,bool,0,3;Enabled,bool,0,3;Exclusivity,ProximityPromptExclusivity,0,3;GamepadKeyCode,KeyCode,0,3;HoldDuration,float,0,3;KeyboardKeyCode,KeyCode,0,3;MaxActivationDistance,float,0,3;MaxIndicatorDistance,float,0,3;ObjectText,string,0,3;RequiresLineOfSight,bool,0,3;RootLocalizationTable,LocalizationTable,52,3;Style,ProximityPromptStyle,0,3;UIOffset,Vector2,0,3
ProximityPromptService|Instance|Enabled,bool,0,3;MaxIndicatorsVisible,int,0,3;MaxPromptsVisible,int,0,3
PyramidHandleAdornment|HandleAdornment|DoubleSided,bool,0,2;Height,float,0,3;Shading,AdornShading,0,3;Sides,int,0,3;Size,float,0,3
RTAnimationTracker|Instance|
RayValue|ValueBase|Value,Ray,0,1
RealtimeMedia|Instance|AudioInputActive,bool,0,7;ForwardInput,bool,0,3;IsConnected,bool,0,7;IsConnectionWeak,bool,0,7
ReflectionMetadata|Instance|
ReflectionMetadataCallbacks|Instance|
ReflectionMetadataClass|ReflectionMetadataItem|ExplorerImageIndex,int,98,3;ExplorerOrder,int,98,3;Insertable,bool,98,3;PreferredParent,string,98,3;ServiceVisibility,ServiceVisibility,98,2
ReflectionMetadataClasses|Instance|
ReflectionMetadataEnum|ReflectionMetadataItem|
ReflectionMetadataEnumItem|ReflectionMetadataItem|
ReflectionMetadataEnums|Instance|
ReflectionMetadataEvents|Instance|
ReflectionMetadataFunctions|Instance|
ReflectionMetadataItem|Instance|Browsable,bool,98,3;ClassCategory,string,98,3;ClientOnly,bool,98,3;Constraint,string,98,3;Deprecated,bool,98,3;EditingDisabled,bool,98,3;EditorType,string,98,3;FFlag,string,98,3;IsBackend,bool,98,3;PropertyOrder,int,98,3;ScriptContext,string,98,3;ServerOnly,bool,98,3;SliderScaling,string,98,3;UIMaximum,double,98,3;UIMinimum,double,98,3;UINumTicks,double,98,3
ReflectionMetadataMember|ReflectionMetadataItem|
ReflectionMetadataProperties|Instance|
ReflectionMetadataYieldFunctions|Instance|
RelativeGui|GuiObject|
RemoteEvent|BaseRemoteEvent|
RemoteFunction|Instance|
RenderingTest|Instance|CFrame,CFrame,99,3;ComparisonDiffThreshold,int,99,3;ComparisonMethod,RenderingTestComparisonMethod,99,3;ComparisonPsnrThreshold,float,99,3;Description,string,99,3;FieldOfView,float,99,3;PerfTest,bool,99,3;QualityAuto,bool,99,3;QualityLevel,int,99,3;RenderingTestFrameCount,int,99,3;ShouldSkip,bool,99,3;Ticket,string,99,3;Timeout,int,99,3
ReverbSoundEffect|SoundEffect|DecayTime,float,5,3;Density,float,5,3;Diffusion,float,5,3;DryLevel,float,5,3;WetLevel,float,5,3
RigidConstraint|Constraint|
RocketPropulsion|BodyMover|CartoonFactor,float,43,3;MaxSpeed,float,100,3;MaxThrust,float,100,3;MaxTorque,Vector3,7,3;Target,BasePart,43,3;TargetOffset,Vector3,43,3;TargetRadius,float,43,3;ThrustD,float,100,3;ThrustP,float,100,3;TurnD,float,7,3;TurnP,float,7,3
RodConstraint|Constraint|CurrentDistance,float,51,7;Length,float,101,3;LimitAngle0,float,34,3;LimitAngle1,float,34,3;LimitsEnabled,bool,101,3;Thickness,float,2,3
RopeConstraint|Constraint|CurrentDistance,float,51,7;Length,float,102,3;Restitution,float,102,3;Thickness,float,2,3;WinchEnabled,bool,102,3;WinchForce,float,103,3;WinchResponsiveness,float,103,3;WinchSpeed,float,103,3;WinchTarget,float,103,3
Rotate|JointInstance|
RotateP|DynamicRotate|
RotateV|DynamicRotate|
RotationCurve|Instance|Length,int,0,7;ValuesAndTimes,BinaryString,0,2
ScreenGui|LayerCollector|ClipToDeviceSafeArea,bool,2,3;DisplayOrder,int,0,3;IgnoreGuiInset,bool,0,1;SafeAreaCompatibility,SafeAreaCompatibility,2,3;ScreenInsets,ScreenInsets,2,3
Script|BaseScript|Source,ProtectedString,0,3
ScrollingFrame|GuiObject|AbsoluteCanvasSize,Vector2,104,7;AbsoluteWindowSize,Vector2,104,7;AutomaticCanvasSize,AutomaticSize,104,3;BottomImage,ContentId,104,3;BottomImageContent,Content,104,1;CanvasPosition,Vector2,104,3;CanvasSize,UDim2,104,3;ElasticBehavior,ElasticBehavior,104,3;HorizontalScrollBarInset,ScrollBarInset,104,3;MidImage,ContentId,104,3;MidImageContent,Content,104,1;ScrollBarImageColor3,Color3,104,3;ScrollBarImageTransparency,float,104,3;ScrollBarThickness,int,104,3;ScrollingDirection,ScrollingDirection,104,3;ScrollingEnabled,bool,104,3;TopImage,ContentId,104,3;TopImageContent,Content,104,1;VerticalScrollBarInset,ScrollBarInset,104,3;VerticalScrollBarPosition,VerticalScrollBarPosition,104,3
Seat|Part|Disabled,bool,74,3;Occupant,Humanoid,74,5
SelectionBox|InstanceAdornment|LineThickness,float,2,3;StudioSelectionBox,bool,2,2;SurfaceColor3,Color3,2,3;SurfaceTransparency,float,2,3
SelectionLasso|GuiBase3d|Humanoid,Humanoid,0,3
SelectionPartLasso|SelectionLasso|Part,BasePart,0,3
SelectionPointLasso|SelectionLasso|Point,Vector3,0,3
SelectionSphere|PVAdornment|SurfaceColor3,Color3,2,3;SurfaceTransparency,float,2,3
SensorBase|Instance|UpdateType,SensorUpdateType,67,3
Shirt|Clothing|ShirtTemplate,ContentId,2,3;ShirtTemplateContent,Content,2,1
ShirtGraphic|CharacterAppearance|Color3,Color3,2,3;Graphic,ContentId,2,3;TextureContent,Content,2,1
SkateboardController|Controller|Steer,float,105,5;Throttle,float,105,5
SkateboardPlatform|Part|Controller,SkateboardController,74,5;ControllingHumanoid,Humanoid,74,5;Steer,int,74,3;StickyWheels,bool,74,3;Throttle,int,74,3
Skin|CharacterAppearance|SkinColor,BrickColor,2,3
Sky|Instance|CelestialBodiesShown,bool,2,3;MoonAngularSize,float,2,3;MoonTextureContent,Content,2,1;MoonTextureId,ContentId,2,3;SkyboxBackContent,Content,2,1;SkyboxBk,ContentId,2,3;SkyboxDn,ContentId,2,3;SkyboxDownContent,Content,2,1;SkyboxFrontContent,Content,2,1;SkyboxFt,ContentId,2,3;SkyboxLeftContent,Content,2,1;SkyboxLf,ContentId,2,3;SkyboxOrientation,Vector3,2,3;SkyboxRightContent,Content,2,1;SkyboxRt,ContentId,2,3;SkyboxUp,ContentId,2,3;SkyboxUpContent,Content,2,1;StarCount,int,2,3;SunAngularSize,float,2,3;SunTextureContent,Content,2,1;SunTextureId,ContentId,2,3
SlidingBallConstraint|Constraint|ActuatorType,ActuatorType,106,3;CurrentPosition,float,51,7;LimitsEnabled,bool,106,3;LinearResponsiveness,float,71,3;LowerLimit,float,34,3;MotorMaxAcceleration,float,72,3;MotorMaxForce,float,72,3;Restitution,float,34,3;ServoMaxForce,float,71,3;Size,float,2,3;SoftlockServoUponReachingTarget,bool,71,2;Speed,float,71,3;TargetPosition,float,71,3;UpperLimit,float,34,3;Velocity,float,72,3
Smoke|Instance|Color,Color3,0,3;Enabled,bool,0,3;Opacity,float,0,1;RiseVelocity,float,0,1;Size,float,0,1;TimeScale,float,0,3;opacity_xml,float,0,2,Opacity;riseVelocity_xml,float,0,2,RiseVelocity;size_xml,float,0,2,Size
Snap|JointInstance|
Sound|Instance|AcousticSimulationEnabled,bool,107,3;AudioContent,Content,30,1;IsLoaded,bool,30,5;LoopRegion,NumberRange,31,3;Looped,bool,17,3;PlayOnRemove,bool,3,3;PlaybackLoudness,double,17,5;PlaybackRegion,NumberRange,31,3;PlaybackRegionsEnabled,bool,17,3;PlaybackSpeed,float,17,3;Playing,bool,17,3;RollOffMaxDistance,float,107,3;RollOffMinDistance,float,107,3;RollOffMode,RollOffMode,107,3;SoundGroup,SoundGroup,108,3;SoundId,ContentId,30,3;TimeLength,double,30,5;TimePosition,double,17,3;Volume,float,17,3
SoundEffect|Instance|Enabled,bool,5,3;Priority,int,5,3
SoundGroup|Instance|Volume,float,5,3
Sparkles|Instance|Enabled,bool,0,3;SparkleColor,Color3,0,3;TimeScale,float,0,3
SpawnLocation|Part|AllowTeamChangeOnTouch,bool,109,3;Duration,int,110,3;Enabled,bool,3,3;Neutral,bool,109,3;TeamColor,BrickColor,109,3
SpecialMesh|FileMesh|MeshType,MeshType,0,3
SphereHandleAdornment|HandleAdornment|DoubleSided,bool,0,2;Radius,float,0,3;Shading,AdornShading,0,3
SpotLight|Light|Angle,float,2,3;Face,NormalId,2,3;Range,float,2,3
SpringConstraint|Constraint|Coils,float,2,3;CurrentLength,float,51,7;Damping,float,111,3;FreeLength,float,111,3;LimitsEnabled,bool,111,3;MaxForce,float,111,3;MaxLength,float,34,3;MinLength,float,34,3;Radius,float,2,3;Stiffness,float,111,3;Thickness,float,2,3
StandalonePluginScripts|Instance|
StarterGear|Instance|Loaded,bool,3,5
StateMachineDefinition|Instance|NodeId,string,0,3
StateMachineTransitionDefinition|Instance|From,Instance,0,3;Priority,int,0,3;To,Instance,0,3;TransitionId,string,0,3
StringValue|ValueBase|Value,string,0,3
StudioAttachment|Instance|AutoHideParent,bool,0,3;IsArrowVisible,bool,0,3;Offset,Vector2,0,3;SourceAnchorPoint,Vector2,0,3;TargetAnchorPoint,Vector2,0,3
StudioCallout|Instance|
StyleBase|Instance|
StyleDerive|Instance|Priority,int,0,3;StyleSheet,StyleSheet,0,3
StyleLink|Instance|StyleSheet,StyleSheet,0,3
StyleQuery|Instance|ConditionsSerialize,BinaryString,0,2;IsActive,bool,3,7
StyleRule|StyleBase|Priority,int,0,3;PropertiesSerialize,BinaryString,0,2;PropertyTransitionsSerialize,BinaryString,0,2;Selector,string,0,3;SelectorError,string,0,5
StyleSheet|StyleBase|
SunRaysEffect|PostEffect|Intensity,float,5,3;Spread,float,5,3
SurfaceAppearance|Instance|AlphaMode,AlphaMode,2,3;Color,Color3,2,3;ColorMap,ContentId,2,3;ColorMapContent,Content,2,1;EmissiveMaskContent,Content,2,1;EmissiveStrength,float,2,3;EmissiveTint,Color3,2,3;MetalnessMap,ContentId,2,3;MetalnessMapContent,Content,2,1;NormalMap,ContentId,2,3;NormalMapContent,Content,2,1;ResampleMode,ResamplerMode,2,3;RoughnessMap,ContentId,2,3;RoughnessMapContent,Content,2,1;SurfaceSlot,int,0,3;TexturePack,ContentId,2,3;TexturePackContent,Content,2,1
SurfaceGui|SurfaceGuiBase|AlwaysOnTop,bool,0,3;Brightness,float,0,3;CanvasSize,Vector2,112,3;ClipsDescendants,bool,3,3;LightInfluence,float,0,3;MaxDistance,float,0,3;PixelsPerStud,float,112,3;SizingMode,SurfaceGuiSizingMode,112,3;ToolPunchThroughDistance,float,0,3;ZOffset,float,2,3
SurfaceGuiBase|LayerCollector|Active,bool,0,3;Adornee,Instance,0,3;Face,NormalId,0,3
SurfaceLight|Light|Angle,float,2,3;Face,NormalId,2,3;Range,float,2,3
SurfaceSelection|PartAdornment|TargetSurface,NormalId,0,3
SwimController|ControllerBase|AccelerationTime,float,8,3;PitchMaxTorque,float,6,3;PitchSpeedFactor,float,6,3;RollMaxTorque,float,6,3;RollSpeedFactor,float,6,3
Team|Instance|AutoAssignable,bool,0,3;TeamColor,BrickColor,0,3
TeleportOptions|Instance|ReservedServerAccessCode,string,0,2;ReservedServerId,string,0,3;ServerInstanceId,string,0,3;ShouldReserveServer,bool,0,2;VipServerId,string,0,3
TerrainDetail|Instance|ColorMap,ContentId,2,3;ColorMapContent,Content,2,1;EmissiveMaskContent,Content,2,1;EmissiveStrength,float,2,3;EmissiveTint,Color3,2,3;Face,TerrainFace,2,3;MaterialPattern,MaterialPattern,2,3;MetalnessMap,ContentId,2,3;MetalnessMapContent,Content,2,1;NormalMap,ContentId,2,3;NormalMapContent,Content,2,1;RoughnessMap,ContentId,2,3;RoughnessMapContent,Content,2,1;StudsPerTile,float,2,3;TexturePack,ContentId,90,2
TerrainRegion|Instance|SizeInCells,Vector3,0,5;SmoothGrid,BinaryString,0,2
TestService|Instance|AutoRuns,bool,113,3;Description,string,0,3;Enabled,bool,0,5;ErrorCount,int,114,7;ExecuteWithStudioRun,bool,67,3;IsPhysicsEnvironmentalThrottled,bool,113,3;IsSleepAllowed,bool,113,3;NumberOfPlayers,int,67,3;SimulateSecondsLag,double,67,3;TestCount,int,114,7;ThrottlePhysicsToRealtime,bool,113,3;Timeout,double,67,3;WarnCount,int,114,7
TextBox|GuiObject|ClearTextOnFocus,bool,0,3;ContentText,string,82,5;CursorPosition,int,0,1;FontFace,Font,82,3;LineHeight,float,82,3;LocalizationMatchIdentifier,string,82,2;LocalizationMatchedSourceText,string,82,2;MaxVisibleGraphemes,int,82,3;MultiLine,bool,0,3;OpenTypeFeatures,string,82,3;OpenTypeFeaturesError,string,82,7;PlaceholderColor3,Color3,82,3;PlaceholderText,string,82,3;RichText,bool,82,3;SelectionStart,int,0,1;ShowNativeInput,bool,0,3;Text,string,82,3;TextBounds,Vector2,82,5;TextColor3,Color3,82,3;TextDirection,TextDirection,82,3;TextEditable,bool,0,3;TextFits,bool,82,5;TextScaled,bool,82,3;TextSize,float,82,3;TextStrokeColor3,Color3,82,3;TextStrokeTransparency,float,82,3;TextTransparency,float,82,3;TextTruncate,TextTruncate,82,3;TextWrapped,bool,82,3;TextXAlignment,TextXAlignment,82,3;TextYAlignment,TextYAlignment,82,3
TextButton|GuiButton|ContentText,string,82,5;FontFace,Font,82,3;LineHeight,float,82,3;LocalizationMatchIdentifier,string,82,2;LocalizationMatchedSourceText,string,82,2;LocalizedText,string,0,6;MaxVisibleGraphemes,int,82,3;OpenTypeFeatures,string,82,3;OpenTypeFeaturesError,string,82,7;RichText,bool,82,3;Text,string,82,3;TextBounds,Vector2,82,5;TextColor3,Color3,82,3;TextDirection,TextDirection,82,3;TextFits,bool,82,5;TextScaled,bool,82,3;TextSize,float,82,3;TextStrokeColor3,Color3,82,3;TextStrokeTransparency,float,82,3;TextTransparency,float,82,3;TextTruncate,TextTruncate,82,3;TextWrapped,bool,82,3;TextXAlignment,TextXAlignment,82,3;TextYAlignment,TextYAlignment,82,3
TextChannel|Instance|AddPlayersOnJoin,bool,0,3;DirectChatRequester,Player,0,7
TextChannelWindow|GuiObject|FontFace,Font,2,3;Target,TextChannel,0,3;UseDefaultFont,bool,2,3
TextChatCommand|Instance|AutocompleteVisible,bool,3,3;Enabled,bool,3,3;PrimaryAlias,string,3,3;SecondaryAlias,string,3,3
TextChatMessageProperties|Instance|PrefixText,string,0,1;Text,string,0,1;Translation,string,0,1
TextDocument|Instance|TextContent,Content,0,1
TextGenerator|Instance|Seed,int,0,3;SystemPrompt,string,0,3;Temperature,float,0,3;TopP,float,0,3
TextLabel|GuiLabel|ContentText,string,82,5;FontFace,Font,82,3;LineHeight,float,82,3;LocalizationMatchIdentifier,string,82,2;LocalizationMatchedSourceText,string,82,2;LocalizedText,string,0,6;MaxVisibleGraphemes,int,82,3;OpenTypeFeatures,string,82,3;OpenTypeFeaturesError,string,82,7;RichText,bool,82,3;Text,string,82,3;TextBounds,Vector2,82,5;TextColor3,Color3,82,3;TextDirection,TextDirection,82,3;TextFits,bool,82,5;TextScaled,bool,82,3;TextSize,float,82,3;TextStrokeColor3,Color3,82,3;TextStrokeTransparency,float,82,3;TextTransparency,float,82,3;TextTruncate,TextTruncate,82,3;TextWrapped,bool,82,3;TextXAlignment,TextXAlignment,82,3;TextYAlignment,TextYAlignment,82,3
Texture|Decal|OffsetStudsU,float,2,3;OffsetStudsV,float,2,3;StudsPerTileU,float,2,3;StudsPerTileV,float,2,3
Tool|BackpackItem|CanBeDropped,bool,3,3;Enabled,bool,5,3;Grip,CFrame,1,3;ManualActivationOnly,bool,3,3;RequiresHandle,bool,3,3;ToolTip,string,2,3
Torque|Constraint|RelativeTo,ActuatorRelativeTo,14,3;Torque,Vector3,14,3
TorsionSpringConstraint|Constraint|Coils,float,2,3;CurrentAngle,float,51,7;Damping,float,111,3;LimitEnabled,bool,111,2;LimitsEnabled,bool,111,3;MaxAngle,float,34,3;MaxTorque,float,111,3;Radius,float,2,3;Restitution,float,34,3;Stiffness,float,111,3
TrackerStreamAnimation|Instance|
Trail|Instance|Attachment0,Attachment,0,3;Attachment1,Attachment,0,3;Brightness,float,2,3;Color,ColorSequence,2,3;Enabled,bool,27,3;FaceCamera,bool,2,3;Lifetime,float,27,3;LightEmission,float,2,3;LightInfluence,float,2,3;MaxLength,float,27,3;MinLength,float,27,3;Texture,ContentId,2,3;TextureContent,Content,2,1;TextureLength,float,2,3;TextureMode,TextureMode,2,3;Transparency,NumberSequence,2,3;WidthScale,NumberSequence,27,3
TremoloSoundEffect|SoundEffect|Depth,float,5,3;Duty,float,5,3;Frequency,float,5,3
TriangleMeshPart|BasePart|CollisionFidelity,CollisionFidelity,38,1;CollisionPrecision,float,38,1;FluidFidelity,FluidFidelity,3,1;FluidFidelityInternal,FluidFidelity,3,2;InertiaMigrated,bool,3,2;MeshSize,Vector3,0,5;UnscaledCofm,Vector3,3,2;UnscaledVolInertiaDiags,Vector3,3,2;UnscaledVolInertiaOffDiags,Vector3,3,2;UnscaledVolume,float,3,2
TrussPart|BasePart|Style,Style,36,1;style,Style,36,2,Style
Tween|TweenBase|Instance,Instance,0,5;TweenInfo,TweenInfo,0,5
TweenBase|Instance|PlaybackState,PlaybackState,3,7
UIAspectRatioConstraint|UIConstraint|AspectRatio,float,3,3;AspectType,AspectType,3,3;DominantAxis,DominantAxis,3,3
UIBase|Instance|
UIBlur|UIComponent|Color,Color3,2,3;Enabled,bool,0,3;Strength,UIBlurStrength,2,3;Transparency,float,2,3
UIComponent|UIBase|
UIConstraint|UIComponent|
UICorner|UIComponent|BottomLeftRadius,UDim,115,3;BottomRightRadius,UDim,115,3;CornerRadius,UDim,2,1;TopLeftRadius,UDim,115,3;TopRightRadius,UDim,115,3
UIDragDetector|UIComponent|ActivatedCursorIcon,ContentId,16,3;ActivatedCursorIconContent,Content,16,1;BoundingBehavior,UIDragDetectorBoundingBehavior,3,3;BoundingUI,GuiBase2d,3,3;CursorIcon,ContentId,16,3;CursorIconContent,Content,16,1;DragAxis,Vector2,58,3;DragRelativity,UIDragDetectorDragRelativity,3,3;DragRotation,float,59,3;DragSpace,UIDragDetectorDragSpace,3,3;DragStyle,UIDragDetectorDragStyle,3,3;DragUDim2,UDim2,59,3;Enabled,bool,3,3;MaxDragAngle,float,61,3;MaxDragTranslation,UDim2,61,3;MinDragAngle,float,61,3;MinDragTranslation,UDim2,61,3;ReferenceUIInstance,GuiObject,3,3;ResponseStyle,UIDragDetectorResponseStyle,3,3;Selectable,bool,3,3;SelectionModeDragSpeed,UDim2,3,3;SelectionModeRotateSpeed,float,3,3;UIDragSpeedAxisMapping,UIDragSpeedAxisMapping,3,3
UIFlexItem|UIComponent|FlexMode,UIFlexMode,2,3;GrowRatio,float,2,3;ItemLineAlignment,ItemLineAlignment,2,3;ShrinkRatio,float,2,3
UIGradient|UIComponent|Color,ColorSequence,2,3;Enabled,bool,2,3;Offset,Vector2,2,3;Rotation,float,2,3;Scale,float,2,3;TileMode,GradientTileMode,2,3;Transparency,NumberSequence,2,3;Type,GradientType,2,3
UIGridLayout|UIGridStyleLayout|AbsoluteCellCount,Vector2,0,5;AbsoluteCellSize,Vector2,0,5;CellPadding,UDim2,2,3;CellSize,UDim2,2,3;FillDirectionMaxCells,int,3,3;StartCorner,StartCorner,3,3
UIGridStyleLayout|UILayout|AbsoluteContentSize,Vector2,0,5;FillDirection,FillDirection,3,3;HorizontalAlignment,HorizontalAlignment,116,3;SortOrder,SortOrder,3,3;VerticalAlignment,VerticalAlignment,116,3
UILayout|UIComponent|
UIListLayout|UIGridStyleLayout|HorizontalFlex,UIFlexAlignment,116,3;ItemLineAlignment,ItemLineAlignment,116,3;Padding,UDim,2,3;VerticalFlex,UIFlexAlignment,116,3;Wraps,bool,3,3
UIPadding|UIComponent|PaddingBottom,UDim,3,3;PaddingLeft,UDim,3,3;PaddingRight,UDim,3,3;PaddingTop,UDim,3,3
UIPageLayout|UIGridStyleLayout|Animated,bool,2,3;Circular,bool,2,3;CurrentPage,GuiObject,0,7;EasingDirection,EasingDirection,2,3;EasingStyle,EasingStyle,2,3;GamepadInputEnabled,bool,46,3;Padding,UDim,2,3;ScrollWheelInputEnabled,bool,46,3;TouchInputEnabled,bool,46,3;TweenTime,float,2,3
UIScale|UIComponent|Scale,float,3,3
UIShadow|UIComponent|BlurRadius,UDim,2,3;Color,Color3,2,3;Enabled,bool,0,3;Inset,bool,2,3;Mode,ApplyShadowMode,2,3;Offset,UDim2,2,3;ShowBehindParent,bool,2,3;Spread,UDim2,2,3;Transparency,float,2,3;ZIndex,int,2,3
UISizeConstraint|UIConstraint|MaxSize,Vector2,3,3;MinSize,Vector2,3,3
UIStroke|UIComponent|ApplyStrokeMode,ApplyStrokeMode,2,3;BorderOffset,UDim,2,3;BorderStrokePosition,BorderStrokePosition,2,3;Color,Color3,2,3;Enabled,bool,0,3;LineJoinMode,LineJoinMode,2,3;StrokeSizingMode,StrokeSizingMode,2,3;Thickness,float,2,3;Transparency,float,2,3;ZIndex,int,2,3
UITableLayout|UIGridStyleLayout|FillEmptySpaceColumns,bool,2,3;FillEmptySpaceRows,bool,2,3;MajorAxis,TableMajorAxis,3,3;Padding,UDim2,2,3
UITextSizeConstraint|UIConstraint|MaxTextSize,int,3,3;MinTextSize,int,3,3
UnionOperation|PartOperation|
UniversalConstraint|Constraint|LimitsEnabled,bool,117,3;MaxAngle,float,34,3;Radius,float,2,3;Restitution,float,34,3
UnreliableRemoteEvent|BaseRemoteEvent|
ValueBase|Instance|
ValueCurve|Instance|Length,int,0,7;ValueType,string,0,7;ValuesAndTimes,BinaryString,0,2
Vector3Curve|Instance|
Vector3Value|ValueBase|Value,Vector3,0,3
VectorForce|Constraint|ApplyAtCenterOfMass,bool,118,3;Force,Vector3,118,3;RelativeTo,ActuatorRelativeTo,118,3
VehicleController|Controller|
VehicleSeat|BasePart|AreHingesDetected,int,74,5;Disabled,bool,74,3;HeadsUpDisplay,bool,74,3;MaxSpeed,float,74,3;Occupant,Humanoid,74,5;Steer,int,74,3;SteerFloat,float,74,3;Throttle,int,74,3;ThrottleFloat,float,74,3;Torque,float,74,3;TurnSpeed,float,74,3
VelocityMotor|JointInstance|CurrentAngle,float,0,3;DesiredAngle,float,0,3;Hole,Hole,0,3;MaxVelocity,float,0,3
VideoDeviceInput|Instance|Active,bool,0,3;CameraId,string,0,3;CaptureQuality,VideoDeviceCaptureQuality,0,3;IsReady,bool,0,7
VideoDisplay|GuiObject|ResampleMode,ResamplerMode,119,3;ScaleType,ScaleType,119,3;TileSize,UDim2,119,3;VideoColor3,Color3,119,3;VideoRectOffset,Vector2,119,3;VideoRectSize,Vector2,119,3;VideoTransparency,float,119,3
VideoFrame|GuiObject|InternalVideoUsage,InternalVideoUsage,119,2;IsLoaded,bool,119,5;Looped,bool,119,3;MaximumResolution,VideoSampleSize,119,2;Playing,bool,119,3;Resolution,Vector2,119,5;RollOffMaxDistance,float,119,3;RollOffMinDistance,float,119,3;RollOffMode,RollOffMode,119,3;TimeLength,double,119,5;TimePosition,double,119,3;Video,ContentId,119,3;VideoContent,Content,119,1;Volume,float,119,3
VideoPlayer|Instance|InternalVideoUsage,InternalVideoUsage,17,2;IsLoaded,bool,30,5;IsPlaying,bool,17,5;Looping,bool,17,3;MaximumResolution,VideoSampleSize,17,2;PlaybackSpeed,float,17,3;Resolution,Vector2,30,5;TimeLength,double,30,5;TimePosition,double,17,3;VideoContent,Content,30,1;Volume,float,5,3
ViewportCamera|Camera|
ViewportFrame|GuiObject|Ambient,Color3,2,3;CameraCFrame,CFrame,0,2;CameraFieldOfView,float,0,2;CurrentCamera,Camera,0,1;ImageColor3,Color3,16,3;ImageTransparency,float,16,3;LightColor,Color3,2,3;LightDirection,Vector3,2,3
VirtualInputManager|Instance|
VisualizationMode|Instance|Enabled,bool,5,3;Title,string,5,3;ToolTip,string,5,3
VisualizationModeCategory|Instance|Enabled,bool,5,3;Title,string,5,3
WedgePart|FormFactorPart|
Weld|JointInstance|
WeldConstraint|Instance|Active,bool,3,7;CFrame0,CFrame,91,2;Enabled,bool,3,1;Part0,BasePart,91,1;Part0Internal,BasePart,91,2;Part1,BasePart,91,1;Part1Internal,BasePart,91,2;State,int,3,2
Wire|Instance|Connected,bool,120,7;SourceInstance,Instance,120,3;SourceName,string,120,3;TargetInstance,Instance,120,3;TargetName,string,120,3
WireframeHandleAdornment|HandleAdornment|Scale,Vector3,0,3;Thickness,float,0,3
WorkspaceAnnotation|Annotation|
WorldModel|WorldRoot|UseWorkspaceCollisionGroups,bool,3,3
WorldRoot|Model|AutoSimulate,bool,3,2;CollisionGroupData,BinaryString,3,2;GravityDirection,Vector3,3,2;SimulationRate,float,3,2;Wind,float,121,2;WindDirection,Vector3,121,2
WrapDeformer|BaseWrap|
WrapLayer|BaseWrap|AutoSkin,WrapLayerAutoSkin,3,3;BindOffset,CFrame,122,3;Enabled,bool,3,3;Order,int,2,3;Puffiness,float,2,2;ReferenceMeshContent,Content,2,1;ReferenceMeshId,ContentId,2,3;ReferenceOrigin,CFrame,2,3;ReferenceOriginWorld,CFrame,0,5;RotateScaleDeformationMap,Content,2,1;ScaleOnlyDeformationMap,Content,2,1;ShrinkFactor,float,122,2;TargetShaping,float,2,3;TemporaryReferenceId,ContentId,2,2
WrapTarget|BaseWrap|Stiffness,float,2,2
WrapTextureTransfer|Instance|ReferenceCageMeshContent,Content,2,1;UVMaxBound,Vector2,2,3;UVMinBound,Vector2,2,3]==]

local ApiCats, ApiClasses = {}, {}
for line in string.gmatch(API_DATA, "[^\n]+") do
	if string.sub(line, 1, 1) == "@" then
		for c in string.gmatch(string.sub(line, 2), "[^;]+") do ApiCats[#ApiCats + 1] = c end
	else
		local name, super, raw = string.match(line, "^([^|]*)|([^|]*)|(.*)$")
		if name then ApiClasses[name] = { super = super, raw = raw } end
	end
end

local CatOrder = {}
for i, c in ipairs({ "Appearance", "Data", "Behavior", "Transform", "Part", "Size", "Text", "Image", "Emission", "Display", "Control", "Camera", "Scrolling", "State", "Animation", "Playback", "Asset", "Limits", "Range", "Surface Inputs", "Character", "Movement", "Goals", "Localization" }) do
	CatOrder[c] = i
end

local ownCache, propCache = {}, {}

local function ownMembers(cn)
	local cached = ownCache[cn]
	if cached then return cached end
	local list = {}
	local rec = ApiClasses[cn]
	if rec then
		for entry in string.gmatch(rec.raw, "[^;]+") do
			local n, t, c, f, r = string.match(entry, "^([^,]*),([^,]*),([^,]*),([^,]*),?(.*)$")
			list[#list + 1] = {
				name = n, type = t, cat = ApiCats[(tonumber(c) or 0) + 1] or "Data",
				flags = tonumber(f) or 0, read = (r ~= "" and r) or n,
			}
		end
	end
	ownCache[cn] = list
	return list
end

local function classProps(className)
	local cached = propCache[className]
	if cached then return cached end
	local chain, cur = {}, className
	while cur and cur ~= "" and ApiClasses[cur] do
		table.insert(chain, 1, cur)
		cur = ApiClasses[cur].super
	end
	local display, save, dIdx, sIdx = {}, {}, {}, {}
	for _, cn in ipairs(chain) do
		for _, m in ipairs(ownMembers(cn)) do
			if bit32.band(m.flags, 1) ~= 0 then
				local pos = dIdx[m.name]
				if pos then
					display[pos] = m
				else
					display[#display + 1] = m
					dIdx[m.name] = #display
				end
			end
			if bit32.band(m.flags, 2) ~= 0 then
				local pos = sIdx[m.name]
				if pos then
					save[pos] = m
				else
					save[#save + 1] = m
					sIdx[m.name] = #save
				end
			end
		end
	end
	table.sort(display, function(a, b)
		local ra, rb = CatOrder[a.cat] or 99, CatOrder[b.cat] or 99
		if ra ~= rb then return ra < rb end
		if a.cat ~= b.cat then return a.cat < b.cat end
		return a.name < b.name
	end)
	local result = { display = display, save = save }
	propCache[className] = result
	return result
end

local function index(inst, prop) return inst[prop] end

return function(buildUi)
	local roots = {
		{ label = "Workspace",  className = "Workspace",         inst = Workspace },
		{ label = "Replicated", className = "ReplicatedStorage", inst = ReplicatedStorage },
		{ label = "Lighting",   className = "Lighting",          inst = Lighting },
		{ label = "PlayerGui",  className = "StarterGui",        inst = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer },
		{ label = "Saved",      icon = "bookmark",               special = "bookmarks" },
	}

	local ui = buildUi({ roots = roots })
	if not ui then return end
	local Theme = ui.theme

	local MAX_ROWS = 220
	local MAX_RESULTS = 600

	local currentNode = Workspace
	local currentQuery = ""
	local searchActive = false
	local searchResults = {}
	local searchToken = 0
	local selectedItem = nil
	local historyStack = {}
	local rowMap = {}
	local expanded = {}
	local shownLimit = MAX_ROWS
	local previewDirty = true
	local busy = false
	local currentSourceText = ""

	local previewWorld, previewClone, previewGuiHolder, previewGuiScale, previewVfxLayer, previewCamConn
	local guiFitMode = true
	local activeHighlight = nil
	local autoRotate = true
	local camYaw, camPitch, camDistFactor = 0.65, 0.35, 1.35
	local activeParticles = {}
	local previewSound, activeAnimTrack
	local animPlaying = false
	local countToken = 0

	local conns = {}
	local function track(c) conns[#conns + 1] = c return c end

	local refreshActions, renderTree, navigateTo, openExportMenu, openCopyMenu, reveal
	local inspectItem, refreshProps, openPropMenu, openMoreMenu, openBookmarks
	local arenaGetAnimator, arenaIsActive, sendToArena, enterArena, exitArena, spawnInArena, ensureMannequin

	local function getEnvTable()
		local okG, env = pcall(function()
			local fn = rawget(_G, "getgenv") or (type(getgenv) == "function" and getgenv or nil)
			return type(fn) == "function" and fn() or nil
		end)
		return (okG and type(env) == "table") and env or nil
	end

	local function findFn(name)
		local env = getEnvTable()
		if env and type(env[name]) == "function" then return env[name] end
		local g = rawget(_G, name)
		if type(g) == "function" then return g end
		if getfenv then
			local ok, fe = pcall(getfenv)
			if ok and type(fe) == "table" and type(fe[name]) == "function" then return fe[name] end
		end
		return nil
	end

	local function needFn(name)
		local fn = findFn(name)
		if not fn then ui.toast(name .. " is not supported here", "error") end
		return fn
	end

	local function safeProp(inst, prop)
		local ok, v = pcall(index, inst, prop)
		if ok then return v end
		return nil
	end

	local function safeFullName(inst)
		local ok, n = pcall(inst.GetFullName, inst)
		return ok and n or tostring(inst and inst.Name or "nil")
	end

	local function sanitizeName(name)
		local s = string.gsub(tostring(name or "item"), "[^%w_%-]", "_")
		return s ~= "" and s or "item"
	end

	local function hasChildren(inst)
		local ok, kids = pcall(inst.GetChildren, inst)
		return ok and #kids > 0
	end

	local function copyText(text, label)
		local fn = needFn("setclipboard")
		if fn then
			pcall(fn, text)
			ui.toast((label or "Copied"), "success")
		end
	end

	local function num(n)
		if n ~= n then return "nan" end
		if n == math.huge then return "inf" elseif n == -math.huge then return "-inf" end
		if n == math.floor(n) and math.abs(n) < 1e9 then return tostring(math.floor(n)) end
		local s = string.format("%.3f", n)
		s = string.gsub(s, "0+$", "")
		s = string.gsub(s, "%.$", "")
		return s
	end

	local function fmtValue(v)
		local t = typeof(v)
		if t == "number" then return num(v)
		elseif t == "string" then return v
		elseif t == "boolean" then return tostring(v)
		elseif t == "nil" then return "nil"
		elseif t == "EnumItem" then return v.Name
		elseif t == "Vector3" then return string.format("%s, %s, %s", num(v.X), num(v.Y), num(v.Z))
		elseif t == "Vector2" then return string.format("%s, %s", num(v.X), num(v.Y))
		elseif t == "Color3" then
			return string.format("%d, %d, %d", math.round(v.R * 255), math.round(v.G * 255), math.round(v.B * 255)), v
		elseif t == "UDim2" then
			return string.format("{%s, %s}, {%s, %s}", num(v.X.Scale), num(v.X.Offset), num(v.Y.Scale), num(v.Y.Offset))
		elseif t == "UDim" then return string.format("{%s, %s}", num(v.Scale), num(v.Offset))
		elseif t == "CFrame" then
			local p = v.Position
			return string.format("pos %s, %s, %s", num(p.X), num(p.Y), num(p.Z))
		elseif t == "NumberRange" then return num(v.Min) .. " – " .. num(v.Max)
		elseif t == "NumberSequence" or t == "ColorSequence" then return #v.Keypoints .. " keypoints"
		elseif t == "Rect" then return string.format("%s, %s, %s, %s", num(v.Min.X), num(v.Min.Y), num(v.Max.X), num(v.Max.Y))
		elseif t == "BrickColor" then return v.Name
		elseif t == "Instance" then return safeFullName(v)
		end
		return tostring(v)
	end

	local function escapeLua(s)
		s = string.gsub(s, "\\", "\\\\")
		s = string.gsub(s, '"', '\\"')
		return s
	end

	local function luaPath(inst)
		if inst == game then return "game" end
		local chain, cur = {}, inst
		while cur and cur ~= game do
			table.insert(chain, 1, cur)
			cur = cur.Parent
		end
		if cur ~= game then return safeFullName(inst) end
		local out
		for i, node in ipairs(chain) do
			if i == 1 then
				if node == Workspace then
					out = "workspace"
				else
					local okS, svc = pcall(game.GetService, game, node.ClassName)
					if okS and svc == node then
						out = 'game:GetService("' .. node.ClassName .. '")'
					else
						out = 'game:FindFirstChild("' .. escapeLua(node.Name) .. '")'
					end
				end
			else
				local okI, found = pcall(index, chain[i - 1], node.Name)
				if string.match(node.Name, "^[%a_][%w_]*$") and okI and found == node then
					out = out .. "." .. node.Name
				else
					out = out .. ':FindFirstChild("' .. escapeLua(node.Name) .. '")'
				end
			end
		end
		return out
	end

	local function readScriptSource(inst)
		if not inst or not inst:IsA("LuaSourceContainer") then return nil end
		local okS, src = pcall(index, inst, "Source")
		if okS and type(src) == "string" and src ~= "" then return src, true end
		local reason
		local dec = findFn("decompile")
		if not dec then
			reason = "this executor has no decompile function"
		else
			local okD, res = pcall(dec, inst)
			if okD and type(res) == "string" and res ~= "" then return res, true end
			if inst.ClassName == "Script" and safeProp(inst, "RunContext") ~= Enum.RunContext.Client then
				reason = "server scripts are not replicated to your client"
			elseif okD then
				reason = "decompile returned nothing (the script may be empty or protected)"
			else
				reason = "decompile failed: " .. tostring(res)
			end
		end
		return "-- Source unavailable\n-- Reason: " .. reason, false
	end

	local function findDesc(inst, class)
		if not inst then return nil end
		if inst:IsA(class) then return inst end
		local ok, res = pcall(inst.FindFirstChildWhichIsA, inst, class, true)
		return ok and res or nil
	end

	local function clearHighlight()
		if activeHighlight then
			pcall(function() activeHighlight:Destroy() end)
			activeHighlight = nil
		end
	end

	local function applyHighlight(inst)
		clearHighlight()
		if not inst or not inst.Parent then return end
		if inst:IsA("Model") or inst:IsA("BasePart") then
			local ok, hl = pcall(function()
				local h = Instance.new("Highlight")
				h.Name = "InspectorSelectionHL"
				h.FillColor = Theme.Accent
				h.OutlineColor = Theme.Warn
				h.FillTransparency = 0.78
				h.OutlineTransparency = 0.1
				h.Adornee = inst
				h.Parent = ui.guiRoot
				return h
			end)
			if ok then activeHighlight = hl end
		end
	end

	local function stopAudioPreview()
		if previewSound then
			pcall(function()
				previewSound:Stop()
				previewSound:Destroy()
			end)
			previewSound = nil
		end
	end

	local function stopAnimPreview()
		if activeAnimTrack then
			pcall(function()
				activeAnimTrack:Stop(0.1)
				activeAnimTrack:Destroy()
			end)
			activeAnimTrack = nil
		end
		animPlaying = false
	end

	local function clearPreview()
		if previewCamConn then
			pcall(function() previewCamConn:Disconnect() end)
			previewCamConn = nil
		end
		if previewClone then pcall(function() previewClone:Destroy() end) previewClone = nil end
		if previewWorld then pcall(function() previewWorld:Destroy() end) previewWorld = nil end
		if previewGuiHolder then pcall(function() previewGuiHolder:Destroy() end) previewGuiHolder = nil end
		previewGuiScale = nil
		if previewVfxLayer then pcall(function() previewVfxLayer:Destroy() end) previewVfxLayer = nil end
		table.clear(activeParticles)
		stopAnimPreview()
	end

	local function setHint(text)
		ui.previewHint.Text = text
		ui.previewHint.Visible = true
	end

	local function syncHint()
		if ui.getMode() == "view" then
			ui.previewHint.Visible = not (previewClone or previewGuiHolder)
		end
	end

	local function evalColorSeq(seq, t)
		if typeof(seq) ~= "ColorSequence" or #seq.Keypoints == 0 then return Color3.fromRGB(160, 215, 255) end
		t = math.clamp(t, 0, 1)
		local kp = seq.Keypoints
		if #kp == 1 or t <= kp[1].Time then return kp[1].Value end
		if t >= kp[#kp].Time then return kp[#kp].Value end
		for i = 1, #kp - 1 do
			local a, b = kp[i], kp[i + 1]
			if t >= a.Time and t <= b.Time then
				local alpha = (b.Time - a.Time) > 0 and ((t - a.Time) / (b.Time - a.Time)) or 0
				return a.Value:Lerp(b.Value, alpha)
			end
		end
		return kp[#kp].Value
	end

	local function evalNumSeq(seq, t, fallback)
		if typeof(seq) ~= "NumberSequence" or #seq.Keypoints == 0 then return fallback end
		t = math.clamp(t, 0, 1)
		local kp = seq.Keypoints
		if #kp == 1 or t <= kp[1].Time then return kp[1].Value end
		if t >= kp[#kp].Time then return kp[#kp].Value end
		for i = 1, #kp - 1 do
			local a, b = kp[i], kp[i + 1]
			if t >= a.Time and t <= b.Time then
				local alpha = (b.Time - a.Time) > 0 and ((t - a.Time) / (b.Time - a.Time)) or 0
				return a.Value + (b.Value - a.Value) * alpha
			end
		end
		return kp[#kp].Value
	end

	local function collectEmitters(root)
		local out = {}
		if not root then return out end
		if root:IsA("ParticleEmitter") then table.insert(out, root) end
		local ok, desc = pcall(root.GetDescendants, root)
		if ok then
			for _, d in ipairs(desc) do
				if d:IsA("ParticleEmitter") then table.insert(out, d) end
			end
		end
		return out
	end

	local function getEmitterWorldPos(em, fallback)
		local parent = em.Parent
		if typeof(parent) == "Instance" then
			if parent:IsA("Attachment") then
				local ok, cf = pcall(index, parent, "WorldCFrame")
				if ok then return cf.Position end
			elseif parent:IsA("BasePart") then
				return parent.Position
			end
		end
		return fallback or Vector3.zero
	end

	local function projectToCard(worldPos)
		local size = ui.vp.AbsoluteSize
		if size.X <= 1 or size.Y <= 1 then return nil end
		local pt = ui.vpCam:WorldToViewportPoint(worldPos)
		if pt.Z <= 0.05 then return nil end
		return math.clamp(pt.X / size.X, 0.05, 0.95), math.clamp(pt.Y / size.Y, 0.05, 0.95), pt.Z
	end

	local function spawnProjectedParticles(emitters, center, burst)
		if #emitters == 0 then return end
		if not previewVfxLayer or not previewVfxLayer.Parent then
			local layer = Instance.new("Frame")
			layer.Name = "VfxSimLayer"
			layer.Size = UDim2.fromScale(1, 1)
			layer.BackgroundTransparency = 1
			layer.ZIndex = 5
			layer.ClipsDescendants = true
			layer.Parent = ui.previewLayer
			previewVfxLayer = layer
		end
		for _, em in ipairs(emitters) do
			local nx, ny, depth = projectToCard(getEmitterWorldPos(em, center))
			if nx then
				local tex = tostring(safeProp(em, "Texture") or "")
				if tex == "" then tex = "rbxasset://textures/particles/sparkles_main.dds" end
				local rotSpeed = safeProp(em, "RotSpeed")
				local rotMid = typeof(rotSpeed) == "NumberRange" and (rotSpeed.Min + rotSpeed.Max) / 2 or 0
				local lifeR = safeProp(em, "Lifetime")
				local lifeMin, lifeMax = 0.55, 1.05
				if typeof(lifeR) == "NumberRange" then
					lifeMin = math.clamp(lifeR.Min, 0.2, 2.2)
					lifeMax = math.clamp(lifeR.Max, lifeMin, 2.6)
				end
				local spdR = safeProp(em, "Speed")
				local spd = 0.22
				if typeof(spdR) == "NumberRange" then
					spd = math.clamp((spdR.Min + spdR.Max) * 0.012, 0.05, 0.65)
				end
				for _ = 1, math.clamp(burst or 4, 1, 12) do
					local lbl = Instance.new("ImageLabel")
					lbl.BackgroundTransparency = 1
					lbl.Image = tex
					lbl.AnchorPoint = Vector2.new(0.5, 0.5)
					lbl.ZIndex = 5
					lbl.Parent = previewVfxLayer
					local angle = math.random() * math.pi * 2
					local spread = (0.04 + math.random() * 0.14) * spd * 3.2
					table.insert(activeParticles, {
						lbl = lbl, emitter = em, center = center,
						nx = nx + (math.random() - 0.5) * 0.04, ny = ny + (math.random() - 0.5) * 0.04,
						vx = math.cos(angle) * spread, vy = math.sin(angle) * spread - spd * 0.35,
						age = 0, life = lifeMin + math.random() * (lifeMax - lifeMin),
						rot = math.random() * 360, rotVel = rotMid ~= 0 and rotMid or (math.random() - 0.5) * 140,
						colorSeq = safeProp(em, "Color"), sizeSeq = safeProp(em, "Size"), transSeq = safeProp(em, "Transparency"),
						depthScale = math.clamp(14 / math.max(depth, 3), 0.55, 1.45),
					})
				end
			end
		end
	end

	local function stepProjectedParticles(dt)
		for i = #activeParticles, 1, -1 do
			local p = activeParticles[i]
			p.age += dt
			if p.age >= p.life or not p.lbl or not p.lbl.Parent then
				if p.lbl then pcall(function() p.lbl:Destroy() end) end
				table.remove(activeParticles, i)
			else
				local t = p.age / p.life
				local bx, by, depth
				if p.emitter and p.emitter.Parent then
					bx, by, depth = projectToCard(getEmitterWorldPos(p.emitter, p.center))
				end
				if bx then
					p.nx = bx + p.vx * p.age
					p.ny = by + p.vy * p.age
					p.depthScale = math.clamp(14 / math.max(depth, 3), 0.55, 1.45)
				else
					p.nx += p.vx * dt
					p.ny += p.vy * dt
				end
				p.rot += p.rotVel * dt
				local sz = evalNumSeq(p.sizeSeq, t, 1.2)
				local tr = evalNumSeq(p.transSeq, t, 0.15)
				local px = math.clamp(sz * 14 * p.depthScale, 10, 68)
				p.lbl.Position = UDim2.fromScale(math.clamp(p.nx, 0.02, 0.98), math.clamp(p.ny, 0.02, 0.98))
				p.lbl.Size = UDim2.fromOffset(px, px)
				p.lbl.Rotation = p.rot
				p.lbl.ImageColor3 = evalColorSeq(p.colorSeq, t)
				p.lbl.ImageTransparency = math.clamp(tr * 0.65 + t * 0.35, 0, 0.95)
			end
		end
	end

	local function pulseVfx(root)
		if not root then return 0 end
		local count = 0
		local emitters = collectEmitters(root)
		for _, d in ipairs(emitters) do
			count += 1
			pcall(function()
				d.Enabled = true
				d:Emit(math.clamp(tonumber(d.Rate) or 20, 12, 60))
			end)
		end
		local ok, desc = pcall(root.GetDescendants, root)
		if ok then
			for _, d in ipairs(desc) do
				if d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") or d:IsA("Beam") then
					count += 1
					pcall(function() d.Enabled = true end)
				end
			end
		end
		if #emitters > 0 then
			local center = Vector3.zero
			if previewClone and previewClone:IsA("Model") then
				local okB, bCf = pcall(previewClone.GetBoundingBox, previewClone)
				if okB then center = bCf.Position end
			elseif previewClone and previewClone:IsA("BasePart") then
				center = previewClone.Position
			end
			spawnProjectedParticles(emitters, center, 5)
		end
		return count
	end

	local function updateGuiScale()
		if not previewGuiHolder or not previewGuiScale then return end
		if not guiFitMode then return end
		local card = previewGuiHolder.AbsoluteSize
		local vs = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		if card.X > 10 and card.Y > 10 then
			previewGuiScale.Scale = math.clamp(math.min((card.X - 16) / vs.X, (card.Y - 16) / vs.Y), 0.18, 1.25)
		end
	end
	track(ui.previewLayer:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGuiScale))

	local function buildGuiPreview(inst)
		local holder = Instance.new("Frame")
		holder.Name = "GuiPreviewHolder"
		holder.Size = UDim2.fromScale(1, 1)
		holder.BackgroundColor3 = Color3.fromRGB(16, 19, 27)
		holder.BorderSizePixel = 0
		holder.ZIndex = 1
		holder.ClipsDescendants = true
		holder.Parent = ui.previewLayer

		local stage = Instance.new("Frame")
		stage.AnchorPoint = Vector2.new(0.5, 0.5)
		stage.Position = UDim2.fromScale(0.5, 0.5)
		stage.Size = UDim2.fromScale(1, 1)
		stage.BackgroundTransparency = 1
		stage.BorderSizePixel = 0
		stage.Parent = holder

		local scale = Instance.new("UIScale")
		scale.Parent = stage

		local okC, cloned = pcall(inst.Clone, inst)
		if not okC or not cloned then holder:Destroy() return false end

		if cloned:IsA("LayerCollector") then
			for _, ch in ipairs(cloned:GetChildren()) do
				if ch:IsA("GuiObject") or ch:IsA("UIComponent") then ch.Parent = stage end
			end
			cloned:Destroy()
		elseif cloned:IsA("GuiObject") then
			cloned.Parent = stage
		else
			holder:Destroy()
			return false
		end

		for _, d in ipairs(stage:GetDescendants()) do
			if d:IsA("LuaSourceContainer") then
				pcall(function() d:Destroy() end)
			elseif d:IsA("GuiObject") then
				pcall(function()
					d.Visible = true
					if d:IsA("GuiButton") then d.Active = false end
				end)
			end
		end

		previewGuiHolder, previewGuiScale = holder, scale
		updateGuiScale()
		ui.previewHint.Visible = false
		return true
	end

	local function buildPreview(inst)
		clearPreview()
		for _, ch in ipairs(ui.vp:GetChildren()) do
			if not ch:IsA("Camera") then ch:Destroy() end
		end
		if not inst then setHint("Select an item to preview") return end
		if inst:IsA("LuaSourceContainer") then setHint("Scripts have no visual preview. Open the Source tab.") return end

		if inst:IsA("GuiObject") or inst:IsA("LayerCollector") then
			if buildGuiPreview(inst) then return end
		end

		local ok, clone = pcall(inst.Clone, inst)
		if not ok or not clone then setHint("This item can't be previewed") return end

		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("LuaSourceContainer") then pcall(function() d:Destroy() end) end
		end

		local world = Instance.new("WorldModel")
		world.Parent = ui.vp
		previewWorld = world

		local mount = clone
		if clone:IsA("ParticleEmitter") or clone:IsA("Fire") or clone:IsA("Smoke") or clone:IsA("Sparkles") or clone:IsA("Beam") or clone:IsA("Attachment") then
			local anchor = Instance.new("Part")
			anchor.Name = "VfxAnchor"
			anchor.Size = Vector3.new(1, 1, 1)
			anchor.Transparency = 1
			anchor.Anchored = true
			anchor.CanCollide = false
			anchor.Parent = world
			if clone:IsA("Attachment") then
				clone.Parent = anchor
			else
				local att = Instance.new("Attachment")
				att.Parent = anchor
				clone.Parent = att
			end
			mount = anchor
		else
			clone.Parent = world
		end

		for _, d in ipairs(mount:GetDescendants()) do
			if d:IsA("BasePart") then
				pcall(function() d.Anchored = true d.CanCollide = false end)
			end
		end
		if mount:IsA("BasePart") then
			pcall(function() mount.Anchored = true mount.CanCollide = false end)
		end

		previewClone = mount
		ui.previewHint.Visible = false

		local cf, size = CFrame.new(), Vector3.new(4, 4, 4)
		if mount:IsA("Model") then
			local okB, bCf, bSize = pcall(mount.GetBoundingBox, mount)
			if okB and bSize.Magnitude > 0.01 then cf, size = bCf, bSize end
		elseif mount:IsA("BasePart") then
			cf, size = mount.CFrame, mount.Size
		end

		local emitters = collectEmitters(world)
		local baseRadius = math.max(size.Magnitude * 0.72, 3.0)
		local fxAcc = 0
		previewCamConn = RunService.RenderStepped:Connect(function(dt)
			if not ui.vp.Parent or not previewWorld or not ui.vp.Visible then return end
			if autoRotate then camYaw += dt * 0.65 end
			local r = baseRadius * camDistFactor
			local pos = cf.Position + Vector3.new(
				math.cos(camYaw) * math.cos(camPitch) * r,
				math.sin(camPitch) * r,
				math.sin(camYaw) * math.cos(camPitch) * r
			)
			ui.vpCam.CFrame = CFrame.lookAt(pos, cf.Position)
			fxAcc += dt
			if #emitters > 0 and fxAcc >= 0.24 then
				fxAcc = 0
				spawnProjectedParticles(emitters, cf.Position, 2)
			end
			stepProjectedParticles(dt)
		end)
		pulseVfx(world)
	end

	local sourceToken = 0
	local function loadScriptSource(inst)
		sourceToken += 1
		local my = sourceToken
		ui.setSource("-- Loading source...", true)
		task.spawn(function()
			task.wait()
			local src, real = readScriptSource(inst)
			if my ~= sourceToken then return end
			currentSourceText = real and src or ""
			ui.setSource(src, not real)
		end)
	end

	local function buildProps(inst)
		local rows = {
			{ header = "Info" },
			{ name = "Lua path", value = luaPath(inst), onClick = function() copyText(luaPath(inst), "Lua path copied") end },
		}
		local okK, kids = pcall(inst.GetChildren, inst)
		rows[#rows + 1] = { name = "Children", value = tostring(okK and #kids or 0) }

		local current
		for _, m in ipairs(classProps(inst.ClassName).display) do
			local ok, v = pcall(index, inst, m.name)
			if ok then
				if m.cat ~= current then
					current = m.cat
					rows[#rows + 1] = { header = m.cat }
				end
				local text, color = fmtValue(v)
				rows[#rows + 1] = {
					name = m.name, value = text, color = color, readonly = bit32.band(m.flags, 4) ~= 0,
					onClick = function() openPropMenu(inst, m, v) end,
				}
			end
		end

		local function add(name, v)
			local text, color = fmtValue(v)
			rows[#rows + 1] = { name = name, value = text, color = color, onClick = function() copyText(text, name .. " copied") end }
		end
		local okA, attrs = pcall(inst.GetAttributes, inst)
		if okA and next(attrs) then
			local keys = {}
			for k in pairs(attrs) do keys[#keys + 1] = k end
			table.sort(keys)
			rows[#rows + 1] = { header = "Attributes" }
			for _, k in ipairs(keys) do add(k, attrs[k]) end
		end
		local okT, tags = pcall(CollectionService.GetTags, CollectionService, inst)
		if okT and #tags > 0 then
			rows[#rows + 1] = { header = "Tags" }
			for _, t in ipairs(tags) do add("Tag", t) end
		end
		return rows
	end

	local function computeContents(inst, baseRows)
		countToken += 1
		local my = countToken
		task.spawn(function()
			local ok, desc = pcall(inst.GetDescendants, inst)
			if not ok or #desc == 0 then return end
			local c = { Parts = 0, Meshes = 0, Scripts = 0, Sounds = 0, Animations = 0, Effects = 0, ["GUI objects"] = 0 }
			for i, d in ipairs(desc) do
				if my ~= countToken then return end
				if d:IsA("BasePart") then c.Parts += 1 end
				if d:IsA("MeshPart") or d:IsA("SpecialMesh") then c.Meshes += 1 end
				if d:IsA("LuaSourceContainer") then c.Scripts += 1 end
				if d:IsA("Sound") then c.Sounds += 1 end
				if d:IsA("Animation") then c.Animations += 1 end
				if d:IsA("ParticleEmitter") or d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") or d:IsA("Beam") or d:IsA("Trail") then c.Effects += 1 end
				if d:IsA("GuiObject") then c["GUI objects"] += 1 end
				if i % 3000 == 0 then task.wait() end
			end
			if my ~= countToken then return end
			local rows = table.clone(baseRows)
			rows[#rows + 1] = { header = "Contents · " .. #desc .. " descendants" }
			for _, k in ipairs({ "Parts", "Meshes", "Scripts", "Sounds", "Animations", "Effects", "GUI objects" }) do
				if c[k] > 0 then rows[#rows + 1] = { name = k, value = tostring(c[k]) } end
			end
			ui.setProps(rows)
		end)
	end

	local function b64(data)
		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		return ((string.gsub(data, ".", function(x)
			local r, b = "", string.byte(x)
			for i = 8, 1, -1 do r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0") end
			return r
		end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
			if #x < 6 then return "" end
			local c = 0
			for i = 1, 6 do c = c + (string.sub(x, i, i) == "1" and 2 ^ (6 - i) or 0) end
			return string.sub(chars, c + 1, c + 1)
		end) .. ({ "", "==", "=" })[#data % 3 + 1])
	end

	local function esc(s)
		s = tostring(s or "")
		s = string.gsub(s, "[\0-\8\11\12\14-\31]", "")
		s = string.gsub(s, "&", "&amp;")
		s = string.gsub(s, "<", "&lt;")
		s = string.gsub(s, ">", "&gt;")
		s = string.gsub(s, '"', "&quot;")
		return s
	end

	local function fnum(n)
		if n ~= n then return "NAN" end
		if n == math.huge then return "INF" elseif n == -math.huge then return "-INF" end
		return string.format("%.9g", n)
	end

	local function emitValue(out, m, v, inst, refs)
		local n = esc(m.name)
		local mt = m.type
		local t = typeof(v)
		if mt == "Color3uint8" then
			if t == "Color3" then
				local r, g, b = math.round(v.R * 255), math.round(v.G * 255), math.round(v.B * 255)
				out[#out + 1] = '<Color3uint8 name="' .. n .. '">' .. tostring(4278190080 + r * 65536 + g * 256 + b) .. "</Color3uint8>"
			end
		elseif t == "number" then
			local tag = (mt == "int" and "int") or (mt == "int64" and "int64") or (mt == "double" and "double") or "float"
			local text = (tag == "int" or tag == "int64") and string.format("%d", math.floor(v)) or fnum(v)
			out[#out + 1] = "<" .. tag .. ' name="' .. n .. '">' .. text .. "</" .. tag .. ">"
		elseif t == "string" then
			if mt == "ContentId" then
				out[#out + 1] = '<Content name="' .. n .. '"><url>' .. esc(v) .. "</url></Content>"
			elseif mt == "BinaryString" then
				out[#out + 1] = '<BinaryString name="' .. n .. '">' .. b64(v) .. "</BinaryString>"
			elseif mt == "ProtectedString" then
				local s = string.gsub(v, "[\0-\8\11\12\14-\31]", "")
				s = string.gsub(s, "]]>", "]]]]><![CDATA[>")
				out[#out + 1] = '<ProtectedString name="' .. n .. '"><![CDATA[' .. s .. "]]></ProtectedString>"
			else
				out[#out + 1] = '<string name="' .. n .. '">' .. esc(v) .. "</string>"
			end
		elseif t == "boolean" then
			out[#out + 1] = '<bool name="' .. n .. '">' .. tostring(v) .. "</bool>"
		elseif t == "EnumItem" then
			out[#out + 1] = '<token name="' .. n .. '">' .. tostring(v.Value) .. "</token>"
		elseif t == "Vector3" then
			out[#out + 1] = '<Vector3 name="' .. n .. '"><X>' .. fnum(v.X) .. "</X><Y>" .. fnum(v.Y) .. "</Y><Z>" .. fnum(v.Z) .. "</Z></Vector3>"
		elseif t == "Vector2" then
			out[#out + 1] = '<Vector2 name="' .. n .. '"><X>' .. fnum(v.X) .. "</X><Y>" .. fnum(v.Y) .. "</Y></Vector2>"
		elseif t == "Color3" then
			out[#out + 1] = '<Color3 name="' .. n .. '"><R>' .. fnum(v.R) .. "</R><G>" .. fnum(v.G) .. "</G><B>" .. fnum(v.B) .. "</B></Color3>"
		elseif t == "UDim" then
			out[#out + 1] = '<UDim name="' .. n .. '"><S>' .. fnum(v.Scale) .. "</S><O>" .. tostring(v.Offset) .. "</O></UDim>"
		elseif t == "UDim2" then
			out[#out + 1] = '<UDim2 name="' .. n .. '"><XS>' .. fnum(v.X.Scale) .. "</XS><XO>" .. tostring(v.X.Offset) .. "</XO><YS>" .. fnum(v.Y.Scale) .. "</YS><YO>" .. tostring(v.Y.Offset) .. "</YO></UDim2>"
		elseif t == "CFrame" then
			local c = { v:GetComponents() }
			local tags = { "X", "Y", "Z", "R00", "R01", "R02", "R10", "R11", "R12", "R20", "R21", "R22" }
			local parts = { '<CoordinateFrame name="' .. n .. '">' }
			for i, tg in ipairs(tags) do
				parts[#parts + 1] = "<" .. tg .. ">" .. fnum(c[i]) .. "</" .. tg .. ">"
			end
			parts[#parts + 1] = "</CoordinateFrame>"
			out[#out + 1] = table.concat(parts)
		elseif t == "Rect" then
			out[#out + 1] = '<Rect2D name="' .. n .. '"><min><X>' .. fnum(v.Min.X) .. "</X><Y>" .. fnum(v.Min.Y) .. "</Y></min><max><X>" .. fnum(v.Max.X) .. "</X><Y>" .. fnum(v.Max.Y) .. "</Y></max></Rect2D>"
		elseif t == "NumberRange" then
			out[#out + 1] = '<NumberRange name="' .. n .. '">' .. fnum(v.Min) .. " " .. fnum(v.Max) .. " </NumberRange>"
		elseif t == "NumberSequence" then
			local parts = {}
			for _, k in ipairs(v.Keypoints) do
				parts[#parts + 1] = fnum(k.Time) .. " " .. fnum(k.Value) .. " " .. fnum(k.Envelope) .. " "
			end
			out[#out + 1] = '<NumberSequence name="' .. n .. '">' .. table.concat(parts) .. "</NumberSequence>"
		elseif t == "ColorSequence" then
			local parts = {}
			for _, k in ipairs(v.Keypoints) do
				parts[#parts + 1] = fnum(k.Time) .. " " .. fnum(k.Value.R) .. " " .. fnum(k.Value.G) .. " " .. fnum(k.Value.B) .. " 0 "
			end
			out[#out + 1] = '<ColorSequence name="' .. n .. '">' .. table.concat(parts) .. "</ColorSequence>"
		elseif t == "BrickColor" then
			out[#out + 1] = '<int name="' .. n .. '">' .. tostring(v.Number) .. "</int>"
		elseif t == "Faces" then
			local mask = (v.Right and 1 or 0) + (v.Top and 2 or 0) + (v.Back and 4 or 0) + (v.Left and 8 or 0) + (v.Bottom and 16 or 0) + (v.Front and 32 or 0)
			out[#out + 1] = '<Faces name="' .. n .. '"><faces>' .. mask .. "</faces></Faces>"
		elseif t == "Axes" then
			local mask = (v.X and 1 or 0) + (v.Y and 2 or 0) + (v.Z and 4 or 0)
			out[#out + 1] = '<Axes name="' .. n .. '"><axes>' .. mask .. "</axes></Axes>"
		elseif t == "Font" then
			out[#out + 1] = '<Font name="' .. n .. '"><Family><url>' .. esc(v.Family) .. "</url></Family><Weight>" .. tostring(v.Weight.Value) .. "</Weight><Style>" .. v.Style.Name .. "</Style></Font>"
		elseif t == "PhysicalProperties" then
			out[#out + 1] = '<PhysicalProperties name="' .. n .. '"><CustomPhysics>true</CustomPhysics><Density>' .. fnum(v.Density) .. "</Density><Friction>" .. fnum(v.Friction) .. "</Friction><Elasticity>" .. fnum(v.Elasticity) .. "</Elasticity><FrictionWeight>" .. fnum(v.FrictionWeight) .. "</FrictionWeight><ElasticityWeight>" .. fnum(v.ElasticityWeight) .. "</ElasticityWeight></PhysicalProperties>"
		elseif t == "Instance" then
			out[#out + 1] = '<Ref name="' .. n .. '">' .. (refs[v] or "null") .. "</Ref>"
		elseif t == "nil" then
			if mt == "PhysicalProperties" then
				out[#out + 1] = '<PhysicalProperties name="' .. n .. '"><CustomPhysics>false</CustomPhysics></PhysicalProperties>'
			elseif ApiClasses[mt] then
				out[#out + 1] = '<Ref name="' .. n .. '">null</Ref>'
			end
		end
	end

	local function readSaved(inst, m)
		local ok, v = pcall(index, inst, m.read)
		if ok then return true, v end
		local gh = findFn("gethiddenproperty")
		if gh then
			local ok2, v2 = pcall(gh, inst, m.read)
			if ok2 then return true, v2 end
		end
		return false
	end

	local function skipInstance(inst)
		if inst:IsA("Terrain") then return true end
		if inst.Name == "InspectorSelectionHL" then return true end
		if inst == ui.sg then return true end
		return false
	end

	local function serializeTree(target, report)
		local refs, kidsOf, total = {}, {}, 0
		local function getKids(inst)
			local k = kidsOf[inst]
			if k then return k end
			k = {}
			local ok, res = pcall(inst.GetChildren, inst)
			if ok then
				for _, ch in ipairs(res) do
					if not skipInstance(ch) then k[#k + 1] = ch end
				end
			end
			kidsOf[inst] = k
			return k
		end
		local function assign(inst)
			total += 1
			refs[inst] = "RBX" .. total
			if total % 1500 == 0 then task.wait() end
			for _, ch in ipairs(getKids(inst)) do assign(ch) end
		end
		assign(target)

		local out = {
			'<?xml version="1.0" encoding="utf-8"?><roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4"><Meta name="ExplicitAutoJoints">true</Meta><External>null</External><External>nil</External>',
		}
		local warnings, done = {}, 0
		local isService = target.Parent == game

		local function emit(inst, asFolder)
			done += 1
			if done % 200 == 0 then
				report(done / total)
				task.wait()
			end
			local cls = asFolder and "Folder" or inst.ClassName
			out[#out + 1] = '<Item class="' .. esc(cls) .. '" referent="' .. refs[inst] .. '"><Properties>'
			out[#out + 1] = '<string name="Name">' .. esc(inst.Name) .. "</string>"
			if not asFolder then
				local emittedSource = false
				for _, m in ipairs(classProps(inst.ClassName).save) do
					local nm = m.name
					if nm ~= "Name" and nm ~= "Tags" and nm ~= "AttributesSerialize" then
						if nm == "Source" and inst:IsA("LuaSourceContainer") then
							emitValue(out, m, readScriptSource(inst) or "", inst, refs)
							emittedSource = true
						else
							local ok, v = readSaved(inst, m)
							if not ok and nm == "InitialSize" then
								ok, v = pcall(index, inst, "MeshSize")
								if not ok then ok, v = pcall(index, inst, "Size") end
							end
							if ok then emitValue(out, m, v, inst, refs) end
						end
					end
				end
				if inst:IsA("LuaSourceContainer") and not emittedSource then
					emitValue(out, { name = "Source", type = "ProtectedString" }, readScriptSource(inst) or "", inst, refs)
				end
				if inst:IsA("UnionOperation") or inst:IsA("NegateOperation") then
					warnings[cls] = (warnings[cls] or 0) + 1
				end
				local okT, tags = pcall(CollectionService.GetTags, CollectionService, inst)
				if okT and #tags > 0 then
					out[#out + 1] = '<BinaryString name="Tags">' .. b64(table.concat(tags, "\0")) .. "</BinaryString>"
				end
			end
			out[#out + 1] = "</Properties>"
			for _, ch in ipairs(getKids(inst)) do emit(ch, false) end
			out[#out + 1] = "</Item>"
		end

		emit(target, isService)
		out[#out + 1] = "</roblox>"
		return table.concat(out), warnings
	end

	local function safeWrite(fname, content)
		local writeFn = findFn("writefile")
		if not writeFn or type(content) ~= "string" then return false end
		if not pcall(writeFn, fname, content) then return false end
		local isFileFn = findFn("isfile")
		if isFileFn then
			local okI, exists = pcall(isFileFn, fname)
			if okI and exists == false then return false end
		end
		return true
	end

	local function trySaveNative(target, fname)
		local saveFn = findFn("saveinstance")
		if not saveFn then return false end
		local attempts = {
			function() saveFn(target, fname) end,
			function() saveFn(target, { FilePath = fname }) end,
			function() saveFn({ Object = target, FilePath = fname }) end,
			function() saveFn({ Object = target, FileName = fname }) end,
		}
		local isFileFn = findFn("isfile")
		for _, attempt in ipairs(attempts) do
			if pcall(attempt) then
				if not isFileFn then return true end
				for _, candidate in ipairs({ fname, fname .. ".rbxm", fname .. ".rbxl" }) do
					local okI, exists = pcall(isFileFn, candidate)
					if okI and exists then return true end
				end
			end
		end
		return false
	end

	local function collectAssets(target)
		local assets, seen = {}, {}
		local list = { target }
		local ok, desc = pcall(target.GetDescendants, target)
		if ok then
			for _, d in ipairs(desc) do list[#list + 1] = d end
		end
		for i, inst in ipairs(list) do
			for _, p in ipairs(AssetProps) do
				local v = safeProp(inst, p)
				if type(v) == "string" and v ~= "" then
					local key = p .. "|" .. v
					if not seen[key] then
						seen[key] = true
						assets[#assets + 1] = {
							property = p, value = v, id = string.match(v, "(%d+)"),
							class = inst.ClassName, name = inst.Name, path = safeFullName(inst),
						}
					end
				end
			end
			if i % 2500 == 0 then task.wait() end
		end
		return assets
	end

	local function runJob(fn)
		if busy then ui.toast("Another export is running", "error") return end
		busy = true
		task.spawn(function()
			local ok, err = pcall(fn)
			busy = false
			ui.setStatus(nil)
			if not ok then ui.toast("Export failed", "error") warn("[Inspector]", err) end
		end)
	end

	local function exportPortable(target)
		if not findFn("writefile") then ui.toast("writefile is not supported here", "error") return end
		ui.setStatus("Serializing " .. target.Name .. "…", 0.02)
		local xml, warnings = serializeTree(target, function(f)
			ui.setStatus("Serializing " .. target.Name .. "…", f)
		end)
		local fname = "insp_" .. sanitizeName(target.Name) .. ".rbxmx"
		ui.setStatus("Writing file…", 1)
		if not safeWrite(fname, xml) then
			fname = fname .. ".txt"
			if not safeWrite(fname, xml) then ui.toast("Couldn't write the file", "error") return end
		end
		local note = ""
		for cls, n in pairs(warnings) do note = note .. string.format("  ·  %d %s without geometry", n, cls) end
		ui.toast("Saved " .. fname .. note, note == "" and "success" or "info")
	end

	local function exportBest(target)
		runJob(function()
			local base = "insp_" .. sanitizeName(target.Name)
			ui.setStatus("Saving with executor…", 0.1)
			if trySaveNative(target, base .. ".rbxm") then
				ui.toast("Saved " .. base .. ".rbxm", "success")
				return
			end
			exportPortable(target)
		end)
	end

	local function exportScripts(target)
		runJob(function()
			local writeFn = needFn("writefile")
			if not writeFn then return end
			local scripts = {}
			if target:IsA("LuaSourceContainer") then scripts[1] = target end
			local ok, desc = pcall(target.GetDescendants, target)
			if ok then
				for _, d in ipairs(desc) do
					if d:IsA("LuaSourceContainer") then scripts[#scripts + 1] = d end
				end
			end
			if #scripts == 0 then ui.toast("No scripts found", "error") return end
			local base = "insp_" .. sanitizeName(target.Name) .. "_scripts"
			local mk = findFn("makefolder")
			local isFolder = findFn("isfolder")
			if mk and not (isFolder and isFolder(base)) then pcall(mk, base) end
			local saved = 0
			for i, s in ipairs(scripts) do
				local parts, cur = {}, s
				while cur and cur ~= target.Parent do
					table.insert(parts, 1, sanitizeName(cur.Name))
					cur = cur.Parent
				end
				local fname = base .. "/" .. table.concat(parts, ".") .. ".lua"
				if safeWrite(fname, readScriptSource(s) or "") then saved += 1 end
				ui.setStatus(string.format("Scripts %d / %d", i, #scripts), i / #scripts)
				if i % 5 == 0 then task.wait() end
			end
			ui.toast(string.format("Saved %d scripts to %s", saved, base), saved > 0 and "success" or "error")
		end)
	end

	local function exportAssets(target)
		runJob(function()
			if not needFn("writefile") then return end
			ui.setStatus("Collecting asset IDs…", 0.3)
			local assets = collectAssets(target)
			if #assets == 0 then ui.toast("No assets referenced", "error") return end
			local okE, enc = pcall(HttpService.JSONEncode, HttpService, { name = target.Name, path = safeFullName(target), assets = assets })
			local fname = "insp_" .. sanitizeName(target.Name) .. "_assets.json"
			if okE and safeWrite(fname, enc) then
				ui.toast(string.format("Saved %d assets to %s", #assets, fname), "success")
			else
				ui.toast("Couldn't write the file", "error")
			end
		end)
	end

	local function copyAssetIds(target)
		runJob(function()
			ui.setStatus("Collecting asset IDs…", 0.3)
			local assets = collectAssets(target)
			if #assets == 0 then ui.toast("No assets referenced", "error") return end
			local lines = {}
			for _, a in ipairs(assets) do lines[#lines + 1] = a.value end
			copyText(table.concat(lines, "\n"), string.format("Copied %d asset IDs", #assets))
		end)
	end

	openExportMenu = function(target)
		ui.openMenu({
			title = "Export · " .. target.Name,
			items = {
				{ section = "Studio" },
				{ icon = "box", color = Theme.Accent, title = "Export for Studio", subtitle = "Executor save, portable file as fallback", onClick = function() exportBest(target) end },
				{ icon = "file", title = "Portable file (.rbxmx)", subtitle = "Built-in serializer, opens in Studio", onClick = function() runJob(function() exportPortable(target) end) end },
				{ section = "Extract" },
				{ icon = "code", title = "Scripts (.lua)", subtitle = "One file per script in a folder", onClick = function() exportScripts(target) end },
				{ icon = "braces", title = "Asset list (.json)", subtitle = "Every referenced asset ID", onClick = function() exportAssets(target) end },
				{ icon = "copy", title = "Copy asset IDs", subtitle = "One per line", onClick = function() copyAssetIds(target) end },
			},
		})
	end

	openCopyMenu = function(inst)
		local items = {
			{ icon = "code", title = "Lua path", subtitle = luaPath(inst), onClick = function() copyText(luaPath(inst), "Lua path copied") end },
			{ icon = "link", title = "Full name", subtitle = safeFullName(inst), onClick = function() copyText(safeFullName(inst), "Full name copied") end },
			{ icon = "text", title = "Name", subtitle = inst.Name, onClick = function() copyText(inst.Name, "Name copied") end },
			{ icon = "hash", title = "Class name", subtitle = inst.ClassName, onClick = function() copyText(inst.ClassName, "Class copied") end },
		}
		if inst:IsA("LuaSourceContainer") then
			items[#items + 1] = { icon = "script", title = "Script source", subtitle = "Full source code", onClick = function() copyText(readScriptSource(inst) or "", "Source copied") end }
		end
		ui.openMenu({ title = "Copy · " .. inst.Name, items = items })
	end

	local function toggleSound(inst)
		if previewSound then
			stopAudioPreview()
			ui.toast("Sound stopped")
			refreshActions()
			return
		end
		local snd = findDesc(inst, "Sound")
		local sid = snd and tostring(safeProp(snd, "SoundId") or "") or ""
		if sid == "" then ui.toast("No SoundId found", "error") return end
		local s = Instance.new("Sound")
		s.SoundId = sid
		s.Volume = math.clamp(tonumber(safeProp(snd, "Volume")) or 0.7, 0.1, 1.5)
		s.PlaybackSpeed = tonumber(safeProp(snd, "PlaybackSpeed")) or 1
		s.Parent = SoundService
		previewSound = s
		pcall(function() s:Play() end)
		ui.toast("Playing sound", "success")
		refreshActions()
	end

	local function findAnimatorIn(root)
		if not root then return nil end
		local ok, desc = pcall(root.GetDescendants, root)
		if ok then
			for _, d in ipairs(desc) do
				if d:IsA("Animator") then return d end
			end
			for _, d in ipairs(desc) do
				if d:IsA("Humanoid") or d:IsA("AnimationController") then
					local anim = d:FindFirstChildOfClass("Animator")
					if anim then return anim end
					local created
					pcall(function() created = Instance.new("Animator", d) end)
					if created then return created end
				end
			end
		end
		return nil
	end

	local function toggleAnim(inst)
		if animPlaying then
			stopAnimPreview()
			ui.toast("Animation stopped")
			refreshActions()
			return
		end
		local anim = findDesc(inst, "Animation")
		local aid = anim and tostring(safeProp(anim, "AnimationId") or "") or ""
		if aid == "" then ui.toast("No AnimationId found", "error") return end
		local animator = (arenaIsActive and arenaIsActive() and arenaGetAnimator(true)) or findAnimatorIn(inst) or (inst.Parent and findAnimatorIn(inst.Parent)) or findAnimatorIn(currentNode)
		if not animator then ui.toast("No Animator available", "error") return end
		local ok, trackObj = pcall(animator.LoadAnimation, animator, anim)
		if ok and trackObj then
			trackObj.Looped = true
			pcall(function() trackObj:Play() end)
			activeAnimTrack, animPlaying = trackObj, true
			local len = tonumber(trackObj.Length) or 0
			if len <= 0 then
				ui.toast("Started, but the animation may be owner-locked", "error")
			else
				ui.toast(string.format("Animation playing (%.2fs)", len), "success")
			end
		else
			ui.toast("Couldn't load animation", "error")
		end
		refreshActions()
	end

	local function teleportTo(inst)
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then ui.toast("Character not found", "error") return end
		local cf = inst:IsA("BasePart") and inst.CFrame or nil
		if not cf and inst:IsA("Model") then
			local okB, bCf = pcall(inst.GetBoundingBox, inst)
			if okB then cf = bCf end
		end
		if cf then
			hrp.CFrame = cf * CFrame.new(0, 4, 6)
			ui.toast("Teleported", "success")
		else
			ui.toast("This item has no position", "error")
		end
	end

	local bookmarks = {}
	local cameraOverridden = false
	local EditableTypes = {
		number = true, string = true, Vector3 = true, Vector2 = true, Color3 = true,
		UDim = true, UDim2 = true, NumberRange = true, CFrame = true,
	}

	local function isBookmarked(inst)
		for i, b in ipairs(bookmarks) do
			if b == inst then return true, i end
		end
		return false
	end

	local function setHeaderFor(inst)
		local icon, color = ui.iconForClass(inst)
		local okK, kids = pcall(inst.GetChildren, inst)
		local n = okK and #kids or 0
		ui.setHeader({
			name = inst.Name, icon = icon, color = color,
			sub = inst.ClassName .. "  ·  " .. n .. (n == 1 and " child" or " children"),
		})
	end

	refreshProps = function(inst)
		local rows = buildProps(inst)
		ui.setProps(rows)
		computeContents(inst, rows)
	end

	local function applyValue(inst, m, newV)
		local ok = pcall(function() inst[m.name] = newV end)
		if not ok then
			ui.toast("Can't change " .. m.name, "error")
			return
		end
		ui.toast(m.name .. " updated", "success")
		refreshProps(inst)
		if m.name == "Name" or m.name == "Parent" then
			renderTree(true)
			setHeaderFor(inst)
		elseif ui.getMode() == "view" then
			buildPreview(inst)
		end
	end

	local function parseInput(t, text, cur)
		if t == "number" then return tonumber(text) end
		if t == "string" then return text end
		local nums = {}
		for n in string.gmatch(text, "[-+]?%d*%.?%d+") do nums[#nums + 1] = tonumber(n) end
		if t == "Vector3" and #nums >= 3 then return Vector3.new(nums[1], nums[2], nums[3]) end
		if t == "Vector2" and #nums >= 2 then return Vector2.new(nums[1], nums[2]) end
		if t == "UDim" and #nums >= 2 then return UDim.new(nums[1], nums[2]) end
		if t == "UDim2" and #nums >= 4 then return UDim2.new(nums[1], nums[2], nums[3], nums[4]) end
		if t == "NumberRange" and #nums >= 2 then return NumberRange.new(nums[1], nums[2]) end
		if t == "CFrame" and #nums >= 3 then return CFrame.new(nums[1], nums[2], nums[3]) * (cur - cur.Position) end
		if t == "Color3" then
			local hex = string.match(text, "^%s*#?(%x%x%x%x%x%x)%s*$")
			if hex then return Color3.fromHex(hex) end
			if #nums >= 3 then return Color3.fromRGB(nums[1], nums[2], nums[3]) end
		end
		return nil
	end

	local function openEnumMenu(inst, m, v)
		local okE, enumItems = pcall(function() return v.EnumType:GetEnumItems() end)
		if not okE then ui.toast("Can't list the values", "error") return end
		local items = {}
		for _, it in ipairs(enumItems) do
			local current = it == v
			items[#items + 1] = {
				icon = current and "check" or "dot", color = current and Theme.Accent or Theme.SubText,
				title = it.Name, subtitle = "Value " .. it.Value,
				onClick = function() applyValue(inst, m, it) end,
			}
		end
		ui.openMenu({ title = m.name, items = items })
	end

	openPropMenu = function(inst, m, v)
		local t = typeof(v)
		local text = fmtValue(v)
		local editable = bit32.band(m.flags, 4) == 0
		local items = {}
		if editable and t == "boolean" then
			items[#items + 1] = { icon = "check", color = Theme.Accent, title = "Toggle", subtitle = "Set to " .. tostring(not v), onClick = function() applyValue(inst, m, not v) end }
		elseif editable and t == "EnumItem" then
			items[#items + 1] = { icon = "list", color = Theme.Accent, title = "Choose a value", subtitle = "Now " .. v.Name, onClick = function() openEnumMenu(inst, m, v) end }
		elseif editable and EditableTypes[t] then
			items[#items + 1] = {
				icon = "pencil", color = Theme.Accent, title = "Edit value", subtitle = t,
				onClick = function()
					ui.openPrompt({
						title = "Edit " .. m.name, hint = t == "Color3" and "R, G, B (0-255) or #RRGGBB" or ("Type: " .. m.type),
						text = text, confirm = "Apply",
						onSubmit = function(txt)
							local nv = parseInput(t, txt, v)
							if nv == nil then ui.toast("That value isn't valid", "error") else applyValue(inst, m, nv) end
						end,
					})
				end,
			}
		end
		items[#items + 1] = { icon = "copy", title = "Copy value", subtitle = text, onClick = function() copyText(text, "Value copied") end }
		items[#items + 1] = { icon = "hash", title = "Copy property name", subtitle = m.name, onClick = function() copyText(m.name, "Name copied") end }
		ui.openMenu({ title = m.name, items = items })
	end

	local function focusCamera(inst)
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local cf, size
		if inst:IsA("BasePart") then
			cf, size = inst.CFrame, inst.Size
		elseif inst:IsA("Model") then
			local ok, c, s = pcall(inst.GetBoundingBox, inst)
			if ok then cf, size = c, s end
		end
		if not cf then ui.toast("This item has no position", "error") return end
		local dist = math.max(size.Magnitude * 1.2, 6)
		cam.CameraType = Enum.CameraType.Scriptable
		cam.CFrame = CFrame.lookAt(cf.Position + Vector3.new(dist * 0.6, dist * 0.45, dist * 0.6), cf.Position)
		cameraOverridden = true
		ui.toast("Camera moved. Reset it from More", "success")
	end

	local function resetCamera()
		local cam = Workspace.CurrentCamera
		if cam then
			cam.CameraType = Enum.CameraType.Custom
			local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if hum then cam.CameraSubject = hum end
		end
		cameraOverridden = false
		ui.toast("Camera reset", "success")
	end

	openBookmarks = function()
		for i = #bookmarks, 1, -1 do
			if not bookmarks[i].Parent then table.remove(bookmarks, i) end
		end
		if #bookmarks == 0 then
			ui.openMenu({ title = "Saved items", items = { { icon = "bookmark", title = "Nothing saved yet", subtitle = "Select an item, then More, then Save item" } } })
			return
		end
		local items = {}
		for _, b in ipairs(bookmarks) do
			local icon, color = ui.iconForClass(b)
			items[#items + 1] = {
				icon = icon, color = color, title = b.Name, subtitle = safeFullName(b),
				onClick = function()
					reveal(b)
					inspectItem(b)
					if ui.isCompact() then ui.showPage("details") end
				end,
			}
		end
		items[#items + 1] = { icon = "trash", color = Theme.Danger, title = "Clear all", onClick = function() table.clear(bookmarks) ui.toast("Saved list cleared") end }
		ui.openMenu({ title = "Saved items", items = items })
	end

	openMoreMenu = function(inst)
		local marked, idx = isBookmarked(inst)
		local items = {
			{
				icon = "bookmark", color = Theme.Accent, title = marked and "Remove from saved" or "Save item",
				subtitle = marked and "Take it off your saved list" or "Keep it handy in the Saved tab",
				onClick = function()
					if marked then table.remove(bookmarks, idx) else table.insert(bookmarks, inst) end
					ui.toast(marked and "Removed from saved" or "Saved", "success")
				end,
			},
			{ icon = "video", title = "View in world", subtitle = "Move the camera next to it", onClick = function() focusCamera(inst) end },
		}
		if cameraOverridden then
			items[#items + 1] = { icon = "refresh", title = "Reset camera", subtitle = "Back to your character", onClick = resetCamera }
		end
		items[#items + 1] = { section = "Local changes (only you see these)" }
		items[#items + 1] = {
			icon = "pencil", title = "Rename", subtitle = inst.Name,
			onClick = function()
				ui.openPrompt({
					title = "Rename", hint = inst.ClassName, text = inst.Name, confirm = "Rename",
					onSubmit = function(txt)
						if txt ~= "" then applyValue(inst, { name = "Name", type = "string", flags = 0 }, txt) end
					end,
				})
			end,
		}
		items[#items + 1] = {
			icon = "clone", title = "Duplicate", subtitle = "Clone it next to the original",
			onClick = function()
				local ok, clone = pcall(inst.Clone, inst)
				if ok and clone then
					clone.Parent = inst.Parent
					renderTree(true)
					ui.toast("Duplicated", "success")
				else
					ui.toast("This item can't be cloned", "error")
				end
			end,
		}
		items[#items + 1] = {
			icon = "trash", color = Theme.Danger, title = "Delete", subtitle = "Remove it from the game on your client",
			onClick = function()
				ui.openMenu({
					title = "Delete " .. inst.Name .. "?",
					items = {
						{
							icon = "trash", color = Theme.Danger, title = "Delete", subtitle = "This only affects your client",
							onClick = function()
								local ok = pcall(inst.Destroy, inst)
								selectedItem = nil
								renderTree(true)
								inspectItem(nil)
								ui.toast(ok and "Deleted" or "Couldn't delete it", ok and "success" or "error")
							end,
						},
						{ icon = "check", title = "Keep it", subtitle = "Cancel" },
					},
				})
			end,
		}
		ui.openMenu({ title = inst.Name, items = items })
	end

	local TOUCH = UserInputService.TouchEnabled
	local ARENA_CENTER = Vector3.new(8000, 2500, 8000)
	local FLOOR_SIZE = 600
	local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end

	local Arena = {
		active = false, folder = nil, floor = nil, objects = {}, selected = nil, tool = "select",
		snapOn = true, moveSnap = 1, rotSnap = 15, space = "local", physics = false, spin = false,
		fxLoop = true, realChar = false, dragging = false, light = "studio", conns = {},
		history = {}, future = {}, cam = { yaw = 0.8, pitch = 0.4, dist = 36, target = ARENA_CENTER + Vector3.new(0, 4, 0) },
	}

	local LightProps = {
		"Brightness", "ClockTime", "Ambient", "OutdoorAmbient", "ExposureCompensation", "GlobalShadows",
		"FogEnd", "FogStart", "FogColor", "ColorShift_Top", "ColorShift_Bottom",
		"EnvironmentDiffuseScale", "EnvironmentSpecularScale",
	}
	local LightPresets = {
		{ id = "studio", label = "Studio", sub = "Neutral, even light", icon = "bulb", values = {
			Brightness = 2.4, ClockTime = 13, Ambient = rgb(112, 116, 128), OutdoorAmbient = rgb(128, 132, 144),
			ExposureCompensation = 0.15, GlobalShadows = true, FogEnd = 1e6, FogStart = 0, FogColor = rgb(40, 44, 55),
			ColorShift_Top = rgb(0, 0, 0), ColorShift_Bottom = rgb(0, 0, 0),
			EnvironmentDiffuseScale = 0.7, EnvironmentSpecularScale = 0.5 } },
		{ id = "day", label = "Daylight", sub = "Bright sun", icon = "sun", values = {
			Brightness = 3, ClockTime = 14, Ambient = rgb(140, 140, 140), OutdoorAmbient = rgb(150, 150, 150),
			ExposureCompensation = 0, GlobalShadows = true, FogEnd = 1e6,
			ColorShift_Top = rgb(0, 0, 0), ColorShift_Bottom = rgb(0, 0, 0) } },
		{ id = "dusk", label = "Sunset", sub = "Warm low light", icon = "sparkle", values = {
			Brightness = 1.6, ClockTime = 18.2, Ambient = rgb(92, 72, 84), OutdoorAmbient = rgb(112, 86, 96),
			ExposureCompensation = 0.1, GlobalShadows = true, FogEnd = 1e6,
			ColorShift_Top = rgb(255, 150, 90), ColorShift_Bottom = rgb(0, 0, 0) } },
		{ id = "night", label = "Night", sub = "Moonlit", icon = "moon", values = {
			Brightness = 0.7, ClockTime = 0, Ambient = rgb(38, 44, 66), OutdoorAmbient = rgb(48, 54, 78),
			ExposureCompensation = 0.2, GlobalShadows = true, FogEnd = 1e6,
			ColorShift_Top = rgb(0, 0, 0), ColorShift_Bottom = rgb(0, 0, 0) } },
		{ id = "dark", label = "Dark room", sub = "Best for glowing effects", icon = "dot", values = {
			Brightness = 0, ClockTime = 0, Ambient = rgb(18, 18, 26), OutdoorAmbient = rgb(18, 18, 26),
			ExposureCompensation = 0, GlobalShadows = false, FogEnd = 1e6,
			ColorShift_Top = rgb(0, 0, 0), ColorShift_Bottom = rgb(0, 0, 0) } },
	}

	local lightBackup
	local function applyLighting(id)
		local preset
		for _, p in ipairs(LightPresets) do
			if p.id == id then preset = p end
		end
		if not preset then return end
		if not lightBackup then
			lightBackup = { props = {}, moved = {}, effects = {} }
			for _, p in ipairs(LightProps) do lightBackup.props[p] = safeProp(Lighting, p) end
			for _, ch in ipairs(Lighting:GetChildren()) do
				if ch:IsA("Sky") or ch:IsA("Atmosphere") then
					lightBackup.moved[#lightBackup.moved + 1] = ch
				elseif ch:IsA("PostEffect") then
					lightBackup.effects[#lightBackup.effects + 1] = { ch, ch.Enabled }
				end
			end
			for _, ch in ipairs(lightBackup.moved) do pcall(function() ch.Parent = nil end) end
			for _, e in ipairs(lightBackup.effects) do pcall(function() e[1].Enabled = false end) end
		end
		for k, v in pairs(preset.values) do pcall(function() Lighting[k] = v end) end
		Arena.light = id
	end

	local function restoreLighting()
		if not lightBackup then return end
		for k, v in pairs(lightBackup.props) do pcall(function() Lighting[k] = v end) end
		for _, ch in ipairs(lightBackup.moved) do pcall(function() ch.Parent = Lighting end) end
		for _, e in ipairs(lightBackup.effects) do pcall(function() e[1].Enabled = e[2] end) end
		lightBackup = nil
	end

	local function getControls()
		local ok, controls = pcall(function()
			local ps = LocalPlayer:FindFirstChild("PlayerScripts")
			local pm = ps and ps:FindFirstChild("PlayerModule")
			return pm and require(pm):GetControls() or nil
		end)
		return ok and controls or nil
	end

	local function setControlsEnabled(on)
		local c = getControls()
		if c then pcall(function() if on then c:Enable() else c:Disable() end end) end
	end

	local function snapTo(v, step)
		if step <= 0 then return v end
		return math.round(v / step) * step
	end

	local function stripScripts(root)
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("LuaSourceContainer") then pcall(function() d:Destroy() end) end
		end
	end

	local function cloneSafe(inst)
		local ok, clone = pcall(inst.Clone, inst)
		if ok and clone then return clone end
		local was = safeProp(inst, "Archivable")
		pcall(function() inst.Archivable = true end)
		ok, clone = pcall(inst.Clone, inst)
		pcall(function() inst.Archivable = was end)
		return ok and clone or nil
	end

	local function boundsOf(inst)
		if inst:IsA("Model") then
			local ok, cf, size = pcall(inst.GetBoundingBox, inst)
			if ok then return cf, size end
		elseif inst:IsA("BasePart") then
			return inst.CFrame, inst.Size
		end
		local ok, piv = pcall(inst.GetPivot, inst)
		return ok and piv or CFrame.new(ARENA_CENTER), Vector3.new(2, 2, 2)
	end

	local function objScale(o)
		if o.inst:IsA("Model") then
			local ok, s = pcall(o.inst.GetScale, o.inst)
			return ok and s or 1
		elseif o.inst:IsA("BasePart") and o.baseSize then
			return o.inst.Size.X / math.max(o.baseSize.X, 0.001)
		end
		return 1
	end

	local function setScale(o, s)
		s = math.clamp(s, 0.05, 60)
		if o.inst:IsA("Model") then
			pcall(o.inst.ScaleTo, o.inst, s)
		elseif o.inst:IsA("BasePart") and o.baseSize then
			o.inst.Size = o.baseSize * s
		end
	end

	local function dropToFloor(inst)
		local cf, size = boundsOf(inst)
		local hy = (math.abs(cf.RightVector.Y) * size.X + math.abs(cf.UpVector.Y) * size.Y + math.abs(cf.LookVector.Y) * size.Z) / 2
		inst:PivotTo(inst:GetPivot() + Vector3.new(0, ARENA_CENTER.Y - (cf.Position.Y - hy), 0))
	end

	local function placeOnFloor(inst, x, z)
		local cf = boundsOf(inst)
		inst:PivotTo(inst:GetPivot() + Vector3.new(x - cf.Position.X, 0, z - cf.Position.Z))
		dropToFloor(inst)
	end

	local selectObject, buildGizmo, updateFields, updateStats, removeObject, restoreObject

	local function pushHistory(entry)
		Arena.history[#Arena.history + 1] = entry
		table.clear(Arena.future)
		if #Arena.history > 120 then table.remove(Arena.history, 1) end
	end

	local function commitXform(o, bp, bs)
		local ap, as = o.inst:GetPivot(), objScale(o)
		if ap == bp and as == bs then return end
		pushHistory({
			undo = function() o.inst:PivotTo(bp) setScale(o, bs) end,
			redo = function() o.inst:PivotTo(ap) setScale(o, as) end,
		})
	end

	local function registerObject(inst, kind, name, selectable)
		local o = { inst = inst, kind = kind, name = name, selectable = selectable, parent = inst.Parent, anchored = {} }
		if inst:IsA("BasePart") then o.baseSize = inst.Size end
		Arena.objects[#Arena.objects + 1] = o
		updateStats()
		return o
	end

	updateStats = function()
		if Arena.hud then
			local n = #Arena.objects
			Arena.hud.setStats(n .. (n == 1 and " object" or " objects"))
		end
	end

	removeObject = function(o)
		for i, x in ipairs(Arena.objects) do
			if x == o then table.remove(Arena.objects, i) break end
		end
		if Arena.selected == o then selectObject(nil) end
		if o.kind == "sound" or o.kind == "vfx" then
			for _, d in ipairs(o.inst:GetDescendants()) do
				if d:IsA("Sound") then pcall(function() d:Stop() end) end
			end
		end
		pcall(function() o.inst.Parent = nil end)
		if o == Arena.mannequinObj then
			Arena.mannequin, Arena.mannequinObj = nil, nil
			if Arena.hud then Arena.hud.setActive("rig", false) end
		end
		updateStats()
	end

	restoreObject = function(o)
		o.inst.Parent = o.parent
		table.insert(Arena.objects, o)
		if o.kind == "rig" then
			Arena.mannequin, Arena.mannequinObj = o.inst, o
			if Arena.hud then Arena.hud.setActive("rig", true) end
		end
		updateStats()
	end

	local function pushSpawn(o)
		pushHistory({
			undo = function() removeObject(o) end,
			redo = function() restoreObject(o) selectObject(o) end,
		})
	end

	local function buildFloor(folder)
		local floor = Instance.new("Part")
		floor.Name = "ArenaFloor"
		floor.Anchored = true
		floor.CanQuery = false
		floor.Size = Vector3.new(FLOOR_SIZE, 1, FLOOR_SIZE)
		floor.CFrame = CFrame.new(ARENA_CENTER - Vector3.new(0, 0.5, 0))
		floor.Material = Enum.Material.SmoothPlastic
		floor.Color = rgb(32, 36, 47)
		floor.Parent = folder

		local sgui = Instance.new("SurfaceGui")
		sgui.Name = "Grid"
		sgui.Face = Enum.NormalId.Top
		sgui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sgui.CanvasSize = Vector2.new(1200, 1200)
		sgui.LightInfluence = 0
		sgui.Parent = floor
		for i = 0, 60 do
			local major = i % 5 == 0
			local center = i == 30
			local v = Instance.new("Frame")
			v.BorderSizePixel = 0
			v.BackgroundColor3 = center and rgb(84, 154, 255) or rgb(255, 255, 255)
			v.BackgroundTransparency = center and 0.2 or (major and 0.82 or 0.93)
			v.Size = UDim2.new(0, major and 2 or 1, 1, 0)
			v.Position = UDim2.new(i / 60, major and -1 or 0, 0, 0)
			v.Parent = sgui
			local h = Instance.new("Frame")
			h.BorderSizePixel = 0
			h.BackgroundColor3 = center and rgb(244, 100, 100) or rgb(255, 255, 255)
			h.BackgroundTransparency = center and 0.2 or (major and 0.82 or 0.93)
			h.Size = UDim2.new(1, 0, 0, major and 2 or 1)
			h.Position = UDim2.new(0, 0, i / 60, major and -1 or 0)
			h.Parent = sgui
		end
		Arena.floor = floor
	end

	local function clearGizmo()
		if Arena.gizmo then
			for _, g in ipairs(Arena.gizmo) do pcall(function() g:Destroy() end) end
			Arena.gizmo = nil
		end
	end

	updateFields = function()
		local o = Arena.selected
		if not Arena.hud then return end
		if not o or not o.inst.Parent or o.kind == "gui" then
			Arena.hud.setSelection(nil)
			return
		end
		local piv = o.inst:GetPivot()
		local p = piv.Position - ARENA_CENTER
		local rx, ry, rz = piv:ToOrientation()
		Arena.hud.setSelection({
			name = o.name, class = o.inst.ClassName, pos = { p.X, p.Y, p.Z },
			rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, scale = objScale(o),
		})
	end

	buildGizmo = function()
		clearGizmo()
		local o = Arena.selected
		if not o or Arena.tool == "select" or o.kind == "gui" or not o.inst.Parent then return end
		local cf, size = boundsOf(o.inst)
		if Arena.space == "world" then cf = CFrame.new(cf.Position) end
		size = Vector3.new(math.max(size.X, 2), math.max(size.Y, 2), math.max(size.Z, 2))

		local proxy = Instance.new("Part")
		proxy.Name = "GizmoProxy"
		proxy.Anchored = true
		proxy.CanCollide = false
		proxy.CanQuery = false
		proxy.CanTouch = false
		proxy.Transparency = 1
		proxy.Size = size
		proxy.CFrame = cf
		proxy.Parent = Arena.folder
		local items = { proxy }
		local startPivot, startScale, startProxy, startSize

		local function down()
			Arena.dragging = true
			startPivot, startScale, startProxy, startSize = o.inst:GetPivot(), objScale(o), proxy.CFrame, proxy.Size
		end
		local function up()
			if startPivot then commitXform(o, startPivot, startScale) end
			task.delay(0.1, function() Arena.dragging = false end)
			task.defer(buildGizmo)
		end

		if Arena.tool == "move" or Arena.tool == "scale" then
			local h = Instance.new("Handles")
			h.Adornee = proxy
			h.Style = Arena.tool == "move" and Enum.HandlesStyle.Movement or Enum.HandlesStyle.Resize
			h.Color3 = Theme.Accent
			h.Parent = ui.guiRoot
			items[#items + 1] = h
			h.MouseButton1Down:Connect(down)
			h.MouseButton1Up:Connect(up)
			h.MouseDrag:Connect(function(face, distance)
				local n = Vector3.FromNormalId(face)
				if Arena.tool == "move" then
					local d = Arena.snapOn and snapTo(distance, Arena.moveSnap) or distance
					local dir = startProxy:VectorToWorldSpace(n)
					o.inst:PivotTo(startPivot + dir * d)
					proxy.CFrame = startProxy + dir * d
				else
					local ext = math.max(math.abs(n:Dot(startSize)), 0.5)
					local f = math.max((ext + distance) / ext, 0.05)
					if Arena.snapOn then f = math.max(snapTo(f, 0.05), 0.05) end
					setScale(o, startScale * f)
				end
				updateFields()
			end)
		else
			local arc = Instance.new("ArcHandles")
			arc.Adornee = proxy
			arc.Color3 = Theme.Accent
			arc.Parent = ui.guiRoot
			items[#items + 1] = arc
			arc.MouseButton1Down:Connect(down)
			arc.MouseButton1Up:Connect(up)
			arc.MouseDrag:Connect(function(axis, angle)
				local step = math.rad(Arena.rotSnap)
				local a = Arena.snapOn and (math.round(angle / step) * step) or angle
				local worldAxis = startProxy:VectorToWorldSpace(Vector3.FromAxis(axis))
				local pos = startPivot.Position
				o.inst:PivotTo(CFrame.new(pos) * CFrame.fromAxisAngle(worldAxis, a) * (startPivot - pos))
				updateFields()
			end)
		end
		Arena.gizmo = items
	end

	selectObject = function(o)
		Arena.selected = o
		if Arena.highlight then
			pcall(function() Arena.highlight:Destroy() end)
			Arena.highlight = nil
		end
		if o and o.selectable and o.inst.Parent and o.kind ~= "gui" then
			local hl = Instance.new("Highlight")
			hl.Name = "ArenaSelection"
			hl.Adornee = o.inst
			hl.FillTransparency = 0.9
			hl.FillColor = Theme.Accent
			hl.OutlineColor = Theme.Accent
			hl.OutlineTransparency = 0
			hl.Parent = Arena.folder
			Arena.highlight = hl
		end
		buildGizmo()
		updateFields()
	end

	local function objectOfPart(part)
		for _, o in ipairs(Arena.objects) do
			if o.selectable and o.inst.Parent and (part == o.inst or part:IsDescendantOf(o.inst)) then return o end
		end
		return nil
	end

	local function pickAt(pos)
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local list = {}
		for _, o in ipairs(Arena.objects) do
			if o.selectable and o.inst.Parent then list[#list + 1] = o.inst end
		end
		if #list == 0 then selectObject(nil) return end
		local ray = cam:ScreenPointToRay(pos.X, pos.Y)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Include
		params.FilterDescendantsInstances = list
		local res = Workspace:Raycast(ray.Origin, ray.Direction * 1500, params)
		selectObject(res and objectOfPart(res.Instance) or nil)
	end

	local function applyArenaField(kind, axis, value)
		local o = Arena.selected
		if not o or o.kind == "gui" then return end
		local before, beforeScale = o.inst:GetPivot(), objScale(o)
		if kind == "pos" then
			local p = before.Position - ARENA_CENTER
			local comps = { p.X, p.Y, p.Z }
			comps[axis] = value
			o.inst:PivotTo(CFrame.new(ARENA_CENTER + Vector3.new(comps[1], comps[2], comps[3])) * (before - before.Position))
		elseif kind == "rot" then
			local rx, ry, rz = before:ToOrientation()
			local comps = { math.deg(rx), math.deg(ry), math.deg(rz) }
			comps[axis] = value
			o.inst:PivotTo(CFrame.new(before.Position) * CFrame.fromOrientation(math.rad(comps[1]), math.rad(comps[2]), math.rad(comps[3])))
		elseif kind == "scale" then
			setScale(o, value)
		end
		commitXform(o, before, beforeScale)
		buildGizmo()
		updateFields()
	end

	local function arenaUndo()
		local e = table.remove(Arena.history)
		if not e then ui.toast("Nothing to undo") return end
		e.undo()
		table.insert(Arena.future, e)
		buildGizmo()
		updateFields()
	end

	local function arenaRedo()
		local e = table.remove(Arena.future)
		if not e then ui.toast("Nothing to redo") return end
		e.redo()
		table.insert(Arena.history, e)
		buildGizmo()
		updateFields()
	end

	local function setTool(t)
		Arena.tool = t
		if Arena.hud then
			for _, id in ipairs({ "select", "move", "rotate", "scale" }) do Arena.hud.setActive(id, id == t) end
		end
		buildGizmo()
	end

	local function focusSelected()
		local o = Arena.selected
		if not o or o.kind == "gui" then return end
		local cf, size = boundsOf(o.inst)
		Arena.cam.target = cf.Position
		Arena.cam.dist = math.clamp(size.Magnitude * 1.6, 6, 120)
	end

	local function setView(name)
		local c = Arena.cam
		if name == "front" then c.yaw, c.pitch = math.pi / 2, 0.05
		elseif name == "side" then c.yaw, c.pitch = 0, 0.05
		elseif name == "top" then c.pitch = 1.45
		elseif name == "reset" then
			c.yaw, c.pitch, c.dist = 0.8, 0.4, 36
			c.target = ARENA_CENTER + Vector3.new(0, 4, 0)
		end
	end

	local function arenaCameraStep(dt)
		if not Arena.active then return end
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local c = Arena.cam
		if Arena.spin then c.yaw += dt * 0.45 end
		if Arena.realChar then
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp then c.target = hrp.Position + Vector3.new(0, 3, 0) end
		end
		c.pitch = math.clamp(c.pitch, -0.1, 1.45)
		c.dist = math.clamp(c.dist, 2, 260)
		if cam.CameraType ~= Enum.CameraType.Scriptable then cam.CameraType = Enum.CameraType.Scriptable end
		local off = Vector3.new(math.cos(c.yaw) * math.cos(c.pitch), math.sin(c.pitch), math.sin(c.yaw) * math.cos(c.pitch)) * c.dist
		cam.CFrame = CFrame.lookAt(c.target + off, c.target)
	end

	local function orbitBy(dx, dy)
		Arena.cam.yaw -= dx * 0.008
		Arena.cam.pitch += dy * 0.006
	end

	local function panBy(dx, dy)
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local cf, c = cam.CFrame, Arena.cam
		c.target += (-cf.RightVector * dx + cf.UpVector * dy) * (c.dist * 0.0016)
	end

	local function connectArenaInput()
		local dragMode, moved, lastTrans, pinchStart = nil, 0, Vector2.zero, 36
		local function add(c) Arena.conns[#Arena.conns + 1] = c end

		add(UserInputService.InputBegan:Connect(function(input, processed)
			if not Arena.active then return end
			if input.UserInputType == Enum.UserInputType.Keyboard then
				if processed then return end
				local k = input.KeyCode
				local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
				if ctrl and k == Enum.KeyCode.Z then
					if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then arenaRedo() else arenaUndo() end
				elseif ctrl and k == Enum.KeyCode.Y then arenaRedo()
				elseif k == Enum.KeyCode.Q then setTool("select")
				elseif k == Enum.KeyCode.W then setTool("move")
				elseif k == Enum.KeyCode.E then setTool("rotate")
				elseif k == Enum.KeyCode.R then setTool("scale")
				elseif k == Enum.KeyCode.F then focusSelected()
				elseif k == Enum.KeyCode.Delete and Arena.selected then
					local o = Arena.selected
					removeObject(o)
					pushHistory({ undo = function() restoreObject(o) selectObject(o) end, redo = function() removeObject(o) end })
				end
				return
			end
			if processed then return end
			if input.UserInputType == Enum.UserInputType.MouseButton2 then
				dragMode = "orbit"
			elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
				dragMode = "pan"
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 and not Arena.dragging then
				dragMode, moved = "left", 0
			end
		end))

		add(UserInputService.InputChanged:Connect(function(input, processed)
			if not Arena.active then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement and dragMode and not Arena.dragging then
				local d = input.Delta
				local shift = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
				if dragMode == "pan" or (dragMode == "orbit" and shift) then
					panBy(d.X, d.Y)
				elseif dragMode == "orbit" then
					orbitBy(d.X, d.Y)
				elseif dragMode == "left" then
					moved += math.abs(d.X) + math.abs(d.Y)
					if moved > 6 then
						if shift then panBy(d.X, d.Y) else orbitBy(d.X, d.Y) end
					end
				end
			elseif input.UserInputType == Enum.UserInputType.MouseWheel and not processed then
				Arena.cam.dist *= (1 - input.Position.Z * 0.1)
			end
		end))

		add(UserInputService.InputEnded:Connect(function(input)
			if not Arena.active then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				if dragMode == "left" and moved <= 6 and not Arena.dragging then pickAt(input.Position) end
				dragMode = nil
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
				dragMode = nil
			end
		end))

		add(UserInputService.TouchPan:Connect(function(positions, translation, _, state, processed)
			if not Arena.active or processed or Arena.dragging then return end
			if state == Enum.UserInputState.Begin then
				lastTrans = translation
				return
			end
			local d = translation - lastTrans
			lastTrans = translation
			if #positions >= 2 then panBy(d.X, d.Y) else orbitBy(d.X, d.Y) end
		end))

		add(UserInputService.TouchPinch:Connect(function(_, scale, _, state, processed)
			if not Arena.active or processed or Arena.dragging then return end
			if state == Enum.UserInputState.Begin then
				pinchStart = Arena.cam.dist
			else
				Arena.cam.dist = pinchStart / math.max(scale, 0.1)
			end
		end))

		add(UserInputService.TouchTapInWorld:Connect(function(position, processed)
			if Arena.active and not processed and not Arena.dragging then pickAt(position) end
		end))
	end

	ensureMannequin = function()
		if Arena.mannequin and Arena.mannequin.Parent then return Arena.mannequin end
		local char = LocalPlayer.Character
		if not char then ui.toast("Your character isn't loaded yet", "error") return nil end
		local clone = cloneSafe(char)
		if not clone then ui.toast("Couldn't copy your character", "error") return nil end
		stripScripts(clone)
		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("Sound") then pcall(function() d:Destroy() end) end
		end
		clone.Name = "Mannequin"
		clone.Parent = Arena.folder
		clone:PivotTo(CFrame.new(Arena.cam.target.X, ARENA_CENTER.Y + 6, Arena.cam.target.Z))
		local hrp = clone:FindFirstChild("HumanoidRootPart")
		if hrp then hrp.Anchored = true end
		local hum = clone:FindFirstChildOfClass("Humanoid")
		if hum then hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
		dropToFloor(clone)
		Arena.mannequin = clone
		Arena.mannequinObj = registerObject(clone, "rig", "Mannequin", true)
		if Arena.hud then Arena.hud.setActive("rig", true) end
		return clone
	end

	arenaGetAnimator = function(create)
		if not Arena.active then return nil end
		local rig = Arena.mannequin
		if (not rig or not rig.Parent) and create then rig = ensureMannequin() end
		return rig and findAnimatorIn(rig) or nil
	end

	arenaIsActive = function() return Arena.active end

	local HostClasses = {
		"ParticleEmitter", "Fire", "Smoke", "Sparkles", "Attachment", "Light", "Sound", "Decal", "Texture",
		"SurfaceGui", "BillboardGui", "Highlight",
	}

	spawnInArena = function(inst)
		if not Arena.active then return nil end
		if inst:IsA("LuaSourceContainer") then ui.toast("Scripts can't be previewed", "error") return nil end
		if inst:IsA("Beam") or inst:IsA("Trail") then
			ui.toast("Send the parent model instead, it needs its attachments", "error")
			return nil
		end
		local clone = cloneSafe(inst)
		if not clone then ui.toast("This item can't be copied", "error") return nil end
		stripScripts(clone)
		local tx, tz = Arena.cam.target.X, Arena.cam.target.Z

		if clone:IsA("Accessory") or clone:IsA("Tool") or clone:IsA("Clothing") or clone:IsA("ShirtGraphic") or clone:IsA("BodyColors") or clone:IsA("CharacterMesh") then
			local rig = ensureMannequin()
			if not rig then clone:Destroy() return nil end
			local hum = rig:FindFirstChildOfClass("Humanoid")
			if clone:IsA("Accessory") then
				if hum then pcall(hum.AddAccessory, hum, clone) else clone.Parent = rig end
			elseif clone:IsA("Tool") then
				clone.Parent = rig
				if hum then pcall(hum.EquipTool, hum, clone) end
			else
				for _, ch in ipairs(rig:GetChildren()) do
					if ch.ClassName == clone.ClassName then ch:Destroy() end
				end
				clone.Parent = rig
			end
			ui.toast("Added to the mannequin", "success")
			return Arena.mannequinObj
		end

		if clone:IsA("ScreenGui") or clone:IsA("GuiObject") then
			local holder = clone
			if not clone:IsA("ScreenGui") then
				holder = Instance.new("ScreenGui")
				clone.Parent = holder
			end
			holder.Name = "ArenaGui_" .. inst.Name
			holder.ResetOnSpawn = false
			holder.IgnoreGuiInset = true
			holder.DisplayOrder = 9990
			holder.Parent = ui.guiRoot
			local o = registerObject(holder, "gui", inst.Name, false)
			ui.toast("Showing it on screen", "success")
			return o
		end

		local isHost = false
		for _, c in ipairs(HostClasses) do
			if clone:IsA(c) then isHost = true break end
		end
		if isHost then
			local visible = clone:IsA("Decal") or clone:IsA("Texture") or clone:IsA("SurfaceGui")
			local host = Instance.new("Part")
			host.Name = "ArenaHost_" .. inst.Name
			host.Anchored = true
			host.CanCollide = false
			host.Size = visible and Vector3.new(6, 6, 1) or Vector3.new(1, 1, 1)
			host.Transparency = visible and 0 or 1
			host.Color = rgb(160, 164, 176)
			host.Material = Enum.Material.SmoothPlastic
			host.CFrame = CFrame.new(tx, ARENA_CENTER.Y + (visible and 4 or 3), tz)
			clone.Parent = host
			host.Parent = Arena.folder
			if clone:IsA("Sound") then
				clone.Looped = true
				pcall(function() clone:Play() end)
			end
			local o = registerObject(host, clone:IsA("Sound") and "sound" or "vfx", inst.Name, true)
			pushSpawn(o)
			selectObject(o)
			return o
		end

		local root = clone
		if not (clone:IsA("Model") or clone:IsA("BasePart")) then
			local m = Instance.new("Model")
			m.Name = clone.Name
			for _, ch in ipairs(clone:GetChildren()) do ch.Parent = m end
			clone:Destroy()
			root = m
		end
		local hasPart = root:IsA("BasePart") or root:FindFirstChildWhichIsA("BasePart", true) ~= nil
		if not hasPart then
			root:Destroy()
			ui.toast("Nothing visible to show", "error")
			return nil
		end

		local o
		root.Parent = Arena.folder
		o = registerObject(root, root:IsA("BasePart") and "part" or "model", inst.Name, true)
		local parts = {}
		if root:IsA("BasePart") then parts[1] = root end
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("BasePart") then parts[#parts + 1] = d end
		end
		for _, p in ipairs(parts) do
			o.anchored[p] = p.Anchored
			p.Anchored = not Arena.physics and true or p.Anchored
		end
		placeOnFloor(root, tx, tz)
		pushSpawn(o)
		selectObject(o)
		return o
	end

	local function arenaClearAll()
		clearGizmo()
		selectObject(nil)
		for i = #Arena.objects, 1, -1 do
			local o = Arena.objects[i]
			pcall(function() o.inst:Destroy() end)
		end
		table.clear(Arena.objects)
		Arena.mannequin, Arena.mannequinObj = nil, nil
		table.clear(Arena.history)
		table.clear(Arena.future)
		if Arena.hud then Arena.hud.setActive("rig", false) end
		updateStats()
	end

	local function openLightMenu()
		local items = {}
		for _, p in ipairs(LightPresets) do
			local on = Arena.light == p.id
			items[#items + 1] = {
				icon = on and "check" or p.icon, color = on and Theme.Accent or nil, title = p.label,
				subtitle = p.sub, onClick = function() applyLighting(p.id) end,
			}
		end
		ui.openMenu({ title = "Lighting", items = items })
	end

	local function openCameraMenu()
		ui.openMenu({
			title = "Camera",
			items = {
				{ icon = "refresh", title = "Reset view", subtitle = "Back to the default angle", onClick = function() setView("reset") end },
				{ icon = "crosshair", title = "Focus selection", subtitle = "Center the camera on it", onClick = focusSelected },
				{ section = "Angles" },
				{ icon = "eye", title = "Front", onClick = function() setView("front") end },
				{ icon = "eye", title = "Side", onClick = function() setView("side") end },
				{ icon = "eye", title = "Top", onClick = function() setView("top") end },
			},
		})
	end

	local function openSceneMenu()
		local items = {}
		for _, o in ipairs(Arena.objects) do
			local icon, color = ui.iconForClass(o.inst)
			if o.kind == "gui" then icon, color = "window", Theme.SubText end
			items[#items + 1] = {
				icon = icon, color = color, title = o.name, subtitle = o.kind,
				onClick = function()
					if o.selectable then
						selectObject(o)
						focusSelected()
					end
				end,
			}
		end
		if #items == 0 then
			items[1] = { icon = "layers", title = "The arena is empty", subtitle = "Pick an item and tap Arena" }
		else
			items[#items + 1] = { icon = "eraser", color = Theme.Danger, title = "Clear arena", subtitle = "Remove everything", onClick = arenaClearAll }
		end
		ui.openMenu({ title = "Scene", items = items })
	end

	local function toggleMannequin()
		if Arena.mannequin and Arena.mannequin.Parent then
			local o = Arena.mannequinObj
			removeObject(o)
			pushHistory({ undo = function() restoreObject(o) end, redo = function() removeObject(o) end })
		else
			local rig = ensureMannequin()
			if rig then
				pushSpawn(Arena.mannequinObj)
				selectObject(Arena.mannequinObj)
			end
		end
	end

	local function toggleRealCharacter()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then ui.toast("Your character isn't loaded yet", "error") return end
		if not Arena.realChar then
			Arena.savedCharCF = hrp.CFrame
			hrp.CFrame = CFrame.new(ARENA_CENTER + Vector3.new(0, 5, 14))
			Arena.realChar = true
			setControlsEnabled(true)
			ui.toast("You're in the arena. Other players can see this", "info")
		else
			if Arena.savedCharCF then hrp.CFrame = Arena.savedCharCF end
			Arena.realChar = false
			setControlsEnabled(false)
			ui.toast("Back where you were")
		end
		if Arena.hud then Arena.hud.setActive("me", Arena.realChar) end
	end

	local function replayEffects()
		local n = 0
		for _, o in ipairs(Arena.objects) do
			for _, em in ipairs(collectEmitters(o.inst)) do
				n += 1
				pcall(function() em:Emit(math.clamp(tonumber(em.Rate) or 20, 10, 60)) end)
			end
			for _, d in ipairs(o.inst:GetDescendants()) do
				if d:IsA("Sound") then pcall(function() d:Play() end) end
			end
		end
		ui.toast(n > 0 and ("Replayed " .. n .. " emitters") or "No emitters in the arena", n > 0 and "success" or "info")
	end

	local function duplicateSelected()
		local o = Arena.selected
		if not o or o.kind == "gui" or o.kind == "rig" then ui.toast("Select an object first", "error") return end
		local clone = cloneSafe(o.inst)
		if not clone then ui.toast("Couldn't duplicate it", "error") return end
		clone.Parent = Arena.folder
		local cf, size = boundsOf(clone)
		clone:PivotTo(clone:GetPivot() + Vector3.new(size.X + 1.5, 0, 0))
		local n = registerObject(clone, o.kind, o.name, true)
		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("BasePart") then n.anchored[d] = d.Anchored end
		end
		pushSpawn(n)
		selectObject(n)
	end

	local function deleteSelected()
		local o = Arena.selected
		if not o then ui.toast("Select an object first", "error") return end
		removeObject(o)
		pushHistory({ undo = function() restoreObject(o) selectObject(o) end, redo = function() removeObject(o) end })
	end

	local function buildHudTools()
		local function toggle(id, key, after)
			return function()
				Arena[key] = not Arena[key]
				Arena.hud.setActive(id, Arena[key])
				if after then after() end
			end
		end
		return {
			{ id = "select", icon = "mouse-pointer-2", label = "Select (Q)", onClick = function() setTool("select") end },
			{ id = "move", icon = "move-3d", label = "Move (W)", onClick = function() setTool("move") end },
			{ id = "rotate", icon = "rotate-3d", label = "Rotate (E)", onClick = function() setTool("rotate") end },
			{ id = "scale", icon = "scale-3d", label = "Scale (R)", onClick = function() setTool("scale") end },
			{ sep = true },
			{ id = "snap", icon = "magnet", label = "Snapping", onClick = toggle("snap", "snapOn") },
			{
				id = "space", icon = "globe", label = "World space (off = local)",
				onClick = function()
					Arena.space = Arena.space == "local" and "world" or "local"
					Arena.hud.setActive("space", Arena.space == "world")
					buildGizmo()
				end,
			},
			{
				id = "grid", icon = "grid-3x3", label = "Grid",
				onClick = function()
					local g = Arena.floor and Arena.floor:FindFirstChild("Grid")
					if g then
						g.Enabled = not g.Enabled
						Arena.hud.setActive("grid", g.Enabled)
					end
				end,
			},
			{
				id = "physics", icon = "atom", label = "Physics",
				onClick = function()
					Arena.physics = not Arena.physics
					Arena.hud.setActive("physics", Arena.physics)
					for _, o in ipairs(Arena.objects) do
						for part, orig in pairs(o.anchored) do
							if part.Parent then part.Anchored = (not Arena.physics) or orig end
						end
					end
				end,
			},
			{ sep = true },
			{ id = "light", icon = "sun", label = "Lighting", onClick = openLightMenu },
			{ id = "camera", icon = "video", label = "Camera", onClick = openCameraMenu },
			{ id = "spin", icon = "rotate-cw", label = "Turntable", onClick = toggle("spin", "spin") },
			{ sep = true },
			{
				id = "add", icon = "plus", label = "Add the selected item",
				onClick = function()
					if selectedItem then
						sendToArena(selectedItem)
					else
						ui.setPanelVisible(true)
						ui.toast("Pick an item, then tap Arena")
					end
				end,
			},
			{ id = "rig", icon = "person-standing", label = "Mannequin", onClick = toggleMannequin },
			{ id = "me", icon = "user-round", label = "Bring my character", onClick = toggleRealCharacter },
			{ id = "fx", icon = "sparkles", label = "Replay effects", onClick = replayEffects },
			{ id = "scene", icon = "layers", label = "Scene objects", onClick = openSceneMenu },
			{ sep = true },
			{ id = "dup", icon = "copy-plus", label = "Duplicate", onClick = duplicateSelected },
			{
				id = "drop", icon = "arrow-down-to-line", label = "Drop to floor",
				onClick = function()
					local o = Arena.selected
					if not o or o.kind == "gui" then return end
					local bp, bs = o.inst:GetPivot(), objScale(o)
					dropToFloor(o.inst)
					commitXform(o, bp, bs)
					buildGizmo()
					updateFields()
				end,
			},
			{ id = "focus", icon = "crosshair", label = "Focus (F)", onClick = focusSelected },
			{ id = "undo", icon = "undo-2", label = "Undo", onClick = arenaUndo },
			{ id = "redo", icon = "redo-2", label = "Redo", onClick = arenaRedo },
			{ id = "delete", icon = "trash-2", color = Theme.Danger, label = "Delete (Del)", onClick = deleteSelected },
			{ id = "clear", icon = "eraser", color = Theme.Danger, label = "Clear arena", onClick = arenaClearAll },
		}
	end

	enterArena = function()
		if Arena.active then return end
		Arena.active = true
		local old = Workspace:FindFirstChild("InspectorArena")
		if old then old:Destroy() end
		local folder = Instance.new("Folder")
		folder.Name = "InspectorArena"
		folder.Parent = Workspace
		Arena.folder = folder
		buildFloor(folder)

		local cam = Workspace.CurrentCamera
		Arena.savedCam = cam and { FOV = cam.FieldOfView } or nil
		setView("reset")
		applyLighting(Arena.light)
		setControlsEnabled(false)

		local hud = ui.createArenaHud()
		Arena.hud = hud
		hud.onExit = function() exitArena() end
		hud.onPanel = function() ui.setPanelVisible(not ui.getPanelVisible()) end
		hud.onField = applyArenaField
		hud.onRefresh = updateFields
		hud.setTools(buildHudTools())
		hud.setHint(TOUCH and "Drag to orbit  ·  Pinch to zoom  ·  Two fingers to pan  ·  Tap to select"
			or "Right-drag orbit  ·  Wheel zoom  ·  Shift+drag pan  ·  Q W E R tools  ·  F focus")
		hud.setActive("snap", Arena.snapOn)
		hud.setActive("grid", true)
		setTool("select")
		updateStats()
		updateFields()

		ui.setArenaMode(true)
		ui.setPanelVisible(false)
		hud.setVisible(true)

		RunService:BindToRenderStep("InspectorArenaCam", Enum.RenderPriority.Camera.Value + 10, arenaCameraStep)
		connectArenaInput()

		task.spawn(function()
			while Arena.active do
				task.wait(1.6)
				if Arena.active and Arena.fxLoop then
					for _, o in ipairs(Arena.objects) do
						if o.kind ~= "gui" and o.inst.Parent then
							for _, em in ipairs(collectEmitters(o.inst)) do
								if not em.Enabled then
									pcall(function() em:Emit(math.clamp(tonumber(em.Rate) or 20, 8, 40)) end)
								end
							end
						end
					end
				end
			end
		end)
		ui.toast("Arena ready. Pick an item and tap Arena", "success")
	end

	exitArena = function()
		if not Arena.active then return end
		Arena.active = false
		pcall(function() RunService:UnbindFromRenderStep("InspectorArenaCam") end)
		for _, c in ipairs(Arena.conns) do pcall(function() c:Disconnect() end) end
		table.clear(Arena.conns)
		clearGizmo()
		if Arena.highlight then pcall(function() Arena.highlight:Destroy() end) Arena.highlight = nil end
		for _, o in ipairs(Arena.objects) do
			if o.kind == "gui" then pcall(function() o.inst:Destroy() end) end
		end
		if Arena.folder then pcall(function() Arena.folder:Destroy() end) end
		table.clear(Arena.objects)
		table.clear(Arena.history)
		table.clear(Arena.future)
		Arena.folder, Arena.floor, Arena.selected, Arena.mannequin, Arena.mannequinObj = nil, nil, nil, nil, nil
		if Arena.realChar then
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp and Arena.savedCharCF then hrp.CFrame = Arena.savedCharCF end
			Arena.realChar = false
		end
		restoreLighting()
		setControlsEnabled(true)
		local cam = Workspace.CurrentCamera
		if cam then
			cam.CameraType = Enum.CameraType.Custom
			local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if hum then cam.CameraSubject = hum end
			if Arena.savedCam then cam.FieldOfView = Arena.savedCam.FOV end
		end
		if Arena.hud then
			Arena.hud.setVisible(false)
			Arena.hud.setSelection(nil)
		end
		ui.setArenaMode(false)
		ui.setPanelVisible(true)
		ui.toast("You left the arena")
	end

	sendToArena = function(inst)
		if not Arena.active then enterArena() end
		if inst:IsA("Animation") then
			local animator = arenaGetAnimator(true)
			if animator then
				toggleAnim(inst)
			end
			ui.setPanelVisible(false)
			return
		end
		local o = spawnInArena(inst)
		if o then ui.setPanelVisible(false) end
	end

	refreshActions = function()
		local inst = selectedItem
		if not inst then ui.setActions({}) return end
		local acts = {
			{ icon = "download", label = "Export", primary = true, onClick = function() openExportMenu(inst) end },
			{ icon = "copy", label = "Copy", onClick = function() openCopyMenu(inst) end },
		}
		if searchActive then
			acts[#acts + 1] = { icon = "list", label = "Reveal", onClick = function() reveal(inst) end }
		end
		if hasChildren(inst) then
			acts[#acts + 1] = { icon = "enter", label = "Focus", onClick = function() navigateTo(inst, true) end }
		end
		if inst:IsA("BasePart") or inst:IsA("Model") then
			acts[#acts + 1] = { icon = "crosshair", label = "Teleport", onClick = function() teleportTo(inst) end }
		end
		if findDesc(inst, "Sound") then
			acts[#acts + 1] = {
				icon = previewSound and "stop" or "speaker", color = previewSound and Theme.Danger or Theme.Success,
				label = previewSound and "Stop sound" or "Play sound", onClick = function() toggleSound(inst) end,
			}
		end
		if findDesc(inst, "Animation") then
			acts[#acts + 1] = {
				icon = animPlaying and "stop" or "play", color = animPlaying and Theme.Danger or Theme.Success,
				label = animPlaying and "Stop anim" or "Play anim", onClick = function() toggleAnim(inst) end,
			}
		end
		if not inst:IsA("LuaSourceContainer") then
			acts[#acts + 1] = { icon = "orbit", label = arenaIsActive() and "To arena" or "Arena", onClick = function() sendToArena(inst) end }
		end
		acts[#acts + 1] = { icon = "ellipsis", label = "More", onClick = function() openMoreMenu(inst) end }
		ui.setActions(acts)
	end

	local function markSelected(old, new)
		if old and rowMap[old] then rowMap[old].setSelected(false) end
		if new and rowMap[new] then rowMap[new].setSelected(true) end
	end

	inspectItem = function(inst)
		local old = selectedItem
		selectedItem = inst
		markSelected(old, inst)
		stopAudioPreview()
		stopAnimPreview()

		if not inst then
			ui.setHeader(nil)
			ui.setProps({})
			buildPreview(nil)
			clearHighlight()
			refreshActions()
			return
		end

		local icon, color = ui.iconForClass(inst)
		local okK, kids = pcall(inst.GetChildren, inst)
		local n = okK and #kids or 0
		ui.setHeader({
			name = inst.Name, icon = icon, color = color,
			sub = inst.ClassName .. "  ·  " .. n .. (n == 1 and " child" or " children"),
		})

		local rows = buildProps(inst)
		ui.setProps(rows, true)
		computeContents(inst, rows)

		local isScript = inst:IsA("LuaSourceContainer")
		local mode = ui.getMode()
		if isScript and mode == "view" then mode = "src" end
		if not isScript and mode == "src" then mode = "view" end
		ui.setMode(mode)

		previewDirty = true
		if mode == "view" then
			buildPreview(inst)
			previewDirty = false
		elseif mode == "src" then
			loadScriptSource(inst)
		end
		syncHint()

		applyHighlight(inst)
		refreshActions()
	end

	ui.onModeChanged = function(mode)
		if mode == "view" then
			if previewDirty then
				buildPreview(selectedItem)
				previewDirty = false
			end
			syncHint()
		elseif mode == "src" then
			if selectedItem and selectedItem:IsA("LuaSourceContainer") then
				loadScriptSource(selectedItem)
			else
				ui.setSource("-- Select a script to view its source", true)
			end
		end
	end

	local function selectItem(inst)
		inspectItem(inst)
		if ui.isCompact() then ui.showPage("details") end
	end

	local function rootIndexOf(node)
		for i, r in ipairs(roots) do
			if r.inst == node then return i end
		end
		return nil
	end

	local function buildFlat(limit)
		local out, truncated = {}, false
		local function walk(node, depth)
			local ok, kids = pcall(node.GetChildren, node)
			if not ok then return false end
			for _, ch in ipairs(kids) do
				if #out >= limit then truncated = true return true end
				out[#out + 1] = { inst = ch, depth = depth }
				if expanded[ch] then
					if walk(ch, depth + 1) then return true end
				end
			end
			return false
		end
		walk(currentNode, 0)
		return out, truncated
	end

	renderTree = function(keepScroll)
		local pos = ui.treeFrame.CanvasPosition
		ui.clearTree()
		table.clear(rowMap)
		ui.setPath(safeFullName(currentNode))

		local items, truncated = {}, false
		if searchActive then
			for i = 1, math.min(#searchResults, shownLimit) do
				local d = searchResults[i]
				items[i] = { inst = d, depth = 0, context = d.ClassName .. "  ·  " .. (d.Parent and d.Parent.Name or "") }
			end
			truncated = #searchResults > shownLimit
		else
			items, truncated = buildFlat(shownLimit)
		end

		if #items == 0 then
			ui.setEmpty(searchActive and ("No results for “" .. currentQuery .. "”") or "This branch is empty")
			return
		end
		ui.setEmpty(nil)

		for i, it in ipairs(items) do
			local ch = it.inst
			local row = ui.createRow({
				instance = ch, depth = it.depth, context = it.context, order = i,
				hasChildren = (not searchActive) and hasChildren(ch),
				expanded = expanded[ch], selected = ch == selectedItem,
			})
			rowMap[ch] = row
			row.button.Activated:Connect(function() selectItem(ch) end)
			row.chevron.Activated:Connect(function()
				expanded[ch] = not expanded[ch]
				renderTree(true)
			end)
		end

		if truncated then
			local more = ui.createRow({ name = "Show more", className = "", icon = "plus", iconColor = Theme.Accent, order = #items + 1 })
			more.nameLabel.TextColor3 = Theme.Accent
			more.button.Activated:Connect(function()
				shownLimit += MAX_ROWS
				renderTree(true)
			end)
		end

		if keepScroll then
			task.defer(function() ui.treeFrame.CanvasPosition = pos end)
		end
	end

	local function resetSearch()
		currentQuery = ""
		searchActive = false
		searchToken += 1
		if ui.searchBox.Text ~= "" then ui.searchBox.Text = "" end
	end

	navigateTo = function(node, push)
		if not node then return end
		if push and node ~= currentNode then table.insert(historyStack, currentNode) end
		currentNode = node
		shownLimit = MAX_ROWS
		resetSearch()
		ui.setActiveRoot(rootIndexOf(node))
		renderTree(false)
		ui.treeFrame.CanvasPosition = Vector2.new(0, 0)
		ui.showPage("explorer")
		refreshActions()
	end

	reveal = function(inst)
		resetSearch()
		local cur, under = inst.Parent, false
		while cur do
			if cur == currentNode then under = true break end
			cur = cur.Parent
		end
		if not under and inst.Parent then currentNode = inst.Parent end
		local p = inst.Parent
		while p and p ~= currentNode do
			expanded[p] = true
			p = p.Parent
		end
		selectedItem = inst
		local flat = buildFlat(1e9)
		for i, it in ipairs(flat) do
			if it.inst == inst then shownLimit = math.max(shownLimit, i + 30) break end
		end
		ui.setActiveRoot(rootIndexOf(currentNode))
		renderTree(false)
		task.spawn(function()
			task.wait(0.05)
			local row = rowMap[inst]
			if row then
				local y = row.button.AbsolutePosition.Y - ui.treeFrame.AbsolutePosition.Y + ui.treeFrame.CanvasPosition.Y
				ui.treeFrame.CanvasPosition = Vector2.new(0, math.max(0, y - 60))
			end
		end)
		ui.showPage("explorer")
		refreshActions()
	end

	local function runSearch(text, my)
		local q = string.lower(text)
		local classOnly = false
		local prefixed = string.match(q, "^class:%s*(.*)$") or string.match(q, "^c:%s*(.*)$")
		if prefixed then
			classOnly = true
			q = prefixed
		end
		if q == "" then return end
		local ok, desc = pcall(currentNode.GetDescendants, currentNode)
		if not ok then return end
		local results = {}
		for i, d in ipairs(desc) do
			if my ~= searchToken then ui.setStatus(nil) return end
			if (not classOnly and string.find(string.lower(d.Name), q, 1, true)) or string.find(string.lower(d.ClassName), q, 1, true) then
				results[#results + 1] = d
				if #results >= MAX_RESULTS then break end
			end
			if i % 4000 == 0 then
				ui.setStatus("Searching…", i / #desc)
				task.wait()
			end
		end
		if my ~= searchToken then ui.setStatus(nil) return end
		ui.setStatus(nil)
		searchResults = results
		searchActive = true
		shownLimit = MAX_ROWS
		renderTree(false)
		refreshActions()
	end

	ui.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		local text = ui.searchBox.Text
		if text == currentQuery then return end
		currentQuery = text
		searchToken += 1
		local my = searchToken
		if text == "" then
			searchActive = false
			shownLimit = MAX_ROWS
			renderTree(false)
			refreshActions()
			return
		end
		task.delay(0.25, function()
			if my == searchToken then runSearch(text, my) end
		end)
	end)

	do
		local dragInput, lastPos
		ui.vp.InputBegan:Connect(function(input)
			if dragInput then return end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragInput, lastPos = input, input.Position
				autoRotate = false
			end
		end)
		ui.vp.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseWheel then
				camDistFactor = math.clamp(camDistFactor - input.Position.Z * 0.15, 0.5, 3.5)
			end
		end)
		track(UserInputService.InputChanged:Connect(function(input)
			if not dragInput then return end
			local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement
			local isTouch = input.UserInputType == Enum.UserInputType.Touch and input == dragInput
			if not (isMouse or isTouch) then return end
			local d = input.Position - lastPos
			lastPos = input.Position
			camYaw -= d.X * 0.01
			camPitch = math.clamp(camPitch + d.Y * 0.008, -1.2, 1.2)
		end))
		track(UserInputService.InputEnded:Connect(function(input)
			if input == dragInput then dragInput = nil end
		end))
	end

	for _, entry in ipairs(ui.rootBtns) do
		entry.button.Activated:Connect(function()
			if entry.root.special == "bookmarks" then
				openBookmarks()
				return
			end
			selectedItem = nil
			navigateTo(entry.root.inst, true)
			inspectItem(nil)
		end)
	end

	ui.buttons.back.Activated:Connect(function()
		local prev = table.remove(historyStack)
		if prev and prev.Parent then
			currentNode = prev
			shownLimit = MAX_ROWS
			resetSearch()
			ui.setActiveRoot(rootIndexOf(prev))
			renderTree(false)
		end
	end)

	ui.buttons.up.Activated:Connect(function()
		if currentNode.Parent and currentNode ~= game then
			navigateTo(currentNode.Parent, true)
		end
	end)

	ui.buttons.rot.Activated:Connect(function()
		autoRotate = not autoRotate
		ui.toast(autoRotate and "Auto-rotate on" or "Auto-rotate off")
	end)
	ui.buttons.zoomIn.Activated:Connect(function()
		if previewGuiScale then
			guiFitMode = false
			previewGuiScale.Scale = math.clamp(previewGuiScale.Scale + 0.15, 0.2, 2.0)
			return
		end
		camDistFactor = math.clamp(camDistFactor - 0.25, 0.5, 3.5)
	end)
	ui.buttons.zoomOut.Activated:Connect(function()
		if previewGuiScale then
			guiFitMode = false
			previewGuiScale.Scale = math.clamp(previewGuiScale.Scale - 0.15, 0.2, 2.0)
			return
		end
		camDistFactor = math.clamp(camDistFactor + 0.25, 0.5, 3.5)
	end)
	ui.buttons.hl.Activated:Connect(function()
		if activeHighlight then clearHighlight() else applyHighlight(selectedItem) end
	end)
	ui.buttons.fx.Activated:Connect(function()
		if previewGuiHolder then
			guiFitMode = not guiFitMode
			if guiFitMode then updateGuiScale() else previewGuiScale.Scale = 1 end
			ui.toast(guiFitMode and "GUI fit mode" or "GUI 1:1 mode")
			return
		end
		local n = pulseVfx(previewWorld or selectedItem)
		ui.toast(n > 0 and ("Pulsed " .. n .. " effects") or "No effects found", n > 0 and "success" or "error")
	end)

	ui.buttons.arena.Activated:Connect(function()
		if arenaIsActive() then
			ui.setPanelVisible(false)
		else
			enterArena()
		end
	end)

	ui.buttons.close.Activated:Connect(function()
		if arenaIsActive() then exitArena() end
		searchToken += 1
		countToken += 1
		clearPreview()
		stopAudioPreview()
		clearHighlight()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		table.clear(conns)
		ui.destroy()
	end)

	ui.setActiveRoot(1)
	renderTree(false)
	inspectItem(nil)
end

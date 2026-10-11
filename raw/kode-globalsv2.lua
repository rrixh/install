-- function:kode() globals v2

-- QUICK REFERENCE (dot calls, not colon calls)
-- local k = loadstring(game:HttpGet("YOUR_UPDATED_RAW_URL", true))()
-- k.get.Players == k.get("Players"); k.safeget is the same accessor.
-- k.plrs() returns the cached cloneref Players service; k.plr() returns LocalPlayer.
-- k.plr(), k.user(), k.displayname(), k.char(), k.hum(), k.hrp(), k.head()
-- Optional player: k.hrp("Username", 5), k.char(otherPlayer, 0).
-- Timeout defaults to k.Settings.WaitTimeout (10s); zero means no waiting.
-- k.getlimb("left arm"), k.getlimb("RightLowerLeg", otherPlayer, 0)
-- Generic arm/leg uses the upper segment on R15; no guessed arbitrary rig names.
-- k.plrkount(), k.maxplrs()
-- Internal lookups handle spawning, missing parts, and replacement characters.
-- char/hrp/head/getlimb wait past dead or detached characters; health/hum can read death (0).
-- k.hum() returns a Humanoid Instance; k.hum is a callable table/proxy.
-- k.hum.Health / k.hum.Health = 50; k.hum.Head / k.hum["Head"] are shortcuts.
-- k.health() reads local health; k.health(50) sets it and returns actual health.
-- k.hp and k.life are aliases. k.health("Username") reads another player; no nil placeholder needed.
-- k.health(50, otherPlayer) attempts to set that player. Nil/error on failure.
-- Setting health is a local property write; authoritative server health may override it.
-- health(50) SETS health; it is not an equality test. Use health() == 50 to compare.
-- MaxHealth is not raised automatically; zero is a valid amount and is truthy in Lua.
-- k.tp("near") / k.tp("far", "tween", 2) / k.tp("random", "instant")
-- k.tp("near", nil, 2) / k.tp("Username", "tween", 2)
-- k.tp(x, y, z, seconds), k.tp(partOrVectorOrCFrame, seconds) still work.
-- Tween targets the destination at call time, not a continuously moving player.
-- Returns tweenOrNil, errorOrNil, selectedPlayerOrNil. Instant success returns nil tween.
-- k.stoptp(); k.tptime(2)
-- modify searches descendants of parent/root (Workspace by default).
-- local found, report = k.modify({target="proximityprompt", ActionText="claim!",
--     Enabled=true, HoldDuration=0, RequiresLineOfSight=false, MaxActivationDistance=100})
-- Top-level Name/ActionText/ObjectText FILTER; other properties EDIT.
-- k.modify({target="tool", parent=k.plr().Backpack}) -- find tools, no edits
-- k.modify({target="tool", parent=k.plr().Backpack, set={Parent=k.char()}})
-- k.modify({target="proximityprompt", where={ActionText="claim!"},
--     set={ActionText="Collect!", ObjectText="", Enabled=true}})
-- nil/omitted entries do nothing. Empty string clears text. false IS applied.
-- report: matched, changed (objects), assignments, errors (object/property/message).
-- Invalid/read-only/restricted properties are reported; permissions are not bypassed.
-- Class/property spelling registry is bundled; exact spelling also works for new names.
-- Existing fire/nameinpart/safeloopwalkspeed and their aliases are retained.

-- RRixh kode globals v2 - expanded helpers
-- Dot-call functions: k.hrp(), k.tp("near", "tween", 2).
-- Helpers return nil/error when unavailable; no indefinite character waits.
local kode = {}
local function normalize(value)
    return (tostring(value):lower():gsub("[%s_%-]", ""))
end
local classNames = {};

for name in string.gmatch([[
Accessory AccessoryDescription AccountService Accoutrement AchievementService ActivityHistoryEventService Actor AdGui
AdPlacement AdPortal AdService AdvancedDragger AirController AlignOrientation AlignPosition AnalyticsService
AngularVelocity AnimatedImageService AnimatedImageTrack Animation AnimationClip AnimationClipProvider AnimationConstraint AnimationController
AnimationFromVideoCreatorService AnimationFromVideoCreatorStudioService AnimationGraphDefinition AnimationImportData AnimationNode AnimationNodeDefinition AnimationPlayer AnimationRigData
AnimationStreamTrack AnimationTrack AnimationValueNodeDefinition AnimationValueOutputDefinition Animator Annotation AnnotationsService AppAgeSignalsService
AppLifecycleObserverService AppRatingPromptService AppStorageService AppUpdateService ArcHandles AssetCounterService AssetDeliveryProxy AssetImportService
AssetImportSession AssetManagerService AssetPatchSettings AssetQualityService AssetService AssetSoundEffect Atmosphere AtmosphereSensor
Attachment AudioAnalyzer AudioChannelMixer AudioChannelSplitter AudioChorus AudioCompressor AudioDeviceInput AudioDeviceOutput
AudioDistortion AudioEcho AudioEmitter AudioEqualizer AudioFader AudioFilter AudioFlanger AudioFocusService
AudioGate AudioLimiter AudioListener AudioPages AudioPitchShifter AudioPlayer AudioRecorder AudioReverb
AudioSearchParams AudioSpeechToText AudioTextToSpeech AudioTremolo AudioWindSynthesizer AuroraScriptObject AvatarAbilityRules AvatarAccessoryRules
AvatarAnimationRules AvatarBodyRules AvatarChatService AvatarClothingRules AvatarCollisionRules AvatarCreationService AvatarEditorService AvatarImportService
AvatarRules AvatarSettings BackendReplicatedStorage BackendServerScriptService BackendServerStorage Backpack BackpackItem BadgeService
BallSocketConstraint BanHistoryPages BaseCoreGuiConfiguration BaseImportData BasePart BasePlayerGui BaseRemoteEvent BaseScript
BaseWrap Beam BevelMesh BillboardGui BinaryStringValue BindableEvent BindableFunction BlockMesh
BloomEffect BlurEffect BodyAngularVelocity BodyColors BodyForce BodyGyro BodyMover BodyPartDescription
BodyPosition BodyThrust BodyVelocity Bone BoolValue BoxHandleAdornment BranchService Breakpoint
BrickColorValue BrowserService BubbleChatConfiguration BubbleChatMessageProperties BugReporterService BulkImportService BuoyancySensor CFrameValue
CSGDictionaryService CacheableContentProvider CallingService CalloutService Camera CanvasGroup Capture CaptureService
CapturesPages CapturesViewConfiguration CatalogPages ChangeHistoryService ChangeHistoryStreamingService ChannelSelectorSoundEffect ChannelTabsConfiguration CharacterAppearance
CharacterMesh Chat ChatInputBarConfiguration ChatWindowConfiguration ChatWindowMessageProperties ChorusSoundEffect ClickDetector ClientReplicator
ClientStorageService ClimbController Clothing CloudCRUDService CloudExecutionService CloudLocalizationTable Clouds ClusterPacketCache
Collaborator CollaboratorsService CollectionService Color3Value ColorCorrectionEffect ColorGradingEffect CommerceService CompositeValueCurve
CompressorSoundEffect ConeHandleAdornment ConfigService ConfigSnapshot Configuration ConfigureServerService ConnectivityService Constraint
ContentProvider ContextActionService ControlState Controller ControllerBase ControllerManager ControllerPartSensor ControllerSensor
ControllerService CookiesService CoreGui CoreGuiConfiguration CorePackages CoreScript CoreScriptDebuggingManagerHelper CoreScriptSyncService
CornerWedgePart CreationDBService CreatorStoreService CrossDMScriptChangeListener CurveAnimation CustomEvent CustomEventReceiver CustomLog
CustomSoundEffect CylinderHandleAdornment CylinderMesh CylindricalConstraint DataModel DataModelDiff DataModelMesh DataModelSession
DataStore DataStoreGetOptions DataStoreIncrementOptions DataStoreInfo DataStoreKey DataStoreKeyInfo DataStoreKeyPages DataStoreListingPages
DataStoreObjectVersionInfo DataStoreOptions DataStorePages DataStoreService DataStoreSetOptions DataStoreVersionPages Debris DebugSettings
DebuggablePluginWatcher DebuggerBreakpoint DebuggerConnection DebuggerConnectionManager DebuggerLuaResponse DebuggerManager DebuggerUIService DebuggerVariable
DebuggerWatch Decal DeferredAssetManagerService DepthOfFieldEffect DesignFoundationsService DeviceDisplayService DeviceIdService Dialog
DialogChoice DigitsRigDescription DisplayWakeLock DistortionSoundEffect DockWidgetPluginGui DoubleConstrainedValue DraftsService DragDetector
Dragger DraggerService DynamicRotate EchoSoundEffect EditableImage EditableMesh EditableService EditorSourceService
EncodingService EqualizerSoundEffect EulerRotationCurve EventIngestService ExampleV2Service ExecutedRemoteCommand ExperienceAuthService ExperienceInviteOptions
ExperienceNotificationService ExperienceService ExperienceStateCaptureService ExperienceStateRecordingService ExplorerFilter ExplorerFilterAutocompleter ExplorerServiceVisibilityService Explosion
ExternalIdentityService FaceAnimatorService FaceControls FaceInstance FacialAgeEstimationService FacialAnimationRecordingService FacialAnimationStreamingServiceStats FacialAnimationStreamingServiceV2
FacialAnimationStreamingSubsessionStats FacsImportData Feature FeatureRestrictionManager File FileManagerService FileMesh FileSyncReplicationService
Fire Flag FlagStand FlagStandService FlangeSoundEffect FloatCurve FloorWire FluidForceSensor
FlyweightService Folder ForceField FormFactorPart Frame FriendPages FriendService FriendsCallingInstance
FriendsCallingParticipant FriendsCallingService FunctionalTest GamePassService GameSettings GamepadService GeneratedFolder GenerationService
GenericChallengeService GenericSettings Geometry GeometryService GetTextBoundsParams GlobalDataStore GlobalSettings Glue
GongService GroundController GroupImportData GroupService GuiBase GuiBase2d GuiBase3d GuiButton
GuiLabel GuiMain GuiObject GuiService GuidRegistryService HSRDataContentProvider HandleAdornment Handles
HandlesBase HapticEffect HapticService HarmonyService Hat HeapProfilerService HeatmapQueryService HeatmapService
HeightmapImporterService HiddenPlayerService HiddenSurfaceRemovalAsset Highlight HingeConstraint Hint Hole Hopper
HopperBin HttpRbxApiService HttpRequest HttpService Humanoid HumanoidController HumanoidDescription HumanoidRigDescription
IKControl ILegacyStudioBridge IXPService ImageButton ImageHandleAdornment ImageLabel ImageScreenCaptureService ImportSession
IncrementalPatchBuilder InputAction InputActionLabel InputBinding InputContext InputObject InsertService Instance
InstanceAdornment InstanceExtensionsService InstanceFileSyncService InstanceRegistryService IntConstrainedValue IntValue IntentService InternalMessagingService
InternalMessagingServiceVerifier IntersectOperation InventoryPages JointImportData JointInstance JointsService KeyboardService Keyframe
KeyframeMarker KeyframeSequence KeyframeSequenceProvider LanguageService LayerCollector LegacyStudioBridge Light Lighting
LineForce LineHandleAdornment LinearVelocity LinkingService LiveScriptingService LiveSyncService LocalDebuggerConnection LocalScript
LocalStorageService LocalizationService LocalizationTable LodDataEntity LodDataService LogReporterService LogService Logger
LoginService LuaSettings LuaSourceContainer LuaWebService LuauExpression LuauExpressionService LuauScriptAnalyzerService MLModelDeliveryService
MLService MLSession MakeupDescription ManualGlue ManualSurfaceJointInstance ManualWeld MarkerCurve MarketplaceService
MatchmakingService MaterialGenerationService MaterialImportData MaterialService MaterialVariant MemStorageConnection MemStorageService MemoryStoreDistributedCounter
MemoryStoreHashMap MemoryStoreHashMapPages MemoryStoreQueue MemoryStoreService MemoryStoreSortedMap MeshContentProvider MeshImportData MeshPart
Message MessageBusConnection MessageBusService MessagingService MetaBreakpoint MetaBreakpointContext MetaBreakpointManager MicroProfilerService
Model ModerationService ModuleScript MomentsService Motor Motor6D MotorFeature Mouse
MouseService MultipleDocumentInterfaceInstance NegateOperation NetworkClient NetworkMarker NetworkPeer NetworkReplicator NetworkServer
NetworkSettings NoCollisionConstraint Noise NonReplicatedCSGDictionaryService NotificationService NumberPose NumberValue Object
ObjectValue OmniRecommendationsService OpenCloudApiV1 OpenCloudService OperationGraph OrderedDataStore OutfitPages OutputLink
PVAdornment PVInstance PackageLink PackageService PackageUIService Packages Pages Pants
ParabolaAdornment Part PartAdornment PartOperation PartOperationAsset ParticleEmitter PartyEmulatorService PatchBundlerFileWatch
PatchMapping Path Path2D Path3D PathfindingLink PathfindingModifier PathfindingService PausedState
PausedStateBreakpoint PausedStateException PerformanceControlService PermissionsService PhysicsService PhysicsSettings PinShortcutService PitchShiftSoundEffect
PlaceAssetIdsService PlaceStatsService PlacesService Plane PlaneConstraint Platform PlatformCloudStorageService PlatformFriendsService
PlatformLibraries Player PlayerData PlayerDataRecord PlayerDataRecordConfig PlayerDataService PlayerEmulatorService PlayerGui
PlayerHydrationService PlayerListConfiguration PlayerMouse PlayerScripts PlayerViewService Players Plugin PluginAction
PluginCapabilities PluginConnection PluginConnectionService PluginDebugService PluginDragEvent PluginGui PluginGuiService PluginManagementService
PluginManager PluginManagerInterface PluginMenu PluginMouse PluginPolicyService PluginToolbar PluginToolbarButton PointLight
PointsService PolicyService PopLatencyService Pose PoseBase PostEffect Preloaded PrismaticConstraint
ProceduralBehaviorSchedulerService ProceduralModel ProcessInstancePhysicsService ProjectService ProximityPrompt ProximityPromptService PublishService PyramidHandleAdornment
QWidgetPluginGui QueueService RTAnimationTracker RayValue RbxAnalyticsService RealtimeMedia RecommendationPages RecommendationService
ReflectionMetadata ReflectionMetadataCallbacks ReflectionMetadataClass ReflectionMetadataClasses ReflectionMetadataEnum ReflectionMetadataEnumItem ReflectionMetadataEnums ReflectionMetadataEvents
ReflectionMetadataFunctions ReflectionMetadataItem ReflectionMetadataMember ReflectionMetadataProperties ReflectionMetadataYieldFunctions ReflectionService RelativeGui RemoteCommandService
RemoteCursorService RemoteDebuggerServer RemoteEvent RemoteFunction RenderSettings RenderingTest ReplicatedFirst ReplicatedStorage
RequestOrchestratorService ReverbSoundEffect RibbonNotificationService RigidConstraint RobloxPluginGuiService RobloxReplicatedStorage RobloxSerializableInstance RobloxServerStorage
RocketPropulsion RodConstraint RolloutValidation RolloutValidationService RomarkRbxAnalyticsService RomarkService RootImportData RopeConstraint
Rotate RotateP RotateV RotationCurve RtMessagingService RunService RunningAverageItemDouble RunningAverageItemInt
RunningAverageTimeIntervalItem RuntimeContentService RuntimeScriptService SafetyService SceneAnalysisService ScreenGui ScreenshotCapture ScreenshotHud
Script ScriptBuilder ScriptChangeService ScriptCloneWatcher ScriptCloneWatcherHelper ScriptCommitService ScriptContext ScriptDebugger
ScriptDebuggerService ScriptDocument ScriptEditorService ScriptProfilerService ScriptRegistrationService ScriptRuntime ScriptScannerService ScriptService
ScrollingFrame Seat Selection SelectionBox SelectionHighlightManager SelectionLasso SelectionPartLasso SelectionPointLasso
SelectionSphere SelfViewConfiguration SensorBase SerializationService ServerReplicator ServerScriptService ServerStorage ServiceProvider
ServiceVisibilityService SessionCheckService SessionService SharedTableRegistry Shirt ShirtGraphic SkateboardController SkateboardPlatform
Skin Sky SlidingBallConstraint SlimAnimationDataEntity SlimAnimationReplicationService SlimContentProvider SlimDebugSettings SlimReplicationService
SlimService Smoke SmoothVoxelsUpgraderService Snap SocialService SolidModelContentProvider Sound SoundEffect
SoundGroup SoundService SoundShimService Sparkles SpawnLocation SpawnerService SpecialMesh SphereHandleAdornment
SpotLight SpringConstraint StackFrame StandalonePluginScripts StandardPages StandardQueue StartPageService StarterCharacterScripts
StarterGear StarterGui StarterPack StarterPlayer StarterPlayerScripts StartupMessageService StateMachineDefinition StateMachineTransitionDefinition
Stats StatsItem Status StopWatchReporter StringValue Studio StudioActionOverride StudioAssetService
StudioAttachment StudioCallout StudioCameraService StudioCaptureService StudioData StudioDeviceEmulatorService StudioDeviceSimulatorService StudioObjectBase
StudioPublishService StudioScreenshotCapture StudioScriptDebugEventListener StudioSdkService StudioService StudioTestService StudioTheme StudioUserService
StudioWidget StudioWidgetsService StyleBase StyleDerive StyleLink StyleQuery StyleRule StyleSheet
StylingService SunRaysEffect SurfaceAppearance SurfaceGui SurfaceGuiBase SurfaceLight SurfaceSelection SwimController
SyncScriptBuilder SystemThemeService TaskScheduler Team TeamCreateData TeamCreatePublishService TeamCreateService Teams
TelemetryService TeleportAsyncResult TeleportOptions TeleportService TemporaryCageMeshProvider TemporaryScriptService Terrain TerrainDetail
TerrainIterateOperation TerrainModifyOperation TerrainReadOperation TerrainRegion TerrainWriteOperation TestCase TestExecutionContext TestFailure
TestResult TestRunResult TestService TestSuite TextBox TextBoxService TextButton TextChannel
TextChannelWindow TextChatCommand TextChatConfigurations TextChatMessage TextChatMessageProperties TextChatService TextDocument TextFilterResult
TextFilterTranslatedResult TextGenerator TextLabel TextService TextSource Texture TextureGenerationPartGroup TextureGenerationService
TextureGenerationUnwrappingRequest ThirdPartyUserService ThreadState TimerService ToastNotificationService Tool Torque TorsionSpringConstraint
TotalCountTimeIntervalItem TouchInputService TouchTransmitter TraceRouteService TracerService TrackerLodController TrackerStreamAnimation Trail
Translator TremoloSoundEffect TriangleMeshPart TrussPart TutorialService Tween TweenBase TweenService
UGCAvatarService UGCValidationService UIAspectRatioConstraint UIBase UIBlur UIComponent UIConstraint UICorner
UIDragDetector UIDragDetectorService UIFlexItem UIGradient UIGridLayout UIGridStyleLayout UILayout UIListLayout
UIPadding UIPageLayout UIScale UIShadow UISizeConstraint UIStroke UITableLayout UITextSizeConstraint
UnionOperation UniqueIdLookupService UniversalConstraint UnreliableRemoteEvent UnvalidatedAssetService UserGameSettings UserInputService UserService
UserSettings UserStorageService VRService VRStatusService ValueBase ValueCurve Vector3Curve Vector3Value
VectorForce VehicleController VehicleSeat VelocityMotor VersionControlService VideoCapture VideoCaptureService VideoDeviceInput
VideoDisplay VideoFrame VideoPlayer VideoSampler VideoScreenCaptureService VideoService ViewportCamera ViewportFrame
VirtualInput VirtualInputManager VirtualUser VisibilityCheckDispatcher Visit VisualizationMode VisualizationModeCategory VisualizationModeService
VoiceChatInternal VoiceChatService VoxelBuffer WebSocketClient WebSocketService WebStreamClient WebViewService WedgePart
Weld WeldConstraint WindowProtocolService Wire WireframeHandleAdornment Workspace WorkspaceAnnotation WorldModel
WorldRoot WrapContentProvider WrapDeformMeshProvider WrapDeformer WrapLayer WrapTarget WrapTextureTransfer
]], "%S+") do classNames[normalize(name)] = name end
local function className(name)
    assert(type(name) == "string", "class/service name must be a string")
    return classNames[normalize(name)] or name
end
local cloneReference = cloneref
assert(type(cloneReference) == "function", "kode requires cloneref")
local serviceCache = {}
kode.get = setmetatable({}, {
    __index = function(_, name)
        local canonical = className(name)
        if not serviceCache[canonical] then
            serviceCache[canonical] = cloneReference(game:GetService(canonical))
        end
        return serviceCache[canonical]
    end,
    __call = function(self, name) return self[name] end,
})
kode.safeget = kode.get
kode.Services = kode.get
kode.services = kode.get
local workspace = kode.get.Workspace
local Players = kode.get.Players
kode.Settings = {TPTime = 1, SafeWalkSpeed = 23.5, WaitTimeout = 10}
kode.ActiveTween = nil

local function finite(value)
    local number = tonumber(value)
    if number and number == number and math.abs(number) < math.huge then
        return number
    end
end
local function waitFor(getter, timeout)
    timeout = timeout == nil and kode.Settings.WaitTimeout or timeout
    timeout = finite(timeout)
    assert(timeout and timeout >= 0, "timeout must be a finite non-negative number")
    local deadline = os.clock() + timeout
    repeat
        local result = getter()
        if result then return result end
        if os.clock() >= deadline then return nil, "timed out" end
        task.wait(math.min(0.05, math.max(0, deadline - os.clock())))
    until false
end
function kode.plrs()
    return kode.get.Players
end

function kode.plr(value)
    if value == nil then return Players.LocalPlayer end
    if typeof(value) == "Instance" then
        if value:IsA("Player") then return value end
        if value:IsA("Model") then return Players:GetPlayerFromCharacter(value) end
        return nil, "expected a Player or character Model"
    end
    if type(value) == "number" then return Players:GetPlayerByUserId(value) end
    if type(value) ~= "string" then return nil, "invalid player" end
    local query = value:lower()
    if query == "me" or query == "localplayer" then return Players.LocalPlayer end
    local displayMatch
    local displayCount = 0
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name:lower() == query then return player end
        if player.DisplayName:lower() == query then
            displayMatch = player
            displayCount = displayCount + 1
        end
    end
    if displayCount == 1 then return displayMatch end
    return nil, displayCount > 1 and "ambiguous display name; use username" or "player not found"
end
function kode.user(player)
    local p = kode.plr(player)
    return p and p.Name
end
function kode.displayname(player)
    local p = kode.plr(player)
    return p and p.DisplayName
end
local function currentCharacter(player, allowDead)
    local char
    if typeof(player) == "Instance" and player:IsA("Model") then
        char = player
    else
        local p = kode.plr(player)
        char = p and p.Character
    end;

    if not char or not char.Parent then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not allowDead and hum and hum.Health <= 0 then return nil end
    return char
end
function kode.char(player, timeout)
    return waitFor(function() return currentCharacter(player) end, timeout)
end
-- Internal only: callers use char/hum/hrp/head/getlimb.
local function getHumanoid(player, timeout)
    return waitFor(function()
        local char = currentCharacter(player, true)
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        return hum and hum.Parent and hum
    end, timeout)
end

local limbNames = {
    head = {"head"},
    hrp = {"humanoidrootpart", "rootpart", "root"},
    torso = {"torso", "uppertorso", "lowertorso"},
    uppertorso = {"uppertorso", "torso"},
    lowertorso = {"lowertorso", "torso"},
    rightarm = {"rightarm", "rightupperarm", "rightlowerarm", "righthand"},
    leftarm = {"leftarm", "leftupperarm", "leftlowerarm", "lefthand"},
    rightleg = {"rightleg", "rightupperleg", "rightlowerleg", "rightfoot"},
    leftleg = {"leftleg", "leftupperleg", "leftlowerleg", "leftfoot"},
}
for _, side in ipairs({"left", "right"}) do
    for _, segment in ipairs({"upperarm", "lowerarm", "hand", "upperleg", "lowerleg", "foot"}) do
        local whole = (segment:find("arm") or segment == "hand") and "arm" or "leg"
        limbNames[side .. segment] = {side .. segment, side .. whole}
    end
end
local limbAliases = {
    humanoidrootpart = "hrp", rootpart = "hrp", root = "hrp",
    ra = "rightarm", la = "leftarm", rl = "rightleg", ll = "leftleg",
    rarm = "rightarm", larm = "leftarm", rleg = "rightleg", lleg = "leftleg",
}
local function findLimb(char, name)
    if not char then return nil end
    local key = normalize(name)
    key = limbAliases[key] or key
    local candidates = limbNames[key] or {key}
    local parts = {}
    -- Direct rig parts win. Ignore accessory/tool parts in nested searches.
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") then parts[normalize(part.Name)] = part end
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and not part:FindFirstAncestorWhichIsA("Accessory")
            and not part:FindFirstAncestorWhichIsA("Tool") then
            local partKey = normalize(part.Name)
            if not parts[partKey] then parts[partKey] = part end
        end
    end
    for _, candidate in ipairs(candidates) do
        if parts[candidate] then return parts[candidate] end
    end
    if key == "hrp" then
        local hum = char:FindFirstChildOfClass("Humanoid")
        return (hum and hum.RootPart) or char.PrimaryPart
            or parts.torso or parts.uppertorso
    end
end
function kode.getlimb(name, player, timeout)
    assert(type(name) == "string", "limb name must be a string")
    return waitFor(function() return findLimb(currentCharacter(player), name) end, timeout)
end
function kode.hrp(player, timeout) return kode.getlimb("hrp", player, timeout) end
function kode.head(player, timeout) return kode.getlimb("head", player, timeout) end
function kode.plrkount() return #Players:GetPlayers() end
function kode.maxplrs() return Players.MaxPlayers end

local selectors = {
    nearest = "near", nearby = "near", near = "near", closest = "near",
    close = "near", klose = "near", klosest = "near",
    furthest = "far", farthest = "far", far = "far",
    r = "random", random = "random", others = "random",
}
local function selectPlayer(selector, localRoot)
    local mode = selectors[normalize(selector)]
    if not mode then return kode.plr(selector) end
    local candidates = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer then
            local char = player.Character
            local root = findLimb(char, "hrp")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if root and root.Parent and (not hum or hum.Health > 0) then
                candidates[#candidates + 1] = {player = player, root = root}
            end
        end
    end
    if #candidates == 0 then return nil, "no available other players" end
    if mode == "random" then return candidates[math.random(#candidates)].player end
    local best, distance
    for _, entry in ipairs(candidates) do
        local d = (entry.root.Position - localRoot.Position).Magnitude
        if not best or (mode == "near" and d < distance) or (mode == "far" and d > distance) then
            best, distance = entry.player, d
        end
    end
    return best
end;
function kode.StopTP()
    local tween = kode.ActiveTween
    kode.ActiveTween = nil
    if tween then tween:Cancel() end
end
function kode.SetDefaultTPTime(seconds)
    seconds = finite(seconds)
    if seconds and seconds >= 0 then kode.Settings.TPTime = seconds end
end;
function kode.tp(x, y, z, seconds)
    local root, rootError = kode.hrp()
    if not root then return nil, rootError or "local root not found" end
    local target, selected
    local method, duration = "tween", kode.Settings.TPTime
    local isCoordinates = (type(x) == "number" or type(x) == "string")
        and finite(x) and finite(y) and finite(z)
    if isCoordinates then
        target = CFrame.new(tonumber(x), tonumber(y), tonumber(z))
        if seconds ~= nil then duration = seconds end
    else
        if type(y) == "string" and not tonumber(y) then
            method = normalize(y)
            if z ~= nil then duration = z end
        elseif y ~= nil then
            duration = y -- Preserves tp(part/vector/cframe, seconds).
        elseif z ~= nil then
            duration = z -- tp("near", nil, seconds).
        end
        if type(x) == "string" then
            local player, err = selectPlayer(x, root)
            if not player then return nil, err end
            selected = player
            x = player
        end
        if typeof(x) == "Instance" then
            if x:IsA("Player") then
                selected = x
                local otherRoot = findLimb(x.Character, "hrp")
                if not otherRoot then return nil, "target character/root is unavailable" end
                target = otherRoot.CFrame
            elseif x:IsA("BasePart") then target = x.CFrame
            elseif x:IsA("Model") then target = x:GetPivot()
            elseif x:IsA("Attachment") then target = x.WorldCFrame end
        elseif typeof(x) == "CFrame" then target = x
        elseif typeof(x) == "Vector3" then target = CFrame.new(x) end
    end
    if not target then return nil, "invalid teleport destination" end
    local instant = method == "instant" or method == "direct" or method == "cframe"
        or method == "cf" or method == "snap"
    if method ~= "tween" and not instant then return nil, "method must be tween or instant" end
    duration = finite(duration)
    if not duration then return nil, "duration must be a finite number" end
    duration = math.max(duration, 0)
    kode.StopTP()
    if instant or duration == 0 then
        root.CFrame = target
        return nil, nil, selected
    end
    local tween = kode.get.TweenService:Create(root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = target})
    kode.ActiveTween = tween
    local connection
    connection = tween.Completed:Connect(function()
        if kode.ActiveTween == tween then kode.ActiveTween = nil end
        connection:Disconnect()
    end)
    tween:Play()
    return tween, nil, selected
end;

local propertyNames = {}
for name in string.gmatch([[
"TODO" Color "function" Color "local" Color "nil" Color "self" Color A AbsoluteCanvasSize AbsoluteCellCount
AbsoluteCellSize AbsoluteContentSize AbsolutePosition AbsolutePositionWrite AbsoluteRotation AbsoluteSize AbsoluteSizeWrite AbsoluteWindowSize
Acceleration AccelerationLean AccelerationTime AccelerometerEnabled AccessType AccessoryBlob AccessoryMode AccessoryType
AccountAge AcousticSimulationEnabled ActionId ActionOnAutoResumeSync ActionOnStopSync ActionText ActivatedCursorIcon ActivatedCursorIconContent
ActivationInstance Active Active Color Active Hover Over Color ActiveController ActiveInstance ActiveScript ActuatorType
AdFormat AdShape AddModelToInventory AddPathsToBundle AddPlayersOnJoin AdditionalLuaState AdornCullingMode Adornee
AdorneeName AdorneeOffset AgeChecked AirDensity AirTurbulenceIntensity Album AlignDraggedObjects AlignType
AllScopes AllThreadsPaused AllTutorialsDisabled AllowBinding AllowCustomAnimations AllowInsertFreeAssets AllowInsertFreeModels AllowSleep
AllowTeamChangeOnTouch AllowThirdPartySales AlphaMode Always Save Script Changes AlwaysOnTop Ambient AmbientReverb AnchorPoint
Anchored Angle AngleAttenuation AngleSnapEnabled AngleSnapIncrement AngularActuatorType AngularDamping AngularLimitsEnabled
AngularResponsiveness AngularRestitution AngularSpeed AngularStrength AngularVelocity Animate Hover Over AnimateHover Animated
Animation Animation Skeleton Scale Animation Skeleton Transparency AnimationClipsMode AnimationContent AnimationId AnimationIdForRestPose AnimationPacksMode
AnnotationsLoadingStatus AnnotationsVisible ApiKey AppearanceDidLoad AppearanceMode ApplyAtCenterOfMass ApplyStrokeMode Archivable
AreAnchorsShown AreAssembliesShown AreAssemblyCentersOfMassShown AreAwakePartsHighlighted AreBodyTypesShown AreCollisionCostsShown AreConstraintForcesShownForSelectedOrHoveredInstances AreConstraintTorquesShownForSelectedOrHoveredInstances
AreContactForcesShownForSelectedOrHoveredAssemblies AreContactIslandsShown AreContactPointsShown AreGravityForcesShownForSelectedOrHoveredAssemblies AreHingesDetected AreJointCoordinatesShown AreMagnitudesShownForDrawnForcesAndTorques AreMechanismsShown
AreModelCoordsShown AreNonAnchorsShown AreOwnersShown ArePartCoordsShown AreRegionsShown AreSolverIslandsShown AreTerrainReplicationRegionsShown AreTimestepsShown
AreUnalignedPartsShown AreWorldCoordsShown Artist AspectRatio AspectRatioRange AspectType AsphaltName AssemblyAngularVelocity
AssemblyCenterOfMass AssemblyLinearVelocity AssemblyMass AssemblyRootPart Asset AssetId AssetRepresentation Attachment0
Attachment1 AttachmentForward AttachmentPoint AttachmentPos AttachmentRight AttachmentUp Attack AudioAnimationEnabled
AudioApiByDefault AudioCanCollide AudioContent AudioInputActive AudioInteractionGroup AudioMode AudioSubType AudioSubtype
AuthorColor3 AuthorId AuthoredHipHeight AuthorityMode Auto Clean Empty Line Auto Closing Brackets Auto Closing Quotes Auto Delete Closing Brackets and Quotes
Auto Indent Rule Auto-Recovery Enabled Auto-Recovery Interval (Minutes) AutoAssignable AutoButtonColor AutoColorCharacters AutoFRMLevel AutoHideParent
AutoJumpEnabled AutoLoad AutoLoadInStudio AutoLocalize AutoPlay AutoPlayInStudio AutoResumeSyncOnPlaceOpen AutoRotate
AutoRuns AutoSelectGuiEnabled AutoSimulate AutoSkin AutoUpdate AutoUpdateEnabled AutocompleteAcceptanceBehavior AutocompleteEnabled
AutocompleteVisible AutomaticCanvasSize AutomaticRetry AutomaticScaling AutomaticScalingEnabled AutomaticSize Automatically trigger AI Code Completion AvatarGestures
AvatarJointUpgrade AvatarType AvatarUnificationMode Axes Axis B BackAccessory BackParamA
BackParamB BackSurface BackSurfaceInput Background Color BackgroundColor BackgroundColor3 BackgroundTransparency Backward
BadgeVisible BalanceMaxTorque BalanceRigidityEnabled BalanceSpeed BanningEnabled BasaltName BaseAngle BaseMaterial
BaseMoveSpeed BaseTextureContent BaseTextureId BaseTurnSpeed BaseUrl Basic Objects Display Mode BehaviorType BehaviorWeak
BinType BindOffset BiometricDataConsent BlastPressure BlastRadius BlurRadius BodyPart BodyTypeScale
Bool Color BoolState BorderColor BorderColor3 BorderMode BorderOffset BorderSizePixel BorderStrokePosition
BottomBarSize BottomImage BottomImageContent BottomLeftRadius BottomParamA BottomParamB BottomRightRadius BottomSurface
BottomSurfaceInput BoundInstanceWeak BoundingBehavior BoundingUI Bracket Color BreakJointsOnDeath Breakpoint BrickColor
BrickName Brightness Browsable BubbleChat BubbleChatEnabled BubbleChatMessageProperties BubbleDuration BubblesSpacing
BufferFormat BufferStatus BuildDebouncePeriod BuildMode Built-in Function Color Bypass C C0
C1 CFrame CageManifold CageMeshContent CageMeshId CageMeshIntersectedPreview CageMeshNotIntersected CageNoOverlappingVertices
CageNonManifoldPreview CageOrigin CageOriginWorld CageOverlappingVerticesPreview CageUVMatched CageUVMisMatchedPreview CallId Camera Mouse Wheel Speed
Camera Pan Speed Camera Shift Speed Camera Speed Camera Speed Adjust Binding Camera Zoom to Mouse Position CameraAltLeftMouseToRotate CameraButtonIcon CameraButtonIconContent
CameraButtonPosition CameraID CameraId CameraKeyMoveSmoothing CameraMaxZoomDistance CameraMinZoomDistance CameraMode CameraMouseMultiplier
CameraNavigationModel CameraOffset CameraRotateShiftFactor CameraShiftFactor CameraSubject CameraTweenFocus CameraType CameraYInverted
CameraZoomToMousePosition CanBeDropped CanCollide CanLoadCharacterAppearance CanQuery CanSend CanTouch CanvasPosition
CanvasSize Capabilities CaptureQuality CaptureTime CaptureType CapturesViewConfiguration CardboardName CarpetName
CartoonFactor CastShadow CelestialBodiesShown CellPadding CellSize CenterOfMass CenterOfPressure CeramicTilesName
ChainRoot Channel ChannelCount ChannelId Character CharacterAppearance CharacterAppearanceId CharacterAutoLoads
CharacterBreakJointsOnDeath CharacterControllerMode CharacterJumpHeight CharacterJumpPower CharacterMaxSlopeAngle CharacterSoundsUseNewApi CharacterUseJumpPower CharacterWalkSpeed
ChatActionType ChatAvailabilityStatus ChatMode ChatTranslationEnabled ChatTranslationFTUXShown ChatTranslationLocale ChatTranslationToggleEnabled ChatVersion
ChatVisible ChatWindowMessageProperties Checked Chest ChestRangeMax ChestRangeMin ChestSize ChestTposeAdjustment
ChildName ChildOrder ChinRaiser ChinRaiserUpperLip Circular ClampMagnitudeToOne ClassCategory ClassName
ClassicChat ClassicDeath ClayRoofTilesName Clear Output On Start ClearTextOnFocus ClickablePrompt ClickableWhenViewportHidden ClientAnimatorThrottling
ClientFeatures ClientFeaturesInitialized ClientGitHash ClientOnly ClimbAnimation ClimbSensor ClipToDeviceSafeArea ClippedRect
ClipsDescendants ClipsDescendantsSupportsRotation ClockTime CloseButtonPosition CloseWhenScreenshotTaken Closed ClothingMode CobblestoneName
Coils CollaboratorColor CollaboratorColor3 CollisionEnabled CollisionFidelity CollisionGeomDrawOriginalParts CollisionGeomMatchPartTransparency CollisionGeomOverlayTransparency
CollisionGeomShowCollidableParts CollisionGeomShowCollisionGroup CollisionGeomShowQueryableParts CollisionGeomShowTouchableParts CollisionGroup CollisionGroupId CollisionMode CollisionPrecision
CollisionType CollisionsEnabled Color Color3 ColorMap ColorMapContent ColorShift_Bottom ColorShift_Top
CommandBarEnterExec CommandBarFont CommandBarHistoryLen CommandBarLocalState Comment Color ComparisonDiffThreshold ComparisonMethod ComparisonPsnrThreshold
CompileTarget ComputerCameraMovementMode ComputerMovementMode ConcreteName Condition Connected ConnectionState ConstrainedValue
Constraint ContactsCount ContentId ContentImageSize ContentText Contents ContextLabel ContinueExecution
Contrast ControlMode Controller ControllerModels ControllingHumanoid ConversationDistance ConversationId CoordinateFrame
CoreEffectFolder CoreGuiFolder CoreGuiNavigationEnabled CornerRadius CorrodedMetalName Corrugator Cover CoverageInfo
CrackedLavaName CreateDefaultCommands CreateDefaultPlayerModule CreateDefaultTextChannels CreatedTime CreationTimeUnix Creator CreatorId
CreatorType CurDocGUID CurScriptLineNumber Current Line Highlight Color CurrentAngle CurrentCamera CurrentDataModelType CurrentDistance
CurrentFrame CurrentLength CurrentLine CurrentPage CurrentPhysicalProperties CurrentPosition CurrentScreenOrientation Cursor
CursorIcon CursorIconContent CursorPosition CurveSize0 CurveSize1 CurveType CustomAccessoryMode CustomBackAccessoryEnabled
CustomBackAccessoryId CustomBodyBundleId CustomBodyType CustomBodyTypeScale CustomClassicPantsAccessoryEnabled CustomClassicPantsAccessoryId CustomClassicShirtsAccessoryEnabled CustomClassicShirtsAccessoryId
CustomClassicTShirtsAccessoryEnabled CustomClassicTShirtsAccessoryId CustomClimbAnimationEnabled CustomClimbAnimationId CustomClothingMode CustomDressSkirtAccessoryEnabled CustomDressSkirtAccessoryId CustomEyebrowEnabled
CustomEyebrowId CustomEyelashEnabled CustomEyelashId CustomFaceAccessoryEnabled CustomFaceAccessoryId CustomFaceEnabled CustomFaceId CustomFallAnimationEnabled
CustomFallAnimationId CustomFrontAccessoryEnabled CustomFrontAccessoryId CustomHairAccessoryEnabled CustomHairAccessoryId CustomHeadAccessoryEnabled CustomHeadAccessoryId CustomHeadEnabled
CustomHeadId CustomHeadScale CustomHeight CustomHeightScale CustomIdleAlt1AnimationEnabled CustomIdleAlt1AnimationId CustomIdleAlt2AnimationEnabled CustomIdleAlt2AnimationId
CustomIdleAnimationEnabled CustomIdleAnimationId CustomJacketAccessoryEnabled CustomJacketAccessoryId CustomJumpAnimationEnabled CustomJumpAnimationId CustomLeftArmEnabled CustomLeftArmId
CustomLeftLegEnabled CustomLeftLegId CustomLeftShoesAccessoryEnabled CustomLeftShoesAccessoryId CustomMoodEnabled CustomMoodId CustomNeckAccessoryEnabled CustomNeckAccessoryId
CustomPantsAccessoryEnabled CustomPantsAccessoryId CustomPhysicalProperties CustomPoliciesEnabled CustomProportionsScale CustomRightArmEnabled CustomRightArmId CustomRightLegEnabled
CustomRightLegId CustomRightShoesAccessoryEnabled CustomRightShoesAccessoryId CustomRunAnimationEnabled CustomRunAnimationId CustomShirtAccessoryEnabled CustomShirtAccessoryId CustomShortsAccessoryEnabled
CustomShortsAccessoryId CustomShoulderAccessoryEnabled CustomShoulderAccessoryId CustomSweaterAccessoryEnabled CustomSweaterAccessoryId CustomSwimAnimationEnabled CustomSwimAnimationId CustomSwimIdleAnimationEnabled
CustomSwimIdleAnimationId CustomTShirtAccessoryEnabled CustomTShirtAccessoryId CustomTorsoEnabled CustomTorsoId CustomWaistAccessoryEnabled CustomWaistAccessoryId CustomWalkAnimationEnabled
CustomWalkAnimationId CustomWidthScale CustomizedTeleportUI CycleOffset D Damping Data DataComplexity
DataComplexityLimit DataCost DataModel DataReady DataReceiveKbps DataSendKbps DataStoreName DebugInfo
DebugMode Debugger Current Line Color Debugger Error Line Color DebuggingEnabled Decay DecayRatio DecayTime DecelerationTime
Decoration DefaultCameraID DefaultDistanceAttenuation DefaultInstancesDir DefaultListenerLocation DefaultName DefaultRecordName DefaultScriptSyncFileType
DefaultShortcut Delay DelayTime Delta Density Deprecated DeprecatedObjectsShown Depth
DepthMode DepthScale Description DesiredAngle DestroyJointRadiusPercent DevCameraOcclusionMode DevComputerCameraMode DevComputerCameraMovementMode
DevComputerMovementMode DevEnableMouseLock DevTouchCameraMode DevTouchCameraMovementMode DevTouchMovementMode DevelopmentLanguage DiagonalFieldOfView DiamondPlateName
DictationEnabled DidPointerHit DiffractionEnabled DiffuseFilePath DiffuseVersionedAssetId Diffusion Dimensions DirectChatRequester
Direction1DState Direction2DState Direction3DState Dirty DisableCSGv2 DisableCSGv3ForPlugins DisableUIDragDetectorDrags DisableVoiceDetection
Disabled DisplayDistanceType DisplayImage DisplayLanguage DisplayName DisplayOrder DisplayScalingMode DistanceAttenuation
DistanceAttenuationBounds DistanceAttenuationMode DistanceFactor DistanceLowerLimit DistanceStep DistanceUpperLimit DistributedGameTime Doc View Code Background Color
DominantAxis DopplerScale DoubleSided Down Drag DragAxis DragFrame DragRelativity
DragRotation DragSpace DragStyle DragUDim2 Draggable DraggerActiveColor DraggerCoordinateSpace DraggerLengthFactor
DraggerMajorGridIncrement DraggerMaxSoftSnaps DraggerMovementMode DraggerPassiveColor DraggerScaleFactor DraggerShowAxisTicks DraggerShowDraggedPoint DraggerShowHoverRuler
DraggerShowMeasurement DraggerShowNegativeAxes DraggerShowPlanes DraggerShowTargetSnap DraggerShowTrackball DraggerShowWhileDragging DraggerSoftSnapMarginFactor DraggerSolveConstraints
DraggerSummonMarginFactor DraggerTiltRotateDuration DraggingScrollBar DrawConstraintsNetForce DrawConstraintsOnTop DrawContactsNetForce DrawTotalNetForce DryLevel
Duration Duty EagerBulkExecution EarlyDelayTime EasingDirection EasingStyle EchoCancellation EditModeActive
EditQualityLevel EditingDisabled Editor EditorType ElasticBehavior Elasticity EmissionDirection EmissiveFilePath
EmissiveMaskContent EmissiveStrength EmissiveTint EmissiveVersionedAssetId EmitterSize EmptyCutoff EmulatedCountryCode EmulatedGameLocale
EmulatedTotalMemoryInMB Enable Autocomplete Enable Autocomplete Doc View Enable Client/Server MDI Enable CoreScript Debugger Enable Http Sandboxing Enable Internal Beta Features Enable Internal Features
Enable Script Analysis Enable Scrollbar Markers Enable Signature Help Enable Signature Help Doc View Enable Temporary Tabs Enable Temporary Tabs In Explorer Enable Type Hover Enable VR Mode
EnableClimbing EnableCodeAssist EnableCrouching EnableDefaultVoice EnableDynamicHeads EnableEmissives EnableFRM EnableFallbackAudioInput
EnableFallingDown EnableFindOnType EnableFluidForces EnableForceVisualizationSmoothing EnableGettingUp EnableHolding EnableIndentationRulers EnableJumping
EnableMouseLockOption EnableOnTypeAutocomplete EnableOvertypeMode EnableReaching EnableRunning EnableSLIMAvatars EnableScriptCollabByDefaultOnLoad EnableSelectionTooltips
EnableSitting EnableSkinning EnableSound EnableSprinting EnableStudioStreaming EnableSwimming EnableTurning EnableVFX
EnableVideoAds EnableVoiceVolumeControls EnableVolumeCheck Enabled EndEffector EndEffectorOffset EndReason EntityLodEnabled
Environment EnvironmentDiffuseScale EnvironmentSpecularScale Error Error Color ErrorCount ErrorMessage EvaluateStateMachine
EvaluationThrottled ExceptionText Exclusivity ExecuteWithStudioRun ExistingPackageId ExpandedTerrain ExpandedTerrainResolved ExperienceNameOverlayEnabled
ExplorerImageIndex ExplorerOrder ExplosionType ExportMergeByMaterial ExposureCompensation Expression ExtendLightRangeTo120 ExtentsCFrame
ExtentsOffset ExtentsOffsetWorldSpace ExtentsSize ExternalEditorMode ExternalEditorSelection EyesLookDown EyesLookLeft EyesLookRight
EyesLookUp F0 F1 F2 F3 FACSDataLod FFlag FabricName
Face FaceAccessory FaceCamera FaceId FaceTrackingStatusEnum Faces FacingDirection FadeOutViewOnCollision
Failed FailedChecks FallAnimation FallHeightEnabled FallbackImage FallbackImageContent FallenPartsDestroyHeight FarIntensity
Feedback FieldOfView FieldOfViewMode FileDimensions FilePath FilePathString FillColor FillDirection
FillDirectionMaxCells FillEmptySpaceColumns FillEmptySpaceRows FillTransparency FilterType FilteringEnabled Find Selection Background Color FixedSize
FlatPucker FlattenTree FlexMode FlipHeadOrientation FlipbookBlendFrames FlipbookFramerate FlipbookIncompatible FlipbookLayout
FlipbookMode FlipbookSizeX FlipbookSizeY FlipbookStartRandom FloorMaterial FluidFidelity FluidForceDrawScale FluidForces
FlushedTime Focus FocusDistance FocusedDataModelSession FogColor FogEnd FogStart FoilName
FollowUserId Font FontFace FontSize ForModeration Force ForceCSGv2 ForceDrawScale
ForceLimitMode ForceLimitsEnabled ForceNewVersion ForcePlayModeGameLocaleId ForcePlayModeRobloxLocaleId ForceRelativeTo ForceVisualizationSmoothingSteps FormFactor
Format On Paste Format On Type Forward ForwardInput FrameCount FrameId FrameName FrameNumber
FrameRateManager FrameTime FrameType FramerateCap FreeLength FreeMemoryMBytes Frequency Friction
FrictionWeight FriendCommunicationRestrictionStatus From FrontAccessory FrontParamA FrontParamB FrontSurface FrontSurfaceInput
FrustumStreaming FullPath Fullscreen FullySubmerged Function Name Color Funneler Gain GainControl
GainMakeup GameId GameSettingsAvatar GameSettingsR15Collision GamepadCameraSensitivity GamepadCursorEnabled GamepadEnabled GamepadInputEnabled
GamepadKeyCode GamepadModeSwitchKeyCode GameplayPaused GearGenreSetting GenerationError Generator Genre GeographicLatitude
GeometrySnapColor GizmoReference GlacierName Glare GlobalShadows GlobalWind Globals GoodbyeChoiceActive
GoodbyeDialog GraniteName Graphic GraphicTShirt GraphicsMode GraphicsOptimizationMode GraphicsQualityLevel GrassLength
GrassName Gravity GravityDirection GridSize Grip GripForward GripPos GripRight
GripUp GroundName GroundOffset GroundSensor GroupColor3 GroupTransparency GrowRatio Guest
GuiInputUserCFrame GuiNavigationEnabled GuiState Guid GyroscopeEnabled HSRAssetId HSRContent HairAccessory
HapticStrength HasActiveUser HasError HasEverUsedVR HasJointOffset HasNewVersion HasRobloxSubscription HasSeenDeprecationDialog
HasSkinnedMesh HasSyncedInstances HasVerifiedBadge HatAccessory Haze Head HeadBase HeadBaseRangeMax
HeadBaseRangeMin HeadBaseSize HeadBaseTposeAdjustment HeadColor HeadColor3 HeadLocked HeadScale HeadShape
HeadsUpDisplay Health HealthDisplayDistance HealthDisplayType HeartbeatTime HeartbeatTimeMs Heat Height
HeightScale HiddenSelectionEnabled HiddenServices HideCoreGuiForCaptures HidePlayerGuiForCaptures HighCompression HighCutFrequency HighGain
Highlight Current Line Highlight Occurances HintColor HipHeight Hit HitAndTouchDetectionMode HitFrame HitNormal
HoldDuration Hole Hollow HorizontalAlignment HorizontalBarRect HorizontalCurvature HorizontalFlex HorizontalScrollBarInset
HostDataModelType HostDataModelTypeIsCurrent HostWidgetWasRestored Hover Animate Speed Hover Box Thickness Hover Line Thickness Hover Over Color HoverAnimateFrequency
HoverBackgroundColor3 HoverHapticEffect HoverImage HoverImageContent HoverInstance HoverLineThickness HoverThickness Hovered
HttpEnabled HttpProxyEnabled HttpProxyURL Humanoid IKControlConstraintSupport IceName Icon IconContent
IconOverrideDir IconTint Id IdleAnimation IgnoreGuiInset IgnoreVertexColors IgnoresTitleBarReservation Image
ImageColor3 ImageContent ImageRectOffset ImageRectSize ImageTransparency ImportAsModelAsset ImportAsPackage ImportName
ImportOrigin ImportOriginWorld ImprovedAnimationConstraint ImprovedPhysicsReplication InFocusRadius InOut InUse InboundNetworkJitterMs
InboundNetworkLossPercent InboundNetworkMinDelayMs InclinationAngle IncomingReplicationLag Indent Using Spaces IndentationRulerColor Index1 Index1TposeAdjustment
Index2 Index2TposeAdjustment Index3 Index3TposeAdjustment IndexRange IndexSize InformationColor InitialPrompt
InitiatorUserId InnerRadius InputAction InputLatency InputSink InsertInWorkspace InsertPoint InsertWithScenePosition
Insertable Inset InstalledPluginData Instance InstanceCount Intensity Interactable Interface
InternalDisplayName InternalVideoUsage InterpolationThrottling InverseSquareLaw InvertNegativeFaces InviteMessageId InviteUser IrrelevantCageModifiedPreview
Is30FpsThrottleEnabled IsActive IsArrowVisible IsAutoMigrated IsBackend IsBidirectional IsCaptureModeForReport IsConnected
IsDeafened IsDebuggable IsDebugging IsDefaultTextChannel IsDehydrated IsDeleted IsEnabled IsError
IsFinished IsFocused IsFocusedWrite IsHiddenMessage IsHistorical IsIdle IsInBackground IsInCaptureMode
IsInSandbox IsInterpolationThrottleShown IsKinematic IsLayered IsLegacyChatDisabled IsLoaded IsLocalMuted IsLoggedIn
IsLogpoint IsLuaChatEnabled IsLuaGameDetailsEnabled IsLuobuServer IsMirrored IsModalDialog IsNewExpForAudioApiByDefault IsNextVisible
IsNotOccluded IsPaused IsPbr IsPhysicsEnvironmentalThrottled IsPioneerBuild IsPlaying IsReady IsReceiveAgeShown
IsRecording IsRendering IsSFFlagsLoaded IsScriptStackTracingEnabled IsSleepAllowed IsSmooth IsSpatial IsSpeaking
IsSuccess IsTextScraperRunning IsTreeShown IsUsingCameraYInverted IsUsingGamepadCameraSensitivity IsWindows ItemLineAlignment JawDrop
JawLeft JawRight JobCount JobId JoiningPlaceId JoiningUniverseId JointOffset JointsEnabled
Jump JumpAnimation JumpHeight JumpPower KeepPlayerHead KeepZeroInfluenceBones KeyCode KeyName
KeyboardEnabled KeyboardKeyCode KeyboardModeSwitchKeyCode Keyword Color LODLevel Label LadderSearchHeight LadderSearchOffset
LargeFileLineCountThreshold LargeFileThreshold LaserDistance LaserPointer LastModifiedTimeUnix LastUsedModificationMethod LateDelayTime LaunchData
LayeredClothingCacheOptimizations Layout LayoutOrder LeafyGrassName LeatherName LeaveReason Left LeftAnkle
LeftAnkleRangeMax LeftAnkleRangeMin LeftAnkleSize LeftAnkleTposeAdjustment LeftArm LeftArmColor LeftArmColor3 LeftBrowLowerer
LeftCheekPuff LeftCheekRaiser LeftClavicle LeftClavicleRangeMax LeftClavicleRangeMin LeftClavicleSize LeftClavicleTposeAdjustment LeftDimpler
LeftElbow LeftElbowRangeMax LeftElbowRangeMin LeftElbowSize LeftElbowTposeAdjustment LeftEyeClosed LeftEyeUpperLidRaiser LeftHip
LeftHipRangeMax LeftHipRangeMin LeftHipSize LeftHipTposeAdjustment LeftInnerBrowRaiser LeftKnee LeftKneeRangeMax LeftKneeRangeMin
LeftKneeSize LeftKneeTposeAdjustment LeftLeg LeftLegColor LeftLegColor3 LeftLipCornerDown LeftLipCornerPuller LeftLipStretcher
LeftLowerLipDepressor LeftNoseWrinkler LeftOuterBrowRaiser LeftParamA LeftParamB LeftRight LeftShoulder LeftShoulderRangeMax
LeftShoulderRangeMin LeftShoulderSize LeftShoulderTposeAdjustment LeftSurface LeftSurfaceInput LeftToeBase LeftToeBaseRangeMax LeftToeBaseRangeMin
LeftToeBaseSize LeftToeBaseTposeAdjustment LeftUpperLipRaiser LeftWrist LeftWristRangeMax LeftWristRangeMin LeftWristSize LeftWristTposeAdjustment
LegacyCollisionMode LegacyInputEventsEnabled LegacyNamingScheme Length Level LevelOfDetail Lifetime LightColor
LightDirection LightEmission LightInfluence LightingStyle LimestoneName LimitAngle0 LimitAngle1 LimitBounds
LimitEnabled LimitMethod LimitsEnabled Line Line Thickness LineDirection LineHeight LineJoinMode
LineThickness LineVelocity LinearDamping LinearImpulse LinearResponsiveness LinearSnapEnabled LinearSnapIncrement LinearStrength
LinkedSource LipPresser LipsTogether ListenerCFrame ListenerObject ListenerType LoadAllBuiltinPluginsInRunModes LoadCharacterAppearance
LoadCharacterLayeredClothing  LoadDefaultChat LoadFailureBehavior LoadInternalPlugins LoadStringEnabled LoadUserPluginsInRunModes Loaded LoadedTime
LoadingReplies LocalAssetsFolder LocalId LocalPlayer LocalPlayerStudsOffset LocalTransparencyModifier Locale LocaleId
LocalizationMatchIdentifier LocalizationMatchedSourceText Localize LocalizedImageContent LocalizedText LocalizedTextureContent Locals Location
LockCameraSpeed Locked LockedToPart LogExpression LogMessage LoggingEnabled LookAtPosition Loop
LoopRegion Looped Looping LowGain LowShelfFrequency LowShelfGain LowerAngle LowerLimit
LowerLipSuck LuaCharacterController LuaDebuggerEnabled LuaDebuggerEnabledAtStartup Luau Keyword Color LuauTypeCheckMode LuobuWhitelisted Magnitude
Main Volume MaintainAngularMomentum MaintainLinearMomentum MajorAxis MakeupGain MakeupType Manifest ManualActivationOnly
ManualFocusRelease MapTVRemoteToGamepadKeycodes MarbleName MaskWeight Mass Massless MasterVolume MasterVolumeStudio
Matcher Matching Word Background Color MatchmakingType Material MaterialColors MaterialPattern MaterialVariant MaxActivationDistance
MaxAngle MaxAngularVelocity MaxAxesForce MaxAxisFieldOfView MaxBubbles MaxCanvasPosition MaxDistance MaxDragAngle
MaxDragTranslation MaxDuration MaxExtents MaxFindReplaceAllResults MaxForce MaxFrictionTorque MaxHealth MaxIndicatorDistance
MaxIndicatorsVisible MaxItems MaxLength MaxLevel MaxPlanarAxesForce MaxPlayers MaxPlayersInternal MaxPromptsVisible
MaxQualityEnabled MaxSize MaxSlopeAngle MaxSpeed MaxTextSize MaxThrust MaxTorque MaxValue
MaxVelocity MaxVisibleGraphemes Maximum Output Lines MaximumResolution MaximumSimulationRadius MembershipType MemoryTrackingEnabled Menu Item Background Color
MenuIsOpen MergeMeshes MeshCacheSize MeshContent MeshHoleDetectedPreview MeshId MeshNoHoleDetected MeshPartDetailLevel
MeshPartHeadsAndAccessories MeshSize MeshStreamingAndImprovedLods MeshType Message MessageId MetaBreakpointId Metadata
MetalName MetalnessFilePath MetalnessMap MetalnessMapContent MetalnessVersionedAssetId Method Color MicroProfilerWebServerEnabled MicroProfilerWebServerIP
MicroProfilerWebServerPort MidGain MidImage MidImageContent MidRange Middle1 Middle1TposeAdjustment Middle2
Middle2TposeAdjustment Middle3 Middle3TposeAdjustment MiddleRange MiddleSize MimeType MinDistance MinDragAngle
MinDragTranslation MinDuration MinLength MinSize MinTextSize MinValue MinimizeDistance Mix
Modal ModalEnabled Mode ModelStreamingBehavior ModelStreamingMode ModerationMode ModifiedState ModifiedTime
MoodAnimation MoonAngularSize MoonTextureContent MoonTextureId MotorMaxAcceleration MotorMaxAngularAcceleration MotorMaxForce MotorMaxTorque
MouseBehavior MouseDeltaSensitivity MouseEnabled MouseIcon MouseIconContent MouseIconEnabled MouseSensitivity MouseSensitivityFirstPerson
MouseSensitivityThirdPerson MouthLeft MouthRight MoveDirection MoveMaxForce MoveSpeedFactor MovingDirection MovingPrimitivesCount
MudName MultiLine MultipleDocumentInterfaceInstance Muted MutedByLocalUser Name NameDisplayDistance NameOcclusion
NavBarSize NearIntensity NearPlaneZ Neck NeckAccessory NeckRangeMax NeckRangeMin NeckSize
NeckTposeAdjustment NetworkStatus Neutral NewRecord NextGenerationReplication NextGenerationReplicationAlias NextSelectionDown NextSelectionLeft
NextSelectionRight NextSelectionUp NoIrrelevantCageModified NoOuterCageFarExtendedFromMesh NodeId NodeType NoiseSuppression NoiseType
NormalFilePath NormalMap NormalMapContent NormalVersionedAssetId NumPlayers Number Color NumberEmotesLoaded NumberOfPlayers
ObjectText OcclusionEnabled Occupant Octave Offset OffsetStudsU OffsetStudsV OnScreenKeyboardAnimationDuration
OnScreenKeyboardPosition OnScreenKeyboardSize OnScreenKeyboardVisible OnScreenProfilerEnabled OnTopOfCoreBlur OnboardingsCompleted Only Play Audio from Window in Focus Opacity
Open OpenTypeFeatures OpenTypeFeaturesError Operator Color Order Orientation Origin OriginOffset
OriginalSize OriginalText OrthographicMode OrthographicSize OsPlatform OutboundNetworkJitterMs OutboundNetworkLossPercent OutboundNetworkMinDelayMs
Outdated OutdoorAmbient OuterCageFarExtendedFromMeshPreview OutlineColor OutlineTransparency Outlines Output Font Output Layout Mode
OutputPath OverlayFont OverlayNativeInput OverlayTextureContent OverlayTextureId OverrideMouseIconBehavior Owner P
PackAsSource PackageAssetName PackageContent PackageId Padding PaddingBottom PaddingLeft PaddingRight
PaddingTop Pants PantsTemplate PantsTemplateContent Parent ParentName Part Part0
Part1 PartSnapEnabled PartyId PartyVoiceVolume PassThrough Passed PassedChecks PatchId
PathfindingUseImprovedSearch PavementName PeakLevel PebbleName PeoplePageLayout PerfTest PerformanceStatsVisible PermissionLevel
PermissionLevelShown PermissionPolicy Phase Physical Draggers Select Scope By Default PhysicalConstraintType PhysicsEnvironmentalThrottle PhysicsReceiveKbps PhysicsSendKbps
PhysicsStepTime PhysicsStepTimeMs PhysicsSteppingMethod Pinky1 Pinky1TposeAdjustment Pinky2 Pinky2TposeAdjustment Pinky3
Pinky3TposeAdjustment PinkyRange PinkySize PioneerSource Pitch PitchMaxTorque PitchSpeedFactor Pivot Offset
Pivot Snap To Geometry Color PivotOffset PivotSnapToGeometry PixelsPerStud PlaceAvatarRules PlaceId PlaceVersion PlaceholderColor3
PlaceholderText PlacementId PlaneVelocity PlasterName PlasticName PlatformIntegratedChat PlatformName PlatformStand
PlayOnRemove PlaybackLoudness PlaybackRegion PlaybackRegionsEnabled PlaybackSpeed PlaybackState Player PlayerCharacterDestroyBehavior
PlayerCount PlayerEmulationEnabled PlayerHeight PlayerListConfiguration PlayerListVisible PlayerModuleStatus PlayerNamesEnabled PlayerScriptsUseInputActionSystem
PlayerScriptsUseInputActionSystemAlias PlayerToHideFrom Playing Plugin PluginDebuggingEnabled PluginsDir Point PointerHitCFrame
PointerIndex Pole PolygonCount Populated Port PortalInvalidReason PortalVersion Position
PositionInstance PositionType PredictionMode PredictiveStreamingMode PreferLodEnabled PreferredBinding PreferredInput PreferredParent
PreferredPlayers PreferredPlayersInternal PreferredTextSize PreferredTransparency PreferredUploadId PrefixText PrefixTextInternal PrefixTextProperties
PregameLoadingScreenOnly PresentationMode PresetChatVersion PresetId PressHapticEffect PressedImage PressedImageContent PressedThreshold
PrimalPhysicsSolver Primary Text Color PrimaryAlias PrimaryAxis PrimaryAxisOnly PrimaryModifier PrimaryPart PrimaryTangentAxis
PrimitivesCount PrintJoinSizeBreakdown PrintPhysicsErrors PrintStreamInstanceQuota PriorFrameInvoked PrioritizeLightingQuality Priority PrivateServerId
PrivateServerOwnerId ProcessUserInput Profile ProjectionType PromptMessage Property Color PropertyOrder ProportionScale
PseudolocalizationEnabled PublishLocked Pucker Puffiness Purpose Q QualityAuto QualityLevel
QualityResetLevel QuestASWState QuestDisplayRefreshRate RCCProfilerRecordFrameRate RCCProfilerRecordTimeFrame Radius RampTime RandomizeJoinInstanceOrder
Range Rate Ratio RawBytecode RawRect2D ReactionForceEnabled ReactionTorqueEnabled ReadAloud
Readable Reason ReceiveAge RecordName ReducedMotion ReducedMotionEnabled ReferenceCageMeshContent ReferenceFrequency
ReferenceInstance ReferenceMeshContent ReferenceMeshId ReferenceOrigin ReferenceOriginWorld ReferenceUIInstance Reflectance RejectCharacterDeletions
RelativeTo RelativeWindVelocity Release Released ReleasedThreshold ReloadAssets ReloadBuiltinPluginsOnChange ReloadLocalPluginsOnChange
RemoveOnHit RenderCPUFrameTime RenderCSGTrianglesDebug RenderFidelity RenderGPUFrameTime RenderMode RenderStreamedRegions RenderingCacheOptimizations
RenderingTestFrameCount ReplaceRange ReplicateInstanceDestroySetting ReplicationFocus ReplicationFrequency ReplicationThroughput ReplyCount ReportSoundWarnings
RequestId RequestQueueSize RequiresHandle RequiresLineOfSight RequiresNeck RequiresOutsideContext ResampleMode ReservedId
ReservedServerAccessCode ReservedServerId ResetIncludesBodyParts ResetOnSpawn ResetPlayerGuiOnSpawn ResizeIncrement ResizeableFaces Resolution
ResolutionScale Resolved ResolvedImageContent ResolvedLoadingStatus ResolvedText RespawnLocation RespawnTime Respect Studio shortcuts when game has focus
RespectFilteringEnabled ResponseCurve ResponseDialog ResponseStyle Responsiveness RestPose Restitution Retargeting
ReturnKeyType ReverbEnabled ReviewableChangeAddedTextColor ReviewableChangeRemovedTextColor RewardId RewardImageContent RewardName RewrittenText
RewrittenTranslation RichText RigScale RigType RigVisualization Right RightAnkle RightAnkleRangeMax
RightAnkleRangeMin RightAnkleSize RightAnkleTposeAdjustment RightArm RightArmColor RightArmColor3 RightBarSize RightBrowLowerer
RightCheekPuff RightCheekRaiser RightClavicle RightClavicleRangeMax RightClavicleRangeMin RightClavicleSize RightClavicleTposeAdjustment RightDimpler
RightElbow RightElbowRangeMax RightElbowRangeMin RightElbowSize RightElbowTposeAdjustment RightEyeClosed RightEyeUpperLidRaiser RightHip
RightHipRangeMax RightHipRangeMin RightHipSize RightHipTposeAdjustment RightInnerBrowRaiser RightKnee RightKneeRangeMax RightKneeRangeMin
RightKneeSize RightKneeTposeAdjustment RightLeg RightLegColor RightLegColor3 RightLipCornerDown RightLipCornerPuller RightLipStretcher
RightLowerLipDepressor RightNoseWrinkler RightOuterBrowRaiser RightParamA RightParamB RightShoulder RightShoulderRangeMax RightShoulderRangeMin
RightShoulderSize RightShoulderTposeAdjustment RightSurface RightSurfaceInput RightToeBase RightToeBaseRangeMax RightToeBaseRangeMin RightToeBaseSize
RightToeBaseTposeAdjustment RightUpperLipRaiser RightWrist RightWristRangeMax RightWristRangeMin RightWristSize RightWristTposeAdjustment RigidityEnabled
Ring1 Ring1TposeAdjustment Ring2 Ring2TposeAdjustment Ring3 Ring3TposeAdjustment RingRange RingSize
RiseVelocity RmsLevel RobloxForcePlayModeGameLocaleId RobloxForcePlayModeRobloxLocaleId RobloxLocaleId RobloxLocked RobloxVersion RockName
RollMaxTorque RollOffGain RollOffMaxDistance RollOffMinDistance RollOffMode RollSpeedFactor RolloffScale RoofShinglesName
Root RootLocalizationTable RootMotion RootMotionWeight RootPart RootPriority RootRangeMax RootRangeMin
RootSize RootTposeAdjustment RotSpeed RotVelocity RotateIncrement Rotation RotationAxisVisible RotationOrder
RotationType RoughnessFilePath RoughnessMap RoughnessMapContent RoughnessVersionedAssetId RowName RtlTextSupport RubberName
Ruler Color Rulers RunAnimation RunContext RunLocally RunService RunState RuntimeUndoBehavior
SafeAreaCompatibility SaltName SandName Sandboxed SandboxedInstanceMode SandstoneName Saturation SavedQualityLevel
Scale ScaleFactor ScaleMode ScaleType ScaleUnit SceneDrawcallCount SceneTriangleCount SchedulerDutyCycle
SchedulerRate Score ScreenInsets ScreenOrientation Script Script Editor Color Preset Script Editor Scrollbar Background Color Script Editor Scrollbar Handle Color
ScriptCollabEnabled ScriptContext ScriptEditorMenuBorderColor ScriptEditorShouldShowPluginMethods ScriptTimeoutLength ScriptsDisabled Scroll Past Last Line ScrollBarImageColor3
ScrollBarImageTransparency ScrollBarThickness ScrollRate ScrollVelocity ScrollWheelInputEnabled ScrollingDirection ScrollingEnabled SearchDistance
SearchKeyword SeatPart Secondary Text Color SecondaryAlias SecondaryAxis SecondaryColor SecondaryModifier SecondaryTangentAxis
Secrets Seed Segments Select Color Select/Hover Color Selectable Selected Selected Menu Item Background Color
Selected Text Color SelectedControlPoint SelectedControlPointData SelectedCoreObject SelectedObject SelectedTabTextColor3 SelectedTheme Selection Background Color
Selection Box Thickness Selection Color Selection Line Thickness SelectionBehaviorDown SelectionBehaviorLeft SelectionBehaviorRight SelectionBehaviorUp SelectionBoxThickness
SelectionGroup SelectionImageObject SelectionLineThickness SelectionMode SelectionModeDragSpeed SelectionModeRotateSpeed SelectionOrder SelectionRect2D
SelectionStart SelectionThickness Selector SelectorError SelfViewConfiguration Sender SensedMaterial SensedPart
SensorMode SerializePatch SerializedDefaultAttributes SerializedEmulatedPolicyInfo ServerFeatures ServerInstanceId ServerOnly ServiceState
ServiceVisibility ServoMaxForce ServoMaxTorque SessionId SessionName Set Pivot of Imported Parts Shading ShadowColor
ShadowSoftness Shadows ShadowsDrawcallCount ShadowsTriangleCount Shape ShapeInOut ShapePartial ShapeStyle
ShellPackagesCount Shiny Shirt ShirtTemplate ShirtTemplateContent ShouldEmitReturnEvents ShouldEmitTabEvents ShouldEmitUpAndDownArrowEvents
ShouldImport ShouldReserveServer ShouldSkip ShouldersAccessory Show Animation Skeleton Show Animation Skeleton Attachments Show Animation Skeleton Axes Show Animation Skeleton Rotations
Show Animation Skeleton Text Show Core GUI in Explorer while Playing Show Diagnostics Bar Show FileSyncService Show Hidden Objects in Explorer Show Hover Over Show Light Guides Show Navigation Labels
Show Navigation Mesh Show Pathfinding Links Show Plugin GUI Service in Explorer Show Singly Selected Attachment Parent Frame Show Whitespace Show plus button on hover in Explorer ShowActiveAnimationAsset ShowActiveInstanceHighlight
ShowBehindParent ShowBoundingBoxes ShowConstraintDetails ShowCorePackagesInExplorer ShowDecompositionGeometry ShowDevelopmentGui ShowFluidForcesForSelectedOrHoveredMechanisms ShowHover
ShowInstanceNamesForDrawnForcesAndTorques ShowNativeInput ShowPivotIndicator ShowWeldDetails ShrinkFactor ShrinkRatio Side SideChain
Sides SignalBehavior SignalBehaviorAlias SimulateSecondsLag SimulationFidelity SimulationRadius SimulationRate SingleColliderSize
Sink Sit Size SizeConstraint SizeInCells SizeOffset SizeRelativeOffset SizingMode
Skew SkinColor Skip Closing Brackets and Quotes Skipped SkippedInstancesCount SkyboxBackContent SkyboxBk SkyboxDn
SkyboxDownContent SkyboxFrontContent SkyboxFt SkyboxLeftContent SkyboxLf SkyboxOrientation SkyboxRightContent SkyboxRt
SkyboxUp SkyboxUpContent SlateName SliceCenter SliceScale SliderScaling SmoothPlasticName SmoothScroll
SmoothTime SmoothVoxelsUpgraded SmoothingAngle SnowName SoftlockAngularServoUponReachingTarget SoftlockServoUponReachingTarget SolverConvergenceMetricType SolverConvergenceVisualizationMode
SortOrder SoundGroup SoundId Source SourceAnchorPoint SourceAssetId SourceInstance SourceLanguage
SourceLocaleId SourceName SourcePlaceId SourceText SourceUniverseId SparkleColor SpecificGravity SpectrumEnabled
Specular Speed Spine SpineRangeMax SpineRangeMin SpineSize SpineTposeAdjustment Spread
SpreadAngle Square Squash StackTrace StandForce StandSpeed StarCount StartCorner
StartMaximized StartScreenPosition StartScreenSize StartServer StaticFacialAnimation Status StatusBarSize StatusTip
Steer SteerFloat StepIdOffset StickyWheels Stiffness StreamOutBehavior StreamingAdaptiveRadius StreamingEnabled
StreamingEnabledAlias StreamingIntegrityMode StreamingMinRadius StreamingTargetRadius Strength String Color StrokeSizingMode StudioAction
StudioDefaultStyleSheet StudioInsertWidgetLayerCollectorAutoLinkStyleSheet StudioLocaleId StudioPreferredTextSize StudioSelectionBox StudsBetweenTextures StudsOffset StudsOffsetWorldSpace
StudsPerTile StudsPerTileU StudsPerTileV Style StyleSheet SuiteName Summary SunAngularSize
SunTextureContent SunTextureId SurfaceColor SurfaceColor3 SurfaceSlot SurfaceTransparency SwimAnimation SystemLocaleId
SystemPrompt Tab Width TabKeyboardNavigation Tag TaggedUsers TailVisible Target TargetAnchorPoint
TargetAngle TargetFilter TargetId TargetInstance TargetName TargetOffset TargetPath TargetPoint
TargetPosition TargetRadius TargetSurface TargetTextChannel Team TeamColor Technology Teleported
TeleportedIn Temperature Terrain TestCount TestId TestName Text Text Color
Text Wrapping TextBounds TextBox TextChannel TextChannelDisplayMode TextColor TextColor3 TextContent
TextDirection TextEditable TextElongationFactor TextFits TextInputType TextInternal TextScaled TextSize
TextSource TextStrokeColor3 TextStrokeTransparency TextTransparency TextTruncate TextWrap TextWrapped TextXAlignment
TextYAlignment Texture TextureContent TextureID TextureId TextureLength TextureMode TexturePack
TexturePackContent TextureSize TextureSpeed Theme Thickness ThirdPartyTextChatRestrictionStatus ThirdPersonFollowCamEnabled ThreadId
ThreadName ThreadPoolConfig ThreadPoolSize Threshold Throttle ThrottleAdjustTime ThrottleFloat ThrottlePhysicsToRealtime
ThrustD ThrustP Thumb1 Thumb1TposeAdjustment Thumb2 Thumb2TposeAdjustment Thumb3 Thumb3TposeAdjustment
ThumbRange ThumbSize TickCountPreciseOverride Ticket TileMode TileSize Time TimeLength
TimeOfDay TimePosition TimeScale Timeout TimeoutSec Timestamp TintColor Title
To Tone TonemapperPreset TongueDown TongueOut TongueUp ToolPunchThroughDistance ToolTip
TopBottom TopImage TopImageContent TopLeftRadius TopP TopParamA TopParamB TopRightRadius
TopSurface TopSurfaceInput TopbarInset Torque TorqueDrawScale Torso TorsoColor TorsoColor3
Total TotalGroupScale TouchCameraMovementMode TouchControlsEnabled TouchEnabled TouchEventsUseCollisionGroups TouchInputEnabled TouchMovementMode
TouchScreenEnabled TouchesUseCollisionGroups TouchingSurface Track TrackName TrackballRadialPullFactor TrackballRollFactor TrackerMode
TrackerType Transform TransformedCFrame TransformedWorldCFrame TransitionId Translation TranslationInternal Transparency
TriangleCount TriggerDistance TriggerOffset TurnD TurnMaxTorque TurnP TurnSpeed TurnSpeedFactor
TweenInfo TweenTime TwistLimitsEnabled TwistLowerAngle TwistUpperAngle Type TypeColor UI Theme
UI2DDrawcallCount UI2DTriangleCount UI3DDrawcallCount UI3DTriangleCount UIButton UICaptureMode UIDragSpeedAxisMapping UIMaximum
UIMinimum UIModifier UINumTicks UIOffset UIScaleMultiplierHundredths UVMaxBound UVMinBound UVOffset
UVScale UiNavigationKeyBindEnabled UncaughtError UnfilteredChat UniqueId UnitRay UnscaledCofm UnscaledVolInertiaDiags
UnscaledVolInertiaOffDiags UnscaledVolume Up UpDirection UpdateType UpdatedTime UploadSource UpperAngle
UpperLimit UpperLipSuck Upvalues UsageContextPermission Use Bounding Box Move Handles Use2022Materials UseAudioApi UseAvatarSettings
UseBoundingBoxes UseCSGv2 UseCache UseDefaultExternalEditor UseDefaultFont UseFileLevelCompressionInsteadOfChunk UseFixedSimulation UseFixedSimulationAlias
UseImportedPivot UseInputSink UseJumpPower UseLocalSpace UseNewAudioApi UseNewControlPaths UseNewJoinFlow UseNewLuauTypeSolver
UsePartColor UseSceneOriginAsPivot UseStrafingAnimations UseStreamSwitching UseWorkspaceCollisionGroups UsedCoreGuiIsVisibleToggle UsedCustomGuiIsVisibleToggle UsedHideHudShortcut
User UserCreatedTracks UserDialog UserEmotesEnabled UserHeadCFrame UserId UserInputState UserInputType
Username UsernameOverlayEnabled UsesAssetInsertionDrag UsesCages VAxisColor VIPServerId VIPServerOwnerId VRComfortSetting
VRDevice VRDeviceAvailable VRDeviceName VREnabled VRRotationIntensity VRSafetyBubbleMode VRSessionState VRSmoothRotationEnabled
VRSmoothRotationEnabledCustomOption VRSwitchKeyCode VRThirdPersonFollowCamEnabled VRThirdPersonFollowCamEnabledCustomOption VRTiltAndRollEnabled Valid ValidateEnabledProximityPrompt Value
ValueType VariableId VariablesCount Vector2Scale Vector3Scale VectorVelocity Velocity VelocityConstraintMode
VelocityInheritance VelocitySpread Verified Version VersionNumber VersionedAssetId VertexColor VerticalAlignment
VerticalBarRect VerticalFlex VerticalScrollBarInset VerticalScrollBarPosition VerticalStudsOffset Video VideoAnimationEnabled VideoCaptureEnabled
VideoColor3 VideoContent VideoExtrapolationMode VideoLodMode VideoMode VideoRectOffset VideoRectSize VideoTransparency
ViewMode ViewSizeX ViewSizeY ViewStretch ViewportDisplaySize ViewportPositionState ViewportSize ViewportSizeInMM
VignetteEnabled VignetteEnabledCustomOption VipServerId VirtualCursorMode Visible VisibleServices VoiceChatEnabledForPlaceOnRcc VoiceChatEnabledForUniverseOnRcc
VoiceChatRestrictionStatus VoiceChatState VoiceChatVolume VoiceDetected VoiceDetectedOverride VoiceId Volume VolumetricAudio
Waist WaistAccessory WaistRangeMax WaistRangeMin WaistSize WaistTposeAdjustment WalkAnimation WalkSpeed
WalkToPart WalkToPoint WarnCount Warning Color WasRewritten WaterColor WaterReflectance WaterTransparency
WaterWaveSize WaterWaveSpeed Weight WeightCurrent WeightTarget WetLevel Whitespace Color Width
Width0 Width1 WidthScale WinchEnabled WinchForce WinchResponsiveness WinchSpeed WinchTarget
Wind WindAffectsDrag WindDirection WindowSize WireRadius WoodName WoodPlanksName Workspace
WorldAxis WorldCFrame WorldForward WorldOrientation WorldPivot WorldPosition WorldRotation WorldRotationAxis
WorldSecondaryAxis WorldUp Wraps Writable X XAxisColor Y YAxisColor
ZAxisColor ZIndex ZIndexBehavior ZOffset ZstdCompression angularvelocity archivable brickColor
cframe className focus force formFactor hit isContextDependentBreakpoint isPlaying
lighting localPlayer location maxForce maxHealth maxTorque numPlayers part1
position size target userId velocity workspace
]], "%S+") do propertyNames[normalize(name)] = name end
local function propertyName(name)
    return propertyNames[normalize(name)] or name
end
local function readProperty(object, name)
    local ok, value = pcall(function() return object[name] end)
    if ok then return true, value, name end
    name = propertyName(name)
    ok, value = pcall(function() return object[name] end)
    return ok, value, name
end
-- A callable proxy: k.hum() returns the real current Humanoid; k.hum.Health
-- reads it, k.hum.Health = n writes it. Body-part names are character shortcuts.
-- Do not pass the proxy to Roblox APIs expecting an Instance; use k.hum().
local humProxy
humProxy = setmetatable({}, {
    __call = function(_, player, timeout)
        return getHumanoid(player, timeout)
    end,
    __index = function(_, key)
        if type(key) ~= "string" then return nil end
        local normalized = normalize(key)
        if limbNames[normalized] or limbAliases[normalized] then
            -- Humanoid.RootPart is a real property and takes precedence.
            if normalized ~= "rootpart" then return kode.getlimb(key) end
        end
        local hum = getHumanoid()
        if not hum then return nil end
        local ok, value, resolved = readProperty(hum, key)
        if ok then
            if type(value) == "function" then
                -- Bind forwarded methods to the CURRENT Humanoid at invocation.
                return function(...)
                    local args = table.pack(...)
                    local first = args[1] == humProxy and 2 or 1
                    local current, err = getHumanoid()
                    if not current then return nil, err end
                    return current[resolved](current, table.unpack(args, first, args.n))
                end
            end
            return value
        end
        return kode.getlimb(key)
    end,
    __newindex = function(_, key, value)
        local hum, err = getHumanoid()
        if not hum then
            error("humanoid unavailable: " .. tostring(err), 2)
        end
        local _, _, resolved = readProperty(hum, key)
        local ok, message = pcall(function() hum[resolved] = value end)
        if not ok then error("cannot set Humanoid." .. tostring(key) .. ": " .. tostring(message), 2) end
    end,
})
kode.hum = humProxy

function kode.health(amount, player)
    -- No args: read local health. String/Player/character: read that player's health.
    -- Number: set local health; optional second argument chooses another player.
    if type(amount) == "string" or typeof(amount) == "Instance" then
        if player ~= nil then
            return nil, "use health(number, player) to set another player's health"
        end
        player, amount = amount, nil
    elseif amount ~= nil and type(amount) ~= "number" then
        return nil, "expected a health number, player name, or Player/character"
    end
    local requested
    if amount ~= nil then
        requested = finite(amount)
        if not requested or requested < 0 then
            return nil, "health must be a finite non-negative number"
        end
    end
    local hum, err = getHumanoid(player)
    if not hum then return nil, err or "humanoid unavailable" end
    local ok, result = pcall(function()
        if requested ~= nil then hum.Health = requested end
        -- Return what Roblox actually retained (e.g. clamped to MaxHealth).
        return hum.Health
    end)
    if not ok then return nil, tostring(result) end
    return result
end

function kode.modify(options)
    assert(type(options) == "table", "modify expects a table")
    local controls, filters, edits = {}, {}, {}
    local reserved = {target=true, parent=true, root=true, recursive=true, where=true, set=true}
    local textFilters = {name=true, actiontext=true, objecttext=true}
    for key, value in pairs(options) do
        assert(type(key) == "string", "modify keys must be strings")
        local lower = key:lower()
        if reserved[lower] then controls[lower] = value
        elseif textFilters[lower] then filters[propertyName(key)] = value
        else edits[propertyName(key)] = value end
    end
    assert(type(controls.target) == "string", "modify.target must be a class name")
    local target = className(controls.target)
    local parent = controls.parent or controls.root or workspace
    assert(typeof(parent) == "Instance", "modify.parent/root must be an Instance")
    if controls.where ~= nil then
        assert(type(controls.where) == "table", "where must be a table")
        for key, value in pairs(controls.where) do filters[propertyName(key)] = value end
    end
    if controls.set ~= nil then
        assert(type(controls.set) == "table", "set must be a table")
        for key, value in pairs(controls.set) do edits[propertyName(key)] = value end
    end
    local objects = controls.recursive == false and parent:GetChildren() or parent:GetDescendants()
    local matched, report = {}, {matched=0, changed=0, assignments=0, errors={}}
    for _, object in ipairs(objects) do
        if object:IsA(target) then
            local matches = true
            for property, expected in pairs(filters) do
                local ok, actual = readProperty(object, property)
                local same = actual == expected
                if type(actual) == "string" and type(expected) == "string" then
                    same = actual:lower() == expected:lower()
                end
                if not ok or not same then matches = false; break end
            end
            if matches then
                matched[#matched + 1] = object
                local changed = false
                for property, value in pairs(edits) do
                    local readable, current, resolved = readProperty(object, property)
                    if not readable or current ~= value then
                        local ok, err = pcall(function() object[resolved] = value end)
                        if ok then
                            changed = true
                            report.assignments = report.assignments + 1
                        else
                            report.errors[#report.errors + 1] = {
                                object=object, property=resolved, message=tostring(err),
                            }
                        end
                    end
                end
                if changed then report.changed = report.changed + 1 end
            end
        end
    end
    report.matched = #matched
    return matched, report
end

local aliases = {
    plr={"player", "localplayer", "lp"}, user={"username"},
    displayname={"display", "dname"}, char={"character"},
    health={"hp", "life"}, hum={"humanoid"}, hrp={"root", "rootpart", "humanoidrootpart"},
    getlimb={"limb", "bodypart"}, plrkount={"plrcount", "playercount", "playerkount"},
    maxplrs={"maxplayers", "maxplayercount"},
    tp={"teleport"}, modify={"mod", "edit"},
    StopTP={"stoptp", "canceltp"}, SetDefaultTPTime={"setdefaulttptime", "tptime"},
}
for name, list in pairs(aliases) do
    for _, alias in ipairs(list) do kode[alias] = kode[name] end
end

--// name in part \\--
function kode.nameinpart(target, funk)
	target = string.lower(tostring(target))
	local found = {}

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and string.find(string.lower(obj.Name), target, 1, true) then
			table.insert(found, obj)

			if funk then
				funk(obj)
			else
				warn("part found:", obj:GetFullName())
			end
		end
	end

	return found
end;
kode.nameInPart = kode.nameinpart;
kode.NameInPart = kode.nameinpart;

--// Fire (fcd,fti,fpp) \\--
function kode.fire(obj,dur)
if not obj then
    warn("must insert objekt; see example:\n1. Fire(workspace.Part)\n2. Fire(workspace.Part.ClickDetector)\n3. Fire(workspace.Part.ProximityPrompt)")
    return
end;

if obj:IsA("ProximityPrompt") then       fireproximityprompt(obj)
elseif obj:IsA("ClickDetector") then
   fireclickdetector(obj)
elseif obj:IsA("BasePart") then
    local hrp, err = kode.hrp()
    if not hrp then return nil, err end
    firetouchinterest(hrp, obj, 0)
        task.wait(dur or .3)
    firetouchinterest(hrp, obj, 1)
      end
end;
kode.Fire = kode.fire;
kode.FIRE = kode.fire;


do
local Services = kode.get
local LocalPlayer = Services.Players.LocalPlayer
local NAmanage, NAStuff, NAlib, opt = {}, {SafeSpeedMethod = true}, {}, {}
local _na_env = {}
local InstanceNew = Instance.new
local connections = {}
local customVECTORMOVE, thumberSTICKER, sussyINPUTTER
local GetCustomMoveVector
local FLYING = false
local function getHum()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end
local function getRoot(char)
    return char and (char:FindFirstChild("HumanoidRootPart")
        or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
end
function NAlib.disconnect(key)
    local connection = connections[key]
    if connection then connection:Disconnect() end
    connections[key] = nil
end
function NAlib.connect(key, connection)
    NAlib.disconnect(key)
    connections[key] = connection
    return connection
end
function NAlib.isConnected(key)
    return connections[key] and connections[key].Connected
end
function NAlib.isProperty(inst, prop)
    local ok, value = pcall(function() return inst[prop] end)
    if ok then return value end
end
function NAlib.setProperty(inst, prop, value)
    local ok, current = pcall(function() return inst[prop] end)
    if ok and current == value then return true end
    return pcall(function() inst[prop] = value end)
end
NAmanage.isAnyNAInputActive = function()
    return Services.UserInputService:GetFocusedTextBox() ~= nil
end
-- Local equivalents of NA helper bookkeeping.
local helperAttribute = "RRixhLoopWSHelper"
NAmanage.ESP_GetSecureAttrKey = function() return helperAttribute end
NAmanage.GetAttr = function(inst, key) return inst:GetAttribute(key) end
NAmanage.SetAttr = function(inst, key, value) inst:SetAttribute(key, value) end
local NAgui = {
    rStringgg = function()
        return kode.get.HttpService:GenerateGUID(false)
    end,
}

NAmanage.GetControlModule = NAmanage.GetControlModule or function()
	if opt.ctrlModule and type(opt.ctrlModule.GetMoveVector) == "function" then
		return opt.ctrlModule
	end
	local lp = LocalPlayer or (Services.Players and Services.Players.LocalPlayer)
	if not lp then
		return nil
	end
	local ps = lp:FindFirstChildOfClass("PlayerScripts") or lp:FindFirstChild("PlayerScripts")
	if not ps then
		return nil
	end
	local pm = ps:FindFirstChild("PlayerModule")
	if not pm then
		return nil
	end
	local cm = pm:FindFirstChild("ControlModule")
	if not cm then
		return nil
	end
	local ok, result = pcall(require, cm)
	if ok and result and type(result.GetMoveVector) == "function" then
		opt.ctrlModule = result
		return result
	end
	return nil
end


customVECTORMOVE = Vector3.zero
thumberSTICKER = Vector2.zero

sussyINPUTTER = {
	W = false,
	A = false,
	S = false,
	D = false,
}

NAmanage.setMoveKeyState=function(keyCode, isDown)
	if keyCode == Enum.KeyCode.W then
		if sussyINPUTTER.W == isDown then return false end
		sussyINPUTTER.W = isDown
		return true
	end
	if keyCode == Enum.KeyCode.S then
		if sussyINPUTTER.S == isDown then return false end
		sussyINPUTTER.S = isDown
		return true
	end
	if keyCode == Enum.KeyCode.A then
		if sussyINPUTTER.A == isDown then return false end
		sussyINPUTTER.A = isDown
		return true
	end
	if keyCode == Enum.KeyCode.D then
		if sussyINPUTTER.D == isDown then return false end
		sussyINPUTTER.D = isDown
		return true
	end
	return false
end

NAmanage.updateInputVector=function()
	local x, z = 0, 0
	if sussyINPUTTER.W then z = z + 1 end
	if sussyINPUTTER.S then z = z - 1 end
	if sussyINPUTTER.A then x = x - 1 end
	if sussyINPUTTER.D then x = x + 1 end

	NAStuff._moveInputKeyboardVector = Vector3.new(x, 0, z)
	if thumberSTICKER.Magnitude > 0.1 then
		customVECTORMOVE = Vector3.new(thumberSTICKER.X, 0, thumberSTICKER.Y)
	else
		customVECTORMOVE = NAStuff._moveInputKeyboardVector
	end

	if customVECTORMOVE.Magnitude > 1 then
		customVECTORMOVE = customVECTORMOVE.Unit
	end
	NAStuff._moveInputLastUpdate = os.clock()
	NAStuff._moveInputKeyboardActive = x ~= 0 or z ~= 0
end


function GetCustomMoveVector(useHumanoidFallback)
	local function normalizeMoveVec(vec, invertYToZ)
		local vecType = typeof(vec)
		if vecType == "Vector3" then
			return vec
		end
		if vecType == "Vector2" then
			return Vector3.new(vec.X, 0, (invertYToZ and -vec.Y or vec.Y))
		end
		if type(vec) == "table" then
			local x = tonumber(vec.X or vec.x or vec[1]) or 0
			local y = tonumber(vec.Y or vec.y or vec[2]) or 0
			local z = tonumber(vec.Z or vec.z or vec[3])
			if z ~= nil then
				return Vector3.new(x, y, z)
			end
			return Vector3.new(x, 0, (invertYToZ and -y or y))
		end
		return nil
	end

	local function getHumanoidMoveDirection()
		local hum = getHum and getHum() or nil
		if not hum then
			return nil
		end
		return normalizeMoveVec(NAlib.isProperty(hum, "MoveDirection"), false)
	end

	local function isControlVectorCameraRelative(ctrl)
		local activeController
		if ctrl and type(ctrl.GetActiveController) == "function" then
			pcall(function()
				activeController = ctrl:GetActiveController()
			end)
		elseif type(ctrl) == "table" then
			activeController = rawget(ctrl, "activeController")
		end

		local source = activeController or ctrl
		if source and type(source.IsMoveVectorCameraRelative) == "function" then
			local ok, relative = pcall(function()
				return source:IsMoveVectorCameraRelative()
			end)
			if ok and type(relative) == "boolean" then
				return relative
			end
		end

		if type(source) == "table" then
			local relative = rawget(source, "moveVectorIsCameraRelative")
			if type(relative) == "boolean" then
				return relative
			end
		end

		return true
	end

	local ctrl = NAmanage.GetControlModule and NAmanage.GetControlModule() or opt.ctrlModule
	if ctrl and type(ctrl.GetMoveVector) == "function" then
		local ok, vec = pcall(function()
			return ctrl:GetMoveVector()
		end)
		if ok then
			local normalized = normalizeMoveVec(vec, true)
			if normalized and normalized.Magnitude > 1 then
				normalized = normalized.Unit
			end
			if normalized and normalized.Magnitude > 0 then
				return normalized, isControlVectorCameraRelative(ctrl)
			end
		end
	end

	local keyboardSource = normalizeMoveVec(NAStuff._moveInputKeyboardVector, false) or Vector3.zero
	local keyboardFallback = Vector3.new(keyboardSource.X, keyboardSource.Y, -keyboardSource.Z)
	if keyboardFallback.Magnitude > 0 then
		return keyboardFallback, true
	end

	local fallbackSource = normalizeMoveVec(customVECTORMOVE, false) or Vector3.zero
	local fallback = Vector3.new(fallbackSource.X, fallbackSource.Y, -fallbackSource.Z)
	if fallback.Magnitude > 0 then
		return fallback, true
	end

	if useHumanoidFallback == false then
		return Vector3.zero, true
	end

	local humanoidMove = getHumanoidMoveDirection()
	if humanoidMove and humanoidMove.Magnitude > 0 then
		if humanoidMove.Magnitude > 1 then
			humanoidMove = humanoidMove.Unit
		end
		return humanoidMove, false
	end

	return Vector3.zero, true
end

local function startInput()
if NAStuff._moveInputBegan then
	NAStuff._moveInputBegan:Disconnect()
	NAStuff._moveInputBegan = nil
end
if NAStuff._moveInputEnded then
	NAStuff._moveInputEnded:Disconnect()
	NAStuff._moveInputEnded = nil
end

NAStuff._moveInputBegan = Services.UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or (NAmanage.isAnyNAInputActive and NAmanage.isAnyNAInputActive()) then return end
	if not input or input.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end
	if NAmanage.setMoveKeyState(input.KeyCode, true) then
		NAmanage.updateInputVector()
	end
end)

NAStuff._moveInputEnded = Services.UserInputService.InputEnded:Connect(function(input)
	if NAmanage.isAnyNAInputActive and NAmanage.isAnyNAInputActive() then return end
	if not input or input.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end
	if NAmanage.setMoveKeyState(input.KeyCode, false) then
		NAmanage.updateInputVector()
	end
end)

end
NAmanage.ESP_HardenVisual = function(inst)
	if typeof(inst) ~= "Instance" then
		return
	end
	pcall(function()
		inst.Archivable = false
	end)
	local secureAttrKey = NAmanage.ESP_GetSecureAttrKey()
	if NAmanage.GetAttr(inst, secureAttrKey) ~= true then
		NAmanage.SetAttr(inst, secureAttrKey, true)
		pcall(function()
			inst.Name = (NAgui.rStringgg and NAgui.rStringgg()) or "\0"
		end)
	end
	local hiddenSetter = (opt and opt.hiddenprop) or hiddenprop or sethiddenproperty or set_hidden_property or set_hidden_prop
	if hiddenSetter then
		pcall(function()
			hiddenSetter(inst, "RobloxLocked", true)
		end)
	end
end


NAmanage.Helper_GetSecureHost = function()
	return Services.Workspace
end

NAmanage.Helper_EnsureSecureContainer = function()
	local host = NAmanage.Helper_GetSecureHost()
	if not host then
		return nil
	end
	local container = NAStuff.Helper_SecureContainer
	if container and not container.Parent then
		NAStuff.Helper_SecureContainer = nil
		container = nil
	end
	if not container then
		container = InstanceNew("Folder")
		NAStuff.Helper_SecureContainer = container
	end
	NAmanage.ESP_HardenVisual(container)
	if container.Parent ~= host then
		pcall(function()
			container.Parent = host
		end)
	end
	return container
end

NAmanage.Helper_StoreInstance = function(inst)
	if typeof(inst) ~= "Instance" then
		return nil
	end
	local container = NAmanage.Helper_EnsureSecureContainer()
	if not container then
		return nil
	end
	NAmanage.ESP_HardenVisual(inst)
	if inst.Parent ~= container then
		pcall(function()
			inst.Parent = container
		end)
	end
	return container
end
NAmanage.configureFlyHelper=function(part)
	if not part then return end
	part.Size = Vector3.new(0.05, 0.05, 0.05)
	part.Transparency = 1
	part.CanCollide = false
	pcall(function() part.CanTouch = false end)
	pcall(function() part.CanQuery = false end)
	pcall(function() part.Massless = true end)
	NAmanage.Helper_StoreInstance(part)
end

NAmanage.GetVelocityWalkSpeedValue = function()
	return tonumber(_na_env.NamelessSpeed)
end

NAmanage.IsCharacterFullyNoClip = function(char)
	if typeof(char) ~= "Instance" then
		return false
	end
	local parts = 0
	for _, part in char:QueryDescendants("BasePart") do
		parts += 1
		if NAlib.isProperty(part, "CanCollide") ~= false then
			return false
		end
	end
	return parts > 0
end

NAmanage.GetVelocityWalkSpeedMoveDirection = function(root, hum)
	local moveVec = Vector3.zero
	local inputUpdatedAt = tonumber(NAStuff._moveInputLastUpdate)
	local recentlyChangedInput = inputUpdatedAt and os.clock() - inputUpdatedAt <= 0.18
	if typeof(GetCustomMoveVector) == "function" then
		moveVec = GetCustomMoveVector(false)
	end
	local flatMoveVec = typeof(moveVec) == "Vector3" and Vector3.new(moveVec.X, 0, moveVec.Z) or Vector3.zero
	if flatMoveVec.Magnitude <= 0.05 and NAStuff._moveInputKeyboardActive ~= true and recentlyChangedInput then
		return Vector3.zero
	end
	if typeof(moveVec) == "Vector3" then
		local flatInput = flatMoveVec
		if flatInput.Magnitude > 0.05 then
			local basisCF = Services.Workspace.CurrentCamera and Services.Workspace.CurrentCamera.CFrame or (root and root.CFrame)
			if basisCF then
				local right = Vector3.new(basisCF.RightVector.X, 0, basisCF.RightVector.Z)
				local look = Vector3.new(basisCF.LookVector.X, 0, basisCF.LookVector.Z)
				if look.Magnitude <= 0.05 and root then
					look = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
					right = Vector3.new(root.CFrame.RightVector.X, 0, root.CFrame.RightVector.Z)
				end
				local desired = Vector3.zero
				if right.Magnitude > 0.05 then
					desired += right.Unit * flatInput.X
				end
				if look.Magnitude > 0.05 then
					desired += look.Unit * -flatInput.Z
				end
				if desired.Magnitude > 0.05 then
					return desired.Unit
				end
			end
		end
	end
	if hum then
		local humMove = NAlib.isProperty(hum, "MoveDirection")
		if typeof(humMove) == "Vector3" then
			local flatHum = Vector3.new(humMove.X, 0, humMove.Z)
			if flatHum.Magnitude > 0.05 then
				return flatHum.Unit
			end
		end
	end
	return Vector3.zero
end

NAmanage.GetVelocityWalkSpeedState = function()
	NAStuff.velocityWalkSpeed = NAStuff.velocityWalkSpeed or {}
	return NAStuff.velocityWalkSpeed
end

NAmanage.ClearVelocityWalkSpeedClampState = function()
	local state = NAmanage.GetVelocityWalkSpeedState()
	state.clampRoot = nil
	state.clampHum = nil
	state.clampAxes = nil
	state.clampPlanarDirection = nil
end

NAmanage.SetVelocityWalkSpeedClampState = function(root, hum, axes, planarDirection)
	local state = NAmanage.GetVelocityWalkSpeedState()
	state.clampRoot = root
	state.clampHum = hum
	state.clampAxes = axes
	if typeof(planarDirection) == "Vector3" then
		local flatDir = Vector3.new(planarDirection.X, 0, planarDirection.Z)
		state.clampPlanarDirection = flatDir.Magnitude > 0.05 and flatDir.Unit or nil
	else
		state.clampPlanarDirection = nil
	end
end

NAmanage.ClampVelocityWalkSpeedVector = function(velocity, cap, axes, planarDirection)
	if typeof(velocity) ~= "Vector3" or not cap or cap < 0 or typeof(axes) ~= "Vector3" then
		return velocity
	end
	local newVelocity = velocity
	local useX = math.abs(axes.X) > 0.05
	local useY = math.abs(axes.Y) > 0.05
	local useZ = math.abs(axes.Z) > 0.05
	if planarDirection and (useX or useZ) then
		local flatVelocity = Vector3.new(newVelocity.X, 0, newVelocity.Z)
		if flatVelocity.Magnitude > 0 then
			local alignedSpeed = math.clamp(flatVelocity:Dot(planarDirection), -cap, cap)
			local alignedVelocity = planarDirection * alignedSpeed
			newVelocity = Vector3.new(alignedVelocity.X, newVelocity.Y, alignedVelocity.Z)
		end
	end
	local cappedPart = Vector3.new(useX and newVelocity.X or 0, useY and newVelocity.Y or 0, useZ and newVelocity.Z or 0)
	local speed = cappedPart.Magnitude
	if speed > cap then
		local capped = speed > 0 and cappedPart.Unit * cap or Vector3.zero
		newVelocity = Vector3.new(useX and capped.X or newVelocity.X, useY and capped.Y or newVelocity.Y, useZ and capped.Z or newVelocity.Z)
	end
	return newVelocity
end

NAmanage.ClampVelocityWalkSpeedRoot = function()
	local state = NAmanage.GetVelocityWalkSpeedState()
	local root = state.clampRoot
	local hum = state.clampHum
	local axes = state.clampAxes
	local planarDirection = state.clampPlanarDirection
	if not root or not hum or not axes or not root.Parent or not hum.Parent then
		return
	end
	local cap = tonumber(NAlib.isProperty(hum, "WalkSpeed"))
	if not cap or cap < 0 then
		return
	end
	local velocity = NAlib.isProperty(root, "AssemblyLinearVelocity") or root.Velocity
	if typeof(velocity) ~= "Vector3" then
		return
	end
	local newVelocity = NAmanage.ClampVelocityWalkSpeedVector(velocity, cap, axes, planarDirection)
	if newVelocity ~= velocity then
		if not NAlib.setProperty(root, "AssemblyLinearVelocity", newVelocity) then
			root.Velocity = newVelocity
		end
	end
end

NAmanage.EnsureVelocityWalkSpeedClampLoop = function()
	if NAlib.isConnected("na_velocityws_cap") then
		return
	end
	local clampSignal = Services.RunService.Heartbeat
	NAlib.connect("na_velocityws_cap", clampSignal:Connect(function()
		NAmanage.ClampVelocityWalkSpeedRoot()
	end))
end

NAmanage.DestroyVelocityWalkSpeedHelper = function()
	local state = NAmanage.GetVelocityWalkSpeedState()
	NAmanage.ClearVelocityWalkSpeedClampState()
	if state.bv then
		pcall(function()
			state.bv:Destroy()
		end)
	end
	if state.weld then
		pcall(function()
			state.weld:Destroy()
		end)
	end
	if state.part then
		pcall(function()
			state.part:Destroy()
		end)
	end
	state.bv = nil
	state.weld = nil
	state.part = nil
	state.lastPlanarDriveRoot = nil
	state.lastPlanarDriveSpeed = nil
	state.lastPlanarDriveTime = nil
	state.planarBrakeRoot = nil
	state.planarBrakeDriveTime = nil
	state.planarBrakeUntil = nil
end

NAmanage.GetVelocityWalkSpeedAssemblyMass = function(root)
	local mass = tonumber(root and root.AssemblyMass) or 0
	if mass > 0 then
		return mass
	end
	local char = root and root.Parent
	if typeof(char) ~= "Instance" then
		return 1
	end
	local total = 0
	for _, part in char:QueryDescendants("BasePart") do
		local ok, partMass = pcall(function()
			return part:GetMass()
		end)
		if ok and tonumber(partMass) then
			total += partMass
		end
	end
	return math.max(total, 1)
end

NAmanage.GetVelocityWalkSpeedForce = function(root, velocity)
	local mass = math.max(NAmanage.GetVelocityWalkSpeedAssemblyMass(root), 1)
	local flatSpeed = typeof(velocity) == "Vector3" and Vector3.new(velocity.X, 0, velocity.Z).Magnitude or 0
	local verticalSpeed = typeof(velocity) == "Vector3" and math.abs(velocity.Y) or 0
	local forceCap = 9e9
	local planarForce = math.clamp(mass * (12000 + flatSpeed * 950), 25000, forceCap)
	local verticalForce = math.clamp(mass * (14000 + verticalSpeed * 1100), 30000, forceCap)
	return flatSpeed, verticalSpeed, planarForce, verticalForce
end

NAmanage.SetVelocityWalkSpeedHelperActive = function(velocity, enabled, root)
	local state = NAmanage.GetVelocityWalkSpeedState()
	local bv = state.bv
	if not bv or bv.Parent == nil then
		return
	end
	pcall(function()
		bv.Velocity = velocity or Vector3.zero
		if enabled and root then
			local flatSpeed, verticalSpeed, planarForce, verticalForce = NAmanage.GetVelocityWalkSpeedForce(root, velocity)
			bv.MaxForce = Vector3.new(
				flatSpeed > 0.05 and planarForce or 0,
				verticalSpeed > 0.05 and verticalForce or 0,
				flatSpeed > 0.05 and planarForce or 0
			)
		else
			bv.MaxForce = Vector3.zero
		end
	end)
end

NAmanage.RebuildVelocityWalkSpeedHelper = function()
	local speed = NAmanage.GetVelocityWalkSpeedValue()
	if NAStuff.SafeSpeedMethod == false or not speed or speed <= 0 then
		return
	end
	NAmanage.DestroyVelocityWalkSpeedHelper()
	NAmanage.RefreshVelocityWalkSpeed()
end

NAmanage.MarkVelocityWalkSpeedPlanarDrive = function(root, velocity)
	if not root or typeof(velocity) ~= "Vector3" then
		return
	end
	local flatVelocity = Vector3.new(velocity.X, 0, velocity.Z)
	if flatVelocity.Magnitude <= 0.05 then
		return
	end
	local state = NAmanage.GetVelocityWalkSpeedState()
	state.lastPlanarDriveRoot = root
	state.lastPlanarDriveSpeed = flatVelocity.Magnitude
	state.lastPlanarDriveTime = os.clock()
end

NAmanage.BrakeVelocityWalkSpeedPlanarDrift = function(root, hum)
	if not root or not root.Parent then
		return
	end
	local state = NAmanage.GetVelocityWalkSpeedState()
	local lastTime = tonumber(state.lastPlanarDriveTime)
	if state.lastPlanarDriveRoot ~= root or not lastTime then
		return
	end
	local clockNow = os.clock()
	if clockNow - lastTime > 0.35 then
		return
	end
	if state.planarBrakeRoot ~= root or state.planarBrakeDriveTime ~= lastTime then
		state.planarBrakeRoot = root
		state.planarBrakeDriveTime = lastTime
		state.planarBrakeUntil = clockNow + 0.16
	end
	if clockNow > (tonumber(state.planarBrakeUntil) or 0) then
		state.planarBrakeRoot = nil
		state.planarBrakeDriveTime = nil
		state.planarBrakeUntil = nil
		return
	end
	local floorMaterial = hum and NAlib.isProperty(hum, "FloorMaterial")
	if floorMaterial == Enum.Material.Air then
		return
	end
	local velocity = NAlib.isProperty(root, "AssemblyLinearVelocity") or root.Velocity
	if typeof(velocity) ~= "Vector3" then
		return
	end
	local flatSpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
	if flatSpeed <= 0.05 then
		return
	end
	local expectedSpeed = tonumber(hum and NAlib.isProperty(hum, "WalkSpeed")) or 0
	if expectedSpeed < 0 then
		expectedSpeed = 0
	end
	local newVelocity = Vector3.new(0, velocity.Y, 0)
	if flatSpeed > expectedSpeed then
		local flatVelocity = Vector3.new(velocity.X, 0, velocity.Z)
		local cappedVelocity = flatVelocity.Magnitude > 0 and flatVelocity.Unit * expectedSpeed or Vector3.zero
		newVelocity = Vector3.new(cappedVelocity.X, velocity.Y, cappedVelocity.Z)
		state.planarBrakeRoot = nil
		state.planarBrakeDriveTime = nil
		state.planarBrakeUntil = nil
	end
	if not NAlib.setProperty(root, "AssemblyLinearVelocity", newVelocity) then
		root.Velocity = newVelocity
	end
end

NAmanage.GetVelocityWalkSpeedWallAdjustedVelocity = function(root, desiredVelocity, ignoreList)
	if not root or not root.Parent or typeof(desiredVelocity) ~= "Vector3" or desiredVelocity.Magnitude <= 0 then
		return desiredVelocity
	end
	if NAmanage.IsCharacterFullyNoClip(root.Parent) then
		return desiredVelocity
	end
	local flatDesired = Vector3.new(desiredVelocity.X, 0, desiredVelocity.Z)
	if flatDesired.Magnitude <= 0 then
		return desiredVelocity
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Blacklist
	params.FilterDescendantsInstances = ignoreList or { root.Parent }
	local rootSize = root.Size
	local halfX = math.abs(rootSize.X) * 0.5
	local halfZ = math.abs(rootSize.Z) * 0.5
	local buffer = 0.12
	local look = flatDesired.Unit
	local localLook = root.CFrame:VectorToObjectSpace(look)
	local reach = math.abs(localLook.X) * halfX + math.abs(localLook.Z) * halfZ
	local stopDistance = reach + buffer
	local direction = look * math.clamp(stopDistance + math.clamp(flatDesired.Magnitude * 0.012, 0.05, 0.25), 0.75, 2.1)
	local origins = {
		root.Position,
		root.Position + Vector3.new(0, 1.5, 0),
	}
	for i = 1, #origins do
		local result = Services.Workspace:Raycast(origins[i], direction, params)
		if result and result.Instance and result.Instance.CanCollide and result.Distance <= stopDistance then
			local flatNormal = Vector3.new(result.Normal.X, 0, result.Normal.Z)
			if flatNormal.Magnitude > 0.05 and math.abs(result.Normal.Y) < 0.45 then
				flatNormal = flatNormal.Unit
				local dot = flatDesired:Dot(flatNormal)
				if dot < 0 then
					flatDesired = flatDesired - flatNormal * dot
				end
			end
		end
	end
	if flatDesired.Magnitude < 0.05 then
		return Vector3.zero
	end
	return Vector3.new(flatDesired.X, 0, flatDesired.Z)
end

NAmanage.EnsureVelocityWalkSpeedHelper = function(root)
	if not root or not root.Parent then
		return nil
	end
	local state = NAmanage.GetVelocityWalkSpeedState()
	local part = state.part
	if not part or part.Parent == nil then
		part = InstanceNew("Part", Services.Workspace)
		NAmanage.configureFlyHelper(part)
		pcall(function()
			part.Anchored = false
			part.CFrame = root.CFrame
		end)
		state.part = part
		state.weld = nil
		state.bv = nil
	end
	local weld = state.weld
	if not weld or weld.Parent ~= part then
		if weld then
			pcall(function()
				weld:Destroy()
			end)
		end
		weld = InstanceNew("Weld", part)
		state.weld = weld
	end
	local bv = state.bv
	if not bv or bv.Parent ~= part then
		if bv then
			pcall(function()
				bv:Destroy()
			end)
		end
		bv = InstanceNew("BodyVelocity", part)
		bv.P = 1.2e4
		bv.Velocity = Vector3.zero
		bv.MaxForce = Vector3.zero
		state.bv = bv
	end
	pcall(function()
		if weld.Part0 ~= part then
			weld.Part0 = part
		end
		if weld.Part1 ~= root then
			weld.Part1 = root
			part.CFrame = root.CFrame
		end
		weld.C0 = CFrame.new()
	end)
	return state
end

NAmanage.StopVelocityWalkSpeed = function()
	NAlib.disconnect("na_velocityws_apply")
	NAmanage.ClearVelocityWalkSpeedClampState()
	NAmanage.DestroyVelocityWalkSpeedHelper()
end
NAmanage.RefreshVelocityWalkSpeed = function()
	local targetSpeed = NAmanage.GetVelocityWalkSpeedValue()
	if not targetSpeed or targetSpeed <= 0 then
		NAmanage.StopVelocityWalkSpeed()
		return
	end
	if NAlib.isConnected("na_velocityws_apply") then
		return
	end
	NAmanage.EnsureVelocityWalkSpeedClampLoop()
	NAlib.connect("na_velocityws_apply", Services.RunService.PreSimulation:Connect(function()
		local speed = NAmanage.GetVelocityWalkSpeedValue()
		if not speed or speed <= 0 then
			NAmanage.ClearVelocityWalkSpeedClampState()
			NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.zero, false)
			return
		end
		local hum = getHum()
		if not hum or hum.Health <= 0 or hum.Sit then
			NAmanage.ClearVelocityWalkSpeedClampState()
			NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.zero, false)
			return
		end
		local root = hum.RootPart or getRoot(hum.Parent)
		if not root then
			NAmanage.ClearVelocityWalkSpeedClampState()
			NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.zero, false)
			return
		end
		if FLYING and NAmanage._state and NAmanage._state.mode ~= "none" then
			NAmanage.ClearVelocityWalkSpeedClampState()
			NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.zero, false, root)
			return
		end
		local helperState = NAmanage.EnsureVelocityWalkSpeedHelper(root)
		if not helperState then
			return
		end
		if hum:GetState() == Enum.HumanoidStateType.Climbing then
			local climbInput = hum.MoveDirection.Y
			if math.abs(climbInput) <= 0.05 then
				local mv = GetCustomMoveVector()
				if math.abs(mv.Y) > 0.05 then
					climbInput = mv.Y
				else
					climbInput = -mv.Z
				end
			end
			if math.abs(climbInput) <= 0.05 then
				NAmanage.ClearVelocityWalkSpeedClampState()
				NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.zero, false, root)
				return
			end
			NAmanage.SetVelocityWalkSpeedClampState(root, hum, Vector3.new(0, 1, 0))
			NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.new(0, math.clamp(climbInput, -1, 1) * speed, 0), true, root)
			return
		end
		local flatDirection = NAmanage.GetVelocityWalkSpeedMoveDirection(root, hum)
		if flatDirection.Magnitude <= 0 then
			NAmanage.ClearVelocityWalkSpeedClampState()
			NAmanage.SetVelocityWalkSpeedHelperActive(Vector3.zero, false, root)
			NAmanage.BrakeVelocityWalkSpeedPlanarDrift(root, hum)
			return
		end
		local desiredVelocity = flatDirection * speed
		local adjustedVelocity = NAmanage.GetVelocityWalkSpeedWallAdjustedVelocity(root, desiredVelocity, {
			hum.Parent,
			helperState.part,
		})
		NAmanage.SetVelocityWalkSpeedClampState(root, hum, Vector3.new(1, 0, 1), adjustedVelocity)
		NAmanage.SetVelocityWalkSpeedHelperActive(adjustedVelocity, adjustedVelocity.Magnitude > 0.05, root)
		NAmanage.MarkVelocityWalkSpeedPlanarDrive(root, adjustedVelocity)
		NAmanage.ClampVelocityWalkSpeedRoot()
	end))
end

local function stop()
    _na_env.NamelessSpeed = nil
    NAmanage.StopVelocityWalkSpeed()
    for key, connection in pairs(connections) do
        connection:Disconnect()
        connections[key] = nil
    end
    if NAStuff._moveInputBegan then
        NAStuff._moveInputBegan:Disconnect()
        NAStuff._moveInputBegan = nil
    end
    if NAStuff._moveInputEnded then
        NAStuff._moveInputEnded:Disconnect()
        NAStuff._moveInputEnded = nil
    end
    if NAStuff.Helper_SecureContainer then
        NAStuff.Helper_SecureContainer:Destroy()
        NAStuff.Helper_SecureContainer = nil
    end
    sussyINPUTTER = {W=false, A=false, S=false, D=false}
    customVECTORMOVE = Vector3.zero
    thumberSTICKER = Vector2.zero
    NAmanage.updateInputVector()
end


function kode.safeloopwalkspeed(speed)
    if speed == false then
        stop()
        return
    end
    if speed == nil then speed = kode.Settings.SafeWalkSpeed end
    speed = tonumber(speed)
    assert(speed and speed == speed and speed > 0 and speed < math.huge,
        "speed must be a finite number greater than zero")
    if not _na_env.NamelessSpeed then
        stop()
        startInput()
    end
    _na_env.NamelessSpeed = speed
    NAmanage.RefreshVelocityWalkSpeed()
    return speed
end

kode.safeloopws = kode.safeloopwalkspeed
kode.safelws = kode.safeloopwalkspeed
kode.slws = kode.safeloopwalkspeed

kode.stopsafeloopwalkspeed = stop
kode.unsafeloopwalkspeed = stop
kode.unsafeloopws = stop
kode.unsafelws = stop
kode.unslws = stop

function kode.Destroy()
    stop()
    kode.StopTP()
end
end


local exports = {}
for name, value in pairs(kode) do exports[normalize(name)] = value end
setmetatable(kode, {
    __index = function(_, name)
        if type(name) == "string" then return exports[normalize(name)] end
    end,
})

return kode;
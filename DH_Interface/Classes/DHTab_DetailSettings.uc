//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHTab_DetailSettings extends ROTab_DetailSettings;

var automated moCheckBox ch_DynamicFogRatio;
var bool bUseDynamicFogRatio;

var automated moCheckBox ch_UseVSync;
var bool bUseVSync; // The optional variable already exists as UseVSync under D3DDrv.RENDERDEVICE

var automated moNumericEdit nu_MinDesiredFPS;
var int NumMinDesiredFPS;

var automated moSlider sl_CorpseStayTime;
var int CorpseStayNum;

var bool bIsUpdatingGameDetails; // When true, we are in the process of updating all of the options via the Game details option

var localized string NoneText;

const DEFAULT_DECAL_INDEX = 2;

var float DecalStayScales[6]; // The decal stay scale of each option in the decal combo box.

// The render device classes that the 64-bit engine offers.
var string D3D9RenderDeviceClass;
var string D3D11RenderDeviceClass;
var string D3D12RenderDeviceClass;
var string OpenGLRenderDeviceClass;

// Options that only the 64-bit engine's render devices have. The 32-bit client never shows them.
var automated GUISectionBackground sb_Section4;
var automated moCheckBox ch_PostAA;
var automated moCheckBox ch_AlphaToCoverage;
var automated moCheckBox ch_SunShadows;
var automated moComboBox co_SunShadowQuality;
var automated moCheckBox ch_AmbientOcclusion;
var automated moCheckBox ch_HDROutput;
var automated moComboBox co_MaxFrameRate;

var bool bPostAA;
var bool bAlphaToCoverage;
var bool bSunShadows;
var bool bAmbientOcclusion;
var bool bHDROutput;
var int iSunShadowQuality;
var int MaxFrameRate;

var localized string D3D9RenderDeviceText;
var localized string D3D11RenderDeviceText;
var localized string D3D12RenderDeviceText;
var localized string OpenGLRenderDeviceText;
var localized string SunShadowQualityTexts[3];
var localized string UnlimitedFrameRateText;

var int SunShadowResolutions[3]; // The sun shadow resolution of each option in the sun shadow quality combo box.
var int MultiSampleSamples[4]; // The MSAA sample count of each option in the antialiasing combo box (64-bit only).
var int AnisotropyLevels[5]; // The anisotropy level of each option in the anisotropy combo box (64-bit only).
var int MaxFrameRates[8]; // The frame rate cap of each option in the max FPS combo box, 0 being unlimited.
var string ModernRenderDeviceProperties[7]; // The render device properties this tab sets on the 64-bit engine.

function SetupPositions()
{
    super.SetupPositions();

    sb_Section1.UnmanageComponent(ch_Advanced);
    sb_Section1.ManageComponent(ch_UseVSync);

    sb_Section2.ManageComponent(ch_DynamicFogRatio);
    sb_Section2.ManageComponent(nu_MinDesiredFPS);
    sb_Section2.ManageComponent(sl_DistanceLOD);
    sb_Section2.ManageComponent(sl_CorpseStayTime);

    if (IsModernEngine())
    {
        sb_Section1.ManageComponent(co_MaxFrameRate);

        sb_Section4.ManageComponent(ch_PostAA);
        sb_Section4.ManageComponent(ch_AlphaToCoverage);
        sb_Section4.ManageComponent(ch_SunShadows);
        sb_Section4.ManageComponent(co_SunShadowQuality);
        sb_Section4.ManageComponent(ch_AmbientOcclusion);
        sb_Section4.ManageComponent(ch_HDROutput);
    }
}

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
    super(UT2K4Tab_DetailSettings).InitComponent(MyController, MyOwner);

    RemoveComponent(ch_Advanced);

    // The gamma test image is no help in setting the gamma, so its space goes to the rendering options.
    RemoveComponent(sb_Section3);
    RemoveComponent(i_GammaBar);

    if (IsModernEngine())
    {
        // Share the left side with the advanced rendering options.
        sb_Section1.WinHeight = 0.558;
    }
    else
    {
        RemoveComponent(sb_Section4);
        RemoveComponent(ch_PostAA);
        RemoveComponent(ch_AlphaToCoverage);
        RemoveComponent(ch_SunShadows);
        RemoveComponent(co_SunShadowQuality);
        RemoveComponent(ch_AmbientOcclusion);
        RemoveComponent(ch_HDROutput);
        RemoveComponent(co_MaxFrameRate);
    }
}

// The 64-bit engine's render devices have the options that this tab only shows there. Anyone still on the 32-bit
// client gets the settings as they always were.
function bool IsModernEngine()
{
    return PlatformIs64Bit();
}

// Whether the render device can draw the projected (render-to-texture) player shadows.
function bool IsRenderToTextureDevice(string RenderDevice)
{
    return RenderDevice == "D3DDrv.D3DRenderDevice"
        || RenderDevice == D3D9RenderDeviceClass
        || RenderDevice == D3D11RenderDeviceClass
        || RenderDevice == D3D12RenderDeviceClass;
}

function SetComponentEnabled(GUIComponent Component, bool bEnabled)
{
    if (Component == none)
    {
        return;
    }

    if (bEnabled)
    {
        Component.EnableMe();
    }
    else
    {
        Component.DisableMe();
    }
}

function bool GetRenderDeviceBool(string PropertyName)
{
    return bool(PlayerOwner().ConsoleCommand("get ini:Engine.Engine.RenderDevice" @ PropertyName));
}

function int GetRenderDeviceInt(string PropertyName)
{
    return int(PlayerOwner().ConsoleCommand("get ini:Engine.Engine.RenderDevice" @ PropertyName));
}

// Setting a render device property also changes the running device, which picks up the change on its next frame.
function SaveRenderDeviceBool(string PropertyName, bool bValue)
{
    if (GetRenderDeviceBool(PropertyName) != bValue)
    {
        PlayerOwner().ConsoleCommand("set ini:Engine.Engine.RenderDevice" @ PropertyName @ bValue);
    }
}

function SaveRenderDeviceInt(string PropertyName, int Value)
{
    if (GetRenderDeviceInt(PropertyName) != Value)
    {
        PlayerOwner().ConsoleCommand("set ini:Engine.Engine.RenderDevice" @ PropertyName @ Value);
    }
}

// Returns the antialiasing option with the most samples that is not more than the given sample count.
function int GetMultiSampleIndex(int Samples)
{
    local int i;

    for (i = MultiSampleModes.Length - 1; i > 0; --i)
    {
        if (MultiSampleModes[i] <= Samples)
        {
            return i;
        }
    }

    return 0;
}

// Returns the sun shadow quality option with the highest resolution that is not more than the given resolution.
function int GetSunShadowQualityIndex(int Resolution)
{
    local int i;

    // The render device takes a resolution of 0 as its highest.
    if (Resolution <= 0)
    {
        return arraycount(SunShadowResolutions) - 1;
    }

    for (i = arraycount(SunShadowResolutions) - 1; i > 0; --i)
    {
        if (SunShadowResolutions[i] <= Resolution)
        {
            return i;
        }
    }

    return 0;
}

// The options of the combo boxes that differ on the 64-bit engine.
function GetModernComboOptions(moComboBox Combo, out array<GUIListElem> Options)
{
    local int i;

    switch (Combo)
    {
        case co_RenderDevice:
            Options.Length = 4;
            Options[0].Item = D3D11RenderDeviceText;
            Options[0].ExtraStrData = D3D11RenderDeviceClass;
            Options[1].Item = D3D9RenderDeviceText;
            Options[1].ExtraStrData = D3D9RenderDeviceClass;
            Options[2].Item = D3D12RenderDeviceText;
            Options[2].ExtraStrData = D3D12RenderDeviceClass;
            Options[3].Item = OpenGLRenderDeviceText;
            Options[3].ExtraStrData = OpenGLRenderDeviceClass;
            break;

        // The 32-bit client asks the render device which modes it supports. The 64-bit render devices use the most
        // samples they support, up to the number asked for.
        case co_MultiSamples:
            MultiSampleModes.Length = arraycount(MultiSampleSamples);
            MultiSampleQualityModes.Length = arraycount(MultiSampleSamples);
            Options.Length = arraycount(MultiSampleSamples);

            for (i = 0; i < arraycount(MultiSampleSamples); ++i)
            {
                MultiSampleModes[i] = MultiSampleSamples[i];
                MultiSampleQualityModes[i] = 0;
                Options[i].Item = MultiSampleSamples[i] $ "x";
            }

            Options[0].Item = NoneText;
            break;

        case co_Anisotropy:
            AnisotropyModes.Length = arraycount(AnisotropyLevels);
            Options.Length = arraycount(AnisotropyLevels);

            for (i = 0; i < arraycount(AnisotropyLevels); ++i)
            {
                AnisotropyModes[i] = AnisotropyLevels[i];
                Options[i].Item = AnisotropyLevels[i] $ "x";
            }

            Options[0].Item = NoneText;
            break;

        case co_MaxFrameRate:
            Options.Length = arraycount(MaxFrameRates);

            for (i = 0; i < arraycount(MaxFrameRates); ++i)
            {
                Options[i].Item = string(MaxFrameRates[i]);
                Options[i].ExtraStrData = string(MaxFrameRates[i]);
            }

            Options[0].Item = UnlimitedFrameRateText;
            break;

        case co_SunShadowQuality:
            Options.Length = arraycount(SunShadowQualityTexts);

            for (i = 0; i < arraycount(SunShadowQualityTexts); ++i)
            {
                Options[i].Item = SunShadowQualityTexts[i];
            }

            break;

        case co_Shadows:
            if (IsRenderToTextureDevice(GetNativeClassName("Engine.Engine.RenderDevice")))
            {
                Options.Length = arraycount(ShadowOptions);

                for (i = 0; i < arraycount(ShadowOptions); ++i)
                {
                    Options[i].Item = ShadowOptions[i];
                }
            }

            break;
    }
}

// Overrided to remove extra options for scope detail
function MyGetComboOptions(moComboBox Combo, out array<GUIListElem> Options)
{
    local int i;

    Options.Remove(0, Options.Length);

    if (Combo == none)
    {
        return;
    }

    switch (Combo)
    {
        case co_GlobalDetails:
            for (i = 0; i < arraycount(DetailOptions); ++i)
            {
                Options.Length = Options.Length + 1;
                Options[i].Item = DetailOptions[i];
            }
            break;

        case co_ScopeDetail:
            for (i = 0; i < arraycount(ScopeLevels); ++i)
            {
                Options.Length = Options.Length + 1;
                Options[i].Item = ScopeLevels[i];
            }
            break;

        case co_Decal:
            Options.Length = 6;
            Options[0].Item = DetailLevels[3];
            Options[1].Item = DetailLevels[4];
            Options[2].Item = DetailLevels[5];
            Options[3].Item = DetailLevels[6];
            Options[4].Item = DetailLevels[7];
            Options[5].Item = DetailLevels[8];
            break;
    }

    if (Options.Length == 0 && IsModernEngine())
    {
        GetModernComboOptions(Combo, Options);
    }

    if (Options.Length == 0)
    {
        GetComboOptions(Combo, Options);
    }

    // Multi-sampling and aniostropy options hard-coded the "None" option so that it was not localizable.
    // This replaces the hard-coded "None" with the localized "None" text.
    switch (Combo)
    {
        case co_MultiSamples:
        case co_Anisotropy:
            if (Options[0].Item == "None")
            {
                Options[0].Item = NoneText;
            }
            break;
        default:
            break;
    }
}

function InternalOnLoadINI(GUIComponent Sender, string s)
{
    local PlayerController PC;
    local string TempStr;
    local bool bPlayerShadows, bBlobShadows;
    local int i;

    PC = PlayerOwner();

    switch (Sender)
    {
        case co_GlobalDetails:
            iGlobalDetails = Class'ROPlayer'.default.GlobalDetailLevel;
            iGlobalDetailsD = iGlobalDetails;
            co_GlobalDetails.SilentSetIndex(iGlobalDetails);
            break;

        case co_ScopeDetail:
            switch (Class'DHWeapon'.default.ScopeDetail)
            {
                case RO_ModelScope:
                    iScopeDetail = 0;
                    break;

                case RO_TextureScope:
                    iScopeDetail = 1;
                    break;

                case RO_ModelScopeHigh:
                    iScopeDetail = 2;
                    break;

                default:
                    iScopeDetail = -1;
            }

            iScopeDetailD = iScopeDetail;

            if (iScopeDetail < 0)
            {
                co_ScopeDetail.SilentSetIndex(0);
            }
            else
            {
                co_ScopeDetail.SilentSetIndex(iScopeDetail);
            }
            break;

        case ch_UseVSync:
            bUseVSync = bool(PC.ConsoleCommand("get" @ co_RenderDevice.GetComponentValue() @ "UseVSync")); // Get the UseVSync value for the current render device
            ch_UseVSync.SetComponentValue(bUseVSync, true);
            break;

        case ch_MotionBlur:
            bMotionBlur = bool(PC.ConsoleCommand("get ROEngine.ROPlayer bUseBlurEffect"));
            bMotionBlurD = bMotionBlur;
            ch_MotionBlur.SetComponentValue(bMotionBlur, true);
            break;

        case ch_HDR:
            bHDR = bool(PC.ConsoleCommand("get ini:Engine.Engine.ViewportManager Bloom"));
            bHDRD = bHDR;
            ch_HDR.SetComponentValue(bHDR, true);
            break;

        case ch_Advanced:
            break;

        // Copied from UT2K4Tab_DetailSettings
        case co_Shadows:
            TempStr = GetNativeClassName("Engine.Engine.RenderDevice");

            // No render-to-texture on anything but Direct3D
            if (IsRenderToTextureDevice(TempStr))
            {
                bPlayerShadows = bool(PC.ConsoleCommand("get ROEngine.ROPawn bPlayerShadows"));
                bBlobShadows = bool(PC.ConsoleCommand("get ROEngine.ROPawn bBlobShadow"));

                if (bBlobShadows)
                {
                    iShadow = 1;
                }
                else if (bPlayerShadows)
                {
                    iShadow = 2;
                }
                else
                {
                    iShadow = 0;
                }
            }
            else
            {
                bBlobShadows = bool(PC.ConsoleCommand("get ROEngine.ROPawn bBlobShadow"));

                if (bBlobShadows)
                {
                    iShadow = 1;
                }
                else
                {
                    iShadow = 0;
                }
            }

            iShadowD = iShadow;
            co_Shadows.SilentSetIndex(iShadow);
            break;

        case sl_CorpseStayTime:
            CorpseStayNum = Class'DHPlayer'.default.CorpseStayTime;
            sl_CorpseStayTime.SetComponentValue(CorpseStayNum, true);
            break;

        case ch_DynamicFogRatio:
            bUseDynamicFogRatio = bool(PlayerOwner().ConsoleCommand("get DH_Engine.DHPlayer bDynamicFogRatio", false));
            ch_DynamicFogRatio.SetComponentValue(bUseDynamicFogRatio, true);
            break;

        case nu_MinDesiredFPS:
            NumMinDesiredFPS = int(PlayerOwner().ConsoleCommand("get DH_Engine.DHPlayer MinDesiredFPS", false));
            nu_MinDesiredFPS.SetComponentValue(NumMinDesiredFPS, true);
            break;

        case co_MultiSamples:
            if (!IsModernEngine())
            {
                super(UT2K4Tab_DetailSettings).InternalOnLoadINI(Sender, s);
                break;
            }

            iMultiSamples = GetMultiSampleIndex(GetRenderDeviceInt("MultisampleSamples"));
            iMultiSamplesD = iMultiSamples;
            co_MultiSamples.SilentSetIndex(iMultiSamples);
            break;

        case ch_PostAA:
            bPostAA = GetRenderDeviceBool("UsePostAA");
            ch_PostAA.SetComponentValue(bPostAA, true);
            break;

        case ch_AlphaToCoverage:
            bAlphaToCoverage = GetRenderDeviceBool("UseAlphaToCoverage");
            ch_AlphaToCoverage.SetComponentValue(bAlphaToCoverage, true);
            break;

        case ch_SunShadows:
            bSunShadows = GetRenderDeviceBool("UseSunShadows");
            ch_SunShadows.SetComponentValue(bSunShadows, true);
            break;

        case co_SunShadowQuality:
            iSunShadowQuality = GetSunShadowQualityIndex(GetRenderDeviceInt("SunShadowResolution"));
            co_SunShadowQuality.SilentSetIndex(iSunShadowQuality);
            break;

        case ch_AmbientOcclusion:
            bAmbientOcclusion = GetRenderDeviceBool("UseAmbientOcclusion");
            ch_AmbientOcclusion.SetComponentValue(bAmbientOcclusion, true);
            break;

        case ch_HDROutput:
            bHDROutput = GetRenderDeviceBool("UseHDR10");
            ch_HDROutput.SetComponentValue(bHDROutput, true);
            break;

        case co_MaxFrameRate:
            MaxFrameRate = Class'DHPlayer'.default.MaxFrameRate;

            // A cap set by hand in the ini gets its own option.
            if (co_MaxFrameRate.FindExtra(string(MaxFrameRate), true) == -1)
            {
                co_MaxFrameRate.AddItem(string(MaxFrameRate),, string(MaxFrameRate));
            }

            co_MaxFrameRate.SilentSetIndex(co_MaxFrameRate.FindExtra(string(MaxFrameRate), true));
            break;

        default:
            super(UT2K4Tab_DetailSettings).InternalOnLoadINI(Sender, s);
    }

    // Post-super checks
    switch (Sender)
    {
        case co_Decal:
            // Find the option matching the configured scale, falling back to the default option.
            for (i = 0; i < arraycount(DecalStayScales); ++i)
            {
                if (Class'LevelInfo'.default.DecalStayScale == DecalStayScales[i])
                {
                    break;
                }
            }

            if (i == arraycount(DecalStayScales))
            {
                i = DEFAULT_DECAL_INDEX;
            }

            // iDecal holds the decal stay scale rather than the option index, just like it does when changed and saved.
            iDecal = DecalStayScales[i];
            iDecalD = iDecal;
            co_Decal.SilentSetIndex(i);
            break;

        case co_RenderDevice:
            UpdateGlobalDetailsVisibility();

            // Disable control if card doesn't support hdr
            if (ROPlayer(PlayerOwner()) != none && !ROPlayer(PlayerOwner()).PostFX_IsBloomCapable())
            {
                ch_HDR.DisableMe();
            }

            break;
    }
}

// Resets the DH-specific display options, which the parent class does not know about.
function ResetClicked()
{
    local DHPlayer DHP;

    Class'DHPlayer'.static.ResetConfig("CorpseStayTime");
    Class'DHPlayer'.static.ResetConfig("bDynamicFogRatio");
    Class'DHPlayer'.static.ResetConfig("MinDesiredFPS");
    Class'DHPlayer'.static.ResetConfig("MaxFrameRate");
    Class'DHPlayer'.static.ApplyMaxFrameRate(PlayerOwner());

    // Resetting the config doesn't affect existing instances, so update the player's immediately.
    DHP = DHPlayer(PlayerOwner());

    if (DHP != none)
    {
        DHP.CorpseStayTime = Class'DHPlayer'.default.CorpseStayTime;
        DHP.bDynamicFogRatio = Class'DHPlayer'.default.bDynamicFogRatio;
        DHP.MinDesiredFPS = Class'DHPlayer'.default.MinDesiredFPS;
    }

    super.ResetClicked();
}

// Also resets the options that only the 64-bit engine's render devices have.
function ResetRenderDevice()
{
    local class<Object> RenderClass;
    local PlayerController PC;
    local int i;

    super.ResetRenderDevice();

    if (!IsModernEngine())
    {
        return;
    }

    RenderClass = class<Object>(DynamicLoadObject(sRenDevD, Class'Class', true));
    PC = PlayerOwner();

    if (RenderClass == none || PC == none)
    {
        return;
    }

    for (i = 0; i < arraycount(ModernRenderDeviceProperties); ++i)
    {
        RenderClass.static.ResetConfig(ModernRenderDeviceProperties[i]);

        // Resetting the config doesn't affect the running render device, so set it to the reset value too.
        PC.ConsoleCommand(
            "set ini:Engine.Engine.RenderDevice" @ ModernRenderDeviceProperties[i]
                @ PC.ConsoleCommand("get ini:Engine.Engine.RenderDevice" @ ModernRenderDeviceProperties[i])
            );
    }
}

function InternalOnChange(GUIComponent Sender)
{
    local bool bGoingUp;
    local int i;

    if (!bIsUpdatingGameDetails)
    {
        switch (Sender)
        {
            case co_GlobalDetails:
            case co_Resolution:
            case co_ColorDepth:
            case co_RenderDevice:
            case sl_Contrast:
            case sl_Gamma:
            case sl_Brightness:
            case ch_FullScreen:
            case ch_UseVSync:
            case ch_HDROutput:
            case co_MaxFrameRate:
            case ch_DynamicFogRatio:
            case nu_MinDesiredFPS:
            case sl_CorpseStayTime:
                break;
            default:
                co_GlobalDetails.SilentSetIndex(MAX_DETAIL_OPTIONS - 1);
                iGlobalDetails = MAX_DETAIL_OPTIONS - 1;
        }
    }

    super(UT2K4Tab_DetailSettings).InternalOnChange(Sender);

    if (bIgnoreChange)
    {
        return;
    }

    switch (Sender)
    {
        // These changes are saved together on SaveSettings
        case co_GlobalDetails:
            i = co_GlobalDetails.GetIndex();
            bGoingUp = i > iGlobalDetails && i != iGlobalDetailsD && (i != MAX_DETAIL_OPTIONS - 1);
            iGlobalDetails = i;
            UpdateGlobalDetails();
            break;

        case co_ScopeDetail:
            i = co_ScopeDetail.GetIndex();
            bGoingUp = i > iScopeDetail && i != iScopeDetailD;
            iScopeDetail = i;
            break;

        case ch_UseVSync:
            bUseVSync = ch_UseVSync.IsChecked();
            PlayerOwner().ConsoleCommand("set" @ co_RenderDevice.GetComponentValue() @ "UseVSync" @ bUseVSync);
            bGoingUp = bUseVSync;
            break;

        case ch_MotionBlur:
            bMotionBlur = ch_MotionBlur.IsChecked();
            bGoingUp = bMotionBlur && bMotionBlur != bMotionBlurD;
            break;

        case co_RenderDevice:
            UpdateGlobalDetailsVisibility();
            break;

        case ch_PostAA:
            bPostAA = ch_PostAA.IsChecked();
            bGoingUp = bPostAA;
            break;

        case ch_AlphaToCoverage:
            bAlphaToCoverage = ch_AlphaToCoverage.IsChecked();
            bGoingUp = bAlphaToCoverage;
            break;

        case ch_SunShadows:
            bSunShadows = ch_SunShadows.IsChecked();
            bGoingUp = bSunShadows;
            break;

        case co_SunShadowQuality:
            i = co_SunShadowQuality.GetIndex();
            bGoingUp = i > iSunShadowQuality;
            iSunShadowQuality = i;
            break;

        case ch_AmbientOcclusion:
            bAmbientOcclusion = ch_AmbientOcclusion.IsChecked();
            bGoingUp = bAmbientOcclusion;
            break;

        case ch_HDROutput:
            bHDROutput = ch_HDROutput.IsChecked();
            break;

        case co_MaxFrameRate:
            MaxFrameRate = int(co_MaxFrameRate.GetExtra());
            break;

        case ch_HDR:
            bHDR = ch_HDR.IsChecked();
            bGoingUp = bHDR && bHDR != bHDRD;
            break;

        case co_Decal:
            i = co_Decal.GetIndex();

            if (i >= 0 && i < arraycount(DecalStayScales))
            {
                iDecal = DecalStayScales[i];
            }

            break;

        case sl_CorpseStayTime:
            CorpseStayNum = int(sl_CorpseStayTime.GetComponentValue());
            PlayerOwner().ConsoleCommand("set DH_Engine.DHPlayer CorpseStayTime" @ CorpseStayNum);
            break;

        case ch_DynamicFogRatio:
            bUseDynamicFogRatio = bool(ch_DynamicFogRatio.GetComponentValue());
            PlayerOwner().ConsoleCommand("set DH_Engine.DHPlayer bDynamicFogRatio" @ bUseDynamicFogRatio);

            // If we are turning the DynamicFogRatio off, then update the current LODDistance to the setting of the fog distance slider
            // From UScript, we cannot get the current LODDistance setting, we can get the INI setting, but not the current used value
            // So instead, the optimal approach is to just have the current LODDistance value match the fog slider when this setting is turned off
            if (PlayerOwner().Level != none && !bUseDynamicFogRatio)
            {
                PlayerOwner().Level.UpdateDistanceFogLOD(fDistance);
            }
            break;

        case nu_MinDesiredFPS:
            NumMinDesiredFPS = int(nu_MinDesiredFPS.GetComponentValue());
            PlayerOwner().ConsoleCommand("set DH_Engine.DHPlayer MinDesiredFPS" @ NumMinDesiredFPS);
            break;
    }

    if (bGoingUp)
    {
        ShowPerformanceWarning();
    }
}

function UpdateGlobalDetails()
{
    local PlayerController PC;

    PC = PlayerOwner();

    UpdateGlobalDetailsVisibility();

    if (iGlobalDetails == MAX_DETAIL_OPTIONS - 1)
    {
        return; // do not change settings if we picked custom
    }

    bShowPerfWarning = false;
    bIsUpdatingGameDetails = true;

    switch (iGlobalDetails)
    {
        case 0: // Lowest
            co_Texture.SetIndex(0); // Range = 0 - 8
            co_Char.SetIndex(0); // Range = 0 - 8
            co_World.SetIndex(0); // Range = 0 - 2
            co_ScopeDetail.SetIndex(1); // Range = 0 - 2 , 1 being lowest
            co_Physics.SetIndex(0); // Range = 0 - 2
            co_Decal.SetIndex(0); // Range = 0 - 5
            co_Shadows.SetIndex(0); // Range = 0 - 2 (0 - 1 sometimes -- check that!)
            co_MeshLOD.SetIndex(0); // Range = 0 - 3
            co_MultiSamples.SetIndex(0);
            co_Anisotropy.SetIndex(0);
            ch_ForceFSAAScreenshotSupport.SetComponentValue(false, false);
            ch_Decals.SetComponentValue(false, false);
            ch_DynLight.SetComponentValue(false, false);
            ch_Coronas.SetComponentValue(false, false);
            ch_Textures.SetComponentValue(false, false);
            ch_Projectors.SetComponentValue(false, false);
            ch_DecoLayers.SetComponentValue(false, false);
            ch_Trilinear.SetComponentValue(false, false);
            ch_Weather.SetComponentValue(false, false);
            ch_DecoLayers.SetComponentValue(false, false);
            ch_MotionBlur.SetComponentValue(true, false);
            sl_DistanceLOD.SetComponentValue(0.25, false); // Range = 0.0 - 1.0
            fDistance = 0.25;
            ch_HDR.SetComponentValue(false, false);
            break;

        case 1: // Low
            co_Texture.SetIndex(3); // Range = 0 - 8
            co_Char.SetIndex(3); // Range = 0 - 8
            co_World.SetIndex(0); // Range = 0 - 2
            co_ScopeDetail.SetIndex(1); // Range = 0 - 2 , 1 being lowest
            co_Physics.SetIndex(0); // Range = 0 - 2
            co_Decal.SetIndex(1); // Range = 0 - 5
            co_Shadows.SetIndex(1); // Range = 0 - 2 (0 - 1 sometimes -- check that!)
            co_MeshLOD.SetIndex(1); // Range = 0 - 3
            co_MultiSamples.SetIndex(0);

            if (AnisotropyModes.Length > 1)
            {
                co_Anisotropy.SetIndex(1);
            }
            else
            {
                co_Anisotropy.SetIndex(0);
            }

            ch_ForceFSAAScreenshotSupport.SetComponentValue(false, false);
            ch_Decals.SetComponentValue(true, false);
            ch_DynLight.SetComponentValue(false, false);
            ch_Coronas.SetComponentValue(true, false);
            ch_Textures.SetComponentValue(false, false);
            ch_Projectors.SetComponentValue(true, false);
            ch_DecoLayers.SetComponentValue(true, false);
            ch_Trilinear.SetComponentValue(false, false);
            ch_Weather.SetComponentValue(true, false);
            ch_MotionBlur.SetComponentValue(true, false);
            sl_DistanceLOD.SetComponentValue(0.50, false); // Range = 0.0 - 1.0
            fDistance = 0.5;
            ch_HDR.SetComponentValue(false, false);
            break;

        case 2: // Medium
            co_Texture.SetIndex(5); // Range = 0 - 8
            co_Char.SetIndex(5); // Range = 0 - 8
            co_World.SetIndex(1); // Range = 0 - 2
            co_ScopeDetail.SetIndex(1); // Range = 0 - 2 , 1 being lowest
            co_Physics.SetIndex(1); // Range = 0 - 2
            co_Decal.SetIndex(2); // Range = 0 - 5
            co_Shadows.SetIndex(1); // Range = 0 - 2 (0 - 1 sometimes -- check that!)
            co_MeshLOD.SetIndex(2); // Range = 0 - 3
            co_MultiSamples.SetIndex(0);

            if (AnisotropyModes.Length > 2)
            {
                co_Anisotropy.SetIndex(2);
            }
            else if (AnisotropyModes.Length > 1)
            {
                co_Anisotropy.SetIndex(1);
            }
            else
            {
                co_Anisotropy.SetIndex(0);
            }

            ch_ForceFSAAScreenshotSupport.SetComponentValue(false, false);
            ch_Decals.SetComponentValue(true, false);
            ch_DynLight.SetComponentValue(true, false);
            ch_Coronas.SetComponentValue(true, false);
            ch_Textures.SetComponentValue(true, false);
            ch_Projectors.SetComponentValue(true, false);
            ch_DecoLayers.SetComponentValue(true, false);
            ch_Trilinear.SetComponentValue(false, false);
            ch_Weather.SetComponentValue(true, false);
            ch_MotionBlur.SetComponentValue(true, false);
            sl_DistanceLOD.SetComponentValue(0.75, false); // Range = 0.0 - 1.0
            fDistance = 0.75;
            ch_HDR.SetComponentValue(false, false);
            break;

        case 3: // High
            co_Texture.SetIndex(6); // Range = 0 - 8
            co_Char.SetIndex(6); // Range = 0 - 8
            co_World.SetIndex(2); // Range = 0 - 2
            co_ScopeDetail.SetIndex(0); // Range = 0 - 2 , 1 being lowest
            co_Physics.SetIndex(1); // Range = 0 - 2
            co_Decal.SetIndex(3); // Range = 0 - 5
            co_Shadows.SetIndex(1); // Range = 0 - 2 (0 - 1 sometimes -- check that!)
            co_MeshLOD.SetIndex(2); // Range = 0 - 3
            co_MultiSamples.SetIndex(0);

            if (MultiSampleModes.Length > 1)
            {
                co_MultiSamples.SetIndex(1);
            }
            else
            {
                co_MultiSamples.SetIndex(0);
            }

            if (AnisotropyModes.Length > 3)
            {
                co_Anisotropy.SetIndex(3);
            }
            else if (AnisotropyModes.Length > 2)
            {
                co_Anisotropy.SetIndex(2);
            }
            else if (AnisotropyModes.Length > 1)
            {
                co_Anisotropy.SetIndex(1);
            }
            else
            {
                co_Anisotropy.SetIndex(0);
            }

            ch_ForceFSAAScreenshotSupport.SetComponentValue(false, false);
            ch_Decals.SetComponentValue(true, false);
            ch_DynLight.SetComponentValue(true, false);
            ch_Coronas.SetComponentValue(true, false);
            ch_Textures.SetComponentValue(true, false);
            ch_Projectors.SetComponentValue(true, false);
            ch_DecoLayers.SetComponentValue(true, false);
            ch_Trilinear.SetComponentValue(false, false);
            ch_Weather.SetComponentValue(true, false);
            ch_MotionBlur.SetComponentValue(true, false);
            sl_DistanceLOD.SetComponentValue(1.0, false); // Range = 0.0 - 1.0
            fDistance = 1.0;
            ch_HDR.SetComponentValue(true, false);
            break;

        case 4: // Higher
            co_Texture.SetIndex(7); // Range = 0 - 8
            co_Char.SetIndex(7); // Range = 0 - 8
            co_World.SetIndex(2); // Range = 0 - 2
            co_ScopeDetail.SetIndex(2); // Range = 0 - 2 , 1 being lowest
            co_Physics.SetIndex(1); // Range = 0 - 2
            co_Decal.SetIndex(4); // Range = 0 - 5
            co_Shadows.SetIndex(min(co_Shadows.ItemCount() - 1, 3)); // Range = 0 - 2 (0 - 1 sometimes -- check that!)
            co_MeshLOD.SetIndex(2); // Range = 0 - 3

            if (MultiSampleModes.Length > 2)
            {
                co_MultiSamples.SetIndex(2);
            }
            else if (MultiSampleModes.Length > 1)
            {
                co_MultiSamples.SetIndex(1);
            }
            else
            {
                co_MultiSamples.SetIndex(0);
            }

            if (AnisotropyModes.Length > 3)
            {
                co_Anisotropy.SetIndex(3);
            }
            else if (AnisotropyModes.Length > 2)
            {
                co_Anisotropy.SetIndex(2);
            }
            else if (AnisotropyModes.Length > 1)
            {
                co_Anisotropy.SetIndex(1);
            }
            else
            {
                co_Anisotropy.SetIndex(0);
            }

            ch_ForceFSAAScreenshotSupport.SetComponentValue(true, false);
            ch_Decals.SetComponentValue(true, false);
            ch_DynLight.SetComponentValue(true, false);
            ch_Coronas.SetComponentValue(true, false);
            ch_Textures.SetComponentValue(true, false);
            ch_Projectors.SetComponentValue(true, false);
            ch_DecoLayers.SetComponentValue(true, false);
            ch_Trilinear.SetComponentValue(false, false);
            ch_Weather.SetComponentValue(true, false);
            ch_MotionBlur.SetComponentValue(true, false);
            sl_DistanceLOD.SetComponentValue(1.0, false); // Range = 0.0 - 1.0
            fDistance = 1.0;
            ch_HDR.SetComponentValue(true, false);
            break;

        case 5: // Highest
            co_Texture.SetIndex(8); // Range = 0 - 8
            co_Char.SetIndex(8); // Range = 0 - 8
            co_World.SetIndex(2); // Range = 0 - 2
            co_ScopeDetail.SetIndex(2); // Range = 0 - 2 , 1 being lowest
            co_Physics.SetIndex(2); // Range = 0 - 2
            co_Decal.SetIndex(5); // Range = 0 - 5
            co_Shadows.SetIndex(min(co_Shadows.ItemCount() - 1, 3)); // Range = 0 - 2 (0 - 1 sometimes -- check that!)
            co_MeshLOD.SetIndex(3); // Range = 0 - 3

            if ((bool(PC.ConsoleCommand("ISNVIDIAGPU")) && !bool(PC.ConsoleCommand("SUPPORTEDMULTISAMPLE 4"))
                    || !bool(PC.ConsoleCommand("ISNVIDIAGPU")))
                && (MultiSampleModes.Length > 3))
            {
                co_MultiSamples.SetIndex(3);
            }
            else if (MultiSampleModes.Length > 2)
            {
                co_MultiSamples.SetIndex(2);
            }
            else if (MultiSampleModes.Length > 1)
            {
                co_MultiSamples.SetIndex(1);
            }
            else
            {
                co_MultiSamples.SetIndex(0);
            }

            co_Anisotropy.SetIndex(AnisotropyModes.Length - 1);
            ch_ForceFSAAScreenshotSupport.SetComponentValue(true, false);
            ch_Decals.SetComponentValue(true, false);
            ch_DynLight.SetComponentValue(true, false);
            ch_Coronas.SetComponentValue(true, false);
            ch_Textures.SetComponentValue(true, false);
            ch_Projectors.SetComponentValue(true, false);
            ch_DecoLayers.SetComponentValue(true, false);
            ch_Trilinear.SetComponentValue(true, false);
            ch_Weather.SetComponentValue(true, false);
            ch_MotionBlur.SetComponentValue(true, false);
            sl_DistanceLOD.SetComponentValue(1.0, false); // Range = 0.0 - 1.0
            fDistance = 1.0;
            ch_HDR.SetComponentValue(true, false);
            break;
    }

    if (IsModernEngine())
    {
        UpdateModernGlobalDetails();
    }

    bIsUpdatingGameDetails = false;
    bShowPerfWarning = true;
}

// Sets the options that only the 64-bit engine's render devices have for the global detail level. HDR output is
// left alone, since it depends on the display rather than the detail level.
function UpdateModernGlobalDetails()
{
    ch_PostAA.SetComponentValue(iGlobalDetails >= 2, false); // Medium and up
    ch_AlphaToCoverage.SetComponentValue(iGlobalDetails >= 2, false); // Medium and up
    ch_SunShadows.SetComponentValue(iGlobalDetails >= 3, false); // High and up
    co_SunShadowQuality.SetIndex(Clamp(iGlobalDetails - 2, 0, arraycount(SunShadowResolutions) - 1));
    ch_AmbientOcclusion.SetComponentValue(iGlobalDetails >= 4, false); // Higher and up
}

// Modified to simply always show the advanced options.
function UpdateGlobalDetailsVisibility()
{
    local string RenderDevice;
    local bool bD3D9, bModernD3D;

    sb_Section2.EnableMe();
    DisableHDRControlIfNeeded();

    RenderDevice = co_RenderDevice.GetExtra();

    if (!IsModernEngine())
    {
        if (RenderDevice != RenderMode[0])
        {
            co_MultiSamples.DisableMe();
            ch_ForceFSAAScreenshotSupport.DisableMe();
        }

        return;
    }

    // Enable only the options that the selected render device has.
    bD3D9 = RenderDevice == D3D9RenderDeviceClass;
    bModernD3D = RenderDevice == D3D11RenderDeviceClass || RenderDevice == D3D12RenderDeviceClass;

    SetComponentEnabled(
        co_MultiSamples,
        bD3D9 || RenderDevice == D3D11RenderDeviceClass || RenderDevice == OpenGLRenderDeviceClass
        );
    SetComponentEnabled(ch_ForceFSAAScreenshotSupport, false);
    SetComponentEnabled(ch_PostAA, bD3D9 || bModernD3D);
    SetComponentEnabled(ch_AlphaToCoverage, bD3D9 || bModernD3D);
    SetComponentEnabled(ch_AmbientOcclusion, bD3D9 || bModernD3D);
    SetComponentEnabled(ch_SunShadows, bModernD3D);
    SetComponentEnabled(co_SunShadowQuality, bModernD3D);
    SetComponentEnabled(ch_HDROutput, bModernD3D);
}

// Bloom is drawn by Direct3D 9 and, on the 64-bit engine, Direct3D 11.
function DisableHDRControlIfNeeded()
{
    local string RenderDevice;

    if (!IsModernEngine())
    {
        super.DisableHDRControlIfNeeded();
        return;
    }

    RenderDevice = co_RenderDevice.GetExtra();
    SetComponentEnabled(ch_HDR, RenderDevice == D3D9RenderDeviceClass || RenderDevice == D3D11RenderDeviceClass);
}

function SaveModernSettings()
{
    if (iMultiSamples >= 0 && iMultiSamples < MultiSampleModes.Length)
    {
        SaveRenderDeviceInt("MultisampleSamples", MultiSampleModes[iMultiSamples]);
    }

    if (iSunShadowQuality >= 0 && iSunShadowQuality < arraycount(SunShadowResolutions))
    {
        SaveRenderDeviceInt("SunShadowResolution", SunShadowResolutions[iSunShadowQuality]);
    }

    SaveRenderDeviceBool("UsePostAA", bPostAA);
    SaveRenderDeviceBool("UseAlphaToCoverage", bAlphaToCoverage);
    SaveRenderDeviceBool("UseSunShadows", bSunShadows);
    SaveRenderDeviceBool("UseAmbientOcclusion", bAmbientOcclusion);
    SaveRenderDeviceBool("UseHDR10", bHDROutput);

    if (MaxFrameRate != Class'DHPlayer'.default.MaxFrameRate)
    {
        Class'DHPlayer'.default.MaxFrameRate = MaxFrameRate;
        Class'DHPlayer'.static.StaticSaveConfig();

        if (DHPlayer(PlayerOwner()) != none)
        {
            DHPlayer(PlayerOwner()).MaxFrameRate = MaxFrameRate;
        }

        Class'DHPlayer'.static.ApplyMaxFrameRate(PlayerOwner());
    }
}

function SaveSettings()
{
    local PlayerController PC;
    local bool bSavePlayerConfig;

    super(UT2K4Tab_DetailSettings).SaveSettings();

    PC = PlayerOwner();

    if (bMotionBlur != bMotionBlurD)
    {
        Class'ROPlayer'.default.bUseBlurEffect = bMotionBlur;
        bSavePlayerConfig = true;

        if (ROPlayer(PC) != none)
        {
            ROPlayer(PC).bUseBlurEffect = bMotionBlur;
        }

        bMotionBlurD = bMotionBlur;
    }

    if (bHDR != bHDRD)
    {
        PC.ConsoleCommand("set ini:Engine.Engine.ViewportManager Bloom" @ bHDR);

        if (ROPlayer(PC) != none)
        {
            ROPlayer(PC).PostFX_SetActive(0, bHDR);
        }

        bHDRD = bHDR;
    }

    if (iGlobalDetails != iGlobalDetailsD)
    {
        Class'ROPlayer'.default.GlobalDetailLevel = iGlobalDetails;
        bSavePlayerConfig = true;
        iGlobalDetailsD = iGlobalDetails;
    }

    if (iScopeDetail != iScopeDetailD)
    {
        Class'DHWeapon'.default.ScopeDetail = ScopeDetailSettings(iScopeDetail);
        Class'DHWeapon'.static.StaticSaveConfig();

        if (PC.Pawn != none && PC.Pawn.Weapon != none && DHWeapon(PC.Pawn.Weapon) != none)
        {
            DHWeapon(PC.Pawn.Weapon).ScopeDetail = Class'DHWeapon'.default.ScopeDetail;
            DHWeapon(PC.Pawn.Weapon).AdjustIngameScope();
        }

        iScopeDetailD = iScopeDetail;
    }

    if (iShadow != iShadowD)
    {
        if (PC.Pawn != none && ROPawn(PC.Pawn) != none)
        {
            ROPawn(PC.Pawn).bBlobShadow = iShadow == 1;
            ROPawn(PC.Pawn).bPlayerShadows = iShadow > 0;
        }

        Class'ROPawn'.default.bBlobShadow = iShadow == 1;
        Class'ROPawn'.default.bPlayerShadows = iShadow > 0;
        iShadowD = iShadow;

        if (PC.Pawn != none && ROPawn(PC.Pawn) != none)
        {
            ROPawn(PC.Pawn).SaveConfig();
        }
        else
        {
            Class'ROPawn'.static.StaticSaveConfig();
        }

        UpdateShadows(iShadow == 1, iShadow > 0);
    }

    if (Class'Vehicle'.default.bVehicleShadows != iShadow > 0)
    {
        Class'Vehicle'.default.bVehicleShadows = iShadow > 0;
        Class'Vehicle'.static.StaticSaveConfig();
        UpdateVehicleShadows(iShadow > 0);
    }

    if (int(PC.ConsoleCommand("get ini:DH_Engine.DHPlayer CorpseStayTime")) != CorpseStayNum)
    {
        PC.ConsoleCommand("set ini:DH_Engine.DHPlayer CorpseStayTime" @ CorpseStayNum);
        bSavePlayerConfig = true;
    }

    if (bool(PC.ConsoleCommand("get DH_Engine.DHPlayer bDynamicFogRatio")) != bUseDynamicFogRatio)
    {
        PC.ConsoleCommand("set ini:DH_Engine.DHPlayer bDynamicFogRatio" @ bUseDynamicFogRatio);
        PC.ConsoleCommand("set DH_Engine.DHPlayer bDynamicFogRatio" @ bUseDynamicFogRatio);

        if (DHPlayer(PC) != none)
        {
            DHPlayer(PC).bDynamicFogRatio = bUseDynamicFogRatio;
            DHPlayer(PC).SaveConfig();
        }
    }

    if (int(PC.ConsoleCommand("get DH_Engine.DHPlayer MinDesiredFPS")) != NumMinDesiredFPS)
    {
        PC.ConsoleCommand("set ini:DH_Engine.DHPlayer MinDesiredFPS" @ NumMinDesiredFPS);
        PC.ConsoleCommand("set DH_Engine.DHPlayer MinDesiredFPS" @ NumMinDesiredFPS);

        if (DHPlayer(PC) != none)
        {
            DHPlayer(PC).MinDesiredFPS = NumMinDesiredFPS;
            DHPlayer(PC).SaveConfig();
        }
    }

    if (bool(PC.ConsoleCommand("get" @ co_RenderDevice.GetComponentValue() @ "UseVSync")) != bUseVSync)
    {
        PlayerOwner().ConsoleCommand("set" @ co_RenderDevice.GetComponentValue() @ "UseVSync" @ bUseVSync);
        bSavePlayerConfig = true;
    }

    if (IsModernEngine())
    {
        SaveModernSettings();
    }

    if (bSavePlayerConfig)
    {
        Class'ROPlayer'.static.StaticSaveConfig();
    }
}

function bool RenderDeviceClick(byte Btn)
{
    switch (Btn)
    {
        case QBTN_Yes:
            SaveSettings();
            Console(Controller.Master.Console).DelayedConsoleCommand("relaunch -mod=DarkestHour");
            break;

        case QBTN_Cancel:
            sRenDev = sRenDevD;
            co_RenderDevice.Find(sRenDev);
            co_RenderDevice.SetComponentValue(sRenDev, true);
            UpdateGlobalDetailsVisibility();
            break;
    }

    return true;
}

defaultproperties
{
    PerformanceWarningMenu="DH_Interface.DHPerformanceWarning"

    DecalStayScales(0)=0.0
    DecalStayScales(1)=1.0
    DecalStayScales(2)=2.0
    DecalStayScales(3)=4.0
    DecalStayScales(4)=8.0
    DecalStayScales(5)=16.0
    DisplayPromptMenu="DH_Interface.DHVideoChangePrompt"

    RelaunchQuestion="The graphics mode has been successfully changed.  However, it will not take effect until the next time the game is started.  Would you like to restart the game right now?"
    NoneText="None"

    RenderModeText(0)="Direct3D 9.0 (Recommended)"
    RenderModeText(1)="Direct3D 8.0 (Rendering Issues)"
    RenderModeText(2)="OpenGL (Unstable)"
    RenderMode(0)="D3D9Drv.D3D9RenderDevice"
    RenderMode(1)="D3DDrv.D3DRenderDevice"
    RenderMode(2)="OpenGLDrv.OpenGLRenderDevice"

    D3D9RenderDeviceClass="D3D9Drv.D3D9RenderDevice"
    D3D11RenderDeviceClass="D3D11Drv.D3D11RenderDevice"
    D3D12RenderDeviceClass="D3D12Drv.D3D12RenderDevice"
    OpenGLRenderDeviceClass="OpenGLDrv.OpenGLRenderDevice"

    D3D11RenderDeviceText="Direct3D 11 (Recommended)"
    D3D9RenderDeviceText="Direct3D 9"
    D3D12RenderDeviceText="Direct3D 12"
    OpenGLRenderDeviceText="OpenGL"

    MultiSampleSamples(0)=0
    MultiSampleSamples(1)=2
    MultiSampleSamples(2)=4
    MultiSampleSamples(3)=8

    UnlimitedFrameRateText="Unlimited"
    MaxFrameRates(0)=0
    MaxFrameRates(1)=60
    MaxFrameRates(2)=90
    MaxFrameRates(3)=120
    MaxFrameRates(4)=144
    MaxFrameRates(5)=165
    MaxFrameRates(6)=240
    MaxFrameRates(7)=360

    AnisotropyLevels(0)=1
    AnisotropyLevels(1)=2
    AnisotropyLevels(2)=4
    AnisotropyLevels(3)=8
    AnisotropyLevels(4)=16

    SunShadowQualityTexts(0)="Low"
    SunShadowQualityTexts(1)="Medium"
    SunShadowQualityTexts(2)="High"
    SunShadowResolutions(0)=1024
    SunShadowResolutions(1)=2048
    SunShadowResolutions(2)=4096

    ModernRenderDeviceProperties(0)="MultisampleSamples"
    ModernRenderDeviceProperties(1)="UsePostAA"
    ModernRenderDeviceProperties(2)="UseAlphaToCoverage"
    ModernRenderDeviceProperties(3)="UseSunShadows"
    ModernRenderDeviceProperties(4)="SunShadowResolution"
    ModernRenderDeviceProperties(5)="UseAmbientOcclusion"
    ModernRenderDeviceProperties(6)="UseHDR10"

    DisplayModes(0)=(Width=1024,Height=768)
    DisplayModes(1)=(Width=1280,Height=800)
    DisplayModes(2)=(Width=1280,Height=1024)
    DisplayModes(3)=(Width=1280,Height=720)
    DisplayModes(4)=(Width=1360,Height=768)
    DisplayModes(5)=(Width=1366,Height=768)
    DisplayModes(6)=(Width=1440,Height=900)
    DisplayModes(7)=(Width=1536,Height=864)
    DisplayModes(8)=(Width=1600,Height=900)
    DisplayModes(9)=(Width=1680,Height=1050)
    DisplayModes(10)=(Width=1920,Height=1200)
    DisplayModes(11)=(Width=1920,Height=1080)
    DisplayModes(12)=(Width=2560,Height=1080)
    DisplayModes(13)=(Width=2560,Height=1440)
    DisplayModes(14)=(Width=3440,Height=1440)
    DisplayModes(15)=(Width=3840,Height=2160)

    // Background for left side "Basic Rendering"
    Begin Object Class=DHGUISectionBackground Name=sbSection1
        Caption="Basic Rendering"
        WinTop=0.004
        WinLeft=0.022
        WinWidth=0.485
        WinHeight=0.969928
        RenderWeight=0.01
        OnPreDraw=sbSection1.InternalPreDraw
    End Object
    sb_Section1=DHGUISectionBackground'DH_Interface.sbSection1'

    // Background for right side "Game Details"
    Begin Object Class=DHGUISectionBackground Name=sbSection2
        Caption="Game Details"
        WinTop=0.004
        WinLeft=0.53
        WinWidth=0.452751
        WinHeight=0.969928
        RenderWeight=0.01
        OnPreDraw=sbSection2.InternalPreDraw
    End Object
    sb_Section2=DHGUISectionBackground'DH_Interface.sbSection2'


// ======================================================
// [Basic Rendering] "LEFT SIDE"
// ======================================================
    Begin Object Class=DHmoComboBox Name=RenderDeviceCombo
        ComponentJustification=TXTA_Left
        CaptionWidth=0.55
        Caption="Render Device"
        OnCreateComponent=RenderDeviceCombo.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=0
        bBoundToParent=true
        bScaleToParent=true
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_RenderDevice=DHmoComboBox'DH_Interface.RenderDeviceCombo'

    Begin Object Class=DHmoComboBox Name=VideoResolution
        bReadOnly=true
        CaptionWidth=0.55
        Caption="Resolution"
        OnCreateComponent=VideoResolution.InternalOnCreateComponent
        IniOption="@INTERNAL"
        IniDefault="1600x900"
        TabOrder=1
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Resolution=DHmoComboBox'DH_Interface.VideoResolution'

    Begin Object Class=DHmoComboBox Name=VideoColorDepth
        CaptionWidth=0.55
        Caption="Color Depth"
        OnCreateComponent=VideoColorDepth.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=2
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_ColorDepth=DHmoComboBox'DH_Interface.VideoColorDepth'

    Begin Object Class=DHmoComboBox Name=GlobalDetails
        ComponentJustification=TXTA_Left
        CaptionWidth=0.55
        Caption="Game details"
        OnCreateComponent=GlobalDetails.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="Highest"
        TabOrder=3
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_GlobalDetails=DHmoComboBox'DH_Interface.GlobalDetails'

    Begin Object Class=DHmoCheckBox Name=VideoFullScreen
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Full Screen"
        OnCreateComponent=VideoFullScreen.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=4
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_FullScreen=DHmoCheckBox'DH_Interface.VideoFullScreen'

    Begin Object Class=moSlider Name=BrightnessSlider
        MaxValue=1.0
        SliderCaptionStyleName="DHSmallText"
        CaptionWidth=0.55
        Caption="Brightness"
        LabelStyleName="DHSmallText"
        OnCreateComponent=BrightnessSlider.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="0.8"
        TabOrder=5
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    sl_Brightness=moSlider'DH_Interface.BrightnessSlider'

    Begin Object Class=moSlider Name=GammaSlider
        MaxValue=2.5
        MinValue=0.5
        SliderCaptionStyleName="DHSmallText"
        CaptionWidth=0.55
        Caption="Gamma"
        LabelStyleName="DHSmallText"
        OnCreateComponent=GammaSlider.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="0.8"
        TabOrder=6
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    sl_Gamma=moSlider'DH_Interface.GammaSlider'

    Begin Object Class=moSlider Name=ContrastSlider
        MaxValue=1.0
        SliderCaptionStyleName="DHSmallText"
        CaptionWidth=0.55
        Caption="Contrast"
        LabelStyleName="DHSmallText"
        OnCreateComponent=ContrastSlider.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="0.8"
        TabOrder=7
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    sl_Contrast=moSlider'DH_Interface.ContrastSlider'

    Begin Object Class=DHmoCheckBox Name=UseVSyncCheckBox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="VSync (Not Recommended)"
        Hint="VSync is used to reduce screen tearing at the high cost of input lag (GPU settings can override many graphic settings such as this)"
        OnCreateComponent=UseVSyncCheckBox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=8
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_UseVSync=UseVSyncCheckBox

    Begin Object Class=DHmoComboBox Name=MaxFrameRateCombo
        ComponentJustification=TXTA_Left
        CaptionWidth=0.55
        Caption="Max FPS"
        Hint="Caps the frame rate, which keeps your graphics card cooler and quieter."
        OnCreateComponent=MaxFrameRateCombo.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=9
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_MaxFrameRate=DHmoComboBox'DH_Interface.MaxFrameRateCombo'


// ======================================================
// [Advanced Rendering] "LEFT SIDE" (64-bit only)
// ======================================================
    Begin Object Class=DHGUISectionBackground Name=sbSection4
        Caption="Advanced Rendering"
        WinTop=0.576
        WinLeft=0.022
        WinWidth=0.485
        WinHeight=0.397928
        RenderWeight=0.01
        OnPreDraw=sbSection4.InternalPreDraw
    End Object
    sb_Section4=DHGUISectionBackground'DH_Interface.sbSection4'

    Begin Object Class=DHmoCheckBox Name=PostAACheckBox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="FXAA"
        Hint="Smooths jagged edges after the scene is drawn. Cheap, but slightly softens the image."
        OnCreateComponent=PostAACheckBox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=10
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_PostAA=PostAACheckBox

    Begin Object Class=DHmoCheckBox Name=AlphaToCoverageCheckBox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Foliage Antialiasing"
        Hint="Smooths the edges of foliage, fences and other see-through textures when antialiasing is on."
        OnCreateComponent=AlphaToCoverageCheckBox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=11
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_AlphaToCoverage=AlphaToCoverageCheckBox

    Begin Object Class=DHmoCheckBox Name=SunShadowsCheckBox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Sun Shadows"
        Hint="Casts shadows from the sun onto the world (Direct3D 11 and 12 only)."
        OnCreateComponent=SunShadowsCheckBox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=12
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_SunShadows=SunShadowsCheckBox

    Begin Object Class=DHmoComboBox Name=SunShadowQualityCombo
        ComponentJustification=TXTA_Left
        CaptionWidth=0.55
        Caption="Sun Shadow Quality"
        OnCreateComponent=SunShadowQualityCombo.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=13
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_SunShadowQuality=DHmoComboBox'DH_Interface.SunShadowQualityCombo'

    Begin Object Class=DHmoCheckBox Name=AmbientOcclusionCheckBox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Ambient Occlusion"
        Hint="Darkens corners and creases where light has a hard time reaching."
        OnCreateComponent=AmbientOcclusionCheckBox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=14
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_AmbientOcclusion=AmbientOcclusionCheckBox

    Begin Object Class=DHmoCheckBox Name=HDROutputCheckBox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="HDR Output"
        Hint="Sends a high dynamic range picture to displays that have HDR turned on in Windows (Direct3D 11 and 12 only)."
        OnCreateComponent=HDROutputCheckBox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=15
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_HDROutput=HDROutputCheckBox


// ======================================================
// [Game Details] "RIGHT SIDE" (starts at tab order 20)
// ======================================================
    Begin Object Class=DHmoComboBox Name=DetailTextureDetail
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Texture Detail"
        OnCreateComponent=DetailTextureDetail.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="High"
        TabOrder=20
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Texture=DHmoComboBox'DH_Interface.DetailTextureDetail'

    Begin Object Class=DHmoComboBox Name=DetailCharacterDetail
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Character Detail"
        OnCreateComponent=DetailCharacterDetail.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="High"
        TabOrder=21
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Char=DHmoComboBox'DH_Interface.DetailCharacterDetail'

    Begin Object Class=DHmoComboBox Name=DetailWorldDetail
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="World Detail"
        OnCreateComponent=DetailWorldDetail.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="High"
        TabOrder=22
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_World=DHmoComboBox'DH_Interface.DetailWorldDetail'

    Begin Object Class=DHmoComboBox Name=DetailPhysics
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Physics Detail"
        OnCreateComponent=DetailPhysics.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="High"
        TabOrder=23
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Physics=DHmoComboBox'DH_Interface.DetailPhysics'

    Begin Object Class=DHmoComboBox Name=MeshLOD
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Dynamic Mesh LOD"
        OnCreateComponent=MeshLOD.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=24
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_MeshLOD=DHmoComboBox'DH_Interface.MeshLOD'

    Begin Object Class=DHmoComboBox Name=DetailDecalStay
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Decal Stay"
        OnCreateComponent=DetailDecalStay.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="Normal"
        TabOrder=25
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Decal=DHmoComboBox'DH_Interface.DetailDecalStay'

    Begin Object Class=DHmoComboBox Name=DetailAntialiasing
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Antialiasing"
        OnCreateComponent=DetailAntialiasing.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=26
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_MultiSamples=DHmoComboBox'DH_Interface.DetailAntialiasing'

    Begin Object Class=DHmoComboBox Name=DetailAnisotropy
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Anisotropic Filtering"
        OnCreateComponent=DetailAnisotropy.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=27
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Anisotropy=DHmoComboBox'DH_Interface.DetailAnisotropy'

    Begin Object Class=DHmoComboBox Name=DetailCharacterShadows
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Character Shadows"
        OnCreateComponent=DetailCharacterShadows.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=28
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_Shadows=DHmoComboBox'DH_Interface.DetailCharacterShadows'

    Begin Object Class=DHmoComboBox Name=ScopeDetail
        ComponentJustification=TXTA_Left
        CaptionWidth=0.65
        Caption="Scope Detail"
        OnCreateComponent=ScopeDetail.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="Textured"
        TabOrder=29
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    co_ScopeDetail=DHmoComboBox'DH_Interface.ScopeDetail'

    Begin Object Class=DHmoCheckBox Name=DetailForceFSAASS
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Force FSAA Screenshots"
        OnCreateComponent=DetailForceFSAASS.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=30
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_ForceFSAAScreenshotSupport=DHmoCheckBox'DH_Interface.DetailForceFSAASS'

    Begin Object Class=DHmoCheckBox Name=MotionBlur
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Blur Effects"
        OnCreateComponent=MotionBlur.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=31
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_MotionBlur=DHmoCheckBox'DH_Interface.MotionBlur'

    Begin Object Class=DHmoCheckBox Name=HDRCheckbox
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="HDR Bloom"
        OnCreateComponent=HDRCheckbox.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=32
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_HDR=DHmoCheckBox'DH_Interface.HDRCheckbox'

    Begin Object Class=DHmoCheckBox Name=DetailDecals
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Decals"
        OnCreateComponent=DetailDecals.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=33
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_Decals=DHmoCheckBox'DH_Interface.DetailDecals'

    Begin Object Class=DHmoCheckBox Name=DetailDynamicLighting
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Dynamic Lighting"
        OnCreateComponent=DetailDynamicLighting.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=34
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_DynLight=DHmoCheckBox'DH_Interface.DetailDynamicLighting'

    Begin Object Class=DHmoCheckBox Name=DetailDetailTextures
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Detail Textures"
        OnCreateComponent=DetailDetailTextures.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=35
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_Textures=DHmoCheckBox'DH_Interface.DetailDetailTextures'

    Begin Object Class=DHmoCheckBox Name=DetailCoronas
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Coronas"
        OnCreateComponent=DetailCoronas.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=36
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_Coronas=DHmoCheckBox'DH_Interface.DetailCoronas'

    Begin Object Class=DHmoCheckBox Name=DetailTrilinear
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Trilinear Filtering"
        OnCreateComponent=DetailTrilinear.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=37
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_Trilinear=DHmoCheckBox'DH_Interface.DetailTrilinear'

    Begin Object Class=DHmoCheckBox Name=DetailProjectors
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Projectors"
        OnCreateComponent=DetailProjectors.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=38
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_Projectors=DHmoCheckBox'DH_Interface.DetailProjectors'

    Begin Object Class=DHmoCheckBox Name=WeatherEffects
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Weather Effects"
        OnCreateComponent=WeatherEffects.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="false"
        TabOrder=39
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_Weather=DHmoCheckBox'DH_Interface.WeatherEffects'

    Begin Object Class=DHmoCheckBox Name=DetailDecoLayers
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Ground Details"
        OnCreateComponent=DetailDecoLayers.InternalOnCreateComponent
        IniOption="@Internal"
        IniDefault="true"
        TabOrder=40
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    ch_DecoLayers=DHmoCheckBox'DH_Interface.DetailDecoLayers'

    Begin Object Class=DHmoCheckBox Name=DynamicFogRatioCH
        ComponentJustification=TXTA_Left
        CaptionWidth=0.94
        Caption="Dynamic View Distance"
        Hint="Keeps FPS as high as possible by adjusting the view distance automatically based on performance"
        OnCreateComponent=DynamicFogRatioCH.InternalOnCreateComponent
        IniDefault="false"
        TabOrder=41
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
        IniOption="@Internal"
    End Object
    ch_DynamicFogRatio=DynamicFogRatioCH

    Begin Object class=DHmoNumericEdit Name=MinDesiredFPS_NU
        Caption="Dynamic View Distance FPS Threshold"
        CaptionWidth=0.85
        OnCreateComponent=MinDesiredFPS_NU.InternalOnCreateComponent
        MinValue=20
        MaxValue=300
        Step=10
        ComponentJustification=TXTA_Left
        Hint="Used by Dynamic View Distance to determine when to start lowering view distance to improve FPS"
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
        INIOption="@Internal"
        bAutoSizeCaption=true
        TabOrder=42
    End Object
    nu_MinDesiredFPS=MinDesiredFPS_NU

    Begin Object Class=moSlider Name=DistanceLODSlider
        MaxValue=1.0
        Value=0.5
        SliderCaptionStyleName="DHSmallText"
        CaptionWidth=0.65
        Caption="View Distance"
        LabelStyleName="DHSmallText"
        OnCreateComponent=DistanceLODSlider.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=43
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    sl_DistanceLOD=moSlider'DH_Interface.DistanceLODSlider'

    // TODO: this should be a combo box with sensible defaults (5 (Short), 30 (Moderate), 60 (Long))
    Begin Object Class=moSlider Name=CorpseStayTime
        Value=15.0
        MinValue=5.0
        MaxValue=60.0
        bIntSlider=true
        SliderCaptionStyleName="DHSmallText"
        CaptionWidth=0.65
        Caption="Corpse Stay Time (Seconds)"
        LabelStyleName="DHSmallText"
        OnCreateComponent=DistanceLODSlider.InternalOnCreateComponent
        IniOption="@Internal"
        TabOrder=44
        OnChange=DHTab_DetailSettings.InternalOnChange
        OnLoadINI=DHTab_DetailSettings.InternalOnLoadINI
    End Object
    sl_CorpseStayTime=moSlider'CorpseStayTime'
}

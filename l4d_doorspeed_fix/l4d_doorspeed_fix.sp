#pragma semicolon 1
#pragma newdecls required
#pragma tabsize 4

#include <sourcemod>
#include <sdktools>

#define PLUGIN_VERSION "1.0"
#define GAMEDATA "l4d_doorspeed_fix"

public Plugin myinfo = 
{
	name = "[L4D & L4D2] Door Speed Fix",
	author = "xiaolinRM",
	description = "Fixes slower door opening/closing when tickrate is above 60.",
	version = PLUGIN_VERSION,
	url = "https://github.com/xiaolinRM/L4D2Plugins/tree/main/l4d_doorspeed_fix"
};

Address g_iAddress_physenv;
Handle g_hSDKCall_SetSimulationTimestep;

public APLRes AskPluginLoad2(Handle myself, bool late, char[] error, int err_max)
{
	EngineVersion engine = GetEngineVersion();
	if (engine == Engine_Left4Dead || engine == Engine_Left4Dead2) return APLRes_Success;
	strcopy(error, err_max, "Plugin only supports Left 4 Dead 1 & 2.");
	return APLRes_SilentFailure;
}

public void OnPluginStart()
{
	GameData hGameData = new GameData(GAMEDATA);
	if (!hGameData) SetFailState("Failed to load gamedata: \"%s.txt\"", GAMEDATA);

	g_iAddress_physenv = hGameData.GetAddress("physenv");
	if (!g_iAddress_physenv) SetFailState("Failed to load address: \"physenv\"");

	StartPrepSDKCall(SDKCall_Raw);
	if (!PrepSDKCall_SetFromConf(hGameData, SDKConf_Virtual, "SetSimulationTimestep"))
		SetFailState("Failed to load offset: \"SetSimulationTimestep\"");
	PrepSDKCall_AddParameter(SDKType_Float, SDKPass_Plain);
	g_hSDKCall_SetSimulationTimestep = EndPrepSDKCall();
	if (!g_hSDKCall_SetSimulationTimestep) SetFailState("Failed to prepare SDKCall: \"SetSimulationTimestep\"");

	delete hGameData;

	CreateConVar("l4d_doorspeed_fix_version", PLUGIN_VERSION, "Door Speed Fix Plugin Version", FCVAR_NOTIFY|FCVAR_DONTRECORD).SetString(PLUGIN_VERSION);

	SetSimulationTimestep(GetTickInterval());
}

public void OnPluginEnd()
{
	SetSimulationTimestep(1.0 / 60.0);
}

public void OnConfigsExecuted()
{
	SetSimulationTimestep(GetTickInterval());
}

void SetSimulationTimestep(float timestep)
{
	any physenv = LoadFromAddress(g_iAddress_physenv, NumberType_Int32);
	if (physenv) SDKCall(g_hSDKCall_SetSimulationTimestep, physenv, timestep);
}

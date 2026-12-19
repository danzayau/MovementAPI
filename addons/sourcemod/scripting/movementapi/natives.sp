void CreateNatives()
{
	CreateNative("Movement_GetJumped", Native_GetJumped);
	CreateNative("Movement_GetHitPerf", Native_GetHitPerf);
	CreateNative("Movement_GetTakeoffOrigin", Native_GetTakeoffOrigin);
	CreateNative("Movement_GetTakeoffVelocity", Native_GetTakeoffVelocity);
	CreateNative("Movement_GetTakeoffSpeed", Native_GetTakeoffSpeed);
	CreateNative("Movement_GetTakeoffTick", Native_GetTakeoffTick);
	CreateNative("Movement_GetTakeoffCmdNum", Native_GetTakeoffCmdNum);
	CreateNative("Movement_GetTakeoffLadderNormal", Native_GetTakeoffLadderNormal);
	CreateNative("Movement_GetNobugLandingOrigin", Native_GetNobugLandingOrigin);
	CreateNative("Movement_GetLandingOrigin", Native_GetLandingOrigin);
	CreateNative("Movement_GetLandingVelocity", Native_GetLandingVelocity);
	CreateNative("Movement_GetLandingSpeed", Native_GetLandingSpeed);
	CreateNative("Movement_GetLandingTick", Native_GetLandingTick);
	CreateNative("Movement_GetLandingCmdNum", Native_GetLandingCmdNum);
	CreateNative("Movement_GetTurning", Native_GetTurning);
	CreateNative("Movement_GetTurningLeft", Native_GetTurningLeft);
	CreateNative("Movement_GetTurningRight", Native_GetTurningRight);
	CreateNative("Movement_GetMaxSpeed", Native_GetMaxSpeed);
	CreateNative("Movement_GetDuckbugged", Native_GetDuckbugged);
	CreateNative("Movement_GetJumpbugged", Native_GetJumpbugged);
	CreateNative("Movement_GetProcessingOrigin", Native_GetProcessingOrigin);
	CreateNative("Movement_GetProcessingVelocity", Native_GetProcessingVelocity);
	CreateNative("Movement_SetTakeoffOrigin", Native_SetTakeoffOrigin);
	CreateNative("Movement_SetTakeoffVelocity", Native_SetTakeoffVelocity);
	CreateNative("Movement_SetLandingOrigin", Native_SetLandingOrigin);
	CreateNative("Movement_SetLandingVelocity", Native_SetLandingVelocity);

	CreateNative("Movement_GetCollisionCount", Native_GetCollisionCount);
	CreateNative("Movement_GetCollisionStartOrigin", Native_GetCollisionStartOrigin);
	CreateNative("Movement_GetCollisionEndOrigin", Native_GetCollisionEndOrigin);
	CreateNative("Movement_GetCollisionNormal", Native_GetCollisionNormal);
}

public int Native_GetJumped(Handle plugin, int numParams)
{
	return gB_Jumped[GetNativeCell(1)];
}

public int Native_GetHitPerf(Handle plugin, int numParams)
{
	return gB_HitPerf[GetNativeCell(1)];
}

public int Native_GetTakeoffOrigin(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_TakeoffOrigin[GetNativeCell(1)], 3);
}

public int Native_GetTakeoffVelocity(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_TakeoffVelocity[GetNativeCell(1)], 3);
}

public int Native_GetTakeoffSpeed(Handle plugin, int numParams)
{
	return view_as<int>(GetVectorHorizontalLength(gF_TakeoffVelocity[GetNativeCell(1)]));
}

public int Native_GetTakeoffTick(Handle plugin, int numParams)
{
	return gI_TakeoffTick[GetNativeCell(1)];
}

public int Native_GetTakeoffCmdNum(Handle plugin, int numParams)
{
	return gI_TakeoffCmdNum[GetNativeCell(1)];
}

public int Native_GetTakeoffLadderNormal(Handle plugin, int numParams)
{
	int client = GetNativeCell(1);
	SetNativeArray(2, gF_TakeoffLadderNormal[client], 3);
	return gF_TakeoffLadderNormal[client][0] != 0.0
		|| gF_TakeoffLadderNormal[client][1] != 0.0
		|| gF_TakeoffLadderNormal[client][2] != 0.0;
}

public int Native_GetNobugLandingOrigin(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_NobugLandingOrigin[GetNativeCell(1)], 3);
}

public int Native_GetLandingOrigin(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_LandingOrigin[GetNativeCell(1)], 3);
}

public int Native_GetLandingVelocity(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_LandingVelocity[GetNativeCell(1)], 3);
}

public int Native_GetLandingSpeed(Handle plugin, int numParams)
{
	return view_as<int>(GetVectorHorizontalLength(gF_LandingVelocity[GetNativeCell(1)]));
}

public int Native_GetLandingTick(Handle plugin, int numParams)
{
	return gI_LandingTick[GetNativeCell(1)];
}

public int Native_GetLandingCmdNum(Handle plugin, int numParams)
{
	return gI_LandingCmdNum[GetNativeCell(1)];
}

public int Native_GetTurning(Handle plugin, int numParams)
{
	return view_as<int>(gB_Turning[GetNativeCell(1)]);
}

public int Native_GetTurningLeft(Handle plugin, int numParams)
{
	return view_as<int>(gB_TurningLeft[GetNativeCell(1)]);
}

public int Native_GetTurningRight(Handle plugin, int numParams)
{
	int client = GetNativeCell(1);
	return view_as<int>(gB_Turning[client] && !gB_TurningLeft[client]);
}

public int Native_GetMaxSpeed(Handle plugin, int numParams)
{
	int client = GetNativeCell(1);
	return view_as<int>(GetMaxSpeed(client));
}

public int Native_GetDuckbugged(Handle plugin, int numParams)
{
	return view_as<int>(gB_Duckbugged[GetNativeCell(1)]);
}

public int Native_GetJumpbugged(Handle plugin, int numParams)
{
	return view_as<int>(gB_Jumpbugged[GetNativeCell(1)]);
}

public int Native_GetProcessingOrigin(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_Origin[GetNativeCell(1)], 3);
}

public int Native_GetProcessingVelocity(Handle plugin, int numParams)
{
	return SetNativeArray(2, gF_Velocity[GetNativeCell(1)], 3);
}

public int Native_SetTakeoffOrigin(Handle plugin, int numParams)
{
	float array[3];
	GetNativeArray(2, array, sizeof(array));
	for (int i = 0; i < 3; i++)
	{
		gF_TakeoffOrigin[GetNativeCell(1)][i] = array[i];
	}

	return 0;
}

public int Native_SetTakeoffVelocity(Handle plugin, int numParams)
{
	float array[3];
	GetNativeArray(2, array, sizeof(array));
	for (int i = 0; i < 3; i++)
	{
		gF_TakeoffVelocity[GetNativeCell(1)][i] = array[i];
	}

	return 0;
}

public int Native_SetLandingOrigin(Handle plugin, int numParams)
{
	float array[3];
	GetNativeArray(2, array, sizeof(array));
	for (int i = 0; i < 3; i++)
	{
		gF_LandingOrigin[GetNativeCell(1)][i] = array[i];
	}

	return 0;
}

public int Native_SetLandingVelocity(Handle plugin, int numParams)
{
	float array[3];
	GetNativeArray(2, array, sizeof(array));
	for (int i = 0; i < 3; i++)
	{
		gF_LandingVelocity[GetNativeCell(1)][i] = array[i];
	}

	return 0;
}

public int Native_GetCollisionCount(Handle plugin, int numParams)
{
	int count = gI_CollisionCount[GetNativeCell(1)];
	return count < MAX_REPORTED_COLLISIONS ? count : MAX_REPORTED_COLLISIONS;
}

static bool ValidCollisionIndex(int client, int num)
{
	if (num < 0 || num >= MAX_REPORTED_COLLISIONS)
	{
		ThrowNativeError(SP_ERROR_NATIVE, "Collision index %d out of range, must be 0 to %d.", num, MAX_REPORTED_COLLISIONS - 1);
		return false;
	}
	if (num >= gI_CollisionCount[client])
	{
		ThrowNativeError(SP_ERROR_NATIVE, "Collision index %d exceeds this tick's collision count of %d.", num, gI_CollisionCount[client]);
		return false;
	}
	return true;
}

public int Native_GetCollisionStartOrigin(Handle plugin, int numParams)
{
	int client = GetNativeCell(1);
	int num = GetNativeCell(2);
	if (!ValidCollisionIndex(client, num))
	{
		return 0;
	}
	SetNativeArray(3, gF_TraceStartOrigin[client][num], sizeof(gF_TraceStartOrigin[][]));
	return 0;
}

public int Native_GetCollisionEndOrigin(Handle plugin, int numParams)
{
	int client = GetNativeCell(1);
	int num = GetNativeCell(2);
	if (!ValidCollisionIndex(client, num))
	{
		return 0;
	}
	SetNativeArray(3, gF_TraceEndOrigin[client][num], sizeof(gF_TraceEndOrigin[][]));
	return 0;
}

public int Native_GetCollisionNormal(Handle plugin, int numParams)
{
	int client = GetNativeCell(1);
	int num = GetNativeCell(2);
	if (!ValidCollisionIndex(client, num))
	{
		return 0;
	}
	SetNativeArray(3, gF_TraceNormal[client][num], sizeof(gF_TraceNormal[][]));
	return 0;
}
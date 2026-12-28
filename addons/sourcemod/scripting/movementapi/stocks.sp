#define MAX_BUMPS 4

methodmap Vector
{
	public Vector(Address address)
	{
		return view_as<Vector>(address);
	}

	property float x
	{
		public get()
		{
			return view_as<float>( LoadFromAddress(view_as<Address>(this) + view_as<Address>(0), NumberType_Int32) );
		}
	}

	property float y
	{
		public get()
		{
			return view_as<float>( LoadFromAddress(view_as<Address>(this) + view_as<Address>(4), NumberType_Int32) );
		}
	}

	property float z
	{
		public get()
		{
			return view_as<float>( LoadFromAddress(view_as<Address>(this) + view_as<Address>(8), NumberType_Int32) );
		}
	}
	
	public void ToArray(float vec[3])
	{
		vec[0] = this.x;
		vec[1] = this.y;
		vec[2] = this.z;
	}
};

methodmap Plane
{
	public Plane(Address address)
	{
		return view_as<Plane>(address);
	}

	property Vector normal
	{
		public get()
		{
			return view_as<Vector>( view_as<Address>(this) + view_as<Address>(0) );
		}
	}
};

methodmap Trace
{
	public Trace(Address address)
	{
		return view_as<Trace>(address);
	}

	property Vector startpos
	{
		public get()
		{
			return view_as<Vector>( view_as<Address>(this) + view_as<Address>(0) );
		}
	}

	property Vector endpos
	{
		public get()
		{
			return view_as<Vector>( view_as<Address>(this) + view_as<Address>(12) );
		}
	}

	property Plane plane
	{
		public get()
		{
			return view_as<Plane>( view_as<Address>(this) + view_as<Address>(24) );
		}
	}
};

static int gI_PlayerOffset;
static int gI_MoveDataOffset;
static int gI_VelocityOffset;
static int gI_OriginOffset;

void LoadGameMoveOffsets()
{
	gI_PlayerOffset = GetGameDataOffset("CGameMovement::player");
	gI_MoveDataOffset = GetGameDataOffset("CGameMovement::mv");
	gI_VelocityOffset = GetGameDataOffset("CMoveData::m_vecVelocity");
	gI_OriginOffset = GetGameDataOffset("CMoveData::m_vecAbsOrigin");
}

static int GetGameDataOffset(const char[] key)
{
	char buffer[8];
	if (!gH_GameData.GetKeyValue(key, buffer, sizeof(buffer)))
	{
		SetFailState("Failed to get %s offset.", key);
	}
	return StringToInt(buffer);
}

void GameMove_SetVelocity(Address addr, const float velocity[3])
{
	SetMoveDataVector(addr, gI_VelocityOffset, velocity);
}

void GameMove_SetOrigin(Address addr, const float origin[3])
{
	SetMoveDataVector(addr, gI_OriginOffset, origin);
}

void GameMove_GetVelocity(Address addr, float result[3])
{
	GetMoveDataVector(addr, gI_VelocityOffset, result);
}

void GameMove_GetOrigin(Address addr, float result[3])
{
	GetMoveDataVector(addr, gI_OriginOffset, result);
}

static int GetMoveDataAddress(Address addr)
{
	return LoadFromAddress(view_as<Address>(view_as<int>(addr) + gI_MoveDataOffset), NumberType_Int32);
}

static void SetMoveDataVector(Address addr, int offset, const float vector[3])
{
	// Drops NaNs.
	if (vector[0] != vector[0] || vector[1] != vector[1] || vector[2] != vector[2])
	{
		return;
	}
	int base = GetMoveDataAddress(addr) + offset;
	for (int i = 0; i < 3; i++)
	{
		// Move data is always writable, changing its page's protection on every write is slow.
		StoreToAddress(view_as<Address>(base + i * 4), view_as<int>(vector[i]), NumberType_Int32, false);
	}
}

static void GetMoveDataVector(Address addr, int offset, float result[3])
{
	int base = GetMoveDataAddress(addr) + offset;
	for (int i = 0; i < 3; i++)
	{
		result[i] = view_as<float>(LoadFromAddress(view_as<Address>(base + i * 4), NumberType_Int32));
	}
}

int GetEntityFromAddress(Address pEntity) {
	static int offs_RefEHandle;
	if (offs_RefEHandle) {
		return EntRefToEntIndex(LoadFromAddress(pEntity + view_as<Address>(offs_RefEHandle), NumberType_Int32) | (1 << 31));
	}

	// if we don't have it already, attempt to lookup offset based on SDK information
	// CWorld is derived from CBaseEntity so it should have both offsets
	int offs_angRotation = FindDataMapInfo(0, "m_angRotation"),
			offs_vecViewOffset = FindDataMapInfo(0, "m_vecViewOffset");
	if (offs_angRotation == -1) {
		ThrowError("Could not find offset for ((CBaseEntity) CWorld)::m_angRotation");
	} else if (offs_vecViewOffset == -1) {
		ThrowError("Could not find offset for ((CBaseEntity) CWorld)::m_vecViewOffset");
	} else if ((offs_angRotation + 0x0C) != (offs_vecViewOffset - 0x04)) {
		char game[32];
		GetGameFolderName(game, sizeof(game));
		ThrowError("Could not confirm offset of CBaseEntity::m_RefEHandle "
				... "(incorrect assumption for game '%s'?)", game);
	}
	
	// offset seems right, cache it for the next call
	offs_RefEHandle = offs_angRotation + 0x0C;
	return GetEntityFromAddress(pEntity);
}

int GetClientFromGameMovementAddress(Address addr) 
{
	Address playerAddr = view_as<Address>(LoadFromAddress(view_as<Address>(view_as<int>(addr) + gI_PlayerOffset), NumberType_Int32));
	return GetEntityFromAddress(playerAddr);
}

void HookGameMovementFunction(const char[] fName, DHookCallback preCallback, DHookCallback postCallback)
{
	DynamicDetour handle = DynamicDetour.FromConf(gH_GameData, fName);
	if (!handle)
	{
		SetFailState("Failed to find %s config", fName);
	}
	if (!handle.Enable(Hook_Pre, preCallback))
	{
		SetFailState("Failed to enable detour on %s", fName);
	}
	if (!handle.Enable(Hook_Post, postCallback))
	{
		SetFailState("Failed to enable detour on %s", fName);
	}
}

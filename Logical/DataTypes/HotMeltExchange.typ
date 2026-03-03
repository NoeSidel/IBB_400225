
TYPE
	t_HotMeltRemoteInterface : 	STRUCT 
		Status : t_HotMeltStatusInterface;
		Cmd : t_HotMeltCommandInterface;
	END_STRUCT;
	t_HotMeltStatusInterface : 	STRUCT 
		Bool0 : BOOL; (*0 - Spare*)
		Bool1 : BOOL; (*1 - Spare*)
		Bool2 : BOOL; (*2 - Spare*)
		Bool3 : BOOL; (*3 - Spare*)
		Bool4 : BOOL; (*4 - Spare*)
		Bool5 : BOOL; (*5 - Spare*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
	END_STRUCT;
	t_HotMeltCommandInterface : 	STRUCT 
		Bool0 : BOOL; (*0 - Spare*)
		Bool1 : BOOL; (*1 - Spare*)
		Bool2 : BOOL; (*2 - Spare*)
		Bool3 : BOOL; (*3 - Spare*)
		Bool4 : BOOL; (*4 - Spare*)
		HeatStart : BOOL; (*5 - Turn on heating*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
		Int0 : INT; (*0 - Spare*)
		Int1 : INT; (*1 - Spare*)
		Real0 : REAL; (*0 - Spare*)
		Real1 : REAL; (*1 - Spare*)
		ExternalPitch : UINT; (*Machine external pitch (with bottle) [mm / 100]*)
	END_STRUCT;
END_TYPE

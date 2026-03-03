
TYPE
	t_CGRemoteInterface : 	STRUCT 
		Status : t_CGStatusInterface;
		Cmd : t_CGCommandInterface;
	END_STRUCT;
	t_CGStatusInterface : 	STRUCT 
		Bool0 : BOOL; (*0 - Spare*)
		Bool1 : BOOL; (*1 - Spare*)
		Bool2 : BOOL; (*2 - Spare*)
		Bool3 : BOOL; (*3 - Spare*)
		Bool4 : BOOL; (*4 - Spare*)
		Bool5 : BOOL; (*5 - Spare*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
	END_STRUCT;
	t_CGCommandInterface : 	STRUCT 
		Bool0 : BOOL; (*0 - Spare*)
		Bool1 : BOOL; (*1 - Spare*)
		Bool2 : BOOL; (*2 - Spare*)
		Bool3 : BOOL; (*3 - Spare*)
		Bool4 : BOOL; (*4 - Spare*)
		Bool5 : BOOL; (*5 - Spare*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
		Int0 : INT; (*0 - Spare*)
		Int1 : INT; (*1 - Spare*)
		Real0 : REAL; (*0 - Spare*)
		Real1 : REAL; (*1 - Spare*)
		Uint0 : UINT; (*0 - Spare*)
	END_STRUCT;
END_TYPE

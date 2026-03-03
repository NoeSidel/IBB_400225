
TYPE
	t_BayRemoteInterface : 	STRUCT 
		Status1 : t_BayStatusInterface; (*Status from first macromodule*)
		Status2 : t_BayStatusInterface; (*Status from second macromodule*)
		Config : t_BayConfigInterface;
		Cmd : t_BayCommandInterface;
	END_STRUCT;
	t_BayStatusInterface : 	STRUCT 
		Reject : BOOL; (*0 - Reject bottle*)
		Bool1 : BOOL; (*1 - Spare*)
		Bool2 : BOOL; (*2 - Spare*)
		Bool3 : BOOL; (*3 - Spare*)
		Bool4 : BOOL; (*4 - Spare*)
		Bool5 : BOOL; (*5 - Spare*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
		RejectReason : BYTE; (*Reject reason*)
		OffCenter : UINT; (*Off center value*)
	END_STRUCT;
	t_BayConfigInterface : 	STRUCT 
		Flexible : BOOL; (*0 - Bay is flexible*)
		VacuumPump : BOOL; (*1 - Vacuum pump is present*)
		FumesExtractor : BOOL; (*2 - Fumes extractor is present*)
		OnTheFly : BOOL; (*3 - On the fly engage is supported*)
		Bool4 : BOOL; (*4 - Spare*)
		Bool5 : BOOL; (*5 - Spare*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
		ShiftOffset : UINT; (*Offset for macromodule shift register*)
		AngPos : UINT; (*Angular position of bay on carousel [0 - 360°]*)
	END_STRUCT;
	t_BayCommandInterface : 	STRUCT 
		EnableRephase : BOOL; (*0 - Enable group rephasing*)
		PrepareForEngage : BOOL; (*1 - Prepare for engage*)
		EnableStop : BOOL; (*2 - Group can stop*)
		JogCmd : BOOL; (*3 - Jog command*)
		Bool4 : BOOL; (*4 - Spare*)
		Bool5 : BOOL; (*5 - Spare*)
		Bool6 : BOOL; (*6 - Spare*)
		Bool7 : BOOL; (*7 - Spare*)
		GroupType : INT; (*Group type*)
	END_STRUCT;
END_TYPE

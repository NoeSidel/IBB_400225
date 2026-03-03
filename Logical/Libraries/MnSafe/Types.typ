
TYPE
	t_RemoteControlCmd : 	STRUCT 
		EnableSafeDesigner : BOOL; (*Enable remote control from safe designer*)
		Reset : BOOL; (*Reset*)
		AckSk : BOOL; (*Acknowledge a SafeKEY replacement*)
		AckUdid1 : BOOL; (*Acknowledge 1 UDID mismatches*)
		AckUdid2 : BOOL; (*Acknowledge 2 UDID mismatches*)
		AckUdid3 : BOOL; (*Acknowledge 3 UDID mismatches*)
		AckUdid4 : BOOL; (*Acknowledge 4 UDID mismatches*)
		AckUdidN : BOOL; (*Acknowledge more than 4 UDID mismatches*)
		AckFw : BOOL; (*Acknowledge new firmware*)
		ChangePw : BOOL; (*Change SafeKEY password*)
		Clear : BOOL; (*Clear subsequently loaded data*)
		DownloadApp : BOOL; (*Download safe project*)
		SafeReset : BOOL; (*Reset the safety controller*)
		Scan : BOOL; (*System scan*)
		SkFormat : BOOL; (*Format SafeKEY*)
		Test : BOOL; (*Led test*)
		UnlockSk : BOOL; (*Unlock safe key*)
	END_STRUCT;
	t_RemoteControlParameters : 	STRUCT 
		SafeLogicId : UINT; (*SafeLogicID of safe plc to control*)
		SafePlcModuleIDSl : UDINT; (*ModuleID of safe plc - only for SafeLOCIG*)
		SafePlcModuleIDSx : UINT; (*ModuleID of safe plc - only for SafeLOCIG-X*)
		StationSlx : STRING[80] := 'IF6.ST2'; (*Station information - only for SafeLOGIC-X*)
		StationSl : STRING[80] := 'SS1.IF1'; (*Station information - only for SafeLOGIC*)
		EplNode : USINT; (*Powerlink node of safe plc - only for SafeLOGIC*)
		Password : STRING[16]; (*SafeKEY password*)
		NewPassword : STRING[16]; (*SafeKEY new password*)
	END_STRUCT;
	t_RemoteControlStatus : 	STRUCT 
		Author : STRING[32]; (*Safe project author*)
		Crc : UDINT; (*Safe project CRC*)
		DateTime : STRING[15]; (*Date and time of safe plc as string*)
		IdMissing : STRING[80]; (*Safety address of missing modules*)
		IdMismatch : STRING[80]; (*Safety address of replaced modules*)
		IdDiffFw : STRING[80]; (*Safety address of modules with different firmware*)
		OsState : UDINT; (*Status of the safety application*)
		Status : UINT; (*Remote control status*)
		StControl : UINT; (*State machine*)
		Led : t_SafeLed; (*Safe plc status led information*)
		ErrorCode : UINT; (*Error code*)
		ErrorState : UINT; (*Error state*)
		AckSk : t_RemoteControlButtonStatus;
		AckUdid1 : t_RemoteControlButtonStatus;
		AckUdid2 : t_RemoteControlButtonStatus;
		AckUdid3 : t_RemoteControlButtonStatus;
		AckUdid4 : t_RemoteControlButtonStatus;
		AckUdidN : t_RemoteControlButtonStatus;
		AckFw : t_RemoteControlButtonStatus;
		Test : t_RemoteControlButtonStatus;
		Scan : t_RemoteControlButtonStatus;
		DownloadApp : t_RemoteControlButtonStatus;
	END_STRUCT;
	t_SafeLed : 	STRUCT 
		Fail : USINT;
		FwAck : USINT;
		MXchg : USINT;
		Re : USINT;
	END_STRUCT;
	t_RemoteControlButtonStatus : 	STRUCT  (*Push button state*)
		Enable : BOOL; (*Enable*)
		Blink : BOOL; (*Blinking*)
	END_STRUCT;
END_TYPE

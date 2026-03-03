
FUNCTION_BLOCK SafetyRemoteControl
	VAR_INPUT
		Cmd : t_RemoteControlCmd; (*Commands*)
		Par : t_RemoteControlParameters; (*Parameters*)
	END_VAR
	VAR_OUTPUT
		Status : t_RemoteControlStatus; (*Status*)
	END_VAR
	VAR
		ReadEpl : EplSDORead;
		ReadSlx : AsIOAccRead;
		RemoteControl : safeRemoteControl;
		RemoteCmdData : RemoteControlCmdTypeV1;
		DownloadApp : safeDownloadApplication;
		DownloadAppCmdData : DownloadCmdApplicationTypeV1;
		SafeInfo : safeLogicInfo;
		SafeInfoPwCheck : InfoCmdPwdChkTypeV1;
		SafeInfoPwInfo : InfoCmdPwdInfoTypeV1;
		SafePlcModuleID : UINT; (*ModuleID of actual safe plc*)
		ErrComm : BOOL; (*Commnication error with safe plc*)
		FirstReadStatusDone : BOOL; (*First read status done*)
		UdidHigh : UINT; (*"UDID_High" of the safety controller*)
		UdidLow : UDINT; (*"UDID_Low" of the safety controller*)
		SafeCRC : UDINT; (*Safe project CRC*)
		SafeDateTime : DATE_AND_TIME; (*Safe plc date and time*)
		SafeDateTimeSlx : UDINT; (*Safe plc date and time - SafeLOGIC-X*)
		SafeLibVer : UINT; (*Safe library version in use*)
		CmdActive : BOOL; (*At least one command active*)
		EnablePb : BOOL; (*Enable safe buttons - general condition*)
		SafeProjectAuthor : STRING[32]; (*Safe project author*)
		SafeProjectName : STRING[32]; (*Safe project name*)
		TON_ReadStatus : TON; (*Timeout befor reading safe cpu status*)
		PasswordBlank : ARRAY[0..15] OF USINT; (*SafeKEY password - blank mask*)
		PasswordNull : ARRAY[0..15] OF USINT; (*SafeKEY passwor - null mask*)
		DateTimeStruct : DTStructure; (*Date and time temporary structure*)
		DateTimeTemp : STRING[4]; (*Date and time temporary structure*)
		StrTemp : STRING[80]; (*String temporary structure*)
		i : USINT; (*Iterator*)
		j : USINT; (*Iterator*)
		zzEdge00000 : BOOL;
		zzEdge00001 : BOOL;
		zzEdge00002 : BOOL;
		zzEdge00003 : BOOL;
		zzEdge00004 : BOOL;
		zzEdge00005 : BOOL;
		zzEdge00006 : BOOL;
		zzEdge00007 : BOOL;
		zzEdge00008 : BOOL;
		zzEdge00009 : BOOL;
		zzEdge00010 : BOOL;
		zzEdge00011 : BOOL;
		zzEdge00012 : BOOL;
		zzEdge00013 : BOOL;
		zzEdge00014 : BOOL;
		zzEdge00015 : BOOL;
		zzEdge00016 : BOOL;
		zzEdge00017 : BOOL;
		zzEdge00018 : BOOL;
	END_VAR
END_FUNCTION_BLOCK

(********************************************************************
* SafetyRemoteControl
* Remote control of safety plc
*
* INPUT
*	Cmd											Commands
*		BOOL			EnableSafeDesigner		Enable remote control from safe designer
*		BOOL			Reset					Reset
*		BOOL			AckSk					Acknowledge a SafeKEY replacement
*		BOOL			AckUdid1				Acknowledge 1 UDID mismatches
*		BOOL			AckUdid2				Acknowledge 2 UDID mismatches
*		BOOL			AckUdid3				Acknowledge 3 UDID mismatches
*		BOOL			AckUdid4				Acknowledge 4 UDID mismatches
*		BOOL			AckUdidN				Acknowledge more than 4 UDID mismatches
*		BOOL			AckFw					Acknowledge new firmware
*		BOOL			ChangePw				Change SafeKEY password
*		BOOL			Clear					Clear subsequently loaded data
*		BOOL			DownloadApp				Download safe project
*		BOOL			SafeReset				Reset the safety controller
*		BOOL			Scan					System scan
*		BOOL			SkFormat				Format SafeKEY
*		BOOL			Test					Led test
*		BOOL			UnlockSk				Unlock safe key
*		
*	Par											Additional parameters
*		UINT			SafeLogicId				SafeLogicID of safe plc to control
*		UDINT 			SafePlcModuleIDSl 		ModuleID of safe plc - only for SafeLOCIG (syntax: SL<x>.SS<y>.IF<z>)
*		UINT 			SafePlcModuleIDSx 		ModuleID of safe plc - only for SafeLOCIG-X (syntax: SL<x>.SS<y>.IF<z>.ST<w>)
*		STRING[80] 		StationSl 				Station information - only for SafeLOGIC
*		STRING[80] 		StationSlx 				Station information - only for SafeLOGIC-X
*		USINT 			EplNode 				Powerlink node of safe plc - only for SafeLOGIC
*		STRING[16] 		Password 				SafeKEY password
*		STRING[16]		NewPassword 			SafeKEY new password
*		
* OUTPUT
*	Status										Status
*		STRING[32]		Author 		 			Safe project author
*		UDINT 			Crc 					Safe project CRC
*		STRING[15]		DateTime 		 		Date and time of safe plc as string
*		STRING[80]		IdMissing 				Safety address of missing modules
*		STRING[80]		IdMismatch				Safety address of replaced modules
*		STRING[80]		IdDiffFw 				Safety address of modules with different firmware
*		UDINT 			OsState 				Status of the safety application
*		UINT			Status 					Remote control status
*		UINT 			StControl 				State machine
*		STRUCT 			Led 					Safe plc status led information
*		UINT 			ErrorCode 				Error code
*		UINT 			ErrorState 				Error state
*		STRUCT			AckSk 					Acknowledge a SafeKEY replacement button status
*		STRUCT			AckUdid1 				Acknowledge 1 UDID mismatches button status
*		STRUCT			AckUdid2 				Acknowledge 2 UDID mismatches button status
*		STRUCT			AckUdid3 				Acknowledge 3 UDID mismatches button status
*		STRUCT			AckUdid4 				Acknowledge 4 UDID mismatches button status
*		STRUCT			AckUdidN 				Acknowledge more than 4 UDID mismatches button status
*		STRUCT			AckFw 					Acknowledge new firmware button status
*		STRUCT			Test 					Led test button status
*		STRUCT			Scan 					System scan button status
*		
********************************************************************)
FUNCTION_BLOCK SafetyRemoteControl
	
	RemoteControl.SafeLOGICID 			:= Par.SafeLogicId;
	RemoteControl.pCommandData			:= ADR(RemoteCmdData);
	RemoteCmdData.Version				:= safeVERSION_R107;
	RemoteCmdData.Password				:= Par.Password;
	
	DownloadApp.SafeLOGICID				:= RemoteControl.SafeLOGICID;
	DownloadApp.pCommandData			:= ADR(DownloadAppCmdData);
	DownloadAppCmdData.Version			:= RemoteCmdData.Version;
	DownloadAppCmdData.Password			:= RemoteCmdData.Password;
	DownloadAppCmdData.ApplicationID	:= RemoteControl.SafeLOGICID;
	DownloadAppCmdData.UDID_High		:= UdidHigh;
	DownloadAppCmdData.UDID_Low			:= UdidLow;
	
	ReadSlx.pDeviceName 				:= ADR(Par.StationSlx);
	ReadEpl.pDevice 					:= ADR(Par.StationSl);
	ReadEpl.node 						:= Par.EplNode;
	
	SafeInfoPwInfo.Version				:= safeVERSION_R110;
	SafeInfoPwCheck.Version				:= SafeInfoPwInfo.Version;
	SafeInfoPwCheck.Password			:= Par.Password;
	SafeInfo.SafeLOGICID				:= RemoteControl.SafeLOGICID;
	
	IF Par.SafePlcModuleIDSx <> 0 THEN
		SafePlcModuleID := Par.SafePlcModuleIDSx;
	ELSIF Par.SafePlcModuleIDSl <> 0 THEN
		SafePlcModuleID := UDINT_TO_UINT(Par.SafePlcModuleIDSl);
	ELSE
		//Error
	END_IF
	
	CASE Status.StControl OF
	
		0:	
			RemoteControl.Execute		:= FALSE;
			DownloadApp.Execute			:= FALSE;
			SafeInfo.Execute			:= FALSE;
			DownloadAppCmdData.Unlock 	:= 0;
			
			//Safe Status ID
			Status.IdMissing 	:= '';
			Status.IdMismatch 	:= '';
			Status.IdDiffFw 	:= '';
			
			IF RemoteControl.SafeLOGICStatus.NumberOfMissingModules <> 0 THEN
				FOR i := 0 TO 15 DO
					FOR j := 0 TO 7 DO
						IF BIT_TST(RemoteControl.SafeLOGICStatus.MissingModules[i], j) THEN
							IF brsstrcmp(ADR(Status.IdMissing), ADR("")) <> 0 THEN
								brsstrcat(ADR(Status.IdMissing), ADR('/'));
							END_IF
							brsitoa(RemoteControl.SafeLOGICStatus.SADR[i * 8 + j], ADR(StrTemp));
							brsstrcat(ADR(Status.IdMissing), ADR(StrTemp));
						END_IF
					END_FOR
				END_FOR
			END_IF
			
			IF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches <> 0 THEN
				FOR i := 0 TO 15 DO
					FOR j := 0 TO 7 DO
						IF BIT_TST(RemoteControl.SafeLOGICStatus.UDIDMismatches[i], j) THEN
							IF brsstrcmp(ADR(Status.IdMismatch), ADR("")) <> 0 THEN
								brsstrcat(ADR(Status.IdMismatch), ADR('/'));
							END_IF
							brsitoa(RemoteControl.SafeLOGICStatus.SADR[i * 8 + j], ADR(StrTemp));
							brsstrcat(ADR(Status.IdMismatch), ADR(StrTemp));
						END_IF
					END_FOR
				END_FOR
			END_IF
			
			IF RemoteControl.SafeLOGICStatus.NumberOfDifferentFirmware <> 0 THEN
				FOR i := 0 TO 15 DO
					FOR j := 0 TO 7 DO
						IF BIT_TST(RemoteControl.SafeLOGICStatus.DifferentFirmware[i], j) THEN
							IF brsstrcmp(ADR(Status.IdDiffFw), ADR("")) <> 0 THEN
								brsstrcat(ADR(Status.IdDiffFw), ADR('/'));
							END_IF
							brsitoa(RemoteControl.SafeLOGICStatus.SADR[i * 8 + j], ADR(StrTemp));
							brsstrcat(ADR(Status.IdDiffFw), ADR(StrTemp));
						END_IF
					END_FOR
				END_FOR
			END_IF
			
			//Status Text - FAILSAFE led
			IF RemoteControl.SafeLOGICStatus.FailSafe <> FAIL_SAFE_OK THEN
				Status.Led.Fail := 2;
			ELSIF RemoteControl.SafeLOGICStatus.openSAFETYstate = 0 THEN
				Status.Led.Fail := 0;
			ELSIF RemoteControl.SafeLOGICStatus.openSAFETYstate = 1 THEN
				Status.Led.Fail := 1;
			END_IF
			
			//Status text - FW-ACKN led
			IF RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.NumberOfDifferentFirmware = 0 THEN
				Status.Led.FwAck := 10;
			ELSIF RemoteControl.SafeLOGICStatus.SafeKEYChanged = 1 THEN
				Status.Led.FwAck := 1;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfDifferentFirmware <> 0 THEN
				Status.Led.FwAck := 2;
			END_IF
			
			//Status text - MXCHG led
			IF (RemoteControl.SafeLOGICStatus.LedTestActive = 1) THEN
				Status.Led.MXchg := 40;
			ELSIF (RemoteControl.SafeLOGICStatus.Scanning = 1) THEN
				Status.Led.MXchg := 30;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 1 THEN
				Status.Led.MXchg := 1;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 2 THEN
				Status.Led.MXchg := 2;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 3 THEN
				Status.Led.MXchg := 3;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 4 THEN
				Status.Led.MXchg := 4;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches > 4 THEN
				Status.Led.MXchg := 5;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfMissingModules <> 0 THEN
				Status.Led.MXchg := 20;
			ELSIF RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 0 THEN
				Status.Led.MXchg := 10;
			END_IF
			
			//Status text - R/E led
			Status.Led.Re := RemoteControl.SafeLOGICStatus.SafeOSState;
			
			Status.StControl := 40;
			
		40:	//Wait until no command is active
			IF NOT CmdActive THEN
				Status.StControl := 50;
			END_IF
			
		50:	//Idle
			IF NOT Cmd.EnableSafeDesigner THEN
				IF Cmd.AckSk THEN
					Status.StControl 	:= 1000;
				ELSIF Cmd.AckUdid1 THEN
					Status.StControl 	:= 1100;
				ELSIF Cmd.AckUdid2 THEN
					Status.StControl 	:= 1200;
				ELSIF Cmd.AckUdid3 THEN
					Status.StControl 	:= 1300;
				ELSIF Cmd.AckUdid4 THEN
					Status.StControl 	:= 1400;
				ELSIF Cmd.AckUdidN THEN
					Status.StControl 	:= 1500;
				ELSIF Cmd.AckFw THEN
					Status.StControl 	:= 1600;
				ELSIF Cmd.Scan THEN
					Status.StControl 	:= 2000;
				ELSIF Cmd.Test THEN
					Status.StControl 	:= 2200;
				ELSIF Cmd.ChangePw THEN
					Status.StControl 	:= 3000;
				ELSIF Cmd.DownloadApp THEN
					Status.StControl 	:= 4000;
				ELSIF Cmd.SkFormat THEN
					Status.StControl 	:= 7000;
				ELSIF Cmd.SafeReset THEN
					Status.StControl 	:= 7200;
				ELSIF Cmd.Clear THEN
					Status.StControl 	:= 7400;
				ELSIF TON_ReadStatus.Q THEN
					Status.StControl 	:= 100;
				END_IF
			END_IF
			
		100:	//Read Status
			RemoteCmdData.Command		:= safeCMD_STATUS;
			RemoteCmdData.Data			:= 0;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				IF SafePlcModuleID = ID_X20SL8100 OR SafePlcModuleID = ID_X20SL8101 THEN
					Status.StControl 	:= 110;
				ELSIF SafePlcModuleID = ID_X20SLX910 OR SafePlcModuleID = ID_X20SLX402 THEN
					SafeProjectAuthor 	:= '';
					SafeProjectName 	:= '';
					Status.StControl	:= 510;
				END_IF
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		110:	//Read CRC on SafePlc - X20SL8100
			ReadEpl.index			:= 16#2000;
			ReadEpl.subindex		:= 16#08;
			ReadEpl.pData 			:= ADR(SafeCRC);
			ReadEpl.datalen 		:= SIZEOF(SafeCRC);
			ReadEpl.enable 			:= TRUE;
			
			IF ReadEpl.status = ERR_OK THEN
				ReadEpl.enable 		:= FALSE;
				Status.StControl	:= 120;
			ELSIF ReadEpl.status <> ERR_FUB_BUSY AND ReadEpl.status <> ERR_FUB_ENABLE_FALSE THEN
				SafeCRC				:= 0;
				Status.ErrorCode	:= ReadEpl.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl	:= 9000;
			END_IF
			
		120:	//Read timestamp on SafePlc - X20SL8100
			ReadEpl.index			:= 16#2000;
			ReadEpl.subindex		:= 16#09;
			ReadEpl.pData 			:= ADR(SafeDateTime);
			ReadEpl.datalen 		:= SIZEOF(SafeDateTime);
			ReadEpl.enable 			:= TRUE;
			
			IF ReadEpl.status = ERR_OK THEN
				ReadEpl.enable 		:= FALSE;
				Status.StControl	:= 130;
			ELSIF ReadEpl.status <> ERR_FUB_BUSY AND ReadEpl.status <> ERR_FUB_ENABLE_FALSE THEN
				SafeDateTime 		:= 0;
				Status.ErrorCode	:= ReadEpl.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		130:	//Read project author on SafePlc - X20SL8100
			ReadEpl.index			:= 16#2000;
			ReadEpl.subindex		:= 16#0D;
			ReadEpl.pData 			:= ADR(SafeProjectAuthor);
			ReadEpl.datalen 		:= SIZEOF(SafeProjectAuthor);
			ReadEpl.enable 			:= TRUE;
			
			IF ReadEpl.status = ERR_OK THEN
				ReadEpl.enable 		:= FALSE;
				Status.StControl	:= 140;
			ELSIF ReadEpl.status <> ERR_FUB_BUSY AND ReadEpl.status <> ERR_FUB_ENABLE_FALSE THEN
				SafeProjectAuthor	:= '';
				Status.ErrorCode	:= ReadEpl.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		140:	//Read project name on SafePlc - X20SL8100
			ReadEpl.index			:= 16#2000;
			ReadEpl.subindex		:= 16#0C;
			ReadEpl.pData 			:= ADR(SafeProjectName);
			ReadEpl.datalen 		:= SIZEOF(SafeProjectName);
			ReadEpl.enable 			:= TRUE;

			IF ReadEpl.status = ERR_OK THEN
				ReadEpl.enable 		:= FALSE;
				FirstReadStatusDone	:= TRUE;
				Status.StControl	:= 800;
			ELSIF ReadEpl.status <> ERR_FUB_BUSY AND ReadEpl.status <> ERR_FUB_ENABLE_FALSE THEN
				SafeProjectName		:= '';
				Status.ErrorCode	:= ReadEpl.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		510:	//Read CRC on SafePlc - X20SLX910
			ReadSlx.pChannelName 	:= ADR('ApplSDcrc');
			ReadSlx.enable 			:= TRUE;
			
			IF ReadSlx.status = ERR_FUB_BUSY THEN
				Status.StControl 	:= 520;
			ELSIF ReadSlx.status <> ERR_FUB_BUSY AND ReadSlx.status <> ERR_FUB_ENABLE_FALSE THEN
				Status.ErrorCode	:= ReadSlx.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		520:
			IF ReadSlx.status = ERR_OK THEN
				SafeCRC				:= ReadSlx.value;
				ReadSlx.enable 		:= FALSE;
				Status.StControl 	:= 530;
			ELSIF ReadSlx.status <> ERR_FUB_BUSY AND ReadSlx.status <> ERR_FUB_ENABLE_FALSE THEN
				SafeCRC 			:= 0;
				Status.ErrorCode	:= ReadSlx.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		530:	//Read timestamp on SafePlc - X20SLX910
			ReadSlx.pChannelName 	:= ADR('ApplSDtime');
			ReadSlx.enable 			:= TRUE;
			
			IF ReadSlx.status = ERR_FUB_BUSY THEN
				Status.StControl 	:= 540;
			ELSIF ReadSlx.status <> ERR_FUB_BUSY AND ReadSlx.status <> ERR_FUB_ENABLE_FALSE THEN
				Status.ErrorCode	:= ReadSlx.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		540:
			IF ReadSlx.status = ERR_OK THEN
				SafeDateTimeSlx		:= ReadSlx.value;
				ReadSlx.enable 		:= FALSE;
				FirstReadStatusDone	:= TRUE;
				Status.StControl 	:= 800;
				
			ELSIF ReadSlx.status <> ERR_FUB_BUSY AND ReadSlx.status <> ERR_FUB_ENABLE_FALSE THEN
				SafeDateTimeSlx 	:= 0;
				Status.ErrorCode	:= ReadSlx.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
			SafeDateTime := UDINT_TO_DT(SafeDateTimeSlx);
			
		800:	//Read library version
			SafeLibVer 			:= safeLibraryVersion();
			Status.StControl	:= 0;
			
		1000:	//Acknowledge safe key
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_SK_XCHG;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		1100:	//Acknowledge 1 UDID
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_1_UDID_ACKN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		1200:	//Acknowledge 2 UDID
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_2_UDID_ACKN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		1300:	//Acknowledge 3 UDID
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_3_UDID_ACKN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		1400:	//Acknowledge 4 UDID
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_4_UDID_ACKN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		1500:	//Acknowledge N UDID
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_N_UDID_ACKN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		1600:	//Acknowledge firmware
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_FW_ACKN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		2000:	//Scan
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_SCAN;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		2200:	//Test
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_TEST;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		3000:	//Change safe key password
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_SK_PW;
			RemoteCmdData.NewPassword	:= Par.NewPassword;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		4000:
			IF SafePlcModuleID = ID_X20SL8100 OR SafePlcModuleID = ID_X20SL8101 THEN
				Status.StControl 		:= 4100;
			ELSIF SafePlcModuleID = ID_X20SLX910 OR SafePlcModuleID = ID_X20SLX402 THEN
				Status.StControl		:= 4300;
			END_IF
			
		4100:	//Read UDID lower 4 bytes - X20SL8100
			ReadEpl.index			:= 16#2000;
			ReadEpl.subindex		:= 16#06;
			ReadEpl.pData 			:= ADR(UdidLow);
			ReadEpl.datalen 		:= SIZEOF(UdidLow);
			ReadEpl.enable 			:= TRUE;
			
			IF ReadEpl.status <> ERR_OK AND ReadEpl.status <> ERR_FUB_BUSY THEN
				UdidLow 				:= 0;
			END_IF
			
			IF ReadEpl.status = ERR_OK THEN
				ReadEpl.enable 		:= FALSE;
				Status.StControl	:= 4110;
			ELSIF ReadEpl.status <> ERR_FUB_BUSY AND ReadEpl.status <> ERR_FUB_ENABLE_FALSE THEN
				Status.ErrorCode	:= ReadEpl.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl	:= 9000;
			END_IF
			
		4110:	//Read UDID upper 2 bytes - X20SL8100
			ReadEpl.index			:= 16#2000;
			ReadEpl.subindex		:= 16#07;
			ReadEpl.pData 			:= ADR(UdidHigh);
			ReadEpl.datalen 		:= SIZEOF(UdidHigh);
			ReadEpl.enable 			:= TRUE;
			
			IF ReadEpl.status <> ERR_OK AND ReadEpl.status <> ERR_FUB_BUSY THEN
				UdidHigh 			:= 0;
			END_IF
			
			IF ReadEpl.status = ERR_OK THEN
				ReadEpl.enable 		:= FALSE;
				Status.StControl	:= 4500;
			ELSIF ReadEpl.status <> ERR_FUB_BUSY AND ReadEpl.status <> ERR_FUB_ENABLE_FALSE THEN
				Status.ErrorCode	:= ReadEpl.status;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		4300:	//Read UDID lower 4 bytes - X20SLX910
			ReadSlx.pChannelName 	:= ADR('UDID_low');
			ReadSlx.enable 			:= TRUE;
			
			IF ReadSlx.status = ERR_FUB_BUSY THEN
				Status.StControl 	:= 4310;
			END_IF
			
		4310:
			IF ReadSlx.status = ERR_OK THEN
				UdidLow				:= ReadSlx.value;
				ReadSlx.enable 		:= FALSE;
				Status.StControl 	:= 4320;
			END_IF
			
		4320:	//Read UDID upper 2 bytes - X20SLX910
			ReadSlx.pChannelName 	:= ADR('UDID_high');
			ReadSlx.enable 			:= TRUE;
			
			IF ReadSlx.status = ERR_FUB_BUSY THEN
				Status.StControl 	:= 4330;
			END_IF
			
		4330:
			IF ReadSlx.status = ERR_OK THEN
				UdidHigh 			:= UDINT_TO_UINT(ReadSlx.value);
				ReadSlx.enable 		:= FALSE;
				Status.StControl 	:= 4500;
			END_IF
			
		4500:	//Check password presence
			SafeInfo.Type			:= safeINFO_TYPE_PWD_INFO;
			SafeInfo.pCommandData	:= ADR(SafeInfoPwInfo);
			SafeInfo.Execute		:= TRUE;
			IF SafeInfo.Busy THEN
				Status.StControl 	:= 4510;
			ELSIF SafeInfo.Error THEN
				Status.ErrorCode	:= SafeInfo.StatusID;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		4510:
			IF SafeInfo.Done THEN
				SafeInfo.Execute		:= FALSE;
				
				IF NOT SafeInfoPwInfo.PasswordSet THEN
					Status.StControl 	:= 4520;
				ELSE
					Status.StControl 	:= 4600;
				END_IF
			ELSIF SafeInfo.Error THEN
				Status.ErrorCode		:= SafeInfo.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl		:= 9000;
			END_IF
			
		4520:	//Set new password
			RemoteCmdData.Password 		:= Par.Password;
			RemoteCmdData.NewPassword 	:= Par.Password;
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_SK_PW;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Busy THEN
				Status.StControl 		:= 4530;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		4530:
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 4700;
			END_IF 
			
		4600:	//Check password compliance
			SafeInfo.Type			:= safeINFO_TYPE_PWD_CHK;
			SafeInfo.pCommandData	:= ADR(SafeInfoPwCheck);
			SafeInfo.Execute		:= TRUE;
			
			IF SafeInfo.Busy THEN
				Status.StControl 	:= 4610;
			ELSIF SafeInfo.Error THEN
				Status.ErrorCode	:= SafeInfo.StatusID;
				Status.ErrorState	:= Status.StControl;
				Status.StControl 	:= 9000;
			END_IF
			
		4610:
			IF SafeInfo.Done THEN
				SafeInfo.Execute		:= FALSE;
				
				IF SafeInfoPwCheck.PasswordEqual THEN
					Status.StControl	:= 4700;
				ELSE
					Status.ErrorState	:= Status.StControl;
					Status.StControl 	:= 9000;
				END_IF
				
			ELSIF SafeInfo.Error THEN
				Status.ErrorCode		:= SafeInfo.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		4700:	//Wait a complete read status
			RemoteCmdData.Command		:= safeCMD_STATUS;
			RemoteCmdData.Data			:= 0;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 4900;
			ELSIF RemoteControl.StatusID = safeERR_TIMEOUT THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 4710;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		4710:
			Status.StControl := 4700;
			
		4900:	//Download application
			DownloadApp.Execute			:= TRUE;
			IF DownloadApp.StatusID = ERR_FUB_BUSY THEN
				IF DownloadApp.UnlockRequired THEN
					Status.StControl 		:= 4910;
				END_IF
				
			ELSIF DownloadApp.StatusID <> ERR_FUB_ENABLE_FALSE AND DownloadApp.StatusID <> ERR_OK THEN
				Status.ErrorCode		:= DownloadApp.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		4910:	//Wait acknowledge
//			IF EDGEPOS(Cmd.UnlockSk) THEN
			Status.StControl 	:= 4920;
//			END_IF
			
		4920:	//Perform application download
			DownloadAppCmdData.Unlock 	:= 1;
			
			IF DownloadApp.StatusID = ERR_OK THEN
				Status.StControl 		:= 0;
			
			ELSIF DownloadApp.StatusID <> ERR_FUB_BUSY AND DownloadApp.StatusID <> ERR_FUB_ENABLE_FALSE THEN
				Status.ErrorCode		:= DownloadApp.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		7000:	//Format safe key
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_SK_FORMAT;
			RemoteControl.Execute		:= TRUE;
			
			IF EDGEPOS(RemoteControl.StatusID = safeERR_TIMEOUT) THEN
				RemoteControl.Execute	:= FALSE;
			ELSIF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		7200:	//Reset
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_RESET;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		7400:	//Clear data
			RemoteCmdData.Command		:= safeCMD_ENTER;
			RemoteCmdData.Data			:= safeCMD_CLEAR_DATA;
			RemoteControl.Execute		:= TRUE;
			
			IF RemoteControl.Done THEN
				RemoteControl.Execute	:= FALSE;
				Status.StControl 		:= 0;
			ELSIF RemoteControl.Error THEN
				Status.ErrorCode		:= RemoteControl.StatusID;
				Status.ErrorState		:= Status.StControl;
				Status.StControl 		:= 9000;
			END_IF
			
		9000:	//Error
			IF Cmd.Reset THEN
				Status.StControl := 0;
			END_IF
		
	END_CASE
	
	IF EDGEPOS(Cmd.Reset) THEN
		Status.ErrorCode 	:= 0;
		Status.ErrorState	:= 0;
	END_IF
	
	IF Cmd.EnableSafeDesigner AND Status.StControl = 50 THEN
		EnablePb := FALSE;
		
	ELSE
		RemoteControl();
		ReadSlx();
		ReadEpl();
		DownloadApp();
		IF SafeInfo.pCommandData <> 0 THEN
			SafeInfo();
		END_IF
		
		TON_ReadStatus.IN := Status.StControl = 50;
		TON_ReadStatus(PT := T#5S);
		
		CmdActive := Cmd.AckSk OR Cmd.AckUdid1 OR Cmd.AckUdid2 OR Cmd.AckUdid3 OR Cmd.AckUdid4 OR Cmd.AckUdidN OR Cmd.AckFw OR
				 		Cmd.Scan OR Cmd.Test OR Cmd.ChangePw OR Cmd.DownloadApp OR Cmd.SkFormat OR Cmd.SafeReset OR Cmd.Clear;
		
		IF (SafePlcModuleID = ID_X20SL8100 OR SafePlcModuleID = ID_X20SL8101) AND ReadEpl.status = 20925 THEN  //ERR_PLMGR_STATION_NOT_ACTIVE = 20925
			ErrComm	:= TRUE;
		ELSIF (SafePlcModuleID = ID_X20SLX910 OR SafePlcModuleID = ID_X20SLX402) AND (RemoteControl.StatusID = safeERR_TIMEOUT OR DownloadApp.StatusID = safeERR_TIMEOUT) THEN //safeERR_TIMEOUT = 36105
			ErrComm	:= TRUE;
		ELSE
			ErrComm := FALSE;
		END_IF
		
		EnablePb := NOT Cmd.AckSk AND NOT Cmd.AckUdid1 AND NOT Cmd.AckUdid2	AND NOT Cmd.AckUdid3 AND NOT Cmd.AckUdid4 AND NOT Cmd.AckUdidN AND
					NOT Cmd.AckFw AND NOT Cmd.Test AND NOT Cmd.Scan AND NOT Cmd.DownloadApp AND FirstReadStatusDone AND Status.StControl <= 800 AND
					brsmemcmp(ADR(Par.Password), ADR(PasswordBlank), SIZEOF(Par.Password)) <> 0 AND
					brsmemcmp(ADR(Par.Password), ADR(PasswordNull), SIZEOF(Par.Password)) <> 0;
					
		//Convert date and time to string
		DT_TO_DTStructure(SafeDateTime, 	ADR(DateTimeStruct));
		brsitoa		(DateTimeStruct.day, 	ADR(DateTimeTemp));
		Status.DateTime := DateTimeTemp;
		
		brsstrcat	(ADR(Status.DateTime), 	ADR('/'));
		brsitoa	(DateTimeStruct.month, 		ADR(DateTimeTemp));
		brsstrcat	(ADR(Status.DateTime), 	ADR(DateTimeTemp));
		
		brsstrcat	(ADR(Status.DateTime), 	ADR('/'));		
		brsitoa		(DateTimeStruct.year, 	ADR(DateTimeTemp));
		DateTimeTemp := RIGHT(DateTimeTemp,2);
		brsstrcat	(ADR(Status.DateTime), 	ADR(DateTimeTemp));
		
		brsstrcat	(ADR(Status.DateTime), 	ADR('  '));
		brsitoa		(DateTimeStruct.hour, 	ADR(DateTimeTemp));
		brsstrcat	(ADR(Status.DateTime), 	ADR(DateTimeTemp));
		
		brsstrcat	(ADR(Status.DateTime), 	ADR(':'));
		brsitoa		(DateTimeStruct.minute, ADR(DateTimeTemp));
		brsstrcat	(ADR(Status.DateTime), 	ADR(DateTimeTemp));
	END_IF
	
	Status.AckUdid1.Enable		:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 	AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 1;
	Status.AckUdid2.Enable		:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 	AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 2;
	Status.AckUdid3.Enable		:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 	AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 3;
	Status.AckUdid4.Enable		:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 	AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 4;
	Status.AckUdidN.Enable		:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 	AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches > 4;
	Status.AckFw.Enable			:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 	AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 0 AND RemoteControl.SafeLOGICStatus.NumberOfDifferentFirmware > 0;
	Status.AckSk.Enable			:= EnablePb AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 1 AND (RemoteControl.SafeLOGICStatus.Scanning = 0 	OR RemoteControl.SafeLOGICStatus.Scanning = 1 AND Status.Led.Fail = 2 AND Status.Led.Re <> 0);
	Status.Test.Enable			:= EnablePb AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND Status.OsState <> 0 AND NOT ErrComm;
	Status.Scan.Enable			:= EnablePb AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND Status.OsState <> 0 AND NOT ErrComm;
	Status.DownloadApp.Enable	:= EnablePb AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND NOT ErrComm;
	
	//Push buttons status
	Status.AckUdid1.Blink		:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 1;
	Status.AckUdid2.Blink		:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 2;
	Status.AckUdid3.Blink		:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 3;
	Status.AckUdid4.Blink		:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 4;
	Status.AckUdidN.Blink		:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches > 4;
	Status.AckFw.Blink			:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 0 AND RemoteControl.SafeLOGICStatus.Scanning = 0 AND RemoteControl.SafeLOGICStatus.NumberOfUDIDMismatches = 0 AND RemoteControl.SafeLOGICStatus.NumberOfDifferentFirmware > 0;
	Status.AckSk.Blink			:= FirstReadStatusDone AND RemoteControl.SafeLOGICStatus.SafeKEYChanged = 1 AND (RemoteControl.SafeLOGICStatus.Scanning = 0 OR RemoteControl.SafeLOGICStatus.Scanning = 1 AND Status.Led.Fail = 2 AND Status.Led.Re <> 0);
	Status.DownloadApp.Blink	:= Status.StControl >= 4000 AND Status.StControl < 5000;
	
	Status.Author				:= SafeProjectAuthor;
	Status.Crc					:= SafeCRC;
	Status.OsState				:= USINT_TO_UDINT(RemoteControl.SafeLOGICStatus.SafeOSState);
	Status.Status				:= RemoteControl.SafeLOGICStatus.Status;
	
END_FUNCTION_BLOCK

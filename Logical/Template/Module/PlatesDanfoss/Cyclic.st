
PROGRAM _CYCLIC
	//Configuration
	ACT_Config;
	ACT_Communication;
		
	
	//Module
	gModules[ModNum].Type					:= MODULE_TYPE_OTHER;
	gModules[ModNum].Status.BootModuleOk 	:= TRUE;
	
	brsmemcpy(ADR(MPlates.OldPar), ADR(MPlates.Par), SIZEOF(MPlates.Par));				//Copy mem for plates
		
	//FROM MPC TO PLC
	//Mapping of the input structure (from byte)
	SysSW.AutoAct					:= MPlates.In.SysSW.AUTO_ACTIVE;
	SysSW.SynAct					:= MPlates.In.SysSW.SYNC_ACTIVE;
	SysSW.JogAct					:= MPlates.In.SysSW.JOG_ACTIVE;
	SysSW.PosAbsAct					:= MPlates.In.SysSW.POS_ABS_ACTIVE;
	SysSW.PosRelAct					:= MPlates.In.SysSW.POS_REL_ACTIVE;
	SysSW.FirstHomeAct				:= MPlates.In.SysSW.FIRST_HOME_ACTIVE;
	SysSW.HomeMasterOk				:= MPlates.In.SysSW.HOME_MASTER_OK;
	SysSW.HomePlatesOk				:= MPlates.In.SysSW.HOME_PLATES_OK;
	SysSW.CamLoadOk					:= MPlates.In.SysSW.CAM_LOAD_OK;
	SysSW.ParLoadOk					:= MPlates.In.SysSW.PAR_LOAD_OK;
	SysSW.CamCalcFault				:= MPlates.In.SysSW.CAM_CALC_FAULT;
	SysSW.CameraLifeBitOk			:= MPlates.In.SysSW.CAMERA_LIFEBIT;
	SysSW.CameraUPDCommOk			:= MPlates.In.SysSW.CAMERA_UDP_COMMOK;
	SysSW.CameraAngleReadError		:= MPlates.In.SysSW.CAMERA_ANGLE_READ_ERR;
	SysSW.CameraTriggerInStatus		:= MPlates.In.SysSW.CAMERA_TRIGGER_INSTATUS;
	SysSW.CameraLifeBitInStatus		:= MPlates.In.SysSW.CAMERA_LIFEBIT_INSTATUS;
	SysSW.CameraDataReadyStatus		:= MPlates.In.SysSW.CAMERA_DATA_READY;
	SysSW.Warning					:= MPlates.In.SysSW.UDP_WARNING;
	SysSW.InitDone					:= MPlates.In.SysSW.INIT_DONE;
	SysSW.LifeBit					:= MPlates.In.SysSW.SW_LIFE_BIT;
	SysSW.Fault						:= MPlates.In.SysSW.FAULT;
		
	//Status word selection plate
	SelPlateSW.AutoAct				:= MPlates.In.SelPlateSW.0; 
	SelPlateSW.SynAct				:= MPlates.In.SelPlateSW.1;
	SelPlateSW.JogFwAct				:= MPlates.In.SelPlateSW.2;
	SelPlateSW.JogBwAct				:= MPlates.In.SelPlateSW.3;
	SelPlateSW.AbsPosDone			:= MPlates.In.SelPlateSW.4;
	SelPlateSW.RelPosDone			:= MPlates.In.SelPlateSW.5;
	SelPlateSW.FirstHomeDone		:= MPlates.In.SelPlateSW.6;
	SelPlateSW.PlatePosZeroDone		:= MPlates.In.SelPlateSW.7;
	SelPlateSW.PlateHomeOk			:= MPlates.In.SelPlateSW.8;
	SelPlateSW.Fault				:= MPlates.In.SelPlateSW.31;
	
	//FROM PLC TO DANFOSS
	//Mapping of the output structure (to byte)
	MPlates.Out.SysCW.AUTO_REQ				:= SysCW.AutoReq;
	MPlates.Out.SysCW.GATEWAY_PLC_RESTART	:= SysCW.GatewayRestart;
	MPlates.Out.SysCW.JOG_REQ				:= SysCW.JogReq;
	MPlates.Out.SysCW.POS_ABS_REQ			:= SysCW.PosAbsReq;
	MPlates.Out.SysCW.POS_REL_REQ			:= SysCW.PosRelReq;
	MPlates.Out.SysCW.FIRST_HOME_REQ		:= SysCW.FirstHomeModeReq;
	MPlates.Out.SysCW.HOME_MASTER_REQ		:= SysCW.HomeMasterReq;
	MPlates.Out.SysCW.HOME_PLATES_REQ		:= SysCW.HomePlatesReq;
	MPlates.Out.SysCW.CAM_LOAD_REQ			:= SysCW.CamLoadReq;
	MPlates.Out.SysCW.PAR_LOAD_REQ			:= SysCW.ParLoadReq;
	MPlates.Out.SysCW.OFFSET_EN_CAMERA		:= SysCW.OffsetEnCamera;
//	MPlates.Out.SysCW.29					:= SysCW.CameraComEn;
//	MPlates.Out.SysCW.29					:= SysCW.CameraAngleReadReq;
//	MPlates.Out.SysCW.29					:= SysCW.CameraAngleRTRead;
//	MPlates.Out.SysCW.18					:= SysCW.CameraDisableCntrl;
	MPlates.Out.SysCW.INIT_REQ				:= SysCW.InitReq;
	MPlates.Out.SysCW.CW_LIFE_BIT			:= SysCW.LifeBit;
	MPlates.Out.SysCW.PLATES_RESET			:= SysCW.Reset;
	
	
	//Control word selection plate
	MPlates.Out.SelPlateNum		:= Parameters.SelPlateNum;
	MPlates.Out.SelPlateCW.2	:= SelPlateCW.JogFwReq;
	MPlates.Out.SelPlateCW.3	:= SelPlateCW.JogBwReq;
	MPlates.Out.SelPlateCW.4	:= SelPlateCW.PosStart;
	MPlates.Out.SelPlateCW.5	:= SelPlateCW.FirstHomeSet;
	MPlates.Out.SelPlateCW.6	:= SelPlateCW.PlatePosZero;
	MPlates.Out.SelPlateCW.31	:= SelPlateCW.Reset;	

	//Send command to the gateway
	SysCW.GatewayRestart := RestartCmd;

	//Map I/O
	
	//X20DI6371
	diPlatesPowerOv			:= PlcInput.Input.1;
	diPlates24Ov			:= PlcInput.Input.2;
	
	CASE StCyclic OF
		0:	
			
			TCPSend;
			TCPOpen;
			TCPRec;
			TCPClose;
			TCPClient;
			
			TcpEnable	:= FALSE;					//Disable TCP/IP communication with gateway

			//If module is enabled, go on
			IF gModules[ModNum].Control.Enable THEN
				TcpEnable	:= TRUE;				//Enable TCP/IP communication with gateway
				StCyclic	:= 1;
			END_IF

		1:
			//Wait for powerlink communication with gateway
			IF EplCommOk THEN
				StCyclic	:= 5; //2;
			END_IF
				
		2:
			//If gateway is not in "ready for init" state, restart it
			IF MPlates.In.SysStateIdx <> 5 THEN
				RestartCmd	:= TRUE;
				StCyclic	:= 3;
			ELSE
				StCyclic	:= 5;
			END_IF

		3:
			//Wait for powerlink communication with gateway to go down
			IF NOT EplCommOk THEN
				RestartCmd	:= FALSE;
				StCyclic	:= 4;
			END_IF
				
		4:
			//Wait for gateway to be "ready for init"
			IF MPlates.In.SysStateIdx = 5 THEN
				StCyclic	:= 5;
			END_IF
			
		5:
			//Wait for communication ok
			IF TcpCommOk THEN
				StCyclic := 10;
			END_IF

		10:
			//Set_Danfoss_Plates
			//Aggiorno i valori del gateway per allinearli ai valori della ricetta in uso
			
			(*PARAMETERS MODIFICABLE ONLY ON THE CONFIG - DURING DEFINITION OF THE MACHINE*)
			MPlates.Par.PlateNr 					:= Parameters.PlateNum;			
			
			(*PARAMETERS DEFINE - ALWAYS THE SAME VALUE REGARDLESS OF THE MACHINE TYPE - THIS PARAMETERS MUST BE THE SAME !! 
			-------- > PROHIBITION TO MODIFICATION*)

			MPlates.Par.ScaleFactor 				:= 100;
			MPlates.Par.TuningType					:= Parameters.TuningType;
			MPlates.Par.OrientationSel 				:= HandlingConfig.Plates.OrientationSelection; // 0 = Without camera system ; 2 = With camera UDP comm 
			
			RestartReq		:= FALSE;
			StControl	:= 0;
			StCyclic	:= 20;
		
		20:
			ACT_Main;						//Main logic
			ACT_InputOuput;					//Input output custom code
			
			IF RestartReq THEN
				StCyclic := 0;
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

			//Reset the home done bit				
			IF gModules[ModNum].Control.HomeClear THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

			IF EDGENEG(gModules[ModNum].Control.PowerOn) THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF
		
	END_CASE
END_PROGRAM

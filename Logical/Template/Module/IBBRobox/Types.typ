(*da HeadNr a ForceNominal: "PLC->RBX  Block 1";
da MskConsPow a MskReqLoadPar: "PLC->RBX  Block 2";
da MskReqSavePar a SystemCW: "PLC->RBX  Block 3";
da MaxEPos a ForceLimit: "PLC->RBX  Block 4";
da CheckPosLimitLo a free5_6: "PLC->RBX  Block 5";
da free6_1 a free6_8: "PLC->RBX  Block 6".*)

TYPE
	t_RoboxOut : 	STRUCT 
		HeadNr : INT; (* Head number (1-31)*)
		MstEncType : INT; (* Master Encoder TYPE (0->virtual  1->physical enc)*)
		MstEncRes : DINT; (* Master Encoder Resolution*)
		MstEncDir : INT; (* Master Encoder Direction (0->positive  1->negative)*)
		MstPos : INT; (* Master Position (degrees) (forced value on request)*)
		MstEncComp : INT; (* Master Encoder Compensation (degrees)*)
		SelHead : INT; (* Head Selection FOR feedback parameters (1-31, 0->disabled)*)
		ManAccDec : DINT; (* manual acceleration/deceleration (mm/S^2)*)
		ManSpe : INT; (* manual speed (mm/S)*)
		HomeSpe : INT; (* homing speed (mm/S)*)
		PosManLin : INT; (* manual absolute target position (dmm)*)
		HomingPos : INT; (* LinearSlave[n] position on physical stroke (dmm) (PreQuo)*)
		StartPos : INT; (* parking MOVE position (dmm)*)
		ForceNominal : INT; (*Linear Slave force limit nominal value (N)*)
		MskConsPow : DINT; (* see r_MskConsPow*)
		MskReqPow : DINT; (* see r_MskReqPow*)
		MskInStop : DINT; (* see r_MskInStop*)
		MskReqMan : DINT; (* see r_MskReqMan*)
		MskJogP : DINT; (* see r_MskJogP*)
		MskJogM : DINT; (* see r_MskJogM*)
		MskStartManPos : DINT; (* see r_MskStartManPos*)
		MskReqLoadPar : DINT; (* see r_MskReqLoadPar*)
		MskReqSavePar : DINT; (* see r_MskReqSavePar*)
		MskResetHome : DINT; (* see r_MskResetHome*)
		MskReqHome : DINT; (* see r_MskReqHome*)
		MskReqAuto : DINT; (* see r_MskReqAuto*)
		MskForceCyc : DINT; (* see r_MskForceCyc*)
		MskPresAx : DINT; (* presence axes mask*)
		MskEnaCyc : DINT; (* see r_MskEnaCyc*)
		SystemCW : DINT; (* see r_SystemCW*)
		MaxEPos : INT; (* maximum following error (mm) (ser_thr)*)
		MstDegree1 : INT; (* master cycle position start inversion MOVE (degrees)*)
		PosInvLin : INT; (* inversion MOVE (with nominal torque) position (dmm)*)
		SpeInvLin : INT; (* inversion MOVE (with nominal torque) speed (mm/S)*)
		AccDecInvLin : DINT; (* inversion MOVE (with nominal torque) acceleration/deceleration (mm/S^2)*)
		TO_EndInvMove : INT; (* timeout after inversion MOVE (ms)*)
		PosBackLin : INT; (* back MOVE (with nominal torque) position (dmm)*)
		MstDegree2 : INT; (* master cycle position start checking MOVE (degrees)*)
		PosCheckLin : INT; (* checking MOVE (with reduced torque) position (dmm)*)
		TO_EndCheckMove : INT; (* timeout after checking MOVE (ms)*)
		SpeCheckLin : INT; (* checking MOVE (with reduced torque) speed (mm/S)*)
		AccDecCheckLin : DINT; (* checking MOVE (with reduced torque) acceleration/deceleration (mm/S^2)*)
		MstDegreeSafe : INT; (* master cycle position start check linear slave in park position (degrees)*)
		ForceLimit : INT; (* Linear Slave force LIMIT reduced value (N)*)
		CheckPosLimitLo : INT; (* checking MOVE good position range low LIMIT (mm)*)
		CheckPosLimitHi : INT; (* checking MOVE good position range high LIMIT (mm)*)
		CheckForceLimitLo : INT; (* free*)
		CheckForceLimitHi : INT; (* free*)
		CheckPosNoBottleThr : INT; (*checking move threshold (cp >=(rr_PosCheckLin - thr)) to detect no bottle (mm/10)*)
		MstDegree1Down : INT; (*master cycle position start Back move (degrees)*)
		free5_3 : DINT;
		free5_4 : DINT;
		free5_5 : DINT;
		free5_6 : DINT;
		free5_7 : DINT;
		free6_1 : DINT;
		free6_2 : DINT;
		free6_3 : DINT;
		free6_4 : DINT;
		free6_5 : DINT;
		free6_6 : DINT;
		free6_7 : DINT;
		free6_8 : DINT;
	END_STRUCT;
END_TYPE

(*da SystemSW a SwVersion: "RBX->PLC Block1";
	da MskInAlarm a MskHomeOK: "RBX->PLC Block2";
	da MskInPos a Aln_04: "RBX->PLC Block3";
	da MskLoadPending a MskSaveDone: "RBX->PLC  Block 4";
	da SelH_TDrivePWR a ECATNumberDrives: "RBX->PLC  Block 5"*)

TYPE
	t_RoboxIn : 	STRUCT 
		SystemSW : DINT; (* see r_SystemSW *)
		Aln_01 : DINT; (* alarm stack[1]*)
		Aln_02 : DINT; (* alarm stack[2]*)
		SelH_Alarm : DINT; (* selected head alarm*)
		SelH_Pos : INT; (* selected head actual position (mm)*)
		SelH_Force : INT; (* selected head actual force (N)*)
		SelH_MaxPosAuto : INT; (* selected head max position value (mm) in the last M_AUTO cycle*)
		SelH_MaxForceAuto : INT; (* selected head max torque   value (N)  in the last M_AUTO cycle*)
		SelH_CheckPos : INT; (* selected head actual checking move position (mm)*)
		SelH_TMot : INT; (* motor temperature degree*)
		SwVersion : DINT; (* application software release (vv.rr.bbbb)*)
		MskInAlarm : DINT; (* see r_MskInAlarm*)
		MskMisPow : DINT; (* see r_MskMisPow*)
		MskManual : DINT; (* see r_MskManual*)
		MskIdle : DINT; (* see r_MskIdle*)
		MskHome : DINT; (* see r_MskHome*)
		MskPosit : DINT; (* see r_MskPosit*)
		MskAuto : DINT; (* see r_MskAuto*)
		MskHomeOK : DINT; (* see r_MskHomeOK*)
		MskInPos : DINT; (* see r_MskInPos*)
		MskInvBotOk : DINT; (* see r_MskInvBotOk*)
		MskInvBotEmpty : DINT; (* see r_MskInvBotEmpty*)
		MskInvBotFull : DINT; (* see r_MskInvBotFull*)
		CntBotFault : DINT; (* bottle fault counter*)
		ActHead : DINT; (* Head Selection for feedback parameters (1-31, 0->disabled)*)
		Aln_03 : DINT; (* alarm stack[3]*)
		Aln_04 : DINT; (* alarm stack[4]*)
		MskLoadPending : DINT; (* richieste pendendi di caricamento parametri drive*)
		MskLoadRun : DINT; (* caricamento parametri drive in corso*)
		MskLoadErr : DINT; (* errore caricamento parametri drive*)
		MskLoadDone : DINT; (* caricamento parametri drive finiti anche se va in errore*)
		MskSavePending : DINT; (* richieste pendendi di salvataggio parametri drive*)
		MskSaveRun : DINT; (* salvataggio parametri drive in corso*)
		MskSaveErr : DINT; (* errore salvataggio parametri drive*)
		MskSaveDone : DINT; (* salvataggio parametri drive finiti anche se va in errore*)
		SelH_TDrivePWR : INT; (* drive power board temperature degree*)
		SelH_TDriveLogic : INT; (* logic board temperature degree*)
		SelH_CntBotOk : DINT; (*selected head Bottle inversion OK    counter (retentive)*)
		SelH_CntBotFault : DINT; (*selected head Bottle inversion fault counter (retentive)*)
		SelH_CntNoBot : DINT; (*selected head Bottle NOT present     counter (retentive)*)
		SelH_CntBotEmpty : DINT; (*selected head Bottle empty           counter (retentive)*)
		SelH_CntBotFull : DINT; (*selected head Bottle full            counter (retentive)*)
		MskInvBadConsec : DINT; (* mask of 3 bad inversion consecutive*)
		ECATNumberDrives : INT; (*number of ecat drives see from robox plc*)
	END_STRUCT;
END_TYPE

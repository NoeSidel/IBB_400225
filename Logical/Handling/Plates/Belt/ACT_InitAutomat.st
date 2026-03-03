(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: AxGeneric
 * File: ACT_InitAutomat.st
 ********************************************************************
 * Initialize automat
 ********************************************************************) 

ACTION ACT_InitAutomat: 
	MasterFactor	:= MasterGearIn;
	SlaveFactor		:= MasterGearOut;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	//Configure MpAxisCamSequencer
	//
	//Configure automat
	AxisCamPar.Configuration.MaxMasterVelocity 	:= 6000;

	//State 0
	AxisCamPar.Configuration.State[0].Event[0].Type				:= ncST_END;
	AxisCamPar.Configuration.State[0].Event[0].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[0].Event[0].NextState		:= CAM_ENGAGE;

	//State 2 - compensation
	//Compensation
	AxisCamPar.Configuration.State[CAM_ENGAGE].CompMode 			:= ncV_COMP_A_CYC;
	AxisCamPar.Configuration.State[CAM_ENGAGE].ExtendedCompLimits	:= ncON;
	AxisCamPar.Configuration.State[CAM_ENGAGE].MaxSlaveAccelComp1	:= MoveAccDec;
	AxisCamPar.Configuration.State[CAM_ENGAGE].MaxSlaveAccelComp2	:= AxisCamPar.Configuration.State[CAM_ENGAGE].MaxSlaveAccelComp1;
	AxisCamPar.Configuration.State[CAM_ENGAGE].SlaveCompJoltTime	:= 1;
	//Curve
	AxisCamPar.Configuration.State[CAM_ENGAGE].CamProfileIndex		:= 16#FFFE;
	AxisCamPar.Configuration.State[CAM_ENGAGE].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_ENGAGE].SlaveFactor			:= SlaveFactor;
	//Events
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[0].Type		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[0].Attribute	:= ncST_END;
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[0].NextState	:= CAM_RUN;


	//State 3 - run
	//Compensation
	AxisCamPar.Configuration.State[CAM_RUN].CompMode 				:= ncOFF;
	//Curve
	AxisCamPar.Configuration.State[CAM_RUN].CamProfileIndex			:= 16#FFFF;
	AxisCamPar.Configuration.State[CAM_RUN].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_RUN].SlaveFactor				:= SlaveFactor;
	//Events
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Type			:= ncSIGNAL2;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Attribute		:= ncAT_ONCE;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Action			:= 1;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].NextState		:= CAM_ENGAGE;

	AxisCamPar.Configuration.State[CAM_RUN].Event[1].Type			:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[1].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[1].NextState		:= CAM_RUN;

	AxisCamPar.Deceleration := MoveAccDec;														//Deceleration used to leave automat on error

	AxisCamPar.Recovery.Mode 			:= RecoveryMode;
	AxisCamPar.Recovery.Velocity 		:= MoveSpeed;
	AxisCamPar.Recovery.Acceleration 	:= MoveAccDec;
	AxisCamPar.Recovery.ToleranceWindow := RecoveryWindow;

	//Offset
	AxisCamPar.OffsetShift.Mode				:= mpAXIS_SHIFT_MODE_ABS;
	AxisCamPar.OffsetShift.ApplicationMode	:= mpAXIS_SHIFT_TIME_BASE;
	AxisCamPar.OffsetShift.Velocity			:= MoveSpeed;
	AxisCamPar.OffsetShift.Acceleration		:= MoveAccDec;
	
	//Phasing
	AxisCamPar.PhaseShift.Mode				:= mpAXIS_SHIFT_MODE_ABS;
	AxisCamPar.PhaseShift.ApplicationMode	:= mpAXIS_SHIFT_TIME_BASE;
	AxisCamPar.PhaseShift.Velocity			:= MoveSpeed;
	AxisCamPar.PhaseShift.Acceleration		:= MoveAccDec;
	
	END_ACTION
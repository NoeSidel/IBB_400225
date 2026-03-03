(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: AxGeneric
 * File: ACT_InitAutomat.st
 ********************************************************************
 * Initialize automat
 ********************************************************************) 

ACTION ACT_InitAutomat: 
	//We assume that master period = slave period = axis period
	//We assume that master factor = slave factor = axis factor
	
	//Run cam has a master lenght equal to master period
	
	MasterFactor	:= Parameters.MasterPeriod * AxisFactor / MasterGearOut;
	SlaveFactor		:= AxisPeriod * AxisFactor / MasterGearIn;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	//Configure MpAxisCamSequencer
	//
	//Configure automat
	AxisCamPar.Configuration.StartState 		:= CAM_RUN;
	AxisCamPar.Configuration.MaxMasterVelocity 	:= 6000;

	//State 0
	AxisCamPar.Configuration.State[0].Event[0].Type					:= ncST_END;
	AxisCamPar.Configuration.State[0].Event[0].Attribute			:= ncST_END;
	AxisCamPar.Configuration.State[0].Event[0].NextState			:= CAM_RUN;

	//State 3 - run
	//Compensation
	AxisCamPar.Configuration.State[CAM_RUN].CompMode 				:= ncOFF;
	//Curve
	AxisCamPar.Configuration.State[CAM_RUN].CamProfileIndex			:= 16#FFFF;
	AxisCamPar.Configuration.State[CAM_RUN].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_RUN].SlaveFactor				:= SlaveFactor;
	//Events
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Type			:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].NextState		:= CAM_RUN;

	AxisCamPar.Deceleration := EmergencyDec;														//Deceleration used to leave automat on error

	//Recovery
	AxisCamPar.Recovery.Mode 				:= RecoveryMode;
	AxisCamPar.Recovery.Velocity 			:= MoveSpeed;
	AxisCamPar.Recovery.Acceleration 		:= MoveAccDec;
	AxisCamPar.Recovery.ToleranceWindow 	:= RecoveryWindow;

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
(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: AxWorm
 * File: ACT_InitAutomat.st
 ********************************************************************
 * Initialize automat
 ********************************************************************) 

ACTION ACT_InitAutomat: 
	//We assume that master period = slave period = axis period
	//We assume that master factor = slave factor = axis factor
	
	//Every cam has a master period equal axis master period
	
	MasterFactor	:= Parameters.MasterPeriod * AxisFactor / MasterGearOut;
	SlaveFactor		:= AxisPeriod * AxisFactor / MasterGearIn;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	//Configure MpAxisCamSequencer
	//
	//Configure automat
	AxisCamPar.Configuration.StartState 		:= 1;
	AxisCamPar.Configuration.MaxMasterVelocity 	:= 6000;

	//State 0
	AxisCamPar.Configuration.State[0].Event[0].Type					:= ncST_END;
	AxisCamPar.Configuration.State[0].Event[0].Attribute			:= ncST_END;
	AxisCamPar.Configuration.State[0].Event[0].NextState			:= CAM_STOP;

	//State 1 - stop
	//Compensation
	AxisCamPar.Configuration.State[CAM_STOP].CompMode 				:= ncOFF;
	//Curve
	AxisCamPar.Configuration.State[CAM_STOP].CamProfileIndex		:= 16#FFFF;
	AxisCamPar.Configuration.State[CAM_STOP].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_STOP].SlaveFactor			:= 0;
	//Events
	AxisCamPar.Configuration.State[CAM_STOP].Event[0].Type			:= ncSIGNAL1;
	AxisCamPar.Configuration.State[CAM_STOP].Event[0].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_STOP].Event[0].NextState		:= CAM_ENGAGE;
			
	AxisCamPar.Configuration.State[CAM_STOP].Event[1].Type			:= ncST_END;
	AxisCamPar.Configuration.State[CAM_STOP].Event[1].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_STOP].Event[1].NextState		:= CAM_STOP;

	//State 2 - engage
	//Compensation
	AxisCamPar.Configuration.State[CAM_ENGAGE].CompMode 			:= ncOFF;
	//Curve
	AxisCamPar.Configuration.State[CAM_ENGAGE].CamProfileIndex		:= CAM_ENGAGE+5;
	AxisCamPar.Configuration.State[CAM_ENGAGE].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_ENGAGE].SlaveFactor			:= REAL_TO_DINT(SlaveFactor / CamAccM);
	//Events
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[0].Type		:= ncSIGNAL4;
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[0].Attribute	:= ncST_END;
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[0].NextState	:= CAM_DISENGAGE;

	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[1].Type		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[1].Attribute	:= ncST_END;
	AxisCamPar.Configuration.State[CAM_ENGAGE].Event[1].NextState	:= CAM_RUN;


	//State 3 - run
	//Compensation
	AxisCamPar.Configuration.State[CAM_RUN].CompMode 				:= ncOFF;
	//Curve
	AxisCamPar.Configuration.State[CAM_RUN].CamProfileIndex			:= 16#FFFF;
	AxisCamPar.Configuration.State[CAM_RUN].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_RUN].SlaveFactor				:= SlaveFactor;
	//Events
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Type			:= ncSIGNAL4;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[0].NextState		:= CAM_DISENGAGE;

	AxisCamPar.Configuration.State[CAM_RUN].Event[1].Type			:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[1].Attribute		:= ncST_END;
	AxisCamPar.Configuration.State[CAM_RUN].Event[1].NextState		:= CAM_RUN;


	//State 4 - disengage
	//Compensation
	AxisCamPar.Configuration.State[CAM_DISENGAGE].CompMode 				:= ncOFF;
	//Curve
	AxisCamPar.Configuration.State[CAM_DISENGAGE].CamProfileIndex		:= CAM_DISENGAGE+5;
	AxisCamPar.Configuration.State[CAM_DISENGAGE].MasterFactor			:= MasterFactor;
	AxisCamPar.Configuration.State[CAM_DISENGAGE].SlaveFactor			:= SlaveFactor - AxisCamPar.Configuration.State[CAM_ENGAGE].SlaveFactor;
	//Events
	AxisCamPar.Configuration.State[CAM_DISENGAGE].Event[0].Type			:= ncSIGNAL1;
	AxisCamPar.Configuration.State[CAM_DISENGAGE].Event[0].Attribute	:= ncST_END;
	AxisCamPar.Configuration.State[CAM_DISENGAGE].Event[0].NextState	:= CAM_ENGAGE;
			
	AxisCamPar.Configuration.State[CAM_DISENGAGE].Event[1].Type			:= ncST_END;
	AxisCamPar.Configuration.State[CAM_DISENGAGE].Event[1].Attribute	:= ncST_END;
	AxisCamPar.Configuration.State[CAM_DISENGAGE].Event[1].NextState	:= CAM_STOP;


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
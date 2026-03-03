
TYPE
	t_RollRemoteInterface : 	STRUCT 
		Status : t_RollStatusInterface;
		Cmd : t_RollCommandInterface;
	END_STRUCT;
	t_RollStatusInterface : 	STRUCT 
		VacPumpCmd : BOOL; (*0 - Vacuum pump command*)
		FumesExtractorCmd : BOOL; (*1 - Glue fumes extractor command*)
		Bool2 : BOOL; (*2 - Spare*)
		Bool3 : BOOL; (*3 - Spare*)
		ReadyForChangeA : BOOL; (*4 - Reel A is ready for change*)
		ReadyForChangeB : BOOL; (*5 - Reel B is ready for change*)
		ChangeoverDone : BOOL; (*6 - Reel changeover done*)
		FlagMode : BOOL; (*7 - Application mode (0 - pad to pad, 1 - flag)*)
		CarouselAngle : UINT; (*Carousel labeling angle [deg x 100]*)
		MotorData : t_MotorDataCollection; (*Motor data*)
		HeatingData : t_RollHeatingDataCollection; (*Heating data*)
		VacuumData : t_RollVacuumDataCollection; (*Vacuum data*)
	END_STRUCT;
	t_RollCommandInterface : 	STRUCT 
		VacPumpOk : BOOL; (*0 - Vacuum pump - running*)
		VacPumpOv : BOOL; (*1 - Vacuum pump - overload*)
		VacPumpTempOutOfRange : BOOL; (*2 - Vacuum pump - temperature sensor out of range*)
		VacPumpSwitchFbk : BOOL; (*3 - Vacuum pump - disconnector switch feedback*)
		FumesExtractorOv : BOOL; (*4 - Glue fumes extractor fan - overload*)
		HeatStart : BOOL; (*5 - Turn on heating*)
		ChangeoverCmd : BOOL; (*6 - Execute reel changeover*)
		Bool7 : BOOL; (*7 - Spare*)
		VacPumpTemp : INT; (*0 - Vacuum pump exhaust actual temperature [°C]*)
		Int1 : INT; (*1 - Spare*)
		Real0 : REAL; (*0 - Spare*)
		Real1 : REAL; (*1 - Spare*)
		LabelToApply : UINT; (*Labels to apply before end of production*)
	END_STRUCT;
END_TYPE

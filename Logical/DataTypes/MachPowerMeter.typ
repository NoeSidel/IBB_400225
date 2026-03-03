
TYPE
	t_MachPowerMeter : 	STRUCT 
		TotalActivePower : REAL; (*Total active power (W)*)
		AverageCurrent : REAL; (*Average current (A)*)
		CurrentPhase1 : REAL; (*Actual current phase 1 (A)*)
		CurrentPhase2 : REAL; (*Actual current phase 2 (A)*)
		CurrentPhase3 : REAL; (*Actual current phase 3 (A)*)
		Voltage12 : REAL; (*Actual voltage phase 1-2 (V)*)
		Voltage23 : REAL; (*Actual voltage phase 2-3 (V)*)
		Voltage31 : REAL; (*Actual voltage phase 3-1 (V)*)
	END_STRUCT;
END_TYPE

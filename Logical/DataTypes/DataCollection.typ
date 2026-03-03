(*Common*)

TYPE
	t_MotorDataCollection : 	STRUCT  (*Collection of motor data*)
		PowerSupplyEnergy : MC_POWERDATA_REF;
		Motor : ARRAY[1..28]OF t_MotorData;
	END_STRUCT;
END_TYPE

(*Roll*)

TYPE
	t_RollHeatingDataCollection : 	STRUCT  (*Collection of roll heating data*)
		GlueChannel : REAL; (*Glue channel temperature [°C]*)
	END_STRUCT;
	t_RollVacuumDataCollection : 	STRUCT  (*Collection of roll vacuum data*)
		VacPumpTemp : REAL; (*Vacuum pump temperature [°C]*)
	END_STRUCT;
END_TYPE

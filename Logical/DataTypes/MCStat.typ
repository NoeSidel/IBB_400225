
TYPE
	t_MCStatistics : 	STRUCT 
		Infeed : t_StatsCountComplex; (*Bottles entered the machine*)
		Bottle : t_StatsCountComplex; (*Bottles produced by the machine*)
		BottlesLost : t_StatsCountComplex; (*Bottles lost in carousel*)
		Reject : t_StatsCountComplex; (*Bottles rejected by the machine*)
		RejectLabelCheck : t_StatsCountComplex; (*Bottles rejected due to bad label*)
		RejectManual : t_StatsCountComplex; (*Bottles rejected manually*)
		RejectGroup : t_StatsCountComplex; (*Bottles rejected due to group fault*)
		RejectHole : t_StatsCountComplex; (*Bottles rejected due to hole*)
		RejectIbb : t_StatsCountComplex; (*Bottles rejected due to bad inversion (IBB)*)
		RejectPyrometer : t_StatsCountComplex; (*Bottles rejected due to bad code*)
		RejectExt : t_StatsCountComplex; (*Bottles rejected by external*)
		Eit : t_MCStatPriorityReject; (*Reject counters for EIT*)
		PowerMeter : t_StatsCountComplex; (*Cumulative total active power (kWh)*)
		FlowMeter : t_StatsCountComplex; (*Cumulative air consumption (Nm3)*)
		MachineTime : t_StatsCountTime; (*Machine working time*)
		ProductionTime : t_StatsCountTime; (*Machine production time*)
		RecipeCount : ARRAY[0..99]OF t_StatsCountSimple; (*Bottles produced with each recipe. 0 = recipe in edit*)
		DataValid : BOOL; (*Data is valid*)
	END_STRUCT;
	t_MCStatPriorityReject : 	STRUCT 
		RejectLabelCheck : t_StatsCountComplex; (*Bottles rejected due to bad label*)
		RejectManual : t_StatsCountComplex; (*Bottles rejected manually*)
		RejectGroup : t_StatsCountComplex; (*Bottles rejected due to group fault*)
		RejectHole : t_StatsCountComplex; (*Bottles rejected due to hole*)
	END_STRUCT;
END_TYPE

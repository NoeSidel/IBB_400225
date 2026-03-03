
TYPE
	t_StatsCountSimple : 	STRUCT 
		Enable : BOOL := TRUE; (*Enable the counter*)
		ResetTot : BOOL; (*Reset total counter*)
		Tot : UDINT; (*Total counter*)
	END_STRUCT;
	t_StatsCountComplex : 	STRUCT 
		Enable : BOOL := TRUE; (*Enable the counter*)
		ResetTot : BOOL; (*Reset total counter*)
		ResetPartial : BOOL; (*Reset partial counter*)
		Tot : UDINT; (*Total counter*)
		Partial : UDINT; (*Partial counter*)
	END_STRUCT;
	t_StatsParameters : 	STRUCT 
		Enable : BOOL := TRUE; (*Enable the counter*)
		ResetTot : BOOL; (*Reset total counter*)
		ResetPartial : BOOL; (*Reset partial counter*)
		RotTot : UDINT; (*Total counter rotations*)
		RotPartial : UDINT; (*Partial counter rotations*)
		Hours : UDINT;
		Minutes : UDINT;
		Sec : UDINT;
	END_STRUCT;
	t_StatsCountTime : 	STRUCT 
		Enable : BOOL := TRUE; (*Enable the counter*)
		ResetTot : BOOL; (*Reset total counter*)
		ResetPartial : BOOL; (*Reset partial counter*)
		Tot : UDINT; (*Total counter - minutes*)
		TotHours : UDINT; (*Total counter - hours*)
		Partial : UDINT; (*Partial counter - minutes*)
		PartialHours : UDINT; (*Partial counter - hours*)
	END_STRUCT;
END_TYPE

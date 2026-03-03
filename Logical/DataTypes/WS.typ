
TYPE
	t_Weihenstephan : 	STRUCT 
		CurMode : USINT; (*Operating mode*)
		CurProg : USINT; (*Program*)
		CurState : UINT; (*Operating state*)
		NoticeOfFailure : DINT; (*Alarm that stop the production*)
		SetMachSpeed : REAL; (*Set machine speed (bpm)*)
		CurMachSpeed : REAL; (*Current machine speed (bpm)*)
		Count : t_EITCount; (*Counter*)
		Measure : t_EITMeasure; (*Measure*)
	END_STRUCT;
END_TYPE

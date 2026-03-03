
TYPE
	t_OMAC : 	STRUCT  (*Structure OMAC*)
		Status : t_PMLs; (*Pack ML status*)
		Command : t_PMLc; (*Pack ML control*)
		Admin : t_PMLa; (*Pack ML admin*)
	END_STRUCT;
	t_PMLa : 	STRUCT  (*Structure admin*)
		Alarm : t_Alarm; (*First alarm *)
	END_STRUCT;
	t_PMLc : 	STRUCT  (*Structure control*)
		New_Member : USINT;
	END_STRUCT;
	t_PMLs : 	STRUCT  (*Structure status*)
		UnitModeCurrent : UDINT; (*Unit mode current*)
		StateCurrent : UDINT; (*State current*)
	END_STRUCT;
END_TYPE

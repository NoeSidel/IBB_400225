
TYPE
	t_GatewayPlcInput : 	STRUCT 
		Input : BYTE; (*X20DI6371 - input*)
		Spare0 : BYTE; (*Spare*)
		Spare1 : UINT; (*Spare*)
	END_STRUCT;
	t_GatewayPlcOutput : 	STRUCT 
		Spare0 : BYTE; (*Spare*)
		Spare1 : BYTE; (*Spare*)
		Spare2 : INT; (*Spare*)
		Spare3 : UDINT; (*Spare*)
	END_STRUCT;
END_TYPE

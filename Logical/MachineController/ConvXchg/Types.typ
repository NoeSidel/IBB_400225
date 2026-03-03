(*Conveyor communication*)
(*TCP IP*)

TYPE
	t_TcpOutConv : 	STRUCT 
		Bool : ARRAY[0..3]OF BYTE;
		Int : ARRAY[0..2]OF INT;
	END_STRUCT;
	t_TcpInConv : 	STRUCT 
		Bool : ARRAY[0..3]OF BYTE;
		Int : ARRAY[0..2]OF INT;
	END_STRUCT;
END_TYPE

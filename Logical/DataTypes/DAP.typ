(*Data Accuracy Project*)

TYPE
	t_DapAdminTag : 	STRUCT 
		Parameter : ARRAY[1..10]OF t_Descriptor; (*DAP - Machine parameters*)
		StopReason : t_DapAlarm; (*DAP - Alarm captured during an abort, held, suspended or stop event*)
		ModeCumulativeTime : ARRAY[0..31]OF DINT; (*DAP - Cumulative amount of time in any defined unit mode [s]*)
		StateCumulativeTime : ARRAY[0..31,0..17]OF DINT; (*DAP - Cumulative amount of time in any defined state in any particular mode [s]*)
		ProdConsumedCount : ARRAY[1..10]OF t_DapProductCount; (*DAP - Number materials used/consumed*)
		ProdProcessedCount : ARRAY[1..10]OF t_DapProductCount; (*DAP - Number of total products processed (good or defective)*)
		ProdDefectiveCount : ARRAY[1..10]OF t_DapProductCount; (*DAP - Number of products rejected or defective*)
	END_STRUCT;
	t_DapAlarm : 	STRUCT 
		ID : DINT; (*DAP - OMAC: ID if the alarm*)
		Value : DINT; (*DAP - OMAC: Value of the alarm, used with ID*)
	END_STRUCT;
	t_DapCommandTag : 	STRUCT 
		UnitMode : DINT; (*DAP - Unit Mode Target*)
		UnitModeChangeRequest : BOOL; (*DAP - Request Unit Mode Change*)
		MachSpeed : REAL; (*DAP - Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		CntrlCmd : t_PackMLStateCommand; (*DAP - Control Command*)
		CmdChangeRequest : BOOL; (*DAP - State Change Request*)
	END_STRUCT;
	t_DapDescriptor : 	STRUCT 
		ID : DINT; (*DAP - ID value*)
		Name : STRING[80]; (*DAP - Name*)
		Unit : STRING[10]; (*DAP - Unit of measure*)
		Value : REAL; (*DAP - Value*)
		ValueString : STRING[80]; (*DAP - Value string*)
	END_STRUCT;
	t_DapPML : 	STRUCT 
		Command : t_DapCommandTag; (*DAP - Command tag*)
		Status : t_DapStatusTag; (*DAP - Status tag*)
		Admin : t_DapAdminTag; (*DAP - Admin tag*)
		CloseGate : BOOL; (*DAP - Close gate signal*)
		StopBit : BOOL; (*DAP - Stop bit signal*)
	END_STRUCT;
	t_DapProductCount : 	STRUCT 
		ID : DINT; (*DAP - ID value*)
		Name : STRING[80]; (*DAP - Name*)
		Unit : STRING[10]; (*DAP - Unit of measure*)
		Count : DINT; (*DAP - Counter*)
		AccCount : DINT; (*DAP - Accumulative counter*)
	END_STRUCT;
	t_DapStatusParameter : 	STRUCT 
		ID : DINT; (*DAP - ID value*)
		Name : STRING[80]; (*DAP - Name*)
		Unit : STRING[10]; (*DAP - Unit of measure*)
		Value : BOOL; (*DAP - Value*)
	END_STRUCT;
	t_DapStatusProduct : 	STRUCT 
		ProductID : DINT; (*DAP - Product in current use*)
		ProcessVariables : ARRAY[1..31]OF t_DapDescriptor; (*DAP - Process variables*)
	END_STRUCT;
	t_DapStatusTag : 	STRUCT 
		UnitModeCurrent : DINT := MODE_AUTO; (*DAP - Unit Mode in current use*)
		StateCurrent : DINT := ABORTED; (*DAP - Current State*)
		MachSpeed : REAL; (*DAP - Set Point of Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		CurMachSpeed : REAL; (*DAP - Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		EquipmentInterlock : t_StatusEquimentInterlock; (*DAP - Reason of suspended state*)
		Parameter : ARRAY[1..31]OF t_DapStatusParameter; (*DAP - Parameter*)
		Product : ARRAY[1..1]OF t_DapStatusProduct; (*DAP - Product*)
	END_STRUCT;
END_TYPE

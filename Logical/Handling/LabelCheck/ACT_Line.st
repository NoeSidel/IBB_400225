
ACTION ACT_Line:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Generic inspector connected to conveyors - external
	//
	
	LabelCheckFault			:= FALSE;
	LabelCheckWarning		:= gHandlingInterface.Command.LineInspectorFault;
	LabelCheckConsecutive	:= FALSE;
	
END_ACTION

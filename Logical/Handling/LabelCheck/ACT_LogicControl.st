
ACTION ACT_LogicControl: 

	//////////////////////////////////////////////////////////////////////////////
	//
	// Logic & Control
	//
	
	LabelCheckWarning		:= FALSE;
	LabelCheckFault			:= NOT diLabelCheckReady;
	LabelCheckConsecutive	:= diLabelCheckWarning;
	
	doLabelCheckReset		:= HandlingAlarmReset;

END_ACTION

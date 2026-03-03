
TYPE
	t_HandlingRemoteInterface : 	STRUCT 
		Status : t_HandlingStatusInterface;
		Command : t_HandlingCommandInterface;
	END_STRUCT;
	t_HandlingStatusInterface : 	STRUCT 
		BypassMode : BOOL; (*Bypass mode is enabled*)
		BypassWorm : BOOL; (*Bypass worm when in bypass mode*)
		ConvSpeedOk : BOOL; (*Internal conveyors speed ok*)
		IBB : BOOL; (*IBB*)
		DoorHandlingSide : BOOL; (*At least one door is open on handling side*)
		DoorFaulty : BOOL; (*At least one door is faulty*)
		DoorConfirmed : BOOL; (*At least one door is unlocked, closed and confirmed*)
		DoorNotConfirmed : BOOL; (*At least one door is waiting for confirmation*)
		LabelCheck : BOOL; (*Label check optional present*)
		MaxJogSpeed : UDINT; (*Machine max jog speed due to belt (bph)*)
		BottleDiameter : UINT; (*Bottle diameter (mm)*)
		pMotorData : UDINT; (*Pointer to motor data*)
	END_STRUCT;
	t_HandlingCommandInterface : 	STRUCT 
		CloseInfeed : BOOL; (*Close infeed - Handling*)
		GateAutoMode : BOOL; (*Gate in automatic mode*)
		Freeze : BOOL; (*Freeze machine*)
		Complete : BOOL; (*Complete*)
		LineInspectorFault : BOOL; (*Line inspector fault*)
		LineCoderFault : BOOL; (*Line coder fault*)
		EmergencyOnCombi : BOOL; (*Emergency pressed on combi*)
		RampAcc : REAL; (*Acceleration ramp*)
		RampDec : REAL; (*Deceleration ramp*)
		LayoutMotion : UINT; (*Machine layout*)
	END_STRUCT;
END_TYPE

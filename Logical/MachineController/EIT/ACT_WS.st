
ACTION ACT_WS:
		
	
	//////////////////////////////////////////////////////////////////////////////
	//
	//	VAR_WS (Weihenstephan)
	//
	
	VAR_WS.NoticeOfFailure						:= VAR_EIT.Reason;
	VAR_WS.SetMachSpeed							:= VAR_EIT.SetSpeed;
	VAR_WS.CurMachSpeed							:= VAR_EIT.ProductionSpeed;
		
	//Labeller Count
	VAR_WS.Count.BottleOut						:= MCStats.Bottle.Tot;						//Number of bottle labeled
	VAR_WS.Count.PowerMeter						:= MCStats.PowerMeter.Tot;					//Cumulative total active power (kWh)
	VAR_WS.Count.FlowMeter						:= MCStats.FlowMeter.Tot;					//Cumulative compressed air flow (Nm3)
	
	//Measure
	VAR_WS.Measure.PressureInfeed				:= MCHmi.ActPressure;						//Pressure infeed of the machine (mBar)
	VAR_WS.Measure.PowerMeter					:= UDINT_TO_UINT(MCHmi.ActPower / 1000);	//Instantaneous total active power (kW)
	VAR_WS.Measure.FlowMeter					:= UDINT_TO_UINT(MCHmi.ActAirFlow);			//Instantaneous compressed air flow (Nm3/h)
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Machine state
	//
	CASE gMM[MC].Status.StateCurrent OF
					
		ABORTED:		//PackML State 9
			IF VAR_EIT.Reason = 200008 OR VAR_EIT.Reason = 200010 OR VAR_EIT.Reason = 200012 THEN
				VAR_WS.CurState 	:= WS_EMERGENCY_STOP;
			ELSIF VAR_EIT.Reason = 209008 THEN
				VAR_WS.CurState 	:= WS_EXTERNAL_FAILURE;
			ELSE
				VAR_WS.CurState 	:= WS_EQUIPMENT_FAILURE;
			END_IF
					
		CLEARING:		//PackML State 1
					
					
		STOPPED:		//PackML State 2
			VAR_WS.CurState			:= WS_STOPPED;
								
		RESETTING:		//PackML State 15			
			
			
		IDLE:			//PackML State 4
			VAR_WS.CurState 		:= WS_IDLE;
					
		STARTING:		//PackML State 3
			VAR_WS.CurState			:= WS_STARTING;	
								
		EXECUTE:		//PackML State 6
			VAR_WS.CurState 		:= WS_OPERATING;
							
		HOLDING:		//PackML State 10
			VAR_WS.CurState 		:= WS_HOLDING;
												
		HELD:			//PackML State 11
			VAR_WS.CurState 		:= WS_HELD;
			
		UNHOLDING:		//PackML State 12
			
					
		SUSPENDING:		//PackML State 13
			
					
		SUSPENDED:		//PackML State 5
			IF gMM[MC].Status.EquipmentInterlock.Starved OR gMM[HANDLING].Status.EquipmentInterlock.Starved THEN
				VAR_WS.CurState 	:= WS_LACK;
			ELSIF gMM[MC].Status.EquipmentInterlock.Blocked OR gMM[HANDLING].Status.EquipmentInterlock.Blocked THEN
				VAR_WS.CurState	 	:= WS_TAILBACK;
			ELSE
				VAR_WS.CurState 	:= WS_PREPARED;
			END_IF
			
		UNSUSPENDING:	//PackML State 14
			
					
		COMPLETING:		//PackML State 16
			VAR_WS.CurState 		:= WS_STOPPING;
					
		COMPLETE:		//PackML State 17
			VAR_WS.CurState			:= WS_STOPPED;
					
		ABORTING:		//PackML State 8
			VAR_WS.CurState 		:= WS_ABORTING;
						
		STOPPING:		//PackML State 7
			VAR_WS.CurState 		:= WS_STOPPING;
						
		ELSE
			VAR_WS.CurState 		:= 0;
					
	END_CASE
			
	//////////////////////////////////////////////////////////////////////////////
	//
	// Machine program
	//
	IF gMM[MC].Status.UnitModeCurrent = MODE_MANUAL OR gMM[MC].Status.UnitModeCurrent = MODE_TEST OR 
		gMM[MC].Status.UnitModeCurrent = MODE_JOG THEN
				
		VAR_WS.CurProg 		:= WS_PROG_MAINTENANCE;
			
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND 
		(gMM[MC].Status.StateCurrent = COMPLETING OR gMM[MC].Status.StateCurrent = COMPLETE) THEN
			
		VAR_WS.CurProg 		:= WS_PROG_RUN_DOWN;
				
	ELSE
		VAR_WS.CurProg 		:= WS_PROG_PRODUCTION;
	END_IF		
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Machine mode
	//
	IF NOT gMM[MC].Status.InitDone THEN
		VAR_WS.CurMode 		:= WS_MODE_OFF;
			
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_AUTO THEN
		VAR_WS.CurMode 		:= WS_MODE_AUTO;
			
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_JOG OR gMM[MC].Status.UnitModeCurrent = MODE_TEST THEN
		VAR_WS.CurMode 		:= WS_MODE_SEMI_AUTO;
			
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_MANUAL THEN
		VAR_WS.CurMode 		:= WS_MODE_MANUAL;
			
	ELSE
		VAR_WS.CurMode 		:= WS_MODE_AUTO;
	END_IF
	
	
	
END_ACTION
(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML
 * File: ACT_AlarmManager.st
 ********************************************************************
 * Alarm manager for Macro Module
 ********************************************************************) 

ACTION ACT_AlarmManager: 
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Initialize alarm ID
	//
	IF OldMacroNum <> MacroNum AND PackML.Status.FileManager.InitDone THEN
		OldMacroNum	:= MacroNum;
		
		FOR i := 0 TO MAX_ALARM DO
			PackML.Admin.Alarm[i].ID	:= 20 * 10000 + OldMacroNum * 1000 + i;
		END_FOR
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Alarm manager
	//
	
	PackML.Admin.TotalAlarm.Abort 		:= FALSE;
	PackML.Admin.TotalAlarm.Stop		:= FALSE;
	PackML.Admin.TotalAlarm.Complete	:= FALSE;
	PackML.Admin.TotalAlarm.Hold		:= FALSE;
	PackML.Admin.TotalAlarm.Suspend		:= FALSE;
	PackML.Admin.TotalAlarm.QuickRamp	:= FALSE;
	PackML.Admin.TotalAlarm.Blue		:= FALSE;
	PackML.Admin.TotalAlarm.CloseGate	:= FALSE;
	PackML.Admin.TotalAlarm.NoMaterial	:= FALSE;
	PackML.Admin.TotalAlarm.LowMaterial	:= FALSE;
	PackML.Admin.NumberAlarm.Abort		:= DUMMY_ALARM;
	PackML.Admin.NumberAlarm.Stop		:= DUMMY_ALARM;
	PackML.Admin.NumberAlarm.Complete	:= DUMMY_ALARM;
	PackML.Admin.NumberAlarm.Hold		:= DUMMY_ALARM;
	PackML.Admin.NumberAlarm.Suspend	:= DUMMY_ALARM;
	PackML.Admin.NumberAlarm.QuickRamp	:= DUMMY_ALARM;
	PackML.Admin.NumberAlarm.Blue		:= DUMMY_ALARM;
	WeightAbortMax			:= MIN_WEIGHT;
	WeightStopMax			:= MIN_WEIGHT;
	WeightWarningMax		:= MIN_WEIGHT;
	
	PackML.Status.EquipmentInterlock.Blocked := FALSE;
	PackML.Status.EquipmentInterlock.Starved := FALSE;
	
	FOR i := 0 TO MAX_ALARM DO
		IF PackML.Admin.Alarm[i].Managed AND PackML.Admin.Alarm[i].Set THEN
			PackML.Admin.Alarm[i].Active	:= TRUE;
		END_IF
		
		IF PackML.Admin.Alarm[i].Active THEN
			//Check alarms with Abort Behaviour
			IF PackML.Admin.Alarm[i].Abort THEN
				PackML.Admin.TotalAlarm.Abort 		:= TRUE;
				PackML.Admin.NumberAlarm.Abort		:= i;
				AlrActive[i / 32]	:= AlrActive[i / 32] OR SHL(1, i MOD 32);
				IF PackML.Admin.Alarm[i].QueueWeight < WeightAbortMax THEN
					WeightAbortMax 	:= PackML.Admin.Alarm[i].QueueWeight;
				END_IF
			END_IF
			
			//Check alarms with Stop Behaviour
			IF PackML.Admin.Alarm[i].Stop THEN
				PackML.Admin.TotalAlarm.Stop 		:= TRUE;
				PackML.Admin.NumberAlarm.Stop		:= i;
				AlrActive[i / 32]	:= AlrActive[i / 32] OR SHL(1, i MOD 32);
				IF PackML.Admin.Alarm[i].QueueWeight < WeightStopMax THEN
					WeightStopMax 	:= PackML.Admin.Alarm[i].QueueWeight;
				END_IF
			END_IF
			
			//Check alarms with Complete Behaviour
			IF PackML.Admin.Alarm[i].Complete THEN
				PackML.Admin.TotalAlarm.Complete	:= TRUE;
				PackML.Admin.NumberAlarm.Complete	:= i;
				PackML.Admin.TotalAlarm.CloseGate	:= TRUE;
				AlrActive[i / 32]	:= AlrActive[i / 32] OR SHL(1, i MOD 32);
				IF PackML.Admin.Alarm[i].QueueWeight < WeightStopMax THEN
					WeightStopMax 	:= PackML.Admin.Alarm[i].QueueWeight;
				END_IF
			END_IF
			
			//Check alarms with Hold Behaviour
			IF PackML.Admin.Alarm[i].Hold THEN
				PackML.Admin.TotalAlarm.Hold		:= TRUE;
				PackML.Admin.NumberAlarm.Hold		:= i;
				PackML.Admin.TotalAlarm.CloseGate	:= TRUE;
				IF PackML.Admin.Alarm[i].AutoLatch THEN
					AlrActive[i / 32]	:= AlrActive[i / 32] OR SHL(1, i MOD 32);
				END_IF
			END_IF
			
			//Check alarms with Suspend Behaviour
			IF PackML.Admin.Alarm[i].Suspend THEN
				PackML.Admin.TotalAlarm.Suspend		:= TRUE;
				PackML.Admin.NumberAlarm.Suspend	:= i;
				PackML.Admin.TotalAlarm.CloseGate	:= TRUE;
				IF PackML.Admin.Alarm[i].AutoLatch THEN
					AlrActive[i / 32]	:= AlrActive[i / 32] OR SHL(1, i MOD 32);
				END_IF
			END_IF
			
			//Check alarms with QuickRamp Behaviour
			IF PackML.Admin.Alarm[i].QuickRamp THEN
				PackML.Admin.TotalAlarm.QuickRamp	:= TRUE;
				PackML.Admin.NumberAlarm.QuickRamp	:= i;
			END_IF
			
			//Check alarms with Blue Behaviour
			IF PackML.Admin.Alarm[i].Blue THEN
				PackML.Admin.TotalAlarm.Blue		:= TRUE;
				PackML.Admin.NumberAlarm.Blue		:= i;
				BlueActive[i / 32]	:= BlueActive[i / 32] OR SHL(1, i MOD 32);
			END_IF
			
			//Check no material alarm
			IF FALSE (*i = xx*) THEN
				PackML.Admin.TotalAlarm.NoMaterial	:= TRUE;
			END_IF
			
			//Check low material alarm
			IF FALSE (*i = xx*) THEN
				PackML.Admin.TotalAlarm.LowMaterial	:= TRUE;
			END_IF
			
			IF PackML.Admin.Alarm[i].AcousticSignal THEN
				AcousticCount 			:= AcousticCount + 1;
			END_IF
			
//			IF PackML.Admin.Alarm[i].Warning THEN
//				PackML.Admin.TotalAlarm.Warning		:= TRUE;
//				IF PackML.Admin.Alarm[i].QueueWeight < WeightWarningMax THEN
//					WeightWarningMax := PackML.Admin.Alarm[i].QueueWeight;
//				END_IF
//			END_IF
			
		END_IF
			
		IF PackML.Admin.Alarm[i].Abort THEN
			//Abort alarms
			IF NOT PackML.Admin.Alarm[i].Managed OR 
				(NOT PackML.Admin.Alarm[i].Set AND 
				(NOT PackML.Admin.Alarm[i].AutoLatch OR SafetyRemoteReset OR SafetyLocalReset) ) THEN
				PackML.Admin.Alarm[i].Active := FALSE;
			END_IF
		ELSE		
			//Other alarms
			IF NOT PackML.Admin.Alarm[i].Managed OR 
				(NOT PackML.Admin.Alarm[i].Set AND 
				(NOT PackML.Admin.Alarm[i].AutoLatch OR RemoteReset OR LocalReset) ) THEN
				PackML.Admin.Alarm[i].Active := FALSE;
			END_IF
		END_IF
		
		IF NOT ENABLE_ALARM_FILTER THEN
			PackML.Admin.Alarm[i].HmiGlobal	:= PackML.Admin.Alarm[i].Active;
			PackML.Admin.Alarm[i].HmiLocal	:= PackML.Admin.Alarm[i].Active;
		ELSIF NOT PackML.Admin.Alarm[i].Active THEN
			PackML.Admin.Alarm[i].HmiGlobal	:= FALSE;
			PackML.Admin.Alarm[i].HmiLocal	:= FALSE;
		END_IF
		
		
	END_FOR
	
	//Detect new alarms requiring reset
	EdgeAlarm	:= FALSE;
	AtLeast		:= FALSE;
	FOR i := 0 TO 31 DO
		EdgeAlarm		:= EdgeAlarm OR (((AlrActive[i] XOR AlrOld[i]) AND AlrActive[i]) <> 0);
		AtLeast			:= AtLeast OR (AlrActive[i] <> 0);
		AlrOld[i]		:= AlrActive[i];
		AlrActive[i]	:= 0;
	END_FOR
	
	PackML.Admin.TotalAlarm.AtLeast	:= AtLeast;
	
	IF EdgeAlarm THEN
		PackML.Admin.TotalAlarm.Sound	:= TRUE;
	ELSIF SafetyRemoteReset OR SafetyLocalReset OR RemoteReset OR LocalReset THEN
		PackML.Admin.TotalAlarm.Sound	:= FALSE;
	END_IF

	//Detect new alarms with blue lamp requiring reset
	EdgeBlue	:= FALSE;
	FOR i := 0 TO 31 DO
		EdgeBlue		:= EdgeBlue OR (((BlueActive[i] XOR BlueOld[i]) AND BlueActive[i]) <> 0);
		BlueOld[i]		:= BlueActive[i];
		BlueActive[i]	:= 0;
	END_FOR
	
	IF EdgeBlue THEN
		PackML.Admin.TotalAlarm.NewBlue	:= TRUE;
	ELSIF SafetyRemoteReset OR SafetyLocalReset OR RemoteReset OR LocalReset OR NOT PackML.Admin.TotalAlarm.Blue THEN
		PackML.Admin.TotalAlarm.NewBlue	:= FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Common alarm filter
	//
	
	//Calculate state for alarm filter
	IF PackML.Admin.TotalAlarm.Abort THEN
		PackML.Admin.TotalAlarm.FilterLocal := AF_ABORT;
	ELSIF PackML.Admin.TotalAlarm.Stop THEN
		PackML.Admin.TotalAlarm.FilterLocal := AF_STOP;
	ELSE
		PackML.Admin.TotalAlarm.FilterLocal := AF_WARNING;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Global alarm filter
	//
	
	IF NOT PackML.Enable OR (PackML.Panel AND PackML.Status.UnitModeCurrent = MODE_MANUAL) THEN
		//Don't display alarms on main HMI
		FOR i := 0 TO MAX_ALARM DO
			PackML.Admin.Alarm[i].HmiGlobal := FALSE;
		END_FOR
			
	ELSIF ENABLE_ALARM_FILTER THEN

		CASE PackML.Admin.FilterGlobal OF
			
			AF_ABORT:
				FOR i := 0 TO MAX_ALARM DO
					IF PackML.Admin.Alarm[i].Active THEN
						IF (((PackML.Admin.Alarm[i].QueueWeight = WeightAbortMax) OR NOT PRIORITY_QUEUE_ENABLE) 
							AND PackML.Admin.Alarm[i].Abort) 
							OR (PackML.Admin.Alarm[i].AlwaysDisplayed) THEN
							PackML.Admin.Alarm[i].HmiGlobal := TRUE;
						ELSE
							PackML.Admin.Alarm[i].HmiGlobal := FALSE;
						END_IF
					END_IF
				END_FOR
				
			AF_STOP:
				FOR i := 0 TO MAX_ALARM DO
					IF PackML.Admin.Alarm[i].Active THEN
						IF (((PackML.Admin.Alarm[i].QueueWeight = WeightStopMax) OR NOT PRIORITY_QUEUE_ENABLE) 
							AND PackML.Admin.Alarm[i].Stop) 
							OR	PackML.Admin.Alarm[i].AlwaysDisplayed THEN
							PackML.Admin.Alarm[i].HmiGlobal := TRUE;
						ELSE
							PackML.Admin.Alarm[i].HmiGlobal := FALSE;
						END_IF
					END_IF
				END_FOR
				
			AF_WARNING:
				FOR i := 0 TO MAX_ALARM DO
					IF PackML.Admin.Alarm[i].Active THEN
						IF NOT(PackML.Admin.Alarm[i].Abort OR PackML.Admin.Alarm[i].Stop) 
							OR PackML.Admin.Alarm[i].AlwaysDisplayed THEN
							PackML.Admin.Alarm[i].HmiGlobal := TRUE;
						ELSE
							PackML.Admin.Alarm[i].HmiGlobal := FALSE;
						END_IF
					END_IF
				END_FOR
		END_CASE
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Local alarm filter
	//
	
	IF ENABLE_ALARM_FILTER AND PackML.Panel THEN

		CASE PackML.Admin.TotalAlarm.FilterLocal OF
				
			AF_ABORT:
				FOR i := 0 TO MAX_ALARM DO
					IF PackML.Admin.Alarm[i].Active THEN
						IF (((PackML.Admin.Alarm[i].QueueWeight = WeightAbortMax) OR NOT PRIORITY_QUEUE_ENABLE) 
							AND PackML.Admin.Alarm[i].Abort) 
							OR (PackML.Admin.Alarm[i].AlwaysDisplayed) THEN
							PackML.Admin.Alarm[i].HmiLocal := TRUE;
						ELSE
							PackML.Admin.Alarm[i].HmiLocal := FALSE;
						END_IF
					END_IF
				END_FOR
				
			AF_STOP:
				FOR i := 0 TO MAX_ALARM DO
					IF PackML.Admin.Alarm[i].Active THEN
						IF (((PackML.Admin.Alarm[i].QueueWeight = WeightStopMax) OR NOT PRIORITY_QUEUE_ENABLE) 
							AND PackML.Admin.Alarm[i].Stop) 
							OR	PackML.Admin.Alarm[i].AlwaysDisplayed THEN
							PackML.Admin.Alarm[i].HmiLocal := TRUE;
						ELSE
							PackML.Admin.Alarm[i].HmiLocal := FALSE;
						END_IF
					END_IF
				END_FOR
				
			AF_WARNING:
				FOR i := 0 TO MAX_ALARM DO
					IF PackML.Admin.Alarm[i].Active THEN
						IF NOT(PackML.Admin.Alarm[i].Abort OR PackML.Admin.Alarm[i].Stop) 
							OR PackML.Admin.Alarm[i].AlwaysDisplayed THEN
							PackML.Admin.Alarm[i].HmiLocal := TRUE;
						ELSE
							PackML.Admin.Alarm[i].HmiLocal := FALSE;
						END_IF
					END_IF
				END_FOR
				
		END_CASE
	END_IF
		
END_ACTION



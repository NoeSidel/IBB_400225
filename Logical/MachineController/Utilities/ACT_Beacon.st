
ACTION ACT_Beacon:

	BeaconType := BEACON_SIDEL;

	MCConfig.Beacon.WhitePos 	:= 0;
	MCConfig.Beacon.SoundPos 	:= 5;
	MCConfig.Beacon.RedPos 		:= 4;
	MCConfig.Beacon.OrangePos 	:= 3;
	MCConfig.Beacon.BluePos 	:= 2;
	MCConfig.Beacon.GreenPos 	:= 1;
	
	//Check lamps position
	MCConfig.Beacon.RedPos 		:= LIMIT(1, MCConfig.Beacon.RedPos, 6);
	MCConfig.Beacon.OrangePos 	:= LIMIT(1, MCConfig.Beacon.OrangePos, 6);
	MCConfig.Beacon.WhitePos 	:= LIMIT(0, MCConfig.Beacon.WhitePos, 6);
	MCConfig.Beacon.BluePos 	:= LIMIT(0, MCConfig.Beacon.BluePos, 6);
	MCConfig.Beacon.GreenPos 	:= LIMIT(1, MCConfig.Beacon.GreenPos, 6);
	MCConfig.Beacon.SoundPos 	:= LIMIT(1, MCConfig.Beacon.SoundPos, 6);
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Beacon behaviour
	//
	CASE BeaconType OF
	
		BEACON_SIDEL:		//Standard Sidel
			AckAlarm	:= MCHmi.Alarm.Alarm;
			NewAckAlarm	:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				NewAckAlarm	:= NewAckAlarm OR (gMM[i].Admin.TotalAlarm.Sound AND (gMM[i].Enable OR i = MC));
			END_FOR
			
			R_NewAckAlarm.CLK	:= NewAckAlarm;	
			R_NewAckAlarm();
		
			TOF_Acoustic.IN	:= R_NewAckAlarm.Q;
			TOF_Acoustic(PT := T#5M);
		
			//Blue
			BlueAlarm		:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				BlueAlarm		:= BlueAlarm OR (gMM[i].Admin.TotalAlarm.Blue AND (gMM[i].Enable OR i = MC));
			END_FOR
			
			NewBlueAlarm	:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				NewBlueAlarm	:= NewBlueAlarm OR (gMM[i].Admin.TotalAlarm.NewBlue AND (gMM[i].Enable OR i = MC));
			END_FOR
			
			R_NewBlueAlarm.CLK	:= NewBlueAlarm;	
			R_NewBlueAlarm();
			
			RedLampBlink 		:= NewAckAlarm;
			RedLampFixed 		:= NOT RedLampBlink AND AckAlarm;
		
			OrangeLampFixed		:= gMM[MC].Status.UnitModeCurrent <> MODE_AUTO;
			OrangeLampBlink		:= FALSE;
		
			WhiteLampFixed		:= FALSE;
			WhiteLampBlink		:= FALSE;
		
			BlueLampBlink		:= NewBlueAlarm;
			BlueLampFixed		:= NOT BlueLampBlink AND BlueAlarm;
		
			GreenLampFixed		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND gMM[MC].Status.GroupExecute;
			GreenLampBlink		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND 
									(gMM[MC].Status.StateCurrent = RESETTING OR gMM[MC].Status.StateCurrent = STARTING);
		
			AcousticLampBlinkAlarm	:= TOF_Acoustic.Q AND NewAckAlarm;
			AcousticLampBlinkMaint	:= MCAcousticSignalMaint AND NOT AcousticLampBlinkAlarm;
			AcousticLampBlinkStart	:= MCAcousticSignalStart AND NOT AcousticLampBlinkAlarm AND NOT AcousticLampBlinkMaint;
	
		BEACON_COCA_DONGEN:			//Coca Cola Dongen
			AckAlarm	:= MCHmi.Alarm.Alarm;
			NewAckAlarm	:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				NewAckAlarm	:= NewAckAlarm OR (gMM[i].Admin.TotalAlarm.Sound AND (gMM[i].Enable OR i = MC));
			END_FOR
			
			R_NewAckAlarm.CLK	:= NewAckAlarm;	
			R_NewAckAlarm();
		
			TOF_Acoustic.IN	:= R_NewAckAlarm.Q;
			TOF_Acoustic(PT := T#30S);
		
			RedLampBlink 		:= NewAckAlarm;
			RedLampFixed 		:= NOT RedLampBlink AND AckAlarm;
		
			OrangeLampFixed		:= gMM[MC].Status.EquipmentInterlock.Blocked OR gMM[HANDLING].Status.EquipmentInterlock.Blocked;
			OrangeLampBlink		:= FALSE;
		
			WhiteLampFixed		:= NOT gMM[HANDLING].Command.RemoteInterface.BatteryMode;
			WhiteLampBlink		:= FALSE;
		
			BlueLampBlink		:= FALSE;
			BlueLampFixed		:= gMM[MC].Status.EquipmentInterlock.Starved OR gMM[HANDLING].Status.EquipmentInterlock.Starved;
		
			GreenLampFixed		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND gMM[MC].Status.GroupExecute;
			GreenLampBlink		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND 
									(gMM[MC].Status.StateCurrent = RESETTING OR gMM[MC].Status.StateCurrent = STARTING);
		
			AcousticLampBlinkAlarm	:= TOF_Acoustic.Q AND NewAckAlarm;
			AcousticLampBlinkMaint	:= MCAcousticSignalMaint AND NOT AcousticLampBlinkAlarm;
			AcousticLampBlinkStart	:= MCAcousticSignalStart AND NOT AcousticLampBlinkAlarm AND NOT AcousticLampBlinkMaint;
		
		BEACON_PEPSI_TROPICANA:		//Pepsi Tropicana
			//No material
			NoMaterial			:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				NoMaterial		:= NoMaterial OR (gMM[i].Admin.TotalAlarm.NoMaterial AND (gMM[i].Enable OR i = MC));
			END_FOR
		
			//Low material
			LowMaterial			:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				LowMaterial		:= LowMaterial OR (gMM[i].Admin.TotalAlarm.LowMaterial AND (gMM[i].Enable OR i = MC));
			END_FOR
		
			RedLampBlink 		:= gMM[MC].Status.StateCurrent = ABORTED OR gMM[MC].Status.StateCurrent = ABORTING;
			RedLampFixed 		:= NOT RedLampBlink AND NOT gMM[MC].Status.GroupExecute AND gMM[MC].Status.StateCurrent <> STARTING;
		
			OrangeLampFixed		:= LowMaterial;
			OrangeLampBlink		:= NoMaterial;
		
			WhiteLampFixed		:= FALSE;
			WhiteLampBlink		:= FALSE;
		
			BlueLampBlink		:= FALSE;
			BlueLampFixed		:= FALSE;
		
			GreenLampFixed		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND (gMM[MC].Status.StateCurrent = EXECUTE);
			GreenLampBlink		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND 
									(gMM[MC].Status.GroupSuspend OR gMM[MC].Status.GroupHold);
		
			AcousticLampBlinkAlarm	:= TOF_Acoustic.Q AND NewAckAlarm;
			AcousticLampBlinkMaint	:= MCAcousticSignalMaint AND NOT AcousticLampBlinkAlarm;
			AcousticLampBlinkStart	:= MCAcousticSignalStart AND NOT AcousticLampBlinkAlarm AND NOT AcousticLampBlinkMaint;
		
		BEACON_HEINEKEN_SEDIBENG:		//Heineken Sedibeng
			//No material
			NoMaterial			:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				NoMaterial		:= NoMaterial OR (gMM[i].Admin.TotalAlarm.NoMaterial AND (gMM[i].Enable OR i = MC));
			END_FOR
		
			//Low material
			LowMaterial			:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				LowMaterial		:= LowMaterial OR (gMM[i].Admin.TotalAlarm.LowMaterial AND (gMM[i].Enable OR i = MC));
			END_FOR
		
			RedLampBlink 		:= MCHmi.Alarm.Door OR MCHmi.Alarm.Emergency;
			RedLampFixed 		:= NOT RedLampBlink AND (gMM[MC].Status.StateCurrent = ABORTED OR gMM[MC].Status.StateCurrent = ABORTING OR
															gMM[MC].Status.StateCurrent = STOPPED OR gMM[MC].Status.StateCurrent = STOPPING OR
															gMM[MC].Status.StateCurrent = COMPLETING OR gMM[MC].Status.StateCurrent = COMPLETE);
		
			OrangeLampBlink		:= NoMaterial OR LowMaterial;
			OrangeLampFixed		:= NOT OrangeLampBlink AND (gMM[MC].Status.EquipmentInterlock.Starved OR gMM[HANDLING].Status.EquipmentInterlock.Starved OR
															gMM[MC].Status.EquipmentInterlock.Blocked OR gMM[HANDLING].Status.EquipmentInterlock.Blocked);
		
			WhiteLampFixed		:= FALSE;
			WhiteLampBlink		:= FALSE;
		
			BlueLampBlink		:= FALSE;
			BlueLampFixed		:= FALSE;
		
			GreenLampFixed		:= (gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND (gMM[MC].Status.StateCurrent = EXECUTE);
			GreenLampBlink		:= FALSE;
		
			AcousticLampBlinkAlarm	:= TOF_Acoustic.Q AND NewAckAlarm;
			AcousticLampBlinkMaint	:= MCAcousticSignalMaint AND NOT AcousticLampBlinkAlarm;
			AcousticLampBlinkStart	:= MCAcousticSignalStart AND NOT AcousticLampBlinkAlarm AND NOT AcousticLampBlinkMaint;
		
		BEACON_DANONE_POLAND:		//Danone Poland
			AckAlarm	:= MCHmi.Alarm.Alarm;

			//No material
			NoMaterial			:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				NoMaterial		:= NoMaterial OR (gMM[i].Admin.TotalAlarm.NoMaterial AND (gMM[i].Enable OR i = MC));
			END_FOR
		
			//Low material
			LowMaterial			:= FALSE;
			FOR i := 0 TO MAX_MACRO DO
				LowMaterial		:= LowMaterial OR (gMM[i].Admin.TotalAlarm.LowMaterial AND (gMM[i].Enable OR i = MC));
			END_FOR
		
			RedLampBlink 		:= FALSE;
			RedLampFixed 		:= NOT RedLampBlink AND AckAlarm;
		
			OrangeLampFixed		:= NoMaterial;
			OrangeLampBlink		:= LowMaterial;
		
			WhiteLampFixed		:= gMM[MC].Status.EquipmentInterlock.Starved OR gMM[HANDLING].Status.EquipmentInterlock.Starved OR 
									gMM[MC].Status.EquipmentInterlock.Blocked OR gMM[HANDLING].Status.EquipmentInterlock.Blocked;
			WhiteLampBlink		:= FALSE;
		
			BlueLampBlink		:= FALSE;
			BlueLampFixed		:= FALSE;
		
			GreenLampFixed		:= gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND (gMM[MC].Status.StateCurrent = EXECUTE);
			GreenLampBlink		:= gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND gMM[MC].Status.GroupExecute AND GateOffMode;
		
			AcousticLampBlinkAlarm	:= TOF_Acoustic.Q AND NewAckAlarm;
			AcousticLampBlinkMaint	:= MCAcousticSignalMaint AND NOT AcousticLampBlinkAlarm;
			AcousticLampBlinkStart	:= MCAcousticSignalStart AND NOT AcousticLampBlinkAlarm AND NOT AcousticLampBlinkMaint;

	END_CASE

	RedLamp 			:= (RedLampFixed	OR (RedLampBlink AND gClock1))		AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.RedPos];
	OrangeLamp 			:= (OrangeLampFixed	OR (OrangeLampBlink AND gClock1))	AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.OrangePos];
	WhiteLamp 			:= (WhiteLampFixed	OR (WhiteLampBlink AND gClock1))	AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.WhitePos];
	BlueLamp 			:= (BlueLampFixed	OR (BlueLampBlink AND gClock1))		AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.BluePos];
	GreenLamp 			:= (GreenLampFixed	OR (GreenLampBlink AND gClock1))	AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.GreenPos];
	AcousticSignal 		:= ((AcousticLampBlinkAlarm AND gClock1) OR (AcousticLampBlinkMaint AND gClock2) OR (AcousticLampBlinkStart AND gClock4))
																				AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.SoundPos];

	//////////////////////////////////////////////////////////////////////////////
	//
	// Test beacon
	//
	IF EDGEPOS(MCHmi.Beacon.Test.Cmd AND NOT TestBeaconActive) THEN
		LampPos := 1;
		TestBeaconActive := TRUE;
	END_IF
	
	IF TestBeaconActive THEN
		IF LampPos <> MCConfig.Beacon.BluePos AND LampPos <> MCConfig.Beacon.GreenPos AND LampPos <> MCConfig.Beacon.RedPos AND
			LampPos <> MCConfig.Beacon.SoundPos AND LampPos <> MCConfig.Beacon.WhitePos AND LampPos <> MCConfig.Beacon.OrangePos THEN
			
			//Stop test if no lamps left
			TON_TestBeacon.IN 	:= FALSE;
			TestBeaconActive 	:= FALSE;
		
		ELSIF (LampPos <> MCConfig.Beacon.BluePos OR MCConfig.Beacon.BluePos <> 0) AND (LampPos <> MCConfig.Beacon.WhitePos OR MCConfig.Beacon.WhitePos <> 0) THEN
			TON_TestBeacon.IN 	:= TRUE;
			TestBeacon[LampPos]	:= TRUE;
			
			IF TON_TestBeacon.Q THEN
				TON_TestBeacon.IN 	:= FALSE;
				TestBeacon[LampPos]	:= FALSE;
				LampPos := LampPos + 1;
			END_IF
		ELSE
			LampPos := LampPos + 1;
		END_IF
	ELSE
		brsmemset(ADR(TestBeacon), 0, SIZEOF(TestBeacon));
	END_IF
	
	MCHmi.Beacon.Test.Status	:= TestBeaconActive;
	TON_TestBeacon (PT := T#5S);

	//////////////////////////////////////////////////////////////////////////////
	//
	// Hmi - test beacon
	//
	IF RedLampFixed AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.RedPos] THEN
		MCHmi.Beacon.Lamp[MCConfig.Beacon.RedPos] 		:= LAMP_RED OR LAMP_FIXED;
	ELSIF RedLampBlink AND NOT TestBeaconActive THEN
		MCHmi.Beacon.Lamp[MCConfig.Beacon.RedPos] 		:= LAMP_RED OR LAMP_BLINK;
	ELSE
		MCHmi.Beacon.Lamp[MCConfig.Beacon.RedPos] 		:= LAMP_RED OR LAMP_OFF;
	END_IF
	
	IF OrangeLampFixed AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.OrangePos] THEN
		MCHmi.Beacon.Lamp[MCConfig.Beacon.OrangePos] 	:= LAMP_ORANGE OR LAMP_FIXED;
	ELSIF OrangeLampBlink AND NOT TestBeaconActive THEN
		MCHmi.Beacon.Lamp[MCConfig.Beacon.OrangePos] 	:= LAMP_ORANGE OR LAMP_BLINK;
	ELSE
		MCHmi.Beacon.Lamp[MCConfig.Beacon.OrangePos] 	:= LAMP_ORANGE OR LAMP_OFF;
	END_IF
	
	IF MCConfig.Beacon.WhitePos <> 0 THEN
		IF WhiteLampFixed AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.WhitePos] THEN
			MCHmi.Beacon.Lamp[MCConfig.Beacon.WhitePos] := LAMP_WHITE OR LAMP_FIXED;
		ELSIF WhiteLampBlink AND NOT TestBeaconActive THEN
			MCHmi.Beacon.Lamp[MCConfig.Beacon.WhitePos] := LAMP_WHITE OR LAMP_BLINK;
		ELSE
			MCHmi.Beacon.Lamp[MCConfig.Beacon.WhitePos] := LAMP_WHITE OR LAMP_OFF;
		END_IF
	END_IF
	
	IF MCConfig.Beacon.BluePos <> 0 THEN
		IF BlueLampFixed AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.BluePos] THEN
			MCHmi.Beacon.Lamp[MCConfig.Beacon.BluePos] 	:= LAMP_BLUE OR LAMP_FIXED;
		ELSIF BlueLampBlink AND NOT TestBeaconActive THEN
			MCHmi.Beacon.Lamp[MCConfig.Beacon.BluePos] 	:= LAMP_BLUE OR LAMP_BLINK;
		ELSE
			MCHmi.Beacon.Lamp[MCConfig.Beacon.BluePos] 	:= LAMP_BLUE OR LAMP_OFF;
		END_IF
	END_IF
	
	IF GreenLampFixed AND NOT TestBeaconActive OR TestBeacon[MCConfig.Beacon.GreenPos] THEN
		MCHmi.Beacon.Lamp[MCConfig.Beacon.GreenPos] 	:= LAMP_GREEN OR LAMP_FIXED;
	ELSIF GreenLampBlink AND NOT TestBeaconActive THEN
		MCHmi.Beacon.Lamp[MCConfig.Beacon.GreenPos] 	:= LAMP_GREEN OR LAMP_BLINK;
	ELSE
		MCHmi.Beacon.Lamp[MCConfig.Beacon.GreenPos] 	:= LAMP_GREEN OR LAMP_OFF;
	END_IF
	
	MCHmi.Beacon.Lamp[MCConfig.Beacon.SoundPos] 		:= LAMP_SOUND;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Hmi - home page
	//
	IF RedLampFixed THEN
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.RedPos] 		:= LAMP_RED OR LAMP_FIXED;
	ELSIF RedLampBlink THEN
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.RedPos] 		:= LAMP_RED OR LAMP_BLINK;
	ELSE
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.RedPos] 		:= LAMP_RED OR LAMP_OFF;
	END_IF
	
	IF OrangeLampFixed THEN
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.OrangePos] 	:= LAMP_ORANGE OR LAMP_FIXED;
	ELSIF OrangeLampBlink THEN
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.OrangePos] 	:= LAMP_ORANGE OR LAMP_BLINK;
	ELSE
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.OrangePos] 	:= LAMP_ORANGE OR LAMP_OFF;
	END_IF
	
	IF MCConfig.Beacon.WhitePos <> 0 THEN
		IF WhiteLampFixed THEN
			MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.WhitePos] := LAMP_WHITE OR LAMP_FIXED;
		ELSIF WhiteLampBlink THEN
			MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.WhitePos] := LAMP_WHITE OR LAMP_BLINK;
		ELSE
			MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.WhitePos] := LAMP_WHITE OR LAMP_OFF;
		END_IF
	END_IF
	
	IF MCConfig.Beacon.BluePos <> 0 THEN
		IF BlueLampFixed THEN
			MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.BluePos] := LAMP_BLUE OR LAMP_FIXED;
		ELSIF BlueLampBlink THEN
			MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.BluePos] := LAMP_BLUE OR LAMP_BLINK;
		ELSE
			MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.BluePos] := LAMP_BLUE OR LAMP_OFF;
		END_IF
	END_IF
	
	IF GreenLampFixed THEN
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.GreenPos] 	:= LAMP_GREEN OR LAMP_FIXED;
	ELSIF GreenLampBlink THEN
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.GreenPos] 	:= LAMP_GREEN OR LAMP_BLINK;
	ELSE
		MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.GreenPos] 	:= LAMP_GREEN OR LAMP_OFF;
	END_IF
	
	MCHmi.BeaconLocal.Lamp[MCConfig.Beacon.SoundPos] 		:= LAMP_SOUND;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Output
	//
	doLampSound 	:= AcousticSignal;
	doLampRed		:= RedLamp;
	doLampOrange	:= OrangeLamp;
	doLampGreen		:= GreenLamp;
	doLampBlue		:= BlueLamp;
	doLampWhite		:= WhiteLamp;
	
END_ACTION

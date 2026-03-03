
ACTION ACT_Autostart:
	IF NOT InitDone THEN
		MCHmi.Autostart := Autostart;
		InitDone		:= TRUE;
	ELSE
		Autostart		:= MCHmi.Autostart;
	END_IF


	TON_RefreshTimeClock (IN := NOT TimeRefresh, PT := T#1S);
	TOF_RefreshTimePulse (IN := TON_RefreshTimeClock.Q, PT := T#1S);
	TimeRefresh			:= TOF_RefreshTimePulse.Q;

	DateDay		:= STRING_TO_INT (MID (IN := MCHmi.ActualDateTime, L := 2, P := 1));
	DateMonth	:= STRING_TO_INT (MID (IN := MCHmi.ActualDateTime, L := 2, P := 4));
	DateYear	:= STRING_TO_INT (MID (IN := MCHmi.ActualDateTime, L := 4, P := 7));	
	DateWeekDay	:= DayOfWeek(DateYear, DateMonth, DateDay);
	
	TimeH		:= STRING_TO_INT (MID (IN := MCHmi.ActualDateTime, L := 2, P := 12));
	TimeMin		:= STRING_TO_INT (MID (IN := MCHmi.ActualDateTime, L := 2, P := 15));
	TimeSec		:= STRING_TO_INT (MID (IN := MCHmi.ActualDateTime, L := 2, P := 18));

	MondayStart := Autostart.MondayEn AND (DateWeekDay = MONDAY) 
		AND (TimeH = Autostart.MondayH) AND (TimeMin = Autostart.MondayMin);
	
	TuesdayStart := Autostart.TuesdayEn AND (DateWeekDay = TUESDAY) 
		AND (TimeH = Autostart.TuesdayH) AND (TimeMin = Autostart.TuesdayMin);
	
	WednesdayStart := Autostart.WednesdayEn AND (DateWeekDay = WEDNESDAY) 
		AND (TimeH = Autostart.WednesdayH) AND (TimeMin = Autostart.WednesdayMin);
	
	ThursdayStart := Autostart.ThursdayEn AND (DateWeekDay = THURSDAY) 
		AND (TimeH = Autostart.ThursdayH) AND (TimeMin = Autostart.ThursdayMin);
	
	FridayStart := Autostart.FridayEn AND (DateWeekDay = FRIDAY) 
		AND (TimeH = Autostart.FridayH) AND (TimeMin = Autostart.FridayMin);
		
	SaturdayStart := Autostart.SaturdayEn AND (DateWeekDay = SATURDAY) 
		AND (TimeH = Autostart.SaturdayH) AND (TimeMin = Autostart.SaturdayMin);
	
	SundayStart := Autostart.SundayEn AND (DateWeekDay = SUNDAY) 
		AND (TimeH = Autostart.SundayH) AND (TimeMin = Autostart.SundayMin);
	
	AutoStartCmd := MondayStart OR TuesdayStart OR WednesdayStart OR ThursdayStart OR FridayStart OR SaturdayStart OR SundayStart;

	//Send autostart to groups		
	FOR i := 0 TO MAX_BAY - 1 DO
		gRollInterface[GROUP1_1+i].Cmd.HeatStart	:= AutoStartCmd;
		gHotMeltInterface[GROUP1_1+i].Cmd.HeatStart	:= AutoStartCmd;
	END_FOR
	gHotMeltAuxInterface.Cmd.HeatStart				:= AutoStartCmd;

	TON_RefreshTimeClock;
	TOF_RefreshTimePulse;

END_ACTION

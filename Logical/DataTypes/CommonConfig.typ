(*Configuration*)

TYPE
	t_ConfigAxis : 	STRUCT 
		Phasing : UINT := 0; (*Phasing - Master position where the axis starts (deg)*)
		JogSpeed : UINT := 80; (*Jog speed (bpm)*)
		SectorNum : USINT := 1; (*Number of sectors*)
	END_STRUCT;
	t_ConfigComplexAxis : 	STRUCT 
		JogSpeed : UINT := 80; (*Jog speed (bpm)*)
	END_STRUCT;
	t_ConfigLifting : 	STRUCT 
		MinPos : REAL := 0; (*Minimum position (mm)*)
		MaxPos : REAL := 100; (*Maximum position (mm)*)
		MinAnalog : REAL := 0; (*Analog value at minimum position (analog units)*)
		MaxAnalog : REAL := 32767; (*Analog value at maximum position (analog units)*)
	END_STRUCT;
	t_MachineIdConfig : 	STRUCT 
		SerialNumber : STRING[20]; (*Machine serial number*)
		Type : STRING[20]; (*Machine type*)
		YearManufacturing : UINT; (*Machine year manufactoring*)
		ElectricalDrawingNumber : UINT; (*Machine electrical drawing number*)
		SWVersion : STRING[20]; (*Software version*)
		Layout : UINT; (*Machine layout*)
		LayoutSafety : UINT; (*Machine safety layout*)
	END_STRUCT;
	t_ConfigBeacon : 	STRUCT 
		RedPos : USINT; (*Position of red lamp (from bottom)*)
		OrangePos : USINT; (*Position of orange lamp (from bottom)*)
		WhitePos : USINT; (*Position of white lamp (from bottom)*)
		BluePos : USINT; (*Position of blue lamp (from bottom)*)
		GreenPos : USINT; (*Position of green lamp (from bottom)*)
		SoundPos : USINT; (*Position of acoustic siren (from bottom)*)
	END_STRUCT;
END_TYPE

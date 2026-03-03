
TYPE
	t_HandlingModuleStats : 	STRUCT 
		VMaster : t_AxisStats;
		VStep : t_AxisStats;
		VDouble : t_AxisStats;
		Carousel : t_AxisStats;
		Worm : t_AxisStats;
		Worm2 : t_AxisStats;
		WormOut : t_AxisStats;
		Star1In : t_AxisStats;
		Star2In : t_AxisStats;
		Star1Out : t_AxisStats;
		Star2Out : t_AxisStats;
		Belt : t_AxisStats;
		Plates : t_PlatesStats;
		HeadLift : t_LiftStats;
		VisionVer : t_LiftStats;
		ConvIn : t_InverterStats;
		ConvOut : t_InverterStats;
		IBB : t_IBBStats;
		DataValid : BOOL; (*Data is valid*)
	END_STRUCT;
END_TYPE

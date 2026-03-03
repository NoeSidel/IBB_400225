
TYPE
	t_DanfossSTW : 	STRUCT 
		ControlReady : BOOL; (*Control is ready*)
		FreqReady : BOOL; (*Frequency converter is ready*)
		Enable : BOOL; (*The frequency converter can start the motor when a start command is given*)
		Trip : BOOL; (*Trip*)
		Error : BOOL; (*Error (no trip)*)
		Warning : BOOL; (*Warning*)
		SpeedReferece : BOOL; (*Motor at speed*)
		BusControl : BOOL; (*It is possible to control the frequency converter via the fieldbus communication*)
		InOperation : BOOL; (*In operation*)
		TripNo68 : BOOL; (*Trip excluded alarm 68 (STO)*)
		T27Status : BOOL; (*Terminal 27 - status*)
	END_STRUCT;
	t_DanfossCTW : 	STRUCT 
		Coasting : BOOL; (*Coasting*)
		HoldOutputFrequency : BOOL; (*Hold output frequency*)
		DCBrake : BOOL; (*DC brake*)
		QuickStop : BOOL; (*Quick stop*)
		Start : BOOL; (*Start*)
		Reset : BOOL; (*Reset alarm*)
		Reverse : BOOL; (*Reverse direction of motor*)
		DataValid : BOOL; (*Data is valid*)
	END_STRUCT;
END_TYPE

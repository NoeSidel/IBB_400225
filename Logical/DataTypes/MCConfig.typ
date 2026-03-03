(*Configuration*)

TYPE
	t_MCConfig : 	STRUCT 
		MachineId : t_MachineIdConfig := (Type:='EvoDeco'); (*Machine identification data*)
		Interlock : t_ConfigInterlock; (*Interlock*)
		Optional : t_ConfigOptional; (*Optional*)
		Shift : t_MCConfigShift; (*Shift register*)
		Reject : t_RejectConfig; (*Reject*)
		Bay : ARRAY[0..MAX_BAY]OF t_MCBayConfig; (*Bay on the machine*)
		Beacon : t_ConfigBeacon;
		HotMeltAux : t_ConfigHotMeltAux; (*Hot melt reinforcement*)
		MinPressure : UINT := 5000; (*Minimum air pressure (mbar)*)
		MachineMaxSpeed : UDINT := 60000; (*Machine max speed (bph)*)
		Syncro : BOOL := TRUE; (*Machine mode (0=Stand alone, 1=Syncro)*)
		Combi : BOOL := FALSE; (*Combi mode (0=Stand alone, 1=Combi)*)
		F15Evo : BOOL := FALSE; (*Machine is F15 evolution*)
		MachineType : UINT := MACH_TYPE_EVODECO; (*Machine type*)
	END_STRUCT;
	t_ConfigInterlock : 	STRUCT 
		Type : USINT := 1; (*Type of partner (0=UDP, 1=TCP, 2=ETHIP, 3=Hardware, 4=NoPartner)*)
		Eth1 : t_EthPartner; (*Configuration for ethernet (first partner)*)
		Eth2 : t_EthPartner; (*Configuration for ethernet (second partner)*)
		Hw : t_ConfigHwInterlock; (*Configuration for hardware interlock*)
	END_STRUCT;
	t_EthPartner : 	STRUCT 
		IpAddress : STRING[16]; (*Partner ip address*)
		SubnetMask : STRING[16]; (*Partner subnet mask*)
		PeerPort : UINT; (*Peer port*)
		OwnPort : UINT; (*Own port*)
		Timeout : UINT := 10; (*Timeout (s)*)
	END_STRUCT;
	t_ConfigHwInterlock : 	STRUCT 
		MediumHighSpeed : BOOL := FALSE; (*Sensor or photocell that permit change speed from medium to high at inlet*)
		MediumHighSpeedType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		MediumHighSpeedDelayOn : UINT := 2000; (*Delay for change speed from medium to high (ms)*)
		MediumHighSpeedDelayOff : UINT := 2000; (*Delay for change speed from medium to high (ms)*)
		LowMediumSpeed : BOOL := FALSE; (*Sensor or photocell that permit change speed from low to medium at inlet*)
		LowMediumSpeedType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		LowMediumSpeedDelayOn : UINT := 2000; (*Delay for change speed from low to medium (ms)*)
		LowMediumSpeedDelayOff : UINT := 2000; (*	Delay for change speed from low to medium (ms)*)
		GateOpen : BOOL := FALSE; (*Sensor or photocell that permit the gate opening*)
		GateOpenType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		OpenGateDelayOn : UINT := 2000; (*Delay for open the gate (ms)*)
		OpenGateDelayOff : UINT := 2000; (*Delay for open the gate (ms)*)
		FallenBottle : BOOL := FALSE; (*Sensor or photocell that detect the fallen bottle at inlet*)
		FallenBottleType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		FallenBottleDelayOn : UINT := 2000; (*Delay for fallen bottle (ms)*)
		GapDetect : BOOL := FALSE; (*Photocell that detect the gap between bottles at inlet*)
		GapDetectDelayOn : UINT := 2000; (*Delay for gap detection (ms)*)
		EmergencyArea : BOOL := TRUE; (*Sensor or photocell that detect bottles in a safety area at outlet*)
		EmergencyAreaType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		EmergencyAreaDelayOn : UINT := 2000; (*Delay for emergency area (ms)*)
		DumpGate : BOOL := FALSE; (*Dump gate at outlet*)
		DumpGateType : BOOL := TRUE; (*0=Sensor, 1=Photocell*)
		DumpGateDelayOn : UINT := 2000; (*Delay for dump gate (ms)*)
		TooFullAtOutlet : BOOL := FALSE; (*Sensor or photocell that detect that the conveyor at outlet is full OF bottles*)
		TooFullAtOutletType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		TooFullAtOutletDelayOn : UINT := 2000; (*Delay for too full at outlet (ms)*)
		TooFullAtOutletDelayOff : UINT := 2000; (*Delay for too full at outlet (ms)*)
		MediumLowSpeed : BOOL := FALSE; (*Sensor or photocell that permit change speed from medium to low at outlet*)
		MediumLowSpeedType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		MediumLowSpeedDelayOn : UINT := 2000; (*Delay for change speed from medium to low (ms)*)
		MediumLowSpeedDelayOff : UINT := 2000; (*Delay for change speed from medium to low (ms)*)
		HighMediumSpeed : BOOL := FALSE; (*Sensor or photocell that permit change speed from high to medium at outlet*)
		HighMediumSpeedType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		HighMediumSpeedDelayOn : UINT := 2000; (*Delay for change speed from high to medium (ms)*)
		HighMediumSpeedDelayOff : UINT := 2000; (*Delay for change speed from high to medium (ms)*)
		Overspeed : BOOL := FALSE; (*Sensor or photocell that permit change speed from high to medium at outlet*)
		OverspeedType : BOOL := FALSE; (*0=Sensor, 1=Photocell*)
		OverspeedDelayOn : UINT := 2000; (*Delay for change speed from high to medium (ms)*)
		OverspeedDelayOff : UINT := 2000; (*Delay for change speed from high to medium (ms)*)
	END_STRUCT;
	t_ConfigOptional : 	STRUCT 
		WithPneumatic : BOOL := TRUE; (*Machine has pneumatic circuit*)
		AirDryer : BOOL := FALSE; (*Dryer installed*)
		PowerMeter : BOOL := FALSE; (*Power meter installed*)
		FlowMeter : BOOL := FALSE; (*Flow meter installed*)
		BottleCarouselOut : BOOL := FALSE; (*Bottle presence photocell at carousel outfeed*)
		Reject : BOOL := FALSE; (*Bottle reject*)
		PreventiveMaintenance : BOOL := FALSE; (*Preventive maintenance*)
		IntelliChangeover : BOOL := FALSE; (*Changeover from EIT*)
		AirConveyor : BOOL := FALSE; (*Interface with air conveyors*)
		LMS : BOOL := FALSE; (*Krones LMS system (only for HMI)*)
		ManualOnHMI : BOOL := FALSE; (*Show manual on HMI (only for HMI)*)
		UserLog : BOOL := FALSE; (*User log (only for HMI)*)
		HotMeltAux : BOOL := FALSE; (*Hot melt reinforcement*)
	END_STRUCT;
	t_MCConfigShift : 	STRUCT 
		StepBottleCarouselIn : UINT := 20; (*Bottle presence at carousel infeed - position on shift register*)
		StepBottleCarouselOut : UINT := 40; (*Bottle presence at carousel outfeed - position on shift register*)
		StepCarouselEmpty : UINT := 18; (*Number of steps for carousel empty*)
		CarouselHeadOffset : USINT := 0; (*Offset between shift register position and head at zero*)
		BottleCarouselInBegin : UINT := 50; (*Bottle presence at carousel infeed switchcam - on position*)
		BottleCarouselInEnd : UINT := 150; (*Bottle presence at carousel infeed switchcam - off position*)
		BottleCarouselOutBegin : UINT := 50; (*Bottle presence at carousel outfeed switchcam - on position*)
		BottleCarouselOutEnd : UINT := 150; (*Bottle presence at carousel outfeed switchcam - off position*)
		BottleCarouselOutAbs : USINT := 5; (*Number of bottles lost detected by bottle carousel out before triggering alarm*)
	END_STRUCT;
	t_RejectConfig : 	STRUCT 
		Type : USINT := 10; (*Reject type*)
		Consec : t_RejectConfigConsecutive; (*Consecutive reject check*)
		Ext : t_RejectConfigGeneric; (*External reject*)
		ExtSidel : t_RejectConfigExtSidel; (*External Sidel reject*)
	END_STRUCT;
	t_RejectConfigConsecutive : 	STRUCT 
		Enable : BOOL := FALSE; (*Enable consecutive reject check*)
		Threshold : UINT := 5; (*Threshold for consecutive reject check*)
	END_STRUCT;
	t_RejectConfigGeneric : 	STRUCT 
		Step : UINT; (*Shift register step for reject*)
		RejectPos : UINT; (*Switchcam position*)
	END_STRUCT;
	t_RejectConfigExtSidel : 	STRUCT 
		StarFtcDist : REAL; (*Distance between star and photocell [mm]*)
		FtcPusherDist : REAL; (*Distance between photocell and pusher [mm]*)
		EncPinionDia : REAL := 162.4; (*Encoder pinion diameter [mm]*)
	END_STRUCT;
	t_MCBayConfig : 	STRUCT 
		Presence : BOOL := FALSE; (*Bay present*)
		Flexible : BOOL := FALSE; (*Bay is flexible*)
		VacuumPump : BOOL := FALSE; (*Vacuum pump is present*)
		FumesExtractor : BOOL := FALSE; (*Fumes extractor is present*)
		Peninsula : BOOL := FALSE; (*Bay type peninsula*)
		ShiftOffset : UINT := 0; (*Offset for macromodule shift register*)
		AngPos : UINT := 0; (*Angular position of bay on carousel [0 - 360°]*)
	END_STRUCT;
	t_ConfigHotMeltAux : 	STRUCT 
		ShiftOffset : UINT := 0; (*Offset for macromodule shift register*)
		AngPos : UINT := 0; (*Angular position of bay on carousel [0 - 360°]*)
	END_STRUCT;
END_TYPE

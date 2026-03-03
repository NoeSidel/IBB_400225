
TYPE
	t_EIT : 	STRUCT  (*Structure EIT common*)
		Version : INT := 0; (*Version of EIT protocol*)
		Reason : DINT; (*Reason code that stop the production*)
		StopBit : BOOL; (*Stop bit, if production = 0*)
		ProductionSpeed : REAL; (*Production speed in BPM*)
		SetSpeed : REAL; (*Set speed*)
		UnitPerCount : INT; (*Unit per count*)
		SKU : INT; (*SKU*)
		RecipeName : STRING[80]; (*Recipe Name*)
		OperatorPresence : BOOL; (*Operator presence*)
		MachineStatus : USINT; (*OMAC status of the machine (help service Sidel)*)
		Format : STRING[20]; (*Format*)
		Count : t_EITCount; (*Structure EIT Counter - prioritized mode - total counter*)
		CountPartial : t_EITCount; (*Structure EIT Counter - prioritized mode - partial counter*)
		CountV2 : t_EITCount; (*Structure EIT Counter - not prioritized mode - total counter*)
		CountPartialV2 : t_EITCount; (*Structure EIT Counter - not prioritized mode - partial counter*)
		Measure : t_EITMeasure; (*Structure EIT Measure*)
	END_STRUCT;
	t_EITCount : 	STRUCT  (*EIT counter*)
		BottleOut : UDINT; (*Labeller - Number of bottle produced (labeled)*)
		BottleEjectManually : UDINT; (*Labeller - Bottle ejected manually*)
		InfeedCount : UDINT; (*Labeller - Infeed on the machine*)
		LabelMiss : UDINT; (*Labeller - Number of bottle without label*)
		BottleEjectForProcess : UDINT; (*Labeller - Bottle ejected due to the filler request*)
		BottleEjectForQuality : UDINT; (*Labeller - Bottle ejected due to a bad labeling*)
		BottleEjectedReject1 : UDINT; (*Labeller - Bottle ejected on the ejection 1*)
		BottleEjectedReject2 : UDINT; (*Labeller - Bottle ejected on the ejection 2*)
		LSEjectedForFault : UDINT; (*Labeller - Bottle ejected to due fault on station*)
		PowerMeter : UDINT; (*Labeller - Cumulative total active power (kWh)*)
		FlowMeter : UDINT; (*Labeller - Cumulative compressed air flow (Nm3)*)
	END_STRUCT;
	t_EITMeasure : 	STRUCT  (*EIT measure (analog values)*)
		PressureInfeed : UINT; (*Pressure infeed of the machine (mBar)*)
		PowerMeter : UINT; (*Instantaneous total active power (kW)*)
		FlowMeter : UINT; (*Instantaneous compressed air flow (Nm3/h)*)
	END_STRUCT;
END_TYPE

(*Intelli changeover*)

TYPE
	t_EITChangeOver : 	STRUCT 
		ToHLI : t_EITChangeOverToHLI;
		FromHLI : t_EITChangeOverFromHLI;
	END_STRUCT;
	t_EITChangeOverFromHLI : 	STRUCT 
		PrepareForChange : BOOL; (*Prepare for change over*)
		BottleToProduce : UDINT; (*Number of bottles to produce until end of production*)
		ReelChangeDone : WORD; (*Reel change done - bit mask*)
		StopProduction : BOOL; (*Stop the production*)
		RecipeToLoad : INT; (*ID of the recipe to change*)
		ProductToLoad : INT; (*ID of the product to change*)
		WatchDog : INT; (*Communication watchdog*)
	END_STRUCT;
	t_EITChangeOverToHLI : 	STRUCT 
		ChangeDone : BOOL; (*Change over done (splicing done)*)
		ReelChangeReq : WORD; (*Reel change request - bit mask*)
		ActualRecipe : INT; (*ID of the current recipe*)
		ActualProduct : INT; (*ID of the current product*)
		OptionActive : BOOL; (*Change over option active*)
		WatchDog : INT; (*Communication watchdog*)
	END_STRUCT;
END_TYPE

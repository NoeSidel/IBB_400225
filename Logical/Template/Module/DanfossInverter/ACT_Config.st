
ACTION ACT_Config: 
	//Module configuration
	ModNum			:= MODULE NUMBER;			//Module number
	Parameters		ACCESS ADR(ConveyorPar);	//Pointer to module parameters
	Values			ACCESS ADR(ConveyorVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.ConveyorStats); //Pointer to module stats

	ExtBreaker		:= FALSE;				//Circuit breaker: 0 = internal; 1 = external
	
	//Movement parameters
	MoveSpeed			:= 30;				//Speed during jog (%)
	StandStillWindow	:= 5;				//Speed window used for standstill detection (%)

END_ACTION


ACTION ACT_Config: 
	//Module configuration
	ModNum			:= CONVOUT;				//Module number
	Parameters		ACCESS ADR(ConvOutPar);	//Pointer to module parameters
	Values			ACCESS ADR(ConvOutVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.ConvOut);//Pointer to module stats

	ExtBreaker		:= FALSE;				//Circuit breaker: 0 = internal; 1 = external
	
	//Movement parameters
	MoveSpeed			:= 30;				//Speed during jog (%)
	StandStillWindow	:= 5;				//Speed window used for standstill detection (%)

END_ACTION

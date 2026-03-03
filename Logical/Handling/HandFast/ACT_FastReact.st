
ACTION ACT_FastReact: 

	//Read PSU status
	ReadPsu.Axis		:= ADR(gAxPS);
	ReadPsu.Enable		:= gAxPS.network.phase	= 90;
	ReadPsu.ParID		:= ACP10PAR_BIT_VALUE1_UI1;
	ReadPsu.DataAddress	:= ADR(PsuStatus);
	ReadPsu.DataType	:= ncPAR_TYP_USINT;
	ReadPsu.Mode		:= mcEVERY_RECORD;
	ReadPsu();

	//Read DCBus voltage
	ReadVoltage.Axis		:= ADR(gAxPS);
	ReadVoltage.Enable		:= gAxPS.network.phase = 90 AND EnableReadVoltage;
	ReadVoltage.ParID		:= ACP10PAR_UDC_ACT;
	ReadVoltage.DataAddress	:= ADR(DCBusVoltage);
	ReadVoltage.DataType	:= ncPAR_TYP_REAL;
	ReadVoltage.Mode		:= mcONE_RECORD;
	ReadVoltage();
	
	gPsuOk	:= PsuStatus = 0;
	
	//Fast reaction on power fail
	IF NOT gPsuOk THEN
		//Stop virtual master
		gModules[VMASTER].Control.JogReq			:= FALSE;
		gModules[VMASTER].Control.AutoReq			:= FALSE;
	END_IF	
	
END_ACTION

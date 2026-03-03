
PROGRAM _CYCLIC
	
	IF FirstRun THEN
		GetIp.enable 		:= TRUE;
		GetIp.Len			:= SIZEOF(MCHmi.Interlock.IPAddress);
		GetIp.pDevice		:= ADR('IF2');
		GetIp.pIPAddr		:= ADR(MCHmi.Interlock.IPAddress);
		GetIp();
	
		GetMask.enable		:= TRUE;
		GetMask.Len			:= SIZEOF(MCHmi.Interlock.Subnet);
		GetMask.pDevice		:= ADR('IF2');
		GetMask.pSubnetMask	:= ADR(MCHmi.Interlock.Subnet);
		GetMask();

		GetGateway.enable	:= TRUE;	
		GetGateway.Len		:= SIZEOF(MCHmi.Interlock.Gateway);
		GetGateway.pDevice	:= ADR('IF2');
		GetGateway.pGateway	:= ADR(MCHmi.Interlock.Gateway);
		GetGateway();	
		
		IF GetIp.status = ERR_OK AND GetMask.status = ERR_OK AND GetGateway.status = ERR_OK THEN
			FirstRun := FALSE;
		END_IF
	END_IF
	
	CASE MCConfig.Interlock.Type OF
		0:
			//UDP
			
		1:
			//TCP IP
			ACT_TcpIpIn;
			ACT_Comm;
			ACT_TcpIpOut;
			
		2:
			// EthIP
			ACT_EthIpIn;
			ACT_Comm;
			ACT_EthIpOut;
			
		3:
			//Hardware
			ACT_HwIn;
			ACT_Comm;
			ACT_HwOut;

		4:
			//No conveyor cabinet
			ACT_NoCabinetIn;
			ACT_Comm;
			ACT_NoCabinetOut;
			
	END_CASE;
	
END_PROGRAM

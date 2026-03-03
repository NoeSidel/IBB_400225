PROGRAM _EXIT

	IF MCConfig.Interlock.Type = 2 THEN
		//EthIP
		EthIpComm.Enable := FALSE;		//Stop ETHIP and release memory
		EthIpComm();
	END_IF

END_PROGRAM
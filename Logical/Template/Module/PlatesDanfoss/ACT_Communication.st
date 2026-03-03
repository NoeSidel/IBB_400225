ACTION ACT_Communication: 

	//Configure communication function block
	//Open
	TCPOpen.port			:= 0;									//Link to a free port
	TCPOpen.options			:= tcpOPT_REUSEADDR;					//tcpOPT_REUSEADDR = 1
	TCPOpen.pIfAddr			:= ADR('1.1.1.86');						//IP client. da implementare	#AM
	TCPOpen.enable			:= TRUE;

	//Ioctl
	TcpLingerOpt.lLinger	:= 0;									//Linger time - 0s
	TcpLingerOpt.lOnOff		:= 1;									//Linger on
	TCPIoctl.ident			:= TCPOpen.ident;
	TCPIoctl.ioctl			:= tcpSO_LINGER_SET;
	TCPIoctl.pData			:= ADR(TcpLingerOpt);
	TCPIoctl.datalen		:= SIZEOF(TcpLingerOpt);
	TCPIoctl.enable			:= TRUE;

	//Client
	TCPClient.ident			:= TCPOpen.ident;
	TCPClient.portserv		:= PLATES_TCP_PORT;						//Server (gateway) TCP/IP port
	TCPClient.pServer		:= ADR(PLATES_TCP_ADDR);				//Server (gateway) TCP/IP address
	TCPClient.enable		:= TRUE;

	//Send
	TCPSend.ident			:= TCPOpen.ident;
	TCPSend.enable			:= TRUE;

	//Receive
	TCPRec.ident			:= TCPOpen.ident;
	TCPRec.pData			:= ADR(GatewayAck);						//Acknowledge information from gateway
	TCPRec.datamax			:= SIZEOF(GatewayAck);
	TCPRec.enable			:= TRUE;

	//Close
	TCPClose.ident			:= TCPOpen.ident;
	TCPClose.enable 		:= TRUE;

	//Closes the socket if the communication is disabled
	IF EDGENEG(TcpEnable) THEN
		StCom	:= MPCOM_CLOSE;
	END_IF
	
	CASE StCom OF
		//Wait for server (gateway) to be ready
		MPCOM_WAIT_SERVER:
			CommDone	:= FALSE;

			IF MPlates.In.ServerRdy AND EplCommOk THEN
				StCom	:= MPCOM_OPEN;
			END_IF
			
		//Open socket
		MPCOM_OPEN:
			TCPOpen();
		
			IF TCPOpen.status = ERR_OK THEN							//TCP socket opened
				StCom	:= MPCOM_OPEN_OPT;
			ELSIF TCPOpen.status <> ERR_FUB_BUSY AND TCPOpen.status <> ERR_FUB_ENABLE_FALSE THEN				//Error while opening TCP socket; ERR_FUB_BUSY (65535), ERR_FUB_ENABLE_FALSE (65534) 			
				CommErrorState	:= StCom;
				StCom	:= MPCOM_ERROR;
			END_IF
			
		//Set linger options
		MPCOM_OPEN_OPT:
			TCPIoctl();
	
			IF TCPIoctl.status = ERR_OK THEN
				StCom	:= MPCOM_INIT;
			ELSIF TCPIoctl.status <> ERR_FUB_BUSY AND TCPIoctl.status <> ERR_FUB_ENABLE_FALSE THEN
				CommErrorState	:= StCom;
				StCom	:= MPCOM_ERROR;
			END_IF
	
		//Start the client instance
		MPCOM_INIT:
			TCPClient();
				
			IF TCPClient.status = ERR_OK THEN						//TCP client started. ERR_OK (0)
				StCom	:= MPCOM_IDLE;
			ELSIF TCPClient.status <> ERR_FUB_BUSY AND TCPClient.status <> ERR_FUB_ENABLE_FALSE THEN				//Error while stanrting TCP Server. ERR_FUB_BUSY (65535)
				CommErrorState	:= StCom;
				StCom	:= MPCOM_ERROR;
			END_IF
			
		//Wait commands
		MPCOM_IDLE:
			TcpCommOk				:= TRUE;						//TCP/IP communication with gateway is ok

			MPlates.Out.ValuesType	:= 0;							//0: no elements to be sent
			IF CmdSendPar THEN			
				MPlates.Out.ValuesType := 2;						//2 = Parameters
				TCPSend.pData		:= ADR(MPlates.Par);
				TCPSend.datalen		:= SIZEOF(MPlates.Par);
				StCom				:= MPCOM_SEND_DATA;
			
			ELSIF CmdSendCam THEN
				MPlates.Out.ValuesType := 1;						//1 = Cam			
				TCPSend.pData		:= ADR(PlateRecipeRun);
				TCPSend.datalen		:= SIZEOF(PlateRecipeRun);
				StCom				:= MPCOM_SEND_DATA;
			END_IF
			
			IF NOT MPlates.In.ServerRdy THEN
				CommErrorState	:= StCom;
				StCom := MPCOM_ERROR;
			END_IF
			
		//Send data
		MPCOM_SEND_DATA:
			TCPSend();
			
			IF TCPSend.status = ERR_OK THEN							//0: no error during the communication
				IF TCPSend.sentlen = TCPSend.datalen THEN			//Data sent correctly
					GatewayAck	:= 0;								//Reset ack
					StCom		:= MPCOM_WAIT_ACK;
				ELSE
					CommErrorState	:= StCom;
					StCom		:= MPCOM_ERROR;
				END_IF
				
			ELSIF TCPSend.status <> ERR_FUB_BUSY AND TCPSend.status <> ERR_FUB_ENABLE_FALSE THEN					//ERR_FUB_BUSY (65535), ERR_FUB_ENABLE_FALSE (65534)
				CommErrorState	:= StCom;
				StCom			:= MPCOM_ERROR;
			END_IF
		
		//Wait the acknowledge from the gateway
		MPCOM_WAIT_ACK:			
			TCPRec();
		
			IF TCPRec.status = ERR_OK AND GatewayAck = 255 THEN			
				IF MPlates.Out.ValuesType = 2 THEN
					brsmemcpy(ADR(MPlates.OldPar), ADR(MPlates.Par), SIZEOF(MPlates.Par));
				END_IF
				
				CommDone				:= TRUE;					//Command done
				MPlates.Out.ValuesType	:= 0;						//Reset value type
				StCom	:= MPCOM_WAIT_NO_CMD;
				
			ELSIF (TCPRec.status <> ERR_FUB_BUSY AND TCPRec.status <> ERR_FUB_ENABLE_FALSE AND TCPRec.status <> tcpERR_NO_DATA)	OR TON_TcpTimeOut.Q THEN
				CommErrorState	:= StCom;
				StCom	:= MPCOM_ERROR;
			END_IF			
		
		MPCOM_WAIT_NO_CMD:
			IF NOT CmdSendPar AND NOT CmdSendCam THEN
				CommDone	:= FALSE;
				StCom		:= MPCOM_IDLE;
			END_IF
		
		//Error state - close the communication
		MPCOM_ERROR:
			TcpCommOk					:= FALSE;					//TCP/IP communication with gateway is faulty
			CommDone					:= FALSE;
			MPlates.Out.ValuesType		:= 0;

			TCPClose();
			
			IF TCPClose.status = ERR_OK OR TCPClose.status = tcpERR_INVALID_IDENT THEN					//ERR_OK (0): connection closed succesfully
				StCom := MPCOM_RESET;
			END_IF
			
		//Wait for reset
		MPCOM_RESET:
			IF gModules[PLATES].Control.Reset THEN	
				StCom := MPCOM_WAIT_SERVER;
			END_IF
			
		//Close the communication and restart
		MPCOM_CLOSE:
			TCPClose();
			
			IF TCPClose.status = ERR_OK OR TCPClose.status = tcpERR_INVALID_IDENT THEN					//ERR_OK (0): connection closed succesfully
				StCom := MPCOM_WAIT_SERVER;
			END_IF
			
	END_CASE

	TON_TcpTimeOut(IN := (StCom = MPCOM_WAIT_ACK), PT := T#10S);		//tcp send timeout to check communication error

	CommIdle := StCom = MPCOM_IDLE;
	MPlates.Out.ClientRdy := TcpCommOk;	
	
END_ACTION

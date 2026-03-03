
ACTION ACT_Safety: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Jog permission
	//
//	gJogDoorClosed	:= MCHmi.ActUser < USER_SUPERVISOR;			//Enable jog with door open only to privileged user
	gJogDoorClosed	:= FALSE;						//Always enable jog with door open

END_ACTION


FUNCTION_BLOCK Blinker (*Blinker fub*) (*$GROUP=User*)
	VAR_INPUT
		TimeLow : TIME; (*Time low in TIME data type*)
		TimeHigh : TIME; (*Time high in TIME data type*)
		IN : BOOL;
	END_VAR
	VAR_OUTPUT
		Q : BOOL;
	END_VAR
	VAR
		TON_Low : TON;
		TON_High : TON;
	END_VAR
END_FUNCTION_BLOCK

FUNCTION MnIsalpha : BOOL (*Check if char is alphanumeric*) (*$GROUP=User,$CAT=User,$GROUPICON=User.png,$CATICON=User.png*)
	VAR_INPUT
		c : USINT; (*Char to check*)
	END_VAR
END_FUNCTION

FUNCTION MnIsdigit : BOOL (*Check if char is a digit*)
	VAR_INPUT
		c : USINT; (*Char to check*)
	END_VAR
END_FUNCTION

FUNCTION MnIsspace : BOOL (*Check if char is a space*) (*$GROUP=User,$CAT=User,$GROUPICON=User.png,$CATICON=User.png*)
	VAR_INPUT
		c : USINT; (*Char to check*)
	END_VAR
END_FUNCTION

FUNCTION Normalizer : REAL
	VAR_INPUT
		Input : REAL; (*Input value*)
		MinInput : REAL; (*Lower boundary of input range*)
		MaxInput : REAL; (*Upper boundary of input range*)
		MinOutput : REAL; (*Lower boundary of output range*)
		MaxOutput : REAL; (*Upper boundary of output range*)
		LimitToMinInput : BOOL; (*Limit input to MinInput*)
		LimitToMaxInput : BOOL; (*Limit input to MaxInput*)
	END_VAR
	VAR
		LimInput : REAL; (*Limited input value*)
	END_VAR
END_FUNCTION

FUNCTION ModBound : DINT (*Calculate MOD and limit between two numbers*)
	VAR_INPUT
		in : DINT; (*Input value*)
		low : DINT; (*Lower boundary of input range*)
		high : DINT; (*Upper boundary of input range*)
	END_VAR
	VAR
		diff : DINT; (*Range*)
	END_VAR
END_FUNCTION

FUNCTION PackByte : BYTE (*Pack bool into byte*)
	VAR_INPUT
		pBool : REFERENCE TO ARRAY[0..7] OF BOOL; (*Reference to input array of bool*)
	END_VAR
	VAR
		i : USINT; (*Iterator*)
	END_VAR
END_FUNCTION

FUNCTION UnpackByte : BOOL (*Unpack a byte into an array of bool*)
	VAR_INPUT
		inByte : BYTE; (*Input byte value*)
		pBool : UDINT; (*Pointer to output array of bool*)
	END_VAR
	VAR
		refBool : REFERENCE TO ARRAY[0..7] OF BOOL; (*Reference to output array of bool*)
		i : USINT; (*Iterator*)
	END_VAR
END_FUNCTION

FUNCTION PackBit : BYTE (*Pack individual bit into byte*)
	VAR_INPUT
		Bit0 : BOOL; (*Bit 0*)
		Bit1 : BOOL; (*Bit 1*)
		Bit2 : BOOL; (*Bit 2*)
		Bit3 : BOOL; (*Bit 3*)
		Bit4 : BOOL; (*Bit 4*)
		Bit5 : BOOL; (*Bit 5*)
		Bit6 : BOOL; (*Bit 6*)
		Bit7 : BOOL; (*Bit 7*)
	END_VAR
END_FUNCTION

FUNCTION ShiftNotEmpty : BOOL (*Check if an interval of the shift register holds at least one bottle*)
	VAR_INPUT
		pShift : REFERENCE TO ARRAY[0..999] OF BOOL; (*Pointer to the shift register*)
		StartPos : UINT; (*Index of interval starting position*)
		EndPos : UINT; (*Index of interval end position*)
	END_VAR
	VAR
		i : UINT; (*Iterator*)
	END_VAR
END_FUNCTION

FUNCTION HeadFromShift : UINT (*Get carousel head number from shift register position*)
	VAR_INPUT
		ShiftPos : DINT; (*Shift register position*)
		HeadAtZero : DINT; (*Head at zero*)
		HeadOffset : DINT; (*Head offset*)
		NumOfHeads : DINT; (*Number of carousel heads*)
	END_VAR
END_FUNCTION

FUNCTION BitSetRange : BOOL (*Create a bitmask in a defined range*)
	VAR_INPUT
		pMask : REFERENCE TO ARRAY[0..99] OF BYTE; (*Pointer to mask*)
		Begin : UINT; (*First bit of range*)
		End : UINT; (*Last bit of range*)
		Lenght : USINT; (*Lenght of mask in bytes*)
	END_VAR
	VAR
		i : USINT; (*Iterator*)
	END_VAR
END_FUNCTION

FUNCTION BitCheckOne : BOOL (*Check if a range of bitmask is all one*)
	VAR_INPUT
		pSource : REFERENCE TO ARRAY[0..99] OF BYTE; (*Pointer to source data*)
		pMask : REFERENCE TO ARRAY[0..99] OF BYTE; (*Pointer to bitmask*)
		Lenght : USINT; (*Lenght of data in bytes*)
	END_VAR
	VAR
		Result : BOOL; (*Temporary result*)
		i : USINT; (*Iterator*)
	END_VAR
END_FUNCTION

FUNCTION BitCheckZero : BOOL (*Check if a range of bitmask is all zero*)
	VAR_INPUT
		pSource : REFERENCE TO ARRAY[0..99] OF BYTE; (*Pointer to source data*)
		pMask : REFERENCE TO ARRAY[0..99] OF BYTE; (*Pointer to bitmask*)
		Lenght : USINT; (*Lenght of data in bytes*)
	END_VAR
	VAR
		Result : BOOL; (*Temporary result*)
		i : USINT; (*Iterator*)
	END_VAR
END_FUNCTION

FUNCTION Popcnt : UINT (*Count the number of one bits*)
	VAR_INPUT
		data : UDINT; (*Data at input*)
	END_VAR
	VAR
		buffer : UDINT; (*Temporary buffer*)
	END_VAR
END_FUNCTION

FUNCTION_BLOCK SafetyGuard (*Safety guard without lock*)
	VAR_INPUT
		Enable : BOOL; (*Enable function block*)
		diDiag : BOOL; (*DI - Diagnostic input state*)
		siSafe : BOOL; (*SI - Safe input state*)
		siChannelOk : BOOL; (*SI - Safety input valid*)
	END_VAR
	VAR_OUTPUT
		Ready : BOOL; (*Function block is ready*)
		Open : BOOL; (*Guard open*)
		Closed : BOOL; (*Guard is closed*)
		Faulty : BOOL; (*Guard faulty*)
		FaultShortSafety : BOOL; (*Safe channel input not ok*)
		Fault1oo2 : BOOL; (*Error - safety true but diag false*)
	END_VAR
	VAR
		TON_Safe : TON; (*Blank time after safety input*)
	END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK SafetyGuardLock (*Safety guard with lock*)
	VAR_INPUT
		Enable : BOOL; (*Enable function block*)
		diDiag : BOOL; (*DI - Diagnostic input state*)
		siSafe : BOOL; (*SI - Safe input state*)
		siChannelOk : BOOL; (*SI - Safety input valid*)
		soSafe : BOOL; (*SO - Safe output state*)
		diUnlockReady : BOOL; (*DI - Guard is ready to be unlocked from safety*)
		diConfirm : BOOL; (*DI - Guard closed acknowledge*)
		UnlockReq : BOOL; (*Unlock request*)
		ConfirmEnable : BOOL; (*Confirmation is enabled for this guard*)
	END_VAR
	VAR_OUTPUT
		Ready : BOOL; (*Function block is ready*)
		doUnlock : BOOL; (*DO - Unlock command*)
		Open : BOOL; (*Guard open*)
		Locked : BOOL; (*Guard is locked*)
		Unlocked : BOOL; (*Guard unlocked*)
		UnlockReady : BOOL; (*Guard is ready to be unlocked*)
		ConfirmReq : BOOL; (*Guard is waiting for confirmation*)
		Faulty : BOOL; (*Guard faulty*)
		FaultLock : BOOL; (*Error locking - lock true, safety false*)
		FaultLockOpen : BOOL; (*Error locking with guard open - lock true, safety false, diag false*)
		FaultUnlock : BOOL; (*Error unlocking - lock false, safety true*)
		FaultShortSafety : BOOL; (*Safe channel input not ok*)
		FaultShortDiag : BOOL; (*Short circuit on diag signal*)
		Fault1oo2 : BOOL; (*Error - safety true but diag false*)
	END_VAR
	VAR
		TON_Lock : TON; (*Blank time after lock command*)
		TON_Unlock : TON; (*Blank time after unlock command*)
		TON_Safe : TON; (*Blank time after safety input*)
		TOF_Unlock : TOF; (*Time frame after lock command*)
		TON_Diag : TON; (*Time before diDiag high*)
		TOF_Diag : TOF; (*Blank time after diDiag low*)
		DiagOk : BOOL := TRUE; (*Internal variable for ShortDiag alarm*)
		StConfirm : USINT; (*Confirmation state machine - actual state*)
	END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK SafetyZoneUnlock (*Safety zone unlock code - BTI  white/blue/yellow*)
	VAR_INPUT
		Enable : BOOL; (*Enable function block*)
		UnlockReq : BOOL; (*Request to unlock door*)
		Unlocked : BOOL; (*Door is unlocked*)
		EnableUnlock : BOOL; (*Enable door unlock*)
		Open : BOOL; (*Door is open*)
		OtherOpen : BOOL; (*At least another door is open*)
		ConfirmReq : BOOL; (*Zone needs door closed ackowledge*)
		Blink : BOOL; (*Blink input*)
		GuardFault : BOOL; (*Fault detected on guard*)
	END_VAR
	VAR_OUTPUT
		Ready : BOOL; (*Function block is ready*)
		LockedActive : BOOL; (*Current state is - door locked*)
		UnlockReqActive : BOOL; (*Current state is - unlock request in progress*)
		ConfirmedActive : BOOL; (*Current state is - door unlocked, closed, confirmed*)
		OpenActive : BOOL; (*Current state is - door open*)
		NotConfirmedActive : BOOL; (*Current state is - door unlocked, closed, not confirmed*)
		doChannelA : BOOL; (*Unlock pushbutton - led channel A output*)
		doChannelB : BOOL; (*Unlock pushbutton - led channel B output*)
		UnlockCmd : BOOL; (*Unlock door command*)
	END_VAR
	VAR
		StDoor : UINT; (*Door unlock state machine - current state*)
		FirstRun : BOOL := TRUE; (*First run after enable*)
		White : BOOL; (*White color led*)
		Blue : BOOL; (*Blue color led*)
		Yellow : BOOL; (*Yellow color led*)
	END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK GreasePerma (*Grease with Perma pump*)
	VAR_INPUT
		Enable : BOOL; (*Enable function block*)
		SetPulses : USINT; (*Number of grease pump pulses for each greasing cycle*)
		SetTurns : UDINT; (*Number of axis turns between each greasing cycle*)
		ActTurns : UDINT; (*Actual number of axis turns*)
		Test : BOOL; (*Force a greasing cycle*)
		diGreaseGreen : BOOL; (*DI - Green led*)
		diGreaseRed : BOOL; (*DI - Red led*)
	END_VAR
	VAR_OUTPUT
		Ready : BOOL; (*Function block is ready*)
		GreaseActive : BOOL; (*Greasing cycle running*)
		PulsesCount : USINT; (*Actual grease pulses count*)
		TurnsCount : UDINT; (*Axis turns elapsed since last greasing cycle*)
		Fault : BOOL; (*Grease faulty*)
		Empty : BOOL; (*Grease empty*)
		doGrease : BOOL; (*DO - Enable pump*)
	END_VAR
	VAR_IN_OUT
		OldActTurns : UDINT; (*Value of ActTurns sampled at the beginning of the greasing cycle*)
	END_VAR
	VAR
		StGrease : UINT; (*Grease state machine - current state*)
		GreaseEnable : BOOL; (*Enable pump*)
		TON_GreasePulse : TON; (*Lubrication pulse duration*)
		TON_GreaseWait : TON; (*Delay between pulses*)
		TON_GreaseFault : TON; (*Wait time before fault*)
		zzEdge00000 : BOOL;
	END_VAR
END_FUNCTION_BLOCK

FUNCTION DayOfWeek : USINT
	VAR_INPUT
		DateYear : INT; (*Current year*)
		DateMonth : INT; (*Currenth month*)
		DateDay : INT; (*Current day*)
	END_VAR
	VAR
		a : INT;
		b : INT;
		c : INT;
		FebDays : INT; (*Number of days of february*)
		MonthDays : INT; (*Number of days from the beginning of the year to the month benginning*)
		Days : INT; (*Number of days from the beginning of the year to the current day*)
	END_VAR
END_FUNCTION

FUNCTION tokenize : INT (*Tokenize a string*)
	VAR_INPUT
		pString : UDINT; (*Pointer to original string*)
		StrLen : UDINT; (*Buffer size*)
		Delim : USINT; (*Delimiter*)
		Separator : USINT; (*Separator*)
		pParamList : UDINT; (*Pointer to parameter list*)
		ParamLen : USINT; (*Maximum number of parameters*)
	END_VAR
	VAR
		Buffer : REFERENCE TO ARRAY[0..254] OF USINT; (*Image of original string*)
		ParamList : REFERENCE TO ARRAY[0..TOKENIZER_MAX_TOKEN] OF t_TokenizerToken; (*Image of parameter list*)
		StTokenizer : INT; (*Tokenizer state machine*)
		BufParam : ARRAY[0..8] OF USINT; (*Buffer for parameter name*)
		BufValue : ARRAY[0..13] OF USINT; (*Buffer for parameter value*)
		i : INT; (*Iterator*)
		j : INT; (*Iterator*)
		k : INT; (*Iterator*)
		TokenValid : BOOL; (*Token is valid*)
	END_VAR
END_FUNCTION

FUNCTION stringify : INT (*Stringfy a list of tokens*)
	VAR_INPUT
		pString : UDINT; (*Pointer to result string*)
		StrLen : UDINT; (*Buffer size*)
		Delim : USINT; (*Delimiter*)
		Separator : USINT; (*Separator*)
		pParamList : UDINT; (*Pointer to parameter list*)
		ParamLen : USINT; (*Maximum number of parameters*)
	END_VAR
	VAR
		Buffer : REFERENCE TO ARRAY[0..254] OF USINT; (*Image of destination string*)
		ParamList : REFERENCE TO ARRAY[0..TOKENIZER_MAX_TOKEN] OF t_TokenizerToken; (*Image of parameter list*)
		StStringify : INT; (*Stringify state machine*)
		BufParam : ARRAY[0..8] OF USINT; (*Buffer for parameter name*)
		BufValue : ARRAY[0..13] OF USINT; (*Buffer for parameter value*)
		i : INT; (*Iterator*)
		j : INT; (*Iterator*)
		k : INT; (*Iterator*)
		TokenValid : BOOL; (*Token is valid*)
	END_VAR
END_FUNCTION

FUNCTION FloatToFract : USINT (*Convert float to fraction*)
	VAR_INPUT
		InX : REAL; (*Input number*)
		pNum : UDINT; (*Pointer to fraction numerator (INT)*)
		pDen : UDINT; (*Pointer to fraction denominator (INT)*)
		Error : REAL; (*Maximum permissible error*)
	END_VAR
	VAR
		FracX : REAL; (*Fractional part of input number*)
		FloorN : INT; (*Floor - numerator*)
		LowerN : INT; (*Lower - numerator*)
		LowerD : INT; (*Lower - denominator*)
		MiddleN : INT; (*Middle - numerator*)
		MiddleD : INT; (*Middle - denominator*)
		UpperN : INT; (*Upper - numerator*)
		UpperD : INT; (*Upper - denominator*)
		Num : REFERENCE TO INT; (*Numerator*)
		Den : REFERENCE TO INT; (*Denominator*)
	END_VAR
END_FUNCTION

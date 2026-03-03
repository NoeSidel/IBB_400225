(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Package: MnUtils
 * File: MnUtils.st
 *******************************************************************)
FUNCTION_BLOCK Blinker

	TON_High.IN := IN AND NOT TON_Low.Q;
	TON_Low.IN := TON_High.Q;

	TON_High(PT := TimeHigh);
	TON_Low(PT := TimeLow);
	
	Q := TON_High.Q;

END_FUNCTION_BLOCK

(********************************************************************
* MnIsalpha
* Check if char is alphanumeric
*
* INPUT
*	USINT	c					char to check
*
* OUTPUT
*	BOOL	true if char is alphanumeric
*
********************************************************************)
FUNCTION MnIsalpha
	MnIsalpha	:= c >= 16#41 (* A *) AND c <= 16#5A (* Z *) OR	
					c >= 16#61 (* a *) AND c <= 16#7A (* z *);
		
END_FUNCTION
	
(********************************************************************
* MnIsdigit
* Check if char is a digit
*
* INPUT
*	USINT	c					char to check
*
* OUTPUT
*	BOOL	true if char is a digit
*
********************************************************************)
FUNCTION MnIsdigit
	
	MnIsdigit := (c >= 48 + 0) AND (c <= 48 + 9);			// c >= '0' and c <= '9'
	
END_FUNCTION

(********************************************************************
* MnIsspace
* Check if char is a space
*
* INPUT
*	USINT	c					char to check
*
* OUTPUT
*	BOOL	true if char is a space
*
********************************************************************)
FUNCTION MnIsspace
	MnIsspace	:= c = 16#20 OR		(* ' ' - space*)
					c = 16#09 OR	(* \t  - horizontal tab*)
					c = 16#0A OR	(* \n  - new line*)
					c = 16#0B OR	(* \v  - vertical tab*)
					c = 16#0C OR	(* \f  - feed*)
					c = 16#0D; 		(* \r  - carriage return*)
		
END_FUNCTION

(********************************************************************
* Normalizer
* Normalize a value
*
* INPUT
*	REAL	Input				input value
*	REAL	MinInput			lower boundary of input range
*	REAL	MaxInput			upper boundary of input range
*	REAL	MinOutput			lower boundary of output range
*	REAL	MaxOutput			upper boundary of output range
*	REAL	LimitToMinInput		limit input to MinInput
*	REAL	LimitToMaxInput		limit input to MaxInput
*
* OUTPUT
*	REAL	normalized output value
*
********************************************************************)
FUNCTION Normalizer
	IF LimitToMinInput THEN
		LimInput := MAX(MinInput, Input);
	ELSE
		LimInput := Input;
	END_IF
	
	IF LimitToMaxInput THEN
		LimInput := MIN(MaxInput, LimInput);
	END_IF
	
	IF (MaxInput - MinInput) <> 0 THEN
		Normalizer := (LimInput - MinInput) * (MaxOutput - MinOutput) / (MaxInput - MinInput) + MinOutput;
	ELSE
		//Error, avoid division by zero
		Normalizer := MinOutput;
	END_IF
	
END_FUNCTION

(********************************************************************
* ModBound
* Calculate MOD and limit between two numbers
*
* INPUT
*	DINT	in				input value
*	DINT	low				lower boundary of input range
*	DINT	high			upper boundary of input range
*
* OUTPUT
*	DINT	output value
*
********************************************************************)
FUNCTION ModBound
	diff := high - low + 1;
	IF diff <> 0 THEN
		ModBound := (in - low) MOD diff + low;
		IF ModBound < low THEN
			ModBound := (in - low) MOD diff + low + diff;
		END_IF
	END_IF
	
END_FUNCTION

(********************************************************************
* PackByte
* Pack an array of bool into a byte
*
* INPUT
*	REFECENCE TO BOOL[0..7]		pBool	pointer to array of bool to pack
*
* OUTPUT
*	BYTE	packed output value
*
********************************************************************)
FUNCTION PackByte
	PackByte := 0;
	FOR i := 0 TO 7 DO
		PackByte := PackByte OR SHL(BOOL_TO_BYTE(pBool[i]),i);
	END_FOR

END_FUNCTION


(********************************************************************
* UnpackByte
* Unpack a byte into an array of bool
*
* INPUT
*	BYTE	inByte			byte input value
*	UDINT	pBool			pointer to destination array of bool
*
* OUTPUT
*	BOOL
*
********************************************************************)
FUNCTION UnpackByte
	refBool ACCESS pBool;
	
	FOR i := 0 TO 7 DO
		refBool[i] := (SHR(inByte,i) AND 1) <> 0;
	END_FOR
	
	UnpackByte	:= TRUE;
	
END_FUNCTION


(********************************************************************
* PackBit
* Pack eight individual bool into a byte
*
* INPUT
*	BOOL	Bit0		bool at position 0 of byte
*	BOOL	Bit1		bool at position 1 of byte
*	BOOL	Bit2		bool at position 2 of byte
*	BOOL	Bit3		bool at position 3 of byte
*	BOOL	Bit4		bool at position 4 of byte
*	BOOL	Bit5		bool at position 5 of byte
*	BOOL	Bit6		bool at position 6 of byte
*	BOOL	Bit7		bool at position 7 of byte
*
* OUTPUT
*	BYTE	packed output value
*
********************************************************************)
FUNCTION PackBit
	PackBit := BOOL_TO_BYTE(Bit0);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit1),1);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit2),2);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit3),3);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit4),4);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit5),5);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit6),6);
	PackBit := PackBit OR SHL(BOOL_TO_BYTE(Bit7),7);
END_FUNCTION


(********************************************************************
* ShiftNotEmpty
* Check if an interval of the shift register holds at least one bottle
*
* INPUT
*	REFERENCE TO BOOL[0..999]	pShift		pointer to the shift register
*	USINT						StartPos	index of interval starting position
*	USINT						EndPos		index of interval end position
*
* OUTPUT
*	BOOL	true if the interval shift is not empty
*
********************************************************************)
FUNCTION ShiftNotEmpty
	ShiftNotEmpty	:= FALSE;
	FOR i := StartPos TO EndPos DO
		IF pShift[i] THEN
			ShiftNotEmpty	:= TRUE;
			EXIT;
		END_IF
	END_FOR

END_FUNCTION


(********************************************************************
* HeadFromShift
* Get carousel head number from shift register position
*
* INPUT
*	DINT	ShiftPos		shift register position
*	DINT	HeadAtZero		head at zero
*	DINT	HeadOffset		head offset
*	DINT	NumOfHeads		number of carousel heads
*
* OUTPUT
*	UINT	head at desired shift register position
*
********************************************************************)
FUNCTION HeadFromShift
	HeadFromShift	:= DINT_TO_INT(ModBound(HeadOffset + HeadAtZero - ShiftPos, 1, NumOfHeads));
END_FUNCTION


(********************************************************************
* BitSetRange
* Create a bitmask with a defined range
*
* INPUT
*	REFERENCE TO BYTE[0.99]		pMask		pointer to mask
*	UINT						Begin		first bit of range
*	UINT						End			last bit of range
*	USINT						Lenght		lenght of mask in bytes
*
* OUTPUT
*	BOOL	true if success
*
********************************************************************)
FUNCTION BitSetRange
IF Begin <= End AND Lenght > 0 THEN
		FOR i := 0 TO Lenght - 1 DO	
			//First part
			IF Begin >= (8*(i+1)) THEN
				pMask[i]	:= 0;
			ELSIF (Begin >= 8*i) AND ( Begin < 8*(i+1)) THEN
				pMask[i]	:= SINT_TO_BYTE(SHL(-1, Begin - 8*i));
			ELSE
				pMask[i]	:= 16#FF;
			END_IF
			
			//Second part
			IF End >= 8*(i+1) THEN
				pMask[i]	:= pMask[i] AND 16#FF;
			ELSIF (End >= 8*i) AND (End < 8*(i+1)) THEN
				pMask[i]	:= pMask[i] AND NOT SINT_TO_BYTE(SHL(-1, End - 8*i + 1));
			ELSE
				pMask[i]	:= 0;
			END_IF
		END_FOR
		BitSetRange := TRUE;
	ELSE
		BitSetRange	:= FALSE;
	END_IF
	
END_FUNCTION

(********************************************************************
* BitCheckOne
* Check if a range of bitmask is all one
*
* INPUT
*	REFERENCE TO BYTE[0.99]		pSource		pointer to source data
*	REFERENCE TO BYTE[0.99]		pMask		pointer to bit mask
*	USINT						Lenght		lenght of data in bytes
*
* OUTPUT
*	BOOL	true if success
*
********************************************************************)
FUNCTION BitCheckOne
	Result	:= TRUE;
	FOR i := 0 TO Lenght - 1 DO
		Result	:= Result AND ((pMask[i] AND pSource[i]) = pMask[i]);
		IF NOT Result THEN
			EXIT;
		END_IF
	END_FOR
	BitCheckOne	:= Result;
END_FUNCTION
	
(********************************************************************
* BitCheckZero
* Check if a range of bitmask is all zero
*
* INPUT
*	REFERENCE TO BYTE[0.99]		pSource		pointer to source data
*	REFERENCE TO BYTE[0.99]		pMask		pointer to bit mask
*	USINT						Lenght		lenght of data in bytes
*
* OUTPUT
*	BOOL	true if success
*
********************************************************************)
FUNCTION BitCheckZero
	Result	:= TRUE;
	FOR i := 0 TO Lenght - 1 DO
		Result	:= Result AND ((pMask[i] AND pSource[i]) = 0);
		IF NOT Result THEN
			EXIT;
		END_IF
	END_FOR
	BitCheckZero	:= Result;
END_FUNCTION

(********************************************************************
* Popcnt
* Count the number of one bits
*
* INPUT
*	UDINT		data		data at input
*
* OUTPUT
*	UINT		number of one bits in data
*
********************************************************************)
FUNCTION Popcnt
	buffer	:= data - ((SHR(data, 1)) AND 16#55555555);
	buffer	:= (buffer AND 16#33333333) + ((SHR(buffer, 2)) AND 16#33333333);
	buffer	:= SHR(((buffer + (SHR(buffer, 4)) AND 16#F0F0F0F) * 16#1010101), 24);
	Popcnt	:= UDINT_TO_UINT(buffer);
END_FUNCTION

(********************************************************************
* SafetyGuard
* Function block to handle a safety guard without lock
*
* INPUT
*	BOOL	Enable				enable function block
*	BOOL	diDiag				diagnostic input from micro
*	BOOL	siSafe				safety input from micro
*	BOOL	siChannelOk			safety input valid
*
* OUTPUT
*	BOOL	Ready				function block is ready
*	BOOL	Open				true if the guard is open
*	BOOL	Closed				guard is closed
*	BOOL	Faulty				true if the guard is faulty
*	BOOL	FaultShortSafety	safe channel input not ok
*	BOOL	Fault1oo2			error - safety true but diag false
*
********************************************************************)
FUNCTION_BLOCK SafetyGuard
	
	IF NOT Enable THEN
		
		Ready			:= FALSE;

		Open			:= FALSE;
		Closed			:= FALSE;
		Faulty			:= FALSE;
		FaultShortSafety	:= FALSE;
		Fault1oo2		:= FALSE;
		
		RETURN;
	END_IF
	
	//Timer
	TON_Safe.IN		:= siSafe;
	TON_Safe(PT:=T#1s);
	
	Open	:= NOT diDiag;
	Closed	:= TON_Safe.Q AND diDiag;
	
	//Fault code
	FaultShortSafety	:= NOT siChannelOk;						//Safety input invalid
	Fault1oo2			:= TON_Safe.Q AND NOT diDiag;			//Discrepancy between safety input and diDiag
	
	Faulty	:= FaultShortSafety OR Fault1oo2;
	
	Ready	:= TRUE;
	
END_FUNCTION_BLOCK


(********************************************************************
* SafetyGuardLock
* Function block to handle a safety guard with lock
*
* INPUT
*	BOOL	Enable				enable function block
*	BOOL	diDiag				diagnostic input from micro
*	BOOL	siSafe				safety input from micro
*	BOOL	siChannelOk			safety input valid
*	BOOL	soSafe				safety unlock to micro
*	BOOL	diUnlockReady		guard is ready to be unlocked from safety
*	BOOL	diConfirm			guard closed acknowledge
*	BOOL	UnlockReq			unlock request
*	BOOL	ConfirmEnable		confirmation is enabled for this guard
*
* OUTPUT
*	BOOL	Ready				function block is ready
*	BOOL	doUnlock			unlock command to safety cpu
*	BOOL	Open				true if the guard is open
*	BOOL	Locked				guard is closed and locked
*	BOOL	Unlocked			guard is unlocked
*	BOOL	UnlockReady			guard is ready to be unlocked
*	BOOL	ConfirmReq			guard is waiting for confirmation
*	BOOL	Faulty				true if the guard is faulty
*	BOOL	FaultLock			error locking - lock true, safety false
*	BOOL	FaultLockOpen		errore locking with guard open - lock true, safety false, diag false
*	BOOL	FaultUnlock			error unlocking - lock false, safety true
*	BOOL	FaultShortSafety	safe channel input not ok
*	BOOL	FaultShortDiag		short circuit on diag signal
*	BOOL	Fault1oo2			error - safety true but diag false
*
********************************************************************)
FUNCTION_BLOCK SafetyGuardLock

	IF NOT Enable THEN

		Ready			:= FALSE;

		doUnlock		:= FALSE;
		Open			:= FALSE;
		Locked			:= FALSE;
		Unlocked		:= FALSE;
		UnlockReady		:= FALSE;
		ConfirmReq		:= FALSE;
		Faulty			:= FALSE;
		FaultLock		:= FALSE;
		FaultLockOpen	:= FALSE;
		FaultUnlock		:= FALSE;
		FaultShortSafety	:= FALSE;
		FaultShortDiag	:= FALSE;
		Fault1oo2		:= FALSE;
		
		RETURN;
	END_IF
	
	//Timer
	TON_Safe.IN		:= siSafe;
	TON_Safe(PT:=T#1s);
	
	TON_Lock.IN		:= NOT soSafe;
	TON_Lock(PT:=T#1s);		   
	
	TON_Unlock.IN	:= soSafe;
	TON_Unlock(PT:=T#1s);
	
	TOF_Unlock.IN	:= soSafe;
	TOF_Unlock(PT:=T#350ms);
		
	TON_Diag.IN		:= diDiag;
	TON_Diag(PT:=T#500ms);
	
	TOF_Diag.IN		:= diDiag;
	TOF_Diag(PT:=T#500ms);
	
	//Status output
	Open			:= NOT TOF_Diag.Q;
	Locked			:= TON_Safe.Q;
	Unlocked		:= TON_Unlock.Q AND NOT siSafe;
	UnlockReady		:= diUnlockReady;
	
	IF NOT Unlocked THEN
		StConfirm := 0;
	END_IF
	
	CASE StConfirm OF
		0:
			//Closed and confirmed
			IF Open THEN
				StConfirm := 10;
			END_IF
		
		10:
			//Open
			IF NOT Open THEN
				IF ConfirmEnable THEN
					StConfirm := 20;
				ELSE
					StConfirm := 0;
				END_IF
			END_IF
		
		20:
			//Closed and not confirmed
			IF Open THEN
				StConfirm := 10;
			ELSIF diConfirm THEN
				StConfirm := 0;
			END_IF	
	END_CASE
	
	ConfirmReq	:= StConfirm = 20;
	
	//Fault code
	FaultLock		:= TON_Lock.Q AND NOT siSafe;				//Error locking
	FaultLockOpen	:= FaultLock AND NOT diDiag;				//Error locking with guard open
	FaultUnlock		:= TON_Unlock.Q AND siSafe;					//Error unlocking
	FaultShortSafety	:= NOT siChannelOk;						//Safety input invalid
	Fault1oo2		:= TON_Lock.Q AND siSafe AND NOT diDiag;	//Discrepancy between safety input and diDiag
	
	IF TOF_Unlock.IN THEN
		DiagOk	:= FALSE;
	ELSIF TOF_Unlock.Q AND NOT TOF_Unlock.IN AND NOT diDiag THEN
		DiagOk	:= TRUE;
	END_IF
	
	IF NOT TOF_Unlock.Q AND diDiag THEN
		FaultShortDiag	:= NOT DiagOk;							//Short circuit on diDiag
	END_IF
	
	Faulty	:= FaultLock OR FaultUnlock OR FaultShortSafety OR Fault1oo2 OR FaultShortDiag;
	
	//Unlock code
	IF UnlockReq AND UnlockReady THEN
		doUnlock	:= TRUE;									//Unlock the door
	ELSIF NOT UnlockReq AND TON_Diag.Q THEN
		doUnlock	:= FALSE;									//Lock the door
	END_IF

	Ready	:= TRUE;
	
END_FUNCTION_BLOCK

(********************************************************************
* SafetyZoneUnlock
* Function block to handle the lock/unlock command for a zone - BTI white/yellow/blue
*
* INPUT
*	BOOL	Enable				enable function block
*	BOOL	UnlockReq			request to unlock the zone
*	BOOL	Unlocked			all the doors in the zone are unlocked
*	BOOL	EnableUnlock		enable door unlock
*	BOOL	Open				at least one door in the zone is open
*	BOOL	OtherOpen			at least one other zone has an open door
*	BOOL	ConfirmReq			zone needs door closed ackowledge
*	BOOL	Blink				blinker input
*	BOOL	GuardFault			fault detected on guard 
*
* OUTPUT
*	BOOL	Ready				function block is ready
*	BOOL	LockedActive		zone is locked
*	BOOL	UnlockReqActive		zone is processing the unlock request
*	BOOL	ConfirmedActive		zone is closed and confirmed
*	BOOL	OpenActive			zone is open
*	BOOL	NotConfirmedActive	zone is closed and waiting for confirmation
*	BOOL	doChannelA			channel A led output
*	BOOL	doChannelB			channel B led output
*	BOOL	UnlockCmd			unlock command for doors
*
********************************************************************)
FUNCTION_BLOCK SafetyZoneUnlock
	
	IF NOT Enable THEN
		Ready			:= FALSE;
		
		LockedActive	:= FALSE;
		UnlockReqActive	:= FALSE;
		ConfirmedActive	:= FALSE;
		OpenActive		:= FALSE;
		NotConfirmedActive	:= FALSE;
		doChannelA		:= FALSE;
		doChannelB		:= FALSE;
		UnlockCmd		:= FALSE;
		
		FirstRun		:= TRUE;
	
		RETURN;
	END_IF
	
	//Initialize function block
	IF FirstRun THEN
		IF Open OR Unlocked THEN
			StDoor	:= 400;
		ELSE
			StDoor	:= 0;
		END_IF
	END_IF
	
	CASE StDoor OF
		0:
			StDoor	:= 100;
		
		100:
			//Door locked
			IF UnlockReq THEN
				StDoor	:= 200;
			END_IF
		
		200:
			//Request to unlock
			IF Unlocked THEN
				StDoor	:= 300;
			ELSIF NOT UnlockReq THEN
				StDoor	:= 100;
			END_IF
		
		300:
			//Door unlocked, closed, confirmed
			IF Open THEN
				StDoor	:= 400;
			ELSIF NOT UnlockReq THEN
				StDoor	:= 100;
			END_IF
		
		400:
			//Door unlocked, open
			IF NOT Open THEN
				IF ConfirmReq THEN
					StDoor	:= 500;
				ELSE
					StDoor	:= 300;
				END_IF
			END_IF
		
		500:
			//Door unlocked, closed, not confirmed
			IF Open THEN
				StDoor	:= 400;
			ELSIF NOT ConfirmReq THEN
				StDoor	:= 300;
			END_IF
	END_CASE

	//Current state
	LockedActive		:= StDoor = 100;
	UnlockReqActive		:= StDoor = 200;
	ConfirmedActive		:= StDoor = 300;
	OpenActive			:= StDoor = 400;
	NotConfirmedActive	:= StDoor = 500;
			
	//Unlock pushbutton led
	(*
	ChannelA	FALSE	TRUE	FALSE	TRUE
	
	ChannelB	FALSE	FALSE	TRUE	TRUE
	
	Color		OFF		YELLOW	BLUE	WHITE
	*)
	White		:= NOT GuardFault AND (LockedActive AND EnableUnlock OR UnlockReqActive AND Blink);
	Blue		:= NOT GuardFault AND (ConfirmedActive OR NotConfirmedActive AND Blink);
	Yellow		:= GuardFault AND Blink OR OpenActive;
	
	doChannelA	:= White OR Yellow;
	doChannelB	:= White OR Blue;
	
	//Output
	UnlockCmd	:= UnlockReqActive OR ConfirmedActive OR OpenActive OR NotConfirmedActive;
	Ready		:= TRUE;
	
	FirstRun	:= FALSE;
	
END_FUNCTION_BLOCK


(********************************************************************
* GreasePerma
* Grease with Perma pump
*
* INPUT
*	BOOL	Enable  			Enable function block
*	USINT	SetPulses			Number of grease pump pulses for each greasing cycle
*	UDINT	SetTurns			Number of axis turns between each greasing cycle
*	UDINT	ActTurns			Actual number of axis turns
*	BOOL	Test				Force a greasing cycle
*	BOOL	diGreaseGreen		DI - Green led
*	BOOL	diGreaseRed			DI - Red led
*
* OUTPUT
*	BOOL	Ready				Function block is ready
*	BOOL	GreaseActive		Greasing cycle running
*	USINT	PulsesCount			Actual grease pulses count
*	UDINT	TurnsCount			Axis turns elapsed since last greasing cycle
*	BOOL	Fault				Grease faulty
*	BOOL	Empty				Grease empty
*	BOOL	doGrease			DO - Enable pump
*
* IN_OUT
*	UDINT	OldActTurns			Value of ActTurns sampled at the beginning of the greasing cycle
*
* LED MEANING
*	green AND NOT red			ok
*	NOT green					error
*	green AND red				empty
*	
********************************************************************)
FUNCTION_BLOCK GreasePerma

	IF NOT Enable THEN
		Ready			:= FALSE;
		
		GreaseActive	:= FALSE;
		PulsesCount		:= 0;
		TurnsCount		:= 0;
		Fault			:= FALSE;
		Empty			:= FALSE;
		doGrease		:= FALSE;
		
		StGrease		:= 0;
		GreaseEnable	:= FALSE;
		
		RETURN;
	END_IF
	
	IF Fault THEN
		StGrease	:= 90;
	END_IF
	
	IF ActTurns <> 0 THEN
		TurnsCount	:= ActTurns - OldActTurns;
	ELSE
		TurnsCount	:= 0;								//ActTurns value not reliable. Don't start cycle
	END_IF
	
	CASE StGrease OF
		0:
			//Wait for
			GreaseActive		:= FALSE;
			
			IF (TurnsCount > SetTurns AND SetTurns <> 0) OR Test THEN
				OldActTurns		:= ActTurns;
				PulsesCount		:= 0;
				GreaseActive	:= TRUE;
				IF GreaseEnable THEN
					StGrease	:= 10;					//Start sequence
				ELSE
					StGrease	:= 20;					//Signal is low: skip wait time before
				END_IF
			END_IF

		10:
			//Signal low before a pulse
			GreaseEnable	:= FALSE;
			StGrease		:= 15;

		15:
			//Wait time before a pulse
			IF TON_GreaseWait.Q THEN
				StGrease := 20;
			END_IF
		
		20:
			//Signal high after a pulse
			GreaseEnable	:= TRUE;
			StGrease		:= 25;
			
		25:	
			//Wait for end of pulse time
			IF TON_GreasePulse.Q THEN
				StGrease := 30;
			END_IF
		
		30:
			PulsesCount	:= PulsesCount + 1;
			IF PulsesCount >= SetPulses THEN
				StGrease	:= 0;						//Cycle terminated - wait for new trigger
			ELSE
				StGrease	:= 10;						//Cycle in progress - Send another pulse
			END_IF
		
		90:
			//Fault
			GreaseActive		:= FALSE;
			IF NOT Fault THEN
				StGrease	:= 0;
			END_IF
		
	END_CASE

	//Output
	Ready		:= TRUE;
	doGrease	:= GreaseEnable;
	Fault		:= TON_GreaseFault.Q AND NOT diGreaseGreen;
	Empty		:= diGreaseGreen AND diGreaseRed;
	
	TON_GreasePulse.IN := doGrease;
	TON_GreasePulse(PT := T#90s);
	
	TON_GreaseWait.IN	:= NOT doGrease;
	TON_GreaseWait(PT := T#20s);
	
	TON_GreaseFault.IN	:= GreaseEnable;
	TON_GreaseFault(PT := T#5s);
	

END_FUNCTION_BLOCK

(********************************************************************
* DayOfWeek
* Function to calculate the day of the week starting from a date
*
* DayOfWeek := (Y + TRUNC[(Y-1)/4] - TRUNC[(Y-1)/100] + TRUNC[(Y-1)/400] + dd) MOD 7
* Y = current year
* dd = days from the beginning of the current year
*
* INPUT
*	INT		DateYear  			Input year
*	INT		DateMonth			Input month
*	INT		DateDay				Input day
*
* OUTPUT
*	USINT	DayOfWeek			Day of week
*	
********************************************************************)
FUNCTION DayOfWeek

	//Number of days of February
	IF (DateYear MOD 4) = 0 THEN
		FebDays		:= 29;
	ELSE
		FebDays		:= 28;
	END_IF
	
	//Days from the beginning of the year to each month beginning
	CASE DateMonth OF
		
		JANUARY:			
			MonthDays := 0;
		FEBRUARY:			
			MonthDays := 31;
		MARCH:				
			MonthDays := 31 + FebDays;
		APRIL:				
			MonthDays := 31 + FebDays + 31;
		MAY:				
			MonthDays := 31 + FebDays + 31 + 30;
		JUNE:				
			MonthDays := 31 + FebDays + 31 + 30 + 31;
		JULY:				
			MonthDays := 31 + FebDays + 31 + 30 + 31 + 30;
		AUGUST:				
			MonthDays := 31 + FebDays + 31 + 30 + 31 + 30 + 31;
		SEPTEMBER:			
			MonthDays := 31 + FebDays + 31 + 30 + 31 + 30 + 31 + 31;
		OCTOBER:			
			MonthDays := 31 + FebDays + 31 + 30 + 31 + 30 + 31 + 31 + 30;
		NOVEMBER:			
			MonthDays := 31 + FebDays + 31 + 30 + 31 + 30 + 31 + 31 + 30 + 31;
		DECEMBER:			
			MonthDays := 31 + FebDays + 31 + 30 + 31 + 30 + 31 + 31 + 30 + 31 + 30;
			
	END_CASE
	
	a			:= (DateYear - 1) / 4;
	b			:= (DateYear - 1) / 100;
	c			:= (DateYear - 1) / 400;
	Days		:= MonthDays + DateDay;										//Day from the beginning of the year to today
	DayOfWeek	:= INT_TO_USINT((DateYear + a - b + c + Days) MOD 7);		//Day of the week	

END_FUNCTION

(********************************************************************
* FloatToFract
* Function to convert float number to fraction 
*
* INPUT
*	REAL	InX					Input value
*	UDINT	pNum				Pointer to numerator (INT)
*	UDINT	pDen				Pointer to denominator (INT)
*	REAL	Error				Maximum rounding error
*
* OUTPUT
*	BOOL	FloatToFract		true if input values are ok
*	
********************************************************************)
FUNCTION FloatToFract
	IF pNum = 0 OR pDen = 0 OR Error = 0 THEN
		//Invalid input values
		FloatToFract := FALSE;
		RETURN;
	END_IF
	
	Num ACCESS pNum;
	Den ACCESS pDen;
	
	FloorN	:= TRUNC(brmfloor(InX));
	FracX	:= InX - FloorN;
	IF FracX < Error THEN
		Num	:= FloorN;
		Den	:= 1;
	ELSIF 1 - Error < FracX THEN
		Num	:= FloorN+1;
		Den	:= 1;
	ELSE
		//The lower fracion is 0/1
		LowerN	:= 0;
		LowerD	:= 1;
		
		//The upper fraction is 1/1
		UpperN	:= 1;
		UpperD	:= 1;
		
		WHILE TRUE DO
			//The middle fraction is (LowerN + UpperN) / ( LowerD + UpperD)
			MiddleN	:= LowerN + UpperN;
			MiddleD	:= LowerD + UpperD;
			
			//If x + Error < middle
			IF MiddleD * (FracX+Error) < MiddleN THEN
				//Middle is new upper
				UpperN	:= MiddleN;
				UpperD	:= MiddleD;
				
				//Else if middle < x - Error
			ELSIF MiddleN < (FracX - Error) * MiddleD THEN
				//Middle is the new lower
				LowerN	:= MiddleN;
				LowerD	:= MiddleD;
				
				//Else middle is the best fraction
			ELSE
				Num	:= FloorN * MiddleD + MiddleN;
				Den	:= MiddleD;
				EXIT;
			END_IF
			
		END_WHILE

	END_IF
	
	FloatToFract := TRUE;
	
END_FUNCTION
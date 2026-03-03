(* Check divisor for SINT division *)
FUNCTION CheckDivSint
	IF divisor = 0 THEN
		CheckDivSint := 1;
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivSint');
		ForcePageFault();
	ELSE
		CheckDivSint := divisor;
	END_IF
END_FUNCTION

(* Check divisor for USINT division *)
FUNCTION CheckDivUsint
	IF divisor = 0 THEN
		CheckDivUsint := 1;
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivUsint');
		ForcePageFault();
	ELSE
		CheckDivUsint := divisor;
	END_IF
END_FUNCTION

(* Check divisor for INT division *)
FUNCTION CheckDivInt
	IF divisor = 0 THEN
		CheckDivInt := 1;
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivInt');
		ForcePageFault();
	ELSE
		CheckDivInt := divisor;
	END_IF
END_FUNCTION

(* Check divisor for UINT division *)
FUNCTION CheckDivUint
	IF divisor = 0 THEN
		CheckDivUint := 1;
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivUint');
		ForcePageFault();
	ELSE
		CheckDivUint := divisor;
	END_IF
END_FUNCTION

(* Check divisor for DINT division *)
FUNCTION CheckDivDint
	IF divisor = 0 THEN
		CheckDivDint := 1;
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivDint');
		ForcePageFault();
	ELSE
		CheckDivDint := divisor;
	END_IF
END_FUNCTION

(* Check divisor for UDINT division *)
FUNCTION CheckDivUdint
	IF divisor = 0 THEN
		CheckDivUdint := 1;
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivUdint');
		ForcePageFault();
	ELSE
		CheckDivUdint := divisor;
	END_IF
END_FUNCTION

(* Check divisor for REAL division *)
FUNCTION CheckDivReal
	IF divisor = 0 THEN
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivReal');
		ForcePageFault();
	END_IF
	CheckDivReal := divisor;
END_FUNCTION

(* Check divisor for LREAL division *)
FUNCTION CheckDivLReal
	IF divisor = 0 THEN
		MakeEntry(55555, FALSE, 0, 0, 'CheckDivLReal');
		ForcePageFault();
	END_IF
	CheckDivLReal := divisor;
END_FUNCTION

(* Check range for array access *)
FUNCTION CheckBounds
	IF index < lower THEN
		CheckBounds := lower;
		MakeEntry(55555, TRUE, index, lower, 'CheckBounds');
		ForcePageFault();
	ELSIF index > upper THEN
		CheckBounds := upper;
		MakeEntry(55555, TRUE, index, upper, 'CheckBounds');
		ForcePageFault();
	ELSE
		CheckBounds := index;
	END_IF
END_FUNCTION

(* Check range for enumeration *)
FUNCTION CheckRange
	IF value < lower THEN
		CheckRange := lower;
		MakeEntry(55555, TRUE, value, lower, 'CheckRange');
		ForcePageFault();
	ELSIF value > upper THEN
		CheckRange := upper;
		MakeEntry(55555, TRUE, value, upper, 'CheckRange');
		ForcePageFault();
	ELSE
		CheckRange := value;
	END_IF
END_FUNCTION

(* Check range for subrange of signed data types *)
FUNCTION CheckSignedSubrange
	IF value < lower THEN
		CheckSignedSubrange := lower;
		MakeEntry(55555, TRUE, value, lower, 'CheckSignedSubrange');
		ForcePageFault();
	ELSIF value > upper THEN
		CheckSignedSubrange := upper;
		MakeEntry(55555, TRUE, value, upper, 'CheckSignedSubrange');
		ForcePageFault();
	ELSE
		CheckSignedSubrange := value;
	END_IF
END_FUNCTION

(* Check range for subrange of unsigned data types *)
FUNCTION CheckUnsignedSubrange
	IF value < lower THEN
		CheckUnsignedSubrange := lower;
		MakeEntry(55555, TRUE, value, lower, 'CheckUnsignedSubrange');
		ForcePageFault();
	ELSIF value > upper THEN
		CheckUnsignedSubrange := upper;
		MakeEntry(55555, TRUE, value, upper, 'CheckUnsignedSubrange');
		ForcePageFault();
	ELSE
		CheckUnsignedSubrange := value;
	END_IF
END_FUNCTION

(* Check address when reading dynamic variables *)
FUNCTION CheckReadAccess
	IF address = 0 THEN
		MakeEntry(55555, FALSE, 0, 0, 'Read from NULL');
		ForcePageFault();
	END_IF
	CheckReadAccess := 0;
END_FUNCTION

(* Check address when writing dynamic variables *)
FUNCTION CheckWriteAccess
	IF address = 0 THEN
		MakeEntry(55555, FALSE, 0, 0, 'Write to NULL');
		ForcePageFault();
	END_IF
	CheckWriteAccess := 0;
END_FUNCTION

(* Makes an entry (log book entry) in the error log book *)
FUNCTION MakeEntry
	ST_name(0, ADR(taskname), ADR(group));
	brsstrcpy(ADR(out_text),ADR(text));
	brsstrcat(ADR(out_text),ADR(' > task: '));
	brsstrcat(ADR(out_text),ADR(taskname));
	IF showLimits THEN
		brsstrcat(ADR(out_text),ADR(' > req: '));
		brsitoa(reqValue, ADR(num));
		brsstrcat(ADR(out_text),ADR(num));
		brsstrcat(ADR(out_text),ADR(' / lim: '));
		brsitoa(limitValue, ADR(num));
		brsstrcat(ADR(out_text),ADR(num));
	END_IF
	brsstrcat(ADR(out_text),ADR(' > backtrace in next entry'));
	ERRxwarning(errorNumber, reqValue, ADR(out_text));
	MakeEntry := ADR(out_text);
END_FUNCTION

(* Forces a page fault to be able to trace back the line that caused the problem *)
FUNCTION ForcePageFault
	brsmemset(0, 0, 1);
	ForcePageFault := 0;
END_FUNCTION

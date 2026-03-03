
ACTION ACT_TPM:

	//Machine pressure
	MCHmi.TPM.MachinePressure.Actual		:= MCHmi.ActPressure;
	MCHmi.TPM.MachinePressure.Max			:= 7000;
	MCHmi.TPM.MachinePressure.Min			:= 0;
	MCHmi.TPM.MachinePressure.Nominal		:= MCConfig.MinPressure;
	MCHmi.TPM.MachinePressure.NominalShow	:= TRUE;
	
END_ACTION

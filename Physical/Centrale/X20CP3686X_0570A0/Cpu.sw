<?xml version="1.0" encoding="utf-8"?>
<?AutomationStudio FileVersion="4.9"?>
<SwConfiguration CpuAddress="SL1" xmlns="http://br-automation.co.at/AS/SwConfiguration">
  <TaskClass Name="Cyclic#1">
    <Task Name="MachFast" Source="MachineController.MachFast.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="HandFast" Source="Handling.HandFast.prg" Memory="UserROM" Language="IEC" Debugging="true" />
  </TaskClass>
  <TaskClass Name="Cyclic#2">
    <Task Name="VMaster" Source="Handling.VirtualMaster.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="VStep" Source="Handling.VirtualStep.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="VDouble" Source="Handling.VirtualDouble.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Carousel" Source="Handling.Carousel.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Plates" Source="Handling.Plates.Plates.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Belt" Source="Handling.Plates.Belt.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Star1In" Source="Handling.StarAlone.Star1In.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Star2In" Source="Handling.StarAlone.Star2In.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Star1Out" Source="Handling.StarAlone.Star1Out.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Star2Out" Source="Handling.StarAlone.Star2Out.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Worm" Source="Handling.Worm.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Worm2" Source="Handling.Worm2.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="WormOut" Source="Handling.WormOut.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="HeadLift" Source="Handling.HeadLift.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="ConvIn" Source="Handling.ConvIn.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="ConvOut" Source="Handling.ConvOut.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="IBB" Source="Handling.IBB.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="VisionVer" Source="Handling.VisionVer.prg" Memory="UserROM" Language="IEC" Debugging="true" />
  </TaskClass>
  <TaskClass Name="Cyclic#3">
    <Task Name="MachineCon" Source="MachineController.MachineController.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Handling" Source="Handling.Handling.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Utilities" Source="MachineController.Utilities.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="MachHmi" Source="MachineController.MachHmi.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="HandHmi" Source="Handling.HandHmi.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="Coder" Source="Handling.Coder.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="LabelCheck" Source="Handling.LabelCheck.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="IBBEncoder" Source="Handling.IBBEncoder.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="EIT" Source="MachineController.EIT.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="SafetyCtrl" Source="Handling.SafetyCtrl.prg" Memory="UserROM" Language="IEC" Debugging="true" />
  </TaskClass>
  <TaskClass Name="Cyclic#4">
    <Task Name="MotorData" Source="Handling.MotorData.prg" Memory="UserROM" Language="IEC" Debugging="true" />
  </TaskClass>
  <TaskClass Name="Cyclic#5">
    <Task Name="GlobalFM" Source="MachineController.GlobalFM.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="MachineFM" Source="MachineController.MachineFM.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="HandlingFM" Source="Handling.HandlingFM.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="PlatesFM" Source="Handling.Plates.PlatesFM.prg" Memory="UserROM" Language="IEC" Debugging="true" />
    <Task Name="ConvXchg" Source="MachineController.ConvXchg.prg" Memory="UserROM" Language="IEC" Debugging="true" />
  </TaskClass>
  <DataObjects>
    <DataObject Name="ETHIP" Source="MachineController.ETHIP.dob" Memory="UserROM" Language="Simple" />
    <DataObject Name="Acp10sys" Source="" Memory="UserROM" Language="Binary" />
    <DataObject Name="assl21" Source="" Memory="UserROM" Language="Binary" />
  </DataObjects>
  <NcDataObjects>
    <NcDataObject Name="acp10etxen" Source="acp10etxen.dob" Memory="UserROM" Language="Ett" />
    <NcDataObject Name="BrushlessA" Source="Axis.Brushless.BrushlessA.dob" Memory="UserROM" Language="Apt" />
    <NcDataObject Name="BrushlessI" Source="Axis.Brushless.BrushlessI.dob" Memory="UserROM" Language="Ax" />
    <NcDataObject Name="VirtualAxi" Source="Axis.Virtual.VirtualAxis.dob" Memory="UserROM" Language="Vax" />
    <NcDataObject Name="PSUA" Source="Axis.PSU.PSUA.dob" Memory="UserROM" Language="Apt" />
    <NcDataObject Name="CoderI" Source="Axis.Coder.CoderI.dob" Memory="UserROM" Language="Ax" />
    <NcDataObject Name="CoderA" Source="Axis.Coder.CoderA.dob" Memory="UserROM" Language="Apt" />
  </NcDataObjects>
  <Binaries>
    <BinaryObject Name="TCData" Source="" Memory="SystemROM" Language="Binary" />
    <BinaryObject Name="CfgRecipe" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="CfgAxis" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="OpcArMap" Source="" Memory="UserROM" Language="Binary" TransferOnlyIfNotOnTarget="true" />
    <BinaryObject Name="ashwd" Source="" Memory="SystemROM" Language="Binary" />
    <BinaryObject Name="User" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="Role" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="acp10cfg" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="Acp10map" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="sysconf" Source="" Memory="SystemROM" Language="Binary" />
    <BinaryObject Name="asnxdb2" Source="" Memory="SystemROM" Language="Binary" />
    <BinaryObject Name="arconfig" Source="" Memory="SystemROM" Language="Binary" />
    <BinaryObject Name="asfw" Source="" Memory="SystemROM" Language="Binary" />
    <BinaryObject Name="iomap" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="Config" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="Config_1" Source="" Memory="UserROM" Language="Binary" />
    <BinaryObject Name="udbdef" Source="" Memory="UserROM" Language="Binary" />
  </Binaries>
  <Libraries>
    <LibraryObject Name="Runtime" Source="Libraries.Runtime.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="Operator" Source="Libraries.Operator.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsIecCon" Source="Libraries.AsIecCon.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="astime" Source="Libraries.astime.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="ArSvcReg" Source="Libraries.ArSvcReg.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="brsystem" Source="Libraries.brsystem.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="sys_lib" Source="Libraries.sys_lib.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="standard" Source="Libraries.standard.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsBrStr" Source="Libraries.AsBrStr.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="FileIO" Source="Libraries.FileIO.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsTCP" Source="Libraries.AsTCP.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsARCfg" Source="Libraries.AsARCfg.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="DataObj" Source="Libraries.DataObj.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="ASMcDcs" Source="Libraries.ASMcDcs.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MnUtils" Source="Libraries.MnUtils.lby" Memory="UserROM" Language="IEC" Debugging="true" />
    <LibraryObject Name="AsBrMath" Source="Libraries.AsBrMath.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsEthIP" Source="Libraries.AsEthIP.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="IecCheck" Source="Libraries.IecCheck.lby" Memory="UserROM" Language="IEC" Debugging="true" />
    <LibraryObject Name="MTBasics" Source="Libraries.MTBasics.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MTTypes" Source="Libraries.MTTypes.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MTFilter" Source="Libraries.MTFilter.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsIOMMan" Source="Libraries.AsIOMMan.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsETH" Source="Libraries.AsETH.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="Acp10man" Source="Libraries.Acp10man.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="Acp10par" Source="Libraries.Acp10par.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="NcGlobal" Source="Libraries.NcGlobal.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="Acp10_MC" Source="Libraries.Acp10_MC.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="Acp10sim" Source="Libraries.Acp10sim.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MpAxis" Source="Libraries.MpAxis.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MpBase" Source="Libraries.MpBase.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MpCom" Source="Libraries.MpCom.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MpFile" Source="Libraries.MpFile.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MpRecipe" Source="Libraries.MpRecipe.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="SIDEL_Lib" Source="Libraries.SIDEL_Lib.lby" Memory="UserROM" Language="IEC" Debugging="true" />
    <LibraryObject Name="AsICMP" Source="Libraries.AsICMP.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="powerlnk" Source="" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="ETHIP_COM" Source="Libraries.ETHIP_COM.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MnSafe" Source="Libraries.MnSafe.lby" Memory="UserROM" Language="IEC" Debugging="true" />
    <LibraryObject Name="AsEPL" Source="Libraries.AsEPL.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsIOAcc" Source="Libraries.AsIOAcc.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="AsSafety" Source="Libraries.AsSafety.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="MTData" Source="Libraries.MTData.lby" Memory="UserROM" Language="binary" Debugging="true" />
  </Libraries>
</SwConfiguration>
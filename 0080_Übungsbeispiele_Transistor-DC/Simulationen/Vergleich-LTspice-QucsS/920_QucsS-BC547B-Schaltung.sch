<Qucs Schematic 26.2.0>
<Properties>
  <View=221,-1,1642,600,0.769111,0,24>
  <Grid=10,10,1>
  <DataSet=920_QucsS-BC547B-Schaltung.dat>
  <DataDisplay=920_QucsS-BC547B-Schaltung.dpl>
  <OpenDisplay=0>
  <Script=920_QucsS-BC547B-Schaltung.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
</Symbol>
<Components>
  <R R1 1 520 180 15 -26 1 3 "1 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <GND * 1 520 360 0 0 0 0>
  <GND * 1 280 170 0 0 0 0>
  <.DC DC1 1 290 330 0 34 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <R R2 1 410 210 -114 -19 1 1 "500 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <Vdc V1 1 280 140 18 -26 0 1 "5 V" 1>
  <NutmegEq NutmegEq1 1 320 430 -29 18 0 0 "ALL" 1 "IB=( V(VCC)- V(B)) / 500k" 1 "IC=( V(VCC)- V(C)) / 1k" 1 "B=IC / IB" 1>
  <_BJT T1 1 520 300 8 -26 0 0 "npn" 0 "2.39e-14" 0 "1.008" 0 "1.004" 0 "0.1357" 0 "0.1144" 0 "63.2" 0 "25.9" 0 "3.545e-15" 0 "1.541" 0 "6.272e-14" 0 "1.243" 0 "294.3" 0 "7.946" 0 "1" 0 "1e-06" 0 "0.85" 0 "0.4683" 0 "1" 0 "1.358e-11" 0 "0.65" 0 "0.3279" 0 "3.728e-12" 0 "0.3997" 0 "0.2955" 0 "0.6193" 0 "0" 0 "0.75" 0 "0.333" 0 "0.9579" 0 "4.391e-10" 0 "120" 0 "2.643" 0 "0.7495" 0 "1e-32" 0 "26.85" 0 "0" 0 "1" 0 "1" 0 "0" 0 "1" 0 "1" 0 "0" 0 "0" 0 "3" 0 "1.11" 0 "26.85" 0 "1.0" 0 "yes" 0 "BJT Extended" 1 "BC547B" 1>
</Components>
<Wires>
  <520 330 520 360 "" 0 0 0 "">
  <520 210 520 270 "C" 530 210 26 "">
  <520 120 520 150 "" 0 0 0 "">
  <410 300 490 300 "B" 450 270 46 "">
  <410 240 410 300 "" 0 0 0 "">
  <410 120 410 180 "" 0 0 0 "">
  <280 110 280 110 "VCC" 280 80 0 "">
  <520 120 520 120 "VCC" 520 90 0 "">
  <410 120 410 120 "VCC" 410 90 0 "">
</Wires>
<Diagrams>
  <Tab 690 122 548 72 3 #c0c0c0 1 00 1 0 1 1 1 0 1 1 1 0 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/v(b)" #0000ff 0 4 1 0 0 0>
	<"ngspice/v(c)" #0000ff 0 4 1 0 0 0>
	<"ngspice/v(vcc)" #0000ff 0 4 1 0 0 0>
	<"ngspice/ic" #0000ff 0 3 1 0 0 0>
	<"ngspice/ib" #0000ff 0 3 1 0 0 0>
	<"ngspice/b" #0000ff 0 3 1 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Tab>
</Diagrams>
<Paintings>
</Paintings>

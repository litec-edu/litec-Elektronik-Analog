<Qucs Schematic 26.2.0>
<Properties>
  <View=-1,90,1107,771,1.0464,66,0>
  <Grid=10,10,1>
  <DataSet=010_npn-Schaltbetrieb.dat>
  <DataDisplay=010_npn-Schaltbetrieb.dpl>
  <OpenDisplay=0>
  <Script=010_npn-Schaltbetrieb.m>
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
  <R R1 1 210 310 -33 -59 1 0 "10 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <R R2 1 310 360 -101 -20 1 1 "10 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <R R3 1 410 200 -101 -20 1 1 "1 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <GND * 1 410 420 0 0 0 0>
  <GND * 1 310 420 0 0 0 0>
  <GND * 1 120 420 0 0 0 0>
  <GND * 1 130 210 0 0 0 0>
  <_BJT T1 1 410 310 8 -26 0 0 "npn" 0 "1e-16" 0 "1" 0 "1" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "1.5" 0 "0" 0 "2" 0 "200" 1 "1" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0.75" 0 "0.33" 0 "0" 0 "0.75" 0 "0.33" 0 "1.0" 0 "0" 0 "0.75" 0 "0" 0 "0.5" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "26.85" 0 "0.0" 0 "1.0" 0 "1.0" 0 "0.0" 0 "1.0" 0 "1.0" 0 "0.0" 0 "0.0" 0 "3.0" 0 "1.11" 0 "26.85" 0 "1.0" 0 "yes" 0 "Generic" 0 "Generic" 0>
  <.DC DC1 1 400 490 0 34 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <NutmegEq NutmegEq1 1 120 500 -29 18 0 0 "ALL" 1 "BF=200" 1 "IB=( V(in) - V(B) ) / 10k - V(B) / 10k" 1 "IC=( V(VCC) - V(C) ) / 1k" 1 "UE=IB / (IC / BF )" 1>
  <Vdc Uq 1 130 180 18 -26 0 1 "5 V" 1>
  <S4Q_V Uein 1 120 350 -50 -26 1 1 "5V" 0 "" 0 "" 0 "" 0 "" 0>
  <.SW SW1 1 400 560 0 56 0 0 "DC1" 1 "lin" 1 "VUein" 1 "0" 1 "5" 1 "2" 1>
</Components>
<Wires>
  <410 130 410 170 "" 0 0 0 "">
  <410 230 410 280 "C" 430 230 26 "">
  <410 340 410 420 "" 0 0 0 "">
  <310 310 310 330 "" 0 0 0 "">
  <240 310 310 310 "" 0 0 0 "">
  <310 390 310 420 "" 0 0 0 "">
  <120 310 180 310 "in" 130 270 18 "">
  <120 310 120 320 "" 0 0 0 "">
  <120 380 120 420 "" 0 0 0 "">
  <310 310 380 310 "B" 350 280 42 "">
  <410 130 410 130 "VCC" 410 100 0 "">
  <130 150 130 150 "VCC" 130 120 0 "">
</Wires>
<Diagrams>
  <Tab 600 233 635 83 3 #c0c0c0 1 00 1 0 1 1 1 0 1 1 1 0 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/sw1.v(in)" #0000ff 0 3 0 0 0 0>
	<"ngspice/sw1.v(b)" #0000ff 0 3 1 0 0 0>
	<"ngspice/sw1.v(c)" #0000ff 0 3 1 0 0 0>
	<"ngspice/sw1.ib" #0000ff 0 3 1 0 0 0>
	<"ngspice/sw1.ic" #0000ff 0 3 1 0 0 0>
	<"ngspice/sw1.ue" #0000ff 0 3 1 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Tab>
</Diagrams>
<Paintings>
</Paintings>

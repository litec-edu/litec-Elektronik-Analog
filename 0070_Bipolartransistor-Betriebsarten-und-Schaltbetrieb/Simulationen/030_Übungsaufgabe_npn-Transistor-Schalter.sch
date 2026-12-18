<Qucs Schematic 26.2.0>
<Properties>
  <View=182,-399,1505,473,0.826446,0,0>
  <Grid=10,10,1>
  <DataSet=030_Übungsaufgabe_npn-Transistor-Schalter.dat>
  <DataDisplay=030_Übungsaufgabe_npn-Transistor-Schalter.dpl>
  <OpenDisplay=0>
  <Script=030_Übungsaufgabe_npn-Transistor-Schalter.m>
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
  <GND * 1 800 190 0 0 0 0>
  <GND * 1 650 220 0 0 0 0>
  <R R1 1 560 130 -26 15 0 0 "10 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <R R2 1 650 190 15 -26 0 1 "10 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <GND * 1 470 0 0 0 0 0>
  <GND * 1 470 210 0 0 0 0>
  <DIODE_SPICE D1 1 800 40 -106 -37 1 3 "LED_RED" 1 "" 0 "" 0 "" 0 "" 0 "2" 0 "D" 0>
  <_BJT T1 1 800 130 8 -26 0 0 "npn" 0 "1e-16" 0 "1" 0 "1" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "1.5" 0 "0" 0 "2" 0 "200" 1 "1" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0.75" 0 "0.33" 0 "0" 0 "0.75" 0 "0.33" 0 "1.0" 0 "0" 0 "0.75" 0 "0" 0 "0.5" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "26.85" 0 "0.0" 0 "1.0" 0 "1.0" 0 "0.0" 0 "1.0" 0 "1.0" 0 "0.0" 0 "0.0" 0 "3.0" 0 "1.11" 0 "26.85" 0 "1.0" 0 "yes" 0 "Generic" 0 "Generic" 0>
  <Vpulse V1 1 470 180 -81 -26 1 1 "0 V" 1 "5 V" 1 "1 ms" 1 "2 ms" 1 "10 us" 0 "10 us" 0>
  <.TR TR1 1 980 -160 0 56 0 0 "lin" 1 "0" 1 "3 ms" 1 "30001" 0 "Trapezoidal" 0 "2" 0 "1 ns" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
  <Vdc V2 1 470 -30 18 -26 0 1 "5 V" 1>
  <NutmegEq NutmegEq1 1 1180 -140 -29 18 0 0 "ALL" 1 "IB=( V(in)-V(B) ) / 10e3 - V(B)/10e3" 1 "IC=( V(VCC)-V(A) ) / 1e3" 1 "ue=IC / IB" 1>
  <R R3 1 800 -60 15 -26 0 1 "150 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <SpiceModel SpiceModel1 1 390 -250 -28 18 0 0 ".MODEL LED_RED D (IS=93.2P RS=42M N=3.73 BV=4 IBV=10U CJO=2.97P VJ=.75 M=.333 TT=4.32U)" 1 "" 0 "" 0 "" 0 "Line_5=" 0>
</Components>
<Wires>
  <800 10 800 -30 "A" 820 -30 14 "">
  <800 100 800 70 "C" 820 60 11 "">
  <770 130 650 130 "B" 760 100 13 "">
  <650 160 650 130 "" 0 0 0 "">
  <650 130 590 130 "" 0 0 0 "">
  <800 -90 800 -120 "" 0 0 0 "">
  <530 130 470 130 "in" 490 100 53 "">
  <800 190 800 160 "" 0 0 0 "">
  <470 130 470 150 "" 0 0 0 "">
  <800 -120 800 -120 "VCC" 800 -150 0 "">
  <470 -60 470 -60 "VCC" 470 -90 0 "">
</Wires>
<Diagrams>
  <Rect 970 109 381 99 3 #c0c0c0 1 00 1 0 0.0005 0.003 0 0 1 5 1 -1 2 1 315 0 225 1 0 0 "time" "" "">
	<"ngspice/tran.v(in)" #0000ff 0 3 0 0 0 0>
	<"ngspice/tran.v(c)" #ff0000 0 3 0 0 0 0>
	<"ngspice/tran.v(a)" #ff00ff 1 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
  <Rect 970 259 381 99 3 #c0c0c0 1 00 1 0 0.0005 0.003 1 -0.5 5 5.5 1 -1 2 1 315 0 225 1 0 0 "time" "" "">
	<"ngspice/tran.ic" #0000ff 0 3 0 0 0 0>
	<"ngspice/tran.ib" #ff0000 0 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
  <Rect 970 409 381 99 3 #c0c0c0 1 00 1 0 0.0005 0.003 0 0 5 20 1 -1 2 1 315 0 225 1 0 0 "time" "" "">
	<"ngspice/tran.ue" #0000ff 0 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>

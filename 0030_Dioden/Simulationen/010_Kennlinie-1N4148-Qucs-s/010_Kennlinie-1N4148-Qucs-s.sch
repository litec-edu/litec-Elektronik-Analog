<Qucs Schematic 26.2.0>
<Properties>
  <View=10,-24,1301,403,1.11915,259,0>
  <Grid=10,10,1>
  <DataSet=010_Kennlinie-1N4148-Qucs-s.dat>
  <DataDisplay=010_Kennlinie-1N4148-Qucs-s.dpl>
  <OpenDisplay=0>
  <Script=010_Kennlinie-1N4148-Qucs-s.m>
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
  <Diode D1 1 510 240 15 -26 0 1 "222p" 1 "1.65" 1 "4p" 0 "0.333" 0 "0.7" 0 "0.5" 0 "0" 0 "0" 0 "2" 0 "68.6m" 0 "5.76n" 0 "26.85" 0 "0" 0 "1" 0 "1" 0 "75" 0 "1 mA" 0 "26.85" 0 "3.0" 0 "1.11" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "26.85" 0 "1.0" 0 "normal" 0 "yes" 0 "Diodes" 1 "1N4148" 1>
  <GND * 1 510 310 0 0 0 0>
  <R R1 1 510 50 15 -26 0 1 "150" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <Vdc V1 1 280 210 18 -26 0 1 "4 V" 1>
  <IProbe Pr1 1 510 130 -38 -26 0 3>
  <.DC DC1 1 280 350 0 34 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <.SW SW1 1 280 420 0 56 0 0 "DC1" 1 "lin" 1 "V1" 1 "-4 V" 1 "4 V" 1 "801" 1>
</Components>
<Wires>
  <280 290 510 290 "" 0 0 0 "">
  <280 240 280 290 "" 0 0 0 "">
  <280 20 280 180 "" 0 0 0 "">
  <280 20 510 20 "" 0 0 0 "">
  <510 80 510 100 "" 0 0 0 "">
  <510 160 510 210 "an" 540 160 33 "">
  <510 290 510 270 "" 0 0 0 "">
  <510 310 510 290 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 700 200 200 200 3 #c0c0c0 1 00 0 -4 1 1 0 -0.005 0.005 0.02 1 -1 0.5 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/sw1.i(pr1)@sw1.v(an)" #0000ff 3 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>

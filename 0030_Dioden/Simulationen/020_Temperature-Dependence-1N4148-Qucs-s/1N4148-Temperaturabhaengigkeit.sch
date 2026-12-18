<Qucs Schematic 26.2.0>
<Properties>
  <View=13,55,1436,869,0.768212,0,187>
  <Grid=10,10,1>
  <DataSet=1N4148-Temperaturabhaengigkeit.dat>
  <DataDisplay=1N4148-Temperaturabhaengigkeit.dpl>
  <OpenDisplay=0>
  <Script=1N4148-Temperaturabhängigkeit.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Erstellt von:>
  <FrameText2=Datum:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
</Symbol>
<Components>
  <Diode D1 1 380 170 15 -26 0 1 "222p" 1 "1.65" 1 "4p" 0 "0.333" 0 "0.7" 0 "0.5" 0 "0" 0 "0" 0 "2" 0 "68.6m" 0 "5.76n" 0 "26.85" 0 "0" 0 "1" 0 "1" 0 "75" 0 "1 mA" 0 "26.85" 0 "3.0" 0 "1.11" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "26.85" 0 "1.0" 0 "normal" 0 "yes" 0 "Diodes" 1 "1N4148" 1>
  <GND * 1 380 260 0 0 0 0>
  <GND * 1 110 270 0 0 0 0>
  <VProbe Pr_Uf 1 310 170 -31 28 1 3>
  <Vdc V1 1 110 170 18 -26 0 1 "4V" 1>
  <R R1 1 210 90 -26 15 0 0 "150" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <.SW SW1 1 210 490 0 56 0 0 "DC1" 1 "lin" 1 "V1" 1 "-4V" 1 "4V" 1 "801" 1>
  <IProbe Pr_If 1 310 90 -26 16 0 0>
  <.DC DC1 1 210 330 0 34 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <SpiceOptions SpiceOptions1 1 240 410 -34 18 0 0 "DEVICE" 1 "TEMP=75" 1>
</Components>
<Wires>
  <380 90 380 130 "" 0 0 0 "">
  <380 200 380 210 "" 0 0 0 "">
  <330 160 350 160 "" 0 0 0 "">
  <350 130 350 160 "" 0 0 0 "">
  <380 130 380 140 "" 0 0 0 "">
  <350 130 380 130 "" 0 0 0 "">
  <330 180 340 180 "" 0 0 0 "">
  <340 180 340 210 "" 0 0 0 "">
  <380 210 380 260 "" 0 0 0 "">
  <340 210 380 210 "" 0 0 0 "">
  <110 200 110 270 "" 0 0 0 "">
  <110 90 110 140 "" 0 0 0 "">
  <110 90 180 90 "" 0 0 0 "">
  <240 90 280 90 "" 0 0 0 "">
  <340 90 380 90 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 540 470 240 160 3 #c0c0c0 1 00 1 -4 2 4 1 -4.47866 2 1.26537 1 -0.00214224 0.01 0.0235642 315 0 225 1 0 0 "" "" "">
	<"ngspice/sw1.i(vpr_if)" #62a0ea 0 3 0 0 1 0>
	<"ngspice/sw1.v(pr_uf)" #ff0000 0 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
  <Rect 540 720 240 160 3 #c0c0c0 1 00 0 -4 1 1 0 0 0.005 0.025 1 -1 1 1 315 0 225 1 0 0 "U_F" "I_F" "">
	<"ngspice/sw1.i(vpr_if)@sw1.v(pr_uf)" #0000ff 1 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>

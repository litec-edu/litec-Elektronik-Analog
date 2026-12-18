<Qucs Schematic 26.1.1>
<Properties>
  <View=-312,-31,1098,956,0.775155,0,0>
  <Grid=10,10,1>
  <DataSet=010_qucs-Einweggleichrichter.dat>
  <DataDisplay=010_qucs-Einweggleichrichter.dpl>
  <OpenDisplay=0>
  <Script=010_qucs-Einweggleichrichter.m>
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
  <GND * 1 150 190 0 0 0 0>
  <Diode D1 1 170 100 -68 -85 0 2 "76.9p" 0 "1.45" 0 "26.5p" 0 "0.333" 0 "0.7" 0 "0.5" 0 "0" 0 "0" 0 "2" 0 "42m" 0 "4.32u" 0 "26.85" 0 "0" 0 "1" 0 "1" 0 "1k" 0 "1 mA" 0 "26.85" 0 "3.0" 0 "1.11" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "0.0" 0 "26.85" 0 "1.0" 0 "normal" 0 "yes" 0 "Diodes" 1 "1N4007" 1>
  <S4Q_V V1 1 -110 150 -162 -23 1 1 "SIN(0 325.27 50)" 1 "" 0 "" 0 "" 0 "" 0>
  <R R1 1 350 150 15 -26 0 1 "100 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <IProbe Amp_probe 1 300 100 -53 15 0 0>
  <.TR TR1 1 -80 260 0 56 0 0 "lin" 1 "0" 1 "40ms" 1 "4001" 0 "Trapezoidal" 0 "2" 0 "1 ns" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
  <Tr Tr1 1 -40 150 -29 38 0 0 "0.02608695652173913" 1>
  <GND * 1 -110 180 0 0 0 0>
</Components>
<Wires>
  <150 190 350 190 "" 0 0 0 "">
  <330 100 350 100 "" 0 0 0 "">
  <200 100 270 100 "" 0 0 0 "">
  <350 100 350 120 "" 0 0 0 "">
  <350 180 350 190 "" 0 0 0 "">
  <-110 120 -70 120 "" 0 0 0 "">
  <-110 180 -70 180 "" 0 0 0 "">
  <-10 120 0 120 "" 0 0 0 "">
  <0 100 140 100 "in" 40 70 127 "">
  <0 100 0 120 "" 0 0 0 "">
  <-10 190 150 190 "" 0 0 0 "">
  <-10 180 -10 190 "" 0 0 0 "">
  <350 100 350 100 "out" 380 70 0 "">
</Wires>
<Diagrams>
  <Rect 120 520 240 160 3 #c0c0c0 1 00 1 0 0.01 0.04 1 -13.1824 10 13.1824 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/tran.v(in)" #62a0ea 1 3 0 0 0>
	<"ngspice/tran.v(out)" #ff0000 1 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>

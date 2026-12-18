<Qucs Schematic 26.2.0>
<Properties>
  <View=-337,89,1170,625,0.848663,95,0>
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
  <Vdc V2 1 130 180 18 -26 0 1 "5 V" 1>
  <Vrect V1 1 120 350 -84 -26 1 1 "5 V" 1 "1 ms" 1 "1 ms" 1 "1 us" 0 "1 us" 0 "0 ns" 0 "0 V" 1>
  <.TR TR1 1 140 480 0 56 0 0 "lin" 1 "0" 1 "4 ms" 1 "20001" 0 "Trapezoidal" 0 "2" 0 "1 ns" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
  <SpiceModel BC547B 1 240 160 -28 18 0 0 ".model BC547B NPN(IS=2.39E-14 NF=1.008 ISE=3.545E-15 NE=1.541 BF=294.3 IKF=0.1357 VAF=63.2 NR=1.004 ISC=6.272E-14 NC=1.243 BR=7.946 IKR=0.1144 VAR=25.9 RB=1 IRB=1.00E-06 RBM=1 RE=0.4683 RC=0.85 XTB=0 EG=1.11 XTI=3 CJE=1.358E-11 VJE=0.65 MJE=0.3279 TF=4.391E-10 XTF=120 VTF=2.643 ITF=0.7495 PTF=0 CJC=3.728E-12 VJC=0.3997 MJC=0.2955 XCJC=0.6193 TR=1.00E-32 CJS=0 VJS=0.75 MJS=0.333 FC=0.9579 Vceo=45 Icrating=100m mfg=NXP)\n" 0 "" 0 "" 0 "" 0 "Line_5=" 0>
  <NPN_SPICE Q1 1 410 310 11 1 0 0 "BC547B" 1 "" 0 "" 0 "" 0 "" 0>
</Components>
<Wires>
  <410 130 410 170 "" 0 0 0 "">
  <410 230 410 280 "C" 430 230 26 "">
  <410 340 410 420 "" 0 0 0 "">
  <310 310 310 330 "" 0 0 0 "">
  <240 310 310 310 "" 0 0 0 "">
  <310 390 310 420 "" 0 0 0 "">
  <180 310 120 310 "in" 130 280 55 "">
  <120 310 120 320 "" 0 0 0 "">
  <120 380 120 420 "" 0 0 0 "">
  <380 310 310 310 "B" 350 280 42 "">
  <410 130 410 130 "VCC" 410 100 0 "">
  <130 150 130 150 "VCC" 130 120 0 "">
</Wires>
<Diagrams>
  <Rect 550 380 240 160 3 #c0c0c0 1 00 1 0 0.2 1 1 -0.1 0.5 1.1 1 -0.1 0.5 1.1 315 0 225 1 0 0 "" "" "">
	<"ngspice/tran.v(in)" #0000ff 1 3 0 0 0 0>
	<"ngspice/tran.v(c)" #ff0000 1 3 0 0 0 0>
  <legend vis="0" x="0" y="0"/>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>

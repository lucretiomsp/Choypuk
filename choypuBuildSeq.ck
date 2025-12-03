// @ Domenico Cipriani 2025

SndBuf rim => Gain mixer => dac;
"samples/Rim98.wav" => rim.read;

BeeThree organ => mixer;


fun void playEvent (StkInstrument inst , float noteNumber , float gateTime) {

    Std.mtof(noteNumber) => inst.freq;
    1 => inst.noteOn;
    gateTime::second => now;
    1 => inst.noteOff;


}

98 => float bpm;
(60 / bpm / 4) => float perfFreq; 

 [1 , 0 , 0 , 1 , 0 , 0 , 1 , 0] @=> int gates [];
 [38 , 60 , 53] @=> int notes[];
 0 => int seqIndex;

while (true) {
    
    if (gates[seqIndex] == 1)
    {
    playEvent(organ , notes[seqIndex%notes.size()] , 0.2);
    <<< seqIndex%notes.size() >>>;
    // 0 => rim.pos;
    }
    perfFreq::second => now;
    (seqIndex + 1 ) % gates.size() => seqIndex;
}
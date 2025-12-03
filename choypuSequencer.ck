@import "choypuTypes.ck";

public class Sequencer
{
 
 string seqKey;
 int gates [];
 float notes[];
 float durations [];
 0 => int noteIndex;
 
 // constructor
 fun Sequencer() {

 }
 // member Functions
 fun void to(string seqKey) {
    this @=> Performance.seqs[seqKey];
 }

}
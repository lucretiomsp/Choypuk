
public class Performance {
    
    static Sequencer seqs[];
    0 => int transportStep;
    135 => float bpm;
    (60.0 / bpm / 4.0) => float freq;
    
    // constructor
    fun Performance() {
        
    }

    // member functions

    fun void incrementTransportStep() {
        while (true) 
        {
        transportStep + 1 => transportStep;
        <<< transportStep >>>;
        freq::second => now;
        }
    }
   
     

}




//// ########################

// SEQUENCER CLASS.  ########

//   ########################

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
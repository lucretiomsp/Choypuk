public class Performance {
    
    0 => int transportStep;
    135 => float bpm;
    (60.0 / bpm / 4.0) => float freq;
    
    // constructor
    fun Performance() {
        
    }

    // member functions

    fun incrementTransportStep() {
        while (true) 
        {
        transportStep + 1 => transportStep;
        <<< transportStep >>>;
        freq::second => now;
        }
    }
}
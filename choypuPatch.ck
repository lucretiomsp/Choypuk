@import "choypuPerformance.ck";

Performance p;

spork~ p.incrementTransportStep();

while (true)
{
    //do nothing
   10::second => now;
}
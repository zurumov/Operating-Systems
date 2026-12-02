public class Partition {
  
  int baseAddress; // base address
  int size;        // size 
  boolean isFree;  // is it free?

  Partition(int ba, int s) {
    baseAddress = ba;
    size = s;
    isFree = true;
  }
}

public class OperatingSystem {
  public String processTail;
  private int pidCounter;
  public ArrayList<PCB> processTable;
  public ArrayList<Partition> partitionTable;
  public int partitionCount;

  

  public OperatingSystem(int partitions) {
    this.processTail = "hhhhssss";
    pidCounter = 0;
    processTable = new ArrayList<PCB>();
    partitionTable = new ArrayList<Partition>();
    partitionCount = partitions;
  }
  
  public int getNewPID(){
    return pidCounter++;
  }
  
  public void call(char instruction) {
    // 1. Check for Software Traps (Special Instructions)
    if (instruction == '$') {
      pc.ram.initialise();
      pc.cpu.PCR = 0;
    }else if (instruction == ' '){
      pc.cpu.PCR = 0;
    }
  }
  
  public void boot() { 
    // 1. Initialize partitions 
    setupFixedPartitions();
    sim.addToLog("os> Boot completed. Idle Process (PID 0) initialized.");
  }
  
  private void setupFixedPartitions() {
    // 1. Determine User Partition sizes
    int partitionSize = pc.ram.size / partitionCount;
    int currentAddress = 0;
    // 2. Populate the Table with Partition
    for(int i=0; i<partitionCount; i++ ) {
      partitionTable.add(new Partition(currentAddress, partitionSize));
      currentAddress += partitionSize;
    }
    
  }
}

/////////////////////////////////////////

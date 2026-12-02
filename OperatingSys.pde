public class OperatingSystem {
  private int pidCounter;
  public String processTail;
  
  public int partitionCount;
  public ArrayList<PCB> processTable;
  public ArrayList<Partition> partitionTable;
  public ArrayList<PCB> readyQueue;
  public ArrayList<PCB> newQueue;
  public ArrayList<PCB> blockQueue;
  public String request; // Transit variable for filename
  public PCB active;    // Transit variable for the process being handled
  public PCB suspended; // To store a preempted process
  public PCB idlePCB;   // default IDLE process

  // Kernel Information
  public boolean inKernelRoutine;
  public String kernelCode;
  public HashMap<Character, KernelRoutine> kernel;
  
  //Interrupt information
  public HashMap<Character, IRQ> ivtLookup; // The OS uses this for Fast Access  
  
  public OperatingSystem(int partitions) {
    this.processTail = "hhhhssss";
    pidCounter = 0;
    this.processTable = new ArrayList<PCB>();
    this.partitionTable = new ArrayList<Partition>();
    this.partitionCount = partitions;
  }
  
  private void setupFixedPartitions() {      
    // 1. Determine User Partition sizes
    // Calculate remaining RAM after reserving space for the kernel
    int userPartSize = pc.ram.size / partitionCount;
    
    // 2. Populate the Table with User Partitions
    int currentAddress = 0;
    for (int i = 0; i < partitionCount; i++) {
      // Add a new partition starting where the previous one ended
      partitionTable.add(new Partition(currentAddress, userPartSize));
      currentAddress += userPartSize;
    }
    
    sim.addToLog("os> Partition Table created with " + (partitionCount + 1) + " slots.");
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
  
  public void jumpTo(char routineID) {
  //ToDo
  }
  
  public void boot() {  
    setupFixedPartitions();
    sim.addToLog("os> Boot completed. Idle Process (PID 0) initialized.");
  }
  
  public int getNewPID(){
    return pidCounter++;
  }
}

/////////////////////////////////////////

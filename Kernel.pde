public abstract class KernelRoutine {
  char id;           // The capital letter (e.g., 'S', 'K')
  int entryAddress;  // The index of the FIRST '*' in the kernel string
  int exitAddress;   // The index of the capital letter itself

  KernelRoutine(char id) {
    this.id = id;
  }

  // This is the Java logic the student will write
  public abstract void execute(); 
}
/////////////////////////////////////

public class IdleProcess extends KernelRoutine {
  
  IdleProcess() {
    super('I');
  }

  @Override
  public void execute() {
    // Reset the PCR to its own address to loop forever
    pc.cpu.PCR = this.entryAddress; 
    
    // Ensure we stay in kernel mode
    pc.cpu.privilegeBit = true;
    sim.addToLog("os> System Idle");
  }
}

/////////////////////////////////////

public class KeyboardRoutine extends KernelRoutine {
  
  KeyboardRoutine() {
    super('K');
  }

  @Override
  public void execute() {
    os.inKernelRoutine = true;
    // 1. Consume the key directly from the hardware's ArrayList
    //add code here
    
    // 2. Information Flow: Update the 'request' transit variable
    //add code here
    
    // 3. Check if there are more keys waiting. If yes, ring the alarm again.
    //add code here

    sim.addToLog("os> Keyboard Routine executed. Request for: " + os.request);

    // 3. Information Flow: Chain to the next routine (Process Creator)
    sim.addToLog("os> Starting process creator");
    os.jumpTo('C'); 
  }
}

///////////////////////////////////////////

public class CreatorRoutine extends KernelRoutine {
  
  CreatorRoutine() {
    super('C');
  }

  @Override
  public void execute() {
    // 1. If there was a process running (except idle), "suspend" it so we don't lose it


    // 2. Instantiate the new PCB
    // Base address -1 because 'M' hasn't allocated RAM yet

    
    // 3. Register the new process to the process table and the newQueue

    
    // 4. Set the 'active' pointer to the NEW process
    // This tells the upcoming Memory Manager ('M') which one to load

    
    sim.addToLog("os> Created " + newProcess.filename + " (Size: " + newProcess.codeSize + ")");
    sim.addToLog("os> Starting the memory Manager");
    os.jumpTo('M');
  }
}

///////////////////////////////////////


public class MemoryManagerRoutine extends KernelRoutine {
  
  MemoryManagerRoutine() {
    super('M');
  }

  @Override
  public void execute() {
    Partition selectedPart = null;
    
    // 1. Search for a partition that is both FREE and LARGE ENOUGH 
    
      
      // Compare partition limit against the PCB's processSize 
      

    // --- SUCCESS PATH ---
    //if a partition is found
      //set it taken
      //set the active process base address to tht partitions BA
      
      sim.addToLog("os> Memory allocated. Using Partition at "+selectedPart.baseAddress);
      sim.addToLog("os> Starting Writer.");
      //Jump to the writter routine
      

    // --- FAILURE PATH ---
    //if no appropriate partition is found

      // Clean up the failed attempt

      
      // start the scheduler
      sim.addToLog("os> Starting scheduler");
      
    
  }
}

/////////////////////////////////////////

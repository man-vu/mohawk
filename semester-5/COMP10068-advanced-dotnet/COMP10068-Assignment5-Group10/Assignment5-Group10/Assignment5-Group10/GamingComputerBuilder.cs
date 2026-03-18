using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Class used to build a gaming computer with high specs
    /// </summary>
    public class GamingComputerBuilder : ComputerBuilder
    {
        /// <summary>
        /// The computer to contain the parts
        /// </summary>
        private Computer Computer = new Computer();

        /// <summary>
        /// The case of the computer
        /// </summary>
        private Case _case = new Case(365, 190, 365, 3, 3);

        /// <summary>
        /// The cpu of the computer
        /// </summary>
        private CPU _cpu = new CPU(3.90, CPUManufacturer.AMD, "AM4", 32, 8);

        /// <summary>
        /// The graphics card of the computer
        /// </summary>
        private GraphicsCard _graphicsCard =  new GraphicsCard(3, 4.0, 10000, 8704);

        /// <summary>
        /// The hard drive of the computer
        /// </summary>
        private HardDrive _hardDrive = new HardDrive(1000, HardDriveType.SSD, 550, 520);

        /// <summary>
        /// The memory of the computer
        /// </summary>
        private Memory _memory = new Memory(2666, 2666, MemoryType.DDR4, 8);
        
        /// <summary>
        /// Adds the case to the computer
        /// </summary>
        public void AddCase()
        {
            Computer.Case = _case;
        }

        /// <summary>
        /// Adds the cpu to the computer
        /// </summary>
        public void AddCpu()
        {
            Computer.CPU = _cpu;
        }

        /// <summary>
        /// Adds the graphic card to the computer
        /// </summary>
        public void AddGraphicsCard()
        {
            Computer.GraphicsCard = _graphicsCard;
        }

        /// <summary>
        /// Adds the hard drive to the computer
        /// </summary>
        public void AddHardDrive()
        {
            Computer.HardDrive = _hardDrive;
        }

        /// <summary>
        /// Adds the memory to the computer
        /// </summary>
        public void AddMemory()
        {
            Computer.Memory = _memory;
        }

        /// <summary>
        /// Adds the motherboard to the computer
        /// </summary>
        public void AddMotherboard()
        {
            Computer.Motherboard = new Motherboard(4, 100, 5, FormFactor.MicroATX, 3,
                _cpu, _memory, _graphicsCard);
               
        }

        // Returns the instanced computer
        public Computer GetResult()
        {
            return Computer;
        }
    }
}

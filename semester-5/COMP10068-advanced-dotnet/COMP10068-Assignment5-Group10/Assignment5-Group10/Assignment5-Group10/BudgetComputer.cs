using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Builder class to build a budget computer with cheaper parts
    /// </summary>
    public class BudgetComputer : ComputerBuilder
    {
        /// <summary>
        /// The budget computer for parts to be added to
        /// </summary>
        private Computer Computer = new Computer();

        /// <summary>
        /// Budget case
        /// </summary>
        private Case _case = new Case(300, 150, 300, 2, 1);

        /// <summary>
        /// Budget CPU
        /// </summary>
        private CPU _cpu = new CPU(3.0, CPUManufacturer.AMD, "AM3", 16, 4);

        /// <summary>
        /// Budget graphics card
        /// </summary>
        private GraphicsCard _graphicsCard = new GraphicsCard(2, 3.0, 5000, 4100);

        /// <summary>
        /// Budget hard drive
        /// </summary>
        private HardDrive _hardDrive = new HardDrive(1000, HardDriveType.HDD, 300, 290);

        /// <summary>
        /// Budget memory
        /// </summary>
        private Memory _memory = new Memory(1900, 1866, MemoryType.DDR3, 6);

        /// <summary>
        /// Adds case to computer
        /// </summary>
        public void AddCase()
        {
            Computer.Case = _case;
        }

        /// <summary>
        /// Adds cpu to computer
        /// </summary>
        public void AddCpu()
        {
            Computer.CPU = _cpu;
        }

        /// <summary>
        /// Adds grahics card to computer
        /// </summary>
        public void AddGraphicsCard()
        {
            Computer.GraphicsCard = _graphicsCard;
        }

        /// <summary>
        /// Adds hard drive to computer
        /// </summary>
        public void AddHardDrive()
        {
            Computer.HardDrive = _hardDrive;
        }

        /// <summary>
        /// Adds memory to the computer
        /// </summary>
        public void AddMemory()
        {
            Computer.Memory = _memory;
        }

        /// <summary>
        /// Adds motherboard to computer
        /// </summary>
        public void AddMotherboard()
        {
            Computer.Motherboard = new Motherboard(4, 100, 5, FormFactor.MicroATX, 3,
                _cpu, _memory, _graphicsCard);

        }

        /// <summary>
        /// Returns the computer in its current state
        /// </summary>
        /// <returns>The computer</returns>
        public Computer GetResult()
        {
            return Computer;
        }
    }
}

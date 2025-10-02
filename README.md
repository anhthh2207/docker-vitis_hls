# Docker Solution for Vitis HLS

Certain versions of **Vivado** and **Vitis HLS** only support a narrow range of Ubuntu versions.  
Running Vitis HLS in a Docker container can solve this limitation.  

This repository provides a **Makefile-based setup** that helps you quickly create a Docker environment to run Xilinx tools seamlessly, regardless of your main Ubuntu version.

---

## Tested Environment

This repository has been tested with the following configuration:

| Machine Model           | CPU                        | OS                   | Docker Image  | Vivado Installer                                                                 |
|--------------------------|----------------------------|----------------------|---------------|---------------------------------------------------------------------------------|
| Lenovo ThinkPad P1 Gen 7 | Intel® Core™ Ultra 7 165H | Ubuntu 24.04.3 LTS   | `ubuntu:20.04`| [Xilinx Unified 2020.2.111232 Installer](https://www.xilinx.com/support/download/index.html/content/xilinx/en/downloadNav/vivado-design-tools/archive.html) |

---

## Usage

1. **Install Prerequisites**
   - Make sure you have **Docker** installed on your machine.  
   - Ensure your system supports `xhost` (required for GUI in Docker containers).  

2. **Download the Vivado Installer**
   - Get the corresponding installer.  
   - Place it into the **root directory** of this repository.  
   - Update the configuration in the `Makefile` if needed for your setup.  

3. **Run Setup**
   From the repository root, run:  

   ```bash
   make all


# UEC2 - results for lab 1-7
Here is a quick description of each lab. Each one of them was a first step and reference on how to implement certain basics functionalities on Basys3. Gained knowledge and practice was then used in the project - for me it was game: Basys Tanks.

## lab_1 - VGA display
The goal of the lab was to write a timing controller for a standard VGA screen with dimensions of 800x600 and a refresh rate of 60Hz.

## lab_2 - First drawings on VGA display
Building on top of previous lab - this lab involves writing a module that displays a rectangle on a VGA screen at set position toghether with interface connecting the VGA modules.

## lab_3 - Object movement on VGA display
Here we added background and concept of displaying one thing over the other. Then we implemented basic movement of the object using connected mouse (through PS2 Interface)

## lab_4 - using ROM memory for graphics and more advanced movements
This labs' aim was to display a rectangle with an AGH logo on the screen, moved by a mouse. When the mouse button is pressed, the rectangle should fall by gravity onto the screen and then bounce back with a specified damping coefficient.

## lab_5 - Text display
On this lab we focused on displaying a rectangle with specific text content on the screen. Default rectangle would be 32 x 8 characters in size, with each character 8 x 16 pixels in size.

## lab_6 - UART implementation
Here we didn't use VGA display and any previous implementations - however we implemented basic comunication with Basys3 using UART protocol. ASCII characters were sent from Picocom to Basys3 at specified baud rate and displayed on 7-seg LED display. Then loopback was implemented to send back to terminal each character that was sent to FPGA. 

## lab_7 - Simple microprocessor architecture
Similarly to previous lab - we didnt use previous labs other that UART. Here we got familiar with simple microprocessor architecture implemented on FPGA and got hang of the instruction set used in this example. Then we wrote machine code (assembly -> .bin files) and we tested the code on Basys3.

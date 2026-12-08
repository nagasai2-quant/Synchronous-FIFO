# Synchronous-FIFO
1. Design of 8 bit 8 entry Synchronous FIFO which utilises 2 4 bit pointers for Reading and Writing.
2. Implemented logic to detect status of FIFO by using Warp-around Tracking (by MSB of read and write pointers).
3. Developed a Randomised self-checking testbench to verify data integrity , FIFO Ordering , Pointer warp-around , Overflow and Underflow Protection.

# Gtk Waveform
<img width="1813" height="283" alt="image" src="https://github.com/user-attachments/assets/d00d2fbf-a13b-479c-951b-08c58519b9f4" /><br>
1. clk as clock signal 
2. cmd as operation specifier {00 -> Idle ; 10 -> Write ; 01 -> Read ; 11 -> Simultaneous Read and Write}
3. datain as 8 bit data input.
4. dataout as 8 bit data output.
5. rst_n as Active low reset signal 

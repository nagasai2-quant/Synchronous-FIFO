module SyncFifo(cmd,rst_n,clk,datain,dataout);
input clk,rst_n;
input [7:0] datain;
input [1:0] cmd;       // 10 -> write ; 01 - > read ; 11 -> Write and read simultaneously 
output reg [7:0] dataout;

reg [7:0] data [0:7];
reg [3:0] Wpointer , Rpointer;
reg [2:0] flag;       // 010 -> Full ; 001 -> Empty ; 100 -> Overflow ; 101 -> Underflow 

always @(posedge clk) begin
  if(!rst_n) begin
    Wpointer <= 4'h0;
    Rpointer <= 4'h0;
  end else if((cmd == 2'b10) & (flag != 3'b010)) begin 
    data[Wpointer[2:0]] <= datain;
    Wpointer <= Wpointer + 1;
  end else if((cmd == 2'b01) & (flag != 3'b001)) begin
    dataout <= data[Rpointer[2:0]];
    Rpointer <= Rpointer + 1;
  end else if( (cmd == 2'b11) & ((flag != 3'b001) & (flag != 3'b010))) begin
    data[Wpointer[2:0]] <= datain;
    Wpointer <= Wpointer + 1;
    dataout <= data[Rpointer[2:0]];
    Rpointer <= Rpointer + 1;
  end else begin
  end;
end;

always @(*) begin
  if(Wpointer[2:0] == Rpointer[2:0]) begin
    if(Wpointer[3] == Rpointer[3]) begin
      flag = 3'b001;
    end else begin
      flag = 3'b010;
    end;
  end else begin
    flag = 3'b000;
  end;
end;   

endmodule;

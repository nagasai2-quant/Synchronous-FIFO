module SyncFifo_tb();
reg  clk , rst_n;
reg [7:0] datain;
reg [1:0] cmd;
wire [7:0] dataout;

SyncFifo syfi(cmd,rst_n,clk,datain,dataout);

initial clk = 0;
always #2 clk = ~clk;

integer i,j;
reg [7:0] data [0:7];

initial begin
  $dumpfile("SyncFifo.vcd");
  $dumpvars(0,SyncFifo_tb);
  
  rst_n = 0;
  cmd = 2'b00;
  datain = 0;

  @(negedge clk) rst_n = 1;
  
  // Test 1 -> Full length write and read 

  for(i = 0 ; i < 8 ; i = i + 1) begin
    @(negedge clk) begin
      cmd = 2'b10;
      datain = $urandom_range(255,0);
      data[i] = datain;
    end;
      
  end;

  for(i = 0 ; i < 8 ; i = i + 1) begin
    @(negedge clk)  cmd = 2'b01;

    @(posedge clk)  begin
      #1;
      if(dataout !== data[i]) begin 
        $display("1@ Failed at %1d",i);
        $finish;
      end else begin 
        if(i == 7) $display("1@ Success");
      end;
    end;
  end;

   // Test 2 -> Circular buffer Working 
  
  for(i = 0 ; i < 5 ; i = i + 1) begin
    @(negedge clk) begin
      cmd = 2'b10;
      datain = $urandom_range(255,0);
      data[i] = datain;
    end;
  end;
  
  for(i = 0 ; i < 2 ; i = i + 1) begin
    @(negedge clk) cmd = 2'b01;

    @(posedge clk)  begin
       #1;
      if(dataout !== data[i]) begin
        $display("2@ Failed at %1d",i);  
        $finish; 
      end;
    end;
  end;

  for(i = 5 ; i < 5 + 2 ; i = i + 1) begin
    @(negedge clk) begin
      cmd = 2'b10;
      datain = $urandom_range(255,0);
      data[i] = datain;
    end;
  end;

  for(i = 2 ; i < 7 ; i = i + 1) begin
    @(negedge clk) cmd = 2'b01;

    @(posedge clk) begin
      #1;
      if(dataout !== data[i])  begin
        $display("2@ Failed at %1d",i);
        $finish;
      end;
    end;
  end;

  for(i = 0 ; i < 4 ; i = i + 1) begin
    @(negedge clk) begin
      cmd = 2'b10;
      datain = $urandom_range(255,0);
      data[i] = datain;
    end;
  end;

  for(i = 0 ; i < 4 ; i = i + 1) begin
    @(negedge clk) cmd = 2'b01;

    @(posedge clk) begin
      #1;
      if(dataout !== data[i])  begin
        $display("2@ Failed at %1d",i);
        $finish;
      end else begin
        if(i == 3) $display("2@ Success");
      end;
    end;
  end;
  
  // Test 3 -> Simultanoeus Read & Write

  for(i = 0 ; i < 3 ; i = i + 1) begin
    @(negedge clk) begin
      cmd = 2'b10;
      datain = $urandom_range(255,0);
      data[i] = datain;
    end;
  end;

  @(negedge clk) begin 
    cmd = 2'b11;
    datain = $urandom_range(255,0);
    data[3] = datain;
  end;
  @(posedge clk) begin
    #1;
    if(dataout !== data[0]) begin
      $display("3@ Failed ");
      $finish;
    end;
  end;

  for(i = 1 ; i < 4 ; i = i + 1) begin
    @(negedge clk) cmd = 2'b01;

    @(posedge clk) begin
      #1;
      if(dataout !== data[i])  begin
        $display("3@ Failed at %1d",i);
        $finish;
      end else begin
        if(i == 3) $display("3@ Success");
      end;
    end;
  end;

  // Test 4 -> Full Write and Empty Read
  for(i = 0 ; i < 9 ; i = i + 1) begin
    @(negedge clk) begin
      cmd = 2'b10;
      datain = $urandom_range(255,0);
      if(i != 8) data[i] = datain;
    end;
  end;

  for(i = 0 ; i < 8 ; i = i + 1) begin
    @(negedge clk) cmd = 2'b01;

    @(posedge clk) begin
    #1;
    if(dataout !== data[i]) begin
      $display("4a@ Failed");
      $finish;
    end else begin
      if(i == 7) $display("4a@ Success");
    end;
    end;
  end;

  @(negedge clk) cmd = 2'b01;

  @(posedge clk) begin
    #1;
    if(syfi.Wpointer !== syfi.Rpointer) begin
      $display("4b@ Failed");
    end else begin
      $display("4b@ Success");
    end;
  end;
  $finish;
end;

endmodule;

module vending_mcntb();
    reg clk,rst,sel;
    reg coin5,coin10;
    wire prod1,prod2;
    wire change5;
    
    vending_mcn dut(.clk(clk),.rst(rst),.coin5(coin5),.coin10(coin10),.sel(sel),.prod1(prod1),.prod2(prod2),.change5(change5));
    
    always #5 clk=~clk;
    initial begin 
        clk=0;rst=1;coin5=0;coin10=0;sel=0;repeat (1)@(posedge clk);
        rst=0;sel=0;coin10=1; repeat (1)@(posedge clk);
//        coin10=0;@(posedge clk);
        coin5=0;sel=1;@(posedge clk);
        coin5=1;@(posedge clk);
        coin10=0;@(posedge clk);

        sel=0;repeat (2)@(posedge clk);
        sel=1;repeat (2)@(posedge clk);
        sel=0;coin5=0;repeat (1)@(posedge clk);
        coin5=1;repeat (2)@(posedge clk);        
        $finish;
          end 
endmodule

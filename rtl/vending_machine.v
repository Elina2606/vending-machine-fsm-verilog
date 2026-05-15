module vending_mcn(input wire clk,rst,
    input wire coin5,coin10,sel,//sel=0,pRod1(10);sel=1,prod2(15)
    output reg prod1,prod2,
    output reg change5);
    
    parameter S0=2'b00,
              S5=2'b01,
              S10=2'b10,
              S15=2'b11;
    
    reg[1:0]state,next_state;
    
    //initialization of the states
    always @(posedge clk or posedge rst)begin
        if(rst) begin 
            state<=S0;
            end
        else 
            state<=next_state;       
    end 
      //state transitions 
        always @(*)begin
            next_state=state;
            prod1=1'b0;
            prod2=1'b0;
            change5=1'b0;
                       
            case(state)
                S0:begin
                    if(coin5)
                        next_state=S5;
                        else if(coin10)
                            next_state=S10;
                            else
                                next_state=S0;
                end
                
                S5:begin
                    if(coin5)
                        next_state=S10;
                        else if(coin10)
                            next_state=S15;
                            else
                                next_state=S5;
                            
                 end
                 
                S10:begin
                    if(sel==0)begin 
                            prod1=1'b1;
                            next_state=S0;
                        end 
                            else if(coin5)
                                next_state<=S15;
                              else if(coin10) begin 
                                prod2=1'b1;
                                change5=1'b1;
                                next_state=S0;
                               end
                                else
                                    next_state=S10;
                end
                
                 S15:begin
                    if(sel==1)begin 
                        prod2=1'b1;
                        next_state=S0;
                    end
                    else begin 
                        prod1=1'b1;
                        change5=1'b1;
                        next_state = S5;
                       end 
                end
                default :next_state=S0;
            endcase 
        
        end
    
     
endmodule

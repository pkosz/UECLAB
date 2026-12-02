
module mux4_4_test; //tutaj dajmey "wirtualny modul"
    
    logic [3:0] input3,input2, input1, input0;
    logic [3:0] sel;
    logic [3:0] input_selected;


mux4_4 dut(
    .input3,
    .input2,
    .input1,
    .input0,
    .input_selected,
    .sel

);

initial begin
  

    for( int i = 0; i < 4; i++) begin
        
        input0 = 4'b0001;
        input1 = 4'b0010;
        input2 = 4'b0100;
        input3 = 4'b1000;

    
        sel = ~(4'b0001 << i);
        
        #10;
        if ((sel == 4'b1110) && (input_selected === input0)) begin
            $display("dobrze (sel=%b): chcielismy %b, dostalismy %b", sel, input0, input_selected);
        end else if ((sel == 4'b1101) && (input_selected === input1)) begin
            $display("dobrze (sel=%b): chcielismy %b, dostalismy %b", sel, input1, input_selected);
        end else if ((sel == 4'b1011) && (input_selected === input2)) begin
            $display("dobrze (sel=%b): chcielismy %b, dostalismy %b", sel, input2, input_selected);
        end else if ((sel == 4'b0111) && (input_selected === input3)) begin
            $display("dobrze (sel=%b): chcielismy %b, dostalismy %b", sel, input3, input_selected);
        end else begin
            $display("BLAD (sel=%b): dostalismy %b", sel, input_selected);
        end
    end

        

end


endmodule
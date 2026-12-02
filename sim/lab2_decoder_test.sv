
module lab2_decoder_test;
    
    logic [3:0] dec;
    logic [6:0] result;

lab2_decoder dut(
    .dec,
    .result
);
    
initial begin
    
    for (int i = 0; i < 16; i++)begin
        
        dec = i[3:0];

        #10
        if ((dec == 4'd0) && (result === 7'b1000000)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd1) && (result === 7'b1111001)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd2) && (result === 7'b0100100)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd3) && (result === 7'b0110000)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd4) && (result === 7'b0011001)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd5) && (result === 7'b0010010)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd6) && (result === 7'b0000010)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd7) && (result === 7'b1111000)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd8) && (result === 7'b0000000)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec == 4'd9) && (result === 7'b0000000)) begin
            $display("dobrze (dec=%0d): dostalismy %b", dec, result);
        end else if ((dec >= 4'd10) && (result === 7'bxxxxxxx)) begin
            $display("dobrze (niepoprawny dec=%0d): dostalismy %b", dec, result);
        end else begin
            $display("BLAD (dec=%0d): dostalismy %b", dec, result);
        end



    end
end

endmodule
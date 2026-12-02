
module nand5_test; //modul testowy
    
    logic a, b, c, d, e;
    logic wyjscie;
    logic oczekiwane_wyjscie;

    nand5 dut(  //tutaj deklarujemy nasz prawdziwy modul
        .a(a), //nasze zmienne z testbencha sa podloczone do nozek modulu
        .b(b),
        .c(c),
        .d(d),
        .e(e),
        .wyjscie(wyjscie)
    );
initial begin
    for ( int i = 0; i < 32; i++)begin
        {a,b,c,d,e} = i[4:0];     
        oczekiwane_wyjscie = (a&b&c&d&e);
        #10;
        if(oczekiwane_wyjscie != wyjscie) begin
            $display("blad!");
        end else begin
            $display("dobrze");
        end
    end
end



endmodule
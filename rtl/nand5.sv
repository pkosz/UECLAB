module nand5(
    input logic a, b, c, d, e,
    
    output logic wyjscie
);
//tutaj bramka dziala caly czas rownolegle z innymi czesciami 



assign wyjscie = ~(a&b&c&d&e);

endmodule


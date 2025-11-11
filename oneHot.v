`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2025 11:16:45 AM
// Design Name: 
// Module Name: oneHot
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module oneHot(
    input w,
    input clk,
    output z
    );
    wire anext,bnext,cnext,dnext,enext;
    wire astate,bstate,cstate,dstate,estate;
    
    dff adff(
    .Default(1'b1),
    .D(anext),
    .clk(clk),
    .Q(astate)
    );
    
    dff bdff(
    .Default(1'b0),
    .D(bnext),
    .clk(clk),
    .Q(bstate)
    );
    
    dff cdff(
    .Default(1'b0),
    .D(cnext),
    .clk(clk),
    .Q(cstate)
    );
    
    dff ddff(
    .Default(1'b0),
    .D(dnext),
    .clk(clk),
    .Q(dstate)
    );
    
    dff edff(
    .Default(1'b0),
    .D(enext),
    .clk(clk),
    .Q(estate)
    );
    
    assign z = estate | cstate;
    
    assign bnext = ~w & (astate | dstate | estate);
    assign cnext = ~w & (bstate | cstate);
    assign dnext = w & (astate | bstate);
    assign enext = w & (dstate | estate); 
    
    
endmodule

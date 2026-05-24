module decode (
    input  wire [3:0] OPcode,
    input  wire       en,
    
    /* [0] - update Carry and Overflow flags; 
     * [1] - update Neg and  Zero flags;
     *  ADD, SUB - update all flags; 
     * AND, OR - update only Neg and Zero
     *  */
    output reg  [1:0] UpdateFlags,
     
    output reg  [1:0] ALUControl,
    output reg  [1:0] RegFileControl
);

//------------------------------------------------------------------------------
// put your code here

localparam
ADD = 'b000,
SUB = 'b001,
AND = 'b010,
OR  = 'b011,
LDA = 'b100,
LDB = 'b101,
NOP = 'b111;

//------------------------------------------------------------------------------
// UPDATE FLAGS
always @* begin
    if(!en)
        UpdateFlags = 2'b00;
    else
        if(OPcode[3]) // branch
            UpdateFlags = 2'b00;
        else begin    // execute
            case(OPcode[2:0])
                ADD, SUB:           UpdateFlags = 2'b11;
                AND, OR:            UpdateFlags = 2'b10;
                LDA, LDB, NOP:      UpdateFlags = 2'b00;
                default:            UpdateFlags = 2'b00;
            endcase
        end
end
//------------------------------------------------------------------------------
// ALU CONTROL
always @* begin
    if(!en)
        ALUControl = 2'b00;
    else
        if(OPcode[3]) // branch
            ALUControl = 2'b00;
        else begin    // execute
            case(OPcode[2:0])
                ADD:                ALUControl = 2'b00; // dla ADD i SUB nie ma znaczenia tak naprawde bo jest 'b0?
                SUB:                ALUControl = 2'b01;
                AND:                ALUControl = 2'b10;
                OR:                 ALUControl = 2'b11;
                LDA, LDB, NOP:      ALUControl = 2'b00;
                default:            ALUControl = 2'b00;
            endcase
        end
end
//------------------------------------------------------------------------------
// REGISTER FILE CONTROL
always @* begin
    if(!en)
        RegFileControl = 2'b00;
    else
        if(OPcode[3]) // branch
            RegFileControl = 2'b00;
        else begin    // execute
            case(OPcode[2:0])
                ADD, SUB, AND, OR:  RegFileControl = 2'b01;
                LDA:                RegFileControl = 2'b11;
                LDB:                RegFileControl = 2'b10;
                NOP:                RegFileControl = 2'b00;
                default:            RegFileControl = 2'b00;
            endcase
        end
end

endmodule

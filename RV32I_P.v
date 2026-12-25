`timescale 1ns / 1ps

module RV32I_P(
    input clk,
    input rst,
    output mem_data_out_MEM_WB
    );
    
    wire clk,rst;
    
    //IF Signals
    wire pc_src_actual,jalr_sel_IF;
    wire [31:0] jalr_IF,imm_IF,ra_IF,instn_IF,pc_out;
    
    wire [6:0] opcode_IF,func7_IF;
    wire reg_write_IF,mem_write_IF,mem_read_IF,mem_to_reg_IF;
    wire alu_src_IF,branch_IF,return_write_IF,pc_en_IF;
    wire [1:0] alu_op_IF,imm_sel_IF;
    wire [2:0] func3_IF;
    wire [1:0] alu_op_out_IF_ID;
    wire [4:0] read_reg_1_in_IF_ID,read_reg_2_in_IF_ID,write_reg_in_IF_ID;
    wire [2:0] func3_out_IF_ID;
    wire [6:0] func7_out_IF_ID;
    wire [31:0] imm_out_IF_ID;
    wire reg_write_out_IF_ID,mem_write_out_IF_ID,mem_read_out_IF_ID,mem_to_reg_out_IF_ID,alu_src_out_IF_ID,return_write_out_IF_ID;
    wire [4:0] read_reg_1_out_IF_ID,read_reg_2_out_IF_ID,write_reg_out_IF_ID;
    
    
    //ID Signals
    wire reg_write_in_ID_EX,mem_write_in_ID_EX,mem_read_in_ID_EX,mem_to_reg_in_ID_EX;
    wire alu_src_in_ID_EX,return_write_in_ID_EX;
    wire [1:0] alu_op_in_ID_EX;
    wire [4:0] read_reg_1_in_ID_EX,read_reg_2_in_ID_EX,write_reg_in_ID_EX;
    wire [2:0] func3_in_ID_EX;
    wire [6:0] func7_in_ID_EX;
    wire [31:0] imm_in_ID_EX,data_1_in_ID_EX,data_2_in_ID_EX;
    wire reg_write_out_ID_EX,mem_write_out_ID_EX,mem_read_out_ID_EX,mem_to_reg_out_ID_EX;
    wire alu_src_out_ID_EX,return_write_out_ID_EX;
    wire [1:0] alu_op_out_ID_EX;
    wire [4:0] read_reg_1_out_ID_EX,read_reg_2_out_ID_EX,write_reg_out_ID_EX;
    wire [2:0] func3_out_ID_EX;
    wire [6:0] func7_out_ID_EX;
    wire [31:0] imm_out_ID_EX,data_1_out_ID_EX,data_2_out_ID_EX,pc_x_out_IF_ID;
    wire [1:0] write_addr_out_IF_ID;
    wire pc_src_pred_out_IF_ID;
    
    //EX Signals
    wire [4:0] alu_cntrl_EX;
    wire [31:0] alu_in_2_EX;
    wire z_flag_EX,n_flag_EX;
    wire reg_write_in_EX_MEM,mem_write_in_EX_MEM,mem_read_in_EX_MEM,mem_to_reg_in_EX_MEM;
    wire reg_write_out_EX_MEM,mem_write_out_EX_MEM,mem_read_out_EX_MEM,mem_to_reg_out_EX_MEM;
    wire return_write_in_EX_MEM,return_write_out_EX_MEM;
    wire [31:0] alu_result_in_EX_MEM,alu_result_out_EX_MEM;
    wire [4:0] write_reg_in_EX_MEM,write_reg_out_EX_MEM;
    wire [31:0] data_2_in_EX_MEM,data_2_out_EX_MEM;
    wire [1:0] write_addr_out_ID_EX;
    wire pc_src_pred_out_ID_EX;
    wire [31:0] pc_x_out_ID_EX;
    
    //MEM Signals
    wire enable_MEM;
    wire [31:0] mem_data_MEM;
    wire reg_write_out_MEM_WB,mem_to_reg_out_MEM_WB,return_write_out_MEM_WB;
    wire [31:0] alu_result_out_MEM_WB,mem_data_out_MEM_WB;
    wire [4:0] write_reg_out_MEM_WB;
    
    //WB Signals
    wire [31:0] write_data_WB;
    
    //Forwarding Signals
    wire [1:0] forward_read_reg_1,forward_read_reg_2;
    wire [31:0] forwarded_rs1_data,forwarded_rs2_data;
    
    //Stalling Signals
    wire pc_stall,IF_ID_stall;
       
    //Flushing Signals
    wire flush,pc_src_pred;
    wire [31:0] pc_after_flush;
    wire [11:0] cntrl_in_IF,cntrl_out_IF;
    
    //Branch Prediction Signals
    wire [1:0] read_addr_1,write_addr,BHT_in_new,BHT_read_out,BHT_write_out; 
    
//------------------------------------------------
    wire [31:0] ra_out_IF_ID,ra_out_ID_EX,ra_out_EX_MEM,ra_out_MEM_WB,pc_x;
    wire [31:0] write_data_mux;
    
    wire branch_out_IF_ID,branch_out_ID_EX;
    wire jalr_out_IF_ID,jalr_out_ID_EX;
//------------------------------------------------
    wire [31:0] pc_EX;
    assign pc_EX = ra_out_ID_EX-4;
//==========================================================IF Stage==============================================================
    instn_fetch P0(clk,rst,pc_src_pred,jalr_out_ID_EX,jalr_IF,imm_IF,pc_EX,flush,pc_after_flush,pc_stall,ra_IF,instn_IF,pc_x,pc_out);
    imm_gen P1(instn_IF,imm_sel_IF,imm_IF);
        
    main_control P2(opcode_IF,reg_write_IF,mem_write_IF,mem_read_IF,mem_to_reg_IF,alu_src_IF,
                    branch_IF,return_write_IF,jalr_sel_IF,pc_en_IF,alu_op_IF,imm_sel_IF);
           
    assign cntrl_in_IF = {reg_write_IF,mem_write_IF,mem_read_IF,mem_to_reg_IF,alu_src_IF,branch_IF,
                          return_write_IF,jalr_sel_IF,alu_op_IF,imm_sel_IF}; 
                    
    mux_12b P3((flush==0),cntrl_in_IF,12'b0,cntrl_out_IF);
    
    IF_ID_Reg P4(clk,rst,reg_write_IF,mem_write_IF,mem_read_IF,mem_to_reg_IF,alu_src_IF,return_write_IF,
                 alu_op_IF,read_reg_1_in_IF_ID,read_reg_2_in_IF_ID,write_reg_in_IF_ID,func3_IF,func7_IF,
                 imm_IF,ra_IF,branch_IF,jalr_sel_IF,pc_x,IF_ID_stall,flush,read_addr_1,pc_src_pred,
                 reg_write_out_IF_ID,mem_write_out_IF_ID,mem_read_out_IF_ID,mem_to_reg_out_IF_ID,alu_src_out_IF_ID,
                 return_write_out_IF_ID,alu_op_out_IF_ID,read_reg_1_out_IF_ID,read_reg_2_out_IF_ID,write_reg_out_IF_ID,
                 func3_out_IF_ID,func7_out_IF_ID,imm_out_IF_ID,ra_out_IF_ID,branch_out_IF_ID,jalr_out_IF_ID,
                 pc_x_out_IF_ID,write_addr_out_IF_ID,pc_src_pred_out_IF_ID);
    
    assign opcode_IF = instn_IF[6:0];
    assign func3_IF = instn_IF[14:12];
    assign func7_IF = instn_IF[31:25];
    assign read_reg_1_in_IF_ID = instn_IF[19:15];
    assign read_reg_2_in_IF_ID = instn_IF[24:20];
    assign write_reg_in_IF_ID = instn_IF[11:7];
    assign jalr_IF = alu_result_in_EX_MEM;
        
//==========================================================ID Stage==============================================================
    reg_file P5(clk,rst,reg_write_out_MEM_WB,read_reg_1_out_IF_ID,read_reg_2_out_IF_ID,write_reg_out_MEM_WB,
                write_data_WB,data_1_in_ID_EX,data_2_in_ID_EX);
                
    mux P6(return_write_out_MEM_WB,write_data_WB,ra_out_MEM_WB,write_data_mux);            
                
    ID_EX_Reg P7(clk,rst,reg_write_out_IF_ID,mem_write_out_IF_ID,mem_read_out_IF_ID,mem_to_reg_out_IF_ID,
                 alu_src_out_IF_ID,return_write_out_IF_ID,alu_op_out_IF_ID,read_reg_1_out_IF_ID,
                 read_reg_2_out_IF_ID,write_reg_out_IF_ID,func3_out_IF_ID,func7_out_IF_ID,imm_out_IF_ID,
                 data_1_in_ID_EX,data_2_in_ID_EX,ra_out_IF_ID,branch_out_IF_ID,jalr_out_IF_ID,pc_x_out_IF_ID,flush,
                 write_addr_out_IF_ID,pc_src_pred_out_IF_ID,reg_write_out_ID_EX,mem_write_out_ID_EX,mem_read_out_ID_EX,
                 mem_to_reg_out_ID_EX,alu_src_out_ID_EX,return_write_out_ID_EX,alu_op_out_ID_EX,read_reg_1_out_ID_EX,
                 read_reg_2_out_ID_EX,write_reg_out_ID_EX,func3_out_ID_EX,func7_out_ID_EX,imm_out_ID_EX,data_1_out_ID_EX,
                 data_2_out_ID_EX,ra_out_ID_EX,branch_out_ID_EX,jalr_out_ID_EX,pc_x_out_ID_EX,write_addr_out_ID_EX,pc_src_pred_out_ID_EX);
                 
//-------------------------------------------------------Stalling Unit-----------------------------------------------------------
    Stalling_Unit P8(read_reg_1_out_IF_ID,read_reg_2_out_IF_ID,write_reg_out_ID_EX,mem_read_out_ID_EX,pc_stall,IF_ID_stall);
    
//-------------------------------------------------------Flushing Unit-----------------------------------------------------------    
    Flushing_Unit P9(pc_x_out_ID_EX,ra_out_ID_EX,pc_src_actual,pc_src_pred_out_ID_EX,flush,pc_after_flush);
    
//-------------------------------------------------------Branch Prediction-----------------------------------------------------------       
    assign read_addr_1 = pc_out[3:2];
    
    BHT P10(rst,read_addr_1,write_addr_out_ID_EX,flush,branch_out_ID_EX,BHT_read_out);
    
//    Satn_Counter P11(branch_out_ID_EX,flush,BHT_write_out,BHT_in_new);
    
    State_Prediction P12(BHT_read_out,branch_IF,pc_src_pred);
    
//==========================================================EX Stage==============================================================
    alu_control P13(func3_out_ID_EX,func7_out_ID_EX,alu_op_out_ID_EX,alu_cntrl_EX);
    mux P14(alu_src_out_ID_EX,forwarded_rs2_data,imm_out_ID_EX,alu_in_2_EX);
    
    alu_main P15(forwarded_rs1_data,alu_in_2_EX,alu_cntrl_EX,z_flag_EX,n_flag_EX,alu_result_in_EX_MEM);
    
    branch_control P16(z_flag_EX,n_flag_EX,func3_out_ID_EX,branch_out_ID_EX,return_write_out_ID_EX,pc_src_actual);
    
    EX_MEM_Reg P17(clk,rst,reg_write_out_ID_EX,mem_write_out_ID_EX,mem_read_out_ID_EX,mem_to_reg_out_ID_EX,
                  return_write_out_ID_EX,alu_result_in_EX_MEM,write_reg_out_ID_EX,data_2_out_ID_EX,ra_out_ID_EX,
                  reg_write_out_EX_MEM,mem_write_out_EX_MEM,mem_read_out_EX_MEM,mem_to_reg_out_EX_MEM,
                  return_write_out_EX_MEM,alu_result_out_EX_MEM,write_reg_out_EX_MEM,data_2_out_EX_MEM,ra_out_EX_MEM); 
                    
//---------------------------------------------------------Forwarding Unit---------------------------------------------------------
    Fwd_Unit P18(read_reg_1_out_ID_EX,read_reg_2_out_ID_EX,write_reg_out_EX_MEM,write_reg_out_MEM_WB,
                 reg_write_out_EX_MEM,reg_write_out_MEM_WB,forward_read_reg_1,forward_read_reg_2);
    mux_3 P19(forward_read_reg_1,data_1_out_ID_EX,alu_result_out_EX_MEM,write_data_WB,forwarded_rs1_data);
    mux_3 P20(forward_read_reg_2,data_2_out_ID_EX,alu_result_out_EX_MEM,write_data_WB,forwarded_rs2_data);
    
    
    
    
//=========================================================MEM Stage==============================================================
    data_mem_en P21(clk,mem_write_out_EX_MEM,enable_MEM);
    data_mem P22(enable_MEM,alu_result_out_EX_MEM,data_2_out_EX_MEM,mem_write_out_EX_MEM,mem_read_out_EX_MEM,mem_data_MEM);
    
    MEM_WB_Reg P23(clk,rst,reg_write_out_EX_MEM,mem_to_reg_out_EX_MEM,return_write_out_EX_MEM,
                   alu_result_out_EX_MEM,mem_data_MEM,write_reg_out_EX_MEM,ra_out_EX_MEM,reg_write_out_MEM_WB,
                   mem_to_reg_out_MEM_WB,return_write_out_MEM_WB,alu_result_out_MEM_WB,mem_data_out_MEM_WB,
                   write_reg_out_MEM_WB,ra_out_MEM_WB);
                   
                   
                   
    
//==========================================================WB Stage==============================================================
    mux P24(mem_to_reg_out_MEM_WB,alu_result_out_MEM_WB,mem_data_out_MEM_WB,write_data_WB);
    
    

    
                 
                 
endmodule

module axi(input logic clk,resetn,input logic [7:0] awaddr,input logic awvalid,output logic awready,input logic [31:0] wdata,input logic [3:0] wstrb,input logic wvalid,output logic wready,output logic [1:0] bresp,output logic bvalid,input logic bready,input logic [7:0] araddr,input logic arvalid,output logic arready,output logic [31:0] rdata,output logic [1:0] rresp,output logic rvalid,input logic rready);
logic [31:0] mem[16];logic ah,wh;logic [7:0] addr;logic [31:0] data;logic [3:0] strb;
assign awready=resetn&&!ah&&!bvalid;assign wready=resetn&&!wh&&!bvalid;assign arready=resetn&&!rvalid;
always_ff @(posedge clk) begin
if(!resetn)begin ah<=0;wh<=0;bvalid<=0;rvalid<=0;bresp<=0;rresp<=0;rdata<=0;addr<=0;data<=0;strb<=0;for(int i=0;i<16;i++)mem[i]<=0;end
else begin
if(awvalid&&awready)begin ah<=1;addr<=awaddr;end
if(wvalid&&wready)begin wh<=1;data<=wdata;strb<=wstrb;end
if(bvalid&&bready)bvalid<=0;
if(ah&&wh&&!bvalid)begin ah<=0;wh<=0;bvalid<=1;bresp<=(addr[7:6]!=0||addr[1:0]!=0)?2'b10:2'b00;
if(addr[7:6]==0&&addr[1:0]==0)for(int i=0;i<4;i++)if(strb[i])mem[addr[5:2]][8*i+:8]<=data[8*i+:8];end
if(rvalid&&rready)rvalid<=0;
if(arvalid&&arready)begin rvalid<=1;rresp<=(araddr[7:6]!=0||araddr[1:0]!=0)?2'b10:2'b00;rdata<=(araddr[7:6]!=0||araddr[1:0]!=0)?0:mem[araddr[5:2]];end
end end endmodule

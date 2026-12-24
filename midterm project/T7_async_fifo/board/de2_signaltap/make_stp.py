# Writes de2_signaltap.stp: one SignalTap instance per clock domain
F='fifo_system:u_sys|apb_fifo:u_fifo|'
bus=lambda n,w:[f'{n}[{i}]' for i in range(w)]
A=[('push',[F+'push'],'bin'),('wdata',bus('fifo_system:u_sys|apb_master:u_mst|PWDATA',16),'hex'),
   ('wgray',bus(F+'async_fifo:u_tx|gray_ptr:u_wptr|gray',5),'bin'),('tx_level',bus(F+'async_fifo:u_tx|wlevel',5),'unsigned_dec')]
B=[('sync_s1',bus(F+'async_fifo:u_tx|cdc_sync:u_w2r|s1',5),'bin'),('sync_s2',bus(F+'async_fifo:u_tx|cdc_sync:u_w2r|s2',5),'bin'),
   ('rempty',[F+'async_fifo:u_tx|rempty'],'bin'),('rgray',bus(F+'async_fifo:u_tx|gray_ptr:u_rptr|gray',5),'bin'),('result',bus(F+'b_worker:u_wrk|rx_data',16),'hex')]
def inst(i,clk,S,trig,edge):
    n=f'auto_signaltap_{i}';w=''.join(f'<wire name="{x}" tap_mode="classic"/>\n' for _,L,_ in S for x in L)
    net=lambda x:f'<net is_signal_inverted="no" name="{x}"/>'
    v=''.join(net(L[0]) if len(L)==1 else f'<bus is_signal_inverted="no" link="all" name="{L[0].rsplit("[",1)[0]}" order="lsb_to_msb" radix="{r}" state="collapse" type="unknown">'+''.join(map(net,L))+'</bus>' for _,L,r in S)
    return f'''<instance entity_name="sld_signaltap" is_auto_node="yes" is_expanded="true" name="{n}" source_file="sld_signaltap.vhd">
<node_ip_info instance_id="{i}" mfg_id="110" node_id="0" version="6"/>
<signal_set global_temp="1" is_expanded="true" name="signal_set_{i}">
<clock name="{clk}" polarity="posedge" tap_mode="classic"/>
<config ram_type="M4K" reserved_data_nodes="0" reserved_trigger_nodes="0" sample_depth="128" trigger_in_enable="no" trigger_out_enable="no"/>
<top_entity/>
<signal_vec><trigger_input_vec>
{w}</trigger_input_vec><data_input_vec>
{w}</data_input_vec></signal_vec>
<presentation><data_view>{v}</data_view><setup_view>{v}</setup_view></presentation>
<trigger attribute_mem_mode="false" global_temp="1" is_expanded="true" name="trigger_{i}" position="pre" power_up_trigger_mode="false" segment_size="1" trigger_in="dont_care" trigger_out="active high" trigger_type="circular">
<events use_custom_flow_control="no"><level enabled="yes" name="condition1" type="basic">'{trig}' == {edge} edge<power_up enabled="yes"></power_up></level></events>
</trigger></signal_set></instance>'''
open('de2_signaltap.stp','w',newline='\n').write('<session jtag_chain="" jtag_device="" sof_file="">\n<display_tree gui_logging_enabled="0">'
 +''.join(f'<display_branch instance="auto_signaltap_{i}" signal_set="USE_GLOBAL_TEMP" trigger="USE_GLOBAL_TEMP"/>' for i in(0,1))+'</display_tree>\n'
 +inst(0,'CLOCK_50',A,F+'push','rising')+'\n'+inst(1,'CLOCK_27',B,F+'async_fifo:u_tx|rempty','falling')+'\n<mnemonics/>\n</session>\n')







source /p/project1/profound/al-zeqri1/dl_binder_design/env/proteinmpnn_fr/bin/activate

# python /p/project1/profound/al-zeqri1/dl_binder_design/mpnn_fr/dl_interface_design.py \
#     -pdbdir /p/project1/profound/al-zeqri1/RFdiffusion/output_EGFR_Red/chain_red_spot \
#     -outpdbdir /p/project1/profound/al-zeqri1/dl_binder_design/outputs/mpnn_out_red \
#     -relax_cycles 0 \
#     -seqs_per_struct 8


# Then run with explicit chain flags
python /p/project1/profound/al-zeqri1/dl_binder_design/mpnn_fr/dl_interface_design.py \
    -pdbdir /p/project1/profound/al-zeqri1/RFdiffusion/output_EGFR_Red/chain_red_spot \
    -outpdbdir /p/project1/profound/al-zeqri1/dl_binder_design/outputs/mpnn_out_red \
    -relax_cycles 0 \
    -seqs_per_struct 8 \
    -binder_chain E \
    -target_chains A,B,C,D \
    -debug
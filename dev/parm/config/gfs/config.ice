#! /usr/bin/env bash

echo "BEGIN: config.ice"

# Override atm-only FV3 settings when ice model is on
export min_seaice="1.0e-6"
export use_cice_alb=".true."

export MESH_ICE="mesh.mx${ICERES}.nc"

export CICE_GRID="grid_cice_NEMS_mx${ICERES}.nc"
export CICE_MASK="kmtu_cice_NEMS_mx${ICERES}.nc"

export CICE_FBOT_XFER_TYPE='mushy'          # default constant
export CICE_TFREEZE_OPTION='linear_salt'    # default mushy
# SFS beta3 albedo/melt tuning (NeilBarton SFSbeta3.0 dev/parm/config/sfs/config.ice): darker ice/ponds/snow, earlier melt
export CICE_DT_MLT=0.5
export CICE_RSNW_MLT=750.
export CICE_R_ICE=2.5                       # default 0
export CICE_R_PND=1.8                       # default 0
export CICE_R_SNW=1.8
export CICE_EMISSIVITY=0.98
export CICE_TR_POND_TOPO='.true.'
export CICE_RESTART_POND_TOPO='.true.'
export CICE_TR_POND_LVL='.false.'
export CICE_HS0=0.001
export CICE_HS1=0.005
export CICE_DPSCALE=0.01
export CICE_RFRACMIN=0.1
export CICE_RFRACMAX=0.6
export CICE_PNDASPECT=0.5
#export CICE_SNWREDIST='ITDrdg'  # SFS beta3: off -> 'bulk', which also turns off tr_snow/snwgrain (needed for dT_mlt/rsnw_mlt)

echo "END: config.ice"

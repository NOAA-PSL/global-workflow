help([[
Load environment to run GFS on Gaea C6
]])

-- Test that HOMEglobal is set.
-- If not, load_modules.sh was not sourced to load this module.
local homegfssdir=os.getenv("HOMEglobal") or "None"
if (homegfssdir == "None" and mode() == "load") then
    LmodError("FATAL ERROR HOMEglobal variable is unset.\n" ..
              "Please \"source dev/ush/load_modules.sh\" rather than loading this module directly.\n")
end

load("gw_run.common")

load(pathJoin("perlbrew", (os.getenv("perl_ver") or "None")))

prepend_path("MODULEPATH", pathJoin("/gpfs/f7/oar-reanalysis/world-shared/role.sfs.reanalysis/git/prepobs/v" .. (os.getenv("prepobs_run_ver") or "None"), "modulefiles"))
load(pathJoin("prepobs", (os.getenv("prepobs_run_ver") or "None")))

prepend_path("MODULEPATH", pathJoin("/gpfs/f7/oar-reanalysis/world-shared/role.sfs.reanalysis/git/Fit2Obs/v" .. (os.getenv("fit2obs_ver") or "None"), "modulefiles"))
load(pathJoin("fit2obs", (os.getenv("fit2obs_ver") or "None")))

local hsi_mod_path=(os.getenv("hsi_mod_path") or "None")
append_path("MODULEPATH", hsi_mod_path)
load(pathJoin("hsi", (os.getenv("hsi_ver") or "None")))

-- Point to the wgrib2 executable with ipolates
setenv("WGRIB2", "/autofs/ncrc-svm1_proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/install/intel-oneapi-compilers/2025.3.1/wgrib2-3.8.0-ybyhmun/bin/wgrib2")
prepend_path("PATH", "/autofs/ncrc-svm1_proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/install/intel-oneapi-compilers/2025.3.1/wgrib2-3.8.0-ybyhmun/bin")

setenv("CRTM_FIX","/gpfs/f7/oar-reanalysis/world-shared/role.sfs.reanalysis/fix/crtm/v2.4.0.2")

whatis("Description: GFS run setup environment")

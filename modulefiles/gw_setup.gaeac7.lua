help([[
Load environment to run GFS workflow setup scripts on Gaea C6
]])

prepend_path("MODULEPATH", "/autofs/ncrc-svm1_proj/hurr1/hafs/shared/modulefiles")
load(pathJoin("rocoto", "1.3.7_fix"))

prepend_path("MODULEPATH", "/ncrc/proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/modules/Core")
prepend_path("MODULEPATH", "/ncrc/proj/ira-da/usw/modulefiles")

local stack_intel_ver=os.getenv("stack_intel_ver") or "2025.3.1"
local python_ver=os.getenv("python_ver") or "3.11.11"

load(pathJoin("stack-intel-oneapi-compilers", stack_intel_ver))
load(pathJoin("python", python_ver))
load(pathJoin("cmake", cmake_ver))
load("py-jinja2")
load("py-pyyaml")
load("py-numpy")
load("git-lfs")

whatis("Description: GFS run setup environment")

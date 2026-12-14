#!/bin/bash

export MY_INVOKING_SCRIPT=${BASH_SOURCE:-$0}
export MY_INVOKING_SCRIPTS_DIRECTORY=$(cd "$(dirname "$MY_INVOKING_SCRIPT")" && pwd)
export MY_ROOT=$(cd "${MY_INVOKING_SCRIPTS_DIRECTORY}/.." && pwd)

if [[ "$OSTYPE" == "darwin"* ]]; then
    source "${MY_ROOT}/setup_mac.sh"
elif [ -z "${LIGHTSAGE_KEEP_MODULES:-}" ]; then
    # (LIGHTSAGE_KEEP_MODULES set: the caller has loaded the modules this
    # build was made with, e.g. ViSAGE's jobs for the site; keep them.)
    module purge &> /dev/null
    module load gcc/12.2.0
    module load boost/1.81.0
    module load openmpi/4.1.4
    module load hdf5/1.14.0
    module load gcccore/12.2.0
    module load gsl/2.7   # required by SAGE (sage-model submodule)
fi

# LIGHTCONE_MPIRUN (e.g. "mpirun -np 16") runs the cone over that many MPI
# ranks, after the modules above; unset, it runs as one process.
${LIGHTCONE_MPIRUN:+$LIGHTCONE_MPIRUN} "${MY_ROOT}/bin/cli_lightcone" "$@"

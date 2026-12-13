// Parallel HDF5 (MPI-IO) is used only when the HDF5 library has it.
//
// An MPI build (USE_MPI) asks for it with PARALLELHDF5, but the tools never
// open a file across ranks: each rank writes its own file and rank 0 joins
// them (modules/hdf5.hh).  So an MPI build against a serial HDF5 (e.g.
// Homebrew's) works; it just mustn't compile the MPI-IO calls, which a
// serial HDF5 doesn't declare.  Opening a file across ranks then stops with
// the existing "without parallel extensions" assertion (file.cc).

#ifndef libhpc_h5_parallel_hh
#define libhpc_h5_parallel_hh

#include <hdf5.h>

#if defined(PARALLELHDF5) && !defined(H5_HAVE_PARALLEL)
#undef PARALLELHDF5
#endif

#endif

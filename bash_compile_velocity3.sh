#!/bin/sh

export MODULEPATH=/opt/easybuild/foss2022a/modules/all

make clean

rm -r dist_Saeb

rm configure

chmod +x scripts/generate.py

module load UCC/1.0.0-GCCcore-11.3.0   #    USS/2020 
#   module load slurm
module load GCC/11.3.0                 #gcc/7.3.0
module load OpenMPI/4.1.4-GCC-11.3.0       #openmpi/3.1.3 

module load netCDF-Fortran/4.6.0-gompi-2022a

module load libtool/2.4.7-GCCcore-11.3.0                                

module load Autoconf/2.71-GCCcore-11.3.0 Automake/1.16.5-GCCcore-11.3.0

module load Mako/1.2.0-GCCcore-11.3.0

bash autogen.sh

#./configure --with-netcdf=/usr/lib/x86_64-linux-gnu --prefix=$(pwd)/dist_Saeb

#./configure --with-netcdf=/usr --prefix=$(pwd)/dist_Saeb

#./configure --with-netcdf=/opt/easybuild/foss2022a/software/netCDF/4.9.0-gompi-2022a/bin/nc-config

NETCDF_PREFIX=$(nc-config --prefix)
./configure --with-netcdf=$NETCDF_PREFIX --prefix=$(pwd)/dist_Saeb


#make FCFLAGS="-I/usr/include -ffree-line-length-none"

#make FCFLAGS="-I/usr/lib64 -ffree-line-length-none"

#make FCFLAGS="-I/opt/easybuild/foss2022a/software/netCDF/4.9.0-gompi-2022a -ffree-line-length-none"

NC_CFLAGS=$(nc-config --cflags)
make FCFLAGS="$NC_CFLAGS -ffree-line-length-none"



make install


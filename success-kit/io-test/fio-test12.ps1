 fio --version


f:

mkdir test-fio



# read

fio.exe --name=seq-read `
--filename=fio-test.tmp `
--size=1G `
--rw=read `
--bs=1M `
--iodepth=16 `
--numjobs=1 `
--runtime=30 `
--time_based `
--group_reporting

<#
Run status group 0 (all jobs):
   READ: bw=1728MiB/s (1812MB/s), 1728MiB/s-1728MiB/s (1812MB/s-1812MB/s), io=50.6GiB (54.4GB), run=30001-30001msec
#>



# write

fio.exe --name=seq-write `
--filename=fio-test.tmp `
--size=1G `
--rw=write `
--bs=1M `
--iodepth=16 `
--numjobs=1 `
--runtime=30 `
--time_based `
--group_reporting

<#
Run status group 0 (all jobs):
  WRITE: bw=1589MiB/s (1666MB/s), 1589MiB/s-1589MiB/s (1666MB/s-1666MB/s), io=46.5GiB (50.0GB), run=30001-30001msec
#>



# random

fio.exe --name=random-4k `
--filename=F:\fio-test.tmp `
--size=1G `
--rw=randrw `
--rwmixread=70 `
--bs=4k `
--iodepth=32 `
--numjobs=4 `
--runtime=60 `
--time_based `
--group_reporting

<#
Run status group 0 (all jobs):
   READ: bw=1184MiB/s (1241MB/s), 1184MiB/s-1184MiB/s (1241MB/s-1241MB/s), io=69.8GiB (75.0GB), run=60420-60420msec
  WRITE: bw=507MiB/s (532MB/s), 507MiB/s-507MiB/s (532MB/s-532MB/s), io=29.9GiB (32.1GB), run=60420-60420msec

#>
 



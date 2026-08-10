export XRUN_DIR=/afs/ece.cmu.edu/support/cds/share/image/usr/cds/xcelium-19.03.010/tools.lnx86/bin

export INNOV_DIR=/afs/ece.cmu.edu/support/cds/share/image/usr/cds/innovus-21.16/tools.lnx86
export RSH_DIR=/afs/ece.cmu.edu/support/cds/share/image/usr/cds/innovus-21.16/tools.lnx86
export RC_DIR=/afs/ece/support/cds/share/image/usr/cds/genus-16.22.000
export CDSDIR=/afs/ece/support/cds/share/image/usr/cds/ic-6.16.010
export PVS_DIR=/afs/ece/support/cds/share/image/usr/cds/pvs-15.16.000
export QRC_DIR=/afs/ece/support/cds/share/image/usr/cds/ext-15.22.000

export LM_LICENSE_FILE=$LM_LICENSE_FILE:/afs/ece/support/cds/share/image/usr/cds/share/license/license.dat

export PATH="${RSH_DIR}/bin":"${INNOV_DIR}/bin":"${XRUN_DIR}":"${RC_DIR}/bin":"${PVS_DIR}/bin":"${QRC_DIR}/bin":$PATH

export LM_LICENSE_FILE=$LM_LICENSE_FILE:/afs/ece/support/synopsys/license.dat
export LM_LICENSE_FILE=$LM_LICENSE_FILE:/afs/ece/support/mgc/license.dat

CDS_LIC_FILE=5280@cadence-lic.ece.cmu.edu
export CDS_LIC_FILE

export OA_BIT=64

export OA_UNSUPPORTED_PLAT=linux_rhel50_gcc44x
export CDS_AUTO_64BIT=ALL


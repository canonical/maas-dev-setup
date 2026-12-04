#
# Configuration variables for setup-dev-env-.sh
#

# Depending on the MAAS version, that you are running,
# you should pick the appropriate ubuntu version.
#
# These are currently resolute for 3.8+, noble for 3.6, 3.7, jammy for 3.4, 3.5
UBUNTU_VERSION="resolute"

# Rather than setting up the dev environment,
# you can also specify a release version to install.
# For example 3.5/stable
MAAS_RELEASE_VERSION=""

# This assumes that your maas source should be installed next to this project, e.g.
# $HOME/src/setup-maas-dev-env/ --> $HOME/src/maas/
MAAS_SRC="../maas"

# This is the name of container MAAS will be running in
# as well as the name for the related LXD profile
MAAS_CONTAINER_NAME="maas-dev"

# Enter your GitHub ID so the script can automatically set up your local fork
# and import all public SSH authentication keys registered to your GitHub account.
# One of these keys should match an SSH key on your local machine (see
# the docs on adding an SSH key to your GitHub account if you haven't already:
# https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account).
MAAS_GITHUB_ID=""

# The LXD project in which this installation should reside
# Leave empty or set to "default" to use the default project
# MAAS_LXD_PROJECT="maas-dev"

# The netmasks for the LXD networks you would like to use
# Note:
#   netmasks will be set to /24 and IP_RANGEs have to end with .1 / ::1
MAAS_CONTROL_NETWORK="maas-dev"
MAAS_CONTROL_IP_RANGE="10.10.0.1"
MAAS_MANAGEMENT_NETWORK="maas-dev"
MAAS_MANAGEMENT_IP_RANGE="10.20.0.1"
MAAS_IPV6_NETWORK="maas-ipv6"
MAAS_IPV6_IP_RANGE="fd42:be3f:b08a:3d6c::1"
MAAS_DUAL_STACK_NETWORK="maas-dual-stack"
MAAS_DUAL_STACK_IPV4_RANGE="10.30.0.1"
MAAS_DUAL_STACK_IPV6_RANGE="fd42:be3f:b08b:3d6d::1"

# Number of empty LXD VMs to create on your host and add to MAAS as
# machines (power_type=lxd). They are named ${MAAS_CONTAINER_NAME}-machine-<n>.
# Set to 0 (or pass --skip-machines) to skip this.
MAAS_MACHINE_COUNT=1

# The LXD project for those VMs, also used as the name of their profile
# inside that project. Both are created if they don't exist.
MAAS_MACHINE_PROJECT="maas-machines"

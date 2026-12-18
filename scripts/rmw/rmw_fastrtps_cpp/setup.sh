
#!/bin/bash

THIS_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null && pwd )"

export FASTDDS_DEFAULT_PROFILES_FILE=$THIS_DIR/zero-copy-shm.xml
if [[ "${ROS_DISTRO}" == "jazzy" ]]; then
  export FASTRTPS_DEFAULT_PROFILES_FILE=$FASTDDS_DEFAULT_PROFILES_FILE
fi
export RMW_FASTRTPS_USE_QOS_FROM_XML=1

echo "Enablig shared memory zero-copy transport for fastrtps"

# This script installs the directories where ROS2 can find them

if(NOT DEFINED SOURCE_DIR)
  message(FATAL_ERROR "SOURCE_DIR not defined. This script must be run with -DSOURCE_DIR=<path>")
endif()

set(TARGET_CMAKELISTS "${SOURCE_DIR}/CMakeLists.txt")

# read the file first, so we dont repeatedly append stuff
file(READ "${TARGET_CMAKELISTS}" FILE_CONTENT)
string(FIND "${FILE_CONTENT}" "Patched by scservo_linux_vendor" IS_PATCHED)

if(IS_PATCHED EQUAL -1)
  message(STATUS "Patching ${TARGET_CMAKELISTS} with ROS 2 install rules...")

  # We use \${VAR} to escape the expansion, ensuring the literal text "${VAR}"
  # is written to the file. This allows the upstream CMake to evaluate it later.
  file(APPEND "${TARGET_CMAKELISTS}" "
# Patched by scservo_linux_vendor
include(GNUInstallDirs)

install(TARGETS SCServo
    ARCHIVE DESTINATION \${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION \${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION \${CMAKE_INSTALL_BINDIR}
)

install(DIRECTORY include/ DESTINATION \${CMAKE_INSTALL_INCLUDEDIR})
")

else()
  message(STATUS "Source already patched. Skipping.")
endif()
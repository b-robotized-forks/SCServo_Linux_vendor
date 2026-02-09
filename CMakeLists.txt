cmake_minimum_required(VERSION 3.8)
project(scservo_linux_vendor)

find_package(ament_cmake REQUIRED)

set(SCSERVO_REPO "https://github.com/adityakamath/SCServo_Linux.git")
set(SCSERVO_TAG "32346c66b8592aaef3bcf7513eca3be0ef18ad15")

include(ExternalProject)

ExternalProject_Add(scservo_linux_project
  GIT_REPOSITORY ${SCSERVO_REPO}
  GIT_TAG ${SCSERVO_TAG}
  TIMEOUT 600
  # This is a bare-metal lib, so it is missing an install command.
  # we add it, as we want to have ROS find the resulting lib.
  PATCH_COMMAND ${CMAKE_COMMAND} -DSOURCE_DIR=<SOURCE_DIR> -P ${CMAKE_CURRENT_SOURCE_DIR}/cmake/install_patch.cmake
  CMAKE_ARGS
    -DCMAKE_INSTALL_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/install
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
    -DBUILD_SHARED_LIBS=ON
    -DCMAKE_BUILD_TYPE=Release
)

set(SCSERVO_INSTALL_DIR ${CMAKE_CURRENT_BINARY_DIR}/install)

install(
  DIRECTORY ${SCSERVO_INSTALL_DIR}/include/
  DESTINATION include
)

install(
  DIRECTORY ${SCSERVO_INSTALL_DIR}/lib/
  DESTINATION lib
  FILES_MATCHING PATTERN "*.so*" PATTERN "*.a"
)

ament_export_include_directories(include)
ament_export_libraries(SCServo)

ament_package(
  CONFIG_EXTRAS "cmake/scservo_linux_vendor-extras.cmake"
)

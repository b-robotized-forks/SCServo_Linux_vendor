# get the installation prefix (share/scservo_linux_vendor/cmake -> share -> root)
get_filename_component(_IMPORT_PREFIX "${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)

# this tells cmake "there is a library named SCServo at this path"
if(NOT TARGET SCServo)
  add_library(SCServo STATIC IMPORTED)
  
  set_target_properties(SCServo PROPERTIES
    IMPORTED_LOCATION "${_IMPORT_PREFIX}/lib/libSCServo.a"
    INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
  )
endif()

# ensure ament_target_dependencies picks up this target
list(APPEND scservo_linux_vendor_LIBRARIES SCServo)
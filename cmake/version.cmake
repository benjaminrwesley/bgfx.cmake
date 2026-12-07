# bgfx versioning scheme:
# bgfx 1.104
#      ^ ^^^
#      | +------- API version    (from https://github.com/bkaradzic/bgfx/blob/master/scripts/bgfx.idl#L4)
#      +--------- Major revision (always 1)
#
# BGFX_API_VERSION generated from https://github.com/bkaradzic/bgfx/blob/master/scripts/bgfx.idl#L4
# bgfx/src/version.h:
# BGFX_REV_NUMBER
# BGFX_REV_SHA1

file(READ "${BGFX_DIR}/src/version.h" BGFX_VERSION_HEADER)
string(REGEX MATCH "#define BGFX_REV_NUMBER[ \t]+([0-9]+)" _ "${BGFX_VERSION_HEADER}")
set(BGFX_REV_COUNT "${CMAKE_MATCH_1}")
if(NOT BGFX_REV_COUNT)
	message(FATAL_ERROR "Cannot find BGFX_REV_NUMBER in ${BGFX_DIR}/src/version.h")
endif()
string(REGEX MATCH "#define BGFX_REV_SHA1[ \t]+\"([0-9a-f]+)\"" _ "${BGFX_VERSION_HEADER}")
string(SUBSTRING "${CMAKE_MATCH_1}" 0 7 BGFX_REV)

# read version(100) from bgfx.idl
file(READ "${BGFX_DIR}/scripts/bgfx.idl" BGFX_IDL)
string(REGEX MATCH "version\\(([^\)]+)\\)" BGFX_API_VERSION ${BGFX_IDL})
set(BGFX_API_VERSION ${CMAKE_MATCH_1})
if(NOT BGFX_API_VERSION MATCHES "^[0-9]+$")
	message(FATAL_ERROR "Cannot read bgfx API version from ${BGFX_DIR}/scripts/bgfx.idl")
endif()
set(BGFX_REV_NUMBER ${BGFX_REV_COUNT})
set(BGFX_REV ${BGFX_REV})

# set project specific versions
set(PROJECT_VERSION 1.${BGFX_API_VERSION}.${BGFX_REV_NUMBER})
set(PROJECT_VERSION_MAJOR 1)
set(PROJECT_VERSION_MINOR ${BGFX_API_VERSION})
set(PROJECT_VERSION_PATCH ${BGFX_REV_NUMBER})

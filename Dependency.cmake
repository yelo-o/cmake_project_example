# ExternalProject 관련 명령어 셋 추가
include(FetchContent)

# Dependency 관련 변수 설정
#set(DEP_INSTALL_DIR ${PROJECT_BINARY_DIR}/install) # PROJECT_BINARY_DIR 은 build/ 디렉토리를 뜻함
#set(DEP_INCLUDE_DIR ${DEP_INSTALL_DIR}/include)
#set(DEP_LIB_DIR ${DEP_INSTALL_DIR}/lib)

# spdlog: fast logger library
FetchContent_Declare(
    dep_spdlog
    GIT_REPOSITORY "https://github.com/gabime/spdlog.git"
    GIT_TAG "v1.x"
    GIT_SHALLOW 1
)
FetchContent_MakeAvailable(dep_spdlog)

# glfw 가져오기
FetchContent_Declare(
    dep_glfw
    GIT_REPOSITORY "https://github.com/glfw/glfw.git"
    GIT_TAG "3.3.8"
    GIT_SHALLOW 1
)

# glfw 
set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(dep_glfw)

# CMakeLists.txt에서 링크할 타켓 이름 설정
# spdlog는 'spdlog::spdlog', glfw는 'glfw'라는 타겟을 제공합니다.
set(DEP_LIBS spdlog::spdlog glfw)
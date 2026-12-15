cmake_minimum_required(VERSION 3.15)

project(onix)

# 1. 汇编生成 boot.bin
add_custom_command(
    OUTPUT ${CMAKE_BINARY_DIR}/boot.bin
    COMMAND nasm -f bin
            ${CMAKE_SOURCE_DIR}/src/boot.asm
            -o ${CMAKE_BINARY_DIR}/boot.bin
    DEPENDS ${CMAKE_SOURCE_DIR}/src/boot.asm
)

add_custom_target(assemble
    DEPENDS ${CMAKE_BINARY_DIR}/boot.bin
)

add_custom_command(
    OUTPUT ${CMAKE_BINARY_DIR}/master.img
    COMMAND ${CMAKE_SOURCE_DIR}/script/create_empty_disk_img.sh ${CMAKE_BINARY_DIR}
    DEPENDS ${CMAKE_BINARY_DIR}/boot.bin
)

add_custom_target(create_disk_image
    DEPENDS ${CMAKE_BINARY_DIR}/master.img
)


add_custom_target(write_image
    COMMAND dd if=${CMAKE_BINARY_DIR}/boot.bin of=${CMAKE_BINARY_DIR}/master.img bs=512 count=1 conv=notrunc
    DEPENDS assemble create_disk_image
)


# 4. 默认构建目标
add_custom_target(build_os ALL
    DEPENDS write_image
)
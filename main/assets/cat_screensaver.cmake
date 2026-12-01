option(CHAIN_CAPTAIN_ENABLE_CAT_SPRITES "Add locally generated cat sprites to the screensaver" OFF)

function(chain_captain_configure_cat_screensaver target)
    if(NOT CHAIN_CAPTAIN_ENABLE_CAT_SPRITES)
        return()
    endif()

    set(assets_dir "${CMAKE_CURRENT_SOURCE_DIR}/assets")
    set(sprite_sheet "${assets_dir}/images/screensaver/Cat Sprite Sheet.png")
    if(NOT EXISTS "${sprite_sheet}")
        message(FATAL_ERROR
            "Enabling cat sprites requires a local Cat Sprite Sheet.png. "
            "See main/assets/README.md and place the file at ${sprite_sheet}."
        )
    endif()

    set(output_dir "${CMAKE_CURRENT_BINARY_DIR}/cat_screensaver_assets")
    set(generated_assets "${output_dir}/cat_sprites.c" "${output_dir}/cat_sprites.h")
    set(generator "${assets_dir}/generate_cat_assets.py")
    add_custom_command(
        OUTPUT ${generated_assets}
        COMMAND "${CHAIN_CAPTAIN_ASSET_PYTHON}" "${generator}" "${sprite_sheet}" "${output_dir}"
        DEPENDS "${sprite_sheet}" "${generator}" "${assets_dir}/generate_assets.py"
        COMMENT "Generating cat screensaver frames from the local sprite sheet"
        VERBATIM
    )
    target_sources(${target} PRIVATE ${generated_assets})
    target_include_directories(${target} PRIVATE "${output_dir}")
    target_compile_definitions(${target} PRIVATE CHAIN_CAPTAIN_ENABLE_CAT_SPRITES=1)
endfunction()

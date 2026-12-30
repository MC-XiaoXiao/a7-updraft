#!/usr/bin/env bash
# Clear-screen shell menu workflow for a7-updraft.

MENU_IOS=""
MENU_IOS_BUILD=""
PROJECT_SH="$project_root/project.sh"
MENU_BOARD=$("$project_python" -c 'from project.build.context import DEFAULT_BOARD; print(DEFAULT_BOARD)')
MENU_JOBS=4
MENU_ALT=0
MENU_LANG=""

MENU_REL_VERS=()
MENU_REL_BUILDS=()

MENU_BOARD_IDS=()
MENU_BOARD_MODELS=()

MENU_IMG_BOARD=()
MENU_IMG_IOS=()
MENU_IMG_BUILD=()
MENU_IMG_READY=()
MENU_IMG_DEBUG=()
MENU_IMG_WS=()

MENU_DEV_COUNT=0
MENU_DEV_IDX=0
MENU_DEV_PORT=()
MENU_DEV_MODE=()
MENU_DEV_BOARD=()
MENU_DEV_ECID=()
MENU_DEV_ID=()
MENU_DEV_IOS=()
MENU_DEV_PROD=()
MENU_DEV_A7=()
MENU_DEV_PANIC=()
MENU_DEV_INSTALLED=()
MENU_DEV_USBNAME=()
MENU_DEV_MUX=()
MENU_DEV_CPID=()

MENU_FLAGS=()
CHOICE=""

menu_match_lang() {
    local token="$1"
    token="${token#"${token%%[![:space:]]*}"}"
    token="${token%"${token##*[![:space:]]}"}"
    if [[ -z "$token" ]]; then
        return 1
    fi
    case "$token" in
        [Zz][Hh]|[Zz][Hh][-_@.]*) printf 'zh' ;;
        [Ee][Nn]|[Ee][Nn][-_@.]*|[Cc]|[Cc][@.]*|[Pp][Oo][Ss][Ii][Xx]|[Pp][Oo][Ss][Ii][Xx][@.]*) printf 'en' ;;
        *) printf 'other' ;;
    esac
}

menu_detect_lang() {
    local m="" v=""
    for v in "${A7_LANG:-}" "${LC_ALL:-}" "${LC_MESSAGES:-}"; do
        if [[ -n "$v" ]]; then
            m=$(menu_match_lang "$v") || m=""
            if [[ -n "$m" ]]; then
                if [[ "$m" == "zh" ]]; then
                    printf 'zh'
                else
                    printf 'en'
                fi
                return 0
            fi
        fi
    done
    local lang_trim="${LANG:-}"
    lang_trim="${lang_trim#"${lang_trim%%[![:space:]]*}"}"
    lang_trim="${lang_trim%"${lang_trim##*[![:space:]]}"}"
    case "$lang_trim" in
        [Cc]|[Cc][@.]*|[Pp][Oo][Ss][Ii][Xx]|[Pp][Oo][Ss][Ii][Xx][@.]*)
            printf 'en'
            return 0
            ;;
    esac
    if [[ -n "${LANGUAGE:-}" ]]; then
        local rest="${LANGUAGE}:" part="" saw=0
        while [[ "$rest" == *:* ]]; do
            part="${rest%%:*}"
            rest="${rest#*:}"
            m=$(menu_match_lang "$part") || continue
            saw=1
            if [[ "$m" == "zh" ]]; then
                printf 'zh'
                return 0
            elif [[ "$m" == "en" ]]; then
                printf 'en'
                return 0
            fi
        done
        if (( saw )); then
            printf 'en'
            return 0
        fi
    fi
    if [[ -n "$lang_trim" ]]; then
        m=$(menu_match_lang "$lang_trim") || m=""
        if [[ "$m" == "zh" ]]; then
            printf 'zh'
            return 0
        fi
        printf 'en'
        return 0
    fi
    if [[ "$(uname -s 2>/dev/null || :)" == "Darwin" ]] && command -v defaults >/dev/null 2>&1; then
        local mac_lang=""
        mac_lang=$(defaults read -g AppleLanguages 2>/dev/null | sed -n 's/^[[:space:]]*"\{0,1\}\([A-Za-z][A-Za-z0-9_-]*\)"\{0,1\}[,]*$/\1/p' | head -n 1) || mac_lang=""
        if [[ -n "$mac_lang" ]]; then
            m=$(menu_match_lang "$mac_lang") || m=""
            if [[ "$m" == "zh" ]]; then
                printf 'zh'
                return 0
            fi
        fi
    fi
    printf 'en'
}

MENU_LANG=$(menu_detect_lang)

menu_tr() {
    if [[ "$MENU_LANG" == "zh" ]]; then
        printf '%s' "$2"
    else
        printf '%s' "$1"
    fi
}

menu_printf() {
    local fmt_en="$1" fmt_zh="$2"
    shift 2
    if [[ "$MENU_LANG" == "zh" ]]; then
        # shellcheck disable=SC2059
        printf "$fmt_zh" "$@"
    else
        # shellcheck disable=SC2059
        printf "$fmt_en" "$@"
    fi
}

menu_pause() {
    read -r -p "$(menu_tr "$1" "$2")" _ || :
}

menu_mode_label() {
    if [[ "$1" == "triple" ]]; then
        menu_tr 'System C' '系统C'
    else
        menu_tr 'System B' '系统B'
    fi
}

menu_board_label() {
    local b="$1" i
    for ((i = 0; i < ${#MENU_BOARD_IDS[@]}; i++)); do
        if [[ "${MENU_BOARD_IDS[$i]}" == "$b" ]]; then
            printf '%s (%s)' "${MENU_BOARD_MODELS[$i]}" "$b"
            return 0
        fi
    done
    printf '%s' "$b"
}

menu_use_screen() {
    [[ "${TERM:-dumb}" != "dumb" && "${TOOL_MENU:-}" != "numbered" && -t 0 && -t 1 ]]
}

menu_enter_alt() {
    if menu_use_screen && (( ! MENU_ALT )); then
        printf '\033[?1049h\033[2J\033[H'
        MENU_ALT=1
    fi
}

menu_leave_alt() {
    if (( MENU_ALT )); then
        printf '\033[0m\033[?25h\033[?1049l'
        MENU_ALT=0
    fi
}

menu_clear() {
    if menu_use_screen; then
        printf '\033[2J\033[H'
    fi
}

select_option() {
    CHOICE=$(bash "$project_root/tools/menu_picker.sh" "$@") || return $?
}

ask() {
    local prompt="$1" default="${2:-}"
    if [[ -n "$default" ]]; then
        printf '%s [%s]: ' "$prompt" "$default"
    else
        printf '%s: ' "$prompt"
    fi
    IFS= read -r REPLY || return 1
    REPLY=${REPLY:-$default}
}

menu_query_info() {
    local target_ios="$1" target_board="$2"
    shift 2
    local args=()
    if [[ -n "$target_ios" ]]; then
        args+=(--ios "$target_ios")
    fi
    "$PROJECT_SH" "${args[@]}" flash _menu-info --board "$target_board" "$@"
}

menu_refresh() {
    local prev_port="" prev_ecid=""
    if (( MENU_DEV_COUNT > 0 && MENU_DEV_IDX < MENU_DEV_COUNT )); then
        prev_port="${MENU_DEV_PORT[$MENU_DEV_IDX]}"
        prev_ecid="${MENU_DEV_ECID[$MENU_DEV_IDX]}"
    fi

    MENU_REL_VERS=()
    MENU_REL_BUILDS=()
    MENU_BOARD_IDS=()
    MENU_BOARD_MODELS=()
    MENU_IMG_BOARD=()
    MENU_IMG_IOS=()
    MENU_IMG_BUILD=()
    MENU_IMG_READY=()
    MENU_IMG_DEBUG=()
    MENU_IMG_WS=()
    MENU_DEV_PORT=()
    MENU_DEV_MODE=()
    MENU_DEV_BOARD=()
    MENU_DEV_ECID=()
    MENU_DEV_ID=()
    MENU_DEV_IOS=()
    MENU_DEV_PROD=()
    MENU_DEV_A7=()
    MENU_DEV_PANIC=()
    MENU_DEV_INSTALLED=()
    MENU_DEV_USBNAME=()
    MENU_DEV_MUX=()
    MENU_DEV_CPID=()
    MENU_DEV_COUNT=0

    local raw line tag f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14
    raw=$(menu_query_info "$MENU_IOS" "$MENU_BOARD") || return 1

    while IFS= read -r line; do
        if [[ -z "$line" ]]; then
            continue
        fi
        IFS='|' read -r tag f1 f2 f3 f4 f5 f6 f7 f8 f9 f10 f11 f12 f13 f14 <<< "$line"
        case "$tag" in
            ENV)
                MENU_IOS="${f3:-$MENU_IOS}"
                MENU_IOS_BUILD="${f4:-}"
                ;;
            IMG)
                MENU_IMG_BOARD+=("$f1")
                MENU_IMG_IOS+=("$f2")
                MENU_IMG_BUILD+=("$f3")
                MENU_IMG_READY+=("$f4")
                MENU_IMG_DEBUG+=("$f5")
                MENU_IMG_WS+=("$f6")
                ;;
            REL)
                MENU_REL_VERS+=("$f1")
                MENU_REL_BUILDS+=("$f2")
                ;;
            BOARD)
                MENU_BOARD_IDS+=("$f1")
                MENU_BOARD_MODELS+=("$f2")
                ;;
            DEV)
                MENU_DEV_PORT+=("$f1")
                MENU_DEV_MODE+=("$f2")
                MENU_DEV_BOARD+=("$f3")
                MENU_DEV_ECID+=("$f4")
                MENU_DEV_ID+=("$f5")
                MENU_DEV_IOS+=("$f6")
                MENU_DEV_PROD+=("$f7")
                MENU_DEV_A7+=("$f8")
                MENU_DEV_PANIC+=("$f9")
                MENU_DEV_INSTALLED+=("$f11")
                MENU_DEV_USBNAME+=("$f12")
                MENU_DEV_MUX+=("$f13")
                MENU_DEV_CPID+=("$f14")
                MENU_DEV_COUNT=$((MENU_DEV_COUNT + 1))
                ;;
        esac
    done <<< "$raw"

    if (( MENU_DEV_COUNT > 0 )); then
        local found=-1 i
        if [[ -n "$prev_ecid" ]]; then
            for ((i = 0; i < MENU_DEV_COUNT; i++)); do
                if [[ "${MENU_DEV_ECID[$i]}" == "$prev_ecid" ]]; then
                    found=$i
                    break
                fi
            done
        fi
        if (( found < 0 )) && [[ -n "$prev_port" ]]; then
            for ((i = 0; i < MENU_DEV_COUNT; i++)); do
                if [[ "${MENU_DEV_PORT[$i]}" == "$prev_port" ]]; then
                    found=$i
                    break
                fi
            done
        fi
        if (( found < 0 )) && [[ -z "$prev_port" ]]; then
            for ((i = 0; i < MENU_DEV_COUNT; i++)); do
                if [[ -n "${MENU_DEV_BOARD[$i]}" ]]; then
                    found=$i
                    break
                fi
            done
        fi
        if (( found >= 0 )); then
            MENU_DEV_IDX=$found
        elif (( MENU_DEV_IDX >= MENU_DEV_COUNT )); then
            MENU_DEV_IDX=$((MENU_DEV_COUNT - 1))
        fi
        if [[ -n "${MENU_DEV_BOARD[$MENU_DEV_IDX]}" ]]; then
            MENU_BOARD="${MENU_DEV_BOARD[$MENU_DEV_IDX]}"
        fi
    else
        MENU_DEV_IDX=0
    fi
}

menu_ensure_env() {
    local target_ios="$1"
    local raw line tag hready uready ver
    raw=$(menu_query_info "$target_ios" "$MENU_BOARD" --env-only) || return 1
    hready=1
    uready=1
    ver="$target_ios"
    while IFS= read -r line; do
        IFS='|' read -r tag hready uready ver _ <<< "$line"
        if [[ "$tag" == "ENV" ]]; then
            break
        fi
    done <<< "$raw"

    if [[ "$hready" != "1" ]]; then
        menu_printf 'Initializing build environment (iOS %s)...\n' '正在初始化构建环境 (iOS %s)...\n' "$ver"
        "$PROJECT_SH" --ios "$ver" bootstrap -j "$MENU_JOBS" || return $?
    fi
    if [[ "$uready" != "1" ]]; then
        menu_printf 'Initializing boot tools...\n' '正在初始化引导工具...\n'
        "$PROJECT_SH" device bootstrap -j "$MENU_JOBS" || return $?
    fi
    return 0
}

menu_dev_unsupported() {
    local i="$1"
    local mode="${MENU_DEV_MODE[$i]}"
    local board="${MENU_DEV_BOARD[$i]}"
    local is_a7="${MENU_DEV_A7[$i]}"
    local cpid="${MENU_DEV_CPID[$i]}"
    case "$mode" in
        dfu|pongo|recovery|restore|sshrd|ios|debug_usb) ;;
        *) return 0 ;;
    esac
    [[ "$is_a7" == "0" || ( -n "$cpid" && -z "$board" ) ]]
}

menu_format_device() {
    local i="$1"
    local with_port="${2:-0}"
    local port="${MENU_DEV_PORT[$i]}"
    local mode="${MENU_DEV_MODE[$i]}"
    local board="${MENU_DEV_BOARD[$i]}"
    local ecid="${MENU_DEV_ECID[$i]}"
    local ios_ver="${MENU_DEV_IOS[$i]}"
    local prod="${MENU_DEV_PROD[$i]}"
    local is_a7="${MENU_DEV_A7[$i]}"
    local panic="${MENU_DEV_PANIC[$i]}"
    local installed="${MENU_DEV_INSTALLED[$i]}"
    local usb_name="${MENU_DEV_USBNAME[$i]}"
    local mux_ok="${MENU_DEV_MUX[$i]}"

    local name="" state=""
    if [[ -n "$board" ]]; then
        name=$(menu_board_label "$board")
    elif [[ "$mode" == "debug_usb" ]]; then
        name="DebugUSB"
    elif [[ "$is_a7" == "0" ]]; then
        name="${prod:-$(menu_tr "Non-A7 device" "非 A7 设备")}"
    elif [[ -n "$usb_name" ]]; then
        name="$usb_name"
    else
        name=$(menu_tr "Unknown device" "未识别设备")
    fi

    case "$mode" in
        dfu) state=$(menu_tr "DFU mode" "DFU 模式") ;;
        pongo) state="PongoOS" ;;
        recovery) state=$(menu_tr "Recovery mode" "恢复模式") ;;
        restore) state=$(menu_tr "Restore mode" "恢复环境") ;;
        sshrd)
            if [[ "$mux_ok" == "0" ]]; then
                state=$(menu_tr "SSHRD (usbmuxd disconnected, reconnect USB)" "SSHRD (usbmuxd 未连接，请重插 USB)")
            else
                state="SSHRD"
            fi
            ;;
        debug_usb)
            if [[ "$panic" == "1" ]]; then
                state=$(menu_tr "Kernel panic" "内核崩溃")
            fi
            ;;
        ios)
            if [[ -n "$ios_ver" ]]; then
                state="iOS ${ios_ver}"
            elif [[ "$mux_ok" == "0" ]]; then
                state=$(menu_tr "Normal mode (usbmuxd disconnected)" "正常模式 (usbmuxd 未连接)")
            else
                state=$(menu_tr "Normal mode (unlock and trust)" "正常模式 (请解锁并信任)")
            fi
            ;;
        *) state="$mode" ;;
    esac

    local out="$name"
    if [[ -n "$state" ]]; then
        out+=" | $state"
    fi
    if [[ -n "$ecid" ]]; then
        out+=" | ECID: ${ecid: -6}"
    fi
    if menu_dev_unsupported "$i"; then
        out+=" | $(menu_tr "Unsupported" "不支持")"
    elif [[ -n "$board" && -n "$ecid" ]]; then
        if [[ -n "$installed" ]]; then
            out+=" | $(menu_tr "Flashed" "已烧录"): $installed"
        else
            out+=" | $(menu_tr "Not flashed" "未烧录")"
        fi
    fi
    if [[ "$with_port" == "1" || "$mode" == "debug_usb" || -z "$ecid" ]]; then
        out+=" ($port)"
    fi
    printf '%s' "$out"
}

menu_current_mode() {
    if (( MENU_DEV_COUNT > 0 )); then
        printf '%s' "${MENU_DEV_MODE[$MENU_DEV_IDX]}"
    fi
}

menu_current_board() {
    if (( MENU_DEV_COUNT > 0 )) && [[ -n "${MENU_DEV_BOARD[$MENU_DEV_IDX]}" ]]; then
        printf '%s' "${MENU_DEV_BOARD[$MENU_DEV_IDX]}"
    fi
}

menu_current_ecid() {
    if (( MENU_DEV_COUNT > 0 )); then
        printf '%s' "${MENU_DEV_ECID[$MENU_DEV_IDX]}"
    fi
}

menu_current_mux() {
    if (( MENU_DEV_COUNT > 0 )); then
        printf '%s' "${MENU_DEV_MUX[$MENU_DEV_IDX]}"
    fi
}

menu_current_dev_id() {
    if (( MENU_DEV_COUNT > 0 )); then
        printf '%s' "${MENU_DEV_ID[$MENU_DEV_IDX]}"
    fi
}

menu_restart_usbmuxd() {
    menu_leave_alt
    menu_clear
    menu_printf 'Restarting usbmuxd...\n' '正在重启 usbmuxd...\n'
    local rc=0
    if command -v systemctl >/dev/null 2>&1; then
        sudo systemctl stop usbmuxd 2>/dev/null || :
        sudo pkill -9 -x usbmuxd 2>/dev/null || :
        sudo systemctl start usbmuxd || rc=$?
    elif command -v rc-service >/dev/null 2>&1; then
        sudo rc-service usbmuxd restart || rc=$?
    else
        sudo pkill -9 -x usbmuxd 2>/dev/null || :
        sudo usbmuxd -u usbmux || rc=$?
    fi
    if (( rc == 0 )); then
        local i
        for ((i = 0; i < 20; i++)); do
            if [[ -S /var/run/usbmuxd ]]; then
                break
            fi
            sleep 0.1
        done
        sleep 0.5
    else
        menu_printf '\nFailed to restart usbmuxd (exit code %d)\n' '\nusbmuxd 重启失败 (退出码 %d)\n' "$rc" >&2
        menu_pause 'Press Enter to continue...' '按回车继续...'
    fi
    menu_enter_alt
    menu_refresh || :
    return "$rc"
}

menu_target_flags() {
    local with_dev_id="$1"
    MENU_FLAGS=(--board "$MENU_BOARD")
    if (( MENU_DEV_COUNT > 0 )); then
        local port="${MENU_DEV_PORT[$MENU_DEV_IDX]}"
        local ecid="${MENU_DEV_ECID[$MENU_DEV_IDX]}"
        local dev_id="${MENU_DEV_ID[$MENU_DEV_IDX]}"
        if [[ -n "$port" ]]; then
            MENU_FLAGS+=(--port "$port")
        fi
        if [[ -n "$ecid" ]]; then
            MENU_FLAGS+=(--ecid "$ecid")
        fi
        if [[ "$with_dev_id" == "1" && -n "$dev_id" ]]; then
            MENU_FLAGS+=(--device-id "$dev_id")
        fi
    fi
}

# Run a foreground command on the normal screen; optional pause before returning to menu.
menu_run_cmd() {
    local pre_ios="$1" pause="$2"
    shift 2
    menu_leave_alt
    menu_clear
    if [[ -n "$pre_ios" ]]; then
        if ! menu_ensure_env "$pre_ios"; then
            menu_printf '\nEnvironment initialization failed\n' '\n环境初始化失败\n' >&2
            menu_pause 'Press Enter to continue...' '按回车继续...'
            menu_enter_alt
            menu_refresh || :
            return 1
        fi
    fi
    local rc=0
    "$@" || rc=$?
    if (( rc != 0 )); then
        menu_printf '\nCommand failed (exit code %d)\n' '\n执行失败 (退出码 %d)\n' "$rc" >&2
        menu_pause 'Press Enter to continue...' '按回车继续...'
    elif [[ "$pause" == "1" ]]; then
        printf '\n'
        menu_pause 'Press Enter to continue...' '按回车继续...'
    fi
    menu_enter_alt
    menu_refresh || :
    return "$rc"
}

menu_pick_board() {
    local opts=() def=0 i
    for ((i = 0; i < ${#MENU_BOARD_IDS[@]}; i++)); do
        opts+=("$(printf '%s (%s)' "${MENU_BOARD_MODELS[$i]}" "${MENU_BOARD_IDS[$i]}")")
        if [[ "${MENU_BOARD_IDS[$i]}" == "$MENU_BOARD" ]]; then
            def=$i
        fi
    done
    opts+=("$(menu_tr "Back" "返回")")
    menu_clear
    menu_printf '=== Select Target Device ===\n' '=== 选择目标机型 ===\n'
    select_option --default "$def" "$(menu_tr "Select device" "请选择机型")" "${opts[@]}" || return 1
    if (( CHOICE < ${#MENU_BOARD_IDS[@]} )); then
        MENU_BOARD="${MENU_BOARD_IDS[$CHOICE]}"
        return 0
    fi
    return 1
}

menu_custom_version() {
    local raw="" out="" status="" ver="" err=""
    while :; do
        menu_clear
        menu_printf '=== Enter Other Version ===\n' '=== 输入其他版本 ===\n'
        if [[ -n "$err" ]]; then
            menu_printf '\nError: %s\n' '\n错误: %s\n' "$err" >&2
        fi
        printf '\n'
        ask "$(menu_tr "Enter iOS version (13 / 14 / 15 / 16 supported, blank to go back)" "请输入 iOS 版本号 (支持 13 / 14 / 15 / 16，留空返回)")" "" || return 1
        raw="${REPLY#"${REPLY%%[![:space:]]*}"}"
        raw="${raw%"${raw##*[![:space:]]}"}"
        if [[ -z "$raw" ]]; then
            return 1
        fi
        out=$("$PROJECT_SH" flash _validate-ios --allow-missing-ipsw "$raw" 2>&1) || :
        IFS='|' read -r status ver _ <<< "$out"
        if [[ "$status" == "OK" && -n "$ver" ]]; then
            REPLY="$ver"
            return 0
        fi
        err="${ver:-$(menu_tr "Invalid version" "版本号无效")}"
    done
}

menu_pick_version() {
    local title="$1"
    local board_name
    board_name=$(menu_board_label "$MENU_BOARD")
    local err=""
    while :; do
        local opts=() def=0 i j mark
        for ((i = 0; i < ${#MENU_REL_VERS[@]}; i++)); do
            mark=""
            for ((j = 0; j < ${#MENU_IMG_BOARD[@]}; j++)); do
                if [[ "${MENU_IMG_BOARD[$j]}" == "$MENU_BOARD" && "${MENU_IMG_IOS[$j]}" == "${MENU_REL_VERS[$i]}" && "${MENU_IMG_READY[$j]}" == "1" ]]; then
                    mark=" $(menu_tr "[Prepared]" "[已制作]")"
                    break
                fi
            done
            opts+=("iOS ${MENU_REL_VERS[$i]} (${MENU_REL_BUILDS[$i]})${mark}")
            if [[ "${MENU_REL_VERS[$i]}" == "$MENU_IOS" ]]; then
                def=$i
            fi
        done
        local idx_custom=${#MENU_REL_VERS[@]}
        local idx_back=$((idx_custom + 1))
        opts+=("$(menu_tr "Enter other version" "输入其他版本")" "$(menu_tr "Back" "返回")")

        menu_clear
        printf '=== %s ===\n' "$title"
        menu_printf 'Target device: %s\n' '目标机型: %s\n' "$board_name"
        if [[ -n "$err" ]]; then
            menu_printf 'Error: %s\n' '错误: %s\n' "$err" >&2
            err=""
        fi
        select_option --default "$def" "$(menu_tr "Select target version" "请选择目标版本")" "${opts[@]}" || return 1
        if (( CHOICE == idx_back )); then
            return 1
        elif (( CHOICE == idx_custom )); then
            if ! menu_custom_version; then
                continue
            fi
            REPLY="$REPLY"
            return 0
        else
            REPLY="${MENU_REL_VERS[$CHOICE]}"
            return 0
        fi
    done
}

# Open a native file picker when GUI is available.
# Return codes:
#   0   -> selected path in $REPLY
#   130 -> user cancelled the dialog
#   3   -> GUI picker unavailable/failed; caller should fall back to terminal path input
menu_open_gui_picker() {
    local title="$1"
    local initial="$HOME"
    if [[ -d "$HOME/Downloads" ]]; then
        initial="$HOME/Downloads"
    fi
    local picked="" status=0
    if [[ "$(uname -s)" == "Darwin" ]]; then
        if [[ -n "${SSH_CONNECTION:-}${SSH_TTY:-}" ]]; then
            return 3
        fi
        picked=$(osascript - "$initial" "$title" <<'APPLESCRIPT'
on run argv
    try
        set chosen to choose file with prompt (item 2 of argv) default location (POSIX file (item 1 of argv))
        return POSIX path of chosen
    on error number -128
        return ""
    end try
end run
APPLESCRIPT
        ) || status=$?
        case "$status" in
            0)
                if [[ -z "$picked" ]]; then
                    return 130
                fi
                ;;
            130) return 130 ;;
            *) return 3 ;;
        esac
    else
        if [[ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]]; then
            return 3
        fi
        local fw_filter all_filter
        fw_filter=$(menu_tr 'iOS Firmware (*.ipsw)' 'iOS 固件 (*.ipsw)')
        all_filter=$(menu_tr 'All files' '全部文件')
        if command -v kdialog >/dev/null 2>&1 && { [[ "${XDG_CURRENT_DESKTOP:-}" == *KDE* ]] || ! command -v zenity >/dev/null 2>&1; }; then
            picked=$(kdialog --title "$title" --getopenfilename "$initial/" "*.ipsw *.IPSW|${fw_filter}"$'\n'"*|${all_filter}" 2>/dev/null) || status=$?
        elif command -v zenity >/dev/null 2>&1; then
            picked=$(zenity --file-selection --title="$title" --filename="$initial/" --file-filter="${fw_filter} | *.ipsw *.IPSW" --file-filter="${all_filter} | *" 2>/dev/null) || status=$?
        else
            return 3
        fi
        case "$status" in
            0)
                if [[ -z "$picked" ]]; then
                    return 130
                fi
                ;;
            1|130) return 130 ;;
            *) return 3 ;;
        esac
    fi
    REPLY="$picked"
    return 0
}

menu_import_single_ipsw() {
    local ver="$1" role="$2" label="$3"
    local err="" path="" out="" rc=0 picker_rc=0
    while :; do
        picker_rc=0
        menu_clear
        menu_printf '=== Import Local IPSW ===\n' '=== 导入本地 IPSW ===\n'
        menu_printf 'Required firmware: %s\n' '所需固件: %s\n' "$label"
        if [[ -n "$err" ]]; then
            menu_printf 'Error: %s\n' '错误: %s\n' "$err" >&2
        fi
        printf '\n'

        menu_open_gui_picker "$(menu_tr "Select ${label}" "选择 ${label}")" || picker_rc=$?
        case "$picker_rc" in
            0)
                path="$REPLY"
                ;;
            130)
                return 1
                ;;
            *)
                ask "$(menu_tr "Enter IPSW file path (blank to go back)" "请输入 IPSW 文件路径 (留空返回)")" "" || return 1
                path="$REPLY"
                ;;
        esac
        err=""

        path="${path#"${path%%[![:space:]]*}"}"
        path="${path%"${path##*[![:space:]]}"}"
        if [[ -z "$path" ]]; then
            return 1
        fi

        menu_printf '\nVerifying and importing...\n' '\n正在校验并导入...\n'
        rc=0
        out=$("$PROJECT_SH" --ios "$ver" flash ipsw import --board "$MENU_BOARD" --role "$role" --path "$path" 2>&1) || rc=$?
        if (( rc == 0 )); then
            return 0
        fi
        err="${out#Error: }"
        err="${err%%$'\n'*}"
        if [[ -z "$err" ]]; then
            err=$(menu_tr "Import failed; verify that the file is valid" "导入失败，请确认文件是否有效")
        fi
        if (( picker_rc == 0 )); then
            menu_printf 'Error: %s\n' '错误: %s\n' "$err" >&2
            menu_pause 'Press Enter to select again...' '按回车重新选择...'
        fi
    done
}

menu_ensure_ipsws() {
    local ver="$1"
    local board_name
    board_name=$(menu_board_label "$MENU_BOARD")

    while :; do
        local raw=""
        raw=$("$PROJECT_SH" --ios "$ver" flash _ipsw-status --board "$MENU_BOARD") || return 1

        local roles=() presents=() labels=() missing_idx=()
        local line tag r p lbl
        while IFS= read -r line; do
            if [[ -z "$line" ]]; then
                continue
            fi
            IFS='|' read -r tag r p lbl _ <<< "$line"
            if [[ "$tag" == "IPSW" ]]; then
                roles+=("$r")
                presents+=("$p")
                labels+=("$lbl")
                if [[ "$p" != "1" ]]; then
                    missing_idx+=("$((${#roles[@]} - 1))")
                fi
            fi
        done <<< "$raw"

        local i state_s
        menu_clear
        menu_printf '=== Select IPSW Source ===\n' '=== 选择 IPSW 来源 ===\n'
        menu_printf 'Target device: %s | Target version: iOS %s\n' '目标机型: %s | 目标版本: iOS %s\n' "$board_name" "$ver"
        for ((i = 0; i < ${#roles[@]}; i++)); do
            if [[ "${presents[$i]}" == "1" ]]; then
                state_s=$(menu_tr "Cached" "已缓存")
            else
                state_s=$(menu_tr "Missing" "未获取")
            fi
            printf '  - %s: %s\n' "${labels[$i]}" "$state_s"
        done

        select_option "$(menu_tr "Select IPSW source" "请选择 IPSW 来源")" \
            "$(menu_tr "Download IPSW online" "在线下载 IPSW")" \
            "$(menu_tr "Import local IPSW" "导入本地 IPSW")" \
            "$(menu_tr "Back" "返回")" || return 1
        case "$CHOICE" in
            0)
                if menu_run_cmd "" 0 "$PROJECT_SH" --ios "$ver" flash ipsw download --board "$MENU_BOARD"; then
                    return 0
                fi
                ;;
            1)
                local targets=()
                if (( ${#missing_idx[@]} > 0 )); then
                    targets=("${missing_idx[@]}")
                else
                    for ((i = 0; i < ${#roles[@]}; i++)); do
                        targets+=("$i")
                    done
                fi
                local ok=1 m
                for m in "${targets[@]}"; do
                    if ! menu_import_single_ipsw "$ver" "${roles[$m]}" "${labels[$m]}"; then
                        ok=0
                        break
                    fi
                done
                if (( ok )); then
                    return 0
                fi
                ;;
            *) return 1 ;;
        esac
    done
}

# Wait until the selected device is in DFU/Pongo (or SSHRD when allow_sshrd=1).
menu_wait_for_mode() {
    local allow_sshrd="$1"
    local expected_ecid="${2:-}"
    local mode mux_ok cur_ecid cur_board
    while :; do
        mode=$(menu_current_mode)
        mux_ok=$(menu_current_mux)
        cur_ecid=$(menu_current_ecid)
        cur_board=$(menu_current_board)
        local unsupported=0 ecid_mismatch=0
        if (( MENU_DEV_COUNT > 0 )); then
            if menu_dev_unsupported "$MENU_DEV_IDX"; then
                unsupported=1
            fi
            if [[ -n "$expected_ecid" && "$cur_ecid" != "$expected_ecid" ]]; then
                ecid_mismatch=1
            fi
        fi

        if (( MENU_DEV_COUNT > 0 && ! unsupported && ! ecid_mismatch )); then
            if [[ "$mode" == "dfu" || "$mode" == "pongo" ]] && [[ -n "$cur_board" ]]; then
                return 0
            fi
            if [[ "$allow_sshrd" == "1" && "$mode" == "sshrd" && "$mux_ok" != "0" ]]; then
                return 0
            fi
        fi

        menu_clear
        if [[ "$allow_sshrd" == "1" && "$mode" == "sshrd" && "$mux_ok" == "0" ]]; then
            menu_printf '=== SSHRD Disconnected ===\n' '=== SSHRD 连接已断开 ===\n'
            menu_printf 'Current device: %s\n' '当前设备: %s\n' "$(menu_format_device "$MENU_DEV_IDX" 0)"
            menu_printf 'Device is in SSHRD, but host usbmuxd is not connected.\n' '设备已在 SSHRD 环境，但主机 usbmuxd 未连接。\n'
            select_option "$(menu_tr "Select action" "请选择操作")" \
                "$(menu_tr "Restart usbmuxd" "重启 usbmuxd")" \
                "$(menu_tr "Detect device again" "重新检测设备")" \
                "$(menu_tr "Back" "返回")" || return 1
            case "$CHOICE" in
                0) menu_restart_usbmuxd || : ;;
                1) menu_refresh || : ;;
                *) return 1 ;;
            esac
            continue
        else
            menu_printf '=== Waiting for DFU Mode ===\n' '=== 等待设备进入 DFU 模式 ===\n'
            if [[ -n "$expected_ecid" ]]; then
                menu_printf 'Target device: %s | ECID: %s\n' '目标设备: %s | ECID: %s\n' "$(menu_board_label "$MENU_BOARD")" "$expected_ecid"
            fi
            if (( MENU_DEV_COUNT > 0 )); then
                menu_printf 'Current device: %s\n' '当前设备: %s\n' "$(menu_format_device "$MENU_DEV_IDX" 0)"
            else
                menu_printf 'Current device: Not connected\n' '当前设备: 未连接\n'
            fi
            if (( unsupported )); then
                menu_printf 'Current device is not supported. Connect a supported A7 device and enter DFU mode.\n' '当前设备不受支持，请连接受支持的 A7 设备并进入 DFU 模式。\n'
            elif (( ecid_mismatch )); then
                menu_printf \
                    'Current device ECID (%s) does not match target device (%s). Connect the target device and enter DFU mode.\n' \
                    '当前设备 ECID (%s) 与目标设备 (%s) 不一致，请连接目标设备并进入 DFU 模式。\n' \
                    "${cur_ecid:-$(menu_tr "Unknown" "未识别")}" "$expected_ecid"
            else
                menu_printf 'Put the device into DFU mode.\n' '请将设备进入 DFU 模式。\n'
            fi
            local opts=("$(menu_tr "Detect device again" "重新检测设备")")
            local idx_switch=-1
            if (( MENU_DEV_COUNT > 1 )); then
                idx_switch=${#opts[@]}
                opts+=("$(menu_tr "Switch device" "切换设备")")
            fi
            opts+=("$(menu_tr "Back" "返回")")
            select_option "$(menu_tr "Continue when ready" "就绪后继续")" "${opts[@]}" || return 1
            if (( CHOICE == 0 )); then
                menu_refresh || :
            elif (( idx_switch >= 0 && CHOICE == idx_switch )); then
                menu_devices
            else
                return 1
            fi
        fi
    done
}

# Ensure the target device is in SSHRD (boots SSHRD automatically if in DFU/Pongo).
menu_ensure_sshrd() {
    local ver="$1"
    menu_wait_for_mode 1 || return 1
    local mode
    mode=$(menu_current_mode)
    if [[ "$mode" == "sshrd" ]]; then
        return 0
    fi
    menu_target_flags 1
    menu_run_cmd "" 0 "$PROJECT_SH" --ios "$ver" flash sshrd "${MENU_FLAGS[@]}" || return 1
    mode=$(menu_current_mode)
    if [[ "$mode" != "sshrd" ]]; then
        menu_refresh || :
    fi
    return 0
}

menu_flash_on_sshrd() {
    local ver="$1"
    while :; do
        menu_target_flags 1
        local plan_raw="" plan_rc=0
        plan_raw=$("$PROJECT_SH" --ios "$ver" flash _volume-plan "${MENU_FLAGS[@]}" 2>/dev/null) || plan_rc=$?
        if (( plan_rc != 0 )); then
            local err_msg="" err_line=""
            while IFS= read -r err_line; do
                if [[ "$err_line" == ERR\|* ]]; then
                    err_msg="${err_line#ERR|}"
                fi
            done <<< "$plan_raw"
            if [[ -z "$err_msg" ]]; then
                err_msg=$(menu_tr "Failed to connect to SSHRD or read volume layout" "无法连接 SSHRD 或读取分区信息")
            fi
            menu_refresh || :
            menu_clear
            menu_printf '=== Volume Detection Failed ===\n' '=== 分区检测失败 ===\n'
            menu_printf 'Error: %s\n' '错误: %s\n' "$err_msg"
            select_option "$(menu_tr "Select action" "请选择操作")" \
                "$(menu_tr "Restart usbmuxd" "重启 usbmuxd")" \
                "$(menu_tr "Retry volume detection" "重新检测分区")" \
                "$(menu_tr "Back" "返回")" || return 1
            case "$CHOICE" in
                0) menu_restart_usbmuxd || :; continue ;;
                1) menu_refresh || :; continue ;;
                *) return 1 ;;
            esac
        fi

        local cont_board="" cont_ecid="" cont_used="" cont_total="" cont_free=""
        local next_mode="dual" next_sys="SystemB" next_data="DataB" next_label
        next_label=$(menu_tr "System B" "系统B")
        local resume_mode="" resume_sys="" resume_data="" resume_dev="" resume_done="" resume_next=""
        local grp_kinds=() grp_labels=() grp_sys=() grp_data=() grp_slices=() grp_descs=()
        local line tag f1 f2 f3 f4 f5 f6
        while IFS= read -r line; do
            if [[ -z "$line" ]]; then
                continue
            fi
            IFS='|' read -r tag f1 f2 f3 f4 f5 f6 <<< "$line"
            case "$tag" in
                CONT)
                    cont_board="$f1"
                    cont_ecid="$f2"
                    cont_used="$f3"
                    cont_total="$f4"
                    cont_free="$f5"
                    ;;
                GRP)
                    grp_kinds+=("$f1")
                    grp_labels+=("$f2")
                    grp_sys+=("$f3")
                    grp_data+=("$f4")
                    grp_slices+=("$f5")
                    grp_descs+=("$f6")
                    ;;
                NEXT)
                    next_mode="$f1"
                    next_sys="$f2"
                    next_data="$f3"
                    next_label="$f4"
                    ;;
                RESUME)
                    resume_mode="$f1"
                    resume_sys="$f2"
                    resume_data="$f3"
                    resume_dev="$f4"
                    resume_done="$f5"
                    resume_next="$f6"
                    ;;
            esac
        done <<< "$plan_raw"

        local grp_count=${#grp_kinds[@]}
        local opts=()
        local act_mode=() act_sys=() act_data=() act_replace=() act_slices=() act_desc=() act_tag=() act_resume=()
        local i grp_tag

        menu_clear
        menu_printf '=== Select Target Volumes ===\n' '=== 选择刷入分区 ===\n'
        menu_printf 'Device: %s | Target version: iOS %s\n' '设备: %s | 目标版本: iOS %s\n' "$(menu_board_label "${cont_board:-$MENU_BOARD}")" "$ver"
        if [[ -n "$cont_total" ]]; then
            menu_printf 'Storage: %s used / %s total (%s free)\n' '存储空间: 已用 %s / 共 %s (剩余 %s)\n' "$cont_used" "$cont_total" "$cont_free"
        fi
        if [[ -n "$resume_sys" ]]; then
            menu_printf 'Incomplete flash detected: %s (%s) — %s\n' '检测到未完成的刷入进度: %s (%s) — %s\n' "$resume_sys" "$resume_dev" "$resume_done"
            opts+=("$(menu_tr "Resume: ${resume_sys} / ${resume_data} (${resume_next})" "继续: ${resume_sys} / ${resume_data} (${resume_next})")")
            act_mode+=("$resume_mode"); act_sys+=("$resume_sys"); act_data+=("$resume_data")
            act_replace+=("0"); act_slices+=(""); act_desc+=(""); act_tag+=(""); act_resume+=("1")
        fi

        if (( grp_count == 0 )); then
            menu_printf 'Only System A (s1/s2) is currently present.\n' '当前仅有系统A (s1/s2)。\n'
            opts+=("$(menu_tr "Create System B (SystemB / DataB)" "新建系统B (SystemB / DataB)")")
            act_mode+=("dual"); act_sys+=("SystemB"); act_data+=("DataB"); act_replace+=("0"); act_slices+=(""); act_desc+=(""); act_tag+=(""); act_resume+=("0")
            opts+=("$(menu_tr "Create System C (SystemC / DataC)" "新建系统C (SystemC / DataC)")")
            act_mode+=("triple"); act_sys+=("SystemC"); act_data+=("DataC"); act_replace+=("0"); act_slices+=(""); act_desc+=(""); act_tag+=(""); act_resume+=("0")
        else
            menu_printf 'Detected existing volumes (System A s1/s2 will remain untouched):\n' '已检测到以下分区 (系统A s1/s2 保持不动):\n'
            for ((i = 0; i < grp_count; i++)); do
                printf '  - %s: %s\n' "${grp_labels[$i]}" "${grp_descs[$i]}"
            done
            for ((i = 0; i < grp_count; i++)); do
                grp_tag="${grp_labels[$i]}"
                if [[ "${grp_kinds[$i]}" == "other" ]]; then
                    opts+=("$(menu_tr "Delete ${grp_tag} and create ${next_label} (${next_sys} / ${next_data})" "删除${grp_tag}并新建${next_label} (${next_sys} / ${next_data})")")
                    act_mode+=("$next_mode"); act_sys+=("$next_sys"); act_data+=("$next_data")
                    act_replace+=("0"); act_slices+=("${grp_slices[$i]}"); act_desc+=("${grp_descs[$i]}"); act_tag+=("$grp_tag"); act_resume+=("0")
                else
                    opts+=("$(menu_tr "Overwrite ${grp_tag} (${grp_sys[$i]} / ${grp_data[$i]})" "覆盖${grp_tag} (${grp_sys[$i]} / ${grp_data[$i]})")")
                    act_mode+=("${grp_kinds[$i]}"); act_sys+=("${grp_sys[$i]}"); act_data+=("${grp_data[$i]}")
                    act_replace+=("1"); act_slices+=(""); act_desc+=("${grp_descs[$i]}"); act_tag+=("$grp_tag"); act_resume+=("0")
                fi
            done
            opts+=("$(menu_tr "Keep existing volumes and create ${next_label} (${next_sys} / ${next_data})" "保留已有分区，新建${next_label} (${next_sys} / ${next_data})")")
            act_mode+=("$next_mode"); act_sys+=("$next_sys"); act_data+=("$next_data")
            act_replace+=("0"); act_slices+=(""); act_desc+=(""); act_tag+=(""); act_resume+=("0")
        fi

        local idx_back=${#opts[@]}
        opts+=("$(menu_tr "Back" "返回")")

        select_option "$(menu_tr "Select flashing method" "请选择刷入方式")" "${opts[@]}" || return 1
        if (( CHOICE == idx_back )); then
            return 1
        fi

        local sel_mode="${act_mode[$CHOICE]}"
        local sel_sys="${act_sys[$CHOICE]}"
        local sel_data="${act_data[$CHOICE]}"
        local sel_replace="${act_replace[$CHOICE]}"
        local sel_slices="${act_slices[$CHOICE]}"
        local sel_desc="${act_desc[$CHOICE]}"
        local sel_tag="${act_tag[$CHOICE]}"
        local sel_resume="${act_resume[$CHOICE]}"

        if [[ "$sel_resume" == "1" ]]; then
            local resume_cmd=(
                "$PROJECT_SH" --ios "$ver" flash install
                "${MENU_FLAGS[@]}"
                --resume
            )
            if menu_run_cmd "" 1 "${resume_cmd[@]}"; then
                return 0
            fi
            continue
        fi

        if [[ "$sel_replace" == "1" || -n "$sel_slices" ]]; then
            menu_clear
            menu_printf '=== Confirm Overwrite %s ===\n' '=== 确认覆盖 %s ===\n' "$sel_tag"
            menu_printf \
                'This will delete old volumes of %s (data cannot be recovered) and flash iOS %s:\n' \
                '将删除 %s 的旧分区（数据不可恢复）并刷入 iOS %s:\n' \
                "$sel_tag" "$ver"
            printf '  %s\n' "$sel_desc"
            menu_printf 'System A (s1/s2) will not be affected.\n' '系统A (s1/s2) 不会受影响。\n'
            select_option --default 1 \
                "$(menu_tr "Confirm overwriting ${sel_tag}?" "是否确认覆盖 ${sel_tag}？")" \
                "$(menu_tr "Confirm overwrite ${sel_tag}" "确认覆盖 ${sel_tag}")" \
                "$(menu_tr "Cancel" "取消")" || continue
            if (( CHOICE != 0 )); then
                continue
            fi
        fi

        local install_cmd=(
            "$PROJECT_SH" --ios "$ver" flash install
            "${MENU_FLAGS[@]}"
            --mode "$sel_mode"
            --system-name "$sel_sys"
            --data-name "$sel_data"
            --unmount
        )
        if [[ "$sel_replace" == "1" ]]; then
            install_cmd+=(--replace)
        fi
        if [[ -n "$sel_slices" ]]; then
            install_cmd+=(--replace-slices "$sel_slices")
        fi
        if menu_run_cmd "" 1 "${install_cmd[@]}"; then
            return 0
        fi
    done
}

menu_prepare_and_flash() {
    local detected_board
    detected_board=$(menu_current_board)
    if [[ -z "$detected_board" ]]; then
        menu_pick_board || return 0
    else
        MENU_BOARD="$detected_board"
    fi

    local ver=""
    menu_pick_version "$(menu_tr "Prepare Firmware / Flash OS" "准备固件 / 刷入系统")" || return 0
    ver="$REPLY"

    local prep_out="" prep_ready="0" prep_ws="" prep_build=""
    prep_out=$("$PROJECT_SH" --ios "$ver" flash _prepared-status --board "$MENU_BOARD" 2>/dev/null) || :
    IFS='|' read -r _ prep_ready prep_ws prep_build <<< "$prep_out"

    local need_prepare=1
    if [[ "$prep_ready" == "1" ]]; then
        menu_clear
        menu_printf '=== Prepare Firmware / Flash OS ===\n' '=== 准备固件 / 刷入系统 ===\n'
        menu_printf 'Target device: %s | Target version: iOS %s' '目标机型: %s | 目标版本: iOS %s' "$(menu_board_label "$MENU_BOARD")" "$ver"
        if [[ -n "$prep_build" ]]; then
            printf ' (%s)' "$prep_build"
        fi
        menu_printf '\nWorkspace: %s (prepared firmware found)\n' '\n工作区: %s (已有处理好的固件)\n' "$prep_ws"
        select_option "$(menu_tr "Select action" "请选择操作")" \
            "$(menu_tr "Use existing prepared firmware" "直接使用已有固件")" \
            "$(menu_tr "Rebuild firmware" "重新准备固件")" \
            "$(menu_tr "Back" "返回")" || return 0
        case "$CHOICE" in
            0) need_prepare=0 ;;
            1) need_prepare=1 ;;
            *) return 0 ;;
        esac
    fi

    if (( need_prepare )); then
        menu_ensure_ipsws "$ver" || return 0
        local prep_cmd=("$PROJECT_SH" --ios "$ver" flash prepare --board "$MENU_BOARD" -j "$MENU_JOBS")
        if [[ "$prep_ready" == "1" ]]; then
            prep_cmd+=(--rebuild)
        fi
        menu_run_cmd "$ver" 0 "${prep_cmd[@]}" || return 0
    fi

    MENU_IOS="$ver"

    while :; do
        menu_clear
        menu_printf '=== Firmware Ready ===\n' '=== 固件已就绪 ===\n'
        menu_printf 'Target device: %s | Target version: iOS %s\n' '目标机型: %s | 目标版本: iOS %s\n' "$(menu_board_label "$MENU_BOARD")" "$ver"
        select_option "$(menu_tr "Flash device now?" "是否立即刷入设备")" \
            "$(menu_tr "Flash device now" "立即刷入设备")" \
            "$(menu_tr "Return to main menu" "返回主菜单")" || return 0
        if (( CHOICE != 0 )); then
            return 0
        fi
        if ! menu_ensure_sshrd "$ver"; then
            continue
        fi
        if menu_flash_on_sshrd "$ver"; then
            return 0
        fi
    done
}

menu_boot() {
    menu_refresh || :
    while :; do
        if (( MENU_DEV_COUNT == 0 )); then
            menu_clear
            menu_printf '=== Boot OS ===\n' '=== 引导系统 ===\n'
            menu_printf 'Current device: Not connected\n\n' '当前设备: 未连接\n\n'
            menu_printf 'No connected device detected.\n' '未检测到已连接的设备。\n'
            menu_printf \
                'Connect a flashed A7 device (DFU mode recommended) and try again.\n' \
                '请连接已烧录系统的 A7 设备（建议直接进入 DFU 模式）后重试。\n'
            select_option "$(menu_tr "Select action" "请选择操作")" \
                "$(menu_tr "Detect device again" "重新检测设备")" \
                "$(menu_tr "Back" "返回")" || return 0
            if (( CHOICE == 0 )); then
                menu_refresh || :
                continue
            fi
            return 0
        fi

        local mode board ecid mux_ok dev_line
        mode=$(menu_current_mode)
        board=$(menu_current_board)
        ecid=$(menu_current_ecid)
        mux_ok=$(menu_current_mux)
        dev_line=$(menu_format_device "$MENU_DEV_IDX" 0)

        if menu_dev_unsupported "$MENU_DEV_IDX"; then
            local opts=("$(menu_tr "Detect device again" "重新检测设备")")
            local idx_switch=-1
            if (( MENU_DEV_COUNT > 1 )); then
                idx_switch=${#opts[@]}
                opts+=("$(menu_tr "Switch device" "切换设备")")
            fi
            opts+=("$(menu_tr "Back" "返回")")
            menu_clear
            menu_printf '=== Boot OS ===\n' '=== 引导系统 ===\n'
            menu_printf 'Current device: %s\n\n' '当前设备: %s\n\n' "$dev_line"
            menu_printf \
                'Current device is not supported. Only supported A7 (s5l8960x) devices can be booted.\n' \
                '当前设备不受支持，仅支持已适配的 A7 (s5l8960x) 设备。\n'
            select_option "$(menu_tr "Select action" "请选择操作")" "${opts[@]}" || return 0
            if (( CHOICE == 0 )); then
                menu_refresh || :
                continue
            elif (( idx_switch >= 0 && CHOICE == idx_switch )); then
                menu_devices
                continue
            fi
            return 0
        fi

        if [[ -z "$board" || -z "$ecid" ]]; then
            local opts=("$(menu_tr "Detect device again" "重新检测设备")")
            local idx_mux=-1 idx_switch=-1
            if [[ "$mux_ok" == "0" ]]; then
                idx_mux=${#opts[@]}
                opts+=("$(menu_tr "Restart usbmuxd" "重启 usbmuxd")")
            fi
            if (( MENU_DEV_COUNT > 1 )); then
                idx_switch=${#opts[@]}
                opts+=("$(menu_tr "Switch device" "切换设备")")
            fi
            opts+=("$(menu_tr "Back" "返回")")
            menu_clear
            menu_printf '=== Boot OS ===\n' '=== 引导系统 ===\n'
            menu_printf 'Current device: %s\n\n' '当前设备: %s\n\n' "$dev_line"
            if [[ "$mode" == "debug_usb" ]]; then
                menu_printf \
                    'Current device is in DebugUSB (already booted); board and ECID cannot be read.\n' \
                    '当前设备处于 DebugUSB（已启动状态），无法读取机型与 ECID。\n'
                menu_printf \
                    'Put the device into DFU mode to boot again.\n' \
                    '如需重新引导，请先将设备进入 DFU 模式。\n'
            elif [[ "$mode" == "sshrd" && "$mux_ok" == "0" ]]; then
                menu_printf \
                    'Device is in SSHRD, but host usbmuxd is disconnected; board and ECID cannot be read.\n' \
                    '设备处于 SSHRD，但主机 usbmuxd 未连接，无法识别机型与 ECID。\n'
                menu_printf \
                    'Restart usbmuxd, reconnect USB, or put the device into DFU mode.\n' \
                    '请重启 usbmuxd、重插 USB，或将设备进入 DFU 模式。\n'
            elif [[ "$mode" == "ios" ]]; then
                menu_printf \
                    'Unable to read device board or ECID.\n' \
                    '当前无法读取设备机型或 ECID。\n'
                menu_printf \
                    'Unlock the device and trust this computer, or put the device into DFU mode.\n' \
                    '请在设备上解锁并信任此电脑，或直接将设备进入 DFU 模式。\n'
            else
                menu_printf \
                    'Unable to identify device board and ECID. Put the device into DFU mode and try again.\n' \
                    '当前无法识别设备机型与 ECID，请将设备进入 DFU 模式后重试。\n'
            fi
            select_option "$(menu_tr "Select action" "请选择操作")" "${opts[@]}" || return 0
            if (( CHOICE == 0 )); then
                menu_refresh || :
                continue
            elif (( idx_mux >= 0 && CHOICE == idx_mux )); then
                menu_restart_usbmuxd || :
                continue
            elif (( idx_switch >= 0 && CHOICE == idx_switch )); then
                menu_devices
                continue
            fi
            return 0
        fi

        MENU_BOARD="$board"
        local inst_raw="" line tag
        local iver ibuild imode iecid iws irecord ilabel isys idata iready inative idebug imissing
        inst_raw=$("$PROJECT_SH" flash _installed-systems --board "$board" --ecid "$ecid" 2>/dev/null) || :

        local r_vers=() r_builds=() r_modes=() r_ws=() r_labels=() r_sys=() r_data=() r_native=() r_debug=()
        local m_descs=() prep_vers=()
        while IFS= read -r line; do
            if [[ -z "$line" ]]; then
                continue
            fi
            IFS='|' read -r tag iver ibuild imode iecid iws irecord ilabel isys idata iready inative idebug imissing <<< "$line"
            case "$tag" in
                INST)
                    local entry_label="iOS ${iver}"
                    if [[ -n "$ibuild" ]]; then
                        entry_label+=" (${ibuild})"
                    fi
                    entry_label+=" | ${ilabel:-$(menu_mode_label "$imode")}"
                    if [[ -n "$isys" && -n "$idata" ]]; then
                        entry_label+=" (${isys} / ${idata})"
                    fi
                    if [[ "$iready" == "1" && -n "$inative" ]]; then
                        r_vers+=("$iver")
                        r_builds+=("$ibuild")
                        r_modes+=("$imode")
                        r_ws+=("$iws")
                        r_labels+=("${ilabel:-$(menu_mode_label "$imode")}")
                        r_sys+=("$isys")
                        r_data+=("$idata")
                        r_native+=("$inative")
                        r_debug+=("$idebug")
                    else
                        m_descs+=("${entry_label} — ${imissing:-$(menu_tr "Missing local boot files" "本地引导文件缺失")}")
                    fi
                    ;;
                PREP)
                    local pv="iOS ${iver}"
                    if [[ -n "$ibuild" ]]; then
                        pv+=" (${ibuild})"
                    fi
                    prep_vers+=("$pv")
                    ;;
            esac
        done <<< "$inst_raw"

        if (( ${#r_vers[@]} == 0 )); then
            local opts=("$(menu_tr "Detect device again" "重新检测设备")")
            local idx_switch=-1
            if (( MENU_DEV_COUNT > 1 )); then
                idx_switch=${#opts[@]}
                opts+=("$(menu_tr "Switch device" "切换设备")")
            fi
            opts+=("$(menu_tr "Back" "返回")")
            menu_clear
            menu_printf '=== Boot OS ===\n' '=== 引导系统 ===\n'
            menu_printf 'Current device: %s | ECID: %s\n\n' '当前设备: %s | ECID: %s\n\n' "$(menu_board_label "$board")" "$ecid"
            if (( ${#m_descs[@]} > 0 )); then
                menu_printf \
                    'Found flash records for this device, but local boot images or files are missing:\n' \
                    '检测到该设备有以下烧录记录，但本地引导镜像或文件缺失，无法引导:\n'
                local m
                for m in "${m_descs[@]}"; do
                    printf '  - %s\n' "$m"
                done
                menu_printf \
                    '\nChoose "Prepare Firmware / Flash OS" in the main menu to rebuild firmware for this version.\n' \
                    '\n请先在主菜单选择「准备固件 / 刷入系统」重新制作对应版本的固件。\n'
            else
                menu_printf \
                    'No flashed OS is recorded on this host for the current device.\n' \
                    '当前设备尚未在本机记录已烧录的系统，无法引导。\n'
                if (( ${#prep_vers[@]} > 0 )); then
                    local joined_prep="" p sep
                    sep=$(menu_tr ", " "、")
                    for p in "${prep_vers[@]}"; do
                        joined_prep="${joined_prep:+${joined_prep}${sep}}${p}"
                    done
                    menu_printf \
                        'Local images exist for %s (%s), but none have been flashed to this device.\n' \
                        '本地已有 %s 镜像 (%s)，但尚未烧录到此设备。\n' \
                        "$(menu_board_label "$board")" "$joined_prep"
                fi
                menu_printf \
                    'Choose "Prepare Firmware / Flash OS" in the main menu to prepare and flash an OS.\n' \
                    '请先在主菜单选择「准备固件 / 刷入系统」为该设备制作并烧录系统。\n'
            fi
            select_option "$(menu_tr "Select action" "请选择操作")" "${opts[@]}" || return 0
            if (( CHOICE == 0 )); then
                menu_refresh || :
                continue
            elif (( idx_switch >= 0 && CHOICE == idx_switch )); then
                menu_devices
                continue
            fi
            return 0
        fi

        local opts=() i lbl
        for ((i = 0; i < ${#r_vers[@]}; i++)); do
            lbl="iOS ${r_vers[$i]}"
            if [[ -n "${r_builds[$i]}" ]]; then
                lbl+=" (${r_builds[$i]})"
            fi
            lbl+=" | ${r_labels[$i]}"
            if [[ -n "${r_sys[$i]}" && -n "${r_data[$i]}" ]]; then
                lbl+=" (${r_sys[$i]} / ${r_data[$i]})"
            fi
            opts+=("$lbl")
        done
        local idx_refresh=${#opts[@]}
        opts+=("$(menu_tr "Detect device again" "重新检测设备")")
        local idx_switch=-1
        if (( MENU_DEV_COUNT > 1 )); then
            idx_switch=${#opts[@]}
            opts+=("$(menu_tr "Switch device" "切换设备")")
        fi
        local idx_back=${#opts[@]}
        opts+=("$(menu_tr "Back" "返回")")

        menu_clear
        menu_printf '=== Boot OS ===\n' '=== 引导系统 ===\n'
        menu_printf 'Current device: %s | ECID: %s\n' '当前设备: %s | ECID: %s\n' "$(menu_board_label "$board")" "$ecid"
        if (( ${#m_descs[@]} > 0 )); then
            menu_printf \
                'Note: The following flash records cannot be booted due to missing local files:\n' \
                '注意: 以下历史烧录记录因本地文件缺失暂不可引导:\n'
            local m
            for m in "${m_descs[@]}"; do
                printf '  - %s\n' "$m"
            done
        fi
        select_option "$(menu_tr "Select a flashed OS to boot" "请选择要引导的已烧录系统")" "${opts[@]}" || return 0
        if (( CHOICE == idx_back )); then
            return 0
        elif (( CHOICE == idx_refresh )); then
            menu_refresh || :
            continue
        elif (( idx_switch >= 0 && CHOICE == idx_switch )); then
            menu_devices
            continue
        fi

        local sel=$CHOICE
        local target_ver="${r_vers[$sel]}"
        local target_mode="${r_modes[$sel]}"
        local target_ws="${r_ws[$sel]}"
        local target_label="${r_labels[$sel]}"
        local target_native="${r_native[$sel]}"
        local target_debug="${r_debug[$sel]}"
        local usb_mode="native"
        local target_manifest="$target_native"

        if [[ -n "$target_debug" ]]; then
            menu_clear
            menu_printf '=== Boot OS ===\n' '=== 引导系统 ===\n'
            menu_printf 'Current device: %s | ECID: %s\n' '当前设备: %s | ECID: %s\n' "$(menu_board_label "$board")" "$ecid"
            menu_printf 'Target OS: iOS %s | %s (%s / %s)\n' '目标系统: iOS %s | %s (%s / %s)\n' "$target_ver" "$target_label" "${r_sys[$sel]}" "${r_data[$sel]}"
            select_option "$(menu_tr "Select boot mode" "请选择引导方式")" \
                "$(menu_tr "Normal boot (Native USB)" "正常引导 (原生 USB)")" \
                "$(menu_tr "Debug boot (DebugUSB)" "调试引导 (DebugUSB)")" \
                "$(menu_tr "Back" "返回")" || continue
            case "$CHOICE" in
                0) usb_mode="native"; target_manifest="$target_native" ;;
                1) usb_mode="debug"; target_manifest="$target_debug" ;;
                *) continue ;;
            esac
        fi

        menu_wait_for_mode 0 "$ecid" || continue
        menu_target_flags 0
        local boot_args=(--manifest "$target_manifest" --mode "$target_mode" --usb-mode "$usb_mode")
        if [[ -n "$target_ws" ]]; then
            boot_args=(--workspace "$target_ws" "${boot_args[@]}")
        fi
        menu_run_cmd "" 1 "$PROJECT_SH" --ios "$target_ver" flash boot "${MENU_FLAGS[@]}" "${boot_args[@]}" || :
        return 0
    done
}

menu_volumes_delete() {
    local plan_raw="$1"
    local grp_labels=() grp_slices=() grp_descs=()
    local line tag f1 f2 f3 f4 f5 f6
    while IFS= read -r line; do
        if [[ -z "$line" ]]; then
            continue
        fi
        IFS='|' read -r tag f1 f2 f3 f4 f5 f6 <<< "$line"
        if [[ "$tag" == "GRP" ]]; then
            grp_labels+=("$f2")
            grp_slices+=("$f5")
            grp_descs+=("$f6")
        fi
    done <<< "$plan_raw"

    menu_clear
    menu_printf '=== Delete OS Volumes ===\n' '=== 删除系统分区 ===\n'
    menu_printf \
        'System A (s1/s2) cannot be deleted. Both System and Data volumes of the selected OS will be deleted.\n' \
        '系统A (s1/s2) 不可删除，所选系统的 System 与 Data 分区将一并删除。\n'
    if (( ${#grp_slices[@]} == 0 )); then
        menu_printf 'No removable OS volumes found.\n' '当前没有可删除的系统分区。\n'
        select_option "$(menu_tr "Select action" "请选择操作")" "$(menu_tr "Back" "返回")" || return 0
        return 0
    fi

    local opts=() i
    for ((i = 0; i < ${#grp_slices[@]}; i++)); do
        opts+=("${grp_labels[$i]}: ${grp_descs[$i]}")
    done
    local idx_back=${#opts[@]}
    opts+=("$(menu_tr "Back" "返回")")

    select_option "$(menu_tr "Select OS to delete" "请选择要删除的系统")" "${opts[@]}" || return 0
    if (( CHOICE == idx_back )); then
        return 0
    fi
    local slices="${grp_slices[$CHOICE]}"
    local sys_tag="${grp_labels[$CHOICE]}"
    local desc="${grp_descs[$CHOICE]}"

    menu_clear
    menu_printf '=== Confirm Delete %s ===\n' '=== 确认删除 %s ===\n' "$sys_tag"
    menu_printf \
        'The following volumes of %s will be deleted (data cannot be recovered):\n' \
        '将一并删除 %s 的以下分区（数据不可恢复）:\n' \
        "$sys_tag"
    printf '  %s\n' "$desc"
    menu_printf 'System A (s1/s2) will not be affected.\n' '系统A (s1/s2) 不会受影响。\n'
    select_option --default 1 \
        "$(menu_tr "Confirm deleting ${sys_tag}?" "是否确认删除 ${sys_tag}？")" \
        "$(menu_tr "Confirm delete ${sys_tag}" "确认删除 ${sys_tag}")" \
        "$(menu_tr "Cancel" "取消")" || return 0
    if (( CHOICE == 0 )); then
        menu_target_flags 1
        menu_run_cmd "" 1 "$PROJECT_SH" --ios "$MENU_IOS" flash volumes delete "${MENU_FLAGS[@]}" --slices "$slices" || :
    fi
}

menu_volumes() {
    local init_mode init_mux init_dev_id
    init_mode=$(menu_current_mode)
    init_mux=$(menu_current_mux)
    init_dev_id=$(menu_current_dev_id)
    if [[ "$init_mode" != "sshrd" || "$init_mux" != "1" || -z "$init_dev_id" ]]; then
        menu_refresh || :
    fi
    while :; do
        local mode mux_ok
        mode=$(menu_current_mode)
        mux_ok=$(menu_current_mux)

        if [[ "$mode" == "sshrd" && "$mux_ok" == "0" ]]; then
            menu_clear
            menu_printf '=== Manage Volumes ===\n' '=== 分区管理 ===\n'
            menu_printf 'Current device: %s\n' '当前设备: %s\n' "$(menu_format_device "$MENU_DEV_IDX" 0)"
            menu_printf 'Device is in SSHRD, but host usbmuxd is not connected.\n' '设备已在 SSHRD 环境，但主机 usbmuxd 未连接。\n'
            select_option "$(menu_tr "Select action" "请选择操作")" \
                "$(menu_tr "Restart usbmuxd" "重启 usbmuxd")" \
                "$(menu_tr "Refresh device status" "刷新设备状态")" \
                "$(menu_tr "Re-enter SSHRD" "重新进入 SSHRD")" \
                "$(menu_tr "Back" "返回")" || return 0
            case "$CHOICE" in
                0) menu_restart_usbmuxd || : ;;
                1) menu_refresh || : ;;
                2)
                    menu_wait_for_mode 0 || continue
                    menu_target_flags 1
                    menu_run_cmd "" 1 "$PROJECT_SH" --ios "$MENU_IOS" flash sshrd "${MENU_FLAGS[@]}" || :
                    ;;
                *) return 0 ;;
            esac
            continue
        fi

        if [[ "$mode" != "sshrd" ]]; then
            menu_clear
            menu_printf '=== Manage Volumes ===\n' '=== 分区管理 ===\n'
            if (( MENU_DEV_COUNT > 0 )); then
                menu_printf 'Current device: %s\n' '当前设备: %s\n' "$(menu_format_device "$MENU_DEV_IDX" 0)"
            else
                menu_printf 'Current device: Not connected\n' '当前设备: 未连接\n'
            fi
            menu_printf 'Volume management requires the device to be in SSHRD.\n' '分区管理需要设备处于 SSHRD 环境。\n'
            select_option "$(menu_tr "Select action" "请选择操作")" \
                "$(menu_tr "Enter SSHRD" "进入 SSHRD")" \
                "$(menu_tr "Refresh device status" "刷新设备状态")" \
                "$(menu_tr "Back" "返回")" || return 0
            case "$CHOICE" in
                0)
                    menu_wait_for_mode 0 || continue
                    menu_target_flags 1
                    menu_run_cmd "" 1 "$PROJECT_SH" --ios "$MENU_IOS" flash sshrd "${MENU_FLAGS[@]}" || :
                    ;;
                1)
                    menu_refresh || :
                    ;;
                *) return 0 ;;
            esac
            continue
        fi

        menu_target_flags 1
        local plan_raw="" plan_rc=0
        plan_raw=$("$PROJECT_SH" --ios "$MENU_IOS" flash _volume-plan "${MENU_FLAGS[@]}" 2>/dev/null) || plan_rc=$?

        if (( plan_rc != 0 )); then
            menu_refresh || :
            mode=$(menu_current_mode)
            mux_ok=$(menu_current_mux)
            if [[ "$mode" == "sshrd" && "$mux_ok" == "0" ]]; then
                continue
            fi
            menu_clear
            menu_printf '=== Manage Volumes ===\n' '=== 分区管理 ===\n'
            menu_printf 'Current device: %s\n' '当前设备: %s\n' "$(menu_format_device "$MENU_DEV_IDX" 0)"
            local err_msg="" err_line=""
            while IFS= read -r err_line; do
                if [[ "$err_line" == ERR\|* ]]; then
                    err_msg="${err_line#ERR|}"
                fi
            done <<< "$plan_raw"
            menu_printf 'Failed to read volumes: %s\n' '分区读取失败: %s\n' "${err_msg:-$(menu_tr "Unable to read device volume layout" "无法读取设备分区信息")}"
            select_option "$(menu_tr "Select action" "请选择操作")" \
                "$(menu_tr "Restart usbmuxd" "重启 usbmuxd")" \
                "$(menu_tr "Refresh volumes" "刷新分区信息")" \
                "$(menu_tr "Back" "返回")" || return 0
            case "$CHOICE" in
                0) menu_restart_usbmuxd || :; continue ;;
                1) menu_refresh || :; continue ;;
                *) return 0 ;;
            esac
        fi

        menu_clear
        menu_printf '=== Manage Volumes ===\n' '=== 分区管理 ===\n'
        menu_printf 'Current device: %s\n' '当前设备: %s\n' "$(menu_format_device "$MENU_DEV_IDX" 0)"

        local cont_used="" cont_total="" cont_free=""
        local line tag f1 f2 f3 f4 f5 f6
        while IFS= read -r line; do
            if [[ -z "$line" ]]; then
                continue
            fi
            IFS='|' read -r tag f1 f2 f3 f4 f5 f6 <<< "$line"
            case "$tag" in
                CONT)
                    cont_used="$f3"
                    cont_total="$f4"
                    cont_free="$f5"
                    menu_printf 'Storage: %s used / %s total (%s free)\n' '存储空间: 已用 %s / 共 %s (剩余 %s)\n' "$cont_used" "$cont_total" "$cont_free"
                    ;;
                ALLVOL)
                    printf '  %-15s %-12s %-9s | %s | %s\n' "$f2" "$f3" "$f6" "$f5" "$f4"
                    ;;
            esac
        done <<< "$plan_raw"

        select_option "$(menu_tr "Select action" "请选择操作")" \
            "$(menu_tr "Delete OS volumes" "删除系统分区")" \
            "$(menu_tr "Unmount all volumes" "卸载全部分区")" \
            "$(menu_tr "Refresh volumes" "刷新分区信息")" \
            "$(menu_tr "Back" "返回")" || return 0
        case "$CHOICE" in
            0)
                menu_volumes_delete "$plan_raw"
                ;;
            1)
                menu_target_flags 1
                menu_run_cmd "" 1 "$PROJECT_SH" --ios "$MENU_IOS" flash volumes unmount "${MENU_FLAGS[@]}" || :
                ;;
            2)
                menu_refresh || :
                ;;
            *) return 0 ;;
        esac
    done
}

menu_devices() {
    while :; do
        local opts=() i
        for ((i = 0; i < MENU_DEV_COUNT; i++)); do
            opts+=("$(menu_format_device "$i" 1)")
        done
        local idx_refresh=$MENU_DEV_COUNT
        local idx_back=$((MENU_DEV_COUNT + 1))
        opts+=("$(menu_tr "Refresh device list" "刷新设备列表")" "$(menu_tr "Back" "返回")")

        local def=0
        if (( MENU_DEV_COUNT > 0 )); then
            def=$MENU_DEV_IDX
        fi
        menu_clear
        menu_printf '=== Switch Device ===\n' '=== 切换设备 ===\n'
        select_option --default "$def" "$(menu_tr "Select device" "请选择设备")" "${opts[@]}" || return 0
        if (( CHOICE == idx_back )); then
            return 0
        elif (( CHOICE == idx_refresh )); then
            menu_refresh || :
        elif (( CHOICE < MENU_DEV_COUNT )); then
            MENU_DEV_IDX=$CHOICE
            if [[ -n "${MENU_DEV_BOARD[$MENU_DEV_IDX]}" ]]; then
                MENU_BOARD="${MENU_DEV_BOARD[$MENU_DEV_IDX]}"
            fi
            return 0
        fi
    done
}

menu_language() {
    local cur_label def=0
    if [[ "$MENU_LANG" == "zh" ]]; then
        cur_label="中文"
        def=1
    else
        cur_label="English"
        def=0
    fi
    menu_clear
    menu_printf '=== Switch Language ===\n' '=== 切换语言 ===\n'
    menu_printf 'Current language: %s\n' '当前语言: %s\n' "$cur_label"
    select_option --default "$def" \
        "$(menu_tr "Select language" "请选择语言")" \
        "English" \
        "$(menu_tr "Chinese" "中文")" \
        "$(menu_tr "Back" "返回")" || return 0
    local new_lang=""
    case "$CHOICE" in
        0) new_lang="en" ;;
        1) new_lang="zh" ;;
        *) return 0 ;;
    esac
    if [[ "$new_lang" != "$MENU_LANG" ]]; then
        MENU_LANG="$new_lang"
        export A7_LANG="$MENU_LANG"
        menu_refresh || :
    fi
}

menu_main() {
    MENU_IOS="${1:-}"
    MENU_LANG=$(menu_detect_lang)
    export A7_LANG="$MENU_LANG"
    local cpus
    cpus=$(nproc 2>/dev/null || echo 4)
    if (( cpus > 8 )); then
        cpus=8
    fi
    if (( cpus < 1 )); then
        cpus=1
    fi
    MENU_JOBS="$cpus"

    menu_ensure_env "$MENU_IOS" || return $?
    menu_refresh || return $?

    trap menu_leave_alt EXIT
    trap 'menu_leave_alt; exit 130' INT
    trap 'menu_leave_alt; exit 143' TERM
    trap 'menu_leave_alt; exit 129' HUP
    menu_enter_alt

    while :; do
        local dev_line
        if (( MENU_DEV_COUNT == 0 )); then
            dev_line=$(menu_tr "Not connected" "未连接")
        else
            dev_line=$(menu_format_device "$MENU_DEV_IDX" 0)
            if (( MENU_DEV_COUNT > 1 )); then
                dev_line+=" $(menu_tr "(${MENU_DEV_COUNT} total)" "(共 ${MENU_DEV_COUNT} 台)")"
            fi
        fi

        menu_clear
        printf '=== a7-updraft ===\n'
        menu_printf 'Current device: %s\n' '当前设备: %s\n' "$dev_line"

        select_option "$(menu_tr "Select action" "请选择操作")" \
            "$(menu_tr "Prepare Firmware / Flash OS" "准备固件 / 刷入系统")" \
            "$(menu_tr "Boot OS" "引导系统")" \
            "$(menu_tr "Manage Volumes" "分区管理")" \
            "$(menu_tr "Switch Device" "切换设备")" \
            "$(menu_tr "Switch Language" "切换语言")" \
            "$(menu_tr "Exit" "退出")" || break

        case "$CHOICE" in
            0) menu_prepare_and_flash ;;
            1) menu_boot ;;
            2) menu_volumes ;;
            3) menu_devices ;;
            4) menu_language ;;
            5) break ;;
        esac
    done

    menu_leave_alt
    trap - EXIT INT TERM HUP
    return 0
}

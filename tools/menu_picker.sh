#!/usr/bin/env bash
# Inline arrow-key menu selector (styled after iphone5c-ios6-tool/lib/menu.sh).
set -euo pipefail

DEFAULT=0
if [[ "${1:-}" == "--default" ]]; then
    DEFAULT=$2
    shift 2
fi
if (( $# < 2 )); then
    printf 'Usage: menu_picker.sh [--default N] TITLE OPTIONS...\n' >&2
    exit 2
fi

TITLE=$1
shift
OPTIONS=("$@")
COUNT=${#OPTIONS[@]}
if [[ ! "$DEFAULT" =~ ^[0-9]+$ ]] || (( DEFAULT >= COUNT )); then
    exit 2
fi

picker_match_lang() {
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

picker_is_zh() {
    local m="" v=""
    for v in "${A7_LANG:-}" "${LC_ALL:-}" "${LC_MESSAGES:-}"; do
        if [[ -n "$v" ]]; then
            m=$(picker_match_lang "$v") || m=""
            if [[ -n "$m" ]]; then
                [[ "$m" == "zh" ]]
                return $?
            fi
        fi
    done
    local lang_trim="${LANG:-}"
    lang_trim="${lang_trim#"${lang_trim%%[![:space:]]*}"}"
    lang_trim="${lang_trim%"${lang_trim##*[![:space:]]}"}"
    case "$lang_trim" in
        [Cc]|[Cc][@.]*|[Pp][Oo][Ss][Ii][Xx]|[Pp][Oo][Ss][Ii][Xx][@.]*)
            return 1
            ;;
    esac
    if [[ -n "${LANGUAGE:-}" ]]; then
        local rest="${LANGUAGE}:" part="" saw=0
        while [[ "$rest" == *:* ]]; do
            part="${rest%%:*}"
            rest="${rest#*:}"
            m=$(picker_match_lang "$part") || continue
            saw=1
            if [[ "$m" == "zh" ]]; then
                return 0
            elif [[ "$m" == "en" ]]; then
                return 1
            fi
        done
        if (( saw )); then
            return 1
        fi
    fi
    if [[ -n "$lang_trim" ]]; then
        m=$(picker_match_lang "$lang_trim") || m=""
        [[ "$m" == "zh" ]]
        return $?
    fi
    if [[ "$(uname -s 2>/dev/null || :)" == "Darwin" ]] && command -v defaults >/dev/null 2>&1; then
        local mac_lang=""
        mac_lang=$(defaults read -g AppleLanguages 2>/dev/null | sed -n 's/^[[:space:]]*"\{0,1\}\([A-Za-z][A-Za-z0-9_-]*\)"\{0,1\}[,]*$/\1/p' | head -n 1) || mac_lang=""
        if [[ -n "$mac_lang" ]]; then
            m=$(picker_match_lang "$mac_lang") || m=""
            [[ "$m" == "zh" ]]
            return $?
        fi
    fi
    return 1
}

printf '\n%s\n' "$TITLE" >&2
if [[ "${TERM:-dumb}" == "dumb" || "${TOOL_MENU:-}" == "numbered" || ! -t 0 ]]; then
    for ((i = 0; i < COUNT; i++)); do
        printf '  %d. %s\n' "$((i + 1))" "${OPTIONS[i]}" >&2
    done
    prompt_fmt='Enter number [%d]: '
    if picker_is_zh; then
        prompt_fmt='请输入编号 [%d]: '
    fi
    while :; do
        # shellcheck disable=SC2059
        printf "$prompt_fmt" "$((DEFAULT + 1))" >&2
        IFS= read -r value || exit 130
        value=${value:-$((DEFAULT + 1))}
        if [[ "$value" =~ ^[0-9]+$ ]] && (( value >= 1 && value <= COUNT )); then
            printf '%d\n' "$((value - 1))"
            exit 0
        fi
    done
fi

SAVED=$(stty -g)
SELECTED=$DEFAULT
restore_terminal() {
    stty "$SAVED" 2>/dev/null || :
    printf '\033[0m\033[?25h' >&2
}
trap restore_terminal EXIT
trap 'exit 130' INT TERM

stty -echo -icanon min 1 time 0
printf '\033[?25l' >&2

while :; do
    for ((i = 0; i < COUNT; i++)); do
        if (( i == SELECTED )); then
            printf '\033[2K → \033[7m %d. %s \033[0m\n' "$((i + 1))" "${OPTIONS[i]}" >&2
        else
            printf '\033[2K    %d. %s\n' "$((i + 1))" "${OPTIONS[i]}" >&2
        fi
    done

    IFS= read -r -s -n 1 key || exit 130
    case "$key" in
        '')
            printf '%d\n' "$SELECTED"
            exit 0
            ;;
        $'\033')
            seq1=""
            seq2=""
            if IFS= read -r -s -n 1 -t 0.05 seq1; then
                if [[ "$seq1" == "[" || "$seq1" == "O" ]]; then
                    IFS= read -r -s -n 1 -t 0.05 seq2 || :
                    case "$seq2" in
                        A) SELECTED=$(((SELECTED + COUNT - 1) % COUNT)) ;;
                        B) SELECTED=$(((SELECTED + 1) % COUNT)) ;;
                    esac
                fi
            else
                exit 130
            fi
            ;;
        k) SELECTED=$(((SELECTED + COUNT - 1) % COUNT)) ;;
        j) SELECTED=$(((SELECTED + 1) % COUNT)) ;;
        [1-9])
            if (( key <= COUNT )); then
                printf '%d\n' "$((key - 1))"
                exit 0
            fi
            ;;
    esac
    printf '\033[%dA' "$COUNT" >&2
done

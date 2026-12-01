#!/usr/bin/env bash
#
# .claude/hooks/data_guard.sh
#
# Claude Code PreToolUse hook (registered in .claude/settings.json). It stops
# the most likely accidents with research data before the tool call runs.
#
# WHAT IT BLOCKS
#
#   At every AI data access level:
#     Edit, Write, NotebookEdit   under data/ (README.md files excepted) and
#                                 under the folder RESEARCH_DATA_ROOT points to
#
#   Unless PROJECT.md contains the exact line "AI data access level: FULL":
#     Read, Grep, Glob            under output/rowlevel/ and under
#                                 RESEARCH_DATA_ROOT
#     Bash                        any command that names output/rowlevel
#
#   At FULL, Read, Grep and Glob are allowed under output/rowlevel/ and under
#   RESEARCH_DATA_ROOT/<project id>/ only. Other projects' folders under the
#   same data root stay blocked, because their level may differ.
#
# WHAT IT IS NOT
#
#   It is not a security boundary. It reduces accidents. It does not stop a
#   script that reads data through data_path(), a Bash command that reaches
#   data under another name, an agent that edits PROJECT.md, or any tool other
#   than Claude Code. The rules in AGENTS.md apply whether or not this hook
#   catches a violation. See data/README.md.
#
# WHEN IT CANNOT READ ITS INPUT
#
#   If the hook input has no tool name, or no path for a tool that needs one,
#   the call is BLOCKED and the message says so. A guard that has stopped
#   understanding its input should be noticed, not silently inactive. If this
#   happens on every call, the input format of Claude Code has changed: fix
#   this script or remove its entry from .claude/settings.json.
#
# WHERE IT FINDS THINGS
#
#   Project folder       two levels above this file
#   Access level, ID     PROJECT.md ("AI data access level:", "Project ID:")
#   RESEARCH_DATA_ROOT   where R finds it: a .Renviron file first, because R
#                        lets that file replace the environment
#                        (R_ENVIRON_USER, then .Renviron in the project
#                        folder, ~/.Renviron, ~/Documents/.Renviron,
#                        ~/OneDrive/Documents/.Renviron); otherwise the
#                        environment. If it is not found, only the folders
#                        inside the project are guarded.
#
#   Check what it found on this computer:
#       bash .claude/hooks/data_guard.sh --check
#
# Exit codes: 0 = allow, 2 = block (reason on stderr, shown to the agent).
#
# Portability: bash 3.2 or later; the only other programs used are cat and
# pwd. On Windows it runs in Git Bash, which comes with Git for Windows. The
# locale is fixed to C so that letter case is folded the same way on every
# computer (in a Turkish locale some systems fold I to dotless i). Folder
# names are compared
# as the file system spells them, so a path typed with composed or decomposed
# letters (ş as one character or as s plus cedilla) is recognised either way.

export LC_ALL=C
shopt -s nocasematch

block() {
  printf 'Blocked by .claude/hooks/data_guard.sh: %s\n' "$1" >&2
  exit 2
}

trim() { # trim VALUE -> REPLY without surrounding whitespace
  REPLY=$1
  REPLY="${REPLY#"${REPLY%%[![:space:]]*}"}"
  REPLY="${REPLY%"${REPLY##*[![:space:]]}"}"
}

# ---- paths -----------------------------------------------------------------

cwd=$PWD

collapse() { # collapse /a/./b/../c -> REPLY=/a/c
  local IFS=/ part n
  local -a out=()
  set -f
  for part in $1; do
    case "$part" in
      ''|.) ;;
      ..) n=${#out[@]}; [ "$n" -gt 0 ] && unset "out[$((n - 1))]" ;;
      *)  out[${#out[@]}]=$part ;;
    esac
  done
  set +f
  REPLY="/${out[*]}"
}

# physical DIR -> REPLY: an existing folder as the file system spells it,
# symbolic links resolved. The external pwd is used on purpose: the built-in
# one repeats the spelling it was given.
physical() {
  REPLY=$(cd "$1" 2>/dev/null && { /bin/pwd -P 2>/dev/null || pwd -P; }) \
    || REPLY=$1
}

# canon PATH -> REPLY: absolute, symbolic links resolved for the part that
# exists, forward slashes, no "." or "..", no trailing slash.
canon() {
  local p=$1 d tail="" phys
  p=${p//\\//}
  case "$p" in
    /*|[A-Za-z]:/*) ;;
    *) p="$cwd/$p" ;;
  esac
  d=${p%/}
  while [ -n "$d" ] && [ ! -d "$d" ]; do
    case "$d" in
      */*) tail="/${d##*/}$tail"; d=${d%/*} ;;
      *)   break ;;
    esac
  done
  [ -z "$d" ] && d=/
  case "$d" in [A-Za-z]:) d="$d/" ;; esac
  physical "$d"; phys=$REPLY
  collapse "$phys$tail"
  case "$REPLY" in
    /[A-Za-z]:|/[A-Za-z]:/*) REPLY="/${REPLY:1:1}${REPLY:3}" ;;
  esac
}

under() { # under PATH FOLDER: PATH is FOLDER or lies inside it
  case "$1/" in "$2"/*) return 0 ;; esac
  return 1
}

# ---- project settings ------------------------------------------------------

self=${BASH_SOURCE[0]//\\//}
case "$self" in */*) self_dir=${self%/*} ;; *) self_dir=. ;; esac
[ -d "$self_dir/../.." ] || block "cannot locate the project folder from $self."
physical "$self_dir/../.."
collapse "$REPLY"; proj=$REPLY

is_full=0
level_shown="(no 'AI data access level:' line found)"
project_id=""
if [ -f "$proj/PROJECT.md" ]; then
  n_level=0; n_full=0
  while IFS= read -r line || [ -n "$line" ]; do
    line=${line%$'\r'}
    line=${line//\*/}
    trim "$line"; line=$REPLY
    case "$line" in
      "AI data access level:"*)
        trim "${line#*:}"
        n_level=$((n_level + 1)); level_shown=$REPLY
        [ "$REPLY" = "FULL" ] && n_full=$((n_full + 1))
        ;;
      "Project ID:"*)
        trim "${line#*:}"
        [ -z "$project_id" ] && project_id=$REPLY
        ;;
    esac
  done < "$proj/PROJECT.md"
  [ "$n_level" -gt 0 ] && [ "$n_level" -eq "$n_full" ] && is_full=1
else
  level_shown="(PROJECT.md not found)"
fi

data_root=""
data_root_from=""
for f in "${R_ENVIRON_USER:-}" "$proj/.Renviron" "${HOME:-}/.Renviron" \
         "${HOME:-}/Documents/.Renviron" \
         "${HOME:-}/OneDrive/Documents/.Renviron"; do
  [ -n "$f" ] && [ -f "$f" ] || continue
  while IFS= read -r line || [ -n "$line" ]; do
    line=${line%$'\r'}
    trim "$line"; line=$REPLY
    case "$line" in
      RESEARCH_DATA_ROOT=*)
        trim "${line#*=}"
        REPLY=${REPLY#[\"\']}; REPLY=${REPLY%[\"\']}
        data_root=$REPLY; data_root_from=$f
        ;;
    esac
  done < "$f"
  [ -n "$data_root" ] && break
done
if [ -z "$data_root" ] && [ -n "${RESEARCH_DATA_ROOT:-}" ]; then
  data_root=$RESEARCH_DATA_ROOT
  data_root_from="the environment"
fi

root=""
root_note=""
root_done=0
resolve_root() { # sets root (empty when the data root is unknown or unusable)
  [ "$root_done" -eq 1 ] && return
  root_done=1
  [ -n "$data_root" ] || return
  canon "$data_root"; root=$REPLY
  if under "$proj" "$root"; then
    root_note="the project folder lies inside RESEARCH_DATA_ROOT, so the data root is not guarded"
    root=""
  elif [ ! -d "$data_root" ]; then
    root_note="this folder does not exist on this computer"
  fi
}

if [ "${1:-}" = "--check" ]; then
  resolve_root
  echo "data_guard.sh"
  echo "  Project folder:        $proj"
  echo "  Project ID:            ${project_id:-(no 'Project ID:' line found in PROJECT.md)}"
  echo "  AI data access level:  $level_shown"
  if [ "$is_full" -eq 1 ]; then
    echo "  Treated as:            FULL"
  else
    echo "  Treated as:            not FULL (Read of data and row-level output is blocked)"
  fi
  if [ -n "$data_root" ]; then
    echo "  RESEARCH_DATA_ROOT:    $data_root"
    echo "    found in:            $data_root_from"
    [ -n "$root_note" ] && echo "    WARNING:             $root_note"
  else
    echo "  RESEARCH_DATA_ROOT:    NOT FOUND (.Renviron files and environment checked)"
    echo "    WARNING:             only data/ and output/rowlevel/ inside the project are guarded"
  fi
  exit 0
fi

# ---- hook input ------------------------------------------------------------

input=$(cat)

field() { # field NAME -> REPLY: the raw JSON string value; fails if absent
  local re="\"$1\"[[:space:]]*:[[:space:]]*\"((\\\\.|[^\"\\\\])*)\""
  [[ $input =~ $re ]] || return 1
  REPLY=${BASH_REMATCH[1]}
}

unescape() { # unescape JSON-STRING-BODY -> REPLY
  local s=$1 out="" chunk cp lo oct ch
  case "$s" in *\\*) ;; *) REPLY=$s; return ;; esac
  while [ -n "$s" ]; do
    case "$s" in
      \\u[0-9a-f][0-9a-f][0-9a-f][0-9a-f]*)
        cp=$((16#${s:2:4})); s=${s:6}
        if [ "$cp" -ge 55296 ] && [ "$cp" -le 56319 ]; then
          case "$s" in
            \\u[0-9a-f][0-9a-f][0-9a-f][0-9a-f]*)
              lo=$((16#${s:2:4})); s=${s:6}
              cp=$(( 65536 + ((cp - 55296) << 10) + (lo - 56320) )) ;;
          esac
        fi
        if [ "$cp" -lt 128 ]; then
          set -- "$cp"
        elif [ "$cp" -lt 2048 ]; then
          set -- $((192 | (cp >> 6))) $((128 | (cp & 63)))
        elif [ "$cp" -lt 65536 ]; then
          set -- $((224 | (cp >> 12))) $((128 | ((cp >> 6) & 63))) \
                 $((128 | (cp & 63)))
        else
          set -- $((240 | (cp >> 18))) $((128 | ((cp >> 12) & 63))) \
                 $((128 | ((cp >> 6) & 63))) $((128 | (cp & 63)))
        fi
        for cp in "$@"; do
          printf -v oct '%03o' "$cp"
          printf -v ch "\\$oct"
          out+=$ch
        done
        ;;
      \\\\*) out+=\\;  s=${s:2} ;;
      \\\"*) out+=\";  s=${s:2} ;;
      \\/*)  out+=/;   s=${s:2} ;;
      \\?*)  out+=' '; s=${s:2} ;;
      *)
        chunk=${s%%\\*}
        [ -z "$chunk" ] && chunk=$s
        out+=$chunk; s=${s:${#chunk}}
        ;;
    esac
  done
  REPLY=$out
}

unreadable() {
  block "the hook input could not be read ($1), so the guard cannot tell whether this call touches data. The call is blocked. Tell the researcher; see the header of .claude/hooks/data_guard.sh."
}

field tool_name || unreadable "no tool name"
tool=$REPLY

if field cwd; then unescape "$REPLY"; [ -n "$REPLY" ] && cwd=${REPLY//\\//}; fi

NOT_FULL="PROJECT.md does not say 'AI data access level: FULL'"
HOW="Do not work around this; ask the researcher (AGENTS.md section 5)."

check_write() { # check_write PATH
  resolve_root
  canon "$1"; local p=$REPLY
  if under "$p" "$proj/data"; then
    case "$p" in
      */README.md) ;;
      *) block "$1 is under data/. Datasets stay outside the repository and are not written with Edit or Write. $HOW" ;;
    esac
  fi
  if [ -n "$root" ] && under "$p" "$root"; then
    block "$1 is under RESEARCH_DATA_ROOT. Raw data is immutable, and other data files are written by scripts, not with Edit or Write. $HOW"
  fi
}

check_read() { # check_read PATH
  resolve_root
  canon "$1"; local p=$REPLY
  if under "$p" "$proj/output/rowlevel"; then
    [ "$is_full" -eq 1 ] || block "$1 is under output/rowlevel/ (individual records) and $NOT_FULL. $HOW"
  fi
  if [ -n "$root" ] && under "$p" "$root"; then
    [ "$is_full" -eq 1 ] || block "$1 is under RESEARCH_DATA_ROOT and $NOT_FULL. $HOW"
    [ -n "$project_id" ] && under "$p" "$root/$project_id" \
      || block "$1 is under RESEARCH_DATA_ROOT but outside this project's folder ($project_id). Other projects' data is not readable from here. $HOW"
  fi
}

case "$tool" in
  Edit|Write|MultiEdit)
    field file_path || unreadable "$tool without file_path"
    unescape "$REPLY"; check_write "$REPLY"
    ;;
  NotebookEdit)
    field notebook_path || unreadable "NotebookEdit without notebook_path"
    unescape "$REPLY"; check_write "$REPLY"
    ;;
  Read)
    field file_path || unreadable "Read without file_path"
    unescape "$REPLY"; check_read "$REPLY"
    ;;
  Grep|Glob)
    base=$cwd
    if field path; then
      unescape "$REPLY"
      if [ -n "$REPLY" ]; then check_read "$REPLY"; canon "$REPLY"; base=$REPLY; fi
    fi
    if [ "$tool" = "Glob" ] && field pattern; then
      unescape "$REPLY"
      pat=${REPLY%%[*?\[{]*}
      if [ -n "$pat" ]; then cwd=$base; check_read "$pat"; fi
    fi
    ;;
  Bash)
    if [ "$is_full" -ne 1 ]; then
      case "$input" in
        *output/rowlevel*|*'output\\rowlevel'*|*'output\\\\rowlevel'*)
          block "the command names output/rowlevel (individual records) and $NOT_FULL. $HOW" ;;
      esac
    fi
    ;;
esac

exit 0

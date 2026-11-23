#!/bin/zsh
# Times workloads under several luau-lsp configurations, interleaving runs so drift hits every config equally.
#
# usage: bench.sh [-n runs] [-w "workload ..."] name=[binary][,luau-lsp args] ...
#   e.g. bench.sh off=,--flag:LuauUdtfUseSolverTypes=false on=
#        bench.sh base=,--flag:LuauUdtfUseSolverTypes=true variant=/path/to/luau-lsp,--flag:LuauUdtfUseSolverTypes=true
#
# The binary defaults to the luau-lsp submodule's build, and every Luau flag is enabled unless an argument says otherwise.
# workloads: hydrate styling, plus any micro/<name>.luau (default: all of them)
# prints user time min/median in seconds and median peak RSS in MB per workload and config
HERE=${0:A:h}
W=$HERE/work
DEFAULT_BIN=$HERE/luau-lsp/build/luau-lsp
ROBLOX_DEFS=$HERE/luau-lsp/scripts/globalTypes.d.luau
RUNS=5
WORKLOADS=""
while [[ $1 == -* ]]; do
    case $1 in
        -n) RUNS=$2; shift 2 ;;
        -w) WORKLOADS=$2; shift 2 ;;
        *) echo "unknown option $1"; exit 1 ;;
    esac
done
[[ -z $WORKLOADS ]] && WORKLOADS="hydrate styling ${(j: :)${(@f)$(ls $HERE/micro | sed 's/\.luau$//')}}"

typeset -a names bins argsets
for cfg in "$@"; do
    names+=(${cfg%%=*})
    rest=${cfg#*=}
    bin=${rest%%,*}
    bins+=(${${bin:-$DEFAULT_BIN}:A})
    if [[ $rest == *,* ]]; then argsets+=("${rest#*,}"); else argsets+=(""); fi
done

TIMING=$(mktemp)
trap "rm -f $TIMING" EXIT

median() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)]}' }
min() { sort -n | head -1 }

for wl in ${=WORKLOADS}; do
    case $wl in
        hydrate) dir=$W/fluid; target=bench/app; platform=(--platform=roblox --definitions=@roblox=$ROBLOX_DEFS) ;;
        styling) dir=$W/fluid; target=bench/sheets; platform=(--platform=roblox --definitions=@roblox=$ROBLOX_DEFS) ;;
        *) dir=$HERE/micro; target=$wl.luau; platform=(--platform=standard) ;;
    esac
    typeset -A times mems
    for c in {1..${#names}}; do times[$c]=""; mems[$c]=""; done
    for r in {1..$RUNS}; do
        for c in {1..${#names}}; do
            args=(${(s:,:)argsets[$c]})
            (cd $dir && /usr/bin/time -l -o $TIMING ${bins[$c]} analyze $platform $args $target >/dev/null 2>&1)
            out=$(<$TIMING)
            times[$c]+="$(echo $out | awk '/ user / {print $3}') "
            mems[$c]+="$(echo $out | awk '/maximum resident set size/ {printf "%.1f", $1 / 1048576}') "
        done
    done
    for c in {1..${#names}}; do
        t=(${=times[$c]}); m=(${=mems[$c]})
        printf "%-18s %-10s time min %6.2f med %6.2f   rss med %7.1f MB\n" $wl ${names[$c]} \
            $(print -l $t | min) $(print -l $t | median) $(print -l $m | median)
    done
done

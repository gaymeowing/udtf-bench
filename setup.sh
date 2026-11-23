#!/bin/zsh
# Builds luau-lsp from the submodule and creates the Fluid benchmark project under work/.
#
# usage: setup.sh
#
# The project is an export of the fluid submodule with 12 copies of each benchmark file from templates/, so a run checks enough
# type function calls to time. Exporting keeps the submodule clean.
set -e
HERE=${0:A:h}
W=$HERE/work
L=$HERE/luau-lsp/build/luau-lsp

git -C $HERE submodule update --init --recursive

cmake -S $HERE/luau-lsp -B $HERE/luau-lsp/build -DCMAKE_BUILD_TYPE=Release > /dev/null
cmake --build $HERE/luau-lsp/build --target Luau.LanguageServer.CLI -j10 2>&1 | grep -E "error|warning: unused" || true
[[ -x $L ]] || { echo "failed to build $L"; exit 1; }

rm -rf $W/fluid
mkdir -p $W/fluid
git -C $HERE/fluid archive HEAD | tar -x -C $W/fluid

mkdir -p $W/fluid/bench/app $W/fluid/bench/sheets
for i in $(seq 1 12); do
    cp $HERE/templates/app_template.luau $W/fluid/bench/app/app_$i.luau
    cp $HERE/templates/sheet_template.luau $W/fluid/bench/sheets/sheet_$i.luau
done

for p in hydrate:bench/app styling:bench/sheets; do
    name=${p%%:*}; dir=${p#*:}
    count=$(cd $W/fluid && $L analyze --platform=roblox --definitions=@roblox=$HERE/luau-lsp/scripts/globalTypes.d.luau $dir 2>&1 \
        | grep -c "^$dir" || true)
    echo "$name: $count diagnostics in $dir"
done

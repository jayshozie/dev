#!/usr/bin/env bash
# Copyright (C)  2026  Emir Baha YILDIRIM
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, version 3 of the License only.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

export DEV_ENV='/home/jaysh/dev'
source "${DEV_ENV}/lib/log" && export -f logp

get_curr_mode() {
    local mode
    mode=$(makoctl mode)
    REPLY="$mode"
}

main() {
    local text css_class tooltip mode

    get_curr_mode
    mode="$REPLY"
    if [[ $mode != *dnd* ]]; then
        text='DND: OFF'
        css_class='default'
    else
        text='DND: ON '
        css_class='dnd'
    fi
    tooltip=''

    printf '{"text": "%s", "class": "%s", "tooltip": "%s"}\n' \
        "$text" "$css_class" "$tooltip"
}

main "$@"

# KARURA mode: a full KARURA dev environment, loaded only when KARURA_MODE is set
# (karura-term, or a shell that starts under ~/karura). Normal shells never see it.

# ----- Locations -----
export KARURA_HOME="$HOME/karura"
export KARURA_REPOS="$KARURA_HOME/github"
export MOB="$KARURA_REPOS/Mobility2027"
export ARM="$KARURA_REPOS/ARM2027"

# ----- ROS 2 -----
source /opt/ros/jazzy/setup.zsh
autoload -U bashcompinit && bashcompinit
eval "$(register-python-argcomplete ros2)"
eval "$(register-python-argcomplete colcon)"
export ROS_DOMAIN_ID=42
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export KARURA_ROVER=us
export GZ_VERSION=harmonic
export QT_QPA_PLATFORM=xcb

# ----- Keep KARURA shells out of the repo venv -----
# An active .venv puts numpy 2 ahead of the system numpy and breaks cv2 in the
# sim scripts. VS Code can inject it into new terminals, so strip it here.
if [[ -n $VIRTUAL_ENV ]]; then
    path=(${path:#$VIRTUAL_ENV/bin})
    unset VIRTUAL_ENV VIRTUAL_ENV_PROMPT
fi

# ----- Build and source (team cb / so, zsh-safe) -----
so() {
    [[ -f install/setup.zsh ]] || { print -u2 "so: no install/setup.zsh in $PWD"; return 1; }
    source install/setup.zsh
    eval "$(register-python-argcomplete ros2)"
    eval "$(register-python-argcomplete colcon)"
}

colcon() {
  if [[ -n $VIRTUAL_ENV ]]; then
    echo "colcon: deactivating venv $VIRTUAL_ENV"
    deactivate
  fi
  command colcon "$@"
}

cb() {
    local -a opts=(--symlink-install --cmake-args -DCMAKE_BUILD_TYPE=Release -DCMAKE_EXPORT_COMPILE_COMMANDS=ON)
    if colcon build --help 2>&1 | grep -q parallel-workers; then
        opts+=(--parallel-workers "$(nproc)")
    fi
    if [[ $1 == -p && -n $2 ]]; then
        shift
        colcon build "${opts[@]}" --packages-select "$@" || return
    else
        colcon build "${opts[@]}" "$@" || return
    fi
    local -a dbs=(build/*/compile_commands.json(N))
    (( $#dbs )) && jq -s add $dbs > build/compile_commands.json
    so
}

# ----- Team launch shortcuts (fixed) -----
_karura_src() {
    [[ -f $1/install/setup.zsh ]] || { print -u2 "not built yet: cd $1 && cb"; return 1; }
    source "$1/install/setup.zsh"
}

mc()     { _karura_src "$MOB" && ros2 run cs_manager_pkg mission_commander "$@"; }
teleop() { _karura_src "$MOB" && ros2 launch cs_rover_commander_pkg rover_commander_launch.py "$@"; }
sim()    { _karura_src "$MOB" && ros2 launch karura_simulation_pkg gazebo_sim_launch.py rover:=us "$@"; }
rasim()  { _karura_src "$MOB" && ros2 launch raspi_manager_pkg raspi_launch.py use_sim_time:=true "$@"; }
stack()  { _karura_src "$MOB" && ros2 launch karura_simulation_pkg sim_stack_launch.py rover:=us "$@"; }
alias shut='sudo shutdown -h now'

# ----- RMW switch: Fast DDS for single-PC sim, Zenoh to match the rover -----
rmw() {
    case $1 in
        zenoh)
            export RMW_IMPLEMENTATION=rmw_zenoh_cpp
            pgrep -x rmw_zenohd >/dev/null || { ros2 run rmw_zenoh_cpp rmw_zenohd >/tmp/rmw_zenohd.log 2>&1 &! }
            ;;
        dds)
            export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
            ;;
        *)
            print "usage: rmw zenoh|dds  (now: $RMW_IMPLEMENTATION)"
            return 1
            ;;
    esac
    ros2 daemon stop >/dev/null 2>&1
}

# ----- Repo tooling -----
gate() { ( cd "$(git rev-parse --show-toplevel)" && uv run python tools/check_code.py "$@" ); }
gui()  { ( cd "$KARURA_REPOS/CS2027/gui/dashboard" && nvm use >/dev/null && npm run dev ); }



# ----- RViz / Gazebo / rqt on Hyprland -----
# Their 3D views need X11 OpenGL: on native Wayland they flicker or crash,
# so Qt apps started from KARURA terminals run through XWayland. Hyprland
# draws XWayland at full resolution (force_zero_scaling), and Qt's text
# size is raised to match the 1.5 screen scale without touching the 3D view.
if [[ $XDG_CURRENT_DESKTOP == Hyprland ]]; then
  export QT_QPA_PLATFORM=xcb
  export QT_FONT_DPI=144
fi

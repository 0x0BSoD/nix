# tmux window "working" indicator for plain shell commands (Claude windows have their own, see claude-code/tmux.nix).
#   running   -> braille spinner (after 1s)
#   finished  -> nf-fa check / cross, only when the window is not being looked at; cleared when you switch to it
# shortcut: state is per window, so several panes running commands in one window overwrite each other.
{
  config,
  lib,
  pkgs,
  ...
}: let
  tmux = "${config.programs.tmux.package}/bin/tmux";

  job = pkgs.writeShellScript "tmux-job" ''
    [ -n "$TMUX_PANE" ] || exit 0
    t="$TMUX_PANE"
    case "$1" in
      start)
        id="$$"
        ${tmux} set -w -t "$t" @job_id "$id" \; set -wu -t "$t" @job_result \; set -w -t "$t" @job_state busy
        (
          # Short commands never show a spinner.
          sleep 1
          i=0
          while [ "$(${tmux} show -wv -t "$t" @job_id 2>/dev/null)" = "$id" ]; do
            set -- ⠋ ⠙ ⠹ ⠸ ⠼ ⠴ ⠦ ⠧ ⠇ ⠏
            shift $((i % 10))
            ${tmux} set -w -t "$t" @job_spin "$1" \; refresh-client -S
            i=$((i + 1))
            sleep 0.2
          done
        ) </dev/null >/dev/null 2>&1 &
        ;;
      end)
        ${tmux} set -wu -t "$t" @job_id \; set -wu -t "$t" @job_state \; set -wu -t "$t" @job_spin
        # 130 = Ctrl-C: cancelled, not a result.
        if [ "$2" = 130 ]; then res=; elif [ "$2" = 0 ]; then res=ok; else res=fail; fi
        seen=$(${tmux} display -p -t "$t" '#{&&:#{window_active},#{session_attached}}')
        if [ -n "$res" ] && [ "$seen" = 0 ]; then
          ${tmux} set -w -t "$t" @job_result "$res"
        fi
        ${tmux} refresh-client -S
        ;;
    esac
    exit 0
  '';
in {
  programs.zsh.initContent = ''
    # tmux job indicator (see shell/tmux/job-indicator.nix)
    if [[ -n $TMUX ]]; then
      # Interactive / long-lived programs are not "work".
      typeset -ga _tmux_job_skip=(nvim vim vi less man more bat htop btop top k9s ssh mosh tmux claude fzf lazygit watch tail nix-shell)
      _tmux_job_preexec() {
        local cmd=''${''${(z)1}[1]}
        _tmux_job_active=
        (( ''${_tmux_job_skip[(Ie)$cmd]} )) && return
        _tmux_job_active=1
        ${job} start </dev/null >/dev/null 2>&1 &!
      }
      _tmux_job_precmd() {
        local rc=$?
        [[ -n $_tmux_job_active ]] || return $rc
        _tmux_job_active=
        ${job} end $rc </dev/null >/dev/null 2>&1 &!
        return $rc
      }
      autoload -Uz add-zsh-hook
      add-zsh-hook preexec _tmux_job_preexec
      precmd_functions=(_tmux_job_precmd ''${precmd_functions:#_tmux_job_precmd})
    fi
  '';

  programs.tmux.extraConfig = lib.mkAfter ''
    # Result icon lives until the window is selected (any way: key, mouse, next/prev, choose-tree).
    set-hook -g session-window-changed 'set -wu @job_result'
  '';
}

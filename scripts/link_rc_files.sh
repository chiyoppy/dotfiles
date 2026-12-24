#!/bin/bash

if [[ $(uname -s) != Darwin ]]; then
  echo "These dotfiles require macOS." >&2
  exit 1
fi

RCFILES_DIR=~/.dotfiles/rc_files/

function link_rc_files() {
  RUNNING_DIR=${RCFILES_DIR}${1}/

  for RC_FILE in `ls ${RUNNING_DIR}`
  do
    LINK_FROM=${RUNNING_DIR}${RC_FILE}
    LINK_TO=~/.${RC_FILE}

    if [ -f ${LINK_FROM} ]; then
      if [ -f ${LINK_TO} ]; then
        echo [Notice] ${LINK_TO} file already exists
      else
        ln -s ${LINK_FROM} ${LINK_TO}
        echo [Info] ${RC_FILE} linked
      fi
    else
      echo [Error] ${LINK_FROM} file missing
    fi
  done
}

link_rc_files common
link_rc_files mac

#!/usr/bin/env bash
# Prints the version of each tool used in 100 Days of AI DevOps, or MISSING.
declare -A first_day=( [python3]=1 [git]=1 [docker]=6 [aws]=9 [terraform]=14 [kubectl]=16 [helm]=22 )
for t in python3 git docker aws terraform kubectl helm; do
  if command -v "$t" >/dev/null 2>&1; then
    case "$t" in
      python3)   v=$(python3 --version) ;;
      git)       v=$(git --version) ;;
      docker)    v=$(docker --version) ;;
      aws)       v=$(aws --version 2>&1) ;;
      terraform) v=$(terraform version | head -n1) ;;
      kubectl)   v=$(kubectl version --client 2>/dev/null | head -n1) ;;
      helm)      v=$(helm version --short) ;;
    esac
    printf "OK       %-10s %s\
" "$t" "$v"
  else
    printf "MISSING  %-10s first used on Day %s (install link in README)\
" "$t" "${first_day[$t]}"
  fi
done

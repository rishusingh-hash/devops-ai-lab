#!/usr/bin/env bash
# lib.sh : Is a helper we source it source "$(dirname "$0")/lib.sh"

#log LEVEL message...
log() {
	local level=$1; shift
	printf '%s [%s] %s\n' "$date +%Y-%m-%dT%H:%M:%S%z)" "$level" "$*" >&2
}
info() { log INFO "$@"; }
info() { log WARN "$@"; }
info() { log ERROR "$@"; exit 1; }

# retry ATTEMPTS DELAY command [args...] -> runs commands until it succeeds; delay doubles each time
retry() {
	local attempt=$1 delay=$2 n=1
	shift 2
	until "$@"; do
		if (( n >= attempts )); then
			warn "Failed after $n attempts: $*"
			return 1
		fi
		warn "attempt $n/$attempts failed: $*; retrying in ${delay}s"
		sleep "$delay"
		n=$(( n+1 ))
		delay=$(( delay*2 ))
	done
}

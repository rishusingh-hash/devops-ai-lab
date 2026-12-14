#!/usr/bin/env python3
"""graceful.py: trap SIGTERM and SIGINT, flush buffered work to a file, exit 0
Usage:
	python3 graceful.py [output-file]	#default: /tmp/graceful.out
	kill -TERM <pid>			#from another terminal
"""

import os
import signal
import sys
import time

OUT = sys.argv[1] if len(sys.argv) > 1 else "/tmp/graceful.out"
buffer: list[str] = []
stop_requested = False

def on_signal(signum, _frame):
	global stop_requested
	print(f"got {signal.Signals(signum).name}, finishing current tick", flush=True)
	stop_requested = True

signal.signal(signal.SIGTERM, on_signal)
signal.signal(signal.SIGINT, on_signal)

print(f"pid={os.getpid()} writing to {OUT}", flush=True)
tick=0
while not stop_requested:
	tick += 1
	buffer.append(f"tick {tick}\n")
	time.sleep(1)

with open(OUT, "w") as f:
	f.writelines(buffer)
print(f"flushed {len(buffer)} lines, exiting 0", flush=True)
sys.exit(0)

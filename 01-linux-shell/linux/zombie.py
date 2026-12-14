#!/usr/bin/env python3
"""zombie.py:  fork a child that exits a once, leave it unreaped and then reap it.

Usage:
	python3 zombie.py	# watch the STAT column go from Z to gone.
"""
import os
import subprocess
import time

def show(pid: int) -> None:
	out = subprocess.run(
		["ps", "-o", "pid,ppid,stat,comm", "-p", str(pid)],
		capture_output=True, text=True,
	).stdout.strip()
	print(out if "\n" in out else f"{out}\n(pid {pid} not in the process table)")

child = os.fork()
if child == 0:
	os._exit(7)	#child exits immediately with status 7 it is a random number we have picked which we can recognise

print(f"parent pid={os.getpid()} forked child pid={child}")
time.sleep(1)	#child is dead now but noone has called the wait() to reap 
print("\n--before wait(): the child is a zombie STAT(Z)")
show(child)

pid,status = os.waitpid(child, 0)	# reap 
print(f"\n-- reaped pid={pid} exit code={os.waitstatus_to_exitcode(status)}")
show(child)

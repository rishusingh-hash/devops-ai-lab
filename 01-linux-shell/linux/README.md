`graceful.py`: A process that handles SIGTERM and SIGINT, saves its work and exits 0. We use this in mutiple ways to test the SIGKILL, SIGTERM, init and setting graceful.py as the PID 1.
`zombie.py`: This is used to create zombie processes. We use this to test the repeaing process, reparenting and how PID1 reaps the orphaned zombies. 
`pid1_test.sh`: This is used to test the stop time with the exit codes. 

Why `sleep` as PID1 takes 10 seconds to stop: The kernel delivers the signals which PID1 has handlers of, `sleep` has none so `SIGTERM` is just ignored. Then after the grace-period of 10 second Docker sends the `SIGKILL` which stops the container.

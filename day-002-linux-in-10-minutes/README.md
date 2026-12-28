# Day 2: Linux in 10 minutes

Day 2 of 100 Days of AI DevOps. Video: https://www.youtube.com/watch?v=JOwSFR7WQNc (public Sat 2 Jan, 7:30 pm IST)
Previous: Day 1, What DevOps really is (day-001-what-devops-is)
Next: Day 3, Networking: IP, DNS and ports (day-003-networking-ip-dns-ports)

## The idea in one line
Linux is one house with one front door (/). You move with pwd, ls and cd,
and every file has three sets of keys (read, write, run) for its owner,
its group and everyone else.

## What's here
| File | What it does |
| --- | --- |
| make-house.sh | builds a practice house in ./house, with some keys wrong on purpose |
| check-house.sh | checks your 3 tasks and prints PASS or FAIL with a hint |
| cheatsheet.md | every command from the video on one page |

## Run it (about 5 minutes)
Needs a Linux terminal: Ubuntu (22.04, 24.04 or 26.04), WSL on Windows
(https://learn.microsoft.com/windows/wsl/install) or the macOS Terminal.
No cloud account. Cost: 0.

    cd day-002-linux-in-10-minutes
    ./make-house.sh
    ./check-house.sh     # fails 3 times: that's the point

Then do the 3 tasks it prints and run ./check-house.sh again until you see
HOUSE CHECK PASSED. Stuck? Each FAIL line prints a hint.

If ./make-house.sh itself says "Permission denied", run
`chmod u+x make-house.sh check-house.sh` first (some zip downloads drop the
run key). That is today's lesson in action.

## Ubuntu 26.04 note
sudo now shows a * for each password character. That is new and normal.
Press Tab at the password prompt to hide them.

## Clean up
    rm -rf house       # run inside day-002-linux-in-10-minutes only

## Homework
Comment "Day 2" under the video with the one command that confused you most.

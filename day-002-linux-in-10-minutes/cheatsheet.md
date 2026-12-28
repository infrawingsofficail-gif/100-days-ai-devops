# Day 2 cheat sheet: the Linux house

| Command | In the house | Example |
| --- | --- | --- |
| pwd | which room am I in? | pwd |
| ls -la | look around, details and hidden files | ls -la |
| cd /etc | go to a room by full address | cd /etc |
| cd projects | go to the room next to me | cd projects |
| cd .. | one room back | cd .. |
| cd | go home (~) | cd |
| mkdir -p a/b | build rooms, corridor included | mkdir -p house/kitchen |
| touch f | make an empty file | touch notes.txt |
| echo "x" > f | write a file (replaces it) | echo "rice" > list.txt |
| echo "x" >> f | add a line at the end | echo "dal" >> list.txt |
| cat f / less f | read a file (q quits less) | cat list.txt |
| nano f | edit (Ctrl+O save, Ctrl+X exit) | nano list.txt |
| cp from to | copy | cp list.txt ../bedroom/ |
| mv from to | move or rename | mv list.txt groceries.txt |
| rm f / rm -r dir | delete, no recycle bin | rm -r old-room |
| ls -l f | read the keys | ls -l start-car.sh |
| chmod u+x f | give yourself the run key | chmod u+x start-car.sh |
| chmod 600 f | only you read and write | chmod 600 secret.txt |
| whoami / groups | who am I, which households | whoami |
| sudo cmd | borrow the landlord's key once | sudo apt update |
| echo $PATH | where Linux looks for commands | echo $PATH |

Keys in numbers: read 4, write 2, run 1, added per person (owner, group, others).
644 = owner reads and writes, others read. 600 = only the owner. 755 = everyone can
run it, only the owner can change it. Never use 777.

Errors:
- `Permission denied`: wrong key. `ls -l` the file; your own file -> `chmod u+x`; a root file -> `sudo`.
- `command not found`: typo, or not installed -> `sudo apt install <tool>`.
- `No such file or directory`: wrong address. `pwd`, then `ls`. Names are case-sensitive.

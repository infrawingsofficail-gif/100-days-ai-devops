#!/usr/bin/env bash
# Day 2 of 100 Days of AI DevOps: builds a practice "house" of folders and files.
# Safe: it only touches the ./house folder next to this script.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf house
mkdir -p house/kitchen house/bedroom house/locker house/garage

echo "rice, dal, curd, tomatoes" > house/kitchen/shopping-list.txt
echo "Alarm 6:30, gym 7:00, standup 10:00" > house/bedroom/alarm.txt
echo "Locker PIN: 0000 (practice file, not a real secret)" > house/locker/secret.txt
cat > house/garage/start-car.sh <<'CAR'
#!/usr/bin/env bash
echo "Vroom! The car started."
CAR

# Start with the "wrong" keys so you can fix them.
chmod 644 house/kitchen/shopping-list.txt house/bedroom/alarm.txt house/garage/start-car.sh
chmod 666 house/locker/secret.txt

echo "House built in $(pwd)/house"
echo "Your 3 tasks:"
echo "  1. Make garage/start-car.sh runnable, then run it."
echo "  2. Lock locker/secret.txt so only you can read and write it."
echo "  3. Copy kitchen/shopping-list.txt into the bedroom."
echo "Then run: ./check-house.sh"

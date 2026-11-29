#!/bin/bash

#!/bin/bash

LOG=$1

echo "=== Banned IP Summary ==="
grep "Ban" $LOG | grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort | uniq -c | sort -rn

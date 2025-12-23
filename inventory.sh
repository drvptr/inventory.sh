#!/bin/sh

HOSTS=$(
  cat /etc/hosts \
  | sed '/^#.*/d' \
  | sed -E '/^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+.*/!d' \
  | sort -u -k 1,1 \
  | awk 'NF >= 2 { print "\"",$2,"\"" }' \
  | tr -d ' ' \
  | sort -u 
)

COUNT=$(echo $HOSTS | wc -w)

echo "{
    \"all\": {
        \"children\": [
            \"ungrouped\"
        ]
    },
    \"ungrouped\": {
        \"hosts\": ["

j=0
for i in $HOSTS ; do
        printf "           $i"
        j=$((j + 1))
        if [ $j -lt $COUNT ] ; then
                printf ",\n"
        else
                printf "\n"
        fi
done

echo "         ]
    }
}"

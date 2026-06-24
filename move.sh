#! /bin/bash

echo "Moving File into separate folder to automated create folder move it"

mkdir -p Text
mkdir -p Shell
mkdir -p Config

tx_count=0
sh_count=0
co_count=0

for file in *; do
 if [[ "-f $file" ]]; then
  if [[ "$file" == *.txt ]]; then
   mv $file Text/
   echo " Successfully moved into Text file in Text Directory "
   ((tx_count))
  elif [[ "$file" == *.sh ]]; then
   mv "$file" Shell/
   echo " Successfully moved into Shell file in Shell Directory "
   ((sh_count))
  elif [[ "$file" == *.conf ]]; then
   mv "$file" Config/
   echo " Successfully Moved into Config file in Config Directory "
   ((co_count))
  fi
 fi
done


   


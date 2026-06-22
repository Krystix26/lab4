#!/bin/bash

show_help() {
    echo "Dostępne opcje:"
    echo "--date          pokazuje datę"
    echo "--logs [n]      tworzy pliki logx.txt"
    echo "--help          pomoc"
}

create_logs() {

    count=${1:-100}

    for ((i=1; i<=count; i++))
    do
        filename="log$i.txt"

        echo "Nazwa pliku: $filename" > $filename
        echo "Skrypt: skrypt.sh" >> $filename
        echo "Data: $(date)" >> $filename
    done
}

case "$1" in

    --date)
        date
        ;;

    --logs)
        create_logs $2
        ;;

    --help)
        show_help
        ;;

    *)
        echo "Nieznana opcja"
        show_help
        ;;
esac

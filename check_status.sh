echo "Nombre del equipo: $(hostname)"

echo "Ip LocaL: $(hostname -I | awk '{print $2}')"

echo "Espacio en disco:"
df -h / --output=size,used,avail | tail -n 1 | awk '{print "Total: " $1 "  Usado: " $2 "  Libre: " $3 }'

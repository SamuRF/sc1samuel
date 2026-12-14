#!/bin/bash

DIR=$(cd "$(dirname "$0")" && pwd)
FICHERO="$DIR/colores.txt"
COLOR=$(cat "$FICHERO")


mkdir -p "$DIR/web"
cat > "$DIR/web/index.html" <<EOF
<html>
	<head>
		<meta charset="UTF-8">
		<title>Practica Samuel Rivas</title>
	</head>
	<body style="background-color: $COLOR; color: black; font-family: sans-serif; text-aling: center;">
		<h1>Mi web con nginx con docker</h1>
		<h3>Samuel Rivas</h3>
		<p> Esta página la he generado con un script</p>
	</body>
</html>
EOF
echo "Página generada en color $COLOR"


#!/bin/bash


mkdir -p textos imagens codigos outros
echo "Estrutura de pastas verificada/criada."
touch arquivo1.txt arquivo2.pdf foto1.jpg foto2.png script.sh programa.c notas.old aleatorio.xyz
total_movido=0

for arquivo in *; do
   
    if [ -d "$arquivo" ]; then
        continue
    fi

  
    if [ "$arquivo" == "$(basename "$0")" ]; then
        continue
    fi

  
    extensao="${arquivo##*.}"
    
  
    ext_low=$(echo "$extensao" | tr '[:upper:]' '[:lower:]')

    case "$ext_low" in
        "txt"|"pdf")
            mv "$arquivo" "./textos/"
            ;;
        "jpg"|"jpeg"|"png")
            mv "$arquivo" "./imagens/"
            ;;
        "c"|"sh")
            mv "$arquivo" "./codigos/"
            ;;
        *)
            mv "$arquivo" "./outros/"
            ;;
    esac
    ((total_movido++))
done

echo "Organização concluída! $total_movido arquivos movidos."

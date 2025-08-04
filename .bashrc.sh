cat > .bashrc << "EOF"
    set +h                                          # retirer le hash de bash (en gros le hash permet de se souvenir des paths des installations mais vu quon update souvent les packages installes on le retire)
    umask 022                                       # Juste pour proteger les acces
    LFS=/mnt/lfs                                    # C'est le mountpoint de lfs
    LC_ALL=POSIX                                    # Cest une variable qui controle la localisation de certains prog, le mettre en POSIX permet de pas avoir de probleme de cross-compilation
    LFS_TGT=$(uname -m)-lfs-linux-gnu               # Ca nous met une compatiblite pour quon puisse build notre cross-compiler et le linker durant notre compilation temporaire de la toolchain
    PATH=/usr/bin                                   # Mets le path standard des exec ici au moins cest tout regroupé
    if [ ! -L /bin ]; then PATH=/bin:$PATH; fi      # Si /bin/ nest pas un lien symbolique, il est ajouté au PATH
    PATH=$LFS/tools/bin:$PATH                       # On met ca avant le path, car comme pour le remove du hash, cela nous assure une installation correcte sur lfs et pas ailleurs
    CONFIG_SITE=$LFS/usr/share/config.site          # Cest pour apres, pour que la commande `configure` soit pas contaminée par le host
    export LFS LC_ALL LFS_TGT PATH CONFIG_SITE
EOF

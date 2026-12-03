# FruitOS Linux (64 bits) - navegador de verdade

Base: Debian 12 (Linux 64 bits) + XFCE + Firefox ESR (o "Grove"). Abre Google, YouTube e qualquer site, com HTTPS e videos.

**Estado: kit montado, ISO ainda NAO gerada e NAO testada.** Quem gera e testa é o GitHub (ou a sua máquina): precisa de internet.

## Caminho mais fácil: gerar a ISO na nuvem (GitHub, sem Linux)
1. Crie uma conta no GitHub e um repositório **privado** vazio.
2. Nesta pasta, rode (no terminal ou Git Bash):
   `git init -b main && git add -A && git commit -m fruitos && git remote add origin URL_DO_SEU_REPO && git push -u origin main`
   (a pasta oculta `.github` precisa subir junto; por isso use `git push`, não arrastar arquivos no site)
3. No repositório: aba **Actions** > "Gerar ISO do FruitOS" > **Run workflow**. Leva de 1 a 2 horas.
4. Ao terminar, baixe em **Artifacts**: `fruitos-linux-amd64-iso` (a ISO), `capturas-de-boot` (prints reais do sistema iniciando e do Grove abrindo o YouTube) e `build-log`.

## Ou gerar na sua máquina
1. Num Linux (Debian/Ubuntu) com ~15 GB livres:  `sudo ./build.sh`
   Com Docker (Windows/macOS/Linux):  `./build.sh --docker`
2. Sai `fruitos-linux-amd64.iso` (uns 2 a 3 GB). Teste primeiro no QEMU/VirtualBox (use 3 GB de RAM ou mais) e depois grave num pendrive.
3. Se der erro, mande o arquivo `build.log` que eu corrijo.

## Suas 8 etapas
| Etapa | Como ficou |
|---|---|
| 1 Base Linux 64 bits | Debian 12 amd64, kernel Linux |
| 2 Inicialização pelo GRUB | UEFI com GRUB; BIOS antigo com syslinux; GRUB instalado pelo instalador |
| 3 Interface gráfica do FruitOS | XFCE com dock Plank, papel de parede degradê roxo/rosa/laranja, tema Arc + ícones Papirus |
| 4 RAM e processos | perfis Mínimo/Baixo/Padrão/Alto pela RAM (zram e processos do Firefox), earlyoom, Monitor do Sistema |
| 5 Orchard, Leaf, CoreCalc | Thunar, Mousepad e Galculator com esses nomes; Casca (terminal) e Monitor |
| 6 Grove | Firefox ESR completo (vídeo, áudio, HTTPS, extensões), em português |
| 7 Rede, áudio, armazenamento | NetworkManager (Wi-Fi e cabo), PipeWire, USB/NTFS/exFAT; instalador Calamares |
| 8 ISO inicializável | `build.sh` gera ISO híbrida (CD e pendrive, BIOS e UEFI) |

## Downloads que viram inicializáveis (prioridade 1)
O Grove salva em `~/Downloads`, a mesma pasta que o Orchard mostra. Quando um `.iso` ou `.img` termina de baixar, abre uma janela:
- **Testar agora** num emulador (QEMU);
- **Gravar em um pendrive** (lista só pendrives, pede para digitar APAGAR);
- **Adicionar ao menu de boot do disco** (só depois de instalar; funciona com ISOs que têm `loopback.cfg`, como Debian, Ubuntu e Mint).

Usuário `fruit`, senha `live` (pedida ao gravar pendrive).

## Limites honestos
- Não consegui rodar nada disso aqui (sem internet nem `live-build` no meu ambiente): os scripts passaram só na checagem de sintaxe. Podem aparecer erros de pacote ou configuração na primeira geração.
- Vídeos protegidos por DRM (Netflix etc.) não tocam; YouTube comum toca.
- O kernel próprio do FruitOS 0.8 (pasta `fruitos/`) fica como projeto separado; esta versão não o usa.

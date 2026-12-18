# lab-forca-bruta-kali-medusa

Simulação de força bruta em laboratório isolado (Kali Linux, Metasploitable 2, Medusa e Hydra) e medidas de prevenção.

Projeto prático de laboratório em cibersegurança focado em descoberta de serviços, testes de autenticação contra alvos vulneráveis em rede isolada e análise de controles defensivos.

> **Aviso Ético e Escopo:** Todos os testes foram executados exclusivamente em máquinas virtuais locais sob meu controle (Kali Linux e Metasploitable 2 em rede Host-only no VMware Workstation), sem qualquer alvo externo ou não autorizado.

## Ambiente e Ferramentas
- **Atacante:** Kali Linux (VMware Workstation — rede Host-only)
- **Alvo:** Metasploitable 2 (`192.168.175.134`, com observação de erro de digitação `102.168.175.134` em tentativas anteriores)
- **Serviços observados:** FTP (`vsftpd 2.3.4` na porta `21/tcp`); avaliação de alvo web (DVWA / HTTP)
- **Ferramentas:** Nmap, Netcat (`nc`), Medusa v2.3, Hydra v9.7

## O que foi executado e achados técnicos
1. **Descoberta e conectividade:** Mapeamento de portas/serviços com Nmap e confirmação do banner `220 (vsFTPd 2.3.4)` via `nc -nv 192.168.175.134 21`.
2. **Preparação de wordlists:** Limpeza de `wordlists/users.txt` e `wordlists/pass.txt` (um item por linha, sem quebras literais ou caracteres residuais).
3. **Limitação encontrada no Medusa v2.3 (FTP):** O módulo `ftp.mod` retornou repetidamente `medusaReceive returned no data.` e `Unknown ftp.mod module state -1` contra o `vsftpd 2.3.4`.
4. **Validação alternativa com Hydra:** Com `-L` e `-P` apontando para as listas corretas e `-t 1 -w 5`, o Hydra concluiu o teste e identificou a credencial padrão `msfadmin:msfadmin` na porta `21/tcp`.
5. **Análise do módulo HTTP do Medusa:** A consulta `medusa -M http -q` evidenciou que o `http.mod (2.1)` foca em parâmetros de protocolo/cabeçalho (`USER-AGENT`, `DIR`, `METHOD`, `AUTH`, `DOMAIN`, `CUSTOM-HEADER`), não em formulários HTML com `PAGE`/`FORM`/`FAIL=` como um fluxo típico de login em `/dvwa/login.php`.

## Riscos Organizacionais e Prevenção (Blue Team)
- **Autenticação e contas:** Eliminar credenciais padrão, exigir MFA resistente a phishing e proibir senhas reutilizadas.
- **Proteção de endpoints:** Aplicar *rate limiting*, WAF, detecção de anomalias por IP/ASN e políticas de bloqueio progressivo sem gerar negação de serviço trivial.
- **Gestão de sessões e credenciais internas:** Evitar sincronização indevida de perfis/navegadores, *autocomplete* em estações compartilhadas e falhas de isolamento de perfil (que expõem contas entre usuários e comprometem auditoria e não-repúdio).

## Estrutura do Repositório
- `wordlists/`: listas de usuários e senhas de laboratório.
- `scripts/`: checagem simples de banner/conectividade.
- `images/`: capturas de tela do laboratório.

## Evidências do Laboratório

- `images/01-nmap-ftp-versao.png`: identificação da porta `21/tcp` aberta com `vsftpd 2.3.4` no alvo `192.168.175.134`.
- `images/02-nc-vsftpd-banner.png`: confirmação de conectividade e banner `220 (vsFTPd 2.3.4)` via Netcat.
- `images/03-medusa-ftp-erro.png`: falha recorrente do módulo `ftp.mod` no Medusa v2.3 (`medusaReceive returned no data.` e `Unknown ftp.mod module state -1`).
- `images/04-hydra-ftp-ip-errado.png`: erro de ligação no Hydra ao apontar para o IP incorreto (`102.168.175.134`).
- `images/05-hydra-ftp-sucesso.png`: validação complementar com Hydra v9.7 no FTP (`msfadmin:msfadmin`).
- `images/06-medusa-http-erro-ip.jpg`: tentativa inicial no Medusa HTTP com IP incorreto, avisos de método inválido e falha na porta 80.
- `images/07-curl-dvwa-headers.png`: confirmação do endpoint `/dvwa/login.php` em `192.168.175.134` (`HTTP/1.1 200 OK`).
- `images/08-medusa-http-opcoes.png`: consulta `medusa -M http -q` detalhando as opções reais do `http.mod (2.1)`.
- `images/09-smb-enumeracao-rid.png`: enumeração de contas/RIDs via SMB.
- `images/10-medusa-smbnt.png`: execução do Medusa v2.3 com o módulo `smbnt`.
- `images/11-smbclient-shares.png`: listagem de partilhas SMB (`print$`, `tmp`, `opt`, `IPC$`, `ADMIN$`, `msfadmin`).

### Pré-visualização das evidências

<img src="images/01-nmap-ftp-versao.png" alt="Nmap FTP" width="650">
<img src="images/02-nc-vsftpd-banner.png" alt="Nmap FTP" width="650">
<img src="images/03-medusa-ftp-erro.png" alt="Nmap FTP" width="650">
<img src="images/04-hydra-ftp-ip-errado.png" alt="Nmap FTP" width="650">
<img src="images/05-hydra-ftp-sucesso.png" alt="Nmap FTP" width="650">
<img src="images/06-medusa-http-erro-ip.jpg" alt="Nmap FTP" width="650">
<img src="images/07-curl-dvwa-headers.png" alt="Nmap FTP" width="650">
<img src="images/08-medusa-http-opcoes.png" alt="Nmap FTP" width="650">
<img src="images/09-smb-enumeracao-rid.png" alt="Nmap FTP" width="650">
<img src="images/10-medusa-smbnt.png" alt="Nmap FTP" width="650">
<img src="images/11-smbclient-shares.png" alt="Nmap FTP" width="650">


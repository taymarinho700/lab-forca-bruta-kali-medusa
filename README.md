# lab-forca-bruta-kali-medusa
Simulação de força bruta em laboratório isolado (Kali Linux, Metasploitable 2, Medusa e Hydra) e medidas de prevenção.

Simulação de Força Bruta e Medidas de Prevenção (Kali Linux + Medusa)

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
- `notes/`: resumo de falhas, lições aprendidas e recomendações.
- `images/`: capturas de tela do laboratório.

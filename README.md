# Rádio MMM Worker — Proxy e Streaming de Áudio

## Visão Geral do Projeto

O **Rádio MMM Worker** é uma aplicação serverless projetada para otimização de tráfego, proxy de streaming e manipulação de cabeçalhos da emissora de áudio online **Rádio MMM (Muito Mais Música)**. O Worker assegura a transmissão contínua de áudio via Icecast/Shoutcast com tratamento de CORS e segurança de conteúdo.

---

## Principais Funcionalidades

- **Proxy Transparente de Áudio**: Redirecionamento e streaming contínuo sem exposição direta de IPs de origem.
- **Normalização de Cabeçalhos HTTP**: Injeção e limpeza de cabeçalhos CORS (`Access-Control-Allow-Origin`) para permitir a reprodução em navegadores e players web sem bloqueios.
- **Alta Disponibilidade e Latência Baixa**: Roteamento inteligente na borda através da rede global da Cloudflare.

---

## Estrutura Técnica

- **Plataforma**: Cloudflare Workers
- **Linguagem**: JavaScript (ES Modules)
- **Protocolos Suportados**: HTTP Live Streaming (HLS), MP3/AAC Audio Streams
# Rádio MMM — Discourse Theme Component

## Visão Geral
**Theme Component** oficial do Discourse (`about.json`, v`0.0.2`) que injeta um player de áudio compacto e persistente diretamente no cabeçalho do fórum **Segredin.com** (`segredin.com`), permitindo aos membros ouvir a **Rádio MMM** ao vivo (`https://stream.hospedandosites.com.br/8022/stream`) enquanto navegam pelos tópicos sem interrupção.

- **Repositórios:**
  - GitLab (`origin`): `git@gitlab.com:segreverso/radio-mmm.git` (**Público**)
  - GitHub (`github`): `git@github.com:Segreverso/radio-mmm.git` (**Público**)
- **Ecossistema:** Segredin + Rádio MMM
- **Projetos Correlacionados:**
  - [website-muito-mais-musica](../website-muito-mais-musica/README.md) (Portal institucional da emissora)
  - [web-player](../web-player/README.md) (Player iframe standalone para outros sites)

> **Correção de Documentação:** Versões anteriores deste README descreviam este repositório como um Cloudflare Worker. Na prática, este repositório é o **Discourse Theme Component**; os Workers da rádio ficam em `web-player/` e `website-muito-mais-musica/`.

---

## Principais Funcionalidades
- **Singleton Persistente no Cabeçalho:** Mantém uma única instância `RadioMMMPlayer` (`new Audio()`) mesmo durante navegações SPA internas do Ember/Discourse (`reconnectToExistingPlayer()`).
- **Carregamento Sob Demanda (`preload = 'none'`):** O stream de áudio só consome banda quando o usuário clica em Play (commit `3c44735`).
- **Controles Integrados:** Botão Play/Pause, indicador visual de status (`AO VIVO`), exibição da faixa e slider de volume (`0.0` a `1.0`).

---

## Estrutura de Arquivos
```text
radio-mmm/
├── .gitignore
├── about.json                                          # Metadados do componente (v0.0.2)
├── CODEBASE.md
├── common/
│   └── common.scss                                     # Estilos complementares do componente
├── javascripts/
│   └── api-initializers/
│       └── theme-initializer.gjs                       # Classe RadioMMMPlayer e injeção no header (355 linhas)
├── README.md
└── ROADMAP.md
```

---

## Instalação e Deploy no Discourse
1. No painel do Discourse, acesse **Admin → Personalizar → Temas → Componentes → Instalar → De um repositório Git**.
2. Informe a URL pública do componente e vincule aos temas ativos (`Segredin` Dark e Light).
3. Após alterações, empurre para `origin` (GitLab) e `github` (GitHub) para manter ambos os espelhos públicos atualizados, e clique em **Verificar atualizações** no Admin do Discourse.

---

## Documentação e Planejamento
Consulte os débitos atuais (ex.: ícones FontAwesome/CSS inline, sincronização GitHub) e melhorias em [ROADMAP.md](ROADMAP.md).

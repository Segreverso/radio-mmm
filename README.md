# Rádio MMM (Discourse) (`radio-mmm`)

> **Resumo:** Theme Component oficial do Discourse (`about.json`, v0.0.2, API 0.8) que injeta um player de áudio compacto e persistente no cabeçalho do fórum Segredin.com (`segredin.com`). Ele permite que os membros ouçam a Rádio MMM ao vivo (`https://stream.hospedandosites.com.br/8022/stream`) sem interrupção enquanto navegam pelos tópicos. No ecossistema Segredin + Rádio MMM, atua como a integração nativa no fórum, diferenciando-se dos Workers standalone de portal e iframe.

---

## 📋 Ficha Técnica
| Item | Detalhe |
| :--- | :--- |
| **Stack** | Discourse Theme Component (API `0.8`), Ember/Glimmer (`.gjs`), SCSS, HTML5 Audio |
| **Status** | Ativo / Produção (`segredin.com` — `v0.0.2`) |
| **Ecossistema** | Segredin + Rádio MMM |
| **Repositório** | GitLab (`origin`): `git@gitlab.com:segreverso/radio-mmm.git` (Público) / GitHub (`github`): `git@github.com:Segreverso/radio-mmm.git` (Público) |
| **Relacionados** | [website-muito-mais-musica](../website-muito-mais-musica/README.md) (Portal institucional da emissora), [web-player](../web-player/README.md) (Player iframe standalone) |

---

## ✨ Funcionalidades Principais
- **Singleton Persistente no Cabeçalho:** Mantém uma única instância `RadioMMMPlayer` (`new Audio()`) mesmo durante navegações SPA internas do Ember/Discourse via `reconnectToExistingPlayer()`.
- **Carregamento Sob Demanda (`preload = 'none'`):** O stream só consome banda quando o usuário clica em Play (commit `3c44735`).
- **Controles Integrados:** Oferece botão Play/Pause, indicador visual de status (`AO VIVO`), exibição da faixa e controle de volume (`0.0` a `1.0`).

---

## 🗂️ Estrutura do Projeto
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

## 🚀 Como Usar / Deploy
1. No painel do Discourse, acesse **Admin → Personalizar → Temas → Componentes → Instalar → De um repositório Git**.
2. Informe a URL pública do componente e vincule aos temas ativos (`Segredin` Dark e Light).
3. Após alterações, envie os commits para `origin` (GitLab) e `github` (GitHub) para manter ambos os espelhos públicos atualizados, e clique em **Verificar atualizações** no Admin do Discourse.

---

## 🗺️ Planejamento
Acompanhe o andamento, prioridades e próximos passos no [ROADMAP.md](ROADMAP.md).

# Roadmap Técnico — Rádio MMM (Discourse Theme Component)

## 1. Resumo Executivo e Estado Atual
- **Status:** Ativo / Produção (`segredin.com`)
- **Tipo:** Discourse Theme Component (`v0.0.2`, API `0.8`)
- **Último Commit Local/GitLab:** `d75819b` (11/10/2026)
- **Estado de Sincronização:** GitLab atualizado (`d75819b`); espelho público no GitHub (`Segreverso/radio-mmm`) está **13 commits atrás** (`b111ab9` de 12/03/2026) — remoto `github` configurado localmente, pronto para fast-forward após aprovação.

---

## 2. Histórico de Evolução (Git)
| Data | Commit | Resumo |
|---|---|---|
| Março/2026 | `b111ab9`..`6f5537e` | Implementação inicial do componente e injeção no header Discourse |
| 23/06/2026 | `2252523` | Refatorações de reconexão SPA no Ember |
| 20/08/2026 | `07ea3de` | Sincronização de estabilidade |
| 11/10/2026 | `3c44735`..`d75819b` | **Performance P0:** `preload = 'none'` — stream carregado apenas sob demanda ao clicar em Play |

---

## 3. Decisões Arquiteturais
- **Instância Única (`playerInstance`):** Impede múltiplos áudios tocando simultaneamente quando o usuário troca de rota no Discourse.
- **`preload = 'none'`:** Evita conexões abertas ociosas com o servidor Icecast/Shoutcast para visitantes que não ligaram o rádio.

---

## 4. Débitos Técnicos e Riscos
- **Injeção de CSS/FontAwesome dentro do `.gjs`:** O arquivo `theme-initializer.gjs` referencia `CSS` e chama `this.addFontAwesome()` com `<i class="fas fa-play">`, padrão antigo que pode colidir com remoção/atualização de ícones no Discourse moderno (ideal migrar para SVG inline ou `iconHTML("play")` + SCSS em `common/common.scss`).
- **`settings.yml` ausente:** A URL do stream (`stream.hospedandosites.com.br/8022/stream`) e o volume inicial (`0.7`) estão hardcoded em vez de configuráveis via painel Admin.
- **Manipulação de `innerHTML` e URL `learn_more: "TODO"`:** `about.json` ainda possui `learn_more: "TODO"`.

---

## 5. Backlog por Fases

### ✅ Fase 0 — Base e Economia de Banda (Concluído)
- [x] Singleton `RadioMMMPlayer` resistente à navegação SPA do Discourse
- [x] Carregamento do stream sob demanda apenas no Play (`3c44735`)
- [x] Alinhamento documental corrigindo confusão anterior com os Workers

### 🎯 Fase 1 — Sincronização e Limpeza (Curto Prazo)
- [ ] Enviar os 13 commits pendentes para o espelho público `github` (`Segreverso/radio-mmm`) após confirmação
- [ ] Preencher `learn_more` no `about.json` e atualizar `theme_version` para `0.1.0`
- [ ] Substituir `this.addFontAwesome()` por SVGs inline ou `d-icon` nativo do Discourse

### 🔧 Fase 2 — Configurabilidade e Metadados (Médio Prazo)
- [ ] Criar `settings.yml` para configurar `stream_url`, `stats_api_url`, `radio_name` e `default_volume` pelo Admin do Discourse
- [ ] Exibir música/DJ atual consultando o cache `/api/stats` do `web-player` ou `website-muito-mais-musica/?dados=1` (com pausa do polling quando o player estiver desligado)

### 🚀 Fase 3 — Mobile e Polimento (Longo Prazo)
- [ ] Salvar preferência de volume em `localStorage`
- [ ] Ajustar layout compacto dedicado para a barra superior mobile sem competir com o botão "AO VIVO" de Watchparty (`livemode.css`)

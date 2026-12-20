# Roadmap — Rádio MMM (Discourse) (`radio-mmm`)

## 📊 Painel de Status
| Indicador | Valor |
| :--- | :--- |
| **Estado Atual** | Ativo / Produção (`segredin.com`, `v0.0.2`, API `0.8`) |
| **Progresso Geral** | 1 de 4 fases concluídas (Fase 0 concluída; Fases 1–3 planejadas) |
| **Foco Imediato** | Sincronizar 13 commits pendentes com o espelho público no GitHub e modernizar ícones/metadados |
| **Última Referência** | Commit `d75819b` (11/10/2026) no GitLab (`github` em `b111ab9`, 13 commits atrás) |

---

## 🚦 Progresso por Fase
| Fase | Objetivo | Status | Progresso |
| :--- | :--- | :---: | :---: |
| **Fase 0** | Base do player e economia de banda | ✅ Concluída | `100%` |
| **Fase 1** | Sincronização e limpeza técnica (Curto Prazo) | 🎯 Em andamento | `0/3 itens` |
| **Fase 2** | Configurabilidade e metadados ao vivo (Médio Prazo) | ⏳ Planejada | `0/2 itens` |
| **Fase 3** | Experiência mobile e polimento (Longo Prazo) | ⏳ Planejada | `0/2 itens` |

---

## 🎯 Próximos Passos (Por Prioridade)

### 🔴 Prioridade Alta
- [ ] **Sincronizar espelho no GitHub:** Enviar os 13 commits pendentes para `github` (`Segreverso/radio-mmm`) após confirmação.
- [ ] **Completar `about.json`:** Preencher `learn_more` (atualmente `"TODO"`) e atualizar `theme_version` para `0.1.0`.
- [ ] **Remover FontAwesome legado:** Substituir `this.addFontAwesome()` e `<i class="fas fa-play">` por SVGs inline ou `iconHTML("play")` / `d-icon` nativo do Discourse.

### 🟡 Prioridade Média
- [ ] **Configurações no Admin (`settings.yml`):** Tornar `stream_url`, `stats_api_url`, `radio_name` e `default_volume` configuráveis pelo painel do Discourse.
- [ ] **Metadados da faixa/DJ atual:** Consultar `/api/stats` do `web-player` ou `website-muito-mais-musica/?dados=1`, pausando o polling quando o player estiver desligado.

### 🟢 Prioridade Baixa
- [ ] **Persistência de volume:** Salvar a preferência de volume do usuário em `localStorage`.
- [ ] **Layout mobile dedicado:** Ajustar a barra superior mobile para não competir com o botão "AO VIVO" de Watchparty (`livemode.css`).

---

## ✅ Histórico e Entregas Concluídas
- Singleton `RadioMMMPlayer` resistente à navegação SPA do Discourse
- Carregamento do stream sob demanda apenas ao clicar em Play (`preload = 'none'`)
- Alinhamento documental corrigindo confusão anterior com os Workers da rádio

| Data | Commit | Resumo |
| :--- | :--- | :--- |
| Março/2026 | `b111ab9`..`6f5537e` | Implementação inicial do componente e injeção no header Discourse |
| 23/06/2026 | `2252523` | Refatorações de reconexão SPA no Ember |
| 20/08/2026 | `07ea3de` | Sincronização de estabilidade |
| 11/10/2026 | `3c44735`..`d75819b` | **Performance P0:** `preload = 'none'` — stream carregado apenas sob demanda no Play |

---

## 🧠 Decisões Técnicas e Riscos
- **Decisões:** Instância única `playerInstance` para evitar múltiplos áudios tocando simultaneamente ao trocar de rota no Discourse; `preload = 'none'` para evitar conexões ociosas com o Icecast/Shoutcast para visitantes que não ligaram a rádio.
- **Riscos / Débitos:** Injeção de CSS/FontAwesome dentro de `theme-initializer.gjs` usa padrão antigo sujeito a quebra em atualizações do Discourse; URL do stream (`stream.hospedandosites.com.br/8022/stream`) e volume inicial (`0.7`) hardcoded sem `settings.yml`; `learn_more: "TODO"` em `about.json` e manipulação de `innerHTML`.

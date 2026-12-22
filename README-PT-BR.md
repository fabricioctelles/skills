[![skills.sh](https://www.skills.sh/b/fabricioctelles/skills)](https://www.skills.sh/fabricioctelles/skills)
[![agentskill.sh](https://img.shields.io/badge/agentskill.sh-%40fabricioctelles-7C3AED)](https://agentskill.sh/@fabricioctelles)
![Cloudflare](https://img.shields.io/badge/Cloudflare-F38020?logo=cloudflare&logoColor=white)
![Astro](https://img.shields.io/badge/Astro-BC52EE?logo=astro&logoColor=white)
![Coolify](https://img.shields.io/badge/Coolify-6B16ED?logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik0xMiAyQTEwIDEwIDAgMCAwIDIgMTJhMTAgMTAgMCAwIDAgMTAgMTAgMTAgMTAgMCAwIDAgMTAtMTBBMTAgMTAgMCAwIDAgMTIgMnoiLz48L3N2Zz4=&logoColor=white)
![Google Analytics](https://img.shields.io/badge/Google%20Analytics-E37400?logo=googleanalytics&logoColor=white)
![Google Search Console](https://img.shields.io/badge/Search%20Console-458CF5?logo=google&logoColor=white)
![Substack](https://img.shields.io/badge/Substack-FF6719?logo=substack&logoColor=white)
![SEO](https://img.shields.io/badge/SEO%20%2F%20GEO-4285F4?logo=google&logoColor=white)
![AI Agents](https://img.shields.io/badge/AI%20Agents-8B5CF6?logo=openai&logoColor=white)
![TypeSafe Jev](https://img.shields.io/badge/TypeSafe%20Jev-10B981?logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik0xMiAyTDIgN2wzIDEuNVYxN2w3IDQgNy00VjguNUwyMiA3bC0xMC01em0wIDIuMThMOSA2LjVsMyAxLjUgMy0xLjUtMy0yLjMyek01IDE2di01LjVsNiAzdjUuNWwtNi0zem04IDMuMXYtNS41bDYtM3Y1LjVsLTYgM3oiLz48L3N2Zz4=&logoColor=white)
![LGPD](https://img.shields.io/badge/LGPD%20%2F%20Privacy-059669?logo=shieldsdotio&logoColor=white)
![Security](https://img.shields.io/badge/Security-DC2626?logo=owasp&logoColor=white)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-open%20format-111827)](https://agentskills.io)
![Claude Code](https://img.shields.io/badge/Claude%20Code-D97757?logo=claude&logoColor=white)
![Cursor](https://img.shields.io/badge/Cursor-000000?logo=cursor&logoColor=white)
![Kiro](https://img.shields.io/badge/Kiro-7C3AED)
![OpenCode](https://img.shields.io/badge/OpenCode-211E1E?logo=opencode&logoColor=white)
![MCP](https://img.shields.io/badge/MCP-000000?logo=modelcontextprotocol&logoColor=white)
![Figma](https://img.shields.io/badge/Figma-F24E1E?logo=figma&logoColor=white)
![WCAG](https://img.shields.io/badge/WCAG-005A9C)
![FinOps](https://img.shields.io/badge/FinOps-0F766E)
[![License](https://img.shields.io/badge/License-Apache%202.0-blue?logo=apache&logoColor=white)](LICENSE)

# 🧠 Skills para Agentes de IA — Coleção Open Source para Claude Code, Cursor, Kiro e OpenCode

26 skills prontas para produção para agentes de código IA. Instale com um comando, use no Claude Code, Cursor, Kiro, Windsurf e OpenCode. Cada skill ensina o agente a executar tarefas complexas — de engenharia rigorosa (pstack) a humanização de texto, auditorias SEO e automação de infraestrutura.

[Agent Skills](https://agentskills.io) são um formato aberto e leve para estender capacidades de agentes de IA. Cada skill é uma pasta com um arquivo `SKILL.md` contendo metadados e instruções que os agentes carregam sob demanda. Saiba mais em [agentskills.io](https://agentskills.io/what-are-skills.md).

## Plugin OpenAI: Deslop Writing

O [Deslop Writing](plugins/deslop-writing/README.md) reúne as skills `human-ai`
(inglês) e `humanizar` (PT-BR) em um plugin portátil para ChatGPT e Codex,
sem MCP ou avaliador externo.

```bash
codex plugin marketplace add fabricioctelles/skills --ref main
codex plugin add deslop-writing@skilldev-pro
```

Abra uma nova sessão após instalar e peça ao Deslop Writing para revisar seu texto.

## 🧠 Skills com Integração TypeSafe Jev

Quatro skills agora suportam integração opcional com [TypeSafe Jev](https://github.com/AugmentHCI/typesafe-jev) — um motor de julgamento que fornece avaliações de probabilidade calibradas (Score) e classificações categóricas (Noul) para critérios de avaliação subjetiva. Quando Jev está disponível, essas skills o usam para julgamentos de qualidade nuançados; quando indisponível, usam métodos heurísticos como fallback.

| Skill | Uso do Jev | Questões |
|-------|------------|----------|
| [humanizar](#-humanizar--humanizador-de-texto-ia-para-português-brasileiro--code-quality-and-review) | Severidade de padrões, qualidade de match de voz, confiança de reescrita | 8 Score + 12 Noul |
| [human-ai](#-human-ai--humanizador-de-texto-ia-para-inglês--code-quality-and-review) | Severidade de padrões, qualidade de match de voz, confiança de reescrita | 8 Score + 12 Noul |
| [slop-eval](#-slop-eval--avaliador-de-design-slop--code-quality-and-review) | Severidade de tells, qualidade de eixos, classificação de seções | 8 Score + 16 Noul |
| [agent-plugin-eval](#-agent-plugin-eval--product-verification) | Coerência de UX, clareza de documentação, design de schema, detecção de secrets | 7 Score + 19 Noul |

Cada skill inclui:
- `scripts/jev_questions.json` — definições de questões com requisitos de contexto
- `references/jev-integration.md` — padrões de integração e exemplos de código
- Protocolo de descoberta no SKILL.md — verificar `jev_available()` antes de usar

## Skills Disponíveis

### 💡 Startup Idea [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-startup-idea/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-startup-idea) · `data-fetching-and-analysis`
Analisa uma ideia de startup por três lentes ao mesmo tempo: Paul Graham (pressure test, founder-market fit, validação brutal), Dan Koe (monetização, oferta, distribuição, vendas) e Seth Godin (diferenciação, narrativa, menor audiência viável). Entrega pressure test, caminho de monetização, audiência mínima viável, teste de remarkability e plano de ação — não um canvas genérico.

**Quando usar:** validar uma ideia de startup, testar um modelo de negócio, definir o MVP, encontrar os primeiros clientes, desenhar o modelo de receita, planejar go-to-market, buscar product-market fit, ou qualquer variação de "tenho uma ideia".

📄 [Ver documentação completa](skills/startup-idea/SKILL.md)

---

### 🔍 GEO Optimization (Generative Engine Optimization) [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-geo-optimization/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-geo-optimization) · `code-quality-and-review`
Otimiza conteúdo digital e estratégias de marketing para Generative Engines (LLMs, AI agents) visando maximizar citações em respostas de IA.

**Quando usar:** melhorar visibilidade em respostas de IA (ChatGPT, Perplexity, Google AI Overview), medir citation rate, alinhar terminologia para LLMs, auditar páginas para IA, criar roundups e FAQs otimizadas.

**Melhorias na v1.1 (Mar 2026):**
- Princípios Orientadores e contexto de casos movidos para `references/guiding-principles.md`
- Linguagem em segunda pessoa corrigida para forma imperativa
- Adicionado comportamento padrão explícito (Full GEO Audit) quando nenhuma ação específica é solicitada
- Seção Edge Cases convertida em Checklist de Qualidade estruturado com checkboxes
- Description otimizada para maior concisão e acionabilidade (8 Mar)

📄 [Ver documentação completa](skills/geo-optimization/SKILL.md)

---

### 📰 Substack Expert [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-substack-expert/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-substack-expert) · `library-and-api-reference`
Especialista na plataforma Substack. Orienta formatação de posts, otimização SEO (títulos, slugs, meta descriptions), estratégias nativas de engajamento (Notes, Chat) e conversão para assinaturas pagas.

**Quando usar:** formatar e otimizar posts no Substack, melhorar SEO de newsletters (títulos, slugs, meta descriptions), crescer audiência com Notes e recomendações, converter leitores gratuitos em assinantes pagos, personalizar homepage e emails de boas-vindas.

**Melhorias na v1.1 (Mar 2026):**
- Removida seção Overview duplicada e artefato em português com code fence órfão
- Dicas de formatação movidas para `references/formatting-best-practices.md`
- Exemplos de Input/Output movidos para `references/seo-output-example.md`
- Adicionada tabela de Parâmetros com defaults para tópico, objetivo e idioma
- Adicionado passo explícito de Clarificação de Escopo para pedidos ambíguos
- Adicionado Checklist de Qualidade com 8 pontos de verificação pré-entrega

📄 [Ver documentação completa](skills/substack-expert/SKILL.md)

---

### ☁️ Pier Cloud API [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-pier-cloud/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-pier-cloud) · `library-and-api-reference`
Guia completo para consumir a API Pier Cloud (Lighthouse) com autenticação, gerenciamento de contextos, workspaces e visualizações de dados.

**Quando usar:** autenticar na Pier Cloud, listar contextos disponíveis (AWS, etc), gerenciar workspaces, acessar visualizações de análise de custos, executar scripts de FinOps.

**Melhorias na v1.1 (Mar 2026):**
- Descrição reescrita no formato de gatilho em terceira pessoa
- Seção Overview verbatim que duplicava a descrição removida
- Seção Pré-requisitos quebrada e incompleta corrigida e consolidada
- Linguagem em segunda pessoa convertida para forma imperativa
- Links de workflow limpos para delegar corretamente ao `references/REFERENCE.md`
- Adicionado Checklist de Qualidade

📄 [Ver documentação completa](skills/pier-cloud/SKILL.md)

---

### 🎨 Ultimate Design System Master [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-ultimate-design-system-master/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-ultimate-design-system-master) · `code-scaffolding-and-templates`
Gera entregáveis de design no nível Apple/Pentagram/frog/Vercel/Figma usando 10 prompts especializados com role-play. Cobre Design Systems, Brand Identity, UI/UX Patterns, Marketing Assets, Figma Specs, Design Critique, Trend Analysis, Accessibility Audit, Design-to-Code e Apresentações Executivas.

**Quando usar:** criar design system, construir identidade de marca, gerar padrões UI/UX, produzir assets de marketing, escrever specs para Figma, obter crítica de design, analisar tendências de design, rodar auditoria de acessibilidade, traduzir design para código, criar decks de apresentação.

**Melhorias na v2.1 (Mar 2026):**
- Descrição reescrita no formato de gatilho em terceira pessoa
- Questionário de Briefing com 18 perguntas movido para `references/briefing-questionnaire.md`
- Adicionado Checklist de Qualidade com 5 condições concretas de verificação
- Frase de introdução que duplicava a descrição do frontmatter removida

**Melhorias na v2.2 (8 Mar 2026):**
- Description reescrita com frases de acionamento que usuários realmente falam para melhor ativação da skill
- License Apache 2.0 adicionada ao metadata
- Conformidade 100% com Guia Oficial Anthropic para Agent Skills alcançada

📄 [Ver documentação completa](skills/ultimate-design-system-master/SKILL.md)

---

### 🗂️ Front-End Checklist _(movido)_

> **Esta skill foi aposentada.** O projeto original agora oferece 385 skills independentes (uma por regra) cobrindo HTML, CSS, JavaScript, Performance, Acessibilidade, SEO, Segurança, Imagens, Testing, Privacidade e Internacionalização — muito mais completo do que mantínhamos aqui.
>
> 👉 **Instale direto da fonte:** https://github.com/thedaviddias/Front-End-Checklist/tree/main/skills
>
> ```bash
> npx skills add frontendchecklist/skills
> ```

---

### 🚀 Coolify Operator[^coolify-grade] · `ci-cd-and-deployment`
Operador mestre do Coolify — plataforma self-hosted open-source de deployment (alternativa ao Heroku/Vercel/Netlify). Cobertura completa do CLI oficial com 100+ comandos para gerenciar aplicações, servidores, databases, serviços, GitHub Apps e integrações com cloud providers.

**Quando usar:** conectar em instâncias Coolify, criar/fazer deploy/restart/stop de aplicações, gerenciar variáveis de ambiente e storage, configurar backups de database, listar servidores e databases, monitorar logs de deployment, gerenciar múltiplos ambientes (dev/staging/prod), integrar com GitHub Apps, provisionar servidores na Hetzner/DigitalOcean/Vultr/Hostinger.

**Principais funcionalidades:**
- **Criação de aplicações** (5 métodos): repo público, GitHub App, deploy key, Dockerfile, imagem Docker
- **Gerenciamento de lifecycle**: start, stop, restart, delete, mover entre ambientes
- **Variáveis de ambiente**: listar, criar, atualizar, deletar, sync de arquivos .env
- **Gerenciamento de storage**: volumes persistentes, file mounts, directory mounts
- **Backups de database**: agendados com retenção S3/local, trigger sob demanda
- **Módulo de deploy**: deploy por UUID, nome, ou batch de múltiplos recursos
- **GitHub Apps**: criar integrações, listar repos e branches acessíveis
- **Services (one-click)**: WordPress, Ghost, n8n, e 50+ mais com sub-recursos
- **Infraestrutura**: destinations, cloud tokens (Hetzner/DO/Vultr/Hostinger), private keys, tags, logins em Docker registries, server roles
- **Restore e governança**: import de database (arquivo, upload, S3, caminho no servidor), audit log do time, secret managers Doppler/Infisical/Vault

**Novidades na v3.8 (18 Dez 2026):**
- Pin no coolify-cli v1.12.0 e revisão do Coolify até a v4.7.12
- Documentados os comandos da tag v1.12.0 do CLI (metrics/traffic, config as code com `coolify.json`, deploy de pasta estática, trusted publishing via OIDC no CI), marcados como dependentes de endpoints do Coolify v4.8.0-rc (não existem na v4.7.12)
- Adicionadas notas de segurança da v4.7.11 (checagens de acesso, secrets e valores locked escondidos, ability `deploy` em algumas mudanças de API, correção do `Restart` que desfazia rollback) e as CVEs críticas de dependências da v4.7.12; `references/pre-release.md` agora cobre o Coolify v4.8.0-rc.2

**Novidades na v3.6 (8 Dez 2026):**
- Revisadas as releases do Coolify v4.6.0 e v4.7.4–v4.7.10 (pin do CLI mantido: coolify-cli v1.11.0, ainda a última tag)
- Documentado que todo delete via API/MCP exige a ability `delete` (ou `root`) no token desde a v4.6.0; só `write` não basta
- Adicionadas notas de segurança da v4.7.x (PHP-FPM só no loopback e 403 do nginx, endurecimento do SSO e das variáveis em previews públicos, DNS do Pi-hole preso ao loopback, escopo das credenciais Git de preview de PR), mudanças de comportamento em previews e volumes do Compose, e os novos parâmetros de API `remove_resources_from_server`, `delete_backups` e `public_ipv4`/`public_ipv6`
- Novo `references/pre-release.md` para o Coolify v4.8.0-rc.1 e o `main` do coolify-cli sem tag — marcado como fora do caminho padrão

**Novidades na v3.4 (29 Out 2026):**
- Fixado no coolify-cli v1.11.0 e Coolify v4.5.3
- Adicionado `server hostinger catalog|data-centers|templates|ssh-keys|post-install-scripts` e `server hostinger create` (compra paga de VPS, com confirmação — nunca usar `--force` em automação)
- Documentado o mascaramento de campos sensíveis em `table`, `json` e `pretty`, com `-s` pra revelar; `context get` nunca imprime o token
- Adicionado `--provider hostinger` no gerenciamento de cloud tokens

**Novidades na v3.3 (28 Out 2026):**
- Revisado o Coolify v4.5.3: permissões de dados sensíveis, allow-list de IP do Cloudflare, mudança na remoção de serviços, retry em timeout
- Documentado `mcp enable|disable` do CLI, setup do endpoint MCP e permissões de token
- Adicionadas notas sobre variáveis de preview, correções de build, backups de update, beta de server patching e o security update do v4.4.7

**Novidades na v3.2 (19 Out 2026):**
- Fixado no coolify-cli v1.10.0 e Coolify v4.4.6
- Adicionado `app previews list/get/create/update/logs` (CRUD completo de preview deployments + logs de runtime)
- Adicionado `database import` e `service database import` (start/upload/status)
- Adicionado `audit list`, `integration-token create`, `app secret-manager set`
- Adicionado `server registry list/login/check/logout`, `server remove --force/--delete-from-provider`, `--server-role`
- Documentado o novo formato de `server get --resources` (lista plana de recursos)

**Novidades na v2.0 (15 Ago 2026):**
- Reescrita completa cobrindo 100% dos comandos do CLI oficial do Coolify
- Adicionado `app create` (5 variantes: public, github, deploy-key, dockerfile, dockerimage)
- Adicionado `app storage`, `app deployments`, `app previews`, `app tags`
- Adicionado `database create/backup/storage/env/tags` com gerenciamento completo de backups
- Adicionado `service create --list-types`, `service application`, `service database` sub-recursos
- Adicionado módulo `deploy uuid/name/batch` com `deploy list/get/cancel`
- Adicionado `github list/get/create/update/delete/repos/branches` para GitHub Apps
- Adicionado `projects`, `resources`, `tags`, `destinations`, `cloud-token`, `private-key`
- Adicionada seção de integração LLM/AI Agent com referências ao llms.txt
- Atualizado para coincidir com a documentação mais recente do CLI

**Atualizações recentes:** análise de vulnerabilidades de imagens pela API REST e fluxo de clonagem de aplicações vinculadas a GitLab App nas versões compatíveis do Coolify.

📄 [Ver documentação completa](skills/coolify-operator/SKILL.md)

[^coolify-grade]: O Skills Directory atribuiu **F (0/100)** após a análise automatizada sinalizar execução de instaladores remotos (`curl | bash`, `irm | iex`), referências a chaves privadas, exemplos de chamadas à API com token Bearer, comandos destrutivos e instalação de pacotes. Esses padrões não comprovam intenção maliciosa: os exemplos de API enviam credenciais ao host Coolify configurado, mas o scanner não consegue verificar esse destino. A execução de scripts remotos e os comandos destrutivos ainda oferecem riscos reais; revise-os antes de usar. Consulte a [análise](https://www.skillsdirectory.com/skills/fabricioctelles-coolify-operator) e a [metodologia de análise](https://www.skillsdirectory.com/security/methodology).

---

### 📄 Resume ATS Beater + LinkedIn Optimizer [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-resume-ats-beater/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-resume-ats-beater) · `code-scaffolding-and-templates`
Reescreve currículos para compatibilidade ATS e audita perfis LinkedIn para posicionamento profissional. Cobre otimização de CV para plataformas ATS brasileiras (Gupy, Vagas.com, PandaPé, Sólides) e auditoria LinkedIn com score heurístico, análise de SSI, fix prompts e mega-prompts de reescrita por LLM. Funciona para qualquer profissão especializada — não é exclusivo para devs.

**Quando usar:** otimizar currículo para ATS, auditar perfil LinkedIn (headline, about, experiências, SSI), adaptar CV para cargo/indústria alvo, gerar fix prompts por problema encontrado, alinhar CV e LinkedIn em modo unificado, fortalecer bullets com resultados mensuráveis. Integra com skill `humanizar` para seções narrativas.

**Melhorias na v2.0 (Jun 2026):**
- Adicionados `modo_linkedin` (auditoria completa com scoring) e `modo_unificado` (CV + LinkedIn com verificação de consistência)
- Auditoria LinkedIn: formato obrigatório de headline (Posição | Áreas | Ferramentas·), estrutura de about, bullets de experiência, idioma, skills, featured, SSI
- Sistema de score punitivo: 100 - (critical×15 + warning×6 + info×2)
- Análise SSI com 4 pilares, classificação por faixa e tips acionáveis
- Fix prompts por finding (prompts standalone para qualquer LLM)
- Mega-prompt para reescrita completa do perfil por LLM
- 18 presets de cargo: tecnologia, dados, marketing, finanças, engenharia, jurídico, vendas, RH, produto
- Integração com skill `humanizar` (escopo restrito a About/Resumo Profissional)
- 3 novos arquivos de referência: `auditoria-linkedin.md`, `ssi.md`, `presets-formatos.md`

📄 [Ver documentação completa](skills/resume-ats-beater/SKILL.md)

---

### 🤖 Agent Ready — Cloudflare Scanner [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-agent-ready-cloudflare/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-agent-ready-cloudflare) · `product-verification`
Audita qualquer website para prontidão de agentes de IA usando o scanner [isitagentready.com](https://isitagentready.com) da Cloudflare. Verifica 24 checks em 5 categorias (Discoverability, Content, Bot Access Control, API/Auth/MCP Discovery, Commerce), atribui um nível (0–5) e gera prompts de correção copy-paste para cada check que falha. Inclui 26 sub-skills de implementação cobrindo robots.txt, sitemap, Markdown for Agents, Search for Agents, Content Signals, MCP Server Card, A2A Agent Card, Agent Skills Index, OAuth, WebMCP e mais.

**Quando usar:** escanear site para prontidão de agentes, verificar score agent-ready, corrigir checks que falham, implementar MCP Server Card, adicionar Content Signals, publicar Agent Skills index, configurar Markdown for Agents, adicionar Search for Agents em `/.well-known/search`, escanear múltiplos domínios em batch, melhorar descoberta por agentes de IA.

**Novidades na v3.5 (18 Dez 2026):**
- Check Personal Agent Protocol (Poppy) sincronizado com o protocolo 1.0 (o draft 0.1 continua aceito): o vínculo do issuer agora usa `protected_resources` em vez de `poppy_domains`, e sem sign-in `/.well-known/oauth-protected-resource` deve devolver 404

**Novidades na v3.4 (7 Dez 2026):**
- Adicionado o check Search for Agents (`searchForAgents`): `GET /.well-known/search?q=` devolve resultados em Markdown
- O scanner oficial agora lista 24 checks; esta skill acompanha 26 sub-skills de implementação
- AP2 (`ap2`) continua na API de scan e no `enabledChecks`

📄 [Ver documentação completa](skills/agent-ready-cloudflare/README.md)

---

### ✅ DESIGN.md Validator [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-design-md-validator/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-design-md-validator) · `product-verification`
Valida arquivos DESIGN.md contra a [especificação oficial do Google](https://github.com/google-labs-code/design.md) usando o CLI `@google/design.md`. Funciona com arquivos locais e URLs remotas. Sempre usa `npx` para rodar a versão mais recente — nunca desatualizado. Acompanha a spec `db977b3` (tokens de motion, Voice & Content Strategy, referências externas `@`, tokens agrupados) como publicada no npm `@google/design.md` 0.5.0, e indica o que muda se você estiver preso na 0.4.0.

**Novidades na v1.6 (15 Dez 2026):**
- Sincronizada com o npm `@google/design.md` 0.5.0 (tag `326ec86`): motion, Voice & Content Strategy, referências externas `@` e grupos de typography agora estão no CLI publicado
- Documentadas as correções de export da 0.5.0: `css-vars` rejeita nomes de token que não são identificadores CSS, `css-tailwind` emite stacks de fonte como lista CSS, DTCG emite `alpha` da cor com `hex` de 6 dígitos

**Quando usar:** validar DESIGN.md contra a spec, checar contraste WCAG, encontrar referências de tokens quebradas, comparar duas versões de design system, exportar tokens para Tailwind v3/v4 ou W3C DTCG, auditar schema do frontmatter.

📄 [Ver documentação completa](skills/design-md-validator/SKILL.md)

---

### 🔁 Ralph Loop for Kiro Specs [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-ralph-loop-kiro-specs/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-ralph-loop-kiro-specs) · `code-scaffolding-and-templates`
Runner iterativo automatizado para desenvolvimento baseado em specs no [Kiro](https://kiro.dev). Encapsula o `kiro-cli` em um loop bash auto-corretivo que pega tasks de uma Kiro spec, implementa uma por vez, verifica contra critérios de saída e acumula correções e padrões de codebase entre iterações. Baseado em [ralph-loop-kiro-specs](https://github.com/mreferre/ralph-loop-kiro-specs) por [mreferre](https://github.com/mreferre).

**Quando usar:** automatizar implementação de tasks de Kiro specs, rodar kiro-cli em loop, levar uma spec até a conclusão através de iterações repetidas do agente, configurar ou fazer troubleshooting do workflow Ralph Loop, entender progress tracking, correções, padrões de codebase e o dashboard de resumo.

📄 [Ver documentação completa](skills/ralph-loop-kiro-specs/SKILL.md)

---

### 🏗️ Loop Architect — Coach de Design de Agent Loops [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-loop-architect/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-loop-architect) · `code-scaffolding-and-templates`
Projeta loops agenticos bem estruturados com coaching de boas práticas e gates de revisão cross-model antes de executá-los. Entrevista você, critica seu design contra rubrics internas, configura reviewers/judges, e emite artefatos portáveis (`loop.yaml`, `RUN_IN_SESSION.md`, `run-loop.py`). Integra nativamente com `/goal` e subagent review loops do Kiro CLI. Baseado em [Looper](https://github.com/ksimback/looper) por [Kevin Simback](https://github.com/ksimback).

**Quando usar:** projetar um agent loop, configurar um loop de self-review ou LLM-as-judge, construir um council multi-modelo, criar workflows iterativos com review gates, ou scaffoldar um processo orientado a `/goal` com verificação tipada e guardas de terminação.

📄 [Ver documentação completa](skills/loop-architect/SKILL.md)

---

### 👑 Pstack Skills — 22 Playbooks para Claude Code, Cursor e OpenCode [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-pstack-skill/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-pstack-skill) · `code-quality-and-review`
Porte autocontido do [pstack](https://github.com/cursor/plugins/tree/main/pstack) da Lauren Tan (`poteto-mode`) — 22 playbooks, 33 procedures, 24 princípios de engenharia. Sem instalar plugin, sem depender do Cursor. Roda no Claude Code, Cursor, Kiro e OpenCode. Um orquestrador que lê sua tarefa, escolhe o playbook certo (bug fix, feature, refactoring, perf, investigation, prototype, babysit, shipping, autonomous run, multi-phase plan), roteia para procedures embutidas (how, why, architect, arena, swarm, interrogate, unslop, tdd) e aplica princípios de engenharia com citações rastreáveis.

**Quando usar:** qualquer tarefa que exija rigor — mudanças de código não triviais, decisões de arquitetura, debug com disciplina de reprodução primeiro, reviews adversariais, babysitting e shipping de PRs, execuções autônomas longas — ou "poteto-mode", "work like poteto", "pstack". Funciona com um único modelo; painéis degradam para passes independentes em contexto fresco sem enfraquecer nenhum gate de verificação.

**Versão 1.9:** Nova procedure `reframe`: o vocabulário técnico do que você está construindo, termos emprestados de áreas vizinhas, cada fonte citada conferida e a sua descrição reescrita com eles. Nova procedure `no-prose`: transforma regras verificáveis da documentação para agentes em código, lints ou testes, e poda a prosa restante por ablação cega. O statechart agora compila provas Lean 4 em um grafo de dependências de lemas e uma árvore de prova, marcando `sorry`, passos com falha, código nativo e axiomas customizados. O Lean 4.34.1 vem de `LEAN_SYSROOT` ou do `PATH` e nunca é instalado automaticamente. O playbook Eval ganha pré-registro, braços de controle e controle negativo, ablação, `k >= 2` execuções e checagem de viés de posição e de verbosidade.

📄 [Ver documentação completa](skills/pstack-skill/README.md)

---

### ✍️ Humanizar — Humanizador de Texto IA para Português Brasileiro [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-humanizar-skills/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-humanizar-skills) · `code-quality-and-review`
Remove sinais de escrita mecânica de textos em português brasileiro e recupera ritmo, precisão e voz. Remove padrões de AI slop, restaura entropia semântica e injeta voz e personalidade. O objetivo é melhorar o texto, não enganar detector: nenhuma reescrita garante que uma ferramenta classificará o resultado como humano, e a skill trata pontuação de detector automático como critério inválido. Nasceu da skill `humanizer` em inglês mas evoluiu para algo muito mais completo — com 55+ padrões específicos do PT-BR que nenhuma outra fonte catalogou.

**Como nasceu:** Parti da skill [humanizer](https://github.com/blader/humanizer) em inglês por [@blader](https://github.com/blader) (baseada no artigo da Wikipedia "Signs of AI writing"), pesquisei o que torna texto de IA detectável especificamente em português brasileiro, descobri que existia *zero* material consolidado sobre padrões de IA em PT-BR, cataloguei 55+ padrões do zero (incluindo 10 exclusivos do português brasileiro como gerundismo, officialese e hedging estilo ENEM), incorporei o diretório [tropes.fyi](https://tropes.fyi) e o conceito de [ablação semântica](https://www.theregister.com/2026/02/16/semantic_ablation_ai_writing/) (The Register, 2026), e construí uma skill que não apenas remove padrões ruins — restaura a entropia que a IA arrancou.

**Por que é melhor para PT-BR que a original:**
- 55+ padrões vs 25 (incluindo 10 que só existem em português brasileiro)
- Restauração de entropia semântica com alertas explícitos (não só remoção)
- 6 presets de voz calibrados para contextos brasileiros (crônica, jornalístico, acadêmico, corporativo, rede social, WhatsApp)
- Exemplos culturalmente brasileiros, não traduções do inglês
- Preserva estrangeirismos naturalizados (feedback, deploy, churn) — combater purismo linguístico é em si um sinal de humanização
- Usa a tradição literária da *crônica* brasileira como padrão-ouro de escrita natural

**Quando usar:** humanizar texto PT-BR, remover AI slop, reescrever com voz, corrigir tom genérico/burocrático, revisar texto de outro agente, "tirar cara de IA", "dar vida ao texto".

**Melhorias na v1.2 (Jun 2026):**
- Adicionada detecção automática de tipo de documento com fallback (Passo 0.5) — seleciona o melhor preset de voz automaticamente
- Adicionado scoring pós-reescrita com 5 dimensões ponderadas (Passo 5.5) — gate de qualidade quantificável
- Adicionado loop iterativo com fallback de estratégia — retenta com abordagens diferentes quando score < 60
- Protocolo de loop compatível com skills de orquestração externas (ralph-wiggum, goal)
- Inspirado na skill [humanize-it](https://github.com/smallnest/goal-workflow/blob/master/skills/humanize-it/SKILL.md) de [@smallnest](https://github.com/smallnest)

**Novidades na v1.3 (Jul 2026):**
- Adicionado perfil de voz **📋 Português Simplificado** — escrita acessível inspirada no PorSimples (NILC/USP) e na Lei 15.263/2025 (Política Nacional de Linguagem Simples)
- 7 operações de simplificação sintática baseadas na pesquisa do PorSimples (divisão de sentenças, passiva→ativa, reordenação SVO, substituição de marcadores discursivos, remoção de apostos, simplificação lexical, explicitação de sujeitos)
- Novo arquivo de referência `references/padroes-portugues-simplificado.md` com ~50 substituições lexicais, métricas quantitativas do NILC-Metrix (ASL, TTR, complexidade sintática), 15 regras de escrita em 3 níveis de prioridade, e 4 domínios de aplicação (governo, saúde, tecnologia, educação)
- Integração com TRAVA FACTUAL: regras explícitas de quando NÃO simplificar (modalidade, causalidade, exceções)
- Agora são 10 perfis de voz (eram 9): Crônica, Jornalístico, Acadêmico, Corporativo Informal, Post de Rede Social, WhatsApp, Jurídico, Didático, **Português Simplificado** e Voz Neutra

**Novidades da v1.5 (set/2026):**
- 3 novos perfis de **consumo rápido** inspirados no projeto [Attention-Span](https://github.com/alexgreensh/attention-span): **➡️ Assertivo** (parágrafos curtos, setas, lead-in em negrito), **🔹 Enxuto** (só fatos, checklists, zero floreio) e **📊 Resumo** (compressão máxima para executivos apressados) — regras comuns adaptadas de [i-have-adhd](https://github.com/ayghri/i-have-adhd) (MIT)
- Novo arquivo `references/padroes-consumo-rapido.md` com formatação, regras de corte, integração com TRAVA FACTUAL e checklist de verificação
- Atualizado Passo 1 (detecção) com 3 novos sinais automáticos
- Atualizado Passo 3 (referências) com a nova referência de consumo rápido
- Atualizado Passo 5 (aplicação da voz) com Aplicar/Evitar para os 3 perfis
- Atualizado Passo 6 (guarda de falso positivo) com 6 exceções específicas: negrito em lead-in, setas, frases curtas, checklists, listas longas e parágrafos de uma linha
- Adicionada verificação de brevidade no Passo 7 (5 itens): proposições preservadas, warnings não removidos, escopo não generalizado, modalidade preservada, números exatos
- **TRAVA FACTUAL reforçada:** brevidade comprime *forma*, não *conteúdo* — nunca omitir warnings, números ou condições de escopo
- Agora são **13 perfis de voz** (eram 10)

**Novidades da v1.4 (ago/2026):**
- Novo **Passo 6 — guarda de falso positivo**, que roda antes da verificação final e *desmarca* sinais que não são IA: gramática impecável, prosa seca, registro jurídico ou acadêmico, travessão de diálogo, conectivo isolado, aspas curvas sozinhas, vírgula correta, ressalva com escopo, alternativa real. Inclui aviso explícito contra pontuação de detector automático, que erra mais contra quem é neurodivergente e quem não é falante nativo
- Nova lista de **marcas humanas para preservar** — contração (`pra`, `tá`, `cê`), regionalismo (`uai`, `oxe`, `tchê`), sentimento misto, autocorreção entre parênteses, gíria datada, variação no tamanho das frases. A skill não pode "consertar" isso por padronização
- Novo **`modo_criacao`** (escrita do zero): a lista de padrões vira filtro de saída, não conserto. Escrever direto e só depois varrer, começando pelos cinco padrões que respondem pela maior parte dos escorregões em texto novo
- Cinco padrões novos: fonte inventada (referência *específica* que não existe — nunca consertar, apenas marcar), eco do título, alternativa falsa rejeitada, documentação da versão anterior e máxima de camiseta
- Travessão recalibrado de peso 1 para **peso 2**, com varredura obrigatória por `—`, `–` e ` -- ` antes da entrega, e exceções explícitas (diálogo de ficção, amostra do autor)
- Suíte de regressão ampliada até T8 (preservação de marca humana e tratamento de fonte inventada)

**Créditos e fontes da `humanizar`:**

A guarda de falso positivo, a lista de marcas humanas, o modo de escrita do zero e cinco padrões foram incorporados de [PedroLLou/humanizador](https://github.com/PedroLLou/humanizador) (MIT), versão em português de [blader/humanizer](https://github.com/blader/humanizer) (MIT), que por sua vez parte de [Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing), do WikiProject AI Cleanup.

Fontes em português por trás dessas adaptações:

- Marcelo Sabbatini, ["Texto chocho: como identificar a escrita da IA?"](https://iaedpraxis101.substack.com/p/texto-chocho-como-identificar-a-escrita), IAEdPraxis — origem de "crucial" e "mergulhar" como marcadores em PT-BR, dos adjetivos genéricos, da vírgula de série e do ponto dentro das aspas
- Marina Semensato, ["Como saber se um texto foi feito por inteligência artificial?"](https://exame.com/tecnologia/examelab/como-saber-se-um-texto-foi-feito-por-inteligencia-artificial/), Exame — excesso de conectivo, conclusão que repete o texto, trios forçados e "não é X, é Y"
- [Inteligência artificial na Wikimedia](https://pt.wikipedia.org/wiki/Intelig%C3%AAncia_artificial_na_Wikimedia), Wikipédia em português — excesso de travessão, excesso de "além disso", material promocional, aspas curvas e referência inexistente
- Pew Research Center, ["How Much of the Internet Is Written With AI?"](https://www.pewresearch.org/data-labs/2026/08/20/how-much-of-the-internet-is-written-with-ai/) (2026) — mede o crescimento do travessão, da vírgula de série e do paralelismo negativo. **A amostra é só de páginas em inglês**, então serve como evidência do mecanismo, não do português

**Nível de confiança.** Nenhum padrão isolado prova origem artificial; o sinal está no acúmulo. Têm apoio direto em fonte publicada em português ou em medição divulgada: vocabulário de IA, paralelismo negativo ("não apenas X, mas Y"), travessão de aparte, emoji decorativo, aspas curvas, sobra de chatbot, conectivo empilhado, pontuação importada do inglês e fonte inventada. Os demais valem como heurística, não como prova.

O perfil **Português Simplificado** deriva suas operações do projeto PorSimples (NILC/USP) e das técnicas associadas à Lei 15.263/2025 (Política Nacional de Linguagem Simples).

📄 [Ver documentação completa](skills/humanizar/SKILL.md)

---

### 🌐 Human-AI — Humanizador de Texto IA para Inglês [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-human-ai-skills/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-human-ai-skills) · `code-quality-and-review`
Remove sinais de escrita mecânica de textos em inglês e recupera ritmo, precisão e voz. Combina detecção de padrões (43 padrões em 3 tiers), medição estatística de ritmo (burstiness, TTR, entropia) e injeção de voz em uma skill iterativa. Construída com base no RAID Benchmark (ACL 2024) e NeurIPS 2023. Mesmo posicionamento da `humanizar`: as métricas são proxies mensuráveis de ritmo natural, não um placar a ser vencido, e pontuação de detector nunca decide o que reescrever.

**Como nasceu:** Skill-irmã da `humanizar` (PT-BR), mas 100% trabalho original para inglês. Sintetiza o melhor de três skills open-source: [blader/humanizer](https://github.com/blader/humanizer) (10.6K stars, 29 padrões), [brandonwise/humanizer](https://github.com/brandonwise/humanizer) (filtro de 560 termos, sinais estatísticos), e [Aboudjem/humanizer-skill](https://github.com/Aboudjem/humanizer-skill) (43 padrões, P31-P43 descobertas de 2026). Vai além de todas adicionando: baselines empíricas calibradas por pesquisa, scoring iterativo com fallback de estratégia, 7 presets de voz, `scripts/measure.py` para métricas determinísticas, e o insight crítico de que trocar sinônimos não muda nada enquanto reestruturação estrutural muda — o estudo RAID mediu isso como queda de acurácia de detectores de 70.3% para 4.6%, o que é evidência sobre ritmo e arquitetura de frase, não uma meta em si.

**Por que é diferente das skills humanizer existentes:**
- 43 padrões (incluindo P31-P43, padrões emergentes de pesquisa comunitária 2026)
- Métricas com base em pesquisa: TTR humano 0.553 vs AI 0.455 (SSRN), burstiness +0.70 vs 0.00 (GPTZero)
- `scripts/measure.py` — cálculo determinístico de TTR/burstiness/entropia (zero dependências)
- 7 presets de voz calibrados para contextos em inglês (essay, journalistic, academic, corporate, social, casual, legal, instructional)
- Proibição de troca de sinônimos: Step 2 exige reestruturação completa da frase, não substituição de palavras
- 7 gotchas documentados de falhas reais de skills humanizer
- Loop iterativo com scoring (0-100) e tabela de fallback de estratégia
- Compõe com skills de loop externas (ralph-wiggum, goal)

**Quando usar:** humanize English text, remove AI slop, de-slop content, make text sound human, add voice, fix bland/generic tone, bypass AI detection, pass GPTZero/Originality.ai, review text from another agent, rewrite naturally.

📄 [Ver documentação completa](skills/human-ai/SKILL.md)

---

### 🔐 auth.md — Protocolo de Autenticação para Agentes [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-auth-md-skills/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-auth-md-skills) · `library-and-api-reference`
Gera, valida e explica arquivos [auth.md](https://auth-md.com) — o protocolo aberto que permite agentes de IA registrarem-se em serviços em nome de usuários sem formulários de signup. Suporta o fluxo Agent Verified (assertions de identidade ID-JAG via providers confiáveis como OpenAI, Anthropic, Cursor) e o fluxo User Claimed (registro baseado em OTP com entrypoints anonymous start ou email required). Estende o RFC 9728 (Protected Resource Metadata) com suporte a CIMD.

**Quando usar:** tornar sua app agent-ready publicando um `auth.md`, gerar Protected Resource Metadata e Authorization Server metadata com bloco `agent_auth`, validar um `auth.md` existente contra a spec do protocolo, implementar endpoints de registro de agentes (`/agent/auth`, `/agent/auth/claim`, `/agent/auth/revoke`), entender como o protocolo auth.md funciona, configurar verificação de ID-JAG e trust lists, configurar cerimônias de claim OTP.

📄 [Ver documentação completa](skills/auth-md/SKILL.md) | 🌐 [auth-md.com](https://auth-md.com)

---

### 📦 OKF — Open Knowledge Format [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-okf-open-knowledge-format/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-okf-open-knowledge-format) · `library-and-api-reference`
Cria, valida e enriquece bundles no [Open Knowledge Format](https://github.com/open-knowledge-format/open-knowledge-format/blob/527e81a/SPEC.md) — spec aberta (v0.3) que formaliza o pattern "LLM Wiki" num formato portável e interoperável para conhecimento organizacional. Arquivos Markdown com YAML frontmatter, consumíveis por qualquer agente IA sem SDK. Cobre proveniência, confiança (só eventos de verificação atuais), ciclo de vida (`status`, `superseded_by`, `stale_after`), computations atestadas e metadados do bundle. Inclui script bash de validação, guias de conversão (Notion, Obsidian, CSV) e integração com Google Cloud Knowledge Catalog via kcmd CLI/MCP. O desenvolvimento saiu do repositório [GoogleCloudPlatform/open-knowledge-format](https://github.com/GoogleCloudPlatform/open-knowledge-format), marcado como deprecated em 18/11/2026.

**Quando usar:** criar bundles OKF, validar conformidade, enriquecer conceitos com schema/sources/cross-links, converter conhecimento existente (exports Notion, vaults Obsidian, planilhas) para OKF, estruturar base de conhecimento para agentes IA, gerar index.md e log.md, enviar bundles para o Knowledge Catalog via kcmd.

📄 [Ver documentação completa](skills/okf-open-knowledge-format/SKILL.md) | 🌐 [okf.md](https://okf.md)

---

### 🌐 Website Spec _(movido)_

> **Esta skill foi aposentada.** O projeto original agora oferece uma skill mais completa com 140+ tópicos, atualizações live via MCP server, re-audits incrementais e integração com MDN — muito além do que mantínhamos aqui.
>
> 👉 **Use a skill oficial:** https://specification.website/.well-known/agent-skills/specification-website/SKILL.md
>
> MCP endpoint: `https://mcp.specification.website/mcp`

---

### 🔒 LGPD Check
> **Migrado** → Esta skill foi movida para [github.com/lgpd-app/skills](https://github.com/lgpd-app/skills)
Audita websites para conformidade com a LGPD brasileira (Lei 13.709/2018). Valida política de privacidade, consentimento de cookies, minimização de dados, transferência internacional, direitos do titular, scripts de terceiros e analytics. Gera relatório de conformidade com score e correções prioritárias. Totalmente em português.

**Quando usar:** auditar um site para conformidade LGPD, validar política de privacidade contra a lei brasileira, verificar implementação de consentimento de cookies, checar canais de direitos do titular, avaliar transferências internacionais de dados, revisar scripts de terceiros quanto a riscos de privacidade, gerar score de conformidade LGPD.

---

### 🔒 LGPD.md
> **Migrado** → Esta skill foi movida para [github.com/lgpd-app/skills](https://github.com/lgpd-app/skills)

Gera e valida arquivos `lgpd.md` — o padrão de declaração de conformidade com a LGPD.

---

### 📊 Skill Evaluation [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-skill-evaluation/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-skill-evaluation) · `code-quality-and-review`
Avalia qualquer skill de agente contra um framework combinado — best practices do Claude Code (Anthropic) + metodologia writing-great-skills do Matt Pocock — em 4 eixos (Trigger, Structure, Steering, Pruning). Produz um scorecard com evidências citadas (0–100), nota geral ponderada e modos de falha diagnosticados com correções priorizadas.

**v2.2 — Trigger Eval (empírico):** agora inclui um step de teste empírico de triggering inspirado na palestra de Philipp Schmid (Google DeepMind) ["Don't Ship Skills Without Evals"](https://www.youtube.com/watch?v=0vphxNt4wyk). Gera 5 prompts que deveriam triggerar + 5 que não deveriam, executa via sub-agentes independentes, e mede se a description da skill realmente causa invocação — conectando análise estática de qualidade com validação em runtime.

**Quando usar:** avaliar uma skill, dar nota para skill, auditar SKILL.md, comparar duas skills, scorecard de qualidade, verificar compliance com best practices, ou checar se uma skill está production-ready.

**18 critérios em 4 eixos:** Invocation design · Description quality · Steps vs. reference clarity · Branch-aware disclosure · Conciseness · Coherent scope · Leading words · Completion criteria · Gotchas · Grounded in expertise · Avoids railroading · No-ops · Single source of truth · Relevance & sediment + 4 condicionais (Setup flow · Memory · Scripts · Hooks)

**5 bonus patterns (medidos, sem impacto na nota):** Validation loops · Output templates · Procedures over declarations · Defaults over menus · Trace-checkable steering

**Diferença do [agentskills.io evals](https://agentskills.io/skill-creation/evaluating-skills) e [skill-creator benchmark](https://claude.com/blog/improving-skill-creator-test-measure-and-refine-agent-skills):**

| | Esta skill | agentskills.io evals | skill-creator benchmark |
|---|---|---|---|
| Avalia | Qualidade da **estrutura** + **trigger** empírico | Qualidade do **output** | Output + regressão + obsolescência |
| Método | Inspeção estática + trigger eval via sub-agentes | Test cases + grading | Comparação A/B cega + multi-agent |
| Quando | Está bem construída? Triggera corretamente? | Funciona? | Regrediu? Ainda necessária? |
| Saída | Scorecard + grade A-F + hit/leak rates de trigger | pass_rate, tokens, time | benchmark.json + veredito comparador |
| Plataforma | Qualquer agente | Qualquer agente | Claude Code only (plugin) |

Use em sequência: **skill-evaluation** (design review + teste de trigger) → **evals** (validação funcional) → **benchmark** (monitoramento contínuo).

📄 [Ver documentação completa](skills/skill-evaluation/SKILL.md)

---

### 🧹 Slop Eval — Avaliador de Slop em Design [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-slop-eval/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-slop-eval) · `code-quality-and-review`
Avalia objetivamente um design de UI/web contra [a lei anti-slop da pols.dev](https://pols.dev/slop.md): varre um catálogo de tells de slop com IDs em 6 famílias (cor & luz, tipografia, componentes, layout, motion, execução), checa 6 regras absolutas de execução e pontua 8 eixos ponderados — incluindo um eixo de Assinatura com peso 3x e gate rígido, para que uma página "limpa mas vazia" não se esconda atrás da contenção. Emite um Slop Report com Slop Index 0–100 e nota A–F. Todo achado segue **cite-or-cut**: sem evidência concreta (hex, nome de fonte, file:line, região do screenshot), o tell não entra.

**Como avalia:** URL viva (SOP de automação de browser: capturas full-page em dois viewports, passada de interação, crops com zoom), screenshots estáticos, código (varredura guiada por grep) ou export de Figma — o que não for observável é marcado Unverifiable, nunca inferido. Pontuação determinística via `scripts/score.py`, com gate de CI `--fail-below` para bloquear PRs pela qualidade do preview deploy.

**Quando usar:** avaliar slop de design, gerar relatório de slop, checar se um design parece genérico/gerado por IA, auditar landing page, revisão de-slop, comparar dois designs (antes/depois), acompanhar evolução do design ao longo do tempo.

**Novidades na v1.1.0 (Ago 2026):**
- **Section Ledger:** vereditos por seção (CLEAN/SUSPICIOUS/INFLATED/CRITICAL) com bandas de densidade de tells e recomendações de ação
- **Design Contexts:** avaliação context-aware para landing pages, dashboards SaaS, editorial e e-commerce — ajusta tells prioritários e tolerâncias por tipo de design
- **Sistema de Exclusões:** tags formalizadas `// BRIEF:`, `// DESIGN DECISION:`, `// CONTEXT:`, `// PREMIUM PAIR:` para documentar tells excluídos com trilha de auditoria
- **Tracking Mode:** análise de evolução temporal com tells resolvidos/introduzidos, regressões, métricas de velocidade e recomendações para próxima iteração
- **Guia Adding Soul:** guia orientado a prescrição para injetar personalidade em cada eixo — não só "remova tell X" mas "substitua por alternativa premium Y"
- **Quality Checklist expandido:** 25+ checks em 6 fases (pre-sweep, during-sweep, exclusão, post-sweep, relatório, self-audit) incluindo testes de portabilidade e defesa

**Companheiras:** método inspirado na [skill-evaluation](skills/skill-evaluation/SKILL.md); para texto (não design), quem faz o de-slop é a [human-ai](skills/human-ai/SKILL.md) e a [humanizar](skills/humanizar/SKILL.md).

📄 [Ver documentação completa](skills/slop-eval/SKILL.md)

---

### 🛡️ Security Specialist [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-security-specialist/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-security-specialist) · `runbooks`
Agente completo de segurança de aplicações — executa SAST (análise estática de código), DAST (testes dinâmicos contra apps rodando), threat modeling, triagem de vulnerabilidades, remediação e penetration testing. Combina revisão de código com testes ao vivo contra servidores dev locais ou targets de produção para correlação completa de evidências.

**Quando usar:** escanear repositório por segurança, revisar PR por vulnerabilidades, construir threat model, triar findings, corrigir bug de segurança, fazer pentest em app web, validar fix de segurança, exportar findings para GitHub/Jira/Linear, gerar relatório de segurança.

**Funcionalidades:**
- **SOP baseado em input**: path → SAST + DAST dev; path + URL → SAST + dev + prod; URL → DAST
- **12 steering workflows**: full-scan, diff-review, pentest, hunting, threat-model, attack-paths, discovery, triage, remediation, tracking, validation, reporting
- **Pipeline de 6 fases** (full-scan): Recon → Hunt → Validate → Report → Schema → Verify — com agentes paralelos e validação adversarial
- **9 attack classes**: Injection, Access Control, Resource/File, Cryptography, Business Logic, Feature Abuse, Chained Attacks, Wildcard, Obvious Things
- **Hunting methodology com 12 ângulos**: sad path, boundaries, component assumptions, wrong ordering, concurrency, parser disagreements, round-trip fidelity, config control, privilege tracing, leaked context, parameter overrides, unverified claims
- **Validação adversarial**: agentes separados tentam DISPROVAR findings (5 gates: exploitation, impact, baseline, mitigation, parser/runtime)
- **Structured JSON output**: findings.json validado contra JSON schema com trace (entrypoint→propagation→sink), conditions, execution, confidence
- **Schema validator**: script Node.js zero-deps (`validate-findings.cjs`) para integração CI
- **Multi-run additive coverage**: cada run targeta gaps dos runs anteriores; single run encontra ~50% do total
- **5 scripts utilitários**: SQLite scan DB, ranqueador de arquivos, finalizador de relatório, automação de pentest, validador de schema
- **Cascata de ferramentas**: nmap → python-nmap → socket; nikto → wapiti3 → header checks; gobuster → dirsearch → urllib
- **Correlação em 3 camadas**: finding no source → exploit no dev → confirmação no prod
- **Calibração de baseline dinâmico**: compara patterns contra aplicações comparáveis do mercado

**Arquitetura:**
```
security-specialist/
├── SKILL.md              (router + core principles + anti-patterns)
├── steering/             (12 workflow docs incluindo hunting methodology)
├── scripts/              (5 tools: Python + Node.js validator)
└── references/           (5 spec docs: finding format, report format, severity policy, artifacts, report-schema.json)
```

**Melhorias na v2.0 (Jun 2026):**
- Pipeline de auditoria de 6 fases com agentes paralelos (inspirado no Cloudflare security-audit-skill)
- Adicionado `steering/hunting.md` com 9 attack classes e hunting methodology de 12 ângulos
- Validação adversarial (Phase 3) e verificação independente (Phase 6)
- Adicionado `references/report-schema.json` para findings estruturados com trace, conditions, execution, confidence
- Adicionado `scripts/validate-findings.cjs` validador de schema zero-deps
- Estratégia de multi-run additive coverage
- 10 anti-patterns a evitar em auditorias de segurança
- Calibração de baseline dinâmico na severity policy
- Finding format dual: simples (SQLite) + estruturado (JSON pipeline)

📄 [Ver documentação completa](skills/security-specialist/SKILL.md)

---

### 🚀 Astro Sites Manager [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-astro-sites-manager/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-astro-sites-manager) · `ci-cd-and-deployment`
Skill completa para construir, migrar e manter projetos Astro v7. Cobre o ciclo completo: boas práticas, migração v6→v7 com plano estruturado, validação de breaking/deprecated patterns, dev server com AI (background mode, JSON logging), advanced routing com src/fetch.ts, route caching, Sätteri Markdown, compilador Rust, Starlight docs, Pagefind search, SEO, testes e deploy em 8+ plataformas incluindo Coolify.

**Quando usar:** construir sites Astro, atualizar para v7, deploy no Coolify/Vercel/Netlify/Cloudflare, validar breaking changes, configurar Starlight docs, configurar Pagefind search, usar background dev server como agente IA, configurar route caching.

**Destaques:**
- Integração com MCP Astro Docs (acesso à documentação em tempo real)
- 10 arquivos de referência cobrindo migração, validação, testes, deploy, Starlight e mais
- Guia de deploy no Coolify battle-tested com padrões de 17 projetos em produção
- Feature detection: features v7 ativam só quando disponíveis (seguro no v6)

📄 [Ver documentação completa](skills/astro-sites-manager/SKILL.md)

---

### 🔌 Agent Plugin Eval [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-agent-plugin-eval/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-agent-plugin-eval) · `product-verification`
Audita, pontua e compara repositórios contendo Agent Plugins portáveis contra a [especificação oficial Agent Plugins](https://agent-plugins.org). Produz um scorecard 0–100 com evidências citadas e gate de conformidade (PASS/PARTIAL/FAIL), identifica blockers de release e compara dois plugins lado a lado. Funciona com qualquer cliente de agente — avalia conformidade portável, não features específicas de clientes.

**Quando usar:** auditar repo de plugin, verificar conformidade de plugin.json ou mcp.json, validar Agent Skills incluídos, avaliar configurações de MCP server, produzir scorecard de plugin, identificar blockers de release, comparar dois agent plugins.

**Destaques:**
- Auditoria puramente estática (nunca executa código do plugin, MCP servers ou scripts)
- Rubric de 18 critérios em 4 eixos: Conformidade portável, Componentes & integração, Segurança & resiliência, Qualidade de produto
- Gates de conformidade: PASS (sem cap), PARTIAL (teto 59), FAIL (teto 39)
- Scoring determinístico via `scripts/score.py`
- Modo de comparação para avaliar dois plugins lado a lado
- Agnóstico de cliente: avalia contra spec portável, não features específicas de Codex/Claude/Cursor

📄 [Ver documentação completa](skills/agent-plugin-eval/SKILL.md)

---

### 💰 Revenue-Centric Design [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-revenue-centric-design/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-revenue-centric-design) · `runbooks`
Playbook de 134 princípios baseados em evidência para desenhar produtos SaaS e startups que convertem, retêm e monetizam — landing pages & CRO, onboarding/ativação, redução de churn, psicologia de pricing, ciência comportamental, disciplina de features, posicionamento/ICP, go-to-market e diferenciação na era da IA. Cada princípio nomeia seu mecanismo (efeito decoy, Zeigarnik, níveis de consciência de Schwartz…) e linka de volta ao post original. Inclui scripts de matemática de receita (sample size de A/B, churn→LTV, CAC por deal fechado), template de auditoria, memória por projeto (`rcd-log.md`) e guardrail hooks que fazem enforcement da licença.

**Como nasceu:** Richard ([@richardrx](https://x.com/richardrx), "Design for startups" — ex-Volkswagen, PayPal, IBM) publicou esses princípios em posts (134 princípios no catálogo atual) em português no X. [Helio Costa](https://github.com/heliocosta-dev) obteve a permissão do autor, extraiu os posts via API do X, traduziu para inglês e destilou tudo na skill original ([heliocosta-dev/revenue-centric-design](https://github.com/heliocosta-dev/revenue-centric-design)). Este repositório hospeda um derivado evoluído desse trabalho.

**Evolução medida com a [skill-evaluation](skills/skill-evaluation/SKILL.md):** a skill como baixada marcou **60/100 (B, na divisa com C)**; um passe de melhorias depois, **73/100 (B)**:

| Critério | antes | depois |
|---|---|---|
| Scripts & libraries | 0 | 75 |
| Seção de Gotchas | 35 | 88 |
| Escopo coerente | 55 | 72 |
| Progressive disclosure | 78 | 90 |
| Description para trigger | 78 | 90 |
| Peso no repo | 39 MB | 176 KB |

Depois da comparação, a skill ainda ganhou o template de auditoria, o log por projeto, compliance completo de licença e guardrails via hooks — cada item fechando um finding que o scorecard havia priorizado. É exatamente o loop para o qual a skill-evaluation foi construída: **avaliar → corrigir os top findings → reavaliar → comparar.**

**Quando usar:** melhorar conversão de landing page, corrigir ativação/onboarding, reduzir churn, desenhar tabelas de pricing e upgrade paths, afiar ICP/posicionamento, aplicar mecanismos de ciência comportamental, validar rigor de A/B tests, diferenciar na era da IA.

**⚠️ Licença:** source-available, **não** Apache 2.0 — atribuição ao @richardrx obrigatória, e **uso em apostas/cassino/gambling é proibido** (com enforcement em runtime via hooks embutidos). Veja a [LICENSE da skill](skills/revenue-centric-design/LICENSE).

📄 [Ver documentação completa](skills/revenue-centric-design/SKILL.md)

---

### 🎬 Motion Ad [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-motion-ad/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-motion-ad) · `code-scaffolding-and-templates`
Produz um anúncio em motion graphics — um spot de 15s para Facebook/Instagram/TikTok — como MP4 renderizado. Pesquisa a landing page de destino para que toda afirmação na tela corresponda a ela, extrai imagens reais do produto do site no ar, anima uma única timeline GSAP pausada em uma página HTML e renderiza frame a frame com Playwright + ffmpeg. Traz um anúncio 4:5 de 15s já pronto como template (hook + celular → revelação antes/depois com feixe de scan → parede 3D de outputs → carrossel de showcases + prova social → end card com CTA), em que todo o conteúdo de marca e produto vive em um único objeto `CONFIG`.

**Quando usar:** criar um vídeo-anúncio, promo video ou ad animado, produzir criativo em vídeo para Meta/TikTok/Reels, gerar a versão 9:16 ou 1:1 de um spot, ou re-renderizar um anúncio anterior com outro hook, hero ou CTA.

**Destaques:**
- **Precisão de frame, não gravação de tela** — o `render.cjs` busca a timeline pausada a cada frame, então re-renders são determinísticos
- **Afirmações verificadas contra a landing page** — preços, contagens e "grátis" precisam existir na página de destino
- **Somente assets reais** — extrai a própria imagery do produto; nada inventado, e `proof: null` remove a linha de prova social quando não há número real
- **Reescreve beats, não constrói do zero** — `references/template-map.md` mapeia cada campo do `CONFIG`, id do DOM e constante de geometria, com recipes para cortar beat, adicionar beat e re-layout para 9:16, 1:1 ou 2×
- **Loop de review embutido** — o contact sheet junta assets e stills em um único JPG, então uma passada inteira é conferida em uma leitura só

**⚠️ Licença:** [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) — **não** é Apache 2.0. Criada por [danny.md](https://www.danny.md/skills/motion-ad): livre para usar e remixar, **não para vender**. Esta cópia adiciona metadata padrão do repo, resolução portátil do caminho da skill, preflight e `references/template-map.md`.

📄 [Ver documentação completa](skills/motion-ad/SKILL.md)

---

> **Skills revisadas em março de 2026** seguindo o padrão Anthropic para estrutura e qualidade de Agent Skills.
> Fonte: [Improving Skill Creator: Test, Measure and Refine Agent Skills](https://claude.com/blog/improving-skill-creator-test-measure-and-refine-agent-skills)

## Instalacao

Voce pode instalar estas skills usando qualquer instalador compativel ou manualmente. Abaixo estao as opcoes mais populares.

### Via [Skills.sh](https://skills.sh/docs)

```bash
npx skills add https://github.com/fabricioctelles/skills
```

Ou instale uma skill especifica:

```bash
npx skills add https://github.com/fabricioctelles/skills -s startup-idea
npx skills add https://github.com/fabricioctelles/skills -s revenue-centric-design
npx skills add https://github.com/fabricioctelles/skills -s geo-optimization
npx skills add https://github.com/fabricioctelles/skills -s substack-expert
npx skills add https://github.com/fabricioctelles/skills -s humanizar
npx skills add https://github.com/fabricioctelles/skills -s human-ai
npx skills add https://github.com/fabricioctelles/skills -s pier-cloud
npx skills add https://github.com/fabricioctelles/skills -s coolify-operator
npx skills add https://github.com/fabricioctelles/skills -s astro-sites-manager
npx skills add https://github.com/fabricioctelles/skills -s security-specialist
npx skills add https://github.com/fabricioctelles/skills -s ultimate-design-system-master
npx skills add https://github.com/fabricioctelles/skills -s design-md-validator
npx skills add https://github.com/fabricioctelles/skills -s skill-evaluation
npx skills add https://github.com/fabricioctelles/skills -s slop-eval
npx skills add https://github.com/fabricioctelles/skills -s agent-plugin-eval
npx skills add https://github.com/fabricioctelles/skills -s agent-ready-cloudflare
npx skills add https://github.com/fabricioctelles/skills -s auth-md
npx skills add https://github.com/fabricioctelles/skills -s pstack-skill
npx skills add https://github.com/fabricioctelles/skills -s okf-open-knowledge-format
npx skills add https://github.com/fabricioctelles/skills -s ralph-loop-kiro-specs
npx skills add https://github.com/fabricioctelles/skills -s loop-architect
npx skills add https://github.com/fabricioctelles/skills -s resume-ats-beater
```

### Via [SkillKit](https://github.com/rohitg00/skillkit)

Gerenciador de pacotes para skills, com tradução entre agentes. Roda sem instalar nada:

```bash
npx skillkit add fabricioctelles/skills
```

Ou instale a CLI globalmente:

```bash
npm install -g skillkit                    # completo
npm install -g skillkit --omit=optional    # slim, ~75% menor, sem addons nativos

skillkit install fabricioctelles/skills
```

Instale para agentes específicos (46 suportados, incluindo Claude Code, Cursor, Codex, Gemini CLI, Windsurf, Copilot, OpenCode, Kiro):

```bash
skillkit install fabricioctelles/skills --agent claude-code,cursor
```

**Tradução entre agentes** — reescreve a skill no formato de outro agente:

```bash
skillkit translate humanizar --to cursor
skillkit translate --all --to windsurf,codex
skillkit translate slop-eval --to copilot --dry-run
```

O `skillkit recommend` sugere skills a partir do stack do projeto, e o `skillkit ui` abre uma TUI interativa.

### Via [Agent Skills CLI](https://www.agentskills.in/docs)

```bash
npm install -g agent-skills-cli
```

Depois instale as skills:

```bash
skills add https://github.com/fabricioctelles/skills
```

Ou use sem instalar globalmente:

```bash
npx agent-skills-cli install https://github.com/fabricioctelles/skills
```

### Instalacao Manual

1. Clone este repositorio:
```bash
git clone https://github.com/fabricioctelles/skills.git
```

2. Copie a pasta da skill desejada para o diretorio de skills do seu agente:
```bash
# Exemplo para Cursor
cp -r skills/geo-optimization .cursor/skills/
cp -r skills/substack-expert .cursor/skills/
cp -r skills/pier-cloud .cursor/skills/
cp -r skills/ultimate-design-system-master .cursor/skills/
cp -r skills/resume-ats-beater .cursor/skills/
cp -r skills/coolify-operator .cursor/skills/
cp -r skills/agent-ready-cloudflare .cursor/skills/
cp -r skills/ralph-loop-kiro-specs .cursor/skills/
cp -r skills/loop-architect .cursor/skills/
cp -r skills/humanizar .cursor/skills/
cp -r skills/auth-md .cursor/skills/
cp -r skills/agent-plugin-eval .cursor/skills/

# Exemplo para Claude Code
cp -r skills/geo-optimization .claude/skills/
cp -r skills/substack-expert .claude/skills/
cp -r skills/pier-cloud .claude/skills/
cp -r skills/ultimate-design-system-master .claude/skills/
cp -r skills/resume-ats-beater .claude/skills/
cp -r skills/coolify-operator .claude/skills/
cp -r skills/agent-ready-cloudflare .claude/skills/
cp -r skills/ralph-loop-kiro-specs .claude/skills/
cp -r skills/loop-architect .claude/skills/
cp -r skills/humanizar .claude/skills/
cp -r skills/auth-md .claude/skills/
cp -r skills/agent-plugin-eval .claude/skills/

# Exemplo para Kiro
cp -r skills/geo-optimization .kiro/skills/
cp -r skills/substack-expert .kiro/skills/
cp -r skills/pier-cloud .kiro/skills/
cp -r skills/ultimate-design-system-master .kiro/skills/
cp -r skills/resume-ats-beater .kiro/skills/
cp -r skills/coolify-operator .kiro/skills/
cp -r skills/agent-ready-cloudflare .kiro/skills/
cp -r skills/ralph-loop-kiro-specs .kiro/skills/
cp -r skills/loop-architect .kiro/skills/
cp -r skills/humanizar .kiro/skills/
cp -r skills/auth-md .kiro/skills/
cp -r skills/agent-plugin-eval .kiro/skills/
```

O formato Agent Skills e universal e funciona com qualquer agente compativel. Veja a [especificacao oficial](https://agentskills.io/specification.md) para detalhes.

## Estrutura do Repositório

```
skills/
├── startup-idea/
│   ├── SKILL.md
│   └── evals/    # 3 lentes: Graham, Koe, Godin
├── revenue-centric-design/
│   ├── SKILL.md
│   ├── references/  # 134 princípios + template de saída da auditoria
│   └── scripts/     # matemática de receita: amostra de A/B, churn para LTV, CAC
├── geo-optimization/
│   ├── SKILL.md
│   └── references/  # princípios norteadores e estudos de caso
├── substack-expert/
│   ├── SKILL.md
│   └── references/  # boas práticas de formatação, exemplo de saída SEO
├── humanizar/
│   ├── SKILL.md
│   └── references/  # 55+ padrões de IA específicos do português brasileiro (7 arquivos)
├── human-ai/
│   ├── SKILL.md
│   ├── references/  # 43 padrões em inglês, baselines empíricas
│   └── scripts/     # measure.py — métricas determinísticas
├── pier-cloud/
│   ├── SKILL.md
│   ├── scripts/     # scripts Python para consumo da API
│   └── references/  # referência da API, guia de troubleshooting
├── coolify-operator/
│   ├── SKILL.md
│   ├── references/  # notas de pré-release (Coolify v4.8 RC)
│   └── evals/    # 15 cenários de teste
├── astro-sites-manager/
│   ├── SKILL.md
│   └── references/  # migração Astro v7, roteamento, alvos de deploy
├── security-specialist/
│   ├── SKILL.md
│   ├── steering/    # 12 documentos de workflow, incluindo metodologia de hunting
│   ├── scripts/     # 5 ferramentas: validador em Python + Node.js
│   └── references/  # 5 specs: formato de finding/report, política de severidade
├── ultimate-design-system-master/
│   ├── SKILL.md
│   └── references/  # questionário de briefing, 10 arquivos de prompt especializados
├── design-md-validator/
│   ├── SKILL.md
│   └── references/  # spec DESIGN.md do Google, regras de lint, formatos de export
├── skill-evaluation/
│   ├── SKILL.md
│   ├── references/  # 18 critérios em 4 eixos, template de scorecard
│   └── scripts/     # runner do trigger eval
├── slop-eval/
│   ├── SKILL.md
│   ├── references/  # 8 eixos da lei anti-slop
│   └── scripts/     # calculadora do Slop Index
├── agent-plugin-eval/
│   ├── SKILL.md
│   ├── agents/      # agente padrão de avaliação
│   ├── references/  # checklist da spec, rubric de 18 critérios, template de saída
│   └── scripts/     # score.py + inspect_plugin.py (auditoria estática)
├── agent-ready-cloudflare/
│   ├── README.md   # documentação legível com exemplos
│   ├── SKILL.md    # skill principal (docs da API, fluxo operacional, templates de prompt)
│   └── */SKILL.md  # 26 sub-skills de implementação (robots-txt, mcp-server-card, etc.)
├── auth-md/
│   ├── SKILL.md
│   └── references/  # template do protocolo, regras de validação, schema de metadata, exemplo, guia de implementação
├── pstack-skill/
│   ├── README.md        # guia legível: instalação, casos de uso, papéis de modelo
│   ├── SKILL.md         # o orquestrador (router de playbooks, índice de princípios, regras de autonomia)
│   ├── UPSTREAM_COMMIT  # referência upstream já revisada
│   ├── worker.md        # regras que todo agente delegado lê primeiro
│   ├── playbooks/       # 22 workflows passo a passo copiados verbatim para todolists
│   ├── references/      # 24 princípios, 33 procedures embutidas, adaptadores e revisão upstream
│   └── scripts/         # compilador statechart, log, audit e verificador upstream
├── okf-open-knowledge-format/
│   ├── SKILL.md
│   ├── references/  # spec OKF v0.3 (v0.2 e v0.1 como legado), anatomia do bundle, regras de enriquecimento
│   └── scripts/     # validate.sh — validador de bundle
├── ralph-loop-kiro-specs/
│   ├── SKILL.md
│   ├── scripts/     # script bash do loop runner
│   └── references/  # template de prompt do agente Ralph
├── loop-architect/
│   ├── SKILL.md     # coach de design de loops (adaptado do Looper, de ksimback)
│   ├── scripts/     # compilador e detecção de modelo
│   ├── templates/   # runner portável em Python
│   ├── references/  # rubrics (goal, verification, council, control)
│   ├── schemas/     # JSON schema do loop.yaml
│   └── examples/    # exemplo de ai-workflow-mapping
└── resume-ats-beater/
    ├── SKILL.md
    └── references/  # templates de diagnóstico, estrutura de saída
```

## Autor

Criado por [ft.ia.br](https://ft.ia.br)

## References

- [Lessons from building Claude Code: How we use skills](https://claude.com/blog/lessons-from-building-claude-code-how-we-use-skills) — Framework de categorias de skills da Anthropic (9 tipos)
- [Best practices for skill creators](https://agentskills.io/skill-creation/best-practices) — Guia de escrita da spec Agent Skills
- [Evaluating skill output quality](https://agentskills.io/skill-creation/evaluating-skills) — Iteração com evals, test cases e benchmarks

## Licenca

Apache 2.0 — veja [LICENSE](LICENSE) para detalhes — **exceto quando o diretório de uma skill contém seu próprio arquivo LICENSE, que passa a reger aquela skill.**

⚠️ **Exceção:** [`skills/revenue-centric-design/`](skills/revenue-centric-design/LICENSE) é **source-available, não open-source**. As ideias são propriedade intelectual do Richard ([@richardrx](https://x.com/richardrx)), usadas com permissão, e **não podem ser usadas em produtos de apostas, cassino ou gambling**. Essa restrição sobrevive a qualquer cópia ou derivado e não é dispensada pela licença Apache 2.0 deste repositório.

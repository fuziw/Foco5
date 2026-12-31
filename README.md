<p align="center">
  <img src="./assets/foco5_banner_horizontal.jpg" alt="Foco5 — Planejamento de Estudos" width="100%" />
</p>

<h1 align="center">Foco5</h1>

<p align="center">
  <strong>Planejador Acadêmico Inteligente — Modo UNICAMP (Média 5,0 + 75%) &amp; Modo USP (Média 5,0 + 70%)</strong>
</p>

<p align="center">
  <a href="https://fuziw.github.io/Foco5/">
    <img src="https://img.shields.io/badge/Acessar%20Site-GitHub%20Pages-06b6d4?style=for-the-badge&logo=github" alt="Acessar Foco5" />
  </a>
  <img src="https://img.shields.io/badge/UNICAMP-5%2C0%20%2B%2075%25-10b981?style=for-the-badge" alt="Regras UNICAMP" />
  <img src="https://img.shields.io/badge/USP-5%2C0%20%2B%2070%25-38bdf8?style=for-the-badge" alt="Regras USP" />
  <img src="https://img.shields.io/badge/Sync-Supabase%20%2B%20LocalStorage-09090b?style=for-the-badge" alt="Supabase + LocalStorage" />
</p>

---

## Sobre o Foco5

O **Foco5** é um aplicativo web em arquivo único (`index.html`) com identidade visual **Obsidian Glass & Blueprint** (modo escuro padrão + modo claro), projetado para estudantes universitários organizarem seu semestre com precisão matemática, privacidade total (dados salvos apenas no navegador) e foco inteligente.

🔗 **Acesse agora:** [https://fuziw.github.io/Foco5/](https://fuziw.github.io/Foco5/)

---

## Funcionalidades

- **Visão Geral (Bento Dashboard):** radar em tempo real (*Agora / Próximo Evento*), anel de *Saúde do Semestre*, ritmo semanal (Seg–Dom), contagem regressiva da próxima prova, CR parcial ponderado e tarefas prioritárias.
- **Gráficos & Plots interativos (D3.js):**
  1. Ranking Empilhado de **CD Efetivo** & Horas/Semana;
  2. Matriz Estratégica (**Dificuldade × Exigência**);
  3. Divisão por **Bloco Estratégico** (*Crítico*, *Volume*, *Gestão*);
  4. Carga Diária (**Aulas Fixas vs. Estudo Extraclasse**);
  5. Radar Comparativo (`C, D, E, A`) entre disciplinas e média do semestre.
- **Cronograma (Aulas + Estudos):** visão em **Grade Horária (08h–23h)** com linha luminosa do horário atual ou **Lista por Dia**, filtros rápidos e integração direta com o Pomodoro.
- **Coeficiente de Dedicação (CD) & Prioridade Dinâmica:**
  - Calcula o **CD Base** a partir de Carga (`C`), Dificuldade (`D`), Exigência (`E`) e Atenção (`A`).
  - **Priorização Dinâmica por Aproveitamento:** matérias com média parcial abaixo de `5,0` (ou na faixa de atenção `5,0–6,9`) recebem reforço automático no **CD Efetivo**, subindo no ranking e rebalanceando as metas semanais de estudo.
- **Escolha Inicial (UNICAMP ou USP) + Configurações:** no primeiro acesso, você escolhe o modelo da sua universidade e ele fica salvo permanentemente (sem poluir a tela), podendo ser alterado depois apenas em **Configurações**:
  - **UNICAMP:** Média final `≥ 5,0`, frequência mínima `75%` (teto de `25%` de faltas), dispensa de exame configurável (`5,0–7,0`) e simulador de **Exame Final** (`MF = (MS + E) / 2 ≥ 5,0`).
  - **USP:** Média final `≥ 5,0`, frequência mínima `70%` (teto de `30%` de faltas), aprovação direta com `MS ≥ 5,0` e simulador de **Recuperação** (`MF = (MS + Rec) / 2 ≥ 5,0` para `3,0 ≤ MS < 5,0`).
- **Notas & Médias + Controle de Presença:** calculadora de média ponderada, **CR Parcial Ponderado por Créditos**, simulador *"Quanto preciso tirar?"*, carga horária semestral (`créditos × 15h`), marcador visual dinâmico (`75%` ou `70%`) e saldo exato de aulas que ainda podem ser faltadas.
- **Timer Pomodoro + Som Ambiente:** modos de `25 / 45 / 50 min` + pausas, registro automático na matéria selecionada, **mini-player flutuante** ao trocar de aba e gerador de **Ruído Marrom** e **Chuva Suave** 100% via Web Audio API.
- **Command Palette (`Ctrl + K` / `⌘K`):** busca rápida para navegar entre abas, disciplinas e ações.
- **Sincronização na Nuvem (Supabase):** sincronize automaticamente entre celular e computador usando sua própria conta gratuita no Supabase, com autenticação por e-mail/senha e isolamento total por **Row Level Security (RLS)**.
- **Privacidade & Backup JSON:** o repositório público não contém dados pessoais. Seus dados ficam salvos no `localStorage` do seu dispositivo e podem ser exportados/importados a qualquer momento via arquivo `.json`.

---

## Como ativar a Sincronização no Supabase

1. Crie um projeto gratuito em [supabase.com](https://supabase.com).
2. No menu **SQL Editor** do Supabase, cole e execute o conteúdo do arquivo [`supabase_schema.sql`](./supabase_schema.sql) (cria a tabela `foco5_states` com **Row Level Security** ativo).
3. Em **Project Settings → API**, copie a **Project URL** e a chave pública **Publishable / Anon Key** *(nunca use a `service_role`)*.
4. No **Foco5**, clique em **Supabase: Local** no menu lateral (ou no ícone de nuvem no celular), cole a URL e a chave pública, salve e crie sua conta/faça login.

*(Dica: se quiser que o seu link no GitHub Pages já abra conectado ao seu projeto Supabase sem precisar colar a URL em cada aparelho, basta preencher `DEFAULT_SUPABASE_URL` e `DEFAULT_SUPABASE_ANON_KEY` no `index.html`.)*

---

## Estrutura do Repositório

```text
Foco5/
├── index.html                        # Aplicação completa (HTML + CSS + JS + D3.js + Supabase)
├── foco5_logo.png                    # Logo oficial e favicon
├── assets/
│   ├── foco5_banner_horizontal.jpg   # Banner horizontal (README e Open Graph)
│   └── foco5_banner_centered.jpg     # Banner centralizado (divulgação / destaque)
├── supabase_schema.sql               # Script SQL da tabela + políticas RLS para o Supabase
└── README.md                         # Documentação do projeto
```

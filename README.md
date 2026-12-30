<p align="center">
  <img src="./foco5_logo.svg" alt="Foco5 Logo" width="112" height="112" />
</p>

<h1 align="center">Foco5</h1>

<p align="center">
  <strong>Planejador Acadêmico Inteligente — Regras UNICAMP (Média 5,0 + 75% de Presença) &amp; Coeficiente de Dedicação Dinâmico</strong>
</p>

<p align="center">
  <a href="https://fuziw.github.io/Foco5/">
    <img src="https://img.shields.io/badge/Acessar%20Site-GitHub%20Pages-06b6d4?style=for-the-badge&logo=github" alt="Acessar Foco5" />
  </a>
  <img src="https://img.shields.io/badge/UNICAMP-Média%205%2C0%20%2B%2075%25-10b981?style=for-the-badge" alt="Regras UNICAMP" />
  <img src="https://img.shields.io/badge/Zero%20Backend-100%25%20LocalStorage-09090b?style=for-the-badge" alt="100% Local" />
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
- **Notas & Médias (Modelo UNICAMP — RGCG):**
  - Calculadora de média ponderada por disciplina (aceita qualquer escala de pesos);
  - Cálculo de **CR Parcial Ponderado por Créditos**;
  - Simulador *"Quanto preciso tirar?"* para média `5,0` e dispensa de exame (`5,0` a `7,0`);
  - Simulador e registro de **Exame Final** (`MF = (MS + E) / 2 ≥ 5,0`) com alerta de reprovação por falta.
- **Controle de Presença (75% UNICAMP):** calcula a carga horária semestral (`créditos × 15h`), exibe marcador visual de `75%` e informa exatamente quantas horas e aulas inteiras você ainda pode faltar, com suporte a controles manuais extras.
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
├── index.html          # Aplicação completa (HTML + CSS + JS + D3.js + Supabase)
├── foco5_logo.svg      # Logo vetorial oficial e favicon
├── supabase_schema.sql # Script SQL da tabela + políticas RLS para o Supabase
└── README.md           # Documentação do projeto
```

# Regras da Fundacao

Estas regras valem para qualquer agente que atue sobre produtos Fritz.

## Nao alterar a fundacao por demanda local

Se um app derivado precisar de algo novo:
- primeiro tente resolver dentro do app derivado;
- se a necessidade for transversal, registre proposta para evolucao da fundacao;
- nao reestruture componentes-base para atender um unico caso.

## Preservar identidade Fritz

Deve permanecer consistente entre apps:
- logo Fritz;
- tela de carregamento padrao;
- barra lateral no mesmo conceito visual;
- dashboard com tiles e acesso modular;
- tom visual e padrao de layout;
- componentes da fritz-ui-lib.

## Base generica, nao operacional

Nao coloque na fundacao:
- scripts ETL;
- jobs recorrentes de negocio;
- tabelas especializadas por integracao;
- conteudo, textos e modulos que descrevam apenas um setor.

## Mudancas aceitas na fundacao

Aceitaveis somente quando forem claramente transversais:
- correcoes estruturais;
- melhora de extensibilidade;
- componentes genericos reutilizaveis;
- documentacao de derivacao;
- contratos tecnicos para novos modulos;
- novos componentes para fritz-ui-lib.

## Hierarquia de autoridade

1. `meta/policy-rules.yaml` — regras de plataforma (mais alta)
2. `docs/DESIGN_SYSTEM.md` — contrato visual
3. `docs/LOCKED_UI_CHROME.md` — elementos bloqueados
4. `CLAUDE.md` do produto — regras especificas
5. Instrucao direta do usuario — pode sobrescrever qualquer nivel com aprovacao explicita

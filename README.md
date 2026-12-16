# Meu Universo

Aplicativo pessoal de organização, rotina e produtividade.

## Backend Supabase
- Projeto: https://lmquarqytmojjbwiidkb.supabase.co
- Tabela: `public.user_data`
- Segurança: Row Level Security (RLS), com políticas para cada usuário acessar somente o próprio registro.
- Arquivo de esquema: [supabase-schema.sql](./supabase-schema.sql)

**Chave de frontend:** usar somente a chave publicável do Supabase. Nunca colocar `service_role`, secret keys, senhas ou tokens neste repositório público.

## Publicação
Este repositório guarda o código-fonte. Como o aplicativo usa autenticação, não publicar o formulário de senha no GitHub Pages. A hospedagem final deverá ser HTTPS e compatível com autenticação, em uma opção gratuita.

## Plano de custos
Manter GitHub e Supabase nos planos gratuitos. Não ativar upgrades, add-ons ou serviços pagos.

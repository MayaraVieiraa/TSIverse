# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

## [1.0.0] - 2026-05-28

### Adicionado

- Projeto Flutter completo com suporte para iOS, Android e Web
- 7 telas principais: Home, Explore, Library, Create, Profile, Reader, ArticleDetail
- Sistema de state management com GetX
- Roteamento com Go Router
- 6 artigos de exemplo com dados mock
- Tema claro/escuro com persistência
- Busca e filtros de artigos em tempo real
- Sistema de favoritos com persistência
- Leitor de artigos com suporte a Markdown
- Editor de artigos com múltiplos capítulos
- Perfil de usuário com estatísticas
- Autenticação mock (pronto para integração real)
- Componentes reutilizáveis (ArticleCard, AppDrawer)
- Documentação completa (README, Setup Guide, Documentação Técnica)
- Configuração de linting com analysis_options.yaml
- Suporte a imagens em cache com CachedNetworkImage
- Responsividade para mobile, tablet e desktop

### Dependências Principais

- flutter: ^3.0.0
- get: ^4.6.6
- go_router: ^13.0.0
- google_fonts: ^6.1.0
- cached_network_image: ^3.3.0
- flutter_markdown: ^0.6.17
- shared_preferences: ^2.2.2
- dio: ^5.3.1

### Estrutura de Arquivos

- `lib/main.dart` - Entry point da aplicação
- `lib/config/` - Configurações (cores, rotas)
- `lib/models/` - Modelos de dados
- `lib/controllers/` - Controllers para state management
- `lib/screens/` - Telas da aplicação
- `lib/widgets/` - Componentes reutilizáveis
- `lib/data/` - Dados mock
- `pubspec.yaml` - Dependências do projeto

### Documentação

- README.md - Guia de uso e características
- SETUP_GUIDE.md - Guia de configuração e instalação
- DOCUMENTACAO_TECNICA.md - Documentação técnica detalhada
- analysis_options.yaml - Configuração de linting

### Próximas Versões

#### [1.1.0] - Planejado

- Integração com Firebase Authentication
- Integração com backend real (API REST)
- Sistema de comentários em artigos
- Notificações push
- Compartilhamento de artigos via redes sociais
- Histórico de leitura
- Recomendações personalizadas
- Modo offline com Hive

#### [1.2.0] - Planejado

- Suporte a múltiplos idiomas (i18n)
- Analytics com Firebase
- Testes unitários e de integração
- Performance optimizations
- Suporte a Dark Mode melhorado
- Busca avançada com filtros

#### [2.0.0] - Planejado

- Redesign completo da interface
- Novo sistema de categorias
- Comunidade e discussões
- Sistema de badges e achievements
- Gamification
- Integração com GitHub

## Notas de Desenvolvimento

### Versão Atual: 1.0.0

Esta é a primeira versão completa do TSIverse Flutter com todas as funcionalidades básicas implementadas. O projeto está pronto para desenvolvimento e integração com um backend real.

### Mudanças Futuras

- Implementar autenticação real com Firebase
- Conectar com API backend
- Adicionar testes automatizados
- Melhorar performance
- Adicionar mais funcionalidades sociais

### Conhecidos Problemas

- Autenticação é simulada (mock)
- Dados são carregados apenas em memória
- Imagens são de exemplo (Unsplash)
- Sem suporte a offline mode

### Contribuições

Para contribuir com o projeto, por favor:

1. Faça um fork do repositório
2. Crie uma branch para sua feature
3. Commit suas mudanças
4. Push para a branch
5. Abra um Pull Request

---

**Versão Atual**: 1.0.0  
**Data de Lançamento**: 28 de Maio de 2026  
**Status**: Estável

import '../models/article_model.dart';
import '../models/author_model.dart';
import '../models/chapter_model.dart';
import '../models/user_model.dart';

// Mock Authors
final mockAuthors = [
  Author(
    id: '1',
    name: 'Ana Silva',
    avatar: 'AS',
    bio: 'Desenvolvedora Frontend apaixonada por React e UX',
    followers: 1250,
  ),
  Author(
    id: '2',
    name: 'Carlos Mendes',
    avatar: 'CM',
    bio: 'Especialista em Backend e APIs RESTful',
    followers: 980,
  ),
  Author(
    id: '3',
    name: 'Maria Santos',
    avatar: 'MS',
    bio: 'DBA com foco em otimização de queries',
    followers: 750,
  ),
  Author(
    id: '4',
    name: 'João Pedro',
    avatar: 'JP',
    bio: 'Desenvolvedor Mobile Flutter e React Native',
    followers: 1100,
  ),
  Author(
    id: '5',
    name: 'Beatriz Costa',
    avatar: 'BC',
    bio: 'Engenheira de Machine Learning e IA',
    followers: 1450,
  ),
  Author(
    id: '6',
    name: 'Rafael Oliveira',
    avatar: 'RO',
    bio: 'Arquiteto de Software e TypeScript Expert',
    followers: 890,
  ),
];

// Mock Chapters
final mockChapters = {
  '1': [
    Chapter(
      id: '1-1',
      title: 'Introdução ao React',
      order: 1,
      content: '''# Introdução ao React

React é uma biblioteca JavaScript para construção de interfaces de usuário. Criada pelo Facebook (Meta), ela revolucionou o desenvolvimento front-end ao introduzir conceitos como componentes reutilizáveis e o Virtual DOM.

## Por que React?

React se tornou uma das ferramentas mais populares do desenvolvimento web por vários motivos:

1. **Componentização**: Permite dividir a interface em pedaços independentes e reutilizáveis
2. **Virtual DOM**: Atualiza apenas as partes necessárias da página, melhorando a performance
3. **Ecossistema Rico**: Grande comunidade e milhares de bibliotecas complementares
4. **JSX**: Sintaxe que mistura JavaScript e HTML de forma intuitiva

## Conceitos Fundamentais

### Componentes
Componentes são os blocos de construção de uma aplicação React. Eles encapsulam a lógica e a apresentação de uma parte da interface.

### JSX
JSX é uma extensão de sintaxe para JavaScript que permite escrever código similar a HTML dentro do JavaScript.

### Props
Props são argumentos passados para componentes, permitindo a comunicação entre componentes pai e filho.

## Próximos Passos

Nos próximos capítulos, você aprenderá a criar seus próprios componentes, gerenciar estado, lidar com efeitos colaterais e muito mais.''',
    ),
    Chapter(
      id: '1-2',
      title: 'Criando seu Primeiro Componente',
      order: 2,
      content: '''# Criando seu Primeiro Componente

Neste capítulo, vamos criar nosso primeiro componente React do zero.

## Componentes Funcionais

Os componentes funcionais são a forma mais moderna de criar componentes em React.

## Exportando Componentes

Para usar um componente em outro arquivo, você precisa exportá-lo.

## Importando Componentes

Depois de exportar, você pode importar o componente em outro arquivo.

## Estrutura de Arquivos

Uma boa estrutura de projeto React facilita a manutenção e escalabilidade.

Agora você está pronto para criar componentes mais complexos!''',
    ),
    Chapter(
      id: '1-3',
      title: 'Props e Comunicação entre Componentes',
      order: 3,
      content: '''# Props e Comunicação entre Componentes

Props são a forma principal de passar dados entre componentes em React.

## O que são Props?

Props (propriedades) são argumentos passados para componentes React. Elas permitem que você customize o comportamento e a aparência de um componente.

## Passando Props

Props são passadas como atributos JSX e podem ser acessadas como parâmetros da função do componente.

## Props com Valores Padrão

Você pode definir valores padrão para props usando destructuring e atribuição de valores padrão.

## Comunicação entre Componentes

Para comunicação entre componentes irmãos, você precisa elevar o estado para o componente pai.

Entender props é fundamental para trabalhar com React!''',
    ),
  ],
  '2': [
    Chapter(
      id: '2-1',
      title: 'Node.js Fundamentos',
      order: 1,
      content: '''# Node.js Fundamentos

Node.js é um runtime JavaScript que permite executar JavaScript fora do navegador.

## O que é Node.js?

Node.js é construído sobre o motor V8 do Chrome e permite criar aplicações server-side com JavaScript.

## Instalação

Para instalar Node.js, visite https://nodejs.org e baixe a versão LTS (Long Term Support).

## Seu Primeiro Script

Node.js permite executar arquivos JavaScript diretamente da linha de comando.

## NPM - Node Package Manager

NPM é o gerenciador de pacotes do Node.js, permitindo instalar e gerenciar dependências.

Node.js revolucionou o desenvolvimento backend com JavaScript!''',
    ),
  ],
  '3': [
    Chapter(
      id: '3-1',
      title: 'SQL Básico',
      order: 1,
      content: '''# SQL Básico

SQL é a linguagem padrão para trabalhar com bancos de dados relacionais.

## SELECT

A instrução SELECT é usada para recuperar dados de uma tabela.

## INSERT

Inserir novos registros em uma tabela usando INSERT.

## UPDATE

Atualizar registros existentes em uma tabela.

## DELETE

Deletar registros de uma tabela.

SQL é essencial para qualquer desenvolvedor!''',
    ),
  ],
};

// Mock Articles
final mockArticles = [
  Article(
    id: '1',
    title: 'Fundamentos de React',
    description: 'Aprenda os conceitos básicos de React, desde componentes até hooks. Um guia completo para iniciantes.',
    author: mockAuthors[0],
    category: ArticleCategory.frontend,
    tags: ['React', 'Hooks', 'Components', 'JavaScript'],
    cover: 'https://images.unsplash.com/photo-1633356122544-f134324a6cee?w=500&h=700&fit=crop',
    chapters: mockChapters['1'] ?? [],
    createdAt: DateTime(2026, 1, 15),
    updatedAt: DateTime(2026, 5, 20),
    views: 5420,
    favorites: 342,
  ),
  Article(
    id: '2',
    title: 'Node.js do Zero ao Avançado',
    description: 'Domine Node.js e crie APIs robustas e escaláveis com Express e boas práticas de desenvolvimento.',
    author: mockAuthors[1],
    category: ArticleCategory.backend,
    tags: ['Node.js', 'Express', 'API', 'Backend'],
    cover: 'https://images.unsplash.com/photo-1627398242454-45a1465c2479?w=500&h=700&fit=crop',
    chapters: mockChapters['2'] ?? [],
    createdAt: DateTime(2026, 2, 1),
    updatedAt: DateTime(2026, 5, 18),
    views: 3890,
    favorites: 256,
  ),
  Article(
    id: '3',
    title: 'SQL para Iniciantes',
    description: 'Entenda SQL desde o básico. Queries, joins, índices e otimização de performance.',
    author: mockAuthors[2],
    category: ArticleCategory.database,
    tags: ['SQL', 'PostgreSQL', 'Queries', 'Database'],
    cover: 'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=500&h=700&fit=crop',
    chapters: mockChapters['3'] ?? [],
    createdAt: DateTime(2026, 1, 20),
    updatedAt: DateTime(2026, 5, 15),
    views: 2340,
    favorites: 189,
  ),
  Article(
    id: '4',
    title: 'Flutter na Prática',
    description: 'Desenvolva aplicativos mobile multiplataforma com Flutter. De iniciante a intermediário.',
    author: mockAuthors[3],
    category: ArticleCategory.mobile,
    tags: ['Flutter', 'Dart', 'Mobile', 'iOS', 'Android'],
    cover: 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=500&h=700&fit=crop',
    chapters: [],
    createdAt: DateTime(2026, 3, 1),
    updatedAt: DateTime(2026, 5, 10),
    views: 4120,
    favorites: 298,
  ),
  Article(
    id: '5',
    title: 'Introdução ao Machine Learning',
    description: 'Aprenda os fundamentos de Machine Learning com Python, TensorFlow e datasets reais.',
    author: mockAuthors[4],
    category: ArticleCategory.ai,
    tags: ['Python', 'ML', 'TensorFlow', 'AI', 'Data Science'],
    cover: 'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=500&h=700&fit=crop',
    chapters: [],
    createdAt: DateTime(2026, 2, 15),
    updatedAt: DateTime(2026, 5, 12),
    views: 6780,
    favorites: 512,
  ),
  Article(
    id: '6',
    title: 'TypeScript Avançado',
    description: 'Domine TypeScript com tipos genéricos, interfaces avançadas e padrões de design.',
    author: mockAuthors[5],
    category: ArticleCategory.frontend,
    tags: ['TypeScript', 'Types', 'Generics', 'OOP'],
    cover: 'https://images.unsplash.com/photo-1516116216624-53e697fedbea?w=500&h=700&fit=crop',
    chapters: [],
    createdAt: DateTime(2026, 1, 10),
    updatedAt: DateTime(2026, 5, 8),
    views: 3450,
    favorites: 234,
  ),
];

// Mock Current User
final mockCurrentUser = User(
  id: '0',
  name: 'Você',
  email: 'usuario@tsiverse.com',
  avatar: 'VV',
  bio: 'Estudante de TSI apaixonado por tecnologia',
  followers: 145,
  following: 89,
);

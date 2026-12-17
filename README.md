# TEC3IT

Site institucional da **TEC3IT Tecnologia e Consultoria Ltda.**: cibersegurança, firewalls de alta capacidade, conectividade e infraestrutura de TI para empresas e governo.

Site no ar: https://tec3it-9693a.web.app

## Estrutura

```
TEC3IT-site-/
├── firebase.json        configuração do Firebase Hosting e cabeçalhos de segurança (CSP, HSTS…)
├── .firebaserc          projeto Firebase: tec3it-9693a
├── PUBLICAR-SITE.bat    publica o site com um clique (Windows)
├── LEIA-ME.txt          instruções detalhadas
└── public/              o site
    ├── index.html       página única, PT/EN
    ├── 404.html
    ├── assets/          logo, favicon e imagens dos slides
    ├── og-image.png     prévia ao compartilhar o link
    ├── robots.txt / sitemap.xml
    └── .well-known/security.txt
```

## Publicar

1. Tenha o [Node.js](https://nodejs.org) instalado.
2. Dê dois cliques em `TEC3IT-site-/PUBLICAR-SITE.bat` e entre com a conta Google dona do projeto.

Ou, pelo terminal, dentro de `TEC3IT-site-/`:

```
npx firebase-tools login
npx firebase-tools deploy --only hosting
```

## Observações

- **Analytics:** Firebase Analytics, que só é ativado depois que o visitante aceita o aviso de cookies (LGPD).
- **Segurança:** a política de conteúdo (CSP) no `firebase.json` libera o script da página pelo seu hash. Se o `<script>` do `index.html` mudar, o hash precisa ser atualizado.
- **Formulário:** não grava dados em servidor; abre o e-mail ou o WhatsApp do visitante com a mensagem pronta.

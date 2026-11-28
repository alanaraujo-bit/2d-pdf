<p align="center">
  <a href="https://2dtecnologia.com">
    <img alt="2D Tecnologia" src="docs/brand/2d-tecnologia-logo.png" width="180">
  </a>
</p>

<p align="center">
  <img src="assets/app-icon/hicolor/256x256/apps/com.tecnologia2d.pdf2d.png" width="128" height="128" alt="Ícone do 2D PDF: a marca 2D sobre a palavra PDF, em um bloco azul">
</p>

<h1 align="center">2D PDF</h1>

<p align="center">
  <b>Leitor e editor de PDF rápido, leve e em português, da 2D Tecnologia.</b><br>
  Leia, organize, combine, divida, preencha, assine e proteja PDFs em um aplicativo nativo para Windows,<br>
  com instalador profissional e atualização automática.
</p>

<p align="center">
  <a href="https://github.com/alanaraujo-bit/2d-pdf/releases/latest"><img alt="Baixar a versão mais recente" src="https://img.shields.io/github/v/release/alanaraujo-bit/2d-pdf?style=for-the-badge&label=Baixar&color=005AAB"></a>
  <img alt="Windows" src="https://img.shields.io/badge/Windows-10%20%7C%2011-102B66?style=for-the-badge">
  <img alt="Sem conta e sem telemetria" src="https://img.shields.io/badge/sem%20conta-sem%20telemetria-2B8FE6?style=for-the-badge">
</p>

<p align="center">
  <a href="https://2dtecnologia.com"><b>2dtecnologia.com</b></a> ·
  <a href="https://github.com/alanaraujo-bit/2d-pdf/releases/latest">Downloads</a> ·
  <a href="https://wa.me/5531997788973">Suporte</a>
</p>

---

## Destaques

- **Leitura fiel e rápida.** Renderização nativa, rolagem suave, zoom preciso, modo de leitura e tela cheia, tema claro e escuro com as cores da 2D Tecnologia.
- **Busca e seleção.** Encontre texto em documentos longos, selecione e copie com a formatação certa, navegue por marcadores, miniaturas e links.
- **Organize páginas.** Reordene arrastando, gire, exclua, extraia, insira páginas em branco ou de outro PDF, recorte e redimensione.
- **Combine e divida.** Junte vários arquivos em um só ou divida por páginas, intervalos, marcadores ou tamanho, sem perder links, formulários e marcadores.
- **Edite.** Altere textos e imagens existentes, adicione texto, imagens, cabeçalho e rodapé, marca d'água e fundo.
- **Comentários e formulários.** Destaques, notas, desenhos à mão livre, carimbos; preencha e crie formulários.
- **Assine e proteja.** Assinatura digital e desenhada, senhas, permissões, redação (tarja) definitiva de informações sensíveis.
- **OCR.** Reconhece texto em páginas escaneadas para que você possa buscar e copiar.
- **Exporte.** Para Word (.docx), RTF, imagens, texto e mais. Crie PDF a partir de imagens direto pelo botão direito do Explorer.
- **Atalhos para tudo.** Paleta de comandos e atalhos de teclado para cada ferramenta.
- **Privado.** Sem conta, sem anúncios e sem telemetria. Seus documentos nunca saem do seu computador.

## Instalação (Windows)

1. Baixe **`pdf2d-<versão>-windows-x64.msi`** em [Releases](https://github.com/alanaraujo-bit/2d-pdf/releases/latest).
2. Abra o arquivo e siga o instalador. Você escolhe:
   - **Somente para mim** (não precisa de administrador) ou **para todos os usuários**;
   - a pasta de instalação;
   - criar atalho na área de trabalho;
   - adicionar **Editar com o 2D PDF** e **Combinar arquivos no 2D PDF** ao menu do botão direito dos PDFs.
3. Ao concluir, marque **Abrir o 2D PDF agora**.

O instalador registra o 2D PDF em **Abrir com** e em **Configurações ▸ Aplicativos padrão** para arquivos `.pdf`, sem tomar o lugar do seu leitor atual: você escolhe.

Instalação silenciosa (TI / implantação em massa):

```powershell
msiexec /i pdf2d-1.0.0-windows-x64.msi /qn ALLUSERS=1 INSTALLDESKTOPSHORTCUT=0
```

## Atualização automática

Você **não precisa enviar um novo instalador** para quem já usa o 2D PDF:

- Ao abrir, o aplicativo consulta as versões publicadas neste repositório e avisa quando há uma nova.
- Com um clique ele baixa o instalador, **confere a integridade (SHA-256)**, instala e reinicia, mantendo pasta, atalhos e preferências.
- Se houver documentos com alterações não salvas, ele pergunta antes.
- A verificação também fica em **Ajuda ▸ Verificar atualizações** e pode ser desligada em **Preferências**.

Para publicar uma nova versão, veja [Publicar uma versão](#publicar-uma-versão).

## Desinstalação

Pelo Windows: **Configurações ▸ Aplicativos ▸ Aplicativos instalados ▸ 2D PDF ▸ Desinstalar**
(ou abra o instalador de novo e escolha **Desinstalar**). Tudo o que o instalador criou é removido:
arquivos, atalhos, menus do Explorer e registros de associação. Seus documentos PDF não são tocados.

Silenciosa:

```powershell
msiexec /x pdf2d-1.0.0-windows-x64.msi /qn
```

## Linha de comando

O instalador também inclui `pdf2d-cli.exe`, para automação e uso em lote:

```powershell
pdf2d-cli info documento.pdf
pdf2d-cli combine a.pdf b.pdf --out combinado.pdf
pdf2d-cli split documento.pdf --every 1 --out-dir paginas
pdf2d-cli --help
```

## Compilar a partir do código

Requisitos: Rust (toolchain MSVC), Windows SDK e, para o instalador, WiX v5
(`dotnet tool install --global wix --version 5.0.2`).

```powershell
cargo run --release -p pdf2d                       # abre o aplicativo
pwsh packaging/windows/package.ps1 -Arch x64      # gera o .msi e o .zip portátil em dist\release
```

As traduções da interface ficam em [`i18n/`](i18n) e são embutidas em todo build; o idioma segue o do Windows
(português do Brasil incluído) e pode ser trocado em Preferências.

## Publicar uma versão

1. Atualize `version` em `[workspace.package]` no [`Cargo.toml`](Cargo.toml) (ex.: `1.0.1`).
2. Faça commit e crie a tag: `git tag v1.0.1 && git push origin main v1.0.1`.
3. O workflow [**Release**](.github/workflows/release.yml) compila, gera o `.msi`, o `.zip` portátil e o
   `SHA256SUMS.txt` e publica a release. Todos os usuários recebem o aviso de atualização.

## Licença e créditos

**Criado por [Alan Araujo](https://github.com/alanaraujo-bit) · [2D Tecnologia](https://2dtecnologia.com)**
Repositório oficial: [github.com/alanaraujo-bit/2d-pdf](https://github.com/alanaraujo-bit/2d-pdf)

Código sob a licença MIT ou Apache 2.0, à sua escolha ([LICENSE-MIT](LICENSE-MIT), [LICENSE-APACHE](LICENSE-APACHE)).
A marca, o nome e os logotipos da 2D Tecnologia e os ícones do aplicativo **não** fazem parte dessa licença
([docs/brand/LICENSE-brand.txt](docs/brand/LICENSE-brand.txt)). Componentes de terceiros e seus avisos estão em
[NOTICE](NOTICE) e [ATTRIBUTION.md](ATTRIBUTION.md).

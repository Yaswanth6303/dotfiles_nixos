# VS Code extensions (Marketplace IDs), installed by modules/home/vscode.nix if missing.
# Taken from the VS Code and Antigravity lists in extensions.md (2026-12-01), minus:
#   bungcip.better-toml   deprecated; tamasfe.even-better-toml replaces it
#   prisma.prisma-insider  pre-release twin of prisma.prisma (they conflict)
#   meta.pyrefly           second Python type checker next to Pylance (double errors)
#   llvm-vs-code-extensions.vscode-clangd  conflicts with ms-vscode.cpptools IntelliSense
#   nvarner.typst-lsp      deprecated; myriad-dreamin.tinymist is its successor
#   reditorsupport.r, reditorsupport.r-syntax  R isn't installed (no R here)
#   wallabyjs.quokka-vscode, yandeu.five-server  not wanted (Live Server stays)
# Add a line to install one more on every PC; removing a line doesn't uninstall it.
[
  # Themes and icons
  "codestackr.codestackr-theme" # active colour theme (settings in vscode.nix)
  "dracula-theme.theme-dracula"
  "ms-vscode.cpptools-themes"
  "pkief.material-icon-theme" # active file icons
  "vscode-icons-team.vscode-icons"
  "miguelsolorio.fluent-icons"
  "visbydev.folder-path-color"

  # Editing helpers
  "christian-kohler.path-intellisense"
  "cardinal90.multi-cursor-case-preserve"
  "editorconfig.editorconfig"
  "formulahendry.auto-close-tag"
  "formulahendry.auto-rename-tag"
  "formulahendry.code-runner"
  "wayou.vscode-todo-highlight"
  "kisstkondoros.vscode-gutter-preview"
  "oouo-diogo-perdigao.docthis"
  "quicktype.quicktype"
  "pnp.polacode"
  "mechatroner.rainbow-csv"
  "grapecity.gc-excelviewer"
  "tomoki1207.pdf"
  "kiameow.npy-image-preview"
  "vishalraut.vscode-toon"
  "gxl.git-graph-3"
  "github.vscode-github-actions"
  "github.codespaces"

  # Web: JS/TS, React, Angular, Astro, CSS
  "dbaeumer.vscode-eslint"
  "esbenp.prettier-vscode"
  "oxc.oxc-vscode"
  "ms-vscode.vscode-typescript-next"
  "steoates.autoimport"
  "stringham.move-ts"
  "dsznajder.es7-react-js-snippets"
  "bradlc.vscode-tailwindcss"
  "astro-build.astro-vscode"
  "unifiedjs.vscode-mdx"
  "ritwickdey.liveserver"
  "angular.ng-template"
  "johnpapa.angular2"
  "cyrilletuzi.angular-schematics"
  "segerdekort.angular-cli"
  "1tontech.angular-material"
  "loiane.angular-extension-pack"
  "nrwl.angular-console"
  "obenjiro.arrr"

  # Testing
  "vitest.explorer"
  "ms-playwright.playwright"
  "hbenl.vscode-test-explorer"
  "ms-vscode.test-adapter-converter"
  "connorshea.vscode-test-explorer-status-bar"

  # Python, Jupyter
  "ms-python.python"
  "ms-python.vscode-pylance"
  "ms-python.debugpy"
  "ms-python.vscode-python-envs"
  "ms-toolsai.jupyter"
  "ms-toolsai.jupyter-keymap"
  "ms-toolsai.jupyter-renderers"
  "ms-toolsai.vscode-jupyter-cell-tags"
  "ms-toolsai.vscode-jupyter-powertoys"
  "ms-toolsai.vscode-jupyter-slideshow"

  # Java, Kotlin, Gradle, Maven, Spring
  "vscjava.vscode-java-pack"
  "redhat.java"
  "vscjava.vscode-java-debug"
  "vscjava.vscode-java-dependency"
  "vscjava.vscode-java-test"
  "vscjava.vscode-maven"
  "vscjava.vscode-gradle"
  "vscjava.vscode-spring-initializr"
  "walkme.java-extension-pack"
  "richardwillis.vscode-gradle-extension-pack"
  "georgewfraser.vscode-javac"
  "oracle.oracle-java"
  "jetbrains.intellij-server"
  "fwcd.kotlin"
  "mathiasfrohlich.kotlin"
  "esafirm.kotlin-formatter"

  # C/C++, Rust, Go
  "ms-vscode.cpptools"
  "ms-vscode.cpptools-extension-pack"
  "ms-vscode.cpp-devtools"
  "ms-vscode.cmake-tools"
  "ms-vscode.makefile-tools"
  "vadimcn.vscode-lldb"
  "rust-lang.rust-analyzer"
  "dustypomerleau.rust-syntax"
  "1yib.rust-bundle"
  "fill-labs.dependi"
  "golang.go"

  # Flutter / Dart
  "dart-code.dart-code"
  "dart-code.flutter"
  "alexisvt.flutter-snippets"
  "nash.awesome-flutter-snippets"

  # Data, APIs, config files
  "prisma.prisma"
  "cweijan.vscode-mysql-client2"
  "cweijan.dbclient-jdbc"
  "alexcvzz.vscode-sqlite"
  "humao.rest-client"
  "tamasfe.even-better-toml"
  "redhat.vscode-yaml"
  "jnoortheen.nix-ide"
  "surv.typst-math"

  # Containers and remote
  "docker.docker"
  "ms-azuretools.vscode-docker"
  "ms-azuretools.vscode-containers"
  "ms-vscode-remote.remote-containers"
  "ms-vscode-remote.remote-ssh"
  "ms-vscode-remote.remote-ssh-edit"
  "ms-vscode.remote-explorer"
]

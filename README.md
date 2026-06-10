# Android Studio Cloud — Firebase Studio Template

Template leve para desenvolvimento Android com **Android Studio** + **VNC** no Firebase Studio.

## Estrutura

```
.idx/dev.nix              # Configuração Nix (JDK, VNC, noVNC, Git, Gradle)
scripts/
  download-android.sh     # Baixa Android Studio + SDK sob demanda
  start-vnc.sh            # Inicia servidor VNC + noVNC
  start-android-studio.sh # Inicia Android Studio na sessão VNC
.vscode/extensions.json   # Extensões recomendadas
```

## Como usar

1. Crie um repositório no GitHub com estes arquivos
2. No [Firebase Studio](https://studio.firebase.google.com):
   - **Create workspace → Import from Git**
   - Cole a URL do seu repositório
3. O `onCreate` baixa Android Studio + SDK automaticamente (primeira vez leva ~2-5 min)
4. O `onStart` inicia VNC + Android Studio automaticamente
5. Acesse o Android Studio via **Preview → Web**

## Acesso Remoto

- O workspace já é acessível de qualquer lugar via navegador (Firebase Studio)
- O Android Studio GUI fica disponível na aba de preview (noVNC)
- O terminal Code OSS também está disponível para comandos ADB/Gradle

## Advertência

Firebase Studio será descontinuado em **22 de março de 2027**. Novos workspaces serão bloqueados a partir de **22 de junho de 2026**.

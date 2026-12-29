# Hataroid 64 bits et Hataroid Falcon

*[English version below](#english)*

Émulateurs Atari pour Android, issus de **[Hataroid](https://github.com/squalldc/hataroid)** de **squalldc**, lui-même un portage Android de **[Hatari](https://hatari.tuxfamily.org/)**.

Hataroid n'existait qu'en 32 bits et ne peut pas fonctionner sur les téléphones uniquement 64 bits. Ce dépôt le remet en état de marche sur les appareils actuels.

Il part du dernier **code source** publié : la version 1.850 de septembre 2018. Squalldc a ensuite diffusé deux versions de test, [1.865 beta (2020) et 1.866 beta (2021)](https://github.com/squalldc/hataroid/releases), toujours en 32 bits. Leur code n'est pas dans le dépôt d'origine : leurs ajouts, comme l'émulation Roland MT-32, **ne sont donc pas repris ici**. Les numéros de version de ce dépôt sont indépendants des siens.

> **Versions non officielles.** Elles ne sont ni faites ni maintenues par squalldc ou par l'équipe Hatari. Merci de ne pas leur signaler les problèmes rencontrés ici.

## Deux applications

| | Hataroid 64 bits | Hataroid Falcon |
|---|---|---|
| Branche | [`port-64bit`](../../tree/port-64bit) | [`falcon`](../../tree/falcon) |
| Machines | ST, STE | ST, STE, TT, Falcon |
| Processeur | cœur UAE d'origine | cœur WinUAE (68030, FPU 68882) et DSP 56001 |
| État | utilisable | expérimental |

Elles s'installent côte à côte. Les APK sont dans les [Releases](../../releases). La branche `master` contient le code d'origine, inchangé.

## Ce qui a été modifié

**Dans les deux versions**
- Compilation `arm64-v8a` et `x86_64` (et `armeabi-v7a` depuis les sources)
- Corrections 64 bits de glib, SDL, Hatari et de la couche JNI
- Pages mémoire de 16 Ko (Android 15 et plus)
- NDK, Gradle et Android Gradle Plugin récents, compilation possible sous Linux
- Android 5.0 au minimum, bibliothèques « support » retirées

**Dans la version Falcon**
- Cœur WinUAE et DSP de Hatari activés, choix du TT et du Falcon
- Choix des ROM TT et Falcon, cycle exact, écran VGA
- Langue et clavier du TOS 4, NVRAM enregistrée
- Corrections d'affichage du Videl et de plusieurs accès mémoire hors limites

Le détail est dans [`changelog.txt`](changelog.txt) et dans l'historique Git.

## Installation

1. Téléchargez l'APK depuis les [Releases](../../releases) et ouvrez-le sur le téléphone.
2. Acceptez l'accès aux fichiers.
3. Choisissez une ROM TOS dans les réglages système, ou cochez l'EmuTOS intégré.

**Aucune ROM TOS d'Atari n'est fournie** : elles restent protégées par le droit d'auteur. L'application intègre [EmuTOS](https://emutos.sourceforge.io/) 0.9.9.1, un système libre.

L'application vise l'API 28 pour garder l'accès direct aux images de disquettes. Android peut donc signaler une application « conçue pour une ancienne version ».

## Limites connues

- Essayé sur un Samsung S25 ; les autres appareils restent à vérifier.
- L'émulation TT/Falcon vient de Hatari 1.9 (2015) : certains jeux et démos ne fonctionnent pas.
- Les sauvegardes d'état ne s'échangent pas entre les deux applications.

## Compiler

Il faut le JDK 17, l'Android SDK 34 et le NDK 27.2.12479018.

```
cd Projects
./gradlew :Hataroid:assembleRelease
```

Avec Android Studio, ouvrez le dossier `Projects`. L'APK arrive dans `Projects/Hataroid/build/outputs/apk/release/`.

## Origine, licence et crédits

- **Hataroid** : squalldc, [dépôt d'origine](https://github.com/squalldc/hataroid)
- **Hatari** : Thomas Huth et les contributeurs du projet
- **Publication et tests** : Christophe (CordoWEB)
- **Autres composants** : UAE/WinUAE, SDL, FluidSynth, GLib, EmuTOS, USB-MIDI-Driver de Kaoru Shoji. La liste complète est dans la page « About » de l'application ([`help.html`](Projects/Hataroid/src/main/assets/text/help.html)).

Le projet est distribué sous licence **GNU GPL version 2** ([`gpl.txt`](gpl.txt)). Certains composants ont leur propre licence, indiquée dans leurs fichiers.

Le portage 64 bits et la version Falcon ont été réalisés en décembre 2026 avec l'aide de Claude, l'IA d'Anthropic.

---

<a name="english"></a>
# English

Atari emulators for Android, based on **[Hataroid](https://github.com/squalldc/hataroid)** by **squalldc**, itself an Android port of **[Hatari](https://hatari.tuxfamily.org/)**.

Hataroid was 32-bit only and cannot run on 64-bit-only phones. This repository makes it work on current devices.

It is based on the last published **source code**: version 1.850, from September 2018. Squalldc later released two test builds, [1.865 beta (2020) and 1.866 beta (2021)](https://github.com/squalldc/hataroid/releases), also 32-bit only. Their source is not in the original repository, so their additions, such as Roland MT-32 emulation, **are not included here**. Version numbers in this repository are independent from his.

> **Unofficial versions**, neither made nor supported by squalldc or the Hatari team. Please don't report problems found here to them.

- **Hataroid 64-bit** (branch [`port-64bit`](../../tree/port-64bit)): ST and STE, original UAE CPU core.
- **Hataroid Falcon** (branch [`falcon`](../../tree/falcon), experimental): adds the TT and the Falcon, with the WinUAE CPU core (68030, 68882) and the DSP 56001.

Both can be installed side by side. APKs are in the [Releases](../../releases). `master` is the original code, unchanged.

**No Atari TOS ROM is included.** Use your own, or the built-in [EmuTOS](https://emutos.sourceforge.io/).

**Known limits:** tried on a Samsung S25 only; TT/Falcon emulation comes from Hatari 1.9 (2015), so some games and demos don't work; save states can't be exchanged between the two apps.

**Build:** JDK 17, Android SDK 34, NDK 27.2.12479018, then `./gradlew :Hataroid:assembleRelease` in `Projects`.

**License:** GNU GPL version 2 ([`gpl.txt`](gpl.txt)); some components have their own license. Full credits are in the app's "About" page. The 64-bit port and the Falcon version were made in December 2026 with the help of Claude, Anthropic's AI.

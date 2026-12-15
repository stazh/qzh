# Quellen zur Zürcher Geschichte

## Vorlage

Dieses Projekt ist eine modifizierte Version der TEI Publisher Webapplikation "Zürcher Rechtsquellen": https://gitlab.existsolutions.com/rqzh

## Dokumentation

- [Arbeiten mit TEI Publisher: Theorie und Hinweise für die Wartung der Webapplikation](/documentation/Arbeiten_mit_TEI_Publisher_Theorie/index.md)
- [Arbeiten mit TEI Publisher: GIT Workflow](/documentation/Arbeiten_mit_TEI_Publisher_GIT_Workflow/index.md)
- [Edieren mit dem StAZH: TEI-Workflow](/documentation/Edieren_in_XML_TEI_Workflow/index.md)
- [Changelog](/documentation/Changelog/index.md)

  
## Daten

Das Projekt besteht aus zwei Repositories: Der Webapplikation (dieses Repository) und dem Daten-Repository mit den Quellenstücken. Das Daten-Repository befindet sich hier: https://github.com/stazh/qzh-data
Unter diesem Link befindet sich auch eine Anleitung zum Taggen von Quellenstücken.

## Hinweis für das Deployment auf dem Server

Die Dateien im Ordner `transform/` sind weder im Repository noch im .xar-File enthalten. `post-install.xql` erzeugt sie bei jeder Installation aus den ODDs in `resources/odd`.

Können Quellenstücke nach einem Deployment nicht angezeigt werden und erscheint stattdessen eine Fehlermeldung, hilft ein Blick in `/db/apps/qzh/transform`: Liegt dort eine Datei `*.invalid.xql`, liess sich die ODD für diesen Ausgabemodus nicht kompilieren. In diesem Fall die ODD korrigieren und die App neu installieren.

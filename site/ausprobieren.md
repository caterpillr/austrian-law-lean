# Ausprobieren: Prüfungen mit echter Ausgabe

Ein erfundener Mietvertrag, Statuten eines Vereins, ein Arbeitsvertrag: Hier sieht man, was die Prüfung dazu sagt, vollständig und unverändert. Die
Ergebnisse gelten **im Modell**, keine Rechtsauskunft. Mehr zu den [Prüfungen](pruefungen.html).

## Die Beispiele

<!-- AUSPROBIEREN_BEISPIELE -->

Wer die Beispiele nur lesen will, braucht nichts weiter. Wer sie selbst ausführen oder ändern will, geht so vor:

## 1. Installieren

Man braucht Lean 4 ([Anleitung](https://lean-lang.org/install/)) und den Quelltext des Projekts. Für ein Beispiel genügt es,
diesen einen Teil zu bauen.

```sh
git clone https://github.com/haraldschilly/austrian-law-lean
cd austrian-law-lean
lake build AustrianLawLean.Pruefungen.Mietvertragscheck
```

## 2. Der Befehl

Jede Seite nennt den Befehl für ihr Beispiel. Er hat immer die Form

```sh
lake env lean AustrianLawLean/Pruefungen/<Modul>.lean
```

Lean prüft dabei alle Beweise der Datei und gibt am Ende den Prüfbericht aus. Um eigene Angaben zu prüfen, ändert man das Beispiel in der Datei und führt
den Befehl noch einmal aus.

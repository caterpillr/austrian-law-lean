# Ausprobieren: Prüfungen mit echter Ausgabe

Diese Seiten zeigen an Beispielen, wie man mit der Bibliothek arbeitet: ein erfundenes Dokument (etwa ein Mietvertrag oder
Vereinsstatuten), derselbe Wert in Lean, der Befehl, der ihn prüft, und die **vollständige Ausgabe**. Alles ist echt erzeugt.
Beim Bau der Webseite führt Lean die Dateien aus, und die Ausgabe auf der Seite ist genau das, was dabei herauskommt.
Ändert sich das Modell, ändert sich auch die Seite; ein Test hält die Ausgabe zusätzlich fest (siehe unten).

Die Beispieldokumente sind frei erfunden. Die Prüfungen gelten **im Modell**, keine Rechtsauskunft. Was eine
[Dokumentenprüfung](pruefungen.html) ist, steht auf der Seite „Prüfungen“.

## Die Beispiele

<!-- AUSPROBIEREN_BEISPIELE -->

Nicht zu jeder Prüfung gibt es eine solche Seite: Sie braucht einen Bericht, den Lean als Text ausgibt. Die übrigen
Prüfungen liefern nur eine Liste von Mängeln oder einen Befund als Wert; ihre Beispiele stehen als Sätze auf der Seite der
Prüfung unter [Prüfungen](pruefungen.html).

## 1. Installieren

Man braucht Lean 4 ([Anleitung](https://lean-lang.org/install/)) und das Repository. Für ein Beispiel genügt es, das Modul
des Prüfers samt seinen Abhängigkeiten zu bauen; das geht schneller als die ganze Bibliothek.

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

Lean prüft dabei die ganze Datei, also auch alle Sätze über den Prüfer, und gibt aus, was die `#eval`-Zeilen am Ende der
Datei verlangen.

## 3. Wie die Seiten entstehen und was sie festnagelt

* Die Liste der Seiten steht an einer Stelle: [`site/pruefungen.json`](site/pruefungen.json). Das Gerüst jeder Seite ist
  [`site/pruefungen/_vorlage.md`](site/pruefungen/_vorlage.md), der Text je Seite steht in `site/pruefungen/<name>.md`.
* Die Eingabe (der Lean-Wert und die `#eval`-Befehle) liest [`site/build.py`](site/build.py) aus der Lean-Datei.
* Die Ausgabe erzeugt [`tools/pruefungen_ausgaben.sh`](tools/pruefungen_ausgaben.sh) bei jedem Bau neu, und `site/build.py`
  setzt sie ein (`--ausprobieren VERZEICHNIS`). Fehlt eine erwartete Ausgabe oder ist sie anders gegliedert als in der Liste
  angegeben, bricht der Bau mit einer Fehlermeldung ab.
* Der erwartete Wortlaut jeder Ausgabe liegt als Schnappschuss unter
  [`verify/snapshots/pruefungen/`](verify/snapshots/pruefungen). [`verify/check_snapshots.sh`](verify/check_snapshots.sh)
  erzeugt die Ausgabe neu und bricht mit einem Unterschied ab, wenn sie abweicht. Wer die Änderung gewollt hat, ruft es mit
  `--aktualisieren` auf und committet den neuen Schnappschuss.

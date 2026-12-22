# Ausprobieren: {{titel}}

<p class="quelle"><a href="../ausprobieren.html">← Alle Beispiele zum Ausprobieren</a> · <a href="../{{modul_seite}}">Die Prüfung {{nummer}} im Einzelnen</a></p>

{{einleitung}}

Der Prüfer ist die [Prüfung {{nummer}}](../pruefungen.html) der Bibliothek ([`{{modul_pfad}}`]({{modul_pfad}})).
{{gesetze}}

Das Beispieldokument ist frei erfunden. Die Prüfung gilt **im Modell**, keine Rechtsauskunft.

## 1. Die Eingabe

### {{formular_ueberschrift}}

{{formular_text}}

{{formular}}

### Dasselbe Dokument als Lean-Wert

{{lean_text}}

{{lean}}

Am Ende der Datei stehen die Befehle, die die Ausgabe erzeugen:

{{evals}}

## 2. Der Befehl

Einmal das Modul samt seinen Abhängigkeiten bauen (siehe [Ausprobieren](../ausprobieren.html)), dann die Datei ausführen:

```sh
lake build {{modul_name}}
lake env lean {{modul_pfad}}
```

Lean prüft dabei die ganze Datei, also auch alle Sätze über den Prüfer, und gibt die Texte oben aus: zuerst das Dokument
(siehe Abschnitt 1), dann {{anzahl_berichte}}.

## 3. Die Ausgabe

{{klauseln_abschnitt}}

{{berichte}}

{{nachwort}}

---

*Diese Seite entsteht bei jedem Bau der Webseite neu: Die Eingabe liest `site/build.py` aus der Lean-Datei, die Ausgabe
erzeugt Lean dabei frisch (`tools/pruefungen_ausgaben.sh`). Der erwartete Wortlaut der Ausgabe liegt als Schnappschuss in
[`verify/snapshots/pruefungen/{{name}}.txt`](verify/snapshots/pruefungen/{{name}}.txt); `verify/check_snapshots.sh`
bricht ab, wenn sich die Ausgabe ändert, ohne dass jemand den Schnappschuss bewusst erneuert hat.*

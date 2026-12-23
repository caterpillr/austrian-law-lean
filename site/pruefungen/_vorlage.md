# Ausprobieren: {{titel}}

<p class="quelle"><a href="../ausprobieren.html">← Alle Beispiele</a> · <a href="../{{modul_seite}}">Alle Regeln dieser Prüfung</a></p>

{{einleitung}}

*Das Beispiel ist frei erfunden. Keine Rechtsauskunft.*

{{gesetze}}

## 1. {{formular_ueberschrift}}

{{formular_text}}

{{formular}}

## 2. Das Ergebnis der Prüfung

{{klauseln_abschnitt}}

{{berichte}}

<details class="fachlich" markdown="1"><summary>Selbst ausführen: die Eingabe in Lean und der Befehl</summary>

{{lean_text}}

{{lean}}

Diese Befehle am Ende der Datei [`{{modul_pfad}}`]({{modul_pfad}}) erzeugen die Ausgabe:

{{evals}}

So läuft die Prüfung auf dem eigenen Rechner ([Einrichten](../ausprobieren.html)):

```sh
lake build {{modul_name}}
lake env lean {{modul_pfad}}
```

{{nachwort}}

</details>

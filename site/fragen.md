# Fragen an das Gesetz

Wer Regeln eines Gesetzes in Lean aufgeschrieben hat, kann ihnen Fragen stellen. Die Antwort kommt nicht aus einer
Schätzung, sondern aus einem **Beweis**, den Lean prüft.

## Die Idee

1. **Das Gesetz wird zu Definitionen.** § 21 NRWO etwa wird zu einer Funktion `wahlberechtigt`, die für eine Person
   sagt, ob sie wählen darf: Staatsbürgerschaft am Stichtag, 16 Jahre am Wahltag, nicht vom Wahlrecht ausgeschlossen.
2. **Die Frage wird zu einer Aussage.** „Meine Tochter ist Österreicherin und am Wahltag 16. Darf sie wählen?“ wird zu
   `wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 16, ausgeschlossen := false } = true`.
3. **Die Antwort ist ein Beweis.** Ist die Antwort „ja“, beweist man die Aussage. Ist sie „nein“, beweist man ihre
   Verneinung (`¬`). Lean nimmt nur Beweise an, die stimmen. Behauptet man die falsche Antwort, schlägt die Prüfung fehl.

## Mögliche Antworten

- **Ja** oder **Nein**, wenn alle nötigen Tatsachen feststehen.
- **Es kommt darauf an**, wenn die Antwort an einem unbestimmten Begriff oder an Ermessen hängt. Das Modell führt
  solche Stellen als Parameter. Man kann dann beweisen, dass *beide* Antworten möglich sind und genau dieser
  Parameter entscheidet. Das ist oft die ehrlichste Antwort, die ein Gesetz geben kann.
- **Weiß das Modell nicht**, wenn die Frage etwas betrifft, das nicht modelliert ist. Dann lässt sich die Frage gar
  nicht erst als Aussage hinschreiben. Was fehlt, steht im Kopf jeder Datei unter „Nicht modelliert“.

## Konkrete und allgemeine Fragen

**Konkrete Fragen** über einen bestimmten Fall rechnet Lean mit `decide` einfach aus: Es wertet die Definitionen aus
und prüft das Ergebnis.

**Allgemeine Fragen** sind interessanter: „Kann *irgendjemand* gewählt werden, der selbst nicht wählen darf?“ Hier
gibt es unendlich viele Fälle, Ausrechnen geht nicht. Die Antwort braucht einen echten Beweis, meist mit einem der
Sätze aus dem jeweiligen Modul. Dafür gilt sie dann ausnahmslos.

## Genau fragen

Das Formalisieren zwingt zu genauen Fragen. „Mein Kind ist 16“ reicht nicht: Das Wahlalter zählt am Wahltag, die
Staatsbürgerschaft am Stichtag (§ 21 Abs 2 NRWO). Wer am Tag *nach* der Wahl 16 wird, darf nicht wählen. Eine
Frage, die man nicht genau stellen kann, kann auch das Gesetz nicht beantworten.

## Beispiele

Die Fragen sind nach Themen geordnet, jedes Thema hat eine eigene Seite. Sie stammen aus
[`Fragen.lean`](AustrianLawLean/Fragen.lean) und den Dateien unter `AustrianLawLean/Fragen/` und werden bei jeder
Änderung des Projekts neu geprüft. Die Antworten gelten im Modell. Keine Rechtsauskunft.

<!-- FRAGEN -->

## Selbst eine Frage stellen

Mit einer Lean-Installation ([Anleitung](https://lean-lang.org/install/)) und dem Repository:

```sh
git clone https://github.com/haraldschilly/austrian-law-lean
cd austrian-law-lean
lake build
```

Dann eine Datei `MeineFrage.lean` anlegen:

```lean
import AustrianLawLean
open AustrianLawLean.NRWO.Wahlrecht

-- Rechnet nur aus, ohne Beweis:
#eval wahlberechtigt { staatsbuergerAmStichtag := true, alterAmWahltag := 17, ausgeschlossen := false }

-- Behauptet die Antwort und lässt sie von Lean beweisen:
example : wahlberechtigt
    { staatsbuergerAmStichtag := true, alterAmWahltag := 17, ausgeschlossen := false } = true := by
  decide
```

und mit `lake env lean MeineFrage.lean` prüfen. Ist die behauptete Antwort falsch, meldet Lean einen Fehler; dann
die Verneinung versuchen. Welche Definitionen es gibt, zeigt die [API-Dokumentation](docs/index.html).

## Ausblick

Fragen in Umgangssprache in Lean-Aussagen zu übersetzen ist eine Aufgabe, bei der Sprachmodelle helfen können. Der
Clou: Die Übersetzung kann man lesen und prüfen, und die Antwort prüft Lean. Ob die Übersetzung die gemeinte Frage
trifft, bleibt allerdings eine Frage an Menschen.

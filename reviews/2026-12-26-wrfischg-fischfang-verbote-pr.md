# Semantisches Review vom 26. Dezember 2026: Wiener Fischereigesetz, zweiter Durchgang (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WrFischG/Fangregeln.lean`, `Lizenz.lean`, `Ausschuss.lean`, `Nachbarn.lean`, `Befugnisse.lean`,
`AustrianLawLean/Fragen/WienFischfang.lean`; dazu die Korrekturen aus dem ersten Review
(`reviews/2026-12-26-wrfischg-fischfang-verbote.md`).

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und eigene Antworten und Grenzfälle notiert, dann mit dem Modell
  verglichen. Die Fragensätze zeigen ihre Antwort in der Aussage selbst; ganz blind war dieser Schritt dort nicht.
* Die Korrekturen des ersten Reviews am Code nachgelesen (1.1 bis 1.5, 2.1 bis 2.11). Sie halten, mit den Resten 3.1 unten.
* Nicht gelaufen: `lake`, `lean`, `tools/zitate.py`, RIS-Abfragen. Die genannten Beispiele sind aus den Definitionen von Hand
  ausgewertet. Die wörtlichen Zitate wurden stichprobenweise mit den vorliegenden Gesetzestexten verglichen.
* § 57b und die als „no effect“ geführten Abschnitte liegen nicht im Zwischenspeicher und wurden nicht erneut gelesen.

**Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 3, Klasse 4: 5.**

## Klasse 2: Fehlende Voraussetzung oder zu sicher

**2.1 § 52 lit a: Dulden ohne die Voraussetzung der eigenen Nichtbefugnis**
`Fangregeln.lean:356`, `duldenVerboten`.
„Es ist verboten, a) ohne im betreffenden Fischwasser zum Fischen befugt zu sein, nicht verpackte … Fischereigeräte … mitzuführen
oder … zu halten oder deren Mitführen oder Halten durch nicht zur Fischerei befugte Angehörige oder Angestellte zu dulden“. Das
„ohne … befugt zu sein“ steht vor allen drei Handlungen. Das Modell fragt nur nach der Befugnis der Angehörigen: Duldet die
befugte Pächterin, dass ihr unbefugter Sohn ein unverpacktes Gerät im Boot mitführt, ergibt `duldenVerboten` `some true`.
Auch der Ort (Wasserfahrzeug, Badeanstalt, Anlage), den der Docstring nennt, ist keine Eingabe.
Vorschlag: Eingaben `befugt` (der duldenden Person) und Ort, etwa als `Lage`; Ergebnis nur bei `!befugt` und einem Ort der lit a.

**2.2 § 32 Abs 2: Wahlberechtigung nur aus der Beitragspflicht**
`Ausschuss.lean:123-126`, `stimmen`.
Gewählt wird „von den Fischereiausübungsberechtigten, die einen Wirtschaftsbeitrag (§ 26) zu entrichten haben“. Docstring und
Eingaben verlangen nur die Beitragspflicht. § 27 Abs 1 zählt die Fischereiausübungsberechtigten auf; der Fischereiberechtigte bei
Bewirtschaftung nach § 23 (`Stellung.berechtigter23`, beitragspflichtig) steht dort nicht (genannt sind Pächter und Bewirtschafter
der Pachtreviere und die Stadt Wien als Verwalterin). `stimmen tag true 5000` gibt ihm zwei Stimmen.
Vorschlag: Eingabe `ausuebungsberechtigt` ergänzen, ohne sie `some 0`; Docstring berichtigen.

**2.3 § 55 Abs 1: Der Fischereiausübungsberechtigte selbst braucht im Modell eine Lizenz**
`Lizenz.lean:132` und `:142`, `lizenzNoetig`, `ausweise`, `Fischer`.
Die Lizenz ist eine „schriftliche Bewilligung des Fischereiausübungsberechtigten“. Fischt die Pächterin allein, ist
`inGesellschaft` nach dem Wortsinn des Feldes nicht erfüllt: `lizenzNoetig tag ⟨false, false, true, false, false, false⟩ = some ja`
und `ausweise` `some nein`.
Vorschlag: Feld `selbstBerechtigt` (dann keine Lizenz, Karte nach § 27 Abs 1 nötig) oder im Docstring als Annahme nennen:
„Die Person ist nicht selbst fischereiausübungsberechtigt.“

**2.4 § 27 Abs 4 fehlt bei der Ausstellung einer Lizenz**
`Lizenz.lean:153`, `weitereLizenz`.
Der Docstring fragt: „Ist die Ausstellung einer weiteren Lizenz zulässig?“ Nach § 27 Abs 4 darf der Berechtigte die Lizenz
(außer in den Fällen des § 27 Abs 2 und des § 27a Abs 2) nur Personen mit gültiger Fischerkarte oder Fischergastkarte ausstellen.
`weitereLizenz tag 0 none = some true` ohne jede Angabe zur Karte.
Vorschlag: Eingabe zur Karte (und Ausnahme) ergänzen, oder Funktion und Docstring auf die Höchstzahl beschränken
(„Hindert die Höchstzahl nach § 55 Abs 3 eine weitere Lizenz nicht?“).

## Klasse 3: Kleineres

**3.1 § 27a vor dem 14. April 2018** (`Lizenz.lean:132`, `lizenzNoetig`; Korrektur zu 1.5 des ersten Reviews).
`ausweise` prüft `stand27a`, `lizenzNoetig` nicht: Für den 1. Mai 2017 gibt es mit `assistiert27a` `some offen`, obwohl der
Kopf § 27a erst ab 14. April 2018 führt. Vorschlag: dieselbe Bedingung wie in `ausweise`.

**3.2 § 26 Abs 1 Satz 2** (`Ausschuss.lean:85`, `beitragspflichtig`). „Für jedes Fischwasser ist der Wirtschaftsbeitrag nur
einmal zu entrichten.“ `.eigentuemerSelbst` und `.bewirtschafter12` sind für dasselbe Wasser beide `some true`; der Satz steht
weder im Docstring noch unter „Nicht modelliert“. Vorschlag: als nicht modelliert führen.

**3.3 § 39 Abs 2** (`Nachbarn.lean:124`, `befestigen`). Das Recht steht nur den in Abs 1 Genannten zu („Das gleiche gilt“).
Die Funktion hat keine Eingabe zur Person und gibt jedem `ja`. Vorschlag: `Person` als Eingabe oder Annahme im Docstring.

## Klasse 4: Prosa

* `Fragen/WienFischfang.lean`: Die Fragen zu Lizenz, Wiederantritt, Auto, Hochwasser und Festnahme nennen Wien nicht. Vorschlag:
  „in Wien“ in jede Frage.
* `Lizenz.lean:43` und `:192` (Befund und Docstring zu `begleitung_ohne_lizenz`): „die Karte bleibt nötig (anders nur bei
  Assistenz)“. Auch Unmündige, denen das Fischen gestattet wurde, brauchen keine Karte (§ 27 Abs 2 und 3, § 30 lit a).
* `Fangregeln.lean:401`, `selbstaendigerVerfall`: Der Docstring sagt „Ohne Stichtag“, der Code gibt vor 2014 `none`.
* `Befugnisse.lean:244`, `neueEinwendungZulaessig`: „nur dann unzulässig“; § 61 Abs 8 Satz 2 sagt „so sind diese nicht
  zulässig, wenn“. Das „nur“ streichen oder als Lesart nennen.
* `Befugnisse.lean:197`, `beschlagnahme`: Die Parameter `frischeTat` und `verdaechtig` sagen nicht, welcher Tat; lit f verlangt
  eine nach diesem Gesetz oder einer Verordnung dazu strafbare Handlung. Im Docstring nennen.

## Erledigung

| Fund | Behandlung |
|---|---|
| 2.1 | Behoben: `duldenVerboten` fragt nach dem Ort und der Befugnis der duldenden Person; für selbst Befugte `offen`. |
| 2.2 | Behoben: `stimmen` verlangt zusätzlich die Ausübungsberechtigung (Einordnung des § 23 Berechtigten als Lesart genannt). |
| 2.3 | Als Annahme ausgewiesen (`Fischer`): Die Person ist nicht selbst Fischereiausübungsberechtigte. |
| 2.4 | Behoben: umbenannt in `hoechstzahlGewahrt`, Docstring auf die Höchstzahl beschränkt. |
| 3.1 | Behoben: § 27a erst ab dem Stichtag. |
| 3.2 | Unter „Nicht modelliert“ aufgenommen. |
| 3.3 | Als Annahme im Docstring genannt. |
| 4 | Wien in den Fragen genannt, Unmündige ergänzt, zwei Docstrings berichtigt, „nur“ gestrichen und Gegenschluss als Lesart genannt, Bezug bei `beschlagnahme` erklärt. |

## Nachtrag: Endkontrolle vor dem PR

Eine weitere Durchsicht (Claude) der Definitionen gegen den Wortlaut fand einen Fehler der Klasse 1: `verfall` erklärte verbotene
Geräte nach § 65 Abs 1 ohne Rücksicht auf ihre Herkunft für verfallen, also auch gestohlene. Der Text nennt nur Eigentum des Täters
oder eines Mitschuldigen und Überlassung durch den Verfügungsberechtigten. Behoben: Die Herkunft ist jetzt eine Eingabe
(`Herkunft`), für weder eigene noch überlassene Geräte ist das Ergebnis `offen`; Satz, Befund und Beispiele sind angepasst.

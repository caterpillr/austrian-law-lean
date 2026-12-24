# Review (zweite, unabhängige Prüfung): Hausbesorgergesetz, Dienstverhinderung, Entlassung, Austritt, Räumung und Pflichten

Gegenstand: `AustrianLawLean/HbG/Dienstverhinderung.lean`, `HbG/Entlassung.lean`, `HbG/Raeumung.lean`, `HbG/Pflichten.lean`,
die Änderungen in `HbG/Beendigung.lean` und `HbG/Entgelt.lean`, `AustrianLawLean/Fragen/Hausbesorger.lean`. Gelesen: die
gespeicherte Gesamtfassung, die früheren Fassungen der §§ 14, 14b und 17 und die Trefferlisten. Nichts neu aus dem RIS geholt,
nicht gebaut; alle Aussagen über das Verhalten der Funktionen sind von Hand nachvollzogen.

## Vorgehen

Zuerst aus dem Gesetzestext beantwortet (Grenztage zu § 14 Abs 1, § 21 Z 2, § 22 Abs 2, § 23 Abs 2 und 3, § 24, § 30), dann mit
dem Modell verglichen. Die Grenztage der Beispiele und die Antworten der Fragen stimmen mit dem Wortlaut überein, mit der
Einschränkung in Fund 3. Von den als nicht modelliert oder wirkungslos geführten Abschnitten nachgelesen: § 5 (hat eigene
Regeln, richtig als nicht modelliert geführt), § 29 (nicht modelliert, richtig), § 30a (ohne eigene Rechtsfolge, richtig).

**Kein Fund der Klasse 1.**

## Klasse 2

1. **`HbG/Raeumung.lean`, `antragsfristGewahrt`: Abschneiden der Tageszahl am Jahresanfang 2000.** Liegt `ablauf` so früh im
   Jänner 2000, dass der rechnerisch letzte Antragstag vor dem 1. 1. 2000 liegt, klemmt `Datum.toTag ablauf - antragVorlaufTage art`
   auf 0 und wird vom 1. 1. (Samstag) auf den 3. 1. verschoben. Gegenbeispiel: `antragsfristGewahrt .entlassung ⟨2000, 1, 3⟩
   ⟨2000, 1, 3⟩` ergibt `.offen`; vier Tage vor dem 3. 1. 2000 ist der 30. 12. 1999, der Antrag am Ablauftag ist also jedenfalls
   verspätet. Die Sperre vor 2000 prüft nur `antrag` und `ablauf`. Vorschlag: auch `.offen` ohne Rechnung, wenn
   `Datum.toTag ablauf < antragVorlaufTage art`, mit Vermerk im Docstring, oder diesen Fall als `.nein` begründen (nur wenn
   `antrag` im gezählten Zeitraum liegt, ist er sicher nach dem rechnerischen Tag). Praktisch ohne Gewicht.

## Klasse 3

2. **Die nach dem ersten Review eingebauten Datumssperren sind nur zum Teil geprüft.** Ohne jedes Beispiel vor 2000:
   `raeumungsfristEnde`, `rekursfrist`, `hoechstTermin` bzw. `terminZulaessig` und der Tag `erhoben` in
   `einwendungenRechtzeitig`. Wer dort die Sperre streicht, bricht keinen Satz. `raeumungsfristNachTod` wird nur mit
   `⟨1970, 6, 30⟩` geprüft, nicht an der Grenze 31. 12. 1999 / 1. 1. 2000; `verzug` und `antragsfristGewahrt` haben keinen
   Fall am 1. 1. 2000, und bei `antragsfristGewahrt` liegen im Beispiel beide Tage vor 2000 (die Konjunktion bleibt ungeprüft).
   Vorschlag, etwa: `raeumungsfristEnde .entlassung ⟨1999, 12, 31⟩ = none`, `rekursfrist ⟨1999, 12, 31⟩ = none`,
   `hoechstTermin .entlassung ⟨1999, 12, 31⟩ = none`, `raeumungsfristNachTod ⟨1999, 12, 31⟩ 12 false = none`, je ein
   `isSome` am 1. 1. 2000.

3. **`Fragen/Hausbesorger.lean`, `frage_verzug`: „Berechtigt mich das zum Austritt? Ja“ ist weiter als der Satz.** Bewiesen
   ist, dass das Beispiel des § 21 Z 2 erfüllt ist. In der Frage hat der Hauseigentümer am 11. März schon bezahlt; ob danach noch
   ausgetreten werden kann (Rechtzeitigkeit der Erklärung, Wegfall des Rückstands), prüft das Modell nicht. „Nicht modelliert“
   in `HbG/Entlassung.lean` nennt die Verwirkung nur für die Entlassung. Die Rechtsprechung dazu ist hier nicht geprüft.
   Vorschlag: Antwort „Der Austrittsgrund des § 21 Z 2 ist erfüllt; ob ein Austritt nach der Zahlung noch zulässig ist, prüft
   das Modell nicht“ und den Punkt unter „Nicht modelliert“ auf den Austritt erweitern.

## Klasse 4

4. **`HbG/Dienstverhinderung.lean`, Befund „Die Fassung bis 2000 gibt in keiner Woche mehr“:** „zwei Wochen weniger volles
   Entgelt und kein halbes“ gilt nur bei Krankheit; bei Arbeitsunfall und Berufskrankheit sind beide Fassungen gleich
   (`prozentStand`). Vorschlag: „bei Krankheit“ ergänzen.
5. **`HbG/Entlassung.lean`, Befund „Das Verhalten der Mitbewohner zählt nur in Z 2“:** `mitbewohner_nur_nach_aufforderung`
   sagt nur etwas über `z2`. Dass die anderen Ziffern es nicht zählen, liegt daran, dass `Vorfall.straftat`, `.ehre`, `.pflicht`
   und `.wohnungsfuersorge` keinen Täter führen; wer dort die Tat eines Mitbewohners einsetzt, erhält `ja`. Vorschlag: im
   Docstring von `Vorfall` sagen, dass diese Konstruktoren eine Handlung des Hausbesorgers selbst meinen, und den Befund so
   fassen.
6. **`HbG/Raeumung.lean`, Dateikopf:** „Für frühere Tage geben die Fristfunktionen `none` bzw. `offen`“ gilt nicht für
   `titelAusserKraft` (keine Sperre). Außerdem fehlt der Abschnitt `## Rechtsprechung`: die Abfragen zu §§ 23 und 24 ohne Treffer
   sollten dort stehen. § 23 Abs 8 (kein Kostenersatz) ist zitiert, aber weder modelliert noch unter „Nicht modelliert“ genannt.
7. **Satznamen:** Mehrere Sätze der neuen Module tragen Namen, die es in anderen Modulen schon gibt (etwa
   `einwendungen_beispiele`, `verzug_beispiele`, `widerruf_beispiele`, `tod_beispiele`, `entgelt_beispiele`). AGENTS.md verlangt
   im ganzen Projekt eindeutige Namen; Vorschlag: mit Kürzel des Gegenstands versehen, zuerst die in Modultabelle und
   Befunden genannten.

## Ohne Beanstandung

`entlassungsgrundAm` (31. 12. 1974 `none`, 1. 1. 1975 beurteilt), `verzug` (achter Tag, Samstag), `einwendungsfrist`
(Karfreitag), `hoechstTermin` (30. 9. bzw. 28. 5.), die Staffeln des § 14 samt § 31 Abs 1c, die Stellen des § 14 Abs 2 je
Zeitraum, §§ 14b und 17, §§ 26 und 30.

`HbG/Beendigung.antragRechtzeitig` (unverändert) entscheidet die rückwärts gerechnete Antragsfrist ohne Verschiebung mit
`false`, wo `antragsfristGewahrt` `offen` gibt. Das ist Bestand und in der Beschreibung des Beitrags genannt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: liegt nur der rechnerisch letzte Antragstag vor 2000, ausdrücklich `offen` (nicht gerechnet); Beispiel. |
| 2 | Behoben: `raeumung_vor_2000` und `raeumung_verfahren_vor_2000`. |
| 3 | Behoben: Die Frage sagt nur, dass der Austrittsgrund erfüllt war; die Zulässigkeit nach Zahlung steht als nicht geprüft da und unter „Nicht modelliert“. |
| 4 | Behoben: „bei Krankheit“ ergänzt. |
| 5 | Behoben im Docstring von `Vorfall` und im Befund. |
| 6 | Behoben: Kopf nennt die Ausnahme `titelAusserKraft`, Abschnitt „Rechtsprechung“ ergänzt, § 23 Abs 8 unter „Nicht modelliert“. |
| 7 | Behoben: doppelte Satznamen mit Kürzel versehen, Verweise nachgezogen. |

## Nachtrag: letzte Durchsicht vor dem PR (weitere KI-Sitzung)

Alle neuen Definitionen gegen den Gesetzestext gelesen, § 14 auch gegen die Fassung bis 2000. Behoben: Ob eine Vertragspflicht
„wesentlich“ ist (§ 20 Z 4 HbG), war in `HbG.Entlassung.z4` ein `Bool`; es ist eine Wertung und kann jetzt offen bleiben
(`hbg_entlassung_beispiele`).

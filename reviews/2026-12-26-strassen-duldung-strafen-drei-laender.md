# Semantische Prüfung: Straßengesetze NÖ, Burgenland, Salzburg (Widmung, Planungsgebiete, Nachbarpflichten, Strafen)

Umfang: `AustrianLawLean/NOeStrG/Anrainer.lean`, `AustrianLawLean/BgldStrG/Anrainer.lean`,
`AustrianLawLean/SbgStrG/Anrainer.lean`, `AustrianLawLean/Fragen/StrassenAnrainerOst.lean`. Die Fragen wurden zuerst allein aus dem
Gesetzestext beantwortet, danach mit den Modulen verglichen. Stichproben in der Rechtsprechung: VwGH zu „LStG NÖ 1999 §7“
(10 Rechtssätze, deckt sich mit dem Prüfblatt), „§14“ und „LStG Slbg 1972 §21“ (kein Treffer). Lean wurde nicht gebaut.

Klassen: 1 falsches Ergebnis, 2 überzogen oder irreführend, 3 kleiner, 4 Prosa.

## Klasse 1

### 1.1 Bgld: Eine Absperrung nach Ablauf der 20 Jahre hebt die stillschweigende Widmung auf
`BgldStrG.Anrainer.fristBeginn`, `stillschweigendGewidmet`. Jede spätere `letzteVorkehrung` setzt den Fristbeginn neu, auch wenn die
20 Jahre schon voll waren. Beispiel: `musterDuldung` (seit 1. 4. 2007) mit Vorkehrung am 1. 1. 2028 ergibt am 1. 6. 2028 `nein`, obwohl
die Widmung am 1. 4. 2027 eingetreten ist. § 3 Abs 2 verlangt 20 Jahre Duldung ohne solche Zeichen. Eine öffentliche Straße endet durch
Auflassung mit Verordnung (§ 5 Abs 3), und Behinderungen sind zu beheben (§ 3 Abs 7, § 41 lit a).
Vorschlag: Liegt die Vorkehrung nach einem schon vollen Zeitraum (`seit.plusJahre 20 ≤ v`), den ersten Zeitraum gelten lassen; Satz und
Grenztage dazu.

### 1.2 Sbg: Ohne eigenes Verlangen „trägt die Gemeinde nichts“
`SbgStrG.Anrainer.grundkostenAnteil`. § 21 Abs 1 letzter Satz: Kommen mehrere Gemeinden in Frage, „trifft diese Verpflichtung alle
Gemeinden, wenn das oder die Verlangen für den größeren Teil der zu bauenden oder zu übernehmenden Straßen gestellt worden ist“. Eine
Gemeinde ohne eigenes Verlangen zahlt dann mit, das Modell gibt `some 0`, und der Kommentar am Beispiel sagt es ausdrücklich. Der Satz
fehlt auch unter „Nicht modelliert“.
Vorschlag: Eingabe „mehrere Gemeinden, Verlangen für den größeren Teil“ ergänzen (dann Verpflichtung dem Grunde nach; die Aufteilung
zwischen den Gemeinden nennt der Text nicht).

### 1.3 NÖ: Widersetzung nach vollen 30 Jahren ergibt ein festes „nein“
`NOeStrG.Anrainer.fristBeginn`, `istGemeindestrasse`. Benützung seit 1960, Widersetzung 2023: `nein`. § 7 Abs 1 lässt die Straße als
Gemeindestraße „gelten“, § 7 Abs 4 kennt den Zeitpunkt, ab dem das so ist. VwGH 2004/05/0164 (gegenwartsbezogen, Widersetzung
unterbricht die „erforderliche“ Frist) sagt nichts Ausdrückliches darüber, ob eine Widersetzung einen schon eingetretenen Status
beseitigt. Zusätzlich setzt eine Widersetzung, die nach dem Stichtag liegt, die Frist ebenfalls neu.
Vorschlag: Waren die 30 Jahre vor der Widersetzung voll, `offen` (Lesart nennen); Widersetzungen nach dem Stichtag nicht beachten.

## Klasse 2

### 2.1 Köpfe versprechen `none` vor dem Geltungsbeginn, die Funktionen haben keine Datumsprüfung
NÖ: `duldungspflicht` und `schadensfolge` (§ 14) haben kein Datum, `geltung14` wird nirgends verwendet. Bgld: nur
`stillschweigendGewidmet` prüft `geltungAlt`; `befristungZulaessig`, `verlaengerungZulaessig`, `ausnahmeZuzulassen`,
`waldAnordnungMoeglich`, `pfluegenErlaubt`, `schadenersatz` (§§ 24, 33, 34) nicht. Sbg: §§ 16, 20, 22 ebenso ohne die im Kopf genannte
Grenze 1972.
Vorschlag: Abschnitt „Geltungsbeginn“ auf die Funktionen mit Stichtag einschränken (oder Stichtage ergänzen), `geltung14` streichen.

### 2.2 NÖ: „Schweigen gibt keine Zustimmung“ ruht auf der Identität
`zustimmungVorhanden erteilt := erteilt`; `schweigen_gibt_keine_zustimmung` (in der Modultabelle) und `frage_noe_schweigen` beweisen
damit nur `false = false`. Die Antwort „Nein, Sie dürfen nicht bauen“ gilt außerdem nicht ohne Vorbehalt (vor der Kundmachung anhängiges
Verfahren, Flurverfassung, außer Kraft getretene Verordnung).
Vorschlag: eine Funktion „darf gebaut werden“ aus `inKraft`, `pruefe` und erteilter Zustimmung/Bewilligung, ohne Einfluss der
verstrichenen Zeit, mit Satz darüber; `zustimmungVorhanden` streichen; in der Antwort die Ausnahmen nennen.

### 2.3 Weitere Identitäten; „zulässig“ aus nur notwendiger Bedingung
`BgldStrG.Anrainer.ableitungErlaubt` (auch in `frage_bgld_dachwasser`) und `SbgStrG.Anrainer.verordnungZulaessig` sind Identitäten.
`verordnungZulaessig true = true` heißt „zulässig“, obwohl § 20 Abs 1 mehr verlangt (Sicherung des Baus oder der Umlegung,
Stellungnahme der Gemeinden).
Vorschlag: `verordnungZulaessig` dreiwertig (ohne Flächenwidmungsplan sonst `nein`, sonst höchstens `offen`, oder die weiteren
Voraussetzungen als Eingaben); `ableitungErlaubt` mit `zustimmungMoeglich` verbinden oder streichen.

### 2.4 Bgld: „Nachbarpflichten“, aber § 34 Abs 2 bis 4 fehlen ohne Hinweis
Duldung von Wasserabfluss, Schneeräumgut und Gräben (Abs 2), Schneezäune samt Schadensvergütung (Abs 3), Weide- und Nutzungsverbot
(Abs 4) sind weder modelliert noch unter „Nicht modelliert“ genannt; dort stehen nur Abs 6 Satz 1 und Abs 7. Ebenso fehlt § 24 Abs 6
Satz 2 (Außerkrafttreten mit Fertigstellung).
Vorschlag: modellieren (Abs 2 und 3 sind das Gegenstück zum NÖ § 14) oder unter „Nicht modelliert“ aufnehmen.

## Klasse 3

* **`SbgStrG.zustimmungZuErteilen`, `frage_sbg_zufahrt`:** eine Sammelwertung für Straßenbauinteressen und Verkehr; die Frage („nur
  Verkehr unbeeinträchtigt“) kann der Satz nicht unterscheiden. Vorschlag: zwei Parameter, Satz „Verkehr `nein`, Straßenbau `ja` ⇒ keine
  Pflicht“.
* **§ 26 gilt nach § 42 auch für durch Verordnung bestimmte andere Straßen:** fehlt unter „Nicht modelliert“ (nur im Prüfblatt).
* **`SbgStrG.grundkostenAnteil`, Grenztag:** § 47 Abs 4 sagt „nach dem“ 1. 10. 2001, das Modell rechnet ab dem 1. 10. selbst; der Kopf
  sagt „nach“. Vorschlag: am 1. 10. 2001 `none` oder die Lesart nennen. „auf halbe Cent nach unten gerundet“ ist falsch: auf ganze Cent.
* **`BgldStrG.vomVerbotErfasst`:** § 24 Abs 4 verbietet nur Bauvorhaben nach § 15 Bgld. BauG; die Funktion meldet jede nicht vorher
  begonnene Sache als erfasst. Vorschlag: Eingabe `istBauvorhaben`.
* **`BgldStrG.schadenersatz`:** „soweit es sich um den Ersatz von Sachschäden an Bauwerken … handelt“ begrenzt den Anspruch ohne
  Verschulden auf diesen Schaden; `ja` und `frage_bgld_bauarbeiten` klingen nach Ersatz der Beeinträchtigung überhaupt. Vorschlag: im
  Docstring und in der Antwort „nur für diesen Schaden“.
* **`BgldStrG.strafrahmen`:** `some 0` für „nach § 41 nicht strafbar“, auch wenn die Tat anderweitig strafbar ist. Vorschlag: eigener
  Konstruktor oder `Wertung`, keine Ersatzzahl 0.
* **Nicht ausgewiesene Lesarten NÖ:** bei `altesMerkmal` zählen Verkehrsbedürfnis, Personenkreis und Widersetzung nicht; die Vergütung
  des § 14 Abs 4 Satz 2 wird auf Abs 1 und Abs 2 Z 1 und 2 beschränkt (Satz 2 selbst nennt keine Einschränkung, die Beschränkung folgt aus
  dem Zusammenhang mit Satz 1). Beide unter „Lesarten“ nennen.
* **Prüfblatt, „ohne Wirkung“:** NÖ § 11 ist nicht ohne Wirkung: § 14 Abs 4 Satz 4 wendet § 11 Abs 4 und 5 sinngemäß an (Bemessung,
  drei Monate für die Neufestsetzung durch das Gericht). Im Kopf steht nur „Höhe der Entschädigung“ als nicht modelliert; die
  Dreimonatsfrist dort nennen. Sbg § 42 siehe oben. Bgld § 26 und § 37, Sbg § 23 und NÖ § 15 geben keinen weiteren Fund.

## Klasse 4

* `SbgStrG.strafbar44`: Der Docstring beschreibt `some none` / `some (some n)`, der Typ ist `Option Wertung`.
* `NOeStrG`, „Sechs Wochen“: Der Kopf sagt, das Ende werde verschoben; `behoerdeAnrufbar` lässt dazwischen `offen`.
* `frage_bgld_dachwasser`, `frage_bgld_pfluegen`: „Burgenland“ in den Fragetext aufnehmen.
* `BgldStrG`, Überschrift „Anschlüsse und Betriebe an Landesstraßen“: § 35 gilt auch für Gemeindestraßen und Güterwege.
* `BgldStrG.pfluegenErlaubt`: Der Docstring sollte sagen, dass der Abstand nach § 32 Abs 3 gemessen wird (etwa ab äußerem Grabenrand).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 Vorkehrung nach vollen 20 Jahren | `Duldung.vorkehrungen` ist jetzt eine Liste; `zwanzigJahreOhneVorkehrung` prüft jeden möglichen Zeitraum, eine spätere Vorkehrung ändert nichts (Beispiel 1. 1. 2028). |
| 1.2 Mehrere Gemeinden (§ 21 Abs 1) | `grundkostenAnteil` hat die Eingaben `mehrereGemeinden` und `verlangtFuerGroesserenTeil`; Ergebnistyp `Anteil` mit `nichtGeregelt`; Satz `ohne_eigenes_verlangen_zahlt_mit`. |
| 1.3 Widersetzung nach 30 Jahren oder nach dem Stichtag | nach vollen 30 Jahren `offen`, nach dem Stichtag unbeachtlich; Lesart im Kopf, Beispiel. |
| 2.1 Geltungsbeginn | Kopf nennt je Modul, welche Funktionen ein Datum prüfen und welche die Fassung ab welchem Tag beschreiben. |
| 2.2 `zustimmungVorhanden` als Identität | ersetzt durch `darfGebautWerden`; Satz `schweigen_gibt_keine_zustimmung` neu; Frage nennt die Ausnahmen. |
| 2.3 `ableitungErlaubt`, `verordnungZulaessig` | gestrichen; Voraussetzung unter „Nicht modelliert“. |
| 2.4 § 34 Abs 2 und 3, § 24 Abs 6 Satz 2 | `ausgleich` mit Satz `entschaedigung_nur_fuer_graeben`; § 34 Abs 4 und § 24 Abs 6 Satz 2 unter „Nicht modelliert“. |
| 3 § 26 Sammelwertung, § 42, § 47 Abs 4 | zwei Wertungen; § 42 unter „Nicht modelliert“; der 1. 10. 2001 selbst gibt `none`; Rundung auf ganze Cent. |
| 3 `vomVerbotErfasst`, `schadenersatz`, `strafrahmen` | Eingabe `bauvorhaben`; „soweit“ in Docstring und Frage; Ergebnistyp `Strafe` mit `nichtNach41`. |
| 3 NÖ Lesarten, § 11 Abs 4 und 5 | im Kopf genannt. |
| 4 Prosa | Docstring `strafbar44`, Kopf zu den sechs Wochen, Burgenland in den Fragen, Überschrift §§ 35 und 36, Messweise 4 m berichtigt. |

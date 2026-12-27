import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Übergangsbestimmungen aus BGBl. Nr. 408/1990 (Art. 24 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AlVG (Gesetzesnummer `10008407`): Art. 24 (`NOR12161615`).

Zitate:
* **Art. 24 AlVG (BGBl. Nr. 408/1990):**
  * Art 24 Abs 1 Satz 1: „Die Art. I bis VIII und die Art. XI bis XXII treten mit 1. Juli 1990 in Kraft, soweit Abs. 3 nichts anderes bestimmt.“
  * Art 24 Abs 3 Satz 1: „Ansprüche nach diesem Bundesgesetz haben nur Eltern, Adoptiv- oder Pflegeeltern, wenn das Kind nach dem 30. Juni 1990 geboren wurde.“
  * Art 24 Abs 3 Satz 2: „Die Meldefristen für die Inanspruchnahme von Karenzurlauben oder von zu vereinbarenden Teilzeitbeschäftigungen verlängern sich nach Geburten, die zwischen dem 1. Juli 1990 und der Kundmachung dieses Bundesgesetzes erfolgen, um vier Wochen nach der Kundmachung dieses Bundesgesetzes.“
  * Art 24 Abs 3 Satz 3: „Ansprüche von Eltern, Adoptiv- oder Pflegeeltern, deren Kind vor dem 1. Juli 1990 geboren wurde, richten sich nach den gesetzlichen Bestimmungen, die unmittelbar vor ihrer Änderung durch dieses Bundesgesetz gegolten haben.“
  * Art 24 Abs 5 Satz 1: „Abs. 3 gilt nicht für die Anwendung“
  * Art 24 Abs 5 Z 1: „des § 22 Abs. 4 des Gehaltsgesetzes 1956 auf Karenzurlaube nach § 75 a BDG 1979 und“
  * Art 24 Abs 5 Z 2: „der §§ 76 und 81 der Bundesforste-Dienstordnung 1986 auf Karenzurlaube nach § 56 a der Bundesforste-Dienstordnung 1986.“
  * Art 24 Abs 6 Satz 1: „Abs. 3 gilt für die Anwendung“
  * Art 24 Abs 6 Z 1: „der §§ 35, 55 und 65 a des Vertragsbedienstetengesetzes 1948 nur hinsichtlich der Anspruchsfälle des § 35 Abs. 3 Z 3 und 4 des Vertragsbedienstetengesetzes 1948 und“
  * Art 24 Abs 6 Z 2: „der §§ 67 und 95 c der Bundesforste-Dienstordnung 1986 nur hinsichtlich der Anspruchsfälle des § 67 Abs. 3 Z 3 und 4 der Bundesforste-Dienstordnung 1986.“
  * Art 24 Abs 11: „Mit der Vollziehung des Art. XXI ist der Bundesminister für Arbeit und Soziales betraut.“
  * Art 24 Abs 12: „Art. XXI Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 tritt mit 1. Juli 1996 in Kraft.“
  * Art 24 Abs 13: „Art. XXI tritt mit Ablauf des 31. Dezember 1997 außer Kraft.“
  * Art 24 Abs 14: „Für die bis 31. Dezember 1997 eingebrachten Anträge ist Art. XXI in der Fassung der Bundesgesetze BGBl. Nr. 408/1990 und 201/1996 mit der Maßgabe weiterhin anzuwenden, daß Anträge auf Beihilfen spätestens innerhalb von fünf Monaten nach der erfolgten Wiedereinstellung bei der nach dem Standort des Betriebes zuständigen regionalen Geschäftsstelle des Arbeitsmarktservice einzubringen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz und VwGH, Abfrage zur Norm „AlVG 1977“ mit dem Suchwort ‚BGBl. Nr. 408/1990‘ im Volltext, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: so nicht auffindbar; die Übergangsbestimmung steht im RIS nicht unter einem eigenen Paragrafen des AlVG). Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfragen ohne Rechtssatz (nicht entschieden):
* **Verlängerung der Meldefrist (Abs 3 Satz 2):** Die Meldefristen „verlängern sich … um vier Wochen nach der Kundmachung“. Gemeint sein kann, dass die Frist vier Wochen nach der Kundmachung endet (`bisVierWochenNachKundmachung`), oder dass sich die bisherige Frist um vier Wochen verlängert (`umVierWochen`). Das Modell führt beide Lesarten (`Lesart`) und entscheidet nicht.
* **Grenze der Geburten (Abs 3 Satz 2):** „zwischen dem 1. Juli 1990 und der Kundmachung“ sagt nicht, ob der Tag der Kundmachung eingeschlossen ist. Das Modell schließt beide Grenztage ein (Annahme, nicht entschieden); eine Geburt am Tag nach der Kundmachung bleibt außerhalb. Die Verlängerung kürzt die bisherige Frist nie (Lesart A ergibt den späteren Tag).
* **Antragsfrist von fünf Monaten (Abs 14):** Ob die Frist des Abs 14 nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben wird und ob der Postlauf eingerechnet wird, sagt der Text nicht. Das Modell urteilt in `antragRechtzeitig` nur außerhalb des Zwischenbereichs (`ja` bis zum unverschobenen Ende, `nein` danach, dazwischen `offen`); es rechnet ohne Postlaufeinrechnung (maßgeblich ist das Einlangen). Ein Werktagskalender der Fristberechnung (`AustrianLawLean.AVG.Fristen`) liegt erst ab dem Jahr 2000 vor, die Frist des Abs 14 lief aber 1997/98 ab: Das verschobene Ende wird deshalb nicht berechnet; der Zwischenbereich reicht bis zur größten Verschiebung (`maxVerschiebung`, 14 Tage), `antragFristEndeSpaetestens`. Die Frist ist zudem mit Abs 14 Satz 1 verknüpft: Anträge nach dem 31. Dezember 1997 sind nicht erfasst (`nein`); vor der Wiedereinstellung sagt der Text nichts (`offen`). Datumsfälle vor 2000 liefern so keine sinnlosen Tagesnummern.
* **Mehrfach vergebener Schlüssel:** In der Fundstelle des RIS steht die Anmerkung zu den Abs 7 bis 10 unter derselben Satzbezeichnung wie die Absatznummer 6 (`art24/abs6/satz1`); das Modell behandelt sie als Anmerkung.

## Befunde

* **Kinder nach dem Stichtag (`anspruch_beispiele`):** Ansprüche nach diesem Bundesgesetz hat nur, wer ein nach dem 30. Juni 1990 geborenes Kind hat; für davor geborene Kinder gilt das bisherige Recht (`fassung_beispiele`).
* **Meldefristen (`meldefrist_beispiele`):** Bei Geburten zwischen dem 1. Juli 1990 und der Kundmachung verlängert sich die Frist, beide Lesarten, beidseitig.
* **Dienstrecht (`abs3_beispiele`):** Abs 3 gilt nicht für die in Abs 5 genannten Normen, für die in Abs 6 genannten nur bei Anspruchsfällen nach Z 3 und 4.
* **Art. XXI (`artXXI_beispiele`, `antrag_beispiele`):** In Kraft seit 1. Juli 1990 (Abs 1 Satz 1); nur die Fassung BGBl. Nr. 201/1996 ab 1. Juli 1996 (Abs 12); außer Kraft mit Ablauf des 31. Dezember 1997; für bis dahin eingebrachte Anträge weiter anzuwenden. Die Antragsfrist des Abs 14 wird als Wertung mit `offen` im Zwischenbereich der Verschiebung geführt, verknüpft mit der Einbringungsgrenze 31. 12. 1997 (`antrag_beispiele`).

**Annahmen:** (0) Der Tag der Kundmachung zählt zum Zeitraum der Geburten (siehe Spannungen). (1) Die Regeln haben heute keine laufenden Anwendungsfälle mehr; sie werden als Stichtagsregeln abgebildet. (2) Die Eltern-, Adoptiv- oder Pflegeeltern-Eigenschaft ist Eingabe. (3) „Kundmachung“ ist ein Tag als Eingabe; sein Datum steht nicht in diesem Text.

## Mutationstest

`tools/mutiere.py`, 126 Mutanten, 117 gültig, 115 getötet, 2 überlebt, 9 ungültig (nach der Zweitlesung mit `antragRechtzeitig` über Datum, `antragFristEndeSpaetestens` und `plusTageEinzeln`). Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer. Definitionen ohne gültigen Mutanten (`plusTageEinzeln`, `antragFristEndeSpaetestens`): Handmutanten (mit `lake env lean` geprüft, getötet): ein Tag mehr in `plusTageEinzeln` und 13 statt `maxVerschiebung` Tage in `antragFristEndeSpaetestens` brechen `antrag_beispiele`. Überlebende, beide äquivalent: `spaeter` mit `lt` statt `le` (bei gleichen Tagen ist das Ergebnis dasselbe) und `spaeter` mit vertauschten Argumenten (der spätere von zwei Tagen ist symmetrisch). Der frühere Mangel (Lesart A verkürzte die Frist) ist durch die Beispiele mit bisherigem Fristende nach dem Tag vier Wochen nach der Kundmachung in `meldefrist_beispiele` gebunden.

## Nicht modelliert

* @nicht-modelliert art24/abs1/satz2: Anmerkung des RIS (Abs 2 betrifft das Landarbeitsgesetz 1984), kein Normtext des AlVG.
* @nicht-modelliert art24/abs3/satz4: Anmerkung des RIS (Abs 4 Inkrafttretensbestimmung), kein Normtext.
* @nicht-modelliert art24/abs6/satz1: Anmerkung des RIS (Abs 7 bis 10 betreffen das ASVG, das Betriebshilfegesetz, Inkrafttreten und Vollziehung), kein Normtext des AlVG.
* @nicht-modelliert art24/abs11: Vollzugsklausel (Betrauung des Bundesministers für Arbeit und Soziales für Art. XXI); keine prüfbare Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 24 BGBl. Nr. 408/1990 (Geburtsstichtag 1. Juli 1990, Meldefristen, Art. XXI) | `anspruch_beispiele`, `fassung_beispiele`, `vier_wochen_beispiele`, `meldefrist_beispiele`, `abs3_beispiele`, `artXXI_beispiele`

namespace AustrianLawLean.AlVG.Uebergang1990

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (maxVerschiebung plusMonate)

/-- Der erste Tag, ab dem die Art. I bis VIII und XI bis XXII gelten: 1. Juli 1990.
    @key art24/abs1/satz1 -/
def inkraft : Datum := ⟨1990, 7, 1⟩

/-- **Satz (Beispiele, beidseitig):** Das Inkrafttreten ist der 1. Juli 1990; am 30. 6. 1990 noch nicht, am 1. 7. 1990 schon. -/
theorem inkraft_beispiele : Datum.le inkraft ⟨1990, 6, 30⟩ = false ∧ Datum.le inkraft ⟨1990, 7, 1⟩ = true := by
  decide

/-- Abs 3 Satz 1 AlVG: Ansprüche nach diesem Bundesgesetz haben nur Eltern, Adoptiv- oder Pflegeeltern, wenn das Kind nach dem 30. Juni 1990 geboren wurde (`elternteil`: die Eigenschaft liegt vor).
    Die Regel ist eine Ausschlussregel („nur …, wenn“): Fehlt die Eigenschaft oder wurde das Kind vor dem 1. Juli 1990 geboren, ist der Anspruch ausgeschlossen (`nein`); sind beide Bedingungen
    erfüllt, folgt daraus noch kein Anspruch (`offen`: die übrigen Voraussetzungen sind nicht Gegenstand dieser Bestimmung).
    @key art24/abs3/satz1 -/
def anspruchsmoeglichkeit (elternteil : Bool) (geburt : Datum) : Wertung :=
  if elternteil && Datum.le ⟨1990, 7, 1⟩ geburt then .offen else .nein

/-- Die anzuwendende Fassung. -/
inductive Fassung where
  /-- Die durch dieses Bundesgesetz geänderte Fassung. -/
  | neu
  /-- Die unmittelbar vor der Änderung geltende Fassung. -/
  | alt
  deriving DecidableEq, Repr

/-- Abs 3 Satz 3 AlVG: Ansprüche von Eltern, deren Kind vor dem 1. Juli 1990 geboren wurde, richten sich nach den unmittelbar vor der Änderung geltenden Bestimmungen.
    @key art24/abs3/satz3 -/
def fassung (geburt : Datum) : Fassung := if Datum.lt geburt ⟨1990, 7, 1⟩ then .alt else .neu

/-- **Satz (Beispiele, beidseitig):** Geburt am 30. 6. 1990: Anspruch ausgeschlossen, alte Fassung; am 1. 7. 1990: Anspruch nicht ausgeschlossen (`offen`, nicht zugesprochen), neue Fassung; ohne die Elterneigenschaft ausgeschlossen. -/
theorem anspruch_beispiele :
    anspruchsmoeglichkeit true ⟨1990, 6, 30⟩ = .nein ∧ anspruchsmoeglichkeit true ⟨1990, 7, 1⟩ = .offen ∧ anspruchsmoeglichkeit false ⟨1990, 7, 1⟩ = .nein := by
  decide

/-- **Satz (Beispiele, beidseitig):** Fassung nach dem Geburtsdatum des Kindes. -/
theorem fassung_beispiele : fassung ⟨1990, 6, 30⟩ = .alt ∧ fassung ⟨1990, 7, 1⟩ = .neu := by
  decide

/-- 28 Tage (vier Wochen) nach dem Tag; die Rechnung geht Tag für Tag im Kalender. -/
def plusVierWochen (x : Datum) : Datum :=
  let n := Datum.tageImMonat x.jahr x.monat
  if x.tag + 28 ≤ n then ⟨x.jahr, x.monat, x.tag + 28⟩
  else if x.monat == 12 then ⟨x.jahr + 1, 1, x.tag + 28 - n⟩
  else ⟨x.jahr, x.monat + 1, x.tag + 28 - n⟩

/-- Der spätere von zwei Tagen. Eine Verlängerung kann die bisherige Frist nie verkürzen; deshalb endet die Frist in der Lesart `bisVierWochenNachKundmachung` nie vor ihrem bisherigen Ende. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Wie die Verlängerung der Meldefrist in Abs 3 Satz 2 zu lesen ist (ungeklärt, siehe Spannungen). -/
inductive Lesart where
  /-- Die Frist endet vier Wochen nach der Kundmachung. -/
  | bisVierWochenNachKundmachung
  /-- Die bisherige Frist verlängert sich um vier Wochen. -/
  | umVierWochen
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2 AlVG: Die Meldefristen für Karenzurlaube oder Teilzeitbeschäftigungen verlängern sich nach Geburten, die zwischen dem 1. Juli 1990 und der Kundmachung erfolgen, um vier Wochen nach
    der Kundmachung. Eine Verlängerung verkürzt nie: Lesart A ergibt den späteren Tag aus dem bisherigen Fristende und dem Tag vier Wochen nach der Kundmachung. Das Ergebnis ist das Ende der Meldefrist als Datum; `none`: Satz 2 sagt nichts (Geburt vor dem 1. Juli 1990 oder nach der Kundmachung).
    @key art24/abs3/satz2 -/
def verlaengerteMeldefristEnde (l : Lesart) (geburt kundmachung ursprungEnde : Datum) : Option Datum :=
  if Datum.le ⟨1990, 7, 1⟩ geburt && Datum.le geburt kundmachung then
    match l with
    | .bisVierWochenNachKundmachung => some (spaeter ursprungEnde (plusVierWochen kundmachung))
    | .umVierWochen => some (plusVierWochen ursprungEnde)
  else none

/-- **Satz (vier Wochen, auch über Monats- und Jahreswechsel):** 1. 9. 1990 plus 28 Tage ist der 29. 9.; 5. 12. 1990 plus 28 Tage der 2. 1. 1991. -/
theorem vier_wochen_beispiele :
    plusVierWochen ⟨1990, 9, 1⟩ = ⟨1990, 9, 29⟩ ∧ plusVierWochen ⟨1990, 9, 15⟩ = ⟨1990, 10, 13⟩ ∧ plusVierWochen ⟨1990, 12, 5⟩ = ⟨1991, 1, 2⟩ ∧
    plusVierWochen ⟨1990, 2, 1⟩ = ⟨1990, 3, 1⟩ ∧ plusVierWochen ⟨1990, 9, 2⟩ = ⟨1990, 9, 30⟩ ∧ plusVierWochen ⟨1990, 9, 3⟩ = ⟨1990, 10, 1⟩ := by
  decide

/-- **Satz (Beispiele, beidseitig):** Geburt am 30. 6. 1990 keine Aussage, am 1. 7. 1990 verlängert; Geburt am Tag der Kundmachung (1. 9. 1990) verlängert, am Tag danach nicht; Lesart A: 29. 9. 1990;
    Lesart B: alter Ablauf 15. 9. 1990 plus 28 Tage: 13. 10. 1990. Liegt das bisherige Fristende nach dem Tag vier Wochen nach der Kundmachung (31. 12. 1990 gegen 29. 9. 1990), bleibt es in Lesart A
    unverändert (keine Verkürzung); fällt es auf den Tag selbst, ebenfalls. -/
theorem meldefrist_beispiele :
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 6, 30⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 15⟩ = none ∧
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 7, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 15⟩ = some ⟨1990, 9, 29⟩ ∧
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 9, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 15⟩ = some ⟨1990, 9, 29⟩ ∧
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 9, 2⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 15⟩ = none ∧
    verlaengerteMeldefristEnde .umVierWochen ⟨1990, 7, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 15⟩ = some ⟨1990, 10, 13⟩ ∧
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 7, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 12, 31⟩ = some ⟨1990, 12, 31⟩ ∧
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 7, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 29⟩ = some ⟨1990, 9, 29⟩ ∧
    verlaengerteMeldefristEnde .bisVierWochenNachKundmachung ⟨1990, 7, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 9, 28⟩ = some ⟨1990, 9, 29⟩ ∧
    verlaengerteMeldefristEnde .umVierWochen ⟨1990, 7, 1⟩ ⟨1990, 9, 1⟩ ⟨1990, 12, 31⟩ = some ⟨1991, 1, 28⟩ := by
  decide

/-- Die Normen, auf die sich Abs 5 und Abs 6 beziehen. -/
inductive Norm where
  /-- § 22 Abs 4 Gehaltsgesetz 1956 auf Karenzurlaube nach § 75a BDG 1979 (Abs 5 Z 1). -/
  | gehaltsgesetz22Abs4
  /-- §§ 76 und 81 Bundesforste-Dienstordnung 1986 auf Karenzurlaube nach § 56a (Abs 5 Z 2). -/
  | bundesforste76und81
  /-- §§ 35, 55 und 65a Vertragsbedienstetengesetz 1948 (Abs 6 Z 1). -/
  | vertragsbedienstetengesetz
  /-- §§ 67 und 95c Bundesforste-Dienstordnung 1986 (Abs 6 Z 2). -/
  | bundesforste67und95c
  /-- Jede andere Norm: Abs 5 und 6 sagen dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 5 und Abs 6 AlVG: Abs 3 (Stichtag der Geburt 1. Juli 1990) gilt nicht für die Anwendung der Normen des Abs 5; er gilt für die Normen des Abs 6 nur hinsichtlich der Anspruchsfälle der
    Z 3 und 4 (`anspruchsfallZ3Z4`). `some true`: Abs 3 gilt; `some false`: gilt nicht; `none`: Abs 5 und 6 sagen nichts.
    @key art24/abs5/satz1
    @key art24/abs5/z1
    @key art24/abs5/z2
    @key art24/abs6/z1
    @key art24/abs6/z2 -/
def abs3Gilt (n : Norm) (anspruchsfallZ3Z4 : Bool) : Option Bool :=
  match n with
  | .gehaltsgesetz22Abs4 => some false
  | .bundesforste76und81 => some false
  | .vertragsbedienstetengesetz => some anspruchsfallZ3Z4
  | .bundesforste67und95c => some anspruchsfallZ3Z4
  | .andere => none

/-- **Satz (Beispiele, alle Fälle):** Abs 5: Abs 3 gilt nicht; Abs 6: nur bei Anspruchsfällen nach Z 3 und 4; andere Normen: keine Aussage. -/
theorem abs3_beispiele :
    abs3Gilt .gehaltsgesetz22Abs4 true = some false ∧ abs3Gilt .bundesforste76und81 true = some false ∧
    abs3Gilt .vertragsbedienstetengesetz true = some true ∧ abs3Gilt .vertragsbedienstetengesetz false = some false ∧
    abs3Gilt .bundesforste67und95c true = some true ∧ abs3Gilt .bundesforste67und95c false = some false ∧ abs3Gilt .andere true = none := by
  decide

/-- Der Tag, ab dem Art. XXI Abs 1 in der Fassung BGBl. Nr. 201/1996 gilt: 1. Juli 1996.
    @key art24/abs12 -/
def artXXIInkraft : Datum := ⟨1996, 7, 1⟩

/-- Art. XXI tritt mit Ablauf des 31. Dezember 1997 außer Kraft: der letzte Tag der Geltung.
    @key art24/abs13 -/
def artXXILetzterTag : Datum := ⟨1997, 12, 31⟩

/-- Gilt Art. XXI am Tag? Art. XXI gilt als Ganzes seit dem Inkrafttreten der Art. XI bis XXII am 1. Juli 1990 (Abs 1 Satz 1) bis zum letzten Tag des Abs 13; nur seine Fassung BGBl. Nr. 201/1996
    gilt erst ab 1. Juli 1996 (`artXXIFassung1996Gilt`). -/
def artXXIGilt (tag : Datum) : Bool := Datum.le inkraft tag && Datum.le tag artXXILetzterTag

/-- Gilt Art. XXI Abs 1 in der Fassung BGBl. Nr. 201/1996 am Tag (Abs 12: ab 1. Juli 1996)? `none`: vor dem 1. Juli 1996 sagt die Bestimmung nichts über die Fassung (es galt die Stammfassung, nicht modelliert);
    `some b`: ab dem 1. Juli 1996, `b` ist die Geltung des Art. XXI an diesem Tag. -/
def artXXIFassung1996Gilt (tag : Datum) : Option Bool :=
  if Datum.le artXXIInkraft tag then some (artXXIGilt tag) else none

/-- Abs 14 Satz 1 AlVG: Für die bis 31. Dezember 1997 eingebrachten Anträge ist Art. XXI weiterhin anzuwenden (`einbringung`: der Tag der Einbringung).
    @key art24/abs14 -/
def artXXIWeiterAnzuwenden (einbringung : Datum) : Bool := Datum.le einbringung artXXILetzterTag

/-- Das Ende der Frist ohne Verschiebung (Lesart: keine Verschiebung nach § 33 Abs 2 AVG): fünf Monate nach der Wiedereinstellung, als Datum (die Rechnung gilt für jedes Jahr, auch vor 2000). -/
def antragFristEndeOhneVerschiebung (wiedereinstellung : Datum) : Datum := plusMonate wiedereinstellung 5

/-- Der Tag, `n` Tage nach `x` (Einzelschritte über den Folgetag; gilt für jedes Jahr). -/
def plusTageEinzeln (x : Datum) (n : Nat) : Datum := n.repeat Datum.folgetag x

/-- Die späteste Verschiebung des Fristendes nach § 33 Abs 2 AVG (`maxVerschiebung`, 14 Tage). Ein Kalender mit den Werktagen und Feiertagen liegt nur ab dem Jahr 2000 vor; für die Fälle des Abs 14 (bis 31. 12. 1997)
    kann daher das verschobene Ende nicht berechnet werden: es liegt höchstens `maxVerschiebung` Tage nach dem unverschobenen Ende. -/
def antragFristEndeSpaetestens (wiedereinstellung : Datum) : Datum := plusTageEinzeln (antragFristEndeOhneVerschiebung wiedereinstellung) maxVerschiebung

/-- Rechtzeitigkeit des Antrags nach Abs 14 (`einlangen`: Tag des Einlangens bei der regionalen Geschäftsstelle): Abs 14 gilt für bis 31. Dezember 1997 eingebrachte Anträge (`artXXIWeiterAnzuwenden`); später
    eingebrachte sind nicht erfasst (`nein`). Vor der Wiedereinstellung sagt der Text zum Beginn nichts (`offen`). Dann `ja` bis zum unverschobenen Fristende; bis höchstens `maxVerschiebung` Tage danach `offen`
    (ob § 33 Abs 2 AVG die Frist verschiebt, sagt der Text nicht, und ein Kalender liegt für die Zeit vor 2000 nicht vor); danach `nein`. -/
def antragRechtzeitig (wiedereinstellung einlangen : Datum) : Wertung :=
  if !artXXIWeiterAnzuwenden einlangen then .nein
  else if Datum.lt einlangen wiedereinstellung then .offen
  else if Datum.le einlangen (antragFristEndeOhneVerschiebung wiedereinstellung) then .ja
  else if Datum.le einlangen (antragFristEndeSpaetestens wiedereinstellung) then .offen
  else .nein

/-- **Satz (Beispiele, beidseitig):** Art. XXI gilt seit dem 1. 7. 1990 (am 30. 6. 1990 nicht, am 1. 7. 1990 ja, auch am 30. 6. 1996 ja), am 31. 12. 1997 ja, am 1. 1. 1998 nicht; die Fassung 201/1996 gilt
    erst ab dem 1. 7. 1996 (davor `none`, ab 1. 1. 1998 `some false`); Anträge, die am 31. 12. 1997 eingebracht werden, sind erfasst, am 1. 1. 1998 eingebrachte nicht. -/
theorem artXXI_beispiele :
    artXXIGilt ⟨1990, 6, 30⟩ = false ∧ artXXIGilt ⟨1990, 7, 1⟩ = true ∧ artXXIGilt ⟨1996, 6, 30⟩ = true ∧ artXXIGilt ⟨1996, 7, 1⟩ = true ∧
    artXXIGilt ⟨1997, 12, 31⟩ = true ∧ artXXIGilt ⟨1998, 1, 1⟩ = false ∧
    artXXIFassung1996Gilt ⟨1996, 6, 30⟩ = none ∧ artXXIFassung1996Gilt ⟨1996, 7, 1⟩ = some true ∧ artXXIFassung1996Gilt ⟨1997, 12, 31⟩ = some true ∧
    artXXIFassung1996Gilt ⟨1998, 1, 1⟩ = some false ∧ artXXIFassung1996Gilt ⟨1990, 8, 1⟩ = none ∧
    artXXIWeiterAnzuwenden ⟨1997, 12, 31⟩ = true ∧ artXXIWeiterAnzuwenden ⟨1998, 1, 1⟩ = false := by
  decide

/-- **Satz (Antragsfrist, beidseitig, Jahre vor 2000):** Wiedereinstellung am 3. 3. 1997: fünf Monate enden am 3. 8. 1997, das spätestmögliche Ende ist der 17. 8. 1997. Einlangen am 3. 8. `ja`, am 4. 8. und 17. 8.
    `offen`, am 18. 8. `nein`; vor der Wiedereinstellung (2. 3.) `offen`; am Tag der Wiedereinstellung `ja`. Wiedereinstellung am 31. 10. 1997: Ende 31. 3. 1998, aber nach dem 31. 12. 1997 eingebrachte Anträge
    sind nicht erfasst (`nein`), am 31. 12. 1997 eingebracht `ja`. Wiedereinstellung am 30. 9. 1997: das Ende klemmt auf den 28. 2. 1998 (nicht erfasst, `nein` ab 1. 1. 1998). -/
theorem antrag_beispiele :
    antragFristEndeOhneVerschiebung ⟨1997, 3, 3⟩ = ⟨1997, 8, 3⟩ ∧ antragFristEndeSpaetestens ⟨1997, 3, 3⟩ = ⟨1997, 8, 17⟩ ∧
    antragRechtzeitig ⟨1997, 3, 3⟩ ⟨1997, 8, 3⟩ = .ja ∧ antragRechtzeitig ⟨1997, 3, 3⟩ ⟨1997, 8, 4⟩ = .offen ∧
    antragRechtzeitig ⟨1997, 3, 3⟩ ⟨1997, 8, 17⟩ = .offen ∧ antragRechtzeitig ⟨1997, 3, 3⟩ ⟨1997, 8, 18⟩ = .nein ∧
    antragRechtzeitig ⟨1997, 3, 3⟩ ⟨1997, 3, 2⟩ = .offen ∧ antragRechtzeitig ⟨1997, 3, 3⟩ ⟨1997, 3, 3⟩ = .ja ∧
    antragRechtzeitig ⟨1997, 10, 31⟩ ⟨1997, 12, 31⟩ = .ja ∧ antragRechtzeitig ⟨1997, 10, 31⟩ ⟨1998, 1, 1⟩ = .nein ∧
    antragRechtzeitig ⟨1997, 9, 30⟩ ⟨1998, 1, 1⟩ = .nein ∧ antragRechtzeitig ⟨1990, 5, 1⟩ ⟨1990, 6, 15⟩ = .ja := by
  decide

end AustrianLawLean.AlVG.Uebergang1990

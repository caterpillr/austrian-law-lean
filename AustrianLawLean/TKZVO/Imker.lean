import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Tierkennzeichnungs- und Registrierungsverordnung 2009: Meldungen der Imker und Kennzeichnung der Bienenstände (§ 4 Abs 3 bis 5, § 36a)

Fassung: RIS, Bundesrecht, Fassung vom 31. Dezember 2026 (Gesetzesnummer `20006454`, BGBl. II Nr. 291/2009): § 4 (`NOR40172539`),
§ 36a (`NOR40172540`).

Zitate (wörtlich, Fassung vom 31. Dezember 2026):
* **§ 4 Abs 3 (Auszug):** „Die Tierhalter von … sowie Bienen (Imker) haben Angaben gemäß § 8 Abs. 3 Z 1 und 2 TSG, insbesondere
  Adresse, Rechtsform des Betriebs und persönliche Daten des Tierhalters oder Imkers …, sowie die Daten zur Tierhaltung nach
  Anhang 1 innerhalb von sieben Tagen nach Aufnahme der Tierhaltung bei der zuständigen Bezirksverwaltungsbehörde zu melden.“
* **§ 4 Abs 3a Z 2:** „spätestens 30 Tage nach schriftlicher Verständigung durch den Betreiber des VIS über die Aufnahme als
  rechtliche Einheit im VIS und der Übermittlung der Zugriffsberechtigung Folgendes in das VIS einzugeben: die Angaben zu den
  Standorten von Bienenständen (Daten zu Bienenständen nach Anhang 1a) sowie jede Änderung der Standorte von Bienenständen
  einschließlich der Aufgabe eines Standorts innerhalb von sieben Tagen sowie“
* **§ 4 Abs 3a Z 3:** „ab 1.1.2017 die aktuelle Anzahl der insgesamt betreuten, besiedelten Bienenstöcke zum Erhebungsstichtag
  31. Oktober des jeweiligen Jahres bis zum darauf folgenden 31. Dezember desselben Jahres und zum Erhebungsstichtag 30. April des
  jeweiligen Jahres bis zum darauf folgenden 30. Juni desselben Jahres zu melden; …“
* **§ 4 Abs 4 Satz 1:** „Verantwortliche für Tierhaltungen oder Imker gemäß Abs. 3 haben die Aufgabe der Haltung einer gemäß
  Abs. 3 anzeigepflichtigen Tierart der zuständigen Bezirksverwaltungsbehörde bis längstens 1. April des Folgejahres anzuzeigen.“
* **§ 4 Abs 5 Satz 1:** „Meldepflichtige gemäß Abs. 1 und 3 haben Änderungen in den Bewirtschaftungsverhältnissen innerhalb von
  14 Kalendertagen“ (direkt beim Betreiber des VIS oder, soweit Landwirte, mit dem INVEKOS-Formular bei der Landwirtschaftskammer).
* **§ 36a:** „Bienenstände sind auf Kosten des Imkers an gut sichtbarer Stelle mit der VIS-Registrierungsnummer des Imkers
  dauerhaft zu kennzeichnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Weitergeltung:** Die Verordnung stützt sich auf das Tierseuchengesetz, das § 79 Tiergesundheitsgesetz 2024 (BGBl. I Nr. 53/2024)
aufgehoben hat. Nach § 80 Abs 2 gelten Verordnungen dieser Gesetze bis zu einer anderen Anordnung weiter. Das RIS führt sie am
31. Dezember 2026 in der Fassung oben.

**Annahmen (Lesarten):** (1) „innerhalb von sieben Tagen“ und „30 Tage nach“: letzter Tag ist der siebte bzw. dreißigste Tag
nach dem Ereignis; ob das Ende auf einem freien Tag rückt, sagt die Verordnung nicht (`offen`, `Grundlagen.Bienenfrist.bisW`).
(2) Die Fristen 31. Dezember, 30. Juni und „bis längstens 1. April“: ebenso.

## Geltungsbeginn

§ 4 Abs 3 und 3a gelten in der heutigen Form seit 1. April 2016 (§ 39 Abs 3; Abs 5 rechnet das Modell ab demselben Tag), die Völkerzahl ab 1. Jänner 2017. § 36a gilt seit
9. Juli 2015. Für frühere Tage sagen die Funktionen nichts (`none`).

## Rechtsprechung

Volltextsuche im RIS am 31. Dezember 2026 (LVwG: ‚Bienenstand UND Tierkennzeichnung‘; VwGH: ‚Bienen UND Tierkennzeichnungs*‘):
kein Treffer. OGH, VfGH und Rechtssätze nicht abgefragt.

## Nicht modelliert

Die Meldepflichten der anderen Tierarten (§ 4 Abs 1, 2, 5 bis 8), der Meldeweg über die Ortsgruppe, die Daten nach Anhang 1 und 1a
und die Strafen (Tiergesundheitsgesetz).

@nicht-modelliert p4/abs1: Schweine, Schafe und Ziegen, nicht Imker
@nicht-modelliert p4/abs2: Aufgabe der Haltung von Schweinen, Schafen und Ziegen, nicht Imker
@nicht-modelliert p4/abs3a/satz1: Einleitung der Imkerpflichten, ohne eigene Rechtsfolge
@nicht-modelliert p4/abs3a/z1: Wahl des Meldewegs über die Ortsgruppe und Nachweis ihrer Bereitschaft; ohne Frist, Änderung ‚ohne Verzug‘
@nicht-modelliert p4/abs4/satz2-3: Meldeweg bei Imkern und Erfüllung durch Meldungen nach § 5; keine eigene Frist
@nicht-modelliert p4/abs5/satz2: Weiterleitung durch die Landwirtschaftskammern, Behördenpflicht
@nicht-modelliert p4/abs5/satz3: nur Geflügel und Kaninchen, nicht Imker
@nicht-modelliert p4/abs6: Erfüllung durch andere Anzeigen für Geflügel und Tierschutzmeldungen
@nicht-modelliert p4/abs7: Eintragung durch die Bezirksverwaltungsbehörde, Behördenpflicht
@nicht-modelliert p4/abs8: Eintragung durch die Ortsgruppen, keine Pflicht des einzelnen Imkers

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 Abs 3 bis 5 und 36a Tierkennzeichnungs- und Registrierungsverordnung 2009, Meldungen der Imker ins VIS und Kennzeichnung der Bienenstände | `imker_beispiel_fristen`, `imker_beispiel_bewirtschaftung`, `imker_beispiel_voelkerzahl`, `imker_beispiel_kennzeichnung`

set_option autoImplicit false

namespace AustrianLawLean.TKZVO.Imker

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der heutigen Imkerpflichten (§ 39 Abs 3). -/
def beginn2016 : Datum := ⟨2016, 4, 1⟩

/-- § 4 Abs 3: Ist die Meldung am Tag `meldung` binnen sieben Tagen nach Aufnahme der Bienenhaltung am Tag `aufnahme` erfolgt?

@key p4/abs3 -/
def aufnahmeRechtzeitig (aufnahme meldung : Datum) : Option Wertung :=
  if le beginn2016 aufnahme && le aufnahme meldung then bisW (plusTage aufnahme 7) meldung else none

/-- § 4 Abs 3a Z 2: Ist die erste Eingabe der Standorte im VIS binnen 30 Tagen nach der schriftlichen Verständigung erfolgt?

@key p4/abs3a/z2 -/
def ersteStandorteRechtzeitig (verstaendigung eingabe : Datum) : Option Wertung :=
  if le beginn2016 verstaendigung && le verstaendigung eingabe then bisW (plusTage verstaendigung 30) eingabe else none

/-- § 4 Abs 3a Z 2: Ist eine Änderung eines Standorts (auch die Aufgabe) binnen sieben Tagen ins VIS eingegeben?

@key p4/abs3a/z2 -/
def standortAenderungRechtzeitig (aenderung eingabe : Datum) : Option Wertung :=
  if le beginn2016 aenderung && le aenderung eingabe then bisW (plusTage aenderung 7) eingabe else none

/-- Die zwei Erhebungsstichtage der Völkerzahl. -/
inductive Stichtag where
  /-- 30. April, zu melden bis 30. Juni. -/
  | april
  /-- 31. Oktober, zu melden bis 31. Dezember. -/
  | oktober
  deriving DecidableEq, Repr

/-- § 4 Abs 3a Z 3: letzter Tag der Meldung der Völkerzahl zum Stichtag im Jahr `jahr`. -/
def voelkerzahlFristende (s : Stichtag) (jahr : Nat) : Datum :=
  match s with
  | .april => ⟨jahr, 6, 30⟩
  | .oktober => ⟨jahr, 12, 31⟩

/-- § 4 Abs 3a Z 3: Ist die Zahl der besiedelten Bienenstöcke zum Stichtag rechtzeitig gemeldet? `none` vor 2017 (die Pflicht
entsteht erst dann) und für eine Meldung vor dem Stichtag selbst.

@key p4/abs3a/z3 -/
def voelkerzahlRechtzeitig (s : Stichtag) (jahr : Nat) (meldung : Datum) : Option Wertung :=
  let tag : Datum := match s with | .april => ⟨jahr, 4, 30⟩ | .oktober => ⟨jahr, 10, 31⟩
  if 2017 ≤ jahr && le tag meldung then bisW (voelkerzahlFristende s jahr) meldung else none

/-- § 4 Abs 4: Ist die Anzeige der Aufgabe der Bienenhaltung bis 1. April des Folgejahres erfolgt?

@key p4/abs4/satz1 -/
def aufgabeRechtzeitig (aufgabe anzeige : Datum) : Option Wertung :=
  if le beginn2016 aufgabe && le aufgabe anzeige then bisW ⟨aufgabe.jahr + 1, 4, 1⟩ anzeige else none

/-- § 4 Abs 5 Satz 1: Ist eine Änderung in den Bewirtschaftungsverhältnissen binnen 14 Kalendertagen gemeldet? Imker sind
Meldepflichtige nach Abs 3.

@key p4/abs5/satz1 -/
def bewirtschaftungRechtzeitig (aenderung meldung : Datum) : Option Wertung :=
  if le beginn2016 aenderung && le aenderung meldung then bisW (plusTage aenderung 14) meldung else none

theorem imker_beispiel_bewirtschaftung :
    bewirtschaftungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = some .ja ∧
    bewirtschaftungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = some .nein ∧
    bewirtschaftungRechtzeitig ⟨2016, 3, 31⟩ ⟨2016, 4, 1⟩ = none ∧
    bewirtschaftungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 6⟩ = none := by decide +kernel

/-- § 36a: Ist der Bienenstand gekennzeichnet? Erforderlich sind die VIS-Registrierungsnummer des Imkers, an gut sichtbarer Stelle
und dauerhaft. `none` vor dem 9. Juli 2015.

@key p36a -/
def standGekennzeichnet (stichtag : Datum) (visNummer gutSichtbar dauerhaft : Bool) : Option Bool :=
  if le ⟨2015, 7, 9⟩ stichtag then some (visNummer && gutSichtbar && dauerhaft) else none

/-- Sieben bzw. 30 Tage: am letzten Tag `ja`, danach nicht mehr; vor dem 1. April 2016 und bei Meldung vor dem Ereignis keine
Antwort; am freien Ende offen. -/
theorem imker_beispiel_fristen :
    aufnahmeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .ja ∧ aufnahmeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .nein ∧
    aufnahmeRechtzeitig ⟨2016, 3, 31⟩ ⟨2016, 4, 1⟩ = none ∧ aufnahmeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 2⟩ = none ∧
    ersteStandorteRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 6, 2⟩ = some .ja ∧
    ersteStandorteRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 6, 3⟩ = some .nein ∧
    standortAenderungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .ja ∧
    standortAenderungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .nein ∧
    standortAenderungRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 5, 17⟩ = some .offen ∧
    standortAenderungRechtzeitig ⟨2015, 5, 3⟩ ⟨2015, 5, 4⟩ = none ∧
    ersteStandorteRechtzeitig ⟨2016, 3, 1⟩ ⟨2016, 3, 2⟩ = none ∧
    aufgabeRechtzeitig ⟨2027, 5, 3⟩ ⟨2028, 4, 1⟩ = some .ja ∧ aufgabeRechtzeitig ⟨2027, 5, 3⟩ ⟨2028, 4, 4⟩ = some .nein ∧
    aufnahmeRechtzeitig ⟨2016, 4, 1⟩ ⟨2016, 4, 1⟩ = some .ja ∧ aufgabeRechtzeitig ⟨2026, 5, 3⟩ ⟨2027, 4, 2⟩ = some .nein ∧
    aufgabeRechtzeitig ⟨2015, 5, 3⟩ ⟨2016, 4, 1⟩ = none ∧ aufgabeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 2⟩ = none := by
  decide +kernel

/-- Völkerzahl: zum 30. April bis 30. Juni, zum 31. Oktober bis 31. Dezember; davor und vor 2017 keine Antwort. -/
theorem imker_beispiel_voelkerzahl :
    voelkerzahlRechtzeitig .april 2027 ⟨2027, 6, 30⟩ = some .ja ∧ voelkerzahlRechtzeitig .april 2027 ⟨2027, 7, 1⟩ = some .nein ∧
    voelkerzahlRechtzeitig .april 2027 ⟨2027, 4, 29⟩ = none ∧ voelkerzahlRechtzeitig .april 2027 ⟨2027, 4, 30⟩ = some .ja ∧
    voelkerzahlRechtzeitig .oktober 2027 ⟨2027, 12, 31⟩ = some .ja ∧
    voelkerzahlRechtzeitig .oktober 2027 ⟨2027, 10, 30⟩ = none ∧
    voelkerzahlRechtzeitig .oktober 2027 ⟨2028, 1, 4⟩ = some .nein ∧
    voelkerzahlRechtzeitig .oktober 2027 ⟨2027, 10, 31⟩ = some .ja ∧
    voelkerzahlRechtzeitig .april 2017 ⟨2017, 5, 2⟩ = some .ja ∧
    voelkerzahlRechtzeitig .april 2016 ⟨2016, 5, 1⟩ = none := by
  decide +kernel

/-- § 36a: jede der drei Angaben ist nötig; vor dem 9. Juli 2015 keine Antwort. -/
theorem imker_beispiel_kennzeichnung :
    standGekennzeichnet ⟨2027, 1, 1⟩ true true true = some true ∧ standGekennzeichnet ⟨2027, 1, 1⟩ false true true = some false ∧
    standGekennzeichnet ⟨2027, 1, 1⟩ true false true = some false ∧ standGekennzeichnet ⟨2027, 1, 1⟩ true true false = some false ∧
    standGekennzeichnet ⟨2015, 7, 8⟩ true true true = none ∧ standGekennzeichnet ⟨2015, 7, 9⟩ true true true = some true := by
  decide

end AustrianLawLean.TKZVO.Imker

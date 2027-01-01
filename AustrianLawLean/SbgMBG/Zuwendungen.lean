import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Magistrats-Bedienstetengesetz Salzburg: Kinderzulage, Fahrtkosten und Jubiläumszuwendung (§§ 177a, 191, 192)

Keine Rechtsauskunft. Siehe README.

Fassung: § 177a (`LSB40028303`), § 191 (`LSB40026544`), § 192 (`LSB40028307`), Gesetzesnummer `20000806` (Landesrecht Salzburg), geltende
Fassung, Abruf 31. Dezember 2026. Frühere Fassungen, am 1. Jänner 2027 im RIS gelesen: § 177a vom 1. Jänner 2023 (`LSB40026538`: ‚1,28 %
des Gehaltansatzes der Einkommensstufe 1‘, nicht vom Bemessungswert), § 191 vom 1. September 2012 (`LSB40013959`, anderer
Anspruch, nicht modelliert), § 192 vom 1. September 2012 (`LSB40013960`, andere Dienstzeit in Abs 2), vom 1. Juli 2016 (`LSB40018579`)
und vom 1. Jänner 2023 (`LSB40026545`).

Zitate:
* § 177a Abs 1: „Eine Kinderzulage von 0,9 % des Bemessungswertes monatlich gebührt, soweit in den Abs 2 bis 6 nicht anderes bestimmt
  ist, für jedes der folgenden Kinder“.
* § 177a Abs 5: „Eine Bedienstete oder ein Bediensteter hat keinen Anspruch auf die Kinderzulage für ihr bzw sein uneheliches Kind, wenn
  es nicht ihrem bzw seinem Haushalt angehört“.
* § 191 Abs 1: „Beide Leistungen werden nur auf Antrag der oder des Bediensteten und nur in jenen Fällen gewährt, in denen die Wegstrecke
  zwischen der Dienststelle und der nächstgelegenen Wohnung der oder des Bediensteten mehr als zwei Kilometer beträgt.“
* § 191 Abs 8: „Der Auszahlungsbetrag ist auf den nächsten durch 10 teilbaren Centbetrag zu runden; dabei sind Beträge ab einschließlich
  5 Cent aufzurunden und Beträge unter 5 Cent abzurunden.“
* § 192 Abs 1: „Den Bediensteten kann aus Anlass der Vollendung einer Dienstzeit von 25 und 40 Jahren für treue Dienste eine
  Jubiläumszuwendung gewährt werden.“
* § 192 Abs 5: „Die Jubiläumszuwendung ist gemeinsam mit dem Monatsbezug oder Ruhebezug für den Monat Jänner oder Juli auszuzahlen“.

## Geltungsbeginn

§ 177a Abs 1 in der Fassung mit 0,9 % gilt nach § 223 Abs 7 Z 2 ab 1. Juli 2024 (im RIS ist die Fassung ab 1. August 2024 geführt). §§ 191 und 177a wurden durch LGBl Nr 93/2022 zum
1. Jänner 2023 neu gefasst; davor `nichtGeregelt`. Für § 192 Abs 2 gilt nach § 221 Abs 12 für Dienstverhältnisse, die vor dem
1. September 2012 begründet wurden, die alte Zählung weiter (hier nicht modelliert).

Die COVID-19-Fristenregeln des Frühjahrs 2020 berühren die Meldefristen hier nicht: Die Funktionen antworten erst ab 2023.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (`ris.py judikatur` mit den Suchworten zu Jubiläumszuwendung, Fahrtkostenzuschuss und Kinderzulage beim
Salzburger Magistrat sowie ‚Magistrats-Bedienstetengesetz‘ bei VwGH, OGH und Landesverwaltungsgericht): keine Entscheidung zu den §§ 177a,
191 oder 192.

**Analogie** (anderes Gesetz, gleiches ‚kann‘): VwGH 30. 5. 2011, 2010/12/0118 (`ECLI:AT:VWGH:2011:2010120118.X01`), zu § 20c Abs 1
GehG 1956 (Bundesbeamte): Die Zuwendung ist Ermessen, »wobei aus Anlass der Vollendung der im Gesetz angeführten Dienstzeiten dieselbe
grundsätzlich gewährt werden solle, es sei denn, der Beamte hätte sich als einer Belohnung für treue Dienste unwürdig erwiesen«. Ob das
für § 192 MBG gilt, ist nicht entschieden; das Modell sagt nur `kannGewaehrtWerden`. Materialien nicht gelesen.

## Befunde

Der Fahrtkostenzuschuss beginnt erst bei mehr als zwei Kilometern und verlangt drei Arbeitstage in der Woche; der Jubiläumstermin
einer am 1. Jänner oder 1. Juli eingetretenen Person hängt davon ab, ob die Dienstzeit am Vortag oder am Jahrestag vollendet ist
(`jubilaeum_eintritt_monatserster`).

## Lesarten

* Vollendet ist eine Dienstzeit von 25 Jahren mit Ablauf des Tages vor dem 25. Jahrestag des Beginns (Lesart, Gegenlesart: am
  Jahrestag); wo beide verschiedene Auszahlungsmonate ergeben, ist die Antwort `offen`.
* Die Meldefrist von einer Woche (§ 191 Abs 3) und von einem Monat (§ 177a Abs 8) rückt nach § 903 ABGB bzw. Art 5 EuFrÜb von einem
  freien letzten Tag auf den nächsten Werktag (Regel des Zivilrechts, auch für Beamtinnen und Beamte; dort wäre § 33 AVG anzuwenden, der sich am 24. Dezember und am Karfreitag
  unterscheiden kann).
* ‚Die Hälfte des Anfangsgehalts … erreichen‘ (§ 177a Abs 3, 4): Einkünfte in Höhe genau der Hälfte schließen aus.

* § 191 Abs 1 sagt, die Dienstgeberin ‚kann‘ durch Jobticket oder Zuschuss unterstützen, Abs 6, der Zuschuss ‚wird … gewährt‘:
  `zuschussProzent` gibt die Höhe an, wenn ein Zuschuss gewährt wird, nicht den Anspruch darauf.

## Nicht modelliert

* § 177a Abs 7: Was zum Haushalt gehört, ist die Eingabe `imHaushalt`; der Satz zu Ausbildungs-, Präsenz- und Zivildienst steckt darin.
* § 192 Abs 5 Satz 2 (beim Ausscheiden fällig spätestens mit dem Ausscheiden) und der Ruhestandstermin des Satz 1.
* § 1 Abs 3 (Personen, für die das Gesetz nicht gilt) und § 176 (Verjährung).
* § 191 Abs 2: Welche Karte die billigste ist und die fiktive Erhöhung um 100 € für Wohnorte außerhalb des Landes; die Kartenkosten
  sind Eingabe. § 191 Abs 5 (anderes Verkehrsunternehmen) und Abs 7 (Ruhen nach § 178 Abs 5 und der Reisegebührenvorschrift).
* § 192 Abs 2 in der Fassung vor dem 1. Juli 2016 (§ 221 Abs 12).
* § 219 Abs 5 (einmalige Entschädigung beim Ausscheiden) und § 178 Abs 1 letzter Satz (Nebengebühr nur für Zeiträume mit
  Gehaltsanspruch).
* Ob nach einer schon gewährten 40-Jahr-Zuwendung beim Ausscheiden noch eine gebührt (§ 192 Abs 3), sagt der Text nicht;
  `jubilaeum` prüft das nicht.
-/
-- Modultabelle: §§ 177a, 191, 192 MBG (Kinderzulage, Fahrtkostenzuschuss, Jubiläumszuwendung) | `kinderzulage_familienbeihilfe`, `zuschuss_rundung`, `jubilaeum_eintritt_monatserster`

namespace AustrianLawLean.SbgMBG.Zuwendungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-! ## Kinderzulage (§ 177a) -/

/-- Welche Bemessungsgrundlage und welcher Satz gelten (Zehntausendstel): 128 von einem Gehaltsansatz (2023 bis Juni 2024), 90 vom
Bemessungswert (ab 1. Juli 2024, § 223 Abs 7 Z 2). `none` vor 2023 (nicht hier geregelt).
@key 20000806/p177a/abs1 -/
def kinderzulageSatz (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2024, 7, 1⟩ then some 128
  else some 90

/-- Die Kinderzulage je Kind in Cent aus der Bemessungsgrundlage `basis` in Cent, kaufmännisch auf volle 10 Cent gerundet (§ 171 Abs 4
MBG: Bestandteile der Bezüge; die Kinderzulage gehört nach § 150 Abs 2 und § 168b Abs 2 zum Monatsbezug); `none`, wenn der Satz nicht
feststeht.
@key 20000806/p177a/abs1 -/
def kinderzulageBetrag (stichtag : Datum) (basis : Nat) : Option Nat :=
  match kinderzulageSatz stichtag with
  | none => none
  | some s => some ((basis * s + 50000) / 100000 * 10)

/-- 0,9 % von 3 000 € sind 27 €; 27,09 € werden zu 27,10 €, 27,0000 9 € zu 27 €; der Satz wechselt am 1. Juli 2024, und vor 2023
gibt es keine Antwort. -/
example :
    kinderzulageBetrag ⟨2027, 1, 1⟩ 300000 = some 2700 ∧ kinderzulageBetrag ⟨2023, 5, 1⟩ 200000 = some 2560 ∧
    kinderzulageBetrag ⟨2024, 7, 1⟩ 300000 = some 2700 ∧ kinderzulageBetrag ⟨2024, 6, 30⟩ 300000 = some 3840 ∧ kinderzulageBetrag ⟨2022, 12, 1⟩ 300000 = none ∧
    kinderzulageBetrag ⟨2027, 1, 1⟩ 300001 = some 2700 ∧ kinderzulageBetrag ⟨2027, 1, 1⟩ 301000 = some 2710 := by decide

/-- Wie das Kind zur oder zum Bediensteten steht (§ 177a Abs 1). -/
inductive KindArt where
  | ehelich
  | legitimiert
  | wahlkind
  | unehelich
  /-- Z 5: sonstiges Kind: dem Haushalt angehörig (Feld `imHaushalt`) und überwiegend unterhalten. -/
  | sonstiges (ueberwiegenderUnterhalt : Bool)
  deriving DecidableEq, Repr

/-- Ein Fall zur Kinderzulage. Beträge in Cent. -/
structure KindFall where
  /-- Art des Kindes. -/
  art : KindArt
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Die oder der Bedienstete oder eine andere Person bezieht Familienbeihilfe (Abs 2). -/
  familienbeihilfe : Bool
  /-- Das Kind gehört dem Haushalt an. -/
  imHaushalt : Bool
  /-- Monatlicher Unterhaltsbeitrag (ohne die Familienbeihilfe) in Cent, für ein Kind außerhalb des Haushalts. -/
  unterhalt : Nat
  /-- Berücksichtigungswürdige Gründe (Abs 3 Z 1). -/
  gruende : Wertung := .offen
  /-- Antrag gestellt (Abs 3). -/
  antrag : Bool
  /-- Seit dem Wegfall des Anspruchs erwerbsunfähig (Abs 4). -/
  erwerbsunfaehig : Bool
  /-- Eigene Einkünfte des Kindes je Monat. -/
  einkommenKind : Nat
  /-- Eigene Einkünfte von Ehegattin, Ehegatten oder eingetragener Partnerin, Partner des Kindes (0: keine). -/
  einkommenPartner : Nat
  /-- Anfangsgehalt der Verwendungsgruppe C samt Teuerungszulagen, je Monat. -/
  anfangsgehaltC : Nat

/-- Erfüllt das Kind den Tatbestand des Abs 1 (Z 5 mit ihren zwei Bedingungen)?
@key 20000806/p177a/abs1 -/
def erfasst (f : KindFall) : Bool :=
  match f.art with
  | .sonstiges u => f.imHaushalt && u
  | _ => true

/-- Der Ausschluss des Abs 5: uneheliches Kind außerhalb des Haushalts ohne Unterhalt mindestens in Höhe der Zulage. `betrag` ist die
Kinderzulage in Cent. Genau in Höhe der Zulage genügt.
@key 20000806/p177a/abs5 -/
def ausgeschlossen (f : KindFall) (betrag : Nat) : Bool :=
  decide (f.art = .unehelich) && !f.imHaushalt && decide (f.unterhalt < betrag)

/-- Keine eigenen Einkünfte in Höhe der Hälfte des Anfangsgehalts C (Abs 3 Z 2, Abs 4). -/
def einkommenFrei (f : KindFall) : Bool :=
  decide (2 * f.einkommenKind < f.anfangsgehaltC) && decide (2 * f.einkommenPartner < f.anfangsgehaltC)

/-- Das Ergebnis zur Kinderzulage. -/
inductive Kinderzulage where
  /-- Sie gebührt. -/
  | gebuehrt
  /-- Die Bürgermeisterin oder der Bürgermeister kann sie gewähren (Abs 3). -/
  | kannGewaehrtWerden
  /-- Sie gebührt nicht. -/
  | keine
  /-- Offen (Wertung). -/
  | offen
  /-- Vor 2023: anderes Recht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Anspruch am Tag `stichtag` nach Abs 1 bis 5 (vor 2023 `nichtGeregelt`; die Reihung bei mehreren Bediensteten, Abs 6, prüft `vorrang`); `betrag` ist die Zulage in Cent.
@key 20000806/p177a/abs2
@key 20000806/p177a/abs3
@key 20000806/p177a/abs4
@nicht-modelliert 20000806/p177a/abs7: Haushaltszugehörigkeit ist Eingabe (`imHaushalt`). -/
def kinderzulage (f : KindFall) (stichtag : Datum) (betrag : Nat) : Kinderzulage :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then .nichtGeregelt
  else if Datum.lt stichtag f.geburt then .offen
  else if !erfasst f || ausgeschlossen f betrag then .keine
  else if f.familienbeihilfe then .gebuehrt
  else if f.erwerbsunfaehig then (if einkommenFrei f then .gebuehrt else .keine)
  else if f.antrag && Datum.le (Datum.geburtstag f.geburt 18) stichtag && Datum.lt stichtag (Datum.geburtstag f.geburt 27) && einkommenFrei f then
    match f.gruende with
    | .ja => .kannGewaehrtWerden
    | .nein => .keine
    | .offen => .offen
  else .keine

/-- Ein Muster: eheliches Kind, geboren am 10. Mai 2007, ohne Familienbeihilfe, Antrag gestellt. -/
def musterKind : KindFall :=
  { art := .ehelich, geburt := ⟨2007, 5, 10⟩, familienbeihilfe := false, imHaushalt := true, unterhalt := 0, antrag := true,
    erwerbsunfaehig := false, einkommenKind := 0, einkommenPartner := 0, anfangsgehaltC := 200000 }

/-- Alle Ausgänge: mit Familienbeihilfe gebührt sie; ohne kann sie ab 18 bis vor 27 auf Antrag gewährt werden, bei ‚offenen‘ Gründen
offen; Einkünfte in genau halber Höhe schließen aus; vor dem 18. Geburtstag nicht. -/
example :
    kinderzulage { musterKind with familienbeihilfe := true } ⟨2027, 1, 1⟩ 2700 = .gebuehrt ∧
    kinderzulage { musterKind with gruende := .ja } ⟨2025, 5, 10⟩ 2700 = .kannGewaehrtWerden ∧
    kinderzulage { musterKind with gruende := .ja } ⟨2025, 5, 9⟩ 2700 = .keine ∧
    kinderzulage { musterKind with gruende := .ja } ⟨2034, 5, 10⟩ 2700 = .keine ∧
    kinderzulage musterKind ⟨2027, 1, 1⟩ 2700 = .offen ∧
    kinderzulage { musterKind with gruende := .ja, einkommenKind := 100000 } ⟨2027, 1, 1⟩ 2700 = .keine ∧
    kinderzulage { musterKind with erwerbsunfaehig := true } ⟨2040, 1, 1⟩ 2700 = .gebuehrt ∧
    kinderzulage { musterKind with familienbeihilfe := true } ⟨2022, 12, 31⟩ 2700 = .nichtGeregelt := by decide

/-- Bezieht jemand Familienbeihilfe für ein erfasstes, nicht ausgeschlossenes Kind, gebührt die Kinderzulage bei jedem Alter. -/
theorem kinderzulage_familienbeihilfe (f : KindFall) (stichtag : Datum) (betrag : Nat) (h0 : Datum.lt stichtag ⟨2023, 1, 1⟩ = false)
    (h1 : erfasst f = true)
    (h2 : ausgeschlossen f betrag = false) (h3 : f.familienbeihilfe = true) (h4 : Datum.lt stichtag f.geburt = false) :
    kinderzulage f stichtag betrag = .gebuehrt := by
  simp [kinderzulage, h0, h1, h2, h3, h4]

example : kinderzulage { musterKind with familienbeihilfe := true, geburt := ⟨1980, 1, 1⟩ } ⟨2027, 1, 1⟩ 2700 = .gebuehrt :=
  kinderzulage_familienbeihilfe _ _ _ (by decide) (by decide) (by decide) rfl (by decide)

/-- Das uneheliche Kind außerhalb des Haushalts: Bei 26,99 € Unterhalt nein, bei 27,00 € (der Zulage) ja. -/
example :
    kinderzulage { musterKind with art := .unehelich, imHaushalt := false, unterhalt := 2699, familienbeihilfe := true } ⟨2027, 1, 1⟩ 2700
      = .keine ∧
    kinderzulage { musterKind with art := .unehelich, imHaushalt := false, unterhalt := 2700, familienbeihilfe := true } ⟨2027, 1, 1⟩ 2700
      = .gebuehrt ∧
    kinderzulage { musterKind with art := .sonstiges false, familienbeihilfe := true } ⟨2027, 1, 1⟩ 2700 = .keine := by decide

/-- Wer bei zwei Bediensteten der Stadt vorgeht (Abs 6): zuerst wer die Familienbeihilfe bezieht, dann wessen Haushalt das Kind angehört,
dann der früher entstandene Anspruch, dann die ältere Person. -/
structure Bewerber where
  familienbeihilfe : Bool
  haushalt : Bool
  entstanden : Datum
  geburt : Datum
  deriving DecidableEq, Repr

/-- `ja`: die erste Person geht vor; `offen` bei völligem Gleichstand.
@key 20000806/p177a/abs6 -/
def vorrang (a b : Bewerber) : Wertung :=
  if a.familienbeihilfe != b.familienbeihilfe then Wertung.ofBool a.familienbeihilfe
  else if a.haushalt != b.haushalt then Wertung.ofBool a.haushalt
  else if Datum.lt a.entstanden b.entstanden then .ja
  else if Datum.lt b.entstanden a.entstanden then .nein
  else if Datum.lt a.geburt b.geburt then .ja
  else if Datum.lt b.geburt a.geburt then .nein
  else .offen

/-- Die Familienbeihilfe schlägt den Haushalt, der Haushalt den früheren Anspruch, der frühere Anspruch das Alter. -/
example :
    vorrang ⟨true, false, ⟨2027, 2, 1⟩, ⟨1990, 1, 1⟩⟩ ⟨false, true, ⟨2025, 1, 1⟩, ⟨1970, 1, 1⟩⟩ = .ja ∧
    vorrang ⟨false, true, ⟨2027, 2, 1⟩, ⟨1990, 1, 1⟩⟩ ⟨false, false, ⟨2025, 1, 1⟩, ⟨1970, 1, 1⟩⟩ = .ja ∧
    vorrang ⟨false, false, ⟨2027, 2, 1⟩, ⟨1970, 1, 1⟩⟩ ⟨false, false, ⟨2025, 1, 1⟩, ⟨1990, 1, 1⟩⟩ = .nein ∧
    vorrang ⟨false, false, ⟨2027, 2, 1⟩, ⟨1970, 1, 1⟩⟩ ⟨false, false, ⟨2027, 2, 1⟩, ⟨1990, 1, 1⟩⟩ = .ja ∧
    vorrang ⟨false, false, ⟨2027, 2, 1⟩, ⟨1970, 1, 1⟩⟩ ⟨false, false, ⟨2027, 2, 1⟩, ⟨1970, 1, 1⟩⟩ = .offen := by decide

/-- Die Meldung nach Abs 8: binnen einem Monat nach dem Eintritt der Tatsache, oder nach nachgewiesener späterer Kenntnis binnen einem
Monat danach. `kenntnis` ist der Tag der Kenntnis (bei sofortiger Kenntnis derselbe wie `eintritt`).
@key 20000806/p177a/abs8 -/
def meldungKinderzulage (eintritt kenntnis meldung : Datum) : Wertung :=
  if Datum.lt eintritt ⟨2023, 1, 1⟩ || Datum.lt kenntnis eintritt || Datum.lt meldung kenntnis then .offen
  else
  let beginn := if Datum.lt eintritt kenntnis then kenntnis else eintritt
  (Regel.ende Regel.zivilrecht (argKalender .offen) (Datum.toTag (beginn.plusMonate 1))).rechtzeitig (Datum.toTag meldung)

/-- Eintritt am 10. Februar 2027: der 10. März gilt, der 11. nicht; bei Kenntnis erst am 1. April läuft der Monat ab dem 1. April. -/
example :
    meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧ meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
    meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ = .ja := by decide +kernel

/-! ## Fahrtkostenzuschuss und Jobticket (§ 191) -/

/-- Die Angaben zum Weg. -/
structure Weg where
  /-- Wegstrecke zwischen Dienststelle und nächstgelegener Wohnung in Metern. -/
  meter : Nat
  /-- Antrag gestellt. -/
  antrag : Bool
  /-- Im selben Zeitraum ein Jobticket gewährt (schließt den Zuschuss aus). -/
  jobticket : Bool
  /-- Arbeitstage je Woche, an denen die Strecke regelmäßig zurückgelegt wird. -/
  tageJeWoche : Nat
  /-- Öffentliches Verkehrsmittel wegen Behinderung nicht zumutbar (§ 2 Abs 1 Z 1 lit b, c Pendlerverordnung). -/
  behinderungUnzumutbar : Bool
  /-- Aus anderen Gründen nicht zumutbar (§ 2 Abs 1 Z 1 lit a, Z 2 Pendlerverordnung). -/
  sonstUnzumutbar : Bool
  /-- Tägliche Wegzeit in Minuten (über 120 gilt jedenfalls als unzumutbar). -/
  wegzeitMinuten : Nat
  /-- Wohnung in einer anderen Gemeinde als der Dienstort. -/
  andereGemeinde : Bool

/-- Die Höhe des Fahrtkostenzuschusses in Prozent der Kartenkosten (100, 60, 35), `some 0`, wenn keine Ausprägung passt oder die
Grundbedingungen fehlen; Behinderung vor anderem Grund vor Gemeinde. `none` vor 2023 (anderes Recht).
@key 20000806/p191/abs1
@key 20000806/p191/abs6
@nicht-modelliert 20000806/p191/abs2: Welche Karte die billigste ist und der fiktive Aufschlag von 100 € außerhalb des Landes; die Kartenkosten sind Eingabe.
@nicht-modelliert 20000806/p191/abs5: Jahresticket eines anderen Unternehmens; dieselben Berechnungsgrundsätze, Kartenkosten als Eingabe.
@nicht-modelliert 20000806/p191/abs7: Ruhen nach § 178 Abs 5 und der Reisegebührenvorschrift; andere Bestimmungen. -/
def zuschussProzent (stichtag : Datum) (w : Weg) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if w.antrag && !w.jobticket && decide (2000 < w.meter) && decide (3 ≤ w.tageJeWoche) then
    some (if w.behinderungUnzumutbar then 100
      else if w.sonstUnzumutbar || decide (120 < w.wegzeitMinuten) then 60
      else if w.andereGemeinde then 35
      else 0)
  else some 0

/-- Der monatliche Zuschuss in Cent: ein Zwölftel des Prozentsatzes der Jahreskarte, auf zehn Cent gerundet, ab fünf Cent aufgerundet.
@key 20000806/p191/abs6
@key 20000806/p191/abs8 -/
def zuschussMonat (prozent jahreskarte : Nat) : Nat := (jahreskarte * prozent + 6000) / 12000 * 10

/-- Der Zuschuss liegt höchstens fünf Cent über und unter fünf Cent unter dem genauen Zwölftel: `12000 · (Betrag − 5) ≤ 10 · Produkt`. -/
theorem zuschuss_rundung (p k : Nat) :
    100 * 12 * zuschussMonat p k ≤ k * p + 100 * 12 * 5 ∧ k * p < 100 * 12 * zuschussMonat p k + 100 * 12 * 5 := by
  unfold zuschussMonat
  omega

/-- Ein Jahresticket zu 500,00 €: bei 60 % monatlich 25,00 €; 35 % davon 14,5833 € → 14,60 €; ein Zwölftel, das auf genau 5 Cent endet,
wird aufgerundet (Jahreskarte 5,40 € bei 100 %: 45 Cent → 50 Cent). -/
example : zuschussMonat 60 50000 = 2500 ∧ zuschussMonat 35 50000 = 1460 ∧ zuschussMonat 100 540 = 50 ∧ zuschussMonat 100 539 = 40 := by
  decide

/-- Ein Muster: 5 km, drei Arbeitstage, andere Gemeinde, sonst nichts. -/
def musterWeg : Weg :=
  { meter := 5000, antrag := true, jobticket := false, tageJeWoche := 3, behinderungUnzumutbar := false, sonstUnzumutbar := false,
    wegzeitMinuten := 60, andereGemeinde := true }

/-- Die Grenzen: genau 2 km nein, 2 001 m ja; zwei Tage nein; genau zwei Stunden Wegzeit nicht ‚jedenfalls unzumutbar‘, 121 Minuten schon;
Behinderung vor allem; mit Jobticket nichts. -/
example :
    zuschussProzent ⟨2027, 1, 1⟩ musterWeg = some 35 ∧ zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with meter := 2000 } = some 0 ∧
    zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with meter := 2001 } = some 35 ∧ zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with tageJeWoche := 2 } = some 0 ∧
    zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with wegzeitMinuten := 120 } = some 35 ∧
    zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with wegzeitMinuten := 121 } = some 60 ∧
    zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with behinderungUnzumutbar := true, sonstUnzumutbar := true } = some 100 ∧
    zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with andereGemeinde := false } = some 0 ∧
    zuschussProzent ⟨2027, 1, 1⟩ { musterWeg with jobticket := true } = some 0 ∧ zuschussProzent ⟨2022, 12, 1⟩ musterWeg = none := by decide

/-- Der Anteil der Stadt am Jobticket: 100 % bei Behinderung im Sinn des Abs 6 Z 1, also wenn die Benützung öffentlicher
Verkehrsmittel wegen der Behinderung nicht zumutbar ist (`behinderungUnzumutbar`), sonst 60 %, in Cent; `none`, wenn kein ganzer
Cent herauskommt. Für Zeiträume mit bezogenem Fahrtkostenzuschuss (`zuschussBezogen`) darf kein Jobticket gewährt werden (§ 191
Abs 1). Das Jobticket setzt Antrag und mehr als zwei Kilometer voraus; ob eine lohnsteuerrechtliche Begünstigung besteht, ist Eingabe.
@key 20000806/p191/abs4 -/
def jobticketAnteil (stichtag : Datum) (meter : Nat) (antrag beguenstigung behinderungUnzumutbar zuschussBezogen : Bool) (karte : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if antrag && beguenstigung && !zuschussBezogen && decide (2000 < meter) then
    let p := if behinderungUnzumutbar then 100 else 60
    if karte * p % 100 = 0 then some (karte * p / 100) else none
  else some 0

example : jobticketAnteil ⟨2027, 1, 1⟩ 5000 true true false false 50000 = some 30000 ∧
    jobticketAnteil ⟨2027, 1, 1⟩ 5000 true true true false 50000 = some 50000 ∧
    jobticketAnteil ⟨2027, 1, 1⟩ 5000 true true true true 50000 = some 0 ∧
    jobticketAnteil ⟨2027, 1, 1⟩ 2000 true true false false 50000 = some 0 ∧
    jobticketAnteil ⟨2027, 1, 1⟩ 5000 true true false false 50001 = none ∧
    jobticketAnteil ⟨2022, 12, 31⟩ 5000 true true false false 50000 = none := by decide

/-- Der erste Tag des Monats, der auf `d` folgt, oder `d` selbst, wenn `d` ein Monatserster ist. -/
def naechsterErster (d : Datum) : Datum :=
  if d.tag = 1 then d else if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Ab wann die Kinderzulage der Beamtin oder des Beamten gebührt (§ 169 Abs 4): bei rechtzeitiger Meldung nach § 177a Abs 8 ab dem
Monat, in dem die Voraussetzungen eintreten, sonst ab dem der Meldung nächstfolgenden Monatsersten (ist der Tag der Meldung ein
Monatserster, ab diesem); `none`, wenn die Rechtzeitigkeit offen ist. `kinderzulage` prüft die Meldung nicht. -/
def kinderzulageAbBeamte (eintritt meldung : Datum) (rechtzeitig : Wertung) : Option Datum :=
  match rechtzeitig with
  | .ja => some ⟨eintritt.jahr, eintritt.monat, 1⟩
  | .nein => some (naechsterErster meldung)
  | .offen => none

example : kinderzulageAbBeamte ⟨2027, 2, 9⟩ ⟨2027, 5, 10⟩ .ja = some ⟨2027, 2, 1⟩ ∧
    kinderzulageAbBeamte ⟨2027, 2, 9⟩ ⟨2027, 5, 10⟩ .nein = some ⟨2027, 6, 1⟩ ∧
    kinderzulageAbBeamte ⟨2027, 2, 9⟩ ⟨2027, 5, 1⟩ .nein = some ⟨2027, 5, 1⟩ ∧
    kinderzulageAbBeamte ⟨2027, 2, 9⟩ ⟨2027, 5, 1⟩ .offen = none := by decide

/-- Ab wann eine Änderung wirkt (Abs 3). `guenstig`: Entstehen oder Erhöhung. Die Meldung ist binnen einer Woche zu erstatten; bei
späterer Meldung wirkt Günstiges erst ab dem der Meldung folgenden Monatsersten, sonst ab dem der Änderung folgenden; ist die Wochenfrist
nur wegen des Karfreitags offen und ergeben beide Wege verschiedene Daten, ist das Datum `none`.
@key 20000806/p191/abs3 -/
def wirksamAb (guenstig : Bool) (aenderung meldung : Datum) : Option Datum :=
  if Datum.lt aenderung ⟨2023, 1, 1⟩ || Datum.lt meldung aenderung then none
  else match (Regel.ende Regel.zivilrecht (argKalender .offen) (Datum.toTag (aenderung.plusTage 7))).rechtzeitig (Datum.toTag meldung) with
  | .ja => some (naechsterErster aenderung)
  | .nein => some (naechsterErster (if guenstig then meldung else aenderung))
  | .offen => if guenstig && naechsterErster meldung != naechsterErster aenderung then none else some (naechsterErster aenderung)

/-- Änderung am Dienstag, 9. Februar 2027: Meldung bis 16. Februar wirkt ab 1. März; eine spätere Meldung am 2. März beim Günstigen erst ab
1. April; Ungünstiges bleibt beim 1. März; Änderung am Ersten wirkt
sofort. -/
example :
    wirksamAb true ⟨2027, 2, 9⟩ ⟨2027, 2, 16⟩ = some ⟨2027, 3, 1⟩ ∧ wirksamAb true ⟨2027, 2, 9⟩ ⟨2027, 3, 2⟩ = some ⟨2027, 4, 1⟩ ∧
    wirksamAb false ⟨2027, 2, 9⟩ ⟨2027, 3, 2⟩ = some ⟨2027, 3, 1⟩ ∧ wirksamAb true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    wirksamAb true ⟨2027, 2, 9⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ := by decide +kernel

/-! ## Jubiläumszuwendung (§ 192) -/

/-- Welche Zeit nach § 192 Abs 2 auf Antrag hinzugerechnet wird. -/
inductive Zeitart where
  /-- Z 1: inländische Gebietskörperschaft oder Gemeindeverband. -/
  | inland
  /-- Z 2: vergleichbare Einrichtung eines Staates, jetzt EU oder EWR. -/
  | euEwr
  /-- Z 3: Türkei. -/
  | tuerkei
  /-- Z 4: Schweiz. -/
  | schweiz
  /-- Z 5: auf die Stadt übergegangenes Unternehmen. -/
  | uebernommenesUnternehmen
  deriving DecidableEq, Repr

/-- Zählt ein Tag `d` einer solchen Zeit? ‚Nach dem‘ 7. November 1968, 31. Dezember 1979 bzw. 1. Juni 2002 heißt: erst ab dem folgenden Tag.
Ohne Antrag zählt nichts. Für Dienstverhältnisse, die vor dem 1. September 2012 begründet wurden, gilt die alte Zählung (§ 221 Abs 12):
`none`.
@key 20000806/p192/abs2 -/
def hinzurechenbar (dienstbeginn : Datum) (art : Zeitart) (antrag : Bool) (d : Datum) : Option Bool :=
  if Datum.lt dienstbeginn ⟨2012, 9, 1⟩ then none
  else some (antrag && match art with
    | .inland => true
    | .euEwr => Datum.lt ⟨1968, 11, 7⟩ d
    | .tuerkei => Datum.lt ⟨1979, 12, 31⟩ d
    | .schweiz => Datum.lt ⟨2002, 6, 1⟩ d
    | .uebernommenesUnternehmen => true)

example :
    hinzurechenbar ⟨2013, 1, 1⟩ .euEwr true ⟨1968, 11, 7⟩ = some false ∧ hinzurechenbar ⟨2013, 1, 1⟩ .euEwr true ⟨1968, 11, 8⟩ = some true ∧
    hinzurechenbar ⟨2013, 1, 1⟩ .tuerkei true ⟨1979, 12, 31⟩ = some false ∧ hinzurechenbar ⟨2013, 1, 1⟩ .tuerkei true ⟨1980, 1, 1⟩ = some true ∧
    hinzurechenbar ⟨2013, 1, 1⟩ .schweiz true ⟨2002, 6, 1⟩ = some false ∧ hinzurechenbar ⟨2013, 1, 1⟩ .schweiz true ⟨2002, 6, 2⟩ = some true ∧
    hinzurechenbar ⟨2013, 1, 1⟩ .inland false ⟨2020, 1, 1⟩ = some false ∧ hinzurechenbar ⟨2012, 8, 31⟩ .inland true ⟨2000, 1, 1⟩ = none := by decide

/-- Die Auszahlung nach Abs 5: für den Juli desselben Jahres, wenn die Vollendung vor Juli liegt, sonst für den Jänner des Folgejahrs
(Jahr, Monat). -/
def auszahlungsMonat (vollendet : Datum) : Nat × Nat :=
  if vollendet.monat < 7 then (vollendet.jahr, 7) else (vollendet.jahr + 1, 1)

/-- Der Auszahlungstermin für das Jubiläum von `jahre` Jahren ab dem Dienstzeitbeginn; `none`, wenn Vollendung am Vortag und am Jahrestag
verschiedene Termine ergeben.
@key 20000806/p192/abs5 -/
def termin (beginn : Datum) (jahre : Nat) : Option (Nat × Nat) :=
  let jahrestag := beginn.plusJahre jahre
  let a := auszahlungsMonat jahrestag.vortag
  let b := auszahlungsMonat jahrestag
  if a = b then some a else none

/-- Wer am 15. März 2002 eintrat, bekommt die 25-Jahr-Zuwendung für Juli 2027; wer am 15. August 2002 eintrat, für Jänner 2028. Wer am
1. Juli 2002 oder am 1. Jänner 2002 eintrat, hängt an der Lesart der Vollendung. -/
theorem jubilaeum_eintritt_monatserster :
    termin ⟨2002, 3, 15⟩ 25 = some (2027, 7) ∧ termin ⟨2002, 8, 15⟩ 25 = some (2028, 1) ∧ termin ⟨2002, 7, 1⟩ 25 = none ∧
    termin ⟨2002, 1, 1⟩ 25 = none ∧ termin ⟨1987, 7, 1⟩ 40 = none := by decide

/-- Was § 192 hergibt. -/
inductive Jubilaeum where
  /-- Sie kann gewährt werden, in Prozent des Monatsbezugs. -/
  | kannGewaehrtWerden (prozent : Nat)
  /-- Keine. -/
  | keine
  /-- Nicht geregelt im Modell (vor Juli 2016: andere Zählung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wie die Person aus dem Dienststand ausscheidet (Abs 3). -/
structure Ausscheiden where
  /-- Öffentlich-rechtliches Dienstverhältnis (sonst privatrechtlich). -/
  beamtin : Bool
  /-- Beamtin oder Beamter: Regelpensionsalter spätestens am Tag des Ausscheidens erreicht, oder Ruhestand nach §§ 14, 15, 15a mit deren
  Voraussetzungen (Z 1). -/
  pensionsalterErreicht : Bool
  /-- Privatrechtlich: aus Anlass des Endens gebührt eine ASVG-Pension, ausgenommen Berufsunfähigkeits- und Invaliditätspension (Z 2). -/
  asvgPension : Bool

/-- Die Zuwendung am Tag `stichtag`: nach Abs 1 bei vollendeten 25 (200 %) oder 40 Jahren (400 %), nach Abs 3 beim Ausscheiden mit
mindestens 35 Jahren (400 %). `monate` ist die Dienstzeit in vollendeten Monaten; `jubilaeum` nennt das Jubiläum, das mit diesem Anlass
vollendet wird (25 oder 40 Jahre, sonst 0).
@key 20000806/p192/abs1
@key 20000806/p192/abs3 -/
def jubilaeum (stichtag : Datum) (monate jubilaeumsJahre : Nat) (ausscheiden : Option Ausscheiden) : Jubilaeum :=
  if Datum.lt stichtag ⟨2016, 7, 1⟩ then .nichtGeregelt
  else if jubilaeumsJahre = 40 && decide (480 ≤ monate) then .kannGewaehrtWerden 400
  else if ausscheiden.any (fun a => decide (420 ≤ monate) &&
      (if a.beamtin then a.pensionsalterErreicht else a.asvgPension)) then .kannGewaehrtWerden 400
  else if jubilaeumsJahre = 25 && decide (300 ≤ monate) then .kannGewaehrtWerden 200
  else .keine

/-- Nach 25 Jahren 200 %, nach 40 Jahren 400 %; beim Ausscheiden nach 35 Jahren mit Pension 400 %, nach 419 Monaten nicht; ohne Pension
nicht; vor Juli 2016 nicht geregelt. -/
example :
    jubilaeum ⟨2027, 7, 1⟩ 300 25 none = .kannGewaehrtWerden 200 ∧ jubilaeum ⟨2027, 7, 1⟩ 480 40 none = .kannGewaehrtWerden 400 ∧
    jubilaeum ⟨2027, 7, 1⟩ 420 0 (some ⟨false, false, true⟩) = .kannGewaehrtWerden 400 ∧
    jubilaeum ⟨2027, 7, 1⟩ 419 0 (some ⟨false, false, true⟩) = .keine ∧
    jubilaeum ⟨2027, 7, 1⟩ 420 0 (some ⟨true, false, true⟩) = .keine ∧
    jubilaeum ⟨2027, 7, 1⟩ 420 0 (some ⟨true, true, false⟩) = .kannGewaehrtWerden 400 ∧
    jubilaeum ⟨2027, 7, 1⟩ 299 25 none = .keine ∧ jubilaeum ⟨2016, 6, 30⟩ 300 25 none = .nichtGeregelt := by decide

/-- Betrag in Cent aus dem Prozentsatz und dem Monatsbezug des maßgeblichen Monats.
@key 20000806/p192/abs1 -/
def jubilaeumsBetrag (j : Jubilaeum) (monatsbezug : Nat) : Option Nat :=
  match j with
  | .kannGewaehrtWerden p => if monatsbezug * p % 100 = 0 then some (monatsbezug * p / 100) else none
  | .keine => some 0
  | .nichtGeregelt => none

/-- 200 % bzw. 400 % des Monatsbezugs sind genau das Zwei- bzw. Vierfache. -/
theorem jubilaeum_vielfaches (m : Nat) :
    jubilaeumsBetrag (.kannGewaehrtWerden 200) m = some (2 * m) ∧ jubilaeumsBetrag (.kannGewaehrtWerden 400) m = some (4 * m) := by
  unfold jubilaeumsBetrag
  have h1 : m * 200 % 100 = 0 := by omega
  have h2 : m * 400 % 100 = 0 := by omega
  have h3 : m * 200 / 100 = 2 * m := by omega
  have h4 : m * 400 / 100 = 4 * m := by omega
  simp [h1, h2, h3, h4]

example : jubilaeumsBetrag (jubilaeum ⟨2027, 7, 1⟩ 300 25 none) 350000 = some 700000 := by decide

/-- Wer die Voraussetzung erfüllt hat und vor der Auszahlung gestorben ist, dessen Zuwendung kann den gesetzlichen Erbinnen und Erben
ausgezahlt werden, zu deren Unterhalt sie oder er verpflichtet war (zur ungeteilten Hand). `true`: eine solche Auszahlung ist zulässig,
nicht geschuldet. Vor dem 1. August 2024 nannte Abs 4 die versorgungsberechtigten Hinterbliebenen: `none`.
@key 20000806/p192/abs4 -/
def erbenAuszahlungZulaessig (stichtag : Datum) (voraussetzungErfuellt vorAuszahlungGestorben unterhaltsberechtigterErbe : Bool) :
    Option Bool :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then none
  else some (voraussetzungErfuellt && vorAuszahlungGestorben && unterhaltsberechtigterErbe)

example : erbenAuszahlungZulaessig ⟨2027, 1, 1⟩ true true true = some true ∧ erbenAuszahlungZulaessig ⟨2027, 1, 1⟩ true true false = some false ∧
    erbenAuszahlungZulaessig ⟨2027, 1, 1⟩ false true true = some false ∧ erbenAuszahlungZulaessig ⟨2027, 1, 1⟩ true false true = some false ∧
    erbenAuszahlungZulaessig ⟨2024, 7, 31⟩ true true true = none := by decide

/-- Zeitlich Unmögliches (Stichtag vor der Geburt, Meldung vor dem Ereignis) ergibt nie eine günstige Antwort. -/
theorem sbgMbg_zuwendungen_unmoegliche_daten :
    kinderzulage { musterKind with familienbeihilfe := true, geburt := ⟨2027, 5, 10⟩ } ⟨2027, 1, 1⟩ 2700 = .offen ∧
    meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 2, 9⟩ = .offen ∧
    wirksamAb true ⟨2027, 2, 9⟩ ⟨2027, 2, 8⟩ = none := by decide +kernel

/-! ## Grenzfälle -/

example : kinderzulage { musterKind with erwerbsunfaehig := true, einkommenKind := 100000000 } ⟨2027, 1, 1⟩ 2700 = .keine ∧
    kinderzulage { musterKind with gruende := .ja } ⟨2025, 5, 9⟩ 2700 = .keine ∧
    kinderzulage { musterKind with gruende := .ja } ⟨2033, 5, 10⟩ 2700 = .kannGewaehrtWerden ∧
    kinderzulage { musterKind with gruende := .nein } ⟨2027, 1, 1⟩ 2700 = .keine := by decide +kernel

example : meldungKinderzulage ⟨2023, 1, 1⟩ ⟨2023, 1, 1⟩ ⟨2023, 1, 1⟩ = .ja ∧
    meldungKinderzulage ⟨2022, 12, 31⟩ ⟨2022, 12, 31⟩ ⟨2023, 1, 2⟩ = .offen ∧
    meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 9⟩ ⟨2027, 3, 1⟩ = .offen ∧
    meldungKinderzulage ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = .offen := by decide +kernel

example : wirksamAb true ⟨2022, 12, 31⟩ ⟨2023, 1, 2⟩ = none ∧ wirksamAb true ⟨2023, 1, 1⟩ ⟨2023, 1, 1⟩ = some ⟨2023, 1, 1⟩ ∧
    wirksamAb true ⟨2027, 2, 23⟩ ⟨2027, 3, 2⟩ = some ⟨2027, 3, 1⟩ ∧ wirksamAb true ⟨2027, 2, 23⟩ ⟨2027, 3, 3⟩ = some ⟨2027, 4, 1⟩ ∧
    wirksamAb true ⟨2029, 3, 23⟩ ⟨2029, 4, 3⟩ = none ∧ wirksamAb false ⟨2029, 3, 23⟩ ⟨2029, 4, 3⟩ = some ⟨2029, 4, 1⟩ ∧
    wirksamAb true ⟨2027, 3, 19⟩ ⟨2027, 3, 30⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel

end AustrianLawLean.SbgMBG.Zuwendungen

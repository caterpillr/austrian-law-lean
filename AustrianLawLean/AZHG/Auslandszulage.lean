import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Rundung
import AustrianLawLean.GehG.Gehaltsschema

/-!
# Bund: Auslandszulagen- und -hilfeleistungsgesetz (Gesetzesnummer 10001585): Auslandszulage und Bereitstellungsprämie

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 30. Dezember 2026 (`GF_10001585`). Dokumentnummern: § 1 `NOR40134217` (seit 29. 12. 2011),
§ 2 `NOR40172080` (seit 30. 6. 2015), § 3 `NOR40189304` (seit 1. 1. 2017), § 4 `NOR40134218` (seit 29. 12. 2011),
§ 5 `NOR12017513` und § 6 `NOR12017514` (seit 1. 4. 1999), § 7 `NOR40205829` (seit 1. 7. 2018), § 8 `NOR40134220`
(seit 29. 12. 2011), § 9 `NOR40134221` (seit 29. 12. 2011), § 10 `NOR40185839` (seit 1. 1. 2016), § 12 `NOR40134223` (seit 29. 12. 2011),
§ 13 `NOR40048823` (seit 1. 1. 2005), § 27 `NOR40061727` (seit 1. 1. 2005), § 28 `NOR40134225` (seit 29. 12. 2011).
Die Fassung des § 2 Abs 3 vom 30. 6. 2015 (`NOR40172080`) nennt dieselbe Werteinheit von 4,4 %.

## Geltungsbeginn

Das Modell rechnet nur Entsendungen, deren Stichtag am oder nach dem 1. Juli 2018 liegt. Von diesem Tag an gilt § 7 in der
jetzigen Fassung (Dienstrechts-Novelle 2018, § 32 Abs 19 Z 2); alle anderen modellierten Stellen gelten seit dem 1. Jänner 2017
oder früher. Vor dem 1. Juli 2018 liefert das Modell `nichtModelliert`.
**Lesart:** Der Stichtag ist der Monat, für den der Betrag berechnet wird (Monatsersten). Der Wortlaut knüpft die Fassung nicht an den Beginn der Entsendung oder der Bereitschaft; ein Monat ab Juli 2018 wird deshalb auch bei einem früheren Beginn gerechnet.

Der Referenzbetrag ist Eingabe in Cent (§ 2 Abs 3: „Referenzbetrages gemäß § 3 Abs. 4 des Gehaltsgesetzes 1956“). Ab 1. Juli 2026
sind es 3 522,35 Euro, also 352235 Cent (`GehG.Gehaltsschema.referenzbetrag_2026`).

**Lesarten** (das Gesetz ordnet sie nicht selbst an):
* Der verhältnismäßige Teil (§ 13, § 28 Abs 3) ist Kalendertage des Anspruchs geteilt durch die Kalendertage des Monats.
* Die Kürzung bei Taggeld der Vereinten Nationen (§ 12 Abs 5) gilt für den vollen Monatsbetrag und wird vor dem verhältnismäßigen Teil abgezogen.
* Einsatz-, Ersteinsatz-, Klima- und Gefahrenzuschlag gelten nur bei einem Einsatz (Anspruchsart Z 1, § 6, § 7, § 8, § 10 „bei einem Einsatz“, „in einem Einsatz“); bei Z 3 und Z 4 bleiben Zone und Funktionszuschlag.
* Die Kürzung nach § 12 Abs 5 gilt nur bei einem Einsatz der Vereinten Nationen (Anspruchsart Z 1).
* Der Klimazuschlag ist nur als Eingabe zu setzen, wenn er nicht bereits vom Zonenzuschlag erfasst ist (§ 4 Z 2).
* Der Gefahrenzuschlag (§ 10) ist eine Kategorie je Person; der Text nennt keine Häufung, die Eingabe ist eine einzige Kategorie.
* Auszahlungsbeträge werden einmal am Ende kaufmännisch auf ganze Cent gerundet (§ 12 Abs 4: „nötigenfalls“; halbe Cent aufrunden).

## Nicht modelliert

§ 1 Abs 2 bis 6 (Nebengebühren, Zuwendungen Dritter, Verzicht; Ergebnis hängt an Tatsachen, die nicht
Eingabe sind); § 2 Abs 1 bis 2 im Übrigen; § 3 Abs 1 Satz 2 (Einreihung in die nächstniedrigere Zulagengruppe) und die
Verwendungsgruppen-Tabelle des § 3 Abs 2 (Eingabe ist die Zulagengruppe); § 7 Abs 3 ist durch die Eingabe einer einzigen
Einsatzlage erfüllt; § 8 Abs 2 (Dauer der Anlaufphase: Eingabe, ob der Einsatz in der Anlaufphase liegt); § 9 Abs 2 bis 7
(weitere Funktionen und Erhöhungen; nur Abs 1 und Abs 8 sind modelliert); § 11 (Unterkunfts- und Verpflegszuschlag,
Festsetzung durch Verordnung); § 14 (Vorschuss); § 15 bis § 15a (Vertragsbedienstete, Dienstverhältnis aus Anlass der
Entsendung); § 25 bis § 26 und § 29 (Auslandseinsatzbereitschaft, Pflichten, Rückerstattung); § 31a (Verjährung);
§ 32 bis § 35 (Inkrafttreten, Außerkrafttreten, Vollziehung). Die Fassungen vor dem 1. Juli 2018 rechnet das Modell nicht.

## Rechtsprechung

* VwGH 19. 2. 2018, Ra 2015/12/0007 (ECLI:AT:VWGH:2018:RA2015120007.L01; zu § 8 Abs 2 in der Fassung 2011): Der Beginn der
  Anlaufphase fällt mit dem Beginn des Einsatzes der geschlossenen Einheit (lit a) oder der Einzelperson (lit b) im Ausland
  zusammen. Das ist eine Auslegung des Wortlauts; das Modell nimmt den Stichtag der Anlaufphase als Eingabe (`Lage.zuschlaege.ersteinsatz`).
* VwGH 9. 12. 2020, Ro 2020/12/0003 (ECLI:AT:VWGH:2020:RO2020120003.J01 und .J02; zu § 29 und § 31a): Die Rückerstattung der
  Bereitstellungsprämien richtet sich nach § 29 Abs 1, nicht nach § 29 Abs 2; § 31a Abs 2 erfasst sie nicht. Nicht modelliert (§ 29).
* Die 14 neuesten Rechtssätze der Judikatur zu diesem Gesetz (Liste im Zwischenspeicher) betreffen § 4 Z 4, § 8, § 25, § 27 bis § 29
  und § 31a. Zu § 2, § 3, § 7, § 9 und § 10 steht darin kein Rechtssatz; eine Abfrage je Paragraph ist für § 2, § 7, § 9 und § 10
  noch offen (siehe PRUEFBLATT.md).

## Befunde

* Bei Z 2 hängt der Betrag nicht von den Zuschlag-Eingaben ab, weil § 2 Abs 2 Z 2 keine Zuschläge vorsieht
  (Satz `inlandsVorbereitung_ohne_zuschlag`).
* Die Werteinheit ist für den Referenzbetrag ab 1. Juli 2026 15 498,34 Cent (`werteinheit_2026`); der Referenzbetrag kommt aus dem
  Gehaltsschema (`referenz_aus_gehaltsschema`).
* Der Funktionszuschlag der Z 3 und 4 ist halb so hoch wie bei Z 1 (`funktion_halb_bei_z3`); die Steigerung des Einsatzzuschlages
  gilt nicht bei Z 1 (`steigerung_nicht_bei_z1`).
* Die Prämie ruht bei jedem der drei Gründe des § 28 Abs 2 und zahlt dann keinen Betrag (`praemie_ruht_kein_betrag`).
* Die Ergebnisse vor dem 1. Juli 2018 sind `nichtModelliert`, nicht „nein“ (Beispiel mit dem 31. 12. 2017).
-/

-- Modultabelle: §§ 1 bis 13, 27 und 28 AZHG, VwGH Ra 2015/12/0007 | `inlandsVorbereitung_ohne_zuschlag`, `praemie_ruht_kein_betrag`

namespace AustrianLawLean.AZHG.Auslandszulage

open AustrianLawLean.Grundlagen

/-- Anspruchsgrund nach § 1 Abs 1 Z 1 bis 4. -/
inductive Anspruchsart where
  /-- Z 1: Entsendung zu einem Einsatz nach § 1 Z 1 lit a bis c KSE-BVG. § 2 Abs 2 Z 1: 100 % des Sockelbetrages und Zuschläge. -/
  | einsatz
  /-- Z 2: inländische Vor- und Nachbereitung eines Einsatzes nach Z 1. § 2 Abs 2 Z 2: 50 % des Sockelbetrages, keine Zuschläge. -/
  | inlandsVorbereitung
  /-- Z 3: sonstige Vor- und Nachbereitung eines Einsatzes nach Z 1 oder Übung nach § 1 Z 1 lit d KSE-BVG. § 2 Abs 2 Z 3: 75 % und Zuschläge. -/
  | sonstigeVorbereitung
  /-- Z 4: Übungen und Ausbildungsmaßnahmen nach § 1 Z 2 KSE-BVG. § 2 Abs 2 Z 4: 40 % und Zuschläge. -/
  | uebung
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Prozentsatz des Sockelbetrages je Anspruchsart. -/
def prozent : Anspruchsart → Rat
  | .einsatz => 1
  | .inlandsVorbereitung => 1 / 2
  | .sonstigeVorbereitung => 3 / 4
  | .uebung => 2 / 5

/-- § 2 Abs 2: Zuschläge gebühren bei Z 1, 3 und 4, nicht bei Z 2. -/
def mitZuschlaegen : Anspruchsart → Bool
  | .inlandsVorbereitung => false
  | _ => true

/-- Zulagengruppe nach § 3 Abs 1 und 2 (Einreihung nach der tatsächlichen Verwendung im Ausland; Eingabe). -/
inductive Zulagengruppe where
  | g1
  | g2
  | g3
  | g4
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Sockelbetrag in Werteinheiten je Zulagengruppe (13, 16, 21, 26). -/
def sockelWE : Zulagengruppe → Nat
  | .g1 => 13
  | .g2 => 16
  | .g3 => 21
  | .g4 => 26

/-- § 5: Zone für den Zonenzuschlag (Eingabe nach der geografischen Lage des Einsatzortes). -/
inductive Zone where
  | zone1
  | zone2
  | zone3
  | keine
  deriving DecidableEq, Repr

/-- § 5: Zonenzuschlag in Werteinheiten (Zone 1: 6, Zone 2: 3, Zone 3: 2). -/
def zoneWE : Zone → Nat
  | .zone1 => 6
  | .zone2 => 3
  | .zone3 => 2
  | .keine => 0

/-- § 7 Abs 1: Einsatzlage für den Einsatzzuschlag (Z 1 bis 6, in der Reihenfolge des Gesetzes). -/
inductive Einsatzlage where
  | anhaltendeKonflikte
  | aufflammendeKonflikte
  | anschlaege
  | latenteBedrohung
  | katastrophenhilfe
  | humanitaer
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Einsatzzuschlag in Werteinheiten (12, 9, 6, 5, 3, 2). -/
def einsatzWE : Einsatzlage → Nat
  | .anhaltendeKonflikte => 12
  | .aufflammendeKonflikte => 9
  | .anschlaege => 6
  | .latenteBedrohung => 5
  | .katastrophenhilfe => 3
  | .humanitaer => 2

/-- § 7 Abs 2: Bei gesteigerter Gewalt gegen die entsandten Personen erhöht sich der Zuschlag um eine Werteinheit,
aber nur in den Fällen Z 2 bis 6 (Z 1 bleibt). -/
def steigerung (gesteigert : Bool) : Einsatzlage → Nat
  | .anhaltendeKonflikte => 0
  | _ => if gesteigert then 1 else 0

/-- § 7 Abs 1 und 2 zusammen, in Werteinheiten. -/
def einsatzzuschlagWE (l : Einsatzlage) (gesteigert : Bool) : Nat :=
  einsatzWE l + steigerung gesteigert l

/-- § 8 Abs 1: Ersteinsatzzuschlag während der Anlaufphase (Friedenssicherung 3, Katastrophenhilfe 1,5 Werteinheiten). -/
inductive Einsatzzweck where
  | friedenssicherung
  | katastrophenhilfe
  deriving DecidableEq, Repr

/-- § 8 Abs 1 in Werteinheiten. -/
def ersteinsatzWE : Einsatzzweck → Rat
  | .friedenssicherung => 3
  | .katastrophenhilfe => 3 / 2

/-- § 10: Gefahrenzuschlag je Person (Eingabe: eine Kategorie). -/
inductive Gefahr where
  | sprengmittel
  | radiologischChemisch
  | suchRettung
  | seuche
  | spezialaufklaerung
  | militaerpolizei
  deriving DecidableEq, Repr

/-- § 10 in Werteinheiten (5, 3, 3, 4, 4, 2). -/
def gefahrWE : Gefahr → Nat
  | .sprengmittel => 5
  | .radiologischChemisch => 3
  | .suchRettung => 3
  | .seuche => 4
  | .spezialaufklaerung => 4
  | .militaerpolizei => 2

/-- § 9 Abs 1: Funktion nach der Liste der Ziffern 1 bis 8. -/
inductive Funktion where
  | grossVerband
  | kleinVerband
  | kompanie
  | zug
  | halbzug
  | gruppe
  | kommandogruppe
  | administrator
  deriving DecidableEq, Repr

/-- § 9 Abs 1 in Werteinheiten (10, 8, 6, 4, 3, 2, 2, 3). -/
def funktionWE : Funktion → Nat
  | .grossVerband => 10
  | .kleinVerband => 8
  | .kompanie => 6
  | .zug => 4
  | .halbzug => 3
  | .gruppe => 2
  | .kommandogruppe => 2
  | .administrator => 3

/-- § 9 Abs 8: Bei Entsendung nach Z 3 und 4 gebührt der Funktionszuschlag in halber Höhe. -/
def funktionszuschlagWE (a : Anspruchsart) (f : Funktion) : Rat :=
  match a with
  | .sonstigeVorbereitung => (funktionWE f : Rat) / 2
  | .uebung => (funktionWE f : Rat) / 2
  | _ => (funktionWE f : Rat)

/-- Eingabe der Zuschläge nach § 4 Z 1 bis 6 (§ 7 bis § 10). Jedes Feld ist ein Tatbestand; `none` heißt: der Zuschlag entfällt. -/
structure Zuschlaege where
  /-- § 5: Zone. -/
  zone : Zone
  /-- § 6: Einsatz überwiegend in einem Wüsten-, Steppen- oder tropischen Regenwaldgebiet (2 Werteinheiten); nur Eingabe, wenn nicht bereits vom Zonenzuschlag erfasst (§ 4 Z 2). -/
  klima : Bool
  /-- § 7 Abs 1: Einsatzlage. -/
  einsatz : Option Einsatzlage
  /-- § 7 Abs 2: vermehrte direkte Gewaltanwendung gegen die entsandten Personen. -/
  gesteigert : Bool
  /-- § 8 Abs 1: Ersteinsatz, nur wenn der Einsatz in der Anlaufphase liegt (§ 8 Abs 2: Dauer ist Eingabe); die besonderen Erschwernisse nach § 4 Z 4 sind Eingabe. -/
  ersteinsatz : Option Einsatzzweck
  /-- § 9 Abs 1: Funktion. -/
  funktion : Option Funktion
  /-- § 10: Gefahrenzuschlag. -/
  gefahr : Option Gefahr

/-- Die Zuschläge in Werteinheiten, für die Anspruchsart `a` (§ 2 Abs 2 Z 1, 3 und 4). Zone und Funktion gelten bei jeder Anspruchsart;
Klima, Einsatz, Ersteinsatz und Gefahr nur bei einem Einsatz (Anspruchsart Z 1). Die Zuschläge kumulieren
(„des Sockelbetrages und Zuschlägen“, § 2 Abs 2 Z 1). -/
def zuschlagWE (a : Anspruchsart) (z : Zuschlaege) : Rat :=
  let imEinsatz := a == .einsatz
  (zoneWE z.zone : Rat)
    + (if imEinsatz && z.klima then 2 else 0)
    + (match z.einsatz with
        | some l => if imEinsatz then (einsatzzuschlagWE l z.gesteigert : Rat) else 0
        | none => 0)
    + (match z.ersteinsatz with
        | some e => if imEinsatz then ersteinsatzWE e else 0
        | none => 0)
    + (match z.funktion with
        | none => 0
        | some f => funktionszuschlagWE a f)
    + (match z.gefahr with
        | some g => if imEinsatz then (gefahrWE g : Rat) else 0
        | none => 0)

/-- § 2 Abs 3: Eine Werteinheit entspricht 4,4 % des Referenzbetrages, in Cent (ungerundet). -/
def werteinheit (referenz : Nat) : Rat := (referenz : Rat) * 44 / 1000

/-- Auslandszulage für einen vollen Kalendermonat in Cent, ungerundet (§ 2 Abs 1 und 2, § 12 Abs 5).
Die Prozent gelten für den Sockelbetrag, die Zuschläge gehen voll ein (§ 2 Abs 2 Z 1, 3, 4). -/
def monatExakt (a : Anspruchsart) (g : Zulagengruppe) (z : Zuschlaege) (referenz : Nat) (untaggeld : Bool) : Rat :=
  let we := werteinheit referenz
  let zu := if mitZuschlaegen a then zuschlagWE a z else 0
  (prozent a * (sockelWE g : Rat) + zu) * we - (if untaggeld && a == .einsatz then we / 8 else 0)

/-- § 13: verhältnismäßiger Teil (Lesart: Kalendertage des Anspruchs geteilt durch Kalendertage des Monats). -/
def anteil (tage monatstage : Nat) : Rat := (tage : Rat) / (monatstage : Rat)

/-- Kaufmännisch auf ganze Cent (§ 12 Abs 4: halbe Cent aufrunden). -/
def auszahlung (x : Rat) : Nat := rundeKaufmaennisch x.num.toNat x.den 1

/-- Ergebnis. `nichtGebuehrt`: kein Anspruchsgrund. `nichtModelliert`: der Monat fällt in die Zeit bis zum 30. Juni 2018 (Geltungsbeginn).
`ungueltig`: die Tage im Monat sind nicht plausibel (mehr Anspruchstage als Monatstage). -/
inductive Ergebnis where
  | betrag (cent : Nat)
  | nichtGebuehrt
  | nichtModelliert
  | ungueltig
  deriving DecidableEq, Repr

/-- Eingabe für die Auslandszulage nach § 1 bis § 13. Alle Felder sind Tatsachen oder Beträge, ohne Voreinstellung. -/
structure Lage where
  /-- § 1 Abs 1 bis 4: Anspruchsgrund; `none`: keiner. -/
  anspruch : Option Anspruchsart
  /-- § 3: Zulagengruppe. -/
  gruppe : Zulagengruppe
  /-- § 4 bis § 10: Zuschläge. -/
  zuschlaege : Zuschlaege
  /-- § 2 Abs 3: Referenzbetrag nach § 3 Abs 4 GehG in Cent. -/
  referenz : Nat
  /-- § 12 Abs 5: Taggeld oder Urlaubsgeld der Vereinten Nationen. -/
  untaggeld : Bool
  /-- § 13: Kalendertage des Anspruchs im Monat. -/
  tageAnspruch : Nat
  /-- § 13: Kalendertage des Monats. -/
  tageMonat : Nat
  /-- Stichtag: der Monat, für den der Betrag berechnet wird (Fassung, siehe Geltungsbeginn). -/
  stichtag : Datum

/-- Auslandszulage nach dem Stichtag und den Tatsachen (§ 1 bis § 13). -/
def ergebnis (l : Lage) : Ergebnis :=
  if Datum.lt l.stichtag ⟨2018, 7, 1⟩ then .nichtModelliert
  else match l.anspruch with
    | none => .nichtGebuehrt
    | some a =>
      if l.tageMonat == 0 || l.tageAnspruch > l.tageMonat then .ungueltig
      else .betrag (auszahlung (anteil l.tageAnspruch l.tageMonat * monatExakt a l.gruppe l.zuschlaege l.referenz l.untaggeld))

/-- Bereitstellungsprämie (§ 27 Abs 1 und § 28) für Personen in der Auslandseinsatzbereitschaft. -/
structure Praemie where
  /-- § 28 Abs 3: Kalendertage des Anspruchs im Monat. -/
  tageAnspruch : Nat
  /-- § 28 Abs 3: Kalendertage des Monats. -/
  tageMonat : Nat
  /-- § 28 Abs 2 Z 1: Bezug einer Auslandszulage nach § 1 Abs 1 Z 1 (im ganzen Monat). -/
  auslandszulageZ1 : Bool
  /-- § 28 Abs 2 Z 2: mehr als einmonatige krankheitsbedingte Abwesenheit, nicht Dienstunfall (im ganzen Monat). -/
  krankheit : Bool
  /-- § 28 Abs 2 Z 3: Entfall der Bezüge (im ganzen Monat). -/
  entfall : Bool
  /-- Referenzbetrag nach § 3 Abs 4 GehG in Cent. -/
  referenz : Nat
  /-- Stichtag: der Monat, für den der Betrag berechnet wird (Fassung, siehe Geltungsbeginn). -/
  stichtag : Datum

/-- § 28 Abs 2: die Prämie ruht im Monat, wenn einer der drei Gründe vorliegt. -/
def ruht (p : Praemie) : Bool := p.auslandszulageZ1 || p.krankheit || p.entfall

/-- Bereitstellungsprämie nach dem Stichtag und den Tatsachen: vier Werteinheiten je Kalendermonat (§ 27 Abs 1). -/
def praemienBetrag (p : Praemie) : Ergebnis :=
  if Datum.lt p.stichtag ⟨2018, 7, 1⟩ then .nichtModelliert
  else if p.tageMonat == 0 || p.tageAnspruch > p.tageMonat then .ungueltig
  else if ruht p then .nichtGebuehrt
  else .betrag (auszahlung (anteil p.tageAnspruch p.tageMonat * (4 * werteinheit p.referenz)))

/-! ### Beispiele und Sätze -/

/-- § 2 Abs 3 mit dem Referenzbetrag ab 1. Juli 2026: eine Werteinheit sind 15 498,34 Cent (154,98 Euro). -/
theorem werteinheit_2026 : werteinheit 352235 = 1549834 / 100 := by
  with_unfolding_all decide

/-- Der Referenzbetrag aus dem Gehaltsschema ist die Eingabe dieses Moduls (§ 2 Abs 3 mit § 3 Abs 4 GehG). -/
theorem referenz_aus_gehaltsschema :
    AustrianLawLean.GehG.Gehaltsschema.referenzbetrag 335270 = 352235 :=
  AustrianLawLean.GehG.Gehaltsschema.referenzbetrag_2026.1

/-- Beispiel Z 1: Zulagengruppe 1 (13 Werteinheiten) mit Zone 2 (3 Werteinheiten) ergibt 16 Werteinheiten zu
15 498,34 Cent, also 247 973,44 Cent; ausgezahlt werden 247 973 Cent (2 479,73 Euro). -/
example : auszahlung (monatExakt .einsatz .g1 ⟨.zone2, false, none, false, none, none, none⟩ 352235 false) = 247973 := by
  with_unfolding_all decide

/-- Beispiel Z 2: Die Inlandsvorbereitung zahlt 50 % des Sockelbetrages und keine Zuschläge (§ 2 Abs 2 Z 2).
Die Zuschläge ändern den Betrag nicht, auch nicht die Zone 1 mit Klimazuschlag. -/
theorem inlandsVorbereitung_ohne_zuschlag (g : Zulagengruppe) (z : Zuschlaege) (ref : Nat) (u : Bool) :
    monatExakt .inlandsVorbereitung g z ref u = monatExakt .inlandsVorbereitung g ⟨.keine, false, none, false, none, none, none⟩ ref u := by
  simp [monatExakt, mitZuschlaegen]

/-- Beispiel Z 2 mit Zulagengruppe 1: 50 % von 13 Werteinheiten sind 6,5 Werteinheiten, also 100 739,21 Cent. -/
example : auszahlung (monatExakt .inlandsVorbereitung .g1 ⟨.zone1, true, none, false, none, none, none⟩ 352235 false) = 100739 := by
  with_unfolding_all decide

/-- § 9 Abs 8: Der Funktionszuschlag der Z 3 und 4 ist die Hälfte. Beispiel: großer Verband, Z 3 (5 Werteinheiten), Z 1 (10). -/
theorem funktion_halb_bei_z3 :
    funktionszuschlagWE .sonstigeVorbereitung .grossVerband = 5 ∧ funktionszuschlagWE .einsatz .grossVerband = 10 := by
  with_unfolding_all decide

/-- § 7 Abs 2: Die Steigerung gilt nicht bei Z 1 (anhaltende Konflikte), wohl bei Z 2 bis 6. Beispiel: 9 + 1 Werteinheiten. -/
theorem steigerung_nicht_bei_z1 :
    einsatzzuschlagWE .anhaltendeKonflikte true = 12 ∧ einsatzzuschlagWE .aufflammendeKonflikte true = 10 := by
  with_unfolding_all decide

/-- Vor dem 1. Juli 2018 liefert das Modell `nichtModelliert`, auch bei sonst gültigen Tatsachen. -/
example : ergebnis ⟨some .einsatz, .g1, ⟨.zone1, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2017, 12, 31⟩⟩
    = .nichtModelliert := by
  with_unfolding_all decide

/-- Grenze des Geltungsbeginns: am 30. Juni 2018 noch `nichtModelliert`, am 1. Juli 2018 gerechnet
(13 Werteinheiten plus 6 Werteinheiten Zone 1 zu 15 498,34 Cent: 294 468,46 Cent, ausgezahlt 294 468 Cent). -/
theorem auslandszulage_geltungsbeginn_grenze :
    ergebnis ⟨some .einsatz, .g1, ⟨.zone1, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2018, 6, 30⟩⟩
      = .nichtModelliert ∧
    ergebnis ⟨some .einsatz, .g1, ⟨.zone1, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2018, 7, 1⟩⟩
      = .betrag 294468 := by
  with_unfolding_all decide

/-- Beispiel § 13 (Lesart): 16 von 31 Tagen ergeben 16/31 des Monatsbetrags von 247 973,44 Cent, also 127 986 Cent. -/
example : ergebnis ⟨some .einsatz, .g1, ⟨.zone2, false, none, false, none, none, none⟩, 352235, false, 16, 31, ⟨2026, 1, 16⟩⟩
    = .betrag 127986 := by
  with_unfolding_all decide

/-- Die Prämie ruht bei einer Auslandszulage nach Z 1 (§ 28 Abs 2 Z 1): kein Betrag, egal welche anderen Tatsachen gelten. -/
theorem praemie_ruht_kein_betrag (p : Praemie) (h : ruht p = true) : ∀ c, praemienBetrag p ≠ .betrag c := by
  intro c
  unfold praemienBetrag
  repeat' split
  all_goals simp_all

/-- Beispiel: volle Bereitstellungsprämie im Monat (4 Werteinheiten zu 15 498,34 Cent: 61 993,36 Cent, ausgezahlt 61 993 Cent). -/
example : praemienBetrag ⟨30, 30, false, false, false, 352235, ⟨2026, 3, 1⟩⟩ = .betrag 61993 := by
  with_unfolding_all decide

/-- Beispiel § 28 Abs 3: sieben von 31 Tagen ergeben 7/31 der Prämie: 433 953,52 / 31 = 13 998,50 Cent, ab der Hälfte
aufgerundet 13 999 Cent. -/
example : praemienBetrag ⟨7, 31, false, false, false, 352235, ⟨2026, 3, 1⟩⟩ = .betrag 13999 := by
  with_unfolding_all decide

end AustrianLawLean.AZHG.Auslandszulage

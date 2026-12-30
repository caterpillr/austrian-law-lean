import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Rundung
import AustrianLawLean.GehG.Gehaltsschema

/-!
# Bund: Auslandszulagen- und -hilfeleistungsgesetz (Gesetzesnummer `10001585`): Auslandszulage und Bereitstellungsprämie

@nicht-modelliert p1/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Ausschluss der Nebengebühren und der Reisegebührenvorschrift
@nicht-modelliert p1/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Ausschluss bei Z 4
@nicht-modelliert p1/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): pauschalierte Nebengebühren
@nicht-modelliert p1/abs5: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Abfuhr von Zuwendungen Dritter
@nicht-modelliert p1/abs6: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Ausnahmen davon und Verzicht
@nicht-modelliert p3/abs1/satz1: die Zulagengruppe ist Eingabe
@nicht-modelliert p3/abs1/satz2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Einreihung bei niedrigerer Gruppe
@nicht-modelliert p3/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Tabelle der Verwendungsgruppen
@nicht-modelliert p4: Arten der Zuschläge; die Höhe rechnen die §§ 5 bis 10
@nicht-modelliert p6: Klimazuschlag als Eingabe `klima`; die Werteinheiten stecken in `zuschlagWE`
@nicht-modelliert p7/abs3: mehrere Voraussetzungen: Eingabe ist die höchste Einsatzlage
@nicht-modelliert p8/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Höchstdauer der Anlaufphase; Eingabe `ersteinsatz`
@nicht-modelliert p9/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Erhöhung für Vorgesetzte
@nicht-modelliert p9/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): weitere Funktionen
@nicht-modelliert p9/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): höchste Funktion
@nicht-modelliert p9/abs5: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Beobachtertätigkeit
@nicht-modelliert p9/abs6: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Vorgesetzte eines Kontingents
@nicht-modelliert p9/abs7: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Stellvertretung minus zwei Werteinheiten
@nicht-modelliert p12/abs1: monatliche Auszahlung im Nachhinein, kein Tag bestimmt
@nicht-modelliert p12/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Einkommensteuerfreiheit
@nicht-modelliert p12/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): unpfändbare Teile
@nicht-modelliert p27/abs2: monatliche Auszahlung
@nicht-modelliert p27/abs3: Pfändbarkeit nach der Exekutionsordnung
@nicht-modelliert p27/abs4/satz2: Anmerkung im Text
@nicht-modelliert p28/abs1: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Beginn des Anspruchs
@nicht-modelliert p28/abs3/satz2: Anmerkung im Text

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 30. Dezember 2026 (`GF_10001585`). Dokumentnummern: § 1 `NOR40134217` (seit 29. 12. 2011),
§ 2 `NOR40172080` (seit 30. 6. 2015), § 3 `NOR40189304` (seit 1. 1. 2017), § 4 `NOR40134218` (seit 29. 12. 2011),
§ 5 `NOR12017513` und § 6 `NOR12017514` (seit 1. 4. 1999), § 7 `NOR40205829` (seit 1. 7. 2018), § 8 `NOR40134220`
(seit 29. 12. 2011), § 9 `NOR40134221` (seit 29. 12. 2011), § 10 `NOR40185839` (seit 1. 1. 2016), § 12 `NOR40134223` (seit 29. 12. 2011),
§ 13 `NOR40048823` (seit 1. 1. 2005), § 27 `NOR40061727` (seit 1. 1. 2005), § 28 `NOR40134225` (seit 29. 12. 2011).

## Geltungsbeginn

Das Modell rechnet nur Entsendungen, deren Stichtag am oder nach dem 1. Juli 2018 liegt. Von diesem Tag an gilt § 7 in der
jetzigen Fassung (Dienstrechts-Novelle 2018, § 32 Abs 19 Z 2); alle anderen modellierten Stellen gelten seit dem 1. Jänner 2017
oder früher. Vor dem 1. Juli 2018 liefert das Modell `nichtModelliert`.
**Lesart:** Der Stichtag ist der Monat, für den der Betrag berechnet wird (Monatsersten). Für § 7 knüpft § 32 Abs 19 Z 2 nicht an den Beginn der Entsendung an; ein Monat ab Juli 2018 wird deshalb auch bei einem früheren Beginn gerechnet.
**Ausnahme, nicht gerechnet:** § 34 Abs 1 lässt für Personen, die vor dem 1. Jänner 2012 entsandt wurden, bis zum Ablauf ihrer Entsendung die bisherigen Bestimmungen weiter gelten (Verlängerungen: § 34 Abs 2). Das Modell nimmt an, dass keine solche Entsendung läuft.

Der Referenzbetrag ist Eingabe in Cent (§ 2 Abs 3: „Referenzbetrages gemäß § 3 Abs. 4 des Gehaltsgesetzes 1956“), und zwar der im
gerechneten Monat geltende Betrag (§ 31): bis 30. Juni 2026 3 409,83 Euro (340983 Cent), ab 1. Juli 2026 3 522,35 Euro (352235 Cent,
`GehG.Gehaltsschema.referenzbetrag_2026`).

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
Einsatzlage erfüllt; der verhältnismäßige Teil je Bestandteil (§ 13 Z 2: ein Zuschlag, der nur einen Teil des Monats gebührt, etwa
das Ende der Anlaufphase am 10.; das Modell hat einen Anteil für Sockelbetrag und alle Zuschläge zusammen); Entsendungen vor dem
1. Jänner 2012, die noch laufen (§ 34); § 8 Abs 2 (Dauer der Anlaufphase: Eingabe, ob der Einsatz in der Anlaufphase liegt); § 9 Abs 2 bis 7
(weitere Funktionen und Erhöhungen; nur Abs 1 und Abs 8 sind modelliert); § 11 (Unterkunfts- und Verpflegszuschlag,
Festsetzung durch Verordnung); § 14 (Vorschuss); § 15 bis § 15a (Vertragsbedienstete, Dienstverhältnis aus Anlass der
Entsendung); § 25 bis § 26 und § 29 (Auslandseinsatzbereitschaft, Pflichten, Rückerstattung); § 31a (Verjährung);
§ 32 bis § 35 (Inkrafttreten, Außerkrafttreten, Vollziehung). Die Fassungen vor dem 1. Juli 2018 rechnet das Modell nicht.

## Rechtsprechung

VwGH-Rechtssätze, abgefragt je Paragraph für §§ 1 bis 10, 12, 13 und 27 bis 29 (keine für §§ 2, 5 bis 7, 10 und 12).

* VwGH 19. 2. 2018, Ra 2015/12/0007 (ECLI:AT:VWGH:2018:RA2015120007.L01; zu § 8 Abs 2 in der Fassung 2011): Der Beginn der
  Anlaufphase fällt mit dem Beginn des Einsatzes der geschlossenen Einheit (lit a) oder der Einzelperson (lit b) im Ausland
  zusammen. Ob der gerechnete Monat in der Anlaufphase liegt, ist im Modell Teil der Eingabe `ersteinsatz`.
* VwGH 19. 2. 2018, Ra 2015/12/0007 (ECLI:AT:VWGH:2018:RA2015120007.L02; zu § 4 Z 4): Die Anlaufphase allein begründet den
  Ersteinsatzzuschlag nicht; die Erschwernisse müssen über jene hinausgehen, mit denen bei Auslandseinsätzen jedenfalls zu
  rechnen ist. Eingabe `ersteinsatz`.
* VwGH 19. 2. 2018, Ra 2015/12/0007 (ECLI:AT:VWGH:2018:RA2015120007.L03; zu §§ 4 und 8): Solange besondere Erschwernisse
  vorliegen, gebührt der Zuschlag bis zur Höchstdauer, stets in voller Höhe (Satz `ersteinsatz_volle_hoehe`).
* VwGH 4. 9. 2012, 2012/12/0024 (ECLI:AT:VWGH:2012:2012120024.X03 und .X04; zu § 9 Abs 1 in den Fassungen BGBl. I Nr. 30/2001
  und 153/2009): Die Aufzählung der Funktionen ist abschließend (taxativ), eine Erweiterung durch Analogie scheidet aus. `Funktion`
  ist eine abgeschlossene Liste der Ziffern des § 9 Abs 1.
* VwGH 30. 5. 2017, Ra 2017/12/0031 (ECLI:AT:VWGH:2017:RA2017120031.L01; zu § 1 Abs 1 und § 13 Z 1, über § 4 Abs 4 AuslEG 2001):
  Außerhalb der Entsendung und der Vor- und Nachbereitungszeit besteht kein Anspruch.
* VwGH 30. 5. 2017, Ra 2017/12/0031 (ECLI:AT:VWGH:2017:RA2017120031.L02; zu § 3 Abs 1): Maßgeblich ist die tatsächliche
  Verwendung im Ausland, nicht ein fiktiver Arbeitsplatz, den jemand im Einsatz gehabt hätte. Eingabe `gruppe`.
* VwGH 14. 10. 2013, 2013/12/0068 (ECLI:AT:VWGH:2013:2013120068.X01; zu § 3 Abs 1 und 2): Welche Aufgaben der Arbeitsplatz stellt,
  ist zuerst als Tatsachenfrage mit einem Sachverständigen zu klären. Nicht modelliert (Eingabe `gruppe`).
* Zu § 1 Abs 2 bis 6 (Nebengebühren, Zuwendungen Dritter) und zu §§ 25 bis 29 (Rückerstattung der Bereitstellungsprämie) gibt es
  weitere Rechtssätze; diese Teile sind nicht modelliert. Darunter VwGH 9. 12. 2020, Ro 2020/12/0003
  (ECLI:AT:VWGH:2020:RO2020120003.J01 und .J02; zu § 29 und § 31a): Die Rückerstattung richtet sich nach § 29 Abs 1, nicht nach
  § 29 Abs 2; § 31a Abs 2 erfasst sie nicht.

## Befunde

* Bei Z 2 hängt der Betrag nicht von den Zuschlag-Eingaben ab, weil § 2 Abs 2 Z 2 keine Zuschläge vorsieht
  (Satz `inlandsVorbereitung_ohne_zuschlag`).
* Die Werteinheit ist für den Referenzbetrag ab 1. Juli 2026 15 498,34 Cent (`werteinheit_2026`); der Referenzbetrag kommt aus dem
  Gehaltsschema (`referenz_aus_gehaltsschema`).
* Der Funktionszuschlag der Z 3 und 4 ist halb so hoch wie bei Z 1 (`funktion_halb_bei_z3`); die Steigerung des Einsatzzuschlages
  gilt nicht in der Einsatzlage des § 7 Abs 1 Z 1 (`steigerung_nicht_bei_z1`; nicht gemeint ist die Entsendung nach § 1 Abs 1 Z 1).
* Die Prämie ruht bei jedem der drei Gründe des § 28 Abs 2 und zahlt dann keinen Betrag (`praemie_ruht_kein_betrag`).
* Die Ergebnisse vor dem 1. Juli 2018 sind `nichtModelliert`, nicht „nein“ (Beispiel mit dem 31. 12. 2017).
-/

-- Modultabelle: §§ 1 bis 13, 27 und 28 AZHG, VwGH Ra 2015/12/0007 | `ersteinsatz_volle_hoehe`, `auslandszulage_geltungsbeginn_grenze`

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

/-- § 2 Abs 2: Prozentsatz des Sockelbetrages je Anspruchsart.
    @key p2/abs2/satz1 @key p2/abs2/z1 @key p2/abs2/z2 @key p2/abs2/z3 @key p2/abs2/z4 -/
def prozent : Anspruchsart → Rat
  | .einsatz => 1
  | .inlandsVorbereitung => 1 / 2
  | .sonstigeVorbereitung => 3 / 4
  | .uebung => 2 / 5

/-- § 2 Abs 2: Zuschläge gebühren bei Z 1, 3 und 4, nicht bei Z 2. -/
def mitZuschlaegen : Anspruchsart → Bool
  | .inlandsVorbereitung => false
  | _ => true

/-- Zulagengruppe nach § 3 Abs 1 und 2 (Einreihung nach der tatsächlichen Verwendung im Ausland). Eingabe ist die Gruppe, die
schon nach § 3 Abs 1 Satz 2 bestimmt ist (gegebenenfalls die nächstniedrigere). -/
inductive Zulagengruppe where
  | g1
  | g2
  | g3
  | g4
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Sockelbetrag in Werteinheiten je Zulagengruppe (13, 16, 21, 26).
    @key p3/abs3 -/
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

/-- § 5: Zonenzuschlag in Werteinheiten (Zone 1: 6, Zone 2: 3, Zone 3: 2).
    @key p5 -/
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

/-- § 7 Abs 1: Einsatzzuschlag in Werteinheiten (12, 9, 6, 5, 3, 2).
    @key p7/abs1 -/
def einsatzWE : Einsatzlage → Nat
  | .anhaltendeKonflikte => 12
  | .aufflammendeKonflikte => 9
  | .anschlaege => 6
  | .latenteBedrohung => 5
  | .katastrophenhilfe => 3
  | .humanitaer => 2

/-- § 7 Abs 2: Bei gesteigerter Gewalt gegen die entsandten Personen erhöht sich der Zuschlag um eine Werteinheit,
aber nur in den Fällen des § 7 Abs 1 Z 2 bis 6 (in der Einsatzlage des § 7 Abs 1 Z 1 bleibt er).
    @key p7/abs2 -/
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

/-- § 8 Abs 1 in Werteinheiten.
    @key p8/abs1 -/
def ersteinsatzWE : Einsatzzweck → Rat
  | .friedenssicherung => 3
  | .katastrophenhilfe => 3 / 2

/-- § 10: Gefahrenzuschlag je Person (Eingabe: eine Kategorie). Die Eingabe setzt voraus, dass die Person „überwiegend und
unmittelbar“ mit der Aufgabe (oder, Z 1 bis 2, mit ihrer Überwachung) beauftragt ist; bei Spezialaufklärung (Z 5) zusätzlich eine
außergewöhnliche Gefährdung für Leib und Leben und keine Abgeltung schon durch § 1 Abs 4. -/
inductive Gefahr where
  | sprengmittel
  | radiologischChemisch
  | suchRettung
  | seuche
  | spezialaufklaerung
  | militaerpolizei
  deriving DecidableEq, Repr

/-- § 10 in Werteinheiten (5, 3, 3, 4, 4, 2).
    @key p10 -/
def gefahrWE : Gefahr → Nat
  | .sprengmittel => 5
  | .radiologischChemisch => 3
  | .suchRettung => 3
  | .seuche => 4
  | .spezialaufklaerung => 4
  | .militaerpolizei => 2

/-- § 9 Abs 1: Funktion nach der Liste der Ziffern 1 bis 8, nur bei dauernder Tätigkeit. Stellvertretung (Abs 7, zwei
Werteinheiten weniger), die Erhöhung nach Abs 2 und die Funktionen der Abs 3, 5 und 6 sind nicht eingebbar. -/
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

/-- § 9 Abs 1 in Werteinheiten (10, 8, 6, 4, 3, 2, 2, 3).
    @key p9/abs1 -/
def funktionWE : Funktion → Nat
  | .grossVerband => 10
  | .kleinVerband => 8
  | .kompanie => 6
  | .zug => 4
  | .halbzug => 3
  | .gruppe => 2
  | .kommandogruppe => 2
  | .administrator => 3

/-- § 9 Abs 8: Bei Entsendung nach Z 3 und 4 gebührt der Funktionszuschlag in halber Höhe.
    @key p9/abs8 -/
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
  /-- § 8 Abs 1: Ersteinsatz, nur wenn der Einsatz in der Anlaufphase liegt (§ 8 Abs 2: Dauer ist Eingabe); die besonderen Erschwernisse nach § 4 Z 4 sind Eingabe. Höchstdauer der Anlaufphase (§ 8 Abs 2), die die Eingabe einhalten muss:
  geschlossene Einheiten 6 Monate (Friedenssicherung) bzw. 3 Monate (Katastrophenhilfe), Einzelpersonen 3 Monate bzw. 1 Monat. -/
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

/-- § 2 Abs 3: Eine Werteinheit entspricht 4,4 % des Referenzbetrages, in Cent (ungerundet).
    @key p2/abs3 -/
def werteinheit (referenz : Nat) : Rat := (referenz : Rat) * 44 / 1000

/-- Auslandszulage für einen vollen Kalendermonat in Cent, ungerundet (§ 2 Abs 1 und 2, § 12 Abs 5).
Die Prozent gelten für den Sockelbetrag, die Zuschläge gehen voll ein (§ 2 Abs 2 Z 1, 3, 4).
    @key p2/abs1 @key p12/abs5 -/
def monatExakt (a : Anspruchsart) (g : Zulagengruppe) (z : Zuschlaege) (referenz : Nat) (untaggeld : Bool) : Rat :=
  let we := werteinheit referenz
  let zu := if mitZuschlaegen a then zuschlagWE a z else 0
  (prozent a * (sockelWE g : Rat) + zu) * we - (if untaggeld && a == .einsatz then we / 8 else 0)

/-- § 13: verhältnismäßiger Teil (Lesart: Kalendertage des Anspruchs geteilt durch Kalendertage des Monats).
    @key p13 -/
def anteil (tage monatstage : Nat) : Rat := (tage : Rat) / (monatstage : Rat)

/-- Kaufmännisch auf ganze Cent (§ 12 Abs 4: halbe Cent aufrunden).
    @key p12/abs4 @key p27/abs4/satz1 -/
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
  /-- § 2 Abs 3: der im gerechneten Monat geltende Referenzbetrag nach § 3 Abs 4 GehG in Cent. -/
  referenz : Nat
  /-- § 12 Abs 5: Taggeld oder Urlaubsgeld der Vereinten Nationen gemäß § 1 Abs 6 Z 2, also höchstens eine Werteinheit. -/
  untaggeld : Bool
  /-- § 13: Kalendertage des Anspruchs im Monat. Ein Anteil für alle Bestandteile; § 13 Z 2 je Zuschlag ist nicht abbildbar. -/
  tageAnspruch : Nat
  /-- § 13: Kalendertage des Monats. -/
  tageMonat : Nat
  /-- Stichtag: der Monat, für den der Betrag berechnet wird (Fassung, siehe Geltungsbeginn). -/
  stichtag : Datum

/-- Auslandszulage nach dem Stichtag und den Tatsachen (§ 1 bis § 13).
    @key p1/abs1 -/
def ergebnis (l : Lage) : Ergebnis :=
  if Datum.lt l.stichtag ⟨2018, 7, 1⟩ then .nichtModelliert
  else match l.anspruch with
    | none => .nichtGebuehrt
    | some a =>
      if l.tageMonat == 0 || l.tageAnspruch > l.tageMonat then .ungueltig
      else .betrag (auszahlung (anteil l.tageAnspruch l.tageMonat * monatExakt a l.gruppe l.zuschlaege l.referenz l.untaggeld))

/-- Bereitstellungsprämie (§ 27 Abs 1 und § 28). Annahme: Die Person ist in den Tagen des Anspruchs in der
Auslandseinsatzbereitschaft (§ 25, § 28 Abs 1); dafür gibt es keine Eingabe. Ruht die Prämie nur einen Teil des Monats (§ 28
Abs 2: „für die Dauer“), stehen die Felder auf `false` und `tageAnspruch` zählt nur die übrigen Tage. -/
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
  /-- Der im gerechneten Monat geltende Referenzbetrag nach § 3 Abs 4 GehG in Cent. -/
  referenz : Nat
  /-- Stichtag: der Monat, für den der Betrag berechnet wird (Fassung, siehe Geltungsbeginn). -/
  stichtag : Datum

/-- § 28 Abs 2: die Prämie ruht im ganzen Monat, wenn einer der drei Gründe den ganzen Monat vorliegt.
    @key p28/abs2 -/
def ruht (p : Praemie) : Bool := p.auslandszulageZ1 || p.krankheit || p.entfall

/-- Bereitstellungsprämie nach dem Stichtag und den Tatsachen: vier Werteinheiten je Kalendermonat (§ 27 Abs 1).
    @key p27/abs1 @key p28/abs3/satz1 -/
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

/-- Ausgewiesen (folgt aus der Definition). Beispiel Z 2: Die Inlandsvorbereitung zahlt 50 % des Sockelbetrages und keine Zuschläge (§ 2 Abs 2 Z 2).
Die Zuschläge ändern den Betrag nicht, auch nicht die Zone 1 mit Klimazuschlag. -/
theorem inlandsVorbereitung_ohne_zuschlag (g : Zulagengruppe) (z : Zuschlaege) (ref : Nat) (u : Bool) :
    monatExakt .inlandsVorbereitung g z ref u = monatExakt .inlandsVorbereitung g ⟨.keine, false, none, false, none, none, none⟩ ref u := by
  simp [monatExakt, mitZuschlaegen]

/-- Beispiel Z 2 mit Zulagengruppe 1: 50 % von 13 Werteinheiten sind 6,5 Werteinheiten, also 100 739,21 Cent. -/
example : auszahlung (monatExakt .inlandsVorbereitung .g1 ⟨.zone1, true, none, false, none, none, none⟩ 352235 false) = 100739 := by
  with_unfolding_all decide

/-- Ausgewiesen (folgt aus der Definition). § 9 Abs 8: Der Funktionszuschlag der Z 3 und 4 ist die Hälfte. Beispiel: großer Verband, Z 3 (5 Werteinheiten), Z 1 (10). -/
theorem funktion_halb_bei_z3 :
    funktionszuschlagWE .sonstigeVorbereitung .grossVerband = 5 ∧ funktionszuschlagWE .einsatz .grossVerband = 10 := by
  with_unfolding_all decide

/-- Ausgewiesen (folgt aus der Definition). § 7 Abs 2: Die Steigerung gilt nicht bei § 7 Abs 1 Z 1 (anhaltende Konflikte), wohl bei Z 2 bis 6. Beispiel: 9 + 1 Werteinheiten. -/
theorem steigerung_nicht_bei_z1 :
    einsatzzuschlagWE .anhaltendeKonflikte true = 12 ∧ einsatzzuschlagWE .aufflammendeKonflikte true = 10 := by
  with_unfolding_all decide

/-- Vor dem 1. Juli 2018 liefert das Modell `nichtModelliert`, auch bei sonst gültigen Tatsachen. -/
example : ergebnis ⟨some .einsatz, .g1, ⟨.zone1, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2017, 12, 31⟩⟩
    = .nichtModelliert := by
  with_unfolding_all decide

/-- Grenze des Geltungsbeginns: am 30. Juni 2018 noch `nichtModelliert`, am 1. Juli 2018 nicht mehr. Der Referenzbetrag ist
hier nur ein Platzhalter (der Wert ab Juli 2026); ein Betrag für 2018 bräuchte den damals geltenden. -/
theorem auslandszulage_geltungsbeginn_grenze :
    ergebnis ⟨some .einsatz, .g1, ⟨.zone1, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2018, 6, 30⟩⟩
      = .nichtModelliert ∧
    ergebnis ⟨some .einsatz, .g1, ⟨.zone1, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2018, 7, 1⟩⟩
      ≠ .nichtModelliert := by
  with_unfolding_all decide

/-- Beispiel § 13 (Lesart): 16 von 31 Tagen im Juli 2026 ergeben 16/31 des Monatsbetrags von 247 973,44 Cent, also 127 986 Cent. -/
example : ergebnis ⟨some .einsatz, .g1, ⟨.zone2, false, none, false, none, none, none⟩, 352235, false, 16, 31, ⟨2026, 7, 16⟩⟩
    = .betrag 127986 := by
  with_unfolding_all decide

/-- Rechtsprechungssatz (VwGH 19. 2. 2018, Ra 2015/12/0007, ECLI:AT:VWGH:2018:RA2015120007.L03): Liegt der Ersteinsatz vor, kommt
der Wert des § 8 Abs 1 bei einem Einsatz ungekürzt zu den übrigen Zuschlägen hinzu, was immer sonst gebührt. -/
theorem ersteinsatz_volle_hoehe (z : Zuschlaege) (e : Einsatzzweck) :
    zuschlagWE .einsatz { z with ersteinsatz := some e }
      = zuschlagWE .einsatz { z with ersteinsatz := none } + ersteinsatzWE e := by
  simp only [zuschlagWE, beq_self_eq_true, ite_true, Rat.add_zero]
  ac_rfl

/-- § 8 Abs 1 und § 10: die Werte aller Kategorien in Werteinheiten. -/
example : [Einsatzzweck.friedenssicherung, .katastrophenhilfe].map ersteinsatzWE = [3, 3 / 2] ∧
    [Gefahr.sprengmittel, .radiologischChemisch, .suchRettung, .seuche, .spezialaufklaerung, .militaerpolizei].map gefahrWE
      = [5, 3, 3, 4, 4, 2] := by
  with_unfolding_all decide

/-- Z 1, Zulagengruppe 4, alle Zuschläge: 26 + 2 (Zone 3) + 2 (Klima) + 7 (§ 7 Abs 1 Z 3 mit Steigerung) + 1,5 (Ersteinsatz)
+ 3 (Administrator) + 4 (Seuche) = 45,5 Werteinheiten. -/
example : ergebnis ⟨some .einsatz, .g4, ⟨.zone3, true, some .anschlaege, true, some .katastrophenhilfe, some .administrator, some .seuche⟩,
    352235, false, 31, 31, ⟨2026, 10, 1⟩⟩ = .betrag 705174 := by
  with_unfolding_all decide

/-- Z 4 mit allen Eingaben: nur Zone (3) und halber Funktionszuschlag (2) gehen ein, dazu 40 % von 13 Werteinheiten. -/
example : ergebnis ⟨some .uebung, .g1, ⟨.zone2, true, some .anhaltendeKonflikte, true, some .friedenssicherung, some .zug, some .sprengmittel⟩,
    352235, false, 31, 31, ⟨2026, 10, 1⟩⟩ = .betrag 158083 := by
  with_unfolding_all decide

/-- Z 3, Zulagengruppe 3: 75 % von 21, Zone 3 (2) und halber Kompanie-Funktionszuschlag (3) sind 20,75 Werteinheiten. -/
example : ergebnis ⟨some .sonstigeVorbereitung, .g3, ⟨.zone3, false, none, false, none, some .kompanie, none⟩,
    352235, false, 31, 31, ⟨2026, 10, 1⟩⟩ = .betrag 321591 := by
  with_unfolding_all decide

/-- § 12 Abs 5 bei Zulagengruppe 2: Z 1 mit UN-Taggeld 16 − 1/8 Werteinheiten, Z 2 mit derselben Eingabe ungekürzt 8. -/
example : ergebnis ⟨some .einsatz, .g2, ⟨.keine, false, none, false, none, none, none⟩, 352235, true, 31, 31, ⟨2026, 10, 1⟩⟩
      = .betrag 246036 ∧
    ergebnis ⟨some .inlandsVorbereitung, .g2, ⟨.keine, false, none, false, none, none, none⟩, 352235, true, 31, 31, ⟨2026, 10, 1⟩⟩
      = .betrag 123987 := by
  with_unfolding_all decide

/-- Ohne Anspruchsgrund `nichtGebuehrt`; mit mehr Anspruchstagen als Monatstagen `ungueltig`. -/
example : ergebnis ⟨none, .g1, ⟨.keine, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2026, 10, 1⟩⟩
      = .nichtGebuehrt ∧
    ergebnis ⟨some .einsatz, .g1, ⟨.keine, false, none, false, none, none, none⟩, 352235, false, 32, 31, ⟨2026, 10, 1⟩⟩
      = .ungueltig := by
  with_unfolding_all decide

/-- § 28 Abs 2 Z 2 und 3: Krankheit und Entfall der Bezüge stellen die Prämie ein. -/
example : praemienBetrag ⟨31, 31, false, true, false, 352235, ⟨2026, 10, 1⟩⟩ = .nichtGebuehrt ∧
    praemienBetrag ⟨31, 31, false, false, true, 352235, ⟨2026, 10, 1⟩⟩ = .nichtGebuehrt := by
  with_unfolding_all decide

/-- Ausgewiesen (folgt aus der Definition). Die Prämie ruht bei einer Auslandszulage nach Z 1 (§ 28 Abs 2 Z 1): kein Betrag, egal welche anderen Tatsachen gelten. -/
theorem praemie_ruht_kein_betrag (p : Praemie) (h : ruht p = true) : ∀ c, praemienBetrag p ≠ .betrag c := by
  intro c
  unfold praemienBetrag
  repeat' split
  all_goals simp_all

/-- Beispiel: volle Bereitstellungsprämie im Monat (4 Werteinheiten zu 15 498,34 Cent: 61 993,36 Cent, ausgezahlt 61 993 Cent). -/
example : praemienBetrag ⟨30, 30, false, false, false, 352235, ⟨2026, 9, 1⟩⟩ = .betrag 61993 := by
  with_unfolding_all decide

/-- Beispiel § 28 Abs 3: sieben von 31 Tagen ergeben 7/31 der Prämie: 433 953,52 / 31 = 13 998,50 Cent, ab der Hälfte
aufgerundet 13 999 Cent. -/
example : praemienBetrag ⟨7, 31, false, false, false, 352235, ⟨2026, 7, 1⟩⟩ = .betrag 13999 := by
  with_unfolding_all decide

end AustrianLawLean.AZHG.Auslandszulage

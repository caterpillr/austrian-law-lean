import AustrianLawLean.BSVG.Beitrag
import AustrianLawLean.GSVG.BeitraegeWeitere
import AustrianLawLean.GSVG.BeitraegeBesondere

/-!
# BSVG: Zusatz-, Teil-, Weiter- und Selbstversicherungsbeiträge, Gutschrift, Betriebsbeitrag (§§ 24 bis 31e)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 24b (`NOR40211466`), § 24d
(`NOR40200488`), § 24e (`NOR40182395`), § 24f (`NOR40244698`), § 25 (`NOR40125262`), § 26 (`NOR40269485`), § 26a
(`NOR40178513`), § 27 (`NOR40174417`), § 27a (`NOR40125263`), § 28 (`NOR40110651`), § 29 (`NOR40006042`), § 30
(`NOR40217519`), § 31
(`NOR40125264`), § 31e (`NOR40006046`). Die Sätze der §§ 24 und 30 stehen in `BSVG.Beitrag`. *BGBl. I Nr. 146/2026* ändert nur § 24 Abs 6.
Wo das BSVG den Text des GSVG wiederholt, rufen die Funktionen die GSVG-Regeln auf.

Zitate:
* **§ 24b Abs 1 BSVG:** „ein Zusatzbeitrag im Ausmaß von 3,4% der für den Versicherten (die Versicherte) heranzuziehenden
  Beitragsgrundlage (Pension)“; „Der Zusatzbeitrag entfällt zur Gänze auf den (die) Versicherte(n).“
* **§ 24b Abs 3 Z 2 BSVG:** „wenn und solange sich der (die) Angehörige, mit Ausnahme solcher nach § 78 Abs. 7, der Erziehung
  eines oder mehrerer im gemeinsamen Haushalt lebender Kinder nach § 78 Abs. 4 erster Satz widmet oder durch mindestens vier
  Jahre hindurch der Kindererziehung gewidmet hat“.
* **§ 24f Abs 1 Z 2 BSVG:** „deren Beitragsgrundlage in der Krankenversicherung am 15. Jänner des laufenden Kalenderjahres
  2 900,00 Euro nicht übersteigt.“
* **§ 26 Abs 1 BSVG:** „ein Betrag von 6% einzubehalten“; Abs 2: „387% der gemäß Abs. 1 einbehaltenen Beträge“.
* **§ 419 Abs 6 BSVG** (`NOR40280825`): „an die Stelle des Prozentsatzes von 387 der Prozentsatz von 357 tritt.“
* **§ 29 Abs 2 BSVG:** „spätestens am 31. Dezember des Jahres einzuzahlen, für das sie gelten.“
* **§ 30 Abs 2 Satz 3 BSVG:** „Diese Vermutung gilt bis zu dem Ersten des Kalendermonates, in dem der Eigentümer nachweist, daß
  der ihm gehörige Betrieb (die ihm gehörige Fläche) durch eine andere Person (andere Personen) bewirtschaftet wird (werden).“

## Rechtsprechung

VwGH-Rechtssätze abgefragt am 31. Dezember 2026 für „BSVG §24b“ (1 Treffer, gelesen): VwGH 7. 9. 2005, 2003/08/0125,
betrifft nur die Ausnahme von der Krankenversicherung nach § 277 Abs 5, nicht den Zusatzbeitrag. Zu § 30 Abs 2 VwGH 21. 3.
1995, 94/08/0273 (`ECLI:AT:VWGH:1995:1994080273.X08`): Den Eigentümer treffe die Pflicht, »konkrete Behauptungen aufzustellen und dafür, nämlich für die Bewirtschaftung auf Rechnung und Gefahr einer anderen Person, geeignete Beweisanbote zu machen«. Gefunden unter „BSVG §39“. Sonst nicht abgefragt; Justiz, VfGH, BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zu § 27 Abs 4:** Ob der ‚für die Pflichtversicherten geltende Beitragssatz‘ der volle von 7,65 Prozent oder der Anteil
der Versicherten von 6,8 Prozent ist, sagt der Text nicht; `GSVG.BeitraegeWeitere.weiterKvBeitrag` gibt beide.

## Befunde

* **Zusatzbeitrag 3,4 Prozent, für Kinder und Kindererziehende keiner (`zusatz_befreiung`).**
* **Gutschrift von Krankenversicherungsbeiträgen 2022 ff.: 90 bis 315 Euro je nach Grundlage (`gutschrift_stufen`).**

## Annahmen

(1) Beträge in Cent, Sätze in Teilen von hundert oder tausend ohne Rundung, wo der Text keine nennt. (2) „Über 10 % bis 20 %“
ist eine Steigerung über 1000 bis einschließlich 2000 Basispunkte. (3) Bei § 30 Abs 2 ist der Erste des Monats des Nachweises
offen. (4) Der Richtsatz des § 141 Abs 1 lit a sublit aa (2026: 2 064,12, 2027: 2 132,24 Euro) ist derselbe wie im GSVG
(`GSVG.BeitraegeBesondere.richtsatz`, BGBl. II Nr. 386/2026). (5) § 24d tritt mit Ablauf des 31. Dezember 2026 außer Kraft.

Mutationstest: 288 Mutanten, 274 gültig, 271 getötet. Die drei Überlebenden vertauschen Summanden oder Faktoren und sind
gleichwertig.

## Nicht modelliert

@nicht-modelliert p24/abs1/s1: Bevorschussung des Bundesanteils durch den Bund, ohne Folge für die Versicherten
@nicht-modelliert p24/abs2/s1: Bevorschussung des Bundesanteils durch den Bund, ohne Folge für die Versicherten
@nicht-modelliert p24/abs4/satz1: Nach dem Tod wird derselbe Beitrag weitergeleistet, ohne eigene Rechnung
@nicht-modelliert p24/abs4/satz2: Folge aus Satz 1 für die weiterhin als versichert Geltenden, ohne eigene Rechnung
@nicht-modelliert p24f/abs5/satz1: Prüfzeitpunkt 1. Juni ohne Rechenfolge, geprüft wird die eingegebene Lage zum 15. Jänner
@nicht-modelliert p24f/abs5/satz2: Spätere Änderungen lassen die Gutschrift unberührt, die Funktion nimmt keine spätere Lage
@nicht-modelliert p30/abs4/satz6: Eine Nachsicht der Grundsteuer lässt die Beiträge unberührt, keine Eingabe dafür
@nicht-modelliert p24/abs4/satz3: Die Erhöhung des Bundesanteils auf 22,8 % rechnet `BSVG.Beitrag.pvBundKind`; die Anwendung auf Abs 4 ist Verweis
@nicht-modelliert p24b/abs2/satz1: Verweis auf die Vorschriften der Pflichtbeiträge in der Krankenversicherung
@nicht-modelliert p24b/abs3/satz1: Einleitung der Z 1 bis 3
@nicht-modelliert p24b/abs3/z3/satz2: Anmerkung zur aufgehobenen Z 4
@nicht-modelliert p24d/abs1/satz1: Grundsatz der Rückerstattung, die Voraussetzungen stehen in `rueckerstattungsfaktorZehntel`
@nicht-modelliert p24d/abs3: Berichtspflicht an den Vorstand
@nicht-modelliert p24e/t1/satz1: Der Satz 22,8 % rechnet `teilBeitragPv`, dieser Teilsatz gehört dazu
@nicht-modelliert p24f/abs3/satz1: Einleitung der Z 1 bis 21
@nicht-modelliert p24f/abs4: Ersatz der Aufwendungen durch den Bund, ohne Folge für die Versicherten
@nicht-modelliert p26a/abs1/satz1: Einleitung der Aufzählung der Verordnungen und Abkommen
@nicht-modelliert p26a/abs2/satz1: Ermittlung durch den Träger
@nicht-modelliert p26a/abs2/satz2: Feststellungen des Trägers zu Höhe, Bestandteilen und Stelle
@nicht-modelliert p26a/abs2/satz3: Bescheid auf Antrag, Verfahren nach dem ASVG
@nicht-modelliert p26a/abs5/satz3: Verweis auf die Vorschriften der Pflichtbeiträge
@nicht-modelliert p27/abs2/satz1: Einleitung der Z 1 bis 3
@nicht-modelliert p27/abs3/satz1: Unterhaltsverpflichtungen sind bei der wertenden Prüfung zu berücksichtigen, die Eingabe ist
@nicht-modelliert p27/abs3/satz2: Einleitung der Z 1 und 2
@nicht-modelliert p28/abs1/satz2: Vorläufige Grundlagen gelten als endgültige, die Summe des Vorjahres ist Eingabe
@nicht-modelliert p28/abs6/satz3: Anmerkung zum aufgehobenen Abs 7
@nicht-modelliert p29/abs1: Die gewählte Höhe ist Eingabe, die Obergrenze rechnet `GSVG.BeitraegeWeitere.hoeherversicherungZulaessig`
@nicht-modelliert p30/abs3/satz1: Einleitung der Z 1 und 2
@nicht-modelliert p30/abs4/satz1: Zuständigkeit des Finanzamtes Österreich
@nicht-modelliert p30/abs4/satz2: Verweis auf die abgabenrechtlichen Bestimmungen
@nicht-modelliert p30/abs4/satz5: Die Fälligkeit richtet sich nach dem Grundsteuergesetz, das nicht modelliert ist
@nicht-modelliert p30/abs6/satz3: Satzungsregelung von Beitragssatz und Einziehung, Satzung nicht gelesen
@nicht-modelliert p30/abs7/satz2: Beitragssatz durch die Satzung, Satzung nicht gelesen
@nicht-modelliert p30/abs7/satz3: Anmerkung mit den Beträgen je Jahr, sie stehen in `beitragsgrundlageTag`
@nicht-modelliert p31/abs1/satz3: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p31/abs3: Bevorschussung des Bundesbeitrags an den Träger
@nicht-modelliert p31e/t1/satz1: Zuschuss für 1996 und 1997, gerechnet in `zuschuss1996`
@nicht-modelliert p31e/t1/satz2: Der Zuschuss ist höchstens der tatsächliche Aufwand, gerechnet in `zuschuss1996`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 bis 31e BSVG (Zusatzbeitrag, Rückerstattung, Gutschrift, Präsenzdienst, Pensionisten, ausländische Renten, Weiter-, Selbst- und Höherversicherung, Betriebsbeitrag), VwGH 94/08/0273 | `zusatz_befreiung`, `gutschrift_stufen`, `pensionist_sechs_prozent`, `eigentuemer_vermutung`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.BeitraegeWeitere

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 24b: Zusatzbeitrag für Angehörige -/

/-- § 24b Abs 1: 3,4 % der Grundlage (Pension) in Tausendstel Cent; die versicherte Person trägt ihn allein.
    @key p24b/abs1/satz1
    @key p24b/abs1/satz2 -/
def zusatzMal1000 (bgl : Nat) : Nat := bgl * 34

/-- § 24b Abs 2 Satz 2 und 3: Die versicherte Person zahlt selbst; bei Pensionsbeziehern wird auf Antrag von der Pension
    einbehalten. -/
inductive Einzahlung where
  | selbst
  | einbehalt
  deriving DecidableEq, Repr

/-- @key p24b/abs2/satz2
    @key p24b/abs2/satz3 -/
def zusatzEinzahlung (pensionsbezieher antragAufEinbehalt : Bool) : Einzahlung :=
  if pensionsbezieher && antragAufEinbehalt then .einbehalt else .selbst

/-- Die Angehörigen nach § 24b Abs 3. -/
structure Angehoerig where
  /-- Angehörige nach § 78 Abs 2 Z 2 bis 6, Abs 4 oder 6b (Kinder und ihnen Gleichgestellte). -/
  kindOderGleichgestellt : Bool
  /-- Angehörige nach § 78 Abs 7: Die Ausnahme der Kindererziehung gilt für sie nicht. -/
  nachAbs7 : Bool
  erziehtKinderImHaushalt : Bool
  jahreKindererziehung : Nat
  /-- Pflegegeldstufe, 0 ohne Pflegegeld. -/
  pflegestufe : Nat

/-- § 24b Abs 3: Kein Zusatzbeitrag für Kinder und Gleichgestellte, für Kindererziehende (derzeit oder mindestens vier
    Jahre, nicht § 78 Abs 7) und ab Pflegegeldstufe 3.
    @key p24b/abs3/z1
    @key p24b/abs3/z2
    @key p24b/abs3/z3/satz1 -/
def zusatzBefreit (a : Angehoerig) : Bool :=
  a.kindOderGleichgestellt || (!a.nachAbs7 && (a.erziehtKinderImHaushalt || decide (4 ≤ a.jahreKindererziehung)))
    || decide (3 ≤ a.pflegestufe)

/-- § 24b Abs 1, 3 und 4: Folge im Jahr: kein Beitrag bei Befreiung; bis zum Richtsatz hat der Träger abzusehen oder
    herabzusetzen, darüber entscheiden die Richtlinien; `none`, wenn für das Jahr kein Richtsatz vorliegt.
    @key p24b/abs4/satz1
    @key p24b/abs4/satz2 -/
def zusatzFolge (jahr : Nat) (a : Angehoerig) (nettoCent : Nat) : Option GSVG.BeitraegeBesondere.Folge :=
  if zusatzBefreit a then some .keiner
  else (GSVG.BeitraegeBesondere.richtsatz jahr).map fun r =>
    if nettoCent ≤ r then .erlassenOderHerabgesetzt else .offenNachRichtlinien

/-! ## § 24d: Rückerstattung zur Hauptfeststellung 2014/2015 (bis 31. Dezember 2026) -/

/-- Die Voraussetzungen des § 24d Abs 1. -/
structure Rueckerstattung where
  vollversichert : Bool
  bundesmittelVerfuegbar : Bool
  /-- Gesamteinheitswert zum 1. April 2018 in Euro. -/
  einheitswert : Nat
  /-- Steigerung gegenüber März 2018 in Basispunkten (1000 = 10 %). -/
  steigerung : Nat
  /-- Grundlage wegen einer Pflichtversicherung nach einem anderen Gesetz reduziert. -/
  reduziert : Bool
  option1a : Bool
  /-- Abgegebene, veräußerte oder zurückgelassene Fläche in Basispunkten der Gesamtfläche. -/
  abgegeben : Nat

/-- § 24d Abs 1 Schlussteil: Der Anspruch bleibt, solange nicht mehr als 20 % der Gesamtfläche abgegeben sind.
    @key p24d/abs1/s1 -/
def anspruchGewahrt (abgegeben : Nat) : Bool := decide (abgegeben ≤ 2000)

/-- § 24d Abs 1 und 2: Der Faktor des Erstattungsbetrages in Zehnteln (1,0 = 10) oder `none` ohne Anspruch. Der Grundbetrag
    selbst steht nicht im Text.
    @key p24d/abs1/satz2
    @key p24d/abs1/satz3
    @key p24d/abs1/z1
    @key p24d/abs1/z2
    @key p24d/abs1/z3
    @key p24d/abs1/z4
    @key p24d/abs2/satz1
    @key p24d/abs2/z1/satz1
    @key p24d/abs2/z1/lita
    @key p24d/abs2/z1/litb
    @key p24d/abs2/z1/litc
    @key p24d/abs2/z2/satz1
    @key p24d/abs2/z2/lita
    @key p24d/abs2/z2/litb
    @key p24d/abs2/z3 -/
def rueckerstattungsfaktorZehntel (r : Rueckerstattung) : Option Nat :=
  if !r.vollversichert || !r.bundesmittelVerfuegbar || decide (r.einheitswert ≤ 4400) || decide (60000 < r.einheitswert)
      || r.reduziert || r.option1a || !anspruchGewahrt r.abgegeben || decide (r.steigerung ≤ 1000) then none
  else if r.einheitswert ≤ 10900 then some (if r.steigerung ≤ 2000 then 10 else if r.steigerung ≤ 3000 then 15 else 20)
  else if r.einheitswert ≤ 21800 then some (if r.steigerung ≤ 2000 then 10 else 15)
  else some 10

/-- § 24d Abs 4: Der Zuschuss wird wie eine Beitragsentrichtung mit der Forderung gegengerechnet (Restforderung).
    @key p24d/abs4 -/
def gegenrechnung (forderung zuschuss : Nat) : Nat := forderung - zuschuss

/-! ## § 24e: Teilversicherte -/

/-- § 24e Satz 1: 22,8 % der Grundlage nach § 23a, in Zehntausendstel des Betrags.
    @key p24e/t1/satz2 -/
def teilBeitragPv (bgl : Nat) : Nat := bgl * GSVG.Beitrag.pvGesamt

/-- Wer den Beitrag der Teilversicherten trägt. -/
inductive Traeger where
  | bund
  | landesverteidigung
  /-- Zu 75 % Familienlastenausgleichsfonds, zu 25 % Bund. -/
  | flafUndBund
  deriving DecidableEq, Repr

/-- § 24e Z 1 bis 2: Träger nach der Ziffer des § 4a Abs 1; `litB` nur bei Z 1.
    @key p24e/z1
    @key p24e/z1a
    @key p24e/z2 -/
def teilTraeger (ziffer : Nat) (litB : Bool) : Option Traeger :=
  match ziffer with
  | 1 => if litB then some .landesverteidigung else some .bund
  | 2 => some .bund
  | 3 => some .bund
  | 4 => some .flafUndBund
  | 5 => some .flafUndBund
  | _ => none

/-! ## § 24f: Gutschrift -/

/-- § 24f Abs 3: Obergrenze der Stufe und Betrag, je in Cent.
    @key p24f/abs3/z1
    @key p24f/abs3/z2
    @key p24f/abs3/z3
    @key p24f/abs3/z4
    @key p24f/abs3/z5
    @key p24f/abs3/z6
    @key p24f/abs3/z7
    @key p24f/abs3/z8
    @key p24f/abs3/z9
    @key p24f/abs3/z10
    @key p24f/abs3/z11
    @key p24f/abs3/z12
    @key p24f/abs3/z13
    @key p24f/abs3/z14
    @key p24f/abs3/z15
    @key p24f/abs3/z16
    @key p24f/abs3/z17
    @key p24f/abs3/z18
    @key p24f/abs3/z19
    @key p24f/abs3/z20
    @key p24f/abs3/z21 -/
def tabelle : List (Nat × Nat) :=
  [(50000, 9000), (60000, 11000), (70000, 13000), (80000, 15000), (90000, 17000), (100000, 19000), (110000, 21000),
   (120000, 21000), (130000, 22500), (140000, 24000), (150000, 26000), (160000, 28000), (170000, 29500),
   (180000, 31500), (190000, 31000), (200000, 28000), (210000, 24500), (220000, 20000), (230000, 15500),
   (240000, 10500), (290000, 6000)]

/-- § 24f Abs 1 Z 1 und 2: Die Gutschrift je versicherter Person: Pflichtversicherung in der Krankenversicherung am 15.
    Jänner und Grundlage höchstens 2 900 Euro; sonst 0.
    @key p24f/abs1/satz1
    @key p24f/abs1/z1
    @key p24f/abs1/z2/satz1 -/
def gutschrift (versichertAm15Jaenner : Bool) (bglCent : Nat) : Nat :=
  GSVG.Beitrag.gutschrift tabelle versichertAm15Jaenner bglCent

/-- § 24f Abs 1 Z 2 Satz 2 bis 4: Maßgebliche Grundlage: ohne festgestellten Einheitswert die zuletzt endgültige, sonst
    die vorläufige; mit Einheitswert die Grundlage am Stichtag (`amStichtag`). § 33b bleibt außer Betracht.
    @key p24f/abs1/z2/satz2
    @key p24f/abs1/z2/satz3
    @key p24f/abs1/z2/satz4 -/
def massgeblicheBgl (einheitswertFestgestellt : Bool) (amStichtag : Nat) (letzteEndgueltige : Option Nat)
    (vorlaeufig : Nat) : Nat :=
  if einheitswertFestgestellt then amStichtag else letzteEndgueltige.getD vorlaeufig

/-- § 24f Abs 2: Der Anspruch steht auch den persönlich haftenden Gesellschaftern (§ 2 Abs 1 Z 1a) zu.
    @key p24f/abs2 -/
def gutschriftBerechtigt (betriebsfuehrer persoenlichHaftend : Bool) : Bool := betriebsfuehrer || persoenlichHaftend

/-- § 24f Abs 6: Gutgeschrieben wird mit der Vorschreibung für das zweite Quartal.
    @key p24f/abs6 -/
def gutschriftQuartal : Nat := 2

/-! ## § 25: Präsenz- und Ausbildungsdienst -/

/-- § 25 Abs 1 und 4: Die Beitragspflicht ruht im Präsenz- oder Ausbildungsdienst, außer für Teilversicherte nach § 8 Abs 1
    Z 1 lit e ASVG (`GSVG.BeitraegeWeitere.beitragspflichtRuht`).
    @key p25/abs1
    @key p25/abs4 -/
def beitragspflichtRuht (imDienst teilversichertLitE : Bool) : Bool :=
  GSVG.BeitraegeWeitere.beitragspflichtRuht imDienst teilversichertLitE

/-- § 25 Abs 2 und Abs 3 Satz 2: Der Bund zahlt je Angehörigen den Pauschalbetrag nach § 56a Abs 2 ASVG (Eingabe).
    @key p25/abs2
    @key p25/abs3/satz2 -/
def bundPauschale (angehoerige satz : Nat) : Nat := angehoerige * satz

/-- § 25 Abs 3 Satz 1: Zur Weiterversicherung sind im Dienst keine Beiträge zu entrichten (Cent).
    @key p25/abs3/satz1 -/
def weiterBeitragImDienst (imDienst : Bool) (beitrag : Nat) : Nat := if imDienst then 0 else beitrag

/-! ## § 26 und § 26a: Pensionisten -/

/-- Der Bezieher einer Pension oder eines Übergangsgeldes. -/
structure Pensionist where
  waisenpension : Bool
  inland : Bool
  /-- Aufenthalt in einem Staat, dessen Abkommen Sachleistungen zu Lasten der österreichischen Versicherung vorsieht, ohne
      Gegenteiliges zum Einbehalt. -/
  abkommensstaat : Bool
  /-- Nach § 5 Abs 1 oder 2 ausgenommen. -/
  ausgenommen : Bool

/-- § 26 Abs 1: Einbehalt in Basispunkten: 6 % (600), sonst 0.
    @key p26/abs1/satz1
    @key p26/abs1/satz3 -/
def einbehaltBp (p : Pensionist) : Nat :=
  if p.waisenpension || p.ausgenommen then 0 else if p.inland || p.abkommensstaat then 600 else 0

/-- § 26 Abs 1 Satz 2 und 4: Zur Pension zählen Kinderzuschüsse, Ausgleichszulagenboni, Pensionsboni und Ausgleichszulagen
    (der Verweis auf Abs 1a ist aufgehoben).
    @key p26/abs1/satz2
    @key p26/abs1/satz4 -/
def pensionsBasis (pension kinderzuschuss bonus ausgleichszulage : Nat) : Nat :=
  GSVG.BeitraegeWeitere.pensionsBasis pension kinderzuschuss bonus ausgleichszulage

/-- § 26 Abs 2 mit § 419 Abs 6: Der Träger überweist 387 % der einbehaltenen Beträge an die Krankenversicherung, in den
    Kalenderjahren 2027 bis 2031 statt dessen 357 %, in Hundertstel Cent; `none` vor 2016 (damals galten andere Sätze nach
    § 329 Abs 4). Für 2026 bis 2030 mindert § 417 den Betrag zusätzlich (`BSVG.UebergangNovellen.kuerzung417`).
    @key p26/abs2
    @key p419/abs6 -/
def ueberweisungMal100 (jahr einbehalte : Nat) : Option Nat :=
  if jahr < 2016 then none
  else if 2027 ≤ jahr ∧ jahr ≤ 2031 then some (einbehalte * 357)
  else some (einbehalte * 387)

/-- § 26a Abs 1 Satz 2: Der Krankenversicherungsbeitrag einer ausländischen Rente ist zu deren gesetzlichem Auszahltag
    fällig; er ist vom Geltungsbereich der Verordnungen oder eines Abkommens und dem Leistungsanspruch abhängig
    (`GSVG.BeitraegeWeitere.auslandsRentePflicht`).
    @key p26a/abs1/strich1
    @key p26a/abs1/strich2
    @key p26a/abs1/strich3
    @key p26a/abs1/s1/satz1 -/
def auslandsRentePflicht (vo883 vo1408 abkommenKv leistungsanspruch : Bool) : Bool :=
  GSVG.BeitraegeWeitere.auslandsRentePflicht vo883 vo1408 abkommenKv leistungsanspruch

/-- § 26a Abs 1 Satz 2.
    @key p26a/abs1/s1/satz2 -/
def auslandsBeitragFaellig (gesetzlicherAuszahltag : Datum) (vereinbart : Option Datum) : Datum :=
  GSVG.BeitraegeWeitere.auslandsBeitragFaellig gesetzlicherAuszahltag vereinbart

/-- § 26a Abs 2 Satz 4 und 5: Bei mehreren Eigenpensionen ist zuständig nach der Reihenfolge ASVG, GSVG, BSVG.
    @key p26a/abs2/satz4
    @key p26a/abs2/satz5 -/
def zustaendig (asvg gsvg bsvg : Bool) : Option Nat := GSVG.BeitraegeWeitere.zustaendig asvg gsvg bsvg

/-- § 26a Abs 3 Satz 1, Abs 4 und 5 Satz 1: Einbehalt von der inländischen Pension, Rest vorzuschreiben (außer VO 1408/71),
    ohne Pension alles.
    @key p26a/abs3/satz1
    @key p26a/abs4
    @key p26a/abs5/satz1 -/
def einhebung (inlandPension : Option Nat) (vo1408 : Bool) (beitrag : Nat) : GSVG.BeitraegeWeitere.Einhebung :=
  GSVG.BeitraegeWeitere.einhebung inlandPension vo1408 beitrag

/-- § 26a Abs 3 Satz 2 und 3: Beiträge aus Vormonaten bis 10 Euro werden einbehalten, darüber vorgeschrieben.
    @key p26a/abs3/satz2
    @key p26a/abs3/satz3 -/
def vormonate (summeCent : Nat) : GSVG.BeitraegeWeitere.Einhebung := GSVG.BeitraegeWeitere.vormonate summeCent

/-- § 26a Abs 5 Satz 2: Vorschreibung in längeren Abständen, mindestens einmal jährlich.
    @key p26a/abs5/satz2 -/
def vorschreibungsAbstandZulaessig (monate : Nat) : Bool := GSVG.BeitraegeWeitere.vorschreibungsAbstandZulaessig monate

/-! ## § 27: Weiterversicherte in der Krankenversicherung -/

/-- § 27 Abs 2 Z 1 bis 3: Wer die Herabsetzung beantragen darf: die versicherte Person oder die Ehegattin oder der
    Ehegatte, die oder der geklagt hat, wenn das Scheidungsurteil den Ausspruch des § 61 Abs 3 EheG oder § 18 Abs 3 EPG
    enthält.
    @key p27/abs2/z1
    @key p27/abs2/z2
    @key p27/abs2/z3 -/
def antragsberechtigt (versicherte klagendePartei ausspruchImUrteil : Bool) : Bool :=
  versicherte || (klagendePartei && ausspruchImUrteil)

/-- § 27 Abs 1 und 2 Schlussteil Satz 1: Die Grundlage ist die Höchstbeitragsgrundlage, auf gerechtfertigten Antrag niedriger,
    nicht unter dem Dreißigfachen des Mindestbetrags nach § 76a Abs 3 ASVG (`mind`).
    @key p27/abs1
    @key p27/abs2/s1/satz1 -/
def weiterKvBgl (hoechst mind beantragt : Nat) (antrag : Bool) (gerechtfertigt : Wertung) : Option Nat :=
  GSVG.BeitraegeWeitere.weiterKvBgl hoechst mind beantragt antrag gerechtfertigt

/-- § 27 Abs 2 Schlussteil Satz 2: Die Herabsetzung wirkt ab Beginn, wenn sie mit dem Antrag oder in der Frist des § 8 gestellt
    wird, sonst ab dem folgenden Monatsersten; bis zum Ende des nächstfolgenden Kalenderjahres.
    @key p27/abs2/s1/satz2 -/
def herabsetzungAb (beginn antragstag : Datum) (mitAntragOderInFrist : Bool) : Datum :=
  GSVG.BeitraegeWeitere.herabsetzungAb beginn antragstag mitAntragOderInFrist

/-- § 27 Abs 2 Schlussteil Satz 3 und 4: Erhöhung auf Antrag oder von Amts wegen bei Änderung der Verhältnisse, nur für die
    Zukunft.
    @key p27/abs2/s1/satz3
    @key p27/abs2/s1/satz4 -/
def erhoehteBgl (abs1Betrag neu herabgesetzt : Nat) (aenderung : Bool) (stichtag wirksam : Datum) : Nat :=
  GSVG.BeitraegeWeitere.erhoehteBgl abs1Betrag neu herabgesetzt aenderung stichtag wirksam

/-- § 27 Abs 3 Z 1 und 2: Ohne Nachweis des Einkommens des Unterhaltspflichtigen: in der Ehe keine Herabsetzung gerechtfertigt,
    danach 25 % der Höchstbeitragsgrundlage als Unterhalt.
    @key p27/abs3/z1
    @key p27/abs3/z2 -/
def unterhaltAnzunehmen (eheBesteht : Bool) (hbgMonat : Nat) : Option Nat :=
  GSVG.BeitraegeWeitere.unterhaltAnzunehmen eheBesteht hbgMonat

/-- § 27 Abs 3 Schlussteil: Ist der Unterhalt uneinbringlich oder aussichtslos, zählt ein Vierzehntel der jährlich tatsächlich
    zufließenden Leistung (Zähler, Nenner).
    @key p27/abs3/s1 -/
def unterhaltZurechnung (uneinbringlichOderAussichtslos : Bool) (jaehrlichTatsaechlich : Nat) : Option (Nat × Nat) :=
  GSVG.BeitraegeWeitere.unterhaltZurechnungMal14 uneinbringlichOderAussichtslos jaehrlichTatsaechlich

/-- § 27 Abs 4: Beitrag mit dem Beitragssatz der Pflichtversicherten; beide Lesarten.
    @key p27/abs4 -/
def weiterKvBeitrag (bgl : Nat) : GSVG.BeitraegeWeitere.Satz30 := GSVG.BeitraegeWeitere.weiterKvBeitrag bgl

/-! ## § 27a: Selbstversicherte für Bildungszeiten -/

/-- § 27a Abs 1: Das Dreißigfache der täglichen Höchstbeitragsgrundlage nach § 45 Abs 1 ASVG, bei späterer Entrichtung mal
    dem Produkt der Aufwertungszahlen, in Millionstel Cent.
    @key p27a/abs1/satz1
    @key p27a/abs1/satz2 -/
def selbstversichertBglMal1000000 (hbgTag produktMal1000000 : Nat) : Nat :=
  GSVG.BeitraegeWeitere.selbstversichertBglMal1000000 hbgTag produktMal1000000

/-- § 27a Abs 2: 22,8 % der Grundlage (Zehntausendstel).
    @key p27a/abs2 -/
def selbstversichertBeitrag (bgl : Nat) : Nat := GSVG.BeitraegeWeitere.selbstversichertBeitrag bgl

/-- § 27a Abs 3: Bei Überschneidung zusammen mit den übrigen Grundlagen nicht über die monatliche Höchstbeitragsgrundlage.
    @key p27a/abs3 -/
def selbstversichertGedeckelt (hbgMonat andere eigene : Nat) : Nat :=
  GSVG.BeitraegeWeitere.selbstversichertGedeckelt hbgMonat andere eigene

/-! ## § 28: Weiterversicherte in der Pensionsversicherung -/

/-- § 28 Abs 1: Ein Zwölftel der Grundlagen des letzten Jahres, höchstens die Höchstbeitragsgrundlage, mit dem Faktor des
    § 33 Abs 2 GSVG (`GSVG.BeitraegeWeitere.weiterPvBgl`).
    @key p28/abs1/satz1
    @key p28/abs1/satz3 -/
def weiterPvBgl (summeVorjahr hbgVorjahr hbgJetzt : Nat) : Nat :=
  GSVG.BeitraegeWeitere.weiterPvBgl summeVorjahr hbgVorjahr hbgJetzt

/-- § 28 Abs 2 Satz 1: Auf gerechtfertigten Antrag niedriger, nicht unter dem Dreißigfachen des Mindestbetrags.
    @key p28/abs2/satz1 -/
def weiterPvHerabsetzung (grundlage mind beantragt : Nat) (antrag : Bool) (gerechtfertigt : Wertung) : Option Nat :=
  GSVG.BeitraegeWeitere.weiterPvHerabsetzung grundlage mind beantragt antrag gerechtfertigt

/-- § 28 Abs 2 Satz 2 bis 5: Die Änderung gilt bis zum Ende des nächstfolgenden Kalenderjahres; eine Erhöhung auf Antrag
    oder von Amts wegen wirkt nur für die Zukunft.
    @key p28/abs2/satz2
    @key p28/abs2/satz3
    @key p28/abs2/satz4
    @key p28/abs2/satz5 -/
def herabsetzungBis (jahr : Nat) : Datum := GSVG.BeitraegeWeitere.herabsetzungBis jahr

/-- § 28 Abs 3: § 27 Abs 3 (Unterhalt) gilt entsprechend.
    @key p28/abs3 -/
def weiterPvUnterhalt (eheBesteht : Bool) (hbgMonat : Nat) : Option Nat := unterhaltAnzunehmen eheBesteht hbgMonat

/-- § 28 Abs 4: Jährliche Anpassung mit dem Faktor des § 33 Abs 5 GSVG, auf Cent gerundet.
    @key p28/abs4/satz1
    @key p28/abs4/satz2 -/
def angepasst (betrag hbgVorjahr hbgJahr mind : Nat) : Nat := GSVG.BeitraegeWeitere.angepasst betrag hbgVorjahr hbgJahr mind

/-- § 28 Abs 5: 22,8 % der Grundlage (Zehntausendstel).
    @key p28/abs5 -/
def weiterPvBeitrag (bgl : Nat) : Nat := GSVG.BeitraegeWeitere.weiterPvBeitrag bgl

/-- § 28 Abs 6 Satz 1 und 2: Bei Pflege eines nahen Angehörigen ab Stufe 3 trägt der Bund die Beiträge, je Pflegefall nur
    für eine Person.
    @key p28/abs6/satz1
    @key p28/abs6/satz2 -/
def weiterPvSchuldner (ausgeschiedenZurPflege naherAngehoeriger gaenzlich andereSchonBeguenstigt : Bool)
    (pflegestufe : Nat) : GSVG.BeitraegeWeitere.Zahler :=
  GSVG.BeitraegeWeitere.weiterPvSchuldner ausgeschiedenZurPflege naherAngehoeriger gaenzlich andereSchonBeguenstigt pflegestufe

/-! ## § 29: Höherversicherung -/

/-- § 29 Abs 1: Der jährliche Beitrag darf sechs Siebentel der doppelten monatlichen Höchstbeitragsgrundlage nicht
    übersteigen. -/
def hoeherversicherungZulaessig (hbgMonat jahresbeitrag : Nat) : Bool :=
  GSVG.BeitraegeWeitere.hoeherversicherungZulaessig hbgMonat jahresbeitrag

/-- § 29 Abs 2: Einzuzahlen spätestens am 31. Dezember des Jahres, für das die Beiträge gelten.
    @key p29/abs2 -/
def hoeherversicherungBis (jahr : Nat) : Datum := GSVG.BeitraegeWeitere.hoeherversicherungBis jahr

/-! ## § 30: Betriebsbeitrag und Zuschlag -/

/-- § 30 Abs 1 Satz 4: Bei gemeinsamer Führung leistet nur eine Person den Betriebsbeitrag, alle haften zur ungeteilten Hand.
    @key p30/abs1/satz4 -/
def betriebsbeitragAnteil (betrag : Nat) (zahltDiesePerson : Bool) : Nat := if zahltDiesePerson then betrag else 0

/-- Wer den Betriebsbeitrag schuldet. -/
inductive Beitragsschuldner where
  | betriebsfuehrer
  /-- Die unbeschränkt haftenden Gesellschafter bei Pflichtversicherung nach § 2 Abs 1 Z 1a. -/
  | gesellschafter
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 1.
    @key p30/abs2/satz1 -/
def betriebsbeitragSchuldner (nachZ1a : Bool) : Beitragsschuldner := if nachZ1a then .gesellschafter else .betriebsfuehrer

/-- § 30 Abs 2 Satz 2 und 3: Vermutung, der Eigentümer führe den Betrieb auf eigene Rechnung, bis zum Ersten des Monats
    des Nachweises; der Erste selbst ist offen.
    @key p30/abs2/satz2
    @key p30/abs2/satz3 -/
def eigentuemerVermutung (nachweis : Option Datum) (tag : Datum) : Wertung :=
  match nachweis with
  | none => .ja
  | some n =>
    let ende : Datum := ⟨n.jahr, n.monat, 1⟩
    if tag.lt ende then .ja else if ende.lt tag then .nein else .offen

/-- § 30 Abs 3 Z 1 und 2: Den Zuschlag schulden die Betriebe nach § 1 Abs 2 Z 1 GrStG und unbebaute, nachhaltig land(forst)
    wirtschaftlich genutzte Grundstücke nach Z 2.
    @key p30/abs3/z1
    @key p30/abs3/z2
    @key p30/abs3/s1/satz1 -/
def zuschlagPflichtig (luFBetrieb grundstueckZ2 unbebaut nachhaltigGenutzt : Bool) : Bool :=
  luFBetrieb || (grundstueckZ2 && unbebaut && nachhaltigGenutzt)

/-- § 30 Abs 3 Schlussteil Satz 2 und 3: Grundlage ist der Messbetrag; bei Grundstücken nach Z 2 der besondere Messbetrag.
    @key p30/abs3/s1/satz2
    @key p30/abs3/s1/satz3 -/
def zuschlagGrundlage (grundstueckZ2 : Bool) (messbetrag besondererMessbetrag : Nat) : Nat :=
  if grundstueckZ2 then besondererMessbetrag else messbetrag

/-- § 30 Abs 4 Satz 3 und 4: Der Eigentümer schuldet; bewirtschaftet er nicht selbst, kann er Rückerstattung verlangen.
    @key p30/abs4/satz3
    @key p30/abs4/satz4 -/
def rueckerstattungVomBewirtschafter (selbstBewirtschaftet : Bool) : Bool := !selbstBewirtschaftet

/-- § 30 Abs 5: Der Bund erhält 1,33 % der abgeführten Beiträge (in Hundertstel Cent).
    @key p30/abs5 -/
def bundVerguetungMal10000 (abgefuehrt : Nat) : Nat := abgefuehrt * 133

/-- § 30 Abs 6 Satz 1: Beiträge nach Abs 6 trägt der Inhaber: wenn weder Betriebsbeitrag noch Beitrag nach §§ 51, 74 ASVG
    ermittelt werden kann, oder bei Jagd- und Fischereipacht.
    @key p30/abs6/satz1 -/
def beitragOhneBetriebsbeitrag (betriebsbeitragErmittelbar asvgBeitragErmittelbar nurJagdOderFischerei : Bool) : Bool :=
  (!betriebsbeitragErmittelbar && !asvgBeitragErmittelbar) || nurJagdOderFischerei

/-- § 30 Abs 6 Satz 2 und Abs 7 Satz 1: Zulässige tägliche Grundlage der Satzung in Cent. `abs7` sind die Selbstversicherten
    (mindestens 24,49 Euro 2026, 25,62 Euro 2027), sonst mindestens 2,18 Euro; Obergrenze ist die tägliche
    Höchstbeitragsgrundlage nach § 45 Abs 1 ASVG (`hbgTag`). `none` für nicht geführte Jahre bei den Selbstversicherten.
    @key p30/abs6/satz2
    @key p30/abs7/satz1 -/
def beitragsgrundlageTag (abs7 : Bool) (jahr hbgTag : Nat) (satzung : Nat) : Option Bool :=
  let unter : Option Nat := if !abs7 then some 218 else if jahr = 2026 then some 2449 else if jahr = 2027 then some 2562 else none
  unter.map fun u => decide (u ≤ satzung ∧ satzung ≤ hbgTag)

/-! ## §§ 31, 31e: Bundesbeitrag -/

/-- § 31 Abs 1 Satz 1 und 2: Der Bund trägt in der Pensionsversicherung den Überschuss der Aufwendungen (ohne
    Ausgleichszulagen und Kriegsgefangenenleistungen) über die Erträge (ohne Bundesbeitrag und Ersätze).
    @key p31/abs1/satz1
    @key p31/abs1/satz2 -/
def bundesbeitrag (aufwendungen ausgleichUndKriegsgefangene ertraege bundesbeitragImErtrag ersaetze : Nat) : Nat :=
  GSVG.BeitraegeWeitere.bundesbeitrag aufwendungen ausgleichUndKriegsgefangene ertraege bundesbeitragImErtrag ersaetze

/-- § 31e: Zuschuss für 1996 und 1997: der Aufwand von 1995, aber höchstens der tatsächliche Aufwand des Jahres. -/
def zuschuss1996 (aufwand1995 tatsaechlich : Nat) : Nat := min aufwand1995 tatsaechlich

/-! ## Sätze -/

/-- Befund: Kinder, Kindererziehende (auch mit genau vier Jahren) und Pflegegeld ab Stufe 3 sind befreit; nach § 78 Abs 7
    zählt die Kindererziehung nicht. -/
theorem zusatz_befreiung :
    zusatzBefreit ⟨true, false, false, 0, 0⟩ = true ∧ zusatzBefreit ⟨false, false, true, 0, 0⟩ = true ∧
    zusatzBefreit ⟨false, false, false, 4, 0⟩ = true ∧ zusatzBefreit ⟨false, false, false, 3, 2⟩ = false ∧
    zusatzBefreit ⟨false, false, false, 0, 3⟩ = true ∧ zusatzBefreit ⟨false, true, true, 9, 0⟩ = false ∧
    zusatzMal1000 300000 = 10200000 ∧
    zusatzFolge 2026 ⟨false, false, false, 0, 0⟩ 206412 = some .erlassenOderHerabgesetzt ∧
    zusatzFolge 2026 ⟨false, false, false, 0, 0⟩ 206413 = some .offenNachRichtlinien ∧
    zusatzFolge 2025 ⟨false, false, false, 0, 0⟩ 1 = none ∧ zusatzFolge 2025 ⟨true, false, false, 0, 0⟩ 1 = some .keiner := by
  decide

/-- Befund: Die Gutschrift steigt bis 315 Euro (1 800 Euro Grundlage) und fällt dann; ab 2 900,01 Euro gibt es keine. -/
theorem gutschrift_stufen :
    gutschrift true 50000 = 9000 ∧ gutschrift true 50001 = 11000 ∧ gutschrift true 60000 = 11000 ∧
    gutschrift true 60001 = 13000 ∧ gutschrift true 110000 = 21000 ∧ gutschrift true 110001 = 21000 ∧
    gutschrift true 120001 = 22500 ∧ gutschrift true 180000 = 31500 ∧ gutschrift true 180001 = 31000 ∧
    gutschrift true 190001 = 28000 ∧ gutschrift true 240000 = 10500 ∧ gutschrift true 240001 = 6000 ∧
    gutschrift true 290000 = 6000 ∧ gutschrift true 290001 = 0 ∧ gutschrift false 50000 = 0 := by
  decide

/-- Befund: 6 % im Inland und in Abkommensstaaten, nicht von Waisenpensionen, nicht bei Ausnahme nach § 5. -/
theorem pensionist_sechs_prozent :
    einbehaltBp ⟨false, true, false, false⟩ = 600 ∧ einbehaltBp ⟨false, false, true, false⟩ = 600 ∧
    einbehaltBp ⟨false, false, false, false⟩ = 0 ∧ einbehaltBp ⟨true, true, false, false⟩ = 0 ∧
    einbehaltBp ⟨false, true, false, true⟩ = 0 ∧ pensionsBasis 100 20 3 4 = 127 ∧ ueberweisungMal100 2026 1000 = some 387000 := by
  decide

/-- § 419 Abs 6: 357 % statt 387 % von 2027 bis 2031. -/
theorem ueberweisung_2027_bis_2031 :
    ueberweisungMal100 2015 1000 = none ∧ ueberweisungMal100 2016 1000 = some 387000 ∧
    ueberweisungMal100 2026 1000 = some 387000 ∧ ueberweisungMal100 2027 1000 = some 357000 ∧
    ueberweisungMal100 2031 1000 = some 357000 ∧ ueberweisungMal100 2032 1000 = some 387000 := by
  decide

/-- Befund: Die Vermutung zu Lasten des Eigentümers endet mit dem Ersten des Monats, in dem er den Nachweis erbringt. -/
theorem eigentuemer_vermutung :
    eigentuemerVermutung none ⟨2026, 5, 1⟩ = .ja ∧ eigentuemerVermutung (some ⟨2026, 5, 20⟩) ⟨2026, 4, 30⟩ = .ja ∧
    eigentuemerVermutung (some ⟨2026, 5, 20⟩) ⟨2026, 5, 1⟩ = .offen ∧
    eigentuemerVermutung (some ⟨2026, 5, 20⟩) ⟨2026, 5, 2⟩ = .nein := by
  decide

/-- Beispiele zur Rückerstattung nach § 24d (jede Stufe und jeder Ausschluss). -/
example :
    rueckerstattungsfaktorZehntel ⟨true, true, 4400, 1001, false, false, 0⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 4500, 1000, false, false, 0⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 4500, 1001, false, false, 0⟩ = some 10 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 10900, 2000, false, false, 0⟩ = some 10 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 10900, 2001, false, false, 0⟩ = some 15 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 10900, 3000, false, false, 0⟩ = some 15 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 10900, 3001, false, false, 0⟩ = some 20 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 11000, 2000, false, false, 0⟩ = some 10 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 21800, 2001, false, false, 0⟩ = some 15 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 21900, 9000, false, false, 0⟩ = some 10 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 60000, 1001, false, false, 2000⟩ = some 10 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 60001, 1001, false, false, 0⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 20000, 1001, false, false, 2001⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨false, true, 20000, 1001, false, false, 0⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨true, false, 20000, 1001, false, false, 0⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 20000, 1001, true, false, 0⟩ = none ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 20000, 1001, false, true, 0⟩ = none ∧
    gegenrechnung 1000 300 = 700 := by
  decide

/-- Beispiele: Präsenzdienst, Teilversicherte, Angehörige, Selbst- und Weiterversicherung. -/
example :
    beitragspflichtRuht true false = true ∧ beitragspflichtRuht true true = false ∧ beitragspflichtRuht false false = false ∧
    bundPauschale 3 100 = 300 ∧ weiterBeitragImDienst true 500 = 0 ∧ weiterBeitragImDienst false 500 = 500 ∧
    teilTraeger 1 false = some .bund ∧ teilTraeger 1 true = some .landesverteidigung ∧ teilTraeger 2 false = some .bund ∧
    teilTraeger 3 false = some .bund ∧ teilTraeger 4 false = some .flafUndBund ∧ teilTraeger 5 false = some .flafUndBund ∧
    teilTraeger 6 false = none ∧ teilBeitragPv 100000 = 228000000 ∧
    zusatzEinzahlung true true = .einbehalt ∧ zusatzEinzahlung true false = .selbst ∧
    zusatzEinzahlung false true = .selbst := by
  decide

/-- Beispiele: ausländische Rente, Weiterversicherung in der Krankenversicherung. -/
example :
    auslandsRentePflicht true false false true = true ∧ auslandsRentePflicht true false false false = false ∧
    auslandsBeitragFaellig ⟨2026, 3, 1⟩ (some ⟨2026, 3, 10⟩) = ⟨2026, 3, 1⟩ ∧ zustaendig false true true = some 2 ∧
    (einhebung (some 100) false 300).vorzuschreiben = 200 ∧ (einhebung (some 100) true 300).vorzuschreiben = 0 ∧
    (einhebung none false 300).vorzuschreiben = 300 ∧ (vormonate 1000).vonPension = 1000 ∧
    (vormonate 1001).vorzuschreiben = 1001 ∧ vorschreibungsAbstandZulaessig 12 = true ∧
    vorschreibungsAbstandZulaessig 13 = false ∧ antragsberechtigt true false false = true ∧
    antragsberechtigt false true true = true ∧ antragsberechtigt false true false = false ∧
    antragsberechtigt false false true = false ∧ weiterKvBgl 808500 24000 1000 true .ja = some 24000 ∧
    weiterKvBgl 808500 24000 100000 false .offen = some 808500 ∧ weiterKvBgl 808500 24000 100000 true .offen = none ∧
    herabsetzungAb ⟨2026, 1, 1⟩ ⟨2026, 12, 5⟩ false = ⟨2027, 1, 1⟩ ∧
    herabsetzungAb ⟨2026, 1, 1⟩ ⟨2026, 3, 5⟩ true = ⟨2026, 1, 1⟩ ∧ unterhaltAnzunehmen false 808500 = some 202125 ∧
    unterhaltAnzunehmen true 808500 = none ∧ unterhaltZurechnung true 1400 = some (1400, 14) ∧
    unterhaltZurechnung false 1400 = none ∧ erhoehteBgl 1000 900 500 true ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = 900 ∧
    erhoehteBgl 1000 900 500 true ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ = 500 ∧ (weiterKvBeitrag 100).gesamt765 = 76500 ∧
    (weiterKvBeitrag 100).selbst68 = 68000 := by
  decide

/-- Beispiele: Selbst- und Weiterversicherung in der Pensionsversicherung, Höherversicherung. -/
example :
    selbstversichertBglMal1000000 24700 1000000 = 741000000000 ∧ selbstversichertBeitrag 100 = 228000 ∧
    selbstversichertGedeckelt 808500 800000 20000 = 8500 ∧ weiterPvBgl 1200000 808500 808500 = 100000 ∧
    weiterPvHerabsetzung 100000 30000 1000 true .ja = some 30000 ∧ weiterPvHerabsetzung 100000 30000 1000 true .nein = some 100000 ∧
    herabsetzungBis 2026 = ⟨2027, 12, 31⟩ ∧ weiterPvUnterhalt false 808500 = some 202125 ∧
    angepasst 100000 800000 880000 30000 = 110000 ∧ weiterPvBeitrag 100 = 228000 ∧
    weiterPvSchuldner true true true false 3 = .bund ∧ weiterPvSchuldner true true true false 2 = .versicherte ∧
    weiterPvSchuldner true true true true 3 = .versicherte ∧ hoeherversicherungZulaessig 700 1200 = true ∧
    hoeherversicherungZulaessig 700 1201 = false ∧ hoeherversicherungBis 2026 = ⟨2026, 12, 31⟩ := by
  decide

/-- Beispiele zum Betriebsbeitrag, Zuschlag, zur Gutschrift und zu den Grundlagen der Satzung. -/
example :
    betriebsbeitragAnteil 5000 true = 5000 ∧ betriebsbeitragAnteil 5000 false = 0 ∧
    betriebsbeitragSchuldner true = .gesellschafter ∧ betriebsbeitragSchuldner false = .betriebsfuehrer ∧
    zuschlagPflichtig true false false false = true ∧ zuschlagPflichtig false true true true = true ∧
    zuschlagPflichtig false true false true = false ∧ zuschlagPflichtig false true true false = false ∧
    zuschlagPflichtig false false true true = false ∧ zuschlagGrundlage false 10 20 = 10 ∧ zuschlagGrundlage true 10 20 = 20 ∧
    rueckerstattungVomBewirtschafter true = false ∧ rueckerstattungVomBewirtschafter false = true ∧ bundVerguetungMal10000 1000 = 133000 ∧
    beitragOhneBetriebsbeitrag false false false = true ∧ beitragOhneBetriebsbeitrag true false false = false ∧
    beitragOhneBetriebsbeitrag false true false = false ∧ beitragOhneBetriebsbeitrag true true true = true ∧
    massgeblicheBgl true 10 (some 20) 30 = 10 ∧ massgeblicheBgl false 10 (some 20) 30 = 20 ∧
    massgeblicheBgl false 10 none 30 = 30 ∧ gutschriftBerechtigt false true = true ∧ gutschriftBerechtigt true false = true ∧
    gutschriftBerechtigt false false = false ∧ gutschriftQuartal = 2 := by
  decide

/-- Beispiele zu den Satzungsgrundlagen und zum Bundesbeitrag. -/
example :
    beitragsgrundlageTag false 2026 24700 218 = some true ∧ beitragsgrundlageTag false 2026 24700 217 = some false ∧
    beitragsgrundlageTag true 2026 24700 2449 = some true ∧ beitragsgrundlageTag true 2026 24700 2448 = some false ∧
    beitragsgrundlageTag true 2027 24700 2562 = some true ∧ beitragsgrundlageTag true 2027 24700 2561 = some false ∧
    beitragsgrundlageTag true 2025 24700 3000 = none ∧ beitragsgrundlageTag true 2026 24700 24700 = some true ∧
    beitragsgrundlageTag true 2026 24700 24701 = some false ∧ bundesbeitrag 1000 100 700 200 100 = 500 ∧
    zuschuss1996 100 80 = 80 ∧ zuschuss1996 100 120 = 100 := by
  decide

/-- Die Tabelle des § 24f Abs 3 im Ganzen. -/
example : tabelle =
    [(50000, 9000), (60000, 11000), (70000, 13000), (80000, 15000), (90000, 17000), (100000, 19000), (110000, 21000),
     (120000, 21000), (130000, 22500), (140000, 24000), (150000, 26000), (160000, 28000), (170000, 29500),
     (180000, 31500), (190000, 31000), (200000, 28000), (210000, 24500), (220000, 20000), (230000, 15500),
     (240000, 10500), (290000, 6000)] := by
  decide

/-- Grenzen der Einheitswertstufen und Weiterreichung der Eingaben an die GSVG-Regeln. -/
example :
    rueckerstattungsfaktorZehntel ⟨true, true, 4401, 1001, false, false, 0⟩ = some 10 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 10901, 3001, false, false, 0⟩ = some 15 ∧
    rueckerstattungsfaktorZehntel ⟨true, true, 21801, 2001, false, false, 0⟩ = some 10 ∧
    auslandsRentePflicht false true false true = true ∧ auslandsRentePflicht false false true true = true ∧
    auslandsRentePflicht false false false true = false ∧ zustaendig false false true = some 3 ∧
    zustaendig false false false = none ∧ weiterPvBgl 1200000 800000 880000 = 110000 := by
  decide

end AustrianLawLean.BSVG.BeitraegeWeitere

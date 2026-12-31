import AustrianLawLean.ASVG.VersicherungsfallPension223
import AustrianLawLean.ASVG.VersicherungsmonatPension231
import AustrianLawLean.ASVG.WartezeitPension236
import AustrianLawLean.APG.Pension

/-!
# GSVG: Versicherungsfall, Stichtag, Versicherungsmonate und Wartezeit (§§ 111 bis 113, 119 bis 121)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 111 (`NOR12098593`),
§ 112 (`NOR40125182`), § 113 (`NOR12116037`), § 119 (`NOR40060146`), § 119a (`NOR40060147`), § 120 (`NOR40228109`),
§ 121 (`NOR12098608`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

**Personenkreis:** Die Mindestzahlen des § 120 gelten für Leistungen wegen Erwerbsunfähigkeit und Tod für alle
Jahrgänge und für die Alterspension für vor 1955 Geborene. Für ab 1955 Geborene gilt bei der Alterspension zuerst
§ 4 APG; `alterspensionWartezeit` rechnet § 16 Abs 3 APG mit, wonach daneben die GSVG-Voraussetzungen gelten, wenn das
günstiger ist und vor 2005 ein Versicherungsmonat erworben wurde.

Zitate:
* **§ 113 Abs 2 GSVG:** „ist bei Anträgen auf eine Leistung nach Abs. 1 Z 1 oder 2 der Tag der Antragstellung, wenn dieser auf
  einen Monatsersten fällt, sonst der dem Tag der Antragstellung folgende Monatserste.“
* **§ 119 Z 1 GSVG:** „Versicherungsmonat ist jeder Kalendermonat einer Beitrags- oder Ersatzzeit im Sinne der §§ 115, 116 und
  117.“
* **§ 120 Abs 6 GSVG:** „mindestens 180 Beitragsmonate oder“; „in einem Mindestausmaß von 300 Monaten erworben sind.“
* **§ 121 Z 5 GSVG:** „die jeweils nur vorübergehend, mindestens aber vier Monate im Kalenderjahr ausgeübt wurde“.
* **§ 16 Abs 3 APG:** „gelten für die Ermittlung der Voraussetzungen für den Anspruch auf eine Leistung aus dem
  Versicherungsfall des Alters auch die Bestimmungen des ASVG, GSVG, FSVG und BSVG, sofern dies für die versicherte Person
  günstiger ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 148a GSVG, § 4 und § 16 APG (`NOR40274909`), §§ 231 und 236 ASVG.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §113` 7 Treffer, `GSVG §120` 4, alle gelesen. VwGH: `GSVG §113` 7 und `GSVG §120`
2 Treffer, nicht gelesen. VfGH und BVwG nicht abgefragt.

* **OGH RS0110084** (`ECLI:AT:OGH0002:1998:RS0110084`): »Nur die primären Leistungsvoraussetzungen sind nach der Rechtslage
  zum Zeitpunkt des Eintrittes des Versicherungsfalles zu beurteilen.« Die Höhe richtet sich nach der Lage am Stichtag.
* **OGH RS0110083** (`ECLI:AT:OGH0002:1998:RS0110083`): »Beim Versicherungsfall handelt es sich um eine (primäre)
  Leistungsvoraussetzung der Pensionsversicherung«. Darum führt das Modell Versicherungsfall und Stichtag getrennt.
* **OGH RS0107674** (`ECLI:AT:OGH0002:1997:RS0107674`): »der Versicherungsfall des Alters kann nach allen Systemen nur einmal
  eintreten.« Nicht modelliert.
* **OGH RS0123196** (`ECLI:AT:OGH0002:2008:RS0123196`): »Nach § 236 Abs 4a ASVG sind Kinderbetreuungszeiten erst ab 1. 1. 2002
  als Beitragsmonate zu berücksichtigen.« Zu § 120 Abs 7 GSVG ergangen: Für frühere Zeiten gibt es keinen Anspruch auf
  Kinderbetreuungsgeld, die Eingabe ist dann falsch.
* **OGH RS0056550** (`ECLI:AT:OGH0002:1992:RS0056550`): »Verfassungsmäßige Bedenken dagegen, dass der Gesetzgeber
  Pensionsansprüche von der Erfüllung der Wartezeit abhängig macht, bestehen nicht.«

## Spannungen

### § 120 Abs 7 nennt eine Ziffer 2 des Abs 6, die es nicht gibt
**Art:** Novelle
**Wortlaut:** Der Schlussteil nennt Zeiten des Präsenz- und Zivildienstes als Beitragsmonate „nach Abs. 6 Z 2“, höchstens 30
Monate; Abs 6 hat nur lit. a und b.
**Rechtsprechung:** Keine gelesen.
**Modell:** Der Schlussteil wird nicht gerechnet, wie der gleiche Verweis in § 236 Abs 4a ASVG. Für lit. b (300 Monate) zählen
diese Monate als sonstige Versicherungsmonate nach 1955 ohnehin; ob sie auch bei den 180 Beitragsmonaten der lit. a zählen
sollen, sagt der Text nicht.

## Befunde

* **Wartezeit: 180 Monate für die Alterspension, sonst 60 bis 180 je nach Alter (`wartezeit_gsvg_mindestmonate`).**
* **Ab 1955 Geborene mit einem Monat vor 2005 können die Alterspension auch mit den Voraussetzungen des GSVG erreichen
  (`apg_oder_gsvg_guenstiger`).**
* **Ein gemeldetes Ruhen des Gewerbes ist nur unter den Bedingungen für saisonale Betriebe neutrale Zeit
  (`ruhen_nur_saisonal_neutral`).**

**Annahmen:** (1) Die Zählung der Versicherungsmonate aus Beitrags- und Ersatzzeiten ist Eingabe; die 15-Tage-Regel des
§ 231 ASVG hat das GSVG nicht. (2) Die Zahl der Monate im Rahmenzeitraum (mit neutralen Monaten) ist Eingabe.

## Nicht modelliert

@nicht-modelliert p111/t1: Aufgaben der Pensionsversicherung, eine Beschreibung ohne eigene Rechtsfolge
@nicht-modelliert p112/abs2: Maßnahmen der Rehabilitation und Gesundheitsvorsorge nach §§ 158 und 169, dort geregelt und hier nicht gelesen
@nicht-modelliert p120/abs7/s1: Präsenz- und Zivildienst als Beitragsmonate für eine Ziffer 2 des Abs 6, die es nicht gibt; ob lit. a gemeint sein könnte, ist offen (siehe Spannungen)
@nicht-modelliert p120/abs7/satz2: Anmerkung des RIS: Abs 7 wurde 2019 zweimal vergeben, aufgehoben wurde der zweite; der hier gerechnete gilt
@nicht-modelliert p120/abs3/z2/s1: Anmerkung des RIS zu aufgehobenen Teilen, kein Normtext
@nicht-modelliert p120/abs4/z2/satz2: Anmerkung des RIS zu aufgehobenen Teilen, kein Normtext

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`): Überlebende sind gleichwertig (`wirksamDurchFreiwillige` ist eine Konjunktion; die Felder
`angestellt` und `bergmaennischeMonate` in `zuFall` und die Nebenargumente in `zaehlendeMonate` und `alterspensionWartezeit` liest
die importierte Rechnung hier nicht) oder betreffen nur den Beispielfall `bsp` der Sätze. `fall_und_stichtag` prüft die Anbindung an
die ASVG-Rechnung, deren Definitionen der Lauf nicht verändert.
-/

-- Modultabelle: §§ 111 bis 113, 119 bis 121 GSVG, § 16 Abs 3 APG, OGH RS0110084 | `wartezeit_gsvg_mindestmonate`, `apg_oder_gsvg_guenstiger`, `ruhen_nur_saisonal_neutral`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvWartezeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.VersicherungsfallPension223 (Anlass Fall)
open AustrianLawLean.ASVG.VersicherungsmonatPension231 (Zeitart rang231 Zweck233 Monatsart233 gezaehlter)
open AustrianLawLean.ASVG.NeutraleZeiten234 (Leistung Anspruch234 anspruchNeutralisiert neutralNachFall)
open AustrianLawLean.ASVG.WartezeitPension236 (WartezeitFall wartezeitErfuellt ohneRahmenErfuellt erziehungsBeitragsmonate)

/-! ## §§ 112 und 113: Leistungen, Versicherungsfall und Stichtag -/

/-- Die drei Versicherungsfälle des § 112 Abs 1. -/
inductive Versicherungsfall where
  | alter
  | erwerbsunfaehigkeit
  | tod

/-- Die Leistungen des § 112 Abs 1. -/
inductive Leistungsart where
  | alterspension
  | beruflicheRehabilitation
  | erwerbsunfaehigkeitspension
  | hinterbliebenenpension
  | abfindung
  deriving DecidableEq

/-- § 112 Abs 1: die Leistungen je Versicherungsfall.
    @key p112/abs1/satz1
    @key p112/abs1/z1
    @key p112/abs1/z2/satz1
    @key p112/abs1/z2/lita
    @key p112/abs1/z2/litb
    @key p112/abs1/z3/satz1
    @key p112/abs1/z3/lita
    @key p112/abs1/z3/litb -/
def leistungen : Versicherungsfall → List Leistungsart
  | .alter => [.alterspension]
  | .erwerbsunfaehigkeit => [.beruflicheRehabilitation, .erwerbsunfaehigkeitspension]
  | .tod => [.hinterbliebenenpension, .abfindung]

/-- § 113 Abs 1: Tag des Versicherungsfalls. Erwerbsunfähigkeit: ihr Eintritt, sonst der Antrag (wie § 223 Abs 1 ASVG).
    @key p113/abs1/satz1
    @key p113/abs1/z1
    @key p113/abs1/z2
    @key p113/abs1/z3 -/
def versicherungsfall (f : Fall) : Option Datum := ASVG.VersicherungsfallPension223.versicherungsfall f

/-- § 113 Abs 2: der Stichtag, wortgleich mit § 223 Abs 2 ASVG; gerechnet ab 2011, davor `none`.
    @key p113/abs2/satz1
    @key p113/abs2/satz2 -/
def stichtag (a : Anlass) : Option Datum := ASVG.VersicherungsfallPension223.stichtag a

/-! ## §§ 119 und 119a: Versicherungsmonate -/

/-- Zeitarten für die Zählung sich deckender Zeiten nach § 119 Z 1. -/
inductive Zeit119 where
  | pflichtErwerb
  | ersatz
  | paragraph3Abs3
  | freiwillig

/-- § 119 Z 1: Rang sich deckender Zeiten (kleiner geht vor): Erwerbstätigkeit, dann Ersatzzeit und § 3 Abs 3, dann
freiwillige Versicherung.
    @key p119/t1/satz1
    @key p119/z1/satz1
    @key p119/z1/satz2 -/
def rang119 : Zeit119 → Nat
  | .pflichtErwerb => rang231 .pflichtErwerb
  | .ersatz => rang231 .ersatz
  | .paragraph3Abs3 => rang231 .teilversicherung
  | .freiwillig => rang231 .freiwillig

/-- § 119 Z 2 und 4: Anzahl der Versicherungsmonate, die ein Kalendermonat ergibt. `z1`: sonstige Zeit; `z2`: Schul- oder
Studienzeit ohne Beitrag (zählt nur ohne anderen leistungswirksamen Monat); `z3`: Kindererziehung (zählt zusätzlich).
    @key p119/z2
    @key p119/z4/satz1
    @key p119/z4/lita
    @key p119/z4/litb -/
def monateImKalendermonat (z1 z2 z3 : Bool) : Nat :=
  ASVG.VersicherungsmonatPension231.zaehlungImKalendermonat z1 z2 z3

/-- § 119 Z 3: Versicherungsmonate der Kindererziehung: vom ersten vollen Kalendermonat nach Erfüllung der Voraussetzungen bis
zum Monat ihres Wegfalls.
    @key p119/z3/satz1
    @key p119/z3/satz2 -/
def kindermonate (beginn wegfall : Datum) (ersterZaehlt : Wertung) : Option Nat :=
  ASVG.VersicherungsmonatPension231.erziehungsVersicherungsmonate beginn wegfall ersterZaehlt

/-- Monatsarten des § 119a. -/
inductive Monat119a where
  | pflichtErwerb
  | ersatzWirksam
  | paragraph3Abs3
  | freiwillig
  /-- Ersatzmonat nach §§ 116a, 116b, der als Beitragsmonat zählt. -/
  | erziehungAlsBeitrag
  | erziehungSonst
  | ersatzUnwirksam

private def zuMonatsart : Monat119a → Monatsart233
  | .pflichtErwerb => .pflichtErwerb
  | .ersatzWirksam => .ersatzLeistungswirksam
  | .paragraph3Abs3 => .teilversicherung
  | .freiwillig => .freiwillig
  | .erziehungAlsBeitrag => .erziehungAlsBeitragsmonat
  | .erziehungSonst => .erziehungSonst
  | .ersatzUnwirksam => .ersatzUnwirksam

/-- § 119a Abs 1 und 2: Welcher von zwei sich deckenden Monaten zählt (für Bemessung oder Wartezeit).
    @key p119a/abs1
    @key p119a/abs2 -/
def gezaehlt (z : Zweck233) (a b : Monat119a) : Monatsart233 := gezaehlter z (zuMonatsart a) (zuMonatsart b)

/-- § 119a Abs 3: Ein leistungsunwirksamer Ersatzmonat mit freiwilligen Beiträgen (nicht Höherversicherung) zählt für die Höhe
als leistungswirksam.
    @key p119a/abs3 -/
def wirksamDurchFreiwillige (vollerUnwirksamerErsatzmonat freiwilligeBeitraege nurHoeherversicherung : Bool) : Bool :=
  ASVG.VersicherungsmonatPension231.wirksamDurchFreiwillige vollerUnwirksamerErsatzmonat freiwilligeBeitraege
    nurHoeherversicherung

/-! ## § 120: Wartezeit -/

/-- Die Leistungen, für die § 120 die Mindestzahl bestimmt. -/
inductive Leistung120 where
  | alterspension
  | erwerbsunfaehigkeit
  /-- Leistungen aus dem Versicherungsfall des Todes. -/
  | tod
  /-- Abfindung nach § 148a Abs 1 Z 1: gerade weil die Wartezeit fehlt. -/
  | abfindung148aZ1
  deriving DecidableEq

private def zuLeistung : Leistung120 → Leistung
  | .alterspension => .alterspension
  | .erwerbsunfaehigkeit => .geminderteArbeitsfaehigkeit
  | .tod => .hinterbliebene
  | .abfindung148aZ1 => .abfindung269Z1

/-- Die Angaben zur Wartezeit nach dem GSVG. -/
structure Fall120 where
  leistung : Leistung120
  geburt : Datum
  stichtag : Datum
  versicherungsfall : Datum
  /-- wesentliche Folge eines Arbeitsunfalls oder einer Berufskrankheit (§ 120 Abs 2 lit a). -/
  folgeUnfallOderBK : Wertung
  versichertBeimUnfall : Wertung
  dienstbeschaedigung : Wertung
  /-- vollendete Lebensmonate am Stichtag. -/
  lebensmonate : Nat
  /-- zu berücksichtigende Versicherungsmonate im Rahmenzeitraum des Abs 4 (mit neutralen Monaten verlängert). -/
  monateImRahmen : Nat
  /-- Beitragsmonate bis zum Stichtag, § 16a ASVG nur bis zwölf, mit den Erziehungsmonaten nach Abs 7. -/
  beitragsmonate : Nat
  /-- Beitragsmonate und nach 1955 zurückgelegte sonstige Versicherungsmonate. -/
  versicherungsmonateNach1955 : Nat
  /-- Versicherungsmonate bis zum Versicherungsfall ohne Selbstversicherung nach § 16a ASVG. -/
  monateBisVersicherungsfallOhne16a : Nat

private def zuFall (f : Fall120) : WartezeitFall :=
  { leistung := zuLeistung f.leistung
    geburt := f.geburt
    stichtag := f.stichtag
    versicherungsfall := f.versicherungsfall
    folgeUnfallOderBK := f.folgeUnfallOderBK
    versichertBeimUnfall := f.versichertBeimUnfall
    dienstbeschaedigung := f.dienstbeschaedigung
    angestellt := false
    bergmaennischeMonate := 0
    lebensmonate := f.lebensmonate
    monateImRahmen := f.monateImRahmen
    beitragsmonate := f.beitragsmonate
    versicherungsmonateNach1955 := f.versicherungsmonateNach1955
    monateBisVersicherungsfallOhne16a := f.monateBisVersicherungsfallOhne16a }

/-- § 120 Abs 1: Zu zählende Versicherungsmonate: Selbstversicherung nach § 16a ASVG nur bis zwölf.
    @key p120/abs1 -/
def zaehlendeMonate (alle davonSelbst16a : Nat) : Nat :=
  ASVG.NeutraleZeiten234.monateFuerWartezeit .alterspension alle davonSelbst16a 0

/-- § 120 Abs 3: die Mindestzahl an Versicherungsmonaten.
    @key p120/abs3/satz1
    @key p120/abs3/z1/satz1
    @key p120/abs3/z1/lita
    @key p120/abs3/z1/litb
    @key p120/abs3/z2/satz1
    @key p120/abs3/z2/lita -/
def mindestmonate (l : Leistung120) (lebensmonate : Nat) : Nat :=
  ASVG.WartezeitPension236.mindestmonate (zuLeistung l) lebensmonate

/-- § 120 Abs 4 und 5: Länge des Rahmenzeitraums vor dem Stichtag, um die neutralen Monate verlängert.
    @key p120/abs4/satz1
    @key p120/abs4/z1
    @key p120/abs4/z2/satz1
    @key p120/abs5 -/
def rahmenmonate (l : Leistung120) (lebensmonate neutraleImRahmen : Nat) : Nat :=
  ASVG.WartezeitPension236.rahmenmonate (zuLeistung l) lebensmonate neutraleImRahmen

/-- § 120 Abs 7: Erziehungsmonate eines Kindes, die wie Beitragsmonate zählen (höchstens 24, nur mit Anspruch auf
Kinderbetreuungsgeld oder Ruhen nach § 6 Abs 1 Z 1 KBGG, ohne doppelte Monate).
    @key p120/abs7/satz1
    @key p120/abs7/z1
    @key p120/abs7/z2 -/
def kinderBeitragsmonate (ersatzmonate davonMitBeitragsmonatGedeckt : Nat) (kbgAnspruchOderRuhen6 : Bool) : Nat :=
  erziehungsBeitragsmonate ersatzmonate davonMitBeitragsmonatGedeckt kbgAnspruchOderRuhen6

/-- § 120 Abs 2, 3, 4 und 6: Ist die Wartezeit erfüllt oder entfallen? Alterspension ab Jahrgang 1955 `offen` (dafür
`alterspensionWartezeit`), Abfindung nach § 148a Abs 1 Z 1 `offen` (sie setzt die fehlende Wartezeit voraus), Stichtag vor
2022 `offen`.
    @key p120/abs2/satz1
    @key p120/abs2/lita
    @key p120/abs2/litc
    @key p120/abs3/z2/litd
    @key p120/abs6/satz1
    @key p120/abs6/lita
    @key p120/abs6/litb -/
def wartezeit (f : Fall120) : Wertung := wartezeitErfuellt (zuFall f)

/-- Die GSVG-Voraussetzungen der Alterspension ohne die Jahrgangsgrenze: 180 Monate im Rahmen oder die Wege des Abs 6. -/
def gsvgAlterswartezeit (f : Fall120) : Bool :=
  decide (180 ≤ f.monateImRahmen) || ohneRahmenErfuellt (zuFall f)

/-- Wartezeit für die Regelpension: vor 1955 Geborene nach § 120; ab 1955 Geborene nach § 4 Abs 1 APG (180
Versicherungsmonate, 84 aus Erwerbstätigkeit), sonst nach dem GSVG, wenn vor 2005 ein Versicherungsmonat erworben wurde
(§ 16 Abs 3 APG). Stichtage vor 2022 `offen`. -/
def alterspensionWartezeit (f : Fall120) (apg : APG.Pension.Zeiten) (monatVor2005 : Bool) : Wertung :=
  if f.stichtag.lt ⟨2022, 1, 1⟩ || f.leistung != .alterspension then offen
  else if f.geburt.jahr < 1955 then wartezeit f
  else if APG.Pension.zeitenErfuellt .regel ⟨f.geburt.jahr, f.geburt.monat⟩ 0 apg { } then ja
  else ofBool (monatVor2005 && gsvgAlterswartezeit f)

/-! ## § 121: neutrale Zeiten -/

/-- Die neutralen Zeiten des § 121 Z 1 bis 9. -/
inductive Neutral121 where
  /-- Z 1: durch Kriegseinwirkung vor 1950 gehindert. -/
  | kriegseinwirkung
  /-- Z 2: durch eine Besatzungsmacht vor 1956 gehindert. -/
  | besatzung
  /-- Z 3: Kammermitgliedschaft nur aus verpachteter Berechtigung vor 1958, ohne anderen Ausnahmegrund. -/
  | verpachtung (auchSonstAusgenommen : Bool)
  /-- Z 4 (vor 1958) und Z 5 (nach 1957): angezeigtes Ruhen einer saisonal ausgeübten Tätigkeit: nur vorübergehend ausgeübt,
  mindestens vier Monate im Jahr, Lebensunterhalt auch während des Ruhens überwiegend daraus. -/
  | ruhen (nurVoruebergehend : Bool) (monateImJahr : Nat) (lebensunterhaltUeberwiegend : Wertung)
  /-- Z 6: bescheidmäßiger Anspruch auf Pension oder Rente. -/
  | anspruch (a : Anspruch234) (ruhteWegenHaft : Bool)
  /-- Z 7: zwischen Erfüllung der Voraussetzungen der Alterspension und dem Antrag. -/
  | wartenBisAntrag
  /-- Z 9: Untersuchungs- oder Strafhaft mit Einstellung oder Freispruch. -/
  | haft (freispruchOderEinstellung : Wertung)

/-- § 121 Z 1 bis 7 und 9: Ist die Zeit am Tag `zeit` neutral? Versicherungszeiten sind nie neutral.
    @key p121/t1/satz1
    @key p121/z1
    @key p121/z2
    @key p121/z3
    @key p121/z4
    @key p121/z5
    @key p121/z6/satz1
    @key p121/z6/lita
    @key p121/z6/litb
    @key p121/z6/litc
    @key p121/z7
    @key p121/z9 -/
def neutral (zeit : Datum) (art : Neutral121) (versicherungszeit : Bool) : Wertung :=
  if versicherungszeit then nein
  else match art with
    | .kriegseinwirkung => ofBool (zeit.lt ⟨1950, 1, 1⟩)
    | .besatzung => ofBool (zeit.lt ⟨1956, 1, 1⟩)
    | .verpachtung sonst => ofBool (zeit.lt ⟨1958, 1, 1⟩ && !sonst)
    | .ruhen voruebergehend monate unterhalt =>
      und (ofBool (voruebergehend && decide (4 ≤ monate))) unterhalt
    | .anspruch a haft => ofBool (anspruchNeutralisiert a haft)
    | .wartenBisAntrag => ja
    | .haft w => w

/-- § 121 Z 8: Zeitraum vom Versicherungsfall (bei Alter und Erwerbsunfähigkeit, wenn der Antrag später kommt: vom Antrag) bis
zum Stichtag.
    @key p121/z8 -/
def neutralerZeitraum (antragsleistung : Bool) (fall antrag stichtag : Datum) : Datum × Datum :=
  neutralNachFall antragsleistung fall antrag stichtag

/-! ## Sätze -/

theorem leistungen_je_fall :
    leistungen .alter = [.alterspension] ∧
    leistungen .erwerbsunfaehigkeit = [.beruflicheRehabilitation, .erwerbsunfaehigkeitspension] ∧
    leistungen .tod = [.hinterbliebenenpension, .abfindung] := by decide

theorem fall_und_stichtag :
    stichtag (.antragAlterOderMinderung ⟨2027, 4, 1⟩) = some ⟨2027, 4, 1⟩ ∧
    stichtag (.antragAlterOderMinderung ⟨2027, 4, 2⟩) = some ⟨2027, 5, 1⟩ ∧
    stichtag (.tod ⟨2027, 4, 17⟩) = some ⟨2027, 5, 1⟩ ∧
    versicherungsfall (.geminderteArbeitsfaehigkeit .nichtFeststellbar ⟨2026, 2, 3⟩) = some ⟨2026, 2, 3⟩ ∧
    versicherungsfall (.tod ⟨2026, 1, 5⟩) = some ⟨2026, 1, 5⟩ := by decide

theorem monatsraenge :
    rang119 .pflichtErwerb < rang119 .ersatz ∧ rang119 .ersatz = rang119 .paragraph3Abs3 ∧
    rang119 .paragraph3Abs3 < rang119 .freiwillig ∧ monateImKalendermonat true true false = 1 ∧
    monateImKalendermonat false true false = 1 ∧ monateImKalendermonat true false true = 2 ∧
    monateImKalendermonat false false true = 1 ∧ kindermonate ⟨2001, 3, 2⟩ ⟨2002, 3, 5⟩ .offen = some 12 ∧
    gezaehlt .wartezeit .freiwillig .erziehungAlsBeitrag = .erziehungAlsBeitragsmonat ∧
    gezaehlt .bemessung .erziehungAlsBeitrag .freiwillig = .freiwillig ∧
    gezaehlt .wartezeit .ersatzWirksam .paragraph3Abs3 = .teilversicherung ∧
    gezaehlt .bemessung .ersatzWirksam .paragraph3Abs3 = .ersatzLeistungswirksam ∧
    gezaehlt .wartezeit .ersatzUnwirksam .erziehungSonst = .erziehungSonst ∧
    gezaehlt .bemessung .pflichtErwerb .freiwillig = .pflichtErwerb ∧
    wirksamDurchFreiwillige true true false = true ∧ wirksamDurchFreiwillige true true true = false ∧
    wirksamDurchFreiwillige false true false = false ∧ wirksamDurchFreiwillige true false false = false := by decide

/-- 60 Monate bei Erwerbsunfähigkeit unter 50, je Lebensmonat mehr ein Monat bis 180; 180 für die Alterspension. -/
theorem wartezeit_gsvg_mindestmonate :
    mindestmonate .erwerbsunfaehigkeit 599 = 60 ∧ mindestmonate .erwerbsunfaehigkeit 601 = 61 ∧
    mindestmonate .erwerbsunfaehigkeit 720 = 180 ∧ mindestmonate .erwerbsunfaehigkeit 721 = 180 ∧
    mindestmonate .tod 600 = 60 ∧ mindestmonate .alterspension 800 = 180 ∧
    rahmenmonate .erwerbsunfaehigkeit 600 0 = 120 ∧ rahmenmonate .erwerbsunfaehigkeit 720 0 = 360 ∧
    rahmenmonate .erwerbsunfaehigkeit 601 5 = 127 ∧ rahmenmonate .alterspension 600 2 = 362 ∧
    zaehlendeMonate 100 12 = 100 ∧ zaehlendeMonate 100 13 = 99 ∧ kinderBeitragsmonate 30 0 true = 24 ∧
    kinderBeitragsmonate 30 4 true = 20 ∧ kinderBeitragsmonate 30 0 false = 0 := by decide

private def bsp (l : Leistung120) (geburt : Datum) (imRahmen beitrag nach1955 : Nat) : Fall120 :=
  { leistung := l, geburt, stichtag := ⟨2027, 4, 1⟩, versicherungsfall := ⟨2027, 3, 10⟩, folgeUnfallOderBK := nein,
    versichertBeimUnfall := nein, dienstbeschaedigung := nein, lebensmonate := 660, monateImRahmen := imRahmen,
    beitragsmonate := beitrag, versicherungsmonateNach1955 := nach1955, monateBisVersicherungsfallOhne16a := 0 }

theorem wartezeit_beispiele :
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 1, 1⟩ 120 0 0) = ja ∧
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 1, 1⟩ 119 0 0) = nein ∧
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 1, 1⟩ 0 180 0) = ja ∧
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 1, 1⟩ 0 0 300) = ja ∧
    wartezeit (bsp .erwerbsunfaehigkeit ⟨1972, 1, 1⟩ 0 179 299) = nein ∧
    wartezeit (bsp .alterspension ⟨1954, 12, 31⟩ 180 0 0) = ja ∧
    wartezeit (bsp .alterspension ⟨1955, 1, 1⟩ 180 0 0) = offen ∧
    wartezeit (bsp .abfindung148aZ1 ⟨1972, 1, 1⟩ 0 1 1) = offen ∧
    wartezeit { bsp .tod ⟨1972, 1, 1⟩ 0 0 0 with folgeUnfallOderBK := ja, versichertBeimUnfall := ja } = ja ∧
    wartezeit { bsp .tod ⟨2002, 1, 1⟩ 0 0 0 with
      versicherungsfall := ⟨2026, 12, 31⟩, monateBisVersicherungsfallOhne16a := 6, lebensmonate := 300 } = ja ∧
    wartezeit { bsp .tod ⟨2002, 1, 1⟩ 0 0 0 with
      versicherungsfall := ⟨2026, 12, 31⟩, monateBisVersicherungsfallOhne16a := 5, lebensmonate := 300 } = nein := by
  decide +kernel

private def zeiten (vm erwerb : Nat) : APG.Pension.Zeiten := { versicherungsmonate := vm, erwerbsmonate := erwerb }

/-- 180 Monate mit nur 50 aus Erwerbstätigkeit reichen nach dem APG nicht; mit einem Monat vor 2005 nach dem GSVG doch. -/
theorem apg_oder_gsvg_guenstiger :
    alterspensionWartezeit (bsp .alterspension ⟨1962, 1, 1⟩ 180 100 180) (zeiten 180 84) false = ja ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 1, 1⟩ 180 100 180) (zeiten 180 50) true = ja ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 1, 1⟩ 180 100 180) (zeiten 180 50) false = nein ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 1, 1⟩ 179 100 180) (zeiten 179 50) true = nein ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 1, 1⟩ 0 180 180) (zeiten 179 50) true = ja ∧
    alterspensionWartezeit (bsp .alterspension ⟨1962, 1, 1⟩ 0 100 300) (zeiten 179 50) true = ja ∧
    alterspensionWartezeit (bsp .alterspension ⟨1954, 12, 31⟩ 179 0 0) (zeiten 500 500) true = nein ∧
    alterspensionWartezeit (bsp .alterspension ⟨1955, 1, 1⟩ 179 0 0) (zeiten 180 84) false = ja ∧
    alterspensionWartezeit (bsp .tod ⟨1962, 1, 1⟩ 180 180 180) (zeiten 180 84) true = offen ∧
    alterspensionWartezeit { bsp .alterspension ⟨1962, 1, 1⟩ 180 0 0 with stichtag := ⟨2021, 12, 31⟩ } (zeiten 180 84) true =
      offen ∧
    alterspensionWartezeit { bsp .alterspension ⟨1962, 1, 1⟩ 180 0 0 with stichtag := ⟨2022, 1, 1⟩ } (zeiten 180 84) true =
      ja := by decide +kernel

/-- Ruhen zählt nur für saisonale Betriebe mit mindestens vier Monaten Ausübung im Jahr. -/
theorem ruhen_nur_saisonal_neutral :
    neutral ⟨2025, 1, 1⟩ (.ruhen true 4 ja) false = ja ∧ neutral ⟨2025, 1, 1⟩ (.ruhen true 3 ja) false = nein ∧
    neutral ⟨2025, 1, 1⟩ (.ruhen false 12 ja) false = nein ∧ neutral ⟨2025, 1, 1⟩ (.ruhen true 6 nein) false = nein ∧
    neutral ⟨2025, 1, 1⟩ (.ruhen true 6 ja) true = nein ∧ neutral ⟨2025, 1, 1⟩ (.ruhen true 6 offen) false = offen := by
  decide

theorem neutrale_zeiten :
    neutral ⟨1949, 12, 31⟩ .kriegseinwirkung false = ja ∧ neutral ⟨1950, 1, 1⟩ .kriegseinwirkung false = nein ∧
    neutral ⟨1955, 12, 31⟩ .besatzung false = ja ∧ neutral ⟨1956, 1, 1⟩ .besatzung false = nein ∧
    neutral ⟨1957, 12, 31⟩ (.verpachtung false) false = ja ∧ neutral ⟨1958, 1, 1⟩ (.verpachtung false) false = nein ∧
    neutral ⟨1957, 1, 1⟩ (.verpachtung true) false = nein ∧ neutral ⟨2020, 1, 1⟩ (.anspruch .pension false) false = ja ∧
    neutral ⟨2020, 1, 1⟩ (.anspruch .pension true) false = nein ∧
    neutral ⟨2020, 1, 1⟩ (.anspruch (.versehrtenrente 50) false) false = ja ∧
    neutral ⟨2020, 1, 1⟩ (.anspruch (.versehrtenrente 49) false) false = nein ∧
    neutral ⟨2020, 1, 1⟩ (.anspruch (.beschaedigtenrente 70) true) false = ja ∧
    neutral ⟨2020, 1, 1⟩ .wartenBisAntrag false = ja ∧ neutral ⟨2020, 1, 1⟩ (.haft offen) false = offen ∧
    neutralerZeitraum true ⟨2027, 1, 5⟩ ⟨2027, 2, 9⟩ ⟨2027, 3, 1⟩ = (⟨2027, 2, 9⟩, ⟨2027, 3, 1⟩) ∧
    neutralerZeitraum false ⟨2027, 1, 5⟩ ⟨2027, 2, 9⟩ ⟨2027, 3, 1⟩ = (⟨2027, 1, 5⟩, ⟨2027, 3, 1⟩) := by decide

end AustrianLawLean.GSVG.PvWartezeit

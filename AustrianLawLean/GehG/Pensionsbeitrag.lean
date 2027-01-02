import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.GehG.Kuerzungen

/-!
# GehG 1956 §§ 22 bis 22b: Pensionsbeitrag, Pensionskasse, Dienstgeberbeitrag

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 22 (`NOR40274314`), § 22a (`NOR40274331`), § 22b (`NOR40172397`).

Zitate:
* **§ 22 GehG** (`p22/abs1`): „Der Beamte, der Anwartschaft auf Pensionsversorgung hat und auf den Abschnitt XIV des Pensionsgesetzes 1965 nicht anzuwenden ist, hat, soweit gesetzlich nicht anderes bestimmt ist, für jeden Kalendermonat seiner ruhegenussfähigen Bundesdienstzeit im voraus einen monatlichen Pensionsbeitrag zu entrichten.“
* **§ 22 GehG** (`p22/abs2a/satz2`): „Beträgt die Sonderzahlung höchstens die Hälfte der jeweiligen monatlichen Höchstbeitragsgrundlage nach § 45 ASVG, so gilt für die gesamte Sonderzahlung der für Bezugsteile bis zur monatlichen Höchstbeitragsgrundlage vorgesehene Beitragssatz.“
* **§ 22a GehG** (`p22a/abs1/satz1`): „Der Bund hat allen nach dem 31. Dezember 1954 geborenen Beamten eine betriebliche Pensionskassenzusage im Sinne des § 2 Z 1 des Betriebspensionsgesetzes (BPG), BGBl. Nr. 282/1990, und des § 3 Abs. 1 des Pensionskassengesetzes (PKG), BGBl. Nr. 281/1990, zu erteilen.“
* **§ 22b GehG** (`p22b/abs1/satz1`): „Die zuständige Dienstbehörde hat für jede Beamtin und jeden Beamten einen monatlichen Pensionsbeitrag (Dienstgeberbeitrag) in Höhe von 12,55% der Bemessungsgrundlage an die Bundesministerin oder den Bundesminister für Finanzen zu entrichten.“

Die Beitragssätze des § 22 Abs 1a stehen dort in einer Tabelle (zwei Gruppen nach dem für 2004 maßgeblichen Satz). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §22" --gericht Vwgh --text` (41 Treffer, die ersten sieben gelesen). §§ 22a, 22b nicht abgefragt.
* **VwGH Ra 2023/12/0095 (ECLI:AT:VWGH:2026:RA2023120095.L08):** Wird der Beitrag nicht monatlich einbehalten, haben die ausgezahlten Bezüge weiterhin einen gültigen Titel.
* **VwGH 2011/12/0007 (ECLI:AT:VWGH:2012:2011120007.X07):** Die Bemessungsgrundlage hängt vom gebührenden Gehalt und den ruhegenussfähigen Zulagen ab.

## Annahmen

Personenkreis: Beamtinnen und Beamte des Bundes mit Anwartschaft auf Pensionsversorgung. Beträge in Cent, Sätze in Hundertstelprozent, kaufmännisch
gerundet (das Gesetz nennt keine Rundung). Die Höchstbeitragsgrundlage (das Dreißigfache der täglichen nach § 45 Abs 1 ASVG) ist Eingabe.
Geburtsjahrgänge außerhalb der Tabelle (bis 1954 altes Recht, ab 1976 Abschnitt XIV PG) werden nicht gerechnet (`none`).

## Nicht modelliert

@nicht-modelliert 10008163/p22/abs9/satz3: Vollstreckung der Vorschreibungsbescheide nach dem VVG, Verfahrensrecht
@nicht-modelliert 10008163/p22/abs3a/satz2: Anmerkung zur Aufhebung des Abs 4 ohne Normtext
@nicht-modelliert 10008163/p22a/abs1/satz2: Abschluss von Kollektiv- und Pensionskassenvertrag „kann“ der Bund; Vertragswerk außerhalb des Gesetzes
@nicht-modelliert 10008163/p22a/abs1/satz3: Anwendbarkeit des BPG; Rechte daraus sind dort geregelt
@nicht-modelliert 10008163/p22a/abs2/satz1: Kollektivvertrag abweichend von ArbVG und BPG, Organisationsrecht
@nicht-modelliert 10008163/p22a/abs2/satz2: Inhalt des Kollektivvertrags ohne eigene Rechnung
@nicht-modelliert 10008163/p22a/abs2/satz3: Anwendung des ArbVG auf den Kollektivvertrag, kollektives Recht
@nicht-modelliert 10008163/p22a/abs2/satz4: Kundmachungspflicht des Bundes
@nicht-modelliert 10008163/p22a/abs3: Vertretung des Bundes beim Vertragsabschluss
@nicht-modelliert 10008163/p22a/abs4/satz1: Landeslehrer, nicht Personenkreis dieses Moduls (Bundesbeamte); Länderrecht der Pensionskassenvorsorge
@nicht-modelliert 10008163/p22a/abs4/z1: Landeslehrer, überbetriebliche Zusage
@nicht-modelliert 10008163/p22a/abs4/z2: Landeslehrer, Vertretung durch das Land
@nicht-modelliert 10008163/p22a/abs4/z3: Landeslehrer, unmittelbare Anwendbarkeit des Kollektivvertrags
@nicht-modelliert 10008163/p22a/abs4/z4: Landeslehrer, ArbVG und BPG
@nicht-modelliert 10008163/p22a/abs4a/satz1: Landeslehrer, Erfüllungsweg der Länder
@nicht-modelliert 10008163/p22a/abs4a/z1/satz1: Landeslehrer, Anpassungsbestimmungen im Kollektivvertrag
@nicht-modelliert 10008163/p22a/abs4a/z1/satz2: Landeslehrer, Angebot der Bundespensionskasse
@nicht-modelliert 10008163/p22a/abs4a/z2/satz1: Landeslehrer, Verordnung des Landes
@nicht-modelliert 10008163/p22a/abs4a/z2/satz2: Landeslehrer, Annahme des Angebots
@nicht-modelliert 10008163/p22a/abs4a/z2/satz3: Landeslehrer, Mitteilungspflicht des Landes
@nicht-modelliert 10008163/p22a/abs4a/z2/satz4: Landeslehrer, Rückwirkung im Jahr 2009
@nicht-modelliert 10008163/p22a/abs4a/z3/satz1: Landeslehrer, Geltung des Kollektivvertrags
@nicht-modelliert 10008163/p22a/abs4a/z3/satz2: Landeslehrer, Änderungen des Pensionskassenvertrags
@nicht-modelliert 10008163/p22a/abs4a/z4: Landeslehrer, Wirksamwerden der Kündigung
@nicht-modelliert 10008163/p22a/abs4a/z5/satz1: Landeslehrer, Aufhebung der Verordnung
@nicht-modelliert 10008163/p22a/abs4a/z5/lita: Landeslehrer, Aufhebungsgrund Änderung des Kollektivvertrags
@nicht-modelliert 10008163/p22a/abs4a/z5/litb: Landeslehrer, Aufhebungsgrund Vertragsänderung
@nicht-modelliert 10008163/p22a/abs4a/z5/litc: Landeslehrer, Aufhebungsgrund Vertragsverletzung
@nicht-modelliert 10008163/p22a/abs4a/z5/s1: Landeslehrer, Dreimonatsfrist der Mitteilung
@nicht-modelliert 10008163/p22a/abs4a/z6/satz1: Landeslehrer, Nachwirkung
@nicht-modelliert 10008163/p22a/abs4a/z6/satz2: Landeslehrer, neuer Kollektivvertrag
@nicht-modelliert 10008163/p22a/abs4b/satz1: Landeslehrer, Wegfall der Verpflichtung
@nicht-modelliert 10008163/p22a/abs4b/satz2: Landeslehrer, Rechte der Anwartschaftsberechtigten nach BPG
@nicht-modelliert 10008163/p22a/abs5/satz1: Post und nach PTSG zugewiesene Beamte, Maßgaben zum Vertragswerk
@nicht-modelliert 10008163/p22a/abs5/z1: Post, überbetriebliche Zusage
@nicht-modelliert 10008163/p22a/abs5/z2: Post, Vertretung und Vertragspartner
@nicht-modelliert 10008163/p22a/abs5/z3: Post, unmittelbare Anwendbarkeit des Kollektivvertrags
@nicht-modelliert 10008163/p22b/abs4: Anrechnung der Dienstgeberbeiträge auf Beiträge zur Deckung des Pensionsaufwandes, Rechnung zwischen Rechtsträgern
@nicht-modelliert 10008163/p22/abs15/s1/satz2: Weitergeltung der Verweise auf die Fassungen des Jahres 2004

Mutation (`tools/mutiere.py`): Nach dem Beispiel mit allen Tabellenzeilen und dem Fall zwischen einem Drittel und der halben
Höchstbeitragsgrundlage bleiben keine bekannten Überlebenden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 22b GehG 1956, VwGH Ra 2023/12/0095 | `gehg_pensionsbeitrag_jahrgang_1975`, `gehg_sonderzahlung_halbe_hoechstgrundlage`

namespace AustrianLawLean.GehG.Pensionsbeitrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-! ## Wer zahlt (§ 22 Abs 1, 15) -/

/-- § 22 Abs 1 und Abs 15: Welches Recht den Beitrag regelt: die geltende Fassung für Anwartschaftsberechtigte, auf die Abschnitt XIV des PG 1965 nicht
    anzuwenden ist; für vor dem 1. Jänner 1955 Geborene die Fassung 2004. Ohne Anwartschaft oder mit Abschnitt XIV folgt keine Beitragspflicht aus
    Abs 1. @key 10008163/p22/abs1 @key 10008163/p22/abs15/satz1 @key 10008163/p22/abs15/z1 @key 10008163/p22/abs15/z2
    @key 10008163/p22/abs15/s1/satz1 -/
inductive Recht where
  | geltend | fassung2004 | keinAnspruchAusAbs1
  deriving DecidableEq, Repr

def recht (anwartschaft abschnittXIV : Bool) (geburtsjahr : Nat) : Recht :=
  if !anwartschaft || abschnittXIV then .keinAnspruchAusAbs1 else if geburtsjahr < 1955 then .fassung2004 else .geltend

example : recht true false 1970 = .geltend ∧ recht true false 1955 = .geltend ∧ recht true false 1954 = .fassung2004 ∧
    recht false false 1970 = .keinAnspruchAusAbs1 ∧ recht true true 1970 = .keinAnspruchAusAbs1 := by decide

/-! ## Beitragssätze (§ 22 Abs 1a) -/

/-- Der 2004 für den Monatsbezug maßgebliche Beitragssatz. -/
inductive Gruppe where
  | satz1255 | satz1105
  deriving DecidableEq, Repr

/-- § 22 Abs 1a: Sätze in Hundertstelprozent `(bis Höchstbeitragsgrundlage, darüber)` nach Gruppe und Geburtsjahr. Für die Gruppe 12,55 % nur die
    Jahrgänge 1955 bis 1959. `none` außerhalb der Tabelle. @key 10008163/p22/abs1a -/
def saetze : Gruppe → Nat → Option (Nat × Nat)
  | .satz1255, 1959 => some (1221, 1072)
  | .satz1255, 1958 => some (1226, 1079)
  | .satz1255, 1957 => some (1231, 1122)
  | .satz1255, 1956 => some (1235, 1147)
  | .satz1255, 1955 => some (1240, 1173)
  | .satz1105, 1975 => some (1068, 590)
  | .satz1105, 1974 => some (1069, 612)
  | .satz1105, 1973 => some (1071, 635)
  | .satz1105, 1972 => some (1073, 657)
  | .satz1105, 1971 => some (1074, 679)
  | .satz1105, 1970 => some (1076, 701)
  | .satz1105, 1969 => some (1077, 723)
  | .satz1105, 1968 => some (1079, 745)
  | .satz1105, 1967 => some (1081, 767)
  | .satz1105, 1966 => some (1082, 789)
  | .satz1105, 1965 => some (1084, 811)
  | .satz1105, 1964 => some (1085, 833)
  | .satz1105, 1963 => some (1087, 856)
  | .satz1105, 1962 => some (1089, 878)
  | .satz1105, 1961 => some (1090, 900)
  | .satz1105, 1960 => some (1092, 922)
  | .satz1105, 1959 => some (1093, 944)
  | .satz1105, 1958 => some (1095, 966)
  | .satz1105, 1957 => some (1097, 988)
  | .satz1105, 1956 => some (1098, 1010)
  | .satz1105, 1955 => some (1100, 1032)
  | _, _ => none

example : saetze .satz1255 1959 = some (1221, 1072) ∧ saetze .satz1255 1960 = none ∧ saetze .satz1255 1954 = none ∧
    saetze .satz1105 1960 = some (1092, 922) ∧ saetze .satz1105 1976 = none ∧ saetze .satz1105 1954 = none := by decide

/-- § 22 Abs 1 und 1a: Monatsbeitrag in Cent aus der Bemessungsgrundlage: der Satz bis zur Höchstbeitragsgrundlage (`hbg`) für den Teil bis dahin, der
    niedrigere für den Teil darüber. Nur wenn Abs 1 greift (`recht` ist geltend: Anwartschaft, kein Abschnitt XIV PG, ab 1955 geboren), sonst `none`. -/
def monatsbeitrag (anwartschaft abschnittXIV : Bool) (g : Gruppe) (geburtsjahr grundlage hbg : Nat) : Option Nat :=
  if recht anwartschaft abschnittXIV geburtsjahr != .geltend then none
  else (saetze g geburtsjahr).map fun (bis_, ueber) => rundeKaufm (min grundlage hbg * bis_ + (grundlage - hbg) * ueber) 10000

/-- Befund: Wer 1975 geboren ist, zahlt von 7 000 Euro Grundlage bei 6 000 Euro Höchstbeitragsgrundlage 640,80 Euro bis zur Grenze und 59 Euro darüber. -/
theorem gehg_pensionsbeitrag_jahrgang_1975 :
    monatsbeitrag true false .satz1105 1975 700000 600000 = some 69980 ∧ monatsbeitrag true false .satz1105 1975 500000 600000 = some 53400 ∧
    monatsbeitrag true false .satz1105 1976 500000 600000 = none ∧ monatsbeitrag false false .satz1105 1975 500000 600000 = none ∧
    monatsbeitrag true true .satz1105 1975 500000 600000 = none := by decide

/-- § 22 Abs 2a Satz 1 bis 3: Beitrag von der Sonderzahlung: höchstens die halbe Höchstbeitragsgrundlage zum unteren Bezugsteil-Satz, der Rest zum
    oberen. @key 10008163/p22/abs2a/satz1 @key 10008163/p22/abs2a/satz2 @key 10008163/p22/abs2a/satz3 -/
def beitragSonderzahlung (anwartschaft abschnittXIV : Bool) (g : Gruppe) (geburtsjahr sonderzahlung hbg : Nat) : Option Nat :=
  if recht anwartschaft abschnittXIV geburtsjahr != .geltend then none
  else (saetze g geburtsjahr).map fun (bis_, ueber) =>
    rundeKaufm (min (2 * sonderzahlung) hbg * bis_ + (2 * sonderzahlung - hbg) * ueber) 20000

/-- Befund: Eine Sonderzahlung bis zur halben Höchstbeitragsgrundlage wird ganz mit dem Satz für Bezugsteile bis zur Grundlage belegt. -/
theorem gehg_sonderzahlung_halbe_hoechstgrundlage :
    beitragSonderzahlung true false .satz1105 1975 300000 600000 = some 32040 ∧
    beitragSonderzahlung true false .satz1105 1975 400000 600000 = some 37940 ∧ beitragSonderzahlung true false .satz1105 1976 1 1 = none ∧
    beitragSonderzahlung true true .satz1105 1975 300000 600000 = none := by decide

/-! ## Bemessungsgrundlage (§ 22 Abs 2, 3, 3a, 5, 12) -/

/-- § 22 Abs 2: Gehalt, als ruhegenussfähig erklärte Zulagen (beide nach der besoldungsrechtlichen Stellung) und anspruchsbegründende Nebengebühren
    nach § 59 Abs 1 PG. @key 10008163/p22/abs2/satz1 @key 10008163/p22/abs2/z1/lita @key 10008163/p22/abs2/z1/litb @key 10008163/p22/abs2/z1/s1
    @key 10008163/p22/abs2/z2 -/
def bemessungsgrundlage (gehalt ruhegenussfaehigeZulagen anspruchsbegruendendeNebengebuehren : Nat) : Nat :=
  gehalt + ruhegenussfaehigeZulagen + anspruchsbegruendendeNebengebuehren

/-- Warum die Geldleistungen vermindert sind. -/
inductive Minderung where
  /-- Abs 3: Herabsetzung nach §§ 50a, 50b, 50e, 50g BDG oder Teilzeit nach MSchG oder VKG. -/
  | herabsetzungOderElternteilzeit
  /-- Abs 3a: Herabsetzung nach § 78d Abs 1 Z 2 BDG. -/
  | herabsetzung78d
  /-- Abs 5: ermäßigte Lehrverpflichtung (BLVG § 8 Abs 2 Z 1, LDG § 44 Abs 1 Z 1, LLDG § 44 Abs 1 Z 1). -/
  | lehrverpflichtungErmaessigt
  /-- Abs 12: Rahmenzeit (Sabbatical). -/
  | rahmenzeit
  deriving DecidableEq, Repr

/-- Nach welcher Bestimmung die Höhe der Geldleistungen in der Grundlage folgt. -/
inductive Hoehe where
  | p12eAbs1und4 | p12eAbs1 | p12eAbs2 | p12gAbs1und2
  deriving DecidableEq, Repr

/-- § 22 Abs 3, 3a, 5 und 12: Die Grundlage umfasst die Geldleistungen in der Höhe nach § 12e Abs 1 und 4 (Abs 3), § 12e Abs 1 (Abs 3a),
    § 12e Abs 2 (Abs 5) oder § 12g Abs 1 und 2 (Abs 12), siehe `GehG.Kuerzungen`. Zu Abs 3a steht im RIS seit der Fassung ab 2014 „§ 12e Abs. 2“;
    kundgemacht ist „§ 12e Abs. 1“ (BGBl. I Nr. 87/2002 Z 16a, seither nicht geändert). Gerechnet wird mit dem kundgemachten Text. @key 10008163/p22/abs3/satz1 @key 10008163/p22/abs3/z1 @key 10008163/p22/abs3/z2 @key 10008163/p22/abs3/s1
    @key 10008163/p22/abs3a/satz1 @key 10008163/p22/abs5 @key 10008163/p22/abs12 -/
def hoehe : Minderung → Hoehe
  | .herabsetzungOderElternteilzeit => .p12eAbs1und4
  | .herabsetzung78d => .p12eAbs1
  | .lehrverpflichtungErmaessigt => .p12eAbs2
  | .rahmenzeit => .p12gAbs1und2

example : hoehe .herabsetzungOderElternteilzeit = .p12eAbs1und4 ∧ hoehe .herabsetzung78d = .p12eAbs1 ∧ hoehe .lehrverpflichtungErmaessigt = .p12eAbs2 ∧
    hoehe .rahmenzeit = .p12gAbs1und2 ∧ bemessungsgrundlage 300000 20000 5000 = 325000 := by decide

/-! ## Entfallene Bezüge, Bezug ohne Anspruch (§ 22 Abs 6 bis 11a) -/

/-- Warum Bezüge entfallen oder gekürzt sind, und ob dennoch Beitrag zu leisten ist. -/
inductive Entfall where
  /-- Abs 6: Dienstfreistellung für Gemeindemandatare (§ 78a BDG), Kürzung nach § 12e Abs 1. -/
  | gemeindemandat78a
  /-- Abs 6a: Außerdienststellung nach § 78b BDG. -/
  | ausserdienst78b
  /-- Abs 7: nach § 17 Abs 1 BDG freigestellt oder nach § 17 Abs 3, 4 letzter Satz oder § 19 BDG außer Dienst gestellt. -/
  | mandat17oder19
  /-- Abs 8: Kürzung nach § 12d Abs 1 letzter Satz. -/
  | kuerzung12d
  /-- Abs 8a: Bezüge nach Art I § 4 Abs 1 Bezügebegrenzungsgesetz stillgelegt. -/
  | stillgelegt
  /-- Abs 10 Z 1: Karenz nach MSchG oder VKG oder Karenzurlaub nach § 75c BDG. -/
  | karenz
  /-- Abs 10 Z 2: gänzliche Dienstfreistellung nach § 78d Abs 1 Z 3 BDG. -/
  | freistellung78dZ3
  /-- Abs 10 Z 3: Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzZivildienst
  /-- Abs 10 Z 4: Begleitung von Kindern bei Rehabilitation (§ 78f BDG). -/
  | rehabilitationsbegleitung78f
  /-- Abs 10 Z 4 Satz 2: Karenzurlaub zur Pflege eines behinderten Kindes (§ 75c Abs 1 Z 1 BDG). -/
  | karenzBehindertesKind
  deriving DecidableEq, Repr

/-- Wer den Beitrag für die entfallenden Bezüge trägt. -/
inductive Traeger where
  | beamter | ausgleichsfonds | niemand
  deriving DecidableEq, Repr

/-- § 22 Abs 6 bis 8a und 10: Wer für die Zeit den Beitrag trägt. Für die Zeit der Karenz zur Pflege eines behinderten Kindes trägt ihn der
    Ausgleichsfonds für Familienbeihilfen, in den übrigen Fällen des Abs 10 entfällt er. @key 10008163/p22/abs6/satz1 @key 10008163/p22/abs6a
    @key 10008163/p22/abs7/satz1 @key 10008163/p22/abs8 @key 10008163/p22/abs8a @key 10008163/p22/abs10/satz1 @key 10008163/p22/abs10/z1
    @key 10008163/p22/abs10/z2 @key 10008163/p22/abs10/z3 @key 10008163/p22/abs10/z4/satz1 @key 10008163/p22/abs10/z4/satz2 -/
def traeger : Entfall → Traeger
  | .gemeindemandat78a | .ausserdienst78b | .mandat17oder19 | .kuerzung12d | .stillgelegt => .beamter
  | .karenz | .freistellung78dZ3 | .praesenzZivildienst | .rehabilitationsbegleitung78f => .niemand
  | .karenzBehindertesKind => .ausgleichsfonds

example : [Entfall.gemeindemandat78a, .ausserdienst78b, .mandat17oder19, .kuerzung12d, .stillgelegt, .karenz, .freistellung78dZ3, .praesenzZivildienst,
    .rehabilitationsbegleitung78f, .karenzBehindertesKind].map traeger = [.beamter, .beamter, .beamter, .beamter, .beamter, .niemand, .niemand, .niemand,
    .niemand, .ausgleichsfonds] := by decide

/-- § 22 Abs 6 Satz 2: Beim Gemeindemandat ist die Grundlage die Dienstbezüge nach § 12d Abs 4 im Ausmaß der Dienstfreistellung, von denen ein
    Beitrag nach Abs 2 zu leisten wäre. @key 10008163/p22/abs6/satz2 -/
def grundlageMandat (beitragspflichtigeBezuege freistellungProzent : Nat) : Nat := rundeKaufm (beitragspflichtigeBezuege * freistellungProzent) 100

/-- § 22 Abs 7 Satz 2: Von Geldleistungen für Mehrleistungen ist nur Beitrag zu leisten, soweit sie während der Dienstfreistellung tatsächlich
    gebührten. @key 10008163/p22/abs7/satz2 -/
def mehrleistungBeitragspflichtig (tatsaechlichGebuehrt fiktiv : Nat) : Nat := min tatsaechlichGebuehrt fiktiv

example : grundlageMandat 400000 25 = 100000 ∧ mehrleistungBeitragspflichtig 100 300 = 100 ∧ mehrleistungBeitragspflichtig 300 100 = 100 := by decide

/-- Wie der Beitrag erhoben wird. -/
inductive Erhebung where
  | einbehalt | bescheid
  deriving DecidableEq, Repr

/-- § 22 Abs 9 Satz 1, 2: Einbehalt von den Bezügen; für Monate ohne Bezüge Vorschreibung mit Bescheid. Nichteinbehalt lässt den Bezugstitel
    unberührt (VwGH Ra 2023/12/0095). @key 10008163/p22/abs9/satz1 @key 10008163/p22/abs9/satz2 -/
def erhebung (bezuegeGebuehren : Bool) : Erhebung := if bezuegeGebuehren then .einbehalt else .bescheid

/-- § 22 Abs 9 Satz 4, 5: Zahlungserleichterungen bei der Vorschreibung aus berücksichtigungswürdigen Gründen auf Antrag („können“); gesetzliche
    Änderungen der Grundlage brauchen keinen Bescheid, die neue Höhe ist mitzuteilen. @key 10008163/p22/abs9/satz4 @key 10008163/p22/abs9/satz5 -/
def zahlungserleichterung (antrag : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  if antrag then beruecksichtigungswuerdig.und .offen else .nein

def neuerBescheidNoetig (aenderungKraftGesetzes : Bool) : Wertung := if aenderungKraftGesetzes then .nein else .offen

example : erhebung true = .einbehalt ∧ erhebung false = .bescheid ∧ zahlungserleichterung true .ja = .offen ∧ zahlungserleichterung true .nein = .nein ∧
    zahlungserleichterung false .ja = .nein ∧ neuerBescheidNoetig true = .nein ∧ neuerBescheidNoetig false = .offen := by decide

/-- § 22 Abs 9a: Während anrechenbarer Dienstfreistellung mit Entfall der Bezüge ist die Grundlage der Monatsbezug ohne Karenzierung, für Beitrag und
    Dienstgeberbeitrag (§ 22b Abs 5 Satz 1). Ausgenommen die Karenzurlaube zur Pflege eines behinderten Kindes oder pflegebedürftiger
    Angehöriger (`none`, der Absatz regelt sie nicht). @key 10008163/p22/abs9a -/
def grundlageBeiFreistellung (pflegeKarenzurlaub : Bool) (monatsbezugOhneKarenz : Nat) : Option Nat :=
  if pflegeKarenzurlaub then none else some monatsbezugOhneKarenz

/-- § 22 Abs 11 Satz 1 bis 3: Rechtmäßig entrichtete Beiträge werden nicht zurückgezahlt; erhält der Bund für die Karenzurlaubszeit einen
    Überweisungsbetrag, ist er auf die Monate gleich aufzuteilen und die Beiträge insoweit zu erstatten, als sie gedeckt sind.
    @key 10008163/p22/abs11/satz1 @key 10008163/p22/abs11/satz2 @key 10008163/p22/abs11/satz3 -/
def erstattung (beitraegeJeMonat ueberweisungsbetrag monate : Nat) : Option Nat :=
  if monate = 0 then none else some (min beitraegeJeMonat (ueberweisungsbetrag / monate) * monate)

/-- § 22 Abs 11a: Bei Karenzierung zum Dienst bei der EU und beantragter Anrechnung ist der dafür beim Bund eingelangte Gegenwert gleichmäßig auf die
    Monate zu verteilen (Satz 1); gedeckte Beiträge werden erstattet (Satz 2), ein Rest an die Person (Satz 3). Ein Antrag nach § 12 Abs 1 EUB-SVG
    gilt als Antrag nach § 75a Abs 3 BDG (Satz 4). Ergebnis: an die Person auszuzahlender Betrag `(erstattet, Rest)`.
    @key 10008163/p22/abs11a/satz1 @key 10008163/p22/abs11a/satz2 @key 10008163/p22/abs11a/satz3 @key 10008163/p22/abs11a/satz4 -/
def euGegenwert (entrichtet gegenwert : Nat) : Nat × Nat := (min entrichtet gegenwert, gegenwert - entrichtet)

example : grundlageBeiFreistellung false 400000 = some 400000 ∧ grundlageBeiFreistellung true 400000 = none ∧ erstattung 100 1200 12 = some 1200 ∧
    erstattung 100 600 12 = some 600 ∧ erstattung 100 2400 12 = some 1200 ∧ erstattung 100 100 0 = none ∧ euGegenwert 500 800 = (500, 300) ∧
    euGegenwert 500 300 = (300, 0) := by decide

/-! ## Sonderfälle (§ 22 Abs 13 bis 14) -/

/-- § 22 Abs 13: Außerdienststellung nach Art 147 Abs 2 vierter Satz B-VG: Die Zeit zählt für zeitabhängige Rechte nur, wenn binnen dem ersten Jahr der
    Außerdienststellung beantragt; dann sind Beiträge von den entfallenden Bezügen und Sonderzahlungen zu entrichten. `ja`: zählt und Beitrag. Ein Antrag vor Beginn der Außerdienststellung
    ist nicht geregelt (`offen`).
    @key 10008163/p22/abs13/satz1 @key 10008163/p22/abs13/satz2 -/
def zaehlt147 (beginn antrag : Datum) : Wertung :=
  if Datum.lt antrag beginn then .offen else if Datum.lt antrag (Datum.plusMonate beginn 12) then .ja else .nein

example : zaehlt147 ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja ∧ zaehlt147 ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .nein ∧
    zaehlt147 ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ zaehlt147 ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-- § 22 Abs 13a: Mitglieder des Verfassungsgerichtshofs können beantragen, dass die Grundlage auch die durch Herabsetzung der Wochendienstzeit oder
    Auslastung entfallenen Bezüge umfasst, auch ganz oder teilweise für die Zeit seit der Ernennung. @key 10008163/p22/abs13a/satz1
    @key 10008163/p22/abs13a/satz2 -/
def grundlageVfgh (mitgliedVfgh antrag : Bool) (gekuerzt entfallen : Nat) : Nat := if mitgliedVfgh && antrag then gekuerzt + entfallen else gekuerzt

/-- § 22 Abs 14: Ausgegliederte Einrichtungen leisten während anrechenbarer Dienstfreistellung den vorgesehenen Beitrag zur Deckung des
    Pensionsaufwandes weiter, soweit bundesgesetzlich nichts anderes angeordnet ist. @key 10008163/p22/abs14 -/
def ausgegliedertZahlt (ausgegliederteEinrichtung anderesAngeordnet anrechenbareFreistellung : Bool) : Bool :=
  ausgegliederteEinrichtung && anrechenbareFreistellung && !anderesAngeordnet

example : grundlageVfgh true true 300 100 = 400 ∧ grundlageVfgh true false 300 100 = 300 ∧ grundlageVfgh false true 300 100 = 300 ∧
    ausgegliedertZahlt true false true = true ∧ ausgegliedertZahlt true true true = false ∧ ausgegliedertZahlt false false true = false ∧
    ausgegliedertZahlt true false false = false := by decide

/-! ## Pensionskasse und Dienstgeberbeitrag (§§ 22a, 22b) -/

/-- § 22a Abs 1 Satz 1: Anspruch auf eine Pensionskassenzusage des Bundes für nach dem 31. Dezember 1954 geborene Beamte; Landeslehrer und Post nach
    Abs 4 bis 5. Für früher Geborene verlangt der Satz keine. @key 10008163/p22a/abs1/satz1 -/
def pensionskassenzusage (geburtstag : Datum) : Bool := Datum.lt ⟨1954, 12, 31⟩ geburtstag

example : pensionskassenzusage ⟨1955, 1, 1⟩ = true ∧ pensionskassenzusage ⟨1954, 12, 31⟩ = false := by decide +kernel

/-- § 22b Abs 1 und 3: Dienstgeberbeitrag: 12,55 % derselben Bemessungsgrundlage wie der Pensionsbeitrag, monatlich und auch von der Sonderzahlung
    nach § 3 Abs 3. @key 10008163/p22b/abs1/satz1 @key 10008163/p22b/abs1/satz2 @key 10008163/p22b/abs3 -/
def dienstgeberbeitrag (grundlageOderSonderzahlung : Nat) : Nat := rundeKaufm (grundlageOderSonderzahlung * 1255) 10000

example : dienstgeberbeitrag 400000 = 50200 ∧ dienstgeberbeitrag 100 = 13 := by decide

/-- § 22b Abs 2: Die Pflicht trifft für Bundesbeamte stets; für Landeslehrpersonen nur insoweit, als der Bund die Aktivitätsbezüge zur Gänze trägt.
    @key 10008163/p22b/abs2 -/
def dgbPflicht (landeslehrperson bundTraegtAktivbezuegeGanz : Bool) : Bool := !landeslehrperson || bundTraegtAktivbezuegeGanz

/-- Wer den Dienstgeberbeitrag während einer Dienstfreistellung trägt. -/
inductive DgbTraeger where
  | beamter | dienstgeber
  deriving DecidableEq, Repr

/-- § 22b Abs 5: Während einer auf Antrag gewährten anrechenbaren Dienstfreistellung trägt ihn die Person, wenn sie einen Pensionsbeitrag zu leisten
    hat; bei Karenzurlauben kraft Gesetzes und Freistellungen nach §§ 17, 19, 78b oder 160 BDG weiterhin der Dienstgeber. In anderen Lagen sagt
    Abs 5 nichts (`none`). @key 10008163/p22b/abs5/satz1 @key 10008163/p22b/abs5/satz2 -/
def dgbTraeger (kraftGesetzesOderBdg17f aufAntragAnrechenbar pensionsbeitragZuLeisten : Bool) : Option DgbTraeger :=
  if kraftGesetzesOderBdg17f then some .dienstgeber
  else if aufAntragAnrechenbar && pensionsbeitragZuLeisten then some .beamter else none

example : dgbTraeger true false true = some .dienstgeber ∧ dgbTraeger true false false = some .dienstgeber ∧
    dgbTraeger false true true = some .beamter ∧ dgbTraeger false true false = none ∧ dgbTraeger false false true = none ∧
    dgbPflicht false false = true ∧ dgbPflicht true true = true ∧ dgbPflicht true false = false := by decide

/-! ## Die Tabelle des Abs 1a ein zweites Mal -/

example : [1959, 1958, 1957, 1956, 1955].map (saetze .satz1255) =
    [some (1221, 1072), some (1226, 1079), some (1231, 1122), some (1235, 1147), some (1240, 1173)] := by decide

example : [1975, 1974, 1973, 1972, 1971, 1970, 1969, 1968, 1967, 1966, 1965].map (saetze .satz1105) =
    [some (1068, 590), some (1069, 612), some (1071, 635), some (1073, 657), some (1074, 679), some (1076, 701), some (1077, 723),
      some (1079, 745), some (1081, 767), some (1082, 789), some (1084, 811)] := by decide

example : [1964, 1963, 1962, 1961, 1960, 1959, 1958, 1957, 1956, 1955].map (saetze .satz1105) =
    [some (1085, 833), some (1087, 856), some (1089, 878), some (1090, 900), some (1092, 922), some (1093, 944), some (1095, 966),
      some (1097, 988), some (1098, 1010), some (1100, 1032)] := by decide

example : beitragSonderzahlung true false .satz1105 1975 250000 600000 = some 26700 := by decide

end AustrianLawLean.GehG.Pensionsbeitrag

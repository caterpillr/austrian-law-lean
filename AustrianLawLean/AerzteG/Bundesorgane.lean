import AustrianLawLean.AerzteG.Bundeskammer
import AustrianLawLean.AerzteG.Kammerorgane
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Organe der Österreichischen Ärztekammer (§§ 121 bis 128a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 121 (`NOR40072029`), § 122 (`NOR40170094`), § 123 (`NOR40114457`), § 124 (`NOR40120384`), § 125 (`NOR40280373`),
§ 126 (`NOR40260710`), § 127 (`NOR40072046`), § 128 (`NOR40279717`), § 128a (`NOR40260711`).

Dieselben Regeln wie in den Landeskammern werden aus `Kammerorgane` verwendet: Ablehnung der Gegenzeichnung
(`gegenzeichnungAblehnbar`), Veto und Vorlage der Kurienbeschlüsse (`vetoWirksam`, `vorlageRechtzeitig`), schriftliche
Abstimmung in der Kurie (`schriftlichBeschlossen`), engere Wahl (`engereWahl`).

Zitate:
* **§ 121 Abs 7** (Auszug): „… auf sechs Stimmen bei 600 bis 1 099 Kammerangehörigen, … usw.“
* **§ 121 Abs 8 Satz 3:** „Die zweite Hälfte des auf die jeweilige Ärztekammer fallenden Stimmgewichtes wird auf die
  Landeskurienobmänner im Verhältnis der von ihnen vertretenen Kurienmitglieder aufgeteilt.“
* **§ 128 Abs 4 Satz 3:** „Bei Stimmengleichheit gibt die Stimme des Präsidenten den Ausschlag (Dirimierungsrecht).“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze): Justiz kein Treffer zu §§ 121 bis 128a (beide Schreibweisen). Nur Rechtssätze gelesen:
* **VwGH Ra 2023/11/0065** (`ECLI:AT:VWGH:2024:RA2023110065.L04`): Seit BGBl I 172/2021 entscheidet der Präsident der
  Österreichischen Ärztekammer über Anrechnungen nach § 14 (§ 125 Abs 4 Satz 2 in dieser Fassung).
* **VfGH G242/2018** (2019-03-13, Leitsatz): Aufhebung von Bestimmungen über die Zuständigkeit des Präsidenten zur
  Entscheidung über die Ärzteliste im übertragenen Wirkungsbereich (Bindung an Weisungen des Bundesministers ohne
  Landeshauptmann); ältere Fassung.
* **VfGH E4563/2024** (2025-09-23): Beschwerde zur Beschlussfähigkeit bei der Wahl des Bundeskurienobmanns abgelehnt.
* **VfGH G101/2022** (2022-09-28): Die Ermächtigung der Bundeskurie zum Not- und Bereitschaftsdienst ist nicht
  verfassungswidrig (Wie, nicht Ob; siehe `Kammerwahl`/Paket 3).

## Spannungen

### Zwei Absätze 4 in § 125

**Art:** Wortlaut. **Wortlaut:** § 125 enthält nach dem Text einen Abs 4; das RIS vermerkt, es gebe seit BGBl I 172/2021 zwei
als Abs 4 bezeichnete Absätze und es sei unklar, welcher durch BGBl I 65/2026 ersetzt wurde.
**Modell:** `mitzeichnungFinanzreferent` und `praesidentEntscheidetMitBescheid` rechnen den abgedruckten Abs 4.

### Nachwahl „aus ihrer Mitte“

**Art:** Wortlaut. **Wortlaut:** § 122 Z 1 und § 125 Abs 2 lassen zum Präsidenten und in die anderen Ämter nur Präsidenten der
Ärztekammern wählen; bei der Nachwahl nach § 125 Abs 9 wählt die Vollversammlung „aus ihrer Mitte“, und ihr gehören auch
Kurienobleute an (§ 121 Abs 1).
**Modell:** `nachwaehlbar` bejaht Kammerpräsidenten und lässt andere Mitglieder der Vollversammlung offen.

### Gegenzeichnung verweist auf Abs 4

**Art:** Wortlaut. **Wortlaut:** § 127 Abs 2 verlangt die Gegenzeichnung des Präsidenten „(§ 125 Abs. 4)“; die Gegenzeichnung
der Bundeskurien-Geschäftsstücke steht in § 125 Abs 5.
**Modell:** `gegenzeichnungBundeskurieErforderlich` verlangt sie.

### Anteil der Kurien am Stimmgewicht geht nicht immer auf

**Art:** Wortlaut. **Wortlaut:** § 121 Abs 8 teilt die zweite Hälfte des Stimmgewichts im Verhältnis der Kurienmitglieder; ganze
Stimmen ergeben sich nicht immer, und eine Rundung sagt das Gesetz nicht.
**Modell:** `kurienanteile` liefert dann `none`.

### Novellenanweisung zu § 128a nicht einarbeitbar

**Art:** Wortlaut. **Wortlaut:** Die Novelle BGBl I 17/2023 ordnet an, „§ 128 Abs. 5 Z 2 und 3“ neu zu fassen; § 128 hat keinen
Abs 5, die Anweisung konnte laut RIS nicht eingearbeitet werden. Gemeint ist offenbar § 128a Abs 5.
**Modell:** § 128a Abs 5 wird nicht gerechnet.

## Annahmen

* Beschlüsse sind nur gültig, wenn die Beschlussfähigkeit vorliegt; Stimmen sind als abgegebene gültige Stimmen ohne
  Enthaltungen gezählt. Ein Mehrheitserfordernis verlangt mindestens eine Ja-Stimme.
* Die Hälfte des Präsidenten und die zweite Hälfte sind gleich groß, weil das Stimmgewicht immer gerade ist.
* Die vier Wochen für die Einberufung nach einem Vertrauensentzug zählen wir ab dem Entzug; das Gesetz nennt diesen Beginn nur für
  die zwei Monate bis zur Tagung.
* Beim Stimmgewicht unter 600 Kammerangehörigen gelten vier Stimmen („jedenfalls mindestens vier“).

## Nicht modelliert

* `@nicht-modelliert 10011138/p121/abs1/satz1: Zusammensetzung der Vollversammlung`
* `@nicht-modelliert 10011138/p121/abs1/satz2: Sitzrecht`
* `@nicht-modelliert 10011138/p121/abs2: Einberufung durch den Präsidenten`
* `@nicht-modelliert 10011138/p121/abs3/satz1: ordentliche Tagungen im Frühjahr und Herbst`
* `@nicht-modelliert 10011138/p121/abs3/satz5: Der Präsident darf jederzeit von sich aus einberufen`
* `@nicht-modelliert 10011138/p121/abs4: Vorsitz`
* `@nicht-modelliert 10011138/p121/abs8/satz4: Vertretung des verhinderten Kurienobmanns nach § 85 Abs 1`
* `@nicht-modelliert 10011138/p121/abs10: Besorgung durch das Präsidium in dringenden Fällen (kann)`
* `@nicht-modelliert 10011138/p122/t1/satz1: Aufgabenkatalog der Vollversammlung`
* `@nicht-modelliert 10011138/p122/z1-7: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p123/abs1/satz1: Zusammensetzung des Vorstands`
* `@nicht-modelliert 10011138/p123/abs1/satz2: Stellvertreter (kann)`
* `@nicht-modelliert 10011138/p123/abs2/satz1: Einberufung und Leitung`
* `@nicht-modelliert 10011138/p123/abs2/satz3: eine Stimme je Mitglied; in vorstandBeschluss vorausgesetzt`
* `@nicht-modelliert 10011138/p123/abs3/satz1: Generalzuständigkeit des Vorstands`
* `@nicht-modelliert 10011138/p123/abs3/satz2: Aufgaben „dazu gehören auch“`
* `@nicht-modelliert 10011138/p123/abs3/z1-2: Aufgaben`
* `@nicht-modelliert 10011138/p123/abs5/satz2: Verweis auf § 81 Abs 8 und § 79 Abs 7`
* `@nicht-modelliert 10011138/p124/abs1: beratende Ausschüsse (kann)`
* `@nicht-modelliert 10011138/p124/abs2/satz1: Bildungsausschuss ist einzurichten`
* `@nicht-modelliert 10011138/p124/abs2/satz2: Mitglieder nur ordentliche Kammerangehörige`
* `@nicht-modelliert 10011138/p124/abs2/satz3: Zahl durch den Vorstand`
* `@nicht-modelliert 10011138/p124/abs2/satz4: Satzungsvorbehalt`
* `@nicht-modelliert 10011138/p124/abs3/satz1: Ehrenrat (kann)`
* `@nicht-modelliert 10011138/p124/abs3/satz2: Nominierung`
* `@nicht-modelliert 10011138/p124/abs3/satz3: Satzungsvorbehalt`
* `@nicht-modelliert 10011138/p125/abs1/satz1: Vertretung nach außen`
* `@nicht-modelliert 10011138/p125/abs1/satz2: Wahrung der Einheit`
* `@nicht-modelliert 10011138/p125/abs1/satz3: Durchführung der Beschlüsse`
* `@nicht-modelliert 10011138/p125/abs3: Bundeskurienobleute sind Vizepräsidenten`
* `@nicht-modelliert 10011138/p125/abs4/satz6: Anmerkung des RIS`
* `@nicht-modelliert 10011138/p128/abs4/satz6: Anmerkung des RIS zur Novelle BGBl I 17/2023`
* `@nicht-modelliert 10011138/p125/abs4/satz1: Leitung und Fertigung der Geschäfte`
* `@nicht-modelliert 10011138/p125/abs11/satz4: Weiterführung der Geschäfte durch den ältesten Präsidenten`
* `@nicht-modelliert 10011138/p127/abs3/satz1: Weiterführung der Geschäfte durch den Stellvertreter`
* `@nicht-modelliert 10011138/p125/abs7/satz1: Zweifel über die Zuständigkeit entscheidet der Präsident`
* `@nicht-modelliert 10011138/p125/abs7/satz2: Vorlage zur koordinierenden Empfehlung (kann)`
* `@nicht-modelliert 10011138/p125/abs10: Gelöbnis`
* `@nicht-modelliert 10011138/p125/abs11/satz1: Satzung bestimmt die Reihenfolge der Vizepräsidenten`
* `@nicht-modelliert 10011138/p125/abs11/satz5: Wahlordnungsvorbehalt`
* `@nicht-modelliert 10011138/p125/abs12/satz2: Tagesordnungsrecht`
* `@nicht-modelliert 10011138/p125/abs13: Dienstverträge nach Beschluss des Präsidiums`
* `@nicht-modelliert 10011138/p125/abs14: Einberufung und Vorsitz`
* `@nicht-modelliert 10011138/p126/abs1/satz1: Zusammensetzung der Bundeskurien`
* `@nicht-modelliert 10011138/p126/abs1/satz2: erstmalige Einberufung`
* `@nicht-modelliert 10011138/p126/abs6/satz1: Verteilung der Stimmen auf Obmann und Stellvertreter (kann)`
* `@nicht-modelliert 10011138/p126/abs6/satz2: dasselbe für die Niedergelassenen (kann)`
* `@nicht-modelliert 10011138/p126/abs7/satz3: Tagesordnungsrecht des Präsidenten`
* `@nicht-modelliert 10011138/p127/abs1/satz1: Durchführung und Leitung der Geschäfte`
* `@nicht-modelliert 10011138/p127/abs1/satz3: Vertretung durch die Stellvertreter`
* `@nicht-modelliert 10011138/p127/abs1/satz4: Eintritt des ältesten Mitglieds`
* `@nicht-modelliert 10011138/p127/abs3/satz4: Eintritt des ältesten Mitglieds bei Entzug auch gegen den Stellvertreter`
* `@nicht-modelliert 10011138/p127/abs3/satz5: Wahlordnungsvorbehalt`
* `@nicht-modelliert 10011138/p128/abs1/satz1: Zusammensetzung des Präsidiums`
* `@nicht-modelliert 10011138/p128/abs1/satz2: Einberufung und Leitung`
* `@nicht-modelliert 10011138/p128/abs2/satz1: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p128/abs2/z1-2: Aufgaben`
* `@nicht-modelliert 10011138/p128/abs3/satz1: Zuständigkeit für Dienstverträge und Besoldung`
* `@nicht-modelliert 10011138/p128/abs4/satz5: Vorlage dringender Beschlüsse an den Vorstand`
* `@nicht-modelliert 10011138/p128a/abs1/satz2: Vorschlagsrecht der Landeskammern`
* `@nicht-modelliert 10011138/p128a/abs1/satz3: Wahl von Vorsitz und Stellvertretung`
* `@nicht-modelliert 10011138/p128a/abs1/satz4: Geschäftsordnungsvorbehalt`
* `@nicht-modelliert 10011138/p128a/abs2/satz1: Aufgaben des Vorsitzenden`
* `@nicht-modelliert 10011138/p128a/abs2/satz2: Vertretung durch das älteste Mitglied`
* `@nicht-modelliert 10011138/p128a/abs3: Teilnahmerecht`
* `@nicht-modelliert 10011138/p128a/abs5/satz1: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p128a/abs5/z2-5: Aufgaben`
* `@nicht-modelliert 10011138/p128a/abs7: Geschäftsordnungsvorbehalt`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121 bis 128a ÄrzteG (Stimmgewichte, Mehrheiten, Präsident, Bundeskurien, Präsidium, Ausbildungskommission) | `aerzteg_stimmgewicht_ab_600_sechs`, `aerzteg_bundeskurie_ab_sechs_landeskurien`, `aerzteg_praesidium_dirimiert`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Bundesorgane

open AustrianLawLean.AerzteG.Kammerzugehoerigkeit (Kurie)
open AustrianLawLean.AerzteG.Kammerorgane (schriftlichBeschlossen engereWahl)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Vollversammlung (§ 121) -/

/-- @key 10011138/p121/abs7/satz1, 10011138/p121/abs7/satz2, 10011138/p121/abs7/z1, 10011138/p121/abs7/z2,
    @key 10011138/p121/abs7/z3, 10011138/p121/abs7/z4
    § 121 Abs 7: Stimmgewicht einer Ärztekammer in der Vollversammlung: mindestens vier, ab 600 Kammerangehörigen sechs, je
    weitere 500 zwei mehr. -/
def stimmgewichtVollversammlung (kammerangehoerige : Nat) : Nat :=
  if kammerangehoerige < 600 then 4 else 6 + 2 * ((kammerangehoerige - 600) / 500)

/-- @key 10011138/p121/abs8/satz1, 10011138/p121/abs8/satz2, 10011138/p121/abs8/satz3
    § 121 Abs 8: Der Präsident hat die Hälfte des Stimmgewichts seiner Kammer (verhindert: ein Vizepräsident nach der Satzung),
    die zweite Hälfte teilen die beiden Kurienobmänner im Verhältnis der Kurienmitglieder. Ergebnis: Stimmen (Präsident,
    angestellte, niedergelassene); `none`, wenn die Teilung nicht aufgeht oder keine Kurienmitglieder vorhanden sind. -/
def kurienanteile (gewicht angestellte niedergelassene : Nat) : Option (Nat × Nat × Nat) :=
  let h := gewicht / 2
  let s := angestellte + niedergelassene
  if s = 0 || h * angestellte % s != 0 then none
  else some (h, h * angestellte / s, h - h * angestellte / s)

/-- @key 10011138/p121/abs9
    § 121 Abs 9: Maßgeblich ist die Ärzteliste am siebenten Tag vor der Beschlussfassung. -/
def stichtagStimmgewicht (beschluss : Datum) : Datum := Datum.ofTag (Datum.toTag beschluss - 7)

/-- @key 10011138/p121/abs5, 10011138/p121/abs6/satz1, 10011138/p121/abs6/satz2, 10011138/p121/abs6/satz3
    § 121 Abs 5 und 6: beschlussfähig mit zwei Dritteln der stimmberechtigten Mitglieder; Beschluss mit zwei Dritteln der
    gültigen Stimmen; Enthaltungen und leere Zettel zählen nicht. -/
def vollversammlungBeschluss (stimmberechtigt anwesend ja nein : Nat) : Bool :=
  2 * stimmberechtigt ≤ 3 * anwesend && anwesend ≤ stimmberechtigt && 0 < ja && 2 * (ja + nein) ≤ 3 * ja

/-- @key 10011138/p121/abs3/satz2, 10011138/p121/abs3/satz3, 10011138/p121/abs3/satz4
    § 121 Abs 3: Auf Verlangen von mindestens zwei Kammern (mit Beratungsgegenständen, schriftlich, Präsident mit
    Gegenzeichnung des Vizepräsidenten) ist eine außerordentliche Tagung binnen drei Wochen ab Einlangen abzuhalten. Der
    Präsident darf immer von sich aus einberufen. -/
def tagungVerlangtRechtzeitig (kammern : Nat) (gegenstaende formGewahrt : Bool) (einlangen tagung : Datum) : Wertung :=
  if kammern < 2 || !gegenstaende || !formGewahrt || Datum.lt tagung einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 21) tagung

/-! ## Vorstand (§ 123) -/

/-- @key 10011138/p123/abs2/satz2, 10011138/p123/abs2/satz4, 10011138/p123/abs4
    § 123 Abs 2: beschlussfähig mit zwei Dritteln der Mitglieder, Beschluss mit zwei Dritteln der gültigen Stimmen; auch die
    Zuweisung an eine Kurienversammlung (Abs 4) braucht zwei Drittel. -/
def vorstandBeschluss (mitglieder anwesend ja nein : Nat) : Bool :=
  2 * mitglieder ≤ 3 * anwesend && anwesend ≤ mitglieder && 0 < ja && 2 * (ja + nein) ≤ 3 * ja

/-- @key 10011138/p123/abs5/satz1
    § 123 Abs 5: mindestens sechs Sitzungen im Jahr. -/
def vorstandSitzungenErfuellt (imJahr : Nat) : Bool := 6 ≤ imJahr

/-! ## Präsident (§ 125) -/

/-- @key 10011138/p125/abs2/satz1, 10011138/p125/abs2/satz2, 10011138/p125/abs2/satz3
    § 125 Abs 2: Wahl für fünf Jahre aus den Präsidenten der Kammern mit absoluter Mehrheit der gültigen Stimmen. Gewählt im
    ersten Wahlgang? Zur Nachwahl siehe `nachwaehlbar`. -/
def praesidentGewaehlt (kammerpraesident : Bool) (gueltig ja : Nat) : Bool := kammerpraesident && ja ≤ gueltig && gueltig < 2 * ja

/-- @key 10011138/p125/abs9
    § 125 Abs 9: Endet die Funktion als Kammerpräsident, wird für die restliche Dauer „aus ihrer Mitte“ nachgewählt, mit
    derselben absoluten Mehrheit. Wer ist wählbar? -/
def nachwaehlbar (kammerpraesident mitgliedDerVollversammlung : Bool) : Wertung :=
  if kammerpraesident then .ja else if mitgliedDerVollversammlung then .offen else .nein

/-- @key 10011138/p125/abs2/satz4, 10011138/p125/abs2/satz5, 10011138/p125/abs2/satz6,
    @key 10011138/p126/abs1/satz9, 10011138/p126/abs1/satz10, 10011138/p126/abs1/satz11
    § 125 Abs 2 und § 126 Abs 1: In der engeren Wahl der zwei Stimmenstärksten siegt die Mehrheit; bei Gleichstand entscheidet das Los
    (`none`). Wortgleich mit den Landeskammern (`Kammerorgane.engereWahl`). -/
def engereWahlPraesident (a b : Nat) : Option Bool := engereWahl a b

/-- Wer den verhinderten Präsidenten vertritt. -/
inductive Vertreter where
  /-- Der von der Vollversammlung gewählte Vizepräsident. -/
  | gewaehlterVize
  /-- Der Vizepräsident aus der anderen Kurie. -/
  | vizeAndereKurie
  /-- Der Vizepräsident aus der Kurie des Präsidenten. -/
  | vizeGleicheKurie
  /-- Der älteste Kammerpräsident ohne solche Funktion. -/
  | aeltesterKammerpraesident
  deriving DecidableEq, Repr

/-- @key 10011138/p125/abs8/satz1, 10011138/p125/abs8/z1, 10011138/p125/abs8/z2, 10011138/p125/abs8/z3, 10011138/p125/abs8/s1
    § 125 Abs 8: Reihenfolge der Vertretung; jede Stufe nur, wenn die vorigen verhindert sind. -/
def vertreter (gewaehlterDa andereKurieDa gleicheKurieDa : Bool) : Vertreter :=
  if gewaehlterDa then .gewaehlterVize
  else if andereKurieDa then .vizeAndereKurie
  else if gleicheKurieDa then .vizeGleicheKurie
  else .aeltesterKammerpraesident

/-- @key 10011138/p125/abs4/satz2
    § 125 Abs 4: Der Präsident entscheidet mit Bescheid in den Verfahren nach § 117c Abs 1 Z 6 (Ärzteliste und
    Berufsberechtigung) und § 4 Abs 3 Z 3 ÄsthOpG. Über andere Verfahren sagt der Satz nichts. -/
def praesidentEntscheidetMitBescheid (verfahrenNach117cZ6 verfahrenAestOpG : Bool) : Wertung :=
  if verfahrenNach117cZ6 || verfahrenAestOpG then .ja else .offen

/-- @key 10011138/p125/abs4/satz3
    § 125 Abs 4: Ausfertigungen in finanziellen Angelegenheiten zeichnet der Finanzreferent mit. -/
def mitzeichnungFinanzreferent (finanzielleAngelegenheit : Bool) : Wertung :=
  if finanzielleAngelegenheit then .ja else .offen

/-- @key 10011138/p125/abs4/satz4, 10011138/p125/abs4/satz5
    § 125 Abs 4: Bei der Vertretung in Beteiligungen zieht der Präsident den Finanzreferenten beratend bei; gehören beide
    derselben Kurie an, muss auch ein Mitglied der anderen Kurie beratend beigezogen werden. -/
def beiziehungAndereKurie (praesident finanzreferent : Kurie) : Bool := praesident == finanzreferent

/-- @key 10011138/p125/abs5/satz1, 10011138/p125/abs5/satz2, 10011138/p125/abs5/z1, 10011138/p125/abs5/z2, 10011138/p125/abs5/z3
    § 125 Abs 5: Der Präsident zeichnet Geschäftsstücke der Bundeskurien gegen und darf nur aus den drei Gründen ablehnen;
    wortgleich mit den Landeskammern (`Kammerorgane.gegenzeichnungAblehnbar`). -/
def gegenzeichnungAblehnbarBund (kompetenzUeberschritten rechtswidrigZustande vetoInZweiWochen : Bool) : Bool :=
  Kammerorgane.gegenzeichnungAblehnbar kompetenzUeberschritten rechtswidrigZustande vetoInZweiWochen

/-- @key 10011138/p125/abs6/satz1
    § 125 Abs 6: Bundeskurienbeschlüsse sind binnen vier Wochen ab Beschlussfassung vorzulegen (wie
    `Kammerorgane.vorlageRechtzeitig`). -/
def vorlageBundRechtzeitig (beschluss vorlage : Datum) : Wertung := Kammerorgane.vorlageRechtzeitig beschluss vorlage

/-- @key 10011138/p125/abs6/satz2, 10011138/p125/abs6/satz3, 10011138/p125/abs6/satz4
    § 125 Abs 6: Veto binnen zwei Wochen ab Vorlage bei wesentlicher
    Berührung der anderen Kurie, nicht in Arbeits- und Dienstrecht (`Kammerorgane.vetoWirksam`). -/
def vetoBundWirksam (wesentlich : Wertung) (arbeitsOderDienstrecht : Bool) (vorlage veto : Datum) : Wertung :=
  Kammerorgane.vetoWirksam wesentlich arbeitsOderDienstrecht vorlage veto

/-- @key 10011138/p125/abs11/satz2, 10011138/p125/abs11/satz3, 10011138/p127/abs3/satz2, 10011138/p127/abs3/satz3
    § 125 Abs 11 und § 127 Abs 3: Nach Vertrauensentzug führt der Stellvertreter weiter; er beruft binnen vier Wochen ein, die
    Tagung muss binnen zwei Monaten ab Entzug abgehalten werden (in den Landeskammern zwei Wochen, § 83, § 85). -/
def neuwahlBundRechtzeitig (entzug einberufung tagung : Datum) : Wertung :=
  if Datum.lt einberufung entzug || Datum.lt tagung einberufung then .offen
  else (rechtzeitigMitOderOhneVerschiebung (entzug.plusTage 28) einberufung).und
    (rechtzeitigMitOderOhneVerschiebung (entzug.plusMonate 2) tagung)

/-- @key 10011138/p125/abs12/satz1, 10011138/p126/abs7/satz1, 10011138/p126/abs7/satz2
    § 125 Abs 12 und § 126 Abs 7: Der Präsident darf an Bundeskurien teilnehmen und Anträge stellen, stimmt aber nicht. -/
def praesidentStimmtInBundeskurie (istPraesident : Bool) : Wertung := if istPraesident then .nein else .offen

/-! ## Bundeskurien (§§ 126, 127) -/

/-- @key 10011138/p126/abs1/satz3, 10011138/p126/abs1/satz8
    § 126 Abs 1: Obleute und zwei Stellvertreter mit absoluter Mehrheit in getrennten Wahlgängen; sonst engere Wahl, bei
    Gleichstand Los. Im ersten Wahlgang gewählt? -/
def bundeskurienObmannGewaehlt (gueltig ja : Nat) : Bool := ja ≤ gueltig && gueltig < 2 * ja

/-- @key 10011138/p126/abs1/satz4, 10011138/p126/abs1/satz7
    § 126 Abs 1: Paarung von Obmann und erstem Stellvertreter: selbständig und Turnusarzt, Allgemeinmedizin und Facharzt
    (wie in den Landeskammern, `Kammerorgane.ersterStellvertreterAus`). -/
def ersterStellvertreterBund (obmann : Kammerorgane.Fach) : Kammerorgane.Fach := Kammerorgane.ersterStellvertreterAus obmann

/-- @key 10011138/p126/abs1/satz6
    § 126 Abs 1: Der einzige verfügbare Arzt mit Leitungsfunktion gilt als gewählt, wenn er nicht verzichtet. -/
def zweiterGiltAlsGewaehltBund (einziger verzichtet : Bool) : Bool := Kammerorgane.giltAlsGewaehlt einziger verzichtet

/-- @key 10011138/p126/abs1/satz5
    § 126 Abs 1 (Bundeskurie der Angestellten): Ohne Leitungsfunktion bei Obmann und erstem Stellvertreter ist ein solcher Arzt
    zweiter Stellvertreter, wenn einer zur Verfügung steht (`Kammerorgane.zweiterMitLeitungZwingend`). -/
def zweiterStellvertreterZwingendBund (obmannOderErsterMitLeitung verfuegbar : Bool) : Bool :=
  Kammerorgane.zweiterMitLeitungZwingend obmannOderErsterMitLeitung verfuegbar

/-- @key 10011138/p126/abs2/satz1
    § 126 Abs 2: beschlussfähig, wenn Obmann oder Stellvertreter von mindestens sechs Landeskurien anwesend sind. -/
def bundeskurieBeschlussfaehig (vertreteneLandeskurien : Nat) : Bool := 6 ≤ vertreteneLandeskurien

/-- @key 10011138/p126/abs2/satz2, 10011138/p126/abs2/satz3
    § 126 Abs 2: Beschluss mit absoluter Mehrheit, Vertrauensentzug mit zwei Dritteln; je Antrag gesondert. -/
def bundeskurieBeschluss (vertrauensentzug : Bool) (ja nein : Nat) : Bool :=
  if vertrauensentzug then 0 < ja && 2 * (ja + nein) ≤ 3 * ja else nein < ja

/-- @key 10011138/p126/abs2/satz4, 10011138/p126/abs2/satz5, 10011138/p126/abs2/satz6, 10011138/p126/abs2/satz7
    § 126 Abs 2: In dringenden Fällen schriftlich: alle Mitglieder der Kurienversammlung anschreiben, gültig bei Antwort
    mindestens der Hälfte, absolute Mehrheit (`Kammerorgane.schriftlichBeschlossen`). -/
def bundeskurieSchriftlich (dringend alle : Bool) (mitglieder antworten ja nein : Nat) : Bool :=
  schriftlichBeschlossen dringend alle mitglieder antworten ja nein

/-- @key 10011138/p126/abs5/satz1, 10011138/p126/abs5/satz2, 10011138/p126/abs5/z1, 10011138/p126/abs5/z2
    § 126 Abs 5: Stimmgewicht je Landeskurie: mindestens zwei, ab 300 Kurienangehörigen drei, je weitere 300 eine mehr. -/
def stimmgewichtBundeskurie (kurienangehoerige : Nat) : Nat :=
  if kurienangehoerige < 300 then 2 else 3 + (kurienangehoerige - 300) / 300

/-- Angelegenheiten der Bundeskurien (§ 126 Abs 3 und 4). -/
inductive Angelegenheit where
  /-- Vereinbarungen über Gehälter und Zulagen der angestellten Ärzte. -/
  | gehaelter
  /-- Kollektivverträge der Niedergelassenen als Arbeitgeber. -/
  | kollektivvertragArbeitgeber
  /-- Gesamtverträge mit Sozialversicherung und Krankenfürsorge. -/
  | gesamtvertraege
  /-- Honorarempfehlung privatärztlicher Leistungen. -/
  | honorarempfehlung
  /-- Not- und Bereitschaftsdienst. -/
  | bereitschaftsdienst
  /-- Wahlärzte. -/
  | wahlaerzte
  /-- Hausapothekenführende Ärzte. -/
  | hausapotheken
  /-- Gesetzesbegutachtung, die nur Angestellte betrifft. -/
  | begutachtungAngestellte
  /-- Gesetzesbegutachtung, die nur Niedergelassene betrifft. -/
  | begutachtungNiedergelassene
  /-- Eine Bundeskurienumlage. -/
  | kurienumlage (kurie : Kurie)
  /-- Berichte und Vorschläge der Kurie an die gemeinsamen Organe (§ 126 Abs 3 Z 2, Abs 4 Z 9). -/
  | berichteAnOrgane (kurie : Kurie)
  /-- Referenten für Kurienaufgaben (§ 126 Abs 3 Z 5, Abs 4 Z 13). -/
  | referentenbestellung (kurie : Kurie)
  /-- Nach § 123 Abs 4 an die Kurie übertragene Angelegenheit (§ 126 Abs 3 Z 6, Abs 4 Z 14). -/
  | uebertrageneAngelegenheit (kurie : Kurie)
  /-- Honorierung vorübergehender ärztlicher Leistungen in Krankenanstalten (§ 126 Abs 4 Z 4). -/
  | voruebergehendeLeistungen
  /-- Ausbildungen und Schulungen des ärztlichen Hilfspersonals (§ 126 Abs 4 Z 6). -/
  | hilfspersonalSchulung
  /-- Distrikts-, Gemeinde-, Kreis- und Sprengelärzte (§ 126 Abs 4 Z 10). -/
  | gemeindeaerzte
  deriving DecidableEq, Repr

/-- @key 10011138/p126/abs3/satz1, 10011138/p126/abs3/z1, 10011138/p126/abs3/z2, 10011138/p126/abs3/z3,
    @key 10011138/p126/abs3/z4, 10011138/p126/abs3/z5, 10011138/p126/abs3/z6, 10011138/p126/abs4/satz1, 10011138/p126/abs4/z1,
    @key 10011138/p126/abs4/z2, 10011138/p126/abs4/z3, 10011138/p126/abs4/z4, 10011138/p126/abs4/z5, 10011138/p126/abs4/z6,
    @key 10011138/p126/abs4/z7, 10011138/p126/abs4/z8, 10011138/p126/abs4/z9, 10011138/p126/abs4/z10, 10011138/p126/abs4/z11,
    @key 10011138/p126/abs4/z12, 10011138/p126/abs4/z13, 10011138/p126/abs4/z14
    § 126 Abs 3 und 4: Welche Bundeskurie ist ausschließlich zuständig? -/
def kurieFuer : Angelegenheit → Kurie
  | .gehaelter | .begutachtungAngestellte => .angestellte
  | .kollektivvertragArbeitgeber | .gesamtvertraege | .honorarempfehlung | .bereitschaftsdienst | .wahlaerzte
  | .hausapotheken | .begutachtungNiedergelassene => .niedergelassene
  | .voruebergehendeLeistungen | .hilfspersonalSchulung | .gemeindeaerzte => .niedergelassene
  | .kurienumlage k | .berichteAnOrgane k | .referentenbestellung k | .uebertrageneAngelegenheit k => k

/-- @key 10011138/p127/abs1/satz2
    § 127 Abs 1: Der Obmann beruft mindestens viermal im Jahr ein. -/
def bundeskurieEinberufenErfuellt (imJahr : Nat) : Bool := 4 ≤ imJahr

/-- @key 10011138/p127/abs2
    § 127 Abs 2: Geschäftsstück fertig mit Obmann oder Stellvertreter, bei Geld einem weiteren Mitglied, und Gegenzeichnung
    des Präsidenten. -/
def geschaeftsstueckFertig (obmannOderStv finanziell zweitesMitglied praesidentGegengezeichnet : Bool) : Bool :=
  obmannOderStv && (!finanziell || zweitesMitglied) && praesidentGegengezeichnet

/-- Verlangt die Fertigung die Gegenzeichnung? Nach § 127 Abs 2 in jedem Fall. -/
def gegenzeichnungBundeskurieErforderlich (geschaeftsstueckDerBundeskurie : Bool) : Wertung :=
  if geschaeftsstueckDerBundeskurie then .ja else .offen

/-! ## Präsidium (§ 128) -/

/-- @key 10011138/p128/abs3/satz2, 10011138/p128/abs3/satz3, 10011138/p128/abs3/satz4
    § 128 Abs 3: Personalbeschlüsse auch schriftlich: alle angeschrieben, Antwort mindestens der Hälfte. In den Landeskammern
    braucht es mehr als die Hälfte (`Kammerorgane.personalSchriftlich`). Die Funktion prüft nur diese Mindestbeteiligung, nicht
    die Mehrheit. -/
def praesidiumSchriftlich (alleAngeschrieben : Bool) (mitglieder antworten : Nat) : Bool :=
  alleAngeschrieben && mitglieder ≤ 2 * antworten && antworten ≤ mitglieder

/-- @key 10011138/p128/abs4/satz1, 10011138/p128/abs4/satz2, 10011138/p128/abs4/satz3, 10011138/p128/abs4/satz4
    § 128 Abs 4: gültig ab drei Stimmabgaben, absolute Mehrheit, bei Gleichstand entscheidet die Stimme des Präsidenten;
    Enthaltungen, leere und ungültige Zettel zählen nicht. -/
def praesidiumBeschluss (stimmabgaben ja nein : Nat) (praesidentStimmtJa : Bool) : Bool :=
  3 ≤ stimmabgaben && ja + nein ≤ stimmabgaben && (nein < ja || (ja = nein && 0 < ja && praesidentStimmtJa))

/-! ## Ausbildungskommission (§ 128a) -/

/-- @key 10011138/p128a/abs1/satz1
    § 128a Abs 1: elf Mitglieder, zwei aus dem Vorstand, je eines aus jeder Landeskammer (neun). -/
def kommissionZusammensetzungZulaessig (mitglieder ausVorstand landeskammernVertreten : Nat) : Bool :=
  mitglieder = 11 && 2 ≤ ausVorstand && landeskammernVertreten = 9

/-- @key 10011138/p128a/abs4/satz1, 10011138/p128a/abs4/satz2, 10011138/p128a/abs4/satz3, 10011138/p128a/abs4/satz4
    § 128a Abs 4: beschlussfähig ab sieben Anwesenden, Beschluss mit zwei Dritteln der gültigen Stimmen, je Antrag gesondert. -/
def ausbildungskommissionBeschluss (anwesend ja nein : Nat) : Bool :=
  7 ≤ anwesend && anwesend ≤ 11 && 0 < ja && 2 * (ja + nein) ≤ 3 * ja

/-! ## Sätze und Beispiele -/

/-- Ab 600 Kammerangehörigen sechs Stimmen, je 500 weitere zwei mehr. -/
theorem aerzteg_stimmgewicht_ab_600_sechs :
    stimmgewichtVollversammlung 599 = 4 ∧ stimmgewichtVollversammlung 600 = 6 ∧ stimmgewichtVollversammlung 1099 = 6 ∧
    stimmgewichtVollversammlung 1100 = 8 ∧ stimmgewichtVollversammlung 2599 = 12 ∧ stimmgewichtVollversammlung 2600 = 14 := by
  decide

/-- Eine Bundeskurie ist erst ab sechs Landeskurien beschlussfähig. -/
theorem aerzteg_bundeskurie_ab_sechs_landeskurien :
    bundeskurieBeschlussfaehig 5 = false ∧ bundeskurieBeschlussfaehig 6 = true := by decide

/-- Im Präsidium entscheidet bei Gleichstand der Präsident, aber nur mit drei Stimmen. -/
theorem aerzteg_praesidium_dirimiert :
    praesidiumBeschluss 4 2 2 true = true ∧ praesidiumBeschluss 4 2 2 false = false ∧ praesidiumBeschluss 2 2 0 true = false := by
  decide

example : stimmgewichtBundeskurie 299 = 2 ∧ stimmgewichtBundeskurie 300 = 3 ∧ stimmgewichtBundeskurie 599 = 3 ∧
    stimmgewichtBundeskurie 600 = 4 ∧ stimmgewichtBundeskurie 900 = 5 := by decide
example : kurienanteile 12 100 200 = some (6, 2, 4) ∧ kurienanteile 12 100 150 = none ∧ kurienanteile 12 0 0 = none ∧
    kurienanteile 4 0 9 = some (2, 0, 2) := by decide
example : stichtagStimmgewicht ⟨2027, 3, 8⟩ = ⟨2027, 3, 1⟩ := by decide +kernel
example : vollversammlungBeschluss 9 6 4 2 = true ∧ vollversammlungBeschluss 9 5 5 0 = false ∧
    vollversammlungBeschluss 9 6 3 2 = false ∧ vollversammlungBeschluss 9 6 0 0 = false ∧
    vollversammlungBeschluss 9 10 6 0 = false := by decide
example : tagungVerlangtRechtzeitig 2 true true ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧
    tagungVerlangtRechtzeitig 2 true true ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein ∧
    tagungVerlangtRechtzeitig 1 true true ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .offen ∧
    tagungVerlangtRechtzeitig 2 false true ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .offen ∧
    tagungVerlangtRechtzeitig 2 true false ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .offen ∧
    tagungVerlangtRechtzeitig 2 true true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : vorstandBeschluss 15 10 8 3 = true ∧ vorstandBeschluss 15 9 8 0 = false ∧ vorstandBeschluss 15 16 8 0 = false ∧
    vorstandBeschluss 15 10 5 3 = false ∧ vorstandBeschluss 15 10 0 0 = false ∧ vorstandSitzungenErfuellt 6 = true ∧
    vorstandSitzungenErfuellt 5 = false := by decide
example : praesidentGewaehlt true 10 6 = true ∧ praesidentGewaehlt true 10 5 = false ∧ praesidentGewaehlt false 10 6 = false ∧
    praesidentGewaehlt true 5 6 = false ∧ engereWahlPraesident 3 3 = none ∧ engereWahlPraesident 4 3 = some true := by decide
example : vertreter true false false = .gewaehlterVize ∧ vertreter false true true = .vizeAndereKurie ∧
    vertreter false false true = .vizeGleicheKurie ∧ vertreter false false false = .aeltesterKammerpraesident := by decide
example : praesidentEntscheidetMitBescheid true false = .ja ∧ praesidentEntscheidetMitBescheid false true = .ja ∧
    praesidentEntscheidetMitBescheid false false = .offen ∧ mitzeichnungFinanzreferent true = .ja ∧
    mitzeichnungFinanzreferent false = .offen ∧ beiziehungAndereKurie .angestellte .angestellte = true ∧
    beiziehungAndereKurie .angestellte .niedergelassene = false := by decide
example : gegenzeichnungAblehnbarBund false false false = false ∧ gegenzeichnungAblehnbarBund true false false = true ∧
    vetoBundWirksam .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ vetoBundWirksam .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel
example : neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ ⟨2027, 5, 1⟩ = .ja ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ ⟨2027, 5, 3⟩ = .offen ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ ⟨2027, 4, 30⟩ = .ja ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ ⟨2027, 4, 30⟩ = .offen ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 30⟩ = .nein ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ ⟨2027, 5, 4⟩ = .nein ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 4, 30⟩ = .offen ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ ⟨2027, 3, 28⟩ = .offen := by decide +kernel
example : praesidentStimmtInBundeskurie true = .nein ∧ praesidentStimmtInBundeskurie false = .offen ∧
    bundeskurienObmannGewaehlt 10 6 = true ∧ bundeskurienObmannGewaehlt 10 5 = false ∧ bundeskurienObmannGewaehlt 5 6 = false := by
  decide
example : ersterStellvertreterBund .turnus = .selbstaendig ∧ zweiterStellvertreterZwingendBund false true = true ∧
    zweiterStellvertreterZwingendBund true true = false := by decide
example : bundeskurieBeschluss false 5 4 = true ∧ bundeskurieBeschluss false 4 4 = false ∧ bundeskurieBeschluss true 6 3 = true ∧
    bundeskurieBeschluss true 5 3 = false ∧ bundeskurieBeschluss true 0 0 = false ∧
    bundeskurieSchriftlich true true 20 10 6 4 = true ∧ bundeskurieSchriftlich true true 20 9 6 3 = false := by decide
example : kurieFuer .gehaelter = .angestellte ∧ kurieFuer .begutachtungAngestellte = .angestellte ∧
    kurieFuer .kollektivvertragArbeitgeber = .niedergelassene ∧ kurieFuer .gesamtvertraege = .niedergelassene ∧
    kurieFuer .bereitschaftsdienst = .niedergelassene ∧ kurieFuer .wahlaerzte = .niedergelassene ∧
    kurieFuer .hausapotheken = .niedergelassene ∧ kurieFuer .honorarempfehlung = .niedergelassene ∧
    kurieFuer .begutachtungNiedergelassene = .niedergelassene ∧ kurieFuer (.kurienumlage .angestellte) = .angestellte := by decide

example : kurieFuer .voruebergehendeLeistungen = .niedergelassene ∧ kurieFuer .hilfspersonalSchulung = .niedergelassene ∧
    kurieFuer .gemeindeaerzte = .niedergelassene ∧ kurieFuer (.berichteAnOrgane .angestellte) = .angestellte ∧
    kurieFuer (.referentenbestellung .niedergelassene) = .niedergelassene ∧
    kurieFuer (.uebertrageneAngelegenheit .angestellte) = .angestellte := by decide
example : bundeskurieEinberufenErfuellt 4 = true ∧ bundeskurieEinberufenErfuellt 3 = false ∧
    geschaeftsstueckFertig true false false true = true ∧ geschaeftsstueckFertig true true false true = false ∧
    geschaeftsstueckFertig true true true true = true ∧ geschaeftsstueckFertig false false true true = false ∧
    geschaeftsstueckFertig true false true false = false ∧ gegenzeichnungBundeskurieErforderlich true = .ja ∧
    gegenzeichnungBundeskurieErforderlich false = .offen := by decide
example : praesidiumSchriftlich true 5 3 = true ∧ praesidiumSchriftlich true 4 2 = true ∧ praesidiumSchriftlich true 5 2 = false ∧
    praesidiumSchriftlich false 5 5 = false ∧ praesidiumSchriftlich true 5 6 = false ∧ praesidiumBeschluss 3 2 1 false = true ∧
    praesidiumBeschluss 3 0 0 true = false := by decide
example : kommissionZusammensetzungZulaessig 11 2 9 = true ∧ kommissionZusammensetzungZulaessig 11 1 9 = false ∧
    kommissionZusammensetzungZulaessig 12 2 9 = false ∧ kommissionZusammensetzungZulaessig 11 2 8 = false ∧
    ausbildungskommissionBeschluss 7 5 2 = true ∧ ausbildungskommissionBeschluss 6 6 0 = false ∧
    ausbildungskommissionBeschluss 11 4 3 = false ∧ ausbildungskommissionBeschluss 12 8 0 = false ∧
    ausbildungskommissionBeschluss 7 0 0 = false := by decide

-- Grenzfälle: alle anwesend, eine einzige Ja-Stimme, genau zwei Drittel.
example : vollversammlungBeschluss 3 3 1 0 = true ∧ vorstandBeschluss 3 3 1 0 = true ∧ vorstandBeschluss 3 3 2 1 = true ∧
    praesidentGewaehlt true 1 1 = true ∧ bundeskurienObmannGewaehlt 1 1 = true ∧ bundeskurieBeschluss true 1 0 = true ∧
    praesidiumSchriftlich true 4 4 = true := by decide
example : praesidiumBeschluss 3 1 1 true = true ∧ praesidiumBeschluss 3 1 2 true = false ∧ praesidiumBeschluss 3 3 1 true = false ∧
    praesidiumBeschluss 3 3 0 false = true := by decide
example : nachwaehlbar true true = .ja ∧ nachwaehlbar false true = .offen ∧ nachwaehlbar false false = .nein ∧
    zweiterGiltAlsGewaehltBund true false = true ∧ zweiterGiltAlsGewaehltBund true true = false := by decide
example : vorlageBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 26⟩ = .ja ∧ vorlageBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide +kernel
example : ausbildungskommissionBeschluss 11 1 0 = true ∧ ausbildungskommissionBeschluss 11 2 1 = true := by decide

-- Tagung am Tag des Einlangens, Einberufung und Tagung am Tag des Vertrauensentzugs.
example : tagungVerlangtRechtzeitig 2 true true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    neuwahlBundRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.AerzteG.Bundesorgane

import AustrianLawLean.IO.Schuldenregulierung

/-!
# Abschöpfungsverfahren mit Restschuldbefreiung (§§ 199 bis 203, 210, 211, 213 IO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. IO § 199 (`NOR40236984`), § 200 (`NOR40118521`),
§ 201 (`NOR40236985`), § 202 (`NOR40236986`), § 203 (`NOR40236987`), § 210 (`NOR40236991`), § 211
(`NOR40118531`), § 213 (`NOR40236994`).

Zitate:
* **§ 199 Abs 1 IO:** „Der Schuldner kann im Lauf des Insolvenzverfahrens, spätestens mit dem Antrag auf
  Annahme eines Zahlungsplans, die Durchführung eines Abschöpfungsverfahrens mit Tilgungsplan oder mit
  Abschöpfungsplan beantragen.“
* **§ 199 Abs 2 IO:** „Der Schuldner hat in den Tilgungsplan die Erklärung aufzunehmen, dass er den
  pfändbaren Teil seiner Forderungen auf Einkünfte aus einem Arbeitsverhältnis oder auf sonstige
  wiederkehrende Leistungen mit Einkommensersatzfunktion für die Zeit von drei Jahren nach Eintritt der
  Rechtskraft des Beschlusses, mit dem das Abschöpfungsverfahren eingeleitet wird, an einen vom Gericht
  zu bestellenden Treuhänder abtritt. Bei einem Abschöpfungsplan hat der Schuldner die Erklärung nach dem
  ersten Satz mit einer Frist von fünf Jahren aufzunehmen.“
* **§ 200 Abs 1 Satz 1 IO:** „Über den Antrag auf Durchführung des Abschöpfungsverfahrens ist erst zu
  entscheiden, wenn einem Zahlungsplan, obwohl er zulässig gewesen ist und die für das Verfahren
  geltenden Vorschriften beachtet worden sind, die Bestätigung versagt wurde.“
* **§ 200 Abs 4 Satz 1 IO:** „Das Insolvenzverfahren ist mit Eintritt der Rechtskraft des Beschlusses,
  mit dem das Abschöpfungsverfahren eingeleitet wird, aufgehoben.“
* **§ 201 Abs 1 IO** (Auszug): „Der Antrag auf Durchführung des Abschöpfungsverfahrens ist nur
  abzuweisen, wenn 1. der Schuldner wegen einer Straftat nach den §§ 156, 158, 162 oder 292a StGB
  rechtskräftig verurteilt wurde und diese Verurteilung weder getilgt ist noch der beschränkten Auskunft
  aus dem Strafregister unterliegt oder 2. der Schuldner während des Insolvenzverfahrens Auskunfts- oder
  Mitwirkungspflichten nach diesem Gesetz vorsätzlich oder grob fahrlässig verletzt hat oder 2a. der
  Schuldner während des Insolvenzverfahrens nicht eine angemessene Erwerbstätigkeit ausgeübt oder, wenn
  er ohne Beschäftigung war, sich nicht um eine solche bemüht oder eine zumutbare Tätigkeit abgelehnt hat
  oder“ […] „5. dem Zahlungsplan nach § 195 Z 3 die Bestätigung versagt wurde oder 6. vor weniger als 20
  Jahren vor dem Antrag auf Durchführung eines Abschöpfungsverfahrens bereits ein Abschöpfungsverfahren
  eingeleitet wurde.“
* **§ 201 Abs 4 IO:** „Das Gericht hat die Einleitung des Abschöpfungsverfahrens nur auf Antrag eines
  Insolvenzgläubigers abzuweisen. Der Insolvenzgläubiger hat den Abweisungsgrund glaubhaft zu machen.“
* **§ 202 Abs 1 IO:** „Liegen keine Einleitungshindernisse vor und sind die Kosten des
  Abschöpfungsverfahrens durch die dem Treuhänder zukommenden Beträge voraussichtlich gedeckt, so leitet
  das Gericht das Abschöpfungsverfahren ein.“
* **§ 203 Abs 1 IO** (Auszug): „Er hat die Beträge, die er durch die Abtretung erlangt, und sonstige
  Leistungen des Schuldners oder Dritter von seinem Vermögen getrennt zu halten, fruchtbringend
  anzulegen und nach Ablauf der Abtretungserklärung binnen acht Wochen an die Gläubiger zu verteilen.
  Hiebei sind 1. die Masseforderungen, 2. die Kosten des Abschöpfungsverfahrens und hierauf 3. die
  Forderungen der Insolvenzgläubiger nach den für das Insolvenzverfahren geltenden Bestimmungen zu
  befriedigen. Verteilungen haben bereits vorher stattzufinden, wenn hinreichendes zu verteilendes
  Vermögen vorhanden ist, jedenfalls wenn eine Quote von zumindest 10% verteilt werden kann.“
* **§ 210 Abs 1 Z 1 und Z 8 IO:** „Dem Schuldner obliegt es, während der Rechtswirksamkeit der
  Abtretungserklärung 1. eine angemessene Erwerbstätigkeit auszuüben oder, wenn er ohne Beschäftigung
  ist, sich um eine solche zu bemühen und keine zumutbare Tätigkeit abzulehnen“ […] „8. keine neuen
  Schulden einzugehen, die er bei Fälligkeit nicht bezahlen kann.“
* **§ 211 Abs 1 IO** (Auszug): „Das Gericht hat auf Antrag eines Insolvenzgläubigers das
  Abschöpfungsverfahren vorzeitig einzustellen, wenn der Schuldner“ […] „2. eine seiner Obliegenheiten
  verletzt und dadurch die Befriedigung der Insolvenzgläubiger beeinträchtigt; dies gilt nicht, wenn den
  Schuldner kein Verschulden trifft.“
* **§ 213 Abs 1 Satz 1 IO:** „Nach Ende der Laufzeit der Abtretungserklärung oder wenn die
  Insolvenzforderungen aller Gläubiger, die ihre Forderungen angemeldet haben, befriedigt wurden, hat das
  Gericht das Abschöpfungsverfahren, das nicht eingestellt wurde, für beendet zu erklären und
  gleichzeitig auszusprechen, dass der Schuldner von den im Verfahren nicht erfüllten Verbindlichkeiten
  gegenüber den Insolvenzgläubigern befreit ist (Restschuldbefreiung).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IO §199"`, Gericht `Justiz`: keine Treffer unter diesem Normkürzel; zum
Unterhalt im Abschöpfungsverfahren siehe **OGH RS0125930** (`IO/Schuldenregulierung.lean`) und
**RS0128751** (`EO/Unterhaltsexekution.lean`). Weitere Rechtssätze sind nicht eingearbeitet.

## Befunde

* **Drei oder fünf Jahre (`laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan`):** Die Abtretung des
  pfändbaren Einkommens läuft beim Tilgungsplan drei Jahre, beim Abschöpfungsplan fünf Jahre, jeweils ab
  Rechtskraft des Einleitungsbeschlusses; danach folgt die Restschuldbefreiung (`restschuldbefreiung`).
  Das ist die Laufzeit der Abtretungserklärung; die Dauer des Insolvenzverfahrens davor kommt dazu und
  ist nicht modelliert.
* **Nach 20 Jahren wieder (`abschoepfung_sperre_laenger_als_zahlungsplan_sperre`):** Ein neues
  Abschöpfungsverfahren ist erst 20 Jahre nach der Einleitung des früheren möglich (§ 201 Abs 1 Z 6), ein
  Zahlungsplan schon nach zehn (§ 194 Abs 2 Z 4).
* **Abweisung nur auf Antrag eines Gläubigers (`ohne_glaeubigerantrag_keine_abweisung`):** Auch bei einem
  Einleitungshindernis weist das Gericht nur auf Antrag eines Insolvenzgläubigers ab (§ 201 Abs 4); ohne
  Hindernis und bei gedeckten Kosten wird eingeleitet.
* **Reihenfolge der Verteilung (`verteilung_summe_hoechstens_betrag`):** Der Treuhänder verteilt erst
  an die Masseforderungen, dann die Kosten, dann die Insolvenzgläubiger (§ 203 Abs 1); verteilt wird nie
  mehr als eingegangen ist. Ab 10 % Quote wird schon vorher verteilt.
* **Vorzeitiges Ende nur mit Verschulden (`einstellung_braucht_verschulden`):** Bei einer Obliegenheitsverletzung
  nach § 211 Abs 1 Z 2 wird nicht eingestellt, wenn den Schuldner kein Verschulden trifft (ohne
  Beeinträchtigung der Gläubigerbefriedigung oder ohne Antrag ebenfalls nicht, im Modell Konjunktion).

**Annahmen:** (1) Laufzeit in ganzen Jahren, Monate = 12 mal Jahre. (2) Die Hindernisse sind als
Wahrheitswerte vom Aufrufer zu liefern (Verurteilungen, Verletzung von Mitwirkungspflichten und
Erwerbsobliegenheit sind Tatfragen).

## Nicht modelliert

* Die Hindernisse nach § 201 Abs 1 Z 3 und 4 und Abs 2 (nur summarisch im Parameter
  `sonstigesHindernis`), § 201 Abs 3 (Fristen bei Nichtunternehmern), Abtretung an Dritte.
* Die Obliegenheiten des § 210 im Einzelnen (hier ein Parameter), selbständige Tätigkeit (§ 210 Abs 2),
  Rechnungslegung, Treuhänderkosten, Widerruf der Restschuldbefreiung (§ 216), Wirkung der
  Restschuldbefreiung (§ 214) und Ausnahmen (Unterhalt, Strafen: nicht geprüft).
* Die Höhe der Beträge, die dem Treuhänder zukommen: dafür `EO/Existenzminimum.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IO.Abschoepfung

open AustrianLawLean.IO.Schuldenregulierung

/-- Plan des Abschöpfungsverfahrens (§ 199 Abs 1). -/
inductive Plan where
  /-- Tilgungsplan: Abtretung für drei Jahre (§ 199 Abs 2 Satz 1). -/
  | tilgungsplan
  /-- Abschöpfungsplan: Abtretung für fünf Jahre (§ 199 Abs 2 Satz 2). -/
  | abschoepfungsplan
  deriving DecidableEq, Repr

/-- Laufzeit der Abtretungserklärung in Jahren (§ 199 Abs 2). -/
def Plan.laufzeitJahre : Plan → Nat
  | .tilgungsplan => 3
  | .abschoepfungsplan => 5

/-- Sperre für ein neues Abschöpfungsverfahren in Jahren (§ 201 Abs 1 Z 6). -/
def sperreJahre : Nat := 20

/-- Einleitungshindernisse nach § 201 Abs 1. -/
structure Hindernisse where
  /-- Z 1: rechtskräftig verurteilt nach §§ 156, 158, 162 oder 292a StGB, nicht getilgt. -/
  verurteilung : Bool := false
  /-- Z 2: Auskunfts- oder Mitwirkungspflichten vorsätzlich oder grob fahrlässig verletzt. -/
  mitwirkungVerletzt : Bool := false
  /-- Z 2a: keine angemessene Erwerbstätigkeit oder kein Bemühen darum. -/
  erwerbsobliegenheitVerletzt : Bool := false
  /-- Z 5: Dem Zahlungsplan wurde die Bestätigung nach § 195 Z 3 versagt. -/
  zahlungsplanNachParagraf150a : Bool := false
  /-- Z 6: Vor wie vielen Jahren wurde ein Abschöpfungsverfahren eingeleitet (`none`: noch nie). -/
  jahreSeitAbschoepfung : Option Nat := none
  /-- Übrige Hindernisse (Z 2b, Z 3, Z 4, Abs 2), im Modell zusammengefasst. -/
  sonstigesHindernis : Bool := false
  deriving DecidableEq, Repr

/-- Z 6: vor weniger als 20 Jahren wurde schon ein Abschöpfungsverfahren eingeleitet. -/
def innerhalbSperre (h : Hindernisse) : Bool :=
  match h.jahreSeitAbschoepfung with
  | none => false
  | some j => decide (j < sperreJahre)

/-- Es liegt ein Einleitungshindernis nach § 201 vor. -/
def hindernis (h : Hindernisse) : Bool :=
  h.verurteilung || h.mitwirkungVerletzt || h.erwerbsobliegenheitVerletzt ||
    h.zahlungsplanNachParagraf150a || innerhalbSperre h || h.sonstigesHindernis

/-- Entscheidung über den Antrag auf Durchführung des Abschöpfungsverfahrens. -/
inductive Entscheidung where
  /-- Eingeleitet (§ 202 Abs 1). -/
  | eingeleitet
  /-- Abgewiesen wegen eines Einleitungshindernisses auf Antrag eines Gläubigers (§ 201 Abs 4). -/
  | abgewiesen
  /-- Nicht eingeleitet, weil die Kosten voraussichtlich nicht gedeckt sind (§ 202 Abs 1). -/
  | kostenNichtGedeckt
  deriving DecidableEq, Repr

/-- Entscheidung: Ein Hindernis führt nur dann zur Abweisung, wenn ein Insolvenzgläubiger es beantragt
    und glaubhaft macht (§ 201 Abs 4); die Einleitung setzt gedeckte Kosten voraus (§ 202 Abs 1). -/
def entscheide (h : Hindernisse) (glaeubigerantragGlaubhaft kostenGedeckt : Bool) : Entscheidung :=
  if hindernis h && glaeubigerantragGlaubhaft then .abgewiesen
  else if kostenGedeckt then .eingeleitet
  else .kostenNichtGedeckt

/-- Restschuldbefreiung nach § 213 Abs 1: Nach Ende der Laufzeit (`jahreSeitEinleitung` ganze Jahre seit
    Rechtskraft des Einleitungsbeschlusses) oder wenn alle angemeldeten Forderungen befriedigt sind,
    sofern das Verfahren nicht eingestellt wurde. -/
def restschuldbefreiung (p : Plan) (jahreSeitEinleitung : Nat) (alleBefriedigt eingestellt : Bool) :
    Bool :=
  !eingestellt && (decide (p.laufzeitJahre ≤ jahreSeitEinleitung) || alleBefriedigt)

/-- Vorzeitige Einstellung wegen Obliegenheitsverletzung (§ 211 Abs 1 Z 2): Verletzung und
    Beeinträchtigung der Gläubigerbefriedigung, außer den Schuldner trifft kein Verschulden. Voraussetzung
    ist ein Antrag eines Insolvenzgläubigers. -/
def einstellungNachObliegenheit (antrag verletzt beeintraechtigt verschuldet : Bool) : Bool :=
  antrag && verletzt && beeintraechtigt && verschuldet

/-- Ergebnis der Verteilung durch den Treuhänder (§ 203 Abs 1). -/
structure Verteilt where
  masse : Nat
  kosten : Nat
  glaeubiger : Nat
  deriving DecidableEq, Repr

/-- Verteilung des Eingegangenen `betrag` in der Reihenfolge des § 203 Abs 1: erst Masseforderungen
    (`m`), dann Kosten des Abschöpfungsverfahrens (`k`), dann die Insolvenzgläubiger. -/
def verteile (betrag m k : Nat) : Verteilt :=
  { masse := min betrag m,
    kosten := min (betrag - min betrag m) k,
    glaeubiger := betrag - min betrag m - min (betrag - min betrag m) k }

/-- Vorzeitige Verteilung (§ 203 Abs 1 Satz 4): Eine Quote von zumindest 10 % kann verteilt werden,
    das heißt `verteilbar` ist mindestens ein Zehntel der Forderungen. -/
def vorzeitigVerteilen (verteilbar forderungen : Nat) : Bool :=
  decide (forderungen ≤ 10 * verteilbar)

/-- Beispiele: Tilgungsplan drei Jahre, Abschöpfungsplan fünf Jahre. Nach zwei Jahren keine
    Restschuldbefreiung, nach drei (Tilgungsplan) ja, nach drei im Abschöpfungsplan noch nicht; bei
    Einstellung nie; wenn alle befriedigt sind, schon früher. -/
example :
    Plan.laufzeitJahre .tilgungsplan = 3 ∧ Plan.laufzeitJahre .abschoepfungsplan = 5 ∧
    restschuldbefreiung .tilgungsplan 2 false false = false ∧
    restschuldbefreiung .tilgungsplan 3 false false = true ∧
    restschuldbefreiung .abschoepfungsplan 3 false false = false ∧
    restschuldbefreiung .abschoepfungsplan 5 false false = true ∧
    restschuldbefreiung .abschoepfungsplan 5 false true = false ∧
    restschuldbefreiung .abschoepfungsplan 1 true false = true := by
  decide

/-- Beispiele für die Entscheidung über die Einleitung: ohne Hindernis eingeleitet; mit Hindernis, aber
    ohne Gläubigerantrag eingeleitet; mit Hindernis (Abschöpfungsverfahren vor 19 Jahren) und Antrag
    abgewiesen; vor 20 Jahren ist kein Hindernis mehr; Kosten nicht gedeckt. -/
example :
    entscheide {} true true = .eingeleitet ∧
    entscheide { verurteilung := true } false true = .eingeleitet ∧
    entscheide { jahreSeitAbschoepfung := some 19 } true true = .abgewiesen ∧
    entscheide { jahreSeitAbschoepfung := some 20 } true true = .eingeleitet ∧
    entscheide {} false false = .kostenNichtGedeckt ∧
    einstellungNachObliegenheit true true true true = true ∧
    einstellungNachObliegenheit true true true false = false ∧
    vorzeitigVerteilen 10 100 = true ∧ vorzeitigVerteilen 9 100 = false ∧
    verteile 1000 100 200 = { masse := 100, kosten := 200, glaeubiger := 700 } ∧
    verteile 250 100 200 = { masse := 100, kosten := 150, glaeubiger := 0 } := by
  decide

/-- Befund (§ 199 Abs 2): Laufzeit drei Jahre beim Tilgungsplan, fünf Jahre beim Abschöpfungsplan;
    der Tilgungsplan ist also zwei Jahre kürzer. -/
theorem laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan :
    Plan.laufzeitJahre .tilgungsplan = 3 ∧ Plan.laufzeitJahre .abschoepfungsplan = 5 ∧
    Plan.laufzeitJahre .tilgungsplan < Plan.laufzeitJahre .abschoepfungsplan := by
  decide

/-- Befund: Die Sperre für ein neues Abschöpfungsverfahren (20 Jahre, § 201 Abs 1 Z 6) ist länger als
    die Sperre für einen Zahlungsplan nach einem Abschöpfungsverfahren (10 Jahre, § 194 Abs 2 Z 4):
    Liegt die Einleitung zwischen zehn und weniger als 20 Jahren zurück, ist ein Zahlungsplan wieder
    zulässig, ein neues Abschöpfungsverfahren aber noch nicht. -/
theorem abschoepfung_sperre_laenger_als_zahlungsplan_sperre :
    Schuldenregulierung.sperreNachAbschoepfungJahre < sperreJahre ∧
    Schuldenregulierung.zahlungsplanZulaessig { fristJahre := 5, jahreSeitAbschoepfung := some 15 } = true ∧
    innerhalbSperre { jahreSeitAbschoepfung := some 15 } = true := by
  decide

/-- Befund (§ 201 Abs 4): Ohne glaubhaft gemachten Antrag eines Insolvenzgläubigers wird nie abgewiesen,
    auch nicht bei einem Einleitungshindernis. -/
theorem ohne_glaeubigerantrag_keine_abweisung (h : Hindernisse) (k : Bool) :
    entscheide h false k ≠ .abgewiesen := by
  unfold entscheide
  cases k <;> simp

/-- Befund (§ 213 Abs 1): Ein eingestelltes Verfahren führt nie zur Restschuldbefreiung. -/
theorem eingestellt_keine_restschuldbefreiung (p : Plan) (j : Nat) (b : Bool) :
    restschuldbefreiung p j b true = false := by
  simp [restschuldbefreiung]

/-- Befund: Nach Ablauf der Laufzeit (ohne Einstellung) folgt die Restschuldbefreiung, und zwar
    unabhängig davon, ob alle Gläubiger befriedigt wurden. -/
theorem nach_laufzeit_restschuldbefreiung (p : Plan) (j : Nat) (b : Bool) (h : p.laufzeitJahre ≤ j) :
    restschuldbefreiung p j b false = true := by
  simp [restschuldbefreiung, h]

/-- Befund (§ 211 Abs 1 Z 2): Ohne Verschulden keine Einstellung wegen Obliegenheitsverletzung. -/
theorem einstellung_braucht_verschulden (a v b : Bool) :
    einstellungNachObliegenheit a v b false = false := by
  simp [einstellungNachObliegenheit]

/-- Befund (§ 203 Abs 1): Verteilt wird nie mehr als eingegangen ist, und die Insolvenzgläubiger
    bekommen erst, was nach den Masseforderungen und den Kosten übrig ist. -/
theorem verteilung_summe_hoechstens_betrag (betrag m k : Nat) :
    (verteile betrag m k).masse + (verteile betrag m k).kosten + (verteile betrag m k).glaeubiger
      = betrag ∧
    (verteile betrag m k).masse ≤ m ∧ (verteile betrag m k).kosten ≤ k := by
  unfold verteile
  simp
  omega

/-- Befund: Je mehr eingeht, desto mehr bekommen die Insolvenzgläubiger (nie weniger), wenn Masse
    und Kosten gleich bleiben. -/
theorem glaeubiger_bekommen_nie_weniger (b1 b2 m k : Nat) (h : b1 ≤ b2) :
    (verteile b1 m k).glaeubiger ≤ (verteile b2 m k).glaeubiger := by
  unfold verteile
  simp
  omega

end AustrianLawLean.IO.Abschoepfung

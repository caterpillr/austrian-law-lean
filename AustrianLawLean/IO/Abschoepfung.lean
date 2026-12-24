import AustrianLawLean.IO.Schuldenregulierung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Abschöpfungsverfahren mit Restschuldbefreiung (§§ 199 bis 203, 210, 211, 213, 283 IO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. IO § 199 (`NOR40236984`), § 200 (`NOR40118521`),
§ 201 (`NOR40236985`), § 202 (`NOR40236986`), § 203 (`NOR40236987`), § 210 (`NOR40236991`), § 211
(`NOR40118531`), § 213 (`NOR40236994`), § 283 (`NOR40237003`).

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
  Abschöpfungsverfahren vorzeitig einzustellen, wenn der Schuldner 1. wegen einer Straftat nach den
  §§ 156, 158, 162 oder 292a StGB rechtskräftig verurteilt wurde und diese Verurteilung weder getilgt ist
  noch der beschränkten Auskunft aus dem Strafregister unterliegt oder die Obliegenheit nach § 210 Abs. 1
  Z 8 verletzt oder 2. eine seiner Obliegenheiten verletzt und dadurch die Befriedigung der
  Insolvenzgläubiger beeinträchtigt; dies gilt nicht, wenn den Schuldner kein Verschulden trifft.“
* **§ 213 Abs 1 Satz 1 IO:** „Nach Ende der Laufzeit der Abtretungserklärung oder wenn die
  Insolvenzforderungen aller Gläubiger, die ihre Forderungen angemeldet haben, befriedigt wurden, hat das
  Gericht das Abschöpfungsverfahren, das nicht eingestellt wurde, für beendet zu erklären und
  gleichzeitig auszusprechen, dass der Schuldner von den im Verfahren nicht erfüllten Verbindlichkeiten
  gegenüber den Insolvenzgläubigern befreit ist (Restschuldbefreiung).“

* **§ 283 Abs 9 IO:** „Die Bestimmungen über den Tilgungsplan (§§ 199, 201 Abs. 2, § 216 Abs. 1) treten,
  soweit davon Verbraucher erfasst sind, mit Ablauf des 16. Juli 2026 außer Kraft; diese Bestimmungen
  bleiben anwendbar, wenn der Antrag auf Durchführung des Abschöpfungsverfahrens mit Restschuldbefreiung
  mit Tilgungsplan vor dem 17. Juli 2026 bei Gericht eingelangt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Text des § 199 selbst nennt
den Tilgungsplan unverändert; die Einschränkung für Verbraucher steht nur in § 283 Abs 9.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IO §199"`, Gericht `Justiz`: keine Treffer unter diesem Normkürzel;
`"IO §211"`, Gericht `Justiz`: drei Rechtssätze, davon einer hier eingearbeitet. Zum Unterhalt im
Abschöpfungsverfahren siehe **OGH RS0125930** (`EO/Freibetrag291a.lean`) und **RS0128751**
(`EO/Unterhaltsexekution.lean`). Zur Frage, ob § 210 Abs 1 Z 8 unter § 211 Abs 1 Z 1 fällt, gibt es keinen
Rechtssatz; das steht im Gesetzeswortlaut.
* **OGH RS0135278** (ECLI:AT:OGH0002:2024:RS0135278, IO § 211, § 213 Abs 1), im Wortlaut: »Nur wenn bei
  Ende der Laufzeit der Abtretungserklärung bereits ein (offener) Antrag eines Insolvenzgläubigers auf
  vorzeitige Einstellung des Abschöpfungsverfahrens nach § 211 IO vorliegt, ist über diesen gemäß § 213
  Abs 1 Satz 2 IO vorrangig zu entscheiden. Anderenfalls ist ohne weiteres nach § 213 Abs 1 Satz 1 IO
  Beschluss zu fassen.« (Nicht modelliert: Das Modell kennt den offenen Antrag am Laufzeitende nur als
  Parameter `eingestellt` der `restschuldbefreiung`.)

## Befunde

* **Drei oder fünf Jahre (`laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan`):** Die Abtretung des
  pfändbaren Einkommens läuft beim Tilgungsplan drei Jahre, beim Abschöpfungsplan fünf Jahre, jeweils ab
  Rechtskraft des Einleitungsbeschlusses; danach folgt die Restschuldbefreiung (`restschuldbefreiung`).
  Das ist die Laufzeit der Abtretungserklärung; die Dauer des Insolvenzverfahrens davor kommt dazu und
  ist nicht modelliert.
* **Tilgungsplan nicht mehr für Verbraucher (`verbraucher_nach_stichtag_nur_abschoepfungsplan`,
  `unternehmer_immer_tilgungsplan`, `verbraucher_vor_stichtag_tilgungsplan`):** Nach § 283 Abs 9 IO ist
  der dreijährige Tilgungsplan für Verbraucher mit Ablauf des 16. Juli 2026 außer Kraft getreten; er
  bleibt nur für Anträge, die vor dem 17. Juli 2026 bei Gericht eingelangt sind. Ein Verbraucher, der
  heute (Rechtsstand 4. Dezember 2026) den Antrag stellt, hat nur den fünfjährigen Abschöpfungsplan
  (`verbraucher_heute_fuenf_jahre`). Für Unternehmer bleibt der Tilgungsplan. „Verbraucher“ ist ein
  Parameter des Modells; wer es ist, steht nicht in § 283 Abs 9 und wird hier nicht geprüft.
* **Nach 20 Jahren wieder (`abschoepfung_sperre_laenger_als_zahlungsplan_sperre`):** Ein neues
  Abschöpfungsverfahren ist erst 20 Jahre nach der Einleitung des früheren möglich (§ 201 Abs 1 Z 6), ein
  Zahlungsplan schon nach zehn (§ 194 Abs 2 Z 4).
* **Abweisung nur auf Antrag eines Gläubigers (`ohne_glaeubigerantrag_keine_abweisung`):** Auch bei einem
  Einleitungshindernis weist das Gericht nur auf Antrag eines Insolvenzgläubigers ab (§ 201 Abs 4); ohne
  Hindernis und bei gedeckten Kosten wird eingeleitet.
* **Reihenfolge der Verteilung (`verteilung_summe_hoechstens_betrag`, `verteilung_vorrang`):** Der
  Treuhänder verteilt erst an die Masseforderungen, dann die Kosten, dann die Insolvenzgläubiger
  (§ 203 Abs 1); verteilt wird nie mehr als eingegangen ist, und die Kosten bekommen erst etwas, wenn die
  Masseforderungen voll gedeckt sind, die Insolvenzgläubiger erst, wenn auch die Kosten voll gedeckt sind.
  Ab 10 % Quote wird schon vorher verteilt.
* **Vorzeitiges Ende, zwei Wege (`einstellung_z2_braucht_verschulden`,
  `einstellung_z1_ohne_verschulden`):** Bei einer sonstigen Obliegenheitsverletzung (§ 211 Abs 1 Z 2)
  wird nicht eingestellt, wenn den Schuldner kein Verschulden trifft; sie muss zudem die Befriedigung der
  Gläubiger beeinträchtigen. Eine Verurteilung nach §§ 156, 158, 162, 292a StGB und neue Schulden, die der
  Schuldner bei Fälligkeit nicht bezahlen kann (Verletzung des § 210 Abs 1 Z 8), stehen dagegen in Z 1:
  Sie führen auf Antrag eines Insolvenzgläubigers ohne Beeinträchtigungs- und Verschuldensprüfung der Z 2
  zur Einstellung. Der Antrag eines Insolvenzgläubigers ist immer Voraussetzung (nur Abs 3, Tod des
  Schuldners, geschieht von Amts wegen, und ist nicht modelliert).

**Annahmen:** (1) Laufzeit in ganzen Jahren, Monate = 12 mal Jahre. (2) Die Hindernisse sind als
Wahrheitswerte vom Aufrufer zu liefern (Verurteilungen, Verletzung von Mitwirkungspflichten und
Erwerbsobliegenheit sind Tatfragen).

## Nicht modelliert

* Die Hindernisse nach § 201 Abs 1 Z 3 und 4 und Abs 2 (nur summarisch im Parameter
  `sonstigesHindernis`), § 201 Abs 3 (Fristen bei Nichtunternehmern), Abtretung an Dritte.
* Wer „Verbraucher“ im Sinn des § 283 Abs 9 ist (Parameter), Übergangsrecht darüber hinaus (§ 283
  Abs 6), die Antragsfrist von einem Jahr (§ 211 Abs 1 Satz 2), Einstellung nach § 211 Abs 2 und Abs 3.
* Die Obliegenheiten des § 210 im Einzelnen (hier ein Parameter), selbständige Tätigkeit (§ 210 Abs 2),
  Rechnungslegung, Treuhänderkosten, Widerruf der Restschuldbefreiung (§ 216), Wirkung der
  Restschuldbefreiung (§ 214) und Ausnahmen (Unterhalt, Strafen: nicht geprüft).
* Die Höhe der Beträge, die dem Treuhänder zukommen: dafür `EO/Existenzminimum.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 199 bis 203, 210, 211, 213, 283 Abs 9 IO, OGH RS0135278 | `laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan`, `abschoepfung_sperre_laenger_als_zahlungsplan_sperre`, `ohne_glaeubigerantrag_keine_abweisung`, `verteilung_summe_hoechstens_betrag`, `verteilung_vorrang`, `verbraucher_nach_stichtag_nur_abschoepfungsplan`, `einstellung_z1_ohne_verschulden`

namespace AustrianLawLean.IO.Abschoepfung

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

/-- Erster Tag ohne Tilgungsplan für Verbraucher: 17. Juli 2026 (§ 283 Abs 9: außer Kraft mit Ablauf des
    16. Juli 2026). -/
def stichtagTilgungsplan : Grundlagen.Datum := { jahr := 2026, monat := 7, tag := 17 }

/-- Steht der Tilgungsplan offen? Für Verbraucher nur, wenn der Antrag auf Durchführung des
    Abschöpfungsverfahrens vor dem 17. Juli 2026 bei Gericht eingelangt ist; für andere Schuldner
    (Unternehmer) unverändert (§ 283 Abs 9 IO). -/
def tilgungsplanOffen (verbraucher : Bool) (antragEingelangt : Grundlagen.Datum) : Bool :=
  !verbraucher || Grundlagen.Datum.lt antragEingelangt stichtagTilgungsplan

/-- Die Pläne, die dem Schuldner offenstehen: der Abschöpfungsplan immer, der Tilgungsplan nur nach
    `tilgungsplanOffen` (§ 199 Abs 1 mit § 283 Abs 9 IO). -/
def offenePlaene (verbraucher : Bool) (antragEingelangt : Grundlagen.Datum) : List Plan :=
  if tilgungsplanOffen verbraucher antragEingelangt then [.tilgungsplan, .abschoepfungsplan]
  else [.abschoepfungsplan]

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

/-- Vorzeitige Einstellung wegen sonstiger Obliegenheitsverletzung (§ 211 Abs 1 Z 2): Verletzung und
    Beeinträchtigung der Gläubigerbefriedigung, außer den Schuldner trifft kein Verschulden. Voraussetzung
    ist ein Antrag eines Insolvenzgläubigers. Verurteilung und neue Schulden (Z 1) siehe `einstellung`. -/
def einstellungNachObliegenheit (antrag verletzt beeintraechtigt verschuldet : Bool) : Bool :=
  antrag && verletzt && beeintraechtigt && verschuldet

/-- Vorzeitige Einstellung nach § 211 Abs 1 auf Antrag eines Insolvenzgläubigers: Z 1 (`z1`: rechtskräftige
    Verurteilung nach §§ 156, 158, 162, 292a StGB, nicht getilgt, oder Verletzung des § 210 Abs 1 Z 8:
    neue Schulden, die bei Fälligkeit nicht bezahlt werden können) genügt allein; sonst gilt Z 2
    (`einstellungNachObliegenheit`). -/
def einstellung (antrag z1 verletzt beeintraechtigt verschuldet : Bool) : Bool :=
  antrag && (z1 || (verletzt && beeintraechtigt && verschuldet))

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

/-- Beispiele für die vorzeitige Einstellung: Neue Schulden (Z 1) führen auf Antrag auch ohne Verschulden
    und ohne Beeinträchtigung zur Einstellung; die sonstige Obliegenheitsverletzung (Z 2) nicht; ohne
    Antrag nie. -/
example :
    einstellung true true false false false = true ∧
    einstellung true false true true false = false ∧
    einstellung true false true true true = true ∧
    einstellung false true true true true = false := by
  decide

/-- Beispiele zu § 283 Abs 9: Ein Verbraucher mit Antrag am 4. Dezember 2026 hat nur den
    Abschöpfungsplan; mit Antrag am 16. Juli 2026 noch den Tilgungsplan; am 17. Juli 2026 nicht mehr;
    ein Unternehmer hat ihn auch nach dem Stichtag. -/
example :
    offenePlaene true { jahr := 2026, monat := 12, tag := 4 } = [.abschoepfungsplan] ∧
    offenePlaene true { jahr := 2026, monat := 7, tag := 16 } = [.tilgungsplan, .abschoepfungsplan] ∧
    offenePlaene true { jahr := 2026, monat := 7, tag := 17 } = [.abschoepfungsplan] ∧
    offenePlaene false { jahr := 2026, monat := 12, tag := 4 } = [.tilgungsplan, .abschoepfungsplan] := by
  decide

/-- Befund (§ 199 Abs 2): Laufzeit drei Jahre beim Tilgungsplan, fünf Jahre beim Abschöpfungsplan;
    der Tilgungsplan ist also zwei Jahre kürzer. -/
theorem laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan :
    Plan.laufzeitJahre .tilgungsplan = 3 ∧ Plan.laufzeitJahre .abschoepfungsplan = 5 ∧
    Plan.laufzeitJahre .tilgungsplan < Plan.laufzeitJahre .abschoepfungsplan := by
  decide

/-- Befund (§ 283 Abs 9): Ein Verbraucher, dessen Antrag am oder nach dem 17. Juli 2026 eingelangt ist,
    hat nur den Abschöpfungsplan. -/
theorem verbraucher_nach_stichtag_nur_abschoepfungsplan (d : Grundlagen.Datum)
    (h : Grundlagen.Datum.lt d stichtagTilgungsplan = false) :
    offenePlaene true d = [.abschoepfungsplan] := by
  simp [offenePlaene, tilgungsplanOffen, h]

/-- Befund (§ 283 Abs 9): Für Unternehmer bleibt der Tilgungsplan, ganz gleich, wann der Antrag eingelangt
    ist. -/
theorem unternehmer_immer_tilgungsplan (d : Grundlagen.Datum) :
    Plan.tilgungsplan ∈ offenePlaene false d := by
  simp [offenePlaene, tilgungsplanOffen]

/-- Befund (§ 283 Abs 9): Für einen Verbraucher mit Antrag vor dem 17. Juli 2026 bleibt der Tilgungsplan
    anwendbar. -/
theorem verbraucher_vor_stichtag_tilgungsplan (d : Grundlagen.Datum)
    (h : Grundlagen.Datum.lt d stichtagTilgungsplan = true) :
    Plan.tilgungsplan ∈ offenePlaene true d := by
  simp [offenePlaene, tilgungsplanOffen, h]

/-- Befund: Ein Verbraucher, der am 4. Dezember 2026 den Antrag stellt, hat nur den fünfjährigen
    Abschöpfungsplan: jede offene Laufzeit beträgt fünf Jahre. -/
theorem verbraucher_heute_fuenf_jahre :
    ∀ p ∈ offenePlaene true { jahr := 2026, monat := 12, tag := 4 }, p.laufzeitJahre = 5 := by
  decide

/-- Befund: Die Sperre für ein neues Abschöpfungsverfahren (20 Jahre, § 201 Abs 1 Z 6) ist länger als
    die Sperre für einen Zahlungsplan (10 Jahre, § 194 Abs 2 Z 4). Eingeleitet am 1. März 2015, neuer
    Antrag am 4. Jänner 2027, also nach elf Jahren: Der Zahlungsplan ist wieder zulässig, ein neues
    Abschöpfungsverfahren noch nicht. Nach neun Jahren ist beides gesperrt. -/
theorem abschoepfung_sperre_laenger_als_zahlungsplan_sperre :
    Schuldenregulierung.inZehnJahren (some (⟨2015, 3, 1⟩, .restschuldbefreiung)) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    innerhalbSperre { jahreSeitAbschoepfung := some 11 } = true ∧
    Schuldenregulierung.inZehnJahren (some (⟨2017, 3, 1⟩, .restschuldbefreiung)) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    innerhalbSperre { jahreSeitAbschoepfung := some 9 } = true ∧
    innerhalbSperre { jahreSeitAbschoepfung := some 20 } = false := by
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

/-- Befund (§ 211 Abs 1 Z 2): Ohne Verschulden keine Einstellung wegen der sonstigen
    Obliegenheitsverletzung. -/
theorem einstellung_z2_braucht_verschulden (a v b : Bool) :
    einstellungNachObliegenheit a v b false = false := by
  simp [einstellungNachObliegenheit]

/-- Befund (§ 211 Abs 1 Z 1): Fällt der Fall unter Z 1 (Verurteilung oder neue Schulden nach § 210 Abs 1
    Z 8), wird auf Antrag eingestellt, auch ohne Verschulden und ohne Beeinträchtigung. -/
theorem einstellung_z1_ohne_verschulden (v b s : Bool) :
    einstellung true true v b s = true := by
  simp [einstellung]

/-- Befund (§ 211 Abs 1): Ohne Antrag eines Insolvenzgläubigers keine Einstellung nach Abs 1, auch nicht
    nach Z 1. -/
theorem einstellung_braucht_antrag (z v b s : Bool) :
    einstellung false z v b s = false := by
  simp [einstellung]

/-- Befund (§ 203 Abs 1): Es wird genau das Eingegangene verteilt (Masse, Kosten und Insolvenzgläubiger
    zusammen sind der Betrag), und Masse und Kosten bekommen nie mehr als ihre Forderung. -/
theorem verteilung_summe_hoechstens_betrag (betrag m k : Nat) :
    (verteile betrag m k).masse + (verteile betrag m k).kosten + (verteile betrag m k).glaeubiger
      = betrag ∧
    (verteile betrag m k).masse ≤ m ∧ (verteile betrag m k).kosten ≤ k := by
  unfold verteile
  simp
  omega

/-- Befund (§ 203 Abs 1, Vorrang): Die Kosten bekommen erst etwas, wenn die Masseforderungen voll gedeckt
    sind; die Insolvenzgläubiger erst, wenn auch die Kosten voll gedeckt sind. -/
theorem verteilung_vorrang (betrag m k : Nat) :
    (0 < (verteile betrag m k).kosten → (verteile betrag m k).masse = m) ∧
    (0 < (verteile betrag m k).glaeubiger →
      (verteile betrag m k).masse = m ∧ (verteile betrag m k).kosten = k) := by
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

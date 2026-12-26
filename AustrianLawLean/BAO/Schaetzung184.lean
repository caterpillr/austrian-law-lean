import AustrianLawLean.Grundlagen.Wertung

/-!
# Schätzung der Grundlagen (§ 184 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 184 (`NOR12043958`), Gesetzesnummer `10003940`.

Zitate:
* **§ 184 Abs 1:** „Soweit die Abgabenbehörde die Grundlagen für die Abgabenerhebung nicht ermitteln oder berechnen kann, hat sie diese zu
  schätzen.“ „Dabei sind alle Umstände zu berücksichtigen, die für die Schätzung von Bedeutung sind.“
* **§ 184 Abs 2:** „Zu schätzen ist insbesondere dann, wenn der Abgabepflichtige über seine Angaben keine ausreichenden Aufklärungen zu
  geben vermag oder weitere Auskunft über Umstände verweigert, die für die Ermittlung der Grundlagen (Abs. 1) wesentlich sind.“
* **§ 184 Abs 3:** „Zu schätzen ist ferner, wenn der Abgabepflichtige Bücher oder Aufzeichnungen, die er nach den Abgabenvorschriften zu
  führen hat, nicht vorlegt oder wenn die Bücher oder Aufzeichnungen sachlich unrichtig sind oder solche formelle Mängel aufweisen, die
  geeignet sind, die sachliche Richtigkeit der Bücher oder Aufzeichnungen in Zweifel zu ziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §184"` abgefragt, die ersten zehn gelesen. Ausgewählt:

* **VwGH Ra 2024/13/0073** (`ECLI:AT:VWGH:2024:RA2024130073.L01`): »Die Wahl der Schätzungsmethode steht der Abgabenbehörde grundsätzlich frei.«
* **VwGH 2009/15/0223** (`ECLI:AT:VWGH:2011:2009150223.X07`): »Auch mit Hilfe der Methode des Sicherheitszuschlages soll kein anderes Ergebnis erreicht werden, als jenes, das der wahrscheinlichsten Bemessungsgrundlage nahekommt.«
* **VwGH 2006/13/0057** (`ECLI:AT:VWGH:2011:2006130057.X01`): »Der Sicherheitszuschlag muss als Schätzungsmethode sachlich und zeitlich in einer Beziehung zu den Aufzeichnungsmängeln stehen«.
* **VwGH Ra 2026/13/0085** (`ECLI:AT:VWGH:2026:RA2026130085.L02`): »Aus einer Schätzungsbefugnis wegen mangelhafter Aufzeichnungen für einen bestimmten Zeitraum ergibt sich keine Schätzungsbefugnis für andere Zeiträume«.
* **OGH RS0053312** (`ECLI:AT:OGH0002:1994:RS0053312`): »Die in § 184 BAO statuierte Schätzung stellt grundsätzlich ein zur Wahrheitsfindung (auch) im gerichtlichen Strafverfahren taugliches Beweismittel dar.«


* **VfGH B689/70** (`ECLI:AT:VFGH:1972:B689.1972`): »Aus der Befolgung der Verschwiegenheitspflicht durch den Abgabepflichtigen kann die Schätzungsbefugnis nicht abgeleitet werden.«
* **VfGH B370/95** (`ECLI:AT:VFGH:1996:B370.1995`): »weil sich die Höhe des Sicherheitszuschlags danach zu richten hat, in welchem Ausmaß sich die Annahme«.

VfGH zu § 184 abgefragt (zwölf Treffer, die ersten drei gelesen; B370/95 aus der Abfrage zu § 188). Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

### Schätzung trotz Verschwiegenheitspflicht
**Art:** Einschränkung
**Wortlaut:** § 184 Abs 2 und 3 BAO ordnen die Schätzung an, wenn Auskunft verweigert wird oder Bücher nicht vorgelegt werden, ohne nach dem Grund zu fragen.
**Rechtsprechung:** VfGH B689/70 (1972), `ECLI:AT:VFGH:1972:B689.1972`: »Aus der Befolgung der Verschwiegenheitspflicht durch den Abgabepflichtigen kann die Schätzungsbefugnis nicht abgeleitet werden.« Die Eingaben des Moduls sind in diesem Sinn zu verstehen.

### Sicherheitszuschlag
**Art:** Ergänzung
**Wortlaut:** § 184 BAO ordnet die Schätzung an und verlangt, alle bedeutsamen Umstände zu berücksichtigen; einen Sicherheitszuschlag nennt er nicht.
**Rechtsprechung:** VwGH 2009/15/0223 (2011), `ECLI:AT:VWGH:2011:2009150223.X07`: »Der Sicherheitszuschlag hat ebenso wie andere Schätzungskomponenten nicht Strafcharakter«. Das Modul rechnet keinen Zuschlag.

## Befunde

* **Befund:** Wer Bücher, die er führen muss, ohne rechtlichen Hinderungsgrund nicht vorlegt, wird geschätzt, auch wenn sich die Grundlagen sonst ermitteln ließen
  (`bao_keine_buecher`); wer nicht führen muss, fällt nicht unter diesen Fall.
* **Befund:** Die Schätzung betrifft nur den Teil, der sich nicht ermitteln lässt (‚Soweit‘, `bao_nur_der_fehlende_teil`).

**Annahmen:** ‚ausreichend‘, ‚wesentlich‘, ‚sachlich unrichtig‘ und die Eignung formeller Mängel sind Wertungen. Das Modul sagt nur, ob zu
schätzen ist, nicht wie hoch. ‚Verweigert‘ und ‚nicht vorgelegt‘ meinen kein Verhalten, das eine gesetzliche
Verschwiegenheitspflicht gebietet (VfGH B689/70). Ein Sicherheitszuschlag steht nicht im Gesetz (nur Rechtsprechung).

## Nicht modelliert

* Die Schätzungsmethode (Zurechnung, Vergleich, Kalkulation), die Höhe und ein Sicherheitszuschlag, die Begründung der Schätzung im
  Bescheid, die Schätzung nach § 184 im Finanzstrafverfahren (`FinStrG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 184 BAO (Schätzung) | `bao_keine_buecher`, `bao_nur_der_fehlende_teil`, `bao_schaetzung_beispiele`

namespace AustrianLawLean.BAO.Schaetzung184

open AustrianLawLean.Grundlagen.Wertung

/-- Die Umstände eines Falls zur Frage, ob geschätzt werden muss. -/
structure Lage where
  /-- Die Grundlagen lassen sich nicht ermitteln oder berechnen. -/
  nichtErmittelbar : Wertung
  /-- Der Abgabepflichtige vermag über seine Angaben keine ausreichende Aufklärung zu geben. -/
  keineAufklaerung : Wertung
  /-- Er verweigert weitere Auskunft über Umstände, die für die Grundlagen wesentlich sind. Keine Verweigerung, wenn eine gesetzliche
      Verschwiegenheitspflicht die Auskunft verbietet (VfGH B689/70). -/
  auskunftVerweigert : Wertung
  /-- Er muss Bücher oder Aufzeichnungen nach den Abgabenvorschriften führen. -/
  buchfuehrungspflichtig : Bool
  /-- Er legt sie nicht vor, ohne dass eine gesetzliche Verschwiegenheitspflicht die Vorlage verbietet. -/
  nichtVorgelegt : Bool
  /-- Die Bücher oder Aufzeichnungen sind sachlich unrichtig. -/
  sachlichUnrichtig : Wertung
  /-- Formelle Mängel, die geeignet sind, die sachliche Richtigkeit zu bezweifeln. -/
  formelleMaengelGeeignet : Wertung
  deriving DecidableEq, Repr

/-- § 184 Abs 2: Aufklärung fehlt oder Auskunft über Wesentliches wird verweigert.
    @key p184/abs2 -/
def abs2 (l : Lage) : Wertung := Wertung.oder l.keineAufklaerung l.auskunftVerweigert

/-- § 184 Abs 3: Zu führende Bücher nicht vorgelegt, sachlich unrichtig oder mit formellen Mängeln, die die Richtigkeit bezweifeln
    lassen.
    @key p184/abs3 -/
def abs3 (l : Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (l.buchfuehrungspflichtig && l.nichtVorgelegt))
    (Wertung.oder l.sachlichUnrichtig l.formelleMaengelGeeignet)

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Es ist zu schätzen. -/
  | zuSchaetzen
  /-- Keiner der genannten Gründe liegt vor; § 184 Abs 1 bis 3 ordnet keine Schätzung an. -/
  | keinGenannterGrund
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 184: Ist zu schätzen? Abs 1 (nicht ermittelbar) oder einer der Fälle der Abs 2 und 3.
    @key p184/abs1/satz1, p184/abs2, p184/abs3 -/
def pruefe (l : Lage) : Ergebnis :=
  match Wertung.oder l.nichtErmittelbar (Wertung.oder (abs2 l) (abs3 l)) with
  | .ja => .zuSchaetzen
  | .nein => .keinGenannterGrund
  | .offen => .offen

/-- § 184 Abs 1 Satz 1: ‚Soweit‘ nicht ermittelbar: Von den Grundlagen (in Cent) wird nur der Teil geschätzt, den die Behörde nicht
    ermitteln oder berechnen kann.
    @key p184/abs1/satz1 -/
def zuSchaetzenderTeil (gesamt ermittelt : Nat) : Nat := gesamt - ermittelt

/-- § 184 Abs 1 Satz 2: Die Schätzung hat alle bedeutsamen Umstände zu berücksichtigen (`fehlend`: Anzahl der bedeutsamen Umstände,
    die nicht berücksichtigt wurden).
    @key p184/abs1/satz2 -/
def alleUmstaende (fehlend : Nat) : Bool := fehlend == 0

/-- Ein Fall ohne jeden Schätzungsgrund (Beispiel). -/
def musterLage : Lage := ⟨.nein, .nein, .nein, true, false, .nein, .nein⟩

theorem bao_schaetzung_beispiele :
    pruefe musterLage = .keinGenannterGrund ∧ pruefe { musterLage with nichtErmittelbar := .ja } = .zuSchaetzen ∧
    pruefe { musterLage with keineAufklaerung := .ja } = .zuSchaetzen ∧ pruefe { musterLage with auskunftVerweigert := .ja } = .zuSchaetzen ∧
    pruefe { musterLage with sachlichUnrichtig := .ja } = .zuSchaetzen ∧ pruefe { musterLage with formelleMaengelGeeignet := .ja } = .zuSchaetzen ∧
    pruefe { musterLage with sachlichUnrichtig := .offen } = .offen ∧ alleUmstaende 0 = true ∧ alleUmstaende 1 = false := by
  decide

/-- Befund (§ 184 Abs 3): Nicht vorgelegte Pflichtbücher führen zur Schätzung, auch wenn alles andere in Ordnung ist. -/
theorem bao_keine_buecher :
    pruefe { musterLage with nichtVorgelegt := true } = .zuSchaetzen ∧
    pruefe { musterLage with nichtVorgelegt := true, buchfuehrungspflichtig := false } = .keinGenannterGrund := by
  decide

theorem bao_nur_der_fehlende_teil :
    zuSchaetzenderTeil 1000000 900000 = 100000 ∧ zuSchaetzenderTeil 1000000 1000000 = 0 ∧ zuSchaetzenderTeil 1000000 0 = 1000000 := by
  decide

end AustrianLawLean.BAO.Schaetzung184

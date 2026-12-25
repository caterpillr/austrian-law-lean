import AustrianLawLean.GKTG.Amtshandlungen
import AustrianLawLean.Grundlagen.Datum

/-!
# Gerichtsgebührengesetz — Gebühren in der Exekution bei befreitem Gläubiger (§ 21) und in Verlassenschaften (§ 24)

Muss der betreibende Gläubiger keine Gerichtsgebühren zahlen, trägt sie der Verpflichtete; § 21 regelt, wie. In Verlassenschaften
richtet sich die Pauschalgebühr nach dem reinen Wert des Vermögens am Todestag; § 24 sagt, was nicht abgezogen wird und wer zahlt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 21 (`NOR40243696`),
seit 1. Mai 2022, Art. 1 § 24 (`NOR40173177`), seit 17. August 2015.

Zitate:
* **§ 21 Abs 1 GGG:** „Im Exekutionsverfahren ist der Verpflichtete zur Zahlung der Gerichtsgebühren, die die gebührenbefreite Partei zu entrichten gehabt hätte, auf jeden Fall verpflichtet, soweit nicht der Antrag des betreibenden Gläubigers abgewiesen wird oder soweit nicht nach § 75 EO die Gebühren dem Gläubiger zur Last fallen.“
* **§ 21 Abs 2 Satz 2 GGG:** „Das gilt nicht, wenn sich der Exekutionsantrag ausschließlich auf zwangsweise Pfandrechtsbegründung oder Exekution zur Sicherstellung durch Pfandrechtsvormerkung richtet; in diesem Fall hat die Vorschreibungsbehörde dem Verpflichteten die Gebühren nach den Bestimmungen des Gerichtlichen Einbringungsgesetzes vorzuschreiben.“
* **§ 21 Abs 2a Satz 2 GGG:** „Die Exekution ist auch zur Hereinbringung der festgesetzten Gebühren zu führen; die Gebührenforderung steht im Rang vor der betriebenen Forderung.“
* **§ 21 Abs 4 Satz 1 GGG:** „Die Gerichtsgebühren, die durch das von der Einbringungsstelle beantragte Exekutionsverfahren entstehen, erhöhen sich um 9,40 Euro (Anm. 1); sie gehören zu den Kosten des Exekutionsverfahrens.“
  (Anm. 1: nach BGBl. II Nr. 51/2025 ab 1. April 2025 11,60 Euro, nach BGBl. II Nr. 227/2026 ab 1. August 2026 12,30 Euro.)
* **§ 24 Abs 1 Satz 3 GGG:** „Bei Ermittlung des reinen Wertes werden Vermächtnisse, Pflichtteilsrechte, die Kosten und die Gebühren der Abhandlung (einschließlich der Gebühren des Gerichtskommissärs) und die Erbschaftssteuer nicht abgezogen.“
* **§ 24 Abs 2 GGG, Schlussteil:** „die Zahlenden sind berechtigt, von Erben, Vermächtnisnehmern und Pflichtteilsberechtigten den Ersatz der Gebühr, die auf das ihnen zustehende Vermögen entfällt, zu fordern, es sei denn, dass ihnen der Verstorbene die Gebührenentrichtung auferlegt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS, abgefragt am 25. Dezember 2026: ‚GGG § 21‘ 2 Treffer (Justiz) und 13 Treffer (VwGH, die ersten zehn gelesen), ‚GGG § 24‘ 1
Treffer (Justiz) und 7 Treffer (VwGH, alle gelesen). Nicht abgefragt: VfGH.

* **VwGH 2010/16/0012** (`ECLI:AT:VWGH:2013:2010160012.X01`): »Wird die Exekution nach § 39 Abs. 1 Z 6 EO eingestellt, so bleibt die verpflichtete Partei für die angefallenen Gerichtsgebühren zahlungspflichtig« (nur die Einstellungsgründe des Abs 3 befreien)
* **VwGH 2010/16/0012** (`ECLI:AT:VWGH:2013:2010160012.X03`): »Die Kostenfolge nach § 75 iVm § 74 EO tritt nicht von selbst ein, sondern setzt vielmehr einen Beschluss des Exekutionsgerichtes voraus.«
* **VwGH 95/16/0078** (`ECLI:AT:VWGH:1995:1995160078.X01`): »jener Wert anzusehen, den das Verlassenschaftsgericht auf Grund der Angaben im eidesstättigen Vermögensbekenntnis anerkannt und der Abhandlung zugrunde gelegt hat« (Sinn der Eingabe ‚Wert am Todestag‘)
* **OGH RS0135467** (`ECLI:AT:OGH0002:2025:RS0135467`): Ersatz nach § 24 Abs 2 analog für die Gebühr des Gerichtskommissärs (`ersatz` im Modul zum Gerichtskommissionstarif)

## Spannungen

Keine Spannung zwischen Wortlaut und den gelesenen Rechtssätzen festgestellt.

**Wortlautfragen:**

* **Welche Verbindlichkeiten sind abzuziehen?** § 24 Abs 1 nennt nur, was nicht abgezogen wird; die abziehbaren Verbindlichkeiten sind
  Eingabe.

## Befunde

* **Vermächtnisse und Pflichtteile mindern die Gebühr nicht (`nicht_abgezogen`).**
* **Beim bloßen Pfandrecht kein Auftrag im Bewilligungsbeschluss (`weg_beispiele`).** Dann schreibt die Vorschreibungsbehörde die
  Gebühren vor.
* **Die Erhöhung steigt mit dem Tag der Verordnung (`erhoehung_beispiele`).**

## Annahmen

* ‚Tarifpost 4 Z I lit. a‘ und der Antrag auf bloße Pfandrechtsbegründung oder Sicherstellung werden als Eingaben geführt.
* Den Ersatz teilt das Modul im Verhältnis der Werte und rundet auf ganze Cent ab, wie im Modul zum Gerichtskommissionstarif.

## Nicht modelliert

* @nicht-modelliert 10002667/art1p21/abs1: Die Zahlungspflicht des Verpflichteten mit ihren Ausnahmen rechnet `AustrianLawLean.EO.Vollzugsgebuehr454.verpflichteter456` (für die Vollzugsgebühr, mit denselben Ausnahmen).
* @nicht-modelliert 10002667/art1p21/abs3/satz1: Die Befreiung bei Einstellung nach § 39 Abs 1 Z 1 oder 9 EO rechnet dieselbe Funktion.
* Die Höhe der Pauschalgebühren selbst (Tarifposten 4 und 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 24 GGG, VwGH 2010/16/0012, 95/16/0078, OGH RS0135467 | `weg_beispiele`, `erhoehung_beispiele`, `nicht_abgezogen`, `zahler_und_ersatz`

namespace AustrianLawLean.GGG.ExekutionVerlassenschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 21 Abs 2, 2a, 3 Satz 2 und 4 -/

/-- Wie die Pauschalgebühr dem Verpflichteten auferlegt wird. -/
inductive Weg where
  /-- Auftrag im Bewilligungsbeschluss samt allfälliger Vollzugsgebühren. -/
  | auftragImBewilligungsbeschluss
  /-- Vorschreibung durch die Vorschreibungsbehörde nach dem Gerichtlichen Einbringungsgesetz. -/
  | vorschreibungsbehoerde
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 21 Abs 2: Gläubiger befreit, Verfahren nach TP 4 Z I lit a; ein Antrag ausschließlich auf zwangsweise Pfandrechtsbegründung
    oder Sicherstellung durch Pfandrechtsvormerkung nimmt den Auftrag im Beschluss aus.
    @key art1p21/abs2/satz1, art1p21/abs2/satz2 -/
def weg (glaeubigerBefreit tp4ZIlitA ausschliesslichPfandOderSicherstellung : Bool) : Weg :=
  if !glaeubigerBefreit || !tp4ZIlitA then .nichtGeregelt
  else if ausschliesslichPfandOderSicherstellung then .vorschreibungsbehoerde
  else .auftragImBewilligungsbeschluss

/-- Die Eigenschaften des Beschlusses nach Abs 2a. -/
structure Vollstreckung2a where
  /-- Der Beschluss ist sofort vollstreckbar. -/
  sofortVollstreckbar : Bool
  /-- Die Gebührenforderung steht im Rang vor der betriebenen Forderung. -/
  rangVorBetriebenerForderung : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 2a Satz 1 und 2: gilt für den Beschluss nach Abs 2, nicht für die Vorschreibung.
    @key art1p21/abs2a/satz1, art1p21/abs2a/satz2 -/
def vollstreckung (w : Weg) : Vollstreckung2a :=
  let b := w == .auftragImBewilligungsbeschluss
  ⟨b, b⟩

/-- § 21 Abs 2a Satz 3: Wurde der Beschluss irrtümlich nicht mit der Bewilligung gefasst, ist er auf Antrag des Revisors oder von
    Amts wegen innerhalb der Verjährungsfrist nachzuholen. Außerhalb der Frist sagt der Satz nichts.
    @key art1p21/abs2a/satz3 -/
def nachholung (irrtuemlichUnterblieben : Bool) (innerhalbVerjaehrung : Wertung) : Wertung :=
  if !irrtuemlichUnterblieben then .offen
  else match innerhalbVerjaehrung with
    | .ja => .ja
    | .nein => .offen
    | .offen => .offen

/-- § 21 Abs 3 Satz 2: Bereits entrichtete Gebühren werden zurückgezahlt, wenn der Verpflichtete wegen der Einstellung nach § 39
    Abs 1 Z 1 oder 9 EO befreit ist. Der Betrag ist der entrichtete.
    @key art1p21/abs3/satz2 -/
def rueckzahlung (befreitNachAbs3 : Bool) (entrichtetCent : Nat) : Nat := if befreitNachAbs3 then entrichtetCent else 0

/-- § 21 Abs 4 Satz 1 mit Anm 1: Erhöhung der Gebühren für das von der Einbringungsstelle beantragte Verfahren in Cent;
    `none` vor dem 1. Mai 2022.
    @key art1p21/abs4/satz1, art1p21/abs4/satz2 -/
def erhoehung (tag : Datum) : Option Nat :=
  if tag.toTag < (⟨2022, 5, 1⟩ : Datum).toTag then none
  else if tag.toTag < (⟨2025, 4, 1⟩ : Datum).toTag then some 940
  else if tag.toTag < (⟨2026, 8, 1⟩ : Datum).toTag then some 1160
  else some 1230

/-! ## § 24 -/

/-- Die Posten der Verlassenschaft am Todestag in Cent. -/
structure Nachlass where
  aktiva : Nat
  /-- Verbindlichkeiten, die abzuziehen sind. -/
  abziehbar : Nat
  vermaechtnisse : Nat
  pflichtteile : Nat
  abhandlungskosten : Nat
  erbschaftssteuer : Nat

/-- § 24 Abs 1: der reine Wert; Vermächtnisse, Pflichtteile, Kosten und Gebühren der Abhandlung und Erbschaftssteuer werden nicht
    abgezogen. @key art1p24/abs1/satz1, art1p24/abs1/satz2, art1p24/abs1/satz3 -/
def reinerWert (n : Nachlass) : Nat := n.aktiva - n.abziehbar

/-- Wer die Pauschalgebühr entrichten muss. -/
inductive Zahler where
  | erbe
  | antragsteller
  | bundBeiAneignung
  | sonstige
  deriving DecidableEq, Repr

/-- § 24 Abs 2 lit a bis c; wer nicht genannt ist, ist nach Abs 2 nicht verpflichtet, ohne dass damit anderes ausgeschlossen wäre.
    @key art1p24/abs2/satz1, art1p24/abs2/lita, art1p24/abs2/litb, art1p24/abs2/litc -/
def zahlungspflichtig : Zahler → Wertung
  | .erbe => .ja
  | .antragsteller => .ja
  | .bundBeiAneignung => .ja
  | .sonstige => .offen

/-- § 24 Abs 2 Schlussteil: Ersatz von Erben, Vermächtnisnehmern und Pflichtteilsberechtigten für den auf ihr Vermögen
    entfallenden Teil, außer der Verstorbene hat dem Zahlenden die Entrichtung auferlegt.
    @key art1p24/abs2/s1 -/
def ersatzforderung (gebuehr anteil gesamt : Nat) (demZahlendenAuferlegt : Bool) : Nat :=
  if demZahlendenAuferlegt then 0 else AustrianLawLean.GKTG.Amtshandlungen.ersatz gebuehr anteil gesamt

/-- **Befund (Weg):** Bewilligungsbeschluss oder Vorschreibungsbehörde; Vollstreckbarkeit und Rang nur beim Beschluss. -/
theorem weg_beispiele :
    weg true true false = .auftragImBewilligungsbeschluss ∧ weg true true true = .vorschreibungsbehoerde ∧
    weg false true false = .nichtGeregelt ∧ weg true false false = .nichtGeregelt ∧
    vollstreckung (weg true true false) = ⟨true, true⟩ ∧ vollstreckung (weg true true true) = ⟨false, false⟩ ∧
    nachholung true .ja = .ja ∧ nachholung true .nein = .offen ∧ nachholung true .offen = .offen ∧ nachholung false .ja = .offen ∧
    rueckzahlung true 5000 = 5000 ∧ rueckzahlung false 5000 = 0 := by
  decide

/-- **Befund (Erhöhungsbetrag):** Beide Grenztage jeder Änderung. -/
theorem erhoehung_beispiele :
    erhoehung ⟨2022, 4, 30⟩ = none ∧ erhoehung ⟨2022, 5, 1⟩ = some 940 ∧ erhoehung ⟨2025, 3, 31⟩ = some 940 ∧
    erhoehung ⟨2025, 4, 1⟩ = some 1160 ∧ erhoehung ⟨2026, 7, 31⟩ = some 1160 ∧ erhoehung ⟨2026, 8, 1⟩ = some 1230 := by
  decide

/-- **Befund (nicht abgezogen):** Vermächtnisse, Pflichtteile, Abhandlungskosten und Erbschaftssteuer ändern den reinen Wert nicht. -/
theorem nicht_abgezogen (n : Nachlass) (v p k e : Nat) :
    reinerWert { n with vermaechtnisse := v, pflichtteile := p, abhandlungskosten := k, erbschaftssteuer := e } = reinerWert n := rfl

/-- **Befund (Zahler und Ersatz):** Erben, Antragsteller und Bund zahlen; Ersatz im Verhältnis des Vermögens, nicht bei Auferlegung. -/
theorem zahler_und_ersatz :
    reinerWert ⟨10000, 3000, 500, 0, 0, 0⟩ = 7000 ∧ reinerWert ⟨100, 300, 0, 0, 0, 0⟩ = 0 ∧
    zahlungspflichtig .erbe = .ja ∧ zahlungspflichtig .antragsteller = .ja ∧ zahlungspflichtig .bundBeiAneignung = .ja ∧
    zahlungspflichtig .sonstige = .offen ∧
    ersatzforderung 900 1 3 false = 300 ∧ ersatzforderung 900 1 3 true = 0 ∧ ersatzforderung 900 3 3 false = 900 := by
  decide

end AustrianLawLean.GGG.ExekutionVerlassenschaft

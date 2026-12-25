import AustrianLawLean.GKTG.Amtshandlungen
import AustrianLawLean.EO.Vollzugsgebuehr454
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

* **Die Zahlungspflicht endet nur aus den genannten Gründen (`zahlungspflicht_ausnahmen`).** Abweisung, Kostenlast des Gläubigers nach
  § 75 EO und die Einstellung nach § 39 Abs 1 Z 1 oder 9 EO.
* **Beim bloßen Pfandrecht kein Auftrag im Bewilligungsbeschluss (`weg21_beispiele`).** Dann schreibt die Vorschreibungsbehörde die
  Gebühren vor; über die Vollstreckbarkeit dieses Bescheids sagt Abs 2a nichts.
* **Die Erhöhung für das Verfahren der Einbringungsstelle ist seit 2022 zweimal gestiegen (`erhoehung21_beispiele`).** 9,40 Euro,
  ab 1. April 2025 11,60 Euro, ab 1. August 2026 12,30 Euro; maßgeblich gerechnet wird mit dem Tag, an dem die Gebühr entsteht.
  Welches Ereignis die Verordnungen als Anknüpfung nennen, ist nicht geprüft.

## Annahmen

* ‚Tarifpost 4 Z I lit. a‘ und der Antrag auf bloße Pfandrechtsbegründung oder Sicherstellung werden als Eingaben geführt.
* Den Ersatz teilt das Modul im Verhältnis der Werte und rundet auf ganze Cent ab, wie im Modul zum Gerichtskommissionstarif.

## Nicht modelliert

* Die Höhe der Pauschalgebühren selbst (Tarifposten 4 und 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 24 GGG, VwGH 2010/16/0012, 95/16/0078, OGH RS0135467 | `zahlungspflicht_ausnahmen`, `weg21_beispiele`, `erhoehung21_beispiele`, `zahler_und_ersatz`

namespace AustrianLawLean.GGG.ExekutionVerlassenschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.EO.Einstellung39 (Grund39)
open AustrianLawLean.EO.Vollzugsgebuehr454 (verpflichteter456)

/-! ## § 21 Abs 1 und 3 Satz 1 -/

/-- § 21 Abs 1 mit Abs 3 Satz 1: Muss der Verpflichtete die Gerichtsgebühren zahlen, die der befreite Gläubiger zu entrichten gehabt
    hätte? Die Ausnahmen (Abweisung des Antrags, Kostenlast des Gläubigers nach § 75 EO, Einstellung nach § 39 Abs 1 Z 1 oder 9 EO)
    sind dieselben wie bei der Vollzugsgebühr (§ 456 Abs 1 Z 3 EO), deshalb dieselbe Rechnung. Ist der Gläubiger nicht befreit, sagt
    § 21 nichts.
    @key art1p21/abs1, art1p21/abs3/satz1 -/
def gerichtsgebuehrenpflicht21 (glaeubigerBefreit : Wertung) (abgewiesen : Bool) (eingestellt : Option Grund39) (nach75 : Ausgang) :
    Ausgang :=
  verpflichteter456 glaeubigerBefreit abgewiesen eingestellt nach75

/-- **Befund (Zahlungspflicht):** Nur die genannten Gründe befreien; eine Einstellung nach Z 6 nicht (VwGH 2010/16/0012). -/
theorem zahlungspflicht_ausnahmen :
    gerichtsgebuehrenpflicht21 .ja false none .besteht = .besteht ∧
    gerichtsgebuehrenpflicht21 .ja true none .besteht = .ausgeschlossen ∧
    gerichtsgebuehrenpflicht21 .ja false (some .z1) .besteht = .ausgeschlossen ∧
    gerichtsgebuehrenpflicht21 .ja false (some .z9) .besteht = .ausgeschlossen ∧
    gerichtsgebuehrenpflicht21 .ja false (some .z6) .besteht = .besteht ∧
    gerichtsgebuehrenpflicht21 .ja false none .ausgeschlossen = .ausgeschlossen ∧
    gerichtsgebuehrenpflicht21 .nein false none .besteht = .nichtGeregelt := by
  decide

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
  sofortVollstreckbar : Ausgang
  /-- Die Gebührenforderung steht im Rang vor der betriebenen Forderung. -/
  rangVorBetriebenerForderung : Ausgang
  deriving DecidableEq, Repr

/-- § 21 Abs 2a Satz 1 und 2: gilt für den Beschluss nach Abs 2; über die Vorschreibung sagen die Sätze nichts.
    @key art1p21/abs2a/satz1, art1p21/abs2a/satz2 -/
def vollstreckung (w : Weg) : Vollstreckung2a :=
  match w with
  | .auftragImBewilligungsbeschluss => ⟨.besteht, .besteht⟩
  | .vorschreibungsbehoerde | .nichtGeregelt => ⟨.nichtGeregelt, .nichtGeregelt⟩

/-- § 21 Abs 2a Satz 3: Wurde der Beschluss irrtümlich nicht mit der Bewilligung gefasst, ist er auf Antrag des Revisors oder von
    Amts wegen innerhalb der Verjährungsfrist nachzuholen. Außerhalb der Frist sagt der Satz nichts.
    @key art1p21/abs2a/satz3 -/
def nachholung (irrtuemlichUnterblieben : Bool) (innerhalbVerjaehrung : Wertung) : Wertung :=
  if !irrtuemlichUnterblieben then .offen
  else match innerhalbVerjaehrung with
    | .ja => .ja
    | .nein => .offen
    | .offen => .offen

/-- § 21 Abs 3 Satz 2: Bereits entrichtete Gebühren werden zurückgezahlt, wenn die Einstellung nach § 39 Abs 1 Z 1 oder 9 EO den
    Verpflichteten befreit (Abs 3 Satz 1).
    @key art1p21/abs3/satz2 -/
def rueckzahlung21 (eingestellt : Option Grund39) (entrichtetCent : Nat) : Nat :=
  if eingestellt = some .z1 || eingestellt = some .z9 then entrichtetCent else 0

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

/-- § 24 Abs 2 lit a bis c mit Schlussteil: Wer nach lit a bis c zahlt, kann von Erben, Vermächtnisnehmern und
    Pflichtteilsberechtigten den auf ihr Vermögen entfallenden Teil verlangen, außer der Verstorbene hat ihm die Entrichtung
    auferlegt; `none` für andere Zahler, für die Abs 2 nichts sagt.
    @key art1p24/abs2/satz1, art1p24/abs2/lita, art1p24/abs2/litb, art1p24/abs2/litc, art1p24/abs2/s1 -/
def ersatzforderung (zahler : Zahler) (gebuehr anteil gesamt : Nat) (demZahlendenAuferlegt : Bool) : Option Nat :=
  match zahler with
  | .sonstige => none
  | .erbe | .antragsteller | .bundBeiAneignung =>
    some (if demZahlendenAuferlegt then 0 else AustrianLawLean.GKTG.Amtshandlungen.ersatz gebuehr anteil gesamt)

/-- **Befund (Weg):** Bewilligungsbeschluss oder Vorschreibungsbehörde; Vollstreckbarkeit und Rang nur beim Beschluss. -/
theorem weg21_beispiele :
    weg true true false = .auftragImBewilligungsbeschluss ∧ weg true true true = .vorschreibungsbehoerde ∧
    weg false true false = .nichtGeregelt ∧ weg true false false = .nichtGeregelt ∧
    vollstreckung (weg true true false) = ⟨.besteht, .besteht⟩ ∧
    vollstreckung (weg true true true) = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    vollstreckung (weg false true false) = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    nachholung true .ja = .ja ∧ nachholung true .nein = .offen ∧ nachholung true .offen = .offen ∧ nachholung false .ja = .offen ∧
    rueckzahlung21 (some .z1) 5000 = 5000 ∧ rueckzahlung21 (some .z9) 5000 = 5000 ∧ rueckzahlung21 (some .z6) 5000 = 0 ∧
    rueckzahlung21 none 5000 = 0 := by
  decide

/-- **Befund (Erhöhungsbetrag):** Beide Grenztage jeder Änderung. -/
theorem erhoehung21_beispiele :
    erhoehung ⟨2022, 4, 30⟩ = none ∧ erhoehung ⟨2022, 5, 1⟩ = some 940 ∧ erhoehung ⟨2025, 3, 31⟩ = some 940 ∧
    erhoehung ⟨2025, 4, 1⟩ = some 1160 ∧ erhoehung ⟨2026, 7, 31⟩ = some 1160 ∧ erhoehung ⟨2026, 8, 1⟩ = some 1230 := by
  decide

/-- Die abzugsfreien Posten ändern den reinen Wert nicht; der Satz entfaltet nur die Definition und hält fest, dass `reinerWert` sie
    nicht liest. -/
theorem nicht_abgezogen (n : Nachlass) (v p k e : Nat) :
    reinerWert { n with vermaechtnisse := v, pflichtteile := p, abhandlungskosten := k, erbschaftssteuer := e } = reinerWert n := rfl

/-- **Befund (Zahler und Ersatz):** Erben, Antragsteller und Bund können Ersatz im Verhältnis des Vermögens verlangen, nicht bei
    Auferlegung; für andere sagt Abs 2 nichts. -/
theorem zahler_und_ersatz :
    reinerWert ⟨10000, 3000, 500, 0, 0, 0⟩ = 7000 ∧ reinerWert ⟨100, 300, 0, 0, 0, 0⟩ = 0 ∧
    ersatzforderung .erbe 900 1 3 false = some 300 ∧ ersatzforderung .antragsteller 900 1 3 true = some 0 ∧
    ersatzforderung .bundBeiAneignung 900 3 3 false = some 900 ∧ ersatzforderung .sonstige 900 1 3 false = none := by
  decide

end AustrianLawLean.GGG.ExekutionVerlassenschaft

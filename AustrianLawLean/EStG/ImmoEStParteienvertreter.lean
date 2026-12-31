import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Immobilienertragsteuer: Selbstberechnung, besondere Vorauszahlung und Parteienvertreter (§§ 30b, 30c EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 30b (`NOR40279892`), § 30c (`NOR40254903`).

§ 30b regelt, wie die Immobilienertragsteuer (30 % der Bemessungsgrundlage) abgeführt wird: durch Selbstberechnung der Parteienvertreter (Abs 1 bis 3), ersatzweise durch eine besondere Vorauszahlung des Steuerpflichtigen (Abs 4); § 30c bestimmt Mitteilung, Selbstberechnung und Haftung der Parteienvertreter. Der besondere Steuersatz selbst und die Befreiungen stehen in `EStG.Immobilienertragsteuer` (§§ 30, 30a). Das Modul rechnet Sätze, Rundung, Fälligkeit, Abgeltungswirkung, Veranlagungsoption und die Fälle, in denen die Selbstberechnung unterbleiben kann, nach.

Zitate:
* **§ 30b EStG 1988:**
  * § 30b Satz 1: „§ 30b (1) Für Einkünfte aus Grundstücksveräußerungen ist im Falle der Selbstberechnung gemäß § 30c Abs. 2 eine auf volle Euro abzurundende Steuer in Höhe von 30% der Bemessungsgrundlage zu entrichten (Immobilienertragsteuer).“
  * § 30b Satz 2: „Die Immobilienertragsteuer ist spätestens am 15. Tag des auf den Kalendermonat des Zuflusses zweitfolgenden Kalendermonats zu leisten.“
  * § 30b Abs 1a: „Abweichend von Abs. 1 kann eine Steuer in Höhe von 24% für im Kalenderjahr 2023 zugeflossene Einkünfte und in Höhe von 23% für ab dem Kalenderjahr 2024 zugeflossene Einkünfte entrichtet werden, wenn der Steuerpflichtige eine Körperschaft im Sinne des § 1 Abs. 1 des Körperschaftsteuergesetzes 1988 ist.“
  * § 30b Abs 2 Satz 1: „Mit der Entrichtung der selbstberechneten Immobilienertragsteuer durch Parteienvertreter gilt die Einkommensteuer für Einkünfte aus privaten Grundstücksveräußerungen gemäß § 30 als abgegolten.“
  * § 30b Abs 2 Satz 2: „Dies gilt jedoch nicht, wenn die der Selbstberechnung zugrunde liegenden Angaben des Steuerpflichtigen nicht den tatsächlichen Gegebenheiten entsprechen.“
  * § 30b Abs 2 Satz 3: „Die Abgeltungswirkung der Immobilienertragsteuer entfällt im Falle einer späteren Umwidmung gemäß § 30 Abs. 4 Z 1 letzter Satz.“
  * § 30b Abs 3 Satz 1: „Auf Antrag sind die Einkünfte aus privaten Grundstücksveräußerungen gemäß § 30, für die eine selbstberechnete Immobilienertragsteuer entrichtet wurde, mit dem besonderen Steuersatz gemäß § 30a zu veranlagen (Veranlagungsoption).“
  * § 30b Abs 3 Satz 2: „Dabei ist die Immobilienertragsteuer auf die zu erhebende Einkommensteuer anzurechnen und mit dem übersteigenden Betrag zu erstatten.“
  * § 30b Abs 4 Satz 1: „Wird außer in den Fällen des § 30c Abs. 4 erster, dritter und vierter Teilstrich keine Immobilienertragsteuer entrichtet, ist vom Steuerpflichtigen eine besondere Vorauszahlung in Höhe von 30% der Bemessungsgrundlage zu entrichten, wobei Beträge unter 0,50 Euro abzurunden und Beträge ab 0,50 Euro aufzurunden sind.“
  * § 30b Abs 4 Satz 2: „Abweichend vom ersten Satz ist für im Kalenderjahr 2023 zugeflossene Einkünfte eine besondere Vorauszahlung in Höhe von 24% und für ab dem Kalenderjahr 2024 zugeflossene Einkünfte eine besondere Vorauszahlung in Höhe von 23% zu entrichten, wenn der Steuerpflichtige eine Körperschaft im Sinne des § 1 Abs. 1 des Körperschaftsteuergesetzes 1988 ist. Abs. 1 letzter Satz gilt entsprechend.“
  * § 30b Abs 5: „Abs. 1, 1a und 4 gelten auch für betriebliche Einkünfte aus der Veräußerung von Grundstücken, es sei denn, der besondere Steuersatz ist aufgrund des § 30a Abs. 3 Z 1 und 2 zumindest teilweise nicht anwendbar.“
  * § 30b Abs 6 Satz 1: „Werden Anteile an Grundstücken durch sämtliche Wohnungseigentümer zum Zweck der Begründung von Wohnungseigentum an bisher allgemeinen Teilen der Liegenschaft gemäß § 2 Abs. 4 des Wohnungseigentumsgesetzes 2002, BGBl. I Nr. 70, veräußert, kann für die Berechnung der Immobilienertragsteuer sämtlicher Wohnungseigentümer der Unterschiedsbetrag zwischen dem Veräußerungserlös und den mit 30% des Veräußerungserlöses anzusetzenden Anschaffungskosten als Bemessungsgrundlage gemäß Abs. 1 angesetzt werden.“
  * § 30b Abs 6 Satz 2: „Dies gilt nur, wenn die Veräußerung durch mehr als fünf Wohnungseigentümer erfolgt und der Veräußerungserlös insgesamt den Betrag von 150 000 Euro nicht übersteigt.“
* **§ 30c EStG 1988:**
  * § 30c Abs 1 Satz 1: „Im Rahmen einer Abgabenerklärung gemäß § 10 Abs. 1 des Grunderwerbsteuergesetzes 1987 ist mitzuteilen, wenn aus dem zugrundeliegenden Erwerbsvorgang Einkünfte gemäß § 2 Abs. 3 Z 1 bis 3 oder 7 erzielt werden.“
  * § 30c Abs 1 Satz 2: „Die Mitteilung hat die am Veräußerungsgeschäft beteiligten Parteien unter Angabe ihrer Steuernummer und die Höhe der nach den Angaben des Steuerpflichtigen zu entrichtenden besonderen Vorauszahlung gemäß § 30b Abs. 4 zu enthalten.“
  * § 30c Abs 2 Satz 1: „Parteienvertreter, die eine Selbstberechnung gemäß § 11 des Grunderwerbsteuergesetzes 1987 vornehmen, haben gleichzeitig“
  * § 30c Abs 2 Z 1: „dem für den Steuerpflichtigen zuständigen Finanzamt mitzuteilen, wenn aus dem zugrundeliegenden Erwerbsvorgang Einkünfte gemäß § 2 Abs. 3 Z 1 bis 3 oder 7 erzielt werden, und diesfalls“
  * § 30c Abs 2 Z 2 Satz 1: „die Immobilienertragsteuer gemäß § 30b Abs. 1 auf Grund der Angaben des Steuerpflichtigen selbst zu berechnen.“
  * § 30c Abs 2 Z 2 Satz 2: „Dabei hat der Steuerpflichtige dem Parteienvertreter die für die Ermittlung der Bemessungsgrundlage erforderlichen Unterlagen vorzulegen und deren Richtigkeit und Vollständigkeit schriftlich zu bestätigen.“
  * § 30c Abs 2 Schlussteil: „Die Mitteilung gemäß Z 1 hat die am Veräußerungsgeschäft beteiligten Parteien unter Angabe ihrer Steuernummer und die für die Selbstberechnung der Steuer notwendigen Daten zu enthalten.“
  * § 30c Abs 3 Satz 1: „Die Parteienvertreter haben die selbstberechnete Immobilienertragsteuer gemäß § 30b Abs. 1 auf das Abgabenkonto (§ 213 Abs. 1 BAO) des Veräußerers zu entrichten und haften für deren Entrichtung.“
  * § 30c Abs 3 Satz 2: „Ist die Fälligkeit noch nicht eingetreten, erlischt die Verpflichtung zur Entrichtung nach einem Jahr ab Vornahme der Mitteilung nach Abs. 2 Z 1.“
  * § 30c Abs 3 Satz 3: „Zusätzlich haften die Parteienvertreter für die Richtigkeit der Immobilienertragsteuer nur, wenn diese wider besseren Wissens auf Grundlage der Angaben des Steuerpflichtigen berechnet wird.“
  * § 30c Abs 4 Satz 1: „Die Selbstberechnung der Immobilienertragsteuer gemäß Abs. 2 Z 2 kann auch bei Vornahme einer Selbstberechnung gemäß § 11 des Grunderwerbsteuergesetzes 1987 unterbleiben, soweit“
  * § 30c Abs 4 Strich 1: „die Einkünfte aus dem Veräußerungsgeschäft nach § 30 Abs. 2 oder § 21 Abs. 3 Z 4 in Verbindung mit Abs. 2 KStG 1988 befreit sind oder“
  * § 30c Abs 4 Strich 2: „der Zufluss voraussichtlich später als ein Jahr nach dem Veräußerungsgeschäft erfolgt oder“
  * § 30c Abs 4 Strich 3: „bei der Veräußerung von Grundstücken des Betriebsvermögens, die stillen Reserven gemäß § 12 übertragen oder einer Übertragungsrücklage zugeführt werden oder“
  * § 30c Abs 4 Strich 4: „der Veräußerungserlös in Form einer Rente geleistet wird, oder“
  * § 30c Abs 4 Strich 5: „das Grundstück im Rahmen eines Verfahrens gemäß § 133 ff der Exekutionsordnung, RGBl. Nr. 79/1896 (Zwangsversteigerung) veräußert wird.“
  * § 30c Abs 4 Schlussteil: „In diesem Fall ist in der Mitteilung gemäß Abs. 2 Z 1 anzugeben, warum die Selbstberechnung unterbleibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 30b (0 Treffer), § 30c (0 Treffer). 0 Treffer heißt nur, dass das RIS unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung.

## Befunde

* Die Rundung unterscheidet sich je nach Weg: Die selbstberechnete Immobilienertragsteuer wird stets auf volle Euro **abgerundet** (Abs 1), die besondere Vorauszahlung dagegen kaufmännisch gerundet, ab 0,50 Euro **auf** (Abs 4) (`abrunden_auf_volle_euro`, `vorauszahlung_rundung`).
* Der Verweis des Abs 4 Satz 1 nimmt nur drei der fünf Fälle des § 30c Abs 4 von der besonderen Vorauszahlung aus: Bei spätem Zufluss (mehr als ein Jahr) und bei Zwangsversteigerung kann die Selbstberechnung unterbleiben, die besondere Vorauszahlung bleibt aber zu entrichten (`vorauszahlung_bei_spaetem_zufluss_und_versteigerung`).
* Die Fälligkeit (Abs 1 Satz 2) hängt nur vom Kalendermonat des Zuflusses ab; ein Zufluss im November oder Dezember fällt in das Folgejahr (`faelligkeit_beispiele`, `faelligkeit_unabhaengig_vom_tag`).

**Annahmen:** Beträge sind ganze Cent. Der Satz der Körperschaft nach Abs 1a ist ein Wahlrecht (`wendetAbs1aAn`); für Zuflussjahre vor 2023 nennt das Gesetz keinen abweichenden Satz (Modell: 30 %). Die Rundung auf volle Euro rechnet die Steuer in Cent und schneidet die Cent ab. „Nach einem Jahr ab Vornahme der Mitteilung“ (§ 30c Abs 3 Satz 2) ist als: der Stichtag liegt nach dem Tag, der ein Jahr nach der Mitteilung liegt, gelesen (mit der Klemmregel des 29. Februars aus `Grundlagen.Datum`). Die Bemessungsgrundlage (Veräußerungserlös abzüglich Anschaffungskosten und Werbungskosten, § 30a) ist Eingabe.

## Nicht modelliert

* @nicht-modelliert p30c/abs1: Mitteilungspflicht im Rahmen der Abgabenerklärung nach dem Grunderwerbsteuergesetz (Inhalt: Parteien mit Steuernummer, Höhe der besonderen Vorauszahlung): Melde- und Formvorschrift ohne Rechenregel.
* @nicht-modelliert p30c/abs2: Pflichten der Parteienvertreter bei der Selbstberechnung (Mitteilung an das Finanzamt, Selbstberechnung nach § 30b Abs 1, Vorlage und schriftliche Bestätigung der Unterlagen durch den Steuerpflichtigen, Inhalt der Mitteilung): organisatorische Mitwirkungspflichten; die Rechnung selbst steht in `immoEStCent`.
* @nicht-modelliert p30c/abs3/satz1: Pflicht der Parteienvertreter, die selbstberechnete Steuer auf das Abgabenkonto des Veräußerers zu entrichten, und Haftung für die Entrichtung: Organisations- und Haftungsvorschrift; Fälligkeit und Erlöschen stehen in `faelligkeit` und `entrichtungErloschen`.
* @nicht-modelliert p30c/abs4/s1: Die Mitteilung muss angeben, warum die Selbstberechnung unterbleibt: Formvorschrift der Mitteilung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30b, 30c EStG 1988 | `abrunden_auf_volle_euro`, `faelligkeit_beispiele`, `veranlagungsoption_hoechstens_eines`, `erloeschen_grenzfall`

namespace AustrianLawLean.EStG.ImmoEStParteienvertreter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 30b: Immobilienertragsteuer und besondere Vorauszahlung -/

/-- Der Steuersatz in Prozent. Abs 1: 30 % der Bemessungsgrundlage. Abs 1a: Eine Körperschaft im
    Sinn des § 1 Abs 1 KStG 1988 kann 24 % für 2023 und 23 % für ab 2024 zugeflossene Einkünfte
    entrichten; das ist eine Wahl (`wendetAbs1aAn`). Für frühere Zuflussjahre nennt das Gesetz keinen
    abweichenden Satz, daher bleibt es bei 30 %.
    @key p30b/abs1a -/
def satzProzent (koerperschaft wendetAbs1aAn : Bool) (zuflussjahr : Nat) : Nat :=
  if koerperschaft && wendetAbs1aAn then
    (if zuflussjahr = 2023 then 24 else if 2024 ≤ zuflussjahr then 23 else 30)
  else 30

/-- Abs 1 Satz 1: die selbstberechnete Steuer: „eine auf volle Euro abzurundende Steuer in Höhe von
    30% der Bemessungsgrundlage“ (Cent; `satz` ist 30 oder der Satz des Abs 1a).
    @key p30b/t1/satz1 -/
def immoEStCent (bemessungsgrundlageCent satzProzent : Nat) : Nat :=
  (bemessungsgrundlageCent * satzProzent / 100) / 100 * 100

/-- Abs 4 Satz 1: besondere Vorauszahlung in Höhe von 30 % der Bemessungsgrundlage, „wobei Beträge
    unter 0,50 Euro abzurunden und Beträge ab 0,50 Euro aufzurunden sind“ (Cent). Satz 2: Für
    Körperschaften 24 % (Zuflussjahr 2023) bzw. 23 % (ab 2024) zwingend (`vorauszahlungSatz`).
    @key p30b/abs4/satz1 -/
def besondereVorauszahlungCent (bemessungsgrundlageCent satzProzent : Nat) : Nat :=
  (bemessungsgrundlageCent * satzProzent + 5000) / 10000 * 100

/-- Abs 4 Satz 2: Für Körperschaften ist die besondere Vorauszahlung mit 24 % (Zuflussjahr 2023)
    bzw. 23 % (ab 2024) zu entrichten, nicht nur wahlweise; sonst 30 %.
    @key p30b/abs4/satz2 -/
def vorauszahlungSatz (koerperschaft : Bool) (zuflussjahr : Nat) : Nat :=
  satzProzent koerperschaft true zuflussjahr

/-- Abrunden auf volle Euro beidseitig: 30 % von 1 003,33 Euro sind 300,999 Euro, also 300 Euro;
    30 % von 1 003,34 Euro sind 301,002 Euro, also 301 Euro. -/
theorem abrunden_auf_volle_euro :
    immoEStCent 100000 30 = 30000 ∧ immoEStCent 100050 30 = 30000 ∧
    immoEStCent 100333 30 = 30000 ∧ immoEStCent 100334 30 = 30100 := by
  decide

/-- Rundung der Vorauszahlung beidseitig, hier mit dem Satz 100 gerechnet, damit die Bemessung selbst die
    Rundungsstelle trägt: 12 345,49 Euro werden ab-, 12 345,50 Euro aufgerundet. -/
theorem vorauszahlung_rundung :
    besondereVorauszahlungCent 1234549 100 = 1234500 ∧
    besondereVorauszahlungCent 1234550 100 = 1234600 := by
  decide

theorem saetze_koerperschaft :
    satzProzent true true 2023 = 24 ∧ satzProzent true true 2024 = 23 ∧ satzProzent true true 2022 = 30 ∧
    satzProzent true false 2024 = 30 ∧ satzProzent false true 2024 = 30 ∧
    vorauszahlungSatz true 2023 = 24 ∧ vorauszahlungSatz true 2024 = 23 ∧ vorauszahlungSatz false 2024 = 30 := by
  decide

/-- Abs 1 Satz 2: Die Immobilienertragsteuer ist „spätestens am 15. Tag des auf den Kalendermonat des
    Zuflusses zweitfolgenden Kalendermonats“ zu leisten.
    @key p30b/t1/satz2 -/
def faelligkeit (zufluss : Datum) : Datum :=
  if zufluss.monat + 2 > 12 then ⟨zufluss.jahr + 1, zufluss.monat + 2 - 12, 15⟩
  else ⟨zufluss.jahr, zufluss.monat + 2, 15⟩

theorem faelligkeit_beispiele :
    faelligkeit ⟨2026, 10, 31⟩ = ⟨2026, 12, 15⟩ ∧ faelligkeit ⟨2026, 11, 1⟩ = ⟨2027, 1, 15⟩ ∧
    faelligkeit ⟨2026, 12, 31⟩ = ⟨2027, 2, 15⟩ ∧ faelligkeit ⟨2026, 1, 1⟩ = ⟨2026, 3, 15⟩ := by
  decide

/-- Die Fälligkeit hängt nur vom Monat des Zuflusses ab, nie vom Tag. -/
theorem faelligkeit_unabhaengig_vom_tag (j m t1 t2 : Nat) : faelligkeit ⟨j, m, t1⟩ = faelligkeit ⟨j, m, t2⟩ := by
  unfold faelligkeit
  split <;> rfl

/-- Abs 2: Mit der Entrichtung der selbstberechneten Immobilienertragsteuer durch Parteienvertreter gilt
    die Einkommensteuer für Einkünfte aus privaten Grundstücksveräußerungen als abgegolten (Satz 1),
    nicht aber, wenn die Angaben des Steuerpflichtigen nicht den tatsächlichen Gegebenheiten
    entsprechen (Satz 2), und nicht mehr nach einer späteren Umwidmung gemäß § 30 Abs 4 Z 1 letzter
    Satz (Satz 3). Ergebnis `false` heißt: keine Abgeltung, die Einkommensteuer ist festzusetzen.
    @key p30b/abs2 -/
def abgegolten (entrichtetDurchParteienvertreter angabenRichtig spaetereUmwidmung : Bool) : Bool :=
  entrichtetDurchParteienvertreter && angabenRichtig && !spaetereUmwidmung

/-- Abs 3: Veranlagungsoption auf Antrag: Die Immobilienertragsteuer wird auf die Einkommensteuer
    angerechnet und der übersteigende Betrag erstattet. Ergebnis: (Erstattung, Nachzahlung) in Cent.
    @key p30b/abs3 -/
def veranlagungsOption (einkommensteuerCent immoEStEntrichtetCent : Nat) : Nat × Nat :=
  (immoEStEntrichtetCent - einkommensteuerCent, einkommensteuerCent - immoEStEntrichtetCent)

theorem veranlagungsoption_hoechstens_eines (e i : Nat) :
    (veranlagungsOption e i).1 = 0 ∨ (veranlagungsOption e i).2 = 0 := by
  unfold veranlagungsOption; dsimp only; omega

theorem veranlagungsoption_grenzfall :
    veranlagungsOption 5000 5000 = (0, 0) ∧ veranlagungsOption 5000 5100 = (100, 0) ∧
    veranlagungsOption 5100 5000 = (0, 100) := by
  decide

/-- Abs 5: Abs 1, 1a und 4 gelten auch für betriebliche Einkünfte aus der Veräußerung von
    Grundstücken, es sei denn, der besondere Steuersatz ist aufgrund des § 30a Abs 3 Z 1 und 2
    zumindest teilweise nicht anwendbar.
    @key p30b/abs5 -/
def gilltAuchBetrieblich (besondererSteuersatzNichtAnwendbar : Bool) : Bool :=
  !besondererSteuersatzNichtAnwendbar

/-- Abs 6: Veräußern sämtliche Wohnungseigentümer Anteile an bisher allgemeinen Teilen der Liegenschaft
    zur Begründung von Wohnungseigentum, kann die Bemessungsgrundlage der Unterschiedsbetrag zwischen
    dem Veräußerungserlös und den mit 30 % des Erlöses anzusetzenden Anschaffungskosten sein (Satz 1),
    aber nur bei mehr als fünf Wohnungseigentümern und einem Gesamterlös von höchstens
    150 000 Euro (Satz 2). `none`: die Voraussetzungen fehlen. Die 30 % gelten erst für Verkäufe nach dem
    31. Dezember 2026 (§ 124b Z 498), davor die früheren 40 %.
    @key p30b/abs6 -/
def wohnungseigentumBemessungCent (verkaufNach2026 : Bool) (erloesCent anzahlEigentuemer : Nat) : Option Nat :=
  if 5 < anzahlEigentuemer ∧ erloesCent ≤ 15000000 then some (erloesCent - erloesCent * (if verkaufNach2026 then 30 else 40) / 100)
  else none

theorem wohnungseigentum_grenzfaelle :
    wohnungseigentumBemessungCent true 10000000 5 = none ∧
    wohnungseigentumBemessungCent true 10000000 6 = some 7000000 ∧
    wohnungseigentumBemessungCent true 15000000 6 = some 10500000 ∧
    wohnungseigentumBemessungCent true 15000001 6 = none ∧
    wohnungseigentumBemessungCent false 10000000 6 = some 6000000 ∧
    wohnungseigentumBemessungCent false 10000000 5 = none := by
  decide

/-! ## § 30c: Mitteilung und Selbstberechnung durch Parteienvertreter -/

/-- Die fünf Fälle des Abs 4, in denen die Selbstberechnung unterbleiben kann. -/
inductive Unterbleiben where
  /-- Strich 1: Die Einkünfte sind nach § 30 Abs 2 (oder § 21 Abs 3 Z 4 KStG) befreit. -/
  | befreit
  /-- Strich 2: Der Zufluss erfolgt voraussichtlich später als ein Jahr nach dem Geschäft. -/
  | zuflussSpaeter
  /-- Strich 3: Stille Reserven werden nach § 12 übertragen oder einer Übertragungsrücklage zugeführt. -/
  | reserveUebertragen
  /-- Strich 4: Der Erlös wird als Rente geleistet. -/
  | rente
  /-- Strich 5: Veräußerung im Rahmen einer Zwangsversteigerung. -/
  | zwangsversteigerung
  deriving DecidableEq, Repr

/-- § 30b Abs 4 Satz 1 verweist auf „§ 30c Abs. 4 erster, dritter und vierter Teilstrich“: Nur in
    diesen Fällen entfällt auch die besondere Vorauszahlung; im zweiten und fünften Fall ist sie
    zu entrichten, obwohl die Selbstberechnung unterbleiben kann.
    @key p30b/abs4/satz1, p30c/abs4/satz1, p30c/abs4/strich1, p30c/abs4/strich2, p30c/abs4/strich3, p30c/abs4/strich4, p30c/abs4/strich5 -/
def vorauszahlungEntfaellt : Unterbleiben → Bool
  | .befreit => true
  | .reserveUebertragen => true
  | .rente => true
  | .zuflussSpaeter => false
  | .zwangsversteigerung => false

theorem vorauszahlung_bei_spaetem_zufluss_und_versteigerung :
    vorauszahlungEntfaellt .zuflussSpaeter = false ∧ vorauszahlungEntfaellt .zwangsversteigerung = false ∧
    vorauszahlungEntfaellt .befreit = true ∧ vorauszahlungEntfaellt .reserveUebertragen = true ∧
    vorauszahlungEntfaellt .rente = true := by
  decide

/-- Abs 3 Satz 2: Ist die Fälligkeit noch nicht eingetreten, erlischt die Verpflichtung zur
    Entrichtung „nach einem Jahr ab Vornahme der Mitteilung“. Das Modell lässt sie erlöschen, wenn
    der Stichtag nach dem Tag liegt, der ein Jahr nach der Mitteilung liegt.
    @key p30c/abs3/satz2 -/
def entrichtungErloschen (mitteilung stichtag : Datum) (faelligkeitEingetreten : Bool) : Bool :=
  !faelligkeitEingetreten && Datum.lt (Datum.plusJahre mitteilung 1) stichtag

theorem erloeschen_grenzfall :
    entrichtungErloschen ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ false = false ∧
    entrichtungErloschen ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ false = true ∧
    entrichtungErloschen ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ true = false := by
  decide

/-- Abs 3 Satz 3: Zusätzlich haften die Parteienvertreter für die Richtigkeit der Steuer „nur“, wenn
    sie wider besseres Wissen auf Grundlage der Angaben des Steuerpflichtigen berechnet wird. Das
    ist subjektiv und daher `Wertung`; ohne gesicherten Befund ist das Ergebnis `offen`.
    @key p30c/abs3/satz3 -/
def haftetFuerRichtigkeit (widerBesseresWissen : Wertung) : Wertung := widerBesseresWissen

/-! ## Weitere Grenzfälle -/

/-- Abs 4 Satz 1: Gerundet wird kaufmännisch auf volle Euro: 49,99 Euro bei 1 % werden 0, 50 Euro werden 1 Euro. -/
theorem vorauszahlung_rundung_untergrenze :
    besondereVorauszahlungCent 4999 1 = 0 ∧ besondereVorauszahlungCent 5000 1 = 100 := by
  decide

/-- Abs 2: Die Abgeltung gilt nur, wenn die Parteienvertreter entrichtet haben, die Angaben stimmen und
    keine spätere Umwidmung erfolgte; jede Bedingung ist nötig. -/
theorem abgeltung_alle_bedingungen :
    abgegolten true true false = true ∧ abgegolten false true false = false ∧
    abgegolten true false false = false ∧ abgegolten true true true = false ∧
    abgegolten false false true = false ∧ abgegolten false true true = false ∧
    abgegolten true false true = false ∧ abgegolten false false false = false := by
  decide

/-- Abs 5: Die Vorschriften gelten für betriebliche Einkünfte nur, wenn der besondere Steuersatz anwendbar ist. -/
theorem betrieblich_beispiele :
    gilltAuchBetrieblich false = true ∧ gilltAuchBetrieblich true = false := by
  decide

end AustrianLawLean.EStG.ImmoEStParteienvertreter

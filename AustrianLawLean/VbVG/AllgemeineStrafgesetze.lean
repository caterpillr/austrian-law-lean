import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Verjaehrungsablauf

/-!
# Allgemeine Strafgesetze, Auslandsbezug, Verjährung der Vollstreckbarkeit (§ 12 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 12
(`NOR40071343`).

Materialien: RV 994 BlgNR 22. GP, S 30 (gelesen am 24. Dezember 2026): §§ 3 bis 9 VbVG verdrängen die entsprechenden Bestimmungen des
Allgemeinen Teils, ‚namentlich die §§ 4, 12 bis 16, 19, 43, 43a, 50, 51, 53 und 55 StGB‘.

Zitate:
* **§ 12 Abs 1 VbVG:** „Im Übrigen gelten die allgemeinen Strafgesetze auch für Verbände, soweit sie nicht ausschließlich auf natürliche Personen anwendbar sind.“
* **§ 12 Abs 2 VbVG:** „Macht das Gesetz die Geltung österreichischer Strafgesetze für im Ausland begangene Taten vom Wohnsitz oder Aufenthalt des Täters im Inland oder von dessen österreichischer Staatsbürgerschaft abhängig, so ist für Verbände der Sitz des Verbandes oder der Ort des Betriebes oder der Niederlassung maßgebend.“
* **§ 12 Abs 3 VbVG:** „Die Frist für die Verjährung der Vollstreckbarkeit beträgt fünfzehn Jahre, – wenn auf Geldbuße von mehr als 100 Tagessätzen erkannt worden ist, zehn Jahre, – wenn auf Geldbuße von mehr als 50, aber nicht mehr als 100 Tagessätzen erkannt worden ist, fünf Jahre – in allen übrigen Fällen.“ (Die Bedingung steht jeweils nach der Zahl, die sie betrifft.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Rechtssätze zu § 12 VbVG:
* OGH **RS0132555** (`ECLI:AT:OGH0002:2019:RS0132555`, 13Os119/18a; 2019-03-13): »Die Fristen für die Verjährung der strafrechtlichen Verbandsverantwortlichkeit und für die Verjährung der Strafbarkeit der Tat des Entscheidungsträgers laufen gesondert (ab oder fort), wenn ein die Verjährung hemmender Umstand nur aufseiten des belangten Verbandes, nicht aber aufseiten der natürlichen Person besteht oder umgekehrt.«
  Die Verjährung des Verbandes und der natürlichen Person läuft also getrennt; die Fristberechnung hier betrifft die
  Vollstreckbarkeit der Geldbuße.

## Befunde

* **Befund:** Eine Geldbuße bis 50 Tagessätze verjährt nach fünf, ab 51 nach zehn und ab 101 nach fünfzehn Jahren
  (`vbvgVollstreckungsfrist_grenzen`).
* **Befund:** Stellt ein Gesetz bei Taten im Ausland auf den Wohnsitz ab, genügt beim Verband Sitz, Betrieb oder Niederlassung im
  Inland (`vbvgGeltung_faelle`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Sitz, Betrieb oder Niederlassung (Abs 2).** Das Gesetz nennt sie mit „oder“, ohne Rangfolge; § 15 Abs 2 stellt dagegen auf den Sitz
  ab und nur ohne inländischen Sitz auf Betrieb oder Niederlassung. `vbvgInlandsbezug` lässt jeden der drei Orte im Inland genügen.

**Annahmen:** Die Frist der Vollstreckbarkeit beginnt nach § 59 Abs 2 StGB mit der Rechtskraft, Hemmung und Unterbrechung nach § 60 StGB
(über § 12 Abs 1; `StGB.Verjaehrungsablauf.vollstreckbarBis`).

## Nicht modelliert

Welche einzelnen Vorschriften des StGB ausschließlich auf natürliche Personen anwendbar sind; die nach den Erläuterungen durch §§ 3
bis 9 VbVG verdrängten Bestimmungen (§§ 4, 12 bis 16, 19, 43, 43a, 50, 51, 53, 55 StGB) entscheidet das Modell nicht im Einzelnen
(`imVbVGGeregelt` ist Eingabe). Die Verjährung der Strafbarkeit (§ 57 StGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 VbVG (Allgemeine Strafgesetze, Vollstreckungsverjährung) | `vbvgVollstreckungsfrist_grenzen`

namespace AustrianLawLean.VbVG.AllgemeineStrafgesetze

open Grundlagen Grundlagen.Wertung StGB.AllgemeinerTeil

/-- § 12 Abs 1: Gilt eine allgemeine Strafvorschrift auch für Verbände? `imVbVGGeregelt`: das VbVG regelt die Frage selbst („Im
    Übrigen“); `nurNatuerlich`: die Vorschrift ist ausschließlich auf natürliche Personen anwendbar (Wertung).
    @key 20004425/p12/abs1 -/
def vbvgStrafgesetzGilt (imVbVGGeregelt : Bool) (nurNatuerlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!imVbVGGeregelt)) (Wertung.nicht nurNatuerlich)

/-- § 12 Abs 2: Anknüpfung für im Ausland begangene Taten, wenn das Gesetz auf Wohnsitz, Aufenthalt oder Staatsbürgerschaft abstellt.
    `none`: das Gesetz knüpft nicht an die Person an, Abs 2 ist nicht berührt.
    @key 20004425/p12/abs2 -/
def vbvgInlandsbezug (gesetzKnuepftAnPerson : Bool) (sitzInland betriebInland niederlassungInland : Bool) : Option Bool :=
  if gesetzKnuepftAnPerson then some (sitzInland || betriebInland || niederlassungInland) else none

/-- § 12 Abs 3: Frist der Verjährung der Vollstreckbarkeit nach der Zahl der Tagessätze, auf die erkannt wurde.
    @key 20004425/p12/abs3/satz1, 20004425/p12/abs3/strich1 -/
def vbvgVollstreckungsfrist (tagessaetze : Nat) : Verjaehrung :=
  if 100 < tagessaetze then .jahre 15 else if 50 < tagessaetze then .jahre 10 else .jahre 5

/-- Der letzte Tag, bis zu dem die Geldbuße vollstreckt werden kann; `nichtEingerechnet`: nach § 60 StGB nicht eingerechnete Tage.
    @key 20004425/p12/abs3/satz1 -/
def vbvgVollstreckbarBis (tagessaetze : Nat) (rechtskraft : Datum) (unterbrechungEnde : Option Datum)
    (nichtEingerechnet : Nat) : Option Datum :=
  StGB.Verjaehrungsablauf.vollstreckbarBis (vbvgVollstreckungsfrist tagessaetze) rechtskraft unterbrechungEnde nichtEingerechnet

/-- **Satz (Abs 3):** Die Grenzen 50/51 und 100/101 an beiden Seiten. -/
theorem vbvgVollstreckungsfrist_grenzen :
    vbvgVollstreckungsfrist 50 = .jahre 5 ∧ vbvgVollstreckungsfrist 51 = .jahre 10 ∧
    vbvgVollstreckungsfrist 100 = .jahre 10 ∧ vbvgVollstreckungsfrist 101 = .jahre 15 := by
  decide

/-- **Satz (Abs 3, §§ 59, 60 StGB):** Bei 80 Tagessätzen ist es zehn Jahre ab der Rechtskraft (oder dem Ende der Unterbrechung), dazu
    die nicht eingerechneten Tage. Ausgewiesen: bloßes Ausrollen der Definition (`rfl`), kein Schlüsselsatz. -/
theorem vbvgVollstreckbarBis_80 (rechtskraft : Datum) (tage : Nat) :
    vbvgVollstreckbarBis 80 rechtskraft none tage = some (Datum.plusTage (Datum.plusJahre rechtskraft 10) tage) := rfl

/-- **Satz (Abs 1, 2):** Allgemeine Strafgesetze gelten, soweit nicht nur für Menschen; für die Anknüpfung genügt ein inländischer Ort. -/
theorem vbvgGeltung_faelle :
    vbvgStrafgesetzGilt false .nein = .ja ∧ vbvgStrafgesetzGilt false .ja = .nein ∧ vbvgStrafgesetzGilt false .offen = .offen ∧
    vbvgStrafgesetzGilt true .nein = .nein ∧ vbvgInlandsbezug true false false true = some true ∧
    vbvgInlandsbezug true true false false = some true ∧ vbvgInlandsbezug true false true false = some true ∧
    vbvgInlandsbezug true false false false = some false ∧ vbvgInlandsbezug false true true true = none := by
  decide

end AustrianLawLean.VbVG.AllgemeineStrafgesetze

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Kosten von Aufsicht und Disziplinargewalt, Kandidaten (§§ 184, 185 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 184 (`NOR40094871`),
§ 185 (`NOR40015864`). Frühere Fassungen des § 184: `NOR40021906` (2002 bis 2007, Höchstbetrag 1 090 Euro), `NOR40015863` (bis 2001, Schilling).
Die Funktion zum Höchstbetrag antwortet für Tage ab 1. Jänner 2008.

Zitate:
* **§ 184 NO:**
  * § 184 Abs 1: „Die Kosten der behufs der Ausübung der Aufsicht und Disciplinargewalt gepflogenen Amtshandlungen hat, soweit diese Amtshandlungen in den Wirkungskreis der Gerichte fallen, der Staat, und insoweit sie in den Wirkungskreis der Notariatskammer fallen, diese selbst vorzuschießen.“
  * § 184 Abs 2: „Insoferne diese Amtshandlungen zum Nachweise des Verschuldens eines Notars geführt haben, hat dieser die erwachsenen Kosten zu ersetzen. Für den Ersatz der Kosten sind die Vorschriften der Strafprozeßordnung mit der Maßgabe sinngemäß anzuwenden, daß der Pauschalkostenbeitrag einen Betrag von 2 500 Euro nicht übersteigen darf.“
  * § 184 Abs 3: „Wo die Geschäfte der Notariatskammer von dem Gerichtshofe besorgt werden (§. 132), hat der Staat auch die Kosten der von diesem Gerichtshofe in Ausübung des Wirkungskreises einer Notariatskammer gepflogenen Aufsichts- und disciplinären Amtshandlungen vorzuschießen.“
* **§ 185 NO:** „Die Vorschriften dieses Hauptstückes sind sinngemäß auch auf die in dem Verzeichnis der Notariatskandidaten eingetragenen Notariatskandidaten anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: `NO §184` 2 Treffer (RS0011532, RS0029450; beide zu Gebühren nach früherem Recht, nicht übernommen), `NO §185` 0 Treffer.
In Disziplinarerkenntnissen des OLG Graz ist der Pauschalkostenbeitrag nach § 184 Abs 2 bestimmt: 500 Euro in Ds18/13, 1 000 Euro in 122Ds2/17y
(31. August 2017).

## Spannungen

**Wortlautfragen:**
* § 184 Abs 3 verweist auf § 132 für den Fall, dass ein Gerichtshof die Geschäfte der Notariatskammer besorgt. Der geltende § 132 behandelt die Ablehnung der Wahl; eine solche Regel
  enthält er nicht (seit mindestens 1921). Die Funktion nimmt den Fall als Eingabe.
* § 184 Abs 2 sagt nicht, wer die Kosten trägt, wenn das Verschulden nicht nachgewiesen wird; die Funktion antwortet dann ‚nicht geregelt‘.

## Befunde

* Wer seine Schuld nachgewiesen bekommt, muss die Kosten ersetzen; sonst sagt § 184 Abs 2 nichts (`ersatz_ohne_nachweis_nicht_geregelt`).
* Der Höchstbetrag gilt für den Pauschalkostenbeitrag, nicht für die übrigen Kosten; diese richten sich sinngemäß nach der StPO (nicht modelliert).

**Annahmen:**
* Ein Betrag genau von 2 500 Euro ‚übersteigt‘ den Höchstbetrag nicht.

## Nicht modelliert

* Die Vorschriften der StPO über den Kostenersatz (§ 184 Abs 2 Satz 2 verweist darauf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 184, 185 NO (Vorschuss und Ersatz der Kosten, Höchstbetrag der Pauschale, Anwendung auf Kandidaten) | `vorschuss_nach_wirkungskreis`, `ersatz_ohne_nachweis_nicht_geregelt`

namespace AustrianLawLean.NO.DisziplinarKosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Wessen Wirkungskreis die Amtshandlung ist. -/
inductive Wirkungskreis184 where
  | gerichte
  | notariatskammer
  /-- Geschäfte der Kammer, die ein Gerichtshof besorgt (Abs 3). -/
  | gerichtshofAnStelleDerKammer
  deriving DecidableEq, Repr

/-- Wer die Kosten vorschießt. -/
inductive Vorschiessender184 where
  | staat
  | notariatskammer
  deriving DecidableEq, Repr

/-- § 184 Abs 1 und 3: Wer die Kosten der Amtshandlungen vorzuschießen hat.
    @key 10001677/p184/abs1
    @key 10001677/p184/abs3/satz1
    @key 10001677/p184/abs3/satz2 -/
def vorschuss184 : Wirkungskreis184 → Vorschiessender184
  | .gerichte => .staat
  | .notariatskammer => .notariatskammer
  | .gerichtshofAnStelleDerKammer => .staat

/-- § 184 Abs 2 Satz 1: Hat der Notar die erwachsenen Kosten zu ersetzen? Soweit die Amtshandlungen zum Nachweis seines Verschuldens geführt
    haben.
    @key 10001677/p184/abs2/satz1 -/
def ersatzpflicht184 (verschuldenNachgewiesen : Bool) : Ausgang := if verschuldenNachgewiesen then .besteht else .nichtGeregelt

/-- Höchstbetrag des Pauschalkostenbeitrags in Cent. -/
def hoechstbetragCent : Nat := 250000

/-- § 184 Abs 2 Satz 2: Übersteigt der Pauschalkostenbeitrag den Höchstbetrag nicht? `none` vor dem 1. Jänner 2008.
    @key 10001677/p184/abs2/satz2 -/
def pauschaleZulaessig184 (stichtag : Datum) (betragCent : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2008, 1, 1⟩ then none else some (decide (betragCent ≤ hoechstbetragCent))

/-- § 185: Gelten die Vorschriften dieses Hauptstückes sinngemäß? Für die im Verzeichnis eingetragenen Notariatskandidaten.
    @key 10001677/p185/t1 -/
def geltungKandidat185 (imVerzeichnisEingetragen : Bool) : Ausgang := if imVerzeichnisEingetragen then .besteht else .nichtGeregelt

/-- Bei Gerichten und an ihrer Stelle handelnden Gerichtshöfen schießt der Staat vor, sonst die Kammer. -/
theorem vorschuss_nach_wirkungskreis :
    vorschuss184 .gerichte = .staat ∧ vorschuss184 .gerichtshofAnStelleDerKammer = .staat ∧ vorschuss184 .notariatskammer = .notariatskammer := by
  decide

/-- Ohne Nachweis des Verschuldens ordnet § 184 Abs 2 keine Ersatzpflicht an und sagt auch sonst nichts. -/
theorem ersatz_ohne_nachweis_nicht_geregelt : ersatzpflicht184 false = .nichtGeregelt ∧ ersatzpflicht184 true = .besteht := by
  decide

example : pauschaleZulaessig184 ⟨2007, 12, 31⟩ 100 = none ∧ pauschaleZulaessig184 ⟨2008, 1, 1⟩ 250000 = some true ∧
    pauschaleZulaessig184 ⟨2026, 1, 1⟩ 250001 = some false := by
  decide

example : geltungKandidat185 true = .besteht ∧ geltungKandidat185 false = .nichtGeregelt := by decide

end AustrianLawLean.NO.DisziplinarKosten

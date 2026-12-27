import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Stadionverbot und Meldeauflage durch die Polizei (§§ 49a, 49b, 49c SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 49a (`NOR40185359`) in Kraft ab 1. August 2016, § 49b (`NOR40162535`) und § 49c (`NOR40162536`) in Kraft ab 1. Juli 2014.

* **Sicherheitsbereich:** Bei erwarteter Gewalt darf die Behörde das Stadion und höchstens 500 Meter rundherum zum Sicherheitsbereich erklären.
* **Betretungsverbot:** Die Polizei darf dann Menschen aussperren, von denen Gewalt oder Hetze zu erwarten ist. Es endet mit der Verordnung.
* **Meldeauflage:** Wer bei einem Spiel in den letzten zwei Jahren gewalttätig war, kann mit Bescheid verpflichtet werden, während eines bestimmten Spiels bei der Polizei zu erscheinen.
* **Kein Aufschub:** Eine Beschwerde gegen die Meldeauflage ändert daran vorerst nichts.

Das Stadionverbot eines Vereins ist etwas anderes: Es stützt sich auf das Hausrecht, nicht auf dieses Gesetz.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 49a, 49b und 49c SPG.

* **VwGH Ra 2017/01/0055** (`ECLI:AT:VWGH:2018:RA2017010055.L03`): Eine Sportgroßveranstaltung ist »im Regelfall bei einer erwarteten Zuseherzahl von wenigstens 3.000 Personen anzunehmen«.
* **VwGH Ra 2017/01/0055** (`ECLI:AT:VWGH:2018:RA2017010055.L05`): Darunter können »ausnahmsweise auch andere Faktoren« ausschlaggebend sein, etwa ein Derby.
* **VwGH Ra 2017/01/0055** (`ECLI:AT:VWGH:2018:RA2017010055.L06`): Die Meldeauflage verlangt ein Verhalten nach Z 1 oder 2 »im Zusammenhang mit einer nicht länger als zwei Jahre zurückliegenden Sportgroßveranstaltung« und eine Prognose.

## Befunde

* **Die Vergangenheit allein genügt nicht** (`spg_meldeauflage`): Ohne Prognose für das konkrete Spiel gibt es keine Meldeauflage.
* **Verwaltungsübertretung reicht nur für das Gespräch** (`spg_gefaehrderansprache`): Wer etwa Pyrotechnik gezündet hat, kann zur Belehrung geladen werden. Eine Meldeauflage braucht mehr.
* **Trotz Beschwerde hingehen** (`spg_meldeauflage_befolgen`): Wer nicht krank oder sonst begründet verhindert ist, muss erscheinen. Vorführen darf die Polizei nur, wenn der Bescheid es angedroht hat.
* **Wer der Meldeauflage nicht nachkommt, wird bestraft** (§ 84 Abs 1a, `NOR40236092`): Geldstrafe bis 1 000 Euro, im Wiederholungsfall bis 4 600 Euro, Ersatzfreiheitsstrafe bis zu vier Wochen. Auch wer die Belehrung stört, ist strafbar.
* **Wohnung oder Arbeit im Sicherheitsbereich** (`spg_sicherheitsbereich_verbot`): Berechtigte Interessen muss die Polizei berücksichtigen. Einen Anspruch auf Zutritt gibt das Gesetz nicht ausdrücklich, daher bleibt die Antwort offen.

## Auslegung

* **Zwei Jahre:** Das Modell rechnet von der Veranstaltung bis zum Tag des Bescheids und zählt den letzten Tag mit.
* **Mindestens 3 000 Zuseher:** Der VwGH spricht vom Regelfall. Das Modell sagt dann `ja`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 49a gilt so seit 1. August 2016, §§ 49b und 49c seit 1. Juli 2014.

## Nicht modelliert

* @nicht-modelliert p49a/abs1/satz3, p49a/abs1/satz5: Inhalt und Kundmachung der Verordnung.
* @nicht-modelliert p49c/abs1/s1/satz2: Inhalt der Belehrung.
* @nicht-modelliert p49b/t1/satz2: § 19 AVG gilt für die Ladung.
* Strafen (§ 84 SPG): nur im Text genannt, nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49a, 49b, 49c SPG, VwGH Ra 2017/01/0055 | `spg_sportgrossveranstaltung`, `spg_sicherheitsbereich`, `spg_sicherheitsbereich_verbot`, `spg_gefaehrderansprache`, `spg_meldeauflage`, `spg_meldeauflage_befolgen`

namespace AustrianLawLean.SPG.Sportveranstaltung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Ist es eine Sportgroßveranstaltung? `international`: im Rahmen von Olympischen Spielen, Welt- oder Europameisterschaften und Ähnlichem. `besondereUmstaende`: etwa ein Derby oder überregionale Bedeutung. -/
def sportgrossveranstaltung (international : Bool) (erwarteteZuseher : Nat) (besondereUmstaende : Wertung) : Wertung :=
  oder (ofBool (international || decide (3000 ≤ erwarteteZuseher))) besondereUmstaende

structure Sicherheitsbereich where
  sportgrossveranstaltung : Wertung
  /-- Bestimmte Tatsachen lassen Gefahr für die Gesundheit mehrerer, für Eigentum in großem Ausmaß oder Angriffe nach dem Verbotsgesetz oder § 283 StGB befürchten. -/
  gefahr : Wertung
  /-- Größte Entfernung vom Veranstaltungsort in Metern. -/
  umkreis : Nat
  /-- Der Bereich nimmt auf den Ort Rücksicht: wirksam und für Ausgesperrte nicht unverhältnismäßig, etwa bei öffentlichen Verkehrsmitteln. -/
  ausgewogen : Wertung
  /-- Die Verordnung gilt nur für einen bestimmten Zeitraum unmittelbar vor, während und nach der Veranstaltung. -/
  nurRundUmDieVeranstaltung : Wertung
  deriving DecidableEq, Repr

/-- § 49a Abs 1: Darf die Behörde den Sicherheitsbereich verordnen?
    * @key p49a/abs1/satz1
    * @key p49a/abs1/satz2
    * @key p49a/abs1/satz4 -/
def Sicherheitsbereich.erlaubt (s : Sicherheitsbereich) : Wertung :=
  und (ofBool (decide (s.umkreis ≤ 500))) (und s.sportgrossveranstaltung (und s.gefahr (und s.ausgewogen s.nurRundUmDieVeranstaltung)))

/-- § 49a Abs 2 Satz 1 und 3: Darf die Polizei jemandem den Zutritt verbieten? `prognose`: Bestimmte Tatsachen sprechen dafür, dass er dort einen gefährlichen Angriff dieser Art begeht. `berechtigtesInteresse`: Er hat glaubhaft gemacht, warum er hineinmuss; dann ist darauf Bedacht zu nehmen und das Ergebnis `offen`.
    * @key p49a/abs2/satz1
    * @key p49a/abs2/satz3 -/
def zutrittVerbieten (verordnungGilt : Bool) (prognose : Wertung) (berechtigtesInteresse : Bool) : Wertung :=
  und (ofBool verordnungGilt) (und prognose (if berechtigtesInteresse then offen else ja))

/-- § 49a Abs 2 Satz 2 und 4: Gilt das Verbot an diesem Tag? `ausgesprochen`: Tag, an dem die Polizei es ausgesprochen hat. `bekanntgegebenBis`: die Dauer, die die Polizei bekannt geben muss. Es endet spätestens mit der Verordnung.
    * @key p49a/abs2/satz2
    * @key p49a/abs2/satz4 -/
def verbotGilt (ausgesprochen bekanntgegebenBis verordnungBis tag : Datum) : Bool := le ausgesprochen tag && le tag bekanntgegebenBis && le tag verordnungBis

/-- Was jemand bei einer Sportgroßveranstaltung getan hat. -/
inductive Vorfall where
  /-- Gewaltsamer gefährlicher Angriff, Angriff nach dem Verbotsgesetz oder § 283 StGB, auch vergleichbar im Ausland. -/
  | angriff
  /-- Verstoß gegen das Betretungsverbot nach § 49a. -/
  | verbotMissachtet
  /-- Verwaltungsübertretung nach §§ 81 oder 82, dem Pyrotechnikgesetz, dem EGVG oder dem Abzeichengesetz. -/
  | verwaltungsuebertretung
  | nichts
  deriving DecidableEq, Repr

/-- § 49b: Darf die Behörde jemanden zur Belehrung vorladen? `wiederholungAnzunehmen`: Er wird bei künftigen Veranstaltungen wieder solche Übertretungen begehen.
    * @key p49b/t1/satz1 -/
def Vorfall.ansprache (v : Vorfall) (wiederholungAnzunehmen : Wertung) : Wertung := und (ofBool (v == .verwaltungsuebertretung)) wiederholungAnzunehmen

/-- § 49c Abs 1 und 2: Darf die Behörde eine Meldeauflage erteilen? `prognose`: Tatsachen rechtfertigen die Annahme, dass er bei dieser Veranstaltung einen Angriff begeht. `beruecksichtigt`: Ort, Dauer und Wohnsitz sind angemessen berücksichtigt.
    * @key p49c/abs1/satz1
    * @key p49c/abs1/z1
    * @key p49c/abs1/z2
    * @key p49c/abs1/s1/satz1
    * @key p49c/abs2 -/
def Vorfall.meldeauflage (v : Vorfall) (veranstaltung bescheid : Datum) (prognose beruecksichtigt : Wertung) : Wertung :=
  und (ofBool ((v == .angriff || v == .verbotMissachtet) && le bescheid (plusJahre veranstaltung 2))) (und prognose beruecksichtigt)

inductive Erscheinen where
  | keinePflicht
  | mussErscheinen
  /-- Er bleibt unentschuldigt weg und darf vorgeführt werden. -/
  | vorfuehrungMoeglich
  deriving DecidableEq, Repr

structure Meldelage where
  /-- Zu eigenen Handen zugestellt. -/
  richtigZugestellt : Bool
  /-- Krankheit oder ein anderes begründetes Hindernis. -/
  verhindert : Bool
  ferngeblieben : Bool
  vorfuehrungAngedroht : Bool
  /-- Er hat Beschwerde erhoben; sie hat keine aufschiebende Wirkung. -/
  beschwerde : Bool
  deriving DecidableEq, Repr

/-- § 49c Abs 3 und 4: Muss er erscheinen?
    * @key p49c/abs3/satz1
    * @key p49c/abs3/satz2
    * @key p49c/abs4 -/
def Meldelage.folge (m : Meldelage) : Erscheinen :=
  if !m.richtigZugestellt || m.verhindert then .keinePflicht else if m.ferngeblieben && m.vorfuehrungAngedroht then .vorfuehrungMoeglich else .mussErscheinen

/-- Bei 3 000 erwarteten Zusehern ist es in der Regel eine Sportgroßveranstaltung, darunter nur bei besonderen Umständen. -/
theorem spg_sportgrossveranstaltung :
    sportgrossveranstaltung false 3000 nein = ja ∧ sportgrossveranstaltung false 2999 nein = nein ∧ sportgrossveranstaltung false 2999 ja = ja ∧
    sportgrossveranstaltung true 100 nein = ja ∧ sportgrossveranstaltung false 500 offen = offen := by
  decide

/-- Der Sicherheitsbereich reicht höchstens 500 Meter um den Veranstaltungsort. -/
theorem spg_sicherheitsbereich :
    let s : Sicherheitsbereich := ⟨ja, ja, 500, ja, ja⟩
    s.erlaubt = ja ∧ { s with umkreis := 501 }.erlaubt = nein ∧ { s with gefahr := nein }.erlaubt = nein ∧ { s with sportgrossveranstaltung := nein }.erlaubt = nein ∧
    { s with ausgewogen := nein }.erlaubt = nein ∧ { s with nurRundUmDieVeranstaltung := nein }.erlaubt = nein ∧ { s with gefahr := offen }.erlaubt = offen := by
  decide

/-- Befund: Das Verbot braucht eine Verordnung und eine Prognose. Bei einem berechtigten Interesse bleibt es offen. Es endet spätestens mit der Verordnung. -/
theorem spg_sicherheitsbereich_verbot :
    zutrittVerbieten true ja false = ja ∧ zutrittVerbieten false ja false = nein ∧ zutrittVerbieten true nein false = nein ∧ zutrittVerbieten true ja true = offen ∧
    zutrittVerbieten true nein true = nein ∧ verbotGilt ⟨2026, 5, 2⟩ ⟨2026, 5, 3⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 2⟩ = true ∧ verbotGilt ⟨2026, 5, 2⟩ ⟨2026, 5, 3⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 3⟩ = false ∧
    verbotGilt ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 2⟩ = false ∧ verbotGilt ⟨2026, 5, 2⟩ ⟨2026, 5, 3⟩ ⟨2026, 5, 3⟩ ⟨2026, 5, 1⟩ = false := by
  decide

/-- Befund: Nach einer Verwaltungsübertretung bei einem Spiel darf die Behörde zur Belehrung laden, wenn eine Wiederholung zu erwarten ist. Eine Meldeauflage gibt es dafür nicht. -/
theorem spg_gefaehrderansprache :
    Vorfall.verwaltungsuebertretung.ansprache ja = ja ∧ Vorfall.verwaltungsuebertretung.ansprache nein = nein ∧ Vorfall.nichts.ansprache ja = nein ∧
    Vorfall.verwaltungsuebertretung.meldeauflage ⟨2025, 5, 3⟩ ⟨2026, 5, 2⟩ ja ja = nein := by
  decide

/-- Befund: Zwei Jahre nach dem Vorfall ist noch eine Meldeauflage möglich, einen Tag später nicht mehr. Immer braucht es eine Prognose. -/
theorem spg_meldeauflage :
    Vorfall.angriff.meldeauflage ⟨2024, 5, 3⟩ ⟨2026, 5, 3⟩ ja ja = ja ∧ Vorfall.angriff.meldeauflage ⟨2024, 5, 3⟩ ⟨2026, 5, 4⟩ ja ja = nein ∧
    Vorfall.verbotMissachtet.meldeauflage ⟨2025, 5, 3⟩ ⟨2026, 5, 3⟩ ja ja = ja ∧ Vorfall.nichts.meldeauflage ⟨2025, 5, 3⟩ ⟨2026, 5, 3⟩ ja ja = nein ∧
    Vorfall.angriff.meldeauflage ⟨2025, 5, 3⟩ ⟨2026, 5, 3⟩ nein ja = nein ∧ Vorfall.angriff.meldeauflage ⟨2025, 5, 3⟩ ⟨2026, 5, 3⟩ offen ja = offen ∧
    Vorfall.angriff.meldeauflage ⟨2025, 5, 3⟩ ⟨2026, 5, 3⟩ ja nein = nein := by
  decide

/-- Befund: Eine Beschwerde schiebt die Meldeauflage nicht auf: Mit und ohne sie ist die Folge in jeder Lage gleich. Vorgeführt wird nur, wem es angedroht wurde und wer unentschuldigt fehlt. -/
theorem spg_meldeauflage_befolgen :
    Meldelage.folge ⟨true, false, false, true, true⟩ = .mussErscheinen ∧ Meldelage.folge ⟨true, false, true, true, true⟩ = .vorfuehrungMoeglich ∧
    Meldelage.folge ⟨true, false, true, false, false⟩ = .mussErscheinen ∧ Meldelage.folge ⟨true, true, true, true, false⟩ = .keinePflicht ∧ Meldelage.folge ⟨false, false, true, true, false⟩ = .keinePflicht ∧
    (∀ (m : Meldelage) (b : Bool), { m with beschwerde := b }.folge = m.folge) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, fun _ _ => rfl⟩

end AustrianLawLean.SPG.Sportveranstaltung

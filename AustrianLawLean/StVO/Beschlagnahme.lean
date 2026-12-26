import AustrianLawLean.FSG.Vormerksystem
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StVO.Geschwindigkeit

/-!
# Raserautos: vorläufige Beschlagnahme, Beschlagnahme und Verfall (§§ 99a bis 99d StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 99a (`NOR40253987`), § 99b (`NOR40253988`), § 99c (`NOR40253989`) und § 99d (`NOR40253990`) in Kraft ab 1. März 2024. § 99b und § 99d gelten so nur bis 30. September 2027; danach gilt § 99b in der Fassung `NOR40277236`, § 99d entfällt.

* **Drei Stufen:** Die Polizei nimmt das Fahrzeug vor Ort weg (vorläufige Beschlagnahme). Die Behörde muss das binnen zwei Wochen mit Bescheid bestätigen (Beschlagnahme). Am Ende kann sie das Fahrzeug für verfallen erklären.
* **Vor Ort:** mehr als 60 km/h zu schnell im Ortsgebiet, mehr als 70 außerhalb, mit einem Messgerät festgestellt.
* **Beschlagnahme und Verfall:** mehr als 80 oder 90 km/h zu schnell. Wurde der Führerschein in den letzten vier Jahren wegen eines schweren Verkehrsdelikts entzogen, reichen mehr als 60 oder 70 km/h.
* **Fremdes Auto:** Die Polizei nimmt es trotzdem vorläufig weg. Bei Taten bis 30. September 2027 bekommen es Eigentümer, Miteigentümer oder Leasinggeber zurück, wenn sie ihr Recht nachweisen. Hat der Lenker die Grenzen für Beschlagnahme und Verfall überschritten, darf er dieses Auto nicht mehr lenken. Für spätere Taten entfällt diese Ausnahme; der VfGH hat sie aufgehoben.

## Rechtsprechung

Gesucht in der Judikatur des VfGH nach „StVO §99b“ (ein Treffer) und des OGH und des VwGH nach §§ 99a bis 99d (drei Rechtssätze), alle gelesen.

* **VfGH G30/2025 ua, 17. 3. 2026** (`ECLI:AT:VFGH:2026:G30.2025`):
  * Die drei Stufen sind verfassungskonform. Der Verfall ist Strafe und Sicherungsmaßnahme zugleich; auf den Wert des Fahrzeugs kommt es nicht an.
  * Die Ausnahme für fremde Fahrzeuge ist aufgehoben, mit Ablauf des 30. September 2027: »Bereits einfache zivilrechtliche Gestaltungen wie die Begründung von Miteigentum am Fahrzeug oder jedes Auseinanderfallen von Eigentum und Nutzungsmöglichkeit des Fahrzeuges bewirken, dass eine Beschlagnahme und der nachfolgende Verfall des Fahrzeuges ausscheiden.«
  * Ein gestohlenes Fahrzeug darf auch dann nicht verfallen: Die Bestimmung sei so zu verstehen, »dass ein Verfall eines gestohlenen Fahrzeuges nicht in Betracht kommt, weil dadurch weder der Sicherungszweck noch der spezial- und generalpräventive Zweck der Regelung erreicht wird«.
* **VwGH Ra 2025/02/0075** (`ECLI:AT:VWGH:2025:RA2025020075.L00`): Der Verfall verlangt »eine Prognose, wonach der Verfall geboten erscheint, um den Täter von weiteren gleichartigen Übertretungen abzuhalten«. Für ihn sprechen etwa wiederholte, hohe Überschreitungen und rücksichtsloses Verhalten.
* **VwGH Ra 2025/02/0060** (`ECLI:AT:VWGH:2025:RA2025020060.L01`): Mit dem rechtskräftigen Verfall verliert die Beschlagnahme ihre Wirkung. Dann hilft es dem Lenker nicht mehr, die Beschlagnahme zu bekämpfen.

## Befunde

* **Vor Ort weggenommen, aber nicht behalten** (`stvo_stufen`): Wer ohne früheren Entzug 61 bis 80 km/h zu schnell im Ortsgebiet fährt, verliert das Auto vorläufig. Bestätigen darf die Behörde das nicht. Die Polizei kann den früheren Entzug vor Ort nicht prüfen; so begründen es die Erläuterungen.
* **Leasingauto** (`stvo_fremdes_auto`): Auch ein fremdes Auto nimmt die Polizei vor Ort vorläufig weg; § 99a kennt keine Ausnahme. Mit Bescheid beschlagnahmen darf es die Behörde bei Taten bis 30. September 2027 nicht. Der Eigentümer bekommt es zurück, der Raser darf es nicht mehr lenken. Bei Taten ab 1. Oktober 2027 kann es auch die Behörde beschlagnahmen.
* **Section Control** (`stvo_stufen`): Ohne Anhaltung gibt es keine vorläufige Beschlagnahme. Die Behörde kann das Fahrzeug aber mit Bescheid beschlagnahmen.
* **Zwei Wochen ohne Bescheid** (`stvo_erloeschen`): Dann erlischt die vorläufige Beschlagnahme von selbst.

## Auslegung

* **Erste Stufe nur bei Anhaltung:** Der Wortlaut des § 99a Abs 1 sagt das nicht ausdrücklich; die Erläuterungen (2092 BlgNR 27. GP, zu § 99b) sagen, bei automatischer Überwachung finde keine vorläufige Beschlagnahme statt, weil der Kontakt zum Lenker fehlt.
* **Letzte vier Jahre:** Das Modell zählt vom Tag der früheren Entziehung bis zum Stichtag, den der Aufrufer wählt. Ob die neue Tat oder der Bescheid zählt, sagt das Gesetz nicht. Am vierten Jahrestag selbst ist das Ergebnis `offen`.
* **Fristende am freien Tag:** Ob die zwei Wochen dann bis zum nächsten Werktag laufen, ist `offen`.
* **Stichtag ist der Tag der Tat:** Auf Taten, die bis zum Ablauf der Frist begangen sind, ist das aufgehobene Gesetz weiter anzuwenden (Art 140 Abs 7 B-VG).
* **Taten ab 1. Oktober 2027:** Das Fahrzeug eines Dritten kann beschlagnahmt werden, wenn er die Verwendung ermöglicht hat. Beim gestohlenen Fahrzeug schließt der VfGH den Verfall aus. Damit fehlt auch der Zweck der Beschlagnahme, ihn zu sichern (Folgerung des Modells).

## Zeitlicher Bereich

* §§ 99a bis 99d gelten seit 1. März 2024. § 99d und § 99b Abs 2 Z 1 und 2 treten mit Ablauf des 30. September 2027 außer Kraft. Für Tage vor dem 1. März 2024 ist das Modell nicht gebaut.

## Nicht modelliert

* @nicht-modelliert p99a/abs2/satz1: Anzeige der Polizei an die Behörde; reine Verfahrenspflicht.
* @nicht-modelliert p99a/abs2/satz2: Suche nach dem Eigentümer; reine Verfahrenspflicht.
* @nicht-modelliert p99a/abs3: Inhalt der Bescheinigung für den Lenker.
* @nicht-modelliert p99a/abs4: Verfügungsrecht der Behörde; keine Bedingung zu rechnen.
* @nicht-modelliert p99b/abs2/satz1: Suche nach dem Eigentümer; reine Verfahrenspflicht.
* @nicht-modelliert p99b/abs3: Verfügungsrecht der Behörde; keine Bedingung zu rechnen.
* @nicht-modelliert p99b/abs4: Kosten nach § 64 VStG; keine Beträge.
* @nicht-modelliert p99c/abs2/satz1: Bestmögliche Verwertung; keine Bedingung zu rechnen.
* @nicht-modelliert p99d/abs2/satz2: Verständigung des Zulassungsbesitzers.
* Die Strafe für die Überschreitung selbst: siehe `StVO.Geschwindigkeit`. Was mit bestehenden Lenkverboten ab 1. Oktober 2027 geschieht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 99a bis 99d StVO, VfGH G30/2025, VwGH Ra 2025/02/0060, Ra 2025/02/0075 | `stvo_stufen`, `stvo_erloeschen`, `stvo_fremdes_auto`, `stvo_verfall`, `stvo_erloes`

namespace AustrianLawLean.StVO.Beschlagnahme

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Geschwindigkeit (Strassenart schwelle2f schwelleZ3)

/-- Wie die Überschreitung festgestellt wurde. -/
inductive Feststellung where
  /-- Mit einem Messgerät, und die Polizei hält den Lenker an. -/
  | gemessenMitAnhaltung
  /-- Automatisch, etwa mit Radar oder Section Control, ohne Anhaltung. -/
  | gemessenOhneAnhaltung
  /-- Nur geschätzt, ohne technisches Hilfsmittel. -/
  | geschaetzt
  deriving DecidableEq, Repr

/-- Mit technischen Hilfsmitteln festgestellt? -/
def Feststellung.technisch : Feststellung → Bool
  | .gemessenMitAnhaltung | .gemessenOhneAnhaltung => true
  | .geschaetzt => false

/-- § 99a Abs 1: Nimmt die Polizei das Fahrzeug vorläufig weg? Bei mehr als 60 km/h zu viel im Ortsgebiet, mehr als 70 außerhalb.
    * @key p99a/abs1 -/
def vorlaeufig (s : Strassenart) (zuSchnell : Nat) (f : Feststellung) : Bool := f == .gemessenMitAnhaltung && schwelle2f s < zuSchnell

/-- Liegt die frühere Entziehung wegen eines schweren Verkehrsdelikts (§ 7 Abs 3 Z 3 oder 4 FSG) in den letzten vier Jahren? `none`: keine solche Entziehung. -/
def frueherEntzogen (entzogenAm : Option Datum) (stichtag : Datum) : Wertung :=
  match entzogenAm with
  | some d => FSG.Vormerksystem.binnenW 4 d stichtag
  | none => nein

/-- § 99b Abs 1 Z 1 und 2, § 99c Abs 1 Z 1 und 2: Ist die Überschreitung schwer genug für Beschlagnahme und Verfall? Mehr als 80 oder 90 km/h; bei früherem Entzug mehr als 60 oder 70 km/h.
    * @key p99b/abs1/z1/satz1
    * @key p99b/abs1/z1/lita
    * @key p99b/abs1/z1/litb
    * @key p99b/abs1/z2 -/
def schwerGenug (s : Strassenart) (zuSchnell : Nat) (entzogenAm : Option Datum) (stichtag : Datum) : Wertung :=
  oder (ofBool (schwelleZ3 s < zuSchnell)) (und (ofBool (schwelle2f s < zuSchnell)) (frueherEntzogen entzogenAm stichtag))

/-- Befund: 61 km/h zu schnell im Ortsgebiet genügen vor Ort. Für die Beschlagnahme durch die Behörde braucht es dann einen Entzug in den letzten vier Jahren; ohne ihn mehr als 80 km/h. -/
theorem stvo_stufen :
    vorlaeufig .ortsgebiet 60 .gemessenMitAnhaltung = false ∧ vorlaeufig .ortsgebiet 61 .gemessenMitAnhaltung = true ∧ vorlaeufig .autobahn 70 .gemessenMitAnhaltung = false ∧ vorlaeufig .autobahn 71 .gemessenMitAnhaltung = true ∧
    vorlaeufig .ortsgebiet 100 .gemessenOhneAnhaltung = false ∧ vorlaeufig .ortsgebiet 100 .geschaetzt = false ∧
    schwerGenug .ortsgebiet 80 none ⟨2026, 12, 26⟩ = nein ∧ schwerGenug .ortsgebiet 81 none ⟨2026, 12, 26⟩ = ja ∧ schwerGenug .freilandstrasse 90 none ⟨2026, 12, 26⟩ = nein ∧ schwerGenug .freilandstrasse 91 none ⟨2026, 12, 26⟩ = ja ∧
    schwerGenug .ortsgebiet 61 (some ⟨2024, 5, 1⟩) ⟨2026, 12, 26⟩ = ja ∧ schwerGenug .ortsgebiet 60 (some ⟨2024, 5, 1⟩) ⟨2026, 12, 26⟩ = nein ∧
    schwerGenug .autobahn 71 (some ⟨2022, 12, 27⟩) ⟨2026, 12, 26⟩ = ja ∧ schwerGenug .autobahn 71 (some ⟨2022, 12, 26⟩) ⟨2026, 12, 26⟩ = offen ∧ schwerGenug .autobahn 71 (some ⟨2022, 12, 25⟩) ⟨2026, 12, 26⟩ = nein := by
  decide

/-- § 99a Abs 2 Satz 3: Gilt die vorläufige Beschlagnahme am Tag `heute` noch? Sie endet, sobald die Behörde den Bescheid erlässt, sonst zwei Wochen nach Einlangen der Anzeige.
    * @key p99a/abs2/satz3 -/
def vorlaeufigAufrecht (anzeigeEingelangt : Datum) (bescheidAm : Option Datum) (heute : Datum) : Wertung :=
  if bescheidAm.any (·.le heute) then nein else Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (anzeigeEingelangt.plusTage 14) heute

/-- Befund: Langt die Anzeige am Montag, 2. November 2026 ein, muss der Bescheid bis Montag, 16. November da sein. Fällt der letzte Tag auf einen Samstag, ist bis Montag offen, ob die Beschlagnahme noch gilt. -/
theorem stvo_erloeschen :
    vorlaeufigAufrecht ⟨2026, 11, 2⟩ none ⟨2026, 11, 16⟩ = ja ∧ vorlaeufigAufrecht ⟨2026, 11, 2⟩ none ⟨2026, 11, 17⟩ = nein ∧
    vorlaeufigAufrecht ⟨2026, 11, 7⟩ none ⟨2026, 11, 21⟩ = ja ∧ vorlaeufigAufrecht ⟨2026, 11, 7⟩ none ⟨2026, 11, 23⟩ = offen ∧ vorlaeufigAufrecht ⟨2026, 11, 7⟩ none ⟨2026, 11, 24⟩ = nein ∧
    vorlaeufigAufrecht ⟨2026, 11, 2⟩ (some ⟨2026, 11, 10⟩) ⟨2026, 11, 9⟩ = ja ∧ vorlaeufigAufrecht ⟨2026, 11, 2⟩ (some ⟨2026, 11, 10⟩) ⟨2026, 11, 10⟩ = nein ∧
    vorlaeufigAufrecht ⟨2026, 11, 2⟩ (some ⟨2026, 11, 20⟩) ⟨2026, 11, 18⟩ = nein := by
  decide

/-- Wem das Fahrzeug gehört. Ein anderer muss sein Recht nachweisen. -/
inductive Fahrzeug where
  /-- Allein dem Lenker, ohne Rechte anderer. -/
  | eigenes
  /-- Ein anderer hat nachgewiesen, dass es ihm gehört, auch zum Teil, oder dass er ein anderes dingliches Recht daran hat. Er hat dem Lenker das Fahren ermöglicht, etwa durch Leasing, Miete oder Leihe. -/
  | fremdesUeberlassen
  /-- Es ist gestohlen oder der Lenker verwendet es sonst ohne Zutun des Eigentümers; das ist nachgewiesen. -/
  | fremdesEntzogen
  deriving DecidableEq, Repr

/-- Gilt für eine Tat an diesem Tag noch die Ausnahme für fremde Fahrzeuge? Für Taten bis 30. September 2027 (VfGH G30/2025, Art 140 Abs 7 B-VG). -/
def ausnahmeGilt (tattag : Datum) : Bool := tattag.le ⟨2027, 9, 30⟩

/-- Können Beschlagnahme und Verfall dieses Fahrzeug nach einer Tat an diesem Tag überhaupt treffen? Fremde nur bei Taten ab 1. Oktober 2027, gestohlene nie. -/
def Fahrzeug.erfasst (fz : Fahrzeug) (tattag : Datum) : Bool :=
  match fz with
  | .eigenes => true
  | .fremdesUeberlassen => !ausnahmeGilt tattag
  | .fremdesEntzogen => false

/-- § 99b Abs 1 und 2 Satz 2: Muss die Behörde das Fahrzeug beschlagnahmen? Der Verfall muss zu sichern sein (`geboten`), und die Überschreitung muss gemessen und schwer genug sein. Fremde Fahrzeuge sind bei Taten bis 30. September 2027 ausgenommen, gestohlene auch danach. Die vorläufige Beschlagnahme durch die Polizei (`vorlaeufig`) trifft auch fremde Fahrzeuge.
    Eine Beschwerde schiebt die Beschlagnahme nicht auf.
    * @key p99b/abs1/satz1
    * @key p99b/abs1/s1
    * @key p99b/abs2/satz2
    * @key p99b/abs2/z1
    * @key p99b/abs2/z2
    * @key p99b/abs2/z3 -/
def beschlagnahme (f : Feststellung) (schwer geboten : Wertung) (fz : Fahrzeug) (tattag : Datum) : Wertung := und (ofBool (f.technisch && fz.erfasst tattag)) (und schwer geboten)

/-- § 99d: Was gilt für das fremde Fahrzeug bei Taten bis 30. September 2027? -/
inductive FolgeFremd where
  /-- Der Berechtigte bekommt es, nur er (Abs 1). Der Lenker darf dieses Fahrzeug nicht mehr lenken (Abs 2), nach den Erläuterungen lebenslang. -/
  | herausgabeUndLenkverbot
  /-- Der Berechtigte bekommt es; ein Lenkverbot gibt es nicht, weil die Überschreitung nicht schwer genug war. -/
  | nurHerausgabe
  /-- Kein Fall des § 99d. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 99d Abs 1 und 2 Satz 1: Folge für ein beschlagnahmtes oder vorläufig beschlagnahmtes Fahrzeug, an dem ein anderer sein Recht nachweist. Für Taten ab 1. Oktober 2027 gibt es § 99d nicht mehr.
    * @key p99d/abs1
    * @key p99d/abs2/satz1 -/
def folgeFremd (schwer : Wertung) (fz : Fahrzeug) (tattag : Datum) : FolgeFremd :=
  if fz == .eigenes || !ausnahmeGilt tattag then .keine else
    match schwer with
    | .ja => .herausgabeUndLenkverbot
    | .nein => .nurHerausgabe
    | .offen => .offen

/-- Befund: Das Leasingauto nimmt die Polizei vorläufig weg. Bei Taten bis 30. September 2027 darf die Behörde es nicht behalten; der Eigentümer bekommt es zurück, und der Lenker darf es nicht mehr lenken. Bei Taten ab 1. Oktober 2027 wird es behandelt wie ein eigenes. Ein gestohlenes bleibt verschont. -/
theorem stvo_fremdes_auto :
    beschlagnahme .gemessenMitAnhaltung ja ja .eigenes ⟨2026, 12, 26⟩ = ja ∧ beschlagnahme .gemessenOhneAnhaltung ja ja .eigenes ⟨2026, 12, 26⟩ = ja ∧ beschlagnahme .geschaetzt ja ja .eigenes ⟨2026, 12, 26⟩ = nein ∧
    beschlagnahme .gemessenMitAnhaltung nein ja .eigenes ⟨2026, 12, 26⟩ = nein ∧ beschlagnahme .gemessenMitAnhaltung ja nein .eigenes ⟨2026, 12, 26⟩ = nein ∧
    beschlagnahme .gemessenMitAnhaltung ja ja .fremdesUeberlassen ⟨2027, 9, 30⟩ = nein ∧ beschlagnahme .gemessenMitAnhaltung ja ja .fremdesUeberlassen ⟨2027, 10, 1⟩ = ja ∧ beschlagnahme .gemessenMitAnhaltung ja ja .fremdesEntzogen ⟨2027, 10, 1⟩ = nein ∧
    folgeFremd ja .fremdesUeberlassen ⟨2027, 9, 30⟩ = .herausgabeUndLenkverbot ∧ folgeFremd ja .fremdesUeberlassen ⟨2027, 10, 1⟩ = .keine ∧ folgeFremd nein .fremdesUeberlassen ⟨2026, 12, 26⟩ = .nurHerausgabe ∧
    folgeFremd offen .fremdesEntzogen ⟨2026, 12, 26⟩ = .offen ∧ folgeFremd ja .eigenes ⟨2026, 12, 26⟩ = .keine := by
  decide

/-- § 99c Abs 1: Erklärt die Behörde das Fahrzeug für verfallen? Nur ein von ihr beschlagnahmtes, zusätzlich zur Geldstrafe, bei schwerer Überschreitung, und nur wenn es nötig scheint, um den Täter von weiteren solchen Taten abzuhalten (`prognose`). Ein fremdes nur bei Taten ab 1. Oktober 2027, ein gestohlenes nie (VfGH G30/2025).
    * @key p99c/abs1 -/
def verfall (beschlagnahmt geldstrafeVerhaengt : Bool) (schwer prognose : Wertung) (fz : Fahrzeug) (tattag : Datum) : Wertung :=
  und (ofBool (beschlagnahmt && geldstrafeVerhaengt && fz.erfasst tattag)) (und schwer prognose)

/-- Befund: Der Verfall ist nicht automatisch. Ohne ungünstige Prognose bleibt es bei der Geldstrafe. -/
theorem stvo_verfall :
    verfall true true ja ja .eigenes ⟨2026, 12, 26⟩ = ja ∧ verfall true true ja nein .eigenes ⟨2026, 12, 26⟩ = nein ∧ verfall true true ja offen .eigenes ⟨2026, 12, 26⟩ = offen ∧ verfall true true nein ja .eigenes ⟨2026, 12, 26⟩ = nein ∧ verfall false true ja ja .eigenes ⟨2026, 12, 26⟩ = nein ∧ verfall true false ja ja .eigenes ⟨2026, 12, 26⟩ = nein ∧
    verfall true true ja ja .fremdesUeberlassen ⟨2027, 9, 30⟩ = nein ∧ verfall true true ja ja .fremdesUeberlassen ⟨2027, 10, 1⟩ = ja ∧ verfall true true ja ja .fremdesEntzogen ⟨2027, 10, 1⟩ = nein := by
  decide

/-- § 99c Abs 2 Satz 2: Wer bekommt den Erlös? 70 Prozent der Verkehrssicherheitsfonds, 30 Prozent die Gebietskörperschaft, die die Strafbehörde bezahlt. In Cent, (Fonds, Gebietskörperschaft); ein angebrochener Cent geht an die Gebietskörperschaft (Annahme).
    * @key p99c/abs2/satz2 -/
def erloes (cent : Nat) : Nat × Nat := (cent * 70 / 100, cent - cent * 70 / 100)

/-- Beispiel: Bringt das Auto 40 000 Euro, bekommt der Fonds 28 000 Euro und die Gebietskörperschaft 12 000 Euro. Der Lenker bekommt nichts. -/
theorem stvo_erloes : erloes 4000000 = (2800000, 1200000) ∧ erloes 101 = (70, 31) ∧ erloes 99 = (69, 30) := by decide

end AustrianLawLean.StVO.Beschlagnahme

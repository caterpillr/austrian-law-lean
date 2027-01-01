import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitsplätze: allein arbeiten, sitzen, im Freien verkaufen (§§ 60, 61 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 60 (`NOR40170197`), § 61 (`NOR12113627`).

* **Allein arbeiten:** An gefährlichen oder abgelegenen Plätzen geht das nur, wenn eine wirksame Überwachung sichergestellt ist.
* **Sitzen:** Kann die Arbeit auch nur teilweise im Sitzen erledigt werden, muss es eine Sitzgelegenheit geben.
* **Verkaufsstand vor dem Geschäft:** Dort darf nur gearbeitet werden, wenn es draußen mehr als 16 Grad hat. Für einen Marktstand ohne Geschäft dahinter gilt diese Grenze nicht. Schutz vor Wetter, Zugluft, Lärm und Abgasen ist immer nötig.
* **Bergbau:** Gefährliche Arbeiten brauchen eine Freigabe, unter Tage bekommt jede Person einen eigenen Sauerstoffselbstretter.
* **Seit wann:** § 60 gilt in dieser Fassung seit 1. Juni 2015, § 61 seit 1. Jänner 1997. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §60` und `§61`. Treffer gibt es nur beim VwGH.

* **VwGH 3. 3. 2025, Ra 2024/02/0054:** Bei fehlendem Wetterschutz (§ 61 Abs 7) geht es um den Arbeitsplatz selbst. Die Strafe hängt nicht davon ab, wer gerade dort arbeitet.
* **VwGH 14. 12. 2007, 2007/02/0273, und 31. 7. 2014, Ro 2014/02/0099:** § 60 Abs 1 verlangt, Arbeiten sicher vorzubereiten, zu gestalten und durchzuführen. Nach der damaligen Fassung des § 130 Abs 1 Z 19 war nur die Gestaltung strafbar.

## Zweifel

* **Wetterschutz bei Plätzen im Freien:** Nötig ist er nur an ortsgebundenen Plätzen und nur „soweit als möglich“. Für wechselnde Plätze im Freien sagt Abs 7 dazu nichts, das Ergebnis ist `offen`. Schutz vor Ausrutschen und Absturz ist dort immer nötig.
* **Genau 16 Grad:** Das Gesetz verlangt mehr als 16 Grad. Bei genau 16 Grad ist die Arbeit am Stand vor dem Geschäft unzulässig.

## Nicht modelliert

* @nicht-modelliert 10008910/p60/abs1: Arbeiten so vorbereiten und durchführen, dass Leben und Gesundheit geschützt sind.
* @nicht-modelliert 10008910/p60/abs2: Zwangshaltung, Monotonie, Zeitdruck und psychische Belastung gering halten.
* @nicht-modelliert 10008910/p60/abs5: Sauerstoffselbstretter für alle, die unter Tage arbeiten.
* @nicht-modelliert 10008910/p61/abs1: allgemeine Sicherheit des Arbeitsplatzes.
* @nicht-modelliert 10008910/p61/abs2: Standfestigkeit.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 60, 61 ASchG: allein arbeiten, Sitzgelegenheit, Verkaufsstand im Freien, Freigabe im Bergbau | `allein_nur_mit_ueberwachung`, `stand_vor_dem_geschaeft_ueber_16_grad`, `sessel_auch_bei_teilweisem_sitzen`

namespace AustrianLawLean.ASchG.Arbeitsplaetze

open Grundlagen.Wertung (Wertung)

/-- § 61 Abs 6: Ist es verboten, hier jemanden allein arbeiten zu lassen? `nein` heißt nur, dass dieses Verbot nicht greift.
    * @key 10008910/p61/abs6 -/
def alleinVerboten (erhoehteUnfallgefahr abgelegen wirksameUeberwachung : Wertung) : Wertung :=
  Wertung.und (Wertung.oder erhoehteUnfallgefahr abgelegen) wirksameUeberwachung.nicht

/-- Lage an einem Arbeitsplatz. -/
structure Platz where
  /-- Die Arbeit lässt sich ganz oder teilweise im Sitzen erledigen. -/
  sitzenMoeglich : Wertung
  /-- Tisch oder Werkbank sind nach der Art der Tätigkeit verwendbar. -/
  tischVerwendbar : Wertung
  /-- Es droht Absturz oder es können Gegenstände herabfallen. -/
  absturzOderHerabfallendes : Wertung
  /-- Aus technischen Gründen ist am Platz selbst zu wenig Bewegungsfläche. -/
  flaecheTechnischUnmoeglich : Wertung
  deriving DecidableEq, Repr

/-- Einrichtungen am Arbeitsplatz. -/
inductive Einrichtung where
  | sitzgelegenheit
  | tisch
  | absturzschutz
  /-- Genug freie Fläche am Platz selbst. -/
  | bewegungsflaeche
  /-- Andere Fläche in der Nähe. -/
  | ersatzflaeche
  deriving DecidableEq, Repr

/-- § 60 Abs 3, § 61 Abs 3 bis 5: Muss der Arbeitgeber für diese Einrichtung sorgen? Die Fläche in der Nähe ist nur „erforderlichenfalls“ nötig, deshalb ist sie `offen`, wenn am Platz selbst zu wenig Raum ist.
    * @key 10008910/p60/abs3
    * @key 10008910/p61/abs3
    * @key 10008910/p61/abs4
    * @key 10008910/p61/abs5 -/
def noetig (p : Platz) : Einrichtung → Wertung
  | .sitzgelegenheit => p.sitzenMoeglich
  | .tisch => p.tischVerwendbar
  | .absturzschutz => p.absturzOderHerabfallendes
  | .bewegungsflaeche => p.flaecheTechnischUnmoeglich.nicht
  | .ersatzflaeche => Wertung.und p.flaecheTechnischUnmoeglich .offen

/-- § 61 Abs 7 Satz 1: Ist ein ständiger Arbeitsplatz im Freien oder in einem nicht rundum geschlossenen Raum unzulässig? Für Verkaufsstände im Freien gilt stattdessen Abs 8.
    * @key 10008910/p61/abs7/satz1 -/
def imFreienUnzulaessig (staendig wegenTaetigkeitNoetig wichtigerBetrieblicherGrund : Wertung) : Wertung :=
  Wertung.und staendig (Wertung.oder wegenTaetigkeitNoetig wichtigerBetrieblicherGrund).nicht

/-- Arbeitsplätze, die nicht rundum geschlossen sind (§ 61 Abs 7). -/
inductive OffenerPlatz where
  /-- Raum, der nicht auf allen Seiten geschlossen ist, etwa eine offene Halle. -/
  | offenerRaum
  /-- Immer am selben Ort im Freien. -/
  | imFreienOrtsgebunden
  /-- Wechselnde Orte im Freien. -/
  | imFreienWechselnd
  deriving DecidableEq, Repr

/-- § 61 Abs 7 Satz 2: Muss der Arbeitgeber mit geeigneten Einrichtungen gegen das Wetter schützen, soweit das möglich ist?
    * @key 10008910/p61/abs7/satz2 -/
def wetterschutz : OffenerPlatz → Wertung
  | .offenerRaum | .imFreienOrtsgebunden => .ja
  | .imFreienWechselnd => .offen

/-- § 61 Abs 7 Satz 3: Muss der Arbeitgeber dafür sorgen, dass niemand ausrutscht oder abstürzt? Für offene Räume steht das nicht in diesem Satz, dort gilt § 61 Abs 3.
    * @key 10008910/p61/abs7/satz3 -/
def rutschschutzNachAbs7 : OffenerPlatz → Bool
  | .offenerRaum => false
  | .imFreienOrtsgebunden | .imFreienWechselnd => true

/-- § 61 Abs 8: Ist die Arbeit an diesem Verkaufsstand im Freien verboten? `geschuetzt`: ausreichender Schutz vor Wetter, schädlicher Zugluft, Lärm, Erschütterungen und Abgasen. `beimGeschaeft`: Der Stand hängt organisatorisch und räumlich mit einem Geschäft oder anderen Betriebsgebäude zusammen. `zehntelgrad`: Temperatur am Stand in Zehntelgrad.
    * @key 10008910/p61/abs8 -/
def standVerboten (geschuetzt beimGeschaeft : Wertung) (zehntelgrad : Int) : Wertung :=
  Wertung.oder geschuetzt.nicht (Wertung.und beimGeschaeft (Wertung.ofBool (zehntelgrad ≤ 160)))

/-- Arbeit im Bergbau nach § 60 Abs 4. -/
inductive Bergarbeit where
  | gefaehrlich
  /-- Sonst gefahrlos, aber gleichzeitig mit anderen Arbeiten und dadurch ernst gefährlich. -/
  | ueberschneidung
  | gefahrlos
  deriving DecidableEq, Repr

/-- § 60 Abs 4: Darf die Arbeit im Bergbau wegen fehlender Freigabe nicht beginnen? `ueberzeugt`: Die benannte fachkundige Person hat geprüft, dass alle festgelegten Schutz- und Rettungsmaßnahmen durchgeführt sind.
    * @key 10008910/p60/abs4 -/
def ohneFreigabeVerboten (a : Bergarbeit) (ueberzeugt freigegeben : Bool) : Bool :=
  match a with
  | .gefaehrlich | .ueberschneidung => !(ueberzeugt && freigegeben)
  | .gefahrlos => false

/-- **Allein im Wald oder an der gefährlichen Maschine:** nur mit wirksamer Überwachung. Im gewöhnlichen Büro greift das Verbot nicht. -/
theorem allein_nur_mit_ueberwachung :
    alleinVerboten .nein .ja .nein = .ja ∧ alleinVerboten .ja .nein .nein = .ja ∧ alleinVerboten .ja .ja .ja = .nein ∧ alleinVerboten .nein .nein .nein = .nein ∧ alleinVerboten .ja .nein .offen = .offen := by decide

/-- **Stand vor dem Geschäft:** Bei genau 16 Grad darf dort niemand arbeiten, bei 16,1 Grad schon. Für den Marktstand ohne Geschäft gilt die Grenze nicht. -/
theorem stand_vor_dem_geschaeft_ueber_16_grad :
    standVerboten .ja .ja 160 = .ja ∧ standVerboten .ja .ja 161 = .nein ∧ standVerboten .ja .ja (-50) = .ja ∧ standVerboten .ja .nein (-50) = .nein ∧ standVerboten .nein .nein 250 = .ja := by decide

/-- **Sessel:** Pflicht, sobald die Arbeit wenigstens teilweise im Sitzen geht. Fehlt am Platz selbst der Raum, ist offen, ob es in der Nähe Ersatz geben muss. -/
theorem sessel_auch_bei_teilweisem_sitzen :
    let kassa : Platz := ⟨.ja, .nein, .nein, .ja⟩; let geruest : Platz := ⟨.nein, .ja, .ja, .nein⟩
    noetig kassa .sitzgelegenheit = .ja ∧ noetig kassa .tisch = .nein ∧ noetig kassa .absturzschutz = .nein ∧ noetig kassa .bewegungsflaeche = .nein ∧ noetig kassa .ersatzflaeche = .offen ∧
    noetig geruest .sitzgelegenheit = .nein ∧ noetig geruest .tisch = .ja ∧ noetig geruest .absturzschutz = .ja ∧ noetig geruest .bewegungsflaeche = .ja ∧ noetig geruest .ersatzflaeche = .nein := by decide

/-- **Ständig im Freien:** nur, wenn die Tätigkeit oder ein anderer wichtiger Grund im Betrieb das erfordert. -/
theorem staendig_im_freien_nur_mit_grund :
    imFreienUnzulaessig .ja .nein .nein = .ja ∧ imFreienUnzulaessig .ja .ja .nein = .nein ∧ imFreienUnzulaessig .ja .nein .ja = .nein ∧ imFreienUnzulaessig .nein .nein .nein = .nein := by decide

/-- **Schutz draußen:** Am festen Platz muss es Schutz vor dem Wetter geben, soweit das geht. Gegen Ausrutschen und Absturz ist überall im Freien vorzusorgen. -/
theorem schutz_im_freien :
    wetterschutz .offenerRaum = .ja ∧ wetterschutz .imFreienOrtsgebunden = .ja ∧ wetterschutz .imFreienWechselnd = .offen ∧
    rutschschutzNachAbs7 .offenerRaum = false ∧ rutschschutzNachAbs7 .imFreienOrtsgebunden = true ∧ rutschschutzNachAbs7 .imFreienWechselnd = true := by decide

/-- **Bergbau:** Gefährliche Arbeit beginnt erst, wenn die zuständige Person alles geprüft und die Arbeit freigegeben hat. -/
theorem bergbau_erst_nach_freigabe :
    ohneFreigabeVerboten .gefaehrlich true true = false ∧ ohneFreigabeVerboten .gefaehrlich false true = true ∧ ohneFreigabeVerboten .ueberschneidung true false = true ∧ ohneFreigabeVerboten .gefahrlos false false = false := by decide

end AustrianLawLean.ASchG.Arbeitsplaetze

import AustrianLawLean.VOG.Anspruch
import AustrianLawLean.StGB.Koerperverletzung

/-!
# Hilfeleistungen, Pauschalentschädigung für Schmerzengeld und Übergang (§§ 2, 6a, 12 VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz § 2
(`NOR40170135`), § 6a (`NOR40149735`), § 12 (`NOR40149746`), § 16 (`NOR40278485`).

Zitate:
* **§ 2 VOG:** „Als Hilfeleistungen sind vorgesehen: 1. Ersatz des Verdienst- oder Unterhaltsentganges;
  2. Heilfürsorge a) ärztliche Hilfe, b) Heilmittel, c) Heilbehelfe, d) Anstaltspflege, e)
  Zahnbehandlung, f) Maßnahmen zur Festigung der Gesundheit (§ 155 des Allgemeinen
  Sozialversicherungsgesetzes, BGBl. Nr. 189/1955); 2a. Kostenübernahme bei Krisenintervention durch
  klinische Psychologen und Gesundheitspsychologen sowie Psychotherapeuten; 3. orthopädische Versorgung
  […] 4. medizinische Rehabilitation […] 5. berufliche Rehabilitation […] 6. soziale Rehabilitation […] 7.
  Pflegezulagen, Blindenzulagen; 8. Ersatz der Bestattungskosten; 9. einkommensabhängige Zusatzleistung;
  10. Pauschalentschädigung für Schmerzengeld.“
* **§ 6a Abs 1 VOG:** „Hilfe nach § 2 Z 10 ist für eine schwere Körperverletzung (§ 84 Abs. 1 StGB)
  infolge einer Handlung im Sinne des § 1 Abs. 1 als einmalige Geldleistung im Betrag von 2 000 Euro zu
  leisten; sie beträgt 4 000 Euro, sofern die durch die schwere Körperverletzung verursachte
  Gesundheitsschädigung oder Berufsunfähigkeit länger als drei Monate andauert.“
* **§ 6a Abs 2 VOG:** „Zieht die Handlung eine Körperverletzung mit schweren Dauerfolgen (§ 85 StGB) nach
  sich, gebührt eine einmalige Geldleistung im Betrag von 8 000 Euro; sie beträgt 12 000 Euro, sofern wegen
  der Körperverletzung mit schweren Dauerfolgen ein Pflegebedarf im Ausmaß von zumindest der Stufe 5 nach
  dem Bundespflegegeldgesetz (BPGG), BGBl. Nr. 110/1993, besteht.“
* **§ 12 Satz 1 VOG:** „Können Personen, denen Leistungen nach diesem Bundesgesetz erbracht werden, den
  Ersatz des Schadens, der ihnen durch die Handlung im Sinne des § 1 Abs. 1 erwachsen ist, auf Grund
  anderer gesetzlicher Vorschriften beanspruchen, so geht der Anspruch auf den Bund insoweit über, als
  dieser Leistungen nach diesem Bundesgesetz erbringt.“
* **§ 16 Abs 13 Satz 2 VOG** (Übergangsrecht): „Die §§ 4a, 6a und 7 erster und zweiter Satz in der Fassung
  des Bundesgesetzes BGBl. I Nr. 58/2013 sind auf Handlungen im Sinne des § 1 Abs. 1 anzuwenden, die ab dem
  Inkrafttreten dieses Bundesgesetzes begangen wurden.“ (Inkrafttreten nach Satz 1 des Abs 13:
  1. April 2013.)

Anschluss: Die schwere Körperverletzung ist `StGB.Delikte.istSchwereKv` (§ 84 Abs 1 StGB), die Tat und
die Hilfe dem Grunde nach `Anspruch`. Die schweren Dauerfolgen (§ 85 StGB) und die Strafdrohung samt
§§ 85 bis 87 leitet `pauschaleCentTat` aus `StGB.Koerperverletzung.Tat` ab (`folge`, `beurteile`), statt sie
als Parameter anzunehmen; `pauschaleCent` ist der Rechenkern für Sachverhalte aus `StGB.Delikte`
(dort mit Parameter `dauerfolgen85`, den ein Aufrufer aus `folge t == .schwereDauerfolge` füllen soll). Zum Schmerzengeld im Zivilrecht siehe `ABGB.Schadenersatz`
(§ 1325 ABGB); das Gesetz zahlt nur einen Pauschalbetrag.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VOG §6a" --gericht Vwgh` (5. 12. 2026): 4 Treffer, alle gelesen.
* **VwGH 2011/11/0102 (ECLI:AT:VWGH:2012:2011110102.X03):** »Hat der Geschädigte unter dem Titel einer
  Abgeltung von immateriellem Schaden vom Täter bereits zumindest so viel erhalten, als ihm nach § 6a VOG
  1972 vom Bund zu leisten wäre, scheidet eine weitere Hilfeleistung durch den Bund aus.«
* **VwGH 2011/11/0102 (ECLI:AT:VWGH:2012:2011110102.X04):** »Bereits vom Täter erhaltene Entschädigungen
  für Schmerzengeld sind sohin auf die allfällige Entschädigung nach § 6a VOG 1972 ‚anzurechnen‘, weil das
  VOG 1972 keinen zusätzlichen Anspruch neben dem Schadenersatzanspruch gegen den Täter schafft.« Die
  Beträge, die der Rechtssatz nennt (1 000 und 5 000 Euro), stammen aus der Fassung vor BGBl. I
  Nr. 58/2013; das Modell nimmt die heutigen Beträge des § 6a.
* **VwGH Ro 2014/11/0017 (ECLI:AT:VWGH:2015:RO2014110017.J01):** »Was eine länger als 24 Tage
  dauernde Gesundheitsschädigung (erster Fall des § 84 Abs. 1 StGB) betrifft, so kommt es nicht nur auf
  die Heilungsdauer an, sondern auf den Fortbestand einer pathologischen Veränderung des Körpers«. Das
  Modell nimmt `gesundheitsschaedigungTage` des StGB-Moduls als gegeben (Dauer der
  Gesundheitsschädigung, nicht der Heilung, siehe auch OGH RS0092408 in `StGB/Koerperverletzung`).

## Befunde

* **Die Pauschale gibt es nur für schwere Körperverletzungen (`pauschale_nur_bei_schwerer_kv`):** Eine
  leichte vorsätzliche Körperverletzung (etwa 4 Tage Heilungsdauer) ist eine VOG-Tat und löst Hilfe nach
  § 1 aus (zum Beispiel Heilfürsorge), aber keine Pauschalentschädigung nach § 6a Abs 1. Die Grenze liegt
  im Modell bei mehr als 24 Tagen oder „an sich schwer“ (`istSchwereKv`).
* **Vier Stufen (`pauschale_stufen`):** 2 000, 4 000, 8 000 und 12 000 Euro; mit schweren Dauerfolgen
  nie weniger als 8 000 Euro (`dauerfolgen_mindestens_8000`), und ein höherer Pflegebedarf bringt nie
  weniger (`pauschale_monoton_im_pflegebedarf`).
* **Fahrlässigkeit schließt auch die Pauschale aus (`keine_pauschale_bei_fahrlaessigkeit`):** Auch eine
  fahrlässig verursachte schwere Körperverletzung bekommt keine Pauschale, weil § 6a eine Handlung nach
  § 1 Abs 1 verlangt.
* **Täterzahlung wird angerechnet (`bund_und_taeter_hoechstens_pauschale`):** Was der Täter an
  Schmerzengeld zahlt, mindert die Leistung des Bundes; Täter und Bund zusammen zahlen nie mehr als die
  Pauschale (oder, wenn der Täter mehr zahlt, nur das). Der Bund bekommt nie mehr zurück, als er geleistet
  hat (`uebergang_hoechstens_leistung`, § 12).

**Annahmen:** (1) Beträge in Cent als `Nat`. (2) „länger als drei Monate“ und die Pflegestufe sind Parameter; die schweren Dauerfolgen (§ 85 StGB)
kommen bei `pauschaleCentTat` aus `StGB.Koerperverletzung.folge` (selbst ein Parameter `dauerfolge`
der Tat, Rechtsfrage), bei `pauschaleCent` als Parameter `dauerfolgen85`. (3) Die Anrechnung
nach VwGH 2011/11/0102 ist als Subtraktion der Täterzahlung von der Pauschale modelliert (Lesart des
Rechtssatzes X04, „anzurechnen“; X03 verlangt Ausschluss, wenn die Täterzahlung die Pauschale erreicht;
beides stimmt mit der Subtraktion überein). (4) Das Modell gilt für Handlungen ab dem 1. April 2013
(§ 16 Abs 13).

## Nicht modelliert

* Höhe und Berechnung der übrigen Leistungen (Verdienstentgang, Pflegezulage, Heilfürsorge nach
  §§ 3 bis 7), die einkommensabhängige Zusatzleistung und die Bestattungskosten (§ 2 Z 8 nur als
  Aufzählungspunkt), Krisenintervention (§ 4a) und die Kosten psychotherapeutischer Behandlung (§ 4 Abs 5).
* Handlungen vor dem 1. April 2013 (ältere Fassungen des § 6a, andere Beträge; § 16 Abs 10 und 13),
  Wertsicherung (Anpassung) der Beträge, falls vorgesehen.
* § 12 im Einzelnen: Wirksamkeit des Forderungsübergangs gegenüber dem Schädiger (§§ 1395, 1396 ABGB),
  Durchsetzung durch den Bund, Rückersatz (§ 11), Anspruch des Bundes auf Verfahrensebene.
* Die Frage, wie die Dauer der Gesundheitsschädigung festgestellt wird (Sachverständige, § 9 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6a, 12 VOG, VwGH 2011/11/0102, Ro 2014/11/0017 | `pauschale_stufen`, `pauschale_nur_bei_schwerer_kv`, `dauerfolgen_mindestens_8000`, `bund_und_taeter_hoechstens_pauschale`

namespace AustrianLawLean.VOG.Leistungen

open StGB.Delikte Anspruch

/-! ## Die Hilfeleistungen (§ 2) -/

/-- Die Hilfeleistungen des § 2 VOG, nach Ziffern (und Buchstaben, wo § 8 Abs 4 auf Buchstaben
    verweist). -/
inductive Leistung where
  /-- § 2 Z 1: Ersatz des Verdienst- oder Unterhaltsentganges. -/
  | verdienstentgang
  /-- § 2 Z 2: Heilfürsorge. -/
  | heilfuersorge
  /-- § 2 Z 2a: Kostenübernahme bei Krisenintervention. -/
  | krisenintervention
  /-- § 2 Z 3: orthopädische Versorgung. -/
  | orthopaedischeVersorgung
  /-- § 2 Z 4: medizinische Rehabilitation. -/
  | medizinischeRehabilitation
  /-- § 2 Z 5 lit a und b: berufliche Ausbildung zur Wiedergewinnung der Erwerbsfähigkeit oder für einen
      neuen Beruf. -/
  | beruflicheAusbildung
  /-- § 2 Z 5 lit c: Zuschüsse oder Darlehen. -/
  | zuschussDarlehen
  /-- § 2 Z 6: soziale Rehabilitation. -/
  | sozialeRehabilitation
  /-- § 2 Z 7: Pflegezulagen, Blindenzulagen. -/
  | pflegezulage
  /-- § 2 Z 8: Ersatz der Bestattungskosten. -/
  | bestattungskosten
  /-- § 2 Z 9: einkommensabhängige Zusatzleistung. -/
  | zusatzleistung
  /-- § 2 Z 10: Pauschalentschädigung für Schmerzengeld. -/
  | pauschalentschaedigung
  deriving DecidableEq, Repr

/-- Alle Leistungen des § 2 (zwölf Gruppen; Z 5 geteilt in lit a und b sowie lit c). -/
def Leistung.alle : List Leistung :=
  [.verdienstentgang, .heilfuersorge, .krisenintervention, .orthopaedischeVersorgung,
   .medizinischeRehabilitation, .beruflicheAusbildung, .zuschussDarlehen, .sozialeRehabilitation,
   .pflegezulage, .bestattungskosten, .zusatzleistung, .pauschalentschaedigung]

/-- Die Ziffer des § 2 als Text (Z 5 lit a, b und c haben alle Ziffer 5). -/
def Leistung.ziffer : Leistung → String
  | .verdienstentgang => "1"
  | .heilfuersorge => "2"
  | .krisenintervention => "2a"
  | .orthopaedischeVersorgung => "3"
  | .medizinischeRehabilitation => "4"
  | .beruflicheAusbildung => "5"
  | .zuschussDarlehen => "5"
  | .sozialeRehabilitation => "6"
  | .pflegezulage => "7"
  | .bestattungskosten => "8"
  | .zusatzleistung => "9"
  | .pauschalentschaedigung => "10"

/-! ## Pauschalentschädigung für Schmerzengeld (§ 6a) -/

/-- Beträge des § 6a in Cent. -/
def betrag2000 : Nat := 200000
def betrag4000 : Nat := 400000
def betrag8000 : Nat := 800000
def betrag12000 : Nat := 1200000

/-- Pauschalentschädigung für Schmerzengeld in Cent (§ 2 Z 10 mit § 6a): `none` heißt „keine Pauschale“.
    Voraussetzung ist, dass die Körperverletzung eine Handlung nach § 1 Abs 1 Z 1 ist (`handlungKv`);
    Abs 2 (schwere Dauerfolgen nach § 85 StGB, Parameter) geht Abs 1 vor; Abs 1 verlangt eine schwere
    Körperverletzung (§ 84 Abs 1 StGB; `istSchwereKv`). Pflegestufe als Zahl 0 bis 7. -/
def pauschaleCent (k : Koerperverletzung) (laenger3Monate dauerfolgen85 : Bool)
    (pflegestufe : Nat) : Option Nat :=
  if (handlungKv k).istVogTat then
    if dauerfolgen85 then
      some (if 5 ≤ pflegestufe then betrag12000 else betrag8000)
    else if istSchwereKv k then
      some (if laenger3Monate then betrag4000 else betrag2000)
    else none
  else none

open StGB.Koerperverletzung in
/-- Die Körperverletzung nach §§ 83 bis 88 StGB (`StGB.Koerperverletzung.Tat`) als Handlung im Sinn des
    § 1 Abs 1 Z 1 VOG: Strafdrohung aus `beurteile` (Fassung ab 2020, mit §§ 85 bis 87; `.straflos`, wo
    das Modell sie nicht kennt, das trifft nur Fahrlässigkeit und ist wegen „vorsätzlich“ ohne Wirkung),
    rechtswidrig, vorsätzlich bei Absicht, Verletzungs- oder Misshandlungsvorsatz. -/
def handlungTat (t : Tat) : Handlung :=
  { strafdrohung := ((beurteile .ab2020 t).strafdrohung).getD .straflos, rechtswidrig := true,
    vorsaetzlich := schuldIstVorsatz t.toKv.schuld }

open StGB.Koerperverletzung in
/-- Pauschalentschädigung für Schmerzengeld in Cent (§ 2 Z 10 mit § 6a) aus dem Sachverhalt der
    StGB-Körperverletzung: Die schweren Dauerfolgen (§ 6a Abs 2, § 85 StGB) und die schwere
    Körperverletzung (Abs 1, § 84 Abs 1) folgen aus `StGB.Koerperverletzung.folge`, der Parameter
    `dauerfolgen85` entfällt. Bei Todesfolge gibt das Modell keine Pauschale an (Hilfe für Hinterbliebene
    nicht modelliert). `none`: keine Pauschale. -/
def pauschaleCentTat (t : Tat) (laenger3Monate : Bool) (pflegestufe : Nat) : Option Nat :=
  if (handlungTat t).istVogTat then
    match folge t with
    | .schwereDauerfolge => some (if 5 ≤ pflegestufe then betrag12000 else betrag8000)
    | .schwereKv => some (if laenger3Monate then betrag4000 else betrag2000)
    | .keineSchwere => none
    | .tod => none
  else none

open StGB.Koerperverletzung in
/-- Befund: Schwere Dauerfolgen einer vorsätzlichen Tat ergeben mindestens 8 000 Euro, aus dem
    StGB-Sachverhalt abgeleitet; ohne Dauerfolge und ohne schwere Körperverletzung (höchstens 24 Tage,
    nicht an sich schwer) gibt es keine Pauschale. -/
theorem pauschale_tat_stufen (t : Tat) (l : Bool) (p : Nat) (hv : (handlungTat t).istVogTat = true) :
    (folge t = .schwereDauerfolge → ∃ b, pauschaleCentTat t l p = some b ∧ betrag8000 ≤ b) ∧
    (folge t = .keineSchwere → pauschaleCentTat t l p = none) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · by_cases hp : 5 ≤ p <;> simp [pauschaleCentTat, hv, h, hp, betrag8000, betrag12000]
  · simp [pauschaleCentTat, hv, h]

/-- Die vier Stufen und die Ausgänge ohne Pauschale. -/
theorem pauschale_stufen :
    pauschaleCent schwereKv false false 0 = some 200000 ∧
    pauschaleCent schwereKv true false 0 = some 400000 ∧
    pauschaleCent schwereKv true true 4 = some 800000 ∧
    pauschaleCent schwereKv true true 5 = some 1200000 ∧
    pauschaleCent faustschlag false false 0 = none ∧
    pauschaleCent unfallKv true false 0 = none ∧
    pauschaleCent { schwereKv with schuld := .grobeFahrlaessigkeit } true true 5 = none := by
  decide

/-- Befund: Die Pauschale gibt es nur bei einer schweren Körperverletzung oder schweren Dauerfolgen;
    eine leichte Körperverletzung (höchstens 24 Tage, nicht an sich schwer) bekommt keine, auch wenn sie
    eine VOG-Tat ist (ohne Dauerfolgen). -/
theorem pauschale_nur_bei_schwerer_kv (k : Koerperverletzung) (l : Bool) (p : Nat)
    (h : istSchwereKv k = false) : pauschaleCent k l false p = none := by
  simp [pauschaleCent, h]

/-- Befund: Auch bei schwerer Körperverletzung gibt es nichts, wenn die Handlung keine VOG-Tat ist
    (zum Beispiel bei Fahrlässigkeit). -/
theorem keine_pauschale_bei_fahrlaessigkeit (k : Koerperverletzung)
    (h : schuldIstVorsatz k.schuld = false) (l d : Bool) (p : Nat) :
    pauschaleCent k l d p = none := by
  simp [pauschaleCent, fahrlaessige_kv_keine_vog_tat k h]

/-- Befund: Mit schweren Dauerfolgen (bei einer VOG-Tat) gibt es mindestens 8 000 Euro, mehr als jede
    Pauschale nach Abs 1. -/
theorem dauerfolgen_mindestens_8000 (k : Koerperverletzung) (l : Bool) (p : Nat)
    (h : (handlungKv k).istVogTat = true) :
    ∃ b, pauschaleCent k l true p = some b ∧ betrag8000 ≤ b := by
  by_cases hp : 5 ≤ p <;> simp [pauschaleCent, h, hp, betrag8000, betrag12000]

/-- Befund: Ein höherer Pflegebedarf bringt nie weniger. -/
theorem pauschale_monoton_im_pflegebedarf (k : Koerperverletzung) (l d : Bool) (p p' : Nat)
    (hp : p ≤ p') (b b' : Nat) (h1 : pauschaleCent k l d p = some b)
    (h2 : pauschaleCent k l d p' = some b') : b ≤ b' := by
  unfold pauschaleCent at h1 h2
  by_cases hv : (handlungKv k).istVogTat = true
  · simp only [hv, ite_true] at h1 h2
    by_cases hd : d = true
    · simp only [hd, ite_true, Option.some.injEq] at h1 h2
      subst h1; subst h2
      by_cases h5 : 5 ≤ p <;> by_cases h5' : 5 ≤ p' <;>
        simp [h5, h5', betrag8000, betrag12000] <;> omega
    · simp only [hd] at h1 h2
      by_cases hs : istSchwereKv k = true
      · simp only [hs, ite_true, Bool.false_eq_true, ite_false, Option.some.injEq] at h1 h2
        subst h1; subst h2
        exact Nat.le_refl _
      · simp [hs] at h1
  · simp [hv] at h1

/-! ## Anrechnung und Übergang (§ 12, VwGH 2011/11/0102) -/

/-- Leistung des Bundes für Schmerzengeld in Cent, wenn der Täter bereits `vomTaeter` Cent
    Schmerzengeld gezahlt hat: die Pauschale abzüglich der Täterzahlung (VwGH 2011/11/0102: anzurechnen;
    ist die Täterzahlung nicht kleiner als die Pauschale, scheidet jede Hilfe aus). -/
def bundLeistungCent (pauschale vomTaeter : Nat) : Nat := pauschale - vomTaeter

/-- § 12 Satz 1: Der Anspruch geht auf den Bund über, soweit er Leistungen erbringt, und nie über den
    Anspruch auf Ersatz hinaus. -/
def uebergangCent (geleistetVomBund schadenersatzAnspruch : Nat) : Nat :=
  min geleistetVomBund schadenersatzAnspruch

/-- Befund (VwGH 2011/11/0102): Täter und Bund zahlen zusammen nie mehr als das Größere aus Pauschale
    und Täterzahlung; zahlt der Täter weniger als die Pauschale, ergänzt der Bund genau bis zur
    Pauschale. -/
theorem bund_und_taeter_hoechstens_pauschale (pauschale vomTaeter : Nat) :
    vomTaeter + bundLeistungCent pauschale vomTaeter = max pauschale vomTaeter := by
  simp only [bundLeistungCent]
  omega

/-- Befund (VwGH 2011/11/0102): Hat der Täter mindestens so viel gezahlt wie die Pauschale, leistet der
    Bund nichts mehr. -/
theorem taeter_zahlt_genug_bund_zahlt_nichts (pauschale vomTaeter : Nat) (h : pauschale ≤ vomTaeter) :
    bundLeistungCent pauschale vomTaeter = 0 := by
  simp only [bundLeistungCent]
  omega

/-- Befund (§ 12): Der Übergang ist höchstens die Leistung des Bundes und höchstens der
    Schadenersatzanspruch. -/
theorem uebergang_hoechstens_leistung (l a : Nat) :
    uebergangCent l a ≤ l ∧ uebergangCent l a ≤ a := by
  simp only [uebergangCent]
  omega

/-- Beispiele: Bei 4 000 Euro Pauschale und 1 500 Euro vom Täter zahlt der Bund 2 500 Euro und fordert
    höchstens diese beim Täter zurück; hat der Täter schon 4 500 Euro gezahlt, zahlt der Bund nichts. -/
theorem beispiele_anrechnung :
    bundLeistungCent betrag4000 150000 = 250000 ∧ bundLeistungCent betrag4000 450000 = 0 ∧
    uebergangCent 250000 1000000 = 250000 ∧ uebergangCent 250000 100000 = 100000 := by
  decide

/-- Es gibt zwölf Gruppen von Hilfeleistungen (§ 2 Z 1 bis 10 mit Z 2a, Z 5 geteilt). -/
theorem leistungen_zwoelf : Leistung.alle.length = 12 := by decide

end AustrianLawLean.VOG.Leistungen

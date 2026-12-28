import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.PG1965.Hinterbliebene
import AustrianLawLean.BBPG.Witwen
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Bundesbahn-Pensionsgesetz (BB-PG): frühere Ehegatten, Wiederverehelichung und Abfertigung

Gesetzesnummer `20001457`, Fassung vom 27. Dezember 2026, RIS, CC BY 4.0. Dokumentnummern (NOR): § 6 `NOR40020565`,
§ 18 `NOR40160121` (ab 2013-08-01), § 19 `NOR40020589`, § 20 `NOR40020590`, § 22 `NOR40031436` (ab 2003-01-01).

## Zitate

* **§ 18 Abs 1a BB-PG:** „Abs. 1 ist auch dann anzuwenden, wenn die Ehe mindestens zehn Jahre gedauert und der verstorbene Beamte auf Grund einer gesetzlichen Unterhaltsverpflichtung seinem früheren Ehegatten 1. zumindest für die Dauer des letzten Jahres vor seinem Tod oder, 2. falls der Tod des Beamten früher als vor Ablauf eines Jahres nach Rechtskraft der Nichtigerklärung, Aufhebung oder Scheidung der Ehe eingetreten ist, durchgehend vom Zeitpunkt des Eintrittes der Rechtskraft bis zu seinem Tod nachweislich regelmäßig Unterhaltszahlungen geleistet hat.“
* **§ 18 Abs 2 BB-PG:** „Er fällt, wenn der Antrag binnen sechs Monaten nach dem Tod des Beamten gestellt wird, mit dem auf den Sterbetag folgenden Monatsersten an. In allen übrigen Fällen gebührt der Versorgungsgenuss von dem der Einbringung des Antrages folgenden Monatsersten an; wird der Antrag an einem Monatsersten gestellt, so gebührt der Versorgungsgenuss von diesem Tag an.“
* **§ 18 Abs 4a BB-PG:** „Abs. 4 gilt jedoch nicht, wenn 1. das auf Scheidung lautende Urteil den Ausspruch nach § 61 Abs. 3 des Ehegesetzes enthält, 2. die Ehe mindestens 15 Jahre gedauert und 3. der frühere Ehegatte im Zeitpunkt des Eintrittes der Rechtskraft des Scheidungsurteils das 40. Lebensjahr vollendet hat.“
* **§ 18 Abs 5 BB-PG:** „Versorgungsgenüsse mehrerer früherer Ehegatten dürfen zusammen 60% des Ruhegenusses, auf den der verstorbene Beamte Anspruch gehabt hätte, nicht übersteigen. Die Versorgungsgenüsse sind gegebenenfalls im gleichen Verhältnis zu kürzen.“
* **§ 19 BB-PG:** „Ist ein Beamter im Dienststand gestorben und beträgt seine ruhegenussfähige Gesamtdienstzeit mindestens fünf Jahre, dann ist bei der Bemessung der Versorgungsbezüge der Hinterbliebenen so vorzugehen, als ob dem Beamten zu seiner ruhegenussfähigen Beamtendienstzeit ein Zeitraum nach § 9 zugerechnet worden wäre; ist der Tod auf einen Arbeitsunfall oder auf eine Berufskrankheit zurückzuführen, dann entfällt das Erfordernis einer ruhegenussfähigen Mindestgesamtdienstzeit von fünf Jahren.“
* **§ 20 Abs 3 BB-PG:** „Dem überlebenden Ehegatten des Beamten, der sich wieder verehelicht hat, gebührt eine Abfindung in der Höhe des Siebzigfachen des Versorgungsbezuges, auf den er im Zeitpunkt der Schließung der neuen Ehe Anspruch gehabt hat.“
* **§ 20 Abs 5 BB-PG:** „Das Wiederaufleben des Versorgungsanspruches tritt mit der Auflösung oder Nichtigerklärung der letzten Ehe, frühestens jedoch fünf Jahre nach dem seinerzeitigen Erlöschen dieses Anspruches ein.“
* **§ 22 Abs 4 BB-PG:** „Die Abfertigung des überlebenden Ehegatten beträgt a) nach einem im Dienststand verstorbenen Beamten für jedes Jahr der ruhegenussfähigen Gesamtdienstzeit das Zweifache, höchstens jedoch das Zwanzigfache der Ruhegenussberechnungsgrundlage des Beamten; bei einer ruhegenussfähigen Gesamtdienstzeit von weniger als einem Jahr gebührt eine Abfertigung in der Höhe der Ruhegenussberechnungsgrundlage des Beamten, b) nach einem im Ruhestand verstorbenen Beamten das Dreieinhalbfache der Ruhegenussberechnungsgrundlage des Beamten.“
* **§ 22 Abs 5 BB-PG:** „Die Abfertigung einer Halbwaise beträgt 20 vH, die Abfertigung einer Vollwaise 50 vH der für den überlebenden Ehegatten vorgesehenen Abfertigung.“

## Geltungsbeginn

§ 18 gilt in der heutigen Fassung seit 1. August 2013, § 22 seit 1. Jänner 2003, §§ 19 und 20 seit 1. Oktober 2000. `beginn18` und `fruehererBezug` geben für Tage davor
`none`, `abfertigungEhegatte` `offen`.

**Lesart:** Für das Ende der sechs Monate des § 18 Abs 2 ist offen, ob es sich verschiebt; der Rahmen ist der des
`Fristende`-Bausteins (§ 33 Abs 2 AVG oder keine Verschiebung).

Die Fristenhemmung vom 22. März bis 30. April 2020 (§ 2 Abs 1 Z 1 COVID-19-VwBG) ist für diese Anträge nicht belegt: Wäre ein
Antrag nur mit ihr rechtzeitig, gibt `beginn18` `none`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BB-PG §18"`, `§20` und `§22` (Justiz, Vwgh und Vfgh): keine Rechtssätze.

## Befunde

* **Unter einem Jahr Dienstzeit gibt es die einfache Berechnungsgrundlage, darüber das Zweifache je Jahr** (`abfertigung_bbpg_beispiele`): Elf Monate
  ergeben die einfache, zwölf Monate die doppelte Berechnungsgrundlage. Ab sechs Monaten rundete § 6 Abs 2 schon auf ein
  Jahr; der besondere Satz des § 22 Abs 4 geht im Modell vor (**Lesart**).
* **Mehrere frühere Ehegatten erhalten zusammen höchstens 60 %** (`gekuerzt_hoechstens`).

## Nicht modelliert

* § 13 Abs 2, 3 und 5 für frühere Ehegatten (§ 18 Abs 1): Eingabe `bedingungen13`.
* § 18 Abs 1 (Unterhaltstitel: Eingabe `titel`), Abs 3 (befristeter Unterhalt), Abs 6 (Erhöhung im letzten Jahr), Abs 7
  (Unterhalt der Erben), Abs 8; die Ausnahmen der lit a und b von der Altersvoraussetzung des Abs 4a sind eine Eingabe.
* § 20 Abs 1 und 2 (Verzicht, Ablösung, Verehelichung), Abs 6 (Anrechnung wie § 17 Abs 4); § 21 (Ablösung, Ermessen).
* § 22 Abs 2 und 3 nur als Eingaben.
* § 31 (Ruhen der Geldleistungen während einer Strafhaft von mehr als einem Monat).
* Verschiebung eines Fristendes: offen zwischen rechnerischem und verschobenem Tag (`Fristende`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 20, 22 BB-PG | `gekuerzt_hoechstens`, `abfertigung_dienststand_hoechstens`

namespace AustrianLawLean.BBPG.Hinterbliebene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BBPG.Witwen (Ergebnis eheDauerte)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 18 Abs 1 und 1a: Hat der frühere Ehegatte dem Grunde nach Anspruch? `titel`: Unterhalt auf Grund Urteils,
gerichtlichen Vergleichs oder schriftlicher Verpflichtung vor der Auflösung; sonst Ehe mindestens zehn Jahre (von
`heirat` bis `eheEnde`, `Witwen.eheDauerte`) und nachweisliche regelmäßige Zahlungen im Zeitraum des Abs 1a Z 1 oder 2.
`bedingungen13`: die nach Abs 1 sinngemäß geltenden Voraussetzungen und Ausschlüsse des § 13 (Alter, Ehe im Ruhestand,
Verurteilung), vom Aufrufer beurteilt. -/
def fruehererAnspruch (titel : Bool) (heirat eheEnde : Datum) (gesetzlicherUnterhaltGezahlt : Bool)
    (bedingungen13 : Wertung) : Wertung :=
  und (oder (ofBool titel) (und (eheDauerte heirat eheEnde 10) (ofBool gesetzlicherUnterhaltGezahlt))) bedingungen13

/-- § 18 Abs 2: Tag, ab dem der Versorgungsgenuss gebührt. `none`, wenn offen ist, ob der Antrag binnen sechs Monaten
kam (auch wegen des Frühjahrs 2020), wenn der Sterbetag vor dem 1. August 2013 liegt oder wenn der Antrag vor dem Sterbetag
liegt (unmöglich). -/
def beginn18 (sterbetag antragstag : Datum) : Option Datum :=
  if lt sterbetag ⟨2013, 8, 1⟩ || lt antragstag sterbetag then none
  else
    let ende := plusMonate sterbetag 6
    let inDerFrist := GrundverkehrFrist.offenBis (Fristende.rechtzeitigMitOderOhneVerschiebung ende antragstag)
      (GrundverkehrFrist.beruehrt2020 sterbetag ende)
      (GrundverkehrFrist.endeMitOderOhne (GrundverkehrFrist.verlaengertAntrag sterbetag ende)) antragstag
    match inDerFrist with
    | .ja => some (GehG.Bezuege.folgemonatserster sterbetag)
    | .nein => some (if antragstag.tag = 1 then antragstag else GehG.Bezuege.folgemonatserster antragstag)
    | .offen => none

/-- § 18 gilt in der heutigen Fassung seit 1. August 2013. -/
def frueherGiltAb : Datum := ⟨2013, 8, 1⟩

/-- § 18 Abs 4 und 4a: Versorgungsbezug des früheren Ehegatten in Cent am Tag `stichtag`. Die Grenze bei der
Unterhaltsleistung entfällt nur, wenn alle drei Ziffern des Abs 4a vorliegen; `alterOderAusnahme` ist Z 3 samt lit a und
b. `none` vor `frueherGiltAb` und wenn offen ist, ob die Ehe 15 Jahre gedauert hat und es darauf ankommt. -/
def fruehererBezug (stichtag : Datum) (ausmass unterhalt : Nat) (ausspruch61 : Bool) (heirat eheEnde : Datum)
    (alterOderAusnahme : Bool) : Option Nat :=
  if lt stichtag frueherGiltAb then none
  else if ausspruch61 && alterOderAusnahme then
    match eheDauerte heirat eheEnde 15 with
    | .ja => some ausmass
    | .nein => some (min ausmass unterhalt)
    | .offen => if ausmass ≤ unterhalt then some ausmass else none
  else some (min ausmass unterhalt)

/-- § 18 Abs 4 und 4a: Ohne den Ausspruch oder ohne die Altersvoraussetzung ist der Bezug nie höher als der Unterhalt. -/
theorem ohne_abs4a_hoechstens_unterhalt (t h e : Datum) (a u x : Nat) (s g : Bool) (hn : (s && g) = false)
    (hx : fruehererBezug t a u s h e g = some x) : x ≤ u := by
  unfold fruehererBezug at hx
  split at hx
  · simp at hx
  · rw [hn] at hx
    simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hx
    omega

/-- § 18 Abs 5: Kürzung mehrerer Bezüge im gleichen Verhältnis auf zusammen `grenze` (60 % des Ruhegenusses). Jeder Anteil
wird auf den Cent abgerundet (**Lesart**). -/
def gekuerzt (grenze : Nat) (bezuege : List Nat) : List Nat :=
  if bezuege.sum ≤ grenze then bezuege else bezuege.map (fun b => b * grenze / bezuege.sum)

/-- 60 % des Ruhegenusses in Cent, abgerundet. -/
def grenze18 (ruhegenuss : Nat) : Nat := ruhegenuss * 60 / 100

private theorem div_add_le (x y s : Nat) : x / s + y / s ≤ (x + y) / s := by
  rcases Nat.eq_zero_or_pos s with h | h
  · simp [h]
  · rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self x s) (Nat.div_mul_le_self y s)

private theorem summe_anteile (g s : Nat) (l : List Nat) :
    (l.map (fun b => b * g / s)).sum ≤ l.sum * g / s := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    refine Nat.le_trans (Nat.add_le_add_left ih _) ?_
    exact div_add_le _ _ _

/-- § 18 Abs 5: Zusammen nie mehr als die Grenze. -/
theorem gekuerzt_hoechstens (g : Nat) (l : List Nat) : (gekuerzt g l).sum ≤ g := by
  unfold gekuerzt
  split
  · assumption
  · rename_i h
    refine Nat.le_trans (summe_anteile g l.sum l) ?_
    rw [Nat.mul_div_cancel_left g (by omega)]
    exact Nat.le_refl _

/-- § 19: Werden die Versorgungsbezüge so bemessen, als wäre ein Zeitraum nach § 9 zugerechnet? Tod im Dienststand und
mindestens fünf Jahre ruhegenussfähige Gesamtdienstzeit, oder Tod durch Arbeitsunfall oder Berufskrankheit. Die
Dienstzeit ist nach § 6 Abs 2 in vollen Jahren auszudrücken: Ab vier Jahren und sechs Monaten sind es fünf (**Lesart**,
dass § 6 Abs 2 hier gilt). -/
def zurechnung19 (imDienststand : Bool) (dienstmonate : Nat) (arbeitsunfall : Bool) : Bool :=
  imDienststand && (arbeitsunfall || decide (5 ≤ (dienstmonate + 6) / 12))

/-- § 20 Abs 3: Abfindung bei Wiederverehelichung: das Siebzigfache des Versorgungsbezugs ohne Ergänzungszulage. Nur für den
überlebenden Ehegatten: Für frühere Ehegatten gilt § 20 Abs 3 bis 6 nicht (§ 18 Abs 1). -/
def abfindung (bezug : Nat) : Nat := AustrianLawLean.PG1965.Hinterbliebene.abfindung bezug

/-- § 20 Abs 4: Ende der neuen Ehe. -/
inductive EheEnde where
  | tod
  /-- Scheidung oder Aufhebung; `ueberwiegendesVerschulden` der abfindungsberechtigten Person. -/
  | scheidung (ueberwiegendesVerschulden : Bool)
  /-- Nichtigerklärung; `schuldlos` der abfindungsberechtigten Person. -/
  | nichtig (schuldlos : Bool)

/-- § 20 Abs 4 und 5: Tag, an dem der Versorgungsanspruch wieder auflebt; `none`, wenn er nicht wieder auflebt.
Die sonstigen Voraussetzungen sind angenommen. Nur für den überlebenden Ehegatten, nicht für frühere Ehegatten (§ 18 Abs 1). -/
def wiederaufleben (e : EheEnde) (erloschen aufloesung : Datum) : Option Datum :=
  let lebt := match e with
    | .tod => true
    | .scheidung v => !v
    | .nichtig s => s
  if lebt then some (AustrianLawLean.PG1965.Hinterbliebene.wiederaufleben erloschen aufloesung) else none

/-- § 22 Abs 4: Abfertigung des überlebenden Ehegatten in Cent aus der Ruhegenussberechnungsgrundlage `bg`; die
Dienstzeit in Monaten zählt ab einem Jahr nach § 6 Abs 2 in vollen Jahren. -/
def abfertigungBetrag (imDienststand : Bool) (dienstmonate bg : Nat) : Nat :=
  if imDienststand then
    if dienstmonate < 12 then bg else min (2 * ((dienstmonate + 6) / 12)) 20 * bg
  else 7 * bg / 2

/-- § 22 Abs 1 und 2: Abfertigung des Ehegatten, nur ohne Versorgungsanspruch und ohne wiederauflebende Versorgung aus
früherer Ehe. Für Sterbetage vor 2003 `offen` (ältere Fassung nicht gelesen). -/
def abfertigungEhegatte (sterbetag : Datum) (versorgungsanspruch : Wertung) (lebtAlteVersorgungAuf imDienststand : Bool)
    (dienstmonate bg : Nat) : Ergebnis :=
  if lt sterbetag ⟨2003, 1, 1⟩ then .offen
  else if lebtAlteVersorgungAuf then .keiner
  else match versorgungsanspruch with
    | .nein => .betrag (abfertigungBetrag imDienststand dienstmonate bg)
    | .ja => .keiner
    | .offen => .offen

/-- § 22 Abs 3 und 5: Abfertigung der Waise: 20 % (Halbwaise) oder 50 % (Vollwaise) der des Ehegatten. Kein Anspruch bei
Versorgungsanspruch oder wenn sie nicht bei der Kinderzulage zu berücksichtigen war und nicht nachgeboren ist. Für
Sterbetage vor 2003 `offen`. -/
def abfertigungWaise (sterbetag : Datum) (versorgungsanspruch : Wertung) (kinderzulage nachgeboren vollwaise : Bool) (ehegattenbetrag : Nat) :
    Ergebnis :=
  if lt sterbetag ⟨2003, 1, 1⟩ then .offen
  else if !(kinderzulage || nachgeboren) then .keiner
  else match versorgungsanspruch with
    | .nein => .betrag (ehegattenbetrag * (if vollwaise then 50 else 20) / 100)
    | .ja => .keiner
    | .offen => .offen

/-- § 22 Abs 4 lit a: Im Dienststand höchstens das Zwanzigfache. -/
theorem abfertigung_dienststand_hoechstens (m bg : Nat) : abfertigungBetrag true m bg ≤ 20 * bg := by
  unfold abfertigungBetrag
  simp only [ite_true]
  split
  · omega
  · exact Nat.mul_le_mul_right bg (Nat.min_le_right _ _)

/-- § 22: Grenzen bei 12 Monaten und beim Zwanzigfachen; Ruhestand; Waisen. -/
theorem abfertigung_bbpg_beispiele :
    abfertigungBetrag true 11 200000 = 200000 ∧ abfertigungBetrag true 12 200000 = 400000 ∧
    abfertigungBetrag true 119 200000 = 4000000 ∧ abfertigungBetrag true 240 200000 = 4000000 ∧
    abfertigungBetrag false 240 200000 = 700000 ∧
    abfertigungEhegatte ⟨2026, 1, 1⟩ .nein false true 24 200000 = .betrag 800000 ∧
    abfertigungEhegatte ⟨2026, 1, 1⟩ .ja false true 24 200000 = .keiner ∧
    abfertigungEhegatte ⟨2026, 1, 1⟩ .offen false true 24 200000 = .offen ∧
    abfertigungEhegatte ⟨2026, 1, 1⟩ .nein true true 24 200000 = .keiner ∧
    abfertigungEhegatte ⟨2002, 12, 31⟩ .nein false true 24 200000 = .offen ∧
    abfertigungWaise ⟨2026, 1, 1⟩ .nein true false false 800000 = .betrag 160000 ∧ abfertigungWaise ⟨2026, 1, 1⟩ .nein false true true 800000 = .betrag 400000 ∧
    abfertigungWaise ⟨2026, 1, 1⟩ .nein false false true 800000 = .keiner ∧ abfertigungWaise ⟨2026, 1, 1⟩ .offen true false true 800000 = .offen ∧
    abfertigungWaise ⟨2026, 1, 1⟩ .ja true false true 800000 = .keiner ∧
    abfertigungWaise ⟨2002, 12, 31⟩ .nein true false false 800000 = .offen := by
  decide

/-- § 18 Abs 1 bis 5: Beispiele. Ein Antrag genau sechs Monate nach dem Tod ist rechtzeitig. -/
theorem frueherer_beispiele :
    fruehererAnspruch true ⟨2020, 5, 1⟩ ⟨2021, 5, 1⟩ false .ja = .ja ∧
    fruehererAnspruch false ⟨2000, 5, 1⟩ ⟨2010, 5, 1⟩ true .ja = .ja ∧
    fruehererAnspruch false ⟨2000, 5, 1⟩ ⟨2010, 4, 30⟩ true .ja = .offen ∧
    fruehererAnspruch false ⟨2000, 5, 1⟩ ⟨2010, 4, 29⟩ true .ja = .nein ∧
    fruehererAnspruch false ⟨2000, 5, 1⟩ ⟨2012, 1, 1⟩ false .ja = .nein ∧
    fruehererAnspruch true ⟨2020, 5, 1⟩ ⟨2023, 5, 1⟩ false .nein = .nein ∧
    fruehererAnspruch true ⟨2020, 5, 1⟩ ⟨2023, 5, 1⟩ false .offen = .offen ∧
    beginn18 ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = some ⟨2026, 4, 1⟩ ∧
    beginn18 ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = some ⟨2026, 10, 1⟩ ∧
    beginn18 ⟨2026, 3, 10⟩ ⟨2026, 10, 1⟩ = some ⟨2026, 10, 1⟩ ∧
    beginn18 ⟨2013, 7, 31⟩ ⟨2013, 8, 30⟩ = none ∧
    fruehererBezug ⟨2026, 1, 1⟩ 90000 50000 false ⟨2000, 1, 1⟩ ⟨2020, 1, 1⟩ true = some 50000 ∧
    fruehererBezug ⟨2026, 1, 1⟩ 90000 50000 true ⟨2000, 1, 1⟩ ⟨2015, 1, 1⟩ true = some 90000 ∧
    fruehererBezug ⟨2026, 1, 1⟩ 90000 50000 true ⟨2000, 1, 1⟩ ⟨2014, 12, 31⟩ true = none ∧
    fruehererBezug ⟨2026, 1, 1⟩ 90000 50000 true ⟨2000, 1, 1⟩ ⟨2014, 12, 30⟩ true = some 50000 ∧
    fruehererBezug ⟨2026, 1, 1⟩ 90000 50000 true ⟨2000, 1, 1⟩ ⟨2015, 1, 1⟩ false = some 50000 ∧
    fruehererBezug ⟨2013, 7, 31⟩ 90000 50000 false ⟨2000, 1, 1⟩ ⟨2010, 1, 1⟩ true = none ∧
    gekuerzt (grenze18 200000) [80000, 80000] = [60000, 60000] ∧ gekuerzt (grenze18 200000) [50000, 60000] = [50000, 60000] := by
  decide

/-- § 18 Abs 2: Fällt das Ende der sechs Monate auf einen Samstag, ist am Montag offen, ob der Antrag rechtzeitig ist.
10. April 2026 plus sechs Monate ist Samstag, der 10. Oktober 2026. -/
theorem beginn_am_wochenende :
    beginn18 ⟨2026, 4, 10⟩ ⟨2026, 10, 12⟩ = none ∧ beginn18 ⟨2026, 4, 10⟩ ⟨2026, 10, 10⟩ = some ⟨2026, 5, 1⟩ ∧
    beginn18 ⟨2026, 4, 10⟩ ⟨2026, 10, 13⟩ = some ⟨2026, 11, 1⟩ := by decide

/-- § 18 Abs 2, Frühjahr 2020: Tod am 10. November 2019, sechs Monate bis 10. Mai 2020. Ein Antrag bis zum Fristende ist sicher
rechtzeitig, bis zum um die 40 Tage verlängerten Ende (Freitag, 19. Juni 2020) offen, danach sicher zu spät; ein Antrag vor dem
Tod ist unmöglich. -/
theorem beginn_fruehjahr_2020 :
    beginn18 ⟨2019, 11, 10⟩ ⟨2020, 5, 8⟩ = some ⟨2019, 12, 1⟩ ∧ beginn18 ⟨2019, 11, 10⟩ ⟨2020, 5, 12⟩ = none ∧
    beginn18 ⟨2019, 11, 10⟩ ⟨2020, 6, 19⟩ = none ∧ beginn18 ⟨2019, 11, 10⟩ ⟨2020, 6, 22⟩ = some ⟨2020, 7, 1⟩ ∧
    beginn18 ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = none := by decide +kernel

/-- § 18 Abs 2 in der Fassung seit 1. August 2013. -/
example : beginn18 ⟨2013, 8, 1⟩ ⟨2013, 8, 1⟩ = some ⟨2013, 9, 1⟩ ∧ beginn18 ⟨2013, 7, 31⟩ ⟨2013, 8, 1⟩ = none := by decide +kernel

/-- §§ 19 und 20: Beispiele. -/
theorem zurechnung_abfindung_wiederaufleben :
    zurechnung19 true 54 false = true ∧ zurechnung19 true 53 false = false ∧ zurechnung19 true 1 true = true ∧
    zurechnung19 false 120 true = false ∧ abfindung 100000 = 7000000 ∧
    wiederaufleben .tod ⟨2022, 3, 1⟩ ⟨2025, 6, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    wiederaufleben (.scheidung false) ⟨2022, 3, 1⟩ ⟨2028, 8, 15⟩ = some ⟨2028, 8, 15⟩ ∧
    wiederaufleben (.scheidung true) ⟨2022, 3, 1⟩ ⟨2028, 8, 15⟩ = none ∧
    wiederaufleben (.nichtig false) ⟨2022, 3, 1⟩ ⟨2028, 8, 15⟩ = none ∧
    wiederaufleben (.nichtig true) ⟨2022, 3, 1⟩ ⟨2028, 8, 15⟩ = some ⟨2028, 8, 15⟩ := by decide

end AustrianLawLean.BBPG.Hinterbliebene

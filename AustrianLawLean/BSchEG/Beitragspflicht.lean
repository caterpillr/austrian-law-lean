import AustrianLawLean.BSchEG.Geltung
import AustrianLawLean.BSchEG.Rueckerstattung

/-!
# Bauarbeiter-Schlechtwetterentschädigung: Sozialversicherung während des Ausfalls und Beitrag (§§ 7, 12 BSchEG 1957)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026 (abgefragt am 24. 12. 2026), CC BY 4.0.
Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG 1957), BGBl. Nr. 129/1957, Gesetzesnummer `10008167`:
§ 7 (`NOR40028071`, ab 1. 5. 1996), § 12 (`NOR40279686`, ab 1. 8. 2026). Zum Vergleich gelesen: § 12 in `NOR40263571` (Stand
29. 7. 2026) und `NOR40232213` (Stand 31. 10. 2024). Allgemeines Sozialversicherungsgesetz (ASVG), Gesetzesnummer `10008147`,
§ 54 (`NOR40174282`).

Zitate:
* **§ 7 Abs 1 und 2 BSchEG:** „In der durch Schlechtwetter ausfallenden Arbeitszeit sind die Arbeitnehmer in der gesetzlichen
  Krankenversicherung mit dem Entgelt, das ihnen bei Vollarbeit (§ 6 Abs. 1) gebührt hätte, in den übrigen Zweigen der
  Sozialversicherung mit dem tatsächlich erzielten Entgelt versichert zu halten.“ „(2) Den Krankenversicherungsbeitrag für den
  Differenzbetrag zwischen dem bei Vollarbeit gebührenden Arbeitsentgelt und dem tatsächlich erzielten Entgelt trägt der Arbeitgeber
  allein.“
* **§ 6 Abs 2 Satz 2 BSchEG:** „Sie gilt als Entgelt.“
* **§ 12 Abs 2 BSchEG:** „Der Schlechtwetterentschädigungsbeitrag beträgt 1,4% des Arbeitsverdienstes“, „bei Berechnung des
  Schlechtwetterentschädigungsbeitrages nach Kalendermonaten ist der Berechnung das 30fache des zu berücksichtigenden täglichen
  Arbeitsverdienstes zugrunde zu legen“, „Der Schlechtwetterentschädigungsbeitrag ist vom Arbeitgeber und vom Arbeitnehmer zu gleichen
  Teilen zu tragen.“
* **§ 12 Abs 4 BSchEG:** „Der Schlechtwetterentschädigungsbeitrag ist für alle Arbeitnehmer zu leisten, die in den unter den
  Geltungsbereich dieses Bundesgesetzes fallenden Betrieben (§ 1 Abs. 1 und 2) beschäftigt sind und weder unter die
  Ausnahmebestimmung des § 2 noch unter die Sonderregelung des § 4 Abs. 4 (Auslandsbaustellen) fallen.“
* **§ 12 Abs 6 Satz 1 BSchEG:** „so erhöht oder vermindert sich der Schlechtwetterentschädigungsbeitrag im notwendigen Ausmaß“
* **§ 54 Abs 1 ASVG:** „hiebei sind die in einem Kalenderjahr fällig werdenden Sonderzahlungen bis zum 60fachen Betrag der für die
  betreffende Versicherung in Betracht kommenden Höchstbeitragsgrundlage (§ 45 Abs. 1) unter Bedachtnahme auf § 45 Abs. 2 zu
  berücksichtigen.“

## Geltungsbeginn

§ 7 gilt in dieser Fassung seit 1. 5. 1996. Für den Beitrag rechnet das Modell ab 1. 11. 2024 (§ 19 Abs 18: § 12 Abs 4 und 5 in der
geltenden Überlasser-Fassung); für frühere Tage `none`, weil § 12 Abs 4 damals auf andere Überlassene verwies.

## Rechtsprechung

Abfrage `ris.py judikatur "BArbSchlwEntschG" --gericht Vwgh --text` (24. 12. 2026).
* **VwGH 28. 10. 2009, 2008/15/0279** (ECLI:AT:VWGH:2009:2008150279.X01): »Eine Beitragspflicht der Dienstnehmer wird in dieser Gesetzesstelle nicht angeordnet.« Der Differenzbetrag ist eine weitere Beitragsgrundlage der Krankenversicherung, deren Beitrag der Arbeitgeber allein trägt (dazu ausgewiesen `dienstnehmer_nur_vom_tatsaechlichen`).
* **VwGH 18. 9. 2012, 2012/11/0101** (ECLI:AT:VWGH:2012:2012110101.X01): Für die Beitragspflicht kommt es nicht auf die Tätigkeit der
  Arbeitnehmer an und nicht darauf, ob sie dem Schlechtwetter ausgesetzt sind, sondern auf den Betrieb nach § 1. `beitragspflichtig`
  hat deshalb keine solche Eingabe.
* **VwGH 2. 12. 1981, 81/01/0178** (ECLI:AT:VWGH:1981:1981010178.X01), zu § 12 Abs 4 und § 8 Abs 1 in der Fassung 1977: »Die Regelung im Bauarbeiter-Schlechtwetterentschädigungsgesetz ist nicht auf Arbeitnehmer beschränkt, die auf Baustellen im Inland eingesetzt werden.« Er erging zu einer früheren Fassung.
* **VwGH 17. 10. 1995, 95/08/0071** (ECLI:AT:VWGH:1995:1995080071.X02): »Anknüpfungspunkt für den Geltungsbereich des BArbSchlwEntschG ist das Unternehmen als Dienstgeber, nicht jedoch der Ort der Arbeitsleistung«.

## Befunde

* **Ein Regentag kostet den Arbeitnehmer keinen zusätzlichen Krankenversicherungsbeitrag** (`kv_gesamt_wie_vollarbeit`): Die Krankenversicherung läuft auf dem vollen Entgelt weiter; den Teil über dem tatsächlich Erzielten
  zahlt der Arbeitgeber allein, und zusammen ergibt sich der Beitrag der Vollarbeit.
* **Sonderzahlungen zählen nur bis zum 60fachen der Höchstbeitragsgrundlage im Jahr** (`sonderzahlung_hoechstens`).

## Lesarten

* **Entschädigung als Entgelt:** Das tatsächlich erzielte Entgelt enthält die Schlechtwetterentschädigung (§ 6 Abs 2 Satz 2).
* **Höchstbeitragsgrundlage in § 7:** Die Vergleichsbeträge gehen ohne Deckel ein; wie die Höchstbeitragsgrundlage auf den
  Differenzbetrag wirkt, regelt § 7 nicht.

* **Auslandsbaustellen bei Eigenregie und Überlassern:** § 12 Abs 4 Satz 1 nimmt sie aus, die Sätze 2 und 3 wiederholen das nicht;
  das Ergebnis ist `offen`. Die Entscheidungen 81/01/0178 und 95/08/0071 (zum Ort der Arbeit) sprechen dafür, dass der Ort allein nicht
  entscheidet; sie ergingen zu früheren Fassungen.
* **§ 19 Abs 19 Satz 4 und 5** gilt nur für Betriebe, die unter § 40 Abs 52 BUAG fallen: Nur für sie wirkt `buag` (`buag_ohne_wirkung`).

## Nicht modelliert

* § 7 Abs 1 Satz 2 außer als Grundlage (Höhe des Wohnbauförderungsbeitrags und der Arbeiterkammerumlage).
* § 12 Abs 1 (Aufwand), Abs 3 (13 Mio. Euro aus der Arbeitsmarktpolitik und ihre Valorisierung), Abs 5 (Einhebung, Verfahren,
  Vergütung), Abs 6 Satz 2 und 3 (Verordnung, Anhörung), Abs 7 und 8 (Veranlagung).
* Die Ausnahme der auftragsbezogenen Ergänzungsarbeiten (§ 1 Abs 6 Satz 3) in der Beitragspflicht: `Fall` hat dafür keine Eingabe;
  für die einzelne Arbeit siehe `BSchEG.Geltung.arbeitErfasst`.
* Die Höchstbeitragsgrundlage selbst: Eingabe (`ASVG.Beitragsgrundlage`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 12 Abs 2, 4, 6 BSchEG 1957 | `kv_gesamt_wie_vollarbeit`, `sonderzahlung_hoechstens`, `beitragspflicht_grenze`

namespace AustrianLawLean.BSchEG.Beitragspflicht

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung (und nicht ofBool)

/-! ## Sozialversicherung während des Ausfalls (§ 7) -/

/-- Entgelt eines Zeitraums mit Ausfall in Cent: `voll` bei Vollarbeit, `arbeit` für geleistete Arbeit, `entschaedigung` die
    Schlechtwetterentschädigung. -/
structure Entgelt where
  voll : Nat
  arbeit : Nat
  entschaedigung : Nat

/-- Das tatsächlich erzielte Entgelt: Die Entschädigung gilt als Entgelt (§ 6 Abs 2 Satz 2). -/
def Entgelt.tatsaechlich (e : Entgelt) : Nat := e.arbeit + e.entschaedigung

/-- § 7 Abs 1: Beitragsgrundlage der Krankenversicherung. -/
def kvGrundlage (e : Entgelt) : Nat := e.voll

/-- § 7 Abs 1: Grundlage der übrigen Zweige, des Wohnbauförderungsbeitrags und der Arbeiterkammerumlage. -/
def uebrigeGrundlage (e : Entgelt) : Nat := e.tatsaechlich

/-- § 7 Abs 2: Anteil des Arbeitnehmers am Krankenversicherungsbeitrag bei einem Dienstnehmersatz `dn` in Zehntausendsteln; Ergebnis
    in Zehntausendstelcent. Er bemisst sich nur vom tatsächlich erzielten Entgelt. -/
def kvDienstnehmer (dn : Nat) (e : Entgelt) : Nat := dn * e.tatsaechlich

/-- § 7 Abs 2: Anteil des Arbeitgebers: sein Satz `dg` vom tatsächlich erzielten Entgelt und der ganze Beitrag (`dn + dg`) vom
    Differenzbetrag. -/
def kvDienstgeber (dn dg : Nat) (e : Entgelt) : Nat :=
  dg * e.tatsaechlich + (dn + dg) * (e.voll - e.tatsaechlich)

/-- **Satz (§ 7 Abs 1 und 2):** Solange nicht mehr erzielt wird als bei Vollarbeit, ist der Krankenversicherungsbeitrag zusammen so
    hoch wie bei Vollarbeit. -/
theorem kv_gesamt_wie_vollarbeit (dn dg : Nat) (e : Entgelt) (h : e.tatsaechlich ≤ e.voll) :
    kvDienstnehmer dn e + kvDienstgeber dn dg e = (dn + dg) * kvGrundlage e := by
  have hs : e.tatsaechlich + (e.voll - e.tatsaechlich) = e.voll := by omega
  show dn * e.tatsaechlich + (dg * e.tatsaechlich + (dn + dg) * (e.voll - e.tatsaechlich)) = (dn + dg) * e.voll
  rw [← Nat.add_assoc, ← Nat.add_mul, ← Nat.mul_add, hs]

/-- **Satz (ausgewiesen: entfaltet nur die Definition;** zu VwGH 2008/15/0279, ECLI:AT:VWGH:2009:2008150279.X01): Der Anteil des
    Arbeitnehmers hängt nicht davon ab, was bei Vollarbeit gebührt hätte. -/
theorem dienstnehmer_nur_vom_tatsaechlichen (dn v v' a s : Nat) :
    kvDienstnehmer dn ⟨v, a, s⟩ = kvDienstnehmer dn ⟨v', a, s⟩ := rfl

/-- Beispiel: 1 000 Euro bei Vollarbeit, 700 Euro Arbeit und 180 Euro Entschädigung. -/
def musterEntgelt : Entgelt := ⟨100000, 70000, 18000⟩

theorem muster_grundlagen :
    kvGrundlage musterEntgelt = 100000 ∧ uebrigeGrundlage musterEntgelt = 88000 ∧
    kvDienstnehmer 387 musterEntgelt = 387 * 88000 ∧
    kvDienstgeber 387 378 musterEntgelt = 378 * 88000 + 765 * 12000 := by decide

example : kvDienstnehmer 387 musterEntgelt + kvDienstgeber 387 378 musterEntgelt = 765 * 100000 :=
  kv_gesamt_wie_vollarbeit 387 378 musterEntgelt (by decide)

example : kvDienstnehmer 387 ⟨100000, 70000, 18000⟩ = kvDienstnehmer 387 ⟨200000, 70000, 18000⟩ :=
  dienstnehmer_nur_vom_tatsaechlichen _ _ _ _ _

/-! ## Höhe des Beitrags (§ 12 Abs 2) -/

/-- § 12 Abs 2 Satz 1: Zu berücksichtigender Verdienst bei Berechnung nach Kalendermonaten: das 30fache des zu berücksichtigenden
    täglichen Arbeitsverdienstes, in Cent. -/
def monatsGrundlage (verdienstTag hoechstTag : Nat) : Nat := 30 * Hoehe.beitragsgrundlage verdienstTag hoechstTag

/-- § 12 Abs 2 Satz 2, § 54 Abs 1 ASVG: Von einer Sonderzahlung `neu` noch zu berücksichtigen, wenn im Kalenderjahr schon `bisher`
    Cent an Sonderzahlungen berücksichtigt wurden. -/
def sonderzahlung (hoechstTag bisher neu : Nat) : Nat := min neu (60 * hoechstTag - bisher)

/-- **Satz (Jahresdeckel):** Nie mehr als das 60fache der Höchstbeitragsgrundlage im Jahr. -/
theorem sonderzahlung_hoechstens (h bisher neu : Nat) (hb : bisher ≤ 60 * h) :
    bisher + sonderzahlung h bisher neu ≤ 60 * h := by
  unfold sonderzahlung; omega

example : sonderzahlung 23100 0 250000 = 250000 ∧ sonderzahlung 23100 1386000 1 = 0 ∧ sonderzahlung 23100 1385999 5 = 1 := by decide
example : (1385999 : Nat) + sonderzahlung 23100 1385999 5 ≤ 60 * 23100 := sonderzahlung_hoechstens _ _ _ (by decide)

/-- § 12 Abs 2: Anteil je Seite (Arbeitgeber und Arbeitnehmer zu gleichen Teilen) bei Satz `satz` in Tausendsteln auf der Grundlage
    `grundlage` Cent; Ergebnis in Cent (`satz * grundlage` geteilt durch 2000). -/
def anteilJeSeite (satz grundlage : Nat) : Rat := (satz * grundlage : Nat) / 2000

theorem anteile_zusammen (satz g : Nat) : anteilJeSeite satz g + anteilJeSeite satz g = (satz * g : Nat) / 1000 := by
  unfold anteilJeSeite
  grind

example : anteilJeSeite Hoehe.satzGesetz 100000 = 700 := by decide +kernel
example : monatsGrundlage 30000 23100 = 693000 ∧ monatsGrundlage 10000 23100 = 300000 := by decide

/-! ## Wer den Beitrag schuldet (§ 12 Abs 4) -/

/-- Grundlage der Beitragspflicht nach § 12 Abs 4. -/
inductive Beschaeftigung where
  /-- Satz 1: Betrieb nach § 1 Abs 1 und 2; `art` die Betriebsart. -/
  | betrieb (art : Anspruch.Betriebsart)
  /-- Satz 2: Eigenregiearbeiten einer öffentlich-rechtlichen Körperschaft; `arbeiter`: als Arbeiter verwendet. -/
  | eigenregie (art : Anspruch.Betriebsart) (gueterwegMitEigenenKraeften arbeiter : Bool)
  /-- Satz 3: Überlasser für nach § 1 Abs 5 einbezogene Arbeitnehmer. -/
  | ueberlassung (anKatalogbetrieb : Bool)

/-- Ein Fall. `ausgenommen` ist die Ausnahme des § 2, `buag` ob das BUAG für den Zeitraum noch gilt (§ 19 Abs 19; wirkt nur bei
    Betrieben nach § 40 Abs 52 BUAG). -/
structure Fall where
  beschaeftigung : Beschaeftigung
  ausgenommen : Wertung
  auslandsbaustelle : Bool
  /-- `none`: keine Gewerbeberechtigung Metalltechnik; sonst, was der Betrieb montiert (§ 1 Abs 6 und 7). -/
  metalltechnik : Option Geltung.Montage
  /-- Betrieb, der unter § 40 Abs 52 BUAG fällt (§ 19 Abs 19 Satz 4 und 5). -/
  nach40Abs52 : Wertung
  buag : Wertung

/-- § 12 Abs 4 Satz 1 bis 3: Die erfasste Beschäftigung. Ein Betrieb außerhalb des Katalogs bleibt `offen` (§ 1 Abs 4). -/
def Beschaeftigung.erfasst : Beschaeftigung → Wertung
  | .betrieb art => if Anspruch.imKatalog art then .ja else .offen
  | .eigenregie art g arbeiter => ofBool (Geltung.eigenregieNachKatalog art g && arbeiter)
  | .ueberlassung an => ofBool an

/-- § 12 Abs 4 Satz 1: Die Ausnahme der Auslandsbaustellen. Für die Sätze 2 und 3 (Eigenregie, Überlasser) wiederholt der Text sie
    nicht; dort bleibt eine Auslandsbaustelle `offen` (**Lesart**). -/
def Fall.inland (f : Fall) : Wertung :=
  if !f.auslandsbaustelle then .ja
  else match f.beschaeftigung with
    | .betrieb _ => .nein
    | _ => .offen

/-- § 1 Abs 6 und 7 ab 30. 7. 2026: Ein Betrieb mit Gewerbeberechtigung Metalltechnik ist ausgenommen. Nennt Abs 7 seine Montage oder
    lässt er sie offen, bleibt die Beitragspflicht `offen` (**Lesart:** Ob Abs 7 nur die Montage oder den ganzen Betrieb zurückholt,
    sagt der Text nicht). Nur für die Betriebe des § 12 Abs 4 Satz 1. Fällt der Betrieb unter § 40 Abs 52 BUAG (oder ist das offen),
    bleibt es `offen`: § 19 Abs 19 Satz 5 nimmt den Beitrag erst für Zeiträume, in denen das BUAG nicht mehr gilt (**Lesart**). -/
def Fall.ohneMetallausnahme (stichtag : Datum) (f : Fall) : Wertung :=
  if stichtag.lt ⟨2026, 7, 30⟩ then .ja
  else match f.beschaeftigung, f.metalltechnik with
    | .betrieb _, some m => if Geltung.abs7 m == .nein && f.nach40Abs52 == .nein then .nein else .offen
    | _, _ => .ja

/-- § 19 Abs 19 Satz 4 und 5: Die Wirkung des `buag`-Felds. Sie trifft nur Betriebe nach § 40 Abs 52 BUAG; ist offen, ob ein Betrieb
    darunter fällt, und gilt das BUAG nicht, bleibt es offen. -/
def Fall.buagWirkt (f : Fall) : Wertung :=
  match f.nach40Abs52 with
  | .nein => .ja
  | .ja => f.buag
  | .offen => if f.buag == .ja then .ja else .offen

/-- § 12 Abs 4 und § 19 Abs 19 Satz 5: Ist der Beitrag zu leisten? `none` vor dem 1. 11. 2024. -/
def beitragspflichtig (stichtag : Datum) (f : Fall) : Option Wertung :=
  if stichtag.lt ⟨2024, 11, 1⟩ then none
  else some (und (und (und f.beschaeftigung.erfasst (nicht f.ausgenommen)) (und f.inland f.buagWirkt)) (f.ohneMetallausnahme stichtag))

/-- **Satz (ohne § 40 Abs 52 ist `buag` ohne Wirkung):** Fällt der Betrieb nicht unter § 40 Abs 52 BUAG, hängt die Beitragspflicht
    nicht davon ab, ob das BUAG gilt. -/
theorem buag_ohne_wirkung (t : Datum) (f : Fall) (b b' : Wertung) (h : f.nach40Abs52 = .nein) :
    beitragspflichtig t { f with buag := b } = beitragspflichtig t { f with buag := b' } := by
  unfold beitragspflichtig Fall.buagWirkt Fall.ohneMetallausnahme Fall.inland
  simp [h]

/-- Muster: Dachdeckerbetrieb, nicht ausgenommen, Baustelle im Inland, BUAG gilt. -/
def musterFall : Fall :=
  { beschaeftigung := .betrieb .dachdecker, ausgenommen := .nein, auslandsbaustelle := false, metalltechnik := none,
    nach40Abs52 := .nein, buag := .ja }

/-- Die Beitragspflicht an ihren Grenzen. -/
theorem beitragspflicht_grenze :
    beitragspflichtig ⟨2024, 10, 31⟩ musterFall = none ∧ beitragspflichtig ⟨2024, 11, 1⟩ musterFall = some .ja ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with auslandsbaustelle := true } = some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with ausgenommen := .ja } = some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with ausgenommen := .offen } = some .offen ∧
    beitragspflichtig ⟨2027, 1, 9⟩ { musterFall with nach40Abs52 := .ja, buag := Rueckerstattung.buagGiltNoch .ja (some ⟨2026, 10, 1⟩) 2027 } =
      some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .betrieb .sonstige } = some .offen ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .eigenregie .strassenbau false true } = some .ja ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .eigenregie .strassenbau false false } = some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .eigenregie .strassenbau true true } = some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .ueberlassung false } = some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .ueberlassung true, auslandsbaustelle := true } = some .offen ∧
    beitragspflichtig ⟨2026, 7, 29⟩ { musterFall with metalltechnik := some .sonstige } = some .ja ∧
    beitragspflichtig ⟨2026, 7, 30⟩ { musterFall with metalltechnik := some .sonstige } = some .nein ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with metalltechnik := some .holzelemente } = some .offen ∧
    beitragspflichtig ⟨2026, 9, 1⟩ { musterFall with metalltechnik := some .sonstige, nach40Abs52 := .ja } = some .offen ∧
    beitragspflichtig ⟨2027, 1, 9⟩ { musterFall with metalltechnik := some .sonstige, nach40Abs52 := .ja, buag := .nein } =
      some .nein := by decide

/-- `buag` an seinen Grenzen: Ohne § 40 Abs 52 ändert es nichts, auch bei Eigenregie und Überlassern; ist § 40 Abs 52 offen, wirkt es
    höchstens als offen. -/
example : beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with buag := .nein } = some .ja ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .eigenregie .strassenbau false true, buag := .nein } = some .ja ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with beschaeftigung := .ueberlassung true, buag := .nein } = some .ja ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with nach40Abs52 := .offen, buag := .nein } = some .offen ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with nach40Abs52 := .offen } = some .ja ∧
    beitragspflichtig ⟨2026, 12, 9⟩ { musterFall with nach40Abs52 := .ja, buag := .nein } = some .nein := by decide

/-! ## Änderung des Beitragssatzes (§ 12 Abs 6) -/

/-- Richtung der Anpassung. -/
inductive Anpassung where
  | erhoehen
  | vermindern
  | keine
  deriving DecidableEq, Repr

/-- § 12 Abs 6 Satz 1: Vergleich der Eingänge an Beiträgen samt Überschüssen früherer Jahre (`mittel`) mit dem voraussichtlichen
    Aufwand (`aufwand`) für die folgenden zwei Jahre. Das Ausmaß und den Zeitpunkt bestimmt die Verordnung. -/
def anpassung (mittel aufwand : Nat) : Anpassung :=
  if mittel < aufwand then .erhoehen else if aufwand < mittel then .vermindern else .keine

example : anpassung 9 10 = .erhoehen ∧ anpassung 11 10 = .vermindern ∧ anpassung 10 10 = .keine := by decide

end AustrianLawLean.BSchEG.Beitragspflicht

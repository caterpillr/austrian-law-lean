import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeindebedienstetengesetz 1971 (Burgenland): Definitivstellung und Grundausbildung (§§ 8 und 11)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10000095` (Landesrecht Burgenland). Fassung (RIS, Abruf 31. Dezember 2026):
* § 8 (`LBG40008398`, seit 1. Jänner 2007). Der Wortlaut ist gegenüber der Fassung vom 1. Juni 2006 gleich, nur die Anrede ist gegendert.
* § 11 Abs 2 und 5 (`LBG40018513`, seit 1. Jänner 2017). Abs 2 und 5 lauten gleich in der Fassung vom 1. Jänner 2015 bis 31. Dezember 2016.
  Vor 2015 hatte § 11 eine andere Gliederung (Prüfungskommission); dafür antwortet das Modell `offen`.

Zitate: „vier Jahren“ und „auf Ansuchen“ aus § 8; „innerhalb von vier Jahren nach Beginn des Dienstverhältnisses“ aus § 11 Abs 2.

## Geltungsbeginn

Für Dienstverhältnisse, die vor dem 1. Jänner 2015 begonnen haben, antwortet das Modell `none`: die Fassung davor ist nicht gelesen,
und ob sie eine entsprechende Frist kannte, ist offen. § 8 ist seit 2006 unverändert und gilt für alle Dienstverhältnisse, die nach dem Wortlaut erfasst sind.

## Lesarten

* **„sowie“ in § 8:** „… nach vier Jahren sowie nach erfolgreicher Ablegung der Gemeindeverwaltungsdienstprüfung … definitiv.“ Der Text
  verbindet beides nicht eindeutig. `kumulativ` verlangt beides, `alternativ` eines von beiden. Die Lesart ist eine Eingabe.
* **Jahrestag:** Die Frist „innerhalb von vier Jahren“ endet am Jahrestag des Beginns (Lesart; § 32 Abs 2 AVG zählte gleich, aber
  der Anwendungsbereich des AVG für das Dienstrecht ist nicht geprüft). Ob der Jahrestag vollendet ist, wird am Tag selbst bejaht.
* **Zählung der Verlängerung (§ 11 Abs 5):** Die Höchstgrenzen von drei und zwei Jahren werden in Tagen ab dem Beginn gerechnet
  (Kalenderjahre). Ob Zeiten nach Z 1 und Z 2 zusammen bis fünf Jahre oder gemeinsam bis drei Jahre zählen (Z 1 lit b, „wobei Zeiten nach
  Z 2 bis zu zwei Jahren berücksichtigt werden dürfen“), ist nicht entschieden; `Zusammentreffen` ist eine Eingabe. Der Aufbau spricht
  für `gemeinsam`: lit b steht unter Z 1, also unter der Obergrenze von drei Jahren. `additiv` ist nur als Vergleich gedacht.
* **Verschiebung und Folge:** Der Text nennt keine Folge einer verspäteteten Grundausbildung und sagt nicht, ob ein Fristende auf einen
  Samstag, Sonntag oder Feiertag verschoben wird. Nach dem rechnerischen Ende antwortet das Modell daher `offen`, nie `nein`.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS (Verwaltungsgerichtshof und Landesverwaltungsgericht, je Norm `GdBedG Bgld 1971 § 8` bzw. `§ 11`;
Wortsuche zur Definitivstellung und zur Grundausbildung, Justiz): kein Treffer. Keine Entscheidung zu § 8 oder § 11 gefunden.

## Befunde

* **Die Lesart von „sowie“ ändert das Ergebnis** (`bgld_lesarten_unterscheiden_bei_pruefung_frueh`): Wer die Prüfung nach zwei Jahren
  besteht, ist unter `kumulativ` erst nach vier Jahren definitiv, unter `alternativ` schon mit der Prüfung. Der Text entscheidet das nicht.
* **Ohne Ansuchen wird nichts definitiv** (`bgld_ohne_ansuchen`): Das gilt unabhängig von Dienstzeit und Prüfung.
* **Die Verlängerung kann die Frist auf sieben Jahre bringen** (`bgld_frist_verlaengert_gedeckelt`): Mit Zeiten von mehr als drei Jahren nach Z 1
  endet die Grundausbildung bei einem Beginn am 1. September 2020 am 1. September 2027.
* **Eine Antwort „nein“ gibt es nicht** (`bgld_rechtzeitig_nie_nein`): Das Gesetz knüpft an die Verspätung keine Folge, daher ist sie nur `offen`.

## Nicht modelliert

* § 8 und § 11 Abs 3: Die Grundausbildungsverordnung Gemeinden (GAusbV-Gem, LGBl. Nr. 54/2016) regelt Inhalt und Prüfung; kein Datum.
* § 11 Abs 1 und 4: Verweis auf LBDG 1997 und Fürsorgepflicht des Dienstgebers; keine Frist im Modell.
* § 11 Abs 5 Z 1 lit a: Zeiten sind Eingaben in Tagen; das Modell prüft nicht, ob sie unter das MSchG oder das Bgld. MVKG fallen.
* § 11 Abs 5 Z 2 lit b: Karenz nach § 92 LBDG 1997 ist ebenfalls nur als Zahl von Tagen eingegeben.
-/
-- Modultabelle: §§ 8, 11 GBedG Bgld (Definitivstellung, Grundausbildung) | `bgld_frist_vier_jahre`, `bgld_frist_verlaengert_gedeckelt`, `bgld_lesarten_unterscheiden_bei_pruefung_frueh`

namespace AustrianLawLean.BgldGBedG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Lesart des Wortes „sowie“ in § 8: `kumulativ` heißt, dass nach vier Jahren und nach erfolgreicher Prüfung verlangt wird;
`alternativ`, dass eines von beiden genügt. Der Text entscheidet es nicht (Kopf, Lesarten); die Lesart ist eine Eingabe.
@key 10000095/p8@LBG40008398 -/
inductive Lesart where
  | kumulativ
  | alternativ
  deriving DecidableEq, Repr

/-- Die vier Jahre des § 8 sind verstrichen, wenn der vierte Jahrestag des Beginns nicht nach dem Stichtag liegt.
@key 10000095/p8@LBG40008398 -/
def vierJahreVerstrichen (beginn stichtag : Datum) : Bool :=
  Datum.le (beginn.plusJahre 4) stichtag

/-- Definitivstellung nach § 8 Satz 1: Das Dienstverhältnis wird auf Ansuchen nach vier Jahren sowie nach erfolgreicher Ablegung der
Gemeindeverwaltungsdienstprüfung definitiv. Ohne Ansuchen nicht. Die Tatsachen (Ansuchen, Ablauf der Jahre, Prüfung) sind Eingaben.
@key 10000095/p8@LBG40008398 -/
def definitiv (lesart : Lesart) (ansuchen vierJahre pruefung : Bool) : Bool :=
  ansuchen && (match lesart with
    | .kumulativ => vierJahre && pruefung
    | .alternativ => vierJahre || pruefung)

/-- Lesart, wie die Verlängerung nach § 11 Abs 5 zusammentrifft (Kopf, Lesarten). `additiv`: Z 1 bis zu drei Jahre und Z 2 bis zu zwei Jahre
zählen je für sich. `gemeinsam`: Treffen Zeiten nach Z 1 lit a und Z 2 zusammen, ist die Verlängerung insgesamt auf drei Jahre begrenzt.
@key 10000095/p11@LBG40018513/abs5 -/
inductive Zusammentreffen where
  | additiv
  | gemeinsam
  deriving DecidableEq, Repr

/-- Tage, um die sich die Frist des § 11 Abs 2 nach Abs 5 verlängert. `z1` sind Zeiten nach Z 1 (Beschäftigungsverbot nach den §§ 3 bis 5
MSchG oder den §§ 4 bis 7 Bgld. MVKG, Karenz nach dem Bgld. MVKG), `z2` Zeiten nach Z 2 (Präsenz-, Ausbildungs- oder Zivildienst,
Karenz nach § 92 LBDG 1997), beide in Tagen. Die Höchstgrenzen sind die Tage bis zum dritten bzw. zweiten Jahrestag des Beginns.
@key 10000095/p11@LBG40018513/abs5 -/
def verlaengerungTage (beginn : Datum) (z1 z2 : Nat) (lesart : Zusammentreffen) : Nat :=
  let kappe3 := Datum.toTag (beginn.plusJahre 3) - Datum.toTag beginn
  let kappe2 := Datum.toTag (beginn.plusJahre 2) - Datum.toTag beginn
  let a := min z1 kappe3
  let b := min z2 kappe2
  match lesart with
  | .additiv => a + b
  | .gemeinsam => if a > 0 && b > 0 then min (a + b) kappe3 else a + b

/-- Letzter Tag der Grundausbildung nach § 11 Abs 2 (vier Jahre nach Beginn des Dienstverhältnisses, Jahrestag als letzter Tag), verlängert
um die Zeiten nach Abs 5. `none` vor dem 1. Jänner 2015: diese Fassung ist nicht gelesen.
@key 10000095/p11@LBG40018513/abs2
@key 10000095/p11@LBG40018513/abs5
@nicht-modelliert 10000095/p11@LBG40018513/abs1: Verweis auf die dienstliche Ausbildung nach dem LBDG 1997; keine Frist.
@nicht-modelliert 10000095/p11@LBG40018513/abs3: Grundausbildungsverordnung Gemeinden; kein Datum im Modell.
@nicht-modelliert 10000095/p11@LBG40018513/abs4: Fürsorgepflicht des Dienstgebers; keine Rechenregel. -/
def grundausbildungsFrist (beginn : Datum) (z1 z2 : Nat) (lesart : Zusammentreffen) : Option Datum :=
  if Datum.lt beginn ⟨2015, 1, 1⟩ then none
  else some (Datum.plusTage (beginn.plusJahre 4) (verlaengerungTage beginn z1 z2 lesart))

/-- Ist die Grundausbildung rechtzeitig abgeschlossen? `ja` bis zum letzten Tag der Frist. Danach und vor 2015 `offen`: der Text nennt
keine Folge einer Verspätung, und die Verschiebung eines Fristendes ist nicht gelesen (Kopf, Lesarten). Nie `nein`.
@key 10000095/p11@LBG40018513/abs2 -/
def rechtzeitig (beginn abschluss : Datum) (z1 z2 : Nat) (lesart : Zusammentreffen) : Wertung :=
  match grundausbildungsFrist beginn z1 z2 lesart with
  | none => .offen
  | some frist => if Datum.le abschluss frist then .ja else .offen

/-- Ohne Ansuchen wird nichts definitiv, wie auch immer die übrigen Tatsachen liegen.
@key 10000095/p8@LBG40008398 -/
theorem bgld_ohne_ansuchen (l : Lesart) (v p : Bool) : definitiv l false v p = false := by
  cases l <;> rfl

/-- Beispiel: Prüfung nach zwei Jahren, vier Jahre noch nicht vollendet. Unter `kumulativ` nicht definitiv, unter `alternativ` schon.
Die Lesarten unterscheiden sich genau hier.
@key 10000095/p8@LBG40008398 -/
theorem bgld_lesarten_unterscheiden_bei_pruefung_frueh :
    definitiv .kumulativ true false true = false ∧ definitiv .alternativ true false true = true := by
  decide

/-- Beispiel: Der vierte Jahrestag ist der 1. März 2024. Am Vortag sind die vier Jahre nicht verstrichen, am Jahrestag schon (Lesart).
@key 10000095/p8@LBG40008398 -/
theorem bgld_vierJahre_beispiel :
    vierJahreVerstrichen ⟨2020, 3, 1⟩ ⟨2024, 2, 29⟩ = false ∧ vierJahreVerstrichen ⟨2020, 3, 1⟩ ⟨2024, 3, 1⟩ = true := by
  decide

/-- Beispiel ohne Verlängerung: Beginn 1. September 2020, letzter Tag der Grundausbildung der 1. September 2024.
@key 10000095/p11@LBG40018513/abs2 -/
theorem bgld_frist_vier_jahre : grundausbildungsFrist ⟨2020, 9, 1⟩ 0 0 .additiv = some ⟨2024, 9, 1⟩ := by
  decide +kernel

/-- Beispiel mit Mutterschutz: 400 Tage nach Z 1 verschieben das Fristende um 400 Tage auf den 6. Oktober 2025.
@key 10000095/p11@LBG40018513/abs5 -/
theorem bgld_frist_mutterschutz : grundausbildungsFrist ⟨2020, 9, 1⟩ 400 0 .additiv = some ⟨2025, 10, 6⟩ := by
  decide +kernel

/-- Die Obergrenze des § 11 Abs 5 Z 1 deckelt die Verlängerung: 1.200 Tage nach Z 1 ergeben nur die Tage bis zum dritten Jahrestag
(1.095 Tage), das Fristende ist der 1. September 2027 (vier und drei Jahre).
@key 10000095/p11@LBG40018513/abs5 -/
theorem bgld_frist_verlaengert_gedeckelt :
    grundausbildungsFrist ⟨2020, 9, 1⟩ 1200 0 .additiv = some ⟨2027, 9, 1⟩ := by
  decide +kernel

/-- Die Lesarten der Zusammenrechnung unterscheiden sich, wenn Z 1 und Z 2 zusammentreffen und zusammen über drei Jahre gehen:
1.000 Tage nach Z 1 und 700 nach Z 2 ergeben additiv 1.700 Tage, gemeinsam nur 1.095.
@key 10000095/p11@LBG40018513/abs5 -/
theorem bgld_lesarten_verschieden :
    verlaengerungTage ⟨2020, 9, 1⟩ 1000 700 .additiv = 1700 ∧
      verlaengerungTage ⟨2020, 9, 1⟩ 1000 700 .gemeinsam = 1095 := by
  decide +kernel

/-- Beispiel: Am letzten Tag der Frist ist die Grundausbildung rechtzeitig, am Tag danach `offen`. Vor 2015 `offen`.
@key 10000095/p11@LBG40018513/abs2 -/
theorem bgld_rechtzeitig_beispiele :
    rechtzeitig ⟨2020, 9, 1⟩ ⟨2024, 9, 1⟩ 0 0 .additiv = .ja ∧
      rechtzeitig ⟨2020, 9, 1⟩ ⟨2024, 9, 2⟩ 0 0 .additiv = .offen ∧
      rechtzeitig ⟨2014, 9, 1⟩ ⟨2016, 1, 1⟩ 0 0 .additiv = .offen := by
  decide +kernel

/-- Das Modell sagt nie „nein“: Der Text knüpft an eine verspätete Grundausbildung keine Folge, daher ist die Antwort höchstens `offen`.
@key 10000095/p11@LBG40018513/abs2 -/
theorem bgld_rechtzeitig_nie_nein (beginn abschluss : Datum) (z1 z2 : Nat) (lesart : Zusammentreffen) :
    rechtzeitig beginn abschluss z1 z2 lesart ≠ .nein := by
  unfold rechtzeitig
  cases grundausbildungsFrist beginn z1 z2 lesart with
  | none => simp
  | some frist => by_cases h : Datum.le abschluss frist <;> simp [h]

end AustrianLawLean.BgldGBedG.Dienstverhaeltnis

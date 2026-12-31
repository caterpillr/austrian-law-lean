import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeindebedienstetengesetz 1971 (Burgenland): Definitivstellung und Grundausbildung (§§ 8 und 11)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10000095` (Landesrecht Burgenland). Fassung (RIS, Abruf 31. Dezember 2026):
* § 8 (`LBG40008398`, seit 1. Jänner 2007). Der Wortlaut ist gegenüber der Fassung vom 1. Juni 2006 gleich, nur die Anrede ist gegendert.
* § 11 Abs 2 und 5 (`LBG40018513`, seit 1. Jänner 2017). Abs 2 und 5 lauten gleich in der Fassung vom 1. Jänner 2015 bis 31. Dezember 2016.
  Vor 2015 hatte § 11 eine andere Gliederung (Prüfungskommission); dafür antwortet das Modell `offen`.

Zitate: „vier Jahren“ und „auf Ansuchen“ aus § 8; „innerhalb von vier Jahren nach Beginn des Dienstverhältnisses“ aus § 11 Abs 2.

## Geltungsbeginn

§ 8 ist seit 2006 unverändert. § 11 Abs 2 in der geltenden Fassung gilt seit 1. Jänner 2015; die Fassung davor hatte nur eine Vorschrift zur
Prüfungskommission (§ 11, Fassung bis 31. Dezember 2014, gelesen).

**Keine neuen Beamtenverhältnisse seit 2015.** Gemeinden dürfen seit dem 1. Jänner 2015 kein öffentlich-rechtliches Dienstverhältnis
begründen; ein Bescheid dennoch ist unwirksam (§ 1 Abs 3 Bgld. GemBG 2014, LGBl. Nr. 42/2014; Ausnahme: Magistratsdirektorin oder
Magistratsdirektor der Freistädte, die nicht unter den I. Teil fallen). Ein Beginn ab 2015 ist deshalb unmöglich: `grundausbildungsFrist`
gibt dafür `none`. Für vor 2015 begonnene Verhältnisse rechnet das Modell die Frist des Abs 2 ab dem Beginn, wenn sie nicht vor 2015 endet;
ob die neue Fassung für sie gilt, sagt der Text nicht (Eingabe `gilt`).

Personenkreis: Der I. Teil des Gesetzes (mit §§ 8 und 11) gilt nicht für die Beamtinnen und Beamten der Freistädte Eisenstadt und Rust
(§ 1 Abs 2). Das Modell setzt das als Annahme voraus.

## Lesarten

* **„sowie“ in § 8:** „nach vier Jahren sowie nach erfolgreicher Ablegung“ verlangt beides.
* **Jahrestag:** Die Frist „innerhalb von vier Jahren“ endet am Jahrestag des Beginns (Lesart; § 32 Abs 2 AVG zählte gleich, aber
  der Anwendungsbereich des AVG für das Dienstrecht ist nicht geprüft). Ob der Jahrestag vollendet ist, wird am Tag selbst bejaht.
* **Zählung der Verlängerung (§ 11 Abs 5):** Die Höchstgrenzen von drei und zwei Jahren werden in Tagen ab dem Beginn gerechnet
  (Kalenderjahre). Treffen Zeiten nach Z 1 lit a und Z 2 zusammen, sind es insgesamt höchstens drei Jahre, davon höchstens zwei nach Z 2:
  lit b steht unter Z 1, also unter deren Obergrenze.
* **Folge und Verschiebung:** Der Text nennt keine Folge einer verspäteten Grundausbildung und sagt nicht, ob ein Fristende auf einen
  Samstag, Sonntag oder Feiertag verschoben wird. Zwischen dem rechnerischen Ende und dem Ende nach § 33 Abs 2 AVG antwortet das
  Modell `offen`, danach `nein` (nicht rechtzeitig; eine Rechtsfolge folgt daraus nicht).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS (Verwaltungsgerichtshof und Landesverwaltungsgericht, je Norm `GdBedG Bgld 1971 § 8` bzw. `§ 11`;
Wortsuche zur Definitivstellung und zur Grundausbildung, Justiz): kein Treffer. Keine Entscheidung zu § 8 oder § 11 gefunden.

## Befunde

* **Ohne Ansuchen wird nichts definitiv** (`bgld_ohne_ansuchen`): Das gilt unabhängig von Dienstzeit und Prüfung.
* **Die Verlängerung kann die Frist auf sieben Jahre bringen** (`bgld_frist_verlaengert_gedeckelt`): Mit Zeiten von mehr als drei Jahren nach Z 1
  endet die Grundausbildung bei einem Beginn am 1. September 2013 am 1. September 2020.
* **Nach dem Fristende ist der Abschluss nicht rechtzeitig, wenn die Frist für das Verhältnis gilt** (`bgld_rechtzeitig_beispiele`);
  eine Folge nennt das Gesetz nicht.

## Nicht modelliert

* § 8 und § 11 Abs 3: Die Grundausbildungsverordnung Gemeinden (GAusbV-Gem, LGBl. Nr. 54/2016) regelt Inhalt und Prüfung; kein Datum.
* § 11 Abs 1 und 4: Verweis auf LBDG 1997 und Fürsorgepflicht des Dienstgebers; keine Frist im Modell.
* § 11 Abs 5 Z 1 lit a: Zeiten sind Eingaben in Tagen; das Modell prüft nicht, ob sie unter das MSchG oder das Bgld. MVKG fallen.
* § 11 Abs 5 Z 2 lit b: Karenz nach § 92 LBDG 1997 ist ebenfalls nur als Zahl von Tagen eingegeben.
* § 46a Abs 3: § 154 Bgld. GemBG 2014 ist auf die dienstliche Ausbildung anzuwenden; nicht gelesen.
-/
-- Modultabelle: §§ 8, 11 GBedG Bgld (Definitivstellung, Grundausbildung) | `bgld_frist_vier_jahre`, `bgld_frist_verlaengert_gedeckelt`, `bgld_rechtzeitig_beispiele`

namespace AustrianLawLean.BgldGBedG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Die vier Jahre des § 8 sind verstrichen, wenn der vierte Jahrestag des Beginns nicht nach dem Stichtag liegt.
@key 10000095/p8@LBG40008398 -/
def vierJahreVerstrichen (beginn stichtag : Datum) : Bool :=
  Datum.le (beginn.plusJahre 4) stichtag

/-- Definitivstellung nach § 8: auf Ansuchen, nach vier Jahren und nach erfolgreicher Ablegung der Gemeindeverwaltungsdienstprüfung.
Die Tatsachen sind Eingaben.
@key 10000095/p8@LBG40008398 -/
def definitiv (ansuchen vierJahre pruefung : Bool) : Bool :=
  ansuchen && vierJahre && pruefung

/-- Tage, um die sich die Frist des § 11 Abs 2 nach Abs 5 verlängert. `z1` sind Zeiten nach Z 1 (Beschäftigungsverbot nach den §§ 3 bis 5
MSchG oder den §§ 4 bis 7 Bgld. MVKG, Karenz nach dem Bgld. MVKG), `z2` Zeiten nach Z 2 (Präsenz-, Ausbildungs- oder Zivildienst,
Karenz nach § 92 LBDG 1997), beide in Tagen. Die Höchstgrenzen sind die Tage bis zum dritten bzw. zweiten Jahrestag des Beginns; treffen beide zusammen, gilt die von Z 1.
@key 10000095/p11@LBG40018513/abs5 -/
def verlaengerungTage (beginn : Datum) (z1 z2 : Nat) : Nat :=
  let kappe3 := Datum.toTag (beginn.plusJahre 3) - Datum.toTag beginn
  let kappe2 := Datum.toTag (beginn.plusJahre 2) - Datum.toTag beginn
  let a := min z1 kappe3
  let b := min z2 kappe2
  if a > 0 && b > 0 then min (a + b) kappe3 else a + b

/-- Letzter Tag der Grundausbildung nach § 11 Abs 2 (vier Jahre nach Beginn des Dienstverhältnisses, Jahrestag als letzter Tag),
verlängert um die Zeiten nach Abs 5. `none`, wenn der Beginn ab 2015 liegt (unmöglich, § 1 Abs 3 Bgld. GemBG 2014) oder die Frist vor
2015 endete (die Vorschrift gab es nicht).
@key 10000095/p11@LBG40018513/abs2
@key 10000095/p11@LBG40018513/abs5
@nicht-modelliert 10000095/p11@LBG40018513/abs1: Verweis auf die dienstliche Ausbildung nach dem LBDG 1997; keine Frist.
@nicht-modelliert 10000095/p11@LBG40018513/abs3: Grundausbildungsverordnung Gemeinden; kein Datum im Modell.
@nicht-modelliert 10000095/p11@LBG40018513/abs4: Fürsorgepflicht des Dienstgebers; keine Rechenregel. -/
def grundausbildungsFrist (beginn : Datum) (z1 z2 : Nat) : Option Datum :=
  if Datum.le ⟨2015, 1, 1⟩ beginn then none
  else
    let frist := Datum.plusTage (beginn.plusJahre 4) (verlaengerungTage beginn z1 z2)
    if Datum.lt frist ⟨2015, 1, 1⟩ then none else some frist

/-- Ist die Grundausbildung rechtzeitig abgeschlossen? `ja` bis zum letzten Tag der Frist, `offen` bis zum Ende nach § 33 Abs 2 AVG
(die Verschiebung ist nicht gesichert). Danach `nein`, wenn `gilt` feststeht (`.ja`: die Frist gilt für das vor 2015 begonnene
Verhältnis; der Text sagt es nicht), sonst `offen`. Ohne berechenbare Frist `offen`.
@key 10000095/p11@LBG40018513/abs2 -/
def rechtzeitig (beginn abschluss : Datum) (z1 z2 : Nat) (gilt : Wertung) : Wertung :=
  match grundausbildungsFrist beginn z1 z2 with
  | none => .offen
  | some frist =>
    if Datum.le abschluss frist then .ja
    else if Datum.toTag abschluss ≤ (Regel.avg33.ende (argKalender .offen) (Datum.toTag frist)).spaet then .offen
    else match gilt with
      | .ja => .nein
      | _ => .offen

/-- Ohne Ansuchen wird nichts definitiv.
@key 10000095/p8@LBG40008398 -/
theorem bgld_ohne_ansuchen (v p : Bool) : definitiv false v p = false := rfl

/-- Beispiel: Nach vier Jahren ohne Prüfung und mit Prüfung vor Ablauf der vier Jahre ist das Dienstverhältnis nicht definitiv.
@key 10000095/p8@LBG40008398 -/
theorem bgld_beides_noetig :
    definitiv true true false = false ∧ definitiv true false true = false ∧ definitiv true true true = true := by
  decide

/-- Beispiel: Der vierte Jahrestag ist der 1. März 2018. Am Vortag sind die vier Jahre nicht verstrichen, am Jahrestag schon (Lesart).
@key 10000095/p8@LBG40008398 -/
theorem bgld_vierJahre_beispiel :
    vierJahreVerstrichen ⟨2014, 3, 1⟩ ⟨2018, 2, 28⟩ = false ∧ vierJahreVerstrichen ⟨2014, 3, 1⟩ ⟨2018, 3, 1⟩ = true := by
  decide

/-- Beispiel ohne Verlängerung: Beginn 1. September 2013, letzter Tag der Grundausbildung der 1. September 2017.
@key 10000095/p11@LBG40018513/abs2 -/
theorem bgld_frist_vier_jahre : grundausbildungsFrist ⟨2013, 9, 1⟩ 0 0 = some ⟨2017, 9, 1⟩ := by
  decide +kernel

/-- Die Grenzen beim Beginn und beim Fristende: Beginn 31. Dezember 2014 noch gerechnet, ab 1. Jänner 2015 unmöglich; eine Frist, die
am 31. Dezember 2014 endete, gibt es nicht, am 1. Jänner 2015 schon.
@key 10000095/p11@LBG40018513/abs2 -/
theorem bgld_frist_grenzen :
    grundausbildungsFrist ⟨2014, 12, 31⟩ 0 0 = some ⟨2018, 12, 31⟩ ∧ grundausbildungsFrist ⟨2015, 1, 1⟩ 0 0 = none ∧
      grundausbildungsFrist ⟨2010, 12, 31⟩ 0 0 = none ∧ grundausbildungsFrist ⟨2011, 1, 1⟩ 0 0 = some ⟨2015, 1, 1⟩ := by
  decide +kernel

/-- Beispiel mit Mutterschutz: 400 Tage nach Z 1 verschieben das Fristende auf den 6. Oktober 2018.
@key 10000095/p11@LBG40018513/abs5 -/
theorem bgld_frist_mutterschutz : grundausbildungsFrist ⟨2013, 9, 1⟩ 400 0 = some ⟨2018, 10, 6⟩ := by
  decide +kernel

/-- 1.200 Tage nach Z 1 ergeben nur die Tage bis zum dritten Jahrestag (1.096 Tage, mit dem Schalttag 2016), Fristende 1. September 2020.
@key 10000095/p11@LBG40018513/abs5 -/
theorem bgld_frist_verlaengert_gedeckelt : grundausbildungsFrist ⟨2013, 9, 1⟩ 1200 0 = some ⟨2020, 9, 1⟩ := by
  decide +kernel

/-- Zusammentreffen: 1.000 Tage nach Z 1 und 700 nach Z 2 ergeben nur 1.096 Tage, 900 Tage nach Z 2 allein nur 730.
@key 10000095/p11@LBG40018513/abs5 -/
theorem bgld_zusammentreffen :
    verlaengerungTage ⟨2013, 9, 1⟩ 1000 700 = 1096 ∧ verlaengerungTage ⟨2013, 9, 1⟩ 0 900 = 730 := by
  decide +kernel

/-- Der 1. September 2018 ist ein Samstag: Am Tag selbst rechtzeitig, am Montag `offen`, am Dienstag nicht rechtzeitig, wenn die Frist
gilt, sonst `offen`. Ohne berechenbare Frist `offen`.
@key 10000095/p11@LBG40018513/abs2 -/
theorem bgld_rechtzeitig_beispiele :
    rechtzeitig ⟨2014, 9, 1⟩ ⟨2018, 9, 1⟩ 0 0 .ja = .ja ∧
      rechtzeitig ⟨2014, 9, 1⟩ ⟨2018, 9, 3⟩ 0 0 .ja = .offen ∧
      rechtzeitig ⟨2014, 9, 1⟩ ⟨2018, 9, 4⟩ 0 0 .ja = .nein ∧
      rechtzeitig ⟨2014, 9, 1⟩ ⟨2018, 9, 4⟩ 0 0 .offen = .offen ∧
      rechtzeitig ⟨2015, 9, 1⟩ ⟨2016, 1, 1⟩ 0 0 .ja = .offen := by
  decide +kernel

/-- Zeiten nach Z 1 und Z 2 haben verschiedene Höchstgrenzen (drei und zwei Jahre): 900 Tage nach Z 1 zählen ganz. -/
theorem bgld_z1_z2_grenzen :
    rechtzeitig ⟨2013, 3, 1⟩ ⟨2019, 8, 1⟩ 900 0 .ja = .ja ∧ rechtzeitig ⟨2013, 3, 1⟩ ⟨2019, 8, 1⟩ 0 900 .ja = .nein := by
  decide +kernel

end AustrianLawLean.BgldGBedG.Dienstverhaeltnis

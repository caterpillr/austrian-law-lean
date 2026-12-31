import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Katastrophenhilfegesetz: Verwaltungsübertretungen und Strafrahmen (§ 35)

Fassung: RIS, Burgenländisches Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 10000189,
Katastrophenhilfegesetz, LGBl. Nr. 5/1986, zuletzt geändert durch LGBl. Nr. 40/2018). Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 35 Abs 1 Eingangssatz** (`LBG40017940`): „Eine Verwaltungsübertretung begeht, soferne die Tat nicht den Tatbestand einer in die Zuständigkeit des ordentlichen Gerichtes fallenden strafbaren Handlung bildet, wer […]“
* **§ 35 Abs 1 Z 2, 2a, 6 und 8** (`LBG40017940`, gekürzt): „2. auf Grund dieses Gesetzes im Einsatz ergangenen Anordnungen nicht unverzüglich nachkommt; 2a. als Betreiberin oder Betreiber von Betrieben oder Anlagen ihre oder seine Verpflichtungen gemäß den §§ 11b, 11c oder 11d nicht erfüllt; […] 8. mutwillig den Einsatz des Katastrophenhilfsdienstes veranlaßt oder einen Umstand herbeiführt, der den Einsatz des Katastrophenhilfsdienstes zur Folge hat;“
* **§ 35 Abs 2** (`LBG40017940`): „Die Verwaltungsübertretungen nach Abs. 1 werden mit Geldstrafen bis zu 2.200 Euro von der Bezirksverwaltungsbehörde bestraft.“
* **§ 35 Abs 3** (`LBG40017940`): „Bei erschwerenden Umständen kann eine Geldstrafe bis zu 7.300 Euro verhängt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage beim RIS nach der Norm ‚Katastrophenhilfegesetz‘ (Rechtssätze bei VwGH, Justiz und VfGH, Entscheidungstexte bei VwGH, Justiz und
Landesverwaltungsgerichten; Stand Dezember 2026): keine Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Keine Strafe ohne einen der zehn Tatbestände (`vu_ohne_tatbestand_nein`)**: Erfüllt der Sachverhalt keine der Ziffern des Abs 1, ist es `nein`: diese Tat ist nach diesem Gesetz keine Verwaltungsübertretung. Das heißt nicht, dass das Verhalten erlaubt ist.
* **Die gerichtliche Strafbarkeit geht vor (`vu_gerichtlich_strafbar_nein`)**: Bildet die Tat den Tatbestand einer gerichtlich strafbaren Handlung, ist sie keine Verwaltungsübertretung nach diesem Gesetz, auch wenn eine Ziffer passt. Ob eine solche Handlung vorliegt, ist eine Eingabe.
* **Der Höchstbetrag ist eine Obergrenze (`bgld_hoechstbetrag_cent`)**: 2.200 Euro sind der Rahmen ohne erschwerende Umstände, 7.300 Euro mit ihnen. Abs 3 sagt „kann“: die Behörde wählt eine Strafe bis zu diesem Betrag, nie darüber. Mindestbeträge nennt das Gesetz nicht. Beträge in Cent.

## Geltungsbeginn

§ 35 gilt in der Fassung nach LGBl. Nr. 29/2016 (Z 2a, § 36 Abs 6); die Fassungen 48/2013 und 79/2013 sind nicht gegengeprüft. Sie gilt laut RIS seit 1. Mai 2016. Für Taten bis 30. April 2016 antwortet das Modell `offen` (Stichtag in `uebertretungAm`). Gelesen: § 35 und § 36 im RIS-Volltext.

## Nicht modelliert

* Das Verschulden (Vorsatz oder Fahrlässigkeit) und die Verjährung: das allgemeine Verwaltungsstrafrecht (VStG) gilt daneben, §§ 5, 22 und 31 VStG sind nicht geprüft.
* Z 2: ob eine Anordnung „nicht unverzüglich“ befolgt wurde (Wertung); das Modell nimmt die Feststellung als Eingabe. Z 2a: welche Pflichten die §§ 11b bis 11d im Einzelnen auferlegen (`BgldKHG` erfasst nur die Strafnorm).
* Z 9 (Verstoß gegen Verordnungen und Bescheide): welche Verordnungen oder Bescheide gelten, ist nicht geprüft.
* Der Versuch, die Strafbarkeit von Anstiftung und Beitrag, die Strafe für eine Mehrzahl von Taten, die Einstellung und die Zuständigkeit der Bezirksverwaltungsbehörde.
* Frühere Fassungen von § 35 (Änderungen LGBl. Nr. 48/2013 und 79/2013, § 36 Abs 3 und 4): Die Beträge gelten für die Fassung vom 28. Dezember 2026; für Taten bis 30. April 2016 antwortet das Modell `offen` (siehe Geltungsbeginn).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 35 Bgld. Katastrophenhilfegesetz | `vu_gerichtlich_strafbar_nein`, `bgld_hoechstbetrag_cent`

namespace AustrianLawLean.BgldKHG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 35 Abs 1: Verwaltungsübertretungen -/

/-- Tatsachen zu einem Verhalten, nach den Ziffern des § 35 Abs 1. Alle Felder sind Pflichtangaben, ohne Voreinstellung. -/
structure Verhalten where
  /-- Z 1: Auskunft und Mitwirkung am Katastrophenschutzplan (§ 9 Abs 3) verweigert. -/
  planAuskunft : Bool
  /-- Z 2: auf Grund dieses Gesetzes im Einsatz ergangene Anordnung nicht unverzüglich befolgt. -/
  anordnungNichtBefolgt : Bool
  /-- Z 2a: als Betreiber von Betrieben oder Anlagen die Pflichten nach §§ 11b, 11c oder 11d nicht erfüllt. -/
  betreiberpflicht : Bool
  /-- Z 3: eine Maßnahme der Katastrophenhilfe behindert oder vereitelt. -/
  behinderung : Bool
  /-- Z 4: Geräte und Einrichtungen des Katastrophenhilfsdienstes missbräuchlich verwendet, beschädigt oder außer Betrieb gesetzt. -/
  geraete : Bool
  /-- Z 5: Meldepflicht nach § 22 Abs 1 verletzt. -/
  meldepflicht : Bool
  /-- Z 6: den Organen Auskünfte nach § 23 verweigert, unvollständig oder unrichtig erteilt. -/
  auskunftVerweigert : Bool
  /-- Z 7: sich entgegen § 24 Abs 2 so verhalten, dass Einsatzmaßnahmen behindert werden. -/
  verhaltenBehindert : Bool
  /-- Z 8: mutwillig den Einsatz des Katastrophenhilfsdienstes veranlasst oder einen Umstand herbeigeführt, der ihn zur Folge hat. -/
  mutwillig : Bool
  /-- Z 9: einem Gebot oder Verbot einer Verordnung oder eines Bescheides zuwidergehandelt. -/
  verordnungsverstoss : Bool

/-- Erfüllt das Verhalten mindestens eine der Ziffern des § 35 Abs 1? -/
def Verhalten.eineZiffer (v : Verhalten) : Bool :=
  v.planAuskunft || v.anordnungNichtBefolgt || v.betreiberpflicht || v.behinderung || v.geraete || v.meldepflicht ||
    v.auskunftVerweigert || v.verhaltenBehindert || v.mutwillig || v.verordnungsverstoss

/-- Ob eine Verwaltungsübertretung nach § 35 Abs 1 vorliegt. `gerichtlichStrafbar` (Tatsache): die Tat bildet den
    Tatbestand einer gerichtlich strafbaren Handlung, dann ist sie es nicht (Eingangssatz). `nein` heißt: nach diesem Gesetz
    keine Verwaltungsübertretung, nicht „erlaubt“. -/
def Verhalten.verwaltungsuebertretung (v : Verhalten) (gerichtlichStrafbar : Bool) : Wertung :=
  if gerichtlichStrafbar then .nein
  else if v.eineZiffer then .ja
  else .nein

/-- § 35 Abs 1 Eingangssatz: Eine gerichtlich strafbare Handlung schließt die Verwaltungsübertretung aus, auch wenn eine Ziffer passt. -/
theorem vu_gerichtlich_strafbar_nein (v : Verhalten) :
    v.verwaltungsuebertretung true = .nein := by
  simp [Verhalten.verwaltungsuebertretung]

/-- Ohne einen Tatbestand des Abs 1 ist es keine Verwaltungsübertretung nach diesem Gesetz (`nein`, nicht `offen`). -/
theorem vu_ohne_tatbestand_nein (v : Verhalten) (h : v.eineZiffer = false) :
    v.verwaltungsuebertretung false = .nein := by
  simp [Verhalten.verwaltungsuebertretung, h]

/-- Nicht-Leerheit: eine Ziffer (Z 8, mutwillig) ohne gerichtlich strafbare Handlung ist eine Verwaltungsübertretung. -/
example : (Verhalten.mk false false false false false false false false true false).verwaltungsuebertretung false = .ja := by
  decide

/-- Nicht-Leerheit: dieselbe Tat, aber als gerichtlich strafbare Handlung, ist keine Verwaltungsübertretung nach diesem Gesetz. -/
example : (Verhalten.mk false false false false false false false false true false).verwaltungsuebertretung true = .nein := by
  decide

/-- Stichtag: Fassung mit Z 2a (LGBl. Nr. 29/2016) seit 1. Mai 2016 (RIS), Taten bis 30. April 2016 sind `offen`. -/
def stichtag : Datum := ⟨2016, 4, 30⟩

/-- Die Verwaltungsübertretung zum Tatzeitpunkt. Stichtag 30. April 2016: die Fassung mit Z 2a (LGBl. Nr. 29/2016) gilt seit 1. Mai 2016; für Taten bis dahin antwortet das Modell `offen`. -/
def uebertretungAm (tatzeit : Datum) (v : Verhalten) (gerichtlichStrafbar : Bool) : Wertung :=
  if Datum.le tatzeit stichtag then .offen else v.verwaltungsuebertretung gerichtlichStrafbar

/-- Nicht-Leerheit: dieselbe Tat am 30. April 2016 ist `offen`, am 1. Mai 2016 `ja`. -/
example : uebertretungAm ⟨2016, 4, 30⟩ (Verhalten.mk false false false false false false false false true false) false = .offen ∧
    uebertretungAm ⟨2016, 5, 1⟩ (Verhalten.mk false false false false false false false false true false) false = .ja := by decide

/-! ## § 35 Abs 2 und 3: Strafrahmen in Cent -/

/-- Höchstbetrag der Geldstrafe in Cent: 2.200 Euro (Abs 2), bei erschwerenden Umständen 7.300 Euro (Abs 3, „kann“). -/
def hoechstbetragCent (erschwerend : Bool) : Nat :=
  if erschwerend then 730000 else 220000

/-- Ausgewiesen (Konstanten). Die Grenzen des Strafrahmens: 2.200 Euro ohne erschwerende Umstände, 7.300 Euro mit ihnen. -/
theorem bgld_hoechstbetrag_cent :
    hoechstbetragCent false = 220000 ∧ hoechstbetragCent true = 730000 := by decide

/-- Grenze: 2.200 Euro sind noch der Höchstbetrag ohne Erschwerung, 2.201 Euro nicht mehr. -/
theorem bgld_hoechstbetrag_grenze :
    220000 ≤ hoechstbetragCent false ∧ ¬ (220001 ≤ hoechstbetragCent false) := by decide

/-- Der Höchstbetrag ist eine Obergrenze: mit erschwerenden Umständen steigt er, ohne sie nie. -/
theorem hoechstbetrag_monoton_bgldKatastrophe (e : Bool) : hoechstbetragCent false ≤ hoechstbetragCent e := by
  cases e <;> decide

end AustrianLawLean.BgldKHG.Strafen

import AustrianLawLean.Grundlagen.Wertung

/-!
# Rauchen am Arbeitsplatz (§ 30, § 31 Abs 4 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 30 (`NOR40196056`).

* **Im Gebäude:** Arbeitet dort auch nur ein Nichtraucher, ist das Rauchen verboten, auch für den Chef.
* **E-Zigarette und Wasserpfeife:** Für sie gilt dasselbe.
* **Raucherraum:** erlaubt, wenn genug Räume da sind und kein Rauch herauskommt. Ein Arbeitsraum, Pausenraum oder Umkleideraum darf es nicht sein.
* **Im Freien:** kein ausdrückliches Verbot. Nichtraucher sind aber auch dort am Arbeitsplatz zu schützen, soweit es geht. Das kann ein Verbot nötig machen.
* **Seit wann:** § 30 gilt in dieser Fassung seit 1. Mai 2018. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §30` und `§31`.

* **VwGH 99/11/0144, 18. 1. 2000** (`ECLI:AT:VWGH:2000:1999110144.X02`): Hat der Arbeitgeber den Nichtraucherschutz versäumt, darf er Streit darüber einem behinderten Arbeitnehmer bei der Kündigung nicht als Fehlverhalten vorhalten. Der Fall liegt vor der heutigen Fassung.

## Zweifel

* **Rauchen im Freien neben Nichtrauchern:** Ob der Schutz nach § 30 Abs 1 dort ein Verbot verlangt, sagt das Gesetz nicht. Ergebnis `offen`.
* **Nur Raucher im Betrieb:** Dann verbietet § 30 Abs 2 das Rauchen nicht. Andere Gesetze können es verbieten, vor allem das Tabak- und Nichtraucherschutzgesetz (`TNRSG.Rauchverbot`), dazu der Arbeitgeber selbst.

## Nicht modelliert

* @nicht-modelliert 10008910/p31/abs4: Schutz der Nichtraucher auf Schiffen und in Verkehrsmitteln.
* Rauchpausen und ihre Bezahlung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 30, § 31 Abs 4 ASchG: Rauchverbot im Betrieb, Raucherraum, E-Zigarette | `ein_nichtraucher_genuegt`, `pausenraum_kein_raucherraum`, `rauchen_nur_unter_rauchern`

namespace AustrianLawLean.ASchG.Nichtraucherschutz

open Grundlagen.Wertung (Wertung)

/-- Raum, in dem geraucht werden soll. -/
inductive Raum where
  | arbeitsraum
  /-- Aufenthalts-, Bereitschafts-, Sanitäts- oder Umkleideraum. -/
  | sozialraum
  | anderer
  deriving DecidableEq, Repr

/-- § 30 Abs 3: Ist das ein zulässiger Raucherraum? `eingerichtet`: Der Arbeitgeber hat ihn dafür bestimmt. `genugRaeume`: Die Arbeitsstätte hat ausreichend viele Räume. `rauchBleibtDrin`: Kein Rauch dringt in die anderen Bereiche. `umgehung`: Das Rauchverbot wird dadurch umgangen.
    * @key 10008910/p30/abs3/satz1
    * @key 10008910/p30/abs3/satz2 -/
def raucherraumOk (r : Raum) (eingerichtet : Bool) (genugRaeume rauchBleibtDrin umgehung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (r == .anderer && eingerichtet)) (Wertung.und genugRaeume (Wertung.und rauchBleibtDrin umgehung.nicht))

/-- Was konsumiert wird. -/
inductive Erzeugnis where
  | zigarette
  /-- Verwandtes Erzeugnis nach dem TNRSG, etwa die E-Zigarette. -/
  | verwandtesErzeugnis
  | wasserpfeife
  /-- Alles andere, etwa Kaugummi. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 30 Abs 1 bis 4: Verbietet das ASchG das Rauchen hier? Im Freien ist es `offen`, wenn dort Nichtraucher arbeiten (siehe Zweifel). `imGebaeude`: in einer Arbeitsstätte in einem Gebäude. `nichtraucher`: Zahl der dort beschäftigten Nichtraucher. `raucherraum`: Es ist ein zulässiger Raucherraum.
    * @key 10008910/p30/abs2
    * @key 10008910/p30/abs4 -/
def rauchenVerboten (e : Erzeugnis) (imGebaeude : Bool) (nichtraucher : Nat) (raucherraum : Wertung) : Wertung :=
  if e == .anderes || nichtraucher == 0 then .nein else if imGebaeude then raucherraum.nicht else .offen

/-- § 30 Abs 1: Hat der Arbeitgeber seine Nichtraucher am Arbeitsplatz genug geschützt, auch im Freien? `moeglich`: Nach der Art des Betriebs ist der Schutz möglich.
    * @key 10008910/p30/abs1 -/
def schutzOk (geschuetzt : Bool) (moeglich : Wertung) : Wertung := Wertung.oder (Wertung.ofBool geschuetzt) moeglich.nicht

/-- **Ein Nichtraucher genügt:** Arbeitet im Gebäude ein einziger Nichtraucher, ist Rauchen dort verboten, auch mit E-Zigarette oder Wasserpfeife. -/
theorem ein_nichtraucher_genuegt :
    [Erzeugnis.zigarette, .verwandtesErzeugnis, .wasserpfeife].all (fun e => rauchenVerboten e true 1 .nein == .ja) = true ∧ rauchenVerboten .anderes true 1 .nein = .nein ∧ rauchenVerboten .zigarette true 1 .ja = .nein ∧ rauchenVerboten .zigarette true 1 .offen = .offen := by decide

/-- **Nur Raucher oder im Freien:** Arbeiten nur Raucher im Betrieb, verbietet dieses Gesetz das Rauchen nicht. Im Freien neben Nichtrauchern ist es offen. Andere Gesetze können es verbieten. -/
theorem rauchen_nur_unter_rauchern : rauchenVerboten .zigarette true 0 .nein = .nein ∧ rauchenVerboten .zigarette false 0 .nein = .nein ∧ rauchenVerboten .zigarette false 5 .nein = .offen ∧ rauchenVerboten .anderes false 5 .nein = .nein := by decide

/-- **Raucherraum:** Ein Büro oder der Pausenraum darf nie Raucherraum sein. Ein anderer Raum nur, wenn genug Räume da sind, der Rauch drinnen bleibt und das Verbot nicht umgangen wird. -/
theorem pausenraum_kein_raucherraum :
    raucherraumOk .sozialraum true .ja .ja .nein = .nein ∧ raucherraumOk .arbeitsraum true .ja .ja .nein = .nein ∧ raucherraumOk .anderer true .ja .ja .nein = .ja ∧ raucherraumOk .anderer false .ja .ja .nein = .nein ∧
    raucherraumOk .anderer true .nein .ja .nein = .nein ∧ raucherraumOk .anderer true .ja .nein .nein = .nein ∧ raucherraumOk .anderer true .ja .ja .ja = .nein := by decide

/-- **Schutz im Freien:** Wer nicht raucht, ist auch dort zu schützen, soweit der Betrieb das zulässt. -/
theorem nichtraucher_auch_im_freien_schuetzen : schutzOk false .ja = .nein ∧ schutzOk true .ja = .ja ∧ schutzOk false .nein = .ja ∧ schutzOk false .offen = .offen := by decide

end AustrianLawLean.ASchG.Nichtraucherschutz

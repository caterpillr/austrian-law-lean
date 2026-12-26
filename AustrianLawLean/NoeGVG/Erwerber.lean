import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BglGVG.Verfahren

/-!
# NÖ Grundverkehrsgesetz 2007: Landwirt, Interessent, Angehörige, Kaution, Nutzungsverbot (§§ 3, 5, 6, 36, 38)

Fassung: RIS, Gesetzesnummer 20001061, abgefragt am 26. Dezember 2026. Dokumentnummern: § 3 (`LNO40041027`, ab 7. Mai
2019), § 5 (`LNO40041029`, ab 7. Mai 2019), § 36 (`LNO40012366`, ab 1. Jänner 2015), § 38 (`LNO40041062`, ab 7. Mai 2019).

Zitate (wörtlich, RIS):
* **§ 3 Z 2 (Auszug):** „Landwirte oder Landwirtinnen (im Voll-, Zu- oder Nebenerwerb): a) wer einen land- und
  forstwirtschaftlichen Betrieb allein oder zusammen mit Familienangehörigen und/oder landwirtschaftlichen
  Dienstnehmern oder Dienstnehmerinnen bewirtschaftet und daraus den eigenen und den Lebensunterhalt der Familie
  zumindest zu einem erheblichen Teil bestreitet“; lit b verlangt nach Erwerb dasselbe Vorhaben, „diese Absicht durch
  ausreichende Gründe und - aufgrund fachlicher Ausbildung und praktischer Tätigkeit die dazu erforderlichen Fähigkeiten
  belegt.“
* **§ 3 Z 4 (Auszug):** Interessent ist, wer als bäuerlicher Landwirt bereit ist, durch ein rechtsverbindliches Anbot ein
  gleichartiges Rechtsgeschäft über alle vertragsgegenständlichen Grundstücke abzuschließen, und in der Lage ist, den
  ortsüblichen Verkehrswert oder Pachtzins zu bezahlen; lit c nennt den NÖ landwirtschaftlichen Förderungsfonds und die
  Boden- und Grunderwerbsgenossenschaft, wenn sie „sich verpflichtet, alle land- und forstwirtschaftlichen Grundstücke
  innerhalb von fünf Jahren an bäuerliche Landwirte oder bäuerliche Landwirtinnen weiterzugeben“.
* **§ 5 Abs 1 Z 5:** „das Rechtsgeschäft zwischen Ehegatten oder eingetragenen Partnern oder Verwandten oder Verschwägerten
  in gerader Linie, zwischen Geschwistern oder mit Ehegatten oder eingetragenen Partnern von Geschwistern, weiters zwischen
  Onkeln und Tanten einerseits sowie Neffen und Nichten und deren Ehegatten oder deren eingetragenen Partnern
  andererseits abgeschlossen wird“
* **§ 5 Abs 1 Z 6 (Auszug):** „das Rechtsgeschäft innerhalb von zwei Jahren nach rechtskräftiger Scheidung,
  Nichtigerklärung oder Auflösung der Ehe zwischen den seinerzeitigen Ehegatten zur Aufteilung des ehelichen
  Gebrauchsvermögens oder der ehelichen Ersparnisse [...] abgeschlossen wird“
* **§ 36 Abs 4:** „Eine Kaution ist unter Berücksichtigung der wirtschaftlichen Verhältnisse des Erwerbers oder der
  Erwerberin in einer der wirtschaftlichen Bedeutung des Rechtserwerbes angemessenen Höhe bis zu 20 % des vereinbarten
  Entgeltes oder, wenn kein Entgelt vereinbart ist, bis zu 75.000 Euro zu bemessen.“
* **§ 36 Abs 6:** „Die Kaution verfällt zugunsten des Landes, wenn der Rechtserwerber oder die Rechtserwerberin die Auflage
  vorsätzlich oder grob fahrlässig nicht erfüllt.“ Und: „Die Kaution ist frei, wenn die Auflage erfüllt ist oder
  aufgehoben wird.“
* **§ 38 Abs 5:** „Werden durch die vorzeitige Nutzung Grundverkehrsinteressen verletzt, hat die Grundverkehrsbehörde
  gegenüber dem Erwerber oder der Erwerberin, ungeachtet des Vorliegens einer Verwaltungsübertretung nach Abs. 1, mit
  Bescheid ein Nutzungsverbot auszusprechen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, Suchworte ‚Grundverkehrsgesetz UND Interessent UND Landwirt UND
Niederösterreich‘: Justiz und VwGH 0, LVwG 122 Treffer, darunter LVwG Niederösterreich 4. November 2025,
ECLI:AT:LVWGNI:2025:LVwG.AV.1137.004.2018, und 20. Mai 2025, ECLI:AT:LVWGNI:2025:LVwG.AV.2034.008.2023, nicht gelesen;
Suchworte mit ‚Förderungsfonds‘: VwGH 0). Wann ein Teil des Lebensunterhalts ‚erheblich‘ ist, bleibt Eingabe.

## Geltungsbeginn

`none` vor der jeweiligen Fassung. Nach § 39 Abs 3 gilt für Rechtsgeschäfte, die vor der Kundmachung der Novelle LGBl.
Nr. 38/2019 abgeschlossen wurden, die frühere Fassung; die Fassung vom 7. Mai 2019 ist ab dann abgebildet.

## Befunde

* **Niederösterreich und Kärnten messen den Landwirt verschieden (`noe_verlangt_beides`):** § 3 Z 2 lit b verlangt
  Ausbildung und praktische Tätigkeit; das Kärntner Gesetz lässt eines von beiden genügen (`KGVG.Erwerber`).
* **Die Kaution darf in Niederösterreich höher sein (`noe_kaution_hoechstens_bgld`):** 20 % oder 75 000 Euro, im
  Burgenland 15 % oder 72 700 Euro.
* **Das Nutzungsverbot hängt nicht an der Strafe (`nutzungsverbot_bei_verletzung`).**

## Nicht modelliert

* § 3 Z 1, 3, 5 und 6 (Grundstück, Betrieb, gesunder Grundbesitz, ausländische Personen) und § 3 Z 4 lit a im Detail der
  ‚für den Verkäufer lebensnotwendigen‘ Vertragsbedingungen.
* § 36 Abs 1 bis 3, 5 und 7 (Auflagen, Aufhebung, Form der Kaution, Rechtsnachfolger).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 36, 38 NÖ GVG 2007 | `noe_verlangt_beides`, `noe_kaution_hoechstens_bgld`

namespace AustrianLawLean.NoeGVG.Erwerber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassungen der §§ 3, 5 und 38 (LGBl. Nr. 38/2019). -/
def novelle2019 : Datum := ⟨2019, 5, 7⟩

/-- Beginn der Fassung des § 36. -/
def paragraph36Ab : Datum := ⟨2015, 1, 1⟩

/-! ## § 3 Z 2 und 4: Landwirt und Interessent -/

/-- § 3 Z 2: Landwirt, entweder weil er bewirtschaftet und zu einem erheblichen Teil davon lebt (lit a), oder weil er das
    nach dem Erwerb will, mit ausreichenden Gründen (`absichtBelegt`) und Fähigkeiten aus Ausbildung und praktischer
    Tätigkeit (lit b). -/
def landwirt (stichtag : Datum) (bewirtschaftet erheblicherTeil absichtBelegt ausbildung taetigkeit : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else some (Wertung.oder (Wertung.und bewirtschaftet erheblicherTeil)
    (Wertung.und absichtBelegt (Wertung.und ausbildung taetigkeit)))

/-- Wer noch keinen Betrieb führt und keine Ausbildung hat, ist auch mit praktischer Tätigkeit kein Landwirt. -/
theorem noe_verlangt_beides (stichtag : Datum) (e a t : Wertung) (ht : Datum.lt stichtag novelle2019 = false) :
    landwirt stichtag .nein e a .nein t = some .nein := by
  unfold landwirt
  simp [ht]
  cases e <;> cases a <;> cases t <;> rfl

example : landwirt ⟨2026, 1, 1⟩ .ja .ja .nein .nein .nein = some .ja := by decide
example : landwirt ⟨2026, 1, 1⟩ .nein .nein .ja .ja .ja = some .ja := by decide
example : landwirt ⟨2026, 1, 1⟩ .nein .nein .ja .nein .ja = some .nein :=
  noe_verlangt_beides _ _ _ _ (by decide)
example : landwirt ⟨2026, 1, 1⟩ .ja .offen .nein .nein .nein = some .offen := by decide
example : landwirt ⟨2019, 5, 6⟩ .ja .ja .ja .ja .ja = none := by decide

/-- Wer als Interessent auftritt (§ 3 Z 4). -/
inductive Interessentart where
  /-- lit a und b: bäuerliche Landwirte, einzeln oder in Gemeinschaft. -/
  | landwirte
  /-- lit c: Förderungsfonds oder Boden- und Grunderwerbsgenossenschaft. -/
  | foerderungsfonds
  deriving DecidableEq, Repr

/-- § 3 Z 4: Interessent. `anbotAlle`: verbindliches Anbot über alle vertragsgegenständlichen Grundstücke;
    `zahlt`: in der Lage, Verkehrswert oder Pachtzins und die üblichen Bedingungen zu erfüllen; `istLandwirt` (lit a, b)
    ist die Antwort von `landwirt`; `weitergabe` (lit c): Verpflichtung, innerhalb von fünf Jahren an Landwirte
    weiterzugeben. -/
def interessent (stichtag : Datum) (art : Interessentart) (istLandwirt anbotAlle zahlt : Wertung) (weitergabe : Bool) :
    Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else some (Wertung.und (Wertung.und anbotAlle zahlt)
    (match art with
      | .landwirte => istLandwirt
      | .foerderungsfonds => Wertung.ofBool weitergabe))

/-- Ohne Anbot über alle Grundstücke ist niemand Interessent. -/
theorem ohne_anbot_kein_interessent (stichtag : Datum) (art : Interessentart) (l z : Wertung) (w : Bool)
    (ht : Datum.lt stichtag novelle2019 = false) : interessent stichtag art l .nein z w = some .nein := by
  unfold interessent
  simp [ht]
  cases art <;> cases l <;> cases z <;> cases w <;> rfl

example : interessent ⟨2026, 1, 1⟩ .landwirte .ja .ja .ja false = some .ja := by decide
example : interessent ⟨2026, 1, 1⟩ .landwirte .nein .ja .ja true = some .nein := by decide
example : interessent ⟨2026, 1, 1⟩ .foerderungsfonds .nein .ja .ja true = some .ja := by decide
example : interessent ⟨2026, 1, 1⟩ .foerderungsfonds .ja .ja .ja false = some .nein := by decide
example : interessent ⟨2026, 1, 1⟩ .landwirte .ja .nein .ja false = some .nein :=
  ohne_anbot_kein_interessent _ _ _ _ _ (by decide)
example : interessent ⟨2019, 5, 6⟩ .landwirte .ja .ja .ja false = none := by decide

/-- § 6 Abs 2 Z 1 (`LNO40041030`): Versagungsgrund, wenn die erwerbende Person kein Landwirt ist und zumindest ein
    Interessent vorhanden ist. `none` vor dem 7. Mai 2019. -/
def versagungZ1 (stichtag : Datum) (erwerberIstLandwirt interessentVorhanden : Wertung) : Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else some (Wertung.und (Wertung.nicht erwerberIstLandwirt) interessentVorhanden)

/-- Ohne Interessenten kommt Z 1 nicht in Betracht. -/
theorem ohne_interessent_kein_z1 (stichtag : Datum) (l : Wertung) (ht : Datum.lt stichtag novelle2019 = false) :
    versagungZ1 stichtag l .nein = some .nein := by
  unfold versagungZ1
  simp [ht]
  cases l <;> rfl

example : versagungZ1 ⟨2026, 1, 1⟩ .nein .ja = some .ja := by decide
example : versagungZ1 ⟨2026, 1, 1⟩ .ja .ja = some .nein := by decide
example : versagungZ1 ⟨2026, 1, 1⟩ .nein .nein = some .nein := ohne_interessent_kein_z1 _ _ (by decide)
example : versagungZ1 ⟨2019, 5, 6⟩ .nein .ja = none := by decide

/-! ## § 5 Abs 1 Z 5 und 6: Angehörige und Aufteilung -/

/-- Verhältnis nach § 5 Abs 1 Z 5. -/
inductive Verwandtschaft where
  /-- Ehegatten oder eingetragene Partner, Verwandte oder Verschwägerte in gerader Linie, Geschwister, deren Ehegatten
      oder Partner. -/
  | naheAngehoerige
  /-- Onkel und Tanten mit Neffen und Nichten und deren Ehegatten oder Partnern. -/
  | onkelNeffe
  /-- Lebensgefährten, Cousins und alle anderen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 5: genehmigungsfrei wegen des Verhältnisses, ohne Erbenstellung. -/
def angehoerigenAusnahme (stichtag : Datum) (v : Verwandtschaft) : Option Bool :=
  if Datum.lt stichtag novelle2019 then none else some (v != .sonstige)

example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .onkelNeffe = some true := by decide
example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .sonstige = some false := by decide
example : angehoerigenAusnahme ⟨2019, 5, 6⟩ .naheAngehoerige = none := by decide

/-- § 5 Abs 1 Z 6: Aufteilung innerhalb von zwei Jahren nach Rechtskraft. Maßgeblich ist der Tag des Abschlusses. Fällt das
    Ende des Zeitraums auf einen freien Tag, ist offen, ob er sich verschiebt. `none` bei Abschluss vor dem 7. Mai 2019. -/
def scheidungsfrist (rechtskraft abschluss : Datum) : Option Wertung :=
  if Datum.lt abschluss novelle2019 then none
  else
    let ende := Datum.plusJahre rechtskraft 2
    some (if Datum.le abschluss ende then .ja
      else if rechtskraft.jahr < 2000 then .nein
      else if abschluss.toTag ≤ Fristende.werktagAvg ende.toTag then .offen
      else .nein)

example : scheidungsfrist ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja := by decide +kernel
example : scheidungsfrist ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein := by decide +kernel
example : scheidungsfrist ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = some .offen := by decide +kernel
example : scheidungsfrist ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = some .ja := by decide +kernel
example : scheidungsfrist ⟨2017, 6, 1⟩ ⟨2019, 5, 6⟩ = none := by decide +kernel

/-! ## § 36 Abs 4 und 6: Kaution -/

/-- § 36 Abs 4: Höchstbetrag in Cent. `none` als Entgelt: keines vereinbart. Ergebnis `none` vor dem 1. Jänner 2015. -/
def kautionHoechstCent (stichtag : Datum) (entgeltCent : Option Nat) : Option Nat :=
  if Datum.lt stichtag paragraph36Ab then none
  else some (match entgeltCent with
    | some e => e * 20 / 100
    | none => 7500000)

/-- Die Kaution ist in Niederösterreich nie niedriger begrenzt als im Burgenland. -/
theorem noe_kaution_hoechstens_bgld (stichtag : Datum) (e : Option Nat) (ht : Datum.lt stichtag paragraph36Ab = false) :
    ∃ k, kautionHoechstCent stichtag e = some k ∧ BglGVG.Verfahren.kautionHoechstCent e ≤ k := by
  cases e with
  | none => exact ⟨7500000, by simp [kautionHoechstCent, ht], by decide⟩
  | some x =>
    refine ⟨x * 20 / 100, by simp [kautionHoechstCent, ht], ?_⟩
    simp only [BglGVG.Verfahren.kautionHoechstCent]
    omega

example : kautionHoechstCent ⟨2026, 1, 1⟩ (some 100000000) = some 20000000 := by decide
example : kautionHoechstCent ⟨2026, 1, 1⟩ none = some 7500000 := by decide
example : kautionHoechstCent ⟨2014, 12, 31⟩ none = none := by decide
example : ∃ k, kautionHoechstCent ⟨2026, 1, 1⟩ none = some k ∧ BglGVG.Verfahren.kautionHoechstCent none ≤ k :=
  noe_kaution_hoechstens_bgld _ _ (by decide)

/-- § 36 Abs 6: Verfällt die Kaution? Erfüllt oder aufgehoben: nein. Sonst hängt es an Vorsatz oder grober
    Fahrlässigkeit. -/
def kautionVerfaellt (stichtag : Datum) (erfuellt aufgehoben : Bool) (vorsatzOderGrob : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph36Ab then none
  else some (if erfuellt || aufgehoben then .nein else vorsatzOderGrob)

example : kautionVerfaellt ⟨2026, 1, 1⟩ true false .ja = some .nein := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ false true .ja = some .nein := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ false false .ja = some .ja := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ false false .offen = some .offen := by decide
example : kautionVerfaellt ⟨2014, 12, 31⟩ false false .ja = none := by decide

/-! ## § 38 Abs 5: Nutzungsverbot -/

/-- § 38 Abs 5: Ist ein Nutzungsverbot auszusprechen? `vorzeitig`: das Grundstück wird ohne die erforderliche
    Genehmigung genutzt; `verletzt`: Grundverkehrsinteressen werden dadurch verletzt. Die Strafbarkeit ist unerheblich. -/
def nutzungsverbot (stichtag : Datum) (vorzeitig : Bool) (verletzt : Wertung) : Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else some (Wertung.und (Wertung.ofBool vorzeitig) verletzt)

/-- Werden durch die vorzeitige Nutzung Interessen verletzt, ist das Verbot auszusprechen. -/
theorem nutzungsverbot_bei_verletzung (stichtag : Datum) (ht : Datum.lt stichtag novelle2019 = false) :
    nutzungsverbot stichtag true .ja = some .ja := by
  unfold nutzungsverbot
  simp [ht]
  rfl

example : nutzungsverbot ⟨2026, 1, 1⟩ true .ja = some .ja := nutzungsverbot_bei_verletzung _ (by decide)
example : nutzungsverbot ⟨2026, 1, 1⟩ false .ja = some .nein := by decide
example : nutzungsverbot ⟨2026, 1, 1⟩ true .offen = some .offen := by decide
example : nutzungsverbot ⟨2019, 5, 6⟩ true .ja = none := by decide

end AustrianLawLean.NoeGVG.Erwerber

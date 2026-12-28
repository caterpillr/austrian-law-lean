import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BglGVG.Verfahren

/-!
# NÖ Grundverkehrsgesetz 2007: Landwirt, Interessent, Angehörige, Kaution, Nutzungsverbot (§§ 3, 5, 6, 36, 38)

Fassung: RIS, Gesetzesnummer 20001061, abgefragt am 26. Dezember 2026. Dokumentnummern: § 3 (`LNO40041027`, ab 7. Mai
2019), § 33 (`LNO40012363`), § 5 (`LNO40041029`, ab 7. Mai 2019), § 6 (`LNO40041030`, ab 7. Mai 2019), § 36 (`LNO40012366`, ab 1. Jänner 2015), § 38 (`LNO40041062`, ab 7. Mai 2019).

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
* **§ 6 Abs 2 (Auszug):** „Die Genehmigung ist insbesondere nicht zu erteilen, wenn“ (Z 1) „der Rechtserwerber oder die
  Rechtserwerberin kein Landwirt oder keine Landwirtin ist und zumindest ein Interessent oder eine Interessentin
  vorhanden ist“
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

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VwGH, Norm ‚NÖ GVG 2007 §3‘: 99 Rechtssätze, die ersten zehn
angesehen; die übrigen nicht gelesen).

* VwGH 23. September 2026, Ra 2026/11/0010 (ECLI:AT:VWGH:2026:RA2026110010.L01): Juristische Personen und eine
  Kommanditgesellschaft können nicht Landwirte im Sinn des NÖ GVG 2007 sein (`juristische_person_kein_landwirt`). L02:
  Ein Ausschluss juristischer Personen vom Erwerb folgt daraus nicht.
* VwGH 23. September 2026, Ro 2025/11/0011: Interessent ist man im Verfahren nach ordnungsgemäßer Anmeldung in der
  Anmeldefrist (`ohne_anmeldung_kein_interessent`).

Wann ein Teil des Lebensunterhalts ‚erheblich‘ ist, bleibt Eingabe; dazu gibt es Rechtsprechung, die hier nicht
eingearbeitet ist.

## Geltungsbeginn

`stichtag` ist bei den §§ 3, 5 und 6 der Tag des Vertragsabschlusses (§ 39 Abs 3). `none` vor der jeweiligen Fassung. Nach § 39 Abs 3 gilt für Rechtsgeschäfte, die vor der Kundmachung der Novelle LGBl.
Nr. 38/2019 abgeschlossen wurden, die frühere Fassung; die Fassung vom 7. Mai 2019 ist ab dann abgebildet.

## Befunde

* **Niederösterreich und Kärnten messen den Landwirt verschieden (`noe_verlangt_ausbildung`,
  `noe_verlangt_taetigkeit`):** § 3 Z 2 lit b verlangt
  Ausbildung und praktische Tätigkeit; das Kärntner Gesetz lässt eines von beiden genügen (`KGVG.Erwerber`).
* **Die Kaution darf in Niederösterreich höher sein (`noe_kaution_mindestens_bgld`):** 20 % oder 75 000 Euro, im
  Burgenland 15 % oder 72 700 Euro.
* **Verletzte Interessen führen zum Nutzungsverbot (`nutzungsverbot_bei_verletzung`);** nach dem Text ungeachtet einer
  Verwaltungsübertretung.

## Nicht modelliert

* § 3 Z 3, 5 und 6 (§ 3 Z 1: `NoeGVG.Ausnahmen.landForst`; Betrieb, gesunder Grundbesitz, ausländische Personen) und § 3 Z 4 lit a im Detail der
  ‚für den Verkäufer lebensnotwendigen‘ Vertragsbedingungen.
* § 36 Abs 1 bis 3, 5 und 7 (Auflagen, Aufhebung, Form der Kaution, Rechtsnachfolger).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 6, 36, 38 NÖ GVG 2007 | `noe_verlangt_ausbildung`, `noe_kaution_mindestens_bgld`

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
    Tätigkeit (lit b); `ausbildung` und `taetigkeit` heißen: sie vermitteln die nötigen Fähigkeiten. `natuerlichePerson = false` ergibt `nein`: Für juristische Personen und eine KG sagt das VwGH Ra 2026/11/0010, L01. Für lit b
    (dort fallbezogen nicht von Bedeutung) und für andere Personengesellschaften, etwa eine OG, ist es eine **Lesart** des
    Modells.
    `stichtag`: Tag des Vertragsabschlusses (§ 39 Abs 3). -/
def landwirt (stichtag : Datum) (natuerlichePerson : Bool)
    (bewirtschaftet erheblicherTeil absichtBelegt ausbildung taetigkeit : Wertung) : Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else some (Wertung.und (Wertung.ofBool natuerlichePerson)
    (Wertung.oder (Wertung.und bewirtschaftet erheblicherTeil)
      (Wertung.und absichtBelegt (Wertung.und ausbildung taetigkeit))))

/-- Wer noch keinen Betrieb führt und keine Ausbildung hat, ist auch mit praktischer Tätigkeit kein Landwirt. -/
theorem noe_verlangt_ausbildung (stichtag : Datum) (n : Bool) (e a t : Wertung)
    (ht : Datum.lt stichtag novelle2019 = false) : landwirt stichtag n .nein e a .nein t = some .nein := by
  unfold landwirt
  simp [ht]
  cases n <;> cases e <;> cases a <;> cases t <;> rfl

/-- Ebenso ohne praktische Tätigkeit, auch mit Ausbildung. -/
theorem noe_verlangt_taetigkeit (stichtag : Datum) (n : Bool) (e a b : Wertung)
    (ht : Datum.lt stichtag novelle2019 = false) : landwirt stichtag n .nein e a b .nein = some .nein := by
  unfold landwirt
  simp [ht]
  cases n <;> cases e <;> cases a <;> cases b <;> rfl

/-- Eine juristische Person oder KG ist kein Landwirt, was immer sie bewirtschaftet. -/
theorem juristische_person_kein_landwirt (stichtag : Datum) (w e a b t : Wertung)
    (ht : Datum.lt stichtag novelle2019 = false) : landwirt stichtag false w e a b t = some .nein := by
  unfold landwirt
  simp [ht]
  cases w <;> cases e <;> cases a <;> cases b <;> cases t <;> rfl

example : landwirt ⟨2026, 1, 1⟩ true .ja .ja .nein .nein .nein = some .ja := by decide
example : landwirt ⟨2026, 1, 1⟩ true .nein .nein .ja .ja .ja = some .ja := by decide
example : landwirt ⟨2026, 1, 1⟩ true .nein .nein .ja .nein .ja = some .nein :=
  noe_verlangt_ausbildung _ _ _ _ _ (by decide)
example : landwirt ⟨2026, 1, 1⟩ true .nein .nein .ja .ja .nein = some .nein :=
  noe_verlangt_taetigkeit _ _ _ _ _ (by decide)
example : landwirt ⟨2026, 1, 1⟩ false .ja .ja .ja .ja .ja = some .nein :=
  juristische_person_kein_landwirt _ _ _ _ _ _ (by decide)
example : landwirt ⟨2026, 1, 1⟩ true .ja .offen .nein .nein .nein = some .offen := by decide
example : landwirt ⟨2019, 5, 6⟩ true .ja .ja .ja .ja .ja = none := by decide

/-- Wer als Interessent auftritt (§ 3 Z 4). -/
inductive Interessentart where
  /-- lit a und b: bäuerliche Landwirte, einzeln oder in Gemeinschaft. -/
  | landwirte
  /-- lit c: Förderungsfonds oder Boden- und Grunderwerbsgenossenschaft. -/
  | foerderungsfonds
  deriving DecidableEq, Repr

/-- § 3 Z 4 mit § 11 Abs 6: Interessent. `angemeldet`: ordnungsgemäß in der Anmeldefrist angemeldet (§ 11; VwGH
    Ro 2025/11/0011; die Frist rechnet `NoeGVG.Verfahren.anmeldungRechtzeitig`); `anbotAlle`: verbindliches Anbot über
    alle vertragsgegenständlichen Grundstücke; `zahlt`: in der Lage, Verkehrswert oder Pachtzins und die üblichen
    Bedingungen zu erfüllen; `istLandwirt` (lit a, b) ist die Antwort von `landwirt`; `weitergabe` (lit c):
    Verpflichtung, innerhalb von fünf Jahren an Landwirte weiterzugeben. -/
def interessent (stichtag : Datum) (art : Interessentart) (angemeldet istLandwirt anbotAlle zahlt : Wertung)
    (weitergabe : Bool) : Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else some (Wertung.und angemeldet (Wertung.und (Wertung.und anbotAlle zahlt)
    (match art with
      | .landwirte => istLandwirt
      | .foerderungsfonds => Wertung.ofBool weitergabe)))

/-- Ohne Anbot über alle Grundstücke ist niemand Interessent. -/
theorem ohne_anbot_kein_interessent (stichtag : Datum) (art : Interessentart) (m l z : Wertung) (w : Bool)
    (ht : Datum.lt stichtag novelle2019 = false) : interessent stichtag art m l .nein z w = some .nein := by
  unfold interessent
  simp [ht]
  cases art <;> cases m <;> cases l <;> cases z <;> cases w <;> rfl

/-- Wer sich nicht ordnungsgemäß angemeldet hat, ist im Verfahren kein Interessent. -/
theorem ohne_anmeldung_kein_interessent (stichtag : Datum) (art : Interessentart) (l a z : Wertung) (w : Bool)
    (ht : Datum.lt stichtag novelle2019 = false) : interessent stichtag art .nein l a z w = some .nein := by
  unfold interessent
  simp [ht]
  cases art <;> cases l <;> cases a <;> cases z <;> cases w <;> rfl

example : interessent ⟨2026, 1, 1⟩ .landwirte .ja .ja .ja .ja false = some .ja := by decide
example : interessent ⟨2026, 1, 1⟩ .landwirte .ja .nein .ja .ja true = some .nein := by decide
example : interessent ⟨2026, 1, 1⟩ .foerderungsfonds .ja .nein .ja .ja true = some .ja := by decide
example : interessent ⟨2026, 1, 1⟩ .foerderungsfonds .ja .ja .ja .ja false = some .nein := by decide
example : interessent ⟨2026, 1, 1⟩ .landwirte .ja .ja .nein .ja false = some .nein :=
  ohne_anbot_kein_interessent _ _ _ _ _ _ (by decide)
example : interessent ⟨2026, 1, 1⟩ .landwirte .nein .ja .ja .ja false = some .nein :=
  ohne_anmeldung_kein_interessent _ _ _ _ _ _ (by decide)
example : interessent ⟨2019, 5, 6⟩ .landwirte .ja .ja .ja .ja false = none := by decide

/-- § 6 Abs 2 Z 1 (`LNO40041030`): Versagungsgrund, wenn die erwerbende Person kein Landwirt ist und zumindest ein
    Interessent vorhanden ist. `zulassungZurVersteigerung`: Es geht um die Zulassung nach § 31 Abs 2; dafür gilt Z 1 nicht
    (§ 33 Satz 2, `LNO40012363`). `none` vor dem 7. Mai 2019. Auch bei `ja` kann die Genehmigung nach § 6 Abs 1 zu erteilen
    sein (dortige Lesart, `NoeGVG.Genehmigung.abs1_traegt`). -/
def versagungZ1 (stichtag : Datum) (zulassungZurVersteigerung : Bool)
    (erwerberIstLandwirt interessentVorhanden : Wertung) : Option Wertung :=
  if Datum.lt stichtag novelle2019 then none
  else if zulassungZurVersteigerung then some .nein
  else some (Wertung.und (Wertung.nicht erwerberIstLandwirt) interessentVorhanden)

/-- Ohne Interessenten kommt Z 1 nicht in Betracht. -/
theorem ohne_interessent_kein_z1 (stichtag : Datum) (v : Bool) (l : Wertung)
    (ht : Datum.lt stichtag novelle2019 = false) : versagungZ1 stichtag v l .nein = some .nein := by
  unfold versagungZ1
  cases v <;> cases l <;> simp [ht] <;> rfl

/-- Bei der Zulassung zur erneuten Versteigerung gilt der Vorrang der Interessenten nicht. -/
theorem zulassung_ohne_z1 (stichtag : Datum) (l i : Wertung) (ht : Datum.lt stichtag novelle2019 = false) :
    versagungZ1 stichtag true l i = some .nein := by
  unfold versagungZ1
  simp [ht]

example : versagungZ1 ⟨2026, 1, 1⟩ false .nein .ja = some .ja := by decide
example : versagungZ1 ⟨2026, 1, 1⟩ false .ja .ja = some .nein := by decide
example : versagungZ1 ⟨2026, 1, 1⟩ false .nein .nein = some .nein := ohne_interessent_kein_z1 _ _ _ (by decide)
example : versagungZ1 ⟨2026, 1, 1⟩ true .nein .ja = some .nein := zulassung_ohne_z1 _ _ _ (by decide)
example : versagungZ1 ⟨2019, 5, 6⟩ false .nein .ja = none := by decide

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

/-- § 5 Abs 1 Z 5: nach § 4 genehmigungsfrei allein wegen des Verhältnisses (auf eine Stellung als Erbe kommt es nicht
    an). Sagt nichts über die Genehmigung für ausländische Personen (§§ 17, 18). `stichtag`: Vertragsabschluss. -/
def angehoerigenAusnahme (stichtag : Datum) (v : Verwandtschaft) : Option Bool :=
  if Datum.lt stichtag novelle2019 then none else some (v != .sonstige)

example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .onkelNeffe = some true := by decide
example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .sonstige = some false := by decide
example : angehoerigenAusnahme ⟨2019, 5, 6⟩ .naheAngehoerige = none := by decide

/-- § 5 Abs 1 Z 6: Aufteilung innerhalb von zwei Jahren nach Rechtskraft. Maßgeblich ist der Tag des Abschlusses. Fällt das
    Ende des Zeitraums auf einen freien Tag, ist offen, ob er sich verschiebt. Bei Abschluss vor der Rechtskraft ist offen,
    ob die Vereinbarung erfasst ist (der Text sagt ‚nach‘). `none` bei Abschluss vor dem 7. Mai 2019. -/
def scheidungsfrist (rechtskraft abschluss : Datum) : Option Wertung :=
  if Datum.lt abschluss novelle2019 then none
  else
    let ende := Datum.plusJahre rechtskraft 2
    some (if Datum.lt abschluss rechtskraft then .offen
      else if Datum.le abschluss ende then .ja
      else if rechtskraft.jahr < 2000 then .nein
      else if abschluss.toTag ≤ Fristende.werktagAvg ende.toTag then .offen
      else .nein)

example : scheidungsfrist ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja := by decide +kernel
example : scheidungsfrist ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein := by decide +kernel
example : scheidungsfrist ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = some .offen := by decide +kernel
example : scheidungsfrist ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = some .offen := by decide +kernel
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
theorem noe_kaution_mindestens_bgld (stichtag : Datum) (e : Option Nat) (ht : Datum.lt stichtag paragraph36Ab = false) :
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
  noe_kaution_mindestens_bgld _ _ (by decide)

/-- § 36 Abs 6: Verfällt die Kaution? Vorausgesetzt ist, dass die Frist für die Auflage abgelaufen ist. Aufgehoben oder fristgerecht erfüllt: nein. Verspätet erfüllt: offen (der Text
    sagt nicht, ob die spätere Erfüllung die Kaution frei macht). Sonst hängt es an Vorsatz oder grober Fahrlässigkeit. -/
def kautionVerfaellt (stichtag : Datum) (erfuellt verspaetet aufgehoben : Bool) (vorsatzOderGrob : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag paragraph36Ab then none
  else some (if aufgehoben then .nein
    else if erfuellt then (if verspaetet then Wertung.und vorsatzOderGrob .offen else .nein)
    else vorsatzOderGrob)

example : kautionVerfaellt ⟨2026, 1, 1⟩ true false false .ja = some .nein := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ true true false .ja = some .offen := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ false false true .ja = some .nein := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ false false false .ja = some .ja := by decide
example : kautionVerfaellt ⟨2026, 1, 1⟩ false false false .offen = some .offen := by decide
example : kautionVerfaellt ⟨2014, 12, 31⟩ false false false .ja = none := by decide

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

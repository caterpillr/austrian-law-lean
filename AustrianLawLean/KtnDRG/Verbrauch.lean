import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Dienstrechtsgesetz 1994: Verbrauch, Verfall, Krankheit im Urlaub und Urlaubsersatzleistung (§§ 73, 74, 76, 170a)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000360, geltende Fassung am 1. Jänner 2027: § 73 (`LKT40017414`, seit 1. Jänner 2023),
§ 74 (`LKT40015355`, seit 1. März 2021), § 76 (`LKT40015359`, seit 1. März 2021), § 170a (`LKT40015366`, seit 1. März 2021).
§ 74 bis 28. Februar 2021 (`LKT40013457`) kannte das Hinwirken des Vorgesetzten (heute Abs 2) nicht; § 76 Abs 5 bis dahin
(`LKT40013460`) nannte § 80 Abs 6 nicht. Nach Art. Abs 12 einer Übergangsbestimmung (Anhang) trat der Verfall von Urlaub,
dessen Verbrauch bis 31. Dezember 2019 nicht möglich war und bis 31. Dezember 2020 gestattet wurde, aber wegen der
COVID-19-Krise unterblieb, erst mit 31. Dezember 2021 ein. Die Funktionen rechnen den Verfall für Urlaubsjahre ab 2020
(ihr reguläres Ende liegt nach dem 1. März 2021) und Krankheit und Ersatzleistung ab dem 1. März 2021.

## Quellen

§ 73 Abs 2: „… darf der Verbrauch des Erholungsurlaubes dieses Kalenderjahres ein Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat des Dienstverhältnisses nicht übersteigen.“
§ 74 Abs 1: „Der Anspruch auf Erholungsurlaub verfällt, wenn der Beamte den Erholungsurlaub nicht bis zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat. Ist der Verbrauch bis zu diesem Zeitpunkt aus dienstlichen Gründen, einem der Gründe des § 56 Abs. 2 erster Satz oder aufgrund eines Beschäftigungsverbotes nach elternschutzrechtlichen Bestimmungen nicht möglich, so tritt der Verfall erst mit Ablauf des folgenden Kalenderjahres ein. Hat der Beamte eine Karenz nach elternschutzrechtlichen Bestimmungen in Anspruch genommen, so wird der Verfallstermin um den Zeitraum der Karenz hinausgeschoben.“
§ 74 Abs 2: „Der Verfall tritt nicht ein, wenn es der Vorgesetzte oder die Dienstbehörde unterlassen hat, entsprechend dem § 45 Abs. 1a rechtzeitig, unmissverständlich und nachweislich auf die Inanspruchnahme des Erholungsurlaubes durch den jeweiligen Beamten hinzuwirken.“
§ 76 Abs 1: „… so sind, wenn die Erkrankung länger als drei Kalendertage gedauert hat, so viele Stunden auf das Urlaubsausmaß nicht anzurechnen, wie der Beamte während der Tage seiner Erkrankung nach dem Dienstplan Dienst zu leisten hätte.“
§ 170a Abs 2: „Die Urlaubsersatzleistung gebührt nicht … 2. wenn das Dienstverhältnis nach § 20 Abs. 1 Z 3 oder 4 aufgelöst wurde.“
§ 170a Abs 6: „Die Ersatzleistung für eine Urlaubsstunde ist durch die Teilung des die Bemessungsgrundlage bildenden Betrages durch die Zahl 173,2 zu ermitteln.“

## Lesarten

* **Verlängerung und Karenz** werden nacheinander angewendet: zuerst das Folgejahr des § 74 Abs 1 zweiter Satz, dann die Tage der
  Karenz.
* **Kein Wochenende.** Der Verfall ist ein Zeitablauf; das Modell verschiebt den 31. Dezember nicht.
* **§ 74 Abs 2** gilt auch für den verlängerten Termin.
* **Zu den Verpflichtungen des § 76 Abs 2** zählen die Mitteilung nach drei Tagen und das Zeugnis beim Wiederantritt; im Ausland ohne
  stationäre oder ambulante Behandlung in einer Krankenanstalt dazu die behördliche Bestätigung. Mit dem Wort ‚dieser Verpflichtungen‘
  sind alle gemeint.
* **Nichts runden.** Für Zwölftel des § 73 Abs 2 und für die Ersatzleistung ordnet der Text keine Rundung an: Ergebnisse sind Brüche.

## Spannungen

### Keine Urlaubsersatzleistung nach der Entlassung, aber Unionsrecht kennt keinen Grund der Beendigung
**Art:** Unionsrecht

**Wortlaut:** § 170a Abs 2 Z 2 „Die Urlaubsersatzleistung gebührt nicht … wenn das Dienstverhältnis nach § 20 Abs. 1 Z 3 oder 4 aufgelöst wurde.“ (`LKT40015366`; Z 3 ist die Entlassung, Z 4 der Amtsverlust nach § 27 Abs 1 StGB)

**Rechtsprechung:** EuGH 25. November 2021, C-233/20, job-medium: »… dass er einer nationalen Vorschrift entgegensteht, wonach eine Urlaubsersatzleistung für das laufende letzte Arbeitsjahr nicht gebührt, wenn der Arbeitnehmer bzw. die Arbeitnehmerin das Arbeitsverhältnis ohne wichtigen Grund vorzeitig einseitig beendet.«

**Modell:** Das Urteil betrifft den unberechtigten vorzeitigen Austritt eines Angestellten; die Entlassung eines Beamten entscheidet es
nicht (Übertragung: Analogie). `anspruchNachWortlaut` sagt bei Entlassung und Amtsverlust `nein`, `anspruch` sagt `offen`.

## Befunde

* Der Urlaub eines Jahres verfällt frühestens mit dem 31. Dezember des Folgejahres (`verfall_fruehestens`).
* Ohne nachweisliches Hinwirken des Dienstgebers verfällt er nicht (`ohne_hinwirken_kein_verfall`).
* Nach drei Krankheitstagen wird nichts gutgeschrieben, ab dem vierten alle Stunden der Krankheit (Beispiele).
* Die Ersatzleistung deckt je Jahr höchstens vier Wochendienstzeiten (`ersatzStunden_hoechstens`).

## Rechtsprechung

RIS-Suche am 1. Jänner 2027 (VwGH, Rechtssätze zu § 74, § 76 und § 170a K-DRG 1994): kein Treffer. Zu § 13e GehG (Bund) führt das RIS
Rechtssätze zur Richtlinie 2003/88/EG; sie betreffen andere Fragen (Bemessung, weitergehender nationaler Urlaub) und sind nicht übertragen.

## Nicht modelliert

@nicht-modelliert 20000360/p170a/abs7: Zuordnung der Leistung an die Erben; keine Rechnung.
@nicht-modelliert 20000360/p73/abs1: Festlegung nach dienstlichen Interessen; Wertung ohne Zahl außer der Hälfte ungeteilt.

* § 73 Abs 1 (Festlegung und Anspruch auf die Hälfte ungeteilt): Wertung ‚zwingende dienstliche Gründe‘.
* § 75 (Vorgriff auf das nächste Jahr): eine Befugnis, kein Anspruch.
* § 76 Abs 2 letzter Fall der Nachholung bei Hinderung: in `mitgeteilt` enthalten (Wertung).
* § 170a Abs 5 Z 4 und 5: welche Nebengebühren und Zulagen zählen, ist Eingabe; Abs 7 (Erben): keine Zahl.
* § 81 (Rückberufung): Verfahren und Reisekosten.
-/
-- Modultabelle: §§ 73, 74, 76, 170a K-DRG 1994: Verfall, Krankheit, Ersatzleistung | `verfall_fruehestens`, `ersatzStunden_hoechstens`

namespace AustrianLawLean.KtnDRG.Verbrauch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 73 Abs 2: das höchste Ausmaß, das vom Urlaub des Jahres verbraucht werden darf, in den ersten zwölf Monaten des
öffentlich-rechtlichen Dienstverhältnisses und im Jahr des Endes oder des Ruhestandes: ein Zwölftel je begonnenen Monat.
Wer nach § 72 Abs 1 aus dem Vertragsdienst kommt, hat im ersten Jahr den vollen Urlaub. `none` bei mehr als zwölf Monaten.
@key 20000360/p73/abs2 -/
def verbrauchsgrenze (jahresausmass monate : Nat) (beschraenkt ausVertragsdienst : Bool) : Option Rat :=
  if monate > 12 then none
  else if !beschraenkt || ausVertragsdienst then some (jahresausmass : Rat)
  else some ((jahresausmass : Rat) * (monate : Rat) / 12)

/-- Der Grund, aus dem der Urlaub bis zum 31. Dezember des Folgejahres nicht verbraucht werden konnte (§ 74 Abs 1
zweiter Satz). -/
inductive Hinderung where
  | keine
  | dienstlicheGruende
  /-- Krankheit, Unfall oder Gebrechen (§ 56 Abs 2 erster Satz). -/
  | krankheit
  | beschaeftigungsverbot
  deriving DecidableEq, Repr

/-- § 74 Abs 1: der Tag, mit dessen Ablauf der Urlaub des Jahres `urlaubsjahr` verfällt (ohne Abs 2), `karenzTage` die
Tage einer Karenz nach Elternschutzrecht. Vor dem Urlaubsjahr 2020 `none`.
@key 20000360/p74/abs1 -/
def verfallEnde (urlaubsjahr : Nat) (h : Hinderung) (karenzTage : Nat) : Option Datum :=
  if urlaubsjahr < 2020 then none
  else
    let jahr := if h = .keine then urlaubsjahr + 1 else urlaubsjahr + 2
    some (Datum.plusTage ⟨jahr, 12, 31⟩ karenzTage)

/-- § 74 Abs 2: ob der Urlaub am Tag `tag` verfallen ist. `hingewirkt` sagt, ob der Vorgesetzte oder die Dienstbehörde
rechtzeitig, unmissverständlich und nachweislich auf den Verbrauch hingewirkt hat. Steht fest, dass der Termin noch nicht
vorbei ist, ist die Antwort `nein`.
@key 20000360/p74/abs2 -/
def verfallen (urlaubsjahr : Nat) (h : Hinderung) (karenzTage : Nat) (hingewirkt : Wertung) (tag : Datum) :
    Option Wertung :=
  match verfallEnde urlaubsjahr h karenzTage with
  | none => none
  | some e => if Datum.le tag e then some .nein else some hingewirkt

/-- Die Tatsachen zur Krankheit während des Urlaubs (§ 76 Abs 1 bis 3). -/
structure Krankheit where
  /-- Dauer der Erkrankung in Kalendertagen. -/
  kalendertage : Nat
  /-- Dienststunden laut Dienstplan an diesen Tagen. -/
  dienststunden : Nat
  vorsatzOderGrobeFahrlaessigkeit : Wertung
  /-- Mitteilung nach dreitägiger Dauer unverzüglich (oder unmittelbar nach Wegfall eines Hindernisses). -/
  mitgeteilt : Wertung
  /-- Ärztliches Zeugnis oder Bestätigung des Versicherungsträgers ohne schuldhafte Verzögerung vorgelegt. -/
  zeugnis : Wertung
  imAusland : Bool
  /-- Behandlung stationär oder ambulant in einer Krankenanstalt mit deren Bestätigung. -/
  krankenanstalt : Bool
  /-- Behördliche Bestätigung über die Zulassung der Ärztin oder des Arztes beigelegt. -/
  behoerdlichBestaetigt : Bool
  /-- Dem Erholungszweck widersprechende Erwerbstätigkeit, mit der die Erkrankung ursächlich zusammenhängt (Abs 3). -/
  erwerbUrsaechlich : Wertung

/-- Wie viele Stunden nach § 76 nicht auf das Urlaubsausmaß angerechnet werden. -/
inductive Gutschrift where
  | stunden (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 1 bis 3: ob die Dienststunden der Krankheitstage gutgeschrieben werden, ab dem 1. März 2021; davor `none`.
Feststehende Ausschlüsse gehen offenen Wertungen vor. Abs 4 (Unfall) und Abs 5 (Pflege eines Angehörigen) rechnen ebenso.
@key 20000360/p76/abs1
@key 20000360/p76/abs2
@key 20000360/p76/abs3
@key 20000360/p76/abs4
@key 20000360/p76/abs5 -/
def gutschrift (stichtag : Datum) (k : Krankheit) : Option Gutschrift :=
  if Datum.lt stichtag ⟨2021, 3, 1⟩ then none
  else if k.kalendertage ≤ 3 then some (.stunden 0)
  else if k.vorsatzOderGrobeFahrlaessigkeit = .ja ∨ k.erwerbUrsaechlich = .ja ∨ k.mitgeteilt = .nein ∨ k.zeugnis = .nein
      ∨ (k.imAusland = true ∧ k.krankenanstalt = false ∧ k.behoerdlichBestaetigt = false) then some (.stunden 0)
  else if k.vorsatzOderGrobeFahrlaessigkeit = .nein ∧ k.erwerbUrsaechlich = .nein ∧ k.mitgeteilt = .ja ∧ k.zeugnis = .ja then
    some (.stunden k.dienststunden)
  else some .offen

/-- Wie das Dienstverhältnis endet oder der Dienststand verlassen wird. -/
inductive Ausscheiden where
  | ruhestand
  | austritt
  | tod
  /-- Auflösung nach § 20 Abs 1 Z 3 (Entlassung). -/
  | entlassung
  /-- Auflösung nach § 20 Abs 1 Z 4 (Amtsverlust). -/
  | amtsverlust
  /-- Anderer Auflösungsgrund nach § 20 Abs 1. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 170a Abs 1 und 2 Z 2 nach dem Wortlaut: nicht bei Entlassung und Amtsverlust, und nicht, wer unmittelbar in ein
anderes Dienstverhältnis zum Land übernommen wird.
@key 20000360/p170a/abs1
@key 20000360/p170a/abs2 -/
def anspruchNachWortlaut (a : Ausscheiden) (uebernahmeLand : Bool) : Bool :=
  if uebernahmeLand then false else a ≠ .entlassung ∧ a ≠ .amtsverlust

/-- § 170a samt der Spannung zum Unionsrecht: bei Entlassung und Amtsverlust `offen` (siehe Kopf). `stichtag` ist der Tag des
Ausscheidens; vor dem 1. März 2021 `none`. -/
def anspruch (stichtag : Datum) (a : Ausscheiden) (uebernahmeLand : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 3, 1⟩ then none
  else if uebernahmeLand then some .nein
  else if anspruchNachWortlaut a uebernahmeLand then some .ja else some .offen

/-- § 170a Abs 3 und 4: die ersatzleistungsfähigen Stunden eines Kalenderjahres. `wochendienstzeit` ist die dem
durchschnittlichen Beschäftigungsausmaß entsprechende Wochendienstzeit in Stunden; für das laufende Jahr wird im Verhältnis
`diensttage` zu `jahresTage` verkürzt, dann wird der Verbrauch abgezogen. Vom Urlaub, den die Beamtin oder der Beamte trotz
Hinwirkens nicht verbraucht hat und verbrauchen konnte (Abs 2 Z 1), wird nichts abgegolten (`nichtVerbrauchtTrotzHinwirken`).
Für ein abgelaufenes Jahr ist `diensttage = jahresTage`. `none` bei unmöglichen Eingaben.
@key 20000360/p170a/abs3
@key 20000360/p170a/abs4 -/
def ersatzStunden (stichtag : Datum) (wochendienstzeit : Rat) (diensttage jahresTage : Nat) (verbraucht nichtVerbrauchtTrotzHinwirken : Rat) :
    Option Rat :=
  if Datum.lt stichtag ⟨2021, 3, 1⟩ then none
  else if (jahresTage ≠ 365 ∧ jahresTage ≠ 366) ∨ diensttage > jahresTage ∨ wochendienstzeit < 0 ∨ verbraucht < 0
      ∨ nichtVerbrauchtTrotzHinwirken < 0 then none
  else
    let rest := 4 * wochendienstzeit * (diensttage : Rat) / (jahresTage : Rat) - verbraucht - nichtVerbrauchtTrotzHinwirken
    some (if rest < 0 then 0 else rest)

/-- § 170a Abs 5: die Bemessungsgrundlage in Cent aus vollem Monatsbezug, einem Sechstel davon als aliquote
Sonderzahlungen, pauschalierten Nebengebühren und Ausgleichszulage. @key 20000360/p170a/abs5 -/
def bemessungsgrundlage (monatsbezug pauschale ausgleichszulage : Nat) : Rat :=
  (monatsbezug : Rat) + (monatsbezug : Rat) / 6 + pauschale + ausgleichszulage

/-- § 170a Abs 6: die Ersatzleistung in Cent, Bemessungsgrundlage durch 173,2 mal Stunden. @key 20000360/p170a/abs6 -/
def ersatzbetrag (grundlage stunden : Rat) : Rat :=
  grundlage / (1732 / 10) * stunden

/-! ## Sätze -/

theorem verbrauchsgrenze_nie_mehr (a m : Nat) (b v : Bool) (g : Rat) (h : verbrauchsgrenze a m b v = some g)
    (hm : m = 12) : g = (a : Rat) := by
  subst hm
  unfold verbrauchsgrenze at h
  rw [ite_eq_right (by omega)] at h
  split at h
  · cases h; rfl
  · cases h
    have h12 : ((12 : Nat) : Rat) = 12 := rfl
    rw [h12]
    exact Rat.mul_div_cancel (by decide)

/-- Der Verfall tritt nie vor Ablauf des 31. Dezember des Folgejahres ein (hier ohne Karenz). -/
theorem verfall_fruehestens (j : Nat) (h : Hinderung) (e : Datum) (he : verfallEnde j h 0 = some e)
    (hp : Datum.plusTage ⟨j + 1, 12, 31⟩ 0 = ⟨j + 1, 12, 31⟩ ∧ Datum.plusTage ⟨j + 2, 12, 31⟩ 0 = ⟨j + 2, 12, 31⟩) :
    j + 1 ≤ e.jahr := by
  unfold verfallEnde at he
  split at he
  · cases he
  · dsimp only at he
    by_cases hh : h = .keine
    · rw [ite_eq_left hh, hp.1] at he
      cases he
      exact Nat.le_refl _
    · rw [ite_eq_right hh, hp.2] at he
      cases he
      exact Nat.le_succ _

theorem ohne_hinwirken_kein_verfall (j k : Nat) (h : Hinderung) (t : Datum) (hj : 2020 ≤ j) :
    verfallen j h k .nein t = some .nein := by
  unfold verfallen verfallEnde
  rw [ite_eq_right (by omega)]
  dsimp only
  split <;> exact ite_self _

theorem kurze_krankheit_zaehlt_nie (t : Datum) (k : Krankheit) (ht : Datum.lt t ⟨2021, 3, 1⟩ = false)
    (h : k.kalendertage ≤ 3) : gutschrift t k = some (.stunden 0) := by
  unfold gutschrift
  rw [ite_eq_right (by simp [ht]), ite_eq_left h]

/-- Wer nach drei Tagen nicht mitteilt, bekommt nichts gutgeschrieben, auch wenn alles andere offen ist. -/
theorem ohne_mitteilung_nichts (t : Datum) (k : Krankheit) (ht : Datum.lt t ⟨2021, 3, 1⟩ = false)
    (h : k.mitgeteilt = .nein) : gutschrift t k = some (.stunden 0) := by
  unfold gutschrift
  rw [ite_eq_right (by simp [ht])]
  split
  · rfl
  · rw [ite_eq_left (Or.inr (Or.inr (Or.inl h)))]

theorem ersatzStunden_hoechstens (t : Datum) (w r v n : Rat) (d j : Nat) (h : ersatzStunden t w d j v n = some r)
    (hr : 4 * w * (d : Rat) / (j : Rat) ≤ 4 * w) (hv : 0 ≤ v) (hn : 0 ≤ n) (hw : 0 ≤ 4 * w) : r ≤ 4 * w := by
  unfold ersatzStunden at h
  split at h
  · cases h
  split at h
  · cases h
  · dsimp only at h
    cases h
    split
    · exact hw
    · grind

/-! ## Beispiele an den Grenzen -/

example : verbrauchsgrenze 224 3 true false = some 56 := by decide +kernel
example : verbrauchsgrenze 224 3 false false = some 224 := by decide +kernel
example : verbrauchsgrenze 224 3 true true = some 224 := by decide +kernel
example : verbrauchsgrenze 224 13 true false = none := by decide +kernel

example : verfallEnde 2026 .keine 0 = some ⟨2027, 12, 31⟩ := by decide +kernel
example : verfallEnde 2026 .krankheit 0 = some ⟨2028, 12, 31⟩ := by decide +kernel
example : verfallEnde 2026 .keine 31 = some ⟨2028, 1, 31⟩ := by decide +kernel
example : verfallEnde 2019 .keine 0 = none := by decide +kernel
example : verfallen 2026 .keine 0 .ja ⟨2027, 12, 31⟩ = some .nein := by decide +kernel
example : verfallen 2026 .keine 0 .ja ⟨2028, 1, 1⟩ = some .ja := by decide +kernel
example : verfallen 2026 .keine 0 .offen ⟨2028, 1, 1⟩ = some .offen := by decide +kernel
example : verfallen 2026 .keine 0 .nein ⟨2030, 1, 1⟩ = some .nein := by decide +kernel

/-- Muster: vier Krankheitstage im Inland, alles ordnungsgemäß, 32 Dienststunden. -/
def musterKrankheit : Krankheit :=
  { kalendertage := 4, dienststunden := 32, vorsatzOderGrobeFahrlaessigkeit := .nein, mitgeteilt := .ja, zeugnis := .ja,
    imAusland := false, krankenanstalt := false, behoerdlichBestaetigt := false, erwerbUrsaechlich := .nein }

example : gutschrift ⟨2027, 1, 1⟩ musterKrankheit = some (.stunden 32) := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with kalendertage := 3 } = some (.stunden 0) := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with zeugnis := .offen } = some .offen := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with zeugnis := .nein } = some (.stunden 0) := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with vorsatzOderGrobeFahrlaessigkeit := .ja } = some (.stunden 0) := by
  decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with erwerbUrsaechlich := .ja } = some (.stunden 0) := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with imAusland := true } = some (.stunden 0) := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with imAusland := true, krankenanstalt := true }
    = some (.stunden 32) := by decide +kernel
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with imAusland := true, behoerdlichBestaetigt := true }
    = some (.stunden 32) := by decide +kernel
example : gutschrift ⟨2021, 2, 28⟩ musterKrankheit = none := by decide +kernel
example : gutschrift ⟨2021, 3, 1⟩ musterKrankheit = some (.stunden 32) := by decide +kernel

example : anspruch ⟨2027, 1, 1⟩ .ruhestand false = some .ja := by decide +kernel
example : anspruch ⟨2027, 1, 1⟩ .austritt false = some .ja := by decide +kernel
example : anspruch ⟨2027, 1, 1⟩ .tod false = some .ja := by decide +kernel
example : anspruch ⟨2027, 1, 1⟩ .sonstige false = some .ja := by decide +kernel
example : anspruch ⟨2027, 1, 1⟩ .entlassung false = some .offen := by decide +kernel
example : anspruch ⟨2027, 1, 1⟩ .amtsverlust false = some .offen := by decide +kernel
example : anspruchNachWortlaut .entlassung false = false := by decide
example : anspruch ⟨2021, 2, 28⟩ .ruhestand false = none := by decide +kernel
example : anspruch ⟨2021, 3, 1⟩ .ruhestand false = some .ja := by decide +kernel
example : anspruch ⟨2027, 1, 1⟩ .ruhestand true = some .nein := by decide +kernel

example : ersatzStunden ⟨2027, 1, 1⟩ 40 365 365 0 0 = some 160 := by decide +kernel
example : ersatzStunden ⟨2027, 1, 1⟩ 40 73 365 8 0 = some 24 := by decide +kernel
example : ersatzStunden ⟨2027, 1, 1⟩ 40 365 365 200 0 = some 0 := by decide +kernel
example : ersatzStunden ⟨2027, 1, 1⟩ 40 365 365 0 40 = some 120 := by decide +kernel
example : ersatzStunden ⟨2027, 1, 1⟩ 40 366 365 0 0 = none := by decide +kernel
example : bemessungsgrundlage 300000 0 0 = 350000 := by decide +kernel
example : ersatzbetrag 173200 10 = 10000 := by decide +kernel
example : verbrauchsgrenze_nie_mehr 224 12 true false 224 (by decide +kernel) rfl
    = verbrauchsgrenze_nie_mehr 224 12 true false 224 (by decide +kernel) rfl := rfl
example : 2027 ≤ (⟨2027, 12, 31⟩ : Datum).jahr :=
  verfall_fruehestens 2026 .keine ⟨2027, 12, 31⟩ (by decide +kernel) ⟨by decide +kernel, by decide +kernel⟩
example : verfallen 2026 .keine 0 .nein ⟨2035, 1, 1⟩ = some .nein :=
  ohne_hinwirken_kein_verfall 2026 0 .keine ⟨2035, 1, 1⟩ (by omega)
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with kalendertage := 2 } = some (.stunden 0) :=
  kurze_krankheit_zaehlt_nie _ _ (by decide +kernel) (by decide)
example : gutschrift ⟨2027, 1, 1⟩ { musterKrankheit with mitgeteilt := .nein } = some (.stunden 0) :=
  ohne_mitteilung_nichts _ _ (by decide +kernel) rfl
example : (24 : Rat) ≤ 4 * 40 :=
  ersatzStunden_hoechstens ⟨2027, 1, 1⟩ 40 24 8 0 73 365 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

end AustrianLawLean.KtnDRG.Verbrauch

import AustrianLawLean.HebG.Berechtigung
import AustrianLawLean.HebG.Pflichten

/-!
# Verwaltungsstrafen nach dem Hebammengesetz (§ 54a HebG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. § 54a (`NOR40243911`, ab 25. Mai 2022); davor vom 4. Juli 2008 bis
24. Mai 2022 (`NOR40099851`). Dazu § 6 bis zum 29. Oktober 2019 (`NOR12137379`), § 6a (`NOR40217996`) und § 22 Abs 1 VStG
(`NOR40147707`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 54a Abs 1 HebG:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 3 600 Euro zu bestrafen, wer
  1. eine Tätigkeit als Hebamme ausübt, ohne hiezu nach diesem Bundesgesetz oder nach anderen gesetzlichen Vorschriften
  berechtigt zu sein, oder“ … „4. durch Handlungen oder Unterlassungen den im § 4 Abs. 1, § 5, § 6, § 7 Abs. 1, § 8 Abs. 1,
  § 9, § 10, § 12 Abs. 2b Z 2, § 17 Abs. 1, § 18, § 19 Abs. 2 und 4, § 20, § 21 Abs. 2 und 3, § 42a Abs. 1, § 42c Abs. 1 oder
  § 51 enthaltenen Anordnungen oder Verboten zuwiderhandelt, oder“
* **§ 54a Abs 2 HebG:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Funktionen rechnen ab dem 4. Juli 2008 (Tag laut RIS); davor `none`. Maßgeblich ist der Tag der Tat. Die Fassung bis zum
24. Mai 2022 nennt in Z 4 nicht § 12 Abs 2b Z 2 und enthält die Subsidiarität gegenüber gerichtlich strafbaren Handlungen
selbst; ab dem 25. Mai 2022 folgt sie aus § 22 Abs 1 VStG. Eine Pflicht, die es am Tag der Tat noch nicht gab (§ 6a vor dem
30. Oktober 2019, § 9a vor dem 25. Oktober 2013, § 12 Abs 2b Z 2 vor dem 25. Mai 2022), ergibt ‚nicht erfasst‘.

*Annahme:* Bei § 1 Abs 2 VStG (`NOR40147705`: Die Strafe richtet sich nach dem Recht zur Zeit der Tat, außer das Recht zur Zeit
der Entscheidung wäre in seiner Gesamtauswirkung günstiger) gibt es keinen Tag der Entscheidung; der Günstigkeitsvergleich ist
nicht gerechnet.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 mit ‚HebG 1994 §54a‘ bei Justiz, VwGH und LVwG: keine Treffer.

## Befunde

* **Anzeigepflicht seit 2019 nicht mehr in Z 4 genannt** (`anzeige_2019_nicht_mehr_genannt`): Die Pflicht zur Anzeige bei
  Verdacht einer Unterschiebung oder Aussetzung stand bis zum 29. Oktober 2019 in § 6 Abs 5 und war über die Nennung von
  ‚§ 6‘ erfasst. Seit dem 30. Oktober 2019 steht sie mit den weiteren Anzeigefällen in § 6a, den § 54a Abs 1 Z 4 weder in der
  Fassung bis 2022 noch in der geltenden nennt. Ebenso ist die Aufklärungspflicht des § 9a nicht genannt, nur § 9.
  Festgehalten ist der Wortlaut; ob dahinter eine Absicht steht, sagt der Text nicht, und andere Strafnormen sind nicht geprüft
  (*Lesart*: ‚§ 6‘ und ‚§ 9‘ meinen nicht auch § 6a und § 9a). Ob ein Verstoß dennoch erfasst ist, weil Z 4 den ganzen § 6
  nennt und § 6 Abs 1 die Berufsausübung ‚unter Einhaltung der hiefür geltenden Vorschriften‘ verlangt, lässt das Modell
  `offen`.
* § 61d Abs 1 Z 2 nennt für die Anzeige noch ‚§ 6 Abs. 5‘, obwohl die Anzeigepflicht seit 2019 in § 6a steht.
* § 3 (Beiziehungspflicht der Schwangeren) ist in Z 4 nicht genannt.

## Nicht modelliert

* Verschulden (§ 5 VStG), Verjährung (§ 31 VStG, siehe `VStG.Verjaehrung`), Strafbemessung (§ 19 VStG), Verfall.
* § 1 Abs 2 VStG (günstigeres Recht zur Zeit der Entscheidung): Etwa bei einer unterlassenen Anzeige vom 29. Oktober 2019, über
  die heute entschieden wird, kann das spätere Recht günstiger sein.
* § 54a Abs 3 (die Geldstrafen fließen dem Österreichischen Hebammengremium zu), § 54 (außer Kraft).
* Die Verordnungen nach dem HebG, deren Verletzung Z 5 erfasst.
* @nicht-modelliert 10010804/p54a/abs3: Verwendung der Geldstrafen.

-/

-- Modultabelle: § 54a HebG | `gerichtlich_geht_vor`, `nicht_genannt_nie_uebertretung`

namespace AustrianLawLean.HebG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Berechtigung (hoechststrafeHebG)

/-- Die beiden gelesenen Fassungen des § 54a. -/
inductive Fassung where
  /-- 4. Juli 2008 bis 24. Mai 2022 -/
  | alt
  /-- ab 25. Mai 2022 -/
  | neu
  deriving DecidableEq

/-- Die Fassung am Tag der Tat; `none` vor dem 4. Juli 2008. -/
def fassung (stichtag : Datum) : Option Fassung :=
  if Datum.lt stichtag ⟨2008, 7, 4⟩ then none
  else if Datum.lt stichtag ⟨2022, 5, 25⟩ then some .alt else some .neu

example : fassung ⟨2008, 7, 3⟩ = none := by decide +kernel
example : fassung ⟨2008, 7, 4⟩ = some .alt := by decide +kernel
example : fassung ⟨2022, 5, 24⟩ = some .alt := by decide +kernel
example : fassung ⟨2022, 5, 25⟩ = some .neu := by decide +kernel

/-- Pflichten und Verbote, nach denen Z 4 fragen kann (auch solche, die Z 4 nicht nennt). -/
inductive Anordnung where
  | p3Beiziehung
  | p4Abs1
  | p5
  | p6
  | p6aAnzeige
  | p7Abs1
  | p8Abs1
  | p9
  | p9aAufklaerung
  | p10
  | p12Abs2bZ2
  | p17Abs1
  | p18
  | p19Abs2
  | p19Abs4
  | p20
  | p21Abs2
  | p21Abs3
  | p42aAbs1
  | p42cAbs1
  | p51
  deriving DecidableEq

/-- Gab es die Pflicht am Tag `tag` schon? § 6a seit 30. Oktober 2019, § 9a seit 25. Oktober 2013 (§ 62a Abs 6 Z 3),
§ 12 Abs 2b Z 2 seit 25. Mai 2022 (§ 62a Abs 13). Die übrigen nennt schon Z 4 in der Fassung ab 2008 bzw. § 3. -/
def besteht (tag : Datum) : Anordnung → Bool
  | .p6aAnzeige => !Datum.lt tag ⟨2019, 10, 30⟩
  | .p9aAufklaerung => !Datum.lt tag ⟨2013, 10, 25⟩
  | .p12Abs2bZ2 => !Datum.lt tag ⟨2022, 5, 25⟩
  | _ => true

/-- § 54a Abs 1 Z 4: Nennt die Fassung die Bestimmung?
@key 10010804/p54a/abs1/z4 -/
def genannt (f : Fassung) : Anordnung → Bool
  | .p3Beiziehung | .p6aAnzeige | .p9aAufklaerung => false
  | .p12Abs2bZ2 => f = .neu
  | _ => true

example : genannt .neu .p5 = true ∧ genannt .neu .p3Beiziehung = false := by decide

/-- § 6 Abs 5 aF und § 6a Abs 2: die Anzeige bei Unterschiebung oder Aussetzung, wo sie am Tag der Tat stand. Bis zum
29. Oktober 2019 steht sie in § 6, danach in § 6a. -/
def anzeigeAnordnung (tag : Datum) : Anordnung :=
  if Datum.lt tag ⟨2019, 10, 30⟩ then .p6 else .p6aAnzeige

/-- Die Anzeige bei Unterschiebung oder Aussetzung: bis 29. Oktober 2019 von Z 4 genannt, seither in beiden Fassungen nicht.
Entfaltet nur `genannt` und `anzeigeAnordnung`. -/
theorem anzeige_2019_nicht_mehr_genannt (tag : Datum) (f : Fassung) :
    genannt f (anzeigeAnordnung tag) = Datum.lt tag ⟨2019, 10, 30⟩ := by
  unfold anzeigeAnordnung
  cases h : Datum.lt tag ⟨2019, 10, 30⟩ <;> cases f <;> simp [genannt]

example : genannt .alt (anzeigeAnordnung ⟨2019, 10, 29⟩) = true := by
  rw [anzeige_2019_nicht_mehr_genannt]; decide +kernel
example : genannt .alt (anzeigeAnordnung ⟨2019, 10, 30⟩) = false := by
  rw [anzeige_2019_nicht_mehr_genannt]; decide +kernel
example : genannt .neu (anzeigeAnordnung ⟨2026, 12, 29⟩) = false := by
  rw [anzeige_2019_nicht_mehr_genannt]; decide +kernel

/-- § 12 Abs 2b Z 2 (Aufklärung beim partiellen Zugang) ist erst in der Fassung ab 2022 genannt. Entfaltet nur `genannt`. -/
theorem partielle_aufklaerung_erst_seit_2022 (f : Fassung) : genannt f .p12Abs2bZ2 = true ↔ f = .neu := by
  cases f <;> simp [genannt]

/-- Die Tatbestände des § 54a Abs 1. -/
inductive Tatbestand where
  /-- Z 1 (Tätigkeit ohne Berechtigung) und Z 2 (Heranziehen einer nicht berechtigten Person). -/
  | ohneBerechtigung (taetigkeit berechtigtNachHebG berechtigtNachAnderem : Wertung)
  /-- Z 3: Tätigkeit unter der Berufsbezeichnung oder Führen der Bezeichnung ohne Berechtigung. -/
  | bezeichnung (fuehrtOderTaetigOhneBerechtigung : Wertung)
  /-- Z 4: Zuwiderhandeln gegen eine Anordnung oder ein Verbot. -/
  | zuwiderhandeln (a : Anordnung) (zuwidergehandelt : Wertung)
  /-- Z 5: Zuwiderhandeln gegen eine Verordnung nach dem HebG. -/
  | verordnung (zuwidergehandelt : Wertung)

/-- Erfüllt das Verhalten eine Ziffer? Z 1 und 2: Tätigkeit ausgeübt (Z 1) bzw. Person zu ihr herangezogen (Z 2), und diese ist
weder nach dem HebG noch nach anderen Vorschriften berechtigt. Z 4: eine genannte Bestimmung. Bei einer nicht genannten Pflicht
der Hebamme bleibt offen, ob der Verstoß über § 6 Abs 1 (‚unter Einhaltung der hiefür geltenden Vorschriften‘) erfasst ist; § 3
ist eine Pflicht der Schwangeren und daher nicht erfasst.
@key 10010804/p54a/abs1/z1
@key 10010804/p54a/abs1/z2
@key 10010804/p54a/abs1/z3
@key 10010804/p54a/abs1/z5 -/
def erfuellt (f : Fassung) : Tatbestand → Wertung
  | .ohneBerechtigung t h a => Wertung.und t (Wertung.und h.nicht a.nicht)
  | .bezeichnung b => b
  | .zuwiderhandeln a z =>
    if genannt f a then z else if a = .p3Beiziehung then .nein else Wertung.und z .offen
  | .verordnung z => z

/-- Wie `erfuellt`, aber eine Pflicht, die es am Tag der Tat noch nicht gab, kann nicht verletzt werden. -/
def erfuelltAm (tag : Datum) (f : Fassung) (t : Tatbestand) : Wertung :=
  match t with
  | .zuwiderhandeln a _ => if besteht tag a then erfuellt f t else .nein
  | _ => erfuellt f t

/-- Ergebnis für § 54a. -/
inductive Befund where
  /-- Verwaltungsübertretung, Geldstrafe bis zum genannten Betrag in Euro -/
  | uebertretung (bisEuro : Nat)
  /-- die Tat ist gerichtlich strafbar; keine Verwaltungsübertretung nach § 54a -/
  | gerichtlich
  /-- § 54a erfasst das Verhalten nicht; über andere Strafnormen sagt das nichts -/
  | nichtErfasst
  | offen
  deriving DecidableEq

/-- § 54a Abs 1 (mit § 22 Abs 1 VStG bzw. dem Vorbehalt der alten Fassung): Befund für die Tat am Tag `stichtag`. Feststehend nicht
erfüllte Tatbestände schlagen offene Fragen zur gerichtlichen Strafbarkeit. Maßgeblich ist das Recht am Tag der Tat; ein günstigeres
späteres Recht (§ 1 Abs 2 VStG) ist nicht gerechnet.
@key 10010804/p54a/abs1/satz1 -/
def befund (stichtag : Datum) (t : Tatbestand) (gerichtlichStrafbar : Wertung) : Option Befund :=
  (fassung stichtag).map fun f =>
    match erfuelltAm stichtag f t with
    | .nein => .nichtErfasst
    | e => match gerichtlichStrafbar, e with
      | .ja, _ => .gerichtlich
      | .nein, .ja => .uebertretung hoechststrafeHebG
      | _, _ => .offen

/-- § 54a Abs 1 Z 4: Eine nicht genannte Bestimmung ergibt nach dem Modell nie eine Übertretung (`offen` oder nicht erfasst). -/
theorem nicht_genannt_nie_uebertretung (tag : Datum) (a : Anordnung) (z g : Wertung) (n : Nat)
    (h : ∀ f, fassung tag = some f → genannt f a = false) :
    befund tag (.zuwiderhandeln a z) g ≠ some (.uebertretung n) := by
  unfold befund
  cases hf : fassung tag with
  | none => simp
  | some f =>
    simp [erfuelltAm, erfuellt, h f hf]
    cases besteht tag a <;> cases a <;> cases z <;> cases g <;> simp [Wertung.und]

/-- Ist die ausübende bzw. herangezogene Person nach dem HebG berechtigt, sind Z 1 und 2 nicht erfüllt. (Wer selbst berechtigt ist
und eine nicht berechtigte Person heranzieht, fällt unter Z 2: Die Eingaben betreffen die ausübende Person.) -/
theorem berechtigt_nicht_erfasst (tag : Datum) (f : Fassung) (t a g : Wertung)
    (hf : fassung tag = some f) : befund tag (.ohneBerechtigung t .ja a) g = some .nichtErfasst := by
  cases t <;> cases a <;> simp [befund, hf, erfuelltAm, erfuellt, Wertung.und, Wertung.nicht]

/-- Ist das Verhalten gerichtlich strafbar und eine Ziffer nicht sicher unerfüllt, ist es keine Verwaltungsübertretung. -/
theorem gerichtlich_geht_vor (tag : Datum) (f : Fassung) (t : Tatbestand) (hf : fassung tag = some f)
    (he : erfuelltAm tag f t ≠ .nein) : befund tag t .ja = some .gerichtlich := by
  cases h : erfuelltAm tag f t <;> simp [befund, hf, h] at he ⊢

/-- § 54a Abs 1: Ein Befund mit Strafe nennt immer den Höchstbetrag von 3 600 Euro. -/
theorem uebertretung_nur_bis_3600 (tag : Datum) (t : Tatbestand) (g : Wertung) (n : Nat)
    (h : befund tag t g = some (.uebertretung n)) : n = 3600 := by
  unfold befund at h
  cases hf : fassung tag with
  | none => rw [hf] at h; simp at h
  | some f =>
    rw [hf] at h
    cases he : erfuelltAm tag f t <;> cases g <;> simp [he, hoechststrafeHebG] at h <;> exact h.symm

example : befund ⟨2026, 12, 29⟩ (.zuwiderhandeln .p6aAnzeige .ja) .nein = some .offen := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.zuwiderhandeln .p6aAnzeige .nein) .nein = some .nichtErfasst := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.zuwiderhandeln .p3Beiziehung .ja) .nein = some .nichtErfasst := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.zuwiderhandeln .p9 .ja) .nein = some (.uebertretung 3600) := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.ohneBerechtigung .ja .ja .nein) .nein = some .nichtErfasst :=
  berechtigt_nicht_erfasst _ .neu _ _ _ (by decide +kernel)
example : befund ⟨2026, 12, 29⟩ (.ohneBerechtigung .ja .nein .nein) .nein = some (.uebertretung 3600) := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.ohneBerechtigung .nein .nein .nein) .nein = some .nichtErfasst := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.ohneBerechtigung .ja .nein .offen) .nein = some .offen := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.verordnung .offen) .ja = some .gerichtlich := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.bezeichnung .ja) .ja = some .gerichtlich :=
  gerichtlich_geht_vor _ .neu _ (by decide +kernel) (by decide)
example : befund ⟨2026, 12, 29⟩ (.verordnung .ja) .offen = some .offen := by decide +kernel
example : befund ⟨2026, 12, 29⟩ (.verordnung .nein) .offen = some .nichtErfasst := by decide +kernel
example : befund ⟨2022, 5, 24⟩ (.zuwiderhandeln .p12Abs2bZ2 .ja) .nein = some .nichtErfasst := by decide +kernel
example : befund ⟨2019, 10, 29⟩ (.zuwiderhandeln .p6aAnzeige .ja) .nein = some .nichtErfasst := by decide +kernel
example : befund ⟨2013, 10, 24⟩ (.zuwiderhandeln .p9aAufklaerung .ja) .nein = some .nichtErfasst := by decide +kernel
example : befund ⟨2013, 10, 25⟩ (.zuwiderhandeln .p9aAufklaerung .ja) .nein = some .offen := by decide +kernel
example : befund ⟨2022, 5, 25⟩ (.zuwiderhandeln .p12Abs2bZ2 .ja) .nein = some (.uebertretung 3600) := by decide +kernel
example : befund ⟨2008, 7, 3⟩ (.verordnung .ja) .nein = none := by decide +kernel
example : ∀ n, befund ⟨2026, 12, 29⟩ (.verordnung .ja) .nein = some (.uebertretung n) → n = 3600 :=
  fun n h => uebertretung_nur_bis_3600 _ _ _ n h

/-- § 54a Abs 2: Der Versuch ist strafbar (`none` vor dem 4. Juli 2008).
@key 10010804/p54a/abs2 -/
def versuchStrafbar (stichtag : Datum) : Option Bool := (fassung stichtag).map fun _ => true

example : versuchStrafbar ⟨2026, 12, 29⟩ = some true ∧ versuchStrafbar ⟨2008, 7, 3⟩ = none := by decide +kernel

end AustrianLawLean.HebG.Strafen

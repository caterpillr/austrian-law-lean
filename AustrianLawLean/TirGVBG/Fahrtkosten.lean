import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# G-VBG 2012 Tirol: Fahrtkostenzuschuss und Jahresticket (§§ 64, 64a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
27. Dezember 2026. § 64 `LTI40053089` (seit 1. September 2025), § 64a `LTI40049423` (seit 1. Oktober 2023), § 52
(seit 1. Jänner 2025). Frühere Fassungen des § 64 (nur zum Vergleich gelesen): `LTI40041546`, `LTI40032251` (Eigenanteil
nach dem Innsbrucker Fahrtarif, höchstens 50 km, zwölf Zwölftel).

**§ 64 G-VBG:** Abs 1 „wenn die Wegstrecke zwischen der Dienststelle und der nächstgelegenen Wohnung mehr als zwei
Kilometer beträgt und er diese Wegstrecke an den Arbeitstagen regelmäßig zurücklegt.“ Abs 2 der Betrag, um den die
notwendigen monatlichen Fahrtauslagen den Eigenanteil übersteigen; bei Teilbeschäftigung „ist der Eigenanteil
entsprechend seiner regelmäßigen Wochendienstzeit herabzusetzen.“ Abs 3 „die Kosten für ein nicht ermäßigtes Jahresticket
für das billigste, tirolweit gültige öffentliche Beförderungsmittel, umgerechnet auf einen Kalendermonat“; Abs 7
Meldung „binnen einer Woche schriftlich“, bei verspäteter Meldung ab dem der Meldung folgenden Monatsersten „oder, wenn die
Meldung an einem Monatsersten erstattet wurde, von diesem Tag an.“

**§ 64a G-VBG:** Abs 2 Ansuchen „spätestens bis zum Ablauf des ersten Kalendermonats der Gültigkeitsdauer des Tickets“;
sonst Anspruch erst „mit dem Beginn des dem Ansuchen folgenden Kalendermonats“. Abs 3 „in der Höhe eines Zwölftels des zu
erstattenden Kaufpreises.“ Abs 7 „Für Zeiten, in denen eine Erstattung des Jahrestickets nach Abs. 1 gewährt wird,
gebührt kein Fahrtkostenzuschuss.“

**Geltungsbereich (§ 1 G-VBG):** vorausgesetzt, nicht geprüft. Beträge in Cent, Strecken in Metern.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Rechtssätzen (Norm) der Justiz und des LVwG nach § 64 und nach dem Gesetz insgesamt:
keine Treffer.

## Geltungsbeginn

§ 64 ab 1. September 2025, § 64a ab 1. Oktober 2023; davor `none`. Die Höhe des Eigenanteils und das maßgebliche Ticket
setzt eine Verordnung der Landesregierung fest (nicht gelesen): Beide sind Eingaben.

## Befunde

* **Genau zwei Kilometer genügen nicht (`genau_zwei_kilometer`).**
* **Wer das Jahresticket erstattet bekommt, hat keinen Zuschuss (`ticket_schliesst_zuschuss_aus`).**
* **Beginnt das Ticket nicht am Monatsersten, ist offen, welcher Monat der erste ist (`ansuchen_offen`):** Ein Ansuchen
  zwischen dem Ende des Beginnmonats und dem Ende des Folgemonats ist je nach Lesart rechtzeitig oder nicht.

## Nicht modelliert

* § 64 Abs 3 Sätze 2 und 3 (Verordnung), Abs 4 Berechnung des Pauschbetrags nach der Strecke (Verordnung), Abs 6 und 8
  (§ 52 Abs 5: siehe `TirGVBG.Anfall`).
* § 64a Abs 3 Satz 2 (Einmalzahlung nach Reisegebührenrecht), Abs 4 Satz 2, Abs 5 (Meldungen bei Änderung), Abs 6.
* @nicht-modelliert 20000488/p64/abs3/satz2: Verordnung der Landesregierung.
* @nicht-modelliert 20000488/p64/abs3/satz3: Bemessung des Eigenanteils durch die Verordnung.
* @nicht-modelliert 20000488/p64/abs6: Ruhen wie nach § 52 Abs 5 (`TirGVBG.Anfall.nebengebuehrRuht`).
* @nicht-modelliert 20000488/p64/abs8: Einordnung als Aufwandsentschädigung.
* @nicht-modelliert 20000488/p64a/abs1: Grundsatz der Erstattung auf Ansuchen.
* @nicht-modelliert 20000488/p64a/abs3/satz2: Einmalzahlung nach Reisegebührenrecht.
* @nicht-modelliert 20000488/p64a/abs4: Nachweis des Kaufs.
* @nicht-modelliert 20000488/p64a/abs5: Meldungen bei Änderungen.
* @nicht-modelliert 20000488/p64a/abs6: Ruhen wie nach § 52 Abs 5.
-/

-- Modultabelle: §§ 64, 64a G-VBG 2012 Tirol: Fahrtkostenzuschuss und Jahresticket | `zuschuss_hoechstens_auslagen`, `ansuchen_offen`

namespace AustrianLawLean.TirGVBG.Fahrtkosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Fahrtkostenzuschuss (§ 64) -/

/-- § 64 Abs 1: mehr als zwei Kilometer und regelmäßig zurückgelegt.
    @key 20000488/p64/abs1 -/
def anspruchsStrecke (meter : Nat) (regelmaessig : Bool) : Bool := decide (2000 < meter) && regelmaessig

/-- § 64 Abs 3 und 4: die notwendigen monatlichen Auslagen: mit erklärtem Pauschbetrag der Betrag der Verordnung, sonst ein
    Zwölftel des Jahrestickets (bei Abs 5 das der Strecke).
    @key 20000488/p64/abs3/satz1
    @key 20000488/p64/abs4
    @key 20000488/p64/abs5 -/
def fahrtauslagen (pauschbetrag : Option Nat) (jahresticketCent : Nat) : Rat :=
  match pauschbetrag with
  | some c => c
  | none => (jahresticketCent : Rat) / 12

/-- § 64 Abs 2 Satz 2: der Eigenanteil, bei Teilbeschäftigung nach der Wochendienstzeit herabgesetzt.
    @key 20000488/p64/abs2/satz2 -/
def eigenanteil (voll wochenstunden vollzeitstunden : Nat) : Rat := (voll : Rat) * wochenstunden / vollzeitstunden

/-- § 64 Abs 1 und 2, § 64a Abs 7: der monatliche Zuschuss in Cent; `ticketErstattet` schließt ihn aus. Vor dem 1. September
    2025: `none`.
    @key 20000488/p64/abs2/satz1
    @key 20000488/p64a/abs7 -/
def zuschuss (stichtag : Datum) (ticketErstattet : Bool) (meter : Nat) (regelmaessig : Bool) (auslagen eigen : Rat) :
    Option Rat :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then none
  else if ticketErstattet || !anspruchsStrecke meter regelmaessig then some 0
  else some (if eigen ≤ auslagen then auslagen - eigen else 0)

/-- Der erste Monatserste an oder nach dem Tag `d`. -/
def monatsersterAb (d : Datum) : Datum :=
  if d.tag == 1 then d else (⟨d.jahr, d.monat, 1⟩ : Datum).plusMonate 1

/-- § 64 Abs 7: `meldung` ist der Tag der schriftlichen Meldung. Ab wann ein neuer Zuschuss (`erstanspruch`) oder eine Erhöhung wirkt. Bei Meldung binnen einer Woche (letzter
    Tag nach der Regel des Zivilrechts, **Lesart**) wird eine Neubemessung ab dem ersten Monatsersten ab der Änderung
    wirksam (Satz 3); ab wann ein rechtzeitig gemeldeter erstmaliger Anspruch gebührt, sagt der Absatz nicht: `none`. Bei
    späterer Meldung gebührt beides ab dem ersten Monatsersten ab der Meldung (Satz 2). Eine `verringerung` fällt unter die
    „übrigen Fälle“ (Satz 3): Sie wirkt ab dem ersten Monatsersten ab der Änderung, auch bei später Meldung. Änderungen vor
    dem 1. September 2025: `none`. Ein erstmaliger Anspruch, der zugleich eine Verringerung ist, ist unmöglich: `none`.
    @key 20000488/p64/abs7/satz1
    @key 20000488/p64/abs7/satz2
    @key 20000488/p64/abs7/satz3 -/
def zuschussAb (erstanspruch verringerung : Bool) (aenderung meldung : Datum) : Option Datum :=
  if Datum.lt aenderung ⟨2025, 9, 1⟩ || (erstanspruch && verringerung) then none else
  if verringerung then some (monatsersterAb aenderung) else
  match (Regel.zivilrecht.ende argKalender (aenderung.plusTage 7).toTag).rechtzeitig meldung.toTag with
  | .ja => if erstanspruch then none else some (monatsersterAb aenderung)
  | .nein => some (monatsersterAb meldung)
  | .offen => none

/-! ## Jahresticket (§ 64a) -/

/-- § 64a Abs 2: ob das Ansuchen rechtzeitig ist. `beginn` ist der erste Gültigkeitstag. Der erste Kalendermonat ist der
    Monat des Beginns (strenge Lesart) oder, bei Beginn nicht am Monatsersten, der erste volle Folgemonat; dazwischen
    `offen`. Ein Fristende an einem freien Tag rückt nach der Regel des Zivilrechts (**Lesart**). Vor dem 1. Oktober 2023:
    `none`.
    @key 20000488/p64a/abs2/satz1 -/
def ansuchenRechtzeitig (beginn ansuchen : Datum) : Option Wertung :=
  if Datum.lt beginn ⟨2023, 10, 1⟩ then none
  else
    let monat := (⟨beginn.jahr, beginn.monat, 1⟩ : Datum)
    let streng := Datum.vortag (monat.plusMonate 1)
    let weit := if beginn.tag == 1 then streng else Datum.vortag (monat.plusMonate 2)
    let s := Regel.zivilrecht.ende argKalender streng.toTag
    let w := Regel.zivilrecht.ende argKalender weit.toTag
    some (if ansuchen.toTag ≤ s.frueh then .ja else if w.spaet < ansuchen.toTag then .nein else .offen)

/-- § 64a Abs 2 Satz 2: ab wann der Anspruch nach einem verspäteten Ansuchen entsteht: ab dem ersten Monatsersten ab dem
    Ansuchen.
    @key 20000488/p64a/abs2/satz2 -/
def erstattungAbBeiVerspaetung (ansuchen : Datum) : Datum := monatsersterAb ansuchen

/-- § 64a Abs 3 Satz 1: ein Zwölftel des Kaufpreises je Monat.
    @key 20000488/p64a/abs3/satz1 -/
def monatsanspruch (kaufpreisCent : Nat) : Rat := (kaufpreisCent : Rat) / 12

/-! ## Sätze -/

/-- § 64 Abs 1 (folgt unmittelbar aus der Definition): Genau zwei Kilometer sind nicht mehr als zwei Kilometer. -/
theorem genau_zwei_kilometer (r : Bool) : anspruchsStrecke 2000 r = false := by
  simp [anspruchsStrecke]

/-- § 64a Abs 7 (folgt unmittelbar aus der Definition): Für Zeiten mit erstattetem Jahresticket gibt es nie einen Zuschuss. -/
theorem ticket_schliesst_zuschuss_aus (t : Datum) (m : Nat) (r : Bool) (a e : Rat) (h : Datum.lt t ⟨2025, 9, 1⟩ = false) :
    zuschuss t true m r a e = some 0 := by
  simp [zuschuss, h]

example : zuschuss ⟨2026, 1, 1⟩ true 9000 true 5000 1000 = some 0 := ticket_schliesst_zuschuss_aus _ _ _ _ _ (by decide)

/-- § 64 Abs 2: Der Zuschuss ist nie negativ und höchstens die notwendigen Auslagen, wenn der Eigenanteil nicht negativ ist. -/
theorem zuschuss_hoechstens_auslagen (t : Datum) (m : Nat) (r tk : Bool) (a e x : Rat) (ha : 0 ≤ a) (he : 0 ≤ e)
    (h : zuschuss t tk m r a e = some x) : 0 ≤ x ∧ x ≤ a := by
  unfold zuschuss at h
  split at h
  · cases h
  split at h
  · injection h with h; subst h; exact ⟨Rat.le_refl, ha⟩
  injection h with h; subst h
  split
  · rename_i le
    refine ⟨?_, ?_⟩
    · exact (Rat.le_iff_sub_nonneg e a).mp le
    · have := (Rat.add_le_add_left (c := a - e)).mpr he
      rwa [Rat.add_zero, Rat.sub_add_cancel] at this
  · exact ⟨Rat.le_refl, ha⟩

example : 0 ≤ (4000 : Rat) ∧ (4000 : Rat) ≤ 5000 :=
  zuschuss_hoechstens_auslagen ⟨2026, 1, 1⟩ 9000 true false 5000 1000 4000 (by decide +kernel) (by decide +kernel)
    (by decide +kernel)

/-- § 64a Abs 2: Ein Ticket ab 15. März, angesucht am 1. April: offen; bis 31. März rechtzeitig, nach dem 30. April verspätet. -/
theorem ansuchen_offen :
    ansuchenRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ = some .ja ∧
    ansuchenRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    ansuchenRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 30⟩ = some .offen ∧
    ansuchenRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 5, 1⟩ = some .nein := by decide +kernel

/-! ## Beispiele -/

example : anspruchsStrecke 2001 true = true ∧ anspruchsStrecke 2001 false = false := by decide
example : fahrtauslagen none 60000 = 5000 ∧ fahrtauslagen (some 3000) 60000 = 3000 := by decide +kernel
example : eigenanteil 2000 20 40 = 1000 := by decide +kernel
example : zuschuss ⟨2026, 1, 1⟩ false 9000 true 5000 1000 = some 4000 := by decide +kernel
example : zuschuss ⟨2026, 1, 1⟩ false 9000 true 1000 5000 = some 0 := by decide +kernel
example : zuschuss ⟨2025, 8, 31⟩ false 9000 true 5000 1000 = none := by decide +kernel
example : zuschussAb false false ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel
example : zuschussAb false false ⟨2027, 3, 3⟩ ⟨2027, 4, 2⟩ = some ⟨2027, 5, 1⟩ := by decide +kernel
example : zuschussAb false false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ := by decide +kernel
example : zuschussAb true false ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ = none ∧ zuschussAb true false ⟨2027, 3, 3⟩ ⟨2027, 4, 2⟩ = some ⟨2027, 5, 1⟩ := by
  decide +kernel
example : zuschussAb false true ⟨2027, 3, 3⟩ ⟨2027, 6, 2⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel
example : zuschussAb true true ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ = none := by decide +kernel
-- 31. Jänner 2027 ist ein Sonntag: am Montag, 1. Februar, ist das Ansuchen noch rechtzeitig.
example : ansuchenRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = some .ja ∧ ansuchenRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 2, 2⟩ = some .nein := by
  decide +kernel
example : ansuchenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nein := by decide +kernel
example : ansuchenRechtzeitig ⟨2023, 9, 30⟩ ⟨2023, 9, 30⟩ = none := by decide +kernel
example : erstattungAbBeiVerspaetung ⟨2027, 5, 2⟩ = ⟨2027, 6, 1⟩ ∧ erstattungAbBeiVerspaetung ⟨2027, 5, 1⟩ = ⟨2027, 5, 1⟩ := by
  decide
example : monatsanspruch 60000 = 5000 := by decide +kernel

-- Grenztage: 1. September 2025 und der achte Tag nach der Änderung.
example : zuschussAb false false ⟨2025, 9, 1⟩ ⟨2025, 9, 1⟩ = some ⟨2025, 9, 1⟩ := by decide +kernel
example : zuschussAb false false ⟨2027, 3, 25⟩ ⟨2027, 4, 2⟩ = some ⟨2027, 5, 1⟩ := by decide +kernel

example : zuschussAb false false ⟨2025, 8, 31⟩ ⟨2025, 8, 31⟩ = none := by decide +kernel

end AustrianLawLean.TirGVBG.Fahrtkosten

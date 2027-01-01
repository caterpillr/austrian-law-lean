import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kontenregister-Durchführungsverordnung: Wer selbst abfragen darf und wer von einer Einsicht erfährt (KontReg-DV § 4)

Verordnung: Kontenregister-Durchführungsverordnung – KontReg-DV, BGBl. II Nr. 92/2016, Gesetzesnummer 20009517.
Fassung: § 4 (`NOR40180632`), seit 27. 4. 2016 unverändert.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die elektronische Einsicht in FinanzOnline beginnt mit dem 5. 10. 2016 (§ 4 Abs 1); davor liefert `eigeneAbfrage` `nein`. Abs 1
nimmt die Einsicht der Abgabenbehörden davon ausdrücklich aus. Für die Information über eine solche Einsicht (Abs 3) gilt dieser Tag
deshalb nicht; `information` liefert nur vor der Verordnung (27. 4. 2016) `offen`.

## Sätze und Beispiele

* **Satz:** Parteienvertreter und andere Teilnehmer an FinanzOnline dürfen die Daten Dritter nicht abfragen
  (`dritte_nie`, § 4 Abs 2 Satz 3). Auch die Daten der Klientin sind für ihre Vertreterin Daten Dritter (Lesart).
* **Satz:** Die Information über eine Einsicht der Abgabenbehörde geht an den betroffenen Teilnehmer
  (`information_an_betroffene`) und bei erteilter Vollmacht nach § 90a BAO an den Parteienvertreter nach § 2 Abs 2 Z 1 FonV 2006,
  an diesen erst bei vorliegenden technischen und organisatorischen Voraussetzungen; an niemand sonst (`information_andere_nie`).

## Befunde

* **Befund:** Die Abfrage der eigenen Daten nach § 4 Abs 2 steht nur dem Teilnehmer an FinanzOnline im Sinn des § 2 Abs 1 FonV 2006 zu
  und findet ausschließlich in FinanzOnline statt. Wer nicht teilnimmt, hat diese Abfrage nicht (`eigeneAbfrage` gibt `nein`); das
  `nein` meint nur diese Abfrage. Das Recht auf Auskunft haben nach § 4 Abs 4 KontRegG alle betroffenen Personen und
  Unternehmer; dort ist FinanzOnline nur ein möglicher Weg.

## Rechtsprechung

Keine. Abfrage der Rechtssätze im RIS am 1. 1. 2027 zur Norm § 4 KontReg-DV (Justiz): 0 Treffer.

## Nicht modelliert

* § 4 Abs 1: Welche Behörden und Gerichte in welchem Verfahren einsehen (die Verordnung nimmt sie vom Weg über FinanzOnline aus).
* Ein Parteienvertreter oder anderer Teilnehmer, der die eigenen Daten als Teilnehmer nach § 2 Abs 1 FonV 2006 abfragt, ist als
  `teilnehmer` einzugeben.
* § 2 Abs 1 und Abs 2 FonV 2006 und § 90a BAO: die Voraussetzungen der Teilnahme und der Bevollmächtigung sind Eingaben.
-/

-- Modultabelle: § 4 KontReg-DV (Abfragerecht und Information über Einsichten) | `dritte_nie`, `information_andere_nie`

set_option autoImplicit false

namespace AustrianLawLean.KontRegDV.Auskunft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- In welcher Eigenschaft jemand abfragt (§ 4 Abs 2). -/
inductive Abfrager where
  /-- Teilnehmer an FinanzOnline im Sinn des § 2 Abs 1 FonV 2006, für sich selbst. -/
  | teilnehmer
  /-- Parteienvertreter im Sinn des § 2 Abs 2 FonV 2006. -/
  | parteienvertreter
  /-- Anderer Teilnehmer an FinanzOnline. -/
  | andererTeilnehmer
  /-- Nimmt nicht an FinanzOnline teil. Das Auskunftsrecht nach § 4 Abs 4 KontRegG bleibt davon unberührt. -/
  | keinTeilnehmer
  deriving DecidableEq, Repr

/-- Wessen Daten abgefragt werden. -/
inductive Daten where
  /-- Die Daten, die den Abfragenden selbst betreffen. -/
  | eigene
  | dritter
  deriving DecidableEq, Repr

/-- Ergebnis zur Abfrage. -/
inductive Abfrage where
  | ja
  | nein
  deriving DecidableEq, Repr

/-- § 4 Abs 1: „beginnen mit dem 5. Oktober 2016“. -/
def beginnEinsicht : Datum := ⟨2016, 10, 5⟩

/-- § 4 Abs 2: Abfrage in FinanzOnline am Tag `tag`.
    @key 20009517/p4/abs1 @key 20009517/p4/abs2 -/
def eigeneAbfrage (tag : Datum) (wer : Abfrager) (was : Daten) : Abfrage :=
  if !(Datum.le beginnEinsicht tag) then .nein
  else match was, wer with
    | .eigene, .teilnehmer => .ja
    | _, _ => .nein

/-- Kundmachung der Verordnung (BGBl. II Nr. 92/2016). -/
def fassungAb : Datum := ⟨2016, 4, 27⟩

/-- An wen die Information über eine Einsicht der Abgabenbehörde gehen soll (§ 4 Abs 3). -/
inductive Empfaenger where
  | betroffenerTeilnehmer
  /-- Parteienvertreter nach § 2 Abs 2 Z 1 FonV 2006. -/
  | vertreterZ1
  | andererParteienvertreter
  | andererTeilnehmer
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Ist die Information an diesen Empfänger zu übermitteln? `vollmacht` ist die Bevollmächtigung nach § 90a BAO, `technik`
    die technischen und organisatorischen Voraussetzungen. Ohne Vollmacht zählt der Vertreter zu den anderen (Lesart).
    @key 20009517/p4/abs3 -/
def information (stichtag : Datum) (an : Empfaenger) (vollmacht : Bool) (technik : Wertung) : Wertung :=
  if !(Datum.le fassungAb stichtag) then .offen
  else match an with
  | .betroffenerTeilnehmer => .ja
  | .vertreterZ1 => if vollmacht then technik else .nein
  | _ => .nein

/-- **Satz (§ 4 Abs 2 Satz 3):** Ein Parteienvertreter und ein anderer Teilnehmer bekommen die Daten Dritter an keinem Tag. -/
theorem dritte_nie (t : Datum) (w : Abfrager) (h : w = .parteienvertreter ∨ w = .andererTeilnehmer) :
    eigeneAbfrage t w .dritter = .nein := by
  rcases h with rfl | rfl <;> unfold eigeneAbfrage <;> split <;> rfl

/-- **Satz:** Vor dem 5. 10. 2016 gibt es keine Abfrage. -/
theorem kontenregister_abfrage_vor_beginn_nein (t : Datum) (h : Datum.le beginnEinsicht t = false) (w : Abfrager) (d : Daten) :
    eigeneAbfrage t w d = .nein := by
  unfold eigeneAbfrage; rw [h]; rfl

/-- Die betroffene Person erfährt von der Einsicht, unabhängig von Vollmacht und Technik (ausgewiesen: entfaltet die Definition). -/
theorem information_an_betroffene (s : Datum) (hs : Datum.le fassungAb s = true) (v : Bool) (t : Wertung) :
    information s .betroffenerTeilnehmer v t = .ja := by simp [information, hs]

/-- **Satz (§ 4 Abs 3):** An andere Parteienvertreter und andere Teilnehmer geht die Information nie, auch mit Vollmacht. -/
theorem information_andere_nie (s : Datum) (hs : Datum.le fassungAb s = true) (e : Empfaenger) (h : e = .andererParteienvertreter ∨ e = .andererTeilnehmer)
    (v : Bool) (t : Wertung) : information s e v t = .nein := by
  rcases h with rfl | rfl <;> simp [information, hs]

example : eigeneAbfrage ⟨2016, 10, 4⟩ .teilnehmer .eigene = .nein := by decide
example : eigeneAbfrage ⟨2016, 10, 5⟩ .teilnehmer .eigene = .ja := by decide
example : eigeneAbfrage ⟨2027, 1, 4⟩ .teilnehmer .dritter = .nein := by decide
example : eigeneAbfrage ⟨2027, 1, 4⟩ .keinTeilnehmer .eigene = .nein := by decide
example : eigeneAbfrage ⟨2027, 1, 4⟩ .parteienvertreter .dritter = .nein := dritte_nie _ _ (Or.inl rfl)
example : eigeneAbfrage ⟨2016, 1, 4⟩ .teilnehmer .eigene = .nein := kontenregister_abfrage_vor_beginn_nein _ (by decide) _ _
example : information ⟨2027, 1, 4⟩ .vertreterZ1 true .ja = .ja := by decide
example : information ⟨2027, 1, 4⟩ .vertreterZ1 true .nein = .nein := by decide
example : information ⟨2027, 1, 4⟩ .vertreterZ1 true .offen = .offen := by decide
example : information ⟨2027, 1, 4⟩ .vertreterZ1 false .ja = .nein := by decide
example : information ⟨2016, 4, 26⟩ .betroffenerTeilnehmer false .ja = .offen := by decide
example : information ⟨2027, 1, 4⟩ .andererTeilnehmer true .ja = .nein := information_andere_nie _ (by decide) _ (Or.inr rfl) _ _
example : information ⟨2016, 10, 4⟩ .betroffenerTeilnehmer false .nein = .ja := information_an_betroffene _ (by decide) _ _

end AustrianLawLean.KontRegDV.Auskunft

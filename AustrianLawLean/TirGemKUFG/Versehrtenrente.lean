import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Gemeindebeamten-Kranken- und Unfallfürsorge: Versehrtenrente, Zusatzrente, Kinderzuschuss (§§ 39 bis 42 GKUFG 2026)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung des Gemeindebeamten-Kranken- und Unfallfürsorgegesetzes 2026 (Tirol, LGBl. Nr. 71/2026, Gesetzesnummer 20001069; RIS-Abkürzung „GKUFG 2026“), Abruf
für den 31. Dezember 2026; das Gesetz tritt am 1. Oktober 2026 in Kraft (§ 82 Abs 1). Dokumentnummern: § 39 `LTI40055762`, § 40 `LTI40055763`, § 41 `LTI40055764`, § 42 `LTI40055765`; Inkrafttreten § 82 Abs 1 `LTI40055805`. Die Gesetzesnummer des Vorgängers (LGBl. Nr. 98/1998) steht im
Modul nicht als Rechtsgrundlage; ihre Rechtsprechung ist nur Analogie (siehe `## Rechtsprechung`).

## Geltungsbeginn

Gelesen: § 82 Abs 1 (Inkrafttreten am 1. Oktober 2026; das Gesetz LGBl. Nr. 98/1998 tritt mit ihm außer Kraft) und Abs 3 (Übergangsregel
nur für Verfahren nach § 87a des alten Gesetzes, die bis 30. September 2026 anhängig sind). Für Ereignisse vor dem 1. Oktober 2026 gibt es
in diesem Gesetz keine Regel: `anspruchNeu` gibt dort `offen` aus (Eingabe `nachInkraft`, Grenzfall: `tir_vor_inkraft_offen`).

## Zitate

* **§ 39 Abs 1:** „Anspruch auf Versehrtenrente besteht, wenn die Erwerbsfähigkeit des Anspruchsberechtigten durch die Folgen eines
  Dienstunfalles oder einer Berufskrankheit mehr als drei Monate hindurch um mindestens 20 v.H. vermindert ist.“
* **§ 39 Abs 2:** „Wegen einer Berufskrankheit im Sinn des § 19 Abs. 2 besteht nur dann Anspruch auf Versehrtenrente, wenn die
  Erwerbsfähigkeit des Anspruchsberechtigten durch die Folgen der Berufskrankheit mehr als drei Monate hindurch um mindestens 50 v. H.
  vermindert ist.“
* **§ 40 Abs 2:** „Die Versehrtenrente beträgt, solange der Anspruchsberechtigte infolge des Dienstunfalles oder der Berufskrankheit
  völlig erwerbsunfähig ist, zwei Drittel der Bemessungsgrundlage (Vollrente). Ist der Anspruchsberechtigte teilweise erwerbsunfähig,
  so richtet sich die Versehrtenrente nach dem Hundertsatz der Vollrente, der dem Grad der Minderung seiner Erwerbsfähigkeit entspricht.“
* **§ 41 Abs 1 und 2:** „Anspruchsberechtigte, denen ein Anspruch auf eine Versehrtenrente von mindestens 50 v.H. der Vollrente zusteht, gelten als Schwerversehrte.“
  „Schwerversehrten gebührt eine Zusatzrente in der Höhe von 20 v.H. der Versehrtenrente.“
* **§ 42:** „Schwerversehrten gebührt für jedes nach den Bestimmungen des § 2 in Betracht kommende Kind ein Kinderzuschuss im Ausmaß von
  10 v. H. der Versehrtenrente. Die Rente des Schwerversehrten und die Kinderzuschüsse dürfen zusammen die Bemessungsgrundlage nicht
  übersteigen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `judikatur "GdBKUFG Tir 1998" --gericht Vwgh` (25 Treffer; das Gesetz von 1998 mit den Paragraphen 21, 22, 24, 44 und 45
alter Zählung) und `judikatur "GdBUFG Tir" --gericht Vwgh` (5 Treffer). Lvwg, Vfgh und Justiz: keine Treffer. Die Treffer betreffen
das Vorgängergesetz; sie gelten für das neue Gesetz nur als Analogie.

* **VwGH 28. 1. 2004, 2000/12/0221, ECLI:AT:VWGH:2004:2000120221.X01 »einen strengen Konnex zwischen einem (jedem) Dienstunfall und der genau aus diesem Dienstunfall resultierenden Minderung der Erwerbsfähigkeit«:** Rechtssatz zu § 44 Abs 1 und 5 und § 45 Abs 1 des Vorgängergesetzes (laut gespeichertem Text ein Hinweis auf den Stammrechtssatz 2000/12/0224 RS 1, nicht eigens gelesen); der Gesetzgeber wollte nach diesem Satz eine Zusammenrechnung mehrerer Dienstunfälle nicht. Auf das neue Gesetz nur als Analogie übertragbar; ob der Wortlaut des neuen § 39 und § 40 gleich ist, ist nicht gegen den alten Text geprüft.

## Befunde

* **Die Schwelle hängt an der Ursache, nicht an der Krankheit (`schwelle`):** Bei einem Dienstunfall und einer Berufskrankheit der
  Anlage 1 zum ASVG genügen 20 v. H. (§ 39 Abs 1); eine Berufskrankheit, die erst im Einzelfall nach § 19 Abs 2 anerkannt wird, braucht
  50 v. H. (§ 39 Abs 2). Ob eine Krankheit unter § 19 Abs 1 oder Abs 2 fällt, ist eine Eingabe (`Ursache`), kein Ergebnis des Modells.
* **Ohne die Dauer keine Rente (`anspruch`):** Das Modell verlangt „mehr als drei Monate“ als Eingabe (`dauer`). Eine Minderung unter der
  Schwelle ergibt `nein` (Tatbestand fehlt), die Dauer entscheidet nur dort, wo die Schwelle erreicht ist.
* **Keine Rundung im Gesetz (`vollrente`, `teilrente`):** § 40 Abs 2 sagt „zwei Drittel“ und „Hundertsatz“, aber keine Rundung. Ist der
  Betrag nicht ganz in Cent, ist das Ergebnis `none`; die Lesart „abrunden“ ist nicht gesetzt.
* **Schwerversehrt ist die Minderung, nicht die Rente in Cent (`schwerversehrt`):** Da die Teilrente der Minderung in Hundertsteln
  folgt (§ 40 Abs 2), gilt § 41 Abs 1 als Minderung von mindestens 50 v. H. Das ist eine Lesart: ‚Versehrtenrente von mindestens 50 v. H.
  der Vollrente‘ wird mit der Minderung gleichgesetzt.
* **Kinderzuschuss: die Obergrenze hat keine Folge im Text (`kinderzuschussGrenze`):** § 42 sagt nur, was nicht übersteigen darf,
  nicht, wie gekürzt wird. Die Lesarten „Rente ohne Zusatzrente“ und „Rente mit Zusatzrente“ gehen auseinander; `ja` nur, wenn beide
  innerhalb der Bemessungsgrundlage bleiben, sonst `offen`.
* **Versehrtengeld tritt an die Stelle der Rente (`anspruch`, Eingabe `versehrtengeldStattRente`):** Nach § 44 Abs 1 ist „an Stelle der Versehrtenrente (§ 39) Versehrtengeld zu gewähren“, wenn die Minderung am 90. Tag mindestens 20 v. H. beträgt und voraussichtlich nicht länger als ein Jahr dauert. Das Modell rechnet § 44 nicht; es nimmt die Aussage, ob Versehrtengeld gebührt, als Eingabe. Ja ergibt für die Rente `nein`, offen `offen`.
* **Voraussetzung der Zusatzrente:** § 41 Abs 1 verlangt einen zustehenden Rentenanspruch. `schwerversehrt`, `zusatzrente` und `kinderzuschussJeKind` prüfen ihn nicht; der Aufrufer muss ihn vorher prüfen.
* **Stichtag 1. Oktober 2026 (`anspruchNeu`):** § 82 Abs 1 setzt das Gesetz mit 1. Oktober 2026 in Kraft. Eine Übergangsregel für Unfälle
  davor fehlt (§ 82 Abs 3 betrifft nur Verfahren nach dem alten § 87a). Das Modell gibt daher für Ereignisse vor dem Stichtag `offen` aus,
  nicht die heutige Rechtsfolge.

## Nicht modelliert

* § 39 Abs 3 bis 6 (Beginn mit der Minderung, Abfindung der Rente bis 25 v. H., Fortbestand trotz Abfindung, Verschlimmerung): Abfindung braucht nach § 39 Abs 4 die Zustimmung des Anspruchsberechtigten (ein Antrag ist dort nicht genannt); Verschlimmerung braucht eine zweite Minderung; beides nicht modelliert.
* § 40 Abs 1 (Bemessung am 90. Tag): nur als Eingabe der Minderung.
* § 44 (Versehrtengeld, Tagesrate und Obergrenze des § 44 Abs 3): nicht modelliert; nur die Eingabe `versehrtengeldStattRente` des § 39.
* § 31 (Verwirkung bei Freiheitsstrafe über ein Jahr) und § 25 (Ruhen): nicht modelliert.
* § 16 Abs 1 (Stadtgemeinde Innsbruck ausgenommen, Sprengelärzte nur eingeschränkt) und § 81 (Innsbruck für Ereignisse vor dem 1. Oktober 2004): nicht modelliert.
* § 2 (Angehörige), § 43 (Entziehung), § 27 (Auszahlung) und § 28 (Sonderzahlungen): anderes Modul oder nicht berechenbar aus den Eingaben dieses Moduls.
* § 13 und § 24 (Fristen für Ansprüche): nicht modelliert.

## Beispiele und Sätze

-/
-- Modultabelle: §§ 39, 40, 41, 42 GKUFG 2026 (Versehrtenrente, Zusatzrente, Kinderzuschuss), § 82 Abs 1 | `kein_anspruch_unter_schwelle`, `tir_vollrente_zwei_drittel`, `tir_teilrente_hoechstens_vollrente`, `zusatz_nur_schwerversehrt`

namespace AustrianLawLean.TirGemKUFG.Versehrtenrente

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Ursache einer körperlichen Schädigung im Sinn von § 39 Abs 1 und 2. `berufskrankheitEinzelfall` ist die Berufskrankheit des
§ 19 Abs 2 (im Einzelfall anerkannt), `berufskrankheitAnlage1` die des § 19 Abs 1 (Anlage 1 ASVG). -/
inductive Ursache where
  | dienstunfall
  | berufskrankheitAnlage1
  | berufskrankheitEinzelfall
  deriving DecidableEq, Repr

/-- Schwelle der Minderung der Erwerbsfähigkeit in v. H. (§ 39 Abs 1 und 2). -/
def schwelle : Ursache → Nat
  | .dienstunfall => 20
  | .berufskrankheitAnlage1 => 20
  | .berufskrankheitEinzelfall => 50

/-- Anspruch auf Versehrtenrente nach § 39 Abs 1 und 2. Eine Minderung unter der Schwelle ist eine Tatsache und ergibt `nein`;
darüber entscheidet die Dauer „mehr als drei Monate“ (Eingabe `dauer`). Gebührt stattdessen Versehrtengeld (§ 44 Abs 1, Eingabe
`versehrtengeldStattRente`), gibt es keine Rente: `nein`. -/
def anspruch (u : Ursache) (minderung : Nat) (dauer versehrtengeldStattRente : Wertung) : Wertung :=
  if minderung < schwelle u then nein
  else match versehrtengeldStattRente with
    | ja => nein
    | nein => dauer
    | offen => offen

/-- Anspruch für Ereignisse nach dem Inkrafttreten (1. Oktober 2026, § 82 Abs 1). Für frühere Ereignisse gibt es keine Übergangsregel:
das Ergebnis ist `offen`, nicht `nein`. -/
def anspruchNeu (nachInkraft : Wertung) (u : Ursache) (minderung : Nat) (dauer versehrtengeldStattRente : Wertung) : Wertung :=
  match nachInkraft with
  | ja => anspruch u minderung dauer versehrtengeldStattRente
  | nein => offen
  | offen => offen

/-- Vollrente in Cent (§ 40 Abs 2: zwei Drittel der Bemessungsgrundlage). Keine Rundung im Gesetz: nicht ganzzahlig in Cent ⇒ `none`. -/
def vollrente (bgl : Nat) : Option Nat :=
  if (2 * bgl) % 3 = 0 then some (2 * bgl / 3) else none

/-- Teilrente in Cent: der Hundertsatz `prozent` der Vollrente (§ 40 Abs 2 Satz 2). `none` bei mehr als 100 v. H. (unmögliche Eingabe)
und bei nicht ganzzahligem Cent-Betrag. -/
def teilrente (bgl prozent : Nat) : Option Nat :=
  if 100 < prozent then none
  else if (2 * bgl * prozent) % 300 = 0 then some (2 * bgl * prozent / 300)
  else none

/-- Schwerversehrt (§ 41 Abs 1), Lesart: Minderung von mindestens 50 v. H. Voraussetzung: die Versehrtenrente steht zu (prüft der Aufrufer). -/
def schwerversehrt (minderung : Nat) : Bool := decide (50 ≤ minderung)

/-- Zusatzrente in Cent: 20 v. H. der Versehrtenrente (§ 41 Abs 2), nur für Schwerversehrte. Setzt einen zustehenden Rentenanspruch voraus.
`none` bei nicht ganzzahligem Cent-Betrag. -/
def zusatzrente (minderung rente : Nat) : Option Nat :=
  if schwerversehrt minderung then (if rente % 5 = 0 then some (rente / 5) else none) else some 0

/-- Kinderzuschuss je Kind in Cent: 10 v. H. der Versehrtenrente (§ 42), nur für Schwerversehrte. Setzt einen zustehenden Rentenanspruch voraus. -/
def kinderzuschussJeKind (minderung rente : Nat) : Option Nat :=
  if schwerversehrt minderung then (if rente % 10 = 0 then some (rente / 10) else none) else some 0

/-- Obergrenze des § 42 Satz 2. Lesarten: „Rente“ ohne Zusatzrente (`rente`) und mit Zusatzrente (`rente + zusatz`). `ja` nur, wenn beide
Lesarten innerhalb der Bemessungsgrundlage bleiben; sonst `offen`, weil der Text nicht sagt, wie gekürzt wird. -/
def kinderzuschussGrenze (bgl rente zusatz kinder kinderzuschuss : Nat) : Wertung :=
  if rente + kinder * kinderzuschuss ≤ bgl ∧ rente + zusatz + kinder * kinderzuschuss ≤ bgl then ja else offen

/-! ## Sätze -/

/-- Unter der Schwelle gibt es keine Versehrtenrente, gleichgültig wie lange die Minderung dauert. -/
theorem kein_anspruch_unter_schwelle (u : Ursache) (m : Nat) (d v : Wertung) (h : m < schwelle u) :
    anspruch u m d v = nein := by
  unfold anspruch
  simp [h]

/-- Nicht-Leerheit: bei einem Dienstunfall reichen 20 v. H., bei einer Berufskrankheit des Einzelfalls nicht; Versehrtengeld statt Rente
nimmt die Rente weg. -/
example : anspruch .dienstunfall 20 ja nein = ja ∧ anspruch .berufskrankheitEinzelfall 20 ja nein = nein
    ∧ anspruch .dienstunfall 20 ja ja = nein := by
  decide

/-- Beispiel: Dauer offen, Minderung 20 v. H. bei einem Dienstunfall ⇒ `offen` (kein Ergebnis ohne Dauer). -/
example : anspruch .dienstunfall 20 offen nein = offen := by decide

/-- Für Ereignisse vor dem 1. Oktober 2026 (§ 82 Abs 1) gibt es kein Ergebnis aus diesem Gesetz: `offen`, auch bei klarer Minderung. -/
theorem tir_vor_inkraft_offen (u : Ursache) (m : Nat) (d v : Wertung) : anspruchNeu nein u m d v = offen := rfl

/-- Die Vollrente ist zwei Drittel der Bemessungsgrundlage, wo sie ganzzahlig ist. -/
theorem tir_vollrente_zwei_drittel (bgl r : Nat) (h : vollrente bgl = some r) : 3 * r = 2 * bgl := by
  unfold vollrente at h
  split at h
  · injection h with h
    subst h
    omega
  · cases h

/-- Beispiel: Bemessungsgrundlage 3 000,00 Euro ⇒ Vollrente 2 000,00 Euro; 1 000,01 Euro ⇒ keine ganzzahlige Rente. -/
example : vollrente 300000 = some 200000 ∧ vollrente 100001 = none := by decide

/-- Eine Teilrente ist nie höher als die Vollrente (solange das Prozent höchstens 100 beträgt). -/
theorem tir_teilrente_hoechstens_vollrente (bgl p r v : Nat) (hp : p ≤ 100)
    (ht : teilrente bgl p = some r) (hv : vollrente bgl = some v) : r ≤ v := by
  have h3 : 2 * bgl = 3 * v := by
    unfold vollrente at hv
    split at hv
    · injection hv with hv
      subst hv
      omega
    · cases hv
  unfold teilrente at ht
  split at ht
  · cases ht
  · split at ht
    · injection ht with ht
      subst ht
      apply Nat.div_le_of_le_mul
      calc 2 * bgl * p = 3 * v * p := by rw [h3]
        _ = 3 * (v * p) := Nat.mul_assoc 3 v p
        _ ≤ 3 * (v * 100) := Nat.mul_le_mul_left 3 (Nat.mul_le_mul_left v hp)
        _ = 300 * v := by omega
    · cases ht

/-- Beispiel: 40 v. H. einer Bemessungsgrundlage von 3 000,00 Euro ⇒ 800,00 Euro; bei 1 000,01 Euro und 33 v. H. ⇒ keine ganzzahlige Rente (`none`). -/
example : teilrente 300000 40 = some 80000 ∧ teilrente 100001 33 = none := by decide

/-- Die Zusatzrente ist nur für Schwerversehrte, und nur bei Minderung von mindestens 50 v. H. -/
theorem zusatz_nur_schwerversehrt (m rente : Nat) (h : m < 50) : zusatzrente m rente = some 0 := by
  unfold zusatzrente schwerversehrt
  simp [Nat.not_le.mpr h]

/-- Beispiel: Minderung 50 v. H., Versehrtenrente 1 000,00 Euro ⇒ Zusatzrente 200,00 Euro; Minderung 40 v. H. ⇒ keine Zusatzrente. -/
example : zusatzrente 50 100000 = some 20000 ∧ zusatzrente 40 100000 = some 0 := by decide

/-- Beispiel: Kinderzuschuss je Kind 10 v. H. der Versehrtenrente (1 000,00 Euro ⇒ 100,00 Euro). -/
example : kinderzuschussJeKind 60 100000 = some 10000 := by decide

/-- Beispiel: Versehrtenrente 1 000,00 Euro, zwei Kinder à 100,00 Euro, Bemessungsgrundlage 1 500,00 Euro ⇒ `ja`, auch mit Zusatzrente
von 200,00 Euro; Bemessungsgrundlage 1 100,00 Euro ⇒ `offen`. -/
example : kinderzuschussGrenze 150000 100000 20000 2 10000 = ja ∧ kinderzuschussGrenze 110000 100000 0 2 10000 = offen := by
  decide

end AustrianLawLean.TirGemKUFG.Versehrtenrente

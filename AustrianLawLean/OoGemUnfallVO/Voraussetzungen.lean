import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Oö. Gemeinde-Unfallfürsorgegesetz § 29: Abfindung von Versehrtenrenten, damals und heute

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 10000089 (Oberösterreich). Fassung: § 29 (`LOO40009783`, seit 1. Oktober 2009). Frühere Fassungen,
im RIS gelesen: `LOO12000984` (1. Juli 1969 bis 30. Juni 2003) und `LOO40004726` (1. Juli 2003 bis 30. September
2009). In beiden stehen die Voraussetzungen in Abs 1 (Zustimmung) und Abs 2 (Antrag), die Verordnungsermächtigung in
Abs 3 und die Wirkung in Abs 4 und 5; die neue Fassung führt sie in Abs 3 bis 6.

Wortlaut der geltenden Fassung:
* Abs 3: „Versehrtenrenten von nicht mehr als 25% der Vollrente (§ 27 Abs. 3 Z 1) können mit Zustimmung der bzw. des
  Versehrten durch Gewährung eines dem Wert der Rente entsprechenden Kapitals abgefunden werden. Das Abfindungskapital
  ist nach versicherungsmathematischen Grundsätzen zu berechnen. Die Verordnung der Bundesministerin für Arbeit,
  Gesundheit und Soziales über die Abfindung von Versehrtenrenten aus der Unfallversicherung, BGBl. II Nr. 245/1999,
  ist sinngemäß anzuwenden.“
* Abs 4: „Auf Antrag der bzw. des Anspruchsberechtigten kann auch eine Versehrtenrente von mehr als 25% der Vollrente
  ganz oder teilweise mit dem dem Wert der Rente oder des Rententeils entsprechenden Kapital abgefunden werden, wenn
  die Verwendung des Abfindungsbetrags zum Zweck der wirtschaftlichen Sicherung der bzw. des Versehrten gewährleistet
  erscheint.“
* Abs 5: „Der Anspruch auf Rente besteht trotz der Abfindung, solang die Folgen des Arbeitsunfalls oder der
  Berufskrankheit nachträglich eine wesentliche Verschlimmerung (Abs. 1 zweiter Satz) erfahren.“ Der verwiesene Satz:
  „Als wesentlich gilt eine Änderung der Verhältnisse nur, wenn durch sie die Minderung der Erwerbsfähigkeit der bzw.
  des Versehrten durch mehr als drei Monate um mindestens 10% geändert wird, durch die Änderung ein Rentenanspruch
  entsteht oder wegfällt oder die Schwerversehrtheit entsteht oder wegfällt.“
* Frühere Fassungen, Abs 4 Satz 2: „Als wesentlich gilt eine Verschlimmerung nur, wenn durch sie die
  Erwerbsfähigkeit“ (dann „des Beamten (Funktionärs)“ bzw. „des Bediensteten (Funktionärs)“) „für länger als drei
  Monate um mehr als 10 v.H. weiter gemindert wird.“

## Geltungsbeginn

Die frühesten Fassungen im RIS gelten ab 1. Juli 1969 (für Beamte wirkt das Gesetz nach § 50 Abs 1 schon ab 1. Juli
1967; das Modell gibt vor dem 1. Juli 1969 auch für Beamte `none`). Die Fassung mit Abs 3 bis 6 gilt ab 1. Oktober 2009 (LGBl. Nr. 68/2009). Ein
Übergangsrecht dieser Novelle steht in der Gesamtfassung nicht; das Landesgesetzblatt selbst ist nicht gelesen.

## Modell

* Voraussetzungen der Abfindung: Zustimmung bei höchstens 25 % der Vollrente, sonst Antrag und eine Wertung, ob die
  wirtschaftliche Sicherung gewährleistet erscheint. Sie lauten in allen drei Fassungen gleich. „können“ gibt eine
  Befugnis: Das Ergebnis heißt `voraussetzungenErfuellt`, nicht ‚steht zu‘.
* Der Anteil an der Vollrente ist in Hundertstelprozent angegeben (2500 sind 25 %).
* Maßstab der Berechnung: bis 30. September 2009 die Verordnung der Landesregierung (Modul
  `OoGemUnfallVO.Abfindung`), seither bis 25 % sinngemäß BGBl. II Nr. 245/1999. Über 25 % nennt Abs 4 selbst keinen
  (**Lesart**: Abs 3 Satz 2 und 3 stehen im Absatz über Renten bis 25 %; nach der Gegenlesart meint „Das
  Abfindungskapital“ auch das nach Abs 4). Das Modell gibt dort `nichtBestimmt`.
* § 27 Abs 1 verlangt für den Anspruch eine Minderung von mindestens 20 %; kleinere Anteile werden angenommen,
  wie sie eingegeben werden (Altfälle und § 28 sind nicht geprüft).
* Wesentliche Verschlimmerung: Zuwachs der Minderung der Erwerbsfähigkeit in Hundertstelprozentpunkten
  (**Lesart**: Prozentpunkte, nicht Prozent der bisherigen Minderung; die Dauer von drei Monaten gilt nur für die
  10 %, nicht für das Entstehen der Schwerversehrtheit). Liegen Abfindung und Verschlimmerung auf
  verschiedenen Seiten des 1. Oktober 2009 und gehen die Fassungen auseinander, ist das Ergebnis `offen`.
* Welche Ansprüche unberührt bleiben, richtet sich nach dem Tag der Abfindung (**Lesart**).

## Rechtsprechung

Keine. Abfrage der Rechtssätze des VwGH zur Norm ‚Oö. Gemeinde-Unfallfürsorgegesetz § 29‘: kein Treffer; die für
§ 27 gefundenen Rechtssätze betreffen die Abfindung nicht (Stand 31. Dezember 2026).

## Befunde

* Die Verordnung der Landesregierung über die Abfindung steht im RIS weiter als geltend, das Gesetz verweist seit
  1. Oktober 2009 aber nicht mehr auf sie: Die Verordnungsermächtigung (früher Abs 3) ist entfallen, und die
  Absätze 1 und 2, die die Verordnung nennt, regeln heute die Neufestsetzung der Rente
  (`LOO40004726`, `LOO40009783`).
* Ein Zuwachs von genau 10 Prozentpunkten (Lesart) durch mehr als drei Monate war nach den früheren Fassungen nicht wesentlich („mehr als 10 v.H.“), nach
  der geltenden ist er es („mindestens 10%“) (`genau_zehn_punkte`).

## Nicht modelliert

* BGBl. II Nr. 245/1999 (der heutige Maßstab bis 25 %): gelesen (Kundmachung vom 23. Juli 1999, in Kraft seit 1. Juli 1999,
  § 4), aber nicht gerechnet; spätere Änderungen sind nicht geprüft. § 1: Abfindungsbarwert (Tabelle 1 Frauen, Tabelle 2 Männer,
  nach Lebensalter und Zeit seit Rentenbeginn) mal Faktor nach Geburtsjahr (Tabelle 3) mal 14 Monatsrenten, auf volle Schilling
  gerundet; § 2: Stichtag ist der Tag der Zustimmung oder der Antragstellung.
* Kürzung der neu zu bemessenden Rente (Abs 5 Satz 2) und die Berücksichtigung abgefundener Renten bei einem neuen
  Dienstunfall (§ 28 Abs 1).
* Verfahren (§ 49), Verweisfassungen (§ 49a).
* Auszahlung einmaliger Geldleistungen binnen vier Wochen nach der Feststellung (§ 14 Abs 2).

@nicht-modelliert 10000089/p29/abs1: Neufestsetzung von Renten; nur Satz 2 ist als Maßstab der Verschlimmerung nach
  Abs 5 modelliert.
@nicht-modelliert 10000089/p29/abs2: Zeitabstand weiterer Neufestsetzungen, keine Abfindung.
-/

-- Modultabelle: § 29 Abs 3 bis 6 Oö. Gemeinde-Unfallfürsorgegesetz und die früheren Fassungen: Voraussetzungen, Maßstab und Wirkung der Abfindung | `genau_zehn_punkte`, `abfindbar_monoton`

namespace AustrianLawLean.OoGemUnfallVO

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Erster Tag der Fassung mit Abs 3 bis 6. -/
def novelle2009 : Datum := ⟨2009, 10, 1⟩

/-- Erster Tag der frühesten Fassung im RIS. -/
def gufgBeginn : Datum := ⟨1969, 7, 1⟩

/-- Ergebnis der Prüfung, ob eine Rente abgefunden werden kann. -/
inductive Abfindbarkeit where
  /-- Die im Absatz genannten Voraussetzungen sind erfüllt; die Abfindung ist eine Befugnis („können“, „kann“). -/
  | voraussetzungenErfuellt
  /-- Eine notwendige Voraussetzung fehlt. -/
  | ausgeschlossen
  /-- Die Wertung zur wirtschaftlichen Sicherung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Abfindbarkeit := Verfeinerbar.flach Abfindbarkeit.offen

/-- Abs 3 und Abs 4 (früher Abs 1 und Abs 2): Bis 25 % der Vollrente braucht es die Zustimmung, darüber den Antrag und
    die gewährleistet erscheinende wirtschaftliche Sicherung. `none`: vor dem 1. Juli 1969 oder ein Anteil, der keine
    Versehrtenrente ist (null oder mehr als die Vollrente).

    @key 10000089/p29/abs3/satz1
    @key 10000089/p29/abs4 -/
def abfindbar (stichtag : Datum) (anteilBp : Nat) (zustimmung antrag : Bool) (sicherung : Wertung) :
    Option Abfindbarkeit :=
  if Datum.lt stichtag gufgBeginn || anteilBp == 0 || 10000 < anteilBp then none
  else if anteilBp ≤ 2500 then
    some (if zustimmung then .voraussetzungenErfuellt else .ausgeschlossen)
  else if !antrag then some .ausgeschlossen
  else some (match sicherung with
    | .ja => .voraussetzungenErfuellt
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-- Wonach das Abfindungskapital zu berechnen ist. -/
inductive Massstab where
  /-- Verordnung der Landesregierung (Tabelle, Modul `OoGemUnfallVO.Abfindung`; vor dem 3. Februar 1972 rechnet das
      Modul nichts). -/
  | landesverordnung
  /-- Sinngemäß die Verordnung BGBl. II Nr. 245/1999. -/
  | bgbl245aus1999
  /-- Abs 4 nennt nur das „dem Wert der Rente oder des Rententeils entsprechenden Kapital“ (**Lesart**, siehe Kopf). -/
  | nichtBestimmt
  deriving DecidableEq, Repr

/-- Maßstab der Berechnung am Tag der Zustimmung oder Antragstellung. `none`: außerhalb der Fassungen oder keine
    Versehrtenrente.

    @key 10000089/p29/abs3/satz2
    @key 10000089/p29/abs3/satz3 -/
def massstab (stichtag : Datum) (anteilBp : Nat) : Option Massstab :=
  if Datum.lt stichtag gufgBeginn || anteilBp == 0 || 10000 < anteilBp then none
  else if Datum.lt stichtag novelle2009 then some .landesverordnung
  else if anteilBp ≤ 2500 then some .bgbl245aus1999
  else some .nichtBestimmt

/-- Verschlimmerung nach den Fassungen bis 30. September 2009: länger als drei Monate und mehr als 10 Punkte. -/
def wesentlichBis2009 (zuwachsBp : Nat) (laengerAlsDreiMonate : Bool) : Bool :=
  laengerAlsDreiMonate && 1000 < zuwachsBp

/-- Verschlimmerung nach der geltenden Fassung (Abs 1 Satz 2): länger als drei Monate und mindestens 10 Punkte, oder
    es entsteht dadurch ein Rentenanspruch oder die Schwerversehrtheit. -/
def wesentlichAb2009 (zuwachsBp : Nat) (laengerAlsDreiMonate schwerOderAnspruchEntsteht : Bool) : Bool :=
  (laengerAlsDreiMonate && 1000 ≤ zuwachsBp) || schwerOderAnspruchEntsteht

/-- Besteht der Rentenanspruch trotz der Abfindung wieder, weil sich die Folgen nachträglich wesentlich
    verschlimmern? `ja`: ja, solange die Verschlimmerung besteht. `none`: Daten vor dem 1. Juli 1969 oder eine
    Verschlimmerung vor der Abfindung, oder Schwerversehrtheit ohne jeden Zuwachs.

    @key 10000089/p29/abs5/satz1
    @nicht-modelliert 10000089/p29/abs5/satz2: Kürzung der neu bemessenen Rente; keine Berechnung der Rente im Modell. -/
def renteTrotzAbfindung (abfindungstag stichtag : Datum) (zuwachsBp : Nat)
    (laengerAlsDreiMonate schwerOderAnspruchEntsteht : Bool) : Option Wertung :=
  let alt := wesentlichBis2009 zuwachsBp laengerAlsDreiMonate
  let neu := wesentlichAb2009 zuwachsBp laengerAlsDreiMonate schwerOderAnspruchEntsteht
  let w : Bool → Wertung := fun b => if b then .ja else .nein
  if Datum.lt abfindungstag gufgBeginn || Datum.lt stichtag abfindungstag ||
      (zuwachsBp == 0 && schwerOderAnspruchEntsteht) then none
  else if Datum.lt stichtag novelle2009 then some (w alt)
  else if !Datum.lt abfindungstag novelle2009 then some (w neu)
  else if alt == neu then some (w neu)
  else some .offen

/-- Ansprüche, die der letzte Absatz nennt. -/
inductive Anspruch where
  | unfallheilbehandlung
  /-- Körperersatzstücke, orthopädische Behelfe und andere Hilfsmittel. -/
  | hilfsmittel
  | hilflosenzuschuss
  | kinderzuschuesse
  | hinterbliebene
  deriving DecidableEq, Repr

/-- Bleibt der Anspruch von der Abfindung unberührt (Abs 6, früher Abs 5)? `some true`: ja. `none`: der Absatz der
    am Tag der Abfindung geltenden Fassung nennt ihn nicht (daraus folgt nicht, dass er wegfällt), oder der Tag liegt
    vor dem 1. Juli 1969.

    @key 10000089/p29/abs6 -/
def unberuehrt (abfindungstag : Datum) : Anspruch → Option Bool
  | a =>
    if Datum.lt abfindungstag gufgBeginn then none
    else match a with
      | .unfallheilbehandlung | .kinderzuschuesse | .hinterbliebene => some true
      | .hilfsmittel => if Datum.lt abfindungstag novelle2009 then none else some true
      | .hilflosenzuschuss => if Datum.lt abfindungstag novelle2009 then some true else none

/-! ## Beispiele -/

example : abfindbar ⟨2026, 12, 31⟩ 2500 true false .offen = some .voraussetzungenErfuellt := by decide
example : abfindbar ⟨2026, 12, 31⟩ 2500 false true .ja = some .ausgeschlossen := by decide
example : abfindbar ⟨2026, 12, 31⟩ 2501 true false .ja = some .ausgeschlossen := by decide
example : abfindbar ⟨2026, 12, 31⟩ 2501 false true .ja = some .voraussetzungenErfuellt := by decide
example : abfindbar ⟨2026, 12, 31⟩ 2501 false true .nein = some .ausgeschlossen := by decide
example : abfindbar ⟨2026, 12, 31⟩ 2501 false true .offen = some .offen := by decide
example : abfindbar ⟨1969, 7, 1⟩ 10000 true true .ja = some .voraussetzungenErfuellt := by decide
example : abfindbar ⟨1969, 6, 30⟩ 2000 true true .ja = none := by decide
example : abfindbar ⟨2026, 12, 31⟩ 0 true true .ja = none := by decide
example : abfindbar ⟨2026, 12, 31⟩ 10001 true true .ja = none := by decide
example : massstab ⟨2009, 9, 30⟩ 4000 = some .landesverordnung := by decide
example : massstab ⟨2009, 10, 1⟩ 2500 = some .bgbl245aus1999 := by decide
example : massstab ⟨2009, 10, 1⟩ 2501 = some .nichtBestimmt := by decide
example : massstab ⟨1969, 7, 1⟩ 2000 = some .landesverordnung := by decide
example : massstab ⟨1969, 6, 30⟩ 2000 = none := by decide
example : massstab ⟨2026, 1, 1⟩ 0 = none := by decide
example : massstab ⟨2026, 1, 1⟩ 10001 = none := by decide
example : renteTrotzAbfindung ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ 999 true false = some .nein := by decide
example : renteTrotzAbfindung ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ 1000 false false = some .nein := by decide
example : renteTrotzAbfindung ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ 700 false true = some .ja := by decide
example : renteTrotzAbfindung ⟨2005, 1, 1⟩ ⟨2009, 9, 30⟩ 1001 true false = some .ja := by decide
example : renteTrotzAbfindung ⟨2005, 1, 1⟩ ⟨2026, 1, 1⟩ 1000 true false = some .offen := by decide
example : renteTrotzAbfindung ⟨2005, 1, 1⟩ ⟨2026, 1, 1⟩ 1500 true false = some .ja := by decide
example : renteTrotzAbfindung ⟨2005, 1, 1⟩ ⟨2026, 1, 1⟩ 500 true false = some .nein := by decide
example : renteTrotzAbfindung ⟨2009, 10, 1⟩ ⟨2026, 1, 1⟩ 1000 true false = some .ja := by decide
example : renteTrotzAbfindung ⟨2020, 1, 1⟩ ⟨2019, 12, 31⟩ 2000 true false = none := by decide
example : renteTrotzAbfindung ⟨1969, 6, 30⟩ ⟨2019, 1, 1⟩ 2000 true false = none := by decide
example : renteTrotzAbfindung ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ 0 true true = none := by decide
/- Lesart „Tag der Abfindung“: eine Abfindung von 2008 führt auch heute noch die alte Liste (Gegenlesart: die Liste
    am Tag des Anspruchs). -/
example : unberuehrt ⟨2009, 9, 30⟩ .hilflosenzuschuss = some true := by decide
example : unberuehrt ⟨2009, 10, 1⟩ .hilflosenzuschuss = none := by decide
example : unberuehrt ⟨2009, 9, 30⟩ .hilfsmittel = none := by decide
example : unberuehrt ⟨2009, 10, 1⟩ .hilfsmittel = some true := by decide
example : unberuehrt ⟨1969, 6, 30⟩ .hinterbliebene = none := by decide
example : unberuehrt ⟨2026, 1, 1⟩ .hinterbliebene = some true := by decide

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): Am 1. Oktober 2009 wechselt für jede Rente bis 25 % der Vollrente der Maßstab: davor die Verordnung der
    Landesregierung, seither BGBl. II Nr. 245/1999. -/
theorem massstab_wechsel (anteilBp : Nat) (h0 : 0 < anteilBp) (h : anteilBp ≤ 2500) :
    massstab ⟨2009, 9, 30⟩ anteilBp = some .landesverordnung ∧
      massstab ⟨2009, 10, 1⟩ anteilBp = some .bgbl245aus1999 := by
  have h1 : (anteilBp == 0) = false := by simp; omega
  have h2 : ¬ 10000 < anteilBp := by omega
  have a : Datum.lt ⟨2009, 9, 30⟩ gufgBeginn = false := by decide
  have b : Datum.lt ⟨2009, 10, 1⟩ gufgBeginn = false := by decide
  have c : Datum.lt ⟨2009, 9, 30⟩ novelle2009 = true := by decide
  have d : Datum.lt ⟨2009, 10, 1⟩ novelle2009 = false := by decide
  simp [massstab, h, h1, h2, a, b, c, d]

example : massstab ⟨2009, 9, 30⟩ 2000 = some .landesverordnung ∧
    massstab ⟨2009, 10, 1⟩ 2000 = some .bgbl245aus1999 := massstab_wechsel 2000 (by decide) (by decide)

/-- Genau 10 Prozentpunkte länger als drei Monate: nach den früheren Fassungen nicht wesentlich, nach der geltenden
    wesentlich. -/
theorem genau_zehn_punkte :
    wesentlichBis2009 1000 true = false ∧ wesentlichAb2009 1000 true false = true := by decide

/-- Die neue Schwelle ist nie strenger als die alte: Was früher wesentlich war, ist es auch heute. -/
theorem neu_nicht_strenger (z : Nat) (m s : Bool) (h : wesentlichBis2009 z m = true) :
    wesentlichAb2009 z m s = true := by
  simp [wesentlichBis2009] at h
  simp [wesentlichAb2009, h.1]
  omega

example : wesentlichAb2009 1500 true false = true := neu_nicht_strenger 1500 true false (by decide)

/-- Die Prüfung der Voraussetzungen ändert kein entschiedenes Ergebnis, wenn die offene Wertung zur wirtschaftlichen
    Sicherung entschieden wird. -/
theorem abfindbar_monoton (stichtag : Datum) (anteilBp : Nat) (z a : Bool) (r : Abfindbarkeit)
    (w w' : Wertung) (hw : w.Verfeinert w') (h : abfindbar stichtag anteilBp z a w = some r) (hr : r ≠ .offen) :
    abfindbar stichtag anteilBp z a w' = some r := by
  rcases hw with rfl | rfl
  · unfold abfindbar at h ⊢
    by_cases c1 : (Datum.lt stichtag gufgBeginn || anteilBp == 0 || decide (10000 < anteilBp)) = true
    · rw [ite_eq_left c1] at h; cases h
    · rw [ite_eq_right c1] at h ⊢
      by_cases c2 : anteilBp ≤ 2500
      · rw [ite_eq_left c2] at h ⊢; exact h
      · rw [ite_eq_right c2] at h ⊢
        by_cases c3 : (!a) = true
        · rw [ite_eq_left c3] at h ⊢; exact h
        · rw [ite_eq_right c3] at h
          exact absurd (Option.some.inj h).symm hr
  · exact h

example : abfindbar ⟨2026, 1, 1⟩ 2000 true false .nein = some .voraussetzungenErfuellt :=
  abfindbar_monoton _ _ _ _ _ .offen .nein (Or.inl rfl) (by decide) (by decide)

end AustrianLawLean.OoGemUnfallVO

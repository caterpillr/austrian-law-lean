import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Mietzins bei geförderten Wohnungen (§§ 51, 52)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 28. Dezember 2026. § 51 in der
Fassung ab 9. Jänner 2024 (`LST40031729`, LGBl. Nr. 3/2024), § 52 in der Fassung ab 26. Oktober 2022 (`LST40029935`). Die Fassung des § 51
davor (`LST40027985`, mit Stand 8. Jänner 2024 gelesen) verlangte in Abs 5 Eigenmittel gemeinnütziger Bauvereinigungen von 20 statt
10 Prozent.

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 51 Abs 1 Z 2** (`LST40031729`): „wobei dem Betrag ein Abstattungszeitraum von mindestens 20 und höchstens 35 Jahren sowie eine jährliche
  Verzinsung von höchstens 6 % abzüglich allfälliger Zuschüsse zugrunde zu legen sind“
* **§ 51 Abs 5:** „darf der Hauptmietzins (Aufwand zur Refinanzierung der Errichtungskosten) höchstens 2/3 des Richtwertes für das Bundesland
  Steiermark gemäß Richtwertgesetz betragen.“
* **§ 52 Abs 2** (`LST40029935`): „wenn der Vereinbarung mindestens drei Viertel der Mieter des Hauses – berechnet nach der Zahl der im
  Zeitpunkt der Vereinbarung vermieteten Mietgegenstände – zustimmen“
* **§ 52 Abs 7:** „darf der Hauptmietzins in den ersten 15 Jahren nach Bezug der Wohnung nicht höher als der Richtwert gemäß dem
  Richtwertgesetz sein. Wenn ein erhöhter Schwierigkeitsgrad bei der Umsetzung der Assanierung vorliegt, kann dieser befristete Richtwert um
  10 Prozent überschritten werden.“
* **§ 52 Abs 8:** „Für Förderungen im Rahmen der umfassenden Sanierung sowie der Assanierung, die ab 1. Jänner 2023 gewährt wurden“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 51 Abs 1 ab dem 17. Oktober 1998 (§ 56 Abs 7), Abs 5 in der gelesenen Fassung ab dem 9. Jänner 2024 (Abs 40). § 52 Abs 2 ab dem 1. Jänner
1993 (**Lesart**, kein eigener Zeitpunkt), Abs 4 ab dem 18. Juni 1994 (Abs 2), Abs 6a ab dem 7. Februar 2019 (Abs 34), Abs 7 ab dem 13. Juli 2011 (Abs 27), Abs 8 ab dem
26. Oktober 2022 (Abs 38). Vorher `none`. Die Funktionen nehmen den Richtwert als Eingabe; sein jeweiliger Betrag ergibt sich aus dem
Richtwertgesetz und ist hier nicht festgehalten.

## Rechtsprechung

Keine Rechtssätze gefunden. Abgefragt (28. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §51"` und `§52` bei `Justiz` und `Vwgh` (je 0 Treffer).

## Befunde

* **Bei Assanierungen mit Förderung ab 2023 gilt die Grenze von zwei Dritteln** (`assanierung_ab_2023_zwei_drittel`), auch wenn Abs 7 allein
  den vollen Richtwert oder 110 Prozent erlauben würde: Beide sind Höchstgrenzen.
* **Drei von vier Mietgegenständen genügen, zwei von drei nicht** (`drei_viertel_grenze`).

## Nicht modelliert

* @nicht-modelliert 20000948/p51/abs2: Absetzbarkeit in der Hauptmietzinsabrechnung.
* @nicht-modelliert 20000948/p51/abs3: Weitereinhebung zur verstärkten Tilgung.
* @nicht-modelliert 20000948/p51/abs4: Mietzins für Einstellplätze (ortsüblich).
* @nicht-modelliert 20000948/p52/abs3: gesonderte Sanierung einzelner Trakte.
* @nicht-modelliert 20000948/p52/abs5: Absetzbarkeit geförderter Darlehen.
* @nicht-modelliert 20000948/p52/abs6: Positionen der Mietzinsbildung nach umfassender Sanierung mit dem Kategoriebetrag D.
* Die Anpassung nach dem Verbraucherpreisindex in Jahren ohne Richtwertanpassung (§ 51 Abs 5 Satz 3) und die Vorgaben des
  Wohnungsgemeinnützigkeitsgesetzes.
* @nicht-modelliert 20000948/p51/abs1/satz2: Satzteil zum Baurecht (Bauzins).
* @nicht-modelliert 20000948/p51/abs1/z1: Betrag zur Tilgung und Verzinsung laut Endabrechnung.
* @nicht-modelliert 20000948/p51/abs1/z4: Rückstellung nach Bedarf.
* @nicht-modelliert 20000948/p52/abs1: Zulässigkeit von Vereinbarungen ohne eigene Grenze.
* @nicht-modelliert 20000948/p52/abs4/satz2: Entscheidung des Gerichts.
* @nicht-modelliert 20000948/p52/abs4/satz3: Verfahrensverweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 52 Stmk WFG 1993 | `assanierung_ab_2023_zwei_drittel`, `drei_viertel_grenze`

namespace AustrianLawLean.StmkWFG.Mietzins

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 56 Abs 7. -/
def fassung1998 : Datum := ⟨1998, 10, 17⟩
/-- § 56 Abs 40. -/
def fassung2024 : Datum := ⟨2024, 1, 9⟩
/-- § 56 Abs 34. -/
def fassung2019 : Datum := ⟨2019, 2, 7⟩
/-- § 56 Abs 27. -/
def fassung2011 : Datum := ⟨2011, 7, 13⟩
/-- § 56 Abs 38. -/
def fassung2022 : Datum := ⟨2022, 10, 26⟩
/-- § 56 Abs 2: Änderung des § 52 Abs 1 und 4. -/
def fassung1994 : Datum := ⟨1994, 6, 18⟩
/-- Wiederverlautbarte Fassung. -/
def fassungWv : Datum := ⟨1993, 1, 1⟩

/-! ## Neubauten (§ 51) -/

/-- § 51 Abs 1 gilt nur für Wohnungen, die von Gemeinden, Gemeindeverbänden oder gewerblichen Bauträgern errichtet und nach dem
    II. Hauptstück gefördert wurden, und nur, „sofern nicht eine andere Höhe in Form einer Förderungsvoraussetzung festgelegt wird“.
    @key p51/abs1/satz1 -/
def abs1Anwendbar (errichtetVonGemeindeVerbandOderBautraeger andereHoeheFestgelegt : Bool) : Bool :=
  errichtetVonGemeindeVerbandOderBautraeger && !andereHoeheFestgelegt

/-- § 51 Abs 1 Z 2: Abstattungszeitraum der Eigenmittel (Monate) und Verzinsung (Basispunkte im Jahr).
    @key p51/abs1/z2 -/
def eigenmittelAbstattungZulaessig (stichtag : Datum) (anwendbar : Bool) (monate zinsBp : Nat) : Option Bool :=
  if Datum.lt stichtag fassung1998 || !anwendbar then none
  else some (decide (240 ≤ monate) && decide (monate ≤ 420) && decide (zinsBp ≤ 600))

/-- § 51 Abs 1 Z 3: höchstens 6 % des Einheitswerts bei Baubeginn im Jahr (Grundkostenanteil). Bei einem Baurecht tritt an die Stelle der
    Bauzins; diese Prüfung gilt dann nicht.
    @key p51/abs1/z3 -/
def grundkostenanteilZulaessig (stichtag : Datum) (anwendbar : Bool) (jahresbetragCent einheitswertCent : Nat) : Option Bool :=
  if Datum.lt stichtag fassung1998 || !anwendbar then none else some (decide (100 * jahresbetragCent ≤ 6 * einheitswertCent))

/-- § 51 Abs 5 Satz 1 und 2: höchstzulässiger Anteil am Richtwert in Prozentpunkten des Richtwerts, als Bruch `(Zähler, Nenner)`.
    `programmAb2015`: Förderung im Rahmen der Förderungsprogramme ab 2015; sonst gilt Abs 5 nicht (`none`). `none` auch vor dem
    9. Jänner 2024. `entlastetUndEigenmittelProzent`: keine dauernde Belastung mit Grund- und auswärtigen Aufschließungskosten, und
    Eigenmittel gemeinnütziger Bauvereinigungen (oder gleichgestellte Mittel zu gleichen oder günstigeren Bedingungen) in diesem
    Prozentausmaß (mindestens 10 für die niedrigere Grenze).
    @key p51/abs5 -/
def deckelNeubau (stichtag : Datum) (programmAb2015 keineBelastung : Bool) (eigenmittelProzent : Nat) : Option (Nat × Nat) :=
  if Datum.lt stichtag fassung2024 || !programmAb2015 then none
  else some (if keineBelastung && decide (10 ≤ eigenmittelProzent) then (60, 100) else (2, 3))

/-- Liegt der Mietzins höchstens beim Bruch `(z, n)` des Richtwerts (beide in Cent je Quadratmeter)? -/
def innerhalb (mietzins richtwert : Nat) : Nat × Nat → Bool
  | (z, n) => decide (n * mietzins ≤ z * richtwert)

/-! ## Sanierungen (§ 52) -/

/-- Maßnahmen, für die § 52 Abs 2 eine bindende Mehrheitsvereinbarung kennt. -/
inductive Massnahme where
  /-- Z 1: Wasser-, Strom- und Gasleitungen. -/
  | leitungen
  /-- Z 2: Sanitär- und Zentralheizungsanlagen. -/
  | sanitaerOderHeizung
  /-- Z 3: Arbeiten nach § 24 Abs 1 Z 2, 4, 5 und 6. -/
  | paragraph24Z2456
  | sonstige
  deriving DecidableEq, Repr

/-- § 52 Abs 2: Sind alle Mieter des Hauses an die Vereinbarung gebunden? `mietgegenstaende` sind die bei der Vereinbarung vermieteten.
    Wird ein selbständiger Trakt gesondert saniert (§ 52 Abs 3), zählen die Mietgegenstände des Trakts.
    `none` vor dem 1. Jänner 1993 und bei mehr Zustimmungen als vermieteten Mietgegenständen. Ohne Mehrheit ist es `false`; die Vereinbarung bindet dann jedenfalls nicht nach Abs 2.
    @key p52/abs2 -/
def alleMieterGebunden (stichtag : Datum) (m : Massnahme) (allgemeineTeile belastungNachAufteilung : Bool)
    (zustimmend mietgegenstaende : Nat) : Option Bool :=
  if Datum.lt stichtag fassungWv then none
  else if mietgegenstaende < zustimmend then none
  else some (decide (m ≠ .sonstige) && allgemeineTeile && belastungNachAufteilung && decide (0 < mietgegenstaende)
    && decide (3 * mietgegenstaende ≤ 4 * zustimmend))

/-- § 52 Abs 4: Eine Erhöhung darf unter Berücksichtigung der Mietzinsreserve das zur Deckung der Kosten Notwendige nicht übersteigen.
    Darüber `nein`; darunter `offen`, weil Abs 4 nur die Obergrenze nennt.
    @key p52/abs4/satz1 -/
def erhoehungZulaessig (stichtag : Datum) (deckungsbedarfCent mietzinsreserveCent erhoehungCent : Nat) : Option Wertung :=
  if Datum.lt stichtag fassung1994 then none
  else some (if decide (erhoehungCent ≤ deckungsbedarfCent - mietzinsreserveCent) then .offen else .nein)

/-- Art der geförderten Sanierung für die Mietzinsgrenzen. -/
structure Sanierung where
  /-- Die Förderung erfolgt vorrangig durch nicht rückzahlbare Beiträge (Abs 6a). -/
  vorrangigBeitraege : Bool
  /-- Assanierung (Abs 7 und 8). -/
  assanierung : Bool
  /-- Umfassende Sanierung (Abs 6a, 8). -/
  umfassendeSanierung : Bool
  /-- Neuvermietung der Wohnung nach der umfassenden Sanierung (Abs 6, von dem Abs 6a abweicht). -/
  neuvermietung : Bool
  /-- Abs 6 letzter Satz: innerhalb der Laufzeit der Hauptförderung und nicht nur der Einbau eines Personenaufzugs gefördert. -/
  innerhalbAbs6 : Bool
  /-- Tag der Gewährung der Förderung. -/
  gewaehrt : Datum
  /-- Volle Jahre seit Bezug der Wohnung. -/
  jahreSeitBezug : Nat
  /-- Abs 7: erhöhter Schwierigkeitsgrad. -/
  erschwert : Wertung

/-- Abs 6a: zwei Drittel des Richtwerts bei vorrangiger Beitragsförderung, abweichend von Abs 6, also bei der Neuvermietung nach einer
    umfassenden Sanierung und nur im Geltungsbereich des Abs 6. -/
def deckel6a (stichtag : Datum) (s : Sanierung) : Bool :=
  !Datum.lt stichtag fassung2019 && s.vorrangigBeitraege && s.umfassendeSanierung && s.neuvermietung && s.innerhalbAbs6

/-- Abs 8: zwei Drittel für ab 1. Jänner 2023 gewährte Förderungen umfassender Sanierungen und Assanierungen. -/
def deckel8 (stichtag : Datum) (s : Sanierung) : Bool :=
  !Datum.lt stichtag fassung2022 && (s.assanierung || s.umfassendeSanierung) && Datum.le ⟨2023, 1, 1⟩ s.gewaehrt

/-- § 52 Abs 6a, 7, 8: Liegt der Hauptmietzins unter den Höchstgrenzen (Cent je Quadratmeter)? `ja` und `nein` nach den anwendbaren
    Grenzen, `offen`, soweit es am erhöhten Schwierigkeitsgrad hängt. Die Abstellplätze sind nach Abs 8 nicht erfasst. Die Grenzen nach
    Abs 6 sind nicht modelliert; wo Abs 6 ohne Abs 6a greift, ist die Antwort höchstens `offen`. `mietzins` ist ohne die daneben zulässige Erhaltungsrücklage; bei Abs 8 zählt die Küchen- und sonstige
    Erstausstattung mit. `none`, wenn keine der Grenzen anwendbar ist.
    @key p52/abs6a
    @key p52/abs7
    @key p52/abs8 -/
def mietzinsSanierungZulaessig (stichtag : Datum) (s : Sanierung) (mietzins richtwert : Nat) : Option Wertung :=
  let zweiDrittel := deckel6a stichtag s || deckel8 stichtag s
  let abs7 := !Datum.lt stichtag fassung2011 && s.assanierung && decide (s.jahreSeitBezug < 15)
  if !zweiDrittel && !abs7 then none
  else
    let w2 : Wertung := if zweiDrittel && !innerhalb mietzins richtwert (2, 3) then .nein else .ja
    let w7 : Wertung :=
      if !abs7 || innerhalb mietzins richtwert (1, 1) then .ja
      else if innerhalb mietzins richtwert (11, 10) then s.erschwert
      else .nein
    -- Greift Abs 6 ohne Abs 6a, kann die nicht modellierte Berechnung nach Abs 6 die Miete zusätzlich begrenzen.
    let w6 : Wertung :=
      if s.umfassendeSanierung && s.neuvermietung && s.innerhalbAbs6 && !deckel6a stichtag s then .offen else .ja
    some (Wertung.und w2 (Wertung.und w7 w6))

/-! ## Sätze -/

/-- Bei einer ab 2023 geförderten Assanierung ist ein Mietzins über zwei Dritteln des Richtwerts unzulässig, auch bei erschwerter
    Umsetzung. -/
theorem assanierung_ab_2023_zwei_drittel (stichtag : Datum) (s : Sanierung) (m r : Nat) (h : deckel8 stichtag s = true)
    (hm : innerhalb m r (2, 3) = false) : mietzinsSanierungZulaessig stichtag s m r = some .nein := by
  simp [mietzinsSanierungZulaessig, h, hm, Wertung.und]

/-- Drei Viertel genügen, zwei Drittel nicht. -/
theorem drei_viertel_grenze :
    alleMieterGebunden ⟨2026, 1, 1⟩ .leitungen true true 3 4 = some true
      ∧ alleMieterGebunden ⟨2026, 1, 1⟩ .leitungen true true 2 3 = some false := by decide

/-! ## Beispiele -/

/-- Muster: Assanierung, 2024 gewährt, erschwert. -/
def musterAssanierung : Sanierung := ⟨false, true, false, false, false, ⟨2024, 1, 1⟩, 0, .ja⟩

example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ musterAssanierung 667 1000 = some .nein :=
  assanierung_ab_2023_zwei_drittel _ _ _ _ (by decide) (by decide)
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ musterAssanierung 666 1000 = some .ja := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ { musterAssanierung with gewaehrt := ⟨2022, 12, 31⟩ } 1100 1000 = some .ja := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ { musterAssanierung with gewaehrt := ⟨2022, 12, 31⟩ } 1101 1000 = some .nein := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ { musterAssanierung with gewaehrt := ⟨2022, 12, 31⟩, erschwert := .nein } 1001 1000
    = some .nein := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ { musterAssanierung with gewaehrt := ⟨2022, 12, 31⟩, erschwert := .offen } 1000 1000
    = some .ja := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ { musterAssanierung with gewaehrt := ⟨2022, 12, 31⟩, jahreSeitBezug := 15 } 2000 1000
    = none := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ ⟨true, false, true, true, true, ⟨2020, 1, 1⟩, 3, .offen⟩ 700 1000 = some .nein := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ ⟨true, false, true, true, false, ⟨2020, 1, 1⟩, 3, .offen⟩ 700 1000 = none := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ ⟨false, true, true, true, true, ⟨2015, 1, 1⟩, 0, .ja⟩ 900 1000 = some .offen := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ ⟨true, false, true, false, true, ⟨2020, 1, 1⟩, 3, .offen⟩ 700 1000 = none := by decide
example : mietzinsSanierungZulaessig ⟨2026, 1, 1⟩ ⟨true, false, false, true, true, ⟨2020, 1, 1⟩, 3, .offen⟩ 700 1000 = none := by decide
example : mietzinsSanierungZulaessig ⟨2019, 2, 6⟩ ⟨true, false, true, true, true, ⟨2018, 1, 1⟩, 0, .offen⟩ 700 1000 = none := by decide
example : deckelNeubau ⟨2026, 1, 1⟩ true true 10 = some (60, 100) := by decide
example : deckelNeubau ⟨2026, 1, 1⟩ true true 9 = some (2, 3) := by decide
example : deckelNeubau ⟨2026, 1, 1⟩ true false 50 = some (2, 3) := by decide
example : deckelNeubau ⟨2026, 1, 1⟩ false true 10 = none := by decide
example : deckelNeubau ⟨2024, 1, 8⟩ true true 10 = none := by decide
example : innerhalb 600 1000 (60, 100) = true := by decide
example : innerhalb 601 1000 (60, 100) = false := by decide
example : eigenmittelAbstattungZulaessig ⟨2026, 1, 1⟩ true 240 600 = some true := by decide
example : eigenmittelAbstattungZulaessig ⟨2026, 1, 1⟩ true 239 600 = some false := by decide
example : eigenmittelAbstattungZulaessig ⟨2026, 1, 1⟩ true 421 600 = some false := by decide
example : eigenmittelAbstattungZulaessig ⟨2026, 1, 1⟩ true 420 601 = some false := by decide
example : grundkostenanteilZulaessig ⟨2026, 1, 1⟩ true 6 100 = some true := by decide
example : grundkostenanteilZulaessig ⟨2026, 1, 1⟩ true 7 100 = some false := by decide
example : alleMieterGebunden ⟨2026, 1, 1⟩ .sonstige true true 4 4 = some false := by decide
example : alleMieterGebunden ⟨2026, 1, 1⟩ .sanitaerOderHeizung false true 4 4 = some false := by decide
example : alleMieterGebunden ⟨2026, 1, 1⟩ .paragraph24Z2456 true false 4 4 = some false := by decide
example : alleMieterGebunden ⟨2026, 1, 1⟩ .leitungen true true 0 0 = some false := by decide
example : eigenmittelAbstattungZulaessig ⟨2026, 1, 1⟩ (abs1Anwendbar false false) 240 600 = none := by decide
example : grundkostenanteilZulaessig ⟨2026, 1, 1⟩ (abs1Anwendbar true true) 6 100 = none := by decide
example : abs1Anwendbar true false = true := by decide
example : alleMieterGebunden ⟨2026, 1, 1⟩ .leitungen true true 5 4 = none := by decide
example : erhoehungZulaessig ⟨1994, 6, 17⟩ 100 30 70 = none := by decide
example : erhoehungZulaessig ⟨2026, 1, 1⟩ 100 30 70 = some .offen := by decide
example : erhoehungZulaessig ⟨2026, 1, 1⟩ 100 30 71 = some .nein := by decide

end AustrianLawLean.StmkWFG.Mietzins

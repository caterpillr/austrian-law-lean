import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landtagsklubs.Bausteine

/-!
# Burgenländisches Landtagsklubsfinanzierungsgesetz (Bgld LKFG): Unterstützung, Verteilung, Zahlungstermine

Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LBG40014053`), § 2 (`LBG40028282`), § 3 (`LBG40014055`), § 4 (`LBG40028283`); Gesetzesnummer `20000915`;
geltende Fassung am 1. Jänner 2027 (RIS-Abruf 31. Dezember 2026). § 2 Abs 1 und Abs 3 stehen in den Fassungen seit
2020 beziehungsweise 2025 (§ 4 Abs 2 und Abs 3); ältere Fassungen sind nicht modelliert.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 4 Abs 1). Die Zahlungstermine und die Neuberechnung (§ 3) sind seit 2013
unverändert. Der Jahresbetrag (§ 2 Abs 1) hängt an Gehaltsbändern des Landesbedienstetengesetzes 2020; die Gehälter
stehen nicht im Gesetz und sind deshalb Eingabe (`gesamtCent`).

## Rechtsprechung

Suche nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh): keine Entscheidung. Nach einzelnen Paragraphen ist nicht gesucht.
Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Die Zahl der Mitglieder der Landesregierung, die einem Klub angehören, zählt für die Verteilung nicht
  (§ 2 Abs 3). Ein Klub mit mehr Regierungsmitgliedern als Klubmitgliedern ist unmöglich (`zaehlendeMitglieder`).
* Der Anteil eines Klubs ist der Gesamtbetrag mal zählende Mitglieder, geteilt durch die Summe der zählenden
  Mitglieder aller Klubs (§ 2 Abs 2). Geht der Bruch nicht in Cent auf, sagt das Gesetz nichts zur Rundung; dann
  gibt das Modell `none` aus und rechnet nicht weiter.
* Vier Teilbeträge gleicher Höhe gibt es nur, wenn der Jahresbetrag in Cent durch vier teilbar ist (§ 3 Abs 1).
* Die Neuberechnung nach einer Veränderung gilt vom 1. des folgenden Monats an (§ 3 Abs 2), nicht vom Tag der
  Veränderung (`Landtagsklubs.monatserstesNach`).

## Annahmen

* Der Gesamtbetrag (§ 2 Abs 1) ist eine Eingabe in Cent. Das Gesetz nennt Gehaltsbänder, keine Beträge.
* Mitglieder und Regierungsmitglieder sind Eingaben zum Stichtag der Berechnung.
* Die Zahlungstermine werden nicht verschoben: das Gesetz sagt nichts über einen Samstag, Sonntag oder Feiertag.
  Die Funktion gibt den Tag des Gesetzes aus, nicht einen verschobenen Tag.

## Nicht modelliert

* **§ 1** (Zweck der Unterstützung, Klubs der im Landtag vertretenen Parteien): Zweckbindung ohne eigene Rechtsfolge.
* **§ 2 Abs 1** (Jahresbruttobetrag von 29 Bediensteten nach den Gehaltsbändern B1/15, B1/11 und B1/1): Betrag in der
  Landesbesoldung, nicht im Gesetz; Eingabe.
* **§ 3 Abs 1 Satz 1** (Anweisung aus Landesmitteln auf das Konto des Klubs): Zahlungsweg ohne Frist.
* **§ 4 Abs 2 und Abs 3** (Geltung der Änderungen ab der Kundmachung, erstmals 2020 und 2025): Übergangsrecht für
  vergangene Jahre; das Modell rechnet die Fassung am 1. Jänner 2027; `zahlungstermineAm`
  nennt Termine ab 2013, weil § 3 seither gleich ist.

## Stellen

@nicht-modelliert 20000915/p1: Zweck der Unterstützung: keine Rechtsfolge in der Berechnung.
@nicht-modelliert 20000915/p2/abs1: Gesamtbetrag nach Gehaltsbändern: Eingabe `gesamtCent`, das Gesetz nennt keine Zahl.
@key 20000915/p2/abs2
@key 20000915/p2/abs3
@nicht-modelliert 20000915/p3/abs1/satz1: Gewährung aus Landesmitteln: keine Frist.
@key 20000915/p3/abs1/satz2
@nicht-modelliert 20000915/p3/abs2/satz1: Neuberechnung selbst: nur der Stichtag (Satz 2) ist gerechnet.
@key 20000915/p3/abs2/satz2
@key 20000915/p4/abs1
@nicht-modelliert 20000915/p4/abs2-3: Übergangsrecht für 2020 und 2025; gerechnet ist die Fassung am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 4 Bgld LKFG | `zaehlend_plus_regierung`, `teilbetrag_exakt`, `zahlungstermineAm`

namespace AustrianLawLean.BgldLKFG

open AustrianLawLean.Grundlagen AustrianLawLean.Landtagsklubs

/-- Die Mitglieder eines Klubs, die nach § 2 Abs 2 zählen: alle Klubmitglieder ohne die Mitglieder der Landesregierung
(§ 2 Abs 3). `none`, wenn mehr Regierungsmitglieder angegeben sind, als der Klub Mitglieder hat. -/
def zaehlendeMitglieder (mitglieder regierung : Nat) : Option Nat :=
  if regierung ≤ mitglieder then some (mitglieder - regierung) else none

/-- Wenn zählende Mitglieder angegeben sind, ergänzen sie zusammen mit den Regierungsmitgliedern die Klubmitglieder. -/
theorem zaehlend_plus_regierung (m r z : Nat) (h : zaehlendeMitglieder m r = some z) : z + r = m := by
  unfold zaehlendeMitglieder at h
  split at h
  · cases h
    omega
  · exact absurd h (by simp)

/-- Beispiel: Ein Klub mit 4 Mitgliedern, davon 1 in der Landesregierung, hat 3 zählende Mitglieder. -/
example : zaehlendeMitglieder 4 1 = some 3 := by decide

/-- Beispiel: Ein Klub mit 2 Mitgliedern und 3 Regierungsmitgliedern ist unmöglich: `none`. -/
example : zaehlendeMitglieder 2 3 = none := by decide

/-- Der Teilbetrag nach § 3 Abs 1: der Jahresbetrag in vier gleich großen Teilen, in Cent. Geht er nicht in vier
gleiche Cent-Teile auf, ist der Teilbetrag `none`. -/
def teilbetragCent? (jahresbetragCent : Nat) : Option Nat :=
  if jahresbetragCent % 4 = 0 then some (jahresbetragCent / 4) else none

/-- Geht der Teilbetrag auf, ergeben die vier Teile genau den Jahresbetrag. -/
theorem teilbetrag_exakt (b t : Nat) (h : teilbetragCent? b = some t) : 4 * t = b := by
  unfold teilbetragCent? at h
  split at h
  · rename_i hc
    cases h
    exact Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero hc)
  · exact absurd h (by simp)

/-- Beispiel: 100.000 Euro im Jahr ergeben vier Teile zu 25.000 Euro. -/
example : teilbetragCent? 10000000 = some 2500000 := by decide

/-- Beispiel: Ein Jahresbetrag von 100.000,01 Euro geht nicht in vier gleiche Cent-Teile auf: `none`. -/
example : teilbetragCent? 10000001 = none := by decide

/-- Die Zahlungstermine nach § 3 Abs 1 Satz 2: 1. Februar, 1. Mai, 1. August und 1. November des Jahres `j`. -/
def zahlungstermine (j : Nat) : List Datum :=
  [⟨j, 2, 1⟩, ⟨j, 5, 1⟩, ⟨j, 8, 1⟩, ⟨j, 11, 1⟩]

/-- Beispiel: Für 2027 sind es der 1. Februar, 1. Mai, 1. August und 1. November 2027. -/
example : zahlungstermine 2027 = [⟨2027, 2, 1⟩, ⟨2027, 5, 1⟩, ⟨2027, 8, 1⟩, ⟨2027, 11, 1⟩] := by decide

/-- Die Zahlungstermine, wenn das Gesetz am Stichtag gilt: seit 1. Jänner 2013 (§ 4 Abs 1), § 3 seither unverändert.
Vor dem Stichtag 1. Jänner 2013 gibt es das Gesetz nicht: `none`. -/
def zahlungstermineAm (stichtag : Datum) (j : Nat) : Option (List Datum) :=
  if stichtag.jahr < 2013 ∨ j < 2013 then none else some (zahlungstermine j)

/-- Beispiel: Am 31. Dezember 2012 gilt das Gesetz noch nicht. -/
example : zahlungstermineAm ⟨2012, 12, 31⟩ 2012 = none := by decide

/-- Beispiel: Am 1. Jänner 2013 gelten die Zahlungstermine des Jahres 2013. -/
example : zahlungstermineAm ⟨2013, 1, 1⟩ 2013 = some (zahlungstermine 2013) := by decide

/-- Beispiel: Ein Klub mit 4 Mitgliedern, davon 1 in der Landesregierung, zählt 3 Mitglieder. Bei einem Gesamtbetrag
von 12.000.000 Cent und 20 zählenden Mitgliedern in der Summe bekommt er 1.800.000 Cent (§ 2 Abs 2, Abs 3). -/
example : (zaehlendeMitglieder 4 1).bind (fun z => anteilCent? 12000000 z 20) = some 1800000 := by decide

/-- Die Neuberechnung nach § 3 Abs 2 gilt vom Monatsersten nach der Veränderung: am 1. März 2027 gilt der 1. April. -/
example : monatserstesNach ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Grenzfall: Ein Klub, dessen Mitglieder alle in der Regierung sind, zählt 0. -/
example : zaehlendeMitglieder 1 1 = some 0 := by decide

/-- Grenzfall: Am 31. Dezember 2012 gilt das Gesetz noch nicht, auch für 2013. -/
example : zahlungstermineAm ⟨2012, 12, 31⟩ 2013 = none := by decide

/-- Grenzfall: Am 1. Jänner 2013 für das Jahr 2012 gibt es keine Termine. -/
example : zahlungstermineAm ⟨2013, 1, 1⟩ 2012 = none := by decide

end AustrianLawLean.BgldLKFG

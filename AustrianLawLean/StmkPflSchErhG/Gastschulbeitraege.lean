import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Pflichtschulerhaltungsgesetz 2004: Gastschulbeiträge (§ 35)

Keine Rechtsauskunft. Siehe README.

Fassung: § 35 (`LST40031286`), Gesetzesnummer `20000173` (Landesrecht Steiermark). Wortlaut aus dem RIS, Stand 2026-12-30: § 35 in der Fassung
`LST40031286`, in Kraft seit 5. Oktober 2023 (LGBl. Nr. 93/2023). Die früheren Fassungen (ab 1. Jänner 2022 und ab 1. September 2006)
sind nicht modelliert: Die Funktionen mit einem Stichtag geben vor dem 5. Oktober 2023 `none`.

Modelliert: § 35 Abs 1 (Auslöser Z 1 bis 3), Abs 2 (Vereinbarung nach § 30 Abs 5 entfällt die Vorschreibung), Abs 3
(Beitrag je Schulpflichtigem, die Kopfquote), Abs 4 (Tagesbetreuung, Differenz zum Betreuungsbeitrag der Schulerhaltergemeinde).

Nicht modelliert: die Zustimmung nach § 23 Abs 2 bis 4 (die Eingaben „Zustimmung erteilt“ und ‚ohne Zustimmung nach § 23 Abs 4‘
sind dem Aufrufer überlassen), die Schülerzahlen (Eingaben) und die Vorschreibung nach § 37 (siehe `Beitraege.lean`).

## Lesarten (nicht im Wortlaut entschieden)

* **‚Außerhalb des Schulsprengels Hauptwohnsitz‘.** § 35 Abs 1 setzt voraus, dass die Schülerin oder der Schüler außerhalb des
  Schulsprengels den Hauptwohnsitz hat. Das ist eine Eingabe.
* **Die Zustimmung in Z 1.** Z 1 verlangt die Zustimmung des Erhalters der sprengelmäßig zuständigen Schule, außer in den Fällen des
  § 23 Abs 4. Ob die Zustimmung vorliegt oder entfällt, ist eine Eingabe (`z1`).
* **Die Kopfquote ohne Rundung.** § 35 Abs 3 teilt die sonstigen Schulerhaltungskosten durch die Gesamtzahl. Der Text sagt
  nichts über Rundung; geht die Division nicht auf, gibt das Modell `none` aus.
* **Tagesbetreuung nach Abs 4.** „Differenz“ wird als Abzug in ganzen Cent gelesen; ist der ermäßigte Betrag höher als der volle, gibt
  das Modell `none`.

## Geltungsbeginn

Fassung ab 5. Oktober 2023. `gastschulbeitragAm` und `kopfquoteAm` geben vor diesem Tag `none`.

## Befunde

* **Die Vereinbarung nach § 30 Abs 5 lässt die Vorschreibung und die Entrichtung entfallen** (§ 35 Abs 2 sagt „Die Vorschreibung und
  Entrichtung … entfällt“). `vorschreibungNoetig` gibt deshalb auch für die Entrichtung die Antwort; die Vereinbarung selbst wird nicht
  geprüft, sie ist eine Eingabe. Die Kopfquote nach Abs 3 gibt es bei einer Vereinbarung nicht (`kopfquoteNachVereinbarung`).
* **Ohne Hauptwohnsitz außerhalb des Sprengels gibt es keinen Gastschulbeitrag**, auch nicht nach Z 2 oder Z 3 (`auslosung_ohne_hauptwohnsitz`).
* **Z 2 verlangt das Wohnen im Sprengel nur zum Schulbesuch.** Die Eingabe `z2` ist diese Tatsache; wer von außerhalb des Sprengels nur
  pendelt, erfüllt sie nicht.
* **Die Kopfquote ist im Modell nur eine Zahl, wenn sie aufgeht.** Das Gesetz gilt immer; ohne Rundungsregel rechnet das Modell bei
  Rest nicht weiter. Ein Beispiel mit 1000 Cent auf 4 Schüler gibt 250 Cent, auf 3 keine Zahl (`kopfquote_beispiel_nicht_aufgehend`).

## Rechtsprechung

Gelesen sind die hier wiedergegebenen Passagen eines Erkenntnisses des VwGH sowie eines Erkenntnisses und eines Beschlusses des LVwG
Steiermark; alle ergingen zur damals geltenden Fassung.

* VwGH 3. Februar 2025, Ra 2024/10/0040 (ECLI:AT:VWGH:2025:RA2024100040.L00): Z 2 verlangt, dass das Kind lediglich zum Schulbesuch im
  Sprengel wohnt. Ein Nebenwohnsitz, der in einem Doppelresidenzmodell nach der Scheidung der Eltern begründet ist, erfüllt das nicht
  (im Modell: `z2` nein).

* LVwG 70.6-464/2025-13 vom 27. Mai 2025 (Erkenntnis, ECLI:AT:LVWGST:2025:LVwG.70.6.464.2025.13), drei Fälle: (1) Ein sprengelangehöriges
  Kind, das erst durch einen Wohnsitzwechsel sprengelfremd wird und die Schule nach § 23 Abs 3 weiter besucht, fällt unter keinen Fall des
  § 35 Abs 1 (im Modell: `z1`, `z2`, `z3` alle nein). (2) War der Besuch von Anfang an nach § 23 Abs 2 bewilligt, wirkt die Zustimmung
  der früheren Sprengelschule nach dem Wohnsitzwechsel fort, und der Beitrag wurde der neuen Wohnsitzgemeinde zu Recht vorgeschrieben (im
  Modell: `z1` ja; zu diesem Punkt ist die ordentliche Revision zugelassen, ihr Ausgang ist nicht geprüft). (3) Im Fall des § 23 Abs 4
  braucht es keine Zustimmung, der Beitrag wurde zu Recht vorgeschrieben (`z1` ja).
* LVwG 70.35-992/2023 vom 6. Juni 2023 (Beschluss, Zurückverweisung; ECLI:AT:LVWGST:2023:LVwG.70.35.992.2023): Ein Nebenwohnsitz allein
  genügt für Z 2 nicht; das »Wohnen« verlangt den tatsächlichen Aufenthalt samt Nächtigung während des Schuljahres (im Modell: die Eingabe
  `z2`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 30 Abs 5 nennt für Vereinbarungen über die Aufteilung der
Schulerhaltungsbeiträge, dass auch § 35 Abs 2 und 3 nicht anzuwenden sind, obwohl § 35 Abs 2 selbst bei einer solchen Vereinbarung den
Gastschulbeitrag entfallen lässt. Das Modell folgt § 35 Abs 2.

-/

-- Modultabelle: § 35 StPEG 2004 (Gastschulbeiträge) | `auslosung_ohne_hauptwohnsitz`

namespace AustrianLawLean.StmkPflSchErhG.Gastschulbeitraege

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 35 (LGBl. Nr. 93/2023, 5. Oktober 2023). -/
def fassungBeginn : Datum := ⟨2023, 10, 5⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- § 35 Abs 1: ein Gastschulbeitrag wird ausgelöst, wenn der Hauptwohnsitz außerhalb des Sprengels liegt und mindestens einer der
Fälle zutrifft: Z 1 (Besuch einer sprengelfremden Schule mit Zustimmung oder ohne Zustimmung nach § 23 Abs 4), Z 2 (Wohnen im
Sprengel nur zum Schulbesuch), Z 3 (Maßnahme der Jugendwohlfahrt). Die Eingaben sind Tatsachen.
    @key 20000173/p35/abs1/satz1 @key 20000173/p35/abs1/z1 @key 20000173/p35/abs1/z2 @key 20000173/p35/abs1/z3 -/
def gastschulbeitragAusgeloest (hauptwohnsitzAusserhalb z1 z2 z3 : Bool) : Bool :=
  hauptwohnsitzAusserhalb && (z1 || z2 || z3)

/-- § 35 Abs 2: die Vorschreibung und die Entrichtung entfallen, wenn mit der Hauptwohnsitzgemeinde eine Vereinbarung nach § 30 Abs 5
besteht (Ergebnis `false`).
    @key 20000173/p35/abs2 -/
def vorschreibungNoetig (ausgeloest vereinbarung : Bool) : Bool :=
  ausgeloest && !vereinbarung

/-- § 35 Abs 3: der Gastschulbeitrag je Schulpflichtigem ist die Summe der sonstigen Schulerhaltungskosten, geteilt durch die
Gesamtzahl der Schülerinnen und Schüler einschließlich der Gastschülerinnen und Gastschüler, in ganzen Cent. Geht die Division
nicht auf, `none` (der Text regelt keine Rundung).
    @key 20000173/p35/abs3 -/
def kopfquote (sonstigeKostenCent gesamtzahl : Nat) : Option Nat :=
  if gesamtzahl = 0 then none
  else if sonstigeKostenCent % gesamtzahl = 0 then some (sonstigeKostenCent / gesamtzahl)
  else none

/-- § 35 Abs 4: für eine Gastschülerin oder einen Gastschüler nach § 23 Abs 4 Z 3 zahlt die Hauptwohnsitzgemeinde für die
Tagesbetreuung die Differenz zwischen dem ermäßigten Betreuungsbeitrag dieser Person und dem Betreuungsbeitrag der
Schulerhaltergemeinde. `none`, wenn der ermäßigte Beitrag den vollen übersteigt. Eine Vereinbarung nach § 30 Abs 5, die Abs 4
zulässt, ist nicht berücksichtigt.
    @key 20000173/p35/abs4/satz1 -/
def tagesbetreuungsDifferenz (volleBeitragCent ermaessigtCent : Nat) : Option Nat :=
  if ermaessigtCent ≤ volleBeitragCent then some (volleBeitragCent - ermaessigtCent) else none

/-- § 35 Abs 3 nach einer Vereinbarung nach § 30 Abs 5: die Kopfquote ist nicht anzuwenden, `none` (Abs 3 gelangt nach § 30 Abs 5 nicht zur
Anwendung). Sonst `kopfquote`. -/
def kopfquoteNachVereinbarung (vereinbarung : Bool) (sonstigeKostenCent gesamtzahl : Nat) : Option (Option Nat) :=
  if vereinbarung then none else some (kopfquote sonstigeKostenCent gesamtzahl)

/-- Der Gastschulbeitrag-Auslöser am Stichtag: vor dem 5. Oktober 2023 `none`. -/
def gastschulbeitragAm (stichtag : Datum) (hauptwohnsitzAusserhalb z1 z2 z3 : Bool) : Option Bool :=
  if inFassung stichtag then some (gastschulbeitragAusgeloest hauptwohnsitzAusserhalb z1 z2 z3) else none

/-- Die Kopfquote am Stichtag: vor dem 5. Oktober 2023 `none`. -/
def kopfquoteAm (stichtag : Datum) (sonstigeKostenCent gesamtzahl : Nat) : Option (Option Nat) :=
  if inFassung stichtag then some (kopfquote sonstigeKostenCent gesamtzahl) else none

/-! ## Sätze -/

/-- Ein Kind mit Hauptwohnsitz außerhalb des Sprengels, das nur zum Schulbesuch dort wohnt (Z 2), löst den Beitrag aus. -/
theorem auslosung_beispiel_zum_schulbesuch :
    gastschulbeitragAusgeloest true false true false = true := by
  decide

/-- Ohne Hauptwohnsitz außerhalb des Sprengels löst keiner der drei Fälle den Beitrag aus. -/
theorem auslosung_ohne_hauptwohnsitz (z1 z2 z3 : Bool) :
    gastschulbeitragAusgeloest false z1 z2 z3 = false := by
  simp [gastschulbeitragAusgeloest]

/-- Die Vereinbarung nach § 30 Abs 5 lässt die Vorschreibung entfallen, auch bei ausgelöstem Beitrag. -/
theorem vereinbarung_entfaellt_vorschreibung :
    vorschreibungNoetig true true = false := by
  decide

/-- Beispiel: 1000 Cent sonstige Kosten, auf vier Schüler verteilt, ergeben 250 Cent je Schüler. -/
theorem kopfquote_beispiel_aufgehend : kopfquote 1000 4 = some 250 := by
  decide

/-- Beispiel: 1000 Cent auf drei Schüler geht nicht auf; die Quote bleibt offen (keine Rundungsregel). -/
theorem kopfquote_beispiel_nicht_aufgehend : kopfquote 1000 3 = none := by
  decide

/-- Beispiel: 12000 Cent Volltarif, 4000 Cent ermäßigt: Die Gemeinde zahlt die Differenz, 8000 Cent. -/
theorem tagesbetreuung_beispiel : tagesbetreuungsDifferenz 12000 4000 = some 8000 := by
  decide

/-- Vor dem 5. Oktober 2023 gibt es keine Aussage der modellierten Fassung. -/
theorem auslosung_vor_fassung :
    gastschulbeitragAm ⟨2023, 10, 4⟩ true false false false = none := by
  decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000173/p35/abs4/satz2: Zulässigkeit einer Vereinbarung nach § 30 Abs 5 ohne eigene Rechnung.
@nicht-modelliert 20000173/p35/abs4/satz3: Novellenvermerk, keine Bestimmung.
-/

end AustrianLawLean.StmkPflSchErhG.Gastschulbeitraege

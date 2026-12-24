import AustrianLawLean.StPO.Diversion
import AustrianLawLean.VbVG.Geldbusse

/-!
# Diversion für Verbände: Rücktritt von der Verfolgung (§ 19 VbVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Verbandsverantwortlichkeitsgesetz
(Gesetzesnummer 20004425): § 19 (`NOR40095482`). Die in Bezug genommenen §§ 198 bis 203 StPO stehen
in `StPO/Diversion.lean`.

Gerechnet ist nur die heutige Rechtslage ohne Datum; § 19 in dieser Fassung gilt seit 1. Jänner 2008 (BGBl I 112/2007).

Zitate:
* **§ 19 Abs 1 VbVG:** „Steht auf Grund hinreichend geklärten Sachverhalts fest, dass eine Einstellung
  des Verfahrens nach den §§ 190 bis 192 StPO oder ein Vorgehen nach § 18 nicht in Betracht kommt, und
  liegen die in § 198 Abs. 2 Z 1 und 3 StPO genannten Voraussetzungen vor, so hat die
  Staatsanwaltschaft von der Verfolgung eines belangten Verbandes wegen der Verantwortlichkeit für eine
  Straftat zurückzutreten, wenn der Verband den aus der Tat entstandenen Schaden gut macht sowie andere
  Tatfolgen beseitigt und dies unverzüglich nachweist und wenn die Verhängung einer Verbandsgeldbuße im
  Hinblick auf 1. die Zahlung eines Geldbetrages, der in Höhe von bis zu 50 Tagessätzen zuzüglich der
  im Fall einer Verurteilung zu ersetzenden Kosten des Verfahrens festzusetzen ist (§ 200 StPO), 2.
  eine zu bestimmende Probezeit von bis zu drei Jahren, soweit möglich und zweckmäßig in Verbindung mit
  der ausdrücklich erklärten Bereitschaft des Verbandes, eine oder mehrere der in § 8 Abs. 3 genannten
  Maßnahmen zu ergreifen (§ 203 StPO), oder 3. die ausdrückliche Erklärung des Verbandes, innerhalb
  einer zu bestimmenden Frist von höchstens sechs Monaten unentgeltlich bestimmte gemeinnützige
  Leistungen zu erbringen (§ 202 StPO), nicht geboten erscheint, um der Begehung von Straftaten, für
  die der Verband verantwortlich gemacht werden kann (§ 3), und der Begehung von Straftaten im Rahmen
  der Tätigkeit anderer Verbände entgegenzuwirken. § 202 Abs. 1 StPO ist nicht anzuwenden.“
* **§ 19 Abs 2 VbVG:** „Nach Einbringung des Antrags auf Verhängung einer Verbandsgeldbuße wegen
  Begehung einer strafbaren Handlung, die von Amts wegen zu verfolgen ist, hat das Gericht Abs. 1
  sinngemäß anzuwenden und das Verfahren gegen den Verband unter den für die Staatsanwaltschaft
  geltenden Voraussetzungen bis zum Schluss der Hauptverhandlung mit Beschluss einzustellen (§ 199
  StPO).“
* **§ 198 Abs 2 Z 1 und 3 StPO** (in Bezug genommen; Wortlaut in `StPO/Diversion.lean`): Die Tat ist
  „nicht mit mehr als fünf Jahren Freiheitsstrafe bedroht“ und hat „nicht den Tod eines Menschen zur
  Folge gehabt“, es sei denn, ein Angehöriger sei fahrlässig getötet worden und eine Bestrafung sei im
  Hinblick auf die schwere psychische Belastung nicht geboten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VbVG §19" --gericht Justiz` (RIS, 4. Dezember 2026): keine Rechtssätze.

## Befunde

* **Schwere Schuld sperrt bei Verbänden nicht (`schwere_schuld_sperrt_nur_natuerliche`):** § 19 Abs 1
  verweist nur auf § 198 Abs 2 **Z 1 und 3** StPO, nicht auf Z 2 (keine schwere Schuld). Dieselbe Tat
  kann bei der natürlichen Person wegen schwerer Schuld nicht diversionsfähig sein und beim Verband
  doch zum Rücktritt führen. Das gilt im Modell unter der Annahme, dass die übrigen Voraussetzungen
  erfüllt sind.
* **Der Geldbetrag ist enger gedeckelt (`geldbetrag_enger_als_natuerliche_person`):** Bis zu 50
  Tagessätze zuzüglich Kosten statt 180 wie bei der natürlichen Person (§ 200 Abs 2 StPO) — bei
  gleicher Höhe des Tagessatzes nie mehr als dort.
* **Über fünf Jahre gibt es keinen Rücktritt (`ueber_5_jahre_nie_ruecktritt`):** Wie bei natürlichen
  Personen (§ 198 Abs 2 Z 1 StPO).
* **Rücktritt nur bei Wiedergutmachung (`ruecktritt_setzt_wiedergutmachung_voraus`):** Ohne
  Schadensgutmachung, Beseitigung anderer Tatfolgen und unverzüglichen Nachweis gibt es nie einen
  Rücktritt.

**Annahmen:** (1) Die Prävention („nicht geboten erscheint“) und die Frage, ob eine Einstellung oder
ein Vorgehen nach § 18 in Betracht kommt, sind Parameter. (2) Der Ausnahmetatbestand des § 198 Abs 2
Z 3 Halbsatz 2 StPO (Tod eines Angehörigen) ist als Parameter übernommen, obwohl er auf Verbände
schwer passt.

## Nicht modelliert

* Die Stellung des Antrags (Abs 2: das Gericht stellt bis zum Schluss der Hauptverhandlung ein).
* Inhalt der Maßnahmen nach § 8 Abs 3 VbVG (Probezeit mit Weisungen), Zahlungsfristen (§ 200 Abs 3
  StPO), Rechte des Opfers (§ 206 StPO), Wiederaufnahme (§ 205 StPO), das Vorgehen nach § 18 VbVG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 VbVG (mit §§ 198 bis 203 StPO) | `schwere_schuld_sperrt_nur_natuerliche`, `geldbetrag_enger_als_natuerliche_person`, `ruecktritt_nur_wenn_alles_erfuellt`

namespace AustrianLawLean.VbVG.Ruecktritt

open StGB.AllgemeinerTeil
open StPO.Diversion (hoechstmassUeber)

/-- Die Diversionsmaßnahme, die der Verband anbietet (§ 19 Abs 1 Z 1 bis 3 VbVG). -/
inductive Massnahme where
  /-- Z 1: Geldbetrag in Höhe von Tagessätzen (zuzüglich der Verfahrenskosten, § 200 StPO). -/
  | geldbetrag (tagessaetze : Nat)
  /-- Z 2: Probezeit in Monaten (§ 203 StPO). -/
  | probezeit (monate : Nat)
  /-- Z 3: unentgeltliche gemeinnützige Leistungen innerhalb einer Frist in Monaten (§ 202 StPO). -/
  | gemeinnuetzigeLeistung (fristMonate : Nat)
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Z 1 bis 3: Liegt die Maßnahme im gesetzlichen Rahmen? Geldbetrag bis 50 Tagessätze,
    Probezeit bis drei Jahre (36 Monate), gemeinnützige Leistungen binnen höchstens sechs Monaten. -/
def massnahmeImRahmen : Massnahme → Bool
  | .geldbetrag n => decide (1 ≤ n) && decide (n ≤ 50)
  | .probezeit m => decide (m ≤ 36)
  | .gemeinnuetzigeLeistung m => decide (m ≤ 6)

/-- Der Sachverhalt aus Sicht des § 19 VbVG. -/
structure Fall where
  /-- Strafdrohung der Tat (§ 198 Abs 2 Z 1 StPO, in Bezug genommen). -/
  drohung : Strafdrohung
  /-- § 19 Abs 1: Der Sachverhalt ist hinreichend geklärt. -/
  sachverhaltGeklaert : Bool := true
  /-- § 19 Abs 1: Eine Einstellung nach §§ 190 bis 192 StPO oder ein Vorgehen nach § 18 VbVG kommt in
      Betracht. -/
  einstellungOderParagraf18 : Bool := false
  /-- § 198 Abs 2 Z 3 StPO: Die Tat hatte den Tod eines Menschen zur Folge. -/
  todesfolge : Bool := false
  /-- § 198 Abs 2 Z 3 Halbsatz 2 StPO: Ausnahme (Wertung, Parameter). -/
  todAngehoerigerAusnahme : Bool := false
  /-- § 19 Abs 1: Der Verband macht den Schaden gut und beseitigt andere Tatfolgen. -/
  schadenGutgemacht : Bool := false
  /-- § 19 Abs 1: Der Verband weist dies unverzüglich nach. -/
  unverzueglichNachgewiesen : Bool := false
  /-- § 19 Abs 1 Z 1 bis 3: Die vom Verband angebotene Maßnahme. -/
  massnahme : Massnahme := .geldbetrag 50
  /-- § 19 Abs 1 am Ende: Die Verhängung einer Verbandsgeldbuße ist trotz der Maßnahme geboten, um
      der Begehung von Straftaten (des Verbandes oder anderer Verbände) entgegenzuwirken (Wertung,
      Parameter). -/
  geldbusseGeboten : Bool := false
  deriving DecidableEq, Repr

/-- § 19 Abs 1 mit § 198 Abs 2 Z 1 und 3 StPO: Zulässigkeit nach Strafdrohung und Todesfolge.
    **Nicht** geprüft wird die Schuld (Z 2). -/
def zulaessig (f : Fall) : Bool :=
  !hoechstmassUeber f.drohung 60 && (!f.todesfolge || f.todAngehoerigerAusnahme)

/-- Ausgang der Prüfung nach § 19 Abs 1 VbVG. -/
inductive Ergebnis where
  /-- Der Sachverhalt ist nicht hinreichend geklärt. -/
  | nichtGeklaert
  /-- Einstellung oder § 18 VbVG geht vor. -/
  | einstellungVorrang
  /-- § 198 Abs 2 Z 1 oder 3 StPO steht entgegen. -/
  | unzulaessig
  /-- Schaden nicht gutgemacht oder nicht unverzüglich nachgewiesen. -/
  | wiedergutmachungFehlt
  /-- Die angebotene Maßnahme liegt nicht im gesetzlichen Rahmen. -/
  | massnahmeUnzulaessig
  /-- Eine Verbandsgeldbuße ist trotzdem geboten. -/
  | geldbusseGeboten
  /-- Die Staatsanwaltschaft hat von der Verfolgung zurückzutreten. -/
  | ruecktrittGeboten
  deriving DecidableEq, Repr

/-- § 19 Abs 1 VbVG: Prüfreihenfolge Sachverhalt, Einstellung/§ 18, Zulässigkeit, Wiedergutmachung,
    Maßnahme, Prävention. -/
def ergebnis (f : Fall) : Ergebnis :=
  if !f.sachverhaltGeklaert then .nichtGeklaert
  else if f.einstellungOderParagraf18 then .einstellungVorrang
  else if !zulaessig f then .unzulaessig
  else if !(f.schadenGutgemacht && f.unverzueglichNachgewiesen) then .wiedergutmachungFehlt
  else if !massnahmeImRahmen f.massnahme then .massnahmeUnzulaessig
  else if f.geldbusseGeboten then .geldbusseGeboten
  else .ruecktrittGeboten

/-- Befund (§ 198 Abs 2 Z 1 StPO, in Bezug genommen): Über fünf Jahren Höchstmaß kein Rücktritt. -/
theorem ueber_5_jahre_nie_ruecktritt (f : Fall) (h : hoechstmassUeber f.drohung 60 = true) :
    ergebnis f ≠ .ruecktrittGeboten := by
  unfold ergebnis zulaessig
  simp [h]
  split <;> (try split) <;> simp

/-- Befund (§ 19 Abs 1): Rücktritt nur bei Gutmachung des Schadens samt unverzüglichem Nachweis. -/
theorem ruecktritt_setzt_wiedergutmachung_voraus (f : Fall) (h : ergebnis f = .ruecktrittGeboten) :
    f.schadenGutgemacht = true ∧ f.unverzueglichNachgewiesen = true := by
  unfold ergebnis at h
  cases hs : f.schadenGutgemacht <;> cases hu : f.unverzueglichNachgewiesen <;> simp [hs, hu] at h <;>
    (repeat' split at h) <;> simp_all

/-- Befund (kumulativ): Ein Rücktritt setzt alle Voraussetzungen zugleich voraus. -/
theorem ruecktritt_nur_wenn_alles_erfuellt (f : Fall) (h : ergebnis f = .ruecktrittGeboten) :
    f.sachverhaltGeklaert = true ∧ f.einstellungOderParagraf18 = false ∧ zulaessig f = true ∧
      massnahmeImRahmen f.massnahme = true ∧ f.geldbusseGeboten = false := by
  unfold ergebnis at h
  cases hs : f.sachverhaltGeklaert <;> cases he : f.einstellungOderParagraf18 <;>
    cases hz : zulaessig f <;> cases hm : massnahmeImRahmen f.massnahme <;>
    cases hb : f.geldbusseGeboten <;> cases hg : f.schadenGutgemacht <;>
    cases hu : f.unverzueglichNachgewiesen <;> simp_all

/-- Befund (Vergleich mit der natürlichen Person): Dieselbe Tat (bis 3 Jahre, ohne Todesfolge) ist bei
    schwerer Schuld des Beschuldigten nach § 198 Abs 2 Z 2 StPO nicht diversionsfähig, beim Verband
    aber wohl, weil § 19 Abs 1 VbVG die Z 2 nicht in Bezug nimmt. -/
theorem schwere_schuld_sperrt_nur_natuerliche (d : Strafdrohung) (hd : hoechstmassUeber d 60 = false) :
    StPO.Diversion.zulaessig { drohung := d, schwereSchuld := true } = false ∧
    zulaessig { drohung := d } = true := by
  simp [StPO.Diversion.zulaessig, zulaessig, hd]

/-- Höchstbetrag des Geldbetrags nach § 19 Abs 1 Z 1 VbVG in Cent: 50 Tagessätze zuzüglich Kosten. -/
def geldbetragHoechstCent (tagessatzCent kostenCent : Nat) : Nat := 50 * tagessatzCent + kostenCent

/-- Befund: Bei gleichem Tagessatz und gleichen Kosten ist der Höchstbetrag des Verbandes nie höher
    als der der natürlichen Person (180 Tagessätze, § 200 Abs 2 StPO). -/
theorem geldbetrag_enger_als_natuerliche_person (t k : Nat) :
    geldbetragHoechstCent t k ≤ StPO.Diversion.geldbetragHoechstCent t k := by
  unfold geldbetragHoechstCent StPO.Diversion.geldbetragHoechstCent
  omega

/-- Nicht-Leerheit: Alle sieben Ausgänge kommen vor. Fahrlässige Körperverletzung (bis 6 Monate) ist
    diversionsfähig, schwerer Betrug (1 bis 10 Jahre) nicht. -/
theorem beispiele_ergebnis :
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, sachverhaltGeklaert := false } = .nichtGeklaert ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, einstellungOderParagraf18 := true }
      = .einstellungVorrang ∧
    ergebnis { drohung := .freiheitsstrafeMonate 12 120, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true } = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, todesfolge := true, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true } = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6 } = .wiedergutmachungFehlt ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, schadenGutgemacht := true,
               unverzueglichNachgewiesen := false } = .wiedergutmachungFehlt ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true, massnahme := .geldbetrag 51 } = .massnahmeUnzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true, geldbusseGeboten := true } = .geldbusseGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true } = .ruecktrittGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 60, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true, massnahme := .probezeit 36 } = .ruecktrittGeboten ∧
    ergebnis { drohung := .nurGeldstrafe, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true, massnahme := .gemeinnuetzigeLeistung 6 }
      = .ruecktrittGeboten := by
  decide

/-- Nicht-Leerheit zu den Maßnahmen und zu `schwere_schuld_sperrt_nur_natuerliche`: Grenzen der
    Maßnahmen; der Todesfall mit Ausnahme; schwere Schuld sperrt nur die natürliche Person. -/
theorem beispiele_massnahmen :
    massnahmeImRahmen (.geldbetrag 50) = true ∧ massnahmeImRahmen (.geldbetrag 51) = false ∧
    massnahmeImRahmen (.geldbetrag 0) = false ∧ massnahmeImRahmen (.probezeit 36) = true ∧
    massnahmeImRahmen (.probezeit 37) = false ∧ massnahmeImRahmen (.gemeinnuetzigeLeistung 6) = true ∧
    massnahmeImRahmen (.gemeinnuetzigeLeistung 7) = false ∧
    zulaessig { drohung := .freiheitsstrafeMonate 0 36, todesfolge := true, todAngehoerigerAusnahme := true } = true ∧
    StPO.Diversion.zulaessig { drohung := .freiheitsstrafeMonate 0 36, schwereSchuld := true } = false ∧
    zulaessig { drohung := .freiheitsstrafeMonate 0 36 } = true := by
  decide

end AustrianLawLean.VbVG.Ruecktritt

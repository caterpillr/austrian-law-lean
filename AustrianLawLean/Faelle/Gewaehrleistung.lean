import AustrianLawLean.VGG.Frist
import AustrianLawLean.VGG.Behelfe
import AustrianLawLean.VGG.Garantie
import AustrianLawLean.VGG.Rueckgriff

/-!
# Fall: Der Einbau-Geschirrspüler, die Reparatur und der Großhändler

Der Fall ist frei erfunden (fiktiv); Personen, Unternehmen, Orte, Daten und Beträge sind angenommen.

## Sachverhalt

Martina kauft am 10. November 2026 bei einem Elektrohändler, der Händler GmbH, einen Einbau-Geschirrspüler um 799 Euro; die Händler
GmbH liefert und baut ihn ein, übergeben wird am 18. November 2026. Das Gerät kommt von einem Großhändler, der es der Händler GmbH am
20. Oktober 2026 geliefert hat. Der Hersteller hat eine Garantiekarte mitgegeben: fünf Jahre Haltbarkeitsgarantie, aber ohne einen
Hinweis auf die gesetzliche Gewährleistung.

Am 15. September 2027 fällt die Pumpe aus. Martina meldet den Mangel; die Händler GmbH fordert noch am nächsten Tag den Großhändler
auf, das Gerät instand zu setzen. Der Großhändler reagiert nicht. Die Händler GmbH repariert deshalb selbst (Verbesserung) am 4. Oktober
2027: Pumpe und Arbeit 140 Euro, dazu 80 Euro für den Ausbau und 120 Euro für den Wiedereinbau.

Am 12. März 2029 fällt das Display aus. Im Februar 2030 geht das Gerät endgültig kaputt. Hätte sich die Händler GmbH geweigert zu
reparieren, hätte Martina den Preis mindern können: Ein mangelfreies Gerät wäre 850 Euro wert, ihres in diesem Zustand 680 Euro.

Wer muss was beweisen, wie lange läuft die Gewährleistung nach der Reparatur, was zahlt die Händler GmbH und was holt sie sich vom
Großhändler zurück? Und was gilt für die Garantiekarte und für die Zeit nach der Gewährleistung?

## Was der Fall zeigt

Der Kauf liegt nach dem 30. September 2026, die neue Fassung des VGG gilt (§ 29 Abs 4 VGG).

* **Beweislast im 10. Monat:** Die Pumpe fällt im zehnten Monat nach der Übergabe aus, innerhalb von zwölf Monaten (§ 11 Abs 1 VGG);
  es wird vermutet, dass der Mangel schon bei der Übergabe vorlag (`pumpe_vermutung`). Beim Display im 28. Monat gilt keine Vermutung
  mehr (`display_beweislast`).
* **Reparatur verlängert die Frist einmal um ein Jahr:** Wegen der Verbesserung läuft die Gewährleistungsfrist 36 statt 24 Monate:
  bis 18. November 2029, die Verjährung bis 18. Februar 2030 (`frist_nach_reparatur`). Das Display (12. März 2029) liegt noch in der
  Frist, ein Ausfall nach dem 18. November 2029 nicht mehr.
* **Kosten der Reparatur:** Die Händler GmbH trägt nach § 13 VGG alles: 140 Euro für die Reparatur, bei einem eingebauten Gerät auch
  Ausbau und Wiedereinbau, wenn die Verbesserung den Ausbau erfordert (80 und 120 Euro): zusammen 340 Euro (`reparaturkosten`).
* **Rückgriff:** Die Händler GmbH kann ihren Aufwand von 340 Euro beim Großhändler zurückfordern, weil sie ihn unverzüglich
  aufgefordert hat und er nicht reagierte (§ 933b Abs 2 ABGB, `rueckgriff_betrag`). Die Verjährung endet drei Monate nach der
  Erfüllung am 4. Oktober 2027, also am 4. Jänner 2028 (`rueckgriff_verjaehrung`).
* **Preisminderung als Alternative:** Bei Weigerung hätte Martina den Preis auf 639,20 Euro mindern können: Minderung 159,80 Euro
  (`preisminderung`).
* **Garantiekarte:** Die Karte ist unvollständig (zwei Hinweise fehlen), die Garantie bleibt aber verbindlich; bei einem Ausfall im
  50. Monat steht Martina gegen den Hersteller Verbesserung oder Austausch zu (`garantiekarte`).
* **Nach der Gewährleistung:** Der Ausfall im Februar 2030 liegt nach der Gewährleistungsfrist. Unter der Annahme, dass für Geschirrspüler
  Reparierbarkeitsanforderungen in einem Rechtsakt nach Anhang II der Richtlinie (EU) 2024/1799 bestehen und der Hersteller sie noch
  sicherstellen muss, kann Martina vom Hersteller den Abschluss eines Reparaturvertrags verlangen (§ 9b KSchG, `reparatur_nach_frist`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: VGG § 10 (`NOR40279639`), § 11
(`NOR40237872`), § 12 (`NOR40279640`), § 13 (`NOR40279641`), § 14 (`NOR40237875`), § 28 (`NOR40237889`), § 29 (`NOR40279642`);
KSchG § 9a (`NOR40237226`), § 9b (`NOR40279534`); ABGB § 933b (`NOR40237221`).

## Nicht modelliert

* Ob der Mangel an der Pumpe ein Mangel im Rechtssinn ist und ob er bei der Übergabe vorlag: Die Vermutung verschiebt nur die Beweislast.
* Die Preisminderung ist eine Alternative, die im Fall nicht zum Zug kommt; Aufwand und Unverhältnismäßigkeit der Abhilfe sind angenommen.
* Hemmung der Verjährung und die Frage, ob der Großhändler Unternehmer ist
  (angenommen; der Rückgriff besteht nur gegen einen Vormann, der Unternehmer ist).
* Ob Martina das Gerät als Verbraucherin zu einem privaten Zweck kauft (angenommen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Einbau-Geschirrspüler: Vermutung, Frist nach Reparatur, Kosten, Rückgriff, Preisminderung, Garantie, Reparaturpflicht | `pumpe_vermutung`, `frist_nach_reparatur`, `display_beweislast`, `reparaturkosten`, `rueckgriff_betrag`, `rueckgriff_verjaehrung`, `preisminderung`, `garantiekarte`, `reparatur_nach_frist`

namespace AustrianLawLean.Faelle.Gewaehrleistung

open VGG

/-- Übergabe des Geschirrspülers am 18. November 2026. -/
def uebergabe : Grundlagen.Datum := ⟨2026, 11, 18⟩

/-- Vertragsabschluss am 10. November 2026. -/
def vertrag : Grundlagen.Datum := ⟨2026, 11, 10⟩

/-- Teil 1: Der Vertrag fällt unter die neue Fassung; die Pumpe fällt am 15. September 2027 aus: Vermutung der Mangelhaftigkeit bei
    Übergabe (Mangel im 10. Monat). -/
theorem pumpe_vermutung :
    Frist.fassung vertrag = .ab1Oktober2026 ∧
    Frist.beweislage true uebergabe ⟨2027, 9, 15⟩ false = .vermutungBeiUebergabe := by
  decide

/-- Teil 2: Nach der Reparatur beträgt die Frist 36 Monate (Ende 18. November 2029), die Verjährung endet am 18. Februar 2030.
    Ohne Reparatur wären es 24 Monate (Ende 18. November 2028). -/
theorem frist_nach_reparatur :
    Frist.fristMonate (Frist.fassung vertrag) false 1 = 36 ∧
    Frist.fristEnde uebergabe 36 = ⟨2029, 11, 18⟩ ∧
    Frist.verjaehrungEnde uebergabe 36 = .am (AVG.Fristen.tagNr 2030 2 18) ∧
    Frist.fristEnde uebergabe (Frist.fristMonate (Frist.fassung vertrag) false 0) = ⟨2028, 11, 18⟩ := by
  decide +kernel

/-- Teil 3: Das Display fällt am 12. März 2029 aus: noch innerhalb der Frist (36 Monate), aber ohne Vermutung (nach mehr als zwölf
    Monaten). Ein Ausfall am 19. November 2029 liegt nicht mehr in der Frist. -/
theorem display_beweislast :
    Frist.innerhalbFrist uebergabe 36 ⟨2029, 3, 12⟩ = true ∧
    Frist.beweislage true uebergabe ⟨2029, 3, 12⟩ false = .verbraucherBeweist ∧
    Frist.innerhalbFrist uebergabe 36 ⟨2029, 11, 18⟩ = true ∧
    Frist.innerhalbFrist uebergabe 36 ⟨2029, 11, 19⟩ = false := by
  decide

/-- Teil 4: Kosten der Händler GmbH bei der Verbesserung mit erforderlichem Ausbau: 140 Euro Reparatur plus 80 Euro Ausbau und
    120 Euro Einbau: 340 Euro; ohne Ausbauerfordernis nur 140 Euro. -/
theorem reparaturkosten :
    Behelfe.unternehmerKostenCent false true true 14000 8000 12000 = 34000 ∧
    Behelfe.unternehmerKostenCent false true false 14000 8000 12000 = 14000 := by
  decide

/-- Teil 5: Rückgriff gegen den Großhändler: Aufwand 340 Euro, keine anderen Nachteile: 340 Euro; ohne unverzügliche Aufforderung
    wäre es 0 Euro. -/
theorem rueckgriff_betrag :
    Rueckgriff.rueckgriffCent true (.letzter true) 0 34000 true true true = 34000 ∧
    Rueckgriff.rueckgriffCent true (.letzter true) 0 34000 true false true = 0 := by
  decide

/-- Teil 6: Die Verjährung des Rückgriffs: drei Monate nach der Erfüllung am 4. Oktober 2027: 4. Jänner 2028; die Fünfjahresgrenze
    (20. Oktober 2031, Lieferung des Großhändlers am 20. Oktober 2026) liegt später. -/
theorem rueckgriff_verjaehrung :
    Rueckgriff.verjaehrungEnde ⟨2027, 10, 4⟩ ⟨2026, 10, 20⟩ = .am (AVG.Fristen.tagNr 2028 1 4) ∧
    Rueckgriff.rechtzeitig ⟨2027, 10, 4⟩ ⟨2026, 10, 20⟩ ⟨2028, 1, 4⟩ = .ja ∧
    Rueckgriff.rechtzeitig ⟨2027, 10, 4⟩ ⟨2026, 10, 20⟩ ⟨2028, 1, 5⟩ = .nein := by
  decide +kernel

/-- Teil 7: Preisminderung bei Weigerung der Händler GmbH: 799 Euro mal 680 durch 850 gleich 639,20 Euro, Minderung 159,80 Euro;
    Martina hätte außerdem Verbesserung oder Austausch verlangen können, solange sie nicht umgestiegen ist (Annahme: Der Aufwand
    der beiden Abhilfen ist nicht unverhältnismäßig; ohne diese Annahme wäre es eine offene Wertung, `Behelfe.behelfeOffen`). -/
theorem preisminderung :
    Behelfe.geminderterPreisCent 79900 68000 85000 = 63920 ∧
    Behelfe.minderungCent 79900 68000 85000 = 15980 ∧
    Behelfe.behelfeFeststehend true Behelfe.beideMoeglich Behelfe.beideMoeglich { Behelfe.offeneGruende with unternehmerVerweigert := true } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] := by
  decide

/-- Teil 8: Die Garantiekarte hat keine Gewährleistungshinweise: zwei Verstöße, die Garantie bleibt verbindlich, der Hersteller haftet
    für einen verschuldeten Schaden dem Grunde nach; im 50. Monat steht ihr Verbesserung oder Austausch zu, im 61. Monat nicht mehr. -/
theorem garantiekarte :
    let karte : Garantie.Garantieerklaerung :=
      { Garantie.vollstaendig with hinweisAufGewaehrleistung := false, hinweisKeineEinschraenkung := false }
    Garantie.fehler karte = [.hinweisGewaehrleistungFehlt, .hinweisKeineEinschraenkungFehlt] ∧
    (Garantie.folge karte).verbindlich = true ∧ (Garantie.folge karte).haftungWegenVerstoss = true ∧
    Garantie.herstellerAnspruch true ⟨2026, 3, 10⟩ ⟨2030, 5, 10⟩ 60 = [.verbesserung, .austausch] ∧
    Garantie.herstellerAnspruch true ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ 60 = [] := by
  decide

/-- Teil 9: Der Ausfall im Februar 2030 liegt nach der Gewährleistungsfrist von 36 Monaten; unter den Annahmen des Falls
    (Rechtsakt mit Reparierbarkeitsanforderungen, vom Hersteller noch sicherzustellen) besteht die Pflicht des Herstellers zum
    Reparaturvertrag; hätte der Ausfall am 18. November 2029 stattgefunden, noch nicht. -/
theorem reparatur_nach_frist :
    Garantie.ausserhalbGewaehrleistung uebergabe 36 ⟨2030, 2, 1⟩ true = true ∧
    Garantie.reparaturpflicht
      { verbraucherVerlangt := true, rechtsaktMitReparierbarkeit := true, reparierbarkeitNochSicherzustellen := true,
        reparaturMoeglich := true, vonVerbraucherErworben := true,
        defektAusserhalbGewaehrleistung := Garantie.ausserhalbGewaehrleistung uebergabe 36 ⟨2030, 2, 1⟩ true } =
      .vertragsschlussPflicht ∧
    Garantie.reparaturpflicht
      { verbraucherVerlangt := true, rechtsaktMitReparierbarkeit := true, reparierbarkeitNochSicherzustellen := true,
        reparaturMoeglich := true, vonVerbraucherErworben := true,
        defektAusserhalbGewaehrleistung := Garantie.ausserhalbGewaehrleistung uebergabe 36 ⟨2029, 11, 18⟩ true } =
      .keinePflicht .innerhalbGewaehrleistung := by
  decide

end AustrianLawLean.Faelle.Gewaehrleistung

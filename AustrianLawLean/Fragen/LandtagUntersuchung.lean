import AustrianLawLean.KtnUAG.Verlangen
import AustrianLawLean.KtnUAG.Beweisaufnahme
import AustrianLawLean.SbgLTUAVO.Einsetzung

/-!
# Fragen: Untersuchungsausschüsse in Kärnten und Salzburg

Beispielfragen an die Module `KtnUAG.Verlangen`, `KtnUAG.Beweisaufnahme` und `SbgLTUAVO.Einsetzung` (Gesetzestext laut RIS,
geltende Fassung am 2. Jänner 2027). Die Zahlen der Beispiele sind Beispiele, nicht die Mitgliederzahl des Landtages.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagUntersuchung

open AustrianLawLean.KtnUAG.Verlangen
open AustrianLawLean.KtnUAG.Beweisaufnahme

/-- **Frage:** Muss der Kärntner Landtag einen Untersuchungsausschuss einsetzen, wenn neun von 36 Abgeordneten das schriftlich
    verlangen und gerade kein anderer Ausschuss Beweise aufnimmt?
    **Antwort:** Ja, sofern Gegenstand und Form des Verlangens stimmen. Ein Viertel von 36 Mitgliedern sind neun (§ 1 Abs 1 des
    Kärntner Gesetzes über Untersuchungsausschüsse). Der Präsident weist ein Verlangen zurück, wenn der Gegenstand nicht zur
    Landesverwaltung zählt; vorher berät die Präsidialkonferenz (§ 1 Abs 3 bis 5). Das ist nicht Teil dieser Antwort.
    Acht Unterschriften reichen für das Viertel nicht; ein Klub mit allen seinen Mitgliedern kann nach § 1 Abs 1 zweiter Satz
    auch mit weniger verlangen. -/
theorem frage_kaernten_einsetzung_neun_von_36 :
    einsetzungsverlangenMoeglich false (KtnUAG.Verlangen.viertelErreicht 36 9) false = true ∧
    einsetzungsverlangenMoeglich false (KtnUAG.Verlangen.viertelErreicht 36 8) false = false := by
  decide

/-- **Frage:** Darf in Kärnten eine Auskunftsperson auf Verlangen eines Viertels des Ausschusses ein drittes Mal geladen werden?
    **Antwort:** Nein. Eine Auskunftsperson kann aufgrund eines Verlangens höchstens zweimal geladen werden (§ 16 Abs 2). Eine
    Ladung, die der Ausschuss selbst beschließt (§ 15), steht nicht darunter. -/
theorem frage_kaernten_dritte_ladung :
    ladungVerlangbar 20 5 0 false 1 = true ∧ ladungVerlangbar 20 5 0 false 2 = false := by
  decide

/-- **Frage:** Darf in Kärnten die Beugestrafe bei wiederholter Nichtbefolgung einer Ladung 1 500 Euro betragen?
    **Antwort:** Nein. Im Wiederholungsfall beträgt sie 2 000 bis 10 000 Euro (§ 44 Abs 1). 1 500 Euro sind nur beim ersten
    Mal zulässig. -/
theorem frage_kaernten_beugestrafe_wiederholt :
    beugestrafeLadungZulaessig true 1500 = false ∧ beugestrafeLadungZulaessig false 1500 = true := by
  decide

/-- **Frage:** Kann in Salzburg der Untersuchungsausschuss die Öffentlichkeit ausschließen, wenn vier von acht Mitgliedern es
    verlangen?
    **Antwort:** Nein. Verlangt wird die Mehrheit der Mitglieder, also mehr als die Hälfte: fünf von acht (§ 8 Abs 2 der
    Salzburger Verfahrensordnung). Dazu muss außerdem ein überwiegendes schutzwürdiges Interesse der Allgemeinheit gebieten,
    dass die Öffentlichkeit ausgeschlossen wird; das prüft das Modell nicht. Der Richter schließt die Öffentlichkeit unter
    anderen Voraussetzungen selbst aus. -/
theorem frage_salzburg_ausschluss_vier_von_acht :
    SbgLTUAVO.Einsetzung.ausschlussVerlangbar 8 4 = false ∧ SbgLTUAVO.Einsetzung.ausschlussVerlangbar 8 5 = true := by
  decide

/-- **Frage:** Kann in Salzburg ein neuer Untersuchungsausschuss verlangt werden, solange der Bericht des letzten noch nicht
    abschließend behandelt ist?
    **Antwort:** Nein. Bis zur abschließenden Behandlung des Berichts kann kein anderer Ausschuss verlangt werden (§ 1 Abs 4).
    Eine Einsetzung nach einem Viertel der Mitglieder wäre sonst möglich gewesen: neun von 36 ändern daran nichts. -/
theorem frage_salzburg_bericht_offen :
    SbgLTUAVO.Einsetzung.verlangenMoeglich 36 9 false false false = false := by
  decide

/-- **Frage:** Kann in Salzburg eine Landtagspartei allein, ohne Viertel der Mitglieder, einen Untersuchungsausschuss verlangen?
    **Antwort:** Ja, einmal je Gesetzgebungsperiode. Nach § 1 Abs 1 der Salzburger Verfahrensordnung kann das Verlangen
    „auch“ von jeder Landtagspartei gestellt werden. Nicht möglich ist es, solange der Bericht eines früheren Ausschusses noch
    nicht abschließend behandelt ist. -/
theorem frage_salzburg_partei_allein :
    SbgLTUAVO.Einsetzung.verlangenMoeglich 36 8 true false true = true ∧
    SbgLTUAVO.Einsetzung.verlangenMoeglich 36 8 true true true = false := by
  decide

end AustrianLawLean.Fragen.LandtagUntersuchung

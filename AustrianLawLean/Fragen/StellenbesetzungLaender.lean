import AustrianLawLean.SbgObjV.Auswahl
import AustrianLawLean.KrntStBesG.Vertraege
import AustrianLawLean.OoeStBesG.Vertraege
import AustrianLawLean.StBesG.Geltungsbereich
import AustrianLawLean.BgldVertragsschablonenV.Schablonen

/-!
# Fragen: Auswahl und Verträge bei Leitungsfunktionen in den Ländern

Beispielfragen zu Salzburg (Objektivierungsverordnung 2017), Kärnten, Oberösterreich, Steiermark und Burgenland
(Stellenbesetzungsgesetze und Burgenländische Vertragsschablonen). Die Antworten gelten für Verfahren und Verträge im Jahr 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StellenbesetzungLaender

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie bewerben sich beim Land Salzburg um eine Stelle als Führungskraft nach § 3 Abs 3 Z 1 bis 3 des Salzburger Objektivierungsgesetzes. Kann die Kommission Ihnen für
Ihre fachlichen Voraussetzungen 31 Punkte geben?
    **Antwort:** Nein. Bei diesen Führungskräften sind dafür höchstens 30 Punkte möglich (§ 3 Abs 4 Z 1 Objektivierungsverordnung 2017). -/
theorem frage_sbg_fachpunkte :
    SbgObjV.Auswahl.punkteZulaessigAm ⟨2027, 2, 1⟩ .fuehrungskraft ⟨31, 0, 0, 0⟩ = some false := by
  decide

/-- **Frage:** Bei einer Führungsposition im Land Salzburg haben Sie in der Vorauswahl 60 Punkte, drei andere haben 90, 80 und 70. Darf
die Kommission Sie aus dem Verfahren nehmen?
    **Antwort:** Ja. Wer nicht zu den drei besten gehört, kann ausgeschieden werden, muss es aber nicht (§ 3 Abs 2
Objektivierungsverordnung 2017). -/
theorem frage_sbg_vorauswahl :
    SbgObjV.Auswahl.vorauswahlAusscheiden ⟨2027, 2, 1⟩ [90, 80, 70, 60] 60 = ja := by
  decide

/-- **Frage:** Sie sind eine Frau und bewerben sich beim Land Salzburg um eine Führungsfunktion. Ein Mann und Sie haben gleich viele Punkte, mehr als alle anderen; in der Dienststelle ist ein
Drittel der Führungskräfte weiblich, das Gutachten der Gleichbehandlungskommission liegt vor, und nichts spricht überwiegend für ihn.
Werden Sie vorgezogen?
    **Antwort:** Ja. Bis die Hälfte der Führungskräfte Frauen sind, ist bei gleicher Bestqualifikation die Frau vorzuziehen (§ 4 Abs 2
Objektivierungsverordnung 2017). -/
theorem frage_sbg_frauenvorzug :
    SbgObjV.Auswahl.frauenVorzug ⟨2027, 2, 1⟩ true true false (SbgObjV.Auswahl.anteilUnterHaelfte 1 3) true nein = ja := by
  decide

/-- **Frage:** Sie werden in Kärnten Geschäftsführerin einer Landesgesellschaft, und kein Gesetz nennt eine Dauer für diese Funktion.
Darf die Vertragsschablone eine Befristung auf sieben Jahre vorsehen?
    **Antwort:** Nein. Ohne eigene gesetzliche Frist sind höchstens fünf Jahre zu vereinbaren (§ 2 Abs 4 K-StBesG). -/
theorem frage_krnt_befristung :
    KrntStBesG.Vertraege.befristungZulaessig ⟨2027, 2, 1⟩ none 84 = nein := by
  decide

/-- **Frage:** Sie leiten eine Kärntner Anstalt des Landes. Reicht es für die Obergrenze, wenn Ihr Jahresbezug ohne Erfolgsprämie unter
dem Höchstbezug liegt, mit der Prämie aber darüber?
    **Antwort:** Nein. Bezug und erfolgsabhängige Leistungen dürfen bei solchen Anstalten zusammen den höchsten Jahresbezug nach dem
Kärntner Bezügegesetz nicht übersteigen (§ 2 Abs 3 K-StBesG). -/
theorem frage_krnt_hoechstbezug :
    KrntStBesG.Vertraege.hoechstbezugGewahrt ⟨2027, 2, 1⟩ (KrntStBesG.Vertraege.hoechstbezugGilt true offen offen)
      20000000 3000000 (some 22000000) = nein := by
  decide

/-- **Frage:** In Oberösterreich halten zwei Gemeinden je die Hälfte an einem Unternehmen und einigen sich nicht, welche Regeln für
den Vertrag der Geschäftsführung gelten. Das Unternehmen sitzt in keiner der beiden. Zählen die Regeln der größeren Gemeinde?
    **Antwort:** Ja. Dann sind die Regeln der Gemeinde mit mehr Einwohnern heranzuziehen (§ 4 Abs 3 Oö. Stellenbesetzungsgesetz 2000). -/
theorem frage_ooe_schablone :
    OoeStBesG.Vertraege.massgeblicheSchablone ⟨2027, 2, 1⟩ ⟨50, false, 9000⟩ [⟨50, false, 1000⟩, ⟨50, false, 9000⟩] none = ja := by
  decide

/-- **Frage:** An einem oberösterreichischen Landesunternehmen mit Sitz in Salzburg sind Oberösterreich und Salzburg gleich hoch beteiligt. Darf die
Landesregierung statt ihrer Vertragsschablonen andere Rahmenbedingungen festlegen, die denselben Grundsätzen entsprechen?
    **Antwort:** Ja. Das ist bei gleich hoher Beteiligung eines anderen Bundeslandes und Sitz außerhalb Oberösterreichs möglich, wenn es
um eine Landesunternehmung geht (§ 4 Abs 2 Oö. Stellenbesetzungsgesetz 2000). -/
theorem frage_ooe_andere_rahmen :
    OoeStBesG.Vertraege.andereRahmenZulaessig ⟨2027, 2, 1⟩ true true true ja = ja := by
  decide

/-- **Frage:** Das Land Steiermark und andere Gebietskörperschaften halten je die Hälfte an einem Unternehmen in der Steiermark. Gelten
für den Vertrag der Geschäftsführung die steirischen Vorgaben zur Stellenbesetzung?
    **Antwort:** Nein. Der Anteil des Landes muss größer sein als der aller anderen Gebietskörperschaften zusammen (§ 1 Steiermärkisches
Stellenbesetzungsgesetz). -/
theorem frage_stmk_geltung :
    StBesG.Geltungsbereich.stmkGeltung ⟨2027, 2, 1⟩ true 50 50 = nein := by
  decide

/-- **Frage:** In der Steiermark liegt Ihr Grundgehalt samt Erfolgsanteil über dem höchsten Jahresbezug nach dem Landes-Bezügegesetz.
Darf die Vertragsschablone das vorsehen?
    **Antwort:** Nein. Das gesamte Jahresentgelt darf diesen Bezug nicht übersteigen (§ 2 Abs 2 Steiermärkisches
Stellenbesetzungsgesetz). -/
theorem frage_stellenbesetzunglaender_stmk_entgelt :
    StBesG.Geltungsbereich.stmkHoechstbezugGewahrt ⟨2027, 2, 1⟩ 30000000 (some 25000000) = nein := by
  decide

/-- **Frage:** Im Burgenland halten das Land 30 %, die Gemeinden 30 % und andere Gebietskörperschaften 40 % an einem vom
Rechnungshof geprüften Unternehmen. Gilt das Burgenländische Stellenbesetzungsgesetz?
    **Antwort:** Ja. Land und Gemeinden halten zusammen mehr als die anderen (§ 1 Burgenländisches Stellenbesetzungsgesetz). -/
theorem frage_bgld_geltung :
    StBesG.Geltungsbereich.bgldGeltung ⟨2027, 2, 1⟩ true 30 30 40 = ja := by
  decide

/-- **Frage:** Sie führen ein Unternehmen des Burgenlandes und werden aus einem wichtigen Grund ohne Verschulden abberufen. Ihr Vertrag
enthält die Kündigungsklausel der Vertragsschablone, und die Kündigung kommt am 1. Juli 2027 an. Kann diese Kündigung Ihren Vertrag schon mit Jahresende beenden?
    **Antwort:** Nein. Die Frist beträgt ein halbes Jahr zum Ende eines Kalendervierteljahres, sie wirkt frühestens zum
31. März 2028 (§ 3 Z 1 Vertragsschablonen). -/
theorem frage_bgld_kuendigung :
    BgldVertragsschablonenV.Schablonen.kuendigungsEnde ⟨2027, 7, 1⟩ = ⟨2028, 3, 31⟩ := by
  decide

/-- **Frage:** Darf Ihr Vertrag als Geschäftsführerin eines burgenländischen Landesunternehmens 40 Werktage Urlaub im Jahr vorsehen?
    **Antwort:** Nein. Vereinbart werden dürfen höchstens 36 Werktage (§ 3 Z 12 Vertragsschablonen). -/
theorem frage_bgld_urlaub :
    BgldVertragsschablonenV.Schablonen.urlaubGewahrt ⟨2027, 2, 1⟩ 40 = nein := by
  decide

/-- **Frage:** Sie fallen mit Ihrem Vertrag als Vorstand eines burgenländischen Landesunternehmens unter die betriebliche
Mitarbeitervorsorge. Darf zusätzlich eine Abfertigung vereinbart werden?
    **Antwort:** Nein. Dann ist eine Vereinbarung über eine Abfertigung unzulässig (§ 3 Z 14 lit c Vertragsschablonen). -/
theorem frage_bgld_abfertigung :
    BgldVertragsschablonenV.Schablonen.abfertigungGewahrt ⟨2027, 2, 1⟩ true false 100 100 = nein := by
  decide

end AustrianLawLean.Fragen.StellenbesetzungLaender

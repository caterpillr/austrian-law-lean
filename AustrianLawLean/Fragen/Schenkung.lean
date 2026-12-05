import AustrianLawLean.BAO.Schenkungsmeldung
import AustrianLawLean.FinStrG.Schenkungsmeldung
import AustrianLawLean.EStG.Unentgeltlich

/-!
# Fragen: Schenkung, Schenkungsmeldung und Erbschaft im Steuerrecht

Beispielfragen an die Module von AP 66. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schenkung

/-! ## Schenkung melden: Grenzen, Frist, Strafe -/

open BAO.Schenkungsmeldung in
/-- **Frage:** Meine Mutter (Wohnsitz in Wien) schenkt mir 40 000 Euro Bargeld. Muss die Schenkung dem
    Finanzamt gemeldet werden?
    **Antwort:** Nein, zwischen Angehörigen ist ein Erwerb von Bargeld bis 50 000 Euro von der
    Anzeigepflicht befreit (§ 121a Abs 2 lit a BAO), solange er mit anderen Erwerben von derselben
    Person innerhalb eines Jahres die 50 000 Euro nicht übersteigt. -/
theorem frage_bargeld_von_der_mutter :
    beurteile { vorgang := .schenkungUnterLebenden, gegenstand := .bargeldForderungenAnteile,
                wertCent := 4000000, beziehung := .verwandtGerade, inlandsbezug := true,
                erwerbstag := ⟨2026, 2, 10⟩ } = .befreit .angehoerigeGrenze := by
  decide

open BAO.Schenkungsmeldung in
/-- **Frage:** Im Oktober schenkt mir meine Mutter nochmals 30 000 Euro, nachdem sie mir im Februar desselben
    Jahres 40 000 Euro geschenkt hat. Muss ich jetzt melden?
    **Antwort:** Ja, Erwerbe von derselben Person innerhalb eines Jahres werden zusammengerechnet; 70 000 Euro
    übersteigen 50 000 Euro (§ 121a Abs 2 lit a BAO). Die Frist von drei Monaten läuft ab dem zweiten
    Erwerb (§ 121a Abs 4 BAO), und in der Anzeige ist auch die erste Schenkung anzuführen. -/
theorem frage_zweite_schenkung_im_jahr :
    beurteile { vorgang := .schenkungUnterLebenden, gegenstand := .bargeldForderungenAnteile,
                wertCent := 3000000, beziehung := .verwandtGerade, inlandsbezug := true,
                erwerbstag := ⟨2026, 10, 20⟩, vorerwerbe := [⟨⟨2026, 2, 10⟩, 4000000⟩] }
      = .anzeigepflichtig := by
  decide

open BAO.Schenkungsmeldung in
/-- **Frage:** Meine Eltern schenken mir ein Haus. Muss ich die Schenkung nach § 121a BAO melden?
    **Antwort:** Nein, die Schenkungsmeldung erfasst Grundstücke nicht; sie gilt für Bargeld,
    Forderungen, Anteile, Betriebe und bewegliches oder immaterielles Vermögen (§ 121a Abs 1 Z 1 BAO). Für
    das Grundstück gelten die Regeln der Grunderwerbsteuer. -/
theorem frage_haus_geschenkt :
    beurteile { vorgang := .schenkungUnterLebenden, gegenstand := .grundstueck,
                wertCent := 40000000, beziehung := .verwandtGerade, inlandsbezug := true,
                erwerbstag := ⟨2026, 5, 3⟩ } = .nichtErfasst .gegenstandNichtErfasst := by
  decide

open BAO.Schenkungsmeldung in
/-- **Frage:** Am 30. November 2026 habe ich eine meldepflichtige Schenkung erhalten. Bin ich mit der Anzeige
    am Montag, dem 1. März 2027, noch rechtzeitig?
    **Antwort:** Ja, die Frist von drei Monaten ab Erwerb endet rechnerisch am 28. Februar 2027 (der
    30. Februar gibt es nicht), das ist ein Sonntag; sie endet dann am nächsten Werktag, dem 1. März 2027
    (§ 121a Abs 4 BAO, § 108 BAO). -/
theorem frage_frist_am_sonntag :
    rechtzeitig {} ⟨2026, 11, 30⟩ (AVG.Fristen.tagNr 2027 3 1) = true := by
  decide

open FinStrG.Schenkungsmeldung in
/-- **Frage:** Ich habe vorsätzlich eine anzeigepflichtige Schenkung über 70 000 Euro nicht gemeldet. Kann die
    Geldstrafe 8 000 Euro betragen?
    **Antwort:** Nein, die Finanzordnungswidrigkeit nach § 49a Abs 1 FinStrG wird mit Geldstrafe bis zu 10 %
    des gemeinen Wertes des nicht angezeigten Vermögens geahndet, hier also bis 7 000 Euro. -/
theorem frage_strafe_70000 :
    hoechstCent 7000000 = 700000 ∧ ¬ (800000 ≤ hoechstCent 7000000) := by
  decide

/-! ## Erbe: Steuerfolgen beim späteren Verkauf -/

open EStG.Unentgeltlich in
/-- **Frage:** Mein Vater hat das Haus 1995 gekauft, ich erbe es und verkaufe es. Wird mein Verkauf so
    behandelt, als hätte ich 1995 gekauft?
    **Antwort:** Ja, bei unentgeltlich erworbenen Grundstücken ist auf den Anschaffungszeitpunkt des
    Rechtsvorgängers abzustellen (§ 30 Abs 1 EStG); war das Grundstück beim Vater Altvermögen (am 31. März
    2012 nicht mehr steuerverfangen, im Beispiel angenommen), ist es das auch beim Erben und die Einkünfte
    werden pauschal ermittelt. -/
theorem frage_geerbtes_haus_verkauf :
    ermittlung beispielStichtag false
      (.unentgeltlich (monatNr 2026 3) (.entgeltlich (monatNr 1995 6))) = .altPauschal := by
  decide

end AustrianLawLean.Fragen.Schenkung

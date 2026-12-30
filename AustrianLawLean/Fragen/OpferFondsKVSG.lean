import AustrianLawLean.EntschFG.Fristen
import AustrianLawLean.KVSG.Hausrat

/-!
# Fragen: Entschädigungsfondsgesetz (Fristen) und Kriegs- und Verfolgungssachschädengesetz (Hausrat)

Beispielfragen zu den Modulen `EntschFG/Fristen.lean` und `KVSG/Hausrat.lean`. Die Antworten gelten für den Stand der Texte
vom 30. Dezember 2026; für das Kriegs- und Verfolgungssachschädengesetz gilt die Fassung seit 5. Juli 1958 (RIS-Angabe).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OpferFondsKVSG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihnen wurde in Österreich im März 2014 die Entscheidung des Antragskomitees zugestellt, dass Ihnen ein Betrag zusteht. Können Sie im
Dezember 2026 noch Ansprüche daraus geltend machen?
**Antwort:** Nein. Die Ansprüche verjähren fünf Jahre nach der Zustellung, also im März 2019, wenn nichts die Verjährung gehemmt oder unterbrochen hat (§ 13a Entschädigungsfondsgesetz).
Der Satz „frühestens jedoch mit Ablauf des 31. Dezember 2017“ ändert hier nichts. -/
theorem frage_verjaehrung_zustellung_2014 :
    EntschFG.Fristen.nochNichtVerjaehrt ⟨2014, 3, 10⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Österreich hat Ihre Gemeinde im März 2013 davon Gebrauch gemacht, eine Schiedsinstanz für Naturalrestitution vorzusehen. Können Sie
am 31. März 2015 noch einen Antrag stellen?
**Antwort:** Ja. Die Antragsfrist endet mit dem 24. Kalendermonat nach dem Gebrauch, also mit dem 31. März 2015 (§ 38 Abs 2
Entschädigungsfondsgesetz). Am 1. April 2015 wäre es zu spät. -/
theorem frage_laenderfrist_31maerz_2015 :
    EntschFG.Fristen.laenderAntrag ⟨2013, 3, 15⟩ ⟨2015, 3, 31⟩ = .ja := by
  decide +kernel

/-- **Frage:** Sie haben 1955 zusammen mit den Menschen, deren Einkommen mitzählt (Ehegatte im gemeinsamen Haushalt, Lebensgefährte),
51.000 Schilling verdient und ein unterhaltsberechtigtes Kind. Zwischen 1939 und 1945 haben Sie durch Kriegseinwirkung in Österreich Hausrat
verloren, der 34 von 100 möglichen Punkten ergibt. Sie haben nichts Falsches angegeben, nicht gegen Zahlung auf Ansprüche verzichtet und noch
nichts dafür bekommen. Im März 1959 haben Sie den Anspruch bei der Finanzlandesdirektion angemeldet. Bekommen Sie eine Entschädigung?
**Antwort:** Ja, dem Grunde nach. Mit einem Kind liegt die Grenze bei 51.000 Schilling; bis dahin reicht ein Viertel der Höchstpunkte (§ 5 Abs 1 und
Abs 5), und die Anmeldung war rechtzeitig (§ 13 Abs 1). Die Höhe richtet sich nach der Anlage und ist hier nicht berechnet. -/
theorem frage_hausrat_kind_51000_angemeldet :
    KVSG.Hausrat.anspruchAngemeldet (some ⟨1959, 3, 1⟩) (KVSG.Hausrat.einzelpruefung 51000 1 34 100 .nein) = .ja := by
  decide +kernel

/-- **Frage:** Sie haben dieselbe Lage, melden den Anspruch aber erst im März 1961 an und haben auch vorher nichts angemeldet, auch nicht auf
dem Formblatt für Besatzungsschäden. Bekommen Sie noch eine Entschädigung?
**Antwort:** Nein. Die Anmeldefrist endete am 31. Dezember 1960; der Anspruch ist erloschen (§ 13 Abs 1), auch wenn die Voraussetzungen von
§ 5 erfüllt wären. Eine frühere Anmeldung auf dem Formblatt für Besatzungsschäden hätte gezählt (§ 13 Abs 2). -/
theorem frage_hausrat_verspaetet :
    KVSG.Hausrat.anspruchAngemeldet (some ⟨1961, 3, 1⟩) (KVSG.Hausrat.einzelpruefung 51000 1 34 100 .nein) = .nein := by
  decide +kernel

/-- **Frage:** Ihr Einkommen 1955 betrug 60.000 Schilling, Sie haben keine Kinder und waren beim Inkrafttreten des Gesetzes im Juli 1958 noch
nicht 70 Jahre alt. Ihr Hausrat hat 20 von 100 Punkten, und Sie haben 1959 angemeldet. Haben Sie Anspruch auf Entschädigung?
**Antwort:** Nein. Über 48.000 Schilling braucht es ein Drittel der Höchstpunkte (§ 5 Abs 1); 20 Punkte sind zu wenig. Wer beim Inkrafttreten
schon 70 war, bekommt die Entschädigung dagegen auch mit weniger Punkten (§ 5 Abs 4). -/
theorem frage_hausrat_60000_nein :
    KVSG.Hausrat.anspruchAngemeldet (some ⟨1959, 6, 1⟩) (KVSG.Hausrat.einzelpruefung 60000 0 20 100 .nein) = .nein ∧
    KVSG.Hausrat.anspruchAngemeldet (some ⟨1959, 6, 1⟩) (KVSG.Hausrat.einzelpruefung 60000 0 20 100 .ja) = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.OpferFondsKVSG

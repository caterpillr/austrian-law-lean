import AustrianLawLean.SchOG.SchulversucheAllaussagen

/-!
# Fragen: Schulversuche (§ 7 SchOG)

Beispielfragen zu `SchOG.SchulversucheAllaussagen` (Ausgangsmodul `SchOG.Schulversuche`). Die Antworten gelten im Modell (siehe
Dateikopf der Module); Rechtsprechung zu diesen Zahlen gibt es nach dem Kopf des Ausgangsmoduls nicht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schulversuche

open SchOG.Schulversuche SchOG.SchulversucheAllaussagen

/-- **Frage:** An einer Mittelschule mit 22 Schülern in der betroffenen Klasse soll ein Schulversuch laufen. Von wie vielen Kindern müssen die Erziehungsberechtigten mindestens zustimmen, und genügen 14? Und wie ist es bei den Lehrern, wenn 7 in der Klasse unterrichten?
    **Antwort:** Mindestens 15 Kinder, 14 genügen nicht; bei den Lehrern mindestens 5 von 7. Erforderlich ist die Zustimmung der Erziehungsberechtigten von mindestens zwei Dritteln der Schüler **und** von mindestens zwei Dritteln der Lehrer (§ 7 Abs 7 Satz 2 SchOG); beide Gruppen werden getrennt gezählt. Für jede nichtleere Klasse ist die Grenze `(2 · Zahl + 2) / 3` (ganzzahlig, Rest abgeschnitten; Satz `zustimmung_scharf`). Gibt es keine Schüler oder keine Lehrer, nimmt das Modell die Zustimmung als nicht erreicht an (Lesart, `zustimmung_ohne_schueler_nie`). -/
theorem frage_zustimmung_klasse :
    zustimmung 15 22 5 7 = true ∧ zustimmung 14 22 5 7 = false ∧ zustimmung 15 22 4 7 = false := by
  decide

/-- **Frage:** Im Bundesland gibt es 39 Klassen an den betroffenen Schulen. Darf an zwei Klassen ein Schulversuch laufen?
    **Antwort:** Nein: Die Zahl der Klassen mit Schulversuch darf 5 vH der Klassen der Bezugsmenge nicht übersteigen (§ 7 Abs 8 SchOG); das ist `20 · Versuchsklassen ≤ Klassen`, bei 39 Klassen also höchstens eine (39 / 20, abgerundet; Satz `klassenanteil_scharf`). Bei 40 Klassen sind zwei Klassen zulässig (genau 5 vH). Ob die Bezugsmenge das Bundesgebiet oder das Bundesland ist, hängt von der Schulart ab und ist im Modell eine Eingabe. -/
theorem frage_zwanzigstel_der_klassen :
    klassenanteilZulaessig 1 39 = true ∧ klassenanteilZulaessig 2 39 = false ∧ klassenanteilZulaessig 2 40 = true := by
  decide

/-- **Frage:** Ein Schulversuch an einer Schule mit vier Schulstufen soll zwölf Schuljahre dauern und ist noch nicht verlängert. Alle anderen Voraussetzungen sind erfüllt. Ist das zulässig, und was ändert die Verlängerung?
    **Antwort:** Nur mit der Verlängerung: Ohne Verlängerung sind höchstens zehn Schuljahre zulässig (das Doppelte der Schulstufen zuzüglich zwei), mit der einmaligen Verlängerung um zwei Schuljahre höchstens zwölf (§ 7 Abs 3 SchOG). Die Verlängerung nimmt nie etwas weg: Was ohne sie zulässig ist, ist es auch mit ihr (`hoechstdauer_verlaengerung_hilft`). Dreizehn Schuljahre wären auch verlängert zu viel. -/
theorem frage_verlaengerung_hilft :
    hindernisse { beispiel with dauer := 12, verlaengert := false } = [.dauerZuLang] ∧
    hindernisse { beispiel with dauer := 12, verlaengert := true } = [] ∧
    hindernisse { beispiel with dauer := 13, verlaengert := true } = [.dauerZuLang] := by
  decide

end AustrianLawLean.Fragen.Schulversuche

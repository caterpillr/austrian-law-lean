import AustrianLawLean.SchOG.SchulversucheAllaussagen

/-!
# Fragen: Schulversuche (§ 7 SchOG)

Beispielfragen zu `SchOG.SchulversucheAllaussagen` (Ausgangsmodul `SchOG.Schulversuche`). Die Antworten gelten im Modell (siehe
Dateikopf der Module); Rechtsprechung zu diesen Zahlen gibt es nach dem Kopf des Ausgangsmoduls nicht. Stand: § 7 SchOG in der geltenden Fassung
(Anteil der Klassen seit 1. September 2017, Höchstdauer seit 23. Juli 2024); für frühere Zeiträume sind die Antworten nicht gemeint.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schulversuche

open SchOG.Schulversuche SchOG.SchulversucheAllaussagen

/-- **Frage:** An einer Mittelschule mit 22 Schülern in der betroffenen Klasse soll ein Schulversuch laufen. Von wie vielen Kindern müssen die Erziehungsberechtigten mindestens zustimmen, und genügen 14? Und wie ist es bei den Lehrern, wenn 7 in der Klasse unterrichten?
    **Antwort:** Mindestens 15 Kinder, 14 genügen nicht; bei den Lehrern mindestens 5 von 7. Erforderlich ist die Zustimmung der Erziehungsberechtigten von mindestens zwei Dritteln der Schüler **und** von mindestens zwei Dritteln der Lehrer (§ 7 Abs 7 Satz 2 SchOG); beide Gruppen werden getrennt gezählt. Für jede nichtleere Klasse ist die Grenze `(2 · Zahl + 2) / 3` (ganzzahlig, Rest abgeschnitten; Satz `zustimmung_scharf`). Gibt es keine Schüler oder keine Lehrer, nimmt das Modell die Zustimmung als nicht erreicht an (Lesart, `zustimmung_ohne_schueler_nie`). -/
theorem frage_zustimmung_klasse :
    zustimmung 15 22 5 7 = true ∧ zustimmung 14 22 5 7 = false ∧ zustimmung 15 22 4 7 = false := by
  decide

/-- **Frage:** Im Bundesland gibt es 39 Klassen an den betroffenen Schulen. Darf an zwei Klassen ein Schulversuch laufen?
    **Antwort:** Nein, wenn die 39 Klassen die ganze Bezugsmenge sind (nicht die Klassen einer einzelnen Schule) und die Zählung nach den Materialien gilt: Die Zahl der Klassen mit Schulversuch darf 5 vH der Klassen der Bezugsmenge nicht übersteigen (§ 7 Abs 8 SchOG; der Wortlaut „Klassen an … Schulen, an denen Schulversuche durchgeführt werden“ ließe für sich auch eine andere Zählung zu, AB 1707 BlgNR XXV. GP stellt auf die Klassen mit Schulversuch ab); das ist `20 · Versuchsklassen ≤ Klassen`, bei 39 Klassen also höchstens eine (39 / 20, abgerundet; Satz `klassenanteil_scharf`). Bei 40 Klassen sind zwei Klassen zulässig (genau 5 vH). Ob die Bezugsmenge das Bundesgebiet oder das Bundesland ist, hängt von der Schulart ab und ist im Modell eine Eingabe. -/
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

/-- **Frage:** Zwei verschiedene Schulversuche laufen in je drei von hundert Klassen der Bezugsmenge. Jeder bleibt unter fünf vom Hundert. Reicht das?
    **Antwort:** Nein, wenn es sechs verschiedene Klassen sind. Nach den Materialien (AB 1707 BlgNR XXV. GP, Lesart, keine Rechtsprechung) zählen die Klassen mit irgendeinem Schulversuch zusammen, nicht die Klassen eines bestimmten Versuchs; sechs von hundert sind zu viel (§ 7 Abs 8 SchOG). Liefen beide Versuche in denselben drei Klassen, wären es drei. -/
theorem frage_zwei_versuche :
    anteilZulaessig zweiVersuche = false ∧
    anteilZulaessig (List.replicate 3 ⟨[1, 2]⟩ ++ List.replicate 97 ⟨[]⟩) = true := by
  decide +kernel

/-- **Frage:** Zählen Klassen an Privatschulen mit Öffentlichkeitsrecht mit den Klassen der öffentlichen Schulen zusammen?
    **Antwort:** Ja, nach den Materialien (AB 1707 BlgNR XXV. GP, Lesart, keine Rechtsprechung). Hier ein Beispiel unter der Annahme, dass diese 200 Klassen die ganze Bezugsmenge sind (bei Pflichtschulen: die eines Bundeslandes): 6 von 100 Klassen an öffentlichen Schulen wären für sich zu viel, mit 0 von 100 an solchen Privatschulen sind es zusammen 3 vom Hundert und damit nach den Zahlen zulässig. -/
theorem frage_privatschulen_mitzaehlen :
    anteilZulaessig (List.replicate 6 ⟨[1]⟩ ++ List.replicate 94 ⟨[]⟩) = false ∧
    anteilZulaessig ((List.replicate 6 ⟨[1]⟩ ++ List.replicate 94 ⟨[]⟩) ++ List.replicate 100 ⟨[]⟩) = true := by
  decide +kernel

end AustrianLawLean.Fragen.Schulversuche

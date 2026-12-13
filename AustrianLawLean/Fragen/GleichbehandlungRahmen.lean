import AustrianLawLean.GlBG.RahmenAllgemein

/-!
# Fragen: Entschädigung nach dem Gleichbehandlungsgesetz (Bewerbung, Aufstieg, Belästigung, Beweislast)

Beispielfragen zu `GlBG.RahmenAllgemein` und `GlBG.Rechtsfolgen` (§ 12 Abs 1, 5, 11 und 12 GlBG, geltende Fassung am 11. 12. 2026). Die Antworten gelten im Modell und unter den genannten Annahmen;
der Betrag der Entschädigung im Einzelnen (Abs 14) wird nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GleichbehandlungRahmen

open GlBG.Rechtsfolgen GlBG.RahmenAllgemein Grundlagen.Wertung

/-- **Frage:** Ich wurde wegen meines Geschlechts nicht eingestellt; bei diskriminierungsfreier Auswahl hätte ich die Stelle bekommen. Mein Monatsentgelt wäre 2 000 Euro gewesen. Sind 3 999,99 Euro genug?
    **Antwort:** Nein, im Modell des Rahmens: Bei „Stelle erhalten“ sind es nach § 12 Abs 1 Z 1 mindestens zwei Monatsentgelte, hier 4 000 Euro. Der Satz gilt für beide Ausgänge des Nachweises der Z 2 (Z 1 geht vor) und, allgemein für jedes
    Monatsentgelt, nach `einstellung_z1_gdw`. Annahme: „Stelle erhalten“ steht fest; Rechtsprechung dazu: `RS0111216` (Nachweis beim Arbeitgeber), siehe `GlBG.Rechtsfolgen`. -/
theorem frage_bewerbung_mindestens (nur : Wertung) :
    imRahmen (einstellung .ja nur 200000) 399999 = .nein ∧ imRahmen (einstellung .ja nur 200000) 400000 = .ja := by
  cases nur <;> decide

/-- **Frage:** Der Arbeitgeber weist nach, dass mein Schaden nur darin besteht, dass meine Bewerbung nicht berücksichtigt wurde. Mein Monatsentgelt wäre 3 000 Euro gewesen. Kann ich dann mehr als 500 Euro verlangen?
    **Antwort:** Nein, im Modell: Bei geführtem Nachweis der Z 2 (und nicht zu erhaltener Stelle) liegt der Rahmen bei höchstens 500 Euro, für jedes Monatsentgelt (`einstellung_z2_gdw`). Annahme: Es steht fest, dass die Stelle auch ohne
    Diskriminierung nicht zu erhalten gewesen wäre. -/
theorem frage_bewerbung_hoechstens (me : Nat) :
    imRahmen (einstellung .nein .ja me) 50000 = .ja ∧ imRahmen (einstellung .nein .ja me) 50001 = .nein :=
  ⟨(einstellung_z2_gdw me 50000).1.2 (by omega), (einstellung_z2_gdw me 50001).2.2 (by omega)⟩

/-- **Frage:** Ich bin beruflich nicht aufgestiegen, obwohl ich bei diskriminierungsfreier Auswahl aufgestiegen wäre; der Unterschied im Entgelt beträgt 300 Euro im Monat. Wie viel sind es mindestens?
    **Antwort:** Im Modell mindestens 900 Euro: Nach § 12 Abs 5 Z 1 die Entgeltdifferenz für mindestens drei Monate (`aufstieg_z1_gdw`); 899,99 Euro reichen nicht. Annahme: „wäre aufgestiegen“ steht fest. -/
theorem frage_aufstieg_mindestens :
    imRahmen (aufstieg .ja .nein 30000) 90000 = .ja ∧ imRahmen (aufstieg .ja .nein 30000) 89999 = .nein := by
  decide

/-- **Frage:** Wird eine Belästigung mit mindestens 1 000 Euro entschädigt, auch wenn mein angemessener Betrag niedriger wäre?
    **Antwort:** Ja, soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht: Nach § 12 Abs 11 Satz 2 gebührt angemessener, mindestens aber 1 000 Euro Schadenersatz. Bei 800 Euro angemessen sind es 1 000 Euro, bei 1 200 Euro 1 200 Euro. -/
theorem frage_belaestigung_mindestens :
    entschaedigungBelaestigung 80000 = 100000 ∧ entschaedigungBelaestigung 120000 = 120000 := by
  decide

/-- **Frage:** Der Arbeitgeber hat bewiesen, dass ein anderes Motiv wahrscheinlicher ausschlaggebend war; ob ich meine Diskriminierung glaubhaft gemacht habe, ist noch nicht entschieden. Ist die Diskriminierung festgestellt?
    **Antwort:** Nein, im Modell (Lesart): Ist der Gegenbeweis des Beklagten nach § 12 Abs 12 Satz 2 gelungen, steht die Diskriminierung nicht fest, gleich ob die Glaubhaftmachung gelungen wäre. Das Gesetz prüft in Satz 1 zuerst die Glaubhaftmachung; ob ein Gericht den Gegenbeweis auch ohne sie prüft, ist nicht modelliert. Ist der Gegenbeweis dagegen offen, bleibt es bei „Offen“. -/
theorem frage_beweislast_gegenbeweis :
    beweislast .offen .ja = .nichtFestgestellt ∧ beweislast .offen .offen = .offen := by
  decide

end AustrianLawLean.Fragen.GleichbehandlungRahmen

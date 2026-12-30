import AustrianLawLean.OoGemUnfallVO.Abfindung

/-!
# Fragen: Abfindung von Versehrtenrenten in Oberösterreich (Gemeinden)

Beispielfragen an das Modul `OoGemUnfallVO.Abfindung` (Verordnung LGBl. Oberösterreich, Gesetzesnummer 10000096,
Fassung am 31. Dezember 2026). Beträge in Cent; der Monatsbetrag ist Eingabe, ohne Zuschüsse und Wohnungsbeihilfe.
Ob eine Abfindung überhaupt zusteht, regelt § 29 des O.ö. Gemeinde-Unfallfürsorgegesetzes und ist hier nicht geprüft.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoGemUnfallVO

open AustrianLawLean.OoGemUnfallVO AustrianLawLean.Grundlagen

/-- **Frage:** Ich bin in Oberösterreich bei meiner Gemeinde verletzt worden und bin heute 33 Jahre alt. Der Unfall war vor drei Jahren, ich beantrage die Abfindung heute, und meine Versehrtenrente beträgt 1.000 Euro im Monat. Beträgt die Abfindung 119.000 Euro?
    **Antwort:** Ja, nach der Tabelle in § 1 Z 1 ist der Faktor 8,5 für die Zeile „von 30 bis unter 35 Jahren“ und die Spalte „mehr als 2 bis 4 Jahre“; 14 Monatsbeträge zu 1.000 Euro mal 8,5 sind 119.000 Euro (§ 1 Z 2). Ob die Abfindung zusteht, prüft § 29 des Gemeinde-Unfallfürsorgegesetzes, nicht dieses Modell. -/
theorem frage_abfindung_33 :
    abfindungCent 100000 ⟨1990, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2023, 6, 1⟩ = some 11900000 := by
  decide

/- **Frage:** Ich bin heute 22 Jahre alt und bin bei der Gemeinde in Oberösterreich vor mehr als zehn Jahren verletzt worden, und ich beantrage die Abfindung heute. Ist die Abfindung in der Verordnung berechnet?
    **Antwort:** Offen. Für Personen unter 25 Jahren nennt die Tabelle für mehr als zehn Jahre seit dem Unfall keine Zahl. Ob die Verordnung dort keine Abfindung vorsieht oder ob im Text etwas fehlt, lässt sich ohne das Landesgesetzblatt nicht sagen. -/
theorem frage_unter25_offen :
    faktorZehntel ⟨2001, 1, 1⟩ ⟨2013, 1, 1⟩ ⟨2023, 6, 1⟩ = none := by
  decide

/- **Frage:** Kann man eine Abfindung auf einen Stichtag berechnen, der vor dem Unfall liegt?
    **Antwort:** Nein. Der Stichtag ist nach § 2 der Tag der Zustimmung oder der Antragstellung, und die verflossene Zeit seit dem Unfall kann vor dem Unfall nicht gezählt werden; es gibt dann keinen Faktor. -/
theorem frage_stichtag_vor_unfall :
    faktorZehntel ⟨1990, 1, 1⟩ ⟨2024, 1, 1⟩ ⟨2023, 1, 1⟩ = none := by
  decide

end AustrianLawLean.Fragen.OoGemUnfallVO

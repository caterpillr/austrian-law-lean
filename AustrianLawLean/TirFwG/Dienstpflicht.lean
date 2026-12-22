/-!
# Tirol, Landes-Feuerwehrgesetz 2001: Altersgrenzen der Pflichtfeuerwehr (18 bis 60) und des aktiven Dienstes (Ende im Jahr 65)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Feuerwehrgesetz 2001 (LFG 2001, Gesetzesnummer 20000132), Gesamtfassung abgerufen am 22. Dezember 2026,
Gesamtfassung zuletzt geändert durch LGBl. Nr. 85/2023 (§ 0 des RIS-Textes). § 5 Abs 3 lit a `LTI40048029` und § 17 Abs 1 `LTI40048036`.

**§ 5 Abs 3 lit a LFG 2001 (Wortlaut, Auszug):** „Zu Mitgliedern einer Pflichtfeuerwehr dürfen nicht bestellt werden: a)
Personen, die das 18. Lebensjahr noch nicht vollendet, und solche, die das 60. Lebensjahr überschritten haben;“

**§ 17 Abs 1 (Wortlaut, Auszug):** „Der aktive Dienst eines Mitgliedes einer Feuerwehr endet jedenfalls mit dem Ablauf des
Jahres, in dem es das 65. Lebensjahr vollendet. Ein Mitglied einer Freiwilligen Feuerwehr ist mit diesem Zeitpunkt der Reserve
zuzuordnen, sofern es nicht auf eigenes Ansuchen außer Dienst zu stellen ist.“

Modelliert werden zwei Altersgrenzen: die Bestellbarkeit in eine Pflichtfeuerwehr (§ 5 Abs 3 lit a) und das Jahr, in dem der
aktive Dienst endet (§ 17 Abs 1). Ob eine Gemeinde eine Pflichtfeuerwehr überhaupt bildet (§ 5 Abs 1), und die übrigen
Ausschlüsse in § 5 Abs 3 lit b bis e (Mitglieder der Regierungen und Gesetzgebungen, Religionsdiener, Beschäftigte bestimmter
Betriebe, Bedienstete ohne Zustimmung) sind nicht modelliert.

## Lesarten

* **Bestellbar von 18 bis 60 (Lesart an der Grenze 60):** „das 18. Lebensjahr noch nicht vollendet“ schließt Personen unter 18 aus.
  Ob „das 60. Lebensjahr überschritten“ schon mit dem 60. Geburtstag ausschließt, lässt der Text offen. Das Modell nimmt die
  einschließende Lesart an (bestellbar bis zur Vollendung des 60. Lebensjahres, Ausschluss ab 61); die Gegenlesart (Ausschluss ab 60)
  ergäbe für das Alter 60 ein anderes Ergebnis. Die Beispiele prüfen deshalb nur 17, 18, 59 und 61.
* **Ende des aktiven Dienstes am Jahresende (Lesart):** Der Text (§ 17 Abs 1, oben) nennt das Ende „jedenfalls mit dem Ablauf des Jahres“,
  in dem das 65. Lebensjahr vollendet wird. Das Modell nimmt die Vollendung im Kalenderjahr und das Ende am 31. Dezember dieses Jahres.
  Es fragt daher nach dem Kalenderjahr: Im Jahr der Vollendung endet der aktive Dienst noch nicht wegen der Altersgrenze, im Folgejahr schon. Andere
  Beendigungsgründe prüft das Modell nicht.
* **Ganze Lebensjahre (Lesart):** Der Text stellt auf ‚vollendete‘ Lebensjahre ab; das Modell nimmt ganze Jahre an.

## Nicht modelliert

* § 5 Abs 1, 2, 4 (Bildung der Pflichtfeuerwehr durch den Gemeinderat, Bestellung durch den Bürgermeister): nicht modelliert.
* § 5 Abs 3 lit b bis e (Mitglieder der Regierungen und gesetzgebenden Körperschaften, Religionsdiener, Beschäftigte in
  öffentlichen Verkehrs- oder Versorgungsbetrieben, Bedienstete ohne Zustimmung der Dienstbehörde): Tatsachen, nicht modelliert.
* § 17 Abs 1 zweiter Teil (Zuordnung zur Reserve, Ende der Reservezugehörigkeit nach fünf Jahren ab Eintritt, Satzungsregeln):
  nicht modelliert. Die Frage, ob die Fünfjahresfrist ab dem 1. Jänner des Folgejahres oder ab dem 31. Dezember zählt, lässt der
  Text offen.
* § 17 Abs 2 (Ende des Amtes eines gewählten oder bestellten Organs mit dem Jahr der Vollendung des 65. Lebensjahres): nicht modelliert.
* § 4 Abs 2 und 3 (Wählbarkeit zum Kommandanten und Kassier): nicht modelliert.

## Rechtsprechung

Keine Entscheidung des VwGH oder LVwG Tirol zu § 5 Abs 3 lit a oder § 17 Abs 1 in der RIS-Suche am 22. Dezember 2026 gefunden
(Suchworte ‚Feuerwehr Dienstpflicht Lebensjahr‘, ‚Feuerwehr Mitgliedschaft Lebensjahr‘). Das Modell folgt dem Wortlaut.

## Befunde

* **Bestellbar von 18 bis 59 (`tir_pflicht_18_bis_60`):** Mit 17 Jahren ist die Bestellung ausgeschlossen, mit 18 nicht; mit 61 ausgeschlossen (§ 5 Abs 3 lit a). Die Grenze 60 ist Lesart (einschließend im Modell).
* **Aktiver Dienst bis zum Jahresende 65 (`tir_aktiv_bis_2025`):** Bei Geburtsjahr 1960 endet der aktive Dienst nach der Altersgrenze im Jahr 2025 nicht mehr, nicht aber schon 2025 selbst (Jahr 2025 `true`, 2026 `false`; § 17 Abs 1).
-/

-- Modultabelle: § 5 Abs 3 lit a und § 17 Abs 1 Landes-Feuerwehrgesetz 2001 (Pflichtfeuerwehr 18 bis 60, aktiver Dienst bis zum Jahresende des 65. Geburtstags) | `tir_pflicht_18_bis_60`, `tir_aktiv_bis_2025`

namespace AustrianLawLean.TirFwG.Dienstpflicht

/-- § 5 Abs 3 lit a LFG 2001: Das Alter schließt die Bestellung zum Mitglied einer Pflichtfeuerwehr nicht aus, wenn die Person
das 18. Lebensjahr vollendet hat und das Alter 60 nicht überschreitet (ganze Jahre; die Grenze 60 ist einschließend, siehe Dateikopf,
Lesart). `true` heißt nur, dass das Alter nicht ausschließt. -/
def tirPflichtAlter (alter : Nat) : Bool := decide (18 ≤ alter ∧ alter ≤ 60)

/-- § 17 Abs 1 LFG 2001: Der aktive Dienst endet jedenfalls mit dem Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wird.
`true` heißt, dass die Altersgrenze im Kalenderjahr `jahr` den aktiven Dienst (Geburtsjahr `geburtsjahr`) noch nicht beendet;
andere Beendigungsgründe prüft das Modell nicht. -/
def tirAktivImJahr (geburtsjahr jahr : Nat) : Bool := decide (jahr ≤ geburtsjahr + 65)

/-- Grenzen der Pflichtfeuerwehr: mit 17 ausgeschlossen, mit 18 nicht; mit 59 nicht ausgeschlossen, mit 61 ausgeschlossen
(§ 5 Abs 3 lit a LFG 2001). Die Grenze 60 selbst ist eine Lesart (Dateikopf) und ist nicht bewiesen. -/
theorem tir_pflicht_18_bis_60 :
    tirPflichtAlter 17 = false ∧ tirPflichtAlter 18 = true ∧ tirPflichtAlter 59 = true ∧ tirPflichtAlter 61 = false := by
  decide

/-- Aktiver Dienst bei Geburtsjahr 1960: im Jahr 2025 noch nicht beendet, im Jahr 2026 beendet (§ 17 Abs 1 LFG 2001). -/
theorem tir_aktiv_bis_2025 : tirAktivImJahr 1960 2025 = true ∧ tirAktivImJahr 1960 2026 = false := by
  decide

example : tirPflichtAlter 40 = true := by decide
example : tirAktivImJahr 1990 2030 = true := by decide

end AustrianLawLean.TirFwG.Dienstpflicht

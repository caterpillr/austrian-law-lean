/-!
# Wiener Feuerwehrgesetz: Altersgrenzen für die Aufnahme in eine Freiwillige Feuerwehr (Mindestalter 17, Höchstalter 50)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Wiener Feuerwehrgesetz (W-FWG, Gesetzesnummer 20000067), Gesamtfassung abgerufen am 22. Dezember 2026.
§ 5 Abs 4 `LWI40012570` (gültig ab 14. April 2018, nach dem RIS-Verzeichnis der Fassung).

**§ 5 Abs 4 W-FWG (Wortlaut, Auszug):** „Die Voraussetzungen der Aufnahme in eine Freiwillige Feuerwehr sind der ständige
Wohnsitz in dem betreffenden Gebiet, ein Mindestalter von 17 und ein Höchstalter von 50 Jahren, die körperliche und geistige
Eignung für den Feuerwehrdienst und ein guter Leumund.“

Modelliert wird nur das Altersmerkmal (ganze Jahre, wie der Text sie nennt). Wohnsitz, Eignung, Leumund und die Regel,
dass Minderjährige nur mit Zustimmung der gesetzlichen Vertretung aufgenommen werden, sind Tatsachen, die das Modell nicht erhebt.

## Lesarten

* **Höchstalter 50 (Lesart):** „ein Höchstalter von 50 Jahren“ nennt die Obergrenze der Aufnahme. Das Modell liest sie als
  einschließend: mit 50 Jahren ist das Höchstalter noch nicht überschritten. Läse man ‚bis zur Vollendung des 50. Lebensjahres‘
  als Ende des Aufnahmealters, wäre die Aufnahme mit Vollendung des 50. Lebensjahres ausgeschlossen. Das Modell wählt die
  einschließende Lesart (Satz `wien_grenze_50`); unter der anderen wäre 50 ausgeschlossen. Der Wortlaut entscheidet das nicht.
* **Ganze Jahre (Lesart):** Der Text stellt auf Lebensjahre ab („ein Mindestalter von 17“); das Modell nimmt ganze Vollendungsjahre an.

## Nicht modelliert

* § 5 Abs 1 bis 3 (Aufruf zur Aufstellung, Angaben im Aufruf): nicht modelliert.
* § 5 Abs 4, übrige Voraussetzungen (ständiger Wohnsitz, körperliche und geistige Eignung, guter Leumund, Verurteilungen bis zur
  Tilgung, Zustimmung der gesetzlichen Vertretung bei Minderjährigen): Tatsachen, nicht modelliert.
* § 6 bis § 12 (Rechtsstellung, Gelöbnis, Pflichten, Beendigung der Zugehörigkeit): nicht modelliert. Ein Ende der Zugehörigkeit
  durch Altersgrenze kennt das Gesetz nicht.
* §§ 3a und 16 (Mitwirkung bei Einsätzen, Strafbestimmungen): nicht modelliert.

## Rechtsprechung

Suche im RIS am 22. Dezember 2026 (Landesverwaltungsgerichte und Verwaltungsgerichtshof, Suchworte ‚Feuerwehr Dienstpflicht
Lebensjahr‘ und ‚Feuerwehr Mitgliedschaft Lebensjahr‘): die Treffer betreffen die Dienstordnung Wien 1994 und das NÖ
Feuerwehrgesetz, nicht die Aufnahmealtersgrenzen des § 5 Abs 4 W-FWG. Die Suche fand keine Entscheidung zu § 5 Abs 4; das Modell folgt dem Wortlaut.

## Befunde

* **Untergrenze 17 (`wien_grenze_17`):** Mit 16 Jahren ist das Mindestalter nicht erreicht, mit 17 erreicht.
* **Obergrenze 50 (`wien_grenze_50`):** Mit 50 Jahren ist das Höchstalter (Lesart: einschließend) nicht überschritten, mit 51 überschritten.
  Das Modell sagt nur, was das Alter betrifft; die Aufnahme selbst entscheidet es nicht.
-/

-- Modultabelle: § 5 Abs 4 Wiener Feuerwehrgesetz (Aufnahme in eine Freiwillige Feuerwehr: Alter 17 bis 50) | `wien_grenze_17`, `wien_grenze_50`

namespace AustrianLawLean.WrFwG.Dienstpflicht

/-- § 5 Abs 4 W-FWG: Altersvoraussetzung für die Aufnahme, Mindestalter 17 und Höchstalter 50 Jahre (ganze Jahre; die Obergrenze
ist einschließend, siehe Dateikopf, Lesart). -/
def wienAufnahmeAlter (alter : Nat) : Bool := decide (17 ≤ alter ∧ alter ≤ 50)

/-- Grenze unten: mit 16 Jahren ist das Mindestalter nicht erreicht, mit 17 erreicht (§ 5 Abs 4 W-FWG). -/
theorem wien_grenze_17 : wienAufnahmeAlter 16 = false ∧ wienAufnahmeAlter 17 = true := by
  decide

/-- Grenze oben (Lesart, einschließend): mit 50 Jahren ist das Höchstalter noch nicht überschritten, mit 51 überschritten (§ 5 Abs 4 W-FWG). -/
theorem wien_grenze_50 : wienAufnahmeAlter 50 = true ∧ wienAufnahmeAlter 51 = false := by
  decide

/-- Definitionsentfaltung (ausgewiesen): Das Altersmerkmal gilt genau für 17 ≤ a ≤ 50. -/
theorem wienAufnahmeAlter_iff (a : Nat) : wienAufnahmeAlter a = true ↔ 17 ≤ a ∧ a ≤ 50 := by
  unfold wienAufnahmeAlter
  simp

example : wienAufnahmeAlter 30 = true := by decide
example : wienAufnahmeAlter 65 = false := by decide

end AustrianLawLean.WrFwG.Dienstpflicht

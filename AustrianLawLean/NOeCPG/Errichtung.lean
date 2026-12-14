/-!
# NÖ Campingplatzgesetz 1999: Anzeige, Kfz-Stellplätze, Mobilheim-Strom und Strafrahmen (§ 3 Abs 1, § 5 Abs 3, § 7 Abs 2, § 11 Abs 2 NÖ CPG)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 14. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0. NÖ Campingplatzgesetz 1999 (`LNO`, Gesetzesnummer `20000657`), Landesgesetz LGBl. 5750-0, Änderung LGBl. Nr. 104/2025. Dokumentnummern: § 3 (`LNO40082287`, ab 1. Jänner 2026), § 5 (`LNO40005915`, ab 1. Jänner 2015), § 7 (`LNO40005917`, ab 1. Jänner 2015), § 11 (`LNO40005921`, ab 1. Jänner 2015).

Zitate:
* **§ 3 Abs 1 NÖ CPG:** „Die Errichtung sowie jede Erweiterung eines Campingplatzes ist mindestens 6 Wochen vorher anzuzeigen.“
* **§ 5 Abs 3 NÖ CPG:** „Für jeden Standplatz ist je ein Stellplatz für Kraftfahrzeuge vorzusehen.“
* **§ 7 Abs 2 NÖ CPG:** „Kein Standplatz für Mobilheime darf mehr als 40 m von einem Stromverteilerkasten entfernt sein.“
* **§ 11 Abs 2 NÖ CPG:** „Übertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe von € 220,– bis zu € 7.300,–, zugleich für den Fall ihrer Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 2 Wochen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 3, § 5 Abs 3, § 7 Abs 2 oder § 11 Abs 2 NÖ CPG gefunden. Abgefragt am 14. Dezember 2026 im RIS: Suche „Campingplatz“ beim VwGH (196 Treffer) und bei den Landesverwaltungsgerichten (181 Treffer), jeweils die erste Trefferseite; die Treffer zu Niederösterreich betreffen Naturschutz und Wohnwagen, nicht dieses Gesetz. Die Modelle dieser Datei sind Gesetzeswortlaut.

## Befunde

* **Sechs Wochen sind 42 Tage (`anzeige_grenze`):** Wer am 42. Tag vor dem Beginn anzeigt, hat rechtzeitig angezeigt, am 41. Tag nicht. Das Modell rechnet Wochen als sieben Tage (Lesart).
* **Ein Kfz-Stellplatz je Standplatz (`kfz_genau_gleich`, `kfz_eins_zu_wenig`):** Die Zahl der Kfz-Stellplätze muss mindestens so groß sein wie die der Standplätze; ein Stellplatz zu wenig genügt nicht. Wer mehr Kfz-Stellplätze hat, erfüllt die Pflicht weiter (`kfz_genuegt_monoton`).
* **Die 40-m-Grenze gilt nur für Mobilheime (`strom_grenze`):** Für Zelte und Wohnwagen gibt § 7 Abs 2 keinen Abstand vor, das Modell sagt dort nichts.
* **Strafrahmen von 220 bis 7 300 Euro (`strafe_grenzen`, `strafe_intervall`):** Alle Beträge dazwischen sind im Rahmen, 219 und 7 301 Euro nicht.

**Annahmen (Lesarten):** (1) „Wochen“ sind Kalenderwochen zu sieben Tagen; die Frist ist eine reine Tageszahl, die Berechnung nach §§ 902 ff ABGB ist nicht modelliert. (2) Die Entfernung ist eine Zahl in Metern; die Art der Messung (Luftlinie oder Weg) ist nicht modelliert. (3) Der Strafrahmen ist eine Spanne, die Bemessung innerhalb der Spanne (§ 19 VStG) ist nicht modelliert.

## Nicht modelliert

Die Verkehrserschließung nach § 5 Abs 1 und Abs 2, die Zu- und Abfahrt, die Standplatz-Anlage nach § 5 Abs 2, die Überprüfung nach § 4 und § 10 (Behörde, Sachverständige), die Beleuchtung (§ 7 Abs 1), der Brandschutz (§ 8), die Hinweistafel (§ 9), die Tatbestände des § 11 Abs 1 (Z 1 bis 4) und die Ersatzfreiheitsstrafe nach § 11 Abs 2, die Übergangsbestimmungen (§ 12 Abs 1, zehn Jahre Anpassungsfrist). Die Sanitär-Anzahl und der 200-m-Abstand zu den Sanitäranlagen (§ 6 Abs 2 und 4) stehen in `NOeCPG.Ausstattung`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeCPG.Errichtung

/-! ## Anzeige (§ 3 Abs 1) -/

/-- § 3 Abs 1: Die Errichtung ist mindestens 6 Wochen vorher anzuzeigen; eine Woche zu sieben Tagen gerechnet (Lesart), also mindestens 42 Tage vorher. -/
def anzeigeRechtzeitig (tageVorher : Nat) : Bool :=
  decide (42 ≤ tageVorher)

theorem anzeige_grenze :
    anzeigeRechtzeitig 42 = true ∧ anzeigeRechtzeitig 41 = false := by
  decide

theorem anzeige_monoton (a b : Nat) (h : a ≤ b) (ha : anzeigeRechtzeitig a = true) :
    anzeigeRechtzeitig b = true := by
  unfold anzeigeRechtzeitig at *
  simp at *
  omega

/-! ## Kfz-Stellplätze (§ 5 Abs 3) -/

/-- § 5 Abs 3: je Standplatz ein Stellplatz für Kraftfahrzeuge. -/
def kfzGenuegt (standplaetze kfzStellplaetze : Nat) : Bool :=
  decide (standplaetze ≤ kfzStellplaetze)

theorem kfz_genau_gleich : kfzGenuegt 40 40 = true := by
  decide

theorem kfz_eins_zu_wenig : kfzGenuegt 40 39 = false := by
  decide

theorem kfz_genuegt_monoton (s k k' : Nat) (h : kfzGenuegt s k = true) (hk : k ≤ k') :
    kfzGenuegt s k' = true := by
  unfold kfzGenuegt at *
  simp at *
  omega

/-! ## Abstand Mobilheim zum Strom (§ 7 Abs 2) -/

/-- § 7 Abs 2: Standplatz für Mobilheime höchstens 40 m vom Stromverteilerkasten. -/
def mobilheimStromGenuegt (meter : Nat) : Bool :=
  decide (meter ≤ 40)

theorem strom_grenze :
    mobilheimStromGenuegt 40 = true ∧ mobilheimStromGenuegt 41 = false := by
  decide

/-! ## Strafrahmen (§ 11 Abs 2) -/

/-- § 11 Abs 2: Geldstrafe von 220 Euro bis zu 7 300 Euro (ganze Euro). -/
def strafeImRahmen (euro : Nat) : Bool :=
  decide (220 ≤ euro ∧ euro ≤ 7300)

theorem strafe_grenzen :
    strafeImRahmen 220 = true ∧ strafeImRahmen 7300 = true ∧
      strafeImRahmen 219 = false ∧ strafeImRahmen 7301 = false := by
  decide

/-- Alle ganzen Euro-Beträge von 220 bis 7 300 liegen im Rahmen. -/
theorem strafe_intervall (e : Nat) (h1 : 220 ≤ e) (h2 : e ≤ 7300) : strafeImRahmen e = true := by
  unfold strafeImRahmen
  simp only [decide_eq_true_eq]
  omega

/-- Beispiel: eine Strafe von 500 Euro liegt im Rahmen, und eine Anzeige 30 Tage vorher ist zu spät. -/
theorem beispiel_anzeige_und_strafe :
    strafeImRahmen 500 = true ∧ anzeigeRechtzeitig 30 = false := by
  decide

end AustrianLawLean.NOeCPG.Errichtung

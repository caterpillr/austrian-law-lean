import AustrianLawLean.FSG.VormerksystemAllaussagen

/-!
# Fragen: Vormerkungen im Führerscheinregister

Beispielfragen an `FSG/VormerksystemAllaussagen.lean`. Die Antworten gelten im Modell von `FSG/Vormerksystem.lean` (Zeitpunkte in ganzen Monaten, „innerhalb von zwei Jahren“ als höchstens 24 Monate,
„drei Jahre“ als höchstens 36 Monate; das tagesgenaue Gesetz kann im Einzelfall abweichen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vormerkungen

open AustrianLawLean.FSG.Vormerksystem
open AustrianLawLean.FSG.VormerksystemAllaussagen

/-- **Frage:** Ich habe eine Vormerkung wegen eines Vormerkdelikts (etwa zu geringer Sicherheitsabstand) und begehe 24 Monate später das nächste. Gibt es eine besondere Maßnahme (etwa Nachschulung)?
    **Antwort:** Ja, im Modell: Das zweite Delikt liegt noch innerhalb von zwei Jahren (§ 30a Abs 4 Satz 1, § 30b Abs 1 Z 2 FSG; Lesart: höchstens 24 Monate). Nach 25 Monaten bleibt es bei einer weiteren
    Vormerkung (`ein_fruehere_folge`, Grenze beidseitig). -/
theorem frage_zweites_delikt :
    folge { fruehere := [0] } { monat := 24 } = .besondereMassnahme ∧
    folge { fruehere := [0] } { monat := 25 } = .nurVormerkung := by
  decide

/-- **Frage:** Ich hatte zwei Vormerkdelikte, beide im selben Monat. Wie lange nach dem ersten kann das dritte noch die Verkehrsunzuverlässigkeit als bestimmte Tatsache (§ 7 Abs 3 Z 14 FSG; die Entziehung nach § 25 ist nicht modelliert) auslösen? Die beiden früheren Delikte sind zu berücksichtigende, rechtskräftig bestrafte Eintragungen.
    **Antwort:** Im Modell bis 36 Monate nach dem ersten, weil das zweite Delikt innerhalb der ersten zwei Jahre lag und sich der Zeitraum dadurch auf drei Jahre verlängert (§ 30a Abs 4 Satz 2 FSG); das dritte
    Delikt nach 37 Monaten ist nur noch eine Vormerkung (`dritte_zwei_gdw`, `dritte_grenzen`). Dasselbe gilt für Delikte in den Monaten 0 und 24 (`dritte_zwei_gdw`). Das gilt, obwohl es allein, ohne die beiden früheren, nach 36 Monaten keine Folge hätte. -/
theorem frage_drittes_delikt :
    folge { fruehere := [0, 0] } { monat := 36 } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [0, 0] } { monat := 37 } = .nurVormerkung ∧
    folge { fruehere := [0] } { monat := 36 } = .nurVormerkung := by
  decide

/-- **Frage:** Gegen mich wurde schon einmal eine besondere Maßnahme angeordnet. Hilft es, wenn bei einem neuen Vormerkdelikt eine Nachschulung angeordnet wird?
    **Antwort:** Nein, im Modell nicht: Eine Nachschulung (§ 30b Abs 2 Z 2 FSG) ersetzt nur die besondere Maßnahme; ist schon früher eine angeordnet worden und das Delikt wird rechtskräftig bestraft, gilt § 7 Abs 3 Z 15 FSG
    (`nachschulung_aendert_nur_massnahme`). Ob das Delikt zu berücksichtigen ist, ist im Modell Eingabe (`massnahmeBereits`). -/
theorem frage_nachschulung_bei_z15 :
    folge { fruehere := [0], massnahmeBereits := true } { monat := 12, nachschulungAngeordnet := true } = .bestimmteTatsacheZ15 ∧
    folge { fruehere := [0] } { monat := 12, nachschulungAngeordnet := true } = .abstandVonMassnahme := by
  decide

end AustrianLawLean.Fragen.Vormerkungen

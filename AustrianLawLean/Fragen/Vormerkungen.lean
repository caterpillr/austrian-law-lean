import AustrianLawLean.FSG.VormerksystemAllaussagen

/-!
# Fragen: Vormerkungen im Führerscheinregister

Beispielfragen an `FSG/Vormerksystem.lean` und `FSG/VormerksystemAllaussagen.lean`. Die Antworten gelten im Modell (Tage der Delikte; der Jahrestag
bleibt offen; der Zeitraum beginnt beim früheren Delikt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vormerkungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Vormerksystem
open AustrianLawLean.FSG.VormerksystemAllaussagen

/-- **Frage:** Ich habe wegen eines Delikts am 15. Jänner 2027 eine Vormerkung und begehe genau zwei Jahre später, am 15. Jänner 2029, das nächste
    (etwa zu geringen Sicherheitsabstand). Gibt es eine besondere Maßnahme (etwa eine Nachschulung)?
    **Antwort:** Offen. Am Tag davor ja (im Modell), am Tag danach nein. Ob der zweite Jahrestag selbst noch „innerhalb von zwei Jahren“ liegt, sagt
    § 30a Abs 4 FSG nicht: Die Zählregeln für Fristen (§ 902 Abs 2 ABGB, § 32 Abs 2 AVG) sprechen dafür, der Jahrestag sei noch dabei; dagegen
    spricht, dass hier keine Frist läuft, sondern ein Zeitraum beschrieben wird, in dem die Delikte begangen wurden. -/
theorem frage_zweites_delikt :
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 1, 15⟩ } = .offen ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 1, 14⟩ } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 1, 16⟩ } = .nurVormerkung := by
  decide

/-- **Frage:** Mein erstes Vormerkdelikt war am 1. Jänner 2024, das zweite am 31. Jänner 2026. Zwischen den beiden Monaten liegen genau 24.
    Zählt das noch als innerhalb von zwei Jahren?
    **Antwort:** Nein, im Modell: Der zweite Jahrestag, der 1. Jänner 2026, ist schon vorbei. Gezählt wird nach Kalendertagen, nicht nach
    Monatsnamen. -/
theorem frage_vierundzwanzig_monate :
    folge { fruehere := [⟨2024, 1, 1⟩] } { datum := ⟨2026, 1, 31⟩ } = .nurVormerkung := by
  decide

/-- **Frage:** Ich hatte am 15. Jänner 2027 zwei Vormerkdelikte. Bis wann kann ein drittes noch die Verkehrsunzuverlässigkeit als bestimmte Tatsache
    (§ 7 Abs 3 Z 14 FSG; die Entziehung nach § 25 ist nicht modelliert) auslösen, wenn ich deswegen rechtskräftig bestraft werde und die beiden früheren
    Eintragungen zu berücksichtigen sind?
    **Antwort:** Sicher bis einschließlich 14. Jänner 2030: Weil das zweite Delikt innerhalb der ersten zwei Jahre lag, verlängert sich der Zeitraum
    auf drei Jahre (§ 30a Abs 4 Satz 2 FSG). Am dritten Jahrestag, dem 15. Jänner 2030, ist es offen, danach nicht mehr. Dass der Zeitraum mit dem
    früheren Delikt beginnt, sagt der Wortlaut nicht ausdrücklich. Mit nur einem früheren Delikt wäre das dritte am 14. Jänner 2030 bloß eine
    weitere Vormerkung. -/
theorem frage_drittes_delikt :
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 1, 15⟩] } { datum := ⟨2030, 1, 14⟩ } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 1, 15⟩] } { datum := ⟨2030, 1, 15⟩ } = .offen ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 1, 15⟩] } { datum := ⟨2030, 1, 16⟩ } = .nurVormerkung ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2030, 1, 14⟩ } = .nurVormerkung := by
  decide

/-- **Frage:** Gegen mich wurde schon einmal eine besondere Maßnahme angeordnet. Hilft es, wenn bei einem neuen Vormerkdelikt, das innerhalb des Zeitfensters des § 30a Abs 4 (zwei Jahre) liegt, eine Nachschulung angeordnet wird?
    **Antwort:** Nein, wenn das neue Delikt innerhalb des Zeitfensters des § 30a Abs 4 liegt: Eine Nachschulung (§ 30b Abs 2 Z 2 FSG) ersetzt nur die besondere Maßnahme; ist schon früher eine angeordnet worden und das Delikt wird rechtskräftig bestraft, gilt § 7 Abs 3 Z 15 FSG
    (`nachschulung_aendert_nur_massnahme`). Das Zeitfenster prüft das Modell nicht, es steckt in der Eingabe `massnahmeBereits` (`z15_ohne_fenster`). Liegt die frühere Maßnahme länger zurück, gilt Z 15 nicht, und die Nachschulung
    führt wieder zum Abstand von der Maßnahme (§ 30b Abs 2 Z 2; Zeile 2 des Satzes). -/
theorem frage_nachschulung_bei_z15 :
    folge { fruehere := [⟨2027, 1, 15⟩], massnahmeBereits := true } { datum := ⟨2028, 1, 15⟩, nachschulungAngeordnet := true } = .bestimmteTatsacheZ15 ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2028, 1, 15⟩, nachschulungAngeordnet := true } = .abstandVonMassnahme := by
  decide

end AustrianLawLean.Fragen.Vormerkungen

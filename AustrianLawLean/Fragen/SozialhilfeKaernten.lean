import AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen

/-!
# Fragen: Sozialhilfe in Kärnten, Leistungen zum Lebensunterhalt (§ 12 K-SHG 2021)

Beispielfragen zu `AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen`. Die Antworten gelten im Modell (Lesarten im Kopf des Moduls);
der Richtsatz ist ein Parameter, kein Betrag einer Verordnung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeKaernten

open AustrianLawLean.KtnSHG.Lebensunterhalt AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen

/-- **Frage:** Wir sind drei Erwachsene in einem Haushalt. Bekommt jeder von uns weniger als ein Paar je Person?
    **Antwort:** Ja, im Modell (alle drei leistungsberechtigt; Lesart: 70 v. H. für die ersten zwei, 45 v. H. ab der dritten Person; ohne Kinder, ohne Rundung): je Person
    gut 61 statt 70 v. H. des Richtsatzes. Allgemein gilt das bei jeder weiteren Person ab der zweiten (`pro_kopf_ab_zwei_streng`). Annahme: ohne Deckelung nach § 13 Abs 1; bei drei Erwachsenen (185 v. H.) liegt die Summe über der Grenze von 175 v. H., die Leistungen nach § 12 wären also zu kürzen, soweit keine Ausnahme des § 13 greift. Der Anteil je Person folgt aus § 12 Abs 4. -/
theorem frage_drei_erwachsene_je_person :
    haushaltErwachsenPct 3 * 2 < haushaltErwachsenPct 2 * 3 :=
  pro_kopf_ab_zwei_streng 2 (by decide)

/-- **Frage:** Ich bin alleinerziehend mit acht Kindern. Bekomme ich mehr als ein Paar mit denselben acht Kindern?
    **Antwort:** Ja, nach dem Rechenweg der Modelllesart (Z 1, 3 und 4 gegen Z 2 und 3): 310 gegen 308 v. H. des Richtsatzes; bei sieben Kindern nein
    (286 gegen 287). Das Gesetz vergleicht beide Haushalte nicht; die Deckelung nach § 13 ist nicht modelliert und kann das Ergebnis ändern. -/
theorem frage_alleinerziehend_acht_kinder :
    haushaltErwachsenPct 2 + minderjaehrigPct 8 < alleinerziehendPct 8 ∧
    alleinerziehendPct 7 < haushaltErwachsenPct 2 + minderjaehrigPct 7 := by
  decide

/-- **Frage:** Der Richtsatz beträgt 1 000 Euro. Geht die Rechnung nach § 12 Abs 2 für drei Erwachsene ohne Rest auf?
    **Antwort:** Ja, bei einem Richtsatz in vollen Euro: 1 850 Euro (`summe_voller_euro`); das Gesetz regelt keine Rundung (Lesart: nach unten),
    sie spielt hier nicht. Annahme: ohne Deckelung nach § 13 Abs 1 (175 v. H.), die bei drei Erwachsenen greift. -/
theorem frage_rundung_voller_euro :
    summe 100000 (haushaltErwachsenPct 3) = 185000 ∧ 100000 * haushaltErwachsenPct 3 % 100 = 0 :=
  by decide

end AustrianLawLean.Fragen.SozialhilfeKaernten

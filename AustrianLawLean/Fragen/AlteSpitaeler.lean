import AustrianLawLean.KAKuG.Uebergang

/-!
# Fragen: Was gilt für alte Spitäler?

Fragen von Patienten und Betreibern in Österreich zu Spitälern, die es schon lange gibt (§§ 63, 65 bis 65b KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in `KAKuG/Uebergang.lean`. Der Bund gibt nur Grundsätze vor, im Einzelfall gilt das Krankenanstaltengesetz des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AlteSpitaeler

open KAKuG KAKuG.Uebergang

/-- **Frage:** Kann ein altes Privatspital in Österreich gemeinnützig sein, auch wenn mehr als ein Viertel der Betten zur Sonderklasse gehört? **Antwort:** Ja, wenn es schon vor dem ersten Landesgesetz zum heutigen Spitalsgesetz des Bundes nach seiner eigenen Satzung gemeinnützig betrieben wurde (§ 63 Abs 2 KAKuG). In Wien ist der Stichtag der 30. Jänner 1958. Die Satzung des Vereins dahinter genügt nicht (VwGH 2011/11/0049). Die übrigen Merkmale muss es erfüllen, es darf also zum Beispiel keinen Gewinn anstreben. Für andere Spitäler gilt die Grenze von einem Viertel der Betten. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. -/
theorem frage_altes_privatspital_viel_sonderklasse :
    let heute : OeffentlicheSpitaeler.Spital := ⟨.ja, .ja, .ja, .ja, .ja, true, 60, 100⟩
    weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, heute⟩ = .ja ∧ weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .nein, heute⟩ = .nein ∧
    weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, { heute with ohneGewinnabsicht := .nein }⟩ = .nein ∧ OeffentlicheSpitaeler.gemeinnuetzig heute = .nein := by decide

/-- **Frage:** Ist die alte Bewilligung meines Spitals in Österreich durch das heutige Gesetz erloschen? **Antwort:** Nein, durch dieses Gesetz nicht (§ 63 Abs 1 KAKuG). Es lässt Bewilligungen unberührt, die der Betreiber nach den damaligen Vorschriften bekommen hat. Der Stichtag ist der Tag, an dem das erste Landesgesetz zum heutigen Spitalsgesetz des Bundes in Kraft trat, in Wien der 30. Jänner 1958. Ob die Bewilligung noch gilt, ist damit nicht gesagt: Sie kann aus einem anderen Grund erloschen oder zurückgenommen worden sein. -/
theorem frage_alte_bewilligung_erloschen :
    altbewilligungUnberuehrt ⟨1950, 5, 2⟩ stichtagWien .ja = .ja ∧ altbewilligungUnberuehrt ⟨1950, 5, 2⟩ stichtagWien .nein = .nein := by decide

/-- **Frage:** Darf ein Spital in Österreich sein altes Satellitendepartment für Unfallchirurgie behalten? **Antwort:** Nein, nach den Grundsätzen des Bundes nicht in dieser Form. Gab es das Department schon vor 2018, war es bis 1. Jänner 2021 in eine zulässige Form umzuwandeln (§ 65b Abs 11 KAKuG). Der Absatz regelt nur die Organisationsform. Was genau gilt und welche Folgen eine Verspätung hat, steht im Landesgesetz. -/
theorem frage_satellitendepartment_unfallchirurgie :
    umwandlungszeitVorbei .unfallSatellit ⟨2017, 12, 31⟩ ⟨2026, 12, 28⟩ = .ja ∧ umwandelnBis .unfallSatellit = ⟨2021, 1, 1⟩ ∧ ziel .unfallSatellit = .zulaessigeForm := by decide +kernel

end AustrianLawLean.Fragen.AlteSpitaeler

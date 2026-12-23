import AustrianLawLean.JN.Ehegerichtsstand
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.JN.Wahlgerichtsstand

/-!
# Fragen: Bei welchem Gericht klage ich?

Beispielfragen an die Module zu §§ 76 bis 92a JN. Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Sprengel stehen
als Nummern; welches Gericht zu welcher Adresse gehört, steht nicht im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gerichtsstand

open JN.Ehegerichtsstand in
/-- **Frage:** Wir lassen uns scheiden. Wir haben zuletzt gemeinsam in Sprengel 1 gewohnt, mein Mann wohnt jetzt in Sprengel 2.
Wo reiche ich die Scheidungsklage ein, wenn ich noch in Sprengel 1 wohne?
**Antwort:** In Sprengel 1, weil dort noch eine von euch den gewöhnlichen Aufenthalt hat (§ 76 Abs 1 Satz 1 JN). Wärt ihr beide
weggezogen, käme es auf den Aufenthalt der beklagten Seite an, also Sprengel 2 (Satz 2). Dieses Gericht ist ausschließlich zuständig.
Es ist das Bezirksgericht (§ 49 Abs 2 Z 2a JN). Hat die Ehe Auslandsbezug, kann vorrangiges Unionsrecht die österreichischen
Gerichte ausschließen. Eine einvernehmliche Scheidung wird nicht durch Klage eingeleitet und steht hier nicht. -/
theorem jnFrageScheidung :
    gerichtsstand76 ⟨false, [1], [2], [1]⟩ = .sprengel [1] ∧ gerichtsstand76 ⟨false, [1], [2], [3]⟩ = .sprengel [2] ∧
      AustrianLawLean.JN.Zustaendigkeit.sachlichZustaendig (some .ehesache) false 0 = .bezirksgericht ∧
      (∀ i, inlandsgerichtsbarkeit76 i true = .nachVorrangigemRecht) :=
  ⟨by decide, by decide, rfl, jnEheVorrangigesRecht⟩

open JN.Wahlgerichtsstand in
/-- **Frage:** Ein Radfahrer aus einer anderen Stadt hat mich angefahren und verletzt. Muss ich ihn an seinem Wohnort klagen?
**Antwort:** Nicht unbedingt. Du kannst auch bei dem Gericht klagen, in dessen Sprengel sein Verhalten den Schaden verursacht hat,
also am Unfallort (§ 92a JN); daneben bleibt sein allgemeiner Gerichtsstand. Das gilt für Verletzungen und beschädigte Sachen, nicht
für reine Vermögensschäden. Andere Gesetze können für Unfälle weitere Gerichtsstände vorsehen; die stehen hier nicht. -/
theorem jnFrageUnfall :
    schadensGerichtsstaende .toetungOderVerletzung [4] = [4] ∧ schadensGerichtsstaende .reinerVermoegensschaden [4] = [] := by decide

open JN.AusschliesslicherGerichtsstand in
/-- **Frage:** Mein Vermieter wohnt in einem anderen Bundesland, die Wohnung liegt bei mir. Wo klage ich wegen des Mietvertrags?
**Antwort:** Beim Gericht, in dessen Sprengel die Wohnung liegt, wenn es um eine Bestandstreitigkeit nach § 49 Abs 2 Z 5 JN zwischen
euch beiden geht (§ 83 Abs 1 JN). Das ist das Bezirksgericht (§ 49 Abs 2 Z 5 JN). Wo der Vermieter wohnt, spielt dafür keine Rolle. Ob dein Streit unter Z 5 fällt und ob manche Mietfragen
zuerst in ein anderes Verfahren gehören, entscheidet dieses Modul nicht. -/
theorem jnFrageVermieter :
    bestandGerichtsstand true true 5 = some 5 ∧ bestandGerichtsstand true false 5 = none ∧
      AustrianLawLean.JN.Zustaendigkeit.sachlichZustaendig (some .bestand) false 0 = .bezirksgericht :=
  ⟨by decide, by decide, rfl⟩

end AustrianLawLean.Fragen.Gerichtsstand

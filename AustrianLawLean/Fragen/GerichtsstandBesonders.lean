import AustrianLawLean.JN.WahlgerichtsstandNetzUndReise
import AustrianLawLean.JN.Verlassenschaftszustaendigkeit
import AustrianLawLean.JN.Pflegschaftszustaendigkeit
import AustrianLawLean.AussStrG.Todesfallverfahren

/-!
# Fragen: Flugausfall, Verlassenschaft, Umzug mit Kind

Beispielfragen an die Module zu §§ 92b bis 115 JN. Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Sprengel stehen
als Nummern; welches Gericht zu welcher Adresse gehört, steht nicht im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GerichtsstandBesonders

open JN.WahlgerichtsstandNetzUndReise in
/-- **Frage:** Mein Flug wurde gestrichen und ich will die Entschädigung einklagen. Muss ich die Fluglinie an ihrem Sitz klagen?
**Antwort:** Nicht unbedingt. Du kannst auch bei dem Gericht klagen, in dessen Sprengel der Abflug- oder Ankunftsflughafen liegt,
wenn er in Österreich ist (§ 101a JN, für Klagen ab 1. Mai 2022). Ob Bezirks- oder Landesgericht, hängt vom Betrag ab. Bei Fluglinien
aus einem anderen Staat kann auch EU-Recht gelten; das steht hier nicht. -/
theorem jnFrageFlug :
    fluggastGerichtsstand ⟨2026, 3, 1⟩ .ja (some 1) none = .gerichte [1] ∧
      fluggastGerichtsstand ⟨2022, 4, 30⟩ .ja (some 1) none = .nichtInKraft := by decide

open JN.Verlassenschaftszustaendigkeit in
/-- **Frage:** Meine Mutter ist heuer gestorben. Welches Gericht wickelt die Verlassenschaft ab?
**Antwort:** Das Bezirksgericht, bei dem sie ihren allgemeinen Gerichtsstand hatte, meist also dort, wo sie wohnte (§ 105 Abs 1 JN).
Hatte sie keinen in Österreich oder mehrere, zählt der größte Teil des Vermögens im Inland, sonst das Bezirksgericht Innere Stadt Wien.
Du musst nichts beantragen: Das Verfahren beginnt von Amts wegen (§ 143 Abs 1 AußStrG). Durchgeführt wird es meist von einem Notar
als Gerichtskommissär; das zeigt der Beweis nicht. Lebte sie im Ausland, kann EU-Recht dazwischenkommen; das steht hier nicht. -/
theorem jnFrageVerlassenschaft :
    abhandlungsgericht ⟨⟨2026, 3, 1⟩, false, [1], none, none⟩ = .sprengel [1] ∧
      abhandlungsgericht ⟨⟨2026, 3, 1⟩, false, [1, 2], some 2, none⟩ = .sprengel [2] ∧
      abhandlungsgericht ⟨⟨2026, 3, 1⟩, false, [], none, none⟩ = .innereStadtWien ∧
      AussStrG.Todesfallverfahren.einleitung ⟨2026, 3, 1⟩ true .ja .sonst false = some .vonAmtsWegen := by decide

open JN.Pflegschaftszustaendigkeit JN.Zustaendigkeitsdauer in
/-- **Frage:** Wir ziehen mit unserem Kind um, während beim Gericht ein Obsorgeverfahren läuft. Wechselt das Gericht automatisch?
**Antwort:** Innerhalb Österreichs nein: Der Umzug ändert an der Zuständigkeit des befassten Gerichts nichts (§ 29 JN). Es kann die
Sache an das Gericht am neuen Wohnort abgeben, wenn das dem Kind nützt; wirksam wird das erst, wenn das andere Gericht übernimmt
oder ein höheres Gericht die Übertragung genehmigt (§ 111 JN). Beim Umzug ins Ausland kann die Zuständigkeit auch während des
Verfahrens wegfallen, etwa nach dem Kinderschutzübereinkommen (OGH 5Ob104/12y); das ist hier offen. -/
theorem jnFrageUmzug :
    dauer ⟨2026, 1, 1⟩ .ja .nein .sonstigerUmstand = .bleibtZustaendig ∧
      dauer ⟨2026, 1, 1⟩ .ja .ja .inlaendischeGerichtsbarkeitEntfaellt = .offen ∧
      uebertragungZulaessig true .ja = .ja ∧ uebertragung .ja .ausstehend = .nochBeimUebertragenden ∧
      uebertragung .ja .uebernimmt = .beimAnderen := by decide

end AustrianLawLean.Fragen.GerichtsstandBesonders

import AustrianLawLean.JN.WahlgerichtsstandNetzUndReise
import AustrianLawLean.JN.Verlassenschaftszustaendigkeit
import AustrianLawLean.JN.Pflegschaftszustaendigkeit

/-!
# Fragen: Flugausfall, Verlassenschaft, Umzug mit Kind

Beispielfragen an die Module zu §§ 92b bis 115 JN. Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Sprengel stehen
als Nummern; welches Gericht zu welcher Adresse gehört, steht nicht im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GerichtsstandBesonders

open JN.WahlgerichtsstandNetzUndReise in
/-- **Frage:** Mein Flug ab Wien wurde gestrichen und ich will die Entschädigung einklagen. Muss ich die Fluglinie an ihrem Sitz klagen?
**Antwort:** Nicht unbedingt. Für Ansprüche nach der Fluggastrechte-Verordnung ist auch das Gericht am Abflug- oder Ankunftsort
zuständig, wenn dieser in Österreich liegt (§ 101a JN, für Klagen ab 1. Mai 2022). Ob Bezirks- oder Landesgericht, hängt vom
Betrag ab. Bei Fluglinien aus einem anderen Staat kann EU-Recht
dazukommen; das steht hier nicht. -/
theorem jnFrageFlug :
    fluggastGerichtsstand ⟨2026, 3, 1⟩ .ja (some 1) none = .gerichte [1] ∧
      fluggastGerichtsstand ⟨2022, 4, 30⟩ .ja (some 1) none = .nichtInKraft := by decide

open JN.Verlassenschaftszustaendigkeit in
/-- **Frage:** Meine Mutter ist heuer gestorben. Welches Gericht wickelt die Verlassenschaft ab?
**Antwort:** Das Bezirksgericht, bei dem sie ihren allgemeinen Gerichtsstand hatte, meist also dort, wo sie wohnte (§ 105 Abs 1 JN).
Hatte sie keinen in Österreich oder mehrere, zählt der größte Teil des Vermögens im Inland, sonst das Bezirksgericht Innere Stadt Wien.
Lebte sie im Ausland, kann EU-Recht dazwischenkommen; das steht hier nicht. -/
theorem jnFrageVerlassenschaft :
    abhandlungsgericht ⟨⟨2026, 3, 1⟩, .nein, [1], none⟩ = .sprengel [1] ∧
      abhandlungsgericht ⟨⟨2026, 3, 1⟩, .nein, [1, 2], some 2⟩ = .sprengel [2] ∧
      abhandlungsgericht ⟨⟨2026, 3, 1⟩, .nein, [], none⟩ = .innereStadtWien := by decide

open JN.Pflegschaftszustaendigkeit JN.Zustaendigkeitsdauer in
/-- **Frage:** Wir ziehen mit unserem Kind um, während beim Gericht ein Obsorgeverfahren läuft. Wechselt das Gericht automatisch?
**Antwort:** Nein. Der Umzug ändert an der Zuständigkeit des befassten Gerichts nichts (§ 29 JN). Es kann die Sache an das Gericht am
neuen Wohnort abgeben, wenn das dem Kind nützt; wirksam wird das erst, wenn das andere Gericht übernimmt oder ein höheres Gericht
die Übertragung genehmigt (§ 111 JN). -/
theorem jnFrageUmzug :
    dauer ⟨2026, 1, 1⟩ .ja .nein .sonstigerUmstand = .bleibtZustaendig ∧
      uebertragung true .ja .ausstehend = .nochBeimUebertragenden ∧ uebertragung true .ja .uebernimmt = .beimAnderen := by decide

end AustrianLawLean.Fragen.GerichtsstandBesonders

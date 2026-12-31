import AustrianLawLean.Bauordnung.GartenhausGrenzen

/-!
# Fragen: Wie groß darf das Gartenhaus sein, bis es ein Verfahren braucht?

Beispielfragen an `Bauordnung.GartenhausGrenzen`. Die Antworten gelten im Modell: Gartenhaus im Hausgarten
(Bauland, geländegleich, eingehaltene Abstände, keine Schutzzone, noch keine Freistellung genutzt) mit
2,50 m Höhe, 3 m längster Seite, freistehend (siehe Dateikopf des Moduls). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.BauenGrenzen

open Grundlagen Grundlagen.Bauen Bauordnung.GartenhausGrenzen

/-- **Frage:** Mein Gartenhaus hat 11 m² Grundfläche (2,50 m hoch, freistehend). In welchen Ländern braucht es im
    Hausgarten weder Baubewilligung noch Anzeige noch Mitteilung (verfahrensfrei; ob es sonst zulässig ist, sagt das Modell nicht)?
    **Antwort (im Modell):** In Wien, Salzburg, Oberösterreich und Tirol (dort ist es frei); in den übrigen fünf
    Ländern nicht: Niederösterreich verlangt die Baubewilligung, die Steiermark, Kärnten und das Burgenland eine
    Mitteilung, Vorarlberg eine Anzeige (`streifen_10_bis_12`, `grenze_steiermark`, `grenze_kaernten`, `grenze_burgenland`,
    `grenze_vorarlberg`). -/
theorem frage_elf_quadratmeter :
    Bauordnung.verfahren .wien (haus (qm 11)) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .salzburg (haus (qm 11)) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .oberoesterreich (haus (qm 11)) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .tirol (haus (qm 11)) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .niederoesterreich (haus (qm 11)) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahren .steiermark (haus (qm 11)) Lage.hausgarten = some .mitteilung ∧
    Bauordnung.verfahren .kaernten (haus (qm 11)) Lage.hausgarten = some .mitteilung ∧
    Bauordnung.verfahren .burgenland (haus (qm 11)) Lage.hausgarten = some .mitteilung ∧
    Bauordnung.verfahren .vorarlberg (haus (qm 11)) Lage.hausgarten = some .anzeige := by
  decide

/-- **Frage:** Kann ich ein Gartenhaus mit 45 m² irgendwo in Österreich mit einer bloßen Mitteilung oder
    Anzeige errichten?
    **Antwort (im Modell):** In den acht Ländern außer dem Burgenland Nein: Jedes dieser acht Länder hat für 45 m² eine
    Antwort (`ausser_burgenland_antwort`), und sie lautet Baubewilligung
    (`ueber_40_qm_immer_bewilligung`). Für das Burgenland weiß das Modell es nicht (`none`): Das heißt weder ‚Nein‘
    noch ‚frei‘, das Modell antwortet dort nicht. -/
theorem frage_fuenfundvierzig_quadratmeter :
    (∀ land : Bundesland, land ≠ .burgenland →
      Bauordnung.verfahren land (haus (qm 45)) Lage.hausgarten = some .bewilligung) ∧
    Bauordnung.verfahren .burgenland (haus (qm 45)) Lage.hausgarten = none := by
  refine ⟨fun land h => ?_, by decide⟩
  obtain ⟨v, hv⟩ := ausser_burgenland_antwort land (qm 45) h
  rw [hv, ueber_40_qm_immer_bewilligung land (qm 45) (by decide) v hv]

/-- **Frage:** Gilt ein Gartenhaus mit 15 m² in Oberösterreich als frei?
    **Antwort:** Ja, bis einschließlich 15 m² bebauter Fläche, wenn es ein Geschoß zu ebener Erde hat, frei steht,
    die Abstände einhält und im Bauland liegt (§ 26 Z 11 Oö. BauO); mit 15 m² und einem Quadratdezimeter ist es
    in Oberösterreich anzeigepflichtig (`grenze_oberoesterreich`). -/
theorem frage_oberoesterreich_15 :
    Bauordnung.verfahren .oberoesterreich (haus (qm 15)) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .oberoesterreich (haus (qm 15 + 1)) Lage.hausgarten = some .anzeige := by
  decide

end AustrianLawLean.Fragen.BauenGrenzen

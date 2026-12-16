import AustrianLawLean.Bauordnung.GartenhausGrenzen

/-!
# Fragen: Wie groß darf das Gartenhaus sein, bis es etwas kostet?

Beispielfragen an `Bauordnung.GartenhausGrenzen`. Die Antworten gelten im Modell: Gartenhaus im Hausgarten
(Bauland, geländegleich, eingehaltene Abstände, keine Schutzzone, noch keine Freistellung genutzt) mit
2,50 m Höhe, 3 m längster Seite, freistehend (siehe Dateikopf des Moduls). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.BauenGrenzen

open Grundlagen Grundlagen.Bauen Bauordnung.GartenhausGrenzen

/-- **Frage:** Mein Gartenhaus hat 11 m² Grundfläche (2,50 m hoch, freistehend). In welchen Ländern darf ich
    es im Hausgarten ohne Baubewilligung, Anzeige oder Mitteilung aufstellen?
    **Antwort:** Ja in Wien, Salzburg, Oberösterreich und Tirol (dort ist es frei), Nein in Niederösterreich
    (Baubewilligung); in der Steiermark, in Kärnten und im Burgenland genügt eine Mitteilung, in Vorarlberg
    eine Anzeige (`streifen_10_bis_12`, `grenze_steiermark`, `grenze_kaernten`, `grenze_burgenland`,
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
    **Antwort:** Nein (im Modell): Über 40 m² verlangt jedes der neun Länder die Baubewilligung (auch im
    vereinfachten Verfahren); im Burgenland weiß das Modell es nicht (`none`, nie „frei“)
    (`ueber_40_qm_immer_bewilligung`). -/
theorem frage_fuenfundvierzig_quadratmeter (land : Bundesland) :
    ∀ v, Bauordnung.verfahren land (haus (qm 45)) Lage.hausgarten = some v →
      v = .bewilligung ∨ v = .bewilligungVereinfacht :=
  ueber_40_qm_immer_bewilligung land (qm 45) (by decide)

/-- **Frage:** Gilt ein Gartenhaus mit 15 m² in Oberösterreich als frei?
    **Antwort:** Ja, bis einschließlich 15 m²; mit 15 m² und einem Quadratdezimeter ist es
    in Oberösterreich anzeigepflichtig (`grenze_oberoesterreich`). -/
theorem frage_oberoesterreich_15 :
    Bauordnung.verfahren .oberoesterreich (haus (qm 15)) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahren .oberoesterreich (haus (qm 15 + 1)) Lage.hausgarten = some .anzeige := by
  decide

end AustrianLawLean.Fragen.BauenGrenzen

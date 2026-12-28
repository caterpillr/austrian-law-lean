import AustrianLawLean.SbgCampG.Uebergang
import AustrianLawLean.SbgCampG.Bewilligung
import AustrianLawLean.SbgCampG.Betrieb
import AustrianLawLean.SbgCampG.Wohnmobil
import AustrianLawLean.VbgCampG.Errichtung
import AustrianLawLean.VbgCampG.Betrieb
import AustrianLawLean.TirCampG.Betrieb

/-!
# Fragen: Betrieb, Bewilligung und Übergang auf Campingplätzen in Salzburg, Vorarlberg und Tirol

Beispielfragen an die Module `SbgCampG`, `VbgCampG` und `TirCampG`. Die Antworten gelten im Modell (siehe Dateikopf der Module) und zum Stand 28. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzBetrieb

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Salzburg -/

open AustrianLawLean.SbgCampG.Uebergang in
/-- **Frage:** Ihr Wohnwagen stand am 1. Oktober 2022 schon auf einem Salzburger Campingplatz und entsprach damals dem Gesetz. Müssen Sie ihn jetzt an die Flächen- und Bauvorschriften von 2022 anpassen?
    **Antwort:** Nein, noch nicht. Sie haben zehn Jahre, bis zum 1. Oktober 2032. Ab dem 2. Oktober 2032 müssen die Vorschriften erfüllt sein. -/
theorem frage_salzburg_alter_wohnwagen :
    neueRegelnGelten ⟨2026, 12, 28⟩ .wohnwagen true .ja = some .nein ∧ neueRegelnGelten ⟨2032, 10, 2⟩ .wohnwagen true .ja = some .ja := by
  decide

open AustrianLawLean.SbgCampG.Uebergang in
/-- **Frage:** Ein Salzburger Campingplatz hatte am 1. Oktober 2022 schon auf 40 von 100 Stellplätzen Mobilheime. Darf der Betreiber ein weiteres aufstellen?
    **Antwort:** Nein. Die alte Überschreitung ist bis 2032 geduldet, aber nicht zu vergrößern. Die Zahl von 41 Mobilheimen wäre eine Erhöhung und strafbar. -/
theorem frage_salzburg_weiteres_mobilheim :
    anteil ⟨2026, 12, 28⟩ true 40 100 41 100 = some .erhoeht ∧ anteil ⟨2026, 12, 28⟩ true 40 100 40 100 = some .geduldet := by
  decide

open AustrianLawLean.SbgCampG.Betrieb in
/-- **Frage:** Dürfen Sie in Salzburg einem Gast eines Ihrer acht Stellplätze verkaufen?
    **Antwort:** Nein. Wer mehr als fünf eigene Stellplätze hat, darf an ihnen nur touristische Bestandrechte (Miete, Pacht) einräumen; ein Verkauf ist nichtig. -/
theorem frage_salzburg_verkauf :
    einraeumungZulaessig ⟨2026, 12, 28⟩ ⟨false, false, false, 8⟩ = some false ∧ nichtig ⟨2026, 12, 28⟩ ⟨false, false, false, 8⟩ = some .ja := by
  decide

open AustrianLawLean.SbgCampG.Bewilligung in
/-- **Frage:** Ihr Grundstück liegt genau 50 Meter von der Grenze eines geplanten Salzburger Campingplatzes. Sind Sie im Bewilligungsverfahren Partei?
    **Antwort:** Ja, „bis 50 m“ schließt 50 Meter ein, allerdings nur zum Schutz vor unzumutbaren Beeinträchtigungen. -/
theorem frage_salzburg_partei :
    istPartei ⟨2026, 12, 28⟩ .nachbareigentuemer 5000 = some true := by
  decide

open AustrianLawLean.SbgCampG.Wohnmobil in
/-- **Frage:** Brauchen Sie in Salzburg für einen Platz mit zehn Stellplätzen nur für Wohnmobile mit festen Abwassertanks eine Campingplatzbewilligung?
    **Antwort:** Nein, wenn der Platz bereits befestigte Flächen außerhalb geschützter Gebiete nutzt, die Wohnmobile feste Abwassertanks oder Kassettentoiletten haben und er sonst ein Campingplatz ist (unter anderem länger als eine Woche für mindestens zehn Gäste): Dann ist er ein Wohnmobil-Campingplatz, für den die Bewilligungspflicht nicht gilt. Die Aufnahme des Betriebs ist aber anzuzeigen. -/
theorem frage_salzburg_wohnmobil_bewilligung :
    istWohnmobilPlatz ⟨2026, 12, 28⟩ ⟨true, false, true, 10⟩ .ja = some .ja ∧ anzuwenden ⟨2026, 12, 28⟩ .par3 = some false := by
  decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgCampG.Errichtung in
/-- **Frage:** Dürfen Sie in Vorarlberg als Gast Ihr eigenes Mobilheim auf einen Standplatz stellen?
    **Antwort:** Nein. Mobilheime dürfen nur vom Inhaber des Campingplatzes aufgestellt und nur an ständig wechselnde Gäste überlassen werden. -/
theorem frage_vbg_eigenes_mobilheim :
    unterkunftZulaessig ⟨2026, 12, 28⟩ .mobilheimOderBungalow false true .ja = some .nein := by
  decide

open AustrianLawLean.VbgCampG.Errichtung in
/-- **Frage:** Ihr Vorarlberger Campingplatz entspricht der Bewilligung, aber die Platzordnung fehlt noch. Dürfen Sie aufsperren?
    **Antwort:** Nein. Der Betrieb darf erst beginnen, wenn auch eine Platzordnung vorliegt. -/
theorem frage_vbg_ohne_platzordnung :
    betriebDarfBeginnen ⟨2026, 12, 28⟩ .ja false true = some .nein := by
  decide

open AustrianLawLean.VbgCampG.Betrieb in
/-- **Frage:** Kann die Behörde in Vorarlberg nachträglich eine teure Auflage vorschreiben, die nur vor Lärm schützt und für Sie wirtschaftlich nicht zumutbar ist?
    **Antwort:** Nein. Unzumutbare Auflagen sind nur möglich, wenn sie eine Gefahr für Leben oder Gesundheit vermeiden. Für Plätze, die dem Gewerberecht unterliegen, gilt die Bestimmung über zusätzliche Auflagen gar nicht. -/
theorem frage_vbg_auflage :
    auflageFestzusetzen ⟨2026, 12, 28⟩ false .ja .nein .nein = some .nein ∧ auflageFestzusetzen ⟨2026, 12, 28⟩ true .ja .nein .nein = some .nein := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirCampG.Betrieb in
/-- **Frage:** Dürfen Sie in Tirol auf Ihrem Standplatz eine Terrasse auf Betonfundament bauen?
    **Antwort:** Nein, feste Anbauten und Terrassen dürfen keine dauerhaften Fundamente haben. -/
theorem frage_tirol_fundament :
    errichtungZulaessig ⟨2026, 12, 28⟩ .festerAnbau false true .ja = some .nein := by
  decide

open AustrianLawLean.TirCampG.Betrieb in
/-- **Frage:** Dürfen Organe der Behörde Ihren Tiroler Campingplatz nachts außerhalb der Betriebszeiten betreten, um Kontrollen zu machen?
    **Antwort:** Nein, außerhalb der Betriebszeiten nur bei Gefahr im Verzug. -/
theorem frage_tirol_nachts :
    zutrittZulaessig false true .ja .nein = .nein := by
  decide

end AustrianLawLean.Fragen.CampingplatzBetrieb

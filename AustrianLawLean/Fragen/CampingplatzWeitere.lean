import AustrianLawLean.TirCampG.Begriff
import AustrianLawLean.TirCampG.Bewilligung
import AustrianLawLean.VbgCampG.Begriff
import AustrianLawLean.VbgCampG.Bewilligung
import AustrianLawLean.BgldCampG.Begriff
import AustrianLawLean.BgldCampG.Bewilligung

/-!
# Fragen: Campingplatzgesetze Tirol, Vorarlberg und Burgenland

Beispielfragen an die Module `TirCampG`, `VbgCampG` und `BgldCampG`. Die Antworten gelten im Modell (siehe Dateikopf der Module): Eingaben sind Tatsachen, die der Fragende kennt; die Lesarten stehen in den Befunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzWeitere

/-! ## Tirol -/

open AustrianLawLean.TirCampG.Begriff in
/-- **Frage:** Ich habe einen Gast, der 50 Tage bei mir steht; dazwischen war er 10 Tage weg. Gilt er in Tirol als wechselnder Gast, wenn ich nur die Tage zähle, die nicht als Unterbrechung gelten? (Die Unterbrechung ist 10 Tage lang, also nicht länger als zwei Wochen.)
    **Antwort:** Ja, er gilt als wechselnder Gast: 50 − 10 = 40 Tage, und 40 Tage sind nicht mehr als sechs Wochen (42 Tage). Das setzt die Lesart voraus, dass eine Unterbrechung von höchstens 14 Tagen nicht zählt. -/
theorem frage_tirol_wechselnd : wechselnderGast (50 - 10) = true := by decide

open AustrianLawLean.TirCampG.Bewilligung in
/-- **Frage:** Mein Campingplatz in Tirol hat 100 m² Standplatzfläche insgesamt. Darf ich 20 m² davon mit Mobilheimen belegen, oder sind 21 m² schon zu viel?
    **Antwort:** Ja, 20 m² sind zulässig (genau ein Fünftel), 21 m² sind es nicht. Die Grenze gilt für neue Plätze; für Mobilheime auf älteren Plätzen gilt eine Übergangsregel, die hier nicht gerechnet ist. -/
theorem frage_tirol_mobilheime : mobilheimFlaecheOk 20 100 = true ∧ mobilheimFlaecheOk 21 100 = false := by decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgCampG.Begriff in
/-- **Frage:** Ich stelle auf einer Wiese von 400 m² drei Wochen lang Zelte für Gäste auf. Ist das in Vorarlberg ein Campingplatz im Sinn des Gesetzes?
    **Antwort:** Nein. Eine Fläche ist erst über 400 m² ein Campingplatz; 400 m² genau sind es nicht. Bei 401 m² und drei Wochen wäre es einer (`flaeche_grenze`). -/
theorem frage_vbg_flaeche : campingplatz 400 21 false = false := by decide

open AustrianLawLean.VbgCampG.Bewilligung in
/-- **Frage:** Auf meinem Vorarlberger Campingplatz mit zehn Standplätzen möchte ich sechs Mobilheime aufstellen. Ist das erlaubt?
    **Antwort:** Nein. Höchstens die Hälfte der Standplätze darf mit Mobilheimen oder Bungalows belegt sein, also fünf von zehn (`mobilheim_anteil_grenze`). Eine Verordnung der Gemeindevertretung kann nur den Anteil der Dauerstandplätze anheben (bis 80 %), nicht den der Mobilheime. -/
theorem frage_vbg_mobilheime : mobilheimAnteilOk 6 10 = false := by decide

/-! ## Burgenland -/

open AustrianLawLean.BgldCampG.Begriff in
/-- **Frage:** Ich richte ab 2027 einen Platz mit sechs Standplätzen ein, der an acht Tagen im Jahr vermietet wird, für keine zehn Personen. Ist das ein Campingplatz im Sinn des burgenländischen Gesetzes?
    **Antwort:** Ja, ab 1. Jänner 2027: sechs Standplätze genügen dann. Bis 31. Dezember 2026 wäre es kein Campingplatz gewesen, weil nur die Personenzahl zählte (`fassung_unterschied`). -/
theorem frage_bgld_standplaetze : campingplatzAb2027 0 6 8 = true ∧ campingplatzBis2026 0 8 = false := by decide

open AustrianLawLean.BgldCampG.Bewilligung in
/-- **Frage:** Meine Bewilligung im Burgenland ist im März 2022 rechtskräftig geworden. Fertig bin ich im September 2027. Erlischt die Bewilligung?
    **Antwort:** Ja, sie erlischt: Die Frist endet fünf Jahre nach Rechtskraft, am 1. März 2027; die Fertigstellung am 1. September 2027 kommt zu spät. Eine Verschiebung nach § 903 ABGB ist nicht gerechnet. -/
theorem frage_bgld_erloeschen :
    AustrianLawLean.BgldCampG.Bewilligung.erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 9, 1⟩ = false := by decide

open AustrianLawLean.BgldCampG.Bewilligung in
/-- **Frage:** Ein Mobilheim steht 50 cm von der Grenze der Pachtparzelle und 300 cm vom nächsten Mobilheim. Ist der Abstand nach dem burgenländischen Gesetz zulässig?
    **Antwort:** Offen. Nach dem Wortlaut („entweder … oder“) ja, nach der Gegenlesart (‚beide Entfernungen‘) nein. Ob der Text die Gegenlesart meint, ist nicht entschieden; das Modell gibt beide Lesarten an (`lesarten_verschieden`). -/
theorem frage_bgld_abstand : abstandOk .wortlaut 50 300 = true ∧ abstandOk .beide 50 300 = false := by decide

end AustrianLawLean.Fragen.CampingplatzWeitere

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
/-- **Frage:** Ein Gast steht 50 Tage auf meinem Tiroler Campingplatz, davon war er 10 Tage weg. Gilt er als wechselnder Gast?
    **Antwort:** Offen. Werden die 10 Tage abgezogen, sind es 40 Tage und damit nicht mehr als sechs Wochen (42 Tage). Läuft der Aufenthalt dagegen durch, sind es 50 Tage und er ist nicht wechselnd. § 2 lit f sagt nur, dass Unterbrechungen bis zu zwei Wochen „unberücksichtigt bleiben“; welche der beiden Rechnungen das meint, ist nicht entschieden. -/
theorem frage_tirol_wechselnd : wechselnderGast (50 - 10) = true ∧ wechselnderGast 50 = false := by decide

open AustrianLawLean.TirCampG.Bewilligung in
/-- **Frage:** Mein neuer Campingplatz in Tirol hat 100 m² Standplatzfläche insgesamt. Darf ich 20 m² davon mit Mobilheimen belegen, oder sind 21 m² schon zu viel?
    **Antwort:** 20 m² sind zulässig (genau ein Fünftel), 21 m² nicht. Jedes Mobilheim darf allein höchstens 45 m² und mit Terrassen, Vordächern und Ähnlichem insgesamt höchstens 60 m² überdecken. Nächster Schritt: das Mobilheim vor dem Aufstellen schriftlich bei der Behörde anzeigen (§ 4). Sie hat vier Monate Zeit; vorher darf nicht gebaut werden, außer die Behörde stimmt vorzeitig zu. -/
theorem frage_tirol_mobilheime :
    mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .weitere 20 100 = some true ∧
      mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .weitere 21 100 = some false ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 45 60 = some true := by decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgCampG.Begriff in
/-- **Frage:** Ich stelle auf einer Wiese von 400 m² drei Wochen lang Zelte für Gäste auf. Ist das in Vorarlberg ein Campingplatz im Sinn des Gesetzes?
    **Antwort:** Nein. Ein Campingplatz braucht mehr als 400 m². Bei 401 m² und drei Wochen wäre es einer; dann wäre vor dem Errichten eine Bewilligung bei der Behörde zu beantragen, und die Fläche muss im Flächenwidmungsplan dafür gewidmet sein. -/
theorem frage_vbg_flaeche : campingplatz 400 21 false = false ∧ campingplatz 401 21 false = true := by decide

open AustrianLawLean.VbgCampG.Bewilligung in
/-- **Frage:** Auf meinem Vorarlberger Campingplatz mit zehn Standplätzen möchte ich sechs Mobilheime aufstellen. Ist das erlaubt?
    **Antwort:** Nein. Seit 11. Juli 2026 darf höchstens die Hälfte der Standplätze mit Mobilheimen oder Bungalows belegt sein, also fünf von zehn (davor 30 %). Eine Verordnung der Gemeindevertretung kann nur den Anteil der Dauerstandplätze anheben, nicht den der Mobilheime. Auch für fünf braucht es vorher eine Bewilligung der Behörde. -/
theorem frage_vbg_mobilheime :
    mobilheimAnteilOk ⟨2026, 12, 23⟩ 6 10 = some false ∧ mobilheimAnteilOk ⟨2026, 12, 23⟩ 5 10 = some true := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldCampG.Begriff in
/-- **Frage:** Ich richte 2027 einen Platz mit sechs Standplätzen für Zelte und Wohnwagen ein, der an acht Tagen im Jahr vermietet wird, für keine zehn Personen und nur an Gäste, die höchstens eine Woche bleiben. Ist das ein Campingplatz im Sinn des burgenländischen Gesetzes?
    **Antwort:** Offen. Ab 1. Jänner 2027 genügen sechs Standplätze für den Campingplatz, der eine Bewilligung braucht. Zugleich passt ein solcher Platz zum Mikrocampingplatz (höchstens zehn Personen), den man nur der Gemeinde anzeigt, und das Gesetz sagt nicht, was vorgeht. Nächster Schritt: vor der Inbetriebnahme bei Gemeinde oder Bezirksverwaltungsbehörde klären, welches Verfahren gilt. -/
theorem frage_bgld_standplaetze :
    campingplatzAb2027 ⟨2027, 6, 1⟩ 9 6 8 false (some true) = .offen := by decide

open AustrianLawLean.BgldCampG.Bewilligung in
/-- **Frage:** Meine Bewilligung im Burgenland ist am 1. März 2022 rechtskräftig geworden. Fertig bin ich im September 2027. Erlischt die Bewilligung?
    **Antwort:** Ja. Die Frist endet fünf Jahre nach Rechtskraft, am 1. März 2027; am 1. September 2027 ist es auch bei einer Verschiebung auf den nächsten Werktag zu spät. Eine Verlängerung sieht § 8 nicht vor; dann wäre eine neue Bewilligung zu beantragen. -/
theorem frage_bgld_erloeschen :
    erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 9, 1⟩ none AustrianLawLean.Grundlagen.Fristende.argKalender = .nein := by
  decide +kernel

open AustrianLawLean.BgldCampG.Bewilligung in
/-- **Frage:** Auf einem Mobilheimplatz (mehr als fünf Mobilheime) steht ein 2020 aufgestelltes Mobilheim 50 cm von der Grenze der Pachtparzelle und 300 cm vom nächsten Mobilheim. Ist der Abstand nach dem burgenländischen Gesetz zulässig?
    **Antwort:** Ja. § 23 Abs 2 verlangt „entweder“ einen Meter zur Grenze „oder“ zwei Meter zum nächsten Mobilheim; die zweite Entfernung ist eingehalten (vorausgesetzt, der Aufstellplan sieht keine größeren Abstände vor). Für vor dem 17. Juli 2018 aufgestellte Mobilheime gibt das Modell keine Antwort. -/
theorem frage_bgld_abstand : abstandOk ⟨2020, 5, 1⟩ 50 300 = some true := by decide

end AustrianLawLean.Fragen.CampingplatzWeitere

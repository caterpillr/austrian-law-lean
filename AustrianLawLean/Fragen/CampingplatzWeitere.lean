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
    **Antwort:** Ja, 20 m² sind zulässig (genau ein Fünftel), 21 m² sind es nicht. Standen beim Inkrafttreten der Novelle LGBl. Nr. 48/2021 schon auf mehr als einem Fünftel rechtmäßig Mobilheime, dürfen diese nach § 17 Abs 4 zwanzig Jahre bleiben, weitere aber nicht errichtet werden. -/
theorem frage_tirol_mobilheime : mobilheimFlaecheOk false false 20 100 = true ∧ mobilheimFlaecheOk false false 21 100 = false := by decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgCampG.Begriff in
/-- **Frage:** Ich stelle auf einer Wiese von 400 m² drei Wochen lang Zelte für Gäste auf. Ist das in Vorarlberg ein Campingplatz im Sinn des Gesetzes?
    **Antwort:** Nein. Eine Fläche ist erst über 400 m² ein Campingplatz; 400 m² genau sind es nicht. Bei 401 m² und drei Wochen wäre es einer. -/
theorem frage_vbg_flaeche : campingplatz 400 21 false = false := by decide

open AustrianLawLean.VbgCampG.Bewilligung in
/-- **Frage:** Auf meinem Vorarlberger Campingplatz mit zehn Standplätzen möchte ich sechs Mobilheime aufstellen. Ist das erlaubt?
    **Antwort:** Nein. Höchstens die Hälfte der Standplätze darf mit Mobilheimen oder Bungalows belegt sein, also fünf von zehn (`mobilheim_anteil_grenze`). Eine Verordnung der Gemeindevertretung kann nur den Anteil der Dauerstandplätze anheben (bis 80 %), nicht den der Mobilheime. -/
theorem frage_vbg_mobilheime : mobilheimAnteilOk 6 10 = false := by decide

/-! ## Burgenland -/

open AustrianLawLean.BgldCampG.Begriff in
/-- **Frage:** Ich richte ab 2027 einen Platz mit sechs Standplätzen für Zelte und Wohnwagen ein, der an acht Tagen im Jahr vermietet wird, für keine zehn Personen. Ist das ein Campingplatz im Sinn des burgenländischen Gesetzes?
    **Antwort:** Ja, ab 1. Jänner 2027: sechs Standplätze genügen dann. Bis 31. Dezember 2026 wäre es kein Campingplatz gewesen, weil nur die Personenzahl zählte (`fassung_unterschied`). Ob ein solcher Platz bei einer Verweildauer von höchstens einer Woche zugleich ein Mikrocampingplatz (§ 1 Abs 4, nur Anzeige) sein kann, rechnet das Modell nicht. -/
theorem frage_bgld_standplaetze : campingplatzAb2027 0 6 8 false = true ∧ campingplatzBis2026 0 8 false = false := by decide

open AustrianLawLean.BgldCampG.Bewilligung in
/-- **Frage:** Meine Bewilligung im Burgenland ist am 1. März 2022 rechtskräftig geworden. Fertig bin ich im September 2027. Erlischt die Bewilligung?
    **Antwort:** Ja, sie erlischt: Die Frist endet fünf Jahre nach Rechtskraft, am 1. März 2027; die Fertigstellung am 1. September 2027 kommt auch bei einer Verschiebung auf den nächsten Werktag zu spät. -/
theorem frage_bgld_erloeschen :
    AustrianLawLean.BgldCampG.Bewilligung.erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein := by decide +kernel

open AustrianLawLean.BgldCampG.Bewilligung in
/-- **Frage:** Auf einem Mobilheimplatz (mehr als fünf Mobilheime) steht ein nach dem Inkrafttreten von LGBl. Nr. 38/2018 aufgestelltes Mobilheim 50 cm von der Grenze der Pachtparzelle und 300 cm vom nächsten Mobilheim. Ist der Abstand nach dem burgenländischen Gesetz zulässig?
    **Antwort:** Ja. § 23 Abs 2 verlangt „entweder“ einen Meter zur Grenze „oder“ zwei Meter zum nächsten Mobilheim; die zweite Entfernung ist eingehalten (vorausgesetzt, der Aufstellplan sieht keine größeren Abstände vor). -/
theorem frage_bgld_abstand : abstandOk false 50 300 = some true := by decide

end AustrianLawLean.Fragen.CampingplatzWeitere

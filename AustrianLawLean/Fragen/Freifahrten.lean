import AustrianLawLean.FLAG.Freifahrten
import AustrianLawLean.FLAG.Lehrlingsfahrtenbeihilfe
import AustrianLawLean.FLAG.Schulbuecher
import AustrianLawLean.FLAG.Haerteausgleich
import AustrianLawLean.FLAG.BeitragsAusnahmen

/-!
# Fragen: Freifahrt, Fahrtenbeihilfe, Schulbücher, Familienhärteausgleich und Dienstgeberbeitrag

Beispielfragen an die Module zu §§ 30f bis 30p, 31 bis 31h, 38a und 41 FLAG 1967. Die Antworten gelten im Modell (siehe
Dateiköpfe) für die Fassung, die ab 1. September 2026 gilt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Freifahrten

open AustrianLawLean.FLAG

/-- **Frage:** Mein Kind ist 16 und ich bekomme keine Familienbeihilfe für sie oder ihn. Gibt es trotzdem die Schülerfreifahrt?
    **Antwort:** Ja, wenn das Kind die österreichische, eine EWR- oder die Schweizer Staatsbürgerschaft hat (§ 30f Abs 2 FLAG
    verlangt die Familienbeihilfe nur bei Volljährigen). Annahmen: ordentlicher Schüler unter 24 an einer mittleren oder höheren
    Schule, Schulbestätigung, Antrag der Eltern, keine andere Gratisfahrt auf der Strecke, Schuljahr ab 2026/27. -/
theorem frage_ohne_familienbeihilfe :
    Freifahrten.schueler ⟨2026, 9, 7⟩ Freifahrten.musterSchueler = .erfuellt := by decide

/-- **Frage:** Mein Lehrling-Kind ist 17 und wir bekommen keine Familienbeihilfe mehr. Gilt die Lehrlingsfreifahrt?
    **Antwort:** Nein. Bei Lehrlingen verlangt § 30j Abs 2 FLAG die Familienbeihilfe auch bei Minderjährigen. -/
theorem frage_lehrling_ohne_beihilfe :
    Freifahrten.lehrling ⟨2026, 10, 1⟩ { Freifahrten.musterLehrling with familienbeihilfe := false } =
      .ausgeschlossen .keineFamilienbeihilfe := by decide

/-- **Frage:** Kostet der Freifahrtausweis im Schuljahr etwas?
    **Antwort:** Ja, 29,60 € Eigenanteil je Schuljahr ab 2026/27 (§ 30f Abs 1 FLAG; davor 19,60 €). -/
theorem frage_eigenanteil :
    Freifahrten.eigenanteilCent ⟨2026, 9, 1⟩ 0 = some 2960 := by decide

/-- **Frage:** Meine Lehrstelle ist 8 km entfernt, ein Stück des Weges kann ich gratis fahren. Bekomme ich Fahrtenbeihilfe für
    den Rest?
    **Antwort:** Nein. § 30m Abs 5 FLAG schließt den Anspruch schon aus, wenn die Gratisfahrt nur auf einem Teil des Weges
    möglich ist. -/
theorem frage_teilstrecke :
    Lehrlingsfahrtenbeihilfe.anspruch { Lehrlingsfahrtenbeihilfe.musterLage with freiAufTeil := true } = false := by decide

/-- **Frage:** Ich fahre als Lehrling dreimal pro Woche 12 km zur Arbeit und habe keine Freifahrt. Wie viel gibt es?
    **Antwort:** Ja, 36 € im Monat, höchstens neun Monate im Jahr (§§ 30n Abs 1, 30o Abs 2 FLAG, ab 2026), zusammen 324 €.
    Annahmen: Familienbeihilfe wird gewährt, kein Verbundfahrausweis möglich. -/
theorem frage_lehrling_12km :
    Lehrlingsfahrtenbeihilfe.pauschbetragCent ⟨2026, 9, 1⟩ 12000 3 = some 3600 ∧
    Lehrlingsfahrtenbeihilfe.monateHoechstens false * 3600 = 32400 := by decide

/-- **Frage:** Mein Kind hat ein Schulbuch verloren. Bekommt es ein neues gratis?
    **Antwort:** Nein. § 31a Abs 3 FLAG gibt keinen Anspruch auf Ersatz verlorener oder unbrauchbarer Bücher. -/
theorem frage_verlorenes_buch : Schulbuecher.buchNochmals false true = false := by decide

/-- **Frage:** Unsere Privatschule hat das Öffentlichkeitsrecht erstmals beantragt. Gibt es Gratisschulbücher?
    **Antwort:** Ja. § 31 Abs 3 FLAG behandelt sie so, als wäre es schon verliehen. Annahmen: Schulart erfasst, Schule im
    Inland, ordentlicher Schüler. -/
theorem frage_privatschule :
    Schulbuecher.oeffentlichkeit false false true false false false = true ∧
    Schulbuecher.anspruch ⟨2026, 9, 1⟩ .regelschule ⟨0, 0, 0, 0⟩ true true true false = some true := by decide

/-- **Frage:** Wir sind nach einem Brand unverschuldet in Not. Haben wir Anspruch auf Geld aus dem Familienhärteausgleich?
    **Antwort:** Nein, einen Rechtsanspruch gibt es nicht (§ 38a Abs 4 FLAG); gewährt werden kann eine Zuwendung. -/
theorem frage_haerteausgleich :
    Haerteausgleich.pruefen ⟨2026, 12, 26⟩ Haerteausgleich.musterFall = some .gewaehrungMoeglich := by decide

/-- **Frage:** Unsere Firma hat zwei Angestellte mit je 1 000 € im Monat. Wird die Beitragsgrundlage beim Dienstgeberbeitrag um
    1 095 € verringert?
    **Antwort:** Nein. Die Freigrenze von 1 460 € misst die Summe aller Arbeitslöhne des Monats (§ 41 Abs 3 und 4 FLAG); 2 000 €
    liegen darüber. Der Beitrag 2026 ist 74 €. -/
theorem frage_zwei_angestellte :
    BeitragsAusnahmen.beitragCent 2026 [⟨[(.lohn, 100000)], false, false⟩, ⟨[(.lohn, 100000)], false, false⟩] .nein =
      some 7400 := by decide

end AustrianLawLean.Fragen.Freifahrten

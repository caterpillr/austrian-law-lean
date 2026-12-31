import AustrianLawLean.OoeBauTG.Begriffe
import AustrianLawLean.OoeBauTG.Barrierefreiheit
import AustrianLawLean.OoeBauTG.Stellplaetze
import AustrianLawLean.OoeBauTG.Hochwasser
import AustrianLawLean.OoeBauTG.Einfriedung
import AustrianLawLean.OoeBauTG.Strafen

/-!
# Fragen: Bauen in Oberösterreich (Zäune, Nebengebäude, Stellplätze, Hochwasser, Barrierefreiheit, Bauprodukte)

Beispielfragen an die Module zum Oberösterreichischen Bautechnikgesetz 2013. Die Antworten gelten im Modell (siehe Dateikopf der Module)
für die dort genannten Fassungen und setzen die genannten Tatsachen voraus. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BautechnikOoe

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.OoeBauTG.Einfriedung in
/-- **Frage:** Sie möchten in Oberösterreich einen Sichtschutzzaun mit 2,30 m Höhe aufstellen. Ist das erlaubt?
    **Antwort:** Nein, für den Sichtschutz allein darf eine Einfriedung nicht höher als 2 m sein (§ 49 Abs 2 des Oö. Bautechnikgesetzes
    2013). Das gilt, wenn der Zweck die Höhe nicht auch aus anderen Gründen erfordert und weder der Bebauungsplan noch eine andere
    Vorschrift ein anderes Maß festlegt. Bei Änderungen an einer schon am 1. Juli 2013 bestehenden Anlage kann die Baubehörde im
    Einzelfall eine Ausnahme zulassen (§ 53 Abs 3). -/
theorem frage_ooe_sichtschutzzaun :
    hoehe ⟨2026, 6, 1⟩ { muster with hoeheCm := 230, sichtschutz := true } = .zuHoch := by decide

open AustrianLawLean.OoeBauTG.Stellplaetze in
/-- **Frage:** Ihr Grundstück in Oberösterreich hat 800 m² und Ihr Wohnhaus steht darauf. Dürfen Sie Nebengebäude mit zusammen 90 m²
    bebauen?
    **Antwort:** Nein, die Nebengebäude dürfen höchstens 10 % der Grundstücksfläche bedecken, hier also 80 m² (§ 42 des Oö.
    Bautechnikgesetzes 2013). Garagen für die nötigen Stellplätze zählen nicht mit, und der Bebauungsplan kann etwas anderes festlegen. Bei Änderungen am Altbestand kann die Baubehörde Ausnahmen zulassen
    (§ 53 Abs 3). -/
theorem frage_ooe_nebengebaeude :
    nebengebaeudeImMass ⟨2026, 6, 1⟩ false 800 90 true = some false := by decide

open AustrianLawLean.OoeBauTG.Stellplaetze in
/-- **Frage:** Ein neues Haus in Oberösterreich bekommt 35 Stellplätze in der Tiefgarage. Reicht ein barrierefreier Stellplatz?
    **Antwort:** Nein, es braucht mindestens zwei, nämlich für je begonnene 30 Stellplätze einen (§ 43 Abs 9 des Oö. Bautechnikgesetzes 2013). Ausnahmen gibt es nur für vorübergehende Bauten und Änderungen am Altbestand (§ 53). -/
theorem frage_ooe_barrierefreie_stellplaetze :
    barrierefreieMindestens true 0 35 = 2 := by decide

open AustrianLawLean.OoeBauTG.Hochwasser in
/-- **Frage:** Sie bauen in Oberösterreich im Hochwassergebiet eine Gartenhütte mit 30 m² ohne Tiere und Gefahrstoffe. Muss sie
    hochwassergeschützt sein?
    **Antwort:** Nein, Nebengebäude bis 35 m² sind ausgenommen, wenn sie nicht zur Tierhaltung oder zum Lagern wassergefährdender Stoffe
    dienen (§ 47 Abs 2 des Oö. Bautechnikgesetzes 2013). Andere Vorschriften, etwa im Wasserrecht, bleiben zu prüfen. -/
theorem frage_ooe_gartenhuette_hochwasser :
    pflicht ⟨2026, 6, 1⟩ .hochwasserOderGefahrenzone { musterSchuppen with bebauteQm := 30 } = .keine := by decide

open AustrianLawLean.OoeBauTG.Hochwasser in
/-- **Frage:** Ihr neues Wohnzimmer in Oberösterreich liegt im 100-jährlichen Hochwasserabflussbereich 30 cm über dem
    Hochwasserniveau. Genügt das?
    **Antwort:** Nein, die Fußbodenoberkante von Wohnräumen muss mindestens 50 cm darüber liegen (§ 47 Abs 4 Z 4 des Oö.
    Bautechnikgesetzes 2013). Anderes gilt hinter technischem Hochwasserschutz (§ 47 Abs 5 und 6), und bei Änderungen am Altbestand
    kann die Baubehörde Ausnahmen zulassen (§ 53 Abs 3). -/
theorem frage_ooe_wohnzimmer_hochwasser :
    fussbodenNachAbs1 ⟨2026, 6, 1⟩ 30 = .mangel := by decide

open AustrianLawLean.OoeBauTG.Barrierefreiheit in
/-- **Frage:** Muss ein neues Gasthaus in Oberösterreich mit 26 Verabreichungsplätzen für Gäste barrierefrei sein?
    **Antwort:** Ja, Gastgewerbebetriebe mit mehr als 25 Verabreichungsplätzen müssen die für Gäste bestimmten Teile barrierefrei
    ausführen (§ 31 Abs 1 Z 8 des Oö. Bautechnikgesetzes 2013). Ausnahmen gibt es nur für vorübergehende Bauten und Änderungen am Altbestand (§ 53). -/
theorem frage_ooe_gasthaus_barrierefrei :
    erfasstNachAbs1 (.gastgewerbe 26) = true := by decide

open AustrianLawLean.OoeBauTG.Stellplaetze in
/-- **Frage:** Sie bauen in Oberösterreich ein Wohnhaus mit drei Wohnungen neu. Müssen Sie einen Kinderspielplatz anlegen?
    **Antwort:** Nein, die Gemeinschaftsanlagen wie der Spielplatz sind erst ab mehr als drei Wohnungen verpflichtend (§ 46 Abs 1 des
    Oö. Bautechnikgesetzes 2013). Der Bebauungsplan oder andere Vorschriften sind davon nicht erfasst. -/
theorem frage_ooe_spielplatz_drei_wohnungen :
    gemeinschaftsanlagen ⟨2026, 6, 1⟩ true 3 false false false ⟨false, false, false⟩ = some ⟨false, false, false⟩ := by decide

open AustrianLawLean.OoeBauTG.Begriffe in
/-- **Frage:** Ihr Betrieb in Oberösterreich arbeitet nur werktags von 6 bis 19 Uhr und hat zehn Stellplätze. Zählen die Immissionen
    dieser Plätze als schädliche Umwelteinwirkungen?
    **Antwort:** Nein, bis zu zehn Stellplätze solcher Betriebe nimmt das Gesetz aus (§ 2 Z 22 lit b des Oö. Bautechnikgesetzes 2013). Die
    Ausnahme gilt seit 28. November 2025. -/
theorem frage_ooe_betriebsstellplaetze :
    schaedlicheImmissionen ⟨2026, 6, 1⟩ (.betrieb true) 10 = .nein := by decide

open AustrianLawLean.OoeBauTG.Strafen in
/-- **Frage:** Jemand stellt in Oberösterreich seit September 2026 ein Bauprodukt ohne die nötige CE-Kennzeichnung auf dem Markt bereit.
    Kann die Strafe auch unter 2.500 Euro liegen, wenn keine besonderen Umstände vorliegen?
    **Antwort:** Nein, die Geldstrafe beträgt mindestens 2.500 und höchstens 50.000 Euro, ersatzweise bis zu sechs Wochen Haft (§ 85 Abs 1
    Z 6 und Abs 3 des Oö. Bautechnikgesetzes 2013). Die Behörde kann die Mindeststrafe unter besonderen Umständen unterschreiten. -/
theorem frage_ooe_ce_kennzeichen :
    rahmen ⟨2026, 9, 15⟩ (.z 6) = some ⟨250000, 5000000, some 6⟩ := by decide

end AustrianLawLean.Fragen.BautechnikOoe

import AustrianLawLean.StVO.FahrzeugUndLadung
import AustrianLawLean.StVO.Fussverkehr
import AustrianLawLean.StVO.Leiteinrichtungen
import AustrianLawLean.StVO.Radverkehr
import AustrianLawLean.StVO.Sportveranstaltung
import AustrianLawLean.StVO.Tiere
import AustrianLawLean.StVO.Verkehrszonen

/-!
# Fragen: Radfahren, E-Scooter, zu Fuß gehen, Ladung und Tiere

Beispielfragen zu den §§ 55 bis 81 StVO. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RadUndFuss

open AustrianLawLean.Grundlagen.Wertung.Wertung

open StVO.Radverkehr in
/-- **Frage:** Müssen Sie mit dem Fahrrad den Radweg benützen? **Antwort:** Ja, mit einem gewöhnlichen Fahrrad, wenn Sie ihn in Ihre Richtung befahren dürfen und er gefahrlos benützbar ist. Zeigt ein Verkehrszeichen in Österreich an, dass er freigestellt ist, dürfen Sie wählen. Mit Anhänger, mit einem mehrspurigen Lastenrad oder beim Training mit dem Rennrad müssen Sie ihn nicht benützen; Anhänger und mehrspurige Räder über 100 cm Breite dürfen es auch nicht. -/
theorem frage_radweg_pflicht :
    mussRadfahranlage (.einspurig 110) ja ja false = ja ∧ mussRadfahranlage (.einspurig 110) nein ja false = nein ∧ mussRadfahranlage (.einspurig 110) ja nein false = nein ∧ mussRadfahranlage (.einspurig 110) ja ja true = nein ∧
    mussRadfahranlage (.mitAnhaenger 80) ja ja false = nein ∧ mussRadfahranlage (.mehrspurig 90) ja ja false = nein ∧ mussRadfahranlage .rennradTraining ja ja false = nein ∧
    darfRadfahranlage (.mehrspurig 100) ja = ja ∧ darfRadfahranlage (.mehrspurig 101) ja = nein ∧ darfRadfahranlage (.mitAnhaenger 101) ja = nein := by decide

open StVO.Radverkehr in
/-- **Frage:** Dürfen Sie beim Radfahren telefonieren? **Antwort:** Ja, in Österreich aber nur mit einer Freisprecheinrichtung. Mit dem Handy in der Hand ist es verboten. Für den E-Scooter verweist das Gesetz auf dieselbe Regel. -/
theorem frage_rad_telefonieren : (Verhalten.telefonieren true).verboten = nein ∧ (Verhalten.telefonieren false).verboten = ja := by decide

open StVO.Radverkehr in
/-- **Frage:** Dürfen Sie zu zweit auf einem E-Scooter fahren? **Antwort:** Nein, das ist in Österreich verboten, auch mit einem Kind. Auch einen Anhänger dürfen Sie nicht ziehen und keine Tasche an den Lenker hängen. -/
theorem frage_roller_zu_zweit :
    Rollerverhalten.zweitePerson.verboten = ja ∧ Rollerverhalten.anhaenger.verboten = ja ∧ Rollerverhalten.tascheAmLenkgriff.verboten = ja := by decide

open StVO.Radverkehr in
/-- **Frage:** Dürfen Sie mit dem Fahrrad neben Ihrem achtjährigen Kind fahren? **Antwort:** Ja, wenn Sie mindestens 16 sind und keine Schienen in der Straße liegen. Sie müssen dabei in Österreich den äußerst rechten Fahrstreifen benützen und dürfen Linienbusse nicht behindern. Ab dem 12. Geburtstag des Kindes gelten die allgemeinen Regeln für das Nebeneinanderfahren. -/
theorem frage_rad_neben_kind :
    nebenKind 8 40 false = true ∧ nebenKind 8 15 false = false ∧ nebenKind 8 40 true = false ∧ nebenKind 12 40 false = false ∧
    nebeneinanderRichtig { tempo30 with ort := .fahrbahn 50 } false 2 (nebenKind 8 40 false) true nein = ja ∧ nebeneinanderRichtig { tempo30 with ort := .fahrbahn 50 } false 2 (nebenKind 8 40 false) false nein = nein ∧
    nebeneinanderRichtig { tempo30 with ort := .fahrbahn 50 } false 2 (nebenKind 8 40 false) true ja = nein := by decide

open StVO.Radverkehr in
/-- **Frage:** Sie sind erwachsen und wurden am E-Bike ohne Helm verletzt. Bekommen Sie deshalb weniger Schmerzengeld? **Antwort:** Ja, wenn der Helm Verletzungen vermieden hätte. Eine Helmpflicht haben Erwachsene in Österreich zwar nicht, doch der Oberste Gerichtshof sieht für Unfälle jedenfalls ab 2023 ein Mitverschulden. Gekürzt wird nur das Schmerzengeld für die vermeidbaren Verletzungen, nicht der übrige Schadenersatz. Bei sportlichem Fahren hat das Gericht auch ohne Motor gekürzt, beim gewöhnlichen Radfahren für einen Unfall von 2017 nicht; wie es heute entscheiden würde, ist offen. -/
theorem frage_rad_ohne_helm :
    helmMitverschulden .erwachsenerEBike ⟨2026, 12, 26⟩ = ja ∧ helmMitverschulden .erwachsenerGewoehnlich ⟨2017, 6, 1⟩ = nein ∧ helmMitverschulden .erwachsenerGewoehnlich ⟨2026, 12, 26⟩ = offen ∧ helmMitverschulden .erwachsenerSportlich ⟨2026, 12, 26⟩ = ja ∧
    schmerzengeldOhneHelm 1500000 300000 20 = 1440000 ∧ schmerzengeldOhneHelm 1500000 0 20 = 1500000 := by decide

open StVO.Radverkehr in
/-- **Frage:** Dürfen Sie Ihr Fahrrad auf dem Gehsteig abstellen? **Antwort:** Ja, wenn der Gehsteig breiter als 2,5 m ist. Das Rad muss in Österreich platzsparend und so stehen, dass es nicht umfällt und niemanden behindert. An Haltestellen dürfen Sie es nur bei einem Fahrradständer abstellen. -/
theorem frage_rad_gehsteig_abstellen :
    abstellenRichtig (.gehsteig 251 false false) ja ja = ja ∧ abstellenRichtig (.gehsteig 250 false false) ja ja = nein ∧ abstellenRichtig (.gehsteig 300 false false) nein ja = nein ∧ abstellenRichtig (.gehsteig 300 false false) ja nein = nein ∧
    abstellenRichtig (.gehsteig 300 true false) ja ja = nein ∧ abstellenRichtig (.gehsteig 300 true true) ja ja = ja := by decide

open StVO.Fussverkehr in
/-- **Frage:** Der nächste Schutzweg ist 20 m entfernt. Dürfen Sie die Straße trotzdem hier überqueren? **Antwort:** Nein, grundsätzlich nicht: Bis 25 m Entfernung müssen Sie in Österreich zum Schutzweg gehen. Hier queren dürfen Sie nur, wenn die Verkehrslage es zweifellos zulässt und Sie kein Fahrzeug behindern. Ob Sie auf dem Weg zu einer Haltestelleninsel davon befreit sind, ist offen. Gehen Sie dann gerade hinüber und vergewissern Sie sich vorher, dass Sie niemanden gefährden. -/
theorem frage_zu_fuss_schutzweg :
    { naherSchutzweg with schutzwegCm := some 2000 }.erlaubt = nein ∧ { naherSchutzweg with schutzwegCm := some 2501 }.erlaubt = ja ∧ { naherSchutzweg with schutzwegCm := some 2000, verkehrslageZweifellos := ja }.erlaubt = ja ∧
    { naherSchutzweg with schutzwegCm := some 2000, verkehrslageZweifellos := ja, behindertFahrzeuge := ja }.erlaubt = nein ∧ { naherSchutzweg with schutzwegCm := some 2000, haltestelleninsel := true }.erlaubt = offen ∧
    { naherSchutzweg with schutzwegCm := some 2501, gerade := false }.erlaubt = nein ∧ { naherSchutzweg with schutzwegCm := some 2501, vergewissert := false }.erlaubt = nein := by decide

open StVO.Fussverkehr in
/-- **Frage:** Die Fußgängerampel wird rot, während Sie auf der Straße sind. Dürfen Sie weitergehen? **Antwort:** Ja, wenn Sie bei Grün losgegangen sind, dürfen Sie in Österreich fertig hinübergehen. Liegt vor Ihnen eine Schutzinsel, dürfen Sie nur bis zu dieser gehen und müssen dort auf Grün warten. -/
theorem frage_zu_fuss_ampel_wird_rot :
    betretenErlaubt (.fussgaengerampel true) = true ∧ betretenErlaubt (.fussgaengerampel false) = false ∧ nachWechsel true false = .bisAufDieAndereSeite ∧ nachWechsel true true = .bisZurSchutzinsel := by decide

open StVO.Verkehrszonen in
/-- **Frage:** Dürfen Sie mit dem Auto durch eine Wohnstraße fahren, um abzukürzen? **Antwort:** Nein, das Durchfahren ist in Österreich verboten. Hineinfahren dürfen Sie nur, um dort zu- oder abzufahren. Mit dem Fahrrad und dem E-Scooter dürfen Sie durchfahren. -/
theorem frage_zone_wohnstrasse_abkuerzen :
    darfBefahren .wohnstrasse .andere false false = nein ∧ darfBefahren .wohnstrasse .andere true false = ja ∧ darfBefahren .wohnstrasse .fahrrad false false = ja ∧ darfBefahren .wohnstrasse .eScooter false false = ja := by decide

open StVO.FahrzeugUndLadung in
/-- **Frage:** Im Beipackzettel Ihres Medikaments steht, dass es die Fahrtüchtigkeit einschränken kann. Dürfen Sie Auto fahren? **Antwort:** Nur, wenn Sie das vorher mit Arzt oder Apotheker geklärt haben und keine Zweifel bleiben. Den Beipackzettel müssen Sie nach der österreichischen Rechtsprechung lesen. Lenken dürfen Sie immer nur, wenn Sie das Fahrzeug beherrschen und die Vorschriften befolgen können. -/
theorem frage_fahrzeug_medikament :
    medikamentSchritt false true false false = .beipackzettelLesen ∧ medikamentSchritt true true false false = .arztOderApothekerFragen ∧ medikamentSchritt true true true true = .nichtLenken ∧ medikamentSchritt true true true false = .keiner ∧
    verbot nein ja false = .sonstigeUntuechtigkeit ∧ verbot ja nein false = .sonstigeUntuechtigkeit := by decide

open StVO.FahrzeugUndLadung in
/-- **Frage:** Kann Ihnen die Behörde das Radfahren verbieten? **Antwort:** Ja. Sie muss es in Österreich verbieten, wenn Sie wegen körperlicher oder geistiger Mängel ungeeignet sind oder wegen Ihres Verhaltens im Straßenverkehr eine Gefahr bilden. Gilt das Verbot wegen Ihres Verhaltens unbefristet oder für mehr als zwei Jahre, darf es frühestens nach zwei Jahren aufgehoben werden. -/
theorem frage_fahrzeug_radfahrverbot :
    mussVerbieten true ja nein = ja ∧ mussVerbieten true nein ja = ja ∧ mussVerbieten true nein nein = nein ∧
    (⟨.verhalten, ⟨2026, 1, 1⟩, none⟩ : Lenkverbot).aufheben .ganzWeggefallen ⟨2027, 12, 31⟩ = false ∧ (⟨.verhalten, ⟨2026, 1, 1⟩, none⟩ : Lenkverbot).aufheben .ganzWeggefallen ⟨2028, 1, 1⟩ = true ∧
    (⟨.verhalten, ⟨2026, 1, 1⟩, some ⟨2028, 1, 1⟩⟩ : Lenkverbot).aufheben .ganzWeggefallen ⟨2027, 12, 31⟩ = false ∧ (⟨.verhalten, ⟨2026, 1, 1⟩, some ⟨2027, 12, 31⟩⟩ : Lenkverbot).aufheben .ganzWeggefallen ⟨2027, 1, 1⟩ = true := by decide

open StVO.FahrzeugUndLadung in
/-- **Frage:** Bretter ragen hinten aus Ihrem Auto. Müssen Sie sie kennzeichnen? **Antwort:** Ja, wenn sie das Fahrzeug um mehr als 1 m überragen. Tagsüber genügt nach der österreichischen Straßenverkehrsordnung eine deutliche Kennzeichnung, bei Dunkelheit brauchen Sie eine weiße, rückstrahlende Tafel mit rotem Rand. Für Kraftfahrzeuge kann das Kraftfahrrecht mehr verlangen. -/
theorem frage_ladung_bretter : kennzeichnung 100 true = .keine ∧ kennzeichnung 101 false = .deutlich ∧ kennzeichnung 101 true = .tafel := by decide

open StVO.Leiteinrichtungen in
/-- **Frage:** Die gelbe Linie am Fahrbahnrand ist halb abgefahren. Gilt das Parkverbot noch? **Antwort:** Ja, solange Sie die Linie noch erkennen können. Erst wenn sie nicht mehr erkennbar ist, müssen Sie das Verbot nach der österreichischen Rechtsprechung nicht mehr beachten. -/
theorem frage_linie_abgefahren : verbotZuBeachten .teilweiseAbgefahren = true ∧ verbotZuBeachten .nichtMehrErkennbar = false := by decide

open StVO.Tiere in
/-- **Frage:** Ihre 14-jährige Tochter kann reiten. Darf sie allein auf der Straße reiten? **Antwort:** Nein, allein darf sie das in Österreich erst ab 16. Vorher braucht sie einen erwachsenen Begleiter. Reitet sie im Rahmen eines landwirtschaftlichen Betriebs, darf sie schon ab 12 allein reiten. Sie muss auf der Fahrbahn reiten, bei einem Reitweg nur auf diesem. -/
theorem frage_tiere_reiten :
    reitenErlaubt 14 none false ja = nein ∧ reitenErlaubt 14 (some 40) false ja = ja ∧ reitenErlaubt 16 none false ja = ja ∧ reitenErlaubt 14 none true ja = ja ∧ reitenErlaubt 12 none true ja = ja ∧ reitenErlaubt 11 none true ja = nein ∧
    reitort .fahrbahn false false = some true ∧ reitort .fahrbahn true false = some false ∧ reitort .reitweg true false = some true ∧ reitort .gehsteig false false = some false := by decide

open StVO.Sportveranstaltung in
/-- **Frage:** Ihr Verein will einen Volkslauf auf der Straße veranstalten. Brauchen Sie eine Bewilligung? **Antwort:** Ja, für jede sportliche Veranstaltung auf der Straße brauchen Sie in Österreich eine Bewilligung der Behörde. Sie bekommen sie nur, wenn der Verkehr nicht wesentlich beeinträchtigt wird und keine schädlichen Einwirkungen durch Lärm, Geruch oder Schadstoffe zu erwarten sind. Führt der Lauf durch mehrere Bundesländer, ist die Landesregierung am Start zuständig. -/
theorem frage_sport_volkslauf :
    bewilligungNoetig .sportOhneKfz = true ∧ bewilligungMoeglich .sportOhneKfz nein nein false false = some ja ∧ bewilligungMoeglich .sportOhneKfz ja nein false false = some nein ∧ bewilligungMoeglich .sportOhneKfz nein ja false false = some nein ∧
    zustaendig .sportOhneKfz 1 = some .behoerde ∧ zustaendig .sportOhneKfz 2 = some .landesregierungAmStart := by decide

end AustrianLawLean.Fragen.RadUndFuss

import AustrianLawLean.ASchG.Arbeitsplaetze
import AustrianLawLean.ASchG.Bildschirmarbeit
import AustrianLawLean.ASchG.Fachkenntnisse
import AustrianLawLean.ASchG.Gesundheitsuntersuchungen
import AustrianLawLean.ASchG.HitzeUndVibration
import AustrianLawLean.ASchG.Laerm
import AustrianLawLean.ASchG.Lasten
import AustrianLawLean.ASchG.Schutzausruestung
import AustrianLawLean.ASchG.UntersuchungBeurteilung
import AustrianLawLean.ASchG.UntersuchungKosten

/-!
# Fragen: Gesundheit bei der Arbeit

Fragen von Beschäftigten und kleinen Betrieben in Österreich zu Untersuchungen, Lärm, Hitze, Bildschirmarbeit, Staplerschein und Schutzausrüstung (§§ 49 bis 72 ASchG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `ASchG/`. Helfen können in Österreich das Arbeitsinspektorat und die Arbeiterkammer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitBeiDerArbeit

/-! ## Untersuchungen -/

open ASchG.Gesundheitsuntersuchungen in
/-- **Frage:** Ich schweiße in Österreich den halben Tag. Muss ich zum Arzt, bevor ich anfange? **Antwort:** Ja, bei Schweißrauch ist eine Untersuchung vor Beginn und dann alle zwei Jahre Pflicht (§ 49 ASchG, § 2 der Verordnung über die Gesundheitsüberwachung). Ausnahmen gibt es, wenn Sie im Wochenschnitt höchstens eine Stunde am Tag schweißen oder die Belastung nachweislich sehr niedrig ist. Für eindeutig krebserzeugende Stoffe gilt die Stundenregel nicht. -/
theorem frage_schweissen_untersuchung :
    verbotenOhneUntersuchung (.mitStoff .schweissrauch halberTag) false = .ja ∧ stoffAbstand .schweissrauch = .monate 24 ∧ stoffUntersuchung .schweissrauch { halberTag with minuten := 60 } = false ∧
    stoffUntersuchung .schweissrauch { halberTag with nachweis := .gemessen } = false ∧ stoffUntersuchung .schweissrauch { halberTag with minuten := 60, krebserzeugend := true } = true := by decide

open ASchG.UntersuchungBeurteilung in
/-- **Frage:** Erfährt mein Chef in Österreich, was bei der Untersuchung herausgekommen ist? **Antwort:** Den Befund bekommt er vom Arzt nicht. Bei einer Pflichtuntersuchung teilt ihm der Arzt schriftlich mit, wenn Sie geeignet sind (§ 52 ASchG). Sind Sie nicht geeignet, muss ihm der Arzt sagen, dass die Gefahren neu zu beurteilen sind. Dann entscheidet das Arbeitsinspektorat mit Bescheid, und an diesem Verfahren ist auch Ihr Chef beteiligt. Medizinische Geheimnisse erfährt er dort nur mit Ihrer Zustimmung (§ 53 Abs 3 ASchG). -/
theorem frage_chef_befund :
    arztGibt .eignung .befund .arbeitgeber = .keine ∧ arztGibt .eignung .geeignet .arbeitgeber = .vonSichAus ∧ arztGibt .eignung .nichtGeeignet .arbeitgeber = .keine ∧ arztGibt .eignung .gefahrenPruefen .arbeitgeber = .vonSichAus ∧ arbeitgeberErfaehrt true false = false := by decide

open ASchG.UntersuchungBeurteilung in
/-- **Frage:** Der Arzt hat mich für nicht geeignet erklärt. Darf ich in Österreich trotzdem weiterarbeiten? **Antwort:** Mit dieser Tätigkeit nicht mehr, sobald ein Bescheid des Arbeitsinspektorats das feststellt und wirksam ist (§ 54 ASchG). Eine Beschwerde schiebt das nicht auf. Weiß Ihr Betrieb, dass Sie dabei besonders gefährdet wären, gilt das Verbot schon vorher (§ 6 Abs 3 ASchG). Sonst regelt das Gesetz nicht klar, was bis zum Bescheid gilt. Andere Arbeiten sind davon nicht betroffen. -/
theorem frage_nicht_geeignet :
    verboten ⟨⟨2027, 3, 1⟩, none, none, none, none⟩ ⟨2027, 3, 1⟩ = .ja ∧ verbotenOhneBescheid .arztSagtNichtGeeignet .ja true = .ja ∧ verbotenOhneBescheid .arztSagtNichtGeeignet .offen false = .offen ∧ beschwerdeSchiebtAuf .eignung = .nein := by decide +kernel

open ASchG.UntersuchungKosten in
/-- **Frage:** Muss ich die Untersuchung für meine Arbeit in Österreich selbst zahlen und dafür Urlaub nehmen? **Antwort:** Nein, zahlen muss der Arbeitgeber oder eine Versicherung (§ 57 ASchG). Findet die Untersuchung während der betrieblichen Arbeitszeit statt, bekommen Sie bezahlt frei (§ 58 Abs 2 ASchG). Für Termine außerhalb dieser Zeit sagt das Gesetz nichts. -/
theorem frage_untersuchung_kosten_und_zeit :
    zahlt .eignung false = .arbeitgeber ∧ zahlt .besondere false = .arbeitgeber ∧ zahlt .besondere true = .versicherung ∧ bezahltFrei true = .ja ∧ bezahltFrei false = .offen := by decide

open ASchG.Gesundheitsuntersuchungen in
/-- **Frage:** Ich bin 52 und arbeite regelmäßig in der Nacht. Kann ich mich in Österreich auf Kosten der Firma untersuchen lassen? **Antwort:** Ja, auf Ihren Wunsch vor Beginn und dann jedes Jahr. Jüngere können das alle zwei Jahre, nach zehn Jahren Nachtarbeit auch jedes Jahr (§ 51 ASchG, § 12b AZG). Nachtarbeit heißt mindestens drei Stunden zwischen 22 und 6 Uhr. Es genügt, wenn Sie sie regelmäßig oder in mindestens 30 Nächten im Jahr leisten. -/
theorem frage_nachtarbeit_untersuchung :
    aufWunsch (.nachtarbeit .ja 0) = .ja ∧ aufWunsch (.nachtarbeit .nein 30) = .ja ∧ wunschMonate (.nachtarbeit .ja 0) 52 1 = some 12 ∧ wunschMonate (.nachtarbeit .ja 0) 40 1 = some 24 ∧ wunschMonate (.nachtarbeit .ja 0) 40 10 = some 12 := by decide

/-! ## Lärm, Hitze und schwere Arbeit -/

open ASchG.Laerm in
/-- **Frage:** In unserer Werkstatt in Österreich ist es sehr laut. Ab wann muss ich Gehörschutz tragen? **Antwort:** Sicher ab mehr als 85 Dezibel im Tagesschnitt. Bereitstellen muss ihn der Betrieb schon ab mehr als 80 Dezibel (§ 65 ASchG, § 14 der Verordnung Lärm und Vibrationen). Dazwischen müssen Sie ihn tragen, wenn es der Arbeitgeber anweist (§ 15 Abs 2 ASchG), sonst ist es nicht klar geregelt. Sehr laute Spitzen über 135 oder 137 Dezibel zählen extra. -/
theorem frage_gehoerschutz :
    noetig ⟨860, none, 0⟩ (.gehoerschutzTragen false) = .ja ∧ noetig ⟨820, none, 0⟩ .gehoerschutzBereitstellen = .ja ∧ noetig ⟨820, none, 0⟩ (.gehoerschutzTragen true) = .ja ∧ noetig ⟨820, none, 0⟩ (.gehoerschutzTragen false) = .offen ∧ noetig ⟨700, none, 1371⟩ (.gehoerschutzTragen false) = .ja := by decide

open ASchG.Laerm in
/-- **Frage:** Wie laut darf es in Österreich im Büro sein? **Antwort:** Wo überwiegend geistig gearbeitet wird, höchstens 50 Dezibel, bei einfacher Büroarbeit 65. Lärm von draußen zählt mit (§ 5 der Verordnung Lärm und Vibrationen). Für Räume, die schon vor 26. Jänner 2006 für einfache Büroarbeit verwendet wurden, gelten 70 Dezibel. -/
theorem frage_laerm_im_buero : raumgrenze .geistigeArbeit = 500 ∧ raumgrenze (.einfacheBueroarbeit false) = 650 ∧ raumgrenze (.einfacheBueroarbeit true) = 700 := by decide

open ASchG.HitzeUndVibration in
/-- **Frage:** Wir arbeiten im Sommer auf der Baustelle in der prallen Sonne. Was muss die Firma in Österreich tun? **Antwort:** Ab einer Hitzewarnung der Stufe 2 (gelb) muss sie ihre festgelegten Maßnahmen gegen Hitze und Sonne umsetzen, etwa früher beginnen oder Schatten schaffen (§ 4 der Hitzeschutzverordnung). Auch ohne Warnung muss sie bei Hitze Getränke bereitstellen und gegen die Sonne Kleidung mit UV-Schutz, mindestens T-Shirt und kurze Hose (§ 5). Eine Temperatur, ab der Schluss ist, nennt die Verordnung nicht. Für Schlechtwetter am Bau gibt es eigene Regeln. -/
theorem frage_hitze_auf_der_baustelle :
    umsetzen (verordnungGilt ⟨2027, 7, 15⟩ true .ja .nein) .gelb = .ja ∧ umsetzen (verordnungGilt ⟨2027, 7, 15⟩ true .ja .nein) .keine = .nein ∧
    uvKleidungNoetig (verordnungGilt ⟨2027, 7, 15⟩ true .ja .nein) .ja = .ja ∧ getraenkeNoetig (verordnungGilt ⟨2027, 7, 15⟩ true .ja .nein) .ja = .ja := by decide +kernel

open ASchG.Lasten in
/-- **Frage:** Darf mich die Firma in Österreich schwere Kisten schleppen lassen? **Antwort:** Nur wenn sich das nicht mit Hilfsmitteln oder besserer Organisation vermeiden lässt. Sie müssen dafür körperlich geeignet sein, genug darüber wissen und eine Unterweisung bekommen haben (§ 64 ASchG). Eine allgemeine Kilogrenze nennt § 64 nicht. -/
theorem frage_schwere_kisten :
    trifft ⟨true, .ja, .ja⟩ .vermeiden = .ja ∧ hebenVerboten ⟨true, .ja, .nein⟩ .ja .ja .nein = .ja ∧ hebenVerboten ⟨true, .ja, .nein⟩ .nein .ja .ja = .ja ∧ hebenVerboten ⟨true, .ja, .nein⟩ .ja .nein .ja = .ja := by decide

/-! ## Am Arbeitsplatz -/

open ASchG.Arbeitsplaetze in
/-- **Frage:** Ich verkaufe im Winter an einem Stand vor dem Geschäft. Ist das in Österreich erlaubt? **Antwort:** Nur wenn es am Stand mehr als 16 Grad hat (§ 61 Abs 8 ASchG). Das gilt für Stände, die zum Geschäft gehören. Für einen Marktstand ohne Geschäft gibt es diese Grenze nicht, Schutz vor Wetter und Zugluft braucht es aber auch dort. -/
theorem frage_stand_vor_dem_geschaeft : standVerboten .ja .ja 160 = .ja ∧ standVerboten .ja .ja 170 = .nein ∧ standVerboten .ja .nein 50 = .nein ∧ standVerboten .nein .nein 50 = .ja := by decide

open ASchG.Arbeitsplaetze in
/-- **Frage:** Ich stehe den ganzen Tag an der Kassa. Habe ich in Österreich Anspruch auf einen Sessel? **Antwort:** Ja, wenn Sie die Arbeit wenigstens teilweise im Sitzen machen können (§ 61 Abs 5 ASchG). -/
theorem frage_sessel_an_der_kassa : noetig ⟨.ja, .nein, .nein, .nein⟩ .sitzgelegenheit = .ja ∧ noetig ⟨.nein, .nein, .nein, .nein⟩ .sitzgelegenheit = .nein := by decide

open ASchG.Arbeitsplaetze in
/-- **Frage:** Darf mich der Chef in Österreich an einer gefährlichen Maschine allein arbeiten lassen? **Antwort:** Nur wenn eine wirksame Überwachung sichergestellt ist. Das Gleiche gilt für abgelegene Arbeitsplätze (§ 61 Abs 6 ASchG). -/
theorem frage_allein_an_der_maschine : alleinVerboten .ja .nein .nein = .ja ∧ alleinVerboten .ja .nein .ja = .nein ∧ alleinVerboten .nein .ja .nein = .ja := by decide

/-! ## Bildschirmarbeit -/

open ASchG.Bildschirmarbeit in
/-- **Frage:** Ich sitze den ganzen Tag am Computer. Stehen mir in Österreich Pausen vom Bildschirm zu? **Antwort:** Ja, nach 50 Minuten ohne Unterbrechung sind es 10 Minuten Pause oder eine andere Arbeit, die entlastet. Bildschirmpausen sind Arbeitszeit (§ 68 ASchG, § 10 der Bildschirmarbeitsverordnung). Wer am Tag höchstens zwei Stunden ohne Unterbrechung am Bildschirm arbeitet, hat darauf keinen Anspruch. -/
theorem frage_bildschirmpause : pausenMinuten 240 = 40 ∧ pausenMinuten 120 = 0 ∧ unterbrechungPflicht .arbeitsplatz (nichtUnwesentlich 240 480) .nein = .ja := by decide

open ASchG.Bildschirmarbeit in
/-- **Frage:** Wie oft kann ich in Österreich wegen der Bildschirmarbeit meine Augen untersuchen lassen? **Antwort:** Vor Beginn, dann alle drei Jahre und bei Beschwerden durch die Bildschirmarbeit (§ 11 der Bildschirmarbeitsverordnung). Der Arbeitgeber zahlt. Sie müssen dafür im Schnitt mehr als zwei Stunden am Stück oder mehr als drei Stunden am Tag am Bildschirm arbeiten. -/
theorem frage_augenuntersuchung :
    augenuntersuchung (nichtUnwesentlich 121 121) .vorAufnahme = .ja ∧ augenuntersuchung true (.regelmaessig ⟨2024, 2, 10⟩ ⟨2027, 2, 10⟩) = .ja ∧ augenuntersuchung true (.sehbeschwerden .ja) = .ja ∧ augenuntersuchung (nichtUnwesentlich 120 180) .vorAufnahme = .nein := by decide +kernel

open ASchG.Bildschirmarbeit in
/-- **Frage:** Muss mir die Firma in Österreich im Homeoffice Schreibtisch und Sessel zahlen? **Antwort:** Nach dem ASchG nicht. Laptop, Bildschirm und Tastatur, die sie Ihnen gibt, müssen aber ergonomisch und auf dem Stand der Technik sein (§ 67 Abs 6 ASchG). -/
theorem frage_homeoffice_tisch : pflicht true .tischUndSessel = false ∧ pflicht true .geraete = true ∧ pflicht false .tischUndSessel = true := by decide

/-! ## Staplerschein und Schutzausrüstung -/

open ASchG.Fachkenntnisse in
/-- **Frage:** Brauche ich in Österreich einen Staplerschein, wenn ich nur im Lager fahre? **Antwort:** Ja, das Zeugnis ist auch im Betrieb Pflicht (§ 62 ASchG, § 2 der Fachkenntnisnachweis-Verordnung). Keines brauchen Sie für Stapler, die mit einer Deichsel geführt werden oder die Last nur innerhalb der Radbasis aufnehmen. -/
theorem frage_staplerschein :
    verboten (.stapler false) .beschaeftigte ⟨.keiner, .ja, .ja, .ja⟩ = .ja ∧ nachweisNoetig (.stapler true) = .nein := by decide

open ASchG.Schutzausruestung in
/-- **Frage:** Wer zahlt in Österreich Sicherheitsschuhe und Arbeitskleidung? **Antwort:** Sicherheitsschuhe zahlt der Arbeitgeber, wenn sie zum Schutz nötig sind (§ 69 Abs 2 ASchG). Arbeitskleidung zahlt und reinigt er, wenn sie dem Schutz dient oder durch gefährliche oder ekelerregende Stoffe schmutzig wird (§ 71 Abs 2 ASchG). Für andere Arbeitskleidung sagt das ASchG nichts, da kann der Kollektivvertrag etwas vorsehen. -/
theorem frage_sicherheitsschuhe :
    arbeitgeberZahlt .schutzausruestung = .ja ∧ arbeitgeberZahlt .schuetzendeKleidung = .ja ∧ arbeitgeberZahlt .verschmutzteKleidung = .ja ∧ arbeitgeberZahlt .gewoehnlicheKleidung = .offen := by decide

open ASchG.Schutzausruestung in
/-- **Frage:** Unsere Leute auf der Baustelle setzen den Helm nicht auf. Bin ich als Chef in Österreich verantwortlich? **Antwort:** Ja, wenn Sie es dulden. Die Beschäftigten müssen den Helm tragen, und Sie dürfen nicht wegschauen (§ 69 Abs 3 ASchG). -/
theorem frage_helm_nicht_getragen : verstoss true false true = ⟨true, true⟩ ∧ verstoss true false false = ⟨true, false⟩ := by decide

end AustrianLawLean.Fragen.GesundheitBeiDerArbeit

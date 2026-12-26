import AustrianLawLean.VbgKBBG.Betrieb
import AustrianLawLean.VbgKBBG.Personal
import AustrianLawLean.VbgKBBG.Gruppen
import AustrianLawLean.VbgKBBG.Versorgung
import AustrianLawLean.VbgKBBG.Strafen

/-!
# Fragen: Kinderbetreuung in Vorarlberg (Betrieb, Personal, Gruppen, Versorgungsauftrag, Strafen)

Beispielfragen an die Module zum Vorarlberger Kinderbildungs- und -betreuungsgesetz. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbetreuungVorarlberg

open AustrianLawLean.Grundlagen

open AustrianLawLean.VbgKBBG.Versorgung in
/-- **Frage:** Sie wohnen in Vorarlberg, und Ihr Kind wurde am 15. Oktober 2024 zwei Jahre alt. Muss Ihre Gemeinde in Vorarlberg
    im Betreuungsjahr 2025/26 einen Platz bereitstellen?
    **Antwort:** Ja, wenn das Kind in der Gemeinde den Hauptwohnsitz hat. Die Gemeinde in Vorarlberg muss dann zumindest fünf
    Stunden an Werktagen außer Samstag zwischen 7.30 und 17.30 Uhr anbieten. Ausgenommen sind höchstens 20 Ferientage. -/
theorem frage_zweijaehriges :
    versorgung 2025 (musterKind ⟨2022, 10, 15⟩) = some (.gilt rahmenZwei) := by
  decide

open AustrianLawLean.VbgKBBG.Versorgung in
/-- **Frage:** Sie haben Ihr Kind im Gemeindekindergarten in Vorarlberg angemeldet. Muss die Gemeinde es aufnehmen, wenn der Platz
    für die Versorgung nicht nötig ist?
    **Antwort:** Nein. Eine Gemeinde in Vorarlberg muss nur dann aufnehmen, wenn das für die Versorgung erforderlich ist. -/
theorem frage_aufnahme :
    aufnahmepflicht 2026 true true false false = some false ∧ aufnahmepflicht 2026 true true true false = some true := by
  decide

open AustrianLawLean.VbgKBBG.Strafen in
/-- **Frage:** Sie wohnen in Vorarlberg, und Ihr besuchspflichtiges Kind ist krank. Werden Sie bestraft, wenn Sie das nicht sofort
    melden?
    **Antwort:** Nein, für die fehlende Meldung sieht das Kinderbetreuungsgesetz in Vorarlberg keine Strafe vor. Wer das Kind gar
    nicht anmeldet oder nicht schickt, riskiert dagegen bis zu 440 Euro. -/
theorem frage_krankmeldung :
    strafrahmenCent ⟨2026, 10, 1⟩ .verhinderungNichtGemeldet = none ∧
    strafrahmenCent ⟨2026, 10, 1⟩ .besuchspflicht = some 44000 := by
  decide

open AustrianLawLean.VbgKBBG.Strafen in
/-- **Frage:** Sie betreuen in Vorarlberg gegen Geld regelmäßig stundenweise Kinder unter 14, ohne eine Bewilligung zu haben. Ist das
    schon 2026 strafbar?
    **Antwort:** Ja, in Vorarlberg ist das 2026 nach dem Kinder- und Jugendhilfegesetz mit bis zu 2 000 Euro strafbar. Ab 2027
    steht die Regel im Kinderbetreuungsgesetz. Nahe Angehörige und Pflegeeltern sind ausgenommen. -/
theorem frage_tageseltern :
    tageselternUebertretung ⟨2026, 12, 31⟩ musterTagesbetreuung = some .ja ∧
    tageselternHoechststrafeCent ⟨2026, 12, 31⟩ musterTagesbetreuung = some 200000 ∧
    tageselternUebertretung ⟨2027, 1, 1⟩ musterTagesbetreuung = some .ja ∧
    tageselternUebertretung ⟨2026, 12, 31⟩ { musterTagesbetreuung with ausgenommen := true } = some .nein := by
  decide

open AustrianLawLean.VbgKBBG.Betrieb in
/-- **Frage:** Ihr vollständiger Antrag auf die Bewilligung einer neuen Kindergruppe in Vorarlberg liegt seit 1. März 2026 vor. Am
    5. Mai 2026 gibt es noch keinen Bescheid. Gilt die Bewilligung als erteilt?
    **Antwort:** Ja, in Vorarlberg gilt sie nach zwei Monaten ohne Bescheid als erteilt. Für den Betrieb brauchen Sie zusätzlich
    die Benützungsberechtigung nach dem Baugesetz. -/
theorem frage_vbg_kbbg_fiktion :
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 5⟩ = some .ja ∧
    aufnahmeErfordernisseErfuellt .bewilligt false = false := by
  decide

open AustrianLawLean.VbgKBBG.Betrieb in
/-- **Frage:** Sie schließen im September 2026 in Vorarlberg eine von zwei Gruppen. Brauchen Sie dafür eine neue Bewilligung?
    **Antwort:** Nein, seit 18. August 2026 braucht es in Vorarlberg für bloß weniger Gruppen keine neue Bewilligung. Vorher wäre
    sie nötig gewesen. -/
theorem frage_gruppe_schliessen :
    aenderungBewilligungspflichtig ⟨2026, 9, 1⟩ { einfluss := true, wenigerGruppen := true, oeffnungszeiten := false, sonstiges := false }
      = some .nein ∧
    aenderungBewilligungspflichtig ⟨2026, 8, 1⟩ { einfluss := true, wenigerGruppen := true, oeffnungszeiten := false, sonstiges := false }
      = some .ja := by
  decide

open AustrianLawLean.VbgKBBG.Personal in
/-- **Frage:** Sie haben den Bachelor Elementarpädagogik mit 180 ECTS von einer anerkannten österreichischen Hochschule. Dürfen Sie
    damit in Vorarlberg eine Kindergartengruppe führen?
    **Antwort:** Ja, fachlich reicht der Bachelor in Vorarlberg seit 18. August 2026. Sie müssen außerdem verlässlich und
    gesundheitlich geeignet sein. -/
theorem frage_bachelor :
    befaehigt ⟨2026, 9, 1⟩ .kindergarten .bachelor180 = some .ja ∧
    befaehigt ⟨2026, 8, 1⟩ .kindergarten .bachelor180 = some .nein ∧
    eignungFachkraft .ja .nein .ja = .nein ∧ eignungFachkraft .ja .ja .nein = .nein := by
  decide

open AustrianLawLean.VbgKBBG.Personal in
/-- **Frage:** Sie sind pädagogische Fachkraft in einem Kindergarten in Vorarlberg und arbeiten 20 von 40 Wochenstunden. Müssen Sie
    die vollen 32 Stunden Fortbildung im Jahr besuchen?
    **Antwort:** Nein, in Vorarlberg sind es bei halber Stelle 16 Stunden im Jahr. -/
theorem frage_fortbildung : fortbildungStunden false .fachkraft 20 40 = some 16 := by
  decide

open AustrianLawLean.VbgKBBG.Gruppen in
/-- **Frage:** Sie planen in Vorarlberg für den Kindergarten. Beginnt das Betreuungsjahr 2027/28 dort am 1. September?
    **Antwort:** Nein, in Vorarlberg beginnt es am 13. September 2027, dem zweiten Montag im September. -/
theorem frage_betreuungsjahr : betreuungsjahrBeginn 2027 = ⟨2027, 9, 13⟩ := by
  decide

open AustrianLawLean.VbgKBBG.Gruppen in
/-- **Frage:** Sie sind Assistenzkraft ohne pädagogische Ausbildung in einem gewöhnlichen Kindergarten in Vorarlberg. Dürfen Sie die
    Gruppe allein betreuen, wenn keine Fachkraft zu finden ist?
    **Antwort:** Ja, befristet, wenn Sie in Vorarlberg mindestens ein Jahr einschlägige Berufserfahrung und vier Wochen Praxis in
    einer Einrichtung haben. Sie müssen außerdem volljährig, verlässlich und gesundheitlich geeignet sein. Dauert das länger als
    fünf Wochen, muss es der Landesregierung gemeldet werden. -/
theorem frage_assistenz_allein :
    vertretungZulaessig false false ⟨12, 4, false, false, .ja⟩ = .ja ∧
    vertretungZulaessig false false ⟨12, 4, false, false, .nein⟩ = .nein ∧
    AustrianLawLean.VbgKBBG.Personal.assistenzAlterErfuellt 17 false = false ∧ anzeigepflichtig 36 false false = true := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungVorarlberg

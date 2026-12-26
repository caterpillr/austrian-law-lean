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
/-- **Frage:** Muss eine Gemeinde in Vorarlberg für ein Kind, das im Oktober 2024 zwei wurde (geboren am 15. Oktober 2022),
    im Betreuungsjahr 2025/26 einen Platz bereitstellen?
    **Antwort:** Ja, wenn das Kind in der Gemeinde den Hauptwohnsitz hat: zumindest fünf Stunden an Werktagen außer Samstag,
    innerhalb von 7.30 bis 17.30 Uhr, außer an höchstens 20 Ferientagen (§ 6 Abs 3 lit b und Abs 5). -/
theorem frage_zweijaehriges :
    versorgung 2025 (musterKind ⟨2022, 10, 15⟩) = some (.gilt rahmenZwei) := by
  decide

open AustrianLawLean.VbgKBBG.Versorgung in
/-- **Frage:** Muss der Gemeindekindergarten in Vorarlberg mein angemeldetes Kind auch dann aufnehmen, wenn die Aufnahme für
    den Versorgungsauftrag nicht erforderlich ist?
    **Antwort:** Nein, nach § 24 Abs 3 nicht; und auch dort, wo er muss, gilt: „Ein Rechtsanspruch ist daraus
    nicht abzuleiten.“ -/
theorem frage_aufnahme :
    aufnahmepflicht 2026 true true false false = some false ∧ aufnahmepflicht 2026 true true true false = some true := by
  decide

open AustrianLawLean.VbgKBBG.Strafen in
/-- **Frage:** Kann ich in Vorarlberg bestraft werden, wenn ich nicht sofort melde, dass mein besuchspflichtiges Kind krank
    ist?
    **Antwort:** Nein, nach § 46 Abs 1 lit c nicht für das Versäumnis der Meldung selbst (§ 29 Abs 4 Satz 2 ist dort nicht
    genannt). Wer das Kind gar nicht anmeldet oder der Besuchspflicht nicht nachkommt, begeht dagegen eine Übertretung mit
    Strafe bis 440 Euro. -/
theorem frage_krankmeldung :
    strafrahmenCent ⟨2026, 10, 1⟩ .verhinderungNichtGemeldet = none ∧
    strafrahmenCent ⟨2026, 10, 1⟩ .besuchspflicht = some 44000 := by
  decide

open AustrianLawLean.VbgKBBG.Strafen in
/-- **Frage:** Ist es in Vorarlberg schon 2026 nach diesem Gesetz strafbar, als Tagesmutter ohne Bewilligung zu arbeiten?
    **Antwort:** Nein, nach § 46 des Kinderbildungs- und -betreuungsgesetzes erst ab 1. Jänner 2027; dann bis 2.000 Euro. -/
theorem frage_tageseltern :
    uebertretung ⟨2026, 12, 31⟩ .tageseltern = some false ∧ strafrahmenCent ⟨2027, 1, 1⟩ .tageseltern = some 200000 := by
  decide

open AustrianLawLean.VbgKBBG.Betrieb in
/-- **Frage:** Gilt die Betriebsbewilligung für unsere neue Kindergruppe als erteilt, wenn die Landesregierung seit unserem
    vollständigen Antrag vom 1. März 2026 nichts entschieden hat und heute der 5. Mai 2026 ist?
    **Antwort:** Ja, die Frist von zwei Monaten ist abgelaufen (§ 9 Abs 3 und 4). Die Benützungsberechtigung nach dem
    Baugesetz braucht es trotzdem. -/
theorem frage_fiktion :
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 5⟩ = some .ja ∧ aufnahmeZulaessig .bewilligt false = false := by
  decide

open AustrianLawLean.VbgKBBG.Betrieb in
/-- **Frage:** Brauchen wir im September 2026 eine neue Bewilligung, wenn wir eine von zwei Gruppen schließen?
    **Antwort:** Nein, seit 18. August 2026 gilt das nicht für die bloße Reduktion der Gruppenanzahl (§ 9 Abs 5). Vorher wäre
    die Antwort Ja gewesen. -/
theorem frage_gruppe_schliessen :
    aenderungBewilligungspflichtig ⟨2026, 9, 1⟩ { einfluss := true, wenigerGruppen := true, oeffnungszeiten := false, sonstiges := false }
      = some .nein ∧
    aenderungBewilligungspflichtig ⟨2026, 8, 1⟩ { einfluss := true, wenigerGruppen := true, oeffnungszeiten := false, sonstiges := false }
      = some .ja := by
  decide

open AustrianLawLean.VbgKBBG.Personal in
/-- **Frage:** Darf eine Person mit dem Bachelor „Elementarpädagogik“ (180 ECTS, an einer anerkannten inländischen
    postsekundären Bildungseinrichtung) in Vorarlberg eine Kindergartengruppe führen?
    **Antwort:** Ja, seit 18. August 2026 (§ 16 Abs 2 in der Fassung LGBl. Nr. 39/2026). Davor nannte Abs 2 den Bachelor
    nicht; ob er auf anderem Weg anerkannt war, ist nicht geprüft. -/
theorem frage_bachelor :
    befaehigt ⟨2026, 9, 1⟩ .kindergarten .bachelor180 = some .ja ∧
    befaehigt ⟨2026, 8, 1⟩ .kindergarten .bachelor180 = some .nein := by
  decide

open AustrianLawLean.VbgKBBG.Personal in
/-- **Frage:** Muss eine pädagogische Fachkraft in einer Kindergartengruppe mit 20 von 40 Wochenstunden die vollen 32
    Stunden Fortbildung im Jahr besuchen?
    **Antwort:** Nein, nicht die vollen 32: 16 Stunden, die Hälfte der 32 Stunden einer vollen Stelle (§ 19 Abs 1). -/
theorem frage_fortbildung : fortbildungStunden false .fachkraft 20 40 = some 16 := by
  decide

open AustrianLawLean.VbgKBBG.Gruppen in
/-- **Frage:** Beginnt in Vorarlberg das Kindergarten-Betreuungsjahr 2027/28 am 1. September?
    **Antwort:** Nein, nicht am 1. September: am 13. September 2027, dem zweiten Montag im September (§ 22 Abs 1). -/
theorem frage_betreuungsjahr : betreuungsjahrBeginn 2027 = ⟨2027, 9, 13⟩ := by
  decide

open AustrianLawLean.VbgKBBG.Gruppen in
/-- **Frage:** Darf in einer nicht inklusiv geführten Kindergartengruppe in Vorarlberg eine Assistenzkraft ohne pädagogische Ausbildung allein leiten,
    wenn keine Fachkraft zu finden ist?
    **Antwort:** Ja, befristet, wenn sie zumindest ein Jahr einschlägige Berufserfahrung und vier Wochen Praxis in einer
    Einrichtung hat (§ 17 Abs 1 lit a). Dauert das länger als fünf Wochen, ist es der Landesregierung anzuzeigen. -/
theorem frage_assistenz_allein :
    vertretungZulaessig false false ⟨12, 4, false, false⟩ = .ja ∧ anzeigepflichtig 36 false false = true := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungVorarlberg

import AustrianLawLean.KtnHG.Aufsicht
import AustrianLawLean.KtnHG.Innovativ
import AustrianLawLean.KtnHG.Betriebspflichten
import AustrianLawLean.KtnHG.Uebergang

/-!
# Fragen: Heime in Kärnten: Aufsicht, Schließung, Qualität und Verschwiegenheit

Beispielfragen zu den Modulen `KtnHG.Aufsicht`, `KtnHG.Innovativ`, `KtnHG.Betriebspflichten` und `KtnHG.Uebergang`. Die
Antworten gelten im Modell (siehe die Dateiköpfe) und für das Kärntner Heimgesetz in der Fassung vom Dezember 2026. Wo der Text offen
lässt, ist die Antwort ‚Offen‘. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnHeimAufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open KtnHG.Aufsicht in
/-- **Frage:** Ein Pflegeheim in Kärnten wurde am 2. März 2026 überprüft. Darf sich die Landesregierung mit der nächsten Überprüfung
    bis zum 3. März 2028 Zeit lassen?
    **Antwort:** Nein. Sie muss mindestens alle zwei Jahre überprüfen; der 2. März 2028 ist noch im Abstand. -/
theorem frage_ueberpruefung :
    ueberpruefungImAbstand ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ = some .ja ∧
      ueberpruefungImAbstand ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ = some .nein := by
  decide +kernel

open KtnHG.Aufsicht in
/-- **Frage:** Die Landesregierung untersagt in einem Kärntner Heim den Betrieb eines Teils. Muss eine Bewohnerin aus einem anderen
    Teil ausziehen, sobald die Untersagung wirksam ist?
    **Antwort:** Offen. Ausziehen müssen jedenfalls die Bewohner des untersagten Teils; ob Auszug und Aufnahmeverbot auch die
    anderen Teile treffen, ist nicht eindeutig. -/
theorem frage_teiluntersagung :
    mussAusziehen .untersagungTeil false = .offen ∧ aufnahmeUntersagt .untersagungTeil false = .offen ∧
      mussAusziehen .untersagungTeil true = .ja := by
  decide

open KtnHG.Aufsicht in
/-- **Frage:** Die Pflege in einem Kärntner Heim ist so mangelhaft, dass Gefahr für die Gesundheit der Bewohner entsteht. Darf die
    Schließung erst in einigen Monaten wirksam werden?
    **Antwort:** Nein. Dann ist sie mit sofortiger Wirkung auszusprechen, und die Öffentlichkeit ist zu informieren. -/
theorem frage_sofort :
    wirkung .ja = .sofort ∧ oeffentlichkeitZuInformieren .ja .nein = .ja := by
  decide

open KtnHG.Innovativ in
/-- **Frage:** Darf ein innovatives Pflegeprojekt in Kärnten mit weniger Personal je Bewohner arbeiten, als die Verordnung verlangt,
    wenn es glaubhaft macht, dass die Ziele trotzdem erreicht werden?
    **Antwort:** Nein. Eine Abweichung von der Mindestzahl ist nicht zulässig. -/
theorem frage_personal :
    abweichungBewilligbar .ja .ja true ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = some .nein := by
  decide +kernel

open KtnHG.Innovativ in
/-- **Frage:** Ein in Kärnten als innovatives Projekt bewilligtes Pflegemodell läuft
    durchgehend seit 1. März 2023 und erreicht seine Ziele. Kann der Träger am 1. März 2027 beantragen,
    es unbefristet weiterzuführen?
    **Antwort:** Ja. Vier Jahre durchgehenden Betriebs sind erreicht; einen Tag vorher noch nicht. -/
theorem frage_unbefristet :
    antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .ja = some .ja ∧
      antragAlternativform true ⟨2023, 3, 1⟩ ⟨2027, 2, 28⟩ .ja .ja = some .nein := by
  decide +kernel

open KtnHG.Betriebspflichten in
/-- **Frage:** Ein Kärntner Heim hat acht bewilligte Plätze. Muss es eine Qualitätssicherung nach § 14a betreiben?
    **Antwort:** Nein. Seit 1. Mai 2024 gilt die Pflicht erst ab zehn Plätzen; vom 12. November 2022 bis 30. April 2024 galt sie für neue
    Einrichtungen schon ab sieben. -/
theorem frage_qualitaet :
    qmPflicht ⟨2027, 1, 4⟩ false false 8 = some false ∧ qmPflicht ⟨2027, 1, 4⟩ false false 10 = some true ∧
      qmPflicht ⟨2024, 4, 30⟩ false false 8 = some true := by
  decide

open KtnHG.Betriebspflichten in
/-- **Frage:** Die Tochter eines Bewohners fragt ein Heim in Kärnten nach Einträgen aus der Betreuungsdokumentation. Weder er noch eine
    Vertretung hat zugestimmt, eine Meldepflicht besteht nicht. Darf das Heim Auskunft geben?
    **Antwort:** Nein. In Kärnten geht das ohne Zustimmung nur an Ärzte, wenn sein Leben in Gefahr ist und er nicht zustimmen kann. -/
theorem frage_tochter_ktnheim :
    auskunftZulaessig false false .ja .ja false .ja = .nein ∧ auskunftZulaessig false false .ja .ja true .ja = .ja := by
  decide

open KtnHG.Betriebspflichten in
/-- **Frage:** Muss das Heim in Kärnten in den Betriebsrichtlinien auch regeln, was bei einem Stromausfall geschieht?
    **Antwort:** Ja. Seit November 2022 gehört ein Sicherheitskonzept für den Stromausfall dazu. -/
theorem frage_stromausfall :
    fehlendeInhalte false ⟨2027, 1, 4⟩ [.personenkreis, .dienstleistungsangebot, .organisation, .betreuungskonzept, .kompetenzen,
      .personalkonzept] = some [.sicherheitskonzept] := by
  decide

open KtnHG.Betriebspflichten in
/-- **Frage:** Eine frühere Reinigungskraft eines Kärntner Heimes, die kein eigenes gesetzliches Berufsgeheimnis hat, möchte erzählen,
    was sie dort über die Gesundheit eines Bewohners erfahren hat. Bindet sie noch die Verschwiegenheit des Heimgesetzes?
    **Antwort:** Ja, für das, was sie nur aus dieser Arbeit weiß und soweit keine Melde- oder Anzeigepflicht und kein öffentliches
    Interesse die Offenlegung rechtfertigt. Für Berufe mit eigenem Geheimnis (etwa die Pflege) gilt statt dessen deren Gesetz. -/
theorem frage_ehemalige :
    verschwiegenheit false true .ja .ja false .nein = .ja ∧ verschwiegenheit false true .ja .ja true .nein = .nein ∧
      verschwiegenheit true true .ja .ja false .nein = .nein := by
  decide

open KtnHG.Uebergang in
/-- **Frage:** Ein Heim in Kärnten war vor 1996 nach dem Sozialhilfegesetz bewilligt, der Träger hat die Verpflichtungserklärung nie abgegeben.
    Gilt die alte Bewilligung noch?
    **Antwort:** Nein. Sie ist nach Ablauf eines Jahres erloschen. -/
theorem frage_altbewilligung :
    altbewilligungBleibt none .ja = .nein := by
  decide

end AustrianLawLean.Fragen.KtnHeimAufsicht

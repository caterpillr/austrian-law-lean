import AustrianLawLean.BgldEUBAG.Vorwarnung
import AustrianLawLean.TirBQAnpV.Anpassung

/-!
# Fragen: Anerkennung von Berufsqualifikationen und Meldefristen in Tirol und im Burgenland

Beispielfragen an `BgldEUBAG.Vorwarnung` (Burgenländisches EU-Berufsangelegenheiten-Gesetz, § 9) und `TirBQAnpV.Anpassung`
(Tiroler Verordnung über Anpassungslehrgänge und Eignungsprüfungen, §§ 6, 8, 9). Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.DienstleistungBerufe2

/-! ## Tirol -/

open AustrianLawLean.TirBQAnpV in
/-- **Frage:** Ich möchte in Tirol als Bergwanderführer anerkannt werden. Darf die Ausübung unter Aufsicht im Anpassungslehrgang
    fünf Wochen dauern?
    **Antwort:** Nein. Die Ausübung unter Leitung und Aufsicht darf nach § 6 Abs 1 lit a der Tiroler Verordnung im Ausmaß von
    höchstens vier Wochen liegen; der Lehrgang insgesamt kann mit Ausbildungslehrgang und Prüfung länger dauern. -/
theorem frage_tirol_bergwanderfuehrer_fuenf_wochen :
    ausuebungInnerhalbHoechstdauer .bergwanderfuehrer 5 = false := by
  decide

open AustrianLawLean.TirBQAnpV in
/-- **Frage:** Ich mache in Tirol einen Anpassungslehrgang als Sozialbetreuer. Ich habe ihn einmal wiederholt und bin wieder
    durchgefallen. Muss ich ihn noch einmal wiederholen?
    **Antwort:** Nein. Nach § 8 Abs 5 darf ein Anpassungslehrgang höchstens einmal wiederholt werden. Was dann mit der
    Anerkennung geschieht, regelt die Verordnung nicht: Das ist offen. -/
theorem frage_tirol_sozial_zweiter_versuch :
    sozialLehrgangNaechsterSchritt true 1 = some .keineWeitere := by
  decide

open AustrianLawLean.TirBQAnpV in
/-- **Frage:** Ich habe die Eignungsprüfung für den Sozialbetreuungsberuf in Tirol zweimal wiederholt und bin wieder nicht
    bestanden. Darf ich sie noch einmal wiederholen?
    **Antwort:** Nein. Nach § 9 Abs 5 darf die Eignungsprüfung höchstens zweimal wiederholt werden. -/
theorem frage_tirol_eignung_dritte_wiederholung :
    eignungWiederholungZulaessig 2 = some false := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldEUBAG.Vorwarnung in
/-- **Frage:** Die zuständige Behörde im Burgenland untersagt mir am Mittwoch, dem 3. 3. 2027, die Arbeit in der
    Kinderbetreuung. Genügt es, wenn sie die anderen EU-Staaten am Samstag, dem 6. 3. 2027, darüber unterrichtet?
    **Antwort:** Ja, das sind die drei Tage nach der Entscheidung. Am Montag, dem 8. 3., ist offen, ob es noch genügt, am
    Dienstag, dem 9. 3., nicht mehr. Unterrichtet werden über die Verbindungsstelle auch die EWR-Staaten und die Schweiz, sobald
    diese am Binnenmarkt-Informationssystem teilnimmt (§ 9 Abs 1 und 2 Bgld. EU-BA-G). -/
theorem frage_bgld_untersagung_frist :
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ = some .offen ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 9⟩ = some .nein := by
  decide +kernel

open AustrianLawLean.BgldEUBAG.Vorwarnung in
/-- **Frage:** Ich habe im Burgenland die Anerkennung meiner Berufsqualifikation beantragt. Am Montag, dem 1. 3. 2027, liegt der
    Behörde eine rechtskräftige Gerichtsentscheidung vor, dass ich gefälschte Nachweise verwendet habe. Genügt es, wenn sie die
    anderen EU-Staaten am Donnerstag, dem 4. 3. 2027, benachrichtigt?
    **Antwort:** Ja, die Frist sind drei Tage nach dem Vorliegen der Entscheidung; am Freitag, dem 5. 3., wäre es zu spät. Ob
    dafür der Tag zählt, an dem die Entscheidung bei der Behörde einlangt, sagt das Gesetz nicht ausdrücklich
    (§ 9 Abs 4 Bgld. EU-BA-G). -/
theorem frage_bgld_faelschung_frist :
    rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.DienstleistungBerufe2

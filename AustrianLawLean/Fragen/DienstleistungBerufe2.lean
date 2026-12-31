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
/-- **Frage:** Die Behörde im Burgenland untersagt einer Berufsangehörigen im Bereich der Kinderbetreuung am Mittwoch, dem
    3. 3. 2027, die Ausübung ihres Berufes. Bis wann muss das Land die anderen EU-Staaten darüber unterrichten?
    **Antwort:** Ja, spätestens am Samstag, dem 6. 3. 2027 (§ 9 Abs 2: drei Tage nach der Entscheidung). Ob eine Übermittlung am
    Montag, dem 8. 3. 2027, noch genügt, ist offen: Das Gesetz sagt nicht, ob das Ende auf den nächsten Werktag rückt. Die Angaben
    gehen an die Behörden der EU-Mitgliedstaaten, der EWR-Vertragsstaaten und der Schweiz. -/
theorem frage_bgld_untersagung_frist :
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ false = some .ja ∧
    rechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ false = some .offen := by
  decide +kernel

open AustrianLawLean.BgldEUBAG.Vorwarnung in
/-- **Frage:** Ich habe die Anerkennung meiner Berufsqualifikation im Burgenland beantragt. Ein Gericht stellt rechtskräftig fest,
    dass ich gefälschte Berufsnachweise verwendet habe. Muss das Burgenland die anderen EU-Staaten informieren?
    **Antwort:** Ja. Nach § 9 Abs 4 ist die Benachrichtigung binnen drei Tagen nach dem Vorliegen der rechtskräftigen Entscheidung
    zu geben; das Modell rechnet ab dem Tag, an dem sie bei der Behörde einlangt (Lesart, siehe `BgldEUBAG.Vorwarnung`). -/
theorem frage_bgld_faelschung_frist :
    rechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ false = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.DienstleistungBerufe2

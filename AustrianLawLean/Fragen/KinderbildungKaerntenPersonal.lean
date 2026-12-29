import AustrianLawLean.KKBBG.Anstellung
import AustrianLawLean.KKBBG.Bewilligung
import AustrianLawLean.KKBBG.Aufsicht

/-!
# Fragen: Personal, Bewilligung und Aufsicht in Kärntner Kindergärten und Horten

Beispielfragen an die Module zum Kärntner Kinderbildungs- und -betreuungsgesetz. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbildungKaerntenPersonal

open AustrianLawLean.KKBBG.Anstellung in
/-- **Frage:** Können Sie in Kärnten mit Bachelor Elementarpädagogik und zwei ununterbrochenen Dienstjahren ohne
Leitungslehrgang Kindergartenleiterin werden, wenn Sie am 30. Dezember 2026 angestellt werden?
**Antwort:** Ja, soweit es die fachlichen Erfordernisse betrifft (§§ 27 und 28 K-KBBG). Ab dem 31. Dezember 2026 ist das
offen. Diese Erleichterung ist im Kärntner Gesetz befristet. -/
theorem frage_kaernten_bachelor_leitung :
    leitungFachlich ⟨2026, 12, 30⟩ .kindergartenOderTagesstaette ⟨[.bachelor], 24, 0⟩ = some .ja ∧
      leitungFachlich ⟨2026, 12, 31⟩ .kindergartenOderTagesstaette ⟨[.bachelor], 24, 0⟩ = some .offen := by decide

open AustrianLawLean.KKBBG.Anstellung in
/-- **Frage:** Galt das in Kärnten auch schon im August 2026?
**Antwort:** Nein. Die Aufzählung des § 28 Abs 1 nannte den Bachelor damals noch nicht. -/
theorem frage_kaernten_bachelor_august :
    leitungFachlich ⟨2026, 8, 31⟩ .kindergartenOderTagesstaette ⟨[.bachelor], 24, 0⟩ = some .nein := by decide

open AustrianLawLean.KKBBG.Anstellung in
/-- **Frage:** Darf in Kärnten eine Person ohne pädagogische Ausbildung allein eine Hortgruppe übernehmen, wenn niemand mit
den regulären Voraussetzungen zu finden ist?
**Antwort:** Nein. Ohne einschlägige pädagogische Berufsausbildung geht es nur neben einer Person, die § 32 erfüllt
(§ 34 Abs 1 lit c K-KBBG). -/
theorem frage_kaernten_hort_allein :
    ersatz ⟨2027, 1, 1⟩ .nein (.hort false .nein) musterErsatz = some .nein := by decide

open AustrianLawLean.KKBBG.Bewilligung in
/-- **Frage:** Dürfen Sie in Kärnten nach der Anzeige eines Umbaus den geänderten Betrieb führen, wenn die Landesregierung drei
Monate lang nicht reagiert?
**Antwort:** Ja, wenn Ihre Anzeige rechtzeitig und mängelfrei eingelangt ist und die Frist nicht verlängert wurde (§ 8 Abs 4
K-KBBG). Steht das nicht fest, bleibt es offen. Ob der Umbau baurechtlich erlaubt ist, ist damit nicht gesagt. -/
theorem frage_kaernten_schweigen_umbau :
    abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .ja .keine ⟨2027, 5, 11⟩ = some .ja ∧
      abweichenderBetrieb ⟨2027, 1, 1⟩ (some ⟨2027, 2, 8⟩) .offen .keine ⟨2027, 5, 11⟩ = some .offen := by decide +kernel

open AustrianLawLean.KKBBG.Bewilligung in
/-- **Frage:** Gilt in Kärnten eine neue Kindergarten-Bewilligung als erteilt, wenn die Behörde drei Monate lang nicht
entscheidet?
**Antwort:** Nein. Ohne Bewilligung ist der Betrieb nicht zulässig (§ 6 Abs 1 K-KBBG). -/
theorem frage_kaernten_schweigen_bewilligung :
    betriebZulaessig ⟨2027, 6, 1⟩ false false false = some .nein := by decide

open AustrianLawLean.KKBBG.Aufsicht in
/-- **Frage:** Beginnt in Kärnten die Aufsicht über ein Schulkind im Hort schon, wenn es das Haus betritt und sich noch
niemand um das Kind kümmert?
**Antwort:** Nein, nach § 16 Abs 2 lit b K-KBBG erst mit der ordnungsgemäßen Anmeldung beim pädagogischen Personal. -/
theorem frage_kaernten_hort_anmeldung :
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterSchulkind with ordnungsgemaessAngemeldet := false } = some .nein := by decide

end AustrianLawLean.Fragen.KinderbildungKaerntenPersonal

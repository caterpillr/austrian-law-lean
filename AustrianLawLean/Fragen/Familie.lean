import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.VKG.Karenz
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.FLAG.Familienbeihilfe

/-!
# Fragen: Familie

Beispielfragen an die Module von AP 13. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Familie

/-! ## Einvernehmliche Scheidung -/

open EheG.Scheidung in
/-- **Frage:** Mein Mann und ich leben seit fünf Monaten getrennt und sind uns über alles einig, auch über
    die Scheidung. Können wir uns schon einvernehmlich scheiden lassen? Und wie ist es nach einem halben
    Jahr? **Antwort:** Nein, noch nicht. Nach § 55a EheG muss die eheliche Lebensgemeinschaft seit mindestens
    einem halben Jahr aufgehoben sein; nach sechs Monaten, wenn beide die unheilbare Zerrüttung zugestehen
    und die schriftliche Vereinbarung geschlossen ist, dann ja. -/
theorem frage_einvernehmlich_frist :
    einvernehmlicheScheidung 5 true true true ⟨true, true, true⟩ = .zuFrueh ∧
    einvernehmlicheScheidung 6 true true true ⟨true, true, true⟩ = .scheidung := by
  decide

open EheG.Scheidung in
/-- **Frage:** Wir sind seit einem Jahr getrennt, uns über die Scheidung einig und haben ein gemeinsames
    Kind. Genügt es, wenn wir Obsorge und Kontakte regeln, oder brauchen wir auch eine Vereinbarung über
    den Unterhalt und das Vermögen? **Antwort:** Ja, es braucht mehr. Die Ehe darf nach § 55a Abs 2 EheG
    nur geschieden werden, wenn eine schriftliche Vereinbarung auch die Unterhaltspflicht gegenüber den
    gemeinsamen Kindern, die unterhaltsrechtlichen Beziehungen der Ehegatten und ihre gesetzlichen
    vermögensrechtlichen Ansprüche regelt (soweit dazu nicht schon eine rechtskräftige Entscheidung
    vorliegt). -/
theorem frage_einvernehmlich_vereinbarung :
    einvernehmlicheScheidung 12 true true true ⟨true, false, false⟩ = .vereinbarungFehlt ∧
    einvernehmlicheScheidung 12 true true true ⟨true, true, true⟩ = .scheidung := by
  decide

/-! ## Schwangerschaft und Kündigung -/

open MSchG.Mutterschutz in
/-- **Frage:** Ich bin im vierten Monat schwanger und mein Arbeitgeber weiß es. Darf er mich kündigen?
    **Antwort:** Nein. Nach § 10 MSchG ist die Kündigung während der Schwangerschaft und bis zum Ablauf von
    vier Monaten nach der Entbindung rechtsunwirksam, wenn dem Dienstgeber die Schwangerschaft bekannt
    ist; sie wäre nur wirksam, wenn das Gericht vorher zugestimmt hat (zum Beispiel bei
    Betriebsstilllegung). Wusste er es nicht, wird die Kündigung unwirksam, sobald Sie die Schwangerschaft
    binnen fünf Arbeitstagen nach der Kündigung bekanntgeben. -/
theorem frage_kuendigung_schwanger :
    kuendigung .schwanger true false false = .rechtsunwirksam ∧
    kuendigung .schwanger false true false = .rechtsunwirksam ∧
    kuendigung .schwanger true false true = .wirksamMitGerichtszustimmung := by
  decide

/-! ## Karenz und Kinderbetreuungsgeld -/

open VKG.Karenz in
/-- **Frage:** Meine Frau bleibt nach der Geburt zehn Monate in Karenz. Darf ich danach bis zum
    24. Lebensmonat unseres Kindes in Karenz gehen? Und könnte ich es allein bis zum 24. Lebensmonat?
    **Antwort:** Ja, wenn Sie die Karenz teilen: Dann verlängert sich der Anspruch nach § 3 Abs 1 VKG auf
    den 24. Lebensmonat, jeder Teil muss mindestens zwei Monate dauern, höchstens zweimal darf geteilt
    werden. Allein (ohne Teilung) wären es nur 22 Lebensmonate, ab dem 3. Lebensmonat also höchstens
    zwanzig Monate; als Alleinerziehender 24. -/
theorem frage_vater_karenz_24 :
    pruefung 2 ⟨.mutter, 2, [10, 12], false, false⟩ = .zulaessig ∧
    pruefung 2 ⟨.vater, 2, [21], false, false⟩ = .zuLang ∧
    pruefung 2 ⟨.vater, 2, [20], false, false⟩ = .zulaessig ∧
    pruefung 2 ⟨.vater, 2, [22], false, true⟩ = .zulaessig ∧
    pruefung 2 ⟨.vater, 2, [23], false, true⟩ = .zuLang := by
  decide

open KBGG.Kinderbetreuungsgeld in
/-- **Frage:** Ich beziehe 150 Tage Kinderbetreuungsgeld, mein Mann 100 Tage. Bekommen wir den
    Partnerschaftsbonus? Und wenn wir 150 und 124 Tage beziehen? **Antwort:** Nein bei 150 und 100 Tagen,
    denn nach § 5b KBGG muss jeder Elternteil mindestens 124 Tage beziehen und der eine mindestens 40 %,
    der andere höchstens 60 %. Bei 150 und 124 Tagen (45 % zu 55 %) ja: 500 Euro je Elternteil als
    Einmalzahlung. -/
theorem frage_partnerschaftsbonus :
    partnerschaftsbonus 150 100 = false ∧ partnerschaftsbonus 150 124 = true ∧
    partnerschaftsbonusCent = 50000 := by
  decide

/-! ## Familienbeihilfe -/

open FLAG.Familienbeihilfe in
/-- **Frage:** Unsere Tochter ist 22 und studiert, die vorgesehene Studienzeit hat sie um ein Semester
    überschritten, 16 ECTS-Punkte hat sie im letzten Studienjahr geschafft, ihr zu versteuerndes
    Einkommen liegt bei 15 000 Euro im Jahr. Bekommen wir noch Familienbeihilfe? **Antwort:** Ja. Nach § 2
    Abs 1 lit b FLAG besteht der Anspruch bis zum 24. Lebensjahr, wenn die Studienzeit pro Studienabschnitt
    um nicht mehr als ein Semester überschritten wird und ab dem zweiten Studienjahr die Leistung
    (16 ECTS-Punkte) nachgewiesen ist; ein Einkommen bis 17 212 Euro im Jahr schadet nach § 5 Abs 1 FLAG
    nicht. Es sind 200,40 Euro im Monat (Beträge 2026). Bei zwei Semestern Überschreitung nein. -/
theorem frage_beihilfe_tochter_studium :
    anspruch ⟨22, false⟩ (some ⟨true, 1, false, true⟩) = .berufsausbildung ∧
    anspruch ⟨22, false⟩ (some ⟨true, 2, false, true⟩) = .studienzeitUeberschritten ∧
    kuerzungEuro 15000 true = 0 ∧ monatsbetrag [⟨22, false⟩] = 20040 := by
  decide

end AustrianLawLean.Fragen.Familie

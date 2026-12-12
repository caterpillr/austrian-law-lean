import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.VKG.Karenz
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.FLAG.Kalender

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

open FLAG.Kalender FLAG.Familienbeihilfe in
/-- **Frage:** Unser Sohn ist am 31. Mai 2023 geboren und wird erst am letzten Tag des Monats drei. Bekommen wir
    für Mai 2026 schon die höhere Familienbeihilfe von 148 Euro? **Antwort:** Ja. Nach § 8 Abs 2 lit b FLAG gilt der
    höhere Betrag „ab Beginn des Kalendermonats, in dem“ das Kind das 3. Lebensjahr vollendet, also für den ganzen
    Mai 2026; für April 2026 sind es noch 138,40 Euro (Beträge 2026). -/
theorem frage_beihilfe_dritter_geburtstag_ende_mai :
    grundbetragImMonat .amGeburtstag ⟨2023, 5, 31⟩ (monatsnummer 2026 5) = 14800 ∧
    grundbetragImMonat .mitAblaufVortag ⟨2023, 5, 31⟩ (monatsnummer 2026 5) = 14800 ∧
    grundbetragImMonat .amGeburtstag ⟨2023, 5, 31⟩ (monatsnummer 2026 4) = 13840 ∧
    grundbetragImMonat .mitAblaufVortag ⟨2023, 5, 31⟩ (monatsnummer 2026 4) = 13840 := by
  decide

open FLAG.Kalender in
/-- **Frage:** Unsere Tochter studiert und ist am 1. März 2002 geboren; am 1. März 2026 wird sie 24. Die
    übrigen Voraussetzungen des § 2 Abs 1 lit b sind erfüllt, sie ist nicht erheblich behindert, und keine
    Verlängerung nach § 2 Abs 1 lit g, i, j oder k greift. Bekommen wir für März 2026 noch Familienbeihilfe?
    **Antwort:** Offen. Nach § 2 Abs 1 lit b FLAG endet der Anspruch mit dem Monat, in dem sie das 24. Lebensjahr
    vollendet (§ 10 Abs 2). Ordnet man die Vollendung dem Geburtstag zu (VwGH 2601/77, zum FamLAG: „Ein Lebensjahr
    wird am Geburtstag vollendet“), ist das der März, und März 2026 zählt noch; das ist die Lesart des Modells.
    Überträgt man VwGH 95/08/0240 (zum AlVG: vollendet „mit Ablauf des dem […] Geburtstag VORANGEHENDEN Tages“),
    ist das der Februar, und März 2026 zählt nicht mehr (Analogie); 95/08/0240 nennt 2601/77 selbst als
    abweichend. Eine Entscheidung zum FLAG für am Monatsersten Geborene wurde nicht gefunden. Für Februar 2026 ja nach beiden Lesarten. Wäre sie
    am 2. März geboren, wäre die Antwort für März 2026 nach beiden Lesarten ja. -/
theorem frage_beihilfe_vierundzwanzig_am_ersten :
    altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 3) = true ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 3) = false ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 2) = true ∧
    altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 2) = true ∧
    altersgrenzeImMonat .mitAblaufVortag ⟨2002, 3, 2⟩ 24 (monatsnummer 2026 3) = true ∧
    altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 2⟩ 24 (monatsnummer 2026 3) = true := by
  decide

open FLAG.Familienbeihilfe in
/-- **Frage:** Unser Sohn ist 21, in Berufsausbildung, er ist unser einziges Kind, und wir bekommen für ihn das
    ganze Jahr 2026 Familienbeihilfe (12 mal 200,40 Euro, keine erhöhte Beihilfe); das 19. Lebensjahr hat er vor
    2026 vollendet. Er verdient nebenbei und hat 2026 ein zu versteuerndes Einkommen von 19 616 Euro, ohne die
    Bezüge, die nach § 5 Abs 1 Satz 4 lit a bis e FLAG außer Betracht bleiben. Bleibt uns noch etwas von der Beihilfe für 2026? **Antwort:** Ja, aber
    nur 80 Cent. Nach § 5 Abs 1 FLAG verringert sich die Beihilfe um den 17 212 Euro übersteigenden Betrag, hier um
    2 404 Euro von 2 404,80 Euro. Ab 19 617 Euro Einkommen bliebe nichts. -/
theorem frage_beihilfe_einkommen_wegfall :
    jahresbeihilfeNachKuerzungCent (12 * 20040) 19616 true = 80 ∧
    jahresbeihilfeNachKuerzungCent (12 * 20040) 19617 true = 0 := by
  decide

open FLAG.Familienbeihilfe in
/-- **Frage:** Wir haben fünf Kinder und bekommen für alle fünf Familienbeihilfe, ein sechstes kommt. Steigen die Geschwisterzuschläge dadurch stärker als
    beim fünften Kind? **Antwort:** Nein. Nach § 8 Abs 3 FLAG stiegen die Zuschläge mit dem fünften Kind
    insgesamt um 66,10 Euro im Monat, mit dem sechsten nur um 65,90 Euro (sechs mal 43,40 statt fünf mal
    38,90 Euro). Erst das siebente Kind brächte 181,30 Euro mehr Zuschlag. Dazu kommt jeweils der Betrag für
    das neue Kind selbst (Beträge 2026). -/
theorem frage_beihilfe_sechstes_kind :
    zuschlagZuwachs 4 = 6610 ∧ zuschlagZuwachs 5 = 6590 ∧ zuschlagZuwachs 6 = 18130 ∧
    zuschlagZuwachs 5 < zuschlagZuwachs 4 := by
  decide

end AustrianLawLean.Fragen.Familie

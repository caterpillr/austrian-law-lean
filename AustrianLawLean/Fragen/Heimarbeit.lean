import AustrianLawLean.HeimarbG.Entgelt
import AustrianLawLean.HeimarbG.Urlaub
import AustrianLawLean.HeimarbG.Pflichten
import AustrianLawLean.HeimarbG.UrlaubEnde
import AustrianLawLean.HeimarbG.Aufloesung

/-!
# Fragen: Heimarbeit

Beispielfragen an die Module `HeimarbG/Entgelt.lean`, `HeimarbG/Urlaub.lean`, `HeimarbG/Pflichten.lean`,
`HeimarbG/UrlaubEnde.lean` und `HeimarbG/Aufloesung.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module,
besonders die Rundung auf ganze Cent und die Lesarten der Fristen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heimarbeit

/-! ## Heimarbeit: Entgelt, Urlaub und Pflichten des Auftraggebers -/

open HeimarbG.Entgelt in
/-- **Frage:** Ich nähe zuhause im Auftrag einer Firma und habe in einem Halbjahr 5 000 € Arbeitsentgelt erzielt (ohne Unkostenzuschläge). Steht mir dafür Feiertagsentgelt
    zu, und wie viel? **Antwort:** Ja, 200 €. Das Feiertagsentgelt ist bei Heimarbeitern ein Zuschlag von 4 vH auf die Entgelte des Berechnungszeitraums (§ 18 Abs 2 und 3 HeimarbG); für Angehörige der
    evangelischen Kirche AB und HB, der Altkatholischen und der Evangelisch-methodistischen Kirche sind es 4 1/3 vH, im Beispiel (abgerundet) 216,66 €. **Annahme:** Kein Urlaubsentgelt und
    kein Entgelt wegen Krankheit im Zeitraum. -/
theorem frage_feiertagsentgelt :
    feiertagsentgeltCent (feiertagsgrundlage ⟨500000, 0, 0, 0, 0⟩) false = 20000 ∧
    feiertagsentgeltCent (feiertagsgrundlage ⟨500000, 0, 0, 0, 0⟩) true = 21666 := by decide

open HeimarbG.Entgelt in
/-- **Frage:** Der Auftraggeber hat mich zur Abholung der Arbeit bestellt, ich war pünktlich da, musste aber 30 Minuten warten. Bekomme ich die Wartezeit bezahlt, wenn mein Stundenlohn 12 €
    beträgt? **Antwort:** Nein. Erst eine Wartezeit, die 30 Minuten übersteigt, ist zu vergüten (§ 13 Abs 2 HeimarbG); bei 31 Minuten wären es dann aber alle 31 Minuten, also 6,20 €. -/
theorem frage_wartezeit : wartezeitVerguetungCent 30 1200 true = 0 ∧ wartezeitVerguetungCent 31 1200 true = 620 := by decide

open HeimarbG.Urlaub in
/-- **Frage:** Ich arbeite seit sechs Monaten ununterbrochen als Heimarbeiterin für denselben Auftraggeber. Habe ich schon Urlaub verdient, und wie viel? **Antwort:** Ja, 15 Werktage. Der erste
    Anspruch entsteht nach sechs Monaten (§ 20 Abs 1 HeimarbG); zweieinhalb Werktage je Monat (§ 20 Abs 3). Nach fünf Monaten wäre es noch kein Anspruch (die Monate zählen aber auf den nächsten). -/
theorem frage_urlaub_sechs_monate :
    ausmassHalbeWerktage 6 6 = some 30 ∧ ausmassHalbeWerktage 5 5 = none := by decide

open HeimarbG.Urlaub in
/-- **Frage:** Meine Urlaubsansprüche aus dem Beschäftigungsjahr, das am 31. Dezember 2026 geendet hat: Kann ich sie am 31. Dezember 2028 noch einklagen? **Antwort:** Ja, sogar noch am 2. Jänner 2029. Die Frist
    von zwei Jahren ab dem Ende des Beschäftigungsjahres (§ 21 Abs 5 HeimarbG) endet am 31. Dezember 2028. Das ist ein Sonntag, der 1. Jänner ist ein Feiertag; darum genügt die Klage am Dienstag, dem 2. Jänner 2029.
    Am 3. Jänner ist der Anspruch verjährt, wenn der Auftraggeber zum Verbrauch aufgefordert und auf die Verjährung hingewiesen hat. Hat er das nie getan, ist offen, ob der Urlaub verjährt: Für
    Heimarbeit haben die Gerichte das noch nicht entschieden. Ebenso wenig ist entschieden, ob beim Urlaub ein freier letzter Tag die Frist verlängert. Wer sichergehen will, klagt vor dem 31. Dezember 2028. -/
theorem frage_urlaub_verjaehrung :
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 12, 31⟩ false false = .nein ∧
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ false false = .nein ∧
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ false true = .ja ∧
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ false false = .offen := by decide +kernel

open HeimarbG.Pflichten in
/-- **Frage:** Darf mir der Auftraggeber am Stephanstag (26. Dezember 2026) Heimarbeit liefern? **Antwort:** Nein. An Sonntagen und an den Feiertagen des Arbeitsruhegesetzes darf Heimarbeit weder
    ausgegeben noch abgeholt werden (§ 12 HeimarbG); der 26. Dezember ist ein Feiertag, auch wenn er auf einen Samstag fällt. Am Heiligen Abend (24. Dezember, kein Feiertag nach dem ARG) ginge es. -/
theorem frage_stephanstag : ausgabeVerboten ⟨2026, 12, 26⟩ = true ∧ ausgabeVerboten ⟨2026, 12, 24⟩ = false := by decide

open HeimarbG.Pflichten in
/-- **Frage:** Mein Kind (acht Jahre, im gemeinsamen Haushalt) ist krank, ich brauche acht Tage zur Pflege. Bekomme ich für alle acht Tage Entgeltersatz? **Antwort:** Nein, nur für sechs Tage, und nur einmal im Kalenderjahr
    (§ 26 Abs 1 HeimarbG), von der Krankenversicherung, nicht vom Auftraggeber. **Annahme:** Ich bin nach § 122 ASVG versichert und habe im Kalenderjahr noch keinen Entgeltersatz bezogen. -/
theorem frage_pflegefall : pflegefallTage 8 true true true false = some 6 := by decide

open HeimarbG.UrlaubEnde in
/-- **Frage:** Ich war im Urlaub eine Woche krank. Zählen diese Tage trotzdem als Urlaub? **Antwort:** Nein, wenn die Erkrankung länger als drei
    Kalendertage gedauert hat: Die Werktage, an denen ich deshalb arbeitsunfähig war, werden nicht angerechnet (§ 21a Abs 1 HeimarbG). **Annahmen:**
    nicht vorsätzlich oder grob fahrlässig herbeigeführt, keine dem Erholungszweck widersprechende Erwerbstätigkeit, rechtzeitig mitgeteilt, Urlaub
    im Inland, ärztliches Zeugnis rechtzeitig vorgelegt. Ohne Nachweis (ärztliches Zeugnis oder Bestätigung des
    Krankenversicherungsträgers) zählen die Tage als Urlaub. -/
theorem frage_krank_im_urlaub :
    nichtAngerechneteWerktage musterKrankheit = some 4 ∧
    nichtAngerechneteWerktage { musterKrankheit with nachweis := .keiner } = some 0 := by decide

open HeimarbG.UrlaubEnde in
/-- **Frage:** Mein Heimarbeitsverhältnis endet am 30. Juni 2027, und ich habe noch offenen Urlaub. Bekomme ich Geld dafür? **Antwort:** Ja. Es
    gebührt eine Urlaubsentschädigung in der Höhe des Urlaubsentgelts samt den aliquoten Teilen von Urlaubszuschuss und Weihnachtsremuneration,
    und für die noch nicht von einem Urlaubsanspruch erfasste Zeit eine Abfindung (§ 23 Abs 1 und 2 HeimarbG). Im Beispiel 1 150 € Entschädigung
    und 600 € Abfindung. **Annahmen:** Die Beträge für Urlaubsentgelt und Sonderzahlungen sind vorgegeben, ich habe die Sonderzahlungen nicht durch
    eine eigene Kündigung ohne Einhaltung der Frist oder durch grundlose Ablehnung weiterer Aufträge verloren, und Abfindung und Entschädigung
    treffen zusammen. -/
theorem frage_urlaub_bei_ende : beiLoesung musterLoesung = some ⟨60000, some 115000, false⟩ := by decide

open HeimarbG.Aufloesung in
/-- **Frage:** Ich habe zehn Jahre Heimarbeit geleistet, der Auftraggeber löst das Verhältnis auf. Habe ich Anspruch auf Abfertigung? **Antwort:**
    Ja, das Vierfache des monatlichen Durchschnittsverdienstes samt 14 vH Zuschlag (§ 27b HeimarbG, § 23 AngG). Im Beispiel (12 000 € im
    letzten Arbeitsjahr) 4 560 €. Löse ich selbst ohne wichtigen Grund auf, besteht sie nur ausnahmsweise (§ 23a AngG). **Annahmen:** Mich trifft
    kein Verschulden an der Auflösung; das Modell wendet § 27b auch auf
    Verhältnisse an, die nach 2002 begonnen haben, weil das BMSVG Heimarbeiter nicht nennt (Lesart). -/
theorem frage_abfertigung :
    monatsgrundlageCent ⟨1200000, 0, 0, 0, 0⟩ 12 = some 114000 ∧
    abfertigung (.erklaerungAuftraggeber .nein) ⟨2027, 6, 30⟩ 120 114000 false = some (.betrag 456000) ∧
    abfertigung (.erklaerungHeimarbeiter .nein) ⟨2027, 6, 30⟩ 120 114000 false = some .vorbehalt23a := by decide

open HeimarbG.Aufloesung in
/-- **Frage:** Ich habe grundlos abgelehnt, innerhalb der 30 Tage noch einen Auftrag anzunehmen. Ist damit auch meine Abfertigung weg?
    **Antwort:** Offen. Die aliquoten Teile von Urlaubszuschuss und Weihnachtsremuneration sind verloren (§ 27a Abs 8 HeimarbG); über die
    Abfertigung sagt diese Stelle nichts, und das Modell entscheidet es nicht. -/
theorem frage_weigerung_abfertigung :
    abfertigung .grundloseWeigerung ⟨2027, 6, 30⟩ 120 114000 false = some .nichtGeregelt ∧
    verliertSonderzahlungen .grundloseWeigerung .offen = .ja := by decide

end AustrianLawLean.Fragen.Heimarbeit

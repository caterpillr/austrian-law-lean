import AustrianLawLean.ZivMediatG.Antrag
import AustrianLawLean.ZivMediatG.Ausbildung
import AustrianLawLean.ZivMediatG.Ausbildungseinrichtung
import AustrianLawLean.ZivMediatG.Gremien
import AustrianLawLean.ZivMediatG.Eintragung
import AustrianLawLean.ZivMediatG.Hemmung
import AustrianLawLean.ZivMediatG.Pflichten

/-!
# Fragen: Mediation in Zivilrechtssachen

Beispielfragen an die Module zum Zivilrechts-Mediations-Gesetz (`ZivMediatG/Eintragung.lean`, `ZivMediatG/Hemmung.lean`,
`ZivMediatG/Pflichten.lean`, `ZivMediatG/Antrag.lean`, `ZivMediatG/Ausbildung.lean`, `ZivMediatG/Ausbildungseinrichtung.lean`,
`ZivMediatG/Gremien.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Mediation

/-! ## Mediation in Zivilrechtssachen -/

open ZivMediatG.Eintragung in
/-- **Frage:** Ich bin Rechtsanwältin, 27 Jahre alt, habe eine Mediationsausbildung und eine Haftpflichtversicherung mit 400 000 Euro Versicherungssumme. Kann ich mich schon in die Liste der Mediatoren eintragen lassen?
    **Antwort:** Nein. Anspruch auf Eintragung hat nur, wer das 28. Lebensjahr vollendet hat (§ 9 Abs 1 Z 1 ZivMediatG); das Lebensjahr gilt mit dem Beginn des 28. Geburtstages als vollendet (§ 903 Satz 1 ABGB, Lesart des Modells). Am Tag vor dem 28. Geburtstag ist die Eintragung zu versagen, am 28. Geburtstag selbst (hier 14. 12. 2026) ist sie einzutragen, sofern Vertrauenswürdigkeit und Qualifikation feststehen. -/
theorem frage_eintragung_mit_siebenundzwanzig :
    musterBewerber.eintragung ⟨2026, 12, 13⟩ = .nein ∧ musterBewerber.eintragung ⟨2026, 12, 14⟩ = .ja := by decide

open ZivMediatG.Eintragung in
/-- **Frage:** Ich bin Notar und möchte Mediator werden, habe aber keine Ausbildung in Mediation. Ersetzt mein Beruf die Ausbildung?
    **Antwort:** Nicht allein. Nach dem VwGH ersetzt die Ausbildung zu einem Quellberuf wie dem Notariat die Ausbildung zum Mediator nicht gänzlich oder weitgehend; dass auch ein Angehöriger eines Quellberufs eine grundlegende Ausbildung in Mediation braucht, begründet der VwGH mit § 34 iVm § 29 (VwGH 2006/06/0220, Rechtssatz X04; für § 9 insgesamt eine Analogie). Die Kenntnisse aus dem Beruf sind nach § 10 Abs 2 zu berücksichtigen; wie weit sie die Ausbildung ergänzen, ist eine Wertung, die das Modell dem Aufrufer überlässt: Es kennt keinen Quellberuf als Feld, die Qualifikation ist dort die Wertung der Ausbildung in Mediation, und ohne sie (verneint) ist der Bewerber nicht qualifiziert, ohne Entscheidung bleibt es offen. -/
theorem frage_notar_ohne_ausbildung :
    ({ mediationsausbildung := .nein } : Qualifikation).fachlich = .nein ∧ ({} : Qualifikation).fachlich = .offen := by decide

open ZivMediatG.Hemmung in
/-- **Frage:** Meine Forderung (Verjährungsfrist drei Jahre ab 31. März 2024) verjährt am 31. März 2027. Ich mache mit dem Gegner vom 1. Dezember 2026 bis 15. Februar 2027 eine Mediation bei einem eingetragenen Mediator, die gehörig fortgesetzt wird. Verjährt sie trotz der Mediation schon am 31. März 2027?
    **Antwort:** Nein, die Verjährung ist gehemmt, und nach der Rechnung des Modells endet sie erst am 16. Juni 2027: Der Hemmungszeitraum von 77 Tagen (beide Randtage mitgezählt, Lesart des Modells) wird an das Ende angehängt (§ 22 Abs 1 ZivMediatG). Ob die Mediation „gehörig fortgesetzt“ wurde, ist eine Wertung; das Modell nimmt sie hier als bejaht an. Wäre sie verneint, ist offen, ob die Hemmung dann nie eintrat oder bis zum letzten gehörigen Tag galt; das Ende liegt dann zwischen zwei Tagen (`lesarten_unterscheiden_beispiel`). -/
theorem frage_verjaehrung_gehemmt :
    musterMediation.hemmungWirkt = .ja ∧
    musterMediation.verjaehrungsende 3 ⟨2024, 3, 31⟩ = some (.am (AVG.Fristen.tagNr 2027 6 16)) ∧
    musterMediation.nichtVerjaehrt 3 ⟨2024, 3, 31⟩ ⟨2027, 3, 31⟩ = some .ja := by decide +kernel

open ZivMediatG.Hemmung in
/-- **Frage:** Wir haben die Mediation bei einer Mediatorin gemacht, die nicht in die Liste der Mediatoren eingetragen ist. Wird dadurch die Verjährung gehemmt?
    **Antwort:** Nein. § 22 Abs 1 ZivMediatG hemmt nur durch eine Mediation „durch einen eingetragenen Mediator“; die Mediation durch eine nicht eingetragene Person ist zulässig, hemmt aber nicht (VwGH 2006/06/0220, Rechtssatz X01). Das gilt unabhängig davon, ob die Mediation gehörig fortgesetzt wurde. -/
theorem frage_nicht_eingetragen :
    ∀ m : Mediation, m.eingetragenerMediator = false → m.hemmungWirkt = .nein :=
  fun m h => (nicht_eingetragen_keine_hemmung m h ⟨2027, 1, 1⟩).1

open ZivMediatG.Pflichten in
/-- **Frage:** Unsere Mediation bei einem eingetragenen Mediator ist beendet. Darf der Mediator jetzt für eine von uns beiden im selben Konflikt als Anwalt tätig werden, um die Einigung umzusetzen?
    **Antwort:** Ja, aber nur mit Zustimmung aller betroffenen Parteien (und im Rahmen seiner beruflichen Befugnisse) und nur zur Umsetzung des Mediationsergebnisses (§ 16 Abs 1 Satz 3 ZivMediatG; ob es eine Umsetzung ist, ist eine Wertung). Fehlt die Zustimmung einer Partei, dann nein; während der Mediation darf er im Konflikt in keinem Fall vertreten oder beraten. -/
theorem frage_mediator_nach_mediation :
    darfTaetigSein .nach .ja true true = .ja ∧ darfTaetigSein .nach .ja true false = .nein ∧
    darfTaetigSein .waehrend .ja true true = .nein := by decide

open ZivMediatG.Pflichten in
/-- **Frage:** Der eingetragene Mediator hat unsere vertraulichen Angaben seinem Bekannten erzählt und uns dadurch geschadet. Wird er verfolgt, solange ich die Verfolgung nicht verlange?
    **Antwort:** Nein, solange der Verletzte die Verfolgung nicht verlangt: Die Tat nach § 31 ZivMediatG ist nur auf Verlangen des Verletzten zu verfolgen (Abs 3). Strafbar im Sinn der Strafdrohung des § 31 ist sie trotzdem, wenn das berechtigte Interesse verletzt, keine Rechtfertigung nach Abs 2 gegeben ist und Vorsatz und Schuld vorliegen (im Beispiel angenommen; ein Verfahren gegen den Mediator ist damit nicht entschieden); die Freiheitsstrafe reicht bis zu sechs Monaten oder die Geldstrafe bis zu 360 Tagessätzen. -/
theorem frage_verschwiegenheit_ohne_anzeige :
    { musterOffenbarung with verlangen := false }.strafbar = .ja ∧
    { musterOffenbarung with verlangen := false }.verfolgbar = .nein ∧
    musterOffenbarung.verfolgbar = .ja ∧ hoechstTagessaetze = 360 ∧ hoechstFreiheitsstrafeMonate = 6 := by decide

/-! ## Ausbildung, Antrag und Ausbildungseinrichtungen -/

open ZivMediatG.Ausbildung in
/-- **Frage:** Ich bin Rechtsanwältin mit abgelegter Anwaltsprüfung. Reichen für mich weniger Stunden Mediationsausbildung?
    **Antwort:** Ja, weniger als bei der Grundausbildung reicht: Nach Anlage 2 der ZivMediat-AV sind es mindestens 136 Einheiten Theorie und 84 anwendungsorientierte, zusammen 220, statt 365 nach der Anlage 1; die einzelnen Inhalte haben eigene Mindestzahlen, davon drei Einzelsupervisionen; im Einzelfall kann sich nach § 3 der Verordnung etwas anderes ergeben. Ohne abgelegte Berufsprüfung gilt die Anlage 1. -/
theorem frage_ausbildung_rechtsanwaeltin :
    (⟨.rechtsberuf, true, false, 0⟩ : Berufslage).anlage = .zwei ∧ summe .zwei false theorieInhalte = 136 ∧
    summe .zwei false praxisInhalte = 84 ∧ summe .eins false theorieInhalte + summe .eins false praxisInhalte = 365 ∧
    (⟨.rechtsberuf, false, false, 0⟩ : Berufslage).anlage = .eins := by decide

open ZivMediatG.Ausbildung in
/-- **Frage:** Ich habe nach meiner Grundausbildung (Anlage 1) eine Einheit im Inhalt „Grundzüge rechtlicher Bestimmungen“ zu wenig. Reicht das?
    **Antwort:** Offen. Es hängt von der Anrechnung aus Ihrem sonstigen Beruf ab: Die Anlage 1 verlangt 40 Einheiten; was fehlt, kann sich nach § 10 Abs 2 ZivMediatG (§ 5 ZivMediat-AV: Kenntnisse aus der Berufsausbildung und Konfliktpraxis) vermindern, und darüber wird im Einzelfall entschieden. Ist die Anrechnung verneint, reicht es nicht. -/
theorem frage_eine_einheit_zu_wenig :
    genuegt .eins false einRechtZuWenig 3 .offen = .offen ∧ genuegt .eins false einRechtZuWenig 3 .nein = .nein := by decide

open ZivMediatG.Ausbildung in
/-- **Frage:** Ich habe 2004 eine Ausbildung mit 200 Einheiten gemacht, den Antrag aber erst 2026 gestellt. Hilft mir die Übergangsregel noch?
    **Antwort:** Nein. § 34 ZivMediatG gilt nur für Anträge bis 30. Dezember 2004; für spätere Anträge zählt die Ausbildung nach § 29 und der Verordnung. -/
theorem frage_uebergang_spaet : uebergang34 ⟨2026, 3, 1⟩ 120 80 .ja = .nein := by decide

open ZivMediatG.Antrag in
/-- **Frage:** Ich reiche meinen Antrag am 16. Dezember 2026 ein und habe eine Strafregisterbescheinigung vom 15. September. Geht das?
    **Antwort:** Nein, wenn die Vertrauenswürdigkeit nicht schon Voraussetzung Ihres sonstigen Berufs ist: Die Bescheinigung darf nicht älter als drei Monate sein (§ 11 Abs 2 ZivMediatG); das Modell misst am Antragstag (Lesart), und die drei Monate endeten mit dem 15. Dezember. -/
theorem frage_strafregister_zu_alt :
    strafregisterGenuegt false (some musterBescheinigung) ⟨2026, 12, 16⟩ = some .nein ∧
    strafregisterGenuegt true none ⟨2026, 12, 16⟩ = none := by decide

open ZivMediatG.Antrag in
/-- **Frage:** Mein Fortbildungszeitraum wäre im Juni 2020 geendet. Hatte ich länger Zeit?
    **Antwort:** Ja, bis 31. Dezember 2021: § 20 zweiter Satz (Fassung 2020) verlängerte Zeiträume, die am 16. März 2020 noch nicht abgelaufen waren und vor dem 1. Jänner 2021 endeten. Ein Zeitraum, der erst 2021 endete, wurde nicht verlängert. -/
theorem frage_fortbildung_2020 :
    zeitraumEnde ⟨2020, 6, 30⟩ = ⟨2021, 12, 31⟩ ∧ zeitraumEnde ⟨2021, 6, 30⟩ = ⟨2021, 6, 30⟩ := by decide

open ZivMediatG.Ausbildungseinrichtung in
/-- **Frage:** Wir sind eine eingetragene Ausbildungseinrichtung. Reicht es, wenn unser Bericht über 2028 am 2. Juli 2029 einlangt?
    **Antwort:** Ja, am Montag, 2. Juli 2029, ist er noch rechtzeitig: Die Frist läuft bis 1. Juli (§ 27 ZivMediatG), und weil das ein Sonntag ist, endet sie nach der Lesart des Modells erst am Montag (§ 33 Abs 2 AVG bzw. Art 5 EuFrÜb). -/
theorem frage_jahresbericht : berichtRechtzeitig .einrichtung 2028 ⟨2029, 7, 2⟩ = some .ja := by decide +kernel

open ZivMediatG.Ausbildungseinrichtung in
/-- **Frage:** Wir führen nur einen eingetragenen Lehrgang, keine Einrichtung. Können wir ihn für weitere zehn Jahre verlängern lassen?
    **Antwort:** Offen. § 25 Abs 1 ZivMediatG nennt nur Ausbildungseinrichtungen; für Lehrgänge sagt das Gesetz an dieser Stelle nichts, und das Modell entscheidet es nicht. -/
theorem frage_lehrgang_verlaengern : antragRechtzeitig .lehrgang ⟨2031, 3, 1⟩ ⟨2030, 6, 1⟩ = none := rfl

open ZivMediatG.Gremien in
/-- **Frage:** Im Beirat für Mediation steht es bei der Abstimmung 6 zu 6. Ist der Vorschlag angenommen?
    **Antwort:** Nein. Bei Stimmengleichheit ist ein Vorschlag abgelehnt (§ 6 Abs 3 ZivMediatG); der Vorsitzende hat kein Stimmrecht, das ihn entscheiden ließe. -/
theorem frage_beirat_gleichstand : beschlossen 27 14 6 6 = some .nein := by decide

end AustrianLawLean.Fragen.Mediation

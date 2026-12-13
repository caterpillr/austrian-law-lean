import AustrianLawLean.WWFSG.Beguenstigte
import AustrianLawLean.WWFSG.Eigenmittelersatz
import AustrianLawLean.WWFSG.Finanzierungsbeitrag

/-!
# Fragen: Geförderte Wohnung in Wien

Beispielfragen an die Module zum Wiener Wohnbauförderungs- und Wohnhaussanierungsgesetz (`WWFSG/Beguenstigte.lean`,
`WWFSG/Eigenmittelersatz.lean`, `WWFSG/Finanzierungsbeitrag.lean`). Die Beträge der Einkommensgrenzen sind die Grundbeträge
des Gesetzes ohne die jährliche Aufwertung nach dem Verbraucherpreisindex; die geltende Grenze ist daher höher. Die Antworten
gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wohnbaufoerderung

/-! ## Geförderte Wohnung in Wien -/

open WWFSG.Beguenstigte in
/-- **Frage:** Wir sind zu zweit und wollen eine geförderte Mietwohnung in Wien. Unser Haushaltseinkommen beträgt genau 53 200 Euro im Jahr. Sind wir begünstigte Personen?
    **Antwort:** Ja, nach den Grundbeträgen des Gesetzes ohne Aufwertung: Bei zwei Personen sind es 38 000 Euro, bei einer Mietwohnung 140 vH davon, also 53 200 Euro, und die Grenze ist eingehalten, wenn das Einkommen sie nicht übersteigt (§ 11 Abs 1 Z 2, Abs 2 und 3 WWFSG). Mit einem Cent mehr nicht. Annahme: Sie wollen die Wohnung zur Befriedigung Ihres dringenden Wohnbedürfnisses regelmäßig verwenden (Wertung `ja`, § 11 Abs 1 Z 1); die Aufwertung der Beträge ist hier nicht berücksichtigt. -/
theorem frage_miete_grenze :
    pruefen none (beispielMiete 5320000 .ja) = .beguenstigt ∧
    pruefen none (beispielMiete 5320001 .ja) = .einkommenUeberGrenze := by decide

open WWFSG.Beguenstigte in
/-- **Frage:** Wir sind zu zweit und kaufen eine geförderte Eigentumswohnung in Wien. Dürfen wir mehr verdienen als bei einer Mietwohnung?
    **Antwort:** Ja: Bei Eigentumswohnungen, Eigenheimen und Kleingartenwohnhäusern sind es 160 statt 140 vH des Betrags nach § 11 Abs 2, bei zwei Personen nach den Grundbeträgen 60 800 statt 53 200 Euro (§ 11 Abs 3 WWFSG). Annahme: Aufwertung nicht berücksichtigt. -/
theorem frage_eigentum_mehr :
    hoechstzulaessig none 2 .eigentumswohnung = some 6080000 ∧ hoechstzulaessig none 2 .mietwohnung = some 5320000 := by decide

open WWFSG.Beguenstigte in
/-- **Frage:** Ich möchte einen geförderten Geschäftsraum in Wien mieten. Gilt dafür die Einkommensgrenze für begünstigte Personen?
    **Antwort:** Nein: Die Bestimmungen über begünstigte Personen gelten nicht für Geschäftsräume (§ 11 Abs 6 WWFSG). Das Modell sagt damit weder „begünstigt“ noch „über der Grenze“, sondern „nicht anwendbar“. -/
theorem frage_geschaeftsraum :
    pruefen none { beispielMiete 99999999 .ja with wohnform := .geschaeftsraum } = .nichtAnwendbar := by decide

open WWFSG.Finanzierungsbeitrag in
/-- **Frage:** Ich habe beim Einzug in eine geförderte Wiener Mietwohnung 20 000 Euro Finanzierungsbeitrag gezahlt und ziehe nach zwölf vollen Jahren aus. Bekomme ich den vollen Betrag zurück?
    **Antwort:** Nein, 17 600 Euro: Der Beitrag wird um 1 vH je Jahr ab der Benützungsbewilligung vermindert (§ 69 Abs 2 WWFSG). Annahme (Lesart): linear vom geleisteten Betrag, volle Jahre, gerundet auf den Cent; das Gesetz sagt dazu nichts Näheres. Ist die Bauvereinigung gemeinnützig (Wohnungsgemeinnützigkeitsgesetz), gilt dieser Anspruch nicht (Abs 5). -/
theorem frage_rueckzahlung :
    anspruch false 2000000 12 = .betrag 1760000 ∧ anspruch true 2000000 12 = .keinNachAbs2 := by decide

open WWFSG.Finanzierungsbeitrag in
/-- **Frage:** Ich habe zum Einzug ein Eigenmittelersatzdarlehen aufgenommen, von dem noch 4 000 Euro aushaften. Meine Rückzahlung des Finanzierungsbeitrags beträgt 17 600 Euro. Bekomme ich die 17 600 Euro ausgezahlt?
    **Antwort:** Nein, 13 600 Euro: Die Rückforderungsansprüche gelten in Höhe der Aushaftung als dem Land Wien abgetreten (§ 17 Abs 5 Satz 2 WWFSG), und der Vermieter hat vorerst das aushaftende Darlehen vom Finanzierungsbeitrag abzudecken (§ 18 Abs 4). Annahme: Der Rückzahlungsanspruch nach § 69 Abs 2 ist ein solcher Rückforderungsanspruch (Anwendung). -/
theorem frage_darlehen_abdecken :
    aufteilen 1760000 400000 = ⟨400000, 1360000, 0⟩ := by decide

end AustrianLawLean.Fragen.Wohnbaufoerderung

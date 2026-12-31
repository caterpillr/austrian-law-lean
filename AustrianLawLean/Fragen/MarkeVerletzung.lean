import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.MarkSchG.Durchsetzung
import AustrianLawLean.MarkSchG.Strafen

/-!
# Fragen: Markenverletzung, Abmahnung und Strafe

Fragen kleiner Betriebe und von Privatpersonen: was nach einer Abmahnung droht, ob man Markenware weiterverkaufen darf, was bei unwissentlich
verkaufter Fälschung gilt, wann der Betrieb für Mitarbeiter einsteht, wie lange Ansprüche bestehen und ob eine Markenverletzung strafbar ist
(Markenschutzgesetz 1970). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MarkeVerletzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MarkSchG.Verletzung AustrianLawLean.MarkSchG.Ansprueche AustrianLawLean.MarkSchG.Durchsetzung
  AustrianLawLean.MarkSchG.Strafen

/-- **Frage:** Ich habe in Österreich eine Abmahnung wegen einer Marke bekommen. Muss ich zahlen? **Antwort:** Offen, das hängt davon ab, ob Sie die
    Marke im geschäftlichen Verkehr unbefugt benutzt haben. Dann kann der Inhaber zuerst Unterlassung verlangen, auch ohne Verschulden. Ein
    angemessenes Entgelt schulden Sie ebenfalls ohne Verschulden; Schadenersatz oder Ihren Gewinn kann er stattdessen nur bei Verschulden
    verlangen, das Doppelte des Entgelts nur bei grober Fahrlässigkeit oder Vorsatz. Ob Sie Abmahnkosten zahlen müssen, regelt das
    Markenschutzgesetz nicht; das ist hier nicht beantwortet. -/
theorem frage_abmahnung_zahlen :
    unterlassungsklage true false = true ∧ ansprueche false .vorsatz = ⟨false, false, false⟩ ∧ ansprueche true .keines = ⟨true, false, false⟩ ∧
    ansprueche true .leicht = ⟨true, true, false⟩ ∧ ansprueche true .grob = ⟨true, true, true⟩ := by decide

private def weiterverkauf : Benutzung :=
  { zeichen := .gleich, waren := .gleich, verwechslungsgefahr := .ja, bekannt := .nein, ausnutzungOderBeeintraechtigung := .nein,
    imEwrInVerkehrGebracht := true, berechtigteGruende := .nein }

/-- **Frage:** Darf ich in Österreich gebrauchte Markenware oder Originalware weiterverkaufen? **Antwort:** Ja, wenn die Ware vom Markeninhaber oder mit
    seiner Zustimmung im EWR in den Verkehr gebracht wurde und keine berechtigten Gründe gegen den Weiterverkauf sprechen, etwa eine
    veränderte oder verschlechterte Ware (§ 10b MSchG). Für Ware, die nicht so in den EWR kam, hilft diese Regel nicht. -/
theorem frage_originalware_weiterverkaufen :
    hatVerbotsrecht weiterverkauf = .nein ∧ verbot weiterverkauf = .erschoepft ∧
    hatVerbotsrecht { weiterverkauf with imEwrInVerkehrGebracht := false } = .ja ∧
    hatVerbotsrecht { weiterverkauf with berechtigteGruende := .ja } = .ja := by decide

private def unwissend : Tat := ⟨.marke .ja, .ja, .nein, .nein, .nein, .nein⟩

/-- **Frage:** Ich habe in Österreich ohne Wissen gefälschte Ware verkauft. Mache ich mich strafbar? **Antwort:** Nein, wenn Sie es wirklich nicht
    wussten: Wer die Fälschung ernstlich für möglich hält und sich damit abfindet, handelt aber schon vorsätzlich (§ 5 Abs 1 StGB).
    Zivilrechtlich kann der Inhaber auch ohne Verschulden Unterlassung und ein angemessenes Entgelt verlangen; bei Fahrlässigkeit stattdessen
    Schadenersatz oder Ihren Gewinn, bei grober Fahrlässigkeit das doppelte Entgelt. Auch die Vernichtung der Ware kann er begehren, wenn kein
    schonenderes, ihm zumutbares Mittel besteht. -/
theorem frage_unwissentlich_gefaelschte_ware :
    unwissend.strafbar = .nein ∧ ({ unwissend with vorsaetzlich := .ja } : Tat).strafbar = .ja ∧ unterlassungsklage true false = true ∧
    ansprueche true .keines = ⟨true, false, false⟩ ∧ ansprueche true .leicht = ⟨true, true, false⟩ ∧ ansprueche true .grob = ⟨true, true, true⟩ ∧
    vernichtung .eingriffsgegenstand .nein .nein .offen = .besteht ∧
    vernichtung .eingriffsgegenstand .nein .ja .ja = .ausgeschlossen := by decide

/-- **Frage:** Haftet mein Betrieb in Österreich, wenn ein Mitarbeiter eine fremde Marke verletzt? **Antwort:** Ja, auf Unterlassung, wenn die Verletzung
    im Betrieb geschieht und kein Privatgeschäft ohne Vorteil für Sie ist. Ein angemessenes Entgelt schulden Sie, außer Sie haben weder
    davon gewusst noch einen Vorteil daraus gezogen. Schadenersatz trifft Sie nach dieser Regel nur, wenn Sie die Verletzung kannten oder
    kennen mussten (§ 54 MSchG). -/
theorem frage_haftung_fuer_mitarbeiter :
    (⟨.ja, .ja, .nein⟩ : Tat54).unterlassung true = .besteht ∧ (⟨.ja, .ja, .ja⟩ : Tat54).unterlassung true = .nichtAusDieser ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .ja .nein .ja = .besteht ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .ja .nein .nein = .nichtAusDieser ∧
    inhaberHaftetNach53 .ja .nein .ja = .besteht ∧ inhaberHaftetNach53 .ja .nein .nein = .nichtAusDieser := by decide

/-- **Frage:** Wie lange kann der Inhaber einer Marke in Österreich Geld von mir verlangen? **Antwort:** Drei Jahre ab dem Zeitpunkt, zu dem er Schaden und
    Verletzer kennt; fällt das Ende auf ein Wochenende oder einen Feiertag, bis zum nächsten Werktag. Kennt er den Schaden oder den Verletzer
    nicht, läuft diese kurze Frist nicht, sein Recht erlischt dann nach 30 Jahren. Eine rechtzeitige Klage auf Rechnungslegung hält die Frist
    offen, solange ihr Verfahren läuft. Vergleichsgespräche oder ein Anerkenntnis können die Frist hemmen oder unterbrechen, dann ist ein späteres Ergebnis offen.
    Bei einer gewerbsmäßigen (vorsätzlichen) Markenverletzung sind es für Schadenersatz bis zu 30 Jahre, und zwar gegen den Täter selbst und
    gegen eine Gesellschaft wie die GmbH, wenn ihr Organ (etwa der Geschäftsführer) die Tat begangen hat; gegen andere gilt die lange Frist
    nicht. Ob sie auch für Entgelt und Gewinn gilt, ist offen. -/
theorem frage_wie_lange_geld :
    geldklageRechtzeitig markenfall .entgelt .dritter none false false ⟨2029, 3, 5⟩ = .ja ∧
    geldklageRechtzeitig markenfall .entgelt .dritter none false false ⟨2029, 3, 6⟩ = .nein ∧
    geldklageRechtzeitig markenfall .entgelt .dritter none false true ⟨2029, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig { markenfall with schaediger := {} } .entgelt .dritter none false false ⟨2040, 3, 6⟩ = .ja ∧
    geldklageRechtzeitig { markenfall with schaediger := {} } .entgelt .dritter none false false ⟨2056, 3, 3⟩ = .nein ∧
    geldklageRechtzeitig markenfall .entgelt .dritter (some ⟨⟨2029, 3, 5⟩, .ja, none⟩) false false ⟨2030, 1, 8⟩ = .ja ∧
    geldklageRechtzeitig { markenfall with vorsatzstraftat := true } .schadenersatz .selbst none false false ⟨2040, 3, 6⟩ = .ja ∧
    geldklageRechtzeitig { markenfall with vorsatzstraftat := true } .schadenersatz .juristischePersonOrganTat none false false ⟨2040, 3, 6⟩ =
      .ja ∧
    geldklageRechtzeitig { markenfall with vorsatzstraftat := true } .gewinn .selbst none false false ⟨2040, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig { markenfall with vorsatzstraftat := true } .schadenersatz .dritter none false false ⟨2040, 3, 6⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ist eine Markenverletzung in Österreich strafbar? **Antwort:** Ja, wer im geschäftlichen Verkehr vorsätzlich eine Marke verletzt, dem droht
    eine Geldstrafe bis zu 360 Tagessätzen, bei gewerbsmäßiger Begehung Freiheitsstrafe bis zu zwei Jahren. Verfolgt wird nur auf Verlangen
    des Verletzten, der selbst Privatanklage erheben muss; hat er ausdrücklich verzichtet oder verziehen, ist er dazu nicht berechtigt
    (§§ 60 und 60a MSchG, § 71 Abs 4 StPO). -/
theorem frage_ist_markenverletzung_strafbar :
    ware.strafbar = .ja ∧ ware.hoechststrafe = .geldstrafe 360 ∧
    ({ ware with gewerbsmaessig := .ja } : Tat).hoechststrafe = .freiheitsstrafe 24 ∧
    ({ ware with imGeschaeftlichenVerkehr := .nein } : Tat).strafbar = .nein ∧
    verfolgungAusgeschlossen true false false = .nichtAusDieser ∧ verfolgungAusgeschlossen false false false = .ausgeschlossen ∧
    verfolgungAusgeschlossen true true false = .ausgeschlossen ∧ verfolgungAusgeschlossen true false true = .ausgeschlossen := by decide

/-- **Frage:** Ich habe jahrelang zugesehen, wie jemand in Österreich eine ähnliche eingetragene Marke benutzt, die jünger ist als
    meine. Kann ich ihn noch klagen? **Antwort:** Offen, das hängt davon ab. Haben Sie die Benutzung fünf aufeinanderfolgende Jahre nach der
    Eintragung seiner Marke in Kenntnis geduldet, können Sie ihm die Benutzung für diese Waren mit Ihrer älteren Marke nicht mehr verbieten,
    außer er hat die Marke bösgläubig angemeldet. Vor Ablauf der fünf Jahre
    sperrt diese Regel Ihre Klage nicht (§ 58 Abs 1 MSchG). -/
theorem frage_geduldet_noch_klagen :
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .ausgeschlossen ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .ja .ja = .nichtAusDieser ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = .nichtAusDieser ∧
    verwirkung .registriert (some ⟨2023, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .nichtAusDieser := by decide +kernel

end AustrianLawLean.Fragen.MarkeVerletzung

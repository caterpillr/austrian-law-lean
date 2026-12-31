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
    Marke wirklich unbefugt benutzt haben. Wenn ja, schulden Sie ein angemessenes Entgelt, auch ohne Verschulden. Schadenersatz oder Ihren
    Gewinn kann der Inhaber nur bei Verschulden stattdessen verlangen, das Doppelte des Entgelts nur bei grober Fahrlässigkeit oder Vorsatz. -/
theorem frage_abmahnung_zahlen :
    ansprueche false .vorsatz = ⟨false, false, false⟩ ∧ ansprueche true .keines = ⟨true, false, false⟩ ∧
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

/-- **Frage:** Ich habe in Österreich ohne Wissen gefälschte Ware verkauft. Mache ich mich strafbar? **Antwort:** Nein, strafbar ist nur, wer die Marke
    vorsätzlich verletzt. Zivilrechtlich kann der Inhaber trotzdem Unterlassung verlangen und ein angemessenes Entgelt. Auch die Vernichtung
    der gefälschten Ware kann er begehren, wenn kein schonenderes, ihm zumutbares Mittel besteht. -/
theorem frage_unwissentlich_gefaelschte_ware :
    unwissend.strafbar = .nein ∧ unterlassungsklage true false = true ∧ ansprueche true .keines = ⟨true, false, false⟩ ∧
    vernichtung .eingriffsgegenstand .nein .nein .offen = .besteht ∧
    vernichtung .eingriffsgegenstand .nein .ja .ja = .ausgeschlossen := by decide

/-- **Frage:** Haftet mein Betrieb in Österreich, wenn ein Mitarbeiter eine fremde Marke verletzt? **Antwort:** Ja, auf Unterlassung, wenn die Verletzung
    im Betrieb geschieht und kein Privatgeschäft ohne Vorteil für Sie ist. Ein angemessenes Entgelt schulden Sie, außer Sie haben weder
    davon gewusst noch einen Vorteil daraus gezogen. Schadenersatz trifft Sie nach dieser Regel nur, wenn Sie die Verletzung kannten oder
    kennen mussten (§ 54 MSchG). -/
theorem frage_haftung_fuer_mitarbeiter :
    (⟨.ja, .ja, .nein⟩ : Tat54).unterlassung true = .besteht ∧ (⟨.ja, .ja, .ja⟩ : Tat54).unterlassung true = .nichtAusDieser ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .nein .ja = .besteht ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .nein .nein = .nichtAusDieser ∧
    inhaberHaftetNach53 .ja .nein .ja = .besteht ∧ inhaberHaftetNach53 .ja .nein .nein = .nichtAusDieser := by decide

/-- **Frage:** Wie lange kann der Inhaber einer Marke in Österreich Geld von mir verlangen? **Antwort:** Drei Jahre ab dem Zeitpunkt, zu dem er Schaden und
    Verletzer kennt, gerechnet bis zum nächsten Werktag. Eine Klage auf Rechnungslegung, die er rechtzeitig einbringt und gehörig fortsetzt,
    hält die Frist auch für das Geld offen. Stammt der Schaden aus einer vorsätzlichen Straftat mit mehr als einem Jahr Strafdrohung, etwa
    aus gewerbsmäßiger Markenverletzung, sind es bis zu 30 Jahre. -/
theorem frage_wie_lange_geld :
    geldklageRechtzeitig markenfall none .nein ⟨2029, 3, 5⟩ = some .ja ∧ geldklageRechtzeitig markenfall none .nein ⟨2029, 3, 6⟩ = some .nein ∧
    geldklageRechtzeitig markenfall (some ⟨2029, 3, 5⟩) .ja ⟨2030, 1, 8⟩ = some .ja ∧
    geldklageRechtzeitig { markenfall with vorsatzstraftat := true } none .nein ⟨2040, 3, 6⟩ = some .ja := by decide +kernel

/-- **Frage:** Ist eine Markenverletzung in Österreich strafbar? **Antwort:** Ja, wer im geschäftlichen Verkehr vorsätzlich eine Marke verletzt, dem droht
    eine Geldstrafe bis zu 360 Tagessätzen, bei gewerbsmäßiger Begehung Freiheitsstrafe bis zu zwei Jahren. Verfolgt wird das nur, wenn der
    Verletzte es verlangt (§§ 60 und 60a MSchG). -/
theorem frage_ist_markenverletzung_strafbar :
    ware.strafbar = .ja ∧ ware.hoechststrafe = .geldstrafe 360 ∧
    ({ ware with gewerbsmaessig := .ja } : Tat).hoechststrafe = .freiheitsstrafe 24 ∧
    ({ ware with imGeschaeftlichenVerkehr := .nein } : Tat).strafbar = .nein ∧
    verfolgung true = .besteht ∧ verfolgung false = .ausgeschlossen := by decide

/-- **Frage:** Ich habe jahrelang zugesehen, wie jemand in Österreich eine ähnliche eingetragene Marke benutzt. Kann ich ihn noch klagen? **Antwort:**
    Nein, wenn Sie die Benutzung fünf aufeinanderfolgende Jahre nach der Eintragung seiner Marke in Kenntnis geduldet haben, soweit es um die
    benutzten Waren geht. Das gilt nicht, wenn er die Marke bösgläubig angemeldet hat. Solange die fünf Jahre nicht voll sind, hindert die
    Duldung Ihre Klage nicht. -/
theorem frage_geduldet_noch_klagen :
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .ausgeschlossen ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .ja .ja = .nichtAusDieser ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = .nichtAusDieser ∧
    verwirkung .registriert (some ⟨2023, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .nichtAusDieser := by decide +kernel

end AustrianLawLean.Fragen.MarkeVerletzung

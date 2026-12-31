import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.MarkSchG.Schranken
import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.UebertragungLizenz

/-!
# Fragen: Marke anmelden, erneuern, lizenzieren und den eigenen Namen verwenden

Fragen von Privatpersonen und kleinen Betrieben in Österreich zu Marken: ob sich ein Name schützen lässt, ob Firmenname oder
Domain genügen, was die Anmeldung kostet, wie man verlängert, wer klagen darf und ob der eigene Name frei bleibt (MSchG 1970 und
Patentamtsgebührengesetz). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Marke

open AustrianLawLean.Grundlagen (Datum)

open MarkSchG.Schutz in
/-- **Frage:** Kann ich meinen Namen als Marke in Österreich schützen lassen? **Antwort:** Offen. Wörter und auch Personennamen können
    Marken sein (§ 1 MSchG). Das Zeichen muss aber Waren eines Unternehmens von anderen unterscheiden können und darf nicht etwa bloß
    beschreibend oder üblich sein (§ 4 MSchG). Ein bloß beschreibendes Zeichen wird nur eingetragen, wenn es vor der Anmeldung in den
    beteiligten Verkehrskreisen Unterscheidungskraft erworben hat. -/
theorem frage_name_als_marke :
    let gut : Zeichen := {
      unterscheidungsgeeignet := .ja
      darstellbar := .ja
      ohneUnterscheidungskraft := .nein
      beschreibend := .nein
      ueblich := .nein
      sittenwidrig := .nein
      taeuschend := .nein
      sonstigerAusschluss := .nein }
    (registrierung {}).istOffen = true ∧ registrierung gut = .eintragbar ∧
    registrierung { gut with beschreibend := .ja, verkehrsdurchgesetzt := .nein } = .ausgeschlossen ∧
    registrierung { gut with beschreibend := .ja, verkehrsdurchgesetzt := .ja } = .eintragbarWegenVerkehrsdurchsetzung := by decide

open MarkSchG.Schutz in
/-- **Frage:** Reicht es, dass ich meinen Firmennamen oder meine Domain verwende, um in Österreich ein Markenrecht zu haben? **Antwort:** Nein. Das
    Markenrecht nach dem MSchG entsteht erst mit der Eintragung in das Markenregister (§ 2 Abs 1). Namen und Unternehmensbezeichnungen
    können nach anderen Gesetzen geschützt sein, etwa § 9 UWG oder § 43 ABGB. Darüber sagt diese Antwort nichts. -/
theorem frage_firmenname_oder_domain_genuegt : markenrechtBesteht false = false ∧ markenrechtBesteht true = true := by decide

open MarkSchG.Schutzdauer in
/-- **Frage:** Kann ich meine österreichische Marke noch erneuern, wenn die zehn Jahre schon abgelaufen sind? **Antwort:** Ja, sechs Monate lang, aber
    mit 20 % Zuschlag (§ 19 MSchG, § 24 Abs 2 Patentamtsgebührengesetz). Bei einer Einzelmarke sind das nach dem Gesetz 840 statt 700
    Euro. Die Schutzdauer läuft zehn Jahre ab dem Anmeldetag, nicht ab der Eintragung. Die Zahlung ist frühestens ein Jahr vor dem Ende
    möglich. -/
theorem frage_marke_nach_ablauf_erneuern :
    let f : Grundlagen.Fristende.Fristfunktion := .handlung .keine
    let e := schutzendeDatum ⟨2016, 3, 4⟩ 0
    e = ⟨2026, 3, 4⟩ ∧ zahlung f Grundlagen.Fristende.argKalender e ⟨2025, 3, 3⟩ = .zuFrueh ∧
    faelligerBetragCent .einzelmarke (zahlung f Grundlagen.Fristende.argKalender e ⟨2026, 3, 4⟩) = some 70000 ∧
    faelligerBetragCent .einzelmarke (zahlung f Grundlagen.Fristende.argKalender e ⟨2026, 9, 4⟩) = some 84000 ∧
    zahlung f Grundlagen.Fristende.argKalender e ⟨2026, 9, 5⟩ = .zuSpaet := by decide

open MarkSchG.Schutzdauer in
/-- **Frage:** Kostet eine Markenanmeldung in Österreich für jede Warenklasse extra? **Antwort:** Nein, bis zu drei Klassen kosten nach
    dem Gesetz gleich viel. Elektronisch sind das 250 Euro, schriftlich 270 Euro (§ 22 Patentamtsgebührengesetz). Ab der vierten Klasse
    kommen 75 Euro je Klasse dazu. Schriftengebühren kommen hinzu, und der Patentamtspräsident kann die Beträge durch Verordnung
    anheben. -/
theorem frage_anmeldung_je_klasse :
    anmeldegebuehrCent .einzelmarke true 1 = 25000 ∧ anmeldegebuehrCent .einzelmarke true 3 = 25000 ∧
    anmeldegebuehrCent .einzelmarke false 3 = 27000 ∧ anmeldegebuehrCent .einzelmarke true 4 = 32500 := by decide

open MarkSchG.UebertragungLizenz in
/-- **Frage:** Darf jemand, dem ich meine Marke lizenziert habe, selbst in Österreich wegen einer Verletzung klagen? **Antwort:** Nein, nicht ohne
    Ihre Zustimmung (§ 14 Abs 3 MSchG). Eine Ausnahme gilt für den ausschließlichen Lizenznehmer, wenn Sie nach ausdrücklicher
    Aufforderung nicht in angemessener Frist selbst klagen. Einer von Ihnen erhobenen Klage kann jeder Lizenznehmer beitreten. -/
theorem frage_lizenznehmer_klagt_selbst :
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨false, false, true, .ja⟩ = .nein ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨false, true, true, .ja⟩ = .ja ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨true, false, true, .ja⟩ = .ja ∧
    lizenznehmerDarfKlagen ⟨2027, 1, 4⟩ .eingetragen ⟨true, false, false, .ja⟩ = .nein ∧
    beitrittZurKlageDesInhabers ⟨2027, 1, 4⟩ .eingetragen true true = .ja := by decide

open MarkSchG.Schranken in
/-- **Frage:** Eine Firma hat meinen Familiennamen als Marke eintragen lassen. Darf ich ihn in meinem Geschäft in Österreich weiter verwenden?
    **Antwort:** Ja, wenn Sie selbst diesen Namen tragen und ihn so verwenden, wie es den anständigen Gepflogenheiten im Handel
    entspricht (§ 10 Abs 3 MSchG). Ob das zutrifft, hängt vom Einzelfall ab. Eine GmbH oder andere juristische Person kann sich auf
    diese Ausnahme nicht berufen. -/
theorem frage_eigener_name_trotz_marke :
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse true) .ja = .ja ∧
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse true) .nein = .nein ∧
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse true) .offen = .offen ∧
    schranke ⟨2027, 1, 4⟩ (.eigenerNameOderAdresse false) .ja = .nein := by decide

end AustrianLawLean.Fragen.Marke

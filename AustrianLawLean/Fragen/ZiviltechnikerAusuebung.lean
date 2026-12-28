import AustrianLawLean.ZTG.Ausuebung
import AustrianLawLean.ZTG.Erloeschen
import AustrianLawLean.ZTG.Gesellschaft
import AustrianLawLean.ZTG.Disziplinar
import AustrianLawLean.ZTG.Kammer

/-!
# Fragen: Ziviltechnikerinnen und Ziviltechniker im Beruf

Beispielfragen an die Module `ZTG/Ausuebung.lean`, `ZTG/Erloeschen.lean`, `ZTG/Gesellschaft.lean`, `ZTG/Disziplinar.lean` und
`ZTG/Kammer.lean` (Ziviltechnikergesetz 2019). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZiviltechnikerAusuebung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.ZTG.Ausuebung in
/-- **Frage:** Ich bin Ziviltechnikerin und fange als Angestellte in einem Baukonzern an, der auch plant. Darf ich daneben meine
    Befugnis ausüben? **Antwort:** Nein, solange die Tätigkeit auch zu Ihrem Befugnisumfang gehört und der Dienstgeber nicht
    selbst Ziviltechniker oder Ziviltechnikergesellschaft ist (§ 12 Abs 4 ZTG). Bei einem solchen Dienstgeber wäre es zulässig. -/
theorem frage_angestellt_baukonzern :
    darfAusuebenAm ⟨2026, 12, 28⟩ { musterLage with dienst := .privat true false } = some .nein ∧
    darfAusuebenAm ⟨2026, 12, 28⟩ { musterLage with dienst := .privat true true } = some .ja := by decide

open AustrianLawLean.ZTG.Ausuebung in
/-- **Frage:** Ich unterrichte an einer öffentlichen HTL und habe eine Befugnis. Darf ich sie ausüben? **Antwort:** Ja, das Dienstverhältnis
    als Lehrerin oder Lehrer hindert nicht (§ 12 Abs 6 ZTG). Ein Gewerbe mit überschneidender Tätigkeit wäre aber auch für
    Lehrpersonen unvereinbar (Abs 7). -/
theorem frage_htl_lehrer :
    darfAusuebenAm ⟨2026, 12, 28⟩ { musterLage with dienst := .oeffentlich, lehrer := true } = some .ja ∧
    darfAusuebenAm ⟨2026, 12, 28⟩ { musterLage with dienst := .oeffentlich, lehrer := true, ueberschneidendesGewerbe := true }
      = some .nein := by
  decide

open AustrianLawLean.ZTG.Erloeschen in
/-- **Frage:** Meine Befugnis ruht. Darf ich trotzdem an einem Architekturwettbewerb teilnehmen? **Antwort:** Ja
    (§ 16 Abs 8 ZTG). Leistungen anbieten oder öffentliche Urkunden errichten dürfen Sie nicht (Abs 7). -/
theorem frage_ruhend_wettbewerb :
    imRuhenZulaessigAm ⟨2026, 12, 28⟩ .wettbewerb = some true ∧ imRuhenZulaessigAm ⟨2026, 12, 28⟩ .leistung = some false ∧
    imRuhenZulaessigAm ⟨2026, 12, 28⟩ .urkunde = some false := by
  decide

open AustrianLawLean.ZTG.Erloeschen in
/-- **Frage:** Über mein Vermögen wurde am 10. März 2025 der Konkurs eröffnet. Ist meine Befugnis schon weg? **Antwort:** Offen,
    solange das Jahr läuft und kein Sanierungs- oder Zahlungsplan bestätigt ist: Bis 10. März 2026 entscheidet das Modell nicht.
    Ohne bestätigten Plan ist sie ab 11. März 2026 erloschen (§ 16 Abs 1 Z 4 ZTG). -/
theorem frage_konkurs :
    erlischtAm ⟨2025, 3, 10⟩ (.konkurs ⟨2025, 3, 10⟩ none ⟨2026, 3, 10⟩) = some .offen ∧
    erlischtAm ⟨2025, 3, 10⟩ (.konkurs ⟨2025, 3, 10⟩ none ⟨2026, 3, 11⟩) = some .ja := by decide +kernel

open AustrianLawLean.ZTG.Gesellschaft in
/-- **Frage:** Zwei Ziviltechniker wollen mit einer Ingenieurfirma, die kein Ziviltechniker ist, je zur Hälfte eine
    interdisziplinäre Gesellschaft gründen. Reicht das? **Antwort:** Ja, was die Mehrheit betrifft: Mindestens 50 Prozent der
    Anteile und Stimmrechte müssen bei Ziviltechnikern mit aufrechter Befugnis liegen (§ 37a Abs 3 ZTG, in dieser Form seit 28. Juli 2021). Die übrigen
    Voraussetzungen kommen dazu. -/
theorem frage_haelfte_haelfte :
    mehrheitErreicht ⟨2026, 12, 28⟩ 50 50 = some true ∧ mehrheitErreicht ⟨2026, 12, 28⟩ 49 51 = some false := by decide

open AustrianLawLean.ZTG.Gesellschaft in
/-- **Frage:** Kann unsere Ziviltechniker-GmbH einer Mitarbeiterin Prokura erteilen? **Antwort:** Nein, in der
    Ziviltechnikergesellschaft kann die Prokura nicht wirksam erteilt werden (§ 29 Abs 6 ZTG, hier ab 28. Juli 2021). -/
theorem frage_prokura : prokuraWirksam ⟨2026, 12, 28⟩ = some false := by decide

open AustrianLawLean.ZTG.Disziplinar in
/-- **Frage:** Ein Disziplinarvergehen ist am 10. März 2021 beendet worden, das Verfahren läuft seit 2025. Kann am 11. März 2026
    noch ein Erkenntnis ergehen? **Antwort:** Nein. Fünf Jahre nach Beendigung darf ein Erkenntnis nicht mehr gefällt oder
    vollstreckt werden (§ 94 Abs 4 ZTG). -/
theorem frage_verjaehrt : erkenntnisMoeglich ⟨2021, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein := by decide +kernel

open AustrianLawLean.ZTG.Disziplinar in
/-- **Frage:** Kann eine Disziplinarstrafe zur Bewährung ausgesprochen werden, etwa der Verlust der Befugnis? **Antwort:** Nein
    für den Verlust. Bedingte Nachsicht kommt nur bei Geldstrafe und Untersagung der Befugnisausübung in Betracht, mit höchstens drei
    Jahren Probezeit; ob sie gewährt wird, richtet sich nach den Kriterien des § 43 Abs 1 StGB (§ 95 Abs 2 ZTG). -/
theorem frage_bedingt :
    nachsichtAm ⟨2026, 5, 4⟩ .verlust 12 = some .nein ∧ nachsichtAm ⟨2026, 5, 4⟩ (.geld 500000) 36 = some .offen ∧
    nachsichtAm ⟨2026, 5, 4⟩ (.untersagung 12) 37 = some .nein := by decide

open AustrianLawLean.ZTG.Kammer in
/-- **Frage:** Ich bekomme eine Zuwendung zur Altersversorgung von 9 000 Euro im Monat aus einer direkten Leistungszusage, ohne ASVG-Anteil; die Höchstbeitragsgrundlage ist in diesem
    Beispiel 6 000 Euro. Wie hoch ist der Pensionssicherungsbeitrag? **Antwort:** 150 Euro im Monat, wenn die
    Höchstbeitragsgrundlage wie in diesem Beispiel 6 000 Euro ist: 5 Prozent auf die 3 000 Euro darüber
    (§ 117 Abs 13 ZTG). -/
theorem frage_pensionssicherung : beitragCentAm ⟨2026, 12, 1⟩ true 900000 600000 0 = some 15000 := by decide +kernel

end AustrianLawLean.Fragen.ZiviltechnikerAusuebung

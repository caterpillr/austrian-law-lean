import AustrianLawLean.BAO.Verzinsung205a
import AustrianLawLean.BAO.Aussetzung212a
import AustrianLawLean.BAO.Saeumnis
import AustrianLawLean.BAO.Nachsicht235
import AustrianLawLean.BAO.Rueckzahlung239
import AustrianLawLean.BAO.Gebarung213
import AustrianLawLean.BAO.Einbringung222
import AustrianLawLean.BAO.Beschwerde246

/-!
# Fragen: Steuerschuld und Ratenzahlung

Beispielfragen zum Zahlen, Aufschieben, Nachlassen und Zurückholen von Abgaben. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuerschuldUndRatenzahlung

open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)

/-- **Frage:** Ihnen wurden für 10 000 Euro Steuerschuld Raten bewilligt. Kostet der Aufschub Zinsen?
    **Antwort:** Ja, auf eine Bundesabgabe fallen Stundungszinsen an (§ 212 Abs 2 BAO). Angenommen ist ein Basiszinssatz von 1,53 % und
    ein ganzes Jahr 2025 ohne Tilgung. Dann sind es 602,25 Euro. -/
theorem frage_ratenzinsen :
    BAO.Verzinsung205a.stundungszinsen true 1000000 153 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = .betragCent 60225 := by
  decide +kernel

/-- **Frage:** Sie bekämpfen eine Nachforderung von 5 000 Euro mit Beschwerde. Können Sie erreichen, dass Sie vorerst nicht zahlen müssen?
    **Antwort:** Ja, auf Antrag ist die Einhebung auszusetzen (§ 212a BAO). Angenommen ist: Die ganze Nachforderung weicht von Ihrer
    Erklärung ab, die Beschwerde ist nicht wenig erfolgversprechend, und Sie gefährden die Einbringung nicht. Wäre Ihr Verhalten auf eine
    Gefährdung gerichtet, würde nichts ausgesetzt. -/
theorem frage_aussetzung :
    BAO.Aussetzung212a.aussetzung ⟨true, 500000, 500000, some 0, 0, .nein⟩ = .cent 500000 ∧
    BAO.Aussetzung212a.aussetzung ⟨true, 500000, 500000, some 0, 0, .ja⟩ = .cent 0 := by
  decide

/-- **Frage:** Sie haben rechtzeitig um Ratenzahlung angesucht, und deshalb darf vorerst nicht eingebracht werden. Fällt trotzdem ein
    Säumniszuschlag an?
    **Antwort:** Nein, soweit die Einbringung nach § 230 Abs 3 gehemmt ist, ist kein Säumniszuschlag zu entrichten (§ 217 Abs 4 lit b
    BAO). -/
theorem frage_zuschlag_bei_ansuchen (bundesabgabe : Bool) (z : BAO.Saeumnis.Zahlung) (c : Nat) :
    BAO.Saeumnis.ersterMitSperren kalender2026 bundesabgabe z ⟨false, true, false, false⟩ ≠ some (.festgesetzt c) :=
  BAO.Saeumnis.bao_abs4_nie_zuschlag kalender2026 bundesabgabe z _ (by decide) c

/-- **Frage:** Sie haben die Steuer schon bezahlt, halten sie aber für unbillig. Können Sie noch um Nachsicht ansuchen?
    **Antwort:** Ja, die Nachsicht gilt auch für bereits entrichtete Abgaben (§ 236 Abs 2 BAO). Ist die Einhebung unbillig, entscheidet
    die Behörde nach Ermessen. Ist sie nicht unbillig, gibt es keine Nachsicht. -/
theorem frage_nachsicht_nach_zahlung :
    BAO.Nachsicht235.nachsicht true false true .ja = .ermessen ∧
    BAO.Nachsicht235.nachsicht true false true .nein = .ausgeschlossen := by
  decide

/-- **Frage:** Ihnen wurde 2021 zu viel Abzugsteuer einbehalten. Können Sie die Rückzahlung noch am 31. Dezember 2026 beantragen?
    **Antwort:** Ja, der Antrag ist bis zum Ablauf des fünften Kalenderjahres nach dem Jahr der Einbehaltung möglich (§ 240 Abs 3 BAO).
    Zurückgezahlt wird nur, was nicht anders ausgeglichen wird, auch nicht über die Veranlagung. -/
theorem frage_abzugsteuer_frist :
    BAO.Rueckzahlung239.antragsfristAbzugsteuer kalender2026 2021 = tagNr 2026 12 31 := by
  decide +kernel

/-- **Frage:** Sie meinen, eine Zahlung wurde 2021 falsch verbucht. Können Sie das noch am 1. Jänner 2027 mit einem Abrechnungsbescheid
    klären lassen?
    **Antwort:** Nein, der Antrag ist nur innerhalb von fünf Jahren nach Ablauf des Jahres der Verbuchung zulässig (§ 216 BAO). Am
    31. Dezember 2026 ging es noch. -/
theorem frage_abrechnungsbescheid :
    BAO.Gebarung213.abrechnungsbescheidZulaessig kalender2026 true 2021 (tagNr 2027 1 1) = false ∧
    BAO.Gebarung213.abrechnungsbescheidZulaessig kalender2026 true 2021 (tagNr 2026 12 31) = true := by
  decide +kernel

/-- **Frage:** Ihre Gemeinde mahnt eine Abgabe ein. Kann die Mahngebühr höher als 30 Euro sein?
    **Antwort:** Nein, für Landes- und Gemeindeabgaben beträgt sie ein halbes Prozent, mindestens 3 und höchstens 30 Euro
    (§ 227a BAO). -/
theorem frage_mahngebuehr_hoechstens (eingemahntCent : Nat) : BAO.Einbringung222.mahngebuehrCent eingemahntCent ≤ 3000 :=
  (BAO.Einbringung222.bao_mahngebuehr_grenzen eingemahntCent).2

/-- **Frage:** Sie werden mit Haftungsbescheid zur Haftung herangezogen. Können Sie auch den Bescheid über die Abgabe selbst bekämpfen?
    **Antwort:** Ja, solange die Frist für die Beschwerde gegen den Haftungsbescheid offen ist (§ 248 BAO). Das geht auch dann, wenn Sie
    die Haftung selbst nicht bekämpfen. -/
theorem frage_haftung_abgabenbescheid (eingebracht fristende : Nat) (h : eingebracht ≤ fristende) :
    BAO.Beschwerde246.haftungspflichtigerDarfAbgabenbescheid true eingebracht fristende = true := by
  simp [BAO.Beschwerde246.haftungspflichtigerDarfAbgabenbescheid, h]

end AustrianLawLean.Fragen.SteuerschuldUndRatenzahlung

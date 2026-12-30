import AustrianLawLean.DPMG.Meldepflicht
import AustrianLawLean.DPMG.Fristen
import AustrianLawLean.DPMG.Strafen

/-!
# Fragen: Digitale Plattformen-Meldepflichtgesetz

Beispielfragen an die Module `AustrianLawLean/DPMG/` (DPMG, Gesetzesnummer 20011970). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

set_option maxRecDepth 8000

namespace AustrianLawLean.Fragen.DPMG

open AustrianLawLean.Grundlagen
open AustrianLawLean.DPMG
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-- **Frage:** Sie verkaufen über eine Online-Plattform in Österreich gebrauchte Sachen. 2027 waren es 29 Verkäufe, nach Abzug der
    Gebühren zusammen 2 000 Euro. Meldet die Plattform Sie dem Finanzamt?
    **Antwort:** Nein, denn Sie haben weniger als 30 Verkäufe und höchstens 2 000 Euro (§ 5 Abs 4 Z 4 DPMG). Ab 30 Verkäufen oder über
    2 000 Euro fällt diese Ausnahme weg. Über die Steuer entscheidet die Meldung nicht: Gewinne aus Verkäufen innerhalb eines Jahres nach
    dem Kauf sind nach § 31 EStG zu versteuern, wenn sie zusammen 440 Euro im Jahr übersteigen. -/
theorem frage_verkauf_freigestellt :
    freigestelltW (beispielAnbieter 29 200000 0) = Wertung.Wertung.ja ∧
    freigestelltW (beispielAnbieter 30 200000 0) = Wertung.Wertung.nein ∧
    freigestelltW (beispielAnbieter 29 200001 0) = Wertung.Wertung.nein := by
  decide

/-- **Frage:** Sie betreiben eine Plattform in Österreich. Bis wann muss Ihre Meldung für 2026 beim Finanzamt sein?
    **Antwort:** Bis Montag, 1. Februar 2027. Das Gesetz nennt den 31. Jänner 2027, der ein Sonntag ist (§ 14 Abs 3 DPMG). Deshalb endet die
    Frist am nächsten Werktag (§ 2 Abs 2 DPMG, § 108 Abs 3 BAO). Senden Sie die Meldung spätestens an diesem Tag. -/
theorem frage_meldung_2026 :
    meldungRechtzeitig 2026 (dat 2027 1 31) = some Wertung.Wertung.ja ∧
    meldungRechtzeitig 2026 (dat 2027 2 1) = some Wertung.Wertung.ja ∧
    meldungRechtzeitig 2026 (dat 2027 2 2) = some Wertung.Wertung.nein := by
  decide

/-- **Frage:** Sie betreiben seit 16. März 2027 eine Plattform ohne Sitz in der EU, die Anbieter in Österreich nutzen, und wollen sich
    hier registrieren. Bis wann müssen Sie das tun?
    **Antwort:** Innerhalb eines Monats, also bis Freitag, 16. April 2027 (§ 7 Abs 1 DPMG). Das gilt für Betreiber nach § 4 Abs 4 Z 2, die
    sich in Österreich registrieren. Melden Sie sich elektronisch an. -/
theorem frage_registrierung :
    registrierungEnde (dat 2027 3 16) = some (Ende.am (dat 2027 4 16).toTag) := by
  decide

-- § 32 (kein Gericht) ist nicht gerechnet, er steht so im Wortlaut; der Satz belegt nur die Höchstmaße.
/-- **Frage:** Sie haben die Meldung Ihrer Plattform in Österreich für 2026 versäumt. Kann ein Gericht Sie dafür bestrafen?
    **Antwort:** Nein, zuständig ist die Finanzbehörde, nicht das Gericht (§ 32 DPMG). Bei Vorsatz drohen höchstens 200 000 Euro, bei
    grober Fahrlässigkeit höchstens 100 000 Euro (§ 30 Abs 2 DPMG). Bei leichter Fahrlässigkeit ist es nach diesem Gesetz nicht strafbar. -/
theorem frage_strafe_meldung :
    hoechstmass .meldung .vorsatz = .hoechstens 20000000 ∧
    hoechstmass .meldung .grobFahrlaessig = .hoechstens 10000000 ∧
    hoechstmass .meldung .leichtFahrlaessig = .nichtNachDiesemGesetz := by
  decide

/-- **Frage:** Sie verkaufen auf einer Plattform in Österreich. Die Plattform hat Sie am 11. Jänner 2027 zum zweiten Mal wegen fehlender Angaben
    gemahnt. Was passiert, wenn Sie nicht antworten?
    **Antwort:** Nach 60 Tagen muss die Plattform entweder Ihr Konto schließen oder Ihr Geld einbehalten, solange die Angaben fehlen (§ 20 Abs 3
    DPMG). Die Ausnahme: Sie liefern innerhalb von sieben Tagen, also bis 18. Jänner 2027, dann passiert nichts. Reichen Sie die Angaben bis
    dahin ein. -/
theorem frage_zweite_mahnung :
    folgeNachZweiterMahnung (dat 2027 1 11) (some (dat 2027 1 18)) (dat 2027 4 1) = some Sperre.keine ∧
    folgeNachZweiterMahnung (dat 2027 1 11) none (dat 2027 4 1) = some Sperre.kontoOderEinbehalt := by
  decide +kernel

end AustrianLawLean.Fragen.DPMG

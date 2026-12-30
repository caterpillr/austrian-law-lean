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

/-- **Frage:** Ich verkaufe über eine Online-Plattform in Österreich gebrauchte Sachen. Im Jahr 2027 waren es 29 Verkäufe, und nach Abzug der
    Plattformgebühren habe ich zusammen 2 000 Euro bekommen. Meldet die Plattform mich dem Finanzamt?
    **Antwort:** Nein. Nach § 5 Abs 4 Z 4 bleiben Anbieter frei, die im Meldezeitraum weniger als 30 Verkäufe und höchstens 2 000 Euro
    Vergütung haben. Bei 30 Verkäufen oder mehr als 2 000 Euro aus Verkäufen gilt diese Ausnahme nicht; andere Ausnahmen bleiben davon unberührt. -/
theorem frage_verkauf_freigestellt :
    freigestelltW (beispielAnbieter 29 200000 0) = Wertung.Wertung.ja ∧
    freigestelltW (beispielAnbieter 30 200000 0) = Wertung.Wertung.nein ∧
    freigestelltW (beispielAnbieter 29 200001 0) = Wertung.Wertung.nein := by
  decide

/-- **Frage:** Meine Plattform in Österreich muss ihre Meldung für das Jahr 2026 abgeben. Bis wann muss sie beim Finanzamt eingehen?
    **Antwort:** Bis Montag, den 1. Februar 2027. Die Frist ist der 31. Jänner 2027 (§ 14 Abs 3). Er ist ein Sonntag, daher endet die Frist
    nach § 2 Abs 2 DPMG und § 108 Abs 3 BAO am nächsten Werktag. Eine Meldung am 1. Februar ist rechtzeitig, eine am 2. Februar zu spät. -/
theorem frage_meldung_2026 :
    meldungRechtzeitig 2026 (dat 2027 1 31) = some Wertung.Wertung.ja ∧
    meldungRechtzeitig 2026 (dat 2027 2 1) = some Wertung.Wertung.ja ∧
    meldungRechtzeitig 2026 (dat 2027 2 2) = some Wertung.Wertung.nein := by
  decide

/-- **Frage:** Ich betreibe eine Plattform ohne Sitz, Geschäftsleitung oder Betriebsstätte in der EU, und Anbieter in Österreich nutzen
    sie. Ich habe sie seit dem 16. März 2027 betrieben und will mich in Österreich registrieren. Bis wann muss ich das tun?
    **Antwort:** Innerhalb eines Monats, also bis Freitag, den 16. April 2027 (§ 7 Abs 1, für Betreiber nach § 4 Abs 4 Z 2 bei Registrierung im Inland).
    Der Tag ist ein Werktag, das Ende ist eindeutig. -/
theorem frage_registrierung :
    registrierungEnde (dat 2027 3 16) = some (Ende.am (dat 2027 4 16).toTag) := by
  decide

-- § 32 (kein Gericht) ist nicht gerechnet, er steht so im Wortlaut; der Satz belegt nur die Höchstmaße.
/-- **Frage:** Ich habe die Meldung meiner Plattform in Österreich für 2026 versäumt. Kann ein Gericht mich dafür bestrafen?
    **Antwort:** Nein. Das Gericht ahndet die Finanzvergehen nach §§ 29 und 30 nie (§ 32); zuständig ist die Finanzbehörde. Bei Vorsatz
    beträgt die Geldstrafe höchstens 200 000 Euro, bei grober Fahrlässigkeit höchstens 100 000 Euro (§ 30 Abs 2); bei leichter
    Fahrlässigkeit ist es nach diesem Gesetz nicht strafbar. -/
theorem frage_strafe_meldung :
    hoechstmass .meldung .vorsatz = .hoechstens 20000000 ∧
    hoechstmass .meldung .grobFahrlaessig = .hoechstens 10000000 ∧
    hoechstmass .meldung .leichtFahrlaessig = .nichtNachDiesemGesetz := by
  decide

end AustrianLawLean.Fragen.DPMG

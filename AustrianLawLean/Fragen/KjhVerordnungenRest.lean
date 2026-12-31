import AustrianLawLean.KrntKJHKV.Kraefte
import AustrianLawLean.SbgKJHWV.Wohnformen

/-!
# Fragen: Kinder- und Jugendhilfe-Verordnungen in Kärnten und Salzburg

Beispielfragen an die Module `KrntKJHKV/Kraefte` (K-KJHKV, Kärnten) und `SbgKJHWV/Wohnformen` (Salzburg). Die Antworten
gelten im Modell, für die genannten Angaben und für die am 31. Dezember 2026 geltende Fassung der Verordnungen, in Kärnten
mit LGBl. Nr. 70/2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KjhVerordnungenRest

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.KrntKJHKV
open AustrianLawLean.SbgKJHWV

/-- **Frage:** Ich habe in Kärnten eine Ausbildung in Elementarpädagogik und möchte in einer Einrichtung der Kinder- und
Jugendhilfe als Fachkraft arbeiten. Reicht das?
**Antwort:** Das kommt auf die Einrichtung an. Betreut sie nach ihrem bewilligten Konzept auch Kinder, die die Volksschule
noch nicht beendet haben, sind Sie Fachkraft, allerdings darf nur ein Drittel der Fachkräfte auf diese Weise besetzt werden
(§ 8 Abs 1 und 2 K-KJHKV). Sonst reicht die Ausbildung allein nicht (§ 3 Abs 5). Andere Wege sind eine psychosoziale
Ausbildung mit auf andere Weise erworbenen Kenntnissen oder zehn Jahre Berufserfahrung in der Kinder- und Jugendhilfe
(§ 3 Abs 6 und 7). -/
theorem frage_elementarpaedagogik_kaernten :
    allgemeineAusbildung .hochschule .elementarHort false none .offen = .nein ∧ drittelEingehalten 33 100 = true ∧
      drittelEingehalten 34 100 = false := by decide

/-- **Frage:** Ich beginne in Kärnten am 30. August 2027 als Fachkraft in einer Einrichtung der Kinder- und Jugendhilfe und
habe in diesem Bereich keine Erfahrung. Muss ich einen Einführungslehrgang besuchen, und bis wann?
**Antwort:** Ja, bis 30. August 2030: 96 Einheiten zu je 45 Minuten, das sind drei Jahre ab Aufnahme der Tätigkeit. In
derselben Zeit ist auch eine Selbsterfahrung von 50 Einheiten fällig (§ 4 K-KJHKV in der Fassung
*LGBl. Nr. 70/2026*). Versäumen Sie die Frist, ist die Ausbildungspflicht verletzt. -/
theorem frage_einfuehrung_kaernten :
    einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 30⟩ 95 = .fristLaeuft ∧
      einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 95 = .versaeumt ∧
      einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 96 = .erfuellt ∧
      selbsterfahrung true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 49 = .versaeumt := by decide +kernel

/-- **Frage:** Ich wurde in Kärnten im Frühjahr 2025 eingestellt und habe keine Erfahrung in der Kinder- und Jugendhilfe.
Bis wann brauche ich den Einführungslehrgang oder, als sonstige Kraft, die Einführung?
**Antwort:** Als Fachkraft bis 1. Juli 2030 (Lehrgang), als sonstige Kraft in einer Tätigkeit mit regelmäßigem Kontakt mit
Minderjährigen bis 1. Juli 2029 (Einführung mit 16 Einheiten). Das gilt, wenn Sie am 1. Juli 2024 noch nicht eingesetzt
waren und in den zehn Jahren davor nicht schon ein Jahr eingesetzt waren; sonst trifft Sie die Pflicht nicht
(§ 17 K-KJHKV mit *LGBl. Nr. 70/2026*). -/
theorem frage_uebergang_kaernten :
    einfuehrungslehrgang true false ⟨2025, 3, 1⟩ ⟨2030, 7, 1⟩ 0 = .fristLaeuft ∧
      einfuehrungSonstige true true false ⟨2025, 3, 1⟩ ⟨2029, 7, 1⟩ 0 = .fristLaeuft ∧
      einfuehrungSonstige true true false ⟨2025, 3, 1⟩ ⟨2029, 7, 3⟩ 0 = .versaeumt ∧
      einfuehrungslehrgang true true ⟨2025, 3, 1⟩ ⟨2031, 1, 1⟩ 0 = .nichtPflichtig := by decide +kernel

/-- **Frage:** Wie oft muss die Strafregisterbescheinigung für eine Fachkraft in Kärnten erneuert werden?
**Antwort:** Alle vier Jahre (§ 2 Abs 7 in der Fassung *LGBl. Nr. 70/2026*). Am Jahrestag der letzten Einholung ist die Erneuerung fällig; das ist eine Lesart,
die der Text nicht ausdrücklich bestätigt. -/
theorem frage_strafregister_kaernten :
    strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 4, 30⟩ = some false ∧ strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 5, 1⟩ = some true := by
  decide

/-- **Frage:** Darf eine Wohngemeinschaft in Salzburg mit sieben Betreuungsplätzen betrieben werden?
**Antwort:** Offen. Die Regel sind acht Plätze; weniger Plätze sind nur zulässig in ländlichen Gebieten mit örtlichem und
fachlichem Bedarf oder bei geringfügigen, vorübergehenden Abweichungen (§ 4 Abs 3 lit a). Mit acht Plätzen ist es zulässig. -/
theorem frage_wg_plaetze_salzburg :
    plaetzeWohngemeinschaft ⟨2026, 6, 1⟩ 7 .offen .nein = some .offen ∧
    plaetzeWohngemeinschaft ⟨2026, 6, 1⟩ 8 .offen .nein = some .ja := by
  decide

/-- **Frage:** Bis wann muss eine Salzburger Wohneinrichtung die Bilanz und den Bericht bei der Landesregierung einreichen?
**Antwort:** Bis spätestens 30. Juni jeden Jahres (§ 17 Abs 2 Salzburger Kinder- und Jugendhilfe-Wohnformen-Verordnung).
2027 ist der 30. Juni ein Mittwoch, der 1. Juli ist zu spät. Fällt der 30. Juni auf ein Wochenende, ist offen, ob der
nächste Werktag noch genügt. -/
theorem frage_abgabe_salzburg :
    abgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ 2027 = some .ja ∧
    abgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ 2027 = some .nein ∧
    abgabeRechtzeitig ⟨2024, 1, 1⟩ ⟨2024, 7, 1⟩ 2024 = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.KjhVerordnungenRest

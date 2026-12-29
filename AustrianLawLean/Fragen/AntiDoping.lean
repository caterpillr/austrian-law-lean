import AustrianLawLean.ADBG.Fristen
import AustrianLawLean.ADBG.Grenzmengen

/-!
# Fragen: Anti-Doping (Verjährung und Grenzmenge)

Beispielfragen an die Module `ADBG/Fristen.lean` (§ 22 ADBG 2021) und `ADBG/Grenzmengen.lean` (§ 28 Abs 2 ADBG 2021 mit
Anlage 1 der Anti-Doping-Grenzmengenverordnung 2015). Die Antworten gelten im Modell; wo der Text schweigt, steht „Offen“.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntiDoping

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG

/-- **Frage:** Ein Sportverband wirft mir einen Dopingverstoß vor, der am 10. März 2022 passiert sein soll. Er hat mich am 10. März 2032 benachrichtigt, zehn Jahre später auf den Tag genau. Darf er das Verfahren einleiten?
    **Antwort:** Ja. Nach § 22 ADBG 2021 darf ein Verfahren nur eingeleitet werden, wenn die betroffene Person innerhalb von zehn Jahren ab dem Verstoß benachrichtigt wurde. Der Jahrestag zählt noch (Zählweise im Modell als Annahme). Ob das Verfahren sonst zulässig ist, sagt § 22 nicht. -/
theorem frage_verjaehrung_am_jahrestag :
    Fristen.einleitungFristgerecht Fristen.fassungBeginn ⟨2022, 3, 10⟩ (some ⟨2032, 3, 10⟩) false offen = ja := by
  decide

/-- **Frage:** Der Verstoß soll am 15. März 2021 passiert sein. Die Benachrichtigung kam am 16. März 2031. Der zehnte Jahrestag ist ein Samstag. Ist das noch rechtzeitig?
    **Antwort:** Offen. Der Text sagt nicht, ob eine Frist, die an einem Samstag endet, auf den nächsten Werktag verschoben wird. Wenn ja, wäre die Benachrichtigung rechtzeitig; wenn nein, zu spät. -/
theorem frage_verjaehrung_samstag :
    Fristen.einleitungFristgerecht Fristen.fassungBeginn ⟨2021, 3, 15⟩ (some ⟨2031, 3, 16⟩) false offen = offen := by
  decide

/-- **Frage:** Ein Verstoß soll am 1. Juli 2020 passiert sein, also vor Inkrafttreten des ADBG 2021. Darf der Verband jetzt noch ein Verfahren einleiten?
    **Antwort:** Offen. § 22 gilt seit 1. Jänner 2021. Für ältere Verstöße regelt § 36 Abs 1 nur Verfahren, die am 31. Dezember 2020 schon anhängig waren. Was für neue Verfahren zu einem älteren Verstoß gilt, ist offen. -/
theorem frage_verjaehrung_vor_2021 :
    Fristen.einleitungFristgerecht Fristen.fassungBeginn ⟨2020, 7, 1⟩ none false offen = offen := by
  decide

/-- **Frage:** In meinem Schrank liegt ein Testosteronpflaster mit 80 Milligramm Wirkstoff. Ich will es nicht verkaufen oder weitergeben. Darf ich es besitzen?
    **Antwort:** Der Besitz allein ist nicht strafbar nach § 28 Abs 2, wenn kein Vorsatz zum Inverkehrbringen oder Anwenden besteht. Ob du es weitergeben wolltest, ist eine Tatfrage. Die Grenzmenge für Testosteron im Pflaster liegt bei 67 Milligramm und wäre überschritten, doch ob die Verordnung von 2015 nach dem jetzigen Gesetz noch gilt, ist offen. -/
theorem frage_pflaster_ohne_vorsatz :
    Grenzmengen.besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 80000 true nein nein offen = nein := by
  decide

/-- **Frage:** Ein Sportler hat Insulin (400 Internationale Einheiten ist die Grenzmenge) in einer Menge von 401 Internationalen Einheiten, aber in Mikrogramm gemessen. Gilt die Grenzmenge?
    **Antwort:** Nicht geregelt. Die Anlage gibt die Grenzmenge für Insulin nur in Internationalen Einheiten an; eine Menge in Mikrogramm lässt sich nicht vergleichen. Daraus folgt aber nicht, dass der Besitz erlaubt ist. -/
theorem frage_insulin_einheit :
    Grenzmengen.pruefe "Insuline" .alle .mikrogramm 401 = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.AntiDoping

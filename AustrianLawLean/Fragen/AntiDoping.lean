import AustrianLawLean.ADBG.Fristen
import AustrianLawLean.ADBG.Grenzmengen

/-!
# Fragen: Anti-Doping (Verjährung und Grenzmenge)

Beispielfragen an die Module `ADBG/Fristen.lean` (§ 22 ADBG 2021, § 20 ADBG 2027) und `ADBG/Grenzmengen.lean` (§ 28 Abs 2 ADBG 2021 und 2027 mit
Anlage 1 der Anti-Doping-Grenzmengenverordnung 2015). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AntiDoping

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG

/-- **Frage:** Ihr Sportverband wirft Ihnen einen Dopingverstoß vom 10. März 2022 vor und hat Sie am 10. März 2032 benachrichtigt, auf den Tag genau zehn Jahre später. Ist das in Österreich noch rechtzeitig?
    **Antwort:** Ja, wenn der zehnte Jahrestag noch zur Frist gehört, und davon gehen wir aus (§ 22 ADBG 2021, ebenso § 20 ADBG 2027). Ob das Verfahren sonst zulässig ist, regelt diese Bestimmung nicht. -/
theorem frage_verjaehrung_am_jahrestag :
    Fristen.einleitungFristgerecht Fristen.fassungBeginn ⟨2022, 3, 10⟩ (some ⟨2032, 3, 10⟩) offen = ja := by
  decide

/-- **Frage:** Der Dopingverstoß soll in Österreich am 15. März 2021 passiert sein. Die Benachrichtigung kam am 16. März 2031, der zehnte Jahrestag war ein Samstag. Ist das noch rechtzeitig?
    **Antwort:** Das ist offen. Das Gesetz sagt nicht, ob die Frist an einem Samstag auf den nächsten Werktag rückt (§ 22 ADBG 2021, ebenso § 20 ADBG 2027). Rückt sie nicht, ist es zu spät, außer man hat vorher angemessen versucht, Sie zu erreichen. -/
theorem frage_verjaehrung_samstag :
    Fristen.einleitungFristgerecht Fristen.fassungBeginn ⟨2021, 3, 15⟩ (some ⟨2031, 3, 16⟩) offen = offen := by
  decide

/-- **Frage:** Der Dopingverstoß soll am 1. Juli 2020 passiert sein. Darf in Österreich jetzt noch ein Verfahren gegen Sie eingeleitet werden?
    **Antwort:** Das ist offen. Die Zehnjahresfrist gilt erst seit 1. Jänner 2021 (§ 22 ADBG 2021). Für ältere Verstöße gibt es Übergangsregeln (§ 36 ADBG 2021), die auf das frühere Gesetz verweisen. -/
theorem frage_verjaehrung_vor_2021 :
    Fristen.einleitungFristgerecht Fristen.fassungBeginn ⟨2020, 7, 1⟩ none offen = offen := by
  decide

/-- **Frage:** Sie haben in Österreich ein Testosteronpflaster mit 80 Milligramm Wirkstoff zu Hause. Sie wollen es weder weitergeben noch bei jemandem anwenden, auch nicht bei sich selbst. Sind Sie wegen der Menge strafbar?
    **Antwort:** Nein, nicht nach § 28 Abs 2 des Anti-Doping-Gesetzes (2021 wie 2027). Dafür müssten Sie es zum Doping weitergeben oder anwenden wollen, auch wenn die Grenzmenge von 67 Milligramm überschritten ist. Seit 2027 kommt es nicht mehr darauf an, ob der Besitz sonst erlaubt wäre; ob andere Vorschriften ihn verbieten, ist damit nicht gesagt. -/
theorem frage_pflaster_ohne_vorsatz :
    Grenzmengen.besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 80000 true true nein nein offen = nein := by
  decide

/-- **Frage:** Ein Sportler hat in Österreich Insulin und kennt die Menge nur in Mikrogramm (401). Ist die Grenzmenge von 400 Internationalen Einheiten überschritten?
    **Antwort:** Das ist offen. Die Verordnung gibt die Grenzmenge für Insulin nur in Internationalen Einheiten an, eine Menge in Mikrogramm lässt sich damit nicht vergleichen. Erlaubt ist der Besitz deshalb nicht automatisch. -/
theorem frage_insulin_einheit :
    Grenzmengen.pruefe "Insuline" .alle .mikrogramm 401 = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.AntiDoping

import AustrianLawLean.DVG.Dienstrechtsmandat
import AustrianLawLean.EUVollstrAHG.Ersuchen

/-!
# Fragen: Dienstrechtsmandat und EU-Vollstreckungsamtshilfe

Beispielfragen an die Module `DVG.Dienstrechtsmandat` und `EUVollstrAHG.Ersuchen`. Die Antworten gelten im Modell; die Annahmen
(Lesarten, Fassungen, Eingaben) stehen in den Kopfteilen der Module. Die Fassungen sind die des RIS-Stands vom 29. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AmtshilfeDienstrecht

open AustrianLawLean.DVG.Dienstrechtsmandat
open AustrianLawLean.EUVollstrAHG.Ersuchen

/-- **Frage:** Ihnen wurde in Österreich am Sonntag, 1. März 2026 ein Dienstrechtsmandat zugestellt. Können Sie noch am Montag, 16. März 2026 Vorstellung
    erheben? (Die Vorstellung ist ohne Umweg bei der Dienstbehörde eingelangt.)
    **Antwort:** Ja. Die Frist von zwei Wochen endet am 15. März, einem Sonntag; sie endet daher am nächsten Werktag, dem 16. März
    (§ 9 Abs 3 DVG, § 33 Abs 2 AVG). Am 17. März ist es zu spät, außer die Sendung wurde spätestens am 16. März einem Zustelldienst übergeben (§ 33 Abs 3 AVG); Tage auf
    dem Dienstweg verlängern die Frist (§ 6 DVG). -/
theorem frage_vorstellung : vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ none 0 = .ja := by decide +kernel

/-- **Frage:** Österreich, Dienstrecht: Die Dienstbehörde hat Ihre Vorstellung am 2. März 2026 erhalten und das Ermittlungsverfahren erst am 17. März 2026 eingeleitet.
    Gilt das Dienstrechtsmandat noch?
    **Antwort:** Nein, es tritt von Gesetzes wegen außer Kraft. Die Behörde musste binnen zwei Wochen nach dem Einlangen einleiten (§ 9
    Abs 4 DVG); das war am 16. März der letzte Tag. -/
theorem frage_mandat_ausser_kraft :
    mandatAusserKraft .ja ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) ⟨2026, 3, 20⟩ = .ja := by decide

/-- **Frage:** Ist die Dienstbehörde in Österreich verpflichtet, Ihrer Vorstellung die aufschiebende Wirkung zuzuerkennen, wenn kein zwingendes öffentliches
    Interesse entgegensteht und Ihnen durch den Vollzug ein unverhältnismäßiger Nachteil droht?
    **Antwort:** Ja. Das ist der Fall, in dem § 9 Abs 3 DVG die Zuerkennung verlangt. Fehlt eine der beiden Bedingungen sicher, ist es nein;
    ist offen, ob eine davon vorliegt, bleibt es offen. -/
theorem frage_aufschiebend : zuerkennungPflicht .nein .ja = .ja := by decide

/-- **Frage:** Ein Bescheid aus dem Jahr 2025 ist nach dem österreichischen Dienstrecht rechtskräftig. Die oberste Dienstbehörde Ihres Ressorts erfährt im
    März 2026 davon, dass er gegen zwingende Vorschriften verstößt. Darf sie ihn trotzdem aufheben, auch wenn Sie davon wussten?
    **Antwort:** Ja. Nach § 13 Abs 1 DVG ist die Aufhebung auch dann zulässig, wenn die Partei den Verstoß kannte oder kennen musste;
    außer in den ‚übrigen‘ pensionsrechtlichen Angelegenheiten ist dafür die oberste Dienstbehörde zuständig (§ 13 Abs 2 und 3). -/
theorem frage_aufhebung : aufhebungTrotzKenntnis .ja .ja .nein = .ja ∧ obersteBehoerdeZustaendig .nein false .ja .ja = .ja := by decide

/-- **Frage:** Ein Zahlungsverlangen eines anderen EU-Staates über insgesamt 1 499 Euro geht im Mai 2026 bei den österreichischen Behörden ein.
    Muss Österreich bei der Vollstreckung helfen?
    **Antwort:** Nein. Unter 1 500 Euro wird die Amtshilfe nach § 15 Abs 3 EU-VollstrAHG nicht geleistet, es sei denn, eine
    weitergehende Übereinkunft verpflichtet Österreich (§ 21 Abs 1). Bei genau 1 500 Euro gilt die Schwelle nicht. -/
theorem frage_amtshilfe_betrag : betragAblehnung ⟨2026, 5, 1⟩ 149900 = .ja := by decide

/-- **Frage:** Eine Abgabe ist im Juni 2020 fällig geworden. Der andere EU-Staat ersucht Österreich im Juni 2026 um Vollstreckung. Muss Österreich helfen?
    **Antwort:** Nein, wenn sie weder angefochten wurde noch ein Zahlungsaufschub gewährt wurde. Die Abgabe ist dann älter als fünf Jahre, gerechnet ab Fälligkeit (§ 15 Abs 2 Satz 1 EU-VollstrAHG). Hat der Staat zuvor
    einen Zahlungsaufschub gewährt, läuft die Frist ab dem Ende der Zahlungsfrist (Satz 3); bei einer Anfechtung ab deren Ende (Satz 2). -/
theorem frage_alter : fuenfJahresAblehnung ⟨2026, 6, 1⟩ ⟨2020, 6, 1⟩ = .ja := by decide

end AustrianLawLean.Fragen.AmtshilfeDienstrecht

import AustrianLawLean.TirGlBG.Entgelttransparenz
import AustrianLawLean.TirGlBG.Organe

/-!
# Fragen: Gehalt und Gleichbehandlung im Tiroler Landes- und Gemeindedienst

Beispielfragen an `TirGlBG/Entgelttransparenz.lean` und `TirGlBG/Organe.lean`. Die Antworten setzen voraus, was die Frage als
feststehend schildert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EntgelttransparenzTirol

open AustrianLawLean.TirGlBG AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie bewerben sich 2027 um eine Stelle beim Land Tirol und werden im Gespräch gefragt, was Sie bisher verdient haben. Ist diese Frage erlaubt?
    **Antwort:** Nein, Fragen zur Entgeltentwicklung in Ihren laufenden oder früheren Arbeits- oder Dienstverhältnissen sind unzulässig. Das Land darf sich diese Auskunft auch nicht auf anderem Weg holen (§ 5 Abs 2 Tir. GlBG). -/
theorem frage_tirol_gehaltsfrage :
    erhebungUnzulaessigTir ⟨2027, 3, 1⟩ .entgeltverlauf .frage = some true ∧
    erhebungUnzulaessigTir ⟨2027, 3, 1⟩ .entgeltverlauf .andereWeise = some true := by
  decide

/-- **Frage:** Eine Tiroler Gemeinde schreibt 2027 eine Planstelle aus und nennt kein Mindestgehalt. Fehlt da etwas?
    **Antwort:** Ja, die Ausschreibung muss das monatliche Mindestgehalt und die zugrunde liegenden Rechtsvorschriften nennen. Sie muss auch darauf hinweisen, dass sich der Betrag durch Vordienstzeiten und weitere Bestandteile erhöhen kann (§ 7 Abs 2 und § 56 Tir. GlBG). -/
theorem frage_tirol_ausschreibung :
    fehltInAusschreibungTir ⟨2027, 3, 1⟩ ⟨false, false, false, true⟩ =
      some [.mindestgehalt, .rechtsvorschriften, .hinweisErhoehung] := by
  decide

/-- **Frage:** Sie arbeiten in einer Tiroler Gemeinde mit 40 Bediensteten. Muss die Gemeinde Ihnen erklären, nach welchen Kriterien sich Ihr Entgelt weiterentwickelt?
    **Antwort:** Nein, unter 50 Bediensteten gilt die Pflicht für die Entgeltentwicklung nicht. Über die Kriterien für die Festlegung und die Höhe Ihres Entgelts muss sie trotzdem informieren (§ 11a und § 56 lit b Tir. GlBG). -/
theorem frage_tirol_kleine_gemeinde :
    informationspflichtTir ⟨2027, 3, 1⟩ (.gemeinde 40) .entwicklung = some false ∧
    informationspflichtTir ⟨2027, 3, 1⟩ (.gemeinde 40) .hoehe = some true := by
  decide

/-- **Frage:** Sie arbeiten beim Land Tirol und wollen wissen, was Männer mit gleicher Arbeit im Durchschnitt verdienen, aber es gibt nur einen Kollegen in dieser Gruppe. Bekommen Sie die Zahl selbst ausgehändigt?
    **Antwort:** Nein, wenn die Auskunft sein Gehalt offenlegen würde, holen Sie sie über die Gleichbehandlungsbeauftragte oder Ihre Personalvertretung ein. Diese beraten Sie, ohne einzelne Gehälter zu nennen (§ 11b Abs 1 Tir. GlBG). -/
theorem frage_tirol_einzelner_kollege :
    auskunftswegTir .gruppendurchschnitt .ja = .ueberVertretung := by
  decide

/-- **Frage:** Im Entgeltbericht des Landes Tirol vom 7. Juni 2027 verdienen die Frauen einer Gruppe 6 Prozent weniger, und das lässt sich nicht sachlich rechtfertigen. Muss im Jänner 2028 eine Entgeltbewertung gemacht werden, wenn der Unterschied noch besteht?
    **Antwort:** Ja, die sechs Monate für die Abhilfe sind dann vorbei, und ab 5 Prozent ist die Entgeltbewertung vorzunehmen. Abhilfe muss das Land auch bei kleineren ungerechtfertigten Unterschieden schaffen (§ 11c Abs 5 und § 11d Abs 1 Tir. GlBG). -/
theorem frage_tirol_entgeltbewertung :
    entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2028, 1, 10⟩ none 6 .nein = some .ja ∧
    abhilfeAusBerichtTir .land 2026 2 .nein = .ja := by
  decide +kernel

/-- **Frage:** Sie sind seit 2026 Vertrauensperson für Gleichbehandlung im Tiroler Landesdienst. Bleiben Sie im Frühjahr 2027 im Amt, obwohl das Gesetz die Bestellung geändert hat?
    **Antwort:** Ja, wer am 12. November 2026 im Amt war, bleibt bis zum Ablauf des 30. Juni 2027, außer die Funktion endet vorher, etwa durch Verzicht. Die neuen Vertrauenspersonen werden mit Wirksamkeit ab 1. Juli 2027 bestellt (§ 54 Abs 2 und § 88 Abs 6 Tir. GlBG). -/
theorem frage_tirol_vertrauensperson_uebergang :
    uebergangImAmtTir true none ⟨2027, 4, 1⟩ = some .ja ∧
    uebergangImAmtTir true (some .verzicht) ⟨2027, 4, 1⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.EntgelttransparenzTirol

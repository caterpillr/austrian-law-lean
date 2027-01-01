import AustrianLawLean.BSVG.Verfahren
import AustrianLawLean.BSVG.Mitwirkung
import AustrianLawLean.BSVG.Uebergang1979

/-!
# Fragen: Verfahren und Daten in der Bauernsozialversicherung (BSVG)

Beispielfragen an die Module `BSVG/Verfahren.lean`, `BSVG/Mitwirkung.lean` und `BSVG/Uebergang1979.lean`. Wo der Text
schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Bescheide und Verfahren -/

/-- **Frage:** Die österreichische Sozialversicherung der Selbständigen zieht Ihnen als Bauernpensionistin oder Bauernpensionisten eine offene Kostenbeteiligung für den Arzt von der Pension ab. Muss sie Ihnen dafür einen Bescheid schicken?
    **Antwort:** Nicht, wenn die Forderung für ärztliche Hilfe oder Zahnbehandlung in den letzten vier Monaten fällig geworden ist. Dann kann der Bescheid unterbleiben, solange Sie ihn nicht binnen einem Jahr ab der Verständigung verlangen (§ 182 Z 6 BSVG). Verlangen Sie ihn rechtzeitig, darf er nicht unterbleiben. Für ältere oder andere Forderungen gilt diese Ausnahme nicht. -/
theorem frage_bauern_aufrechnung_bescheid :
    Verfahren.bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 8⟩) none = true ∧
    Verfahren.bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 8⟩) (some ⟨2028, 3, 8⟩) = false ∧
    Verfahren.bescheidDarfUnterbleiben .andere ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 8⟩) none = false := by decide +kernel

/-- **Frage:** Ihre Schwiegermutter ist in Österreich gestorben, während ihr Verfahren um eine Bauernpension noch lief. Sie haben mit ihr in einem Haushalt gelebt. Dürfen Sie das Verfahren fortführen?
    **Antwort:** Ja, wenn niemand vor Ihnen dran ist. Nach den Regeln für Bauern kommen die Schwiegerkinder nach den Stiefkindern (§ 182 Z 4 BSVG). Vorher sind Ehegatte oder eingetragene Partner und die Kinder an der Reihe, soweit sie mit ihr zusammengelebt haben. Ohne gemeinsamen Haushalt haben Sie dieses Recht nicht. -/
theorem frage_bauern_schwiegerkind :
    Verfahren.schwiegerkindFortsetzt true true false = ja ∧ Verfahren.schwiegerkindFortsetzt true true true = nein ∧
    Verfahren.schwiegerkindFortsetzt true false false = nein := by decide

/-! ## Daten und Vereinbarungen -/

/-- **Frage:** Sie führen in Österreich einen Bauernhof. Bekommt die Sozialversicherung der Selbständigen Daten vom Finanzamt?
    **Antwort:** Ja. Die Abgabenbehörden schicken Daten zu Ihrem land- und forstwirtschaftlichen Vermögen, etwa Flächen und Einheitswert. Liegt ein Einkommensteuerbescheid mit solchen Einkünften vor, bekommt die Versicherung auch die nötigen Daten daraus für Tätigkeiten nach Anlage 2. Sie darf sie nur für Versicherungs- und Beitragspflicht und für Leistungen verwenden (§ 217 BSVG). -/
theorem frage_bauern_finanzamt_daten :
    Mitwirkung.vermoegensdatenZuUebermitteln true true = ja ∧
    Mitwirkung.einkommensdatenZuUebermitteln true true true = ja ∧
    Mitwirkung.verwendbar217 .anderes = nein := by decide

/-- **Frage:** Sie haben in Österreich vorab unterschrieben, dass Ihnen eine Leistung der Bauernsozialversicherung nicht zustehen soll. Gilt das?
    **Antwort:** Nein, wenn die Vereinbarung das Gesetz zu Ihrem Nachteil im Voraus ausschließt oder einschränkt. Das gilt auch für Ihre Hinterbliebenen (§ 237 BSVG). Ob eine Vereinbarung wegen anderer Gesetze unwirksam ist, sagt diese Regel nicht. -/
theorem frage_bauern_vorausverzicht :
    Uebergang1979.vereinbarungUnwirksam true true true = ja ∧
    Uebergang1979.vereinbarungUnwirksam false true true = offen := by decide

/-- **Frage:** Für eine Behandlung gibt es in Österreich mit den Vertragsärzten der Bauernkrankenversicherung keine Vereinbarung über die Vergütung. Wie hoch ist Ihr Kostenzuschuss?
    **Antwort:** Das bestimmt die Satzung der Versicherung, mit Blick auf deren Finanzlage und Ihren Bedarf (§ 239 BSVG). Die Tarife für Vertragseinrichtungen sind dafür nicht maßgeblich. Einen Betrag nennt das Gesetz nicht. -/
theorem frage_bauern_zuschuss_ohne_vertrag :
    Uebergang1979.satzungSetztZuschussFest false = ja ∧
    Uebergang1979.zuschussMassgebend false .satzung = ja ∧
    Uebergang1979.zuschussMassgebend false .tarifVertragseinrichtung = nein := by decide

/-- **Frage:** Sie sind in Österreich seit 1978 in der Bauernversicherung und wären nach dem heutigen Gesetz nicht mehr pflichtversichert. Können Sie austreten?
    **Antwort:** Ja, auf Antrag, wenn Sie am 31. Dezember 1978 pflichtversichert waren und die alten Voraussetzungen weiter zutreffen. Der Austritt wirkt ab dem Ersten des Kalendervierteljahres, das auf Ihren Antrag folgt (§ 220 BSVG). -/
theorem frage_bauern_alte_pflicht_austritt :
    Uebergang1979.fortdauer220 true true true = ja ∧
    Uebergang1979.ausscheidenAb220 ja ⟨2027, 2, 3⟩ = some ⟨2027, 4, 1⟩ := by decide

end AustrianLawLean.Fragen.Bauernverfahren

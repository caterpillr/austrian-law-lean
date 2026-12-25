import AustrianLawLean.HeimarbG.Ausgabe
import AustrianLawLean.HeimarbG.Tarif
import AustrianLawLean.HeimarbG.Gesamtvertrag

/-!
# Fragen: Heimarbeit, Nachweise, Verbote, Tarif und Gesamtvertrag

Beispielfragen an `HeimarbG/Nachweise.lean`, `HeimarbG/Ausgabe.lean`, `HeimarbG/Tarif.lean` und `HeimarbG/Gesamtvertrag.lean`. Die Antworten gelten im
Modell (siehe Dateiköpfe, besonders die Lesarten der Fristen) und für die am 25. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeimarbeitTarife

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.HeimarbG.Nachweise in
/-- **Frage:** Sie nähen seit 2020 zu Hause für eine Firma und haben nie einen Dienstzettel bekommen. Muss die Firma Ihnen
    jetzt von sich aus einen geben?
    **Antwort:** Nein. Bei Arbeitsverhältnissen, die schon vor dem 28. März 2024 bestanden, gibt es ihn nur auf Verlangen,
    dann binnen zwei Monaten. Er entfällt, wenn Sie schon einen schriftlichen Vertrag mit allen nötigen Angaben haben. -/
theorem frage_dienstzettel_alt :
    dienstzettel ⟨2026, 12, 25⟩ false false false = some .nurAufVerlangen ∧
    dienstzettel ⟨2026, 12, 25⟩ false false true = some .binnenZweiMonatenAbVerlangen ∧
    dienstzettel ⟨2026, 12, 25⟩ false true true = some .entfaelltVertrag := by decide

open AustrianLawLean.HeimarbG.Nachweise in
/-- **Frage:** Sie vergeben Heimarbeit und niemand hat nach der Liste Ihrer Heimarbeiter gefragt. Müssen Sie sie trotzdem
    bis 15. Jänner an die Krankenkasse schicken?
    **Antwort:** Ja, jedes Jahr bis 15. Jänner. Zu anderen Zeiten müssen Sie die Liste nur auf Verlangen vorlegen. -/
theorem frage_jahresliste :
    listePflicht true false = true ∧ listePflicht false false = false ∧ listePflicht false true = true ∧
    jahreslisteRechtzeitig .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) 2027 ⟨2027, 1, 15⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.HeimarbG.Ausgabe in
/-- **Frage:** Dürfen Sie zu Hause Schokoriegel in die Folie einpacken, die die Ware berührt?
    **Antwort:** Nein. So ein Verpacken von Lebensmitteln ist in Heimarbeit verboten. Fertig verpackte Riegel in einen
    Versandkarton zu legen, fällt nicht unter dieses Verbot. -/
theorem frage_schokoriegel :
    verbotNachAbs1 ⟨2026, 12, 25⟩ .genussmittel (.verpackung true) = some .verboten ∧
    verbotNachAbs1 ⟨2026, 12, 25⟩ .genussmittel (.verpackung false) = some .nichtGeregelt := by decide

open AustrianLawLean.HeimarbG.Ausgabe in
/-- **Frage:** Sie arbeiten 38 Stunden pro Woche in der Firma, die Normalarbeitszeit ist 40 Stunden. Darf die Firma Ihnen in
    derselben Woche zusätzlich drei Stunden Heimarbeit geben?
    **Antwort:** Nein. Betrieb und Heimarbeit zusammen dürfen die Normalarbeitszeit nicht übersteigen. Zwei Stunden passen in
    die Woche, aber auch die Grenze pro Tag muss eingehalten sein. -/
theorem frage_zusatzheimarbeit :
    betriebszeitEingehalten ⟨2026, 12, 25⟩ 180 2280 2400 none = some .nein ∧
    betriebszeitEingehalten ⟨2026, 12, 25⟩ 120 2280 2400 (some true) = some .ja ∧
    betriebszeitEingehalten ⟨2026, 12, 25⟩ 120 2280 2400 (some false) = some .nein ∧
    betriebszeitEingehalten ⟨2026, 12, 25⟩ 120 2280 2400 none = some .offen := by decide

open AustrianLawLean.HeimarbG.Ausgabe in
/-- **Frage:** Ein Auftraggeber wurde erst einmal wegen eines Verstoßes gegen das Heimarbeitsgesetz bestraft, und es gibt
    keinen weiteren Fall. Kann die Behörde ihm schon verbieten, Heimarbeit zu vergeben?
    **Antwort:** Nein. Dafür braucht es mehr als einen solchen Fall und einen Antrag der Krankenversicherung. Bei zwei
    Bestrafungen und einem solchen Antrag kann die Behörde das Verbot aussprechen, sie muss aber nicht. -/
theorem frage_vergabeverbot :
    ausgabeVerbietbar ⟨2026, 12, 25⟩ true 1 0 = some .nicht ∧ ausgabeVerbietbar ⟨2026, 12, 25⟩ true 2 0 = some .eroeffnet ∧
    ausgabeVerbietbar ⟨2026, 12, 25⟩ false 2 0 = some .nicht := by decide

open AustrianLawLean.HeimarbG.Tarif in
/-- **Frage:** Sie haben mit dem Auftraggeber weniger vereinbart, als der Heimarbeitstarif für Ihre Arbeit vorsieht. Gilt
    diese Vereinbarung?
    **Antwort:** Nein. Der Tarif ist die Mindestbedingung. Eine eigene Vereinbarung gilt nur, wenn sie für Sie günstiger ist
    oder etwas regelt, das der Tarif nicht regelt. -/
theorem frage_unter_tarif :
    sondervereinbarungGilt ⟨2026, 12, 25⟩ true true .nein = some .nein ∧
    sondervereinbarungGilt ⟨2026, 12, 25⟩ true true .ja = some .ja ∧
    sondervereinbarungGilt ⟨2026, 12, 25⟩ true false .nein = some .offen := by decide

open AustrianLawLean.HeimarbG.Tarif in
/-- **Frage:** Sie sind in einem Verein der Auftraggeber tätig. Kann dieser Verein einen neuen Heimarbeitstarif beantragen?
    **Antwort:** Nein. Den Antrag kann nur eine Vertretung der Arbeitnehmer stellen, die Kollektivverträge abschließen
    kann. -/
theorem frage_tarifantrag :
    tarifErlass ⟨2026, 12, 25⟩ .kollektivvertragsfaehigArbeitgeber .nichts = some .nichtAntragsberechtigt ∧
    tarifErlass ⟨2026, 12, 25⟩ .sonstige .nichts = some .nichtAntragsberechtigt := by decide

open AustrianLawLean.HeimarbG.Gesamtvertrag in
/-- **Frage:** Ihr Auftraggeber ist an einen gültigen Heimarbeitsgesamtvertrag gebunden, Sie selbst sind in keiner
    Interessenvertretung. Gilt der Vertrag auch für Sie?
    **Antwort:** Ja, wenn Ihre Arbeit in seinen Geltungsbereich fällt. Anders ist es, wenn für Sie ein anderer
    Heimarbeitsgesamtvertrag abgeschlossen ist. -/
theorem frage_heimarbeit_aussenseiter :
    inhaltsWirkung ⟨2026, 12, 25⟩ false true true false false = some true ∧
    inhaltsWirkung ⟨2026, 12, 25⟩ false false true false false = some false ∧
    inhaltsWirkung ⟨2026, 12, 25⟩ false true true false true = some false := by decide

open AustrianLawLean.HeimarbG.Gesamtvertrag in
/-- **Frage:** Sie vertreten eine Interessenvertretung, deren Gesamtvertrag vom 1. Jänner 2027 seit diesem Tag gilt und
    nichts über seine Laufzeit sagt. Endet er am 30. April 2028, wenn Ihre eingeschriebene Kündigung am 2. Jänner 2028
    zugeht?
    **Antwort:** Ja. Ohne eingeschriebenen Brief wäre die Kündigung unwirksam. -/
theorem frage_gesamtvertrag_kuendigung :
    kuendigung false true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = some (.ja, ⟨2028, 4, 30⟩) ∧
    kuendigung false false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = some (.nein, ⟨2028, 4, 30⟩) := by decide +kernel

open AustrianLawLean.HeimarbG.Gesamtvertrag in
/-- **Frage:** Der Heimarbeitsgesamtvertrag, der Ihr laufendes Arbeitsverhältnis erfasst hat, ist erloschen. Gilt für Sie
    trotzdem weiter, was er vorsah?
    **Antwort:** Ja, bis ein neuer Gesamtvertrag oder ein Tarif wirksam wird oder Sie einen neuen Einzelvertrag schließen.
    Wer erst nach dem Erlöschen beginnt, fällt nicht darunter. -/
theorem frage_gesamtvertrag_nachwirkung :
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ none none none = some true ∧
    nachwirkung false ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ none none none = some false ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ (some ⟨2028, 2, 1⟩) none none = some false ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ none (some ⟨2028, 2, 1⟩) none = some false ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ none none (some ⟨2028, 2, 1⟩) = some false := by decide

end AustrianLawLean.Fragen.HeimarbeitTarife

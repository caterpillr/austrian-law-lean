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
/-- **Frage:** Ich nähe seit 2020 für eine Firma zu Hause und habe nie einen Dienstzettel bekommen. Muss die Firma mir jetzt von sich aus einen geben? **Antwort:** Nein. Für Verhältnisse, die schon vor dem
    28. März 2024 bestanden, gibt es den Dienstzettel nur auf Verlangen, dann binnen zwei Monaten (§ 8 Abs 1c HeimarbG). Ein schriftlicher Vertrag oder eine frühere Aufzeichnung mit allen Angaben
    genügt. Haben Sie heute begonnen (neues Verhältnis), ist er unverzüglich auszuhändigen, außer Sie haben einen schriftlichen Vertrag mit allen Angaben bekommen (§ 8 Abs 1b). -/
theorem frage_dienstzettel_alt :
    dienstzettel ⟨2026, 12, 25⟩ false false false = some .nurAufVerlangen ∧
    dienstzettel ⟨2026, 12, 25⟩ false false true = some .binnenZweiMonatenAbVerlangen := by decide

open AustrianLawLean.HeimarbG.Nachweise in
/-- **Frage:** Muss der Auftraggeber bis 15. Jänner eine Liste der Heimarbeiter an die Krankenkasse schicken, auch wenn niemand danach fragt? **Antwort:** Ja, jedes Jahr bis 15. Jänner; dazwischen nur auf
    Verlangen (§ 5 Abs 5 HeimarbG). Für 2027 ist der 15. Jänner ein Freitag. -/
theorem frage_jahresliste :
    listePflicht true false = true ∧
    jahreslisteRechtzeitig .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) 2027 ⟨2027, 1, 15⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.HeimarbG.Ausgabe in
/-- **Frage:** Darf ich zu Hause Schokoriegel in ihre Folie einpacken? **Antwort:** Nein. Das Verpacken von Lebens- und Genussmitteln ist in Heimarbeit verboten, soweit es die Hülle ist, die die Ware berührt
    (§ 17 Abs 1 HeimarbG). Das Einlegen verpackter Riegel in einen Versandkarton trifft dieses Verbot nicht; ob eine Verordnung oder das Arbeitsinspektorat etwas anderes anordnet, ist damit nicht gesagt. -/
theorem frage_schokoriegel :
    verbotNachAbs1 ⟨2026, 12, 25⟩ .genussmittel (.verpackung true) = some .verboten ∧
    verbotNachAbs1 ⟨2026, 12, 25⟩ .genussmittel (.verpackung false) = some .nichtGeregelt := by decide

open AustrianLawLean.HeimarbG.Ausgabe in
/-- **Frage:** Ich arbeite 38 Stunden in der Firma (Normalarbeitszeit 40). Darf mir die Firma zusätzlich drei Stunden Heimarbeit mitgeben? **Antwort:** Nein, nicht in derselben Woche. Betriebszeit und Heimarbeitszeit dürfen zusammen die
    Normalarbeitszeit nicht übersteigen; zwei Stunden pro Woche halten die Grenze ein, drei nicht (§ 15 HeimarbG). -/
theorem frage_zusatzheimarbeit :
    betriebszeitEingehalten ⟨2026, 12, 25⟩ 120 2280 2400 = some true ∧
    betriebszeitEingehalten ⟨2026, 12, 25⟩ 180 2280 2400 = some false := by decide

open AustrianLawLean.HeimarbG.Ausgabe in
/-- **Frage:** Ein Auftraggeber wurde einmal wegen Verstößen gegen das Heimarbeitsgesetz bestraft. Kann ihm die Behörde schon die Vergabe von Heimarbeit verbieten? **Antwort:** Nein. Nötig ist mehr als
    eine Bestrafung (oder mehr als ein Fall, der nur wegen einer strengeren Strafe nicht nach § 64 bestraft wurde) und ein Antrag der Krankenversicherung (§ 65 HeimarbG). Ab zwei Bestrafungen
    kann sie es, sie muss nicht. -/
theorem frage_vergabeverbot :
    ausgabeVerbietbar ⟨2026, 12, 25⟩ true 1 0 = some .nicht ∧ ausgabeVerbietbar ⟨2026, 12, 25⟩ true 2 0 = some .eroeffnet := by decide

open AustrianLawLean.HeimarbG.Tarif in
/-- **Frage:** Ich habe mit dem Auftraggeber weniger vereinbart, als der Heimarbeitstarif vorsieht. Gilt das? **Antwort:** Nein. Der Tarif ist Mindestbedingung; eine Sondervereinbarung gilt nur, soweit sie für
    Sie günstiger ist oder etwas betrifft, das der Tarif nicht regelt (§ 35 Abs 2 HeimarbG). -/
theorem frage_unter_tarif : sondervereinbarungGilt ⟨2026, 12, 25⟩ true true .nein = some .nein := by decide

open AustrianLawLean.HeimarbG.Tarif in
/-- **Frage:** Kann der Verein der Auftraggeber einen neuen Heimarbeitstarif beantragen? **Antwort:** Nein. Den Antrag stellt nur eine kollektivvertragsfähige Körperschaft der Arbeitnehmer (§ 34 Abs 1 HeimarbG). -/
theorem frage_tarifantrag :
    tarifErlass ⟨2026, 12, 25⟩ .kollektivvertragsfaehigArbeitgeber .nichts = some .nichtAntragsberechtigt := by decide

open AustrianLawLean.HeimarbG.Gesamtvertrag in
/-- **Frage:** Ich bin in keiner Interessenvertretung, mein Auftraggeber schon, und er ist durch einen Heimarbeitsgesamtvertrag gebunden. Gilt der für mich? **Antwort:** Ja, während seiner Geltung, soweit Ihre Arbeit in seinen Geltungsbereich fällt und solange für Sie kein anderer
    Heimarbeitsgesamtvertrag abgeschlossen ist (§ 45 Abs 3 HeimarbG). -/
theorem frage_aussenseiter : inhaltsWirkung ⟨2026, 12, 25⟩ false true true false false = some true := by decide

open AustrianLawLean.HeimarbG.Gesamtvertrag in
/-- **Frage:** Unser Gesamtvertrag von 1. Jänner 2027 sagt nichts über seine Laufzeit. Können wir ihn am 2. Jänner 2028 mit eingeschriebenem Brief kündigen, und wann endet er? **Antwort:** Ja, das Jahr ist
    abgelaufen; er endet am 30. April 2028, dem ersten Monatsletzten nach drei Monaten (§ 49 Abs 1 HeimarbG). Ohne eingeschriebenen Brief wäre die Kündigung unwirksam. -/
theorem frage_kuendigung :
    kuendigung false true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = some (.ja, ⟨2028, 4, 30⟩) ∧
    kuendigung false false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = some (.nein, ⟨2028, 4, 30⟩) := by decide +kernel

open AustrianLawLean.HeimarbG.Gesamtvertrag in
/-- **Frage:** Der Gesamtvertrag ist erloschen. Gilt für mein schon laufendes Heimarbeitsverhältnis trotzdem noch, was er vorsah? **Antwort:** Ja, bis ein neuer Gesamtvertrag oder ein Tarif wirksam wird
    oder Sie einen neuen Einzelvertrag schließen (§ 50 HeimarbG). Wer erst nach dem Erlöschen beginnt, fällt nicht darunter. -/
theorem frage_nachwirkung :
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ none none none = some true ∧
    nachwirkung false ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ none none none = some false := by decide

end AustrianLawLean.Fragen.HeimarbeitTarife

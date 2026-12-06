import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.ABGB.VerjaehrungHemmung

/-!
# Fragen: Verjährungsfristen

Beispielfragen an die Module von AP 96. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verjaehrungsfristen

/-! ## Verjährung von Schadenersatz und Gewährleistung -/

open AustrianLawLean.ABGB.VerjaehrungSchadenersatz AustrianLawLean.AVG.Fristen in
/-- **Frage:** Am 15. September 2023 habe ich erfahren, dass ein Wasserschaden von einem Installateur stammt, aber erst
    am 6. Dezember 2023 durch ein Gutachten, woran es lag. Kann ich meinen Schadenersatz am 20. November 2026 noch
    einklagen?
    **Antwort:** Ja, nach der Rechtsprechung beginnt die dreijährige Frist des § 1489 ABGB erst, wenn auch die
    Schadensursache bekannt ist (RS0034951), also am 6. Dezember 2023; sie endet am 6. Dezember 2026. -/
theorem frage_ursache_unbekannt :
    rechtzeitig { handlung := ⟨2022, 6, 1⟩, schadenseintritt := ⟨2023, 9, 1⟩,
                  schaden := { tatsaechlich := some ⟨2023, 9, 15⟩ },
                  schaediger := { tatsaechlich := some ⟨2023, 9, 15⟩ },
                  ursache := { tatsaechlich := some ⟨2023, 12, 6⟩ } } (tagNr 2026 11 20) = true := by
  decide

open AustrianLawLean.AVG.Fristen AustrianLawLean.ABGB.VerjaehrungHemmung in
/-- **Frage:** Meine Verjährungsfrist endet am Sonntag, dem 6. Dezember 2026. Ist meine Klage, die am Montag, dem
    7. Dezember 2026, bei Gericht einlangt, noch rechtzeitig?
    **Antwort:** Ja, nach der Rechtsprechung gilt § 903 Satz 3 ABGB (Sonntag oder anerkannter Feiertag, dann der
    nächstfolgende Werktag) auch für Verjährungsfristen (OGH 4 Ob 546/92); nach dem bloßen Wortlaut wäre die Klage
    zu spät. -/
theorem frage_sonntag :
    rechtzeitigRsp kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 7) = true := by
  decide

open AustrianLawLean.AVG.Fristen AustrianLawLean.ABGB.VerjaehrungHemmung in
/-- **Frage:** Wir haben monatelang über einen Vergleich verhandelt, die Verjährungsfrist endete am 6. Dezember 2026.
    Nach dem Scheitern der Gespräche warte ich fünf Monate und klage dann. Kann der Gegner sich auf die Verjährung
    berufen?
    **Antwort:** Ja. Vergleichsverhandlungen hemmen den Fristlauf nicht (RS0034636); nur wenn sie bis zum Fristende
    geführt wurden, nimmt der OGH eine Ablaufhemmung an (RS0034518, RS0034501), und die Klage müsste dann
    innerhalb angemessener Frist nach dem Abbruch kommen (RS0034942). Fünf Monate gelten als zu lang (im Modell:
    nicht angemessen). -/
theorem frage_vergleich_zu_spaet :
    klageFolge (tagNr 2026 12 7) (tagNr 2027 5 20) true false = .verjaehrtEinwandGreift := by
  decide

open AustrianLawLean.AVG.Fristen AustrianLawLean.ABGB.VerjaehrungHemmung in
/-- **Frage:** Ich habe am 10. Jänner 2025 ein Haus gekauft und übernommen (Gewährleistung nach § 933 ABGB, kein
    Verbrauchergeschäft). Kann ich Gewährleistungsrechte am 1. April 2028 noch geltend machen?
    **Antwort:** Ja, bei einer unbeweglichen Sache dauert die Gewährleistungsfrist drei Jahre (bis 10. Jänner 2028)
    und die Rechte verjähren erst drei Monate danach (bis 10. April 2028, § 933 Abs 1 und 3 ABGB). -/
theorem frage_haus_gewaehrleistung :
    tagNr 2028 4 1 ≤ verjaehrungEnde .unbeweglich ⟨2025, 1, 10⟩ := by
  decide

open AustrianLawLean.ABGB.VerjaehrungSchadenersatz AustrianLawLean.AVG.Fristen in
/-- **Frage:** Ich wurde 2003 als Kind (geboren am 1. Mai 2001) bei einer Vorsatztat so schwer verletzt, dass die Tat
    mit mehr als einem Jahr Freiheitsstrafe bedroht ist. Kann ich 2045 noch Schadenersatz einklagen?
    **Antwort:** Ja, bei solchen Taten gilt nur die Frist von dreißig Jahren, und sie beginnt nicht vor dem
    18. Geburtstag (§ 1489 Satz 2 und § 1494 Abs 2 Satz 2 ABGB, seit 1. Jänner 2020 auch für alte Ansprüche); sie
    endet am 1. Mai 2049. -/
theorem frage_kind_vorsatztat :
    rechtzeitig { handlung := ⟨2003, 3, 10⟩, schadenseintritt := ⟨2003, 3, 10⟩, vorsatzstraftat := true,
                  geburt := some ⟨2001, 5, 1⟩ } (tagNr 2045 6 1) = true := by
  decide

end AustrianLawLean.Fragen.Verjaehrungsfristen

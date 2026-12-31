import AustrianLawLean.TirGemKUFG.Fristen
import AustrianLawLean.TirGemKUFG.Versehrtenrente
import AustrianLawLean.TirGemKUFG.Hinterbliebene

/-!
# Fragen: Kranken- und Unfallfürsorge der Tiroler Gemeindebeamten (TGKUFG 2026)

Beispielfragen an die Module `TirGemKUFG.Versehrtenrente` (§§ 39 bis 42) und `TirGemKUFG.Hinterbliebene` (§§ 46, 48 bis 51). Die Antworten
gelten im Modell, nicht für einen konkreten Fall; Annahmen stehen im Dateikopf der Module, insbesondere: keine Rundung im Gesetz,
Ereignisse vor dem 1. Oktober 2026 ohne Übergangsregel. Die Fragen gelten nicht für Beamte der Stadtgemeinde Innsbruck (§§ 16 Abs 1, 81). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirGemKUFG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TirGemKUFG.Versehrtenrente
open AustrianLawLean.TirGemKUFG.Hinterbliebene

/-! ## Versehrtenrente -/

/-- **Frage:** Sie sind Gemeindebeamtin oder Gemeindebeamter in Tirol (nicht in Innsbruck). Bei einem Dienstunfall ist Ihre Erwerbsfähigkeit um 20 v. H. gemindert,
und das dauert voraussichtlich länger als ein Jahr. Bekommen Sie eine Versehrtenrente?
    **Antwort:** Ja. Bei einem Dienstunfall genügen 20 v. H. Minderung, wenn sie mehr als drei Monate dauert (§ 39 Abs 1). Dauert sie
    voraussichtlich höchstens ein Jahr, gibt es unter den Voraussetzungen des § 44 Abs 1 statt der Rente Versehrtengeld. -/
theorem frage_dienstunfall_20_prozent : anspruch .dienstunfall 20 ja nein = ja := by decide

/-- **Frage:** Sie sind Gemeindebeamtin oder Gemeindebeamter in Tirol (nicht in Innsbruck). Ihre Berufskrankheit wurde im Einzelfall nach § 19 Abs 2 anerkannt, die Minderung beträgt 20 v. H. Bekommen Sie eine Versehrtenrente?
    **Antwort:** Nein. Bei einer im Einzelfall anerkannten Berufskrankheit braucht es mindestens 50 v. H. Minderung, die länger als drei Monate
    dauert (§ 39 Abs 2). -/
theorem frage_berufskrankheit_einzelfall : anspruch .berufskrankheitEinzelfall 20 ja nein = nein := by decide

/-- **Frage:** Sie sind Gemeindebeamtin oder Gemeindebeamter in Tirol (nicht in Innsbruck) mit einer Bemessungsgrundlage von 3 000 Euro im Monat. Wie hoch ist die Vollrente, wenn Sie völlig erwerbsunfähig sind?
    **Antwort:** Zwei Drittel der Bemessungsgrundlage, also 2 000 Euro im Monat (§ 40 Abs 2). Geht sich der Betrag nicht in ganzen Cent aus, sagt das Gesetz nicht, wie gerundet wird. -/
theorem frage_vollrente_drei_tausend : vollrente 300000 = some 200000 := by decide

/-! ## Hinterbliebene -/

/-- **Frage:** Ihr Mann war Gemeindebeamter in Tirol (nicht in Innsbruck) und ist an den Folgen eines Dienstunfalls gestorben. Bekommen Sie als Witwe eine Rente, wenn Sie erst nach seinem Unfall
geheiratet haben, er innerhalb des ersten Ehejahres starb und Sie kein gemeinsames Kind geboren haben?
    **Antwort:** Nein. Dann besteht kein Anspruch auf Witwenrente (§ 46 Abs 3). Wurde in der Ehe oder vor der Eheschließung ein
    gemeinsames Kind geboren, auch wenn es inzwischen gestorben ist, schließt diese Regel den Anspruch nicht aus. Den Beitrag zu den
    Bestattungskosten müssen Sie binnen zwei Jahren nach dem Tod geltend machen (§ 24 Abs 5 TGKUFG 2026). -/
theorem frage_witwe_erstes_ehejahr :
    witwenAnspruch ja ja nein = nein ∧
    AustrianLawLean.TirGemKUFG.Fristen.rechtzeitig .nachTod ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ .nein = nein := by decide +kernel

/-- **Frage:** Sie sind in Tirol Witwe eines Gemeindebeamten (nicht in Innsbruck), der Tod war Folge eines Dienstunfalls; die Bemessungsgrundlage ist 2 000 Euro. Bekommen Sie bei einer Wiederverheiratung eine Abfindung, und wie hoch
ist sie?
    **Antwort:** Ja, das 35fache der Witwenrente von 20 v. H., also 14 000 Euro (§ 46 Abs 4). Die Abfindung richtet sich nach dem Satz von
    20 v. H., auch wenn Sie die Rente mit 40 v. H. bezogen haben. -/
theorem frage_witwe_abfindung : wiederverheiratungsAbfindung 200000 = 1400000 := by decide

/-- **Frage:** Ein Gemeindebeamter in Tirol (nicht in Innsbruck) ist an den Folgen eines Dienstunfalls gestorben. Seine Eltern waren von ihm überwiegend unterhalten
und sind bedürftig. Die Witwe und die Waisen beziehen zusammen schon 70 v. H. der Bemessungsgrundlage. Bekommen die Eltern etwas?
    **Antwort:** Ja, zusammen 10 v. H., weil die Renten bei 80 v. H. enden (§§ 49 und 50). Sie müssen die Rente beantragen. Kommt der Antrag binnen drei Monaten nach dem Tod, beginnt sie mit dem Monatsersten nach dem Tod,
    später erst mit dem Monatsersten nach dem Antrag (§§ 47 Abs 2 und 49 TGKUFG 2026). -/
theorem frage_eltern_rest :
    elternRente 70 = 10 ∧
    AustrianLawLean.TirGemKUFG.Fristen.anfallTag ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some ⟨2027, 2, 1⟩ ∧
    AustrianLawLean.TirGemKUFG.Fristen.anfallTag ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = some ⟨2027, 5, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.TirGemKUFG

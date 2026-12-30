import AustrianLawLean.TirGemKUFG.Versehrtenrente
import AustrianLawLean.TirGemKUFG.Hinterbliebene

/-!
# Fragen: Kranken- und Unfallfürsorge der Tiroler Gemeindebeamten (TGKUFG 2026)

Beispielfragen an die Module `TirGemKUFG.Versehrtenrente` (§§ 39 bis 42) und `TirGemKUFG.Hinterbliebene` (§§ 46, 48 bis 51). Die Antworten
gelten im Modell, nicht für einen konkreten Fall; Annahmen stehen im Dateikopf der Module, insbesondere: keine Rundung im Gesetz,
Ereignisse vor dem 1. Oktober 2026 ohne Übergangsregel. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirGemKUFG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TirGemKUFG.Versehrtenrente
open AustrianLawLean.TirGemKUFG.Hinterbliebene

/-! ## Versehrtenrente -/

/-- **Frage:** Ich bin Gemeindebeamter in Tirol. Bei einem Dienstunfall ist meine Erwerbsfähigkeit um 20 v. H. gemindert, und das dauert
länger als drei Monate. Bekomme ich eine Versehrtenrente?
    **Antwort:** Ja. Bei einem Dienstunfall genügen 20 v. H. Minderung, wenn sie mehr als drei Monate dauert (§ 39 Abs 1). -/
theorem frage_dienstunfall_20_prozent : anspruch .dienstunfall 20 ja nein = ja := by decide

/-- **Frage:** In Tirol wurde meine Berufskrankheit im Einzelfall nach § 19 Abs 2 anerkannt, die Minderung beträgt 20 v. H. Bekomme ich eine Versehrtenrente?
    **Antwort:** Nein. Bei einer im Einzelfall anerkannten Berufskrankheit braucht es mindestens 50 v. H. Minderung, die länger als drei Monate
    dauert (§ 39 Abs 2). -/
theorem frage_berufskrankheit_einzelfall : anspruch .berufskrankheitEinzelfall 20 ja nein = nein := by decide

/-- **Frage:** Als Gemeindebeamter in Tirol habe ich eine Bemessungsgrundlage von 3 000 Euro im Monat. Wie hoch ist die Vollrente, wenn ich völlig erwerbsunfähig bin?
    **Antwort:** Ja, zwei Drittel, also 2 000 Euro im Monat (§ 40 Abs 2). Ist der Betrag nicht ganz in Cent, sagt das Gesetz nichts zur
    Rundung; das Modell gibt dann keinen Betrag an. -/
theorem frage_vollrente_drei_tausend : vollrente 300000 = some 200000 := by decide

/-! ## Hinterbliebene -/

/-- **Frage:** Mein Mann ist in Tirol an den Folgen eines Dienstunfalls gestorben. Bekomme ich als Witwe eine Rente, wenn wir erst nach seinem Unfall
geheiratet haben, er innerhalb des ersten Ehejahres starb und wir kein gemeinsames Kind geboren haben?
    **Antwort:** Nein. Dann besteht kein Anspruch auf Witwenrente (§ 46 Abs 3). Wurde ein gemeinsames Kind geboren, auch wenn es inzwischen gestorben ist, besteht der Anspruch. -/
theorem frage_witwe_erstes_ehejahr : witwenAnspruch ja ja nein = nein := by decide

/-- **Frage:** Ich bin in Tirol Witwe, der Tod war ein Dienstunfall; Bemessungsgrundlage 2 000 Euro. Bekomme ich bei einer Wiederverheiratung eine Abfindung, und wie hoch
ist sie?
    **Antwort:** Ja, das 35fache der Witwenrente von 20 v. H., also 14 000 Euro (§ 46 Abs 4). Die Abfindung richtet sich nach dem Satz von
    20 v. H., auch wenn Sie die Rente mit 40 v. H. bezogen haben. -/
theorem frage_witwe_abfindung : wiederverheiratungsAbfindung 200000 = 1400000 := by decide

/-- **Frage:** Ich bin in Tirol Gemeindebeamter und bin an den Folgen eines Dienstunfalls gestorben. Meine Eltern waren von mir überwiegend unterhalten
und sind bedürftig. Die Witwe und die Waisen beziehen zusammen schon 70 v. H. der Bemessungsgrundlage. Bekommen meine Eltern etwas?
    **Antwort:** Ja, zusammen 10 v. H., weil die Renten bei 80 v. H. enden (§ 49 in Verbindung mit § 50). Wären es 80 v. H. oder mehr, gäbe es
    nichts. -/
theorem frage_eltern_rest : elternRente 70 = 10 := by decide

end AustrianLawLean.Fragen.TirGemKUFG

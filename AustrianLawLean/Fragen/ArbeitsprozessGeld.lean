import AustrianLawLean.ASGG.Feststellung54
import AustrianLawLean.ASGG.KostenVerfahren58
import AustrianLawLean.ASGG.Lohnzinsen49a
import AustrianLawLean.ASGG.Parteien51

/-!
# Fragen: Geld, Fristen und Kosten im Streit mit dem Arbeitgeber (§§ 44, 49a, 51, 54, 58 ASGG)

Beispielfragen zum Arbeits- und Sozialgericht. Die Antworten gelten im Modell und für die am 28. Dezember 2026 geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArbeitsprozessGeld

open AustrianLawLean.ASGG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihr Arbeitgeber in Österreich zahlt den Lohn zu spät. Bekommen Sie mehr als vier Prozent Zinsen?
    **Antwort:** Ja, in der Regel. Für Forderungen aus dem Arbeitsverhältnis sind es 9,2 Prozentpunkte über dem Basiszinssatz, der am Tag nach der Fälligkeit gilt (§ 49a ASGG). Hat der Arbeitgeber aus einer vertretbaren Rechtsansicht nicht gezahlt, bleibt es bei vier Prozent. -/
theorem frage_lohn_zu_spaet_zinsen :
    Lohnzinsen49a.satzBp Lohnzinsen49a.musterForderung Lohnzinsen49a.musterBasis = some 1020 ∧
    Lohnzinsen49a.satzBp { Lohnzinsen49a.musterForderung with vertretbareRechtsansicht := .ja } Lohnzinsen49a.musterBasis = some 400 := by
  decide

/-- **Frage:** Sie arbeiten in Österreich als freie Dienstnehmerin oder freier Dienstnehmer. Zählen Sie für das Arbeitsgericht als Arbeitnehmer?
    **Antwort:** Nicht unbedingt. Es kommt darauf an, ob Sie arbeitnehmerähnlich sind: Sie arbeiten im Auftrag und für Rechnung bestimmter Personen und sind wirtschaftlich unselbständig (§ 51 Abs 3 Z 2 ASGG). Ob Sie wirtschaftlich abhängig sind, ist eine Frage des Einzelfalls. -/
theorem frage_freier_dienstnehmer_arbeitsgericht :
    Parteien51.arbeitnehmerGleich false Parteien51.musterBeschaeftigung = .ja ∧
    Parteien51.arbeitnehmerGleich false { Parteien51.musterBeschaeftigung with wirtschaftlichUnselbstaendig := .nein } = .nein ∧
    Parteien51.arbeitnehmerGleich false { Parteien51.musterBeschaeftigung with wirtschaftlichUnselbstaendig := .offen } = .offen := by
  decide

/-- **Frage:** Der Betriebsrat klagt in Österreich auf Feststellung, ob Ihnen eine Zulage zusteht. Kann Ihre eigene Forderung in dieser Zeit verfallen?
    **Antwort:** Nein. Solange dieses Verfahren läuft, sind alle Fristen zur Geltendmachung gehemmt (§ 54 Abs 5 ASGG). Danach bleiben mindestens drei Monate, bei einer kürzeren ursprünglichen Frist nur diese. Voraussetzung ist, dass die Klage zulässig nach § 54 ist und vor Ablauf Ihrer Frist eingebracht wurde. -/
theorem frage_betriebsrat_klagt_verfall :
    Feststellung54.fristende Feststellung54.musterFrist = .am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2027, 9, 1⟩) ∧
    Feststellung54.gehemmtBis { Feststellung54.musterFrist with ablauf := ⟨2027, 3, 1⟩, monate := 2 } = ⟨2027, 7, 31⟩ := by
  decide +kernel

/-- **Frage:** Sie verlieren in Österreich die Klage gegen Ihren Arbeitgeber um offenen Lohn zur Gänze. Müssen Sie auch die Kosten des Arbeitgebers ersetzen?
    **Antwort:** Ja. In Arbeitsrechtssachen um Ansprüche aus dem Arbeitsverhältnis gelten die Kostenregeln der ZPO: Wer ganz verliert, ersetzt die Kosten (§ 41 ZPO). Die Kosten der Laienrichter zahlen Sie nicht (§ 58 Abs 2 ASGG). -/
theorem frage_klage_verloren_kosten :
    KostenVerfahren58.kostenersatz .arbeit50Abs1 false (some .klaeger) (.partei .beklagter) = .besteht ∧
    KostenVerfahren58.laienrichterKostenZuErsetzen true = .ausgeschlossen := by
  decide

/-- **Frage:** Das Arbeitsgericht hat über 500 Euro entschieden. Ist Ihre Berufung wie in anderen Zivilsachen auf wenige Gründe beschränkt?
    **Antwort:** Nein. Die Beschränkung bei kleinen Beträgen gilt in Arbeitsrechtssachen nicht (§ 44 Abs 1 ASGG). Eine mündliche Berufungsverhandlung findet bis 2 000 Euro aber nur statt, wenn das Gericht sie für erforderlich hält. -/
theorem frage_berufung_bei_500_euro :
    KostenVerfahren58.nichtAnzuwendendeZpo.contains "501" = true ∧
    KostenVerfahren58.verhandlungNurBeiBedarf 50000 ⟨2026, 12, 28⟩ .nein = some .ausgeschlossen ∧
    KostenVerfahren58.verhandlungNurBeiBedarf 200001 ⟨2026, 12, 28⟩ .nein = some .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.ArbeitsprozessGeld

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
    **Antwort:** Ja, in der Regel. Für Forderungen aus dem Arbeitsverhältnis sind es 9,2 Prozentpunkte über dem Basiszinssatz vom Tag nach der Fälligkeit. Hat der Arbeitgeber aus einer vertretbaren Rechtsansicht nicht gezahlt, bleibt es bei vier Prozent. -/
theorem frage_lohn_zu_spaet_zinsen :
    Lohnzinsen49a.satzBp Lohnzinsen49a.musterForderung Lohnzinsen49a.musterBasis = some 1020 ∧
    Lohnzinsen49a.satzBp { Lohnzinsen49a.musterForderung with vertretbareRechtsansicht := .ja } Lohnzinsen49a.musterBasis = some 400 := by
  decide

/-- **Frage:** Sie arbeiten in Österreich als freie Dienstnehmerin oder freier Dienstnehmer. Zählen Sie für das Arbeitsgericht als Arbeitnehmer?
    **Antwort:** Nicht unbedingt. Wer im Auftrag und für Rechnung bestimmter Personen arbeitet und wirtschaftlich unselbständig ist, zählt als arbeitnehmerähnlich. Ein nur so genannter freier Dienstvertrag kann auch in Wahrheit ein Arbeitsverhältnis sein. Die höheren Zinsen für Arbeitnehmer gelten für bloß Arbeitnehmerähnliche nicht. -/
theorem frage_freier_dienstnehmer_arbeitsgericht :
    Parteien51.arbeitnehmerGleich false Parteien51.musterBeschaeftigung = .ja ∧
    Parteien51.arbeitnehmerGleich false { Parteien51.musterBeschaeftigung with wirtschaftlichUnselbstaendig := .nein } = .nein ∧
    Parteien51.arbeitnehmerGleich false { Parteien51.musterBeschaeftigung with wirtschaftlichUnselbstaendig := .offen } = .offen ∧
    Parteien51.nachAbs1 .privatrechtlichesArbeitsverhaeltnis true false = .besteht ∧
    Lohnzinsen49a.satzBp { Lohnzinsen49a.musterForderung with arbeitnehmeraehnlich := true } Lohnzinsen49a.musterBasis = none := by
  decide

/-- **Frage:** Der Betriebsrat in Österreich klagt auf Feststellung, ob mehreren Arbeitnehmern, auch Ihnen, eine Zulage zusteht. Kann Ihre Forderung in dieser Zeit verfallen?
    **Antwort:** Nein, wenn mindestens drei betroffen sind, Ihr Anspruch auf demselben Sachverhalt beruht und die Klage vor Ablauf Ihrer Frist kommt. Nach dem Ende bleiben zumindest drei Monate. War Ihre Frist kürzer, bleibt diese. -/
theorem frage_betriebsrat_klagt_verfall :
    Feststellung54.fristende { Feststellung54.musterFrist with ablauf := .am ⟨2027, 3, 1⟩ } =
      some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2027, 8, 31⟩)) ∧
    Feststellung54.fristende { Feststellung54.musterFrist with fristbeginn := ⟨2027, 1, 29⟩, dauer := .wochen 6 } =
      some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2027, 7, 12⟩)) ∧
    Feststellung54.fristende { Feststellung54.musterFrist with derselbeSachverhalt := .nein } =
      some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2027, 6, 1⟩)) := by
  decide +kernel

/-- **Frage:** Sie verlieren in Österreich die Klage gegen Ihren Arbeitgeber um offenen Lohn zur Gänze. Müssen Sie auch die Kosten des Arbeitgebers ersetzen?
    **Antwort:** Ja, in der Regel. Wer in einem Streit aus dem Arbeitsverhältnis ganz verliert, ersetzt dem Gegner die Kosten. Die Kosten der Laienrichter zahlen Sie nicht. -/
theorem frage_klage_verloren_kosten :
    KostenVerfahren58.kostenersatz .arbeit50Abs1 false (some .klaeger) (.partei .beklagter) = .besteht ∧
    KostenVerfahren58.laienrichterKostenZuErsetzen true = .ausgeschlossen := by
  decide

/-- **Frage:** Das Arbeitsgericht in Österreich hat über 500 Euro entschieden. Ist Ihre Berufung wie in anderen Zivilsachen auf wenige Gründe beschränkt?
    **Antwort:** Nein. Diese Beschränkung bei kleinen Beträgen gilt in Arbeitssachen nicht. Bis 2 000 Euro wird aber nur mündlich verhandelt, wenn das Gericht es für nötig hält. -/
theorem frage_berufung_bei_500_euro :
    KostenVerfahren58.berufungsgrundMitParagraf44 true ⟨2026, 12, 28⟩ 50000 .nein .uebrige = .nichtGeregelt ∧
    KostenVerfahren58.berufungsgrundMitParagraf44 false ⟨2026, 12, 28⟩ 50000 .nein .uebrige = .ausgeschlossen ∧
    KostenVerfahren58.verhandlungNurBeiBedarf 50000 ⟨2026, 12, 28⟩ .nein = some .ausgeschlossen ∧
    KostenVerfahren58.verhandlungNurBeiBedarf 200001 ⟨2026, 12, 28⟩ .nein = some .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.ArbeitsprozessGeld

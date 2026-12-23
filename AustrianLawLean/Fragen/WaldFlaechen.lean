import AustrianLawLean.ForstG.Waldboden

/-!
# Fragen: Kahlschlag, Rückeweg, Aufforstung im Gebirge

Beispielfragen zu `ForstG.Waldboden` und zum Großkahlhieb in `ForstG.Wiederbewaldung`. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldFlaechen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.ForstG.Wald AustrianLawLean.ForstG.Waldboden AustrianLawLean.ForstG.Wiederbewaldung

/-- **Frage:** Ich habe meinen Wald kahl geschlagen und will wieder aufforsten. Ist die Fläche bis dahin noch Wald im Sinn des Forstgesetzes? **Antwort:** Ja, wenn sie vorher Wald war und der Bewuchs nur vorübergehend beseitigt ist
    (§ 1a Abs 2 ForstG); ob er nur vorübergehend beseitigt ist, ist hier angenommen. Außerdem ist keine Ausnahme nach Abs 4 oder 5 angenommen. Steht die nur vorübergehende Beseitigung nicht fest, ist die Antwort offen. -/
theorem frage_kahlschlag_bleibt_wald :
    istWald (waldeigenschaft false 8000 0 40 none) (nachAbs2 true true .ja) .nein = .ja := (kahlflaeche_bleibt_wald 8000 0 40).2.1

/-- **Frage:** Ein 4 Meter breiter Rückeweg in meinem Wald ist dauernd unbestockt. Gilt er als Wald? **Antwort:** Ja, insoweit er in unmittelbarem räumlichem und forstbetrieblichem Zusammenhang mit dem Wald steht, unmittelbar dessen
    Bewirtschaftung dient (§ 1a Abs 3 ForstG) und dafür für den ordnungsgemäßen forstlichen Betrieb erforderlich ist (VwGH 93/10/0227 und 96/10/0071, zur gleichlautenden früheren Bestimmung); alle drei sind hier angenommen. Was darüber hinaus anders genutzt wird,
    ist nicht erfasst. Das Mindestmaß von 10 m Breite (Abs 1) ist dafür nicht verlangt. Angenommen ist auch, dass keine Ausnahme nach Abs 4 oder 5 vorliegt. Gilt für die seit 1. Juni 2002 geltende Fassung. -/
theorem frage_rueckeweg :
    istWald (waldeigenschaft false 400 0 4 none) .nein (nachAbs3 true .ja .ja .ja) = .ja := nebenflaeche_ohne_mindestmass 400 0 4

/-- **Frage:** Ich habe eine Fläche, die bisher nicht Wald war, 300 Höhenmeter unter der natürlichen Baumgrenze gefördert aufgeforstet; die Förderung ist ausgezahlt, die Kultur erst eine Wachstumsperiode alt. Ist das am 22. Dezember 2026 schon Waldboden?
    **Antwort:** Nein, wenn die Förderung eine nach dem X. Abschnitt des ForstG ist (angenommen): In der Hochlage (innerhalb von 500 Höhenmetern unter der Baumgrenze, so seit 16. Juli 2004) gilt die Fläche erst ab Sicherung der Kultur als Waldboden
    (§ 4 Abs 3 ForstG). War die Fläche schon vorher Wald, ist sie es auch während der Aufforstung (§ 1a Abs 2). -/
theorem frage_hochlage_foerderung :
    foerderungUnterliegt ⟨2026, 12, 22⟩ true (verjuengungGesichert 1 true true) 1600 1900 = some false := by decide

/-- **Frage:** Ich schlage in meinem Hochwald einen 1 Meter breiten und 700 Meter langen Streifen kahl. Ist das ein verbotener Großkahlhieb? **Antwort:** Offen: § 82 Abs 2 lit a ForstG nennt nur die Länge, der VwGH (2003/10/0223)
    verlangt für einen Großkahlhieb mehr als einen halben Hektar, hatte aber keinen solchen Streifen zu beurteilen. Angenommen sind ein Rechteck, keine anzurechnenden angrenzenden Kahlflächen oder nicht gesicherten Verjüngungen (Abs 2 letzter Satz) und keine Ausnahmebewilligung (Abs 3). Andere Kahlhiebverbote (Abs 1 lit a) sind hier nicht geprüft. -/
theorem frage_sehr_schmaler_streifen : kahlhieb true 1 700 (1 * 700) false = .offen := by decide

end AustrianLawLean.Fragen.WaldFlaechen

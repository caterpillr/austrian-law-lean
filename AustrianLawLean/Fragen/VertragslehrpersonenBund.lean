import AustrianLawLean.VBG.PaedagogischerDienst
import AustrianLawLean.VBG.LehrpersonenPflichten
import AustrianLawLean.VBG.LehrpersonenEntgelt

/-!
# Fragen: Vertragslehrpersonen des Bundes (pädagogischer Dienst)

Beispielfragen an die Module `VBG.PaedagogischerDienst`, `VBG.LehrpersonenPflichten` und `VBG.LehrpersonenEntgelt`. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Sie betreffen Vertragslehrpersonen des Bundes, nicht Beamtinnen und Beamte und nicht
Landeslehrpersonen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragslehrpersonenBund

/-! ## Vertrag -/

open AustrianLawLean.VBG.PaedagogischerDienst in
/-- **Frage:** Ich bin Vertragslehrerin beim Bund in Österreich und habe nur befristete Verträge. Bin ich nach fünf Jahren unbefristet?
**Antwort:** Ja, sobald die befristeten Verträge zusammen länger als fünf Jahre dauern. Genau fünf Jahre reichen noch nicht.
Das gilt im neuen Dienstrecht (pädagogischer Dienst), nicht für Verträge nach dem alten Lehramtsrecht. -/
theorem frage_vbg_lp_befristung : unbefristetAbFuenfJahren 60 true = true ∧ unbefristetAbFuenfJahren 60 false = false := by
  decide

/-! ## Unterricht und Vertretung -/

open AustrianLawLean.VBG.LehrpersonenPflichten in
/-- **Frage:** Wie viele Wochenstunden muss ich als vollbeschäftigte Vertragslehrerin beim Bund in Österreich leisten?
**Antwort:** 24 Wochenstunden. 22 davon sind Unterricht oder Lernzeitbetreuung, zwei sind weitere Aufgaben. In der Oberstufe zählt eine
Stunde in Fächern der Lehrverpflichtungsgruppen I und II als 1,1 Stunden. Das gilt im neuen Dienstrecht (pädagogischer Dienst). -/
theorem frage_vbg_lp_stunden : unterrichtsverpflichtungWochenstunden = 24 ∧ unterrichtErfuellt (angerechneteZehntelstunden 20 0) = true ∧
    unterrichtErfuellt (angerechneteZehntelstunden 0 20) = false := by
  decide

open AustrianLawLean.VBG.LehrpersonenEntgelt in
/-- **Frage:** Ich bin Vertragslehrerin beim Bund in Österreich, vollbeschäftigt, und supplieren kommt oft vor. Werden die Vertretungsstunden
bezahlt?
**Antwort:** Erst ab der 25. Vertretungsstunde im Unterrichtsjahr, dann mit 50,80 € je Stunde. Bei Teilzeit ist die Zahl der unbezahlten
Stunden entsprechend kleiner. Das gilt für Vertretungen außerhalb Ihrer Diensteinteilung und im neuen
Dienstrecht (pädagogischer Dienst). -/
theorem frage_vbg_lp_supplieren : vertretungsverguetung 24 1 1 = 0 ∧ vertretungsverguetung 25 1 1 = 5080 ∧
    vertretungsverguetung 13 1 2 = 5080 := by
  decide

/-! ## Gehalt -/

open AustrianLawLean.VBG.LehrpersonenEntgelt in
/-- **Frage:** Wie hoch ist 2027 das Einstiegsgehalt einer vollbeschäftigten Vertragslehrerin beim Bund in Österreich?
**Antwort:** In Stufe 1 sind es 3 636,40 € brutto im Monat, ohne Zulagen. Während der Ausbildungsphase nach § 40 Abs 2 Z 6 VBG gibt es nur 85 %, also
3 090,94 €. Das gilt im neuen Dienstrecht (pädagogischer Dienst), in das Neueinsteigerinnen kommen. -/
theorem frage_vbg_lp_einstieg : monatsentgelt 1 false = some 363640 ∧ monatsentgelt 1 true = some 309094 := by
  decide

/-! ## Urlaub -/

open AustrianLawLean.VBG.LehrpersonenPflichten in
/-- **Frage:** Bis wann darf ich als Vertragslehrerin beim Bund in Österreich in den Sommerferien Urlaub machen, wenn das neue Schuljahr am Montag,
dem 6. September 2027, beginnt?
**Antwort:** Bis Montag, 30. August 2027. Der Urlaub beginnt frühestens nach den Schlussgeschäften, und dringende Aufgaben müssen
vorgesorgt sein. -/
theorem frage_vbg_lp_hauptferien : urlaubsEnde ⟨2027, 9, 6⟩ = ⟨2027, 8, 30⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.VertragslehrpersonenBund

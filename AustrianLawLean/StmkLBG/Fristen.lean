import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010 (StLBG): Bestattungsfrist

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024,
Fassung vom 13. Dezember 2026, CC BY 4.0.

**§ 23 StLBG** (`LST40035726`, Fassung LGBl. Nr. 19/2026, in Kraft seit 27. Februar 2026): „Eine Leiche ist
frühestens nach Vorliegen des Totenbeschauscheines und vor Ablauf von 14 Tagen nach dem Eintritt des Todes zu
bestatten. Ein längerer Aufschub der Bestattung ist nur zulässig, wenn sanitätspolizeiliche Bedenken nicht
dagegenstehen bzw. wenn durch geeignete Konservierungsmaßnahmen eine ausreichende Verzögerung des Zerfalles der
Leiche gewährleistet ist. […]“

## Rechnung der Frist (Lesart)

* **Tage statt Stunden (Lesart):** Der Wortlaut sagt „Ablauf von 14 Tagen nach dem Eintritt des Todes“. Das Modell
  rechnet in ganzen Kalendertagen: Der Todestag zählt nicht mit: „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“ (§ 902 Abs 1 ABGB, `NOR12018626`, Fassung vom 13. Dezember 2026).
  Die Frist läuft dann mit dem Ende des 14. Tages nach dem Todestag ab; am 14. Tag ist die Bestattung noch
  rechtzeitig, am 15. nicht mehr (`rechtzeitig_plusTage`). Eine Lesart, die schon den 14. Tag ausschließt, wäre
  eine andere Rechnung; der Wortlaut entscheidet die Frage nicht, und die Uhrzeit des Todes bleibt außer Betracht.
* **Totenbeschauschein (Tatsache):** Die Bestattung setzt das Vorliegen des Totenbeschauscheins voraus. Das Modell
  übernimmt das als Eingabe (`scheinVorliegt`), ohne Vorgabe.
* **Aufschub (nicht modelliert):** Ein längerer Aufschub über den 14. Tag hinaus ist nach dem zweiten Satz nur bei
  fehlenden sanitätspolizeilichen Bedenken oder bei geeigneter Konservierung zulässig; beides ist eine Wertung und
  wird nicht modelliert. Ebenso nicht die Anzeige des Aufschubs an die Gemeinde.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Ein Tag mehr oder weniger entscheidet (`rechtzeitig_plusTage`):** Bei jedem Todesdatum ist eine Bestattung am
  Tag `Tod + n` genau dann rechtzeitig, wenn `n ≤ 14` ist.
* **Frühere Bestattung bleibt zulässig, wenn die Frist gewahrt ist (`erlaubt_fruehere_bestattung`):** Hat der Schein
  vorgelegen und ist die Bestattung an einem Tag nach dem Tod und rechtzeitig, so ist jeder Tag zwischen Tod und
  Bestattung ebenfalls zulässig (sofern der Schein dann auch vorliegt).
* **Ohne Schein nie zulässig (`ohne_schein_nie`).**

## Nicht modelliert

* Aufschub über 14 Tage (§ 23 Satz 2), Anzeige des Aufschubs, Bestattungsart und -ort (§ 17, eigene Datei
  `StmkLBG/Angehoerige.lean`), Obduktion und Anatomie (§§ 12 ff., 17 Abs 2).
-/

namespace AustrianLawLean.StmkLBG.Fristen

open AustrianLawLean.Grundlagen

/-- § 23 StLBG, Lesart: Die Bestattung an dem Tag `bestattung` ist nach dem Tod am Tag `tod` rechtzeitig, wenn
sie nicht vor dem Todestag liegt und spätestens am 14. Tag nach dem Todestag erfolgt (der Todestag zählt nicht mit). -/
def rechtzeitig (tod bestattung : Datum) : Bool :=
  decide (tod.toTag ≤ bestattung.toTag) && decide (bestattung.toTag ≤ tod.toTag + 14)

/-- § 23 Satz 1 StLBG: Die Bestattung ist zulässig, wenn der Totenbeschauschein vorliegt (`scheinVorliegt`, Tatsache)
und die Frist des § 23 Satz 1 gewahrt ist (Lesart, `rechtzeitig`). Ein Aufschub über die Frist hinaus ist nicht
modelliert. -/
def erlaubt (scheinVorliegt : Bool) (tod bestattung : Datum) : Bool :=
  scheinVorliegt && rechtzeitig tod bestattung

/-- Am 14. Tag nach dem Tod ist die Bestattung noch rechtzeitig, am 15. Tag nicht mehr (für jeden Tag `d`,
Lesart des Tages, siehe Kopf). -/
theorem rechtzeitig_plusTage (d : Datum) (n : Nat) :
    rechtzeitig d (Datum.plusTage d n) = decide (n ≤ 14) := by
  unfold rechtzeitig
  rw [Datum.toTag_plusTage]
  by_cases h : n ≤ 14
  · simp [h]
  · simp [h]

/-- Die Grenze am 14. Tag und am 15. Tag für ein konkretes Todesdatum (13. Dezember 2026). -/
example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 27⟩ = true := by decide

example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = false := by decide

/-- Die Bestattung am Todestag selbst ist rechtzeitig (ob sie tatsächlich vor dem Schein möglich ist, regelt der
Schein, nicht die Frist). -/
example : erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 13⟩ = true := by decide

/-- Ohne Totenbeschauschein ist die Bestattung nie zulässig, auch innerhalb der Frist. -/
theorem ohne_schein_nie (tod bestattung : Datum) : erlaubt false tod bestattung = false := by
  simp [erlaubt]

/-- Wurde die Frist gewahrt und ist der Schein da, ist jede frühere Bestattung nach dem Tod ebenso zulässig: Liegt der Tag
`a` zwischen dem Todestag und dem Tag `b` einer zulässigen Bestattung, ist `a` zulässig (Monotonie der Tage vor der Frist). -/
theorem erlaubt_fruehere_bestattung (tod b a : Datum)
    (hb : erlaubt true tod b = true) (ha : tod.toTag ≤ a.toTag) (hab : a.toTag ≤ b.toTag) :
    erlaubt true tod a = true := by
  unfold erlaubt rechtzeitig at hb ⊢
  simp only [Bool.true_and, Bool.and_eq_true, decide_eq_true_eq] at hb ⊢
  omega

/-- Vor dem Todestag ist die Bestattung nie rechtzeitig (der 12. Dezember 2026 liegt vor dem Tod am 13. Dezember). -/
example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 12⟩ = false := by decide

/-- Beispiel: Der Tod am 13. Dezember 2026, der Schein liegt vor, die Bestattung am 27. Dezember (14. Tag) ist
rechtzeitig; am 28. Dezember (15. Tag) nicht mehr. -/
example : erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 27⟩ = true ∧
    erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = false := by decide

end AustrianLawLean.StmkLBG.Fristen

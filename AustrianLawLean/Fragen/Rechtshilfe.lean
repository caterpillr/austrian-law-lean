import AustrianLawLean.ARHG.Auslieferung

/-!
# Fragen: Auslieferung aus Österreich

Beispielfragen an das Modul zur Auslieferung (ARHG 10002441, Fassung am 31. 12. 2026). Die Antworten gelten unter den Annahmen im
Dateikopf des Moduls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtshilfe

open AustrianLawLean.ARHG.Auslieferung
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ein Staat außerhalb der Europäischen Union, nicht Island, Norwegen oder das Vereinigte Königreich, verlangt die
    Auslieferung eines österreichischen Staatsbürgers wegen einer Tat, auf die dort mehr als ein Jahr Freiheitsstrafe steht.
    Liefert Österreich aus? Ein Vertrag mit diesem Staat, der etwas anderes bestimmt, besteht nicht. (§ 12 ARHG)
    **Antwort:** Nein. Österreichische Staatsbürger werden nicht ausgeliefert. An einen Staat der Europäischen Union kann eine
    Übergabe dennoch möglich sein; dafür gelten andere Regeln. -/
theorem frage_staatsbuerger_nein :
    zulaessigkeit { musterFall with oesterreicher := true } = .unzulaessig := by decide

/-- **Frage:** Ein Staat außerhalb der Europäischen Union, nicht Island, Norwegen oder das Vereinigte Königreich, verlangt die
    Auslieferung zur Vollstreckung einer Freiheitsstrafe, die er in Abwesenheit verhängt hat. Sie wussten nichts von der
    Verhandlung, hatten keinen Verteidiger, haben auch später weder auf eine neue Verhandlung verzichtet noch eine Frist versäumt,
    und der Staat sichert keine neue Verhandlung zu. Ein Vertrag, der etwas anderes bestimmt, besteht nicht. Darf Österreich
    ausliefern? (§ 19a ARHG)
    **Antwort:** Nein, die Auslieferung ist dann unzulässig. -/
theorem frage_abwesenheit_ja :
    zulaessigkeit { musterFall with
        zurVerfolgung := false
        vollstreckung := ⟨true, 24⟩
        inAbwesenheitFreiheitsentziehend := true
        kenntnisDerLadung := nein
        verteidigerVertreten := nein
        verzichtOderVersaeumnis := nein
        zusicherungNeudurchfuehrung := nein } = .unzulaessig := by
  decide

/-- **Frage:** Ein Staat außerhalb der Europäischen Union, nicht Island, Norwegen oder das Vereinigte Königreich, verfolgt eine Tat,
    auf die dort die Todesstrafe steht. Liefert Österreich dorthin aus? Ein Vertrag, der etwas anderes bestimmt, besteht nicht.
    (§ 20 ARHG)
    **Antwort:** Nur wenn gewährleistet ist, dass die Todesstrafe nicht ausgesprochen wird; sonst ist die Auslieferung unzulässig.
    Ist die Todesstrafe schon verhängt und soll sie vollstreckt werden, liefert Österreich nie aus. -/
theorem frage_todesstrafe :
    zulaessigkeit { musterFall with todesstrafe := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with todesstrafe := true, todesstrafeZugesichert := ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with
        zurVerfolgung := false, vollstreckung := ⟨true, 24⟩, todesstrafe := true, todesstrafeZugesichert := ja } = .unzulaessig := by
  decide

end AustrianLawLean.Fragen.Rechtshilfe

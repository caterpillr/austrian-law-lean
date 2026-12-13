import AustrianLawLean.Grundlagen.Wertung

/-!
# Studentenheim: Verlängerung des Benützungsvertrags (§ 5a Abs 6 bis 8 StudHG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986, Gesetzesnummer
10009618, zuletzt geändert durch BGBl. I Nr. 15/2019): § 5a (`NOR40212076`, ab 1. 9. 2019). Eine künftige Fassung ist im RIS
nicht angekündigt (Gesamte Rechtsvorschrift, 13. 12. 2026).

Zitate:
* **§ 5a Abs 6 StudHG:** „Nach Ablauf des Zeitraums nach Abs. 1, 2, 3 oder 4 ist der Benützungsvertrag auf Wunsch des Studierenden
  jeweils um weitere 12 Monate zu verlängern. Der Studierende hat dem Studentenheimbetreiber seinen Verlängerungswunsch schriftlich
  mitzuteilen. Der Studentenheimbetreiber kann dafür im Heimstatut eine Frist festlegen.“
* **§ 5a Abs 7 StudHG:** „Nach Überschreitung der eineinhalbfachen studienrechtlich vorgesehenen Studiendauer besteht kein Anspruch
  auf Verlängerung des Benützungsvertrags. Der Studentenheimbetreiber kann im Heimstatut vorsehen, dass der Anspruch auf
  Vertragsverlängerung an den Nachweis eines im Heimstatut zu definierenden Mindeststudienerfolgs oder an die Erfüllung anderer,
  im Zusammenhang mit dem Widmungszweck des Studentenheims stehender Kriterien gebunden ist. Diese Kriterien sind auch auf der
  Website des Studentenheimbetreibers zu veröffentlichen.“
* **§ 5a Abs 8 StudHG:** „In Studentenheimen, die mit Mitteln des Bundes gefördert werden oder wurden, besteht ein Anspruch des
  Studierenden auf Vertragsverlängerung nur, wenn er sozial bedürftig ist und einen günstigen Studienfortgang nachweist. Ein
  günstiger Studienfortgang liegt vor, wenn der Studierende sein Studium ernsthaft und zielstrebig im Sinne des § 2 Abs. 1 lit. b
  des Familienlastenausgleichsgesetzes 1967, BGBl. Nr. 376, in der Fassung des Bundesgesetzes BGBl. Nr. 311/1992, betreibt. Soziale
  Bedürftigkeit und günstiger Studienfortgang liegen jedenfalls dann vor, wenn der Studierende eine Studienbeihilfe nach dem
  Studienförderungsgesetz 1992, BGBl. Nr. 305, in der jeweils geltenden Fassung bezieht. Eine Verlängerung über die eineinhalbfache
  Studienzeit hinaus kann erfolgen, wenn der Studierende glaubhaft machen kann, dass der Abschluss des Studiums in absehbarer Zeit
  zu erwarten ist. Für die Vorsitzenden der Heimvertretungen und deren Stellvertreter, die Sprecher der Heimvertretungen sowie für
  Studierendenvertreter nach dem HSG 2014, die diese Funktion zwei Jahre ausgeübt haben, ist der Benützungsvertrag um jeweils ein
  Semester für je zwei Jahre Tätigkeit über die eineinhalbfache Studiendauer hinaus zu verlängern.“

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "StudHG"` beim OGH (`Justiz`), ein Treffer (RS0133964, nur zu § 12, siehe
`StudHG.Vertrag`); beim VwGH und VfGH je 0 Treffer. Zu § 5a Abs 6 bis 8 wurde keine Entscheidung gefunden.

## Lesarten

* **Zeitpunkt des Vergleichs:** „Nach Überschreitung der eineinhalbfachen […] Studiendauer“ sagt nicht, zu welchem Zeitpunkt die
  Semester gezählt werden. Das Modell vergleicht die Zahl der Semester, die der Studierende zu Beginn des Verlängerungszeitraums
  bereits studiert hat (`studiertSemester`), mit dem Eineinhalbfachen der vorgesehenen Semester; „überschritten“ heißt echt mehr
  (`ueberschritten`; bei vier vorgesehenen Semestern sind sechs studierte noch nicht überschritten, sieben schon).
* **Erweiterung für Funktionäre:** Der Satz steht in Abs 8, der von Heimen handelt, die „mit Mitteln des Bundes gefördert werden
  oder wurden“. Das Modell wendet ihn nur dort an und rechnet je volle zwei Jahre Tätigkeit ein Semester (`funktionsSemester`:
  ganzzahlige Division durch zwei); die Zählung „je zwei Jahre“ ist Lesart.
* **Funktionärssemester ersetzen nicht die Voraussetzungen:** Ob Abs 8 Satz 5 den Anspruch auch ohne soziale Bedürftigkeit und
  günstigen Studienfortgang begründet („ist zu verlängern“), sagt das Gesetz nicht; das Modell hebt nur die Grenze an und
  verlangt die Voraussetzungen des Abs 8 weiter (Lesart).
* **Heimstatut-Kriterium (Abs 7 Satz 2) auch in geförderten Heimen:** Das Modell verlangt es dort zusätzlich zu den Voraussetzungen
  des Abs 8. Das Gesetz sagt nicht ausdrücklich, ob Abs 7 Satz 2 neben Abs 8 gilt.
* **`nein` heißt: kein Anspruch; es heißt nicht, dass der Betreiber nicht verlängern darf:** Auch ohne Anspruch kann der Betreiber verlängern
  (Abs 8 Satz 4: „kann erfolgen“ für den Abschluss in absehbarer Zeit; Abs 7 regelt nur den Anspruch).

## Befunde

* **Feststehendes schlägt Offenes:** Ist die eineinhalbfache Studiendauer (mit den Funktionärssemestern) überschritten, besteht
  für jede Belegung der offenen Wertungen kein Anspruch (`anspruch_ueberschritten`). In einem Bundesheim reicht ein feststehendes
  fehlende soziale Bedürftigkeit oder ein fehlender günstiger Studienfortgang zum Ergebnis `nein`, auch wenn die andere Voraussetzung offen ist
  (`anspruch_bund_nein`).
* **Studienbeihilfe genügt, wenn sonst alles passt:** Wer in einem Bundesheim Studienbeihilfe bezieht, hat innerhalb der
  Studiendauer den Anspruch, ohne dass eine Wertung nötig ist (`anspruch_beihilfe`); ohne Heimstatut-Kriterium ist das Ergebnis dann
  von den Wertungen unabhängig.
* **Monotonie:** Wird eine offene Wertung entschieden, ändert sich ein schon entschiedenes Ergebnis nie
  (`anspruch_monoton`).
* **Funktionäre:** Zwei Jahre Tätigkeit im Bundesheim verlängern die Grenze um ein Semester (`ueberschritten_funktionaer`,
  `ueberschritten_ohne_funktionaer`): Bei vier vorgesehenen Semestern ist die Grenze 6; mit zwei Jahren Tätigkeit sind sieben
  studierte Semester noch nicht überschritten.

## Nicht modelliert

* § 5a Abs 6 Satz 2 und 3 (schriftlicher Verlängerungswunsch, Frist im Heimstatut), die Länge der Verlängerung (12 Monate)
  und der Beginn des Verlängerungszeitraums; Abs 8 Satz 4 (Verlängerung über die Studienzeit, wenn der Abschluss absehbar ist: „kann“).
* Was die studienrechtlich vorgesehene Studiendauer in einem bestimmten Studium ist, was „sozial bedürftig“ und „ernsthaft und
  zielstrebig“ im Sinn des § 2 Abs 1 lit b FLAG 1967 bedeuten (Wertungen), und der Inhalt des Heimstatut-Kriteriums.
* § 5a Abs 8 Satz 4 (Verlängerung über die Studienzeit bei absehbarem Abschluss) ist Ermessen („kann“) und nicht modelliert.
* Der Bezug von Studienbeihilfe als Tatsache wird nicht geprüft (Eingabe); die Verweisung auf das StudFG ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StudHG.Verlaengerung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatsachen zum Anspruch auf Verlängerung. Alle Felder sind Pflichtfelder. -/
structure Studienlage where
  /-- Die studienrechtlich vorgesehene Studiendauer in Semestern (§ 5a Abs 7 Satz 1). -/
  vorgesehenSemester : Nat
  /-- Die Zahl der Semester, die der Studierende zu Beginn des Verlängerungszeitraums studiert hat (Lesart, siehe Dateikopf). -/
  studiertSemester : Nat
  /-- Wird oder wurde das Heim mit Mitteln des Bundes gefördert (Abs 8 Satz 1)? -/
  bundesgefoerdert : Bool
  /-- Bezieht der Studierende Studienbeihilfe nach dem StudFG 1992 (Abs 8 Satz 3)? -/
  studienbeihilfe : Bool
  /-- Volle Jahre Tätigkeit als Vorsitzender oder Stellvertreter einer Heimvertretung, Sprecher oder Studierendenvertreter
      (Abs 8 Satz 5). -/
  funktionsJahre : Nat
  /-- Sieht das Heimstatut ein Kriterium für die Verlängerung vor (Abs 7 Satz 2)? -/
  heimstatutKriterium : Bool

/-- Abs 8 Satz 5: Je zwei volle Jahre Tätigkeit ein Semester; nur in Heimen, die mit Mitteln des Bundes gefördert werden oder
    wurden (Lesart, siehe Dateikopf). -/
def funktionsSemester (l : Studienlage) : Nat :=
  if l.bundesgefoerdert then l.funktionsJahre / 2 else 0

/-- Abs 7 Satz 1 (mit Abs 8 Satz 5): Ist die eineinhalbfache vorgesehene Studiendauer, verlängert um die Funktionärssemester,
    überschritten? Gerechnet in halben Semestern: `2 * studiert > 3 * vorgesehen + 2 * funktionsSemester`. -/
def ueberschritten (l : Studienlage) : Bool :=
  3 * l.vorgesehenSemester + 2 * funktionsSemester l < 2 * l.studiertSemester

/-- Der Anspruch auf Verlängerung nach Abs 6 bis 8: `ja` (Anspruch), `nein` (kein Anspruch; verlängern darf der Betreiber
    trotzdem), `offen`. `sozial` und `guenstig` sind die Wertungen des Abs 8 Satz 1 und 2, `kriterium` ist die Erfüllung des
    Heimstatut-Kriteriums (nur gefragt, wenn `heimstatutKriterium`). Feststehende Gründe gegen den Anspruch schlagen offene
    Wertungen. -/
def anspruch (l : Studienlage) (sozial guenstig kriterium : Wertung) : Wertung :=
  if ueberschritten l then Wertung.nein
  else
    let abs8 :=
      if l.bundesgefoerdert then
        (if l.studienbeihilfe then Wertung.ja else Wertung.und sozial guenstig)
      else Wertung.ja
    if l.heimstatutKriterium then Wertung.und abs8 kriterium else abs8

/-- **Satz (§ 5a Abs 7 Satz 1):** Ist die eineinhalbfache Studiendauer überschritten, besteht kein Anspruch, gleich wie die
    Wertungen ausfallen, auch wenn sie offen sind. -/
theorem anspruch_ueberschritten (l : Studienlage) (h : ueberschritten l = true) (s g k : Wertung) :
    anspruch l s g k = .nein := by
  simp [anspruch, h]

/-- **Satz (§ 5a Abs 8 Satz 1):** In einem Bundesheim ohne Studienbeihilfe und ohne Überschreitung genügt ein feststehendes
    `nein` bei einer der beiden Voraussetzungen zum Ergebnis `nein`, auch wenn die andere offen ist (und gleich, ob das
    Heimstatut ein Kriterium kennt). -/
theorem anspruch_bund_nein (l : Studienlage) (hu : ueberschritten l = false) (hb : l.bundesgefoerdert = true)
    (hs : l.studienbeihilfe = false) (s g k : Wertung) (h : s = .nein ∨ g = .nein) :
    anspruch l s g k = .nein := by
  obtain ⟨v, st, b, sb, fj, hkr⟩ := l
  simp only at hb hs
  subst hb hs
  unfold anspruch
  simp only [hu, Bool.false_eq_true, ite_false, ite_true]
  rcases h with h | h
  · subst h
    cases hkr <;> cases g <;> cases k <;> first | decide | simp [Wertung.und]
  · subst h
    cases hkr <;> cases s <;> cases k <;> first | decide | simp [Wertung.und]

/-- **Satz (§ 5a Abs 8 Satz 3):** In einem Bundesheim mit Studienbeihilfe, innerhalb der Studiendauer und ohne
    Heimstatut-Kriterium besteht der Anspruch, gleich wie die Wertungen ausfallen. -/
theorem anspruch_beihilfe (l : Studienlage) (hu : ueberschritten l = false) (hb : l.bundesgefoerdert = true)
    (hs : l.studienbeihilfe = true) (hk : l.heimstatutKriterium = false) (s g k : Wertung) :
    anspruch l s g k = .ja := by
  simp [anspruch, hu, hb, hs, hk]

/-- **Satz (Monotonie):** Wird eine der offenen Wertungen entschieden, ändert das nie ein schon entschiedenes Ergebnis. -/
theorem anspruch_monoton (l : Studienlage) (s s' g g' k k' : Wertung)
    (hs : Wertung.Verfeinert s s') (hg : Wertung.Verfeinert g g') (hk : Wertung.Verfeinert k k') :
    Wertung.Verfeinert (anspruch l s g k) (anspruch l s' g' k') := by
  obtain ⟨v, st, b, sb, fj, hkr⟩ := l
  unfold anspruch
  by_cases hu : ueberschritten ⟨v, st, b, sb, fj, hkr⟩ = true
  · simp only [hu, ite_true]
    exact Wertung.verfeinert_refl _
  · simp only [hu, Bool.false_eq_true, ite_false]
    cases b <;> cases sb <;> cases hkr <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;>
      first
      | exact Wertung.verfeinert_refl _
      | exact Wertung.und_mono hs hg
      | exact Wertung.und_mono (Wertung.verfeinert_refl _) hk
      | exact Wertung.und_mono (Wertung.und_mono hs hg) hk

/-- Beispiel (Nicht-Leerheit, jeder Ausgang): Heim ohne Bundesförderung und ohne Heimstatut-Kriterium, vier vorgesehene
    Semester. Bei sechs studierten Semestern (genau das Eineinhalbfache) besteht der Anspruch, bei sieben nicht. -/
theorem anspruch_grenze :
    let l : Studienlage := ⟨4, 6, false, false, 0, false⟩
    anspruch l .offen .offen .offen = .ja ∧
    anspruch { l with studiertSemester := 7 } .offen .offen .offen = .nein := by
  decide

/-- Beispiel (Bundesheim, Ausgang `offen`): vier vorgesehene Semester, fünf studiert, keine Studienbeihilfe: Sind beide
    Wertungen offen, ist das Ergebnis offen; mit `sozial = ja` und `guenstig = ja` besteht der Anspruch, mit `sozial = nein`
    nicht. -/
theorem anspruch_bund_beispiel :
    let l : Studienlage := ⟨4, 5, true, false, 0, false⟩
    anspruch l .offen .offen .offen = .offen ∧
    anspruch l .ja .ja .offen = .ja ∧
    anspruch l .nein .offen .offen = .nein := by
  decide

/-- **Satz (§ 5a Abs 8 Satz 5, beide Seiten):** Bei vier vorgesehenen Semestern ist die Grenze im Bundesheim 6 Semester: Mit
    zwei Jahren Tätigkeit ist ein siebtes studiertes Semester noch nicht überschritten, mit einem Jahr schon. -/
theorem ueberschritten_funktionaer :
    ueberschritten ⟨4, 7, true, false, 2, false⟩ = false ∧
    ueberschritten ⟨4, 8, true, false, 2, false⟩ = true ∧
    ueberschritten ⟨4, 7, true, false, 1, false⟩ = true := by
  decide

/-- Dasselbe ohne Bundesförderung: Die Tätigkeit zählt dort nicht (Lesart), sieben Semester sind überschritten. -/
theorem ueberschritten_ohne_funktionaer :
    ueberschritten ⟨4, 7, false, false, 2, false⟩ = true := by
  decide

end AustrianLawLean.StudHG.Verlaengerung

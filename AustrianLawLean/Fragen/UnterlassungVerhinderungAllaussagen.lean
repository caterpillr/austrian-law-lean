import AustrianLawLean.StGB.UnterlassungVerhinderungAllaussagen

/-!
# Fragen: Unterlassung der Verhinderung und Volltrunkenheit (§§ 286, 287 StGB)

Beispielfragen an `StGB.UnterlassungVerhinderungAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `StGB.UnterlassungVerhinderung`: die Schwelle ‚ein Jahr übersteigend‘
nimmt die Obergrenze des Strafrahmens der nicht verhinderten Tat). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UnterlassungVerhinderungAllaussagen

open AustrianLawLean.StGB.UnterlassungVerhinderung

/-- **Frage:** Ich habe einen Diebstahl eines Bekannten (Strafdrohung bis zu sechs Monaten) kommen sehen und nichts getan. Kann § 286 StGB überhaupt zutreffen?
**Antwort:** Nein, im Modell nicht. Die nicht verhinderte Tat muss mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht sein; bei höchstens zwölf Monaten Obergrenze ist der Tatbestand nicht erfüllt,
gleich wie alle anderen Merkmale ausfallen (Annahme des Ausgangsmoduls: Die Schwelle misst die Obergrenze des Strafrahmens der Tat) (`unterlassen_bis_zwoelf_kein_tatbestand`, auch bei offenen oder bejahten Merkmalen). Ab dreizehn Monaten kommt es auf die übrigen Merkmale an. -/
theorem frage_schwelle_ein_jahr :
    (∀ u : Unterlassen, u.tatHoechststrafeMonate ≤ 12 → u.beurteile = .keinTatbestand) ∧
    (musterUnterlassen 13).beurteile = .tatbestandErfuellt ⟨0, 13, none⟩ :=
  ⟨fun u h => (unterlassen_bis_zwoelf_kein_tatbestand u h).2, by decide⟩

/-- **Frage:** Die Tat, die ich nicht verhindert habe, wird mit bis zu drei Jahren bedroht. Kann nach § 286 StGB im Modell eine Freiheitsstrafe von mehr als zwei Jahren in Betracht kommen?
**Antwort:** Nein. Der Rahmen des § 286 Abs 1 Satz 1 reicht bis zwei Jahre (24 Monate), und die Strafe darf nach Satz 2 nicht strenger sein als die für die Tat. Für jede Obergrenze der Tat ist eine
Strafe zulässig genau dann, wenn sie höchstens 24 Monate und höchstens die Obergrenze der Tat beträgt (`strafeZulaessig_gdw`); bei 36 Monaten Obergrenze sind 24 zulässig, 25 nicht. -/
theorem frage_mehr_als_zwei_jahre :
    (∀ t m : Nat, strafeZulaessig t m = true ↔ (m ≤ 24 ∧ m ≤ t)) ∧
    strafeZulaessig 36 24 = true ∧ strafeZulaessig 36 25 = false :=
  ⟨strafeZulaessig_gdw, by decide, by decide⟩

/-- **Frage:** Ich habe im Vollrausch mehrere Straftaten begangen. Wie viele Vergehen der Volltrunkenheit nach § 287 StGB sind das?
**Antwort:** Höchstens eines. Alle in demselben Rauschzustand verübten Taten begründen nur ein Vergehen nach § 287 (RS0095936, im Kopf von `StGB.UnterlassungVerhinderung`); im Modell
`anzahlVergehen_hoechstens_eins`: nie mehr als eines, und bei erfülltem Tatbestand eines genau dann, wenn es mindestens eine Tat gab. Im Beispiel drei Taten: ein Vergehen. -/
theorem frage_mehrere_taten_im_rausch :
    (∀ n : Nat, anzahlVergehen n ≤ 1) ∧ anzahlVergehen 3 = 1 :=
  ⟨fun n => (anzahlVergehen_hoechstens_eins n).1, by decide⟩

/-- **Frage:** Reichen 2,7 Promille, damit § 287 StGB (Volltrunkenheit) erfüllt ist?
**Antwort:** Nein, nicht allein, im Modell. Die Blutalkoholkonzentration ist dort kein Eingabefeld von `Volltrunkenheit`, sondern nur ein Indiz (`indiz`): erst ab 3,0 Promille (in besonderen Fällen ab 2,5) kann die Konzentration eine volle Berauschung indizieren; das Modell nennt die Stufe ab 3,0 ‚indiziert‘ (Lesart), von 2,5 bis unter 3,0 ‚nur in besonderen Fällen‘ und darunter ‚kein Indiz‘ (`indiz_gdw`; Modell zu RS0089898 und RS0089826, die von ‚voller Berauschung‘ bzw. Zurechnungsunfähigkeit sprechen; ihre Gleichsetzung ist eine Lesart). Der Tatbestand braucht außerdem alle vier Merkmale der Wertung
(Rausch, überwiegende Berauschung, Ausschluss der Zurechnungsfähigkeit, Rauschtat); ohne Angaben bleibt das Ergebnis offen. -/
theorem frage_promille_indiz :
    indiz 27 = .nurInBesonderenFaellen ∧ (∀ n : Nat, indiz n = .indiziert ↔ 30 ≤ n) ∧
    ({ rauschtatHoechststrafeMonate := 12 } : Volltrunkenheit).beurteile = .offen :=
  ⟨by decide, fun n => (indiz_gdw n).1, by decide⟩

end AustrianLawLean.Fragen.UnterlassungVerhinderungAllaussagen

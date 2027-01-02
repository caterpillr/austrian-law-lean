import AustrianLawLean.VBG.Dienstverhinderung
import AustrianLawLean.VBG.Urlaub
import AustrianLawLean.VBG.Karenz
import AustrianLawLean.VBG.Freistellung

/-!
# Fragen: Vertragsbedienstete des Bundes (Krankheit, Urlaub, Pflege und Frühkarenz)

Beispielfragen an die Module `VBG.Dienstverhinderung`, `VBG.Urlaub`, `VBG.Karenz` und `VBG.Freistellung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundAbwesenheit

/-! ## Krankheit -/

open AustrianLawLean.VBG.Dienstverhinderung in
/-- **Frage:** Ich arbeite seit knapp einem Jahr beim Bund in Österreich und bin seit mehr als 42 Tagen im Krankenstand. Bekomme ich noch Geld?
**Antwort:** Ja, aber nur noch die Hälfte, und das bis zum 84. Tag. Das gilt, wenn Sie die Krankheit nicht vorsätzlich oder grob fahrlässig
herbeigeführt haben. Nach fünf Dienstjahren ist die volle Zahlung länger. -/
theorem frage_vbgbund_krankenstand :
    entgelt { musterKrankenfall with verbrauchSechstel := 6 * 42 } = some .halb := by
  decide

open AustrianLawLean.VBG.Dienstverhinderung in
/-- **Frage:** Ich bin seit einem Jahr krank. Endet damit mein Dienstverhältnis beim Bund in Österreich?
**Antwort:** In der Regel ja, außer die Fortsetzung wurde vorher vereinbart. Man muss Sie aber mindestens drei Monate vorher nachweislich
verständigen. Kommt die Nachricht später, endet es erst drei Monate danach. Sind Sie bis dahin zurück im Dienst oder wurde verlängert, endet
es nicht. -/
theorem frage_vbgbund_jahr_krank :
    endeNachLangerVerhinderung true false ⟨2027, 1, 1⟩ (some ⟨2027, 11, 15⟩) false = .am ⟨2028, 2, 15⟩ := by
  decide

/-! ## Urlaub -/

open AustrianLawLean.VBG.Urlaub in
/-- **Frage:** Ich werde 2027 im Juni 43 und arbeite beim Bund in Österreich. Wie viel Urlaub habe ich heuer?
**Antwort:** Sie haben 240 Stunden. Die Erhöhung gilt schon für das ganze Jahr, wenn der Geburtstag vor dem 1. Juli liegt. Bei Teilzeit ist
es entsprechend weniger. -/
theorem frage_vbgbund_urlaub43 : grundausmass ⟨1984, 6, 30⟩ 2027 = 240 := by
  decide

open AustrianLawLean.VBG.Urlaub in
/-- **Frage:** Mein Chef beim Bund in Österreich hat mich nie aufgefordert, meinen alten Urlaub zu nehmen. Ist er trotzdem weg?
**Antwort:** Nein, ohne rechtzeitige, deutliche und nachweisliche Aufforderung verfällt er nicht. Dann wird er auch beim Ausscheiden
abgegolten. -/
theorem frage_vbgbund_verfall : verfallen 2027 .nein .nein 0 ⟨2030, 1, 1⟩ = .nein := by
  decide +kernel

/-! ## Pflege und Frühkarenz -/

open AustrianLawLean.VBG.Freistellung in
/-- **Frage:** Mein achtjähriges Kind ist noch einmal krank, meine Woche Pflegefreistellung beim Bund in Österreich ist schon verbraucht. Gibt es
mehr?
**Antwort:** Ja, eine zweite Woche, wenn das Kind noch unter zwölf ist und im gemeinsamen Haushalt lebt. Beim eigenen Kind reicht auch ohne
gemeinsamen Haushalt. Mehr als zwei Wochen im Jahr gibt es dafür nicht; danach können Sie offenen
Urlaub ohne Vereinbarung antreten. -/
theorem frage_vbgbund_zweite_woche :
    zweiteWoche true true 8 false = true ∧ reststunden 40 40 true = 40 := by
  decide

open AustrianLawLean.VBG.Karenz in
/-- **Frage:** Ich will beim Bund in Österreich nach der Geburt unseres Kindes Frühkarenz nehmen. Bis wann muss ich Bescheid geben?
**Antwort:** Spätestens eine Woche vor dem geplanten Antritt. Bei einer Adoption reicht es am Tag der Annahme oder Übernahme. Die Umstände,
die den Anspruch begründen oder beenden, sind sofort zu melden. -/
theorem frage_vbgbund_fruehkarenz_meldung :
    meldungRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧ meldungRechtzeitig false ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.VertragsbediensteteBundAbwesenheit

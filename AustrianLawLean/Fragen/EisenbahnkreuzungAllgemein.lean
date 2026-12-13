import AustrianLawLean.EisbG.VerhaltenAllaussagen

/-!
# Fragen: Verhalten an Eisenbahnkreuzungen, für alle Fälle

Beispielfragen an `EisbG.VerhaltenAllaussagen` (Ergänzung zu `EisbG.Verhalten`, §§ 96, 97, 99 EisbKrV 2012). Die Antworten gelten im Modell (siehe Dateikopf der Module); Maße sind frei gewählte Beispielwerte.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EisenbahnkreuzungAllgemein

open AustrianLawLean.EisbG.Verhalten
open AustrianLawLean.EisbG.VerhaltenAllaussagen

/-- **Frage:** Ich fahre auf eine Eisenbahnkreuzung zu, das rote Licht beginnt zu blinken (es ist das erste Zeichen, das ich wahrnehme), und ich kann nicht mehr sicher anhalten. Muss ich trotzdem anhalten?
    **Antwort:** Offen im Verhältnis von Wortlaut und Rechtsprechung. Nach dem Wortlaut des § 99 Abs 1 EisbKrV 2012 ja: nur beim gelben Licht steht der Satz, dass weiterzufahren ist, wenn ein sicheres Anhalten nicht
    mehr möglich ist; für jedes andere Zeichen bleibt das Gebot anzuhalten (`gebot_ausser_gelb_anhalten`). Nach VwGH Ra 2022/03/0229 hat, wer beim ersten Signal nicht mehr anhalten kann, die Kreuzung zu übersetzen;
    das Modell wendet das auf das erste Signal an (Lesart). Beide Lesarten weichen in diesem Fall ab (war es nicht das erste Zeichen, wäre die Antwort Ja: beide verlangen das Anhalten), nur in diese Richtung (`rechtsprechung_weicht_ab_gdw`, `rechtsprechung_nie_strenger`). -/
theorem frage_rot_blinkend :
    gebot (some .rotBlinkendesLicht) false false = .anhalten ∧
    gebotNachRechtsprechung (some .rotBlinkendesLicht) true false false = .weiterfahren := by
  decide

/-- **Frage:** Das Andreaskreuz steht nur 1,20 m vor dem nächsten Gleis. Wie weit davor muss ich anhalten?
    **Antwort:** Mindestens 3 m vor der nächstgelegenen Schiene (§ 97 Abs 4 Z 2 EisbKrV 2012); das gilt in jedem Fall, in dem es ein Andreaskreuz, ein Lichtzeichen oder ein Bewachungsorgan gibt
    (`haltepunkt_mindestens_3m`). Gibt es zusätzlich eine Haltelinie, die mehr als 3 m vom Gleis entfernt ist (im Beispiel 6 m), ist vor dieser anzuhalten; eine Haltelinie näher als 3 m ändert nichts, es bleibt bei 3 m.
    Maßgeblich ist, was man zuerst erreicht (Lesart: die vom Gleis am weitesten entfernte Markierung, `haltepunkt_fernste_ueberall`). -/
theorem frage_andreaskreuz :
    haltepunkt ⟨none, some 120, none, none, none⟩ = some 300 ∧
    haltepunkt ⟨some 600, some 120, none, none, none⟩ = some 600 := by
  decide

/-- **Frage:** Mein Fahrzeug ist 19 m lang und 4,20 m hoch. Darf ich eine Eisenbahnkreuzung ohne Weiteres übersetzen?
    **Antwort:** Nein, wenn die Kreuzung eine Oberleitung hat: Mehr als 4,00 m Höhe verbieten das Übersetzen dort ohne Zustimmung des Eisenbahnunternehmens (§ 96 Abs 2 Z 2, Abs 3 EisbKrV 2012); die Länge allein
    (bis 20 m) ist unschädlich. Ohne Oberleitung zählt die Höhe nie (`uebersetzen_ohne_oberleitung`), die Zustimmung ändert nichts daran, dass es ein Verbotsfall ist, sondern nur, ob er zugestimmt ist
    (`uebersetzen_zustimmung`). -/
theorem frage_hoehe :
    uebersetzen 1900 420 true false = .verbotenOhneZustimmung ∧ uebersetzen 1900 420 true true = .mitZustimmung ∧
    uebersetzen 1900 420 false false = .keinVerbotNachAbs2 := by
  decide

end AustrianLawLean.Fragen.EisenbahnkreuzungAllgemein

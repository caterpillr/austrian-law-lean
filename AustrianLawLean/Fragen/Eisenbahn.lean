import AustrianLawLean.EisbG.Kreuzung
import AustrianLawLean.EisbG.Verhalten
import AustrianLawLean.EisbG.Betrieb
import AustrianLawLean.EisbG.Strafen

/-!
# Fragen: Eisenbahn

Beispielfragen an die Module von AP 171 (Eisenbahngesetz 1957 und Eisenbahnkreuzungsverordnung 2012, `EisbG.Genehmigung`, `EisbG.Kreuzung`, `EisbG.Verhalten`,
`EisbG.Betrieb`, `EisbG.Strafen`). Die Antworten gelten im Modell (siehe Dateikopf der Module); Beträge und Abstände sind frei gewählte Beispielwerte.
Die Frage ist jeweils eine Frage nach dem Gesetz, keine Entscheidung eines Einzelfalls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Eisenbahn

/-! ## Wer zahlt die Sicherung eines Bahnübergangs -/

open AustrianLawLean.EisbG.Kreuzung in
/-- **Frage:** Eine Gemeinde und ein Eisenbahnunternehmen haben nichts vereinbart. Die Sicherung der Kreuzung ihrer Gemeindestraße mit einer Hauptbahn kostet 60 000 Euro. Muss
    die Gemeinde als Trägerin der Straßenbaulast die Hälfte, also 30 000 Euro, tragen? **Antwort:** Ja. Ohne Einvernehmen tragen das Eisenbahnunternehmen und der Träger der
    Straßenbaulast die Kosten je zur Hälfte (§ 48 Abs 2 EisbG; dass die Regel für die Sicherung sinngemäß gilt, ist eine Lesart ohne Rechtsprechungsfund). Eine Materialbahn
    ohne beschränkt-öffentlichen Verkehr zahlt die Sicherung allein, mit beschränkt-öffentlichem Verkehr teilt sie wieder (`materialbahn_sicherung_allein`). Bei ungerader Centzahl
    trägt das Modell den Rest dem Eisenbahnunternehmen zu (Annahme, nicht geregelt). -/
theorem frage_sicherung :
    sicherungskosten .hauptbahn false 6000000 none = ⟨3000000, 3000000⟩ ∧
    sicherungskosten .materialbahn false 6000000 none = ⟨6000000, 0⟩ ∧
    sicherungskosten .materialbahn true 6000000 none = ⟨3000000, 3000000⟩ := by
  decide

/-! ## Strafe bei Rotlicht oder geschlossener Schranke -/

open AustrianLawLean.EisbG.Verhalten AustrianLawLean.EisbG.Strafen in
/-- **Frage:** Ein Lenker fährt trotz Rotlicht an einer Eisenbahnkreuzung hinüber und ist schon einmal wegen einer solchen Tat bestraft worden. Droht ihm höchstens eine
    Geldstrafe von 726 Euro? **Antwort:** Ja, die Geldstrafe beträgt höchstens 726 Euro (§ 225 Abs 3 EisbG), auch nach einer Vorstrafe. Nach einer Vorstrafe kann an Stelle der
    Geldstrafe aber eine Freiheitsstrafe bis zu zwei Wochen verhängt werden, wenn es ihrer bedarf, um die Person von weiteren Übertretungen abzuhalten, nach zwei Vorstrafen auch
    daneben (`rahmen_abs3`). Bei Rotlicht gilt immer das Anhaltegebot (§ 99 Abs 1 EisbKrV, `rot_und_schranken_anhalten`); das Absehen von der Strafe wegen geringer Bedeutung
    wendet das Modell nicht an (VwGH Ra 2018/03/0098 zum früheren § 162 Abs 3). -/
theorem frage_rotlicht :
    gebot (some .rotesLicht) true false = .anhalten ∧
    rahmenAbs3 1 true = ⟨72600, .geldstrafeOderFreiheitsstrafe, 14⟩ ∧
    rahmenAbs3 1 false = ⟨72600, .nurGeldstrafe, 0⟩ ∧
    imRahmen .verhaltenAmEisenbahnuebergang 72600 = true ∧ imRahmen .verhaltenAmEisenbahnuebergang 72601 = false := by
  decide

/-! ## Wo ist anzuhalten -/

open AustrianLawLean.EisbG.Verhalten in
/-- **Frage:** Ein Andreaskreuz steht 2 m vor der nächstgelegenen Schiene, sonst gibt es keine Markierung. Darf der Lenker 2 m vor der Schiene anhalten? **Antwort:** Nein. Beim
    Andreaskreuz ist mindestens 3 m vor der nächstgelegenen Schiene anzuhalten (§ 97 Abs 4 Z 2 EisbKrV); steht es 5 m vor der Schiene, ist es bei 5 m. Bei mehreren Markierungen
    entscheidet die vom Gleis am weitesten entfernte (Lesart von „je nachdem, was sie zuerst erreichen“, `haltepunkt_ist_der_fernste`). -/
theorem frage_halteabstand :
    haltepunkt ⟨none, some 200, none, none, none⟩ = some 300 ∧ haltepunkt ⟨none, some 500, none, none, none⟩ = some 500 := by
  decide

open AustrianLawLean.EisbG.Verhalten in
/-- **Frage:** Ein Lastkraftwagen mit 7 500 kg höchstzulässigem Gesamtgewicht nähert sich außerhalb des Ortsgebiets einer durch Schranken gesicherten Kreuzung, die Halt gebietet. Muss
    er schon etwa 100 m vor der Kreuzung anhalten? **Antwort:** Nein. Die Pflicht trifft Lastkraftwagen über 7,5 t (§ 97 Abs 5 EisbKrV), 7 500 kg sind nicht darüber, 7 501 kg schon;
    Zugmaschinen, Fuhrwerke und Motorkarren trifft sie ohne Gewichtsgrenze (`lkw_grenze`). -/
theorem frage_lkw :
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 7500) true true true = false ∧
    haltepflicht100m (.lkwSattelOderArbeitsmaschine 7501) true true true = true := by
  decide

/-! ## Bauen neben der Bahn -/

open AustrianLawLean.EisbG.Betrieb in
/-- **Frage:** Ein Grundeigentümer will 12 m von der Mitte des äußersten Gleises einer Hauptbahn ein Wohnhaus bauen, ohne Ausnahme und ohne Einigung mit dem
    Eisenbahnunternehmen. Ist das nach dem Eisenbahngesetz verboten? **Antwort:** Ja. Das Bauverbot gilt für bahnfremde Anlagen bis einschließlich 12 m (§ 42 Abs 1 EisbG); bei
    12,01 m nicht mehr. Mit einer Ausnahme der Behörde oder der Einigung mit dem Eisenbahnunternehmen wäre es zulässig (`bauverbot_grenze`). Ob das Haus sonst bewilligt ist,
    ist eine andere Frage. -/
theorem frage_bauverbot :
    bauverbot .hauptbahn false true 1200 false = .verboten ∧ bauverbot .hauptbahn false true 1201 false = .ausserhalbBereich ∧
    bauverbot .hauptbahn false true 1200 true = .zulaessigMitAusnahmeOderEinigung := by
  decide

end AustrianLawLean.Fragen.Eisenbahn

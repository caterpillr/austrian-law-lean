import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.ABGB.Nachbarrecht
import AustrianLawLean.ABGB.Dienstbarkeiten

/-!
# Fragen: Nachbarn und Miteigentum

Beispielfragen an die Module von AP 6. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Nachbarn

/-! ## Nachbarbaum und Miteigentum -/

open ABGB.Nachbarrecht in
/-- **Frage:** Die Äste vom Baum meines Nachbarn hängen über meinen Garten. Darf ich sie selbst
    abschneiden?
    **Antwort:** Ja, wenn dir das Grundstück gehört: Du darfst abschneiden, was über deinem Grund
    hängt, aber fachgerecht und so, dass der Baum möglichst geschont wird (§ 422 Abs 1 ABGB).
    Schutzregeln für Bäume, etwa aus Baum-, Wald- oder Naturschutz, gehen weiter vor. Kläre sie,
    bevor du schneidest. -/
theorem aeste_abschneiden :
    schnittErlaubnis { aesteHaengenUeber := true } = .erlaubtFachgerechtUndSchonend ∧
    schnittErlaubnis { aesteHaengenUeber := true, baumschutzvorschrift := true }
      = .baumschutzPruefen := by
  decide

open ABGB.Nachbarrecht in
/-- **Frage:** Der Schnitt der überhängenden Äste kostet 600 Euro, und die Äste haben schon meine
    Dachrinne beschädigt. Muss mir der Nachbar etwas dazuzahlen?
    **Antwort:** Ja, weil dir ein Schaden entstanden ist, ersetzt der Baumeigentümer die Hälfte der
    notwendigen Kosten, also 300 Euro (§ 422 Abs 2 ABGB). Ohne Schaden zahlst du alles selbst. -/
theorem schnittkosten_teilen :
    kostenAnteilBaumeigentuemer 60000 true = 30000 ∧
    kostenAnteilBaumeigentuemer 60000 false = 0 := by
  decide

open ABGB.Miteigentum in
/-- **Frage:** Ich habe mit meinem Bruder je die Hälfte an einem geerbten Haus. Darf ich allein
    eine Wohnung vermieten, wenn er dagegen ist?
    **Antwort:** Nein. Wenn die Vermietung zur ordentlichen Verwaltung zählt, entscheidet die
    Mehrheit nach Anteilen (§ 833 ABGB). Genau die Hälfte ist keine Mehrheit; bei gleichen Stimmen
    entscheiden Los, Schiedsmann oder Richter (§ 835 ABGB). -/
theorem haelfte_allein_vermieten :
    beschluss .ordentlich [⟨50, true⟩, ⟨50, false⟩] ≠ .beschlossen ∧
    beschluss .ordentlich [⟨50, true⟩, ⟨50, false⟩] = .losSchiedsmannOderRichter := by
  decide

open ABGB.Miteigentum in
/-- **Frage:** Zwei von drei gleich großen Teilen am Haus wollen das Dach sanieren, der dritte
    Miteigentümer (ein Drittel) ist dagegen. Kann er das verhindern?
    **Antwort:** Nein, wenn die Sanierung zur ordentlichen Verwaltung gehört: Zwei Drittel der
    Anteile sind eine Mehrheit und der Beschluss gilt (§ 833 ABGB). Die Anteile zählen, nicht die
    Köpfe. -/
theorem dach_zwei_drittel :
    beschluss .ordentlich [⟨1, true⟩, ⟨1, true⟩, ⟨1, false⟩] = .beschlossen := by
  decide

open ABGB.Miteigentum in
/-- **Frage:** Und wenn die Mehrheit statt der Sanierung etwas ganz Neues bauen will, etwa einen
    Zubau, und eine Miteigentümerin überstimmt wird?
    **Antwort:** Ja, sie kann dann Sicherstellung für künftigen Schaden oder den Austritt aus der
    Gemeinschaft verlangen (§ 834 ABGB), wenn es sich um eine wichtige Veränderung handelt; die
    Mehrheit allein reicht noch nicht. -/
theorem zubau_ueberstimmt :
    beschluss .wichtigeVeraenderung [⟨1, true⟩, ⟨1, true⟩, ⟨1, false⟩]
      = .ueberstimmteKoennenSicherstellungOderAustritt := by
  decide

open ABGB.Miteigentum in
/-- **Frage:** Ich halte nur ein Sechstel am gemeinsamen Haus und will raus. Kann ich die
    Aufhebung der Gemeinschaft verlangen, und was passiert, wenn man das Haus nicht ohne
    beträchtlichen Wertverlust teilen kann?
    **Antwort:** Ja, in der Regel kann jeder Teilhaber die Aufhebung verlangen, auch mit einem
    kleinen Anteil, nur nicht zur Unzeit (§ 830 ABGB). Ist das Haus nicht ohne beträchtliche
    Wertminderung teilbar, wird es gerichtlich versteigert und der Erlös nach Anteilen verteilt
    (§ 843 ABGB). -/
theorem aufhebung_und_versteigerung :
    aufhebung 1 false false = .anspruch ∧ teilungsart false = .feilbietung ∧
    verteile 60000000 [1, 5] = [10000000, 50000000] := by
  decide

end AustrianLawLean.Fragen.Nachbarn

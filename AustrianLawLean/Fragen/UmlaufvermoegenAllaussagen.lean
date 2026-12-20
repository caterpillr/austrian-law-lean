import AustrianLawLean.UGB.UmlaufvermoegenWertansaetzeAllaussagen

/-!
# Fragen: Wertansätze für das Umlaufvermögen (§§ 206 bis 209 UGB)

Beispielfragen an `UGB.UmlaufvermoegenWertansaetze` und `UGB.UmlaufvermoegenWertansaetzeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UmlaufvermoegenAllaussagen

open AustrianLawLean.UGB.UmlaufvermoegenWertansaetze
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Wir haben Waren für 1 000 Euro gekauft, am Abschlussstichtag ist der Marktpreis 1 200 Euro. Dürfen wir die Waren mit 1 200 Euro ansetzen? **Antwort:** Nein. Im Modell ist der
    Wert nach § 207 UGB nie höher als die Anschaffungs- oder Herstellungskosten (`abschreibungswert_le_kosten`; die Grenze durch die Kosten folgt aus § 206 Abs 1 UGB, siehe Kopf von
    `UGB.UmlaufvermoegenWertansaetzeAllaussagen`, eine Lesart). Der Ansatz bleibt bei 1 000 Euro. -/
theorem frage_hoeherer_marktpreis : umlaufAbschreibungswert 100000 (some 120000) 0 = 100000 := by decide

/-- **Frage:** Ist die Zuschreibung nach einer Abschreibung auch dann Pflicht, wenn der beizulegende Wert weit über den ursprünglichen Kosten liegt? **Antwort:** Ja, aber nur bis zu den fortgeführten Kosten
    (Lesart des Modells nach § 208 Abs 1 und 2 UGB): Der Buchwert nach der Zuschreibung übersteigt sie nie (`zuschreibung_obergrenze`). Buchwert 600, fortgeführte Kosten 1 000, beizulegender Wert 5 000:
    Zuschreibung 400. -/
theorem frage_zuschreibung_deckel : zuschreibung 600 1000 5000 .ja false = .pflicht 400 := by decide

/-- **Frage:** Beim Firmenwert ist unklar, ob der Grund der Abschreibung weggefallen ist. Müssen wir dann zuschreiben? **Antwort:** Nein, beim Geschäfts(Firmen)wert gibt es nie eine Zuschreibung, auch
    nicht bei offener Lage (`zuschreibung_geschaeftswert_keine`: für jede Wertung zu den Gründen). -/
theorem frage_firmenwert (w : Wertung) : zuschreibung 600 1000 5000 w true = .keine := zuschreibung_geschaeftswert_keine _ _ _ _

/-- **Frage:** Ein Auftrag läuft über zwei Jahre, die Kostenrechnung ist nicht verlässlich; ob ein Ausnahmefall vorliegt und ob Verluste drohen, ist offen. Können Vertriebskosten angesetzt werden? **Antwort:** Nein.
    Ohne verlässliche Kostenrechnung steht das Ergebnis fest (`vertriebskosten_ohne_kostenrechnung_nein`), die offenen Wertungen ändern daran nichts. -/
theorem frage_vertriebskosten :
    vertriebskostenAnsetzbar { beginn := ⟨2027, 3, 1⟩, ende := ⟨2029, 3, 1⟩, keinGetreuesBildOhneAnsatz := .offen, verlaesslicheKostenrechnung := false, verlusteDrohen := .offen } = .nein :=
  vertriebskosten_ohne_kostenrechnung_nein _ rfl

/-- **Frage:** Wir haben das ganze Lager verbraucht oder verkauft und bewerten nur den Rest. Macht es für den Wert des Rests einen Unterschied, ob FIFO oder LIFO unterstellt wird? **Antwort:** Nein, wenn der
    Endbestand der gesamten Menge entspricht (oder mehr): dann sind beide Werte der Gesamtwert aller Zugänge (`endbestand_gesamtbestand_fifo_lifo`). Bei einem kleineren Endbestand und schwankenden Preisen schon
    (Beispiel: 30 Stück zu 200, dann 10 zu 100, Endbestand 15: FIFO 2 000, LIFO 3 000 Euro-Einheiten). -/
theorem frage_fifo_lifo :
    endbestandWert .fifo [(30, 200), (10, 100)] 40 = endbestandWert .lifo [(30, 200), (10, 100)] 40 ∧
    endbestandWert .fifo [(30, 200), (10, 100)] 15 ≠ endbestandWert .lifo [(30, 200), (10, 100)] 15 := by decide

end AustrianLawLean.Fragen.UmlaufvermoegenAllaussagen

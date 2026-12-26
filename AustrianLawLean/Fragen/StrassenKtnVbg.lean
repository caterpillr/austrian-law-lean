import AustrianLawLean.KtnStrG.Benuetzung
import AustrianLawLean.KtnStrG.Pflichten
import AustrianLawLean.VbgStrG.Benuetzung
import AustrianLawLean.VbgStrG.Wegefreiheit
import AustrianLawLean.VbgStrG.Pflichten

/-!
# Fragen: Straßen, Wege und Nachbargrundstücke in Kärnten und Vorarlberg

Beispielfragen an die Module `KtnStrG.Benuetzung`, `KtnStrG.Pflichten`, `VbgStrG.Benuetzung`, `VbgStrG.Wegefreiheit` und
`VbgStrG.Pflichten`. Die Antworten gelten im Modell (siehe Dateikopf der Module), Stand der Landesgesetze laut RIS am 25. 12. 2026, und
für Vorfälle ab dem Geltungsbeginn der jeweiligen Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenKtnVbg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ein Weg über Ihr Grundstück in Kärnten wird seit 29 Jahren von allen benützt. Ist er deshalb schon eine
öffentliche Straße?
**Antwort:** Nein. In Kärnten muss die allgemeine Benützung mindestens 30 Jahre gedauert haben. -/
theorem frage_ktn_dreissig_jahre :
    AustrianLawLean.KtnStrG.Benuetzung.stillschweigendGewidmet ⟨2026, 6, 1⟩ true true 29 .ja = some .nein := by decide

/-- **Frage:** Sie nutzen in Kärnten seit 30 Jahren einen Streifen einer ausdrücklich gewidmeten Straße als Garten. Haben Sie
ihn ersessen?
**Antwort:** Nein. In Kärnten kann man ausdrücklich gewidmeten Straßengrund nicht ersitzen, solange die Widmung besteht. -/
theorem frage_ktn_ersitzung :
    AustrianLawLean.KtnStrG.Benuetzung.ersitzbar ⟨2026, 6, 1⟩ .ausdruecklich = some (some false) := by decide

/-- **Frage:** Sie wollen in Kärnten einen Apfelbaum 3 Meter vom Straßenrand pflanzen. Dürfen Sie das ohne Zustimmung der
Straßenverwaltung?
**Antwort:** Nein. In Kärnten brauchen Sie bei weniger als 4 Metern ihre Zustimmung. -/
theorem frage_ktn_baum :
    AustrianLawLean.KtnStrG.Pflichten.pflanzung ⟨2026, 3, 1⟩ false false 300 = some .zustimmungFehlt := by decide

/-- **Frage:** Ein Ast Ihres Obstbaums ragt in Kärnten in die Straße und die Straßenverwaltung verlangt den Rückschnitt.
Bekommen Sie dafür Geld?
**Antwort:** Nein. In Kärnten müssen Sie hineinragende Äste ohne Entschädigung schneiden, auch bei Obstbäumen. An überregionalen
Radwegen gilt diese Regel nicht. -/
theorem frage_ktn_ast :
    AustrianLawLean.KtnStrG.Pflichten.entschaedigungRueckschnitt ⟨2026, 3, 1⟩ false .ragtHinein true = some (some false) := by decide

/-- **Frage:** Ihr Grundstück in Kärnten grenzt an die Straße. Müssen Sie ohne Entschädigung hinnehmen, dass Schnee von der
Fahrbahn auf Ihren Grund geräumt wird?
**Antwort:** Ja. In Kärnten gehört das zu den Pflichten der Eigentümer angrenzender Grundstücke. -/
theorem frage_ktn_schnee :
    AustrianLawLean.KtnStrG.Pflichten.wasserDuldung ⟨2027, 1, 10⟩ .wasserUndSchnee .ja = some .ohneEntschaedigung := by decide

/-- **Frage:** Von Ihrem Hausdach ist in Kärnten Schnee auf die Straße gerutscht. Müssen Sie ihn als Hauseigentümer
entfernen?
**Antwort:** Ja, unverzüglich. In Kärnten ist das Aufgabe des Hauseigentümers. -/
theorem frage_ktn_dachschnee :
    AustrianLawLean.KtnStrG.Benuetzung.hauseigentuemerMussSchneeEntfernen ⟨2027, 1, 10⟩ true = some (some true) := by decide

/-- **Frage:** Sie wollen in Kärnten außerhalb eines Ortes eine neue Zufahrt zu einer Landesstraße B. Ihr Grundstück lässt sich
auch anders wirtschaftlich vertretbar erschließen. Kann die Straßenverwaltung zustimmen?
**Antwort:** Nein. In Kärnten geht das außerorts nur, wenn das Grundstück anders nicht wirtschaftlich vertretbar erschlossen werden kann. -/
theorem frage_ktn_zufahrt :
    AustrianLawLean.KtnStrG.Benuetzung.abzweigungZustimmungNichtAusgeschlossen ⟨2026, 6, 1⟩ .landesstrasseBAusserorts .ja .nein true = some .nein := by
  decide

/-- **Frage:** Sie wollen in Vorarlberg zu Fuß über eine verschneite Wiese gehen, ohne den Eigentümer zu fragen. Erlaubt
Ihnen das die Wegefreiheit?
**Antwort:** Nein. Auf verschneiten Wiesen erlaubt die Wegefreiheit in Vorarlberg nur Schifahren und Rodeln. -/
theorem frage_vbg_schneewiese :
    AustrianLawLean.VbgStrG.Wegefreiheit.landwirtschaftlich ⟨2027, 1, 10⟩ .gehen .ackerOderWiese true false .offen false
      = some .nichtGedeckt := by decide

/-- **Frage:** Sie gehen in Vorarlberg 5 Meter vom Bodenseeufer entfernt spazieren. Darf der Grundeigentümer Sie
wegschicken?
**Antwort:** Nein. In Vorarlberg dürfen Sie den 10 Meter breiten Uferstreifen jederzeit zu Fuß betreten. Ausgenommen sind Bauwerke und
bewilligte Einfriedungen. -/
theorem frage_vbg_bodensee :
    AustrianLawLean.VbgStrG.Wegefreiheit.bodenseeufer ⟨2026, 7, 1⟩ .gehen 500 false false = some .gedeckt := by decide

/-- **Frage:** Ein Weg in unproduktivem Gelände in Vorarlberg ist eingezäunt, obwohl das wirtschaftlich nicht nötig ist.
Dürfen Sie trotzdem hinein?
**Antwort:** Offen. Das Vorarlberger Straßengesetz sagt nicht, ob ein unnötiger Zaun Ihr Betretungsrecht ausschließt. -/
theorem frage_vbg_zaun :
    AustrianLawLean.VbgStrG.Wegefreiheit.unproduktiv ⟨2026, 7, 1⟩ .gehen false true .nein false = some .offen := by decide

/-- **Frage:** Ihre Vorarlberger Gemeinde verlangt von den Anrainern eines neuen Gehsteigs, also auch von Ihnen, zusammen 40 %
der Kosten. Darf sie das?
**Antwort:** Nein. In Vorarlberg dürfen die Beiträge zusammen höchstens 30 % der Baukosten samt Grunderwerb ausmachen. Bei
100 000 Euro sind das 30 000 Euro. -/
theorem frage_vbg_gehsteig :
    AustrianLawLean.VbgStrG.Pflichten.hoechstsummeCent 10000000 = 3000000 := by decide

/-- **Frage:** Ihr bebautes Grundstück liegt in Vorarlberg im Ortsgebiet. Müssen Sie das Regenwasser der Straße auf Ihr
Grundstück abfließen lassen?
**Antwort:** Nein. Das Vorarlberger Straßengesetz verpflichtet bebaute Grundstücke im Ortsgebiet dazu nicht. -/
theorem frage_vbg_wasser :
    AustrianLawLean.VbgStrG.Pflichten.muessenDulden ⟨2026, 6, 1⟩ (.wasser true) false = some false := by decide

/-- **Frage:** Sie haben noch nach dem alten Vorarlberger Straßengesetz die Zustimmung bekommen, etwas auf der Straße
aufzustellen. Sie ist nicht widerrufen und nicht befristet. Brauchen Sie heute eine neue?
**Antwort:** Nein. In Vorarlberg gilt die alte Zustimmung weiter. -/
theorem frage_vbg_alte_zustimmung :
    AustrianLawLean.VbgStrG.Benuetzung.sondergebrauch ⟨2026, 6, 1⟩ true false false true = some .zustimmungVorhanden := by decide

/-- **Frage:** Sie gehen in Vorarlberg auf einem Weg, der nur für Fußgänger taugt und durch einen Schaden gefährlich ist.
Muss der Straßenerhalter ihn nach dem Straßengesetz sichern?
**Antwort:** Nein. Für Wege nur für Fußgänger oder Tiere gilt diese Pflicht in Vorarlberg nicht. Nach anderen Gesetzen kann trotzdem
eine Haftung bestehen. -/
theorem frage_vbg_fussweg :
    AustrianLawLean.VbgStrG.Benuetzung.gefahrenpflicht ⟨2026, 6, 1⟩ true true = some false := by decide

end AustrianLawLean.Fragen.StrassenKtnVbg

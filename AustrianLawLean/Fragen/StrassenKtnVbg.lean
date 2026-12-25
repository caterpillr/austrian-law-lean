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

/-- **Frage:** Ein Weg über ein Kärntner Grundstück wird seit 29 Jahren von allen benützt. Ist er deshalb schon eine öffentliche Straße?
    **Antwort:** Nein, der Gemeingebrauch muss mindestens 30 Jahre gedauert haben. (§ 2 Abs 1 lit b Z 3 K-StrG 2017) -/
theorem frage_ktn_dreissig_jahre :
    AustrianLawLean.KtnStrG.Benuetzung.stillschweigendGewidmet ⟨2026, 6, 1⟩ true true 29 .ja = some .nein := by decide

/-- **Frage:** Sie nutzen in Kärnten seit der Widmung vor 30 Jahren einen Streifen einer ausdrücklich gewidmeten Straße als Garten.
    Haben Sie ihn ersessen? **Antwort:** Nein, an solchem Straßengrund gibt es keine Ersitzung. (§ 2 Abs 4 K-StrG 2017) -/
theorem frage_ktn_ersitzung :
    AustrianLawLean.KtnStrG.Benuetzung.ersitzbar ⟨2026, 6, 1⟩ .ausdruecklich = some (some false) := by decide

/-- **Frage:** Dürfen Sie in Kärnten einen Apfelbaum 3 Meter vom Straßenrand pflanzen, ohne die Straßenverwaltung zu fragen?
    **Antwort:** Nein, unter 4 Metern braucht es ihre Zustimmung. (§ 51 Abs 1 K-StrG 2017) -/
theorem frage_ktn_baum :
    AustrianLawLean.KtnStrG.Pflichten.pflanzung ⟨2026, 3, 1⟩ false false 300 = some .zustimmungFehlt := by decide

/-- **Frage:** Ein Ast Ihres Obstbaums ragt in die Straße, die Straßenverwaltung in Kärnten verlangt den Rückschnitt. Bekommen Sie
    dafür Geld? **Antwort:** Nein, eine Entschädigung für Obstbäume gibt es nur, wenn die Sicht behindert wird oder Schneeverwehungen
    drohen (Lesart). (§ 51 Abs 2 K-StrG 2017) -/
theorem frage_ktn_ast :
    AustrianLawLean.KtnStrG.Pflichten.entschaedigungRueckschnitt ⟨2026, 3, 1⟩ false .ragtHinein true = some (some false) := by decide

/-- **Frage:** Ihr Grundstück in Kärnten grenzt an die Straße. Müssen Sie hinnehmen, dass der Schnee von der Fahrbahn auf Ihren Grund
    geräumt wird, ohne Entschädigung? **Antwort:** Ja. (§ 42 Abs 1 K-StrG 2017) -/
theorem frage_ktn_schnee :
    AustrianLawLean.KtnStrG.Pflichten.wasserDuldung ⟨2027, 1, 10⟩ .wasserUndSchnee .ja = some .ohneEntschaedigung := by decide

/-- **Frage:** Von Ihrem Hausdach ist Schnee auf die Straße gerutscht. Müssen Sie als Hauseigentümer in Kärnten ihn entfernen?
    **Antwort:** Ja, unverzüglich. (§ 56 Abs 1 K-StrG 2017) -/
theorem frage_ktn_dachschnee :
    AustrianLawLean.KtnStrG.Benuetzung.hauseigentuemerMussSchneeEntfernen ⟨2027, 1, 10⟩ true = some (some true) := by decide

/-- **Frage:** Sie wollen außerhalb eines Kärntner Ortes eine neue Zufahrt zu einer Landesstraße B, obwohl Ihr Grundstück auch anders
    wirtschaftlich vertretbar erschlossen werden kann. Kann die Straßenverwaltung zustimmen? **Antwort:** Nein. (§ 55 Abs 4 K-StrG 2017) -/
theorem frage_ktn_zufahrt :
    AustrianLawLean.KtnStrG.Benuetzung.abzweigungZustimmbar ⟨2026, 6, 1⟩ .landesstrasseBAusserorts .ja .nein true = some .nein := by
  decide

/-- **Frage:** Gibt Ihnen die Wegefreiheit in Vorarlberg das Recht, zu Fuß über eine verschneite Wiese zu gehen, ohne den Eigentümer zu
    fragen? **Antwort:** Nein, sie erlaubt auf der verschneiten Wiese nur Schifahren und Rodeln; andere Rechte bleiben ungeprüft. (§ 35 Abs 1 Vorarlberger
    Straßengesetz) -/
theorem frage_vbg_schneewiese :
    AustrianLawLean.VbgStrG.Wegefreiheit.landwirtschaftlich ⟨2027, 1, 10⟩ .gehen .ackerOderWiese true false .offen false
      = some .nichtGedeckt := by decide

/-- **Frage:** Darf ein Grundeigentümer am Bodensee Sie 5 Meter vom Ufer entfernt wegweisen, weil Sie dort spazieren gehen, ohne dass
    eine Ausnahmebewilligung vorliegt? **Antwort:** Nein, der 10 Meter breite Uferstreifen darf jederzeit zu Fuß betreten werden. (§ 36
    Abs 1 Vorarlberger Straßengesetz) -/
theorem frage_vbg_bodensee :
    AustrianLawLean.VbgStrG.Wegefreiheit.bodenseeufer ⟨2026, 7, 1⟩ .gehen 500 false false = some .gedeckt := by decide

/-- **Frage:** Ein Weg in unproduktivem Gelände in Vorarlberg ist eingezäunt, obwohl das wirtschaftlich nicht nötig ist. Dürfen Sie
    trotzdem hinein? **Antwort:** Offen, der Wortlaut sagt nicht, ob der unzulässige Zaun das Betretungsrecht ausschließt. (§ 34 Abs 1
    Vorarlberger Straßengesetz) -/
theorem frage_vbg_zaun :
    AustrianLawLean.VbgStrG.Wegefreiheit.unproduktiv ⟨2026, 7, 1⟩ .gehen false true .nein false = some .offen := by decide

/-- **Frage:** Die Gemeinde verlangt in Vorarlberg für einen neuen Gehsteig von den Anrainern zusammen 40 % der Baukosten. Geht das?
    **Antwort:** Nein, die Summe der Beiträge darf 30 % nicht übersteigen; bei 100 000 Euro Kosten sind das höchstens 30 000 Euro.
    (§ 21 Abs 2 Vorarlberger Straßengesetz) -/
theorem frage_vbg_gehsteig : AustrianLawLean.VbgStrG.Pflichten.hoechstsummeCent 10000000 = 3000000 := by decide

/-- **Frage:** Ihr Haus steht im Ortsgebiet in Vorarlberg. Müssen Sie das Regenwasser der Straße auf Ihr bebautes Grundstück abfließen
    lassen? **Antwort:** Nein, nach § 46 Abs 1 lit b nicht: Er verpflichtet bebaute Grundstücke im Ortsgebiet nicht. Andere Pflichten sind nicht geprüft. (§ 46
    Abs 1 lit b Vorarlberger Straßengesetz) -/
theorem frage_vbg_wasser :
    AustrianLawLean.VbgStrG.Pflichten.muessenDulden ⟨2026, 6, 1⟩ (.wasser true) false = some false := by decide

/-- **Frage:** Sie haben vor Jahren, noch nach dem alten Straßengesetz, die Zustimmung bekommen, in Vorarlberg etwas auf der Straße
    aufzustellen; sie wurde nicht widerrufen und ist nicht befristet. Brauchen Sie heute eine neue? **Antwort:** Nein, die alte Zustimmung gilt als Zustimmung nach § 5. (§ 64 Abs 1
    Vorarlberger Straßengesetz) -/
theorem frage_vbg_alte_zustimmung :
    AustrianLawLean.VbgStrG.Benuetzung.sondergebrauch ⟨2026, 6, 1⟩ true false false true = some .zustimmungVorhanden := by decide

/-- **Frage:** Ein Weg in Vorarlberg, der nur für Fußgänger taugt, ist durch einen Schaden gefährlich. Muss der Straßenerhalter ihn
    nach § 7 Abs 4 des Vorarlberger Straßengesetzes sichern? **Antwort:** Nein, diese Pflicht gilt für solche Wege nicht; eine Haftung nach anderen Vorschriften bleibt
    möglich. -/
theorem frage_vbg_fussweg :
    AustrianLawLean.VbgStrG.Benuetzung.gefahrenpflicht ⟨2026, 6, 1⟩ true true = some false := by decide

end AustrianLawLean.Fragen.StrassenKtnVbg

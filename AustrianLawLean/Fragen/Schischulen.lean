import AustrianLawLean.TSchischG.Vorbehalt
import AustrianLawLean.TSchischG.Betrieb
import AustrianLawLean.TSchischG.Lehrkraefte
import AustrianLawLean.TSchischG.Bewilligung

/-!
# Fragen: Schischulen in Tirol

Beispielfragen an die Module `TSchischG/Vorbehalt.lean`, `TSchischG/Betrieb.lean`, `TSchischG/Lehrkraefte.lean` und
`TSchischG/Bewilligung.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Rechnungen).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schischulen

/-! ## Schischulen in Tirol -/

open TSchischG.Vorbehalt in
/-- **Frage:** Eine Freundin, die gut Langlaufen kann (keine Berg- und Schiführerin, kein Gast aus einem anderen Land), unterrichtet in Tirol gegen 20 Euro pro Stunde Anfänger, ohne Schischule und ohne Verein.
    Darf sie das? **Antwort:** Nein. Der Unterricht ist erwerbsmäßig (gegen Entgelt), keine Ausnahme des § 2 greift, und § 3 Abs 1 TSchischG
    erlaubt ihn nur im Rahmen bewilligter Schischulen. Im Modell erfüllt das den Tatbestand des § 57 Abs 1 lit a (Verwaltungsübertretung,
    Geldstrafe bis 3.000,– Euro). Ob eine Strafe verhängt wird, sagt das Modell nicht. -/
theorem frage_privat_unterrichten :
    einordnung beispielUnterricht = .nurImRahmenBewilligterSchischule ∧ tatbestandLitA beispielUnterricht .ausueben false = .ja := by decide

open TSchischG.Vorbehalt in
/-- **Frage:** Ein Alpinverein bringt seinen Mitgliedern im Rahmen seines satzungsmäßigen Zwecks das Schifahren bei, nur Mitglieder unterrichten nur Mitglieder, der Verein verlangt
    nicht mehr als seinen Aufwand, die Mitgliedschaft besteht unabhängig vom Kurs und der Verein ist nicht gegründet worden, um das Gesetz zu
    umgehen. Braucht er eine Schischulbewilligung? **Antwort:** Nein. Nach § 2 Abs 1 lit d TSchischG gilt das Gesetz für diese Tätigkeit nicht,
    wenn alle vier Merkmale vorliegen; dann ist sie ausgenommen. (Für den Aufwand sind nach § 2 Abs 2 trotzdem § 8 Abs 4 und § 9 Abs 5 und 6
    sinngemäß einzuhalten, das prüft das Modell nicht.) -/
theorem frage_verein :
    einordnung { beispielUnterricht with verein := some ⟨true, true, true, .ja⟩ } = .ausgenommen := by decide

open TSchischG.Betrieb in
/-- **Frage:** Eine Gruppe von Gästen einer bewilligten Schischule hat 14 Personen. Ist das zulässig? **Antwort:** Nur mit Wertung: Bis zwölf Personen ja; zwischen 13 und
    15 nur, wenn zwingende Gründe die Überschreitung rechtfertigen und sie kurzfristig ist (§ 8 Abs 4 TSchischG); 16 und mehr nie. Ohne
    zwingenden Grund sind 14 nicht zulässig, bei zwingendem, kurzfristigem Grund ja. -/
theorem frage_gruppe_vierzehn :
    gruppeZulaessig 14 .nein .ja = .nein ∧ gruppeZulaessig 14 .ja .ja = .ja ∧ gruppeZulaessig 16 .ja .ja = .nein := by decide

open TSchischG.Betrieb in
/-- **Frage:** Der Inhaber einer Schischule stirbt am 20. Dezember 2026, mitten in der Saison. Dürfen die Fortbetriebsberechtigten (Verlassenschaft, erbberechtigte Ehegatten, Kinder) den Betrieb bis zum Ende der Saison
    weiterführen, und wie lange überhaupt? **Antwort:** Ja, wenn sie unverzüglich einen geeigneten Geschäftsführer bestellen und den Fortbetrieb anzeigen (§ 11 Abs 2 Satz 3, nicht geprüft). Das Recht zum Betrieb dauert nach § 11 Abs 2 TSchischG bis zum 15. Mai des nächsten
    Jahres, also bis 15. Mai 2027 (Lesart: einschließlich); das Saisonende am 20. März 2027 liegt davor, die nächste Saison ab 15. Dezember 2027
    nicht mehr. -/
theorem frage_tod_in_der_saison :
    fortbetriebBerechtigt ⟨2026, 12, 20⟩ (betriebszeitEnde 2026) = true ∧ fortbetriebBerechtigt ⟨2026, 12, 20⟩ ⟨2027, 5, 16⟩ = false ∧
    fortbetriebBerechtigt ⟨2026, 12, 20⟩ (betriebszeitBeginn 2027) = false := by decide

open TSchischG.Lehrkraefte in
/-- **Frage:** Ich bin am 12. März 2010 geboren, habe den Lehrgang besucht und drei Wochen als Lehrkraft in einer Schischule gearbeitet. Kann ich am
    11. März 2027 zur Landesschilehrerprüfung antreten, am 12. März 2027? **Antwort:** Nein am 11. März, Ja am 12. März 2027: Nach § 20 Abs 1
    TSchischG muss das 17. Lebensjahr vollendet sein; das Modell zählt es ab Beginn des Geburtstags (Lesart nach § 903 Satz 1 ABGB).
    Die Schilehrer-Anwärterprüfung (16 Jahre, Lehrgang) wäre schon ab dem 12. März 2026 möglich gewesen. -/
theorem frage_landesschilehrer_alter :
    zugelassen .landesschilehrer ⟨⟨2010, 3, 12⟩, true, false, .wochen 3⟩ ⟨2027, 3, 11⟩ = .nein ∧
    zugelassen .landesschilehrer ⟨⟨2010, 3, 12⟩, true, false, .wochen 3⟩ ⟨2027, 3, 12⟩ = .ja ∧
    zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 12⟩ = .ja := by decide

open TSchischG.Lehrkraefte in
/-- **Frage:** Ein Schilehreranwärter soll Gäste im freien Schiraum führen. Ist das möglich? **Antwort:** Nein. Anwärter sind nach § 9 Abs 1 lit a Z 3
    TSchischG nur auf Pisten vorgesehen; das Führen auf Schitouren steht Schiführern, Snowboardführern sowie Berg- und Schiführern zu (lit d).
    Auch ein Diplomschilehrer darf im Snowboarden nur vertretungsweise unterrichten, wenn kein Diplomsnowboardlehrer oder Snowboardlehrer zur
    Verfügung steht. -/
theorem frage_anwaerter_tour :
    vorgesehen .schilehrerAnwaerter .tour .freierSchiraum true = false ∧ vorgesehen .schilehrerAnwaerter .alpin .freierSchiraum true = false ∧
    vorgesehen .diplomSchilehrer .snowboard .piste true = false ∧ vorgesehen .diplomSchilehrer .snowboard .piste false = true := by decide

end AustrianLawLean.Fragen.Schischulen

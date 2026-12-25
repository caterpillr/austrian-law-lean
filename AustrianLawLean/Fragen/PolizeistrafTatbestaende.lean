import AustrianLawLean.WLSG.Tatbestaende
import AustrianLawLean.OoePolStG.Tatbestaende
import AustrianLawLean.OoePolStG.Tierhaltung
import AustrianLawLean.StLSG.Tatbestaende
import AustrianLawLean.StLSG.Tierhaltung
import AustrianLawLean.Landespolizeistrafrecht.Tatbestaende

/-!
# Fragen: Was verbieten die Polizeistrafgesetze von Wien, Oberösterreich und der Steiermark?

Die Antworten gelten im Modell (siehe die Köpfe von `WLSG.Tatbestaende`, `OoePolStG.Tatbestaende`,
`OoePolStG.Tierhaltung`, `StLSG.Tatbestaende`, `StLSG.Tierhaltung`) und nur für diese drei Länder, Stand 25. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeistrafTatbestaende

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich sitze in Wien ruhig mit einem Becher in der Fußgängerzone, ohne jemanden anzusprechen, nicht gewerbsmäßig,
nicht in einer Gruppe und ohne Kind. Ist das als Bettelei strafbar?
**Antwort:** Nein, nach § 2 Abs 1 Wiener Landes-Sicherheitsgesetz nicht. Der VfGH (G134/10) sagt, dass zumindest die stille
Bettelei zur Überbrückung einer Notlage erlaubt bleibt. Verordnungen oder andere Gesetze sind damit nicht beurteilt. -/
theorem frage_wien_stille_bettelei :
    AustrianLawLean.WLSG.Tatbestaende.bettelei ⟨2026, 3, 1⟩ ⟨true, true, .nein, .nein, .nein, none, false⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Dieselbe Person hat in Wien ihre 13-jährige Tochter dabei. Ändert das etwas?
**Antwort:** Ja, eine unmündige Person beim Betteln mitzuführen ist eine Verwaltungsübertretung (§ 2 Abs 1 lit b). -/
theorem frage_wien_bettelei_mit_kind :
    AustrianLawLean.WLSG.Tatbestaende.bettelei ⟨2026, 3, 1⟩ ⟨true, true, .nein, .nein, .nein, some ⟨2012, 6, 1⟩, false⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ich wurde in Wien rechtmäßig weggewiesen und komme elf Stunden später, um meine Jacke zu holen, 100 Meter an den Ort heran.
Ist das strafbar, wenn kein rechtfertigender Grund anerkannt wird?
**Antwort:** Ja, die Rückkehr innerhalb von zwölf Stunden in den Umkreis von 150 Metern ist eine Übertretung (§ 3 Abs 4),
außer die Tat ist gerichtlich strafbar. -/
theorem frage_wien_rueckkehr :
    AustrianLawLean.WLSG.Tatbestaende.wegweisungMissachtet ⟨.ja, false, true, 660, 100, .nein⟩ = .ja := by decide

/-- **Frage:** Ich habe in Oberösterreich Musik aufgedreht. Ist das schon deshalb strafbar, weil es laut war?
**Antwort:** Nein. Bestraft wird nur störender Lärm, der ungebührlich erregt wird; fehlt der Verstoß gegen das im Zusammenleben
verlangte Verhalten, liegt keine Übertretung nach § 3 vor (§ 3 Abs 3 und 4 Oö. Polizeistrafgesetz). Lärmschutzverordnungen der
Gemeinden (§ 4) sind damit nicht beurteilt. -/
theorem frage_ooe_musik :
    AustrianLawLean.OoePolStG.Tatbestaende.laerm ⟨2026, 3, 1⟩ .ja .nein .ja = some .nein := by
  decide +kernel

/-- **Frage:** Ich halte in Oberösterreich ein gefährliches Tier im Rahmen einer Tätigkeit, die der Gewerbeordnung unterliegt. Brauche ich dafür
eine Bewilligung nach dem Polizeistrafgesetz?
**Antwort:** Nein, Haltungen im Rahmen von Tätigkeiten nach der Gewerbeordnung sind von §§ 5 und 6 ausgenommen (§ 8 lit c);
andere Gesetze können eine Bewilligung verlangen. -/
theorem frage_ooe_gewerbe_tier :
    AustrianLawLean.OoePolStG.Tierhaltung.uebertretung6 ⟨2026, 3, 1⟩ .ja .gewerbeordnung false = some .nein := by
  decide +kernel

/-- **Frage:** Mein Hund hat in Oberösterreich eine Nachbarin angesprungen. Ist das eine Übertretung nach § 5 Oö. Polizeistrafgesetz?
**Antwort:** Nein, § 5 gilt seit dem 28. Juli 2017 nicht für Hunde; für sie gibt es ein eigenes Hundehaltegesetz (nicht
modelliert). -/
theorem frage_ooe_hund :
    AustrianLawLean.OoePolStG.Tierhaltung.uebertretung5 ⟨2026, 3, 1⟩ ⟨true, .keine, .ja, .ja, false⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Darf mein Hund in der Steiermark im Park mit Maulkorb, aber ohne Leine laufen?
**Antwort:** Nein, in öffentlichen Parkanlagen ist er jedenfalls an der Leine zu führen (§ 3b Abs 4); ausgenommen sind
gekennzeichnete und eingezäunte Hundewiesen und Hunde zu speziellen Zwecken, soweit Maulkorb oder Leine ihrer Verwendung
entgegenstehen (Abs 6). -/
theorem frage_stmk_park :
    AustrianLawLean.StLSG.Tierhaltung.hundGesichert ⟨2026, 3, 1⟩ .parkanlage true false false false = some false := by
  decide +kernel

/-- **Frage:** Jemand hat mich in der Steiermark am 2. Februar 2026 beschimpft, ich weiß seither, wer es war. Kann ich am
20. März noch einen Strafantrag wegen Ehrenkränkung stellen?
**Antwort:** Nein, die sechs Wochen nach § 56 Abs 1 VStG endeten am 16. März 2026. -/
theorem frage_stmk_ehrenkraenkung_frist :
    AustrianLawLean.StLSG.Tatbestaende.verfolgbar ⟨2026, 2, 2⟩ (some ⟨2026, 3, 20⟩) = some false := by decide +kernel

/-- **Frage:** Ich habe in Graz im Juni 2025 mit meinem Hund gebettelt, um mehr zu bekommen, ohne jemanden anzusprechen. War das
damals nach dem Landes-Sicherheitsgesetz verboten?
**Antwort:** Nein, das Verbot der Mitnahme eines Tieres gilt erst seit dem 13. August 2025. Gemeindeverordnungen sind nicht
beurteilt. -/
theorem frage_stmk_tier_vor_2025 :
    AustrianLawLean.StLSG.Tatbestaende.bettelei ⟨2025, 6, 1⟩ ⟨true, .nein, .nein, .nein, none, true, false, .ja, false, false⟩
      = some .nein := by decide +kernel

/-- **Frage:** Ein Jugendlicher in der Steiermark hat einer sozialen Leistung zugestimmt und sie nicht erbracht. Kann er dann
höchstens mit 218 Euro bestraft werden?
**Antwort:** Offen. § 4a Abs 3 nennt den Betrag nur für fehlende Zustimmung oder fehlende Wirkung; für die Nichterfüllung sagt
Abs 2 nur, dass das Strafverfahren fortzusetzen ist. -/
theorem frage_stmk_jugend_nichterfuellt :
    AustrianLawLean.StLSG.Tatbestaende.jugendFolge .nichtErbracht = .fortsetzungRahmenOffen := by decide

/-- **Frage:** Muss die Behörde in der Steiermark Geld, das durch verbotenes Betteln erworben wurde, für verfallen erklären?
**Antwort:** Ja, § 4 Abs 5 ordnet den Verfall an („sind“), in Wien und Oberösterreich ist er nur möglich. Wessen Sachen verfallen
dürfen, richtet sich außerdem nach § 17 VStG (nicht modelliert). -/
theorem frage_stmk_verfall :
    AustrianLawLean.Landespolizeistrafrecht.Tatbestaende.verfallStmk = .muss := by decide

end AustrianLawLean.Fragen.PolizeistrafTatbestaende

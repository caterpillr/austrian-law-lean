import AustrianLawLean.EABG.Verfahren
import AustrianLawLean.Bauordnung
import AustrianLawLean.Bauordnung.GartenhausMonoton
import AustrianLawLean.Bauordnung.SchwimmbeckenCarportMonoton

/-!
# Fragen: Bauen am eigenen Grund

Beispielfragen an die Module von AP 15 (Bauordnungen der neun Länder). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauen

/-! ## Gartenhaus -/

open Grundlagen.Bauen in
/-- **Frage:** Ich möchte in meinem Garten in Wien (Bauland, ebenes Gelände, keine Schutzzone) ein
    Gartenhaus mit 10 m² Grundfläche und 2,40 m Höhe aufstellen. Brauche ich dafür eine Baubewilligung?
    **Antwort:** Nein, Gartenhäuschen und Geräte- und Werkzeughütten bis höchstens 12 m² Grundfläche und
    höchstens 2,50 m Höhe im Bauland in der Höhenlage des angrenzenden Geländes sind weder
    bewilligungs- noch anzeigepflichtig (§ 62a Abs 1 Z 5 BO für Wien). Die Bauvorschriften
    (Bebauungsplan, Abstände) muss es trotzdem einhalten. -/
theorem gartenhaus_wien_10qm :
    WrBO.verfahren (.gartenhaus (qm 10) 240 300 true) Lage.hausgarten = some .frei := by
  decide

open Grundlagen.Bauen in
/-- **Frage:** Und wenn mein Garten in Niederösterreich liegt (Bauland, keine Schutzzone) und das
    Gartenhaus 11 m² Grundfläche und 2,40 m Höhe hat: Darf ich es ohne Bewilligung aufstellen?
    **Antwort:** Nein, in Niederösterreich ist eine Gartenhütte nur bis höchstens 10 m² überbauter Fläche (samt
    Dachvorsprung) und 3 m Höhe frei, und nur eine je Wohnung mit Gartenfläche (§ 17 Z 8 NÖ BO). Mit 11 m² braucht das Häuschen eine Baubewilligung (§ 14 NÖ BO). Mit 10 m² wäre
    es frei. -/
theorem gartenhaus_noe_11qm :
    NOeBO.verfahren (.gartenhaus (qm 11) 240 300 true) Lage.hausgarten = some .bewilligung ∧
    NOeBO.verfahren (.gartenhaus (qm 10) 240 300 true) Lage.hausgarten = some .frei := by
  decide

/-! ## Photovoltaik -/

open Grundlagen.Bauen in
/-- **Frage:** Sie wollen in Wien (keine Schutzzone, kein Grünland-Schutzgebiet) eine Photovoltaikanlage mit 8 kW parallel auf
    Ihr Hausdach setzen. Müssen Sie sie bei der Baubehörde melden?
    **Antwort:** Nein, bis Ende 2026 ist sie bis 15 kW weder bewilligungs- noch anzeigepflichtig (§ 62a Abs 1 Z 24a BO für
    Wien), und ab 2027 ist sie nach Bundesrecht auch bei mehr Leistung frei (§ 13 Abs 4 EABG). Ab 2027 gilt das nicht bei
    Denkmalschutz, mehr als 100 m² in einer Flugplatz-Sicherheitszone, einem Gebäude vor allem zur Stromerzeugung oder
    erheblichen Folgen für Mensch und Umwelt. Die Anlage muss sicher sein, dem Stand der Technik entsprechen und, wo nötig,
    vom Fachbetrieb kommen, sonst ist sie anzuzeigen. Den Netzanschluss regeln Sie weiterhin mit dem Netzbetreiber. -/
theorem pv_wien_8kw :
    Bauordnung.verfahren .wien (.photovoltaik ⟨kilowatt 8, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    Bauordnung.verfahrenAm ⟨2027, 3, 1⟩ .wien (.photovoltaik ⟨kilowatt 8, true, 100, true⟩) Lage.hausgarten = none ∧
    EABG.Verfahren.verfahren EABG.Verfahren.hausdach = .frei ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with denkmalschutz := true } = .anzeige ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with vorgaben14 := .nein } = .anzeige := by
  decide +kernel

/-! ## Schwimmbecken -/

open Grundlagen.Bauen in
/-- **Frage:** Darf ich in meinem Garten in Wien (Bauland, geländegleich, 5 m von der Nachbargrenze) einen
    Pool mit 40 m³ Rauminhalt ohne Bewilligung bauen?
    **Antwort:** Ja, Schwimmbecken sind in Wien bis 60 m³ Rauminhalt frei, wenn sie mindestens 3 m von
    Nachbargrenzen entfernt sind, im Bauland in der Höhenlage des angrenzenden Geländes liegen und der
    oberste Abschluss höchstens 1,50 m über dem Gelände liegt (§ 62a Abs 1 Z 22 BO für Wien). -/
theorem pool_wien_40m3 :
    WrBO.verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 140 0) Lage.hausgarten = some .frei := by
  decide

open Grundlagen.Bauen in
/-- **Frage:** Ich will in Kärnten einen Pool mit 70 m³ im Freien bauen. Muss ich das der Behörde
    mitteilen?
    **Antwort:** Ja, Wasserbecken bis zu 80 m³ Rauminhalt, die nicht in Gebäuden liegen, sind in Kärnten
    mitteilungspflichtig (§ 7 Abs 1 lit a Z 6 K-BO); eine Baubewilligung ist dafür nicht nötig. Erst
    über 80 m³ braucht der Pool eine Baubewilligung. -/
theorem pool_kaernten_70m3 :
    KBO.verfahren (.schwimmbecken (kubikmeter 70) (qm 30) 150 0) Lage.hausgarten = some .mitteilung ∧
    KBO.verfahren (.schwimmbecken (kubikmeter 81) (qm 30) 150 0) Lage.hausgarten = some .bewilligung := by
  decide

/-! ## Einfriedung -/

open Grundlagen.Bauen in
/-- **Frage:** Brauche ich in Wien für einen nur 1 m hohen Zaun entlang der Straße eine Baubewilligung?
    **Antwort:** Ja, Einfriedungen gegen öffentliche Verkehrsflächen sind in Wien immer
    bewilligungspflichtig, auch wenn sie niedrig sind; frei sind nur Einfriedungen bis 2,50 m, die nicht
    gegen öffentliche Verkehrsflächen, Friedhöfe oder Grundflächen für öffentliche Zwecke gerichtet sind
    (§ 60 Abs 1 lit b und § 62a Abs 1 Z 21 BO für Wien). -/
theorem einfriedung_wien_strasse :
    WrBO.verfahren (.einfriedung 100 30 false)
      { Lage.hausgarten with gegenOeffentlicheFlaeche := true } = some .bewilligung := by
  decide

/-! ## Gartenhaus: kleiner ist nie strenger -/

open Grundlagen Grundlagen.Bauen in
/-- **Frage:** In einem Land darf ein Gartenhaus mit 10 m² ohne Bewilligung stehen. Wenn ich es kleiner
    baue, kann es dann irgendwo in den neun Ländern ein strengeres Verfahren auslösen?
    **Antwort:** Nein, im Modell der neun Bauordnungen nicht: Bei sonst gleichen Umständen (Hausgarten,
    Abstandsflächen eingehalten, gleiche Zugänglichkeit) ist ein Gartenhaus mit kleinerer oder gleicher Grundfläche, Höhe und
    längster Seite in keinem Land strenger behandelt, in der Reihenfolge frei, Mitteilung, Anzeige,
    vereinfachte Bewilligung, Bewilligung (Lesart, `GartenhausMonoton.kleiner_nie_strenger`). Das gilt dort, wo das Modell
    das größere Häuschen kennt; im Burgenland (über 20 m²) hat es für das größere keine Antwort, der Satz sagt dort nichts. Das Beispiel
    zeigt es für ein Häuschen mit 6 m² gegenüber dem mit 10 m², für das jedes Land eine Antwort hat. -/
theorem gartenhaus_kleiner_nicht_strenger (land : Bundesland) :
    Bauordnung.GartenhausMonoton.rang (Bauordnung.verfahren land (.gartenhaus (qm 6) 220 250 true) Lage.hausgarten) ≤
      Bauordnung.GartenhausMonoton.rang (Bauordnung.verfahren land Bauordnung.gartenhaus10 Lage.hausgarten) :=
  Bauordnung.GartenhausMonoton.kleiner_nie_strenger land (qm 10) 250 300 (qm 6) 220 250 true Lage.hausgarten
    (by simp [qm]) (by omega) (by omega) rfl (by intros; simp [qm])

open Grundlagen Grundlagen.Bauen in
/-- **Frage:** In der Steiermark liegt mein Gartenhaus mit 40 m² im Bauland, aber die Abstandsflächen
    sind nicht eingehalten. Sagt das Modell, dass es dann weniger streng behandelt wird als ein
    Gartenhaus mit 41 m²?
    **Antwort:** Offen: das Modell vergleicht die beiden nicht. Das 41-m²-Häuschen ist kein Nebengebäude mehr und
    braucht die Baubewilligung (§ 4 Z 47, § 19 Z 1 Stmk. BauG). Für das
    40-m²-Häuschen ohne eingehaltene Abstandsflächen aber keine Antwort (`none`;
    `StmkBauG.meldung` gibt die Mitteilung nur bei eingehaltenen Abstandsflächen). Auf die heutige Meldung übertragen
    (VwGH 2003/06/0064) wäre die Hütte vorschriftswidrig. Ob die Behörde einen geringeren Abstand zulassen kann
    (§ 13 Abs 8 und 10 Stmk. BauG) und wie das abläuft, rechnet das Modell nicht: Vor dem Bau bei der Baubehörde
    (Gemeinde) fragen. -/
theorem gartenhaus_stmk_abstandsflaechen_offen :
    StmkBauG.verfahren (.gartenhaus (qm 40) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none ∧
    StmkBauG.verfahren (.gartenhaus (qm 41) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligung := by
  decide

open Grundlagen Grundlagen.Bauen in
/-- **Frage:** In der Steiermark will ich im Bauland ein Gartenhaus mit 10 m² bauen, der First ist 5,50 m hoch. Reicht
    die Meldung an die Gemeinde?
    **Antwort:** Offen. Über 5,0 m Firsthöhe ist es kein Nebengebäude mehr (§ 4 Z 47 Stmk. BauG). Ob es trotzdem als
    vergleichbare kleine Anlage nur zu melden ist (§ 21 Abs 1 Z 3), beurteilt das Modell nicht. Vor dem Bau bei der
    Baubehörde (Gemeinde) fragen oder mit höchstens 5,0 m First planen; bei 5,0 m reicht die Meldung, wenn auch die
    übrigen Merkmale erfüllt sind (eingeschoßig, ebenerdig, unbewohnbar, Geschoßhöhe höchstens 3,0 m,
    alle Nebengebäude zusammen höchstens 40 m², Abstände eingehalten). -/
theorem gartenhaus_stmk_first_ueber_fuenf_offen :
    StmkBauG.verfahren (.gartenhaus (qm 10) 550 400 true) Lage.hausgarten = none ∧
    StmkBauG.verfahren (.gartenhaus (qm 10) 500 400 true) Lage.hausgarten = some .mitteilung := by
  decide

/-! ## Schwimmbecken und Carport: kleiner ist nie strenger -/

open Grundlagen Grundlagen.Bauen in
/-- **Frage:** Wenn ich mein Schwimmbecken kleiner baue (weniger Rauminhalt, Wasserfläche, Tiefe und Höhe über dem Gelände), kann es dann
    in einem der neun Länder ein strengeres Verfahren auslösen?
    **Antwort:** Nein, im Modell nicht: Bei sonst gleichen Umständen (Hausgarten, Abstandsflächen eingehalten) ist
    ein Becken, das in allen vier Maßen kleiner oder gleich ist, in keinem Land strenger behandelt, in der Reihenfolge
    frei, Mitteilung, Anzeige, vereinfachte Bewilligung, Bewilligung (Lesart,
    `SchwimmbeckenCarportMonoton.schwimmbecken_kleiner_nie_strenger`). Salzburg und Tirol kennen im Modell für kein Becken
    eine Antwort (`none`); der Satz sagt dort nur, dass es dabei bleibt. Im Burgenland hat das Modell für ein größeres Becken
    (über 1,8 m Tiefe oder über 50 m² Wasserfläche) keine Antwort, der Satz sagt dort nichts. Das Beispiel
    zeigt es für 30 m³ gegenüber 40 m³, für das nur Salzburg und Tirol keine Antwort haben. -/
theorem schwimmbecken_kleiner_nicht_strenger (land : Bundesland) :
    Bauordnung.GartenhausMonoton.rang
        (Bauordnung.verfahren land (.schwimmbecken (kubikmeter 30) (qm 15) 120 0) Lage.hausgarten) ≤
      Bauordnung.GartenhausMonoton.rang (Bauordnung.verfahren land Bauordnung.pool40 Lage.hausgarten) :=
  Bauordnung.SchwimmbeckenCarportMonoton.schwimmbecken_kleiner_nie_strenger land (kubikmeter 40) (qm 20) 140 0
    (kubikmeter 30) (qm 15) 120 0 Lage.hausgarten (by simp [kubikmeter]) (by simp [qm]) (by omega) (by omega) rfl

open Grundlagen Grundlagen.Bauen in
/-- **Frage:** In der Steiermark ist mein Carport mit 40 m² bei eingehaltenen Abstandsflächen mitteilungspflichtig
    (`StmkBauG.carport_einfriedung_randfaelle`).
    Wenn die Abstandsflächen nicht eingehalten sind (Hausgarten, Höhe 2,50 m, keine Schutzzone): Sagt das Modell, dass ein Carport mit 40 m² dann weniger streng behandelt wird als einer mit 41 m²?
    **Antwort:** Offen: das Modell sagt es nicht. Für 41 m² kennt es die vereinfachte Baubewilligung (bei Zustimmung der angrenzenden Grundstückseigentümer,
    § 33 Abs 2 Z 1 und Abs 5 Stmk BauG; ohne sie gilt das ordentliche Verfahren), für 40 m²
    ohne eingehaltene Abstandsflächen keine Antwort (`none`, `StmkBauG.meldung`). Das ist eine Lücke des Modells, kein Satz des
    Gesetzes; deshalb verlangt `carport_kleiner_nie_strenger` eingehaltene Abstandsflächen. -/
theorem steiermark_carport_ohne_abstand_offen :
    Bauordnung.verfahren .steiermark (.carport (qm 41) 250)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht ∧
    Bauordnung.verfahren .steiermark (.carport (qm 40) 250)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
  decide

open Grundlagen.Bauen in
/-- **Frage:** Sie wollen 2027 in Kärnten eine Photovoltaikanlage auf das Dach Ihres Wohnhauses setzen. Genügt wie 2026 eine
    Mitteilung an die Baubehörde?
    **Antwort:** Nein, Sie brauchen gar nichts mehr: keine Mitteilung, Anzeige oder Bewilligung, auch nicht in Schutzzone oder
    Ortsbildgebiet (§ 13 Abs 4 EABG, § 2 Abs 4 Kärntner Bauordnung). Ausnahmen: Denkmalschutz, mehr als 100 m² in einer
    Flugplatz-Sicherheitszone, ein Gebäude vor allem zur Stromerzeugung oder erhebliche Folgen für Mensch und Umwelt. Die Anlage
    muss sicher sein, dem Stand der Technik entsprechen und, wo nötig, vom Fachbetrieb kommen, sonst ist sie anzuzeigen (§ 14 EABG).
    Wer vor 2027 gemeldet hat, braucht nichts Zusätzliches (§ 63 EABG). -/
theorem photovoltaik_kaernten_2027 :
    KBO.verfahrenAm ⟨2026, 12, 31⟩ (.photovoltaik ⟨kilowatt 8, true, 0, true⟩) Lage.hausgarten = some .mitteilung ∧
    KBO.verfahrenAm ⟨2027, 1, 1⟩ (.photovoltaik ⟨kilowatt 8, true, 0, true⟩) Lage.hausgarten = none ∧
    EABG.Verfahren.verfahren EABG.Verfahren.hausdach = .frei ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with denkmalschutz := true } = .anzeige ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with sicherheitszone := true, flaecheQm := 101 } = .anzeige ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with vorgaben14 := .nein } = .anzeige ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with bereitsErfasst := true, denkmalschutz := true } = .frei := by
  decide +kernel

/-- **Frage:** Sie wollen 2027 in Kärnten eine Luftwärmepumpe aufstellen. Brauchen Sie eine Mitteilung an die Baubehörde?
    **Antwort:** Nein, wenn sie tagsüber höchstens 40 dB und nachts höchstens 33 dB an der Grundstücksgrenze und am geschützten
    Fenster der Nachbarn verursacht (§ 13 Abs 4 und Anhang 1 Z 13 lit b EABG). Sie muss sicher sein, dem Stand der Technik
    entsprechen und, wo nötig, vom Fachbetrieb errichtet werden, und darf keine erheblichen Folgen für Mensch oder Umwelt haben
    können. Ist sie lauter, ist das offen: Fragen Sie vor dem Einbau das Bauamt. -/
theorem waermepumpe_kaernten_2027 :
    EABG.Verfahren.verfahren
      { EABG.Verfahren.hausdach with art := .luftwaermepumpe, sonstiges := .ungeklaert } = .frei ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with art := .luftwaermepumpe, schallEingehalten := false, sonstiges := .ungeklaert } = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Bauen

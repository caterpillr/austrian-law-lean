import AustrianLawLean.Grundlagen.Abgabenarten

/-!
# Fragen: Abgabenarten, Ertragshoheit und Abgabenhoheit

Beispielfragen an das Modul von AP 114 (`Grundlagen.Abgabenarten`). Die Antworten gelten im Modell (siehe Dateikopf des
Moduls); ob eine Abgabe gleichartig zu einer Bundesabgabe ist, ist dabei ein Parameter. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abgabenarten

open Grundlagen.Abgabenarten in
/-- **Frage:** Meine Gemeinde will eine Hundeabgabe einführen. Braucht der Gemeinderat dafür ein Landesgesetz?
    **Antwort:** Nein. Abgaben für das Halten von Tieren sind ausschließliche Gemeindeabgaben (§ 16 Abs 1 Z 12 und Abs 2
    FAG 2024), und § 17 Abs 3 Z 2 FAG ermächtigt die Gemeinden, sie durch Beschluss der Gemeindevertretung auszuschreiben,
    für Hunde „ohne Rücksicht auf ihre Höhe“ (Vorbehalt: weitergehende Ermächtigung durch die Landesgesetzgebung). Die
    Bundesermächtigung nach § 7 Abs 5 F-VG genügt allein (im Modell: `reicht`); ein Landesgesetz ist daneben nicht
    verlangt (§ 8 Abs 1 F-VG behält die Regelung der Gemeindeabgaben der Landesgesetzgebung vor, „vorbehaltlich der Bestimmungen des § 7 Abs 3 bis 5“;
    die Länder regeln die Hundeabgabe in der Regel ebenfalls, siehe die Steuernseite, und diese Gesetze sind zu beachten). Das
    Modell zeigt nicht, wie die Gemeinde die Abgabe im Einzelnen zu regeln hat (Abgabenordnung des Landes). -/
theorem frage_hundeabgabe :
    Fag16.tiere.ausschliesslichGemeinde = true ∧ Fag16.tiere.grenze = .ohneGrenze ∧
    (Ermaechtigung.fuerFag .tiere false false).reicht = true ∧
    gemeindeKannErheben (Ermaechtigung.fuerFag .tiere false false) true = true := by
  decide

open Grundlagen.Abgabenarten in
/-- **Frage:** Ein Land will auf die Bundesautomaten- und VLT-Abgabe einen Landeszuschlag von 200 % einheben. Geht das?
    **Antwort:** Nein. Zuschläge der Länder zu Bundesabgaben brauchen eine bundesgesetzliche Ermächtigung (§ 8 Abs 3
    F-VG); die gibt § 15 Abs 2 FAG 2024 nur bis 150 % der Bundesautomaten- und VLT-Abgabe. Bei 150 % ist der Zuschlag
    zulässig (bei 1 000 Euro Stammabgabe 1 500 Euro, die Gesamtbelastung ist das Zweieinhalbfache), bei 200 % nicht. Die
    Ermächtigung des § 15 FAG gilt nur für die Bundesautomaten- und VLT-Abgabe; ein Zuschlag zu einer anderen Bundesabgabe hat
    sie nicht. -/
theorem frage_landeszuschlag :
    zuschlagZulaessig 150 = true ∧ zuschlagZulaessig 200 = false ∧
    (landeszuschlag .bundesautomatenVlt 150).zulaessig = true ∧ (landeszuschlag .bundesautomatenVlt 200).zulaessig = false ∧
    zuschlagCent 100000 150 = 150000 ∧ (landeszuschlag .andere 10).zulaessig = false := by
  decide

open Grundlagen.Abgabenarten in
/-- **Frage:** Ein Land will eine ganz neue Abgabe einführen, die es bisher nicht gibt. Braucht es dafür eine Ermächtigung
    des Bundes?
    **Antwort:** Nein, grundsätzlich nicht; nur wenn die Abgabe ein Zuschlag zu einer Bundesabgabe oder gleichartig zu einer
    Bundesabgabe von demselben Besteuerungsgegenstand ist, braucht es sie (§ 8 Abs 3 F-VG). Sonst nicht: Die Länder haben nach der Rechtsprechung des VfGH ein
    Abgabenerfindungsrecht (VfGH E 103/2025), solange die Abgabe die Einheit des Wirtschaftsgebietes nicht verletzt
    (§ 8 Abs 4 F-VG). Ob eine Abgabe gleichartig ist, ist eine Rechtsfrage und im Modell ein Parameter (der VfGH hat
    etwa den Salzburger Infrastruktur-Bereitstellungsbeitrag nicht als gleichartig zur Bodenwertabgabe beurteilt,
    E 3469/2025). -/
theorem frage_neue_landesabgabe :
    ({ gleichartig := false, zuschlag := false, bundesErmaechtigung := false,
       verletztWirtschaftseinheit := false } : Landesabgabe).zulaessig = true ∧
    ({ gleichartig := true, zuschlag := false, bundesErmaechtigung := false,
       verletztWirtschaftseinheit := false } : Landesabgabe).zulaessig = false := by
  decide

open Grundlagen.Abgabenarten in
/-- **Frage:** Der ORF-Beitrag ist gesetzlich geregelt und wird von allen Haushalten verlangt. Ist er eine Abgabe im Sinn des
    Finanz-Verfassungsgesetzes? Und ist es der Dienstgeberbeitrag zum Ausgleichsfonds für Familienbeihilfen, obwohl er
    zweckgewidmet ist?
    **Antwort:** Nein, der ORF-Beitrag nicht: Der VfGH hat entschieden, er sei keine Abgabe im finanzverfassungsrechtlichen Sinn,
    weil die Ertragssphäre einer Gebietskörperschaft nicht berührt wird (VfGH E 4624/2024); er fließt dem ORF zu. Der Begriff
    folgt in erster Linie der Ertragshoheit, nicht dem Zweck (G 26/62, B 1408/01). Der Dienstgeberbeitrag zum Ausgleichsfonds ist dagegen eine
    ausschließliche Bundesabgabe (§ 9 Z 1 FAG 2024), die Zweckwidmung ändert daran nichts (B 514/04). Von der Abgabe im
    Sinn des F-VG ist der Anwendungsbereich der BAO zu unterscheiden (§§ 1 und 3 BAO), er ist weiter. -/
theorem frage_orf_beitrag :
    ({ empfaenger := .andererRechtstraeger } : Geldleistung).einordnung = .keineAbgabe ∧
    ({ empfaenger := .gebietskoerperschaft, zweckgewidmet := true } : Geldleistung).einordnung = .abgabe ∧
    ({ empfaenger := .unbekannt } : Geldleistung).einordnung = .offen := by
  decide

open Grundlagen.Abgabenarten in
/-- **Frage:** Der Gemeinderat beschließt einen Beitrag der Anrainer zu den Kosten einer neuen Straße (Interessentenbeitrag).
    Genügt das?
    **Antwort:** Nein, nicht allein. Interessentenbeiträge von Grundstückseigentümern und Anrainern sind ausschließliche
    Landes(Gemeinde)abgaben (§ 16 Abs 1 Z 15 FAG 2024), aber § 17 FAG enthält keine Ermächtigung für sie. Der Beschluss der
    Gemeindevertretung braucht ein Landesgesetz, das die Gemeinden ermächtigt und die wesentlichen Merkmale samt zulässigem
    Höchstausmaß bestimmt (§ 8 Abs 5 F-VG; VfGH V 77/05 zum FAG 2001, Übertragung auf das FAG 2024 ist Anwendung). Ein
    Landesgesetz ohne Höchstausmaß genügt nicht. Anders bei Benützungsgebühren für Gemeindeeinrichtungen: Für sie gibt es die
    Ermächtigung des § 17 Abs 3 Z 4 FAG (bis zum doppelten Jahreserfordernis; nur für Einrichtungen, die für Zwecke der
    öffentlichen Verwaltung betrieben werden, ohne Weg- und Brückenmauten). Über die vollen Kosten hinaus darf die Gemeinde
    diese Grenze aber nur aus Gründen ausschöpfen, die mit der Einrichtung zusammenhängen (VfGH B260/01). -/
theorem frage_interessentenbeitrag :
    Fag16.interessentenbeitrag.fagErmaechtigt = false ∧
    (Ermaechtigung.fuerFag .interessentenbeitrag false false).reicht = false ∧
    (Ermaechtigung.fuerFag .interessentenbeitrag true true).reicht = true ∧
    (Ermaechtigung.fuerFag .interessentenbeitrag true false).reicht = false ∧
    (Ermaechtigung.fuerFag .benuetzung false false).reicht = true := by
  decide

end AustrianLawLean.Fragen.Abgabenarten

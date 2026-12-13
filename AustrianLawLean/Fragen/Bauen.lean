import AustrianLawLean.Bauordnung
import AustrianLawLean.Bauordnung.GartenhausMonoton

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
    **Antwort:** Nein, in Niederösterreich ist eine Gartenhütte nur bis höchstens 10 m² und 3 m Höhe frei
    (§ 17 Z 8 NÖ BO). Mit 11 m² braucht das Häuschen eine Baubewilligung (§ 14 NÖ BO). Mit 10 m² wäre
    es frei. -/
theorem gartenhaus_noe_11qm :
    NOeBO.verfahren (.gartenhaus (qm 11) 240 300 true) Lage.hausgarten = some .bewilligung ∧
    NOeBO.verfahren (.gartenhaus (qm 10) 240 300 true) Lage.hausgarten = some .frei := by
  decide

/-! ## Photovoltaik -/

open Grundlagen.Bauen in
/-- **Frage:** Ich will in Wien (keine Schutzzone, kein Grünland-Schutzgebiet) eine Photovoltaikanlage mit
    8 kW parallel auf mein Hausdach setzen. Muss ich sie der Baubehörde melden?
    **Antwort:** Nein, bis einschließlich 15 kW Engpassleistung ist eine Photovoltaikanlage in Wien
    weder bewilligungs- noch anzeigepflichtig (§ 62a Abs 1 Z 24a und § 60 Abs 1 lit j BO für Wien).
    Pflichten nach dem Elektrizitätsrecht, etwa gegenüber dem Netzbetreiber, bleiben davon unberührt. -/
theorem pv_wien_8kw :
    Bauordnung.verfahren .wien (.photovoltaik ⟨kilowatt 8, true, 100, true⟩) Lage.hausgarten
      = some .frei := by
  decide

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
    vereinfachte Bewilligung, Bewilligung (Lesart, `GartenhausMonoton.kleiner_nie_strenger`). Das Beispiel
    zeigt es für ein Häuschen mit 6 m² gegenüber dem mit 10 m². -/
theorem gartenhaus_kleiner_nicht_strenger (land : Bundesland) :
    Bauordnung.GartenhausMonoton.rang (Bauordnung.verfahren land (.gartenhaus (qm 6) 220 250 true) Lage.hausgarten) ≤
      Bauordnung.GartenhausMonoton.rang (Bauordnung.verfahren land Bauordnung.gartenhaus10 Lage.hausgarten) :=
  Bauordnung.GartenhausMonoton.kleiner_nie_strenger land (qm 10) 250 300 (qm 6) 220 250 true Lage.hausgarten
    (by simp [qm]) (by omega) (by omega) rfl

open Grundlagen Grundlagen.Bauen in
/-- **Frage:** In der Steiermark liegt mein Gartenhaus mit 40 m² im Bauland, aber die Abstandsflächen
    sind nicht eingehalten. Sagt das Modell, dass es dann weniger streng behandelt wird als ein
    Gartenhaus mit 41 m²?
    **Antwort:** Nein, das Modell sagt es nicht (Offen im Modell). Es kennt für das 41-m²-Häuschen die vereinfachte Baubewilligung, für das
    40-m²-Häuschen ohne eingehaltene Abstandsflächen aber keine Antwort (`none`;
    `StmkBauG.meldung` gibt die Mitteilung nur bei eingehaltenen Abstandsflächen). Das ist eine Lücke
    des Modells, kein Satz des Gesetzes; deshalb verlangt `kleiner_nie_strenger` eingehaltene Abstandsflächen. -/
theorem gartenhaus_stmk_abstandsflaechen_offen :
    StmkBauG.verfahren (.gartenhaus (qm 40) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none ∧
    StmkBauG.verfahren (.gartenhaus (qm 41) 250 300 true)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht := by
  decide

end AustrianLawLean.Fragen.Bauen

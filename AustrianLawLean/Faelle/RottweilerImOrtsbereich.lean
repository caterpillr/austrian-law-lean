import AustrianLawLean.Hundehaltung
import AustrianLawLean.TSchG.Tierquaelerei
import AustrianLawLean.ABGB.HaftungDritte
import AustrianLawLean.WrTHG.HundefuehrscheinFristen

/-!
# Fall 6.7: Der Rottweiler im Ortsbereich

## Sachverhalt

Clemens wohnt in Mödling (Niederösterreich). Am 15. August 2026 nimmt er den Rottweiler-Rüden Rocco auf, der
damals acht Monate alt ist; mit drei Monaten war Rocco gekennzeichnet worden. Clemens hat nur einen
zweistündigen Hundekurs besucht (zwei Unterrichtseinheiten). Seine Meldung des Hundes in der Datenbank nach
§ 24a TSchG macht er erst am 20. September 2026. Seine Haftpflichtversicherung deckt 500 000 Euro. Am
4. Dezember 2026 geht er mit Rocco im Ortsbereich spazieren: Rocco trägt eine Leine, aber keinen Maulkorb. Er
beißt Lena schwer, ohne gereizt worden zu sein. Clemens kann nicht beweisen, dass er für die erforderliche
Verwahrung und Beaufsichtigung gesorgt hat.

Was gilt in Niederösterreich für Rocco, was droht Clemens, und haftet er für den Biss? Wie wäre es in Wien,
wo der Rottweiler in der Verordnung über die hundeführscheinpflichtigen Hunde steht? Und was gilt, wenn Clemens
zum Training ein Stachelhalsband verwendet?

## Was der Fall zeigt

* **Bundesrecht: Kurs und Meldung:** Wer die Haltung ab dem 1. Juli 2026 aufnimmt, braucht vorher einen Kurs mit
  mindestens vier Unterrichtseinheiten (§ 13 Abs 4 TSchG); zwei genügen nicht. Die Praxiseinheit mit dem
  Hund (zwei Stunden, binnen eines Jahres nach der Aufnahme, weil Rocco bei der Aufnahme mindestens sechs
  Monate alt ist) ist am 4. Dezember 2026 noch offen, aber nicht verfehlt. Die Meldung nach § 24a Abs 4
  TSchG kam mehr als einen Monat nach der Übernahme zu spät (`clemens_bund`).
* **Niederösterreich: Listenhund, Leine und Maulkorb:** Der Rottweiler steht in der Liste des § 2 Abs 2
  NÖ Hundehaltegesetz; die Vermutung eines erhöhten Gefährdungspotentials knüpft an die Rasse an. Im
  Ortsbereich muss er immer mit Maulkorb und an der Leine geführt werden (§ 8 Abs 4); die bloße Leine
  verletzt Abs 4 (bis 10 000 Euro, Hund kann verfallen). Die Versicherung ist mit 500 000 Euro unter den
  725 000 Euro des § 4 Abs 8 (`clemens_noe`).
* **Auffälliger Hund:** Der unprovozierte schwere Biss macht Rocco auffällig (§ 3 Abs 1 Z 1); nach der
  rechtskräftigen Feststellung hat Clemens sechs Monate für die Beschreibung der Liegenschaft und den
  Nachweis der erweiterten Sachkunde (zehn Stunden). Die Gemeinde kann das Halten untersagen, weil
  der Nachweis der Haftpflicht fehlt (§ 6 Abs 2 mit § 4 Abs 8); ob sie es tut, ist Ermessen
  (`rocco_auffaellig`).
* **Haftung des Halters:** Nach § 1320 Abs 1 Satz 2 ABGB haftet Clemens, weil er die erforderliche Verwahrung
  nicht beweisen kann; mit Beweis entfiele die Haftung (`clemens_haftung`). Der Fall 4.3 behandelt den
  Hund und das Fahrrad, hier steht die verwaltungsrechtliche Seite im Vordergrund.
* **Wien (Variante):** Der Rottweiler steht in der Verordnung LGBl. Nr. 33/2010 (`WrTHG.Pflichthunde`). Als Hund
  nach der Verordnung braucht Rocco den Hundeführschein binnen drei Monaten
  nach Aufnahme der Haltung; am 4. Dezember 2026 ist die Frist (bis Mitte November) vorbei. Maulkorb und
  Leine sind an öffentlichen Orten Pflicht (§ 5a Abs 12); der Verstoß kostet mindestens 100 Euro, das Halten
  ohne Hundeführschein mindestens 1 000 Euro, jeweils bis höchstens 20 000 Euro. Die Hundeabgabe darf 2026
  höchstens 72,67 Euro betragen, ab 2027 wegen des hundeführscheinpflichtigen Hundes höchstens 240 Euro
  (Lesart, siehe `HAG/Hundeabgabe`) (`clemens_wien`).
* **Stachelhalsband (Variante):** Das Stachelhalsband verstößt nach § 5 Abs 2 Z 3 lit a TSchG auch ohne
  Verletzung (bis 3 750 Euro); verletzt es Rocco, gilt § 38 Abs 1 (bis 7 500 Euro) und im schweren Fall
  mindestens 2 000 Euro (`clemens_stachelhalsband`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: TSchG
§ 5 (`NOR40263353`), § 12 (`NOR40245985`), § 13 (`NOR40263309`), § 24a (`NOR40263317`), § 38
(`NOR40263338`); NÖ Hundehaltegesetz § 2 (`LNO40010354`), § 3 (`LNO40062822`), § 4 (`LNO40062823`), § 5
(`LNO40062824`), § 6 (`LNO40062825`), § 7 (`LNO40062826`), § 8 (`LNO40043939`), § 10 (`LNO40062832`);
Wiener Tierhaltegesetz § 2 (`LWI40007197`), § 5 (`LWI40016667`), § 5a (`LWI40016668`), § 6
(`LWI40012525`), § 13 (`LWI40016672`), § 15 (`LWI40015515`); Hundeabgabegesetz § 2 (`LWI40015639`), § 3
(`LWI40016422`, ab 2027 `LWI40018012`), § 5 (`LWI40013201`); ABGB § 1320 (`NOR40216683`).

## Nicht modelliert

* Die Ermittlung des Sachverhalts (Gewicht der Verletzung, ob Lena Rocco provoziert hat), die Strafbemessung im
  Rahmen, die gerichtliche Strafbarkeit des Bisses (fahrlässige Körperverletzung, § 88 StGB), Schmerzengeld
  und Schadenshöhe (siehe Fall 4.3 und `ABGB/Schadenersatz`).
* Die Hundeabgabe der Gemeinde Mödling; die Datenbank-Registrierung nach § 24a und die Sachkunde nach § 4 NÖ
  Hundehaltegesetz im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.7: TSchG §§ 5, 13, 24a, 38; NÖ Hundehaltegesetz; Wiener Tierhaltegesetz; HAG; ABGB § 1320 | `clemens_bund`, `clemens_noe`, `rocco_auffaellig`, `clemens_haftung`, `clemens_wien`, `clemens_stachelhalsband`

namespace AustrianLawLean.Faelle.RottweilerImOrtsbereich

open TSchG NOeHHG WrTHG HAG ABGB.HaftungDritte

/-- Teil 1 (Bundesrecht): Zwei Unterrichtseinheiten genügen für den Kurs vor der Aufnahme am 15. August 2026
    nicht (§ 13 Abs 4 Satz 1 TSchG). Die Praxiseinheit ist am 4. Dezember 2026 noch nicht verfehlt, weil das
    Jahr bis 15. August 2027 läuft (Satz 2). Die Meldung am 20. September kommt mehr als einen Monat nach der
    Übernahme am 15. August (§ 24a Abs 4); wäre sie am 15. September erfolgt, wäre sie rechtzeitig. Rocco war
    mit drei Monaten gekennzeichnet (§ 24a Abs 3). -/
theorem clemens_bund :
    Hundehaltung.sachkunde ⟨2026, 8, 15⟩ 2 = .nichtErfuellt ∧
    Hundehaltung.sachkunde ⟨2026, 8, 15⟩ 4 = .erfuellt ∧
    Hundehaltung.praxiseinheit ⟨2026, 8, 15⟩ 8 ⟨2026, 12, 4⟩ none 0 = .erfuellt ∧
    Hundehaltung.praxiseinheit ⟨2026, 8, 15⟩ 8 ⟨2027, 9, 1⟩ none 0 = .nichtErfuellt ∧
    Hundehaltung.meldungRechtzeitig ⟨2026, 8, 15⟩ ⟨2026, 9, 20⟩ = false ∧
    Hundehaltung.meldungRechtzeitig ⟨2026, 8, 15⟩ ⟨2026, 9, 15⟩ = true ∧
    Hundehaltung.kennzeichnungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 4, 12⟩ none = .ja := by
  decide

/-- Teil 2 (Niederösterreich): Rocco ist ein Hund nach der Rassenliste des § 2 Abs 2. Mit Leine, aber ohne
    Maulkorb verletzt Clemens im Ortsbereich § 8 Abs 4 (nicht Abs 3), das ist ein Verstoß nach § 10 Abs 1 Z 15
    (bis 10 000 Euro, Verfall des Hundes möglich). Seine Versicherung (500 000 Euro) genügt nicht für § 4 Abs 8
    (Z 7, bis 10 000 Euro); für Listenhunde sind insgesamt dreizehn Sachkundestunden nötig. -/
theorem clemens_noe :
    Gefaehrlichkeit.einstufen [.rottweiler] false false false = .vermutet ∧
    Fuehren.verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [4] ∧
    Fuehren.hoechst .fuehrenAbs4Oder5 = 1000000 ∧
    Fuehren.verfallMoeglich .fuehrenAbs4Oder5 = true ∧
    Fuehren.haftpflichtGenuegt 50000000 = false ∧ Fuehren.haftpflichtGenuegt 72500000 = true ∧
    Fuehren.hoechst .ohneHaftpflicht = 1000000 ∧
    Fuehren.sachkundeStunden true = 13 := by
  decide

/-- Teil 3 (auffälliger Hund): Der unprovozierte schwere Biss ist eine Tatsache nach § 3 Abs 1 Z 1; hätte
    Rocco Lena auf Angriff oder Provokation gebissen, wäre es keine. Nach der Feststellung hat Clemens sechs
    Monate (bei einem erneuten Biss drei). Die Gemeinde kann untersagen, weil der Nachweis der Haftpflicht
    fehlt (§ 6 Abs 2 mit § 4 Abs 8). -/
theorem rocco_auffaellig :
    Gefaehrlichkeit.auffaelligkeitsTatsache true false false = true ∧
    Gefaehrlichkeit.auffaelligkeitsTatsache true true false = false ∧
    Gefaehrlichkeit.nachweisfrist false = 6 ∧ Gefaehrlichkeit.nachweisfrist true = 3 ∧
    Gefaehrlichkeit.untersagungsgrund false true true = .abs2 := by
  decide

/-- Teil 4 (§ 1320 Abs 1 ABGB): Clemens ist Halter und kann die erforderliche Verwahrung nicht beweisen: er
    haftet. Mit Beweis entfiele die Haftung; Lena, die den Hund nicht gereizt hat, haftet nicht
    (kein Tatbestand). -/
theorem clemens_haftung :
    haftungTier ⟨true, false, true, false⟩ = .haftet ∧
    haftungTier ⟨true, false, true, true⟩ = .entfaellt ∧
    haftungTier ⟨true, false, false, false⟩ = .keinTatbestand := by
  decide

/-- Teil 5 (Variante Wien; der Rottweiler steht in der Verordnung, siehe das Beispiel danach): Der Hund ist ab sechs Monaten
    führscheinpflichtig; Aufnahme im August (Monat 8), jetzt Dezember (Monat 12): die Dreimonatsfrist (bis
    Monat 11) ist verfehlt. Maulkorb und Leine sind Pflicht; Mindeststrafen 100 Euro (Maulkorb) und 1 000
    Euro (ohne Hundeführschein), Höchststrafe je 20 000 Euro. Versicherungspflicht besteht für Hunde, die nach
    dem 1. Jänner 2006 geboren wurden. Die Hundeabgabe darf 2026 höchstens 72,67 Euro betragen, ab 2027
    (hundeführscheinpflichtiger Hund) höchstens 240 Euro. Mit Leine allein verletzt Clemens in beiden Ländern
    die Pflicht. -/
theorem clemens_wien :
    Hundefuehrschein.pflichtig true 8 false = true ∧
    Hundefuehrschein.halterFristEingehalten 8 8 12 none = some false ∧
    Hundefuehrschein.halterFristEingehalten 8 8 11 none = some true ∧
    Hundefuehrschein.pflicht .oeffentlich 8 .keine = (true, true) ∧
    Strafen.mindest .maulkorbFuehrscheinhund = 10000 ∧ Strafen.mindest .ohneHundefuehrschein = 100000 ∧
    Strafen.hoechst .ohneHundefuehrschein = 2000000 ∧
    Leinenpflicht.versicherungspflichtig 20260115 true = true ∧
    Hundeabgabe.hoechstbetrag .bis2026 1 true = 7267 ∧ Hundeabgabe.hoechstbetrag .ab2027 1 true = 24000 ∧
    Hundehaltung.listenhundVerstoss .wien false true = some true ∧
    Hundehaltung.listenhundVerstoss .niederoesterreich false true = some true := by
  decide

/-- Teil 5 im Kalender (Variante Wien): Der Rottweiler steht in der Verordnung (`WrTHG.Pflichthunde`). Rocco ist bei der Aufnahme am
    15. August 2026 schon sechs Monate alt (hier mit dem Geburtstag 15. Dezember 2025 gerechnet, acht Monate vor der Aufnahme), die Frist
    beginnt also mit der Aufnahme und endet am 15. November 2026; am 4. Dezember 2026 ist der Hundeführschein „erforderlich“. -/
example :
    WrTHG.Pflichthunde.nachVerordnung (.rein .rottweiler) = .ja ∧
    HundefuehrscheinFristen.halterFristEnde ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ = ⟨2026, 11, 15⟩ ∧
    HundefuehrscheinFristen.erforderlichAm ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ ⟨2026, 12, 4⟩ = some .ja := by
  decide +kernel

/-- Teil 6 (Variante Stachelhalsband): Ohne Verletzung verstößt Clemens nach § 5 Abs 2 Z 3 lit a TSchG und
    wird nach § 38 Abs 3 gestraft (bis 3 750 Euro). Verletzt das Halsband Rocco, gilt Abs 1 (bis 7 500 Euro, bei
    Wiederholung 15 000 Euro) und im schweren Fall nach Abs 2 mindestens 2 000 Euro. -/
theorem clemens_stachelhalsband :
    Tierquaelerei.sanktion { verhalten := .stachelhalsband } false false false
      = .geldstrafe { mindest := 0, hoechst := 375000 } ∧
    Tierquaelerei.sanktion { verhalten := .stachelhalsband, erfolg := true } false false false
      = .geldstrafe { mindest := 0, hoechst := 750000 } ∧
    Tierquaelerei.sanktion { verhalten := .stachelhalsband, erfolg := true } true true false
      = .geldstrafe { mindest := 200000, hoechst := 1500000 } := by
  decide

end AustrianLawLean.Faelle.RottweilerImOrtsbereich

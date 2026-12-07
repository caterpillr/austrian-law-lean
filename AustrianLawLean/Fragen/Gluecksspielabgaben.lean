import AustrianLawLean.GSpG.Abgabenschuld
import AustrianLawLean.GSpG.Gluecksspielabgabe
import AustrianLawLean.GSpG.Konzessionsabgabe
import AustrianLawLean.GSpG.Landesabgaben
import AustrianLawLean.GSpG.Spielbankabgabe
import AustrianLawLean.GebG.Wettgebuehr

/-!
# Fragen: Glücksspielabgaben und Wettgebühr

Beispielfragen an die Module `GSpG.Gluecksspielabgabe`, `GSpG.Abgabenschuld`, `GSpG.Konzessionsabgabe`, `GSpG.Spielbankabgabe`, `GSpG.Landesabgaben` und `GebG.Wettgebuehr` (AP 119). Die Antworten gelten im Modell (siehe Dateikopf der Module);
Stand: geltende Fassung vom 7. Dezember 2026. Die Zahlen in den Fragen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gluecksspielabgaben

open AustrianLawLean.GebG.Wettgebuehr in
/-- **Frage:** Ich habe im Mai 2026 in einem Wettbüro 100 Euro auf ein Fußballspiel gesetzt. Muss ich die Wettgebühr zahlen, und wie hoch ist sie?
    **Antwort:** Nein, die Wettgebühr schuldet das Wettbüro, das gewerbsmäßig Wetten abschließt (§ 28 Abs 3 GebG), nicht Sie als Wettende. Sie beträgt 5 vH vom Wetteinsatz (§ 33 TP 17 Abs 1 Z 1 GebG, ab 1. April 2025;
    bis 31. März 2025 waren es 2 vH), bei verschiedenen Einsätzen vom höheren. Bei 100 Euro Einsatz und 100 Euro Gegeneinsatz sind es 5 Euro. Voraussetzung: Die Wette unterliegt nicht dem Glücksspielgesetz (Sportwette),
    ein Mitwirkender ist Unternehmer im Sinn des § 2 Abs 2 GSpG und die Wette ist im Inland abgeschlossen oder wird vom Inland aus gespielt. Annahmen: Der Einsatz wurde im Mai 2026 bezahlt, die Wette ist keine Glücksspielwette. -/
theorem frage_wettgebuehr :
    monatsgebuehr (AustrianLawLean.GSpG.Gluecksspielabgabe.monat 2026 5)
      [{ sportwette with spiel := { sportwette.spiel with einsatzCent := 10000 }, gegeneinsatzCent := 10000 }] = 500 ∧
    schuldnerWette .wettkunde = false ∧ schuldnerWette .gewerbsmaessigAbschliessend = true := by
  decide

open AustrianLawLean.GSpG.Gluecksspielabgabe in
/-- **Frage:** Ein Wirt betreibt ohne Bewilligung einen Spielautomaten, in einem Monat sind 50 000 Euro eingeworfen und 38 000 Euro ausgezahlt worden (Umsatzsteuer 20 vH). Wie hoch ist die Glücksspielabgabe?
    **Antwort:** 3 000 Euro (§ 57 Abs 3 GSpG: 30 vH der um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen von 12 000 Euro, also von 10 000 Euro). Mit landesrechtlicher Bewilligung wären es nur 1 100 Euro
    (§ 57 Abs 4: 11 vH, ab 1. Jänner 2026; 10 vH davor). Die Abgabe schuldet bei fehlender Berechtigung neben dem Wirt auch der wirtschaftliche Eigentümer des Automaten (§ 59 Abs 2 GSpG), zur ungeteilten Hand.
    Das Gesetz regelt nicht, wie die Jahresbruttospieleinnahmen auf den Monat umzulegen sind; hier ist der Monat der Abrechnungszeitraum. -/
theorem frage_automat_ohne_bewilligung :
    ergebnis .ab2026 { art := .automatOderVltOhneBerechtigung, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 300000 ∧
    ergebnis .ab2026 { art := .bundesautomatenVlt, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 110000 ∧
    AustrianLawLean.GSpG.Abgabenschuld.schuldner .para57 false true .wirtschaftlicherEigentuemer = true := by
  decide

open AustrianLawLean.GSpG.Landesabgaben in
/-- **Frage:** Ein Automat mit landesrechtlicher Bewilligung (Bundesautomaten- und VLT-Abgabe 1 100 Euro im Monat) steht in Wien. Was kommt zusätzlich dazu?
    **Antwort:** Das Land erhebt einen Zuschlag von 150 vH der Stammabgabe, also 1 650 Euro; zusammen 2 750 Euro, das sind 27,5 vH der um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen von 10 000 Euro, noch
    unter den 30 vH eines Automaten ohne Bewilligung (§ 57 Abs 3 GSpG). Das FAG 2024 lässt höchstens 150 vH zu (§ 15 Abs 2). Wien, Burgenland, Kärnten, Steiermark, Tirol, Niederösterreich, Oberösterreich und Salzburg erheben 150 vH; für Vorarlberg
    fand das Modell kein Landesgesetz mit einem Zuschlag (nicht erschöpfend gesucht). -/
theorem frage_landeszuschlag :
    landeszuschlagCent .wien 110000 = some 165000 ∧ 110000 + 165000 = 275000 ∧ landeszuschlagCent .vorarlberg 110000 = none ∧
    (∀ f : AustrianLawLean.GSpG.Gluecksspielabgabe.Fassung, (100 + 150) * AustrianLawLean.GSpG.Gluecksspielabgabe.satzAbs4 f <
      100 * AustrianLawLean.GSpG.Gluecksspielabgabe.satzAbs3) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  exact gesamtlast_unter_abs3

open AustrianLawLean.GSpG.Konzessionsabgabe in
/-- **Frage:** Eine Lotterie bringt einem Konzessionär in einem Jahr 500 Millionen Euro Einsätze bei Lotto. Wie hoch ist die Konzessionsabgabe?
    **Antwort:** 101,5 Millionen Euro (§ 17 Abs 3 Z 1 GSpG: 18,5 vH für die ersten 400 Millionen Euro, das sind 74 Millionen Euro, und 27,5 vH für die weiteren 100 Millionen Euro, das sind 27,5 Millionen Euro). Maßgeblich ist die Summe des
    Kalenderjahres, nicht der einzelne Monat. Dazu trägt der Konzessionär nach dem Wortlaut des § 17 Abs 6 die Glücksspielabgabe nach § 57 (ob die Praxis sie anrechnet, ist im Modell offen). Bei elektronischen Lotterien tritt die
    Konzessionsabgabe von 45 vH an die Stelle der Glücksspielabgabe, die Last ist gleich. -/
theorem frage_konzessionsabgabe :
    lottoAbgabe (500 * 1000000 * 100) = 101500000 * 100 ∧
    gesamtlastElektronischeLotterie .ab2026 true 1000000000 800000000 = gesamtlastElektronischeLotterie .ab2026 false 1000000000 800000000 := by
  decide

open AustrianLawLean.GSpG.Gluecksspielabgabe AustrianLawLean.GSpG.Begriffe in
/-- **Frage:** Ein Gasthaus veranstaltet ein Kartenturnier mit 10 Euro Einsatz und 40 Spielern; zahlt es Glücksspielabgabe? Und bei einem Gewinnspiel mit 12 000 Euro Preisen?
    **Antwort:** Nein, beim Turnier nicht: Das Gasthausturnier ist eine Ausnahme aus dem Glücksspielmonopol (§ 4 Abs 6 GSpG) und nach § 57 Abs 6 Z 3 von der Glücksspielabgabe befreit; mit 11 Euro Einsatz wäre es das nicht mehr. Beim Gewinnspiel ohne Einsatz: ja, bei 12 000 Euro Gewinnen. Es
    unterliegt 5 vH der in Aussicht gestellten Gewinne (§ 58 Abs 3), also 600 Euro bei 12 000 Euro; bis 10 000 Euro Gewinne entfällt die Steuerpflicht, weil die Steuer 500 Euro im Kalenderjahr nicht überschreitet. Maßgeblich ist die gerundete
    Steuer (Lesart). -/
theorem frage_turnier_und_gewinnspiel :
    gegenstand kartenturnier.einordnung = .befreitAbs6Z3 ∧
    gegenstand (turnierMit 1100 40 40000).einordnung = .ausspielung ∧
    ergebnis .ab2026 { art := .gewinnspiel, inAussichtGestelltCent := 1200000 } 20 = .abgabe 60000 ∧
    ergebnis .ab2026 { art := .gewinnspiel, inAussichtGestelltCent := 1000000 } 20 = .bagatelle := by
  decide

end AustrianLawLean.Fragen.Gluecksspielabgaben

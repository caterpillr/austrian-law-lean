import AustrianLawLean.TirFischG.Lizenz
import AustrianLawLean.VGG.Frist
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.ABGB.Verjaehrung
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.UGB.GeschaefteAufbewahrung
import AustrianLawLean.UStG.Aufzeichnung
import AustrianLawLean.VerG.Aufbewahrung
import AustrianLawLean.StmkLBG.Ueberfuehrung
import AustrianLawLean.StmkLBG.Grab
import AustrianLawLean.GlBG.Bewerbung
import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.KAKuG.BlutUndMuttermilch
import AustrianLawLean.KAKuG.Krankengeschichte
import AustrianLawLean.KAKuG.OrganeUndAusland
import AustrianLawLean.GuKG.Pflichten
import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.MTDG.Pflichten
import AustrianLawLean.PsychG.Berufspflichten
import AustrianLawLean.PsychThG.Pflichten
import AustrianLawLean.ZivMediatG.Pflichten
import AustrianLawLean.RAO.Aktenaufbewahrung
import AustrianLawLean.FMedG.Aufzeichnungen
import AustrianLawLean.ZTG.Ausuebung
import AustrianLawLean.KFG.Fahrtschreiber
import AustrianLawLean.KFG.HistorischeFahrzeuge
import AustrianLawLean.KFG.TachoUndKilometerstand
import AustrianLawLean.ASchG.Arbeitnehmerpflichten
import AustrianLawLean.GSG.Anwender
import AustrianLawLean.HSchG.Hinweisgeber

/-!
# Aufbewahren und Löschen: die Zeilen der Übersichtsseite

Fassung: RIS, geltende Fassungen am 25. Dezember 2026. Die Wortlaute stehen in den jeweils importierten Modulen. Quelle: Rechtsinformationssystem
des Bundes (RIS), CC BY 4.0.

Jede Zeile der Seite „Wie lange müssen Sie Unterlagen aufheben?“, deren Dauer in Lean steht, ist ein Wert von `Zeile`. `jahre` (bei Fristen mit
Zusatz auch `monateDazu`) sind die Zahlen der Tabellen; zu jeder Zeile beweist ein Satz `zahl_…`, dass die Zahl zu den Fachfunktionen passt
(an der Grenze beidseitig, wo die Fachfunktion nur ‚noch aufbewahren?‘ beantwortet). Manche Zahlen sind eine Empfehlung und als `klug`
geführt: Dann beweist der Satz, woraus sie sich zusammensetzt. `art` sagt, ob das Gesetz verlangt aufzuheben (`pflicht`) oder ob es nur klug ist
(`klug`). `beispiel_…` sind die durchgerechneten Beispiele der Seite.

Ohne Lean-Rechnung stehen auf der Seite: der Kassenbon (§ 132a Abs 5 BAO), Mietvertrag und Kaution, Nachweise für die Pension (§ 247 ASVG),
Wertpapierkäufe (§ 93 Abs 4 EStG), kleine Vereine (§ 21 VerG), Zahnärzte (§ 19 ZÄG), Sanitäter (§ 5 SanG), die Abrechnungen nach dem
Mietrechtsgesetz (§ 19 Abs 1 Z 1 und 2 MRG), die Löschung nach der DSGVO und die Videoaufnahmen (§ 13 DSG).

## Rechtsprechung

Gelesen am 25. Dezember 2026 (RIS; EuGH-Urteile aus CELLAR). RS0018734 und RS0018787: Arbeiten an einem Haus sind Arbeiten an einer unbeweglichen
Sache.

* **OGH RS0018734** (`ECLI:AT:OGH0002:1974:RS0018734`): »Leistungen auf Grund eines Werkvertrages betreffen nur dann eine unbewegliche Sache, wenn entweder bereits der Vertragsgegenstand als unbewegliche Sache anzusehen ist (Bau eines Hauses usw), oder die Leistungen an einer unbeweglichen Sache vorgenommen werden«.
* **OGH 3 Ob 157/22t** (`ECLI:AT:OGH0002:2022:0030OB00157.22T.0929.000`, 29. 9. 2022): »verjähren Forderungen, die durch ein rechtskräftiges Urteil zugesprochen oder durch einen die Exekution begründenden Vergleich oder Vertrag anerkannt sind, auch dann gemäß den §§ 1478, 1479 ABGB erst nach 30 Jahren, wenn für sie sonst eine kürzere Verjährungsfrist gilt«. Künftig fällig werdende wiederkehrende Leistungen verjähren nach derselben Entscheidung in drei Jahren.
* **VwGH Ra 2023/04/0075** (`ECLI:AT:VWGH:2025:RA2023040075.L21`, 22. 10. 2025): »Eine Beschränkung des Art. 6 Abs. 1 lit. f DSGVO durch die §§ 12, 13 DSG kann darauf angesichts des eindeutigen Wortlauts dieser Bestimmung nicht gestützt werden«.
* **VwGH Ra 2023/04/0075** (`ECLI:AT:VWGH:2025:RA2023040075.L22`): »Die Zulässigkeit der nationalen gesonderten Bestimmungen (§§ 12 und 13 DSG) betreffend (nach Art. 6 Abs. 1 lit. f DSGVO zu prüfende) Videoüberwachungen kann nicht auf die in den Erläuterungen (AB 1761 BlgNR 25. GP) angesprochenen Bestimmungen der DSGVO gestützt werden«.
* **EuGH C-212/13** (Ryneš, zur Richtlinie 95/46): Eine Hauskamera, die auch den öffentlichen Raum filmt, ist keine ausschließlich persönliche oder familiäre Tätigkeit.
* **EuGH C-307/22** (FT): Die erste Kopie der eigenen Daten ist auch dann unentgeltlich, wenn der Antrag einen anderen Zweck hat.

## Befunde

* **Befund:** Eine gewöhnliche Rechnung vom 10. März 2026 darf ab 1. Jänner 2034 weg, wenn kein Verfahren läuft (`beispiel_rechnung`).
* **Befund:** Für die Arbeitnehmerveranlagung rät die Seite sieben Jahre; fünf davon sind die Verjährung, der Rest sind Verlängerungen durch
  Schritte des Finanzamts (`zahl_verjaehrung`).

## Nicht modelliert

* Verlängerungen durch Verfahren (§ 132 Abs 1 BAO, § 212 Abs 1 UGB), nur in den Fachmodulen.
* Längere Fristen aus anderen Gesetzen, Vereinbarungen oder Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zeilen der Übersichtsseite Aufbewahren und Löschen | `zahl_steuer`, `zahl_gewaehrleistung`, `zahl_verjaehrung`, `zahl_gesundheit`, `zahl_hinweisdaten`, `beispiel_rechnung`

namespace AustrianLawLean.Aufbewahrung.Uebersicht

open AustrianLawLean
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Die Zeilen der Tabellen mit einer Zahl in Lean, in der Reihenfolge der Seite. -/
inductive Zeile
  | ware
  | hauskauf
  | arbeitenAmHaus
  | privatkauf
  | urteil
  | zahlung
  | arbeitsentgelt
  | miete
  | schaden
  | veranlagung
  | buecher
  | unternehmensunterlagen
  | kassenbeleg
  | grundstueck
  | lohnkonto
  | arbeitszeit
  | urlaub
  | vereinGross
  | thanatopraxie
  | graeberverzeichnis
  | fanglizenzKopie
  | betriebskosten
  | bewerbung
  | fahrtschreiber
  | oldtimer
  | fahrtschreiberPruefung
  | arbeitsunfall
  | hinweisdaten
  | arzt
  | spital
  | pflege
  | hebamme
  | medizinischTechnisch
  | psychologie
  | psychotherapie
  | rechtsanwalt
  | ziviltechniker
  | mediator
  | fortpflanzung
  | organspende
  | blutdepot
  | gewebe
  deriving DecidableEq, Repr

/-- Gesetzliche Pflicht zum Aufbewahren oder nur klug. -/
inductive Art
  | pflicht
  | klug
  deriving DecidableEq, Repr

/-- Die Jahre der Tabellen (bei `bewerbung` die Monate, siehe `monateDazu`). -/
def jahre : Zeile → Nat
  | .fanglizenzKopie => 2
  | .ware => 2
  | .hauskauf => 3
  | .arbeitenAmHaus => 3
  | .privatkauf => 2
  | .urteil => 30
  | .zahlung => 3
  | .arbeitsentgelt => 3
  | .miete => 3
  | .schaden => 3
  | .veranlagung => 7
  | .buecher => 7
  | .unternehmensunterlagen => 7
  | .kassenbeleg => 7
  | .grundstueck => 22
  | .lohnkonto => 7
  | .arbeitszeit => 7
  | .urlaub => 7
  | .vereinGross => 7
  | .thanatopraxie => 10
  | .graeberverzeichnis => 30
  | .betriebskosten => 7
  | .bewerbung => 0
  | .fahrtschreiber => 2
  | .oldtimer => 3
  | .fahrtschreiberPruefung => 5
  | .arbeitsunfall => 5
  | .hinweisdaten => 5
  | .arzt => 10
  | .spital => 30
  | .pflege => 10
  | .hebamme => 10
  | .medizinischTechnisch => 10
  | .psychologie => 10
  | .psychotherapie => 10
  | .rechtsanwalt => 5
  | .ziviltechniker => 30
  | .mediator => 7
  | .fortpflanzung => 30
  | .organspende => 30
  | .blutdepot => 30
  | .gewebe => 30

/-- Monate, die nach den Jahren noch dazukommen (bei `bewerbung` die ganze empfohlene Dauer: die Klagefrist und ein Monat). -/
def monateDazu : Zeile → Nat
  | .ware | .hauskauf | .arbeitenAmHaus | .privatkauf => 3
  | .bewerbung => 7
  | _ => 0

/-- Höchstfrist der Zeile in Jahren, `none`: die Seite nennt keine. -/
def hoechstens : Zeile → Option Nat
  | .schaden => some 30
  | _ => none

/-- Was die Zeile verlangt. -/
def art : Zeile → Art
  | .ware | .hauskauf | .arbeitenAmHaus | .privatkauf | .urteil | .zahlung | .arbeitsentgelt | .miete | .schaden | .veranlagung => .klug
  | .arbeitszeit | .urlaub | .bewerbung => .klug
  | _ => .pflicht

/-- Der Tag nach `d`. -/
def tagDanach (d : Datum) : Datum := Datum.ofTag (d.toTag + 1)

/-- Der Tag nach dem 31. Dezember ist der 1. Jänner. -/
theorem tag_danach_beispiel : tagDanach ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ := by
  decide +kernel

/-- Welche Zeilen Pflicht und welche nur klug sind, und wo die Monate null sind (Bewerbung: nur Monate). -/
theorem art_und_monate :
    [Zeile.ware, .hauskauf, .arbeitenAmHaus, .privatkauf, .urteil, .zahlung, .arbeitsentgelt, .miete, .schaden, .veranlagung, .arbeitszeit, .urlaub,
      .bewerbung].all (fun z => art z == .klug) = true ∧
    [Zeile.buecher, .unternehmensunterlagen, .kassenbeleg, .grundstueck, .lohnkonto, .vereinGross, .betriebskosten, .fahrtschreiber, .oldtimer, .fahrtschreiberPruefung, .arbeitsunfall, .arzt, .spital, .pflege,
      .hebamme, .medizinischTechnisch, .psychologie, .psychotherapie, .rechtsanwalt, .ziviltechniker, .mediator, .fortpflanzung, .organspende, .blutdepot, .gewebe].all
      (fun z => art z == .pflicht && monateDazu z == 0) = true ∧
    [Zeile.urteil, .zahlung, .arbeitsentgelt, .miete, .schaden, .veranlagung].all (fun z => monateDazu z == 0) = true ∧
    jahre .bewerbung = 0 := by
  decide

/-- § 132 BAO und § 212 UGB: sieben Jahre vom Schluss des Kalenderjahres; § 18 Abs 10 UStG: 22 Jahre. -/
theorem zahl_steuer :
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBuch 2026) = some (2026 + jahre .buecher) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.ugbBrief 2026) = some (2026 + jahre .unternehmensunterlagen) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBeleg 2026) = some (2026 + jahre .kassenbeleg) ∧
    UStG.Aufzeichnung.aufbewahrungsjahre .grundstuecke = some (jahre .grundstueck) ∧
    VerG.Aufbewahrung.aufbewahrungsjahre (VerG.Aufbewahrung.grosserVerein 100000001 0 100000001 0) = some (jahre .vereinGross) := by
  decide

/-- Lohnkonto, Arbeitszeit, Urlaub und Betriebskosten folgen der Belegregel des § 132 BAO. Bei Arbeitszeit und Urlaub ist das eine Empfehlung
    (`art`), weil das Fachgesetz keine Dauer in dieser Höhe nennt. -/
theorem zahl_beleg (z : Zeile) (h : z = .lohnkonto ∨ z = .arbeitszeit ∨ z = .urlaub ∨ z = .betriebskosten) :
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBeleg 2026) = some (2026 + jahre z) := by
  rcases h with rfl | rfl | rfl | rfl <;> decide

/-- §§ 10, 28 VGG und § 933 ABGB: Gewährleistungsfrist und drei Monate Verjährung. -/
theorem zahl_gewaehrleistung :
    VGG.Frist.fristMonate .ab1Oktober2026 false 0 = 12 * jahre .ware ∧
    VGG.Frist.verjaehrungEnde ⟨2026, 4, 10⟩ (12 * jahre .ware) =
      Grundlagen.Fristende.Regel.zivilrecht.ende Grundlagen.Fristende.argKalender
        (Datum.plusMonate (VGG.Frist.fristEnde ⟨2026, 4, 10⟩ (12 * jahre .ware)) (monateDazu .ware)).toTag ∧
    ABGB.VerjaehrungHemmung.Sache.jahre .unbeweglich = jahre .hauskauf ∧
    ABGB.VerjaehrungHemmung.Sache.jahre .unbeweglich = jahre .arbeitenAmHaus ∧
    ABGB.VerjaehrungHemmung.Sache.jahre .beweglich = jahre .privatkauf ∧
    ABGB.VerjaehrungHemmung.verjaehrungEnde .unbeweglich ⟨2026, 4, 10⟩ =
      (Datum.plusMonate (Datum.plusJahre ⟨2026, 4, 10⟩ (jahre .hauskauf)) (monateDazu .hauskauf)).toTag ∧
    ABGB.VerjaehrungHemmung.verjaehrungEnde .beweglich ⟨2026, 4, 10⟩ =
      (Datum.plusMonate (Datum.plusJahre ⟨2026, 4, 10⟩ (jahre .privatkauf)) (monateDazu .privatkauf)).toTag := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- §§ 1478, 1486, 1489 ABGB und §§ 207 bis 209 BAO. § 1486 Z 1 bis 7 (auch Miete und Arbeitsentgelt) ist eine Fristart (`geschaeftlicheForderung`).
    Veranlagung 2026: Nach dem Bescheid von 2027 reicht die Frist bis Ende 2032, mit einer weiteren Amtshandlung 2032 bis Ende 2033. Das sind die
    sieben Jahre der Seite. -/
theorem zahl_verjaehrung :
    ABGB.Verjaehrung.Frist.jahre .dreissig = jahre .urteil ∧
    ABGB.Verjaehrung.Frist.jahre .geschaeftlicheForderung = jahre .zahlung ∧
    ABGB.Verjaehrung.Frist.jahre .geschaeftlicheForderung = jahre .arbeitsentgelt ∧
    ABGB.Verjaehrung.Frist.jahre .geschaeftlicheForderung = jahre .miete ∧
    ABGB.Verjaehrung.Frist.jahre .schadenersatz = jahre .schaden ∧
    some (ABGB.Verjaehrung.Frist.jahre .dreissig) = hoechstens .schaden ∧
    BAO.Verjaehrung.endeJahr 2026 (BAO.Verjaehrung.verjaehrungsfrist .sonstige false) [2027] = 2032 ∧
    BAO.Verjaehrung.endeJahr 2026 (BAO.Verjaehrung.verjaehrungsfrist .sonstige false) [2027, 2032] = 2026 + jahre .veranlagung := by
  decide

/-- §§ 20 und 38 Abs 3 StLBG (Steiermark): zehn Jahre für das Protokoll über die Thanatopraxie, dreißig für das Gräberverzeichnis. -/
theorem zahl_stmk_bestattung :
    StmkLBG.Ueberfuehrung.thanatopraxieProtokollAufzubewahren ⟨2026, 3, 1⟩ (Datum.plusJahre ⟨2026, 3, 1⟩ (jahre .thanatopraxie)) = some true ∧
    StmkLBG.Ueberfuehrung.thanatopraxieProtokollAufzubewahren ⟨2026, 3, 1⟩ (tagDanach (Datum.plusJahre ⟨2026, 3, 1⟩ (jahre .thanatopraxie))) = some false ∧
    StmkLBG.Grab.verwahrungEndet (Datum.plusJahre ⟨2027, 1, 4⟩ (jahre .graeberverzeichnis)) ⟨2027, 1, 4⟩ false = some .nein ∧
    StmkLBG.Grab.verwahrungEndet (tagDanach (Datum.plusJahre ⟨2027, 1, 4⟩ (jahre .graeberverzeichnis))) ⟨2027, 1, 4⟩ false = some .ja := by
  decide +kernel

/-- **Befund (Gesundheit und Berufe):** An jeder Grenze gilt die Zahl der Tabelle: am letzten Tag noch aufbewahren, am nächsten nicht mehr
    (bei den Mindestfristen der Hebamme: nicht mehr sicher). -/
theorem zahl_gesundheit :
    AerzteG.Dokumentation.aufbewahrungMindestJahre = jahre .arzt ∧
    KAKuG.Krankengeschichte.fristZulaessig .krankengeschichte (jahre .spital) = true ∧
    KAKuG.Krankengeschichte.fristZulaessig .krankengeschichte (jahre .spital - 1) = false ∧
    GuKG.Pflichten.aufbewahrungJahre true = some (jahre .pflege) ∧
    HebG.Pflichten.aufbewahrungspflicht true ⟨2016, 5, 4⟩ (Datum.plusJahre ⟨2016, 5, 4⟩ (jahre .hebamme)) = some true ∧
    HebG.Pflichten.aufbewahrungspflicht true ⟨2016, 5, 4⟩ (tagDanach (Datum.plusJahre ⟨2016, 5, 4⟩ (jahre .hebamme))) = none ∧
    MTDG.Pflichten.aufbewahren true ⟨2025, 3, 1⟩ (Datum.plusJahre ⟨2025, 3, 1⟩ (jahre .medizinischTechnisch)) = some true ∧
    MTDG.Pflichten.aufbewahren true ⟨2025, 3, 1⟩ (tagDanach (Datum.plusJahre ⟨2025, 3, 1⟩ (jahre .medizinischTechnisch))) = some false ∧
    PsychG.Berufspflichten.aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ (Datum.plusJahre ⟨2016, 3, 1⟩ (jahre .psychologie)) = .ja ∧
    PsychG.Berufspflichten.aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ (tagDanach (Datum.plusJahre ⟨2016, 3, 1⟩ (jahre .psychologie))) = .nein ∧
    PsychThG.Pflichten.aufbewahren ⟨2025, 6, 30⟩ (Datum.plusJahre ⟨2025, 6, 30⟩ (jahre .psychotherapie)) = some true ∧
    PsychThG.Pflichten.aufbewahren ⟨2025, 6, 30⟩ (tagDanach (Datum.plusJahre ⟨2025, 6, 30⟩ (jahre .psychotherapie))) = some false ∧
    RAO.Aktenaufbewahrung.pflichtBesteht ⟨2026, 3, 10⟩ (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .rechtsanwalt)) = true ∧
    RAO.Aktenaufbewahrung.pflichtBesteht ⟨2026, 3, 10⟩ (tagDanach (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .rechtsanwalt))) = false ∧
    ZivMediatG.Pflichten.aufbewahrungsEnde ⟨2026, 3, 10⟩ = Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .mediator) := by
  decide +kernel

/-- § 103 Abs 4 KFG: Schaublätter und Daten des Fahrtschreibers zwei Jahre ab der letzten Eintragung. -/
theorem zahl_fahrtschreiber :
    KFG.Fahrtschreiber.aufbewahrenBis ⟨2026, 3, 10⟩ = Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .fahrtschreiber) := by
  decide +kernel

/-- § 34 Abs 4 KFG: Fahrtenbuch für den Oldtimer drei Jahre ab der letzten Eintragung. § 24 Abs 5b KFG: Prüfnachweise der Werkstatt zum Fahrtschreiber fünf Jahre, für Prüfungen ab 1. Dezember 2026. -/
theorem zahl_oldtimer_pruefnachweis :
    KFG.HistorischeFahrzeuge.aufbewahrenBis ⟨2026, 3, 10⟩ = Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .oldtimer) ∧
    KFG.TachoUndKilometerstand.pruefnachweisBis ⟨2026, 12, 10⟩ = some (Datum.plusJahre ⟨2026, 12, 10⟩ (jahre .fahrtschreiberPruefung)) := by
  decide +kernel

/-- § 16 Abs 2 ASchG: Aufzeichnungen über Arbeitsunfälle mindestens fünf Jahre. -/
theorem zahl_arbeitsunfall :
    ASchG.Arbeitnehmerpflichten.nochAufheben ⟨2026, 3, 10⟩ (Datum.ofTag ((Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .arbeitsunfall)).toTag - 1)) = some .ja ∧
    ASchG.Arbeitnehmerpflichten.nochAufheben ⟨2026, 3, 10⟩ (tagDanach (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .arbeitsunfall))) = some .nein := by
  decide +kernel

/-- § 8 Abs 11 HSchG: Daten aus Hinweisen fünf Jahre ab der letzten Verarbeitung, länger nur für schon eingeleitete Verfahren. -/
theorem zahl_hinweisdaten :
    HSchG.Hinweisgeber.aufbewahrungPflicht ⟨2026, 3, 10⟩ (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .hinweisdaten)) false = true ∧
    HSchG.Hinweisgeber.aufbewahrungPflicht ⟨2026, 3, 10⟩ (tagDanach (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .hinweisdaten))) false = false := by
  decide +kernel

/-- §§ 3e und 3f KAKuG: Unterlagen über den Weg eines gespendeten Organs mindestens 30 Jahre. Wann die Zeit beginnt und ob sie danach weg dürfen, sagt das Gesetz nicht. -/
theorem zahl_organspende :
    KAKuG.OrganeUndAusland.nochAufheben ⟨2026, 3, 10⟩ (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .organspende)) = .ja ∧
    KAKuG.OrganeUndAusland.nochAufheben ⟨2026, 3, 10⟩ (tagDanach (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .organspende))) = .offen := by
  decide +kernel

/-- § 8f Abs 3 KAKuG: Unterlagen des Blutdepots mindestens 30 Jahre. Wann die Zeit beginnt und ob sie danach weg dürfen, sagt das Gesetz nicht. -/
theorem zahl_blutdepot :
    KAKuG.BlutUndMuttermilch.blutunterlagenAufheben ⟨2026, 3, 10⟩ (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .blutdepot)) = .ja ∧
    KAKuG.BlutUndMuttermilch.blutunterlagenAufheben ⟨2026, 3, 10⟩ (tagDanach (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .blutdepot))) = .offen := by
  decide +kernel

/-- § 15 Abs 1 ZTG: öffentliche Urkunden mindestens 30 Jahre. Ab wann, sagt der Satz nicht; das Modell rechnet ab der
    Ausfertigung. -/
theorem zahl_ziviltechniker :
    ZTG.Ausuebung.pflichtAbgelaufen ⟨2026, 3, 10⟩ (Datum.ofTag ((Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .ziviltechniker)).toTag - 1)) none
      = .nein ∧
    ZTG.Ausuebung.pflichtAbgelaufen ⟨2026, 3, 10⟩ (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .ziviltechniker)) none = .offen := by
  decide +kernel

/-- § 32 Abs 1 GSG: dreißig Jahre ab der Verwendung (Lesart zum Beginn). -/
theorem zahl_gewebe :
    GSG.Anwender.aufzubewahren ⟨2020, 6, 30⟩ (Datum.plusJahre ⟨2020, 6, 30⟩ (jahre .gewebe)) = some true ∧
    GSG.Anwender.aufzubewahren ⟨2020, 6, 30⟩ (tagDanach (Datum.plusJahre ⟨2020, 6, 30⟩ (jahre .gewebe))) = some false := by
  decide +kernel

/-- **Befund (Fortpflanzung, Bewerbung):** dieselbe Probe an den Grenzen; die sieben Monate der Seite sind die Klagefrist und ein Monat Puffer. -/
theorem zahl_weitere :
    FMedG.Aufzeichnungen.pflichtAm .behandlung ⟨2000, 3, 1⟩ (Datum.plusJahre ⟨2000, 3, 1⟩ (jahre .fortpflanzung)) false = .aufbewahren ∧
    FMedG.Aufzeichnungen.pflichtAm .behandlung ⟨2000, 3, 1⟩ (tagDanach (Datum.plusJahre ⟨2000, 3, 1⟩ (jahre .fortpflanzung))) false ≠ .aufbewahren ∧
    GlBG.Bewerbung.klagefristMonate + 1 = monateDazu .bewerbung := by
  decide +kernel

/-- **Beispiel der Seite:** Rechnung vom 10. März 2026, Belege eines Unternehmens: bis Ende 2033 aufheben, ab 1. Jänner 2034 weg (kein Verfahren
    läuft). -/
theorem beispiel_rechnung :
    BAO.AufzeichnungenUndKasse.status [.baoBeleg 2026] 2033 ⟨.nein, .nein⟩ = .aufbewahren ∧
    BAO.AufzeichnungenUndKasse.status [.baoBeleg 2026] 2034 ⟨.nein, .nein⟩ = .gepruefteFristenAbgelaufen ∧
    UGB.GeschaefteAufbewahrung.fristende ⟨2026, 12, 25⟩ (.beleg (some 2026)) = some ⟨2033, 12, 31⟩ := by
  decide

/-- **Beispiel der Seite:** Gerät, geliefert am 10. April 2026: Rechnung bis 10. Juli 2028 aufheben (Gewährleistung und Verjährung). Handwerker-
    Rechnung, die am 12. März 2026 fällig wurde: bis 12. März 2029 den Zahlungsnachweis. -/
theorem beispiel_privat :
    VGG.Frist.verjaehrungEnde ⟨2026, 4, 10⟩ (12 * jahre .ware) = .am (tagNr 2028 7 10) ∧
    ABGB.Verjaehrung.endeNach (jahre .zahlung) ⟨2026, 3, 12⟩ = tagNr 2029 3 12 := by
  decide +kernel

/-- **Beispiel der Seite:** Ärztliche Behandlung bis 10. März 2026 (Beginn als Lesart): mindestens bis 10. März 2036. -/
theorem beispiel_arzt : AerzteG.Dokumentation.fristende ⟨2026, 3, 10⟩ = ⟨2036, 3, 10⟩ := by
  decide

/-- § 30 Abs 5 Tiroler Fischereigesetz 2020: Kopien der Fanglizenzen zumindest zwei Jahre; am Jahrestag offen. -/
theorem frist_fanglizenz_kopie :
    TirFischG.aufbewahrungspflicht ⟨2026, 5, 4⟩ (Datum.plusJahre ⟨2026, 5, 4⟩ (jahre .fanglizenzKopie)) = .offen ∧
    TirFischG.aufbewahrungspflicht ⟨2026, 5, 4⟩ (tagDanach (Datum.plusJahre ⟨2026, 5, 4⟩ (jahre .fanglizenzKopie))) = .nein := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.Uebersicht

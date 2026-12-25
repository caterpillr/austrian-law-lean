import AustrianLawLean.VGG.Frist
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.ABGB.Verjaehrung
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.UGB.GeschaefteAufbewahrung
import AustrianLawLean.UStG.Aufzeichnung
import AustrianLawLean.UrlG.Verjaehrung
import AustrianLawLean.VerG.Aufbewahrung
import AustrianLawLean.GlBG.Bewerbung
import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.KAKuG.Krankengeschichte
import AustrianLawLean.GuKG.Pflichten
import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.MTDG.Pflichten
import AustrianLawLean.PsychG.Berufspflichten
import AustrianLawLean.PsychThG.Pflichten
import AustrianLawLean.ZivMediatG.Pflichten
import AustrianLawLean.NO.Aktenverwahrung
import AustrianLawLean.FMedG.Aufzeichnungen
import AustrianLawLean.BSG.Dokumentation
import AustrianLawLean.WAG.Aufzeichnung
import AustrianLawLean.GewO.Aufbewahrung365y
import AustrianLawLean.FMGwG.Sorgfaltspflichten

/-!
# Aufbewahren und Löschen: die Zeilen der Übersichtsseite

Fassung: RIS, geltende Fassungen am 25. Dezember 2026. Die Wortlaute stehen in den jeweils importierten Modulen. Quelle: Rechtsinformationssystem
des Bundes (RIS), CC BY 4.0.

Jede Zeile der Seite „Wie lange muss ich Unterlagen aufheben?“, deren Dauer in Lean steht, ist ein Wert von `Zeile`. `jahre` (bei Fristen mit
Zusatz auch `monateDazu`) sind die Zahlen der Tabellen; zu jeder Zeile beweist ein Satz `zahl_…`, dass die Zahl das Ergebnis der Fachfunktion
ist (an der Grenze beidseitig, wo die Fachfunktion nur ‚noch aufbewahren?‘ beantwortet). `art` sagt, ob das Gesetz verlangt aufzuheben (`pflicht`)
oder ob es nur klug ist (`klug`). `beispiel_…` sind die durchgerechneten Beispiele der Seite.

Ohne Lean-Rechnung stehen auf der Seite: der Kassenbon (§ 132a Abs 5 BAO), die Abrechnungen nach dem Mietrechtsgesetz (§ 19 Abs 1 Z 2), die
Löschung nach der DSGVO und die Videoaufnahmen (§ 13 DSG, VwGH Ra 2023/04/0075).

## Rechtsprechung

Gelesen am 25. Dezember 2026 (RIS VwGH, Rechtssätze zu ‚DSG §13‘): zu §§ 12, 13 DSG (Videoüberwachung), in der Seite erwähnt:

* **VwGH Ra 2023/04/0075** (`ECLI:AT:VWGH:2025:RA2023040075.L21`, 22. 10. 2025): »Eine Beschränkung des Art. 6 Abs. 1 lit. f DSGVO durch die §§ 12, 13 DSG kann darauf angesichts des eindeutigen Wortlauts dieser Bestimmung nicht gestützt werden«.

## Befunde

* Sieben Jahre zum Jahresende: Eine Rechnung vom 10. März 2026 darf ab 1. Jänner 2034 weg, wenn kein Verfahren läuft (`beispiel_rechnung`).
* Arbeitszeit- und Urlaubsaufzeichnungen und die Rechnung eines kleinen Vereins haben in den Fachgesetzen keine eigene Dauer; die Seite empfiehlt dort eine (`art`).

## Nicht modelliert

* Verlängerungen durch Verfahren (§ 132 Abs 1 BAO, § 212 Abs 1 UGB), nur in den Fachmodulen.
* Längere Fristen aus anderen Gesetzen, Vereinbarungen oder Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zeilen der Übersichtsseite Aufbewahren und Löschen | `zahl_steuer`, `zahl_gewaehrleistung`, `zahl_verjaehrung`, `zahl_gesundheit`, `beispiel_rechnung`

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
  | betriebskosten
  | bewerbung
  | arzt
  | spital
  | pflege
  | hebamme
  | medizinischTechnisch
  | psychologie
  | psychotherapie
  | mediator
  | notar
  | fortpflanzung
  | blutspende
  | wertpapier
  | geldwaescheGewerbe
  | geldwaescheBank
  deriving DecidableEq, Repr

/-- Gesetzliche Pflicht zum Aufbewahren oder nur klug. -/
inductive Art
  | pflicht
  | klug
  deriving DecidableEq, Repr

/-- Die Jahre der Tabellen (bei `bewerbung` die Monate, siehe `monateDazu`). -/
def jahre : Zeile → Nat
  | .ware => 2
  | .hauskauf => 3
  | .arbeitenAmHaus => 3
  | .privatkauf => 2
  | .zahlung => 3
  | .arbeitsentgelt => 3
  | .miete => 3
  | .schaden => 3
  | .veranlagung => 5
  | .buecher => 7
  | .unternehmensunterlagen => 7
  | .kassenbeleg => 7
  | .grundstueck => 22
  | .lohnkonto => 7
  | .arbeitszeit => 7
  | .urlaub => 2
  | .vereinGross => 7
  | .betriebskosten => 7
  | .bewerbung => 0
  | .arzt => 10
  | .spital => 30
  | .pflege => 10
  | .hebamme => 10
  | .medizinischTechnisch => 10
  | .psychologie => 10
  | .psychotherapie => 10
  | .mediator => 7
  | .notar => 10
  | .fortpflanzung => 30
  | .blutspende => 15
  | .wertpapier => 5
  | .geldwaescheGewerbe => 5
  | .geldwaescheBank => 10

/-- Monate, die nach den Jahren noch dazukommen (bei `bewerbung` die ganze Frist). -/
def monateDazu : Zeile → Nat
  | .ware | .hauskauf | .arbeitenAmHaus | .privatkauf => 3
  | .bewerbung => 6
  | _ => 0

/-- Höchstfrist der Zeile in Jahren, `none`: die Seite nennt keine. -/
def hoechstens : Zeile → Option Nat
  | .schaden => some 30
  | .veranlagung => some 10
  | _ => none

/-- Was die Zeile verlangt. -/
def art : Zeile → Art
  | .ware | .hauskauf | .arbeitenAmHaus | .privatkauf | .zahlung | .arbeitsentgelt | .miete | .schaden | .veranlagung => .klug
  | .arbeitszeit | .urlaub | .bewerbung => .klug
  | _ => .pflicht

/-- § 132 BAO und § 212 UGB: sieben Jahre vom Schluss des Kalenderjahres; § 18 Abs 10 UStG: 22 Jahre. -/
theorem zahl_steuer :
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBuch 2026) = some (2026 + jahre .buecher) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.ugbBrief 2026) = some (2026 + jahre .unternehmensunterlagen) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBeleg 2026) = some (2026 + jahre .kassenbeleg) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBuch 2026) = some (2026 + jahre .lohnkonto) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBeleg 2026) = some (2026 + jahre .arbeitszeit) ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.baoBeleg 2026) = some (2026 + jahre .betriebskosten) ∧
    UStG.Aufzeichnung.aufbewahrungsjahre .grundstuecke = some (jahre .grundstueck) ∧
    VerG.Aufbewahrung.aufbewahrungsjahre (VerG.Aufbewahrung.grosserVerein 100000001 0 100000001 0) = some (jahre .vereinGross) := by
  decide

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

/-- §§ 1478, 1486, 1489 ABGB, §§ 207, 209 BAO und § 4 UrlG. -/
theorem zahl_verjaehrung (d : Datum) :
    ABGB.Verjaehrung.Frist.jahre .geschaeftlicheForderung = jahre .zahlung ∧
    ABGB.Verjaehrung.Frist.jahre .geschaeftlicheForderung = jahre .arbeitsentgelt ∧
    ABGB.Verjaehrung.Frist.jahre .geschaeftlicheForderung = jahre .miete ∧
    ABGB.Verjaehrung.Frist.jahre .schadenersatz = jahre .schaden ∧
    some (ABGB.Verjaehrung.Frist.jahre .dreissig) = hoechstens .schaden ∧
    BAO.Verjaehrung.verjaehrungsfrist .sonstige false = jahre .veranlagung ∧
    some (BAO.Verjaehrung.verjaehrungsfrist .sonstige true) = hoechstens .veranlagung ∧
    UrlG.Verjaehrung.letzterTagMonate d 0 = d.plusMonate (12 * jahre .urlaub) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Befund (Gesundheit und Berufe):** An jeder Grenze gilt die Zahl der Tabelle: am letzten Tag noch aufbewahren, am nächsten nicht mehr
    (bei den Mindestfristen der Hebamme: nicht mehr sicher). -/
theorem zahl_gesundheit :
    AerzteG.Dokumentation.aufbewahrungMindestJahre = jahre .arzt ∧
    KAKuG.Krankengeschichte.fristZulaessig .krankengeschichte (jahre .spital) = true ∧
    KAKuG.Krankengeschichte.fristZulaessig .krankengeschichte (jahre .spital - 1) = false ∧
    GuKG.Pflichten.aufbewahrungJahre true = some (jahre .pflege) ∧
    HebG.Pflichten.aufbewahrungspflicht true ⟨2016, 5, 4⟩ (Datum.plusJahre ⟨2016, 5, 4⟩ (jahre .hebamme)) = some true ∧
    HebG.Pflichten.aufbewahrungspflicht true ⟨2016, 5, 4⟩ ⟨2026, 5, 5⟩ = none ∧
    MTDG.Pflichten.aufbewahren true ⟨2025, 3, 1⟩ (Datum.plusJahre ⟨2025, 3, 1⟩ (jahre .medizinischTechnisch)) = some true ∧
    MTDG.Pflichten.aufbewahren true ⟨2025, 3, 1⟩ ⟨2035, 3, 2⟩ = some false ∧
    PsychG.Berufspflichten.aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ (Datum.plusJahre ⟨2016, 3, 1⟩ (jahre .psychologie)) = .ja ∧
    PsychG.Berufspflichten.aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = .nein ∧
    PsychThG.Pflichten.aufbewahren ⟨2025, 6, 30⟩ (Datum.plusJahre ⟨2025, 6, 30⟩ (jahre .psychotherapie)) = some true ∧
    PsychThG.Pflichten.aufbewahren ⟨2025, 6, 30⟩ ⟨2035, 7, 1⟩ = some false ∧
    ZivMediatG.Pflichten.aufbewahrungsEnde ⟨2026, 3, 10⟩ = Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .mediator) := by
  decide +kernel

/-- **Befund (Notar, Fortpflanzung, Blut, Banken, Geldwäsche, Bewerbung):** dieselbe Probe an den Grenzen. -/
theorem zahl_weitere :
    NO.Aktenverwahrung.vernichtbar110a (Datum.plusJahre ⟨2015, 3, 10⟩ (jahre .notar)) NO.Aktenverwahrung.gespeichert2015 = some .ausgeschlossen ∧
    NO.Aktenverwahrung.vernichtbar110a ⟨2025, 3, 11⟩ NO.Aktenverwahrung.gespeichert2015 = some .besteht ∧
    FMedG.Aufzeichnungen.pflichtAm .behandlung ⟨2000, 3, 1⟩ (Datum.plusJahre ⟨2000, 3, 1⟩ (jahre .fortpflanzung)) false = .aufbewahren ∧
    FMedG.Aufzeichnungen.pflichtAm .behandlung ⟨2000, 3, 1⟩ ⟨2030, 3, 2⟩ false ≠ .aufbewahren ∧
    BSG.Dokumentation.jahre false = jahre .blutspende ∧
    WAG.Aufzeichnung.aufbewahrung none = .jahre (jahre .wertpapier) ∧
    GewO.Aufbewahrung365y.umgang (Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .geldwaescheGewerbe))
      { art := .identifizierung, fristbeginn := ⟨2026, 3, 10⟩, laengerePflicht := false } = some .aufbewahren ∧
    GewO.Aufbewahrung365y.umgang ⟨2031, 3, 11⟩
      { art := .identifizierung, fristbeginn := ⟨2026, 3, 10⟩, laengerePflicht := false } = some .loeschen ∧
    FMGwG.Sorgfaltspflichten.aufbewahrungBis ⟨2026, 3, 10⟩ = Datum.plusJahre ⟨2026, 3, 10⟩ (jahre .geldwaescheBank) ∧
    FMGwG.Sorgfaltspflichten.datenlage ⟨2026, 3, 10⟩ ⟨2036, 3, 11⟩ false = .loeschen ∧
    GlBG.Bewerbung.klagefristMonate = monateDazu .bewerbung := by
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

end AustrianLawLean.Aufbewahrung.Uebersicht

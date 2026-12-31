import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Auszahlung104
import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.ASGG.Sozialurteil89
import AustrianLawLean.ASVG.Rehabilitationsgeld143a
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.DiagrammWiedereinsetzung

/-!
# Entscheidungsbaum ‚Zu viel bekommen: Muss ich zurückzahlen?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 103 (`NOR40167621`), § 107 (`NOR40121008`),
§ 367 (`NOR40190825`); ASGG (`10000813`): § 67 (`NOR40150743`), § 71 (`NOR12015049`), § 89 (`NOR40243581`), § 69; ZPO (`10001699`): §§ 146, 148.

Drei Bilder: (1) Rückforderung (§ 107 Abs 1 und 2 ASVG), (2) Bescheid und Gericht (§ 367 Abs 2 ASVG, §§ 67, 69, 71, 89 Abs 4 ASGG), (3) Abzug von der Leistung
(§ 103 ASVG). Die Weichen kommen aus `ASVG.Auszahlung104`, `ASGG.Sozialklage67` und `ASGG.Sozialurteil89`.

## Befunde

* **Befund:** Sachleistungen auf e-card (außer Heilbehelfen, Spital und Kostenersätzen) werden nicht nach § 107 zurückgefordert, und ohne einen Grund des Abs 1 oder nach
  drei Jahren ab Kenntnis besteht kein Rückforderungsrecht (`zuviel_grund_wie_modell`).

## Spannungen

Die Nachsicht durch das Gericht, siehe `ASVG.Auszahlung104`.

## Annahmen

* Gefragt ist eine Leistung aus der Kranken-, Unfall- oder Pensionsversicherung nach dem ASVG.

## Nicht modelliert

Pflegegeld (BPGG), Arbeitslosengeld (§ 25 AlVG), die Rückzahlung nach einem Urteil (§§ 89 Abs 2 und 91 ASGG), Forderungen nach dem Tod (§ 107 Abs 5), Pensionsanpassungen und Ausgleichszulage.

Mutation (30. Dezember 2026, `-j 1`, nach der Nacharbeit): 78 gültige Mutanten, 50 getötet, 28 überlebt. Die Überlebenden sind vertauschte Verweisziele, Kastentexte (kein Satz hält sie fest)
und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Rückforderung zu Unrecht bezogener Leistungen als Entscheidungsbaum (§§ 103, 107 ASVG, §§ 67, 71, 89 ASGG) | `zuviel_grund_wie_modell`, `zuviel_abzug_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammRueckforderung

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Auszahlung104 (tatbestand nichtVerjaehrt rueckforderung aufrechenbar aufrechnungZulaessig verzichtOderRatenErlaubt)
open ASGG.Sozialklage67 (klagefrist klageErlaubt)
open ZPO.VersaeumungWiedereinsetzung (verschuldenHindertNicht)
open ZPO.DiagrammWiedereinsetzung (wiedereinsetzungsfristTage)
open ASGG.Sozialurteil89 (nachsichtMoeglich)

def lR (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Auszahlung104 (`AustrianLawLean.ASVG.Auszahlung104 ++ n)
def lK (n : Lean.Name) : String := docs `AustrianLawLean.ASGG.Sozialklage67 (`AustrianLawLean.ASGG.Sozialklage67 ++ n)
def lU (n : Lean.Name) : String := docs `AustrianLawLean.ASGG.Sozialurteil89 (`AustrianLawLean.ASGG.Sozialurteil89 ++ n)

/-! ## Erstes Bild: Darf zurückgefordert werden? -/

structure LageG where
  /-- Geldleistung, Heilbehelf, Anstaltspflege oder Kostenersatz? -/
  geldartig : Wertung
  /-- Durch bewusst Falsches, Verschweigen oder eine versäumte Meldung herbeigeführt, oder erkennen müssen? -/
  grund : Wertung
  /-- Nachträglich festgestellter Anspruch auf Weiterzahlung des Entgelts (nur Geldleistungen)? -/
  nachzahlung : Wertung
  /-- Beim ersten Bescheid oder der ersten Aufforderung schon mehr als drei Jahre seit dem Bekanntwerden beim Träger? -/
  dreiJahre : Wertung
  /-- Hat der Träger nach dem Erkennenmüssen nicht in angemessener Frist gehandelt? -/
  untaetig : Wertung

inductive BlattG where
  | nichtSach
  | keinGrund
  | verjaehrt
  | untaetig
  | zahlen
  | offen
  deriving DecidableEq, Repr

def spaeter : Baum LageG BlattG :=
  .fragen3 "verj" "Waren beim ersten Bescheid oder der ersten\nAufforderung schon mehr als 3 Jahre um,\nseit die Kasse oder PVA davon wusste?" LageG.dreiJahre "NOR40121008" (lR `nichtVerjaehrt)
    (.blatt .verjaehrt)
    (.fragen3 "unt" "Hat sie lange nichts getan, obwohl sie\nden Fehler erkennen musste?" LageG.untaetig "NOR40121008" (lR `rueckforderung)
      (.blatt .untaetig) (.blatt .zahlen) (.blatt .offen))
    (.blatt .offen)

def grundBaum : Baum LageG BlattG :=
  .fragen2 "art" "Geht es um Geld (Krankengeld, Pension,\nRente), Heilbehelf, Spitalskosten oder\neine Kostenerstattung?" LageG.geldartig "NOR40121008" (lR `tatbestand) .offen
    (.fragen3 "grund" "Kam das Zuviel durch bewusst falsche\nAngaben, Verschweigen oder eine versäumte\nMeldung, oder mussten Sie erkennen, dass\nes nicht (so viel) zusteht?" LageG.grund "NOR40121008" (lR `tatbestand)
      spaeter
      (.fragen3 "nach" "Geld, und muss der Arbeitgeber für dieselbe\nZeit jetzt doch Entgelt zahlen?" LageG.nachzahlung "NOR40121008" (lR `tatbestand)
        spaeter (.blatt .keinGrund) (.blatt .offen))
      (.blatt .offen))
    (.blatt .nichtSach)

def BlattG.kasten : BlattG → Kasten
  | .nichtSach => ⟨"g-sach", "Andere Sachleistungen (etwa Behandlung\nauf e-card) fordert § 107 nicht zurück.\nBekommen Sie dennoch eine Forderung,\nverlangen Sie einen Bescheid (Bild 2).", .ende, "NOR40121008", lR `tatbestand⟩
  | .keinGrund => ⟨"g-kein", "Nach § 107 keine Rückforderung.\nBestreiten: Bescheid verlangen, in der\nFrist klagen (Bild 2). Vorschüsse und\nDoppelzahlungen können trotzdem\nabgezogen werden (Bild 3).", .ende, "NOR40121008", lR `tatbestand⟩
  | .verjaehrt => ⟨"g-verj", "Verjährt. Berufen Sie sich darauf,\nim Bescheid- oder Klageverfahren\n(Bild 2).", .ende, "NOR40121008", lR `nichtVerjaehrt⟩
  | .untaetig => ⟨"g-unt", "Dann darf nicht zurückgefordert werden,\nwenn die Verzögerung unangemessen war.\nWenden Sie das ein (Bild 2).", .ende, "NOR40121008", lR `rueckforderung⟩
  | .zahlen => ⟨"g-zahlen", "Rückforderung möglich. Jetzt: Bescheid\nprüfen (Bild 2) und Verzicht oder Raten\nbeantragen (Familie, Einkommen,\nVermögen; kein Anspruch darauf).", .ende, "NOR40121008", lR `verzichtOderRatenErlaubt⟩
  | .offen => ⟨"g-offen", "Offen: Verlangen Sie einen Bescheid\nund lassen Sie ihn prüfen (Arbeiter-\nkammer).", .ende, "NOR40121008", lR `rueckforderung⟩

/-! ## Zweites Bild: Bescheid und Klage -/

structure LageB where
  /-- Gibt es einen Bescheid über die Rückforderung? -/
  bescheid : Wertung
  /-- Ist der letzte Tag der Klagefrist vorbei? -/
  fristVorbei : Wertung
  /-- Sind die Familien-, Einkommens- oder Vermögensverhältnisse schwierig? -/
  haerte : Wertung

inductive BlattB where
  | verlangen
  | zuSpaet
  | klageNachsicht
  | klage
  | offen
  deriving DecidableEq, Repr

def bescheidBaum : Baum LageB BlattB :=
  .fragen3 "besch" "Haben Sie einen Bescheid über die\nRückzahlung?" LageB.bescheid "NOR40190825" (lK `klagefrist)
    (.fragen3 "frist" "Ist der letzte Tag der Klagefrist vorbei?\n(Kranken-, Unfall: 4 Wochen, Pension:\n3 Monate ab Zustellung)" LageB.fristVorbei "NOR40150743" (lK `klagefrist)
      (.blatt .zuSpaet)
      (.fragen3 "haerte" "Sind Ihre Familien-, Einkommens- oder\nVermögensverhältnisse schwierig?" LageB.haerte "NOR40243581" (lU `nachsichtMoeglich)
        (.blatt .klageNachsicht) (.blatt .klage) (.blatt .offen))
      (.blatt .offen))
    (.blatt .verlangen) (.blatt .offen)

def BlattB.kasten : BlattB → Kasten
  | .verlangen => ⟨"b-verlangen", "Verlangen Sie schriftlich einen Bescheid.\nErst dann läuft die Klagefrist.", .ende, "NOR40190825", lK `klagefrist⟩
  | .zuSpaet => ⟨"b-spaet", "Klage zu spät. Höchstens ein kleines\nVersehen? Binnen 14 Tagen ab Wegfall\ndes Hindernisses Wiedereinsetzung\nbeantragen, Klage gleich mit. Sonst\nVerzicht oder Raten beim Träger erbitten.", .ende, "NOR40150743", lK `klagefrist⟩
  | .klageNachsicht => ⟨"b-nachsicht", "Klage beim Arbeits- und Sozialgericht.\nEs kann Raten erlauben oder die Schuld\nganz oder teilweise erlassen (§ 89\nAbs 4 ASGG). Verhältnisse belegen.", .ende, "NOR40243581", lU `nachsichtMoeglich⟩
  | .klage => ⟨"b-klage", "Klage beim Arbeits- und Sozialgericht,\nkostenfrei für Sie. Mit der Klage tritt\nder Bescheid im Umfang der Klage\naußer Kraft.", .ende, "NOR40150743", lK `klagefrist⟩
  | .offen => ⟨"b-offen", "Offen: Lassen Sie den Bescheid sofort\nprüfen; die Frist läuft ab Zustellung.", .ende, "NOR40150743", lK `klagefrist⟩

/-! ## Drittes Bild: Abzug -/

structure LageA where
  /-- Werden Beiträge oder eine Rückzahlung abgezogen? -/
  beitraegeOderRueck : Wertung
  /-- Vorschuss, Unterschiedsbetrag nach § 92 oder neue Leistung für dieselbe Zeit? -/
  vorschussOderDoppelt : Wertung

inductive BlattA where
  | haelfte
  | voll
  | keiner
  | offen
  deriving DecidableEq, Repr

def abzugBaum : Baum LageA BlattA :=
  .fragen3 "was" "Wird wegen Beiträgen oder einer\nRückzahlung von Ihrer Geldleistung\nabgezogen?" LageA.beitraegeOderRueck "NOR40167621" (lR `aufrechenbar)
    (.blatt .haelfte)
    (.fragen3 "vor" "Vorschuss, neue Leistung für eine schon\nanders bezahlte Zeit, oder Nachrechnung\neiner Teilpension mit Erwerbseinkommen?" LageA.vorschussOderDoppelt "NOR40167621" (lR `aufrechnungZulaessig)
      (.blatt .voll) (.blatt .keiner) (.blatt .offen))
    (.blatt .offen)

def BlattA.kasten : BlattA → Kasten
  | .haelfte => ⟨"a-haelfte", "Höchstens die Hälfte, und 90 % des\nRichtsatzes bleiben (Alleinstehende\n2026: 1.177,55 €, 2027: 1.216,41 €).\nSonstiges Einkommen zählt mit.\nBeiträge: nur fällige, unstrittige;\nVerjährtes nicht. Bestreiten: Bescheid\nverlangen, klagen (Bild 2).", .ende, "NOR40167621", lR `aufrechenbar⟩
  | .voll => ⟨"a-voll", "Ohne Obergrenze möglich. Verlangen Sie\neinen Bescheid, prüfen Sie die Beträge,\nklagen Sie in der Frist (Bild 2).", .ende, "NOR40167621", lR `aufrechenbar⟩
  | .keiner => ⟨"a-kein", "Nach § 103 nicht. Pfändung, Kranken-\nversicherungsbeitrag und Steuer folgen\nanderen Regeln. Sonst Bescheid\nverlangen, in der Frist klagen (Bild 2).", .ende, "NOR40167621", lR `aufrechnungZulaessig⟩
  | .offen => ⟨"a-offen", "Offen: Verlangen Sie einen Bescheid\nund lassen Sie ihn prüfen.", .ende, "NOR40167621", lR `aufrechnungZulaessig⟩

def grundDiagramm : Diagramm :=
  zeichnen "Zu viel bekommen: Muss ich zurückzahlen?\nKranken-, Unfall- und Pensionsleistungen (ASVG).\nUnsicher? Bescheid verlangen." BlattG.kasten grundBaum

def bescheidDiagramm : Diagramm :=
  zeichnen "Rückforderung: Bescheid und Klage\nLetzter Tag an Wochenende oder Feiertag:\nnächster Werktag. Nennt die Belehrung\nmehr Zeit, gilt diese." BlattB.kasten bescheidBaum

def abzugDiagramm : Diagramm :=
  zeichnen "Abgezogen: Ist das erlaubt?" BlattA.kasten abzugBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Weichen des ersten Bildes: sonstige Sachleistungen nie, ohne Grund nicht, die nachträgliche Entgeltfortzahlung reicht nur bei Geld, nach drei Jahren verjährt, bei Untätigkeit des Trägers nicht. -/
theorem zuviel_grund_wie_modell :
    tatbestand .sonstigeSachleistung ⟨.ja, .ja, .ja, .ja⟩ .ja = .nein ∧ tatbestand .geldleistung ⟨.nein, .nein, .nein, .nein⟩ .nein = .nein ∧
    tatbestand .geldleistung ⟨.nein, .nein, .nein, .nein⟩ .ja = .ja ∧ tatbestand .heilbehelfOderAnstaltspflege ⟨.nein, .nein, .nein, .nein⟩ .ja = .nein ∧
    nichtVerjaehrt ⟨2027, 3, 4⟩ ⟨2030, 3, 4⟩ = .ja ∧ nichtVerjaehrt ⟨2027, 3, 4⟩ ⟨2030, 3, 5⟩ = .nein ∧
    rueckforderung .geldleistung ⟨.ja, .nein, .nein, .nein⟩ .nein .ja ⟨2027, 3, 4⟩ ⟨2028, 3, 4⟩ = .nein ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .nein⟩ grundBaum = .nichtSach ∧ auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ grundBaum = .keinGrund ∧
    auswerten ⟨.ja, .nein, .ja, .nein, .nein⟩ grundBaum = .zahlen ∧ auswerten ⟨.ja, .ja, .nein, .ja, .nein⟩ grundBaum = .verjaehrt ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .ja⟩ grundBaum = .untaetig ∧ auswerten ⟨.ja, .ja, .nein, .nein, .nein⟩ grundBaum = .zahlen := by
  decide +kernel

/-- **Satz:** Ohne Bescheid keine Klage gegen den Rückersatz (§ 69); die Wiedereinsetzung braucht 14 Tage und schadet nicht bei einem minderen Grad des Versehens;
    Unterschiedsbeträge nach § 92 dürfen abgezogen werden. -/
theorem zuviel_wege_wie_modell :
    klageErlaubt .rueckersatz false .offen = .nein ∧ klageErlaubt .rueckersatz true .offen = .ja ∧
    wiedereinsetzungsfristTage = 14 ∧ verschuldenHindertNicht .mindererGradDesVersehens = .ja ∧
    aufrechnungZulaessig .unterschiedsbetrag92 false false false = true ∧
    auswerten ⟨.ja, .nein, .nein, .offen, .nein⟩ grundBaum = .keinGrund ∧ auswerten ⟨.ja, .ja, .nein, .offen, .nein⟩ grundBaum = .offen := by
  decide +kernel

/-- **Satz:** Das Gericht darf bei Härte Raten und Erlass (Urteile ab Mai 2022), der Träger verzichtet nach Ermessen; vier Wochen, bei Pension drei Monate. -/
theorem zuviel_bescheid_wie_modell :
    nachsichtMoeglich ⟨2027, 2, 1⟩ false true .ja = .ja ∧ verzichtOderRatenErlaubt .ja none = .ja ∧
    verzichtOderRatenErlaubt .ja (some ⟨2027, 2, 1⟩) = .ja ∧
    klagefrist .sonstige = .wochen 4 ∧ klagefrist .pension = .monate 3 ∧
    auswerten ⟨.nein, .nein, .nein⟩ bescheidBaum = .verlangen ∧ auswerten ⟨.ja, .ja, .nein⟩ bescheidBaum = .zuSpaet ∧
    auswerten ⟨.ja, .nein, .ja⟩ bescheidBaum = .klageNachsicht ∧ auswerten ⟨.ja, .nein, .nein⟩ bescheidBaum = .klage := by
  decide +kernel

/-- **Satz:** Bei Beiträgen und Rückzahlungen höchstens die Hälfte und nicht unter 90 % des Richtsatzes; Vorschüsse ohne Grenze; 90 % des Richtsatzes 2026 und 2027. -/
theorem zuviel_abzug_wie_modell :
    aufrechenbar .rueckzuerstattendeLeistung 400000 0 135157 500000 false = 200000 ∧ aufrechenbar .rueckzuerstattendeLeistung 130000 0 135157 500000 false = 8358 ∧
    aufrechenbar .vorschuss 200000 0 135157 500000 false = 200000 ∧
    aufrechnungZulaessig .beitraege false false true = false ∧ aufrechnungZulaessig .vorschuss false true false = true ∧
    ASVG.Rehabilitationsgeld143a.richtsatz 2026 = some 130839 ∧ ASVG.Rehabilitationsgeld143a.richtsatz 2027 = some 135157 ∧
    130839 * 9 / 10 = 117755 ∧ 135157 * 9 / 10 = 121641 ∧
    auswerten ⟨.ja, .nein⟩ abzugBaum = .haelfte ∧ auswerten ⟨.nein, .ja⟩ abzugBaum = .voll ∧ auswerten ⟨.nein, .nein⟩ abzugBaum = .keiner := by
  decide +kernel

theorem zuviel_offen_sichtbar : offeneGezeichnet BlattG.kasten [grundBaum] = true ∧ offeneGezeichnet BlattB.kasten [bescheidBaum] = true ∧ offeneGezeichnet BlattA.kasten [abzugBaum] = true := by decide +kernel

theorem zuviel_verlinkt : alleKnotenVerlinkt grundDiagramm = true ∧ alleKnotenVerlinkt bescheidDiagramm = true ∧ alleKnotenVerlinkt abzugDiagramm = true := by decide +kernel

theorem zuviel_wohlgeformt : grundDiagramm.Wohlgeformt ∧ bescheidDiagramm.Wohlgeformt ∧ abzugDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem zuviel_pfeile_eindeutig :
    (grundDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (bescheidDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (abzugDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]

def probenG : List LageG := werte.flatMap fun w =>
  [⟨w, .ja, .nein, .nein, .nein⟩, ⟨.ja, w, .ja, .nein, .nein⟩, ⟨.ja, .nein, w, .nein, .nein⟩, ⟨.ja, .ja, .nein, w, .nein⟩, ⟨.ja, .ja, .nein, .nein, w⟩]

def probenB : List LageB := werte.flatMap fun w => [⟨w, .nein, .ja⟩, ⟨.ja, w, .nein⟩, ⟨.ja, .nein, w⟩]

def probenA : List LageA := werte.flatMap fun w => [⟨w, .nein⟩, ⟨.nein, w⟩]

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem zuviel_proben :
    (probenG.map fun l => auswerten l grundBaum) = [.zahlen, .zahlen, .zahlen, .verjaehrt, .untaetig, .nichtSach, .zahlen, .keinGrund, .zahlen, .zahlen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenB.map fun l => auswerten l bescheidBaum) = [.klageNachsicht, .zuSpaet, .klageNachsicht, .verlangen, .klage, .klage, .offen, .offen, .offen] ∧
    (probenA.map fun l => auswerten l abzugBaum) = [.haelfte, .voll, .keiner, .keiner, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem zuviel_kanten :
    (grundDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["art|ja|grund", "grund|ja|verj", "verj|ja|g-verj", "verj|nein|unt", "unt|ja|g-unt", "unt|nein|g-zahlen", "unt|unklar|g-offen", "verj|unklar|g-offen", "grund|nein|nach", "nach|ja|verj", "nach|nein|g-kein", "nach|unklar|g-offen", "grund|unklar|g-offen", "art|nein|g-sach"] ∧
    (bescheidDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["besch|ja|frist", "frist|ja|b-spaet", "frist|nein|haerte", "haerte|ja|b-nachsicht", "haerte|nein|b-klage", "haerte|unklar|b-offen", "frist|unklar|b-offen", "besch|nein|b-verlangen", "besch|unklar|b-offen"] ∧
    (abzugDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["was|ja|a-haelfte", "was|nein|vor", "vor|ja|a-voll", "vor|nein|a-kein", "vor|unklar|a-offen", "was|unklar|a-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammRueckforderung

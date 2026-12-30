import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Wochengeld
import AustrianLawLean.ASVG.Mutterschaft157
import AustrianLawLean.ASVG.Schutzfrist122
import AustrianLawLean.ASVG.Auszahlung104
import AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug

/-!
# Entscheidungsbaum ‚Wochengeld: Bekomme ich es, wie lange und wie viel?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 102 (`NOR12093566`), § 120 (`NOR40264344`), § 122 (`NOR40190883`),
§ 138 (`NOR40276435`), § 162 (`NOR40262585`), § 163 (`NOR40262586`), § 166 (`NOR40154278`), § 19a (`NOR40088140`); AlVG: Art. 2 § 41 (`NOR40240907`).

Drei Bilder: (1) Gibt es Wochengeld und nach welcher Regel (§§ 122, 138, 162, 163 ASVG, § 41 AlVG), (2) nur geringfügig oder nach dem Ende der Versicherung (§§ 122, 162 Abs 3b), (3) wie lange (§§ 120 Z 3, 162 Abs 1 und 2). Das Ruhen (§ 166) steht im Kasten beim Job und auf der Seite.
Die Weichen kommen aus `ASVG.Wochengeld`, `ASVG.Mutterschaft157`, `ASVG.Schutzfrist122`, `ASVG.Auszahlung104` und `AlVG.KrankenversicherungLeistungsbezug`. Die Beschäftigungsverbote
selbst stehen im Baum zum Mutterschutz (`MSchG.DiagrammSchwangerArbeit`).

## Befunde

* **Befund:** Geringfügig Beschäftigte bekommen Wochengeld aus diesem Job nur mit Selbstversicherung (`wochen_gering_wie_modell`).
* **Befund:** Nach dem Ende der Pflichtversicherung gibt es zwei Wege: die Schutzfrist von sechs Wochen (mit Erwerbslosigkeit) und die Regel mit der 32. Woche (`wochen_nachher_wie_modell`).

## Spannungen

Keine eigenen; der Ausschluss beim Rehabilitationsgeld folgt OGH RS0131923 (siehe `ASVG.Wochengeld`).

## Annahmen

* Gefragt ist die Versicherung nach dem ASVG beim Beginn des Mutterschutzes.
* Die Fragen zu Arbeitslosengeld und Kinderbetreuungsgeld meinen den Bezug beim Beginn des Versicherungsfalles.

## Nicht modelliert

Mutterschaft bei Selbständigen, Bäuerinnen und Beamtinnen (andere Gesetze), Tabakverbot (§ 162 Abs 1 Satz 4), Todesfall (§ 167), die Günstigkeitsrechnungen (§ 162 Abs 3a), Ausland.

Mutation (30. Dezember 2026, `-j 1`, vor der Nacharbeit nach dem Review): 76 gültige Mutanten, 42 getötet, 34 überlebt. Die Überlebenden sind vertauschte Verweisziele und Kastentexte (kein Satz hält sie fest), die Cent-Darstellung und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wochengeld als Entscheidungsbaum (§§ 120, 122, 138, 162, 163, 166 ASVG, § 41 AlVG) | `wochen_gering_wie_modell`, `wochen_nachher_wie_modell`, `wochen_ruhen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammWochengeld

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Wochengeld (wochengeld Art Beobachtung ausgeschlossenRechtsprechung nachRuhen selbstversichertTag2026 selbstversichertTag2027)

def lW (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Wochengeld (`AustrianLawLean.ASVG.Wochengeld ++ n)
def lM (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Mutterschaft157 (`AustrianLawLean.ASVG.Mutterschaft157 ++ n)
def lS (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Schutzfrist122 (`AustrianLawLean.ASVG.Schutzfrist122 ++ n)
def lV (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Auszahlung104 (`AustrianLawLean.ASVG.Auszahlung104 ++ n)
def lP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Pflichtversicherung (`AustrianLawLean.ASVG.Pflichtversicherung ++ n)
def lN (n : Lean.Name) : String := docs `AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug (`AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug ++ n)

/-- Ein Cent-Betrag mit zwei Nachkommastellen. -/
def euroCent (c : Nat) : String := Grundlagen.DiagrammLinks.tausender (c / 100) ++ "," ++ (if c % 100 < 10 then "0" else "") ++ toString (c % 100) ++ " €"

/-! ## Erstes Bild: Bekomme ich Wochengeld? -/

structure LageA where
  /-- Bezug von Arbeitslosengeld oder Notstandshilfe? -/
  ams : Wertung
  /-- Bezug von Kinderbetreuungsgeld? -/
  kbg : Wertung
  /-- Für die Geburt, auf der das Kinderbetreuungsgeld beruht, Wochengeld gehabt? -/
  kbgWochengeld : Wertung
  /-- In Karenz? -/
  karenz : Wertung
  /-- Ohne Karenz Anspruch, oder nach der letzten Geburt aus der Selbstversicherung? -/
  sonderGrund : Wertung
  /-- Nur in einer ausgeschlossenen Gruppe versichert (§ 138 Abs 2)? -/
  ausgeschlossen : Wertung
  /-- Versichert aus Dienstvertrag, freiem Dienstvertrag oder Lehre (auch nur mehrfach geringfügig)? -/
  jobVersichert : Wertung
  /-- Nur geringfügig beschäftigt und selbstversichert (§ 19a)? -/
  selbst19a : Wertung
  /-- Sechs Wochen nach dem Ende, erwerbslos, genug Vorversicherung? -/
  sechs : Wertung
  /-- Regel mit der 32. Woche erfüllt? -/
  woche32 : Wertung
  /-- Noch geringfügig beschäftigt und Mutterschutz noch nicht begonnen? -/
  nochGering : Wertung

inductive BlattA where
  | ams
  | kbg
  | sonder
  | keinSonder
  | ausgeschlossen
  | job
  | pauschal
  | sechs
  | woche32
  | jetzt19a
  | keiner
  | weiter
  | offen
  deriving DecidableEq, Repr

/-- Zweites Bild: nur geringfügig, oder die Versicherung ist schon zu Ende. -/
def nachherBaum : Baum LageA BlattA :=
  .fragen2 "gering" "Arbeiten Sie nur geringfügig und sind\nSie selbst versichert (§ 19a)?" LageA.selbst19a "NOR40262585" (lW `wochengeld) .offen
    (.blatt .pauschal)
    (.fragen3 "sechs" "Beginnt der Mutterschutz binnen 6 Wochen nach dem\nEnde (beim Ende krank oder im Wochengeld: nach\ndiesem Geld), seither arbeitslos, davor 26 Wochen\nin 12 Monaten oder 6 am Stück versichert?" LageA.sechs "NOR40190883" (lS `gedecktZ2)
      (.blatt .sechs)
      (.fragen3 "w32" "In der 32. Woche davor noch versichert\n(davor 13 Wochen am Stück oder 12 Monate\nin 36), und die Arbeit endete weder\neinvernehmlich noch durch Ihre Kündigung,\nAustritt ohne Grund oder Ihre Schuld?" LageA.woche32 "NOR40190883" (lS `mutterschaft)
        (.blatt .woche32)
        (.fragen2 "noch" "Arbeiten Sie noch geringfügig und hat\nder Mutterschutz noch nicht begonnen?" LageA.nochGering "NOR40088140" (lP `selbstversicherungGeringfuegig) .offen
          (.blatt .jetzt19a) (.blatt .keiner))
        (.blatt .offen))
      (.blatt .offen))

def anspruchBaum : Baum LageA BlattA :=
  .fragen2 "ams" "Bekommen Sie beim Beginn des Mutter-\nschutzes Arbeitslosengeld, Notstands-\nhilfe, Weiterbildungs- oder\nBildungsteilzeitgeld?" LageA.ams "NOR40240907" (lN `wochengeld) .offen
    (.blatt .ams)
    (.fragen2 "kbg" "Bekommen Sie noch Kinderbetreuungsgeld\nfür ein Kind, für das Sie Wochengeld\nhatten (bei Adoption oder Pflege: bei\neiner Geburt gehabt hätten)?" (fun l => if l.kbg = .ja then l.kbgWochengeld else l.kbg) "NOR40262585" (lM `ausgeschlossenZ2Z3) .offen
      (.blatt .kbg)
      (.fragen2 "karenz" "Sind Sie dann in Elternkarenz\n(nach der Geburt eines Kindes)?" LageA.karenz "NOR40262586" (lM `sonderwochengeld) .offen
        (.fragen3 "sonder" "Hätten Sie ohne die Karenz Anspruch,\noder hatten Sie nach der letzten Geburt\nWochengeld aus der Selbstversicherung?" LageA.sonderGrund "NOR40262586" (lM `sonderwochengeld)
          (.blatt .sonder) (.blatt .keinSonder) (.blatt .offen))
        (.fragen2 "aus" "Nur versichert als Lehrling ohne Lohn,\nin Ausbildung ohne Bezüge, mit Pension,\nRehabilitationsgeld oder in einer\nSondergruppe (§ 138 Abs 2 lit d, e)?" LageA.ausgeschlossen "NOR40262585" (lW `ausgeschlossenRechtsprechung) .offen
          (.blatt .ausgeschlossen)
          (.fragen3 "job" "Aus Arbeit oder Lehre voll versichert\n(über der Geringfügigkeit, auch mehrere\nkleine Jobs zusammen), wenn der\nMutterschutz beginnt?" LageA.jobVersichert "NOR40190883" (lS `gedecktAbs1)
            (.blatt .job) (.blatt .weiter) (.blatt .offen)))))

def BlattA.kasten : BlattA → Kasten
  | .ams => ⟨"a-ams", "Ja: Ihr Bezug um 80 % erhöht (bei\nWeiterbildungs- oder Bildungsteilzeitgeld\nnach dem früheren Lohn). Antrag bei der\nKasse, mit Zeugnis, binnen 2 Jahren\nab Beginn.", .ende, "NOR40240907", lN `wochengeld⟩
  | .kbg => ⟨"a-kbg", "Ja: in Höhe des täglichen\nKinderbetreuungsgeldes, nach Karenz\noder kürzerer Arbeit auch mehr. Antrag\nbei der Kasse, binnen 2 Jahren ab Beginn.", .ende, "NOR40262585", lW `wochengeld⟩
  | .sonder => ⟨"a-sonder", "Sonderwochengeld: erhöhtes\nKrankengeld aus Ihrem früheren Lohn.\nAntrag bei Ihrer früheren Kasse,\nbinnen 2 Jahren ab Beginn.", .ende, "NOR40262586", lM `sonderwochengeld⟩
  | .keinSonder => ⟨"a-keinsonder", "Aus der Karenz kein Sonderwochengeld.\nArbeiten Sie daneben, fragen Sie die\nKasse; sonst Mitversicherung prüfen.", .ende, "NOR40262586", lM `sonderwochengeld⟩
  | .ausgeschlossen => ⟨"a-aus", "Kein Wochengeld aus dieser\nVersicherung. Haben Sie daneben einen\nJob, fragen Sie die Kasse.", .ende, "NOR40262585", lW `ausgeschlossenRechtsprechung⟩
  | .job => ⟨"a-job", "Ja: aus dem Netto der letzten 3 Monate\n(13 Wochen) plus 14, 17 oder 21 %. Es ruht\nbei mehr als der Hälfte Lohn (genau die\nHälfte: zur Hälfte) und in Höhe von\nArbeitseinkommen oder Pflegekarenzgeld.\nAntrag mit Zeugnis, binnen 2 Jahren\nab Beginn.", .ende, "NOR40262585", lW `tagessatzDn⟩
  | .pauschal => ⟨"a-pausch", "Ja, fester Betrag: " ++ euroCent selbstversichertTag2026 ++ " (2026)\nund " ++ euroCent selbstversichertTag2027 ++ " (2027) je Tag.\nAntrag bei der Kasse.", .ende, "NOR40262585", lW `selbstversichertTag2027⟩
  | .sechs => ⟨"a-sechs", "Ja, Schutzfrist: aus der früheren\nVersicherung. Nicht mehr bei neuer\nVersicherung (§ 16 und Pension schaden\nnicht) oder im Ausland. Antrag bei der Kasse.", .ende, "NOR40190883", lS `gedecktZ2⟩
  | .woche32 => ⟨"a-32", "Ja, aus der beendeten Versicherung.\nNicht mehr bei neuer Versicherung (§ 16\nund Pension schaden nicht) oder im\nAusland. Antrag bei der Kasse.", .ende, "NOR40190883", lS `mutterschaft⟩
  | .jetzt19a => ⟨"a-19a", "Jetzt Selbstversicherung nach § 19a\nbeantragen, spätestens am Vortag des\nMutterschutzes: dann " ++ euroCent selbstversichertTag2026 ++ " (2026)\nbzw. " ++ euroCent selbstversichertTag2027 ++ " (2027) je Tag. Bedingungen:\nBaum zum geringfügigen Job.", .ende, "NOR40088140", lP `selbstversicherungGeringfuegig⟩
  | .keiner => ⟨"a-keiner", "Nach diesen Regeln kein Wochengeld\n(die Selbstversicherung nach § 16 gibt\nkeines). Kasse fragen; ohne Job sofort\nbeim AMS melden.", .ende, "NOR40262585", lS `mutterschaft⟩
  | .weiter => ⟨"a-weiter", "Nur geringfügig, oder der Job ist\nschon zu Ende: zweites Bild.", .ende, "NOR40190883", lS `gedecktZ2⟩
  | .offen => ⟨"a-offen", "Offen: Fragen Sie die Kasse, so früh\nwie möglich, und stellen Sie\nden Antrag trotzdem.", .ende, "NOR40262585", lW `wochengeld⟩

/-! ## Zweites Bild: Wie lange? -/

structure LageD where
  /-- Zeugnis: Leben oder Gesundheit gefährdet (individuelles Verbot)? -/
  zeugnis : Wertung
  /-- Früh-, Mehrlings- oder Kaiserschnittgeburt? -/
  besonders : Wertung

inductive BlattD where
  | frueh
  | normal
  | zwoelf
  | offen
  deriving DecidableEq, Repr

def dauerBaum : Baum LageD BlattD :=
  .fragen2 "zeug" "Hat eine Fachärztin oder ein Amtsarzt\n(bei Dienstvertrag auch die Arbeits-\ninspektion) bescheinigt, dass die Arbeit\nSie oder das Kind gefährdet?" LageD.zeugnis "NOR40264344" (lW `wochengeldBeginn) .offen
    (.blatt .frueh)
    (.fragen3 "bes" "Früh-, Mehrlings- oder\nKaiserschnittgeburt?" LageD.besonders "NOR40262585" (lW `wochengeldTage)
      (.blatt .zwoelf) (.blatt .normal) (.blatt .offen))

def BlattD.kasten : BlattD → Kasten
  | .frueh => ⟨"d-frueh", "Wochengeld schon ab diesem Zeugnis,\nauch länger als 8 Wochen vor der\nGeburt. Zeugnis an die Kasse.\nDanach wie sonst nach der Geburt.", .ende, "NOR40262585", lW `wochengeldBeginn⟩
  | .normal => ⟨"d-normal", "8 Wochen vor dem Termin, der Tag\nder Geburt, 8 Wochen danach. Kommt das\nKind früher, hängt die fehlende Zeit hinten\nan (danach höchstens 16 Wochen); später,\nwird bis zur Geburt weitergezahlt.", .ende, "NOR40262585", lW `wochengeldTage⟩
  | .zwoelf => ⟨"d-zwoelf", "8 Wochen vor dem Termin, der Tag\nder Geburt, 12 Wochen danach (mehr,\nwenn es früher kommt, höchstens\n16 Wochen).", .ende, "NOR40262585", lW `wochengeldTage⟩
  | .offen => ⟨"d-offen", "Offen: Mindestens 8 Wochen davor und\ndanach. Die Kasse rechnet die Tage.", .ende, "NOR40262585", lW `wochengeldTage⟩

def anspruchDiagramm : Diagramm :=
  zeichnen "Wochengeld: bekomme ich es?\nMutterschutz beginnt meist 8 Wochen vor dem Termin. Antrag binnen 2 Jahren ab Beginn." BlattA.kasten anspruchBaum

def nachherDiagramm : Diagramm :=
  zeichnen "Nur geringfügig oder nach dem Job-Ende:\ngibt es Wochengeld? Antrag binnen 2 Jahren ab Beginn." BlattA.kasten nachherBaum

def dauerDiagramm : Diagramm :=
  zeichnen "Wochengeld: wie lange?\nBeschäftigungsverbote: eigener Baum zum Mutterschutz." BlattD.kasten dauerBaum

/-! ## Vergleich mit dem Modell -/

/-- Alles ‚nein‘. -/
def nichts : LageA := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- Ein Beobachtungszeitraum für die Vergleiche. -/
def beispiel : Beobachtung := { netto := 720000, tage := 92 }

/-- **Satz:** Geringfügig und selbstversichert: fester Betrag aus dem Modell (12,19 und 12,60 Euro); ohne Selbstversicherung nach dem Modell kein Anspruch, der Baum fragt dann die Regeln nach dem Ende. -/
theorem wochen_gering_wie_modell :
    wochengeld .geringfuegigSelbstversichert none beispiel 0 = .tagessatz selbstversichertTag2026 ∧
    wochengeld .geringfuegigOhneSelbstversicherung none beispiel 0 = .keinAnspruch ∧
    selbstversichertTag2026 = 1219 ∧ selbstversichertTag2027 = 1260 ∧
    auswerten { nichts with selbst19a := .ja } nachherBaum = .pauschal ∧
    auswerten nichts nachherBaum = .keiner ∧ auswerten nichts anspruchBaum = .weiter := by
  decide +kernel

/-- **Satz:** Die Zweige für Arbeitslose, Kinderbetreuungsgeld, Karenz und ausgeschlossene Gruppen folgen den Modellen: 80 % Zuschlag, Ausschluss der Teilversicherten ohne früheres Wochengeld,
    Sonderwochengeld nach § 163 Abs 1, Ausschluss nach § 138 Abs 2 samt Rehabilitationsgeld (OGH RS0131923), Kinderbetreuungsgeld in seiner Höhe. -/
theorem wochen_gruppen_wie_modell :
    AlVG.KrankenversicherungLeistungsbezug.wochengeld .arbeitslosengeld 5000 none = 900000 ∧
    ASVG.Mutterschaft157.ausgeschlossenZ2Z3 false true true = false ∧ ASVG.Mutterschaft157.ausgeschlossenZ2Z3 false true false = true ∧
    ASVG.Mutterschaft157.sonderwochengeld ⟨true, false, .ja, .nein⟩ ⟨2027, 3, 1⟩ = .ja ∧
    ASVG.Mutterschaft157.sonderwochengeld ⟨true, false, .nein, .nein⟩ ⟨2027, 3, 1⟩ = .nein ∧
    ausgeschlossenRechtsprechung .litF = true ∧ ausgeschlossenRechtsprechung .litA = true ∧ ausgeschlossenRechtsprechung .litG = false ∧
    wochengeld .kbgBezieherin none beispiel 3300 = .tagessatz 3300 ∧
    auswerten { nichts with ams := .ja } anspruchBaum = .ams ∧
    auswerten { nichts with kbg := .ja, kbgWochengeld := .ja } anspruchBaum = .kbg ∧
    auswerten { nichts with karenz := .ja, sonderGrund := .ofBool true } anspruchBaum = .sonder ∧
    auswerten { nichts with karenz := .ja } anspruchBaum = .keinSonder ∧
    auswerten { nichts with ausgeschlossen := .ja } anspruchBaum = .ausgeschlossen ∧
    auswerten { nichts with jobVersichert := .ja } anspruchBaum = .job := by
  decide +kernel

/-- **Satz:** Nach dem Ende: sechs Wochen erwerbslos (Modell `gedecktZ2`), sonst die Regel mit der 32. Woche (`mutterschaft`); eine einvernehmliche Lösung schadet bei der zweiten. -/
theorem wochen_nachher_wie_modell :
    ASVG.Schutzfrist122.mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ 12 .sonst none = some .ja ∧
    ASVG.Schutzfrist122.mutterschaft ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ 12 .einvernehmlich none = some .nein ∧
    ASVG.Schutzfrist122.gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = .ja ∧
    auswerten { nichts with sechs := .ja } nachherBaum = .sechs ∧
    auswerten { nichts with woche32 := .ja } nachherBaum = .woche32 ∧
    auswerten { nichts with woche32 := .offen } nachherBaum = .offen := by
  decide +kernel

/-- **Satz:** Die Dauer passt zum Modell: Zum Termin geboren sind es 56 Tage davor, der Geburtstag und 56 oder 84 danach; die Verkürzung davor wird höchstens bis 112 Tage angehängt. -/
theorem wochen_dauer_wie_modell :
    ASVG.Wochengeld.wochengeldTage ⟨⟨2027, 5, 10⟩, ⟨2027, 5, 10⟩, false, 0⟩ = 113 ∧
    ASVG.Wochengeld.wochengeldTage ⟨⟨2027, 5, 10⟩, ⟨2027, 5, 10⟩, true, 0⟩ = 141 ∧
    MSchG.Schutzfristen.schutzfristNachTage true 56 = 112 ∧ MSchG.Schutzfristen.schutzfristNachTage false 20 = 76 ∧
    auswerten ⟨.ja, .nein⟩ dauerBaum = .frueh ∧ auswerten ⟨.nein, .ja⟩ dauerBaum = .zwoelf ∧ auswerten ⟨.nein, .nein⟩ dauerBaum = .normal ∧ auswerten ⟨.nein, .offen⟩ dauerBaum = .offen := by
  decide +kernel

/-- **Satz:** Was der Kasten beim Job zum Ruhen sagt: über die Hälfte ganz, genau die Hälfte zur Hälfte, darunter nichts. -/
theorem wochen_ruhen_wie_modell :
    nachRuhen 8000 51 = 0 ∧ nachRuhen 8000 50 = 4000 ∧ nachRuhen 8000 49 = 8000 := by
  decide

/-- **Satz:** Der Antrag ist binnen zwei Jahren ab dem Entstehen möglich (Modell `kvRechtzeitig`), und die Pauschale steht mit den Beträgen aus dem Modell im Kasten. -/
theorem wochen_antrag_wie_modell :
    ASVG.Auszahlung104.kvRechtzeitig ⟨2027, 3, 1⟩ none ⟨2029, 2, 28⟩ = .ja ∧ ASVG.Auszahlung104.kvRechtzeitig ⟨2027, 3, 1⟩ none ⟨2029, 3, 20⟩ = .nein ∧
    (BlattA.kasten .pauschal).text = "Ja, fester Betrag: 12,19 € (2026)\nund 12,60 € (2027) je Tag.\nAntrag bei der Kasse." := by
  decide +kernel

theorem wochen_offen_sichtbar : offeneGezeichnet BlattA.kasten [anspruchBaum, nachherBaum] = true ∧ offeneGezeichnet BlattD.kasten [dauerBaum] = true := by decide +kernel

theorem wochen_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt nachherDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true := by decide +kernel

theorem wochen_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ nachherDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem wochen_pfeile_eindeutig :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (nachherDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]
def probenD : List LageD := werte.flatMap fun a => werte.map fun b => ⟨a, b⟩

/-- Je Feld eine Probe mit ‚ja‘ und ‚offen‘, sonst alles ‚nein‘. -/
def probenA : List LageA :=
  [nichts] ++ [.ja, .offen].flatMap fun w => [{ nichts with ams := w }, { nichts with kbg := w, kbgWochengeld := .ja }, { nichts with kbg := .ja, kbgWochengeld := w },
    { nichts with karenz := w }, { nichts with karenz := .ja, sonderGrund := w }, { nichts with ausgeschlossen := w }, { nichts with jobVersichert := w },
    { nichts with selbst19a := w }, { nichts with sechs := w }, { nichts with woche32 := w }, { nichts with nochGering := w }]

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem wochen_proben :
    (probenA.map fun l => auswerten l anspruchBaum) = [.weiter, .ams, .kbg, .kbg, .keinSonder, .sonder, .ausgeschlossen, .job, .weiter, .weiter, .weiter, .weiter, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .weiter, .weiter, .weiter, .weiter] ∧
    (probenD.map fun l => auswerten l dauerBaum) = [.frueh, .frueh, .frueh, .zwoelf, .normal, .offen, .offen, .offen, .offen] ∧
    (probenA.map fun l => auswerten l nachherBaum) = [.keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .pauschal, .sechs, .woche32, .jetzt19a, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem wochen_kanten :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["ams|ja|a-ams", "ams|nein|kbg", "kbg|ja|a-kbg", "kbg|nein|karenz", "karenz|ja|sonder", "sonder|ja|a-sonder", "sonder|nein|a-keinsonder", "sonder|unklar|a-offen", "karenz|nein|aus", "aus|ja|a-aus", "aus|nein|job", "job|ja|a-job", "job|nein|a-weiter", "job|unklar|a-offen"] ∧
    (nachherDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["gering|ja|a-pausch", "gering|nein|sechs", "sechs|ja|a-sechs", "sechs|nein|w32", "w32|ja|a-32", "w32|nein|noch", "noch|ja|a-19a", "noch|nein|a-keiner", "w32|unklar|a-offen", "sechs|unklar|a-offen"] ∧
    (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["zeug|ja|d-frueh", "zeug|nein|bes", "bes|ja|d-zwoelf", "bes|nein|d-normal", "bes|unklar|d-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammWochengeld

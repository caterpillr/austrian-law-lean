import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Schutzfrist122
import AustrianLawLean.ASVG.VersicherungsEnde11
import AustrianLawLean.ASVG.FreiwilligeVersicherung16
import AustrianLawLean.ASVG.Wartezeit124
import AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug

/-!
# Entscheidungsbaum ‚Job zu Ende: Bin ich noch krankenversichert?‘

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 11 (`NOR40275033`), § 16 (`NOR40275015`), § 120 (`NOR40264344`),
§ 122 (`NOR40190883`), § 123 (`NOR40275019`), § 124 (`NOR40178768`), § 134 (`NOR40276434`); AlVG: Art. 2 § 21a (`NOR40053737`), § 40 (`NOR40210705`), § 43 (`NOR40198284`).

Drei Bilder: (1) Läuft die Versicherung weiter (§ 11 Abs 2, § 122 Abs 1 und 2 Z 1 ASVG, § 40 AlVG), (2) Schutzfrist bei einer neuen Krankheit (§ 122 Abs 2 Z 2, Abs 3a und 4), (3) danach:
Mitversicherung oder Selbstversicherung (§§ 16, 124 ASVG). Die Weichen kommen aus `ASVG.Schutzfrist122`, `ASVG.VersicherungsEnde11`, `ASVG.FreiwilligeVersicherung16`, `ASVG.Wartezeit124` und
`AlVG.KrankenversicherungLeistungsbezug`.

## Befunde

* **Befund:** Die Schutzfrist gibt es nur mit 26 Wochen in den letzten zwölf Monaten oder sechs Wochen unmittelbar davor und sogleich erwerbslos (`je_vorversicherung_wie_modell`).
* **Befund:** Die Selbstversicherung schließt nur mit rechtzeitigem Antrag an (`je_antrag_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Vor dem Ende bestand eine Pflichtversicherung aus einem Job oder einer Lehre.
* Ob der Samstag beim ‚nächstfolgenden Arbeitstag‘ zählt, lässt das Modell offen; der Baum fragt nach dem neuen Job ab dem nächsten Arbeitstag.

## Nicht modelliert

Mutterschaft nach § 122 Abs 3, Bezieher von Pensionen, Ausland (EU-Recht, Abkommen), Beamte und Selbständige.

Mutation (29. Dezember 2026, `-j 1`, nach der Nacharbeit): 57 gültige Mutanten, 18 getötet, 39 überlebt. Die Überlebenden sind vertauschte Verweisziele und Kastentexte (kein Satz hält sie fest), Zahlen in nie gewählten Antworten und Testdaten der Proben (Felder, die der Weg nicht erreicht); die Textzahlen der Fragen mit Beträgen hält seither ein eigener Satz fest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ende des Jobs als Entscheidungsbaum (§§ 11, 16, 122, 124 ASVG, § 40 AlVG) | `je_vorversicherung_wie_modell`, `je_antrag_wie_modell`, `je_zuverdienst_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammJobEnde

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Schutzfrist122 (Ausscheiden vorversicherung)

def lS (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Schutzfrist122 (`AustrianLawLean.ASVG.Schutzfrist122 ++ n)
def lE (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.VersicherungsEnde11 (`AustrianLawLean.ASVG.VersicherungsEnde11 ++ n)
def lF (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.FreiwilligeVersicherung16 (`AustrianLawLean.ASVG.FreiwilligeVersicherung16 ++ n)
def lW (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Wartezeit124 (`AustrianLawLean.ASVG.Wartezeit124 ++ n)
def lN (n : Lean.Name) : String := docs `AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug (`AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug ++ n)

/-! ## Erstes Bild: Läuft die Versicherung weiter? -/

structure LageW where
  /-- Neuer Job, versichert, spätestens ab dem nächsten Arbeitstag? -/
  neuerJob : Wertung
  /-- Urlaubsersatzleistung, Kündigungsentschädigung oder Vergleich? -/
  ersatz : Wertung
  /-- Beim Ende krank geschrieben oder Wochengeld (auch Krankengeld)? -/
  krank : Wertung
  /-- Ab dem Tag nach dem Ende Geld vom AMS? -/
  ams : Wertung

inductive BlattW where
  | neu
  | ersatz
  | krank
  | ams
  | schutz
  | offen
  deriving DecidableEq, Repr

def weiterBaum : Baum LageW BlattW :=
  .fragen3 "neu" "Beginnt am nächsten Arbeitstag\nein neuer Job, mit dem Sie\nversichert sind?" LageW.neuerJob "NOR40190883" (lS `gedecktAbs1)
    (.blatt .neu)
    (.fragen2 "ersatz" "Bekommen Sie noch Urlaubsersatz,\nKündigungsentschädigung oder\neinen Vergleich über den Lohn?" LageW.ersatz "NOR40275033" (lE `endeBeschaeftigung) .offen
      (.blatt .ersatz)
      (.fragen2 "krank" "Waren Sie beim Ende krank\ngeschrieben, oder bekommen Sie\nKranken- oder Wochengeld?" LageW.krank "NOR40190883" (lS `gedecktZ1) .offen
        (.blatt .krank)
        (.fragen2 "ams" "Bekommen Sie ab dem Ende\nArbeitslosengeld oder\nNotstandshilfe?" LageW.ams "NOR40210705" (lN `nachwirkungTage) .offen
          (.blatt .ams) (.blatt .schutz))))
    (.blatt .offen)

def BlattW.kasten : BlattW → Kasten
  | .neu => ⟨"neu-j", "Sie bleiben versichert, ohne Lücke.\nNur bei mehr als geringfügigem Job.", .ende, "NOR40190883", lS `gedecktAbs1⟩
  | .ersatz => ⟨"ersatz-j", "Die Pflichtversicherung läuft so lange\nweiter. Danach dieses Bild neu lesen.\nBauarbeiter mit Urlaubsabfindung\n(BUAG): andere Regel, Kasse fragen.", .ende, "NOR40275033", lE `endeBeschaeftigung⟩
  | .krank => ⟨"krank-j", "Die Leistungen laufen weiter, solange\ndie Voraussetzungen vorliegen. Ein\nSchutz von 6 Wochen (Bild 2, nur mit\ngenug Versicherungszeit) beginnt erst\ndanach. Bei der Kasse melden.", .ende, "NOR40190883", lS `gedecktZ1⟩
  | .ams => ⟨"ams-j", "Während des Bezugs sind Sie bei der\nÖGK versichert. Sofort beim AMS\nmelden; bis zum Geld zählt Bild 2.", .ende, "NOR40210705", lN `nachwirkungTage⟩
  | .schutz => ⟨"schutz-j", "Die Versicherung endet mit dem Job.\nSchutz bei neuer Krankheit: zweites\nBild. Danach: drittes Bild.", .ende, "NOR40190883", lS `gedecktAbs1⟩
  | .offen => ⟨"w-offen", "Offen: Fragen Sie die Kasse, bis wann\nSie versichert sind.", .ende, "NOR40190883", lS `gedecktAbs1⟩

/-! ## Zweites Bild: Schutz bei neuer Krankheit -/

/-- Ein Cent-Betrag mit zwei Nachkommastellen. -/
def euroGenau (c : Nat) : String := Grundlagen.DiagrammLinks.tausender (c / 100) ++ "," ++ (if c % 100 < 10 then "0" else "") ++ toString (c % 100) ++ " €"

/-- Die Zuverdienstgrenze eines Jahres aus dem Modell. -/
def grenze (jahr : Nat) : Nat := (ASVG.Schutzfrist122.zuverdienstgrenze jahr).getD 0

/-- Die Frage nach der Erwerbslosigkeit mit den Grenzen aus dem Modell. -/
def frageLos : String :=
  "Danach sofort ohne Arbeit\n(dazu höchstens im Monat\n" ++ euroGenau (grenze 2026) ++ " (2026) oder\n" ++ euroGenau (grenze 2027) ++ " (2027))?"

structure LageS where
  /-- 26 Wochen in den letzten zwölf Monaten oder sechs Wochen unmittelbar davor versichert? -/
  vorversichert : Wertung
  /-- Sogleich erwerbslos (bis zur Zuverdienstgrenze)? -/
  erwerbslos : Wertung
  /-- Neue Versicherung oder Anspruch (auch Mitversicherung)? -/
  anderes : Wertung

inductive BlattS where
  | schutz
  | andereDeckt
  | dreia
  | offen
  deriving DecidableEq, Repr

def schutzBaum : Baum LageS BlattS :=
  .fragen3 "vor" "Ausgeschieden aus Job, Lehre\noder AMS-Bezug: 26 Wochen\nversichert in 12 Monaten oder\n6 Wochen direkt davor?" LageS.vorversichert "NOR40190883" (lS `vorversicherung)
    (.fragen2 "los" frageLos LageS.erwerbslos "NOR40190883" (lS `erwerbslos) .offen
      (.blatt .schutz)
      (.fragen2 "anderes" "Haben Sie eine andere Kranken-\nversicherung (neu, auch als\nAngehörige)?" LageS.anderes "NOR40190883" (lS `gedecktDreia) .offen
        (.blatt .andereDeckt) (.blatt .dreia)))
    (.fragen2 "anderes" "Haben Sie eine andere Kranken-\nversicherung (neu, auch als\nAngehörige)?" LageS.anderes "NOR40190883" (lS `gedecktDreia) .offen
      (.blatt .andereDeckt) (.blatt .dreia))
    (.blatt .offen)

def BlattS.kasten : BlattS → Kasten
  | .schutz => ⟨"s-schutz", "Tritt eine Krankheit in den 6 Wochen\nnach dem Ende ein, während Sie ohne\nArbeit sind: Leistungen samt Krankengeld,\nBehandlung höchstens 26 Wochen\n(nicht bei neuer Versicherung oder\nAusland; Selbstversicherung schadet\nnicht). Länger bei AMS-Sperre über\n6 Wochen oder Wehr-/Zivildienst.", .ende, "NOR40190883", lS `gedecktZ2⟩
  | .andereDeckt => ⟨"s-andere", "Dann zählt diese Versicherung.\nMelden Sie sich dort.", .ende, "NOR40190883", lS `entfaellt⟩
  | .dreia => ⟨"s-dreia", "Neue Krankheit in 6 Wochen nach dem\nEnde: Behandlung (höchstens 26 Wochen),\nkein Krankengeld (nicht im Ausland).\nVersichern Sie sich rasch: drittes Bild.", .ende, "NOR40190883", lS `gedecktDreia⟩
  | .offen => ⟨"s-offen", "Offen: Fragen Sie die Kasse, ob Sie\nnoch Schutz haben. Bei Krankheit\ntrotzdem sofort melden.", .ende, "NOR40190883", lS `gedecktZ2⟩

/-! ## Drittes Bild: Mitversicherung oder Selbstversicherung -/

structure LageD where
  /-- Kann eine andere Person Sie mitversichern? -/
  mitversichern : Wertung
  /-- Antrag auf Selbstversicherung binnen sechs Wochen nach dem Ende? -/
  antragRechtzeitig : Wertung

inductive BlattD where
  | mit
  | lueckenlos
  | spaeter
  | offen
  deriving DecidableEq, Repr

def danachBaum : Baum LageD BlattD :=
  .fragen3 "mitv" "Kann Sie jemand mitversichern\n(Partner, Eltern, Haushalt)?\nSiehe den Baum dazu." LageD.mitversichern "NOR40275019" (lS `gedecktDreia)
    (.blatt .mit)
    (.fragen2 "frist" "Stellen Sie den Antrag auf Selbst-\nversicherung binnen 6 Wochen\nnach dem Ende der Versicherung?" LageD.antragRechtzeitig "NOR40275015" (lF `beginnKv) .offen
      (.blatt .lueckenlos) (.blatt .spaeter))
    (.blatt .offen)

def BlattD.kasten : BlattD → Kasten
  | .mit => ⟨"d-mit", "Bei der Kasse als Angehörige anmelden.\nMöglich ist ein Zusatzbeitrag.", .ende, "NOR40275019", lS `gedecktDreia⟩
  | .lueckenlos => ⟨"d-lueckenlos", "Die Selbstversicherung beginnt ohne\nLücke. Sofort Leistungen nur mit\n26 Wochen in 12 Monaten oder 6 Wochen\nunmittelbar davor, sonst meist 3 Monate\nWartezeit (keine für Studierende mit\nbegünstigtem Beitrag). Antrag bei der ÖGK.", .ende, "NOR40178768", lW `wartezeitEntfaellt⟩
  | .spaeter => ⟨"d-spaeter", "Die Selbstversicherung beginnt erst am\nTag nach dem Antrag: Lücke. Jetzt\nstellen (ÖGK). Meist 3 Monate Wartezeit\n(nicht nach genug Vorversicherung oder\nals Studierender mit günstigem Beitrag).", .ende, "NOR40275015", lF `beginnKv⟩
  | .offen => ⟨"d-offen", "Offen: Fragen Sie die Kasse noch in\nden 6 Wochen nach dem Ende.", .ende, "NOR40275015", lF `beginnKv⟩

def weiterDiagramm : Diagramm :=
  zeichnen "Job zu Ende: bin ich noch krankenversichert?\nDie Kasse gibt Auskunft über Ihr Versicherungsende." BlattW.kasten weiterBaum

def schutzDiagramm : Diagramm :=
  zeichnen "Nach dem Job: Schutz bei neuer Krankheit\nSchwanger? Dann gelten eigene Regeln." BlattS.kasten schutzBaum

def danachDiagramm : Diagramm :=
  zeichnen "Nach dem Job: wie versichere ich mich?\nFrist: 6 Wochen nach dem Ende. Selbstversicherung nur mit Wohnsitz in Österreich." BlattD.kasten danachBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die erste Frage im zweiten Bild folgt `vorversicherung`: Mit 26 Wochen oder sechs Wochen davor und sogleich erwerbslos endet der Baum beim Schutz, ohne sie nie. -/
theorem je_vorversicherung_wie_modell (a : Ausscheiden) (los anderes : Wertung) :
    (vorversicherung a = true → auswerten ⟨.ofBool (vorversicherung a), .ja, anderes⟩ schutzBaum = .schutz) ∧
    (vorversicherung a = false → auswerten ⟨.ofBool (vorversicherung a), los, anderes⟩ schutzBaum ≠ .schutz) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [h]; rfl
  · rw [h]; cases anderes <;> cases los <;> decide

/-- **Satz:** Die Erwerbslosigkeit in der zweiten Frage ist die des § 122 Abs 4: 708,74 € 2026 und 741,34 € 2027 zählen noch, ein Cent mehr nicht. Die Frage nennt diese Werte. -/
theorem je_zuverdienst_wie_modell :
    grenze 2026 = 70874 ∧ grenze 2027 = 74134 ∧
    auswerten ⟨.ja, ASVG.Schutzfrist122.erwerbslos 2026 (grenze 2026), .nein⟩ schutzBaum = .schutz ∧
    auswerten ⟨.ja, ASVG.Schutzfrist122.erwerbslos 2026 (grenze 2026 + 1), .nein⟩ schutzBaum = .dreia ∧
    auswerten ⟨.ja, ASVG.Schutzfrist122.erwerbslos 2027 (grenze 2027), .nein⟩ schutzBaum = .schutz ∧
    auswerten ⟨.ja, ASVG.Schutzfrist122.erwerbslos 2027 (grenze 2027 + 1), .nein⟩ schutzBaum = .dreia := by
  decide

/-- **Satz:** Die Kästen des ersten Bildes passen zu den Modellen: Die alte Versicherung deckt nur bis vor dem nächsten Arbeitstag (`gedecktAbs1`, darum die Frage nach dem neuen Job), Ende mit Urlaubsersatz (`endeBeschaeftigung`), Bauarbeiter erst ab dem achten Tag (`buakBeginn`), Anspruch beim
    Ende (`gedecktZ1`), AMS-Bezug krankenversichert (`krankenversichertNach40`) und sonst Schutzfrist; im zweiten zählt eine neue Versicherung (`entfaellt`). -/
theorem je_erstes_bild_wie_modell :
    ASVG.Schutzfrist122.gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = .ja ∧ ASVG.Schutzfrist122.gedecktAbs1 ⟨2026, 1, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ = .nein ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ weiterBaum = .neu ∧
    ASVG.VersicherungsEnde11.buakBeginn ⟨2026, 3, 31⟩ = some ⟨2026, 4, 8⟩ ∧
    auswerten ⟨.nein, .nein, .ofBool (ASVG.Schutzfrist122.gedecktZ1 true false .geldanspruch), .nein⟩ weiterBaum = .krank ∧
    auswerten ⟨.nein, .nein, .nein, .ofBool (AlVG.KrankenversicherungLeistungsbezug.krankenversichertNach40 .arbeitslosengeld)⟩ weiterBaum = .ams ∧
    auswerten ⟨.nein, .nein, .nein, .nein⟩ weiterBaum = .schutz ∧
    auswerten ⟨.ja, .nein, .ofBool (ASVG.Schutzfrist122.entfaellt .abs2z2 .andere false)⟩ schutzBaum = .andereDeckt := by
  decide +kernel

/-- **Satz:** Binnen sechs Wochen (42 Tagen) beginnt die Selbstversicherung nach dem Modell am Folgetag des Endes, danach erst nach dem Antrag; der Baum führt je zum passenden Kasten. -/
theorem je_antrag_wie_modell :
    let ende : Datum := ⟨2026, 3, 31⟩
    ASVG.FreiwilligeVersicherung16.beginnKv .andere ende ⟨2026, 5, 12⟩ false = some ende.folgetag ∧
    ASVG.FreiwilligeVersicherung16.beginnKv .andere ende ⟨2026, 5, 13⟩ false = some (⟨2026, 5, 13⟩ : Datum).folgetag ∧
    auswerten ⟨.nein, .ja⟩ danachBaum = .lueckenlos ∧ auswerten ⟨.nein, .nein⟩ danachBaum = .spaeter := by
  decide +kernel

/-- **Satz:** Die Erwerbslosigkeitsfrage nennt die Zuverdienstgrenzen 2026 und 2027 aus dem Modell, mit zwei Nachkommastellen. -/
theorem je_frage_text : frageLos = "Danach sofort ohne Arbeit\n(dazu höchstens im Monat\n708,74 € (2026) oder\n741,34 € (2027))?" ∧ euroGenau 5 = "0,05 €" := by
  decide +kernel

theorem je_offen_sichtbar : offeneGezeichnet BlattW.kasten [weiterBaum] = true ∧ offeneGezeichnet BlattS.kasten [schutzBaum] = true ∧ offeneGezeichnet BlattD.kasten [danachBaum] = true := by decide +kernel

theorem je_verlinkt : alleKnotenVerlinkt weiterDiagramm = true ∧ alleKnotenVerlinkt schutzDiagramm = true ∧ alleKnotenVerlinkt danachDiagramm = true := by decide +kernel

theorem je_wohlgeformt : weiterDiagramm.Wohlgeformt ∧ schutzDiagramm.Wohlgeformt ∧ danachDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem je_pfeile_eindeutig :
    (weiterDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (schutzDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (danachDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]
def probenW : List LageW := werte.flatMap fun a => werte.flatMap fun b => werte.flatMap fun c => werte.map fun d => ⟨a, b, c, d⟩
def probenS : List LageS := werte.flatMap fun a => werte.flatMap fun b => werte.map fun c => ⟨a, b, c⟩
def probenD : List LageD := werte.flatMap fun a => werte.map fun b => ⟨a, b⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem je_proben :
    (probenW.map fun l => auswerten l weiterBaum) = [.neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu,
      .ersatz, .ersatz, .ersatz, .ersatz, .ersatz, .ersatz, .ersatz, .ersatz, .ersatz, .krank, .krank, .krank, .ams, .schutz, .offen, .offen, .offen, .offen, .offen, .offen,
      .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen,
      .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenS.map fun l => auswerten l schutzBaum) = [.schutz, .schutz, .schutz, .andereDeckt, .dreia, .offen, .offen, .offen, .offen, .andereDeckt, .dreia, .offen, .andereDeckt, .dreia, .offen, .andereDeckt, .dreia,
      .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenD.map fun l => auswerten l danachBaum) = [.mit, .mit, .mit, .lueckenlos, .spaeter, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem je_kanten :
    (weiterDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["neu|ja|neu-j", "neu|nein|ersatz", "ersatz|ja|ersatz-j", "ersatz|nein|krank", "krank|ja|krank-j", "krank|nein|ams", "ams|ja|ams-j", "ams|nein|schutz-j",
      "neu|unklar|w-offen"] ∧
    (schutzDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["vor|ja|los", "los|ja|s-schutz", "los|nein|anderes", "anderes|ja|s-andere", "anderes|nein|s-dreia", "vor|nein|anderes", "vor|unklar|s-offen"] ∧
    (danachDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["mitv|ja|d-mit", "mitv|nein|frist", "frist|ja|d-lueckenlos", "frist|nein|d-spaeter", "mitv|unklar|d-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammJobEnde

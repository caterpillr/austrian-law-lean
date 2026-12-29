import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ZPO.Mahnverfahren245
import AustrianLawLean.ZPO.Bezirksgericht443
import AustrianLawLean.ZPO.VerfahrenshilfeFristlauf
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.EuropaeischesMahnverfahren252
import AustrianLawLean.EO.Bewilligungsverfahren54b

/-!
# Entscheidungsbaum ‚Zahlungsbefehl bekommen: Was tun?‘

Der Baum folgt §§ 248, 249, 448, 73, 146, 148, 252 ZPO (`NOR40030230`, `NOR40030232`, `NOR40030268`, `NOR40030166`, `NOR12020279`, `NOR12020281`, `NOR40105047`), § 56 ASGG (Arbeits- und Sozialgerichte wenden das bezirksgerichtliche Mahnverfahren an, daher kein Anwalt nötig), Art 16 VO (EG) Nr. 1896/2006 und § 54c EO (`NOR40234037`), Stand 29. Dezember 2026. Drei Bilder: welches Schreiben, was beim österreichischen Zahlungsbefehl, und was nach den vier Wochen.

Fristen rechnen `ZPO.Mahnverfahren245.einspruchFristEnde`, `ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde` und `EO.Bewilligungsverfahren54b`.

## Befunde

* **Befund:** Die verhandlungsfreie Zeit verlängert die Einspruchsfrist nicht; das Bild sagt das (`einspruch_wie_modell`, § 222 ZPO nennt nur Rechtsmittelverfahren).
* **Befund:** Beim Europäischen Zahlungsbefehl muss der Einspruch innerhalb von 30 Tagen *abgesendet* werden (Art 16 Abs 2), beim österreichischen kommt es auf die rechtzeitige Erhebung an.

## Zweifel

* **Zustellfehler:** Läuft die Frist wegen fehlerhafter Zustellung nicht, ist die Antwort eine Beweisfrage. Das Bild rät, sofort Einspruch zu erheben und die Vollstreckbarkeit aufheben zu lassen.
* **Unsicheres Schreiben:** 14 Tage sind die kürzeste der im Bild vorkommenden Fristen; für andere Bescheide mag die Frist noch kürzer sein. Daher der Rat, sofort zum Amtstag zu gehen.

## Nicht modelliert

* Der Zahlungsauftrag nach §§ 548 ff und der Wechselzahlungsauftrag (eigene Fristen), die Zustellung selbst (eigener Baum), der Ablauf der Tagsatzung nach dem Einspruch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zahlungsbefehl als Entscheidungsbaum | `einspruch_wie_modell`, `wiedereinsetzung_wie_modell`, `schreiben_wie_modell`, `einspruch_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.ZPO.DiagrammEinspruch

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen (tagNr Tag)
open Grundlagen.Fristende (kalender2026)

/-! ## Bild 1: Welches Schreiben? -/

structure LageSchreiben where
  /-- Zahlungsbefehl eines österreichischen Gerichts? -/
  zahlungsbefehl : Wertung
  europaeisch : Wertung
  exekution : Wertung
  /-- Brief ohne Gericht (Firma, Anwalt, Inkasso)? -/
  mahnung : Wertung
  /-- Bescheid oder Rückstandsausweis eines Amts? -/
  amt : Wertung

inductive BlattSchreiben where
  | weiter
  | europa
  | exekution
  | mahnung
  | amt
  | nachfragen
  deriving DecidableEq, Repr

def linkM (n : Lean.Name) : String := docs `AustrianLawLean.ZPO.Mahnverfahren245 (`AustrianLawLean.ZPO.Mahnverfahren245 ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.ZPO.EuropaeischesMahnverfahren252 (`AustrianLawLean.ZPO.EuropaeischesMahnverfahren252 ++ n)
def linkX (n : Lean.Name) : String := docs `AustrianLawLean.EO.Bewilligungsverfahren54b (`AustrianLawLean.EO.Bewilligungsverfahren54b ++ n)
def linkW (n : Lean.Name) : String := docs `AustrianLawLean.ZPO.VersaeumungWiedereinsetzung (`AustrianLawLean.ZPO.VersaeumungWiedereinsetzung ++ n)
def linkB (n : Lean.Name) : String := docs `AustrianLawLean.ZPO.Bezirksgericht443 (`AustrianLawLean.ZPO.Bezirksgericht443 ++ n)

def schreibenBaum : Baum LageSchreiben BlattSchreiben :=
  .fragen2 "zb" "Steht „Zahlungsbefehl“\neines österreichischen\nGerichts darauf?" LageSchreiben.zahlungsbefehl "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
    (.blatt .weiter)
    (.fragen2 "europa" "Ist es ein Europäischer\nZahlungsbefehl?" LageSchreiben.europaeisch "NOR40105047" (linkE `einspruchsfristEuropaTage) .nachfragen
      (.blatt .europa)
      (.fragen2 "exek" "Ist es eine Bewilligung\nder Exekution (Pfändung)?" LageSchreiben.exekution "NOR40234037" (linkX `einspruch54c) .nachfragen
        (.blatt .exekution)
        (.fragen2 "mahn" "Von Firma, Anwalt oder\nInkasso, nicht von\nGericht oder Amt?" LageSchreiben.mahnung "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
          (.blatt .mahnung)
          (.fragen2 "amt" "Bescheid oder Rückstands-\nausweis eines Amts?" LageSchreiben.amt "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
            (.blatt .amt) (.blatt .nachfragen)))))

def BlattSchreiben.kasten : BlattSchreiben → Kasten
  | .weiter => ⟨"weiter", "Einspruch binnen vier\nWochen ab Zustellung.\nWeiter im zweiten Bild.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .europa => ⟨"europa-b", "Einspruch (Formblatt F)\nbinnen 30 Tagen ab\nZustellung absenden.\nFerien verlängern nicht.", .ende, "NOR40105047", linkE `einspruchsfristEuropaTage⟩
  | .exekution => ⟨"exek-b", "Rechtsmittel binnen\n14 Tagen ab Zustellung.\nSiehe Baum zur Pfändung.", .ende, "NOR40234037", linkX `einspruch54c⟩
  | .mahnung => ⟨"mahn-b", "Offen: Ohne Gericht\ngibt es keine Einspruchs-\nfrist. Widersprechen Sie.\nMit Zahlungsbefehl läuft\neine Frist.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .amt => ⟨"amt-b", "Offen: Eigene Fristen,\noft 2 oder 4 Wochen.\nSiehe die Belehrung und\nden Baum zum Bescheid.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Rechnen Sie mit\n14 Tagen ab Zustellung.\nSofort zum Amtstag oder\nzur Schuldenberatung.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩

def schreibenDiagramm : Diagramm :=
  zeichnen "Ein Schreiben wegen Geld: was ist es?\nUnsicher? Mit der kürzesten Frist rechnen." BlattSchreiben.kasten schreibenBaum

/-! ## Bild 2: Der österreichische Zahlungsbefehl -/

structure LageBefehl where
  /-- Sind seit der Zustellung schon vier Wochen vorbei? -/
  vorbei : Wertung
  /-- Bezirksgericht? (nein: Landesgericht oder Handelsgericht) -/
  bezirksgericht : Wertung
  /-- Fehler bei der Zustellung? -/
  zustellfehler : Wertung
  /-- Ein unvorhergesehenes Ereignis hat Sie gehindert? -/
  ereignis : Wertung

inductive BlattBefehl where
  | bg
  | lg
  | spaeter
  | zustellung
  | wiedereinsetzung
  | spaet
  | nachfragen
  deriving DecidableEq, Repr

def befehlBaum : Baum LageBefehl BlattBefehl :=
  .fragen2 "vorbei" "Sind seit der Zustellung\nschon vier Wochen vorbei?" LageBefehl.vorbei "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
    (.blatt .spaeter)
    (.fragen2 "gericht" "Steht oben Bezirksgericht\noder Arbeits- und\nSozialgericht?" LageBefehl.bezirksgericht "NOR40030268" (linkB `einspruchOhneAnwaltsvertretung) .nachfragen
      (.blatt .bg) (.blatt .lg))

def vorbeiBaum : Baum LageBefehl BlattBefehl :=
  .fragen2 "zfehler" "Wurde falsch zugestellt?\n(falsche Adresse, nie\nerhalten, verreist)" LageBefehl.zustellfehler "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
    (.blatt .zustellung)
    (.fragen2 "ereignis" "Hat Sie etwas Unerwartetes\ngehindert (Krankheit, Irrtum\nohne großes Verschulden)?" LageBefehl.ereignis "NOR12020279" (linkW `wiedereinsetzungPflicht) .nachfragen
      (.blatt .wiedereinsetzung) (.blatt .spaet))

def BlattBefehl.kasten : BlattBefehl → Kasten
  | .bg => ⟨"bg", "Einspruch binnen vier Wochen,\nohne Anwalt. Ein Satz genügt:\n„Ich erhebe Einspruch“. Nur\nein Teil strittig? Dann genau\nsagen. Sommer und Weihnachten\nverlängern nicht.", .ende, "NOR40030268", linkB `schriftlicherEinspruchGenuegt⟩
  | .lg => ⟨"lg", "Einspruch mit Anwalt binnen vier\nWochen, begründet. Ohne Geld:\nVerfahrenshilfe noch in der\nFrist beantragen, dann beginnt\nsie neu. Sommer und Weihnachten\nverlängern nicht.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .spaeter => ⟨"spaeter", "Weiter im dritten Bild.\nWarten Sie nicht.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .zustellung => ⟨"zust", "Offen: Vielleicht läuft die Frist\nnoch nicht. Sofort Einspruch und\ndie Vollstreckbarkeit aufheben\nlassen. Auch Wiedereinsetzung\nbinnen 14 Tagen prüfen.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .wiedereinsetzung => ⟨"wieder", "Wiedereinsetzung binnen 14 Tagen,\nsobald das Hindernis weg ist.\nGleich den Einspruch mitschicken.\nDie Frist ist nicht verlängerbar.", .ende, "NOR12020281", linkW `wiedereinsetzungsfristEnde⟩
  | .spaet => ⟨"spaet", "Offen: Ein Einspruch kommt wohl\nzu spät. Trotzdem Zustellung und\nWiedereinsetzung prüfen lassen.\nRaten und Schuldenberatung.", .ende, "NOR40030232", linkM `einspruchZurueckzuweisen⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Rechnen Sie so, als\nliefe die Frist: sofort\nEinspruch erheben.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩

def vorbeiDiagramm : Diagramm :=
  zeichnen "Die vier Wochen sind vorbei\nUnsicher? Sofort Einspruch erheben." BlattBefehl.kasten vorbeiBaum

def befehlDiagramm : Diagramm :=
  zeichnen "Österreichischer Zahlungsbefehl: was tun?\nUnsicher? Sofort Einspruch erheben." BlattBefehl.kasten befehlBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die vier Wochen: Der Einspruch ist bis zum 28. Tag nach der Zustellung rechtzeitig, auch wenn das in den August fällt (keine Hemmung in den Sommerferien); vor Ablauf führt der Baum je nach Gericht zum passenden Kasten; der rechtzeitige Einspruch setzt den Zahlungsbefehl außer Kraft, beim ausdrücklichen Teileinspruch nur den Teil; der verspätete wird zurückgewiesen. Beim Bezirksgericht braucht es keinen Anwalt. -/
theorem einspruch_wie_modell :
    Mahnverfahren245.einspruchsfristVorgeschrieben = 28 ∧
    Mahnverfahren245.einspruchRechtzeitig kalender2026 (tagNr 2027 7 15) (tagNr 2027 8 12) = true ∧
    Mahnverfahren245.einspruchRechtzeitig kalender2026 (tagNr 2027 7 15) (tagNr 2027 8 13) = false ∧
    Mahnverfahren245.betragAusserKraft true false 100 40 = 100 ∧ Mahnverfahren245.betragAusserKraft true true 100 40 = 40 ∧
    Mahnverfahren245.betragAusserKraft false false 100 40 = 0 ∧ Mahnverfahren245.einspruchZurueckzuweisen false = .besteht ∧
    Bezirksgericht443.einspruchOhneAnwaltsvertretung .einspruchErheben false = .besteht ∧
    auswerten ⟨.nein, .ja, .nein, .nein⟩ befehlBaum = .bg ∧ auswerten ⟨.nein, .nein, .nein, .nein⟩ befehlBaum = .lg ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ befehlBaum = .spaeter := by
  decide +kernel

/-- **Satz:** Verfahrenshilfe in der Frist lässt sie neu beginnen (§ 73 Abs 2). -/
theorem verfahrenshilfe_wie_modell (t : Tag) :
    VerfahrenshilfeFristlauf.fristbeginnWortlaut .einspruchZahlungsbefehl true (.bestellt t) = .fruehestensAn t ∧
    VerfahrenshilfeFristlauf.fristbeginnWortlaut .einspruchZahlungsbefehl true (.versagt t) = .fruehestensAn t := ⟨rfl, rfl⟩

/-- **Satz:** Die Wiedereinsetzung hat 14 Tage ab Wegfall des Hindernisses und ist nicht verlängerbar; nach den vier Wochen führt der Baum je nach Lage zu Zustellfehler, Wiedereinsetzung oder ‚wohl zu spät‘. -/
theorem wiedereinsetzung_wie_modell :
    VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde kalender2026 (tagNr 2027 3 1) = tagNr 2027 3 15 ∧
    VersaeumungWiedereinsetzung.fristVerlaengerung true = .ausgeschlossen ∧
    auswerten ⟨.ja, .nein, .ja, .nein⟩ vorbeiBaum = .zustellung ∧ auswerten ⟨.ja, .nein, .nein, .ja⟩ vorbeiBaum = .wiedereinsetzung ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ vorbeiBaum = .spaet := by
  decide +kernel

/-- **Satz:** Welches Schreiben: österreichischer Zahlungsbefehl führt ins zweite Bild, der europäische zu 30 Tagen, die Exekutionsbewilligung zum Rechtsmittel binnen 14 Tagen. -/
theorem schreiben_wie_modell :
    EuropaeischesMahnverfahren252.einspruchsfristEuropaTage = 30 ∧
    (∀ k z, EO.Bewilligungsverfahren54b.einspruchsfristEnde54c k z = EO.Fristart78.ende78 .verfahren k (z.val.toTag + 14)) ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ schreibenBaum = .weiter ∧ auswerten ⟨.nein, .ja, .nein, .nein, .nein⟩ schreibenBaum = .europa ∧
    auswerten ⟨.nein, .nein, .ja, .nein, .nein⟩ schreibenBaum = .exekution := by
  exact ⟨rfl, fun _ _ => rfl, by decide, by decide, by decide⟩

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem einspruch_jedes_blatt :
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageSchreiben), ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩].map (auswerten · schreibenBaum) =
      [.weiter, .europa, .exekution, .mahnung, .amt, .nachfragen] ∧
    [(⟨.nein, .ja, .nein, .nein⟩ : LageBefehl), ⟨.nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · befehlBaum) =
      [.bg, .lg, .spaeter, .nachfragen] ∧
    [(⟨.ja, .nein, .ja, .nein⟩ : LageBefehl), ⟨.ja, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .offen, .nein⟩].map (auswerten · vorbeiBaum) =
      [.zustellung, .wiedereinsetzung, .spaet, .nachfragen] := by
  decide +kernel

/-! ## Die Zeichnung -/

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt. -/
theorem einspruch_wohlgeformt :
    schreibenDiagramm.Wohlgeformt ∧ befehlDiagramm.Wohlgeformt ∧ vorbeiDiagramm.Wohlgeformt ∧
    alleKnotenVerlinkt schreibenDiagramm = true ∧ alleKnotenVerlinkt befehlDiagramm = true ∧ alleKnotenVerlinkt vorbeiDiagramm = true := by
  decide +kernel

/-- **Satz:** Jedes Bild beginnt bei seiner ersten Frage. -/
theorem einspruch_anfang :
    (schreibenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["zb"] ∧
    (befehlDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vorbei"] ∧
    (vorbeiDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["zfehler"] := by
  decide +kernel

/-- **Satz:** Kein ‚Offen‘-Kasten liegt nur hinter nicht gezeichneten Pfeilen. -/
theorem einspruch_offene_gezeichnet :
    offeneGezeichnet BlattSchreiben.kasten [schreibenBaum] = true ∧ offeneGezeichnet BlattBefehl.kasten [befehlBaum, vorbeiBaum] = true := by
  decide +kernel

end AustrianLawLean.ZPO.DiagrammEinspruch

import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ZPO.Mahnverfahren245
import AustrianLawLean.ZPO.Bezirksgericht443
import AustrianLawLean.ZPO.VerfahrenshilfeFristlauf
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.EuropaeischesMahnverfahren252
import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.ZPO.Versaeumungsurteil396
import AustrianLawLean.AVG.Berufung

/-!
# Entscheidungsbaum ‚Zahlungsbefehl bekommen: Was tun?‘

Der Baum folgt §§ 248, 249, 448, 73, 146, 148, 252 ZPO (`NOR40030230`, `NOR40030232`, `NOR40030268`, `NOR40030166`, `NOR12020279`, `NOR12020281`, `NOR40105047`), § 56 ASGG (Arbeits- und Sozialgerichte wenden das bezirksgerichtliche Mahnverfahren an, daher kein Anwalt nötig), Art 16 VO (EG) Nr. 1896/2006 und § 54c EO (`NOR40234037`), Stand 29. Dezember 2026. Dazu Art 20 und 24 der Verordnung, §§ 230, 397a, 442, 442a, 562 ZPO (andere Gerichtspost). Drei Bilder: welches Schreiben, was beim österreichischen Zahlungsbefehl, und was nach den vier Wochen.

Fristen rechnen `ZPO.Mahnverfahren245.einspruchFristEnde`, `ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde` und `EO.Bewilligungsverfahren54b`.

## Befunde

* **Befund:** Die verhandlungsfreie Zeit verlängert die Einspruchsfrist nicht; das Bild sagt das (`einspruch_wie_modell`, § 222 ZPO nennt nur Rechtsmittelverfahren).
* **Befund:** Beim Europäischen Zahlungsbefehl muss der Einspruch innerhalb von 30 Tagen *abgesendet* werden (Art 16 Abs 2), beim österreichischen kommt es auf die rechtzeitige Erhebung an.

## Zweifel

* **Zustellfehler:** Läuft die Frist wegen fehlerhafter Zustellung nicht, ist die Antwort eine Beweisfrage. Das Bild rät, sofort Einspruch zu erheben und die Vollstreckbarkeit aufheben zu lassen.
* **Unsicheres Schreiben:** 14 Tage sind die kürzeste der im Bild vorkommenden Fristen; für andere Bescheide mag die Frist noch kürzer sein. Daher der Rat, sofort zum Amtstag zu gehen.
* **Versäumungsurteil beim Bezirksgericht:** § 442a lässt den Widerspruch nicht zu, wenn schon Einspruch erhoben wurde; dann bleibt die Berufung. Das Bild sagt nur ‚meist 14 Tage‘.

## Nicht modelliert

* Der Zahlungsauftrag nach §§ 548 ff und der Wechselzahlungsauftrag (eigene Fristen), die Zustellung selbst (eigener Baum), der Ablauf der Tagsatzung nach dem Einspruch; die Fristen der anderen Gerichtsschreiben im Einzelnen (Klagebeantwortung, Versäumungsurteil, Aufkündigung), Anwaltspflicht nach dem Einspruch und die Überprüfung nach Art 20 der Verordnung.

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
  /-- Kommt das Schreiben von einem Gericht? -/
  vomGericht : Wertung
  /-- Ladung, Klage zur Beantwortung, Versäumungsurteil oder Aufkündigung? -/
  gerichtsschreiben : Wertung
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
  | gericht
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
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.ZPO.Versaeumungsurteil396 (`AustrianLawLean.ZPO.Versaeumungsurteil396 ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.AVG.Berufung (`AustrianLawLean.AVG.Berufung ++ n)

def schreibenBaum : Baum LageSchreiben BlattSchreiben :=
  .fragen2 "gericht" "Kommt das Schreiben\nvon einem Gericht?" LageSchreiben.vomGericht "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
    (.fragen2 "europa" "Ist es ein Europäischer\nZahlungsbefehl\n(Formblatt E)?" LageSchreiben.europaeisch "NOR40105047" (linkE `einspruchsfristEuropaTage) .nachfragen
      (.blatt .europa)
      (.fragen2 "zb" "Steht „Zahlungsbefehl“\ndarauf?" LageSchreiben.zahlungsbefehl "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
        (.blatt .weiter)
        (.fragen2 "exek" "Ist es eine Bewilligung\nder Exekution\n(Pfändung)?" LageSchreiben.exekution "NOR40234037" (linkX `einspruch54c) .nachfragen
          (.blatt .exekution)
          (.fragen2 "gerichtspost" "Ein Termin, eine Klage,\nein Versäumungsurteil\noder eine\nAufkündigung?" LageSchreiben.gerichtsschreiben "NOR40030213" (linkV `versaeumungsurteilBeiAusbleiben) .nachfragen
            (.blatt .gericht) (.blatt .nachfragen)))))
    (.fragen2 "mahn" "Von Firma, Anwalt\noder Inkasso?" LageSchreiben.mahnung "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
      (.blatt .mahnung)
      (.fragen2 "amt" "Bescheid oder\nRückstandsausweis\neines Amts?" LageSchreiben.amt "NOR40030230" (linkA `berufungsfristBeginn) .nachfragen
        (.blatt .amt) (.blatt .nachfragen)))

def BlattSchreiben.kasten : BlattSchreiben → Kasten
  | .weiter => ⟨"weiter", "Einspruch binnen vier\nWochen ab Zustellung.\nWeiter im zweiten Bild.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .europa => ⟨"europa-b", "Einspruch (Formblatt F, ohne\nAnwalt) binnen 30 Tagen ab\nZustellung absenden. Ferien\nverlängern nicht. Zu spät?\nSofort Überprüfung beantragen\n(nur aus besonderen Gründen).", .ende, "NOR40105047", linkE `einspruchsfristEuropaTage⟩
  | .gericht => ⟨"gericht-b", "Eigene Frist: Klage beant-\nworten 4 Wochen. Versäumungs-\nurteil: Widerspruch meist 14\nTage. Aufkündigung: 4 Wochen.\nLadung: hingehen. Sofort zum\nAmtstag.", .ende, "NOR40030213", linkV `versaeumungsurteilBeiAusbleiben⟩
  | .exekution => ⟨"exek-b", "Rechtsmittel binnen\n14 Tagen ab Zustellung.\nSiehe Baum zur Pfändung.", .ende, "NOR40234037", linkX `einspruch54c⟩
  | .mahnung => ⟨"mahn-b", "Offen: Ohne Gericht gibt es\nkeine Einspruchsfrist. Schulden\nSie nichts oder weniger,\nwidersprechen Sie schriftlich.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .amt => ⟨"amt-b", "Offen: Eigene Fristen,\noft 2 oder 4 Wochen.\nSiehe die Belehrung und\nden Baum zum Bescheid.", .ende, "NOR40030230", linkA `berufungsfristBeginn⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Rechnen Sie mit 14\nTagen ab Zustellung; steht ein\nTermin darauf, gehen Sie hin.\nSofort zum Amtstag oder zur\nSchuldenberatung.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩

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
  .fragen2 "vorbei" "Vier Wochen seit Zustellung\nvorbei? (Ende am Wochenende\noder Feiertag: erst nach dem\nnächsten Werktag)" LageBefehl.vorbei "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
    (.blatt .spaeter)
    (.fragen2 "gericht" "Steht oben Bezirksgericht\noder Arbeits- und\nSozialgericht?" LageBefehl.bezirksgericht "NOR40030268" (linkB `einspruchOhneAnwaltsvertretung) .nachfragen
      (.blatt .bg) (.blatt .lg))

def vorbeiBaum : Baum LageBefehl BlattBefehl :=
  .fragen2 "zfehler" "Wurde falsch zugestellt?\n(falsche Adresse, nie\nerhalten, verreist)" LageBefehl.zustellfehler "NOR40030230" (linkM `einspruchFristEnde) .nachfragen
    (.blatt .zustellung)
    (.fragen2 "ereignis" "Hat Sie etwas Unerwartetes\ngehindert (Krankheit, Irrtum\nohne großes Verschulden)?" LageBefehl.ereignis "NOR12020279" (linkW `wiedereinsetzungPflicht) .nachfragen
      (.blatt .wiedereinsetzung) (.blatt .spaet))

def BlattBefehl.kasten : BlattBefehl → Kasten
  | .bg => ⟨"bg", "Einspruch binnen vier Wochen,\nohne Anwalt. Ein Satz genügt:\n„Ich erhebe Einspruch“. Nur\nein Teil strittig? Genau sagen.\nÜber 5.000 € danach oft ein\nAnwalt nötig. Ferien verlängern nicht.", .ende, "NOR40030268", linkB `schriftlicherEinspruchGenuegt⟩
  | .lg => ⟨"lg", "Einspruch mit Anwalt, begründet,\nbinnen vier Wochen. Ohne Geld:\nin der Frist Verfahrenshilfe mit\nAnwalt beantragen; die Frist läuft\ndann ab Bestellung oder Ab-\nlehnung. Ferien verlängern nicht.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .spaeter => ⟨"spaeter", "Weiter im dritten Bild.\nWarten Sie nicht.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .zustellung => ⟨"zust", "Offen: Vielleicht läuft die Frist\nnoch nicht. Sofort Einspruch und\ndie Vollstreckbarkeit aufheben\nlassen. Auch Wiedereinsetzung\nbinnen 14 Tagen, ab dem Tag,\nan dem Sie davon erfahren.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩
  | .wiedereinsetzung => ⟨"wieder", "Wiedereinsetzung binnen 14 Tagen,\nsobald das Hindernis weg ist, beim\nGericht des Zahlungsbefehls, mit\nGründen, Belegen und Einspruch.\nNicht verlängerbar.", .ende, "NOR12020281", linkW `wiedereinsetzungsfristEnde⟩
  | .spaet => ⟨"spaet", "Offen: Ein Einspruch kommt wohl\nzu spät. Trotzdem Zustellung und\nWiedereinsetzung (14 Tage ab\nWegfall des Hindernisses) prüfen\nlassen. Raten, Schuldenberatung.", .ende, "NOR40030232", linkM `einspruchZurueckzuweisen⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Rechnen Sie so, als liefe\ndie Frist: sofort Einspruch, auch\nWiedereinsetzung prüfen. Nicht\nBezirksgericht? Dann mit Anwalt\noder Verfahrenshilfe.", .ende, "NOR40030230", linkM `einspruchFristEnde⟩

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

/-- **Satz:** Beim Landesgericht führt der Baum zum Kasten mit der Verfahrenshilfe, und in der Frist beantragt lässt sie diese neu beginnen (§ 73 Abs 2). -/
theorem verfahrenshilfe_wie_modell (t : Tag) :
    auswerten ⟨.nein, .nein, .nein, .nein⟩ befehlBaum = .lg ∧
    VerfahrenshilfeFristlauf.fristbeginnWortlaut .einspruchZahlungsbefehl true (.bestellt t) = .fruehestensAn t ∧
    VerfahrenshilfeFristlauf.fristbeginnWortlaut .einspruchZahlungsbefehl true (.versagt t) = .fruehestensAn t := ⟨by decide, rfl, rfl⟩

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
    auswerten ⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein⟩ schreibenBaum = .weiter ∧ auswerten ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein⟩ schreibenBaum = .europa ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .ja, .nein, .nein⟩ schreibenBaum = .exekution ∧ auswerten ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein⟩ schreibenBaum = .gericht := by
  exact ⟨rfl, fun _ _ => rfl, by decide, by decide, by decide, by decide⟩

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem einspruch_jedes_blatt :
    [(⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein⟩ : LageSchreiben), ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · schreibenBaum) =
      [.weiter, .europa, .gericht, .exekution, .mahnung, .amt, .nachfragen] ∧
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
    (schreibenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gericht"] ∧
    (befehlDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vorbei"] ∧
    (vorbeiDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["zfehler"] := by
  decide +kernel

/-- **Satz:** Kein ‚Offen‘-Kasten liegt nur hinter nicht gezeichneten Pfeilen. -/
theorem einspruch_offene_gezeichnet :
    offeneGezeichnet BlattSchreiben.kasten [schreibenBaum] = true ∧ offeneGezeichnet BlattBefehl.kasten [befehlBaum, vorbeiBaum] = true := by
  decide +kernel

end AustrianLawLean.ZPO.DiagrammEinspruch

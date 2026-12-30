import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UGB.RuegeAliudAufbewahrung

/-!
# Entscheidungsbaum ‚Ware als Unternehmer gekauft: Muss ich rügen, und bis wann?‘

Drei Bilder zu §§ 377 bis 379 und 381 UGB (RIS, geltende Fassung am 30. Dezember 2026, wortgleich in der Fassung zum 2. Jänner 2027:
`NOR40069982`, `NOR40069983`, `NOR40069984`, `NOR40070000`; einen § 380 weist das RIS nicht aus). Bild 1 führt zur Anzeige des Mangels, Bild 2 zu den Folgen einer
vielleicht verspäteten Anzeige, Bild 3 zur Aufbewahrung der beanstandeten Ware und zum Notverkauf.

Rechtsprechung (nur die Rechtssätze gelesen, nicht die Volltexte): RS0122080 zu § 377 Abs 3 (Lieferungen nach dem Vorbild des UN-Kaufrechts, 14 Tage
im Zweifel), RS0014264 (Verbesserungszusage als Verzicht auf die Verspätungseinrede, in der Regel), RS0127766 (grobe Fahrlässigkeit, § 377 Abs 5).
Keine Zahl für die angemessene Frist kommt in einen Kasten: Sie hängt vom Fall ab.

## Nicht modelliert

* Ob ein Geschäft unternehmensbezogen ist (§§ 343 f UGB), die Art der Untersuchung und die Länge der angemessenen Frist: Eingaben.
* Was neben dem Verlust nach § 377 Abs 2 bleibt (etwa Mangelfolgeschäden, Garantie): nur auf der Seite genannt, nicht gerechnet.
* Die Gewährleistungsfrist und die Klage (ABGB): Eine rechtzeitige Anzeige ersetzt sie nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 377 bis 379, 381 UGB als Entscheidungsbäume, OGH RS0014264 | `ruege_wie_modell`, `ruege_krass_wie_378`, `ruege_verbraucher`, `aufbewahrung_wie_modell`, `notverkauf_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.UGB.DiagrammRuege

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.UGB.Maengelruege (Kauf)

def linkR (n : Lean.Name) : String := docs `AustrianLawLean.UGB.Maengelruege (`AustrianLawLean.UGB.Maengelruege ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.UGB.RuegeAliudAufbewahrung (`AustrianLawLean.UGB.RuegeAliudAufbewahrung ++ n)

inductive Blatt where
  /- Bild 1 -/
  | verbraucher
  | keinWarenkauf
  | krass
  | erhalten
  | rechtzeitigOffen
  | jetztSenden
  | verzicht
  | arglistJa
  | arglistOffen
  | vieh
  | verloren
  | weiter
  /- Bild 3 -/
  | nichtGeregelt
  | aufbewahren
  | verkaufen
  | verkaufOffen
  deriving DecidableEq, Repr

/-! ## Bilder 1 und 2: Die Mängelrüge -/

structure Lage1 where
  /-- Der Kauf ist für beide Teile ein unternehmensbezogenes Geschäft. -/
  beideUnternehmer : Wertung
  /-- § 381: Ware, Wertpapiere, bewegliche Sachen herstellen lassen oder tauschen. -/
  anwendbar : Wertung
  /-- § 378: andere Ware oder Menge, offensichtlich so erheblich abweichend, dass der Verkäufer mit keiner Genehmigung rechnen konnte. -/
  krass : Wertung
  /-- Die Anzeige ist schon abgeschickt. -/
  abgeschickt : Wertung
  /-- Sie wurde in angemessener Frist abgeschickt. -/
  rechtzeitig : Wertung
  /-- Die angemessene Frist ist schon abgelaufen. -/
  vorbei : Wertung
  /-- Der Vertrag gibt mehr Zeit, oder der Verkäufer hat Nachbesserung zugesagt oder versucht. -/
  verzicht : Wertung
  /-- § 377 Abs 5: vorsätzlich oder grob fahrlässig verursacht oder verschwiegen, vom Käufer beweisbar. -/
  arglist : Wertung
  /-- § 377 Abs 5: Viehmangel mit Vermutungsfrist. -/
  vieh : Wertung

/-- Was nach der Frist noch zu fragen ist, bevor ‚verloren‘ steht. -/
def spaet : Baum Lage1 Blatt :=
  .fragen3 "vieh" "Geht es um einen Tiermangel\nmit gesetzlicher\nVermutungsfrist?" Lage1.vieh "NOR40069982" (linkR `ruegeobliegenheitW)
    (.blatt .vieh)
    (.fragen3 "verzicht" "Gibt der Vertrag mehr Zeit,\noder hat der Verkäufer\nNachbesserung zugesagt oder\nversucht?" Lage1.verzicht "NOR40069982" (linkR `folge)
      (.blatt .verzicht)
      (.fragen3 "arglist" "Hat der Verkäufer den\nMangel absichtlich oder\ngrob fahrlässig verursacht\noder verschwiegen, und\nkönnen Sie das beweisen?" Lage1.arglist "NOR40069982" (linkR `ruegeobliegenheitW)
        (.blatt .arglistJa) (.blatt .verloren) (.blatt .arglistOffen))
      (.blatt .verzicht))
    (.blatt .verzicht)

/-- Der Weg nach der Anzeige: rechtzeitig, offen oder zu spät. Nach ‚zu spät‘ folgt Bild 2. -/
def frist : Baum Lage1 Blatt :=
  .fragen2 "abgeschickt" "Haben Sie den Mangel\nschon gemeldet\n(abgeschickt)?" Lage1.abgeschickt "NOR40069982" (linkR `folge) .jetztSenden
    (.fragen3 "rechtzeitig" "War das schnell genug\n(angemessen ab\nUntersuchung, bei spätem\nMangel ab Entdeckung)?" Lage1.rechtzeitig "NOR40069982" (linkR `rechtzeitig)
      (.blatt .erhalten) (.blatt .weiter) (.blatt .rechtzeitigOffen))
    (.fragen3 "vorbei" "Ist die angemessene Frist\nschon abgelaufen?" Lage1.vorbei "NOR40069982" (linkR `rechtzeitig)
      (.blatt .weiter) (.blatt .jetztSenden) (.blatt .jetztSenden))

def krassFrage : Baum Lage1 Blatt :=
  .fragen3 "krass" "Falsche Ware oder Menge,\nso krass, dass der\nVerkäufer nie mit Ihrem\nJa rechnen konnte?" Lage1.krass "NOR40069983" (linkA `ruegeAnwendbar)
    (.blatt .krass) frist frist

def beweglichFrage : Baum Lage1 Blatt :=
  .fragen3 "beweglich" "Bewegliche Sachen oder\nWertpapiere gekauft,\ngetauscht oder herstellen\nlassen (ohne festen\nEinbau ins Haus)?" Lage1.anwendbar "NOR40070000" (linkA `anwendbar)
    krassFrage (.blatt .keinWarenkauf) krassFrage

def bild1 : Baum Lage1 Blatt :=
  .fragen3 "beide" "Als Unternehmen gekauft,\nund auch für den\nVerkäufer ein Geschäft\nseines Unternehmens?" Lage1.beideUnternehmer "NOR40069982" (linkR `folge)
    beweglichFrage (.blatt .verbraucher) beweglichFrage

/-- Das ganze Ergebnis: Bild 1, und bei ‚zu spät‘ weiter mit Bild 2. -/
def ergebnis (l : Lage1) : Blatt :=
  match auswerten l bild1 with
  | .weiter => auswerten l spaet
  | b => b

/-! ## Bild 3: Aufbewahren und Notverkauf -/

structure Lage2 where
  beideUnternehmer : Wertung
  vonAnderemOrt : Wertung
  beanstandet : Wertung
  /-- Verderb droht und Gefahr ist im Verzug. -/
  verderb : Wertung
  /-- Versteigerung, oder freihändig bei Börsen- oder Marktpreis zum laufenden Preis, durch befugten Unternehmer. -/
  verkaufsweg : Wertung

def verderbFrage : Baum Lage2 Blatt :=
  .fragen3 "verderb" "Droht die Ware zu verderben\nund muss sofort\ngehandelt werden?" Lage2.verderb "NOR40069984" (linkA `notverkaufBefugt)
    (.fragen3 "weg" "Versteigerung, oder freihändig\nzum laufenden Börsen- oder\nMarktpreis, durch befugten\nUnternehmer?" Lage2.verkaufsweg "NOR40069984" (linkA `notverkaufBefugt)
      (.blatt .verkaufen) (.blatt .aufbewahren) (.blatt .verkaufOffen))
    (.blatt .aufbewahren) (.blatt .verkaufOffen)

def beanstandetFrage : Baum Lage2 Blatt :=
  .fragen3 "beanstandet" "Beanstanden Sie die Ware\n(etwa wegen eines Mangels)?" Lage2.beanstandet "NOR40069984" (linkA `aufbewahrungspflicht)
    verderbFrage (.blatt .nichtGeregelt) verderbFrage

def ortFrage : Baum Lage2 Blatt :=
  .fragen3 "ort" "Wurde Ihnen die Ware von\neinem anderen Ort geschickt?" Lage2.vonAnderemOrt "NOR40069984" (linkA `aufbewahrungspflicht)
    beanstandetFrage (.blatt .nichtGeregelt) beanstandetFrage

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "beide" "Haben beide Seiten das Geschäft\nfür ihr Unternehmen gemacht?" Lage2.beideUnternehmer "NOR40069984" (linkA `aufbewahrungspflicht)
    ortFrage (.blatt .nichtGeregelt) ortFrage

/-! ## Die Kästen -/

def Blatt.text : Blatt → String
  | .verbraucher => "Die Rüge nach § 377 gilt\nnicht. Ihre Rechte haben\neigene Fristen (Seiten zum\nKaufen)."
  | .keinWarenkauf => "Offen: Die Rüge des UGB\npasst hier nicht ohne\nWeiteres. Prüfen Sie Ihren\nVertrag und melden Sie den\nMangel sofort."
  | .krass => "Keine Rüge nach § 377 nötig.\nMelden Sie die falsche\nLieferung trotzdem sofort,\ndamit nichts strittig wird."
  | .erhalten => "Ihre Ansprüche gehen nicht\ndurch § 377 verloren. Die\nFristen für Gewährleistung\nund Klage laufen trotzdem\nweiter."
  | .rechtzeitigOffen => "Offen: Was angemessen ist,\nhängt vom Fall ab. Heben\nSie den Nachweis der\nAbsendung auf und\nverfolgen Sie Ihre\nAnsprüche weiter."
  | .jetztSenden => "Jetzt abschicken: Mangel\ngenau beschreiben,\nNachweis aufheben. Die\nAbsendung genügt, auch\nwenn die Nachricht nicht\nankommt. Steht im Vertrag\neine kürzere Frist, halten\nSie diese ein."
  | .verzicht => "Offen: Melden Sie sofort und\nlassen Sie prüfen, ob die\nVerspätung zählt. Nach einer\nZusage oder einem Versuch\nder Nachbesserung hat der\nVerkäufer in der Regel\ndarauf verzichtet."
  | .arglistJa => "Der Verkäufer kann sich\nnicht auf die versäumte Rüge\nberufen, wenn Sie das\nbeweisen. Melden Sie\ntrotzdem jetzt."
  | .arglistOffen => "Offen: Können Sie Absicht\noder grobe Fahrlässigkeit\nbeweisen, hilft § 377 dem\nVerkäufer nicht. Melden Sie\nsofort und lassen Sie es\nprüfen."
  | .vieh => "Bei einem Tiermangel mit\nVermutungsfrist kann sich\nder Verkäufer nicht auf\ndie Rüge berufen. Die\nFristen der Gewährleistung\nlaufen trotzdem."
  | .verloren => "Verloren sind nach § 377\nGewährleistung,\nSchadenersatz wegen des\nMangels selbst und die\nAnfechtung wegen Irrtums\nüber die Mangelfreiheit.\nAndere Ansprüche (etwa\nSchäden an anderen Sachen)\nnennt § 377 nicht: prüfen\nlassen."
  | .weiter => "Vielleicht zu spät. Melden\nSie den Mangel trotzdem\njetzt und sehen Sie in\nBild 2 nach, ob Ausnahmen\nhelfen."
  | .nichtGeregelt => "§ 379 verlangt hier nichts.\nLassen Sie die Ware trotzdem\nnicht verkommen."
  | .aufbewahren => "Bewahren Sie die Ware\neinstweilen auf oder sorgen\nSie dafür."
  | .verkaufen => "Sie dürfen die Ware\nverkaufen lassen (§ 373).\nEine Androhung braucht es\nwegen des Verderbs nicht."
  | .verkaufOffen => "Offen: Bewahren Sie die Ware\nauf. Einen Notverkauf\nerlaubt § 379 nur bei\ndrohendem Verderb, auf dem\nvorgeschriebenen Weg."

def Blatt.kurz : Blatt → String
  | .verbraucher => "b-verbraucher" | .keinWarenkauf => "b-keinkauf" | .krass => "b-krass"
  | .erhalten => "b-erhalten" | .rechtzeitigOffen => "b-rzoffen" | .jetztSenden => "b-senden" | .verzicht => "b-verzicht"
  | .arglistJa => "b-arglist" | .arglistOffen => "b-arglistoffen" | .vieh => "b-vieh" | .verloren => "b-verloren" | .weiter => "b-weiter"
  | .nichtGeregelt => "b-nichtgeregelt" | .aufbewahren => "b-aufbewahren" | .verkaufen => "b-verkaufen" | .verkaufOffen => "b-verkaufoffen"

def Blatt.nor : Blatt → String
  | .keinWarenkauf => "NOR40070000"
  | .krass => "NOR40069983"
  | .nichtGeregelt | .aufbewahren | .verkaufen | .verkaufOffen => "NOR40069984"
  | _ => "NOR40069982"

def Blatt.url : Blatt → String
  | .keinWarenkauf => linkA `anwendbar
  | .krass => linkA `ruegeAnwendbar
  | .nichtGeregelt | .aufbewahren => linkA `aufbewahrungspflicht
  | .verkaufen | .verkaufOffen => linkA `notverkaufBefugt
  | _ => linkR `folge

def kasten (b : Blatt) : Kasten := { id := b.kurz, text := b.text, nor := b.nor, url := b.url }

def diagramm : Diagramm := zeichnen "Mangel rügen: bis wann?" kasten bild1
def spaetDiagramm : Diagramm := zeichnen "Vielleicht zu spät gerügt: was bleibt?" kasten spaet
def aufbewahrenDiagramm : Diagramm := zeichnen "Beanstandete Ware: aufbewahren oder verkaufen?" kasten bild2

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten zu einem Kauf nach `Maengelruege`, abgeschickt nach `t` Tagen bei einer angemessenen Frist von `f` Tagen, ohne Verzicht des Verkäufers. -/
def lageZu (k : Kauf) (t f : Nat) : Lage1 :=
  { beideUnternehmer := .ofBool k.beideUnternehmer, anwendbar := .ja, krass := .nein, abgeschickt := .ja
    rechtzeitig := .ofBool (Maengelruege.rechtzeitig t f), vorbei := .nein, verzicht := .nein
    arglist := k.verkaeuferVorsatzOderGrobFahrlaessig, vieh := .ofBool k.viehmangelMitVermutungsfrist }

/-- **Satz:** Für jeden Unternehmerkauf sagen die Bilder 1 und 2 ‚Ansprüche verloren‘ genau dann, wenn das Modell zu § 377 verneint, dass sie von § 377 unberührt bleiben,
    ‚offen wegen Arglist‘ genau dann, wenn das Modell offen ist, sonst ‚bleiben‘. -/
theorem ruege_wie_modell (k : Kauf) (t f : Nat) (hb : k.beideUnternehmer = true) :
    (ergebnis (lageZu k t f) = .verloren ↔ Maengelruege.anspruecheBestehenW k t f = .nein) ∧
    (ergebnis (lageZu k t f) = .arglistOffen ↔ Maengelruege.anspruecheBestehenW k t f = .offen) ∧
    (Maengelruege.anspruecheBestehenW k t f = .ja ↔
      ergebnis (lageZu k t f) = .erhalten ∨ ergebnis (lageZu k t f) = .arglistJa ∨ ergebnis (lageZu k t f) = .vieh) := by
  obtain ⟨b, a, v⟩ := k
  subst hb
  cases hr : Maengelruege.rechtzeitig t f <;> cases a <;> cases v <;>
    simp [lageZu, hr, ergebnis, bild1, beweglichFrage, krassFrage, frist, spaet, auswerten, Baum.fragen3, Baum.fragen2, drei, Frage.dreifach, Frage.janein, stelle, Wertung.ofBool,
      Maengelruege.anspruecheBestehenW, Maengelruege.ruegeobliegenheitW, Wertung.und, Wertung.nicht]

/-- **Satz:** Bei einem so krassen Fehlgriff der Lieferung sagt der Baum ‚keine Rüge nötig‘, und das Modell zu § 378 sagt ‚Ansprüche bleiben‘, wie spät auch immer. -/
theorem ruege_krass_wie_378 (l : Lage1) (h1 : l.beideUnternehmer = .ja) (h2 : l.anwendbar = .ja) (h3 : l.krass = .ja) (k : Kauf) (t f : Nat) :
    ergebnis l = .krass ∧ RuegeAliudAufbewahrung.ansprueche378 .andereWare .ja k t f = .ja := by
  refine ⟨?_, rfl⟩
  simp [ergebnis, bild1, beweglichFrage, krassFrage, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, h1, h2, h3]

/-- **Satz:** Beim Verbraucherkauf sagt der Baum ‚§ 377 gilt nicht‘, und das Modell kennt keine Rügeobliegenheit. -/
theorem ruege_verbraucher (l : Lage1) (h : l.beideUnternehmer = .nein) (k : Kauf) (t f : Nat) (hk : k.beideUnternehmer = false) :
    ergebnis l = .verbraucher ∧ Maengelruege.folge k t f = .keineRuegeobliegenheit := by
  refine ⟨?_, Maengelruege.verbraucherkauf_keine_ruegepflicht k hk t f⟩
  simp [ergebnis, bild1, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, h]

/-- **Satz:** Bei lauter ja oder nein sagt Bild 3 ‚aufbewahren‘ oder ‚verkaufen‘ genau dann, wenn das Modell die Pflicht nach § 379 Abs 1 bejaht. -/
theorem aufbewahrung_wie_modell (a b c d e : Bool) :
    let l : Lage2 := ⟨.ofBool a, .ofBool b, .ofBool c, .ofBool d, .ofBool e⟩
    (auswerten l bild2 = .aufbewahren ∨ auswerten l bild2 = .verkaufen) ↔ RuegeAliudAufbewahrung.aufbewahrungspflicht ⟨a, b, c⟩ = some true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- **Satz:** ‚Verkaufen‘ sagt Bild 3 genau dann, wenn das Modell den Notverkauf bejaht (Versteigerung, befugter Unternehmer). -/
theorem notverkauf_wie_modell (a b c d e : Bool) :
    auswerten ⟨.ofBool a, .ofBool b, .ofBool c, .ofBool d, .ofBool e⟩ bild2 = .verkaufen ↔
      RuegeAliudAufbewahrung.notverkaufBefugt ⟨a, b, c⟩ d (.ofBool e) .oeffentlicheVersteigerung false false = .ja := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-! ## Jedes Blatt, das Bild -/

private def l1 (beide anw krass ab rz vb vz ar vh : Wertung) : Lage1 := ⟨beide, anw, krass, ab, rz, vb, vz, ar, vh⟩

/-- **Satz:** Jedes Ergebnis der Bilder 1 und 2 ist erreichbar. -/
theorem ruege_jedes_blatt :
    [l1 .nein .ja .nein .ja .ja .nein .nein .nein .nein, l1 .ja .nein .nein .ja .ja .nein .nein .nein .nein,
      l1 .ja .ja .ja .ja .ja .nein .nein .nein .nein, l1 .ja .ja .nein .ja .ja .nein .nein .nein .nein,
      l1 .ja .ja .nein .ja .offen .nein .nein .nein .nein, l1 .ja .ja .nein .nein .ja .nein .nein .nein .nein,
      l1 .ja .ja .nein .ja .nein .nein .ja .nein .nein, l1 .ja .ja .nein .ja .nein .nein .nein .ja .nein,
      l1 .ja .ja .nein .ja .nein .nein .nein .offen .nein, l1 .ja .ja .nein .nein .nein .ja .nein .nein .ja,
      l1 .ja .ja .nein .nein .nein .ja .nein .nein .nein, l1 .ja .ja .nein .nein .nein .ja .nein .nein .offen].map ergebnis =
      [.verbraucher, .keinWarenkauf, .krass, .erhalten, .rechtzeitigOffen, .jetztSenden, .verzicht, .arglistJa, .arglistOffen, .vieh,
        .verloren, .verzicht] := by
  decide

/-- **Satz:** Jedes Ergebnis von Bild 3 ist erreichbar. -/
theorem aufbewahren_jedes_blatt :
    [(⟨.nein, .ja, .ja, .ja, .ja⟩ : Lage2), ⟨.ja, .ja, .ja, .nein, .ja⟩, ⟨.ja, .ja, .ja, .ja, .ja⟩, ⟨.ja, .ja, .ja, .offen, .ja⟩].map (auswerten · bild2) =
      [.nichtGeregelt, .aufbewahren, .verkaufen, .verkaufOffen] := by
  decide

theorem ruege_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["beide"] ∧
    (spaetDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vieh"] ∧
    (aufbewahrenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["beide"] := by
  decide +kernel

theorem ruege_verlinkt : alleKnotenVerlinkt diagramm = true ∧ alleKnotenVerlinkt spaetDiagramm = true ∧ alleKnotenVerlinkt aufbewahrenDiagramm = true := by decide +kernel

theorem ruege_wohlgeformt : diagramm.Wohlgeformt ∧ spaetDiagramm.Wohlgeformt ∧ aufbewahrenDiagramm.Wohlgeformt := by decide +kernel

theorem ruege_offene_gezeichnet : offeneGezeichnet kasten [bild1, spaet] = true ∧ offeneGezeichnet kasten [bild2] = true := by decide +kernel

end AustrianLawLean.UGB.DiagrammRuege

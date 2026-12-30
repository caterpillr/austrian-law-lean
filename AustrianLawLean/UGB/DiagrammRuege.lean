import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UGB.RuegeAliudAufbewahrung
import AustrianLawLean.UGB.GeschaefteAufbewahrung
import AustrianLawLean.UGB.Warenkauf

/-!
# Entscheidungsbaum ‚Ware als Unternehmer gekauft: Muss ich rügen, und bis wann?‘

Fünf Bilder zu §§ 377 bis 379 und 381 UGB (RIS, geltende Fassung am 30. Dezember 2026, wortgleich in der Fassung zum 2. Jänner 2027:
`NOR40069982`, `NOR40069983`, `NOR40069984`, `NOR40070000`; einen § 380 weist das RIS nicht aus). Bild 1 fragt, ob eine Rügepflicht besteht, Bild 2, ob rechtzeitig angezeigt wurde, Bild 3 und 4 nach den Folgen einer
vielleicht verspäteten Anzeige, Bild 5 nach der Aufbewahrung der beanstandeten Ware und zum Notverkauf.

Rechtsprechung (nur die Rechtssätze gelesen, nicht die Volltexte): RS0122080 zu § 377 Abs 3 (Lieferungen nach dem Vorbild des UN-Kaufrechts, 14 Tage
im Zweifel), RS0014264 (Verbesserungszusage als Verzicht auf die Verspätungseinrede, in der Regel), RS0127766 (grobe Fahrlässigkeit, § 377 Abs 5).
Keine Zahl für die angemessene Frist kommt in einen Kasten: Sie hängt vom Fall ab.

## Nicht modelliert

* Ob ein Geschäft unternehmensbezogen ist (§§ 343 f UGB), die Art der Untersuchung und die Länge der angemessenen Frist: Eingaben.
* Was neben dem Verlust nach § 377 Abs 2 bleibt (etwa Mangelfolgeschäden, Garantie): nur auf der Seite genannt, nicht gerechnet.
* Die Gewährleistungsfrist und die Klage (ABGB): Eine rechtzeitige Anzeige ersetzt sie nicht.
* Das UN-Kaufrecht (Art 1, 6, 38 bis 40, 44, 86; `NOR12034686` ff): Bei Niederlassung des Verkäufers im Ausland sagt der Baum nur ‚offen‘ und nennt den Weg.
* Der Rückgriff nach § 933b ABGB nach einem Weiterverkauf an Verbraucher.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 377 bis 379, 381 UGB als Entscheidungsbäume, OGH RS0014264 | `ruege_wie_modell`, `ruege_krass_wie_378`, `ruege_verbraucher`, `aufbewahrung_wie_modell`, `notverkauf_wie_modell`, `ruege_gruendung`, `ruege_ausland`, `verkaufen_benachrichtigung`

set_option autoImplicit false

namespace AustrianLawLean.UGB.DiagrammRuege

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.UGB.Maengelruege (Kauf)

def linkR (n : Lean.Name) : String := docs `AustrianLawLean.UGB.Maengelruege (`AustrianLawLean.UGB.Maengelruege ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.UGB.RuegeAliudAufbewahrung (`AustrianLawLean.UGB.RuegeAliudAufbewahrung ++ n)
def linkG (n : Lean.Name) : String := docs `AustrianLawLean.UGB.GeschaefteAufbewahrung (`AustrianLawLean.UGB.GeschaefteAufbewahrung ++ n)

inductive Blatt where
  /- Bild 1 -/
  | weiterFrist
  | weiterRest
  | unk
  | gruendung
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
  | viehOffen
  | verloren
  | weiter
  /- Bild 3 -/
  | unkAufbewahren
  | nichtGeregelt
  | aufbewahren
  | verkaufen
  | verkaufOffen
  deriving DecidableEq, Repr

/-! ## Bilder 1 bis 4: Die Mängelrüge -/

structure Lage1 where
  /-- Der Verkäufer hat seine Niederlassung in einem anderen Staat (dann kann das UN-Kaufrecht gelten, Art 1 Abs 1). -/
  ausland : Wertung
  /-- Der Kauf ist für beide Teile ein unternehmensbezogenes Geschäft. -/
  beideUnternehmer : Wertung
  /-- § 343 Abs 3: Ein Mensch hat vor Aufnahme des Betriebs gekauft, um die Voraussetzungen dafür zu schaffen. -/
  gruendung : Wertung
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
def restFrage : Baum Lage1 Blatt :=
  .fragen3 "verzicht" "Gibt der Vertrag\nmehr Zeit, oder hat\nder Verkäufer\nNachbesserung zugesagt\noder versucht?" Lage1.verzicht "NOR40069982" (linkR `folge)
    (.blatt .verzicht)
    (.fragen3 "arglist" "Hat der Verkäufer\nden Mangel absichtlich\noder grob fahrlässig\nverursacht oder\nverschwiegen, und\nbeweisbar?" Lage1.arglist "NOR40069982" (linkR `ruegeobliegenheitW)
      (.blatt .arglistJa) (.blatt .verloren) (.blatt .arglistOffen))
    (.blatt .verzicht)

def spaetInland : Baum Lage1 Blatt :=
  .fragen3 "vieh" "Geht es um einen Tiermangel\nmit gesetzlicher\nVermutungsfrist?" Lage1.vieh "NOR40069982" (linkR `ruegeobliegenheitW)
    (.blatt .vieh)
    (.blatt .weiterRest)
    (.blatt .viehOffen)

def auslandFrage (id : String) (inland : Baum Lage1 Blatt) : Baum Lage1 Blatt :=
  .fragen3 id "Hat der Verkäufer seine\nNiederlassung in einem\nanderen Staat?" Lage1.ausland "NOR12034686" (linkR `folge)
    (.blatt .unk) inland (.blatt .unk)

def spaet : Baum Lage1 Blatt := auslandFrage "ausland" spaetInland

/-- Der Weg nach der Anzeige: rechtzeitig, offen oder zu spät. Nach ‚zu spät‘ folgt Bild 2. -/
def frist : Baum Lage1 Blatt :=
  .fragen2 "abgeschickt" "Haben Sie den Mangel\nschon gemeldet\n(abgeschickt)?" Lage1.abgeschickt "NOR40069982" (linkR `folge) .jetztSenden
    (.fragen3 "rechtzeitig" "War das schnell genug\n(angemessen ab\nUntersuchung, bei spätem\nMangel ab Entdeckung)?" Lage1.rechtzeitig "NOR40069982" (linkR `rechtzeitig)
      (.blatt .erhalten) (.blatt .weiter) (.blatt .rechtzeitigOffen))
    (.fragen3 "vorbei" "Ist die angemessene Frist\nschon abgelaufen?" Lage1.vorbei "NOR40069982" (linkR `rechtzeitig)
      (.blatt .weiter) (.blatt .jetztSenden) (.blatt .weiter))

def krassFrage : Baum Lage1 Blatt :=
  .fragen3 "krass" "Falsche Ware oder Menge,\nso krass, dass der\nVerkäufer nie mit Ihrem\nJa rechnen konnte?" Lage1.krass "NOR40069983" (linkA `ruegeAnwendbar)
    (.blatt .krass) (.blatt .weiterFrist) (.blatt .weiterFrist)

def beweglichFrage : Baum Lage1 Blatt :=
  .fragen3 "beweglich" "Bewegliche Sachen oder\nWertpapiere gekauft,\ngetauscht oder herstellen\nlassen (ohne festen\nEinbau ins Haus)?" Lage1.anwendbar "NOR40070000" (linkA `anwendbar)
    krassFrage (.blatt .keinWarenkauf) krassFrage

def gruendungFrage : Baum Lage1 Blatt :=
  .fragen3 "gruendung" "Sind Sie ein Mensch (keine\nGesellschaft) und haben vor dem\nStart gekauft, um das\nUnternehmen erst einzurichten?" Lage1.gruendung "NOR40069956" (linkG `unternehmensbezogen)
    (.blatt .gruendung) beweglichFrage beweglichFrage

def bild1 : Baum Lage1 Blatt :=
  auslandFrage "ausland"
    (.fragen3 "beide" "Für Ihr Unternehmen (auch als\nöffentliche Einrichtung) gekauft,\nund auch für den Verkäufer\nein Geschäft seines\nUnternehmens?" Lage1.beideUnternehmer "NOR40069982" (linkR `folge)
      gruendungFrage (.blatt .verbraucher) gruendungFrage)

/-- Das ganze Ergebnis: Bild 1, dann die Frist (Bild 2), und bei ‚zu spät‘ weiter mit Bild 3. -/
def ergebnis (l : Lage1) : Blatt :=
  match auswerten l bild1 with
  | .weiterFrist => match auswerten l frist with
    | .weiter => match auswerten l spaet with
      | .weiterRest => auswerten l restFrage
      | b => b
    | b => b
  | b => b

/-! ## Bild 5: Aufbewahren und Notverkauf -/

structure Lage2 where
  ausland : Wertung
  beideUnternehmer : Wertung
  gruendung : Wertung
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

def gruendungFrage2 : Baum Lage2 Blatt :=
  .fragen3 "gruendung" "Sind Sie ein Mensch (keine\nGesellschaft) und haben vor dem\nStart gekauft, um das\nUnternehmen erst einzurichten?" Lage2.gruendung "NOR40069956" (linkG `unternehmensbezogen)
    (.blatt .nichtGeregelt) ortFrage ortFrage

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "ausland" "Hat der Verkäufer seine\nNiederlassung in einem\nanderen Staat?" Lage2.ausland "NOR12034686" (linkA `aufbewahrungspflicht)
    (.blatt .unkAufbewahren)
    (.fragen3 "beide" "Haben beide Seiten das Geschäft\nfür ihr Unternehmen gemacht?" Lage2.beideUnternehmer "NOR40069984" (linkA `aufbewahrungspflicht)
      gruendungFrage2 (.blatt .nichtGeregelt) gruendungFrage2)
    (.blatt .unkAufbewahren)

/-! ## Die Kästen -/

def Blatt.text : Blatt → String
  | .weiterFrist => "Weiter mit Bild 2:\nWar die Anzeige schnell\ngenug?"
  | .weiterRest => "Weiter mit Bild 4:\nVertrag, Nachbesserung,\nAbsicht."
  | .unk => "Offen: Dann gilt oft das\nUN-Kaufrecht statt der\n§§ 377, 378 UGB. Rügen Sie\nsofort und genau. Nach zwei\nJahren ab Übergabe ist in\nder Regel Schluss. Prüfen\nSie, ob der Vertrag es\nausschließt."
  | .gruendung => "Keine Rügepflicht nach\n§ 377 UGB: Der Kauf zum\nEinrichten des Betriebs\nzählt noch nicht als\nunternehmensbezogen. Melden\nSie den Mangel trotzdem\nbald."
  | .verbraucher => "Die Rügepflicht gilt\nnicht: Nicht beide Seiten\nhaben für ihr Unternehmen\ngehandelt. Für Ihre Rechte\ngelten andere Fristen\n(Verbraucher: Seiten zum\nKaufen)."
  | .keinWarenkauf => "Offen: Die Rüge des UGB\npasst hier nicht ohne\nWeiteres. Prüfen Sie Ihren\nVertrag und melden Sie den\nMangel sofort."
  | .krass => "Keine Rüge nötig. Melden\nSie die falsche Lieferung\ntrotzdem sofort, damit\nnichts strittig wird."
  | .erhalten => "Ihre Ansprüche gehen durch\ndie Rügepflicht nicht\nverloren. Die Fristen für\nGewährleistung und Klage\nlaufen trotzdem weiter."
  | .rechtzeitigOffen => "Offen: Was angemessen ist,\nhängt vom Fall ab. Heben\nSie den Nachweis der\nAbsendung auf und\nverfolgen Sie Ihre\nAnsprüche weiter."
  | .jetztSenden => "Jetzt abschicken: Mangel\ngenau beschreiben,\nNachweis aufheben. Die\nAbsendung genügt, auch\nwenn die Nachricht nicht\nankommt. Steht im Vertrag\neine kürzere Frist, halten\nSie diese ein."
  | .verzicht => "Offen: Melden Sie sofort und\nlassen Sie prüfen, ob die\nVerspätung zählt. Nach einer\nZusage oder einem Versuch\nder Nachbesserung hat der\nVerkäufer in der Regel\ndarauf verzichtet."
  | .arglistJa => "Der Verkäufer kann sich\nnicht auf die versäumte Rüge\nberufen, wenn Sie das\nbeweisen. Melden Sie\ntrotzdem jetzt."
  | .arglistOffen => "Offen: Können Sie Absicht\noder grobe Fahrlässigkeit\nbeweisen, hilft die\nversäumte Rüge dem\nVerkäufer nicht. Melden\nSie sofort und lassen Sie\nes prüfen."
  | .vieh => "Bei einem Tiermangel\nmit Vermutungsfrist\nkann sich der\nVerkäufer nicht auf\ndie Rüge berufen.\nDie Vermutung hilft\nnur, wenn Sie sofort\nNachricht geben, einen\nSachverständigen holen\noder Beweissicherung\nbeantragen (§ 926\nABGB). Die\nGewährleistungsfristen\nlaufen trotzdem."
  | .viehOffen => "Offen: Klären Sie, ob\neine Vermutungsfrist\ngilt. Melden Sie den\nMangel sofort und\nlassen Sie das Tier\nuntersuchen oder die\nBeweise sichern\n(§ 926 ABGB)."
  | .verloren => "Kam die Anzeige zu spät,\nsind verloren:\nGewährleistung,\nSchadenersatz wegen des\nMangels selbst und die\nAnfechtung wegen Irrtums\nüber die Mangelfreiheit.\nAndere Ansprüche (etwa\nSchäden an anderen Sachen)\nbitte prüfen lassen."
  | .weiter => "Vielleicht zu spät. Melden\nSie den Mangel trotzdem\njetzt und sehen Sie in\nBild 3 nach, ob Ausnahmen\nhelfen."
  | .unkAufbewahren => "Offen: Dann kann das\nUN-Kaufrecht gelten. Wollen\nSie die Ware zurückweisen,\nerhalten Sie sie angemessen\n(Art 86). Melden Sie sich\nsofort beim Verkäufer."
  | .nichtGeregelt => "Nach § 379 UGB trifft Sie\nkeine Aufbewahrungspflicht.\nLassen Sie die Ware\ntrotzdem nicht verkommen."
  | .aufbewahren => "Bewahren Sie die Ware\neinstweilen auf oder sorgen\nSie dafür."
  | .verkaufen => "Sie dürfen die Ware auf\nRechnung des Verkäufers\nverkaufen lassen, ohne\nAndrohung. Sagen Sie vor\neiner Versteigerung Ort und\nZeit, und melden Sie jeden\nVerkauf sofort (außer\nuntunlich), sonst droht\nSchadenersatz."
  | .verkaufOffen => "Offen: Bewahren Sie die\nWare auf. Ein Notverkauf\nist nur bei drohendem\nVerderb auf dem\nvorgeschriebenen Weg\nerlaubt."

def Blatt.kurz : Blatt → String
  | .weiterFrist => "b-weiter2" | .weiterRest => "b-weiter4" | .unk => "b-unk" | .gruendung => "b-gruendung" | .viehOffen => "b-viehoffen" | .unkAufbewahren => "b-unkaufbew"
  | .verbraucher => "b-verbraucher" | .keinWarenkauf => "b-keinkauf" | .krass => "b-krass"
  | .erhalten => "b-erhalten" | .rechtzeitigOffen => "b-rzoffen" | .jetztSenden => "b-senden" | .verzicht => "b-verzicht"
  | .arglistJa => "b-arglist" | .arglistOffen => "b-arglistoffen" | .vieh => "b-vieh" | .verloren => "b-verloren" | .weiter => "b-weiter"
  | .nichtGeregelt => "b-nichtgeregelt" | .aufbewahren => "b-aufbewahren" | .verkaufen => "b-verkaufen" | .verkaufOffen => "b-verkaufoffen"

def Blatt.nor : Blatt → String
  | .unk => "NOR12034724"
  | .unkAufbewahren => "NOR12034771"
  | .gruendung => "NOR40069956"
  | .keinWarenkauf => "NOR40070000"
  | .krass => "NOR40069983"
  | .nichtGeregelt | .aufbewahren | .verkaufen | .verkaufOffen => "NOR40069984"
  | _ => "NOR40069982"

def Blatt.url : Blatt → String
  | .gruendung => linkG `unternehmensbezogen
  | .unkAufbewahren => linkA `aufbewahrungspflicht
  | .keinWarenkauf => linkA `anwendbar
  | .krass => linkA `ruegeAnwendbar
  | .nichtGeregelt | .aufbewahren => linkA `aufbewahrungspflicht
  | .verkaufen | .verkaufOffen => linkA `notverkaufBefugt
  | _ => linkR `folge

def kasten (b : Blatt) : Kasten := { id := b.kurz, text := b.text, nor := b.nor, url := b.url }

def diagramm : Diagramm := zeichnen "Muss ich den Mangel rügen?" kasten bild1
def fristDiagramm : Diagramm := zeichnen "Rechtzeitig gerügt?" kasten frist
def spaetDiagramm : Diagramm := zeichnen "Vielleicht zu spät gerügt: was bleibt?" kasten spaet
def restDiagramm : Diagramm := zeichnen "Vielleicht zu spät: Vertrag und Verkäufer" kasten restFrage
def aufbewahrenDiagramm : Diagramm := zeichnen "Beanstandete Ware: aufbewahren oder verkaufen?" kasten bild2

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten zu einem Kauf im Inland, nicht zur Gründung, nach `Maengelruege`, abgeschickt nach `t` Tagen bei einer angemessenen Frist von `f` Tagen, ohne Verzicht des Verkäufers. -/
def lageZu (k : Kauf) (t f : Nat) : Lage1 :=
  { ausland := .nein, beideUnternehmer := .ofBool k.beideUnternehmer, gruendung := .nein, anwendbar := .ja, krass := .nein, abgeschickt := .ja
    rechtzeitig := .ofBool (Maengelruege.rechtzeitig t f), vorbei := .nein, verzicht := .nein
    arglist := k.verkaeuferVorsatzOderGrobFahrlaessig, vieh := .ofBool k.viehmangelMitVermutungsfrist }

/-- **Satz:** Für jeden Unternehmerkauf sagen die Bilder 1 bis 4 ‚Ansprüche verloren‘ genau dann, wenn das Modell zu § 377 verneint, dass sie von § 377 unberührt bleiben,
    ‚offen wegen Arglist‘ genau dann, wenn das Modell offen ist, sonst ‚bleiben‘. -/
theorem ruege_wie_modell (k : Kauf) (t f : Nat) (hb : k.beideUnternehmer = true) :
    (ergebnis (lageZu k t f) = .verloren ↔ Maengelruege.anspruecheBestehenW k t f = .nein) ∧
    (ergebnis (lageZu k t f) = .arglistOffen ↔ Maengelruege.anspruecheBestehenW k t f = .offen) ∧
    (Maengelruege.anspruecheBestehenW k t f = .ja ↔
      ergebnis (lageZu k t f) = .erhalten ∨ ergebnis (lageZu k t f) = .arglistJa ∨ ergebnis (lageZu k t f) = .vieh) := by
  obtain ⟨b, a, v⟩ := k
  subst hb
  cases hr : Maengelruege.rechtzeitig t f <;> cases a <;> cases v <;>
    simp [lageZu, hr, ergebnis, bild1, auslandFrage, gruendungFrage, beweglichFrage, krassFrage, frist, spaet, spaetInland, restFrage, auswerten, Baum.fragen3, Baum.fragen2, drei, Frage.dreifach, Frage.janein, stelle, Wertung.ofBool,
      Maengelruege.anspruecheBestehenW, Maengelruege.ruegeobliegenheitW, Wertung.und, Wertung.nicht]

/-- **Satz:** Bei einem so krassen Fehlgriff der Lieferung sagt der Baum ‚keine Rüge nötig‘, und das Modell zu § 378 sagt ‚Ansprüche bleiben‘, wie spät auch immer. -/
theorem ruege_krass_wie_378 (l : Lage1) (ha : l.ausland = .nein) (hg : l.gruendung = .nein) (h1 : l.beideUnternehmer = .ja) (h2 : l.anwendbar = .ja) (h3 : l.krass = .ja) (k : Kauf) (t f : Nat) :
    ergebnis l = .krass ∧ RuegeAliudAufbewahrung.ansprueche378 .andereWare .ja k t f = .ja := by
  refine ⟨?_, rfl⟩
  simp [ergebnis, bild1, auslandFrage, gruendungFrage, beweglichFrage, krassFrage, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, ha, hg, h1, h2, h3]

/-- **Satz:** Beim Verbraucherkauf sagt der Baum ‚§ 377 gilt nicht‘, und das Modell kennt keine Rügeobliegenheit. -/
theorem ruege_verbraucher (l : Lage1) (ha : l.ausland = .nein) (h : l.beideUnternehmer = .nein) (k : Kauf) (t f : Nat) (hk : k.beideUnternehmer = false) :
    ergebnis l = .verbraucher ∧ Maengelruege.folge k t f = .keineRuegeobliegenheit := by
  refine ⟨?_, Maengelruege.verbraucherkauf_keine_ruegepflicht k hk t f⟩
  simp [ergebnis, bild1, auslandFrage, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, ha, h]

/-- **Satz:** Beim Kauf zur Gründung sagt der Baum ‚keine Rügepflicht‘, das Modell zu § 343 Abs 3 nennt das Geschäft nicht unternehmensbezogen, und ohne beiderseits unternehmensbezogenes Geschäft kennt das Modell zu § 377 keine Rügeobliegenheit. -/
theorem ruege_gruendung (l : Lage1) (ha : l.ausland = .nein) (h : l.beideUnternehmer = .ja) (hg : l.gruendung = .ja)
    (les : GeschaefteAufbewahrung.Lesart) (b p : Wertung) (k : Kauf) (t f : Nat) (hk : k.beideUnternehmer = false) :
    ergebnis l = .gruendung ∧ GeschaefteAufbewahrung.unternehmensbezogen les true b p = .nein ∧ Maengelruege.folge k t f = .keineRuegeobliegenheit := by
  refine ⟨?_, rfl, Maengelruege.verbraucherkauf_keine_ruegepflicht k hk t f⟩
  simp [ergebnis, bild1, auslandFrage, gruendungFrage, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, ha, h, hg]

/-- **Satz:** Liegt die Niederlassung des Verkäufers (vielleicht) im Ausland, sagen die Bilder ‚offen‘: Bilder 1, 3 und 5 entscheiden dann nichts nach dem UGB. -/
theorem ruege_ausland (l : Lage1) (h : l.ausland ≠ .nein) (m : Lage2) (hm : m.ausland ≠ .nein) :
    ergebnis l = .unk ∧ auswerten l spaet = .unk ∧ auswerten m bild2 = .unkAufbewahren := by
  have key : ∀ (b : Baum Lage1 Blatt), auswerten l (auslandFrage "ausland" b) = .unk := by
    intro b
    cases hl : l.ausland
    case nein => exact absurd hl h
    all_goals simp [auslandFrage, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, hl]
  refine ⟨?_, key _, ?_⟩
  · unfold ergebnis bild1
    rw [key]
  · cases hl : m.ausland
    case nein => exact absurd hl hm
    all_goals simp [bild2, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, hl]

/-- **Satz:** Zum Kasten ‚verkaufen‘: Nach § 373 Abs 5 ist vor einer öffentlichen Versteigerung und nach jedem vollzogenen Verkauf zu benachrichtigen, wenn das nicht untunlich ist. -/
theorem verkaufen_benachrichtigung :
    Warenkauf.benachrichtigungPflicht .oeffentlicheVersteigerung .nein .vorVersteigerung = .ja ∧
    (∀ art, Warenkauf.benachrichtigungPflicht art .nein .nachVerkauf = .ja) := by
  refine ⟨by decide, fun art => ?_⟩
  cases art <;> decide

/-- **Satz:** Bei Verkäufer im Inland, ohne Gründungskauf und lauter ja oder nein sagt Bild 5 ‚aufbewahren‘ oder ‚verkaufen‘ genau dann, wenn das Modell die Pflicht nach § 379 Abs 1 bejaht. -/
theorem aufbewahrung_wie_modell (a b c d e : Bool) :
    let l : Lage2 := ⟨.nein, .ofBool a, .nein, .ofBool b, .ofBool c, .ofBool d, .ofBool e⟩
    (auswerten l bild2 = .aufbewahren ∨ auswerten l bild2 = .verkaufen) ↔ RuegeAliudAufbewahrung.aufbewahrungspflicht ⟨a, b, c⟩ = some true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- **Satz:** ‚Verkaufen‘ sagt Bild 5 genau dann, wenn das Modell den Notverkauf bejaht (Versteigerung, befugter Unternehmer). -/
theorem notverkauf_wie_modell (a b c d e : Bool) :
    auswerten ⟨.nein, .ofBool a, .nein, .ofBool b, .ofBool c, .ofBool d, .ofBool e⟩ bild2 = .verkaufen ↔
      RuegeAliudAufbewahrung.notverkaufBefugt ⟨a, b, c⟩ d (.ofBool e) .oeffentlicheVersteigerung false false = .ja := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-! ## Jedes Blatt, das Bild -/

private def l1 (aus beide gr anw krass ab rz vb vz ar vh : Wertung) : Lage1 := ⟨aus, beide, gr, anw, krass, ab, rz, vb, vz, ar, vh⟩

/-- **Satz:** Jedes Ergebnis der Bilder 1 bis 4 ist erreichbar. -/
theorem ruege_jedes_blatt :
    [l1 .ja .ja .nein .ja .nein .ja .ja .nein .nein .nein .nein, l1 .nein .nein .nein .ja .nein .ja .ja .nein .nein .nein .nein,
      l1 .nein .ja .ja .ja .nein .ja .ja .nein .nein .nein .nein, l1 .nein .ja .nein .nein .nein .ja .ja .nein .nein .nein .nein,
      l1 .nein .ja .nein .ja .ja .ja .ja .nein .nein .nein .nein, l1 .nein .ja .nein .ja .nein .ja .ja .nein .nein .nein .nein,
      l1 .nein .ja .nein .ja .nein .ja .offen .nein .nein .nein .nein, l1 .nein .ja .nein .ja .nein .nein .ja .nein .nein .nein .nein,
      l1 .nein .ja .nein .ja .nein .ja .nein .nein .ja .nein .nein, l1 .nein .ja .nein .ja .nein .ja .nein .nein .nein .ja .nein,
      l1 .nein .ja .nein .ja .nein .ja .nein .nein .nein .offen .nein, l1 .nein .ja .nein .ja .nein .nein .nein .ja .nein .nein .ja,
      l1 .nein .ja .nein .ja .nein .nein .nein .ja .nein .nein .nein, l1 .nein .ja .nein .ja .nein .nein .nein .ja .nein .nein .offen].map ergebnis =
      [.unk, .verbraucher, .gruendung, .keinWarenkauf, .krass, .erhalten, .rechtzeitigOffen, .jetztSenden, .verzicht, .arglistJa, .arglistOffen, .vieh,
        .verloren, .viehOffen] := by
  decide

/-- **Satz:** Jedes Ergebnis von Bild 5 ist erreichbar. -/
theorem aufbewahren_jedes_blatt :
    [(⟨.ja, .ja, .nein, .ja, .ja, .ja, .ja⟩ : Lage2), ⟨.nein, .nein, .nein, .ja, .ja, .ja, .ja⟩, ⟨.nein, .ja, .nein, .ja, .ja, .nein, .ja⟩,
      ⟨.nein, .ja, .nein, .ja, .ja, .ja, .ja⟩, ⟨.nein, .ja, .nein, .ja, .ja, .offen, .ja⟩].map (auswerten · bild2) =
      [.unkAufbewahren, .nichtGeregelt, .aufbewahren, .verkaufen, .verkaufOffen] := by
  decide

theorem ruege_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausland"] ∧
    (fristDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["abgeschickt"] ∧
    (spaetDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausland"] ∧
    (restDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verzicht"] ∧
    (aufbewahrenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausland"] := by
  decide +kernel

theorem ruege_verlinkt : alleKnotenVerlinkt diagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true ∧ alleKnotenVerlinkt spaetDiagramm = true ∧ alleKnotenVerlinkt restDiagramm = true ∧ alleKnotenVerlinkt aufbewahrenDiagramm = true := by decide +kernel

theorem ruege_wohlgeformt : diagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt ∧ spaetDiagramm.Wohlgeformt ∧ restDiagramm.Wohlgeformt ∧ aufbewahrenDiagramm.Wohlgeformt := by decide +kernel

theorem ruege_offene_gezeichnet : offeneGezeichnet kasten [bild1, frist, spaet, restFrage] = true ∧ offeneGezeichnet kasten [bild2] = true := by decide +kernel

end AustrianLawLean.UGB.DiagrammRuege

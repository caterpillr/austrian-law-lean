import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.ABGB.ErwachsenenschutzBehandlung
import AustrianLawLean.PatVG.Patientenverfuegung

/-!
# Entscheidungsbaum ‚Jemand kann nicht mehr selbst entscheiden‘

Fünf Bilder: (1) und (2) wer für die Person handeln darf (§§ 245, 260 bis 271 ABGB), (3) ärztliche Behandlung (§§ 252 bis 254, `NOR40193058` bis `NOR40193060`),
(4) Umzug (§ 250 Abs 2, § 257, `NOR40193056`, `NOR40193063`), (5) Patientenverfügung (§§ 3 bis 10 PatVG). Stand 30. Dezember 2026.

Die Texte der §§ 239 bis 276 ABGB und der §§ 1 bis 12, 18, 18a PatVG wurden am 29. Dezember 2026 im RIS gelesen. § 18a PatVG (`NOR40211871`): Die
Frist von acht Jahren gilt auch für Verfügungen, die bei Inkrafttreten der PatVG-Novelle 2018 schon errichtet waren.

## Rechtsprechung

Die Entscheidungen zur Dauer der gerichtlichen Erwachsenenvertretung stehen in `ABGB.Erwachsenenschutz` (RS0143702, RS0143717). Für die Bäume wurde keine weitere
Rechtsprechung abgefragt; die Weichen zum Umzug und zur Ablehnung folgen dem Wortlaut der §§ 250 und 257 ABGB.

## Befunde

* **Befund:** Bei festgestellten Antworten nennt Bild 1 und 2 dieselbe Art der Erwachsenenvertretung wie `welcheArt` (`vertretung_art_wie_modell`).
* **Befund:** Bild 3 liefert die Zustimmung wie `Behandlung.zustimmung` (`vertretung_behandlung_wie_modell`), Bild 4 den Wohnort wie `wohnort`
  (`vertretung_wohnort_wie_modell`), Bild 5 den Status wie `status` (`vertretung_verfuegung_wie_modell`).

## Zweifel

* Ob die Person noch entscheiden, wählen oder eine Vollmacht errichten kann, ist eine Feststellung; die Bilder fragen sie ab.
* Bei einer Patientenverfügung aus der Zeit vor der Novelle 2018 (damals fünf Jahre Frist) sagt § 18a nichts dazu, ob eine schon abgelaufene Verfügung wieder
  verbindlich wurde; die Seite nennt das offen.

## Nicht modelliert

* Die Verfahren bei Gericht (AußStrG), Entschädigung und Haftung, Sterilisation und Forschung (§§ 255, 256), Kontakte und Verschwiegenheit (§§ 247, 248),
  Rechtsgeschäfte und Vermögen (§§ 242, 258).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 245, 250, 252 bis 254, 257, 260 bis 271 ABGB, §§ 3 bis 10 PatVG (Entscheidungsbaum Vertretung) | `vertretung_art_wie_modell`, `vertretung_behandlung_wie_modell`, `vertretung_wohnort_wie_modell`, `vertretung_verfuegung_wie_modell`, `vertretung_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammVertretung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.ABGB.Erwachsenenschutz (Art welcheArt)
open AustrianLawLean.ABGB.ErwachsenenschutzBehandlung (Behandlung Zustimmung WohnortErg wohnort)
open AustrianLawLean.PatVG.Patientenverfuegung (Verfuegung Status status)

def nor245 : String := "NOR40193051"
def nor260 : String := "NOR40193066"
def nor262 : String := "NOR40193068"
def nor264 : String := "NOR40193070"
def nor268 : String := "NOR40193023"
def nor271 : String := "NOR40193026"
def nor252 : String := "NOR40193058"
def nor253 : String := "NOR40193059"
def nor254 : String := "NOR40193060"
def nor250 : String := "NOR40193056"
def nor257 : String := "NOR40193063"
def norPV4 : String := "NOR40077276"
def norPV6 : String := "NOR40211861"
def norPV7 : String := "NOR40211862"
def norPV10 : String := "NOR40077282"

def linkArt : String := docs `AustrianLawLean.ABGB.Erwachsenenschutz `AustrianLawLean.ABGB.Erwachsenenschutz.welcheArt
def linkEntsteht : String := docs `AustrianLawLean.ABGB.Erwachsenenschutz `AustrianLawLean.ABGB.Erwachsenenschutz.entstanden
def linkForm : String := docs `AustrianLawLean.ABGB.Erwachsenenschutz `AustrianLawLean.ABGB.Erwachsenenschutz.Form.erfuellt
def linkBeh : String := docs `AustrianLawLean.ABGB.ErwachsenenschutzBehandlung `AustrianLawLean.ABGB.ErwachsenenschutzBehandlung.Behandlung.zustimmung
def linkWohnort : String := docs `AustrianLawLean.ABGB.ErwachsenenschutzBehandlung `AustrianLawLean.ABGB.ErwachsenenschutzBehandlung.wohnort
def linkPV : String := docs `AustrianLawLean.PatVG.Patientenverfuegung `AustrianLawLean.PatVG.Patientenverfuegung.status

/-- Zwei sichtbare Antworten: Nur ein sicheres Ja führt zum ersten Ast, sonst zum zweiten. -/
def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-! ## Erstes Bild: Wer darf für die Person handeln? -/

structure LageW where
  /-- Braucht die Person wegen Krankheit oder Beeinträchtigung für diese Angelegenheit Vertretung? -/
  beeintraechtigt : Wertung := .offen
  /-- Gibt es schon eine wirksame Vertretung (Vorsorgefall oder Erwachsenenvertretung eingetragen, oder gerichtlich bestellt)? -/
  vertreten : Wertung := .offen
  /-- Gibt es eine errichtete, aber noch nicht wirksame Vorsorgevollmacht für diese Angelegenheit? -/
  vollmacht : Wertung := .offen
  /-- § 264, § 268: Kann und will die Person noch selbst eine Vorsorgevollmacht errichten? -/
  errichten : Wertung := .offen
  /-- § 264: Versteht sie eine Bevollmächtigung in Grundzügen und will jemanden wählen? -/
  waehlen : Wertung := .offen
  /-- § 264: Gibt es eine nahestehende Person dafür? -/
  nahe : Wertung := .offen
  /-- § 268 Abs 2: Gibt es nächste Angehörige? -/
  angehoerige : Wertung := .offen
  /-- § 268 Abs 1 Z 4: eingetragener Widerspruch? -/
  widerspruch : Wertung := .offen

inductive BlattW where
  | selbst
  | unklar
  | vertreten
  | registrieren
  | vorsorge
  | weiter
  | gewaehlt
  | keinWahl
  | gesetzlich
  | gerichtlich
  deriving DecidableEq, Repr

def werBaum : Baum LageW BlattW :=
  .fragen3 "bedarf" "Kann die Person diese Sache wegen\nKrankheit oder Beeinträchtigung\nnicht ohne Nachteil selbst regeln?" LageW.beeintraechtigt nor271 linkArt
    (.fragen2 "vertreten" "Ist schon eine Vertretung im\nVerzeichnis eingetragen oder\nvom Gericht bestellt?" LageW.vertreten nor245 linkEntsteht .unklar (.blatt .vertreten)
      (.fragen2 "vv" "Hat die Person dafür eine\nVorsorgevollmacht errichtet?" LageW.vollmacht nor260 linkForm .unklar (.blatt .registrieren)
        (.fragen2 "errichten" "Kann und will sie noch selbst\neine Vorsorgevollmacht errichten?" LageW.errichten nor262 linkForm .unklar (.blatt .vorsorge) (.blatt .weiter))))
    (.blatt .selbst) (.blatt .unklar)

/-- Zweiter Teil: wenn keine Vorsorgevollmacht mehr möglich ist. -/
def erwBaum : Baum LageW BlattW :=
  .fragen3 "waehlen" "Versteht die Person in Grundzügen,\nwas eine Vollmacht ist, und will sie\njemanden als Vertretung wählen?" LageW.waehlen nor264 linkArt
    (.fragen2 "nahe" "Gibt es eine nahestehende\nPerson, die sie wählen will?" LageW.nahe nor264 linkArt .unklar (.blatt .gewaehlt) (.blatt .keinWahl))
    (.fragen2 "angeh" "Gibt es Eltern, Großeltern,\nerwachsene Kinder oder Enkel,\nGeschwister, Nichten, Neffen,\nEhe- oder eingetragene Partner,\nPartner (3 Jahre im Haushalt)\noder Genannte?" LageW.angehoerige nor268 linkArt .unklar
      (.fragen2 "wider" "Ist ein Widerspruch der Person\nim Verzeichnis eingetragen?" LageW.widerspruch nor268 linkArt .unklar (.blatt .gerichtlich) (.blatt .gesetzlich))
      (.blatt .gerichtlich))
    (.blatt .unklar)

/-- Beide Teile hintereinander. -/
def werGesamt (l : LageW) : BlattW :=
  match auswerten l werBaum with
  | .weiter => auswerten l erwBaum
  | b => b

def BlattW.kasten : BlattW → Kasten
  | .selbst => { id := "w-selbst", text := "Person entscheidet\nselbst. Jetzt\nvorsorgen:\nVorsorgevollmacht.", nor := nor262, url := linkForm }
  | .unklar => { id := "w-unkl", text := "Offen: Schutzverein,\nNotar oder Anwalt\nfragen. Eilt es:\nbeim Bezirks-\ngericht anregen.", nor := nor271, url := linkArt }
  | .vertreten => { id := "w-vertr", text := "Sie handelt, aber\nnur in ihrem\nBereich. Anderes\nweiter klären.", nor := nor245, url := linkEntsteht }
  | .registrieren => { id := "w-reg", text := "Wirkt erst, wenn der\nVorsorgefall einge-\ntragen ist: Notar,\nAnwalt oder Verein.", nor := nor245, url := linkEntsteht }
  | .vorsorge => { id := "w-vors", text := "Vorsorgevollmacht:\nselbst, schriftlich\nvor Notar, Anwalt\noder Verein.\nNicht warten.", nor := nor262, url := linkForm }
  | .weiter => { id := "w-weiter", text := "Weiter mit\nBild 2", art := .zwischen, nor := nor264, url := linkArt }
  | .gewaehlt => { id := "w-gew", text := "Gewählte Erwachsenen-\nvertretung: Vereinbarung\nschriftlich vor Notar,\nRechtsanwalt oder Schutz-\nverein, dann Eintragung.", nor := nor264, url := linkArt }
  | .keinWahl => { id := "w-kw", text := "Offen: Niemand zum\nWählen. Mit dem Schutz-\nverein beraten; sonst beim\nBezirksgericht anregen.", nor := nor264, url := linkArt }
  | .gesetzlich => { id := "w-ges", text := "Gesetzliche Erwachsenen-\nvertretung: Angehörige\nlassen sie eintragen\n(Notar, Anwalt, Verein).\nEndet nach 3 Jahren,\nwenn nicht neu eingetragen.", nor := nor268, url := linkArt }
  | .gerichtlich => { id := "w-ger", text := "Gerichtliche Erwachsenen-\nvertretung: beim Bezirks-\ngericht am Wohnort der\nPerson anregen.\nSie selbst kann beantragen.", nor := nor271, url := linkArt }

/-! ## Drittes Bild: Ärztliche Behandlung -/

structure LageB where
  /-- Ist die Person nicht entscheidungsfähig? (Im Zweifel ist sie es, § 24 Abs 2.) -/
  unfaehig : Wertung := .offen
  /-- § 253 Abs 4: verbindliche Patientenverfügung gegen diese Behandlung ohne Hinweis auf Unwirksamkeit. -/
  verfuegung : Wertung := .offen
  /-- § 253 Abs 3: Gefahr durch Verzögerung. -/
  notfall : Wertung := .offen
  /-- Gibt es eine Vertretung mit dem Bereich medizinische Behandlung? -/
  vertreter : Wertung := .offen
  /-- § 254 Abs 1: Gibt die Person zu erkennen, dass sie ablehnt? -/
  lehntAb : Wertung := .offen

inductive BlattB where
  | selbst
  | unterbleibt
  | pvUnklar
  | pruefen
  | notfall
  | fehlt
  | vertreter
  | mitGericht
  deriving DecidableEq, Repr

def behandlungBaum : Baum LageB BlattB :=
  sicherJa "unf" "Steht fest, dass sie\nauch mit Hilfe nicht\nentscheiden kann?" LageB.unfaehig nor252 linkBeh
    (.fragen3 "pv" "Verbietet eine\nverbindliche Patienten-\nverfügung das?" LageB.verfuegung nor253 linkBeh (.blatt .unterbleibt)
      (.fragen2 "not" "Wäre Warten gefährlich\n(Leben, Gesundheit,\nstarke Schmerzen)?" LageB.notfall nor253 linkBeh .pruefen (.blatt .notfall)
        (.fragen3 "vm" "Gibt es eine Vertretung für\nmedizinische Behandlungen?" LageB.vertreter nor253 linkBeh
          (.fragen2 "ab" "Zeigt die Person, dass sie die\nBehandlung nicht will?" LageB.lehntAb nor254 linkBeh .pruefen (.blatt .mitGericht) (.blatt .vertreter))
          (.blatt .fehlt) (.blatt .pruefen)))
      (.blatt .pvUnklar))
    (.blatt .selbst)

def BlattB.kasten : BlattB → Kasten
  | .selbst => { id := "b-selbst", text := "Offen: Sie entscheidet\nselbst, solange sie kann.\nDas klärt die Ärztin oder\nder Arzt. Notfall: Ärzte\nhandeln sofort, Verfügung\ntrotzdem zeigen.", nor := nor252, url := linkBeh }
  | .unterbleibt => { id := "b-unt", text := "Behandlung muss\nunterbleiben.", nor := nor253, url := linkBeh }
  | .pvUnklar => { id := "b-pvu", text := "Offen: Im Spital klären,\nob es eine wirksame\nVerfügung gibt. Mitbringen.\nGefährdet die Suche Leben\noder Gesundheit, wird\ngleich versorgt.", nor := nor253, url := linkBeh }
  | .pruefen => { id := "b-pr", text := "Offen: Im Spital\nklären. Verfügung\nund Vollmacht\nmitbringen.", nor := nor253, url := linkBeh }
  | .notfall => { id := "b-not", text := "Ärzte dürfen sofort\nbehandeln. Dauert\nes länger: Vertretung\noder Gericht.", nor := nor253, url := linkBeh }
  | .fehlt => { id := "b-fehlt", text := "Offen: Zustimmung fehlt.\nAngehörige lassen eine\nVertretung bei Notar,\nAnwalt oder Verein\neintragen, wenn die Person\nnicht widersprochen hat;\nsonst beim Bezirksgericht\nanregen.", nor := nor253, url := linkBeh }
  | .vertreter => { id := "b-vert", text := "Vertretung entscheidet\nnach dem Willen der\nPerson. Verweigert sie\ngegen diesen: Gericht.", nor := nor253, url := linkBeh }
  | .mitGericht => { id := "b-ger", text := "Nur mit Genehmi-\ngung des Gerichts.", nor := nor254, url := linkBeh }

/-! ## Viertes Bild: Umzug -/

structure LageU where
  /-- § 257 Abs 1: Ist die Person nicht entscheidungsfähig? -/
  unfaehig : Wertung := .offen
  /-- § 257 Abs 2: Vertretung mit diesem Bereich und Umzug zum Wohl nötig? -/
  noetig : Wertung := .offen
  /-- § 250 Abs 2: Gibt die Person zu erkennen, dass sie den Umzug ablehnt? -/
  lehntAb : Wertung := .offen
  /-- § 250 Abs 2: Wäre ihr Wohl sonst erheblich gefährdet? -/
  gefaehrdet : Wertung := .offen
  /-- § 257 Abs 3, 4: Umzug nur vorübergehend, oder Vorsorgevollmacht und kein dauerhafter Umzug ins Ausland: keine Genehmigung nötig. -/
  voruebergehendOderVollmacht : Wertung := .offen
  /-- Liegt die gerichtliche Genehmigung vor? -/
  genehmigt : Wertung := .offen
  /-- § 257 Abs 3 Satz 2: Kann die Person zurück? -/
  rueckkehr : Wertung := .offen

inductive BlattU where
  | selbst
  | nicht
  | vertreter
  | nachGericht
  | vorlaeufig
  | warten
  | abgelehnt
  deriving DecidableEq, Repr

/-- Zwei sichtbare Antworten: Nur ein sicheres Nein führt zum ersten Ast, sonst zum zweiten. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-- Nach § 250 Abs 2: Umzug gegen erkennbaren Willen nur, wenn das Wohl sonst erheblich gefährdet ist; die Genehmigung nach § 257 Abs 3 gilt weiter. -/
def umzugGenehmigungBaum : Baum LageU BlattU :=
  sicherJa "kurz" "Nur vorübergehend? Oder\nVorsorgevollmacht und\nnicht ins Ausland?" LageU.voruebergehendOderVollmacht nor257 linkWohnort (.blatt .vertreter)
    (sicherJa "gen" "Hat das Gericht den Umzug\nschon genehmigt?" LageU.genehmigt nor257 linkWohnort (.blatt .nachGericht)
      (sicherJa "rueck" "Kann die Person zurück\n(Wohnung bleibt)?" LageU.rueckkehr nor257 linkWohnort (.blatt .vorlaeufig) (.blatt .warten)))

def umzugBaum : Baum LageU BlattU :=
  sicherJa "unf" "Steht fest, dass die Person über\nden Umzug nicht selbst\nentscheiden kann?" LageU.unfaehig nor257 linkWohnort
    (sicherJa "noetig" "Ist die Vertretung dafür\nzuständig und der Umzug\nzum Wohl nötig?" LageU.noetig nor257 linkWohnort
      (sicherNein "lehnt" "Zeigt die Person, dass sie\nnicht umziehen will?" LageU.lehntAb nor250 linkWohnort umzugGenehmigungBaum
        (sicherJa "gef" "Steht fest, dass ihr Wohl sonst\nerheblich gefährdet wäre?" LageU.gefaehrdet nor250 linkWohnort umzugGenehmigungBaum (.blatt .abgelehnt)))
      (.blatt .nicht))
    (.blatt .selbst)

def BlattU.kasten : BlattU → Kasten
  | .selbst => { id := "u-selbst", text := "Die Person entscheidet\nselbst, wo sie wohnt.", nor := nor257, url := linkWohnort }
  | .nicht => { id := "u-nicht", text := "Offen: Sie darf das\nnicht entscheiden.\nUnklar? Vorher beim\nGericht fragen.", nor := nor257, url := linkWohnort }
  | .vertreter => { id := "u-vert", text := "Vertretung darf\nentscheiden. Person\nvorher anhören.", nor := nor257, url := linkWohnort }
  | .nachGericht => { id := "u-ger", text := "Vertretung darf\nentscheiden.", nor := nor257, url := linkWohnort }
  | .vorlaeufig => { id := "u-vorl", text := "Vorläufig möglich.\nGenehmigung beim\nGericht holen.", nor := nor257, url := linkWohnort }
  | .warten => { id := "u-warten", text := "Offen: Erst auf die\nGenehmigung warten.", nor := nor257, url := linkWohnort }
  | .abgelehnt => { id := "u-nein", text := "Offen: Gegen ihren Willen\ndarf die Vertretung das nicht,\nsolange nicht feststeht, dass ihr\nWohl sonst erheblich gefährdet\nist. Rat: Erwachsenenschutz-\nverein.", nor := nor250, url := linkWohnort }

/-! ## Fünftes Bild: Patientenverfügung -/

structure LagePV where
  /-- § 10 Abs 2: widerrufen oder zu erkennen gegeben. -/
  widerrufen : Wertung := .offen
  /-- § 3: höchstpersönlich und bei Entscheidungsfähigkeit errichtet. -/
  errichtet : Wertung := .offen
  /-- § 10 Abs 1: unfrei, strafbarer Inhalt oder Medizin wesentlich geändert. -/
  unwirksam : Wertung := .offen
  /-- §§ 4, 5: aufgeklärt, konkret, Folgen eingeschätzt. -/
  inhalt : Wertung := .offen
  /-- § 6: Form und Belehrung. -/
  form : Wertung := .offen
  /-- § 7 Abs 1: innerhalb der Frist. -/
  frist : Wertung := .offen
  /-- § 7 Abs 5: Entscheidungsfähigkeit vor Fristablauf verloren. -/
  verlust : Wertung := .offen

inductive BlattPV where
  | keine
  | unwirksam
  | verbindlich
  | beachtlich
  | offen
  deriving DecidableEq, Repr

def verfuegungBaum : Baum LagePV BlattPV :=
  .fragen2 "selbst" "Hat die Person sie selbst und bei\nklarem Verstand errichtet?" LagePV.errichtet norPV4 linkPV .offen
    (.fragen2 "wid" "Hat die Person sie widerrufen\noder gezeigt, dass sie nicht\nmehr gelten soll?" LagePV.widerrufen norPV10 linkPV .offen (.blatt .unwirksam)
      (.fragen3 "unw" "Unfrei oder nicht ernst gemeint\n(Irrtum, List, Täuschung, Zwang),\nstrafbar, oder hat sich die\nMedizin wesentlich geändert?" LagePV.unwirksam norPV10 linkPV (.blatt .unwirksam)
        (.fragen2 "inh" "Vom Arzt aufgeklärt und bestätigt,\nBehandlungen klar beschrieben,\nFolgen erkannt?" LagePV.inhalt norPV4 linkPV .offen
          (.fragen2 "form" "Schriftlich mit Datum und belehrt\nvor Notar, Rechtsanwalt, Patienten-\nvertretung oder Schutzverein?" LagePV.form norPV6 linkPV .offen
            (.fragen2 "frist" "Keine 8 Jahre her (oder kürzere\nselbst gewählte Frist), seit\nErrichtung oder Erneuerung?" LagePV.frist norPV7 linkPV .offen (.blatt .verbindlich)
              (.fragen2 "verl" "Konnte die Person schon vor\nFristablauf nicht mehr\nentscheiden?" LagePV.verlust norPV7 linkPV .offen (.blatt .verbindlich) (.blatt .beachtlich)))
            (.blatt .beachtlich))
          (.blatt .beachtlich))
        (.blatt .offen)))
    (.blatt .keine)

def BlattPV.kasten : BlattPV → Kasten
  | .keine => { id := "p-keine", text := "Keine Patientenverfügung\nim Sinn des Gesetzes.\nDer Wille der Person\nzählt trotzdem.", nor := norPV4, url := linkPV }
  | .unwirksam => { id := "p-unw", text := "Unwirksam. Es entscheidet\nder Wille der Person\nheute oder die Vertretung.", nor := norPV10, url := linkPV }
  | .verbindlich => { id := "p-verb", text := "Verbindlich: Die abgelehnte\nBehandlung unterbleibt.\nIm Notfall wird gesucht,\nsoweit die Zeit reicht.", nor := norPV6, url := linkPV }
  | .beachtlich => { id := "p-beach", text := "Nicht verbindlich, aber zu\nberücksichtigen. Zeigen Sie\nsie Ärzten und Vertretung.", nor := norPV6, url := linkPV }
  | .offen => { id := "p-off", text := "Offen: Verfügung dem Arzt\nzeigen und die Wirkung\nklären lassen.", nor := norPV10, url := linkPV }

def werDiagramm : Diagramm := zeichnen "Wer darf für die Person handeln?\nUnklar? Beim Erwachsenenschutzverein klären." BlattW.kasten werBaum
def erwDiagramm : Diagramm := zeichnen "Erwachsenenvertretung: welche Art?\nUnklar? Beim Erwachsenenschutzverein klären." BlattW.kasten erwBaum
def behandlungDiagramm : Diagramm := zeichnen "Ärztliche Behandlung: Wer entscheidet?\nUnklar? Im Spital nachfragen." BlattB.kasten behandlungBaum
def umzugDiagramm : Diagramm := zeichnen "Umzug ins Heim oder anderswo: Wer entscheidet?" BlattU.kasten umzugBaum
def verfuegungDiagramm : Diagramm := zeichnen "Patientenverfügung: verbindlich?\nUnklar? Dem Arzt zeigen und klären." BlattPV.kasten verfuegungBaum

/-! ## Vergleich mit dem Modell -/

def BlattW.art : BlattW → Option Art
  | .vorsorge => some .vorsorgevollmacht
  | .registrieren => some .vorsorgevollmacht
  | .gewaehlt => some .gewaehlt
  | .gesetzlich => some .gesetzlich
  | .gerichtlich => some .gerichtlich
  | _ => none

/-- **Satz:** Ist die Person beeinträchtigt, weder vertreten noch durch eine Vorsorgevollmacht abgedeckt und errichtet sie keine, so nennt Bild 1 und 2 dieselbe Art wie
`welcheArt` (gewählt, gesetzlich, gerichtlich oder keine). -/
theorem vertretung_art_wie_modell (w n a u : Bool) :
    (werGesamt { beeintraechtigt := .ja, vertreten := .nein, vollmacht := .nein, errichten := .nein, waehlen := .ofBool w, nahe := .ofBool n, angehoerige := .ofBool a, widerspruch := .ofBool u }).art =
      welcheArt { kannWaehlen := w, willWaehlen := w, nahestehendePerson := n, naechsterAngehoeriger := a, widerspruchRegistriert := u } := by
  cases w <;> cases n <;> cases a <;> cases u <;> decide

def BlattB.zustimmung : BlattB → Option Zustimmung
  | .selbst => some .patientSelbst
  | .unterbleibt => some .unterbleibt
  | .notfall => some .keineZustimmungNoetigNotfall
  | .fehlt => some .zustimmungFehlt
  | .vertreter => some .vertreter
  | .mitGericht => some .vertreterMitGericht
  | .pvUnklar => none
  | .pruefen => none

/-- **Satz:** Bei festgestellten Antworten liefert Bild 3 die Zustimmung nach `Behandlung.zustimmung`. -/
theorem vertretung_behandlung_wie_modell (unf pv not_ vm ab : Bool) :
    (auswerten { unfaehig := .ofBool unf, verfuegung := .ofBool pv, notfall := .ofBool not_, vertreter := .ofBool vm, lehntAb := .ofBool ab } behandlungBaum).zustimmung =
      some (Behandlung.zustimmung { entscheidungsfaehig := !unf, vertreterBereiche := if vm then [.medizin] else [], verbindlichAbgelehnt := pv, notfall := not_, lehntAb := ab }) := by
  cases unf <;> cases pv <;> cases not_ <;> cases vm <;> cases ab <;> decide

def BlattU.wohnort : BlattU → Option WohnortErg
  | .selbst => some .selbst
  | .vertreter => some .vertreter
  | .nachGericht => some .vertreterNachGerichtsgenehmigung
  | .vorlaeufig => some .vorlaeufigBisGericht
  | .abgelehnt => some .unterbleibt
  | _ => none

/-- **Satz:** Bei festgestellten Antworten liefert Bild 4 das Ergebnis von `wohnort`, auch mit der Ablehnung der Person (§ 250 Abs 2). -/
theorem vertretung_wohnort_wie_modell (unf noetig lehn gef voru vv aus gen rueck : Bool) :
    (auswerten { unfaehig := .ofBool unf, noetig := .ofBool noetig, lehntAb := .ofBool lehn, gefaehrdet := .ofBool gef, voruebergehendOderVollmacht := .ofBool (voru || (vv && !aus)), genehmigt := .ofBool gen, rueckkehr := .ofBool rueck } umzugBaum).wohnort =
      wohnort { entscheidungsfaehig := !unf, vertreterBereiche := [.wohnortHeim], lehntAb := lehn } noetig (!voru) rueck gen vv aus gef := by
  cases unf <;> cases noetig <;> cases lehn <;> cases gef <;> cases voru <;> cases vv <;> cases aus <;> cases gen <;> cases rueck <;> decide

def BlattPV.status : BlattPV → Status
  | .keine => .keinePatientenverfuegung
  | .unwirksam => .unwirksam
  | .verbindlich => .verbindlich
  | .beachtlich => .beachtlich
  | .offen => .unwirksamkeitOffen

/-- Die Verfügung des Modells zu den Antworten in Bild 5. -/
def verfuegungAus (errichtet widerrufen unfrei inhalt form frist verlust : Bool) : Verfuegung × Nat :=
  ({ entscheidungsfaehigBeiErrichtung := errichtet, konkretOderEindeutig := inhalt, folgenZutreffendEingeschaetzt := inhalt,
     aufklaerungDokumentiert := inhalt, schriftlichMitDatum := form, vorBerufsperson := form, belehrt := form, belehrungDokumentiert := form,
     widerrufen, nichtFreiOderErnstlich := unfrei, wissenschaftWesentlichGeaendert := .nein,
     verlustMonat := if verlust then some 50 else none },
   if frist then 10 else 100)

/-- **Satz:** Bei festgestellten Antworten liefert Bild 5 den Status von `status`. -/
theorem vertretung_verfuegung_wie_modell (e w u i f fr v : Bool) :
    (auswerten { errichtet := .ofBool e, widerrufen := .ofBool w, unwirksam := .ofBool u, inhalt := .ofBool i, form := .ofBool f, frist := .ofBool fr, verlust := .ofBool v } verfuegungBaum).status =
      status (verfuegungAus e w u i f fr v).1 (verfuegungAus e w u i f fr v).2 := by
  cases e <;> cases w <;> cases u <;> cases i <;> cases f <;> cases fr <;> cases v <;> decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem vertretung_jedes_blatt :
    (∀ b : BlattW, b ∈ werBaum.blaetter ++ erwBaum.blaetter) ∧ (∀ b : BlattB, b ∈ behandlungBaum.blaetter) ∧ (∀ b : BlattU, b ∈ umzugBaum.blaetter) ∧
    (∀ b : BlattPV, b ∈ verfuegungBaum.blaetter) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem vertretung_anfang :
    werDiagramm.knoten.head?.map (·.id) = some "bedarf" ∧ erwDiagramm.knoten.head?.map (·.id) = some "waehlen" ∧ behandlungDiagramm.knoten.head?.map (·.id) = some "unf" ∧
    umzugDiagramm.knoten.head?.map (·.id) = some "unf" ∧ verfuegungDiagramm.knoten.head?.map (·.id) = some "selbst" := by
  decide +kernel

theorem vertretung_offen_sichtbar :
    offeneGezeichnet BlattW.kasten [werBaum, erwBaum] = true ∧ offeneGezeichnet BlattB.kasten [behandlungBaum] = true ∧
    offeneGezeichnet BlattU.kasten [umzugBaum] = true ∧ offeneGezeichnet BlattPV.kasten [verfuegungBaum] = true := by
  decide +kernel

theorem vertretung_verlinkt : alleKnotenVerlinkt werDiagramm = true ∧ alleKnotenVerlinkt erwDiagramm = true ∧ alleKnotenVerlinkt behandlungDiagramm = true ∧
    alleKnotenVerlinkt umzugDiagramm = true ∧ alleKnotenVerlinkt verfuegungDiagramm = true := by
  decide +kernel

theorem vertretung_wohlgeformt : werDiagramm.Wohlgeformt ∧ erwDiagramm.Wohlgeformt ∧ behandlungDiagramm.Wohlgeformt ∧ umzugDiagramm.Wohlgeformt ∧ verfuegungDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.ABGB.DiagrammVertretung

import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.StbG.Erwerb

/-!
# Entscheidungsbaum ‚Kann ich österreichische Staatsbürgerin oder Staatsbürger werden?‘

Sieben Bilder: andere Wege (§§ 7, 14, 57, 58c, 10 Abs 4, 12 Abs 1 Z 2, 13 StbG), Aufenthaltsdauer (§§ 10, 11a, 12, 16, 17), Ausschlüsse (§ 10 Abs 1 Z 2 bis 6 und 8, Abs 2,
§ 15) sowie Einkommen, Deutsch, Prüfung und bisherige Staatsangehörigkeit (§§ 10 Abs 1 Z 7, Abs 3, 10a, 19, 20). Die Fragen zur Dauer stützen sich auf `StbG.Verleihung`, die übrigen
Weichen auf `StbG.Erwerb`, `StbG.Lebensunterhalt` und `StbG.Verleihung`. 

Fassung: RIS, 30. Dezember 2026; für 2027 ist keine Änderung kundgemacht. Gesetzesnummer `10005579`; zitiert unter anderem § 14 (`NOR40243222`), § 19 (`NOR40112634`).

## Befunde

* **‚Derzeit nicht‘ heißt: keiner der zehn Wege der Verleihung passt** (`dauer_wie_modell`).
* **Wer Bild 3 und 4 durchläuft, erfüllt, was das Modell an allgemeinen Voraussetzungen, Unterhalt und Nachweisen verlangt** (`antrag_wie_modell`).

## Zweifel

* Die Frage nach der Aufenthaltsdauer zu den Wegen nach § 11a fasst vier Wege zusammen; ob die Behörde außerordentliche Leistungen oder die nachhaltige Integration anerkennt, ist Wertung.
* § 10 Abs 1a: Verurteilungen wegen Jugendstraftaten zählen nach dem zweiten Satz; die Frage nennt das.

## Nicht modelliert

Erschleichung und Entziehung (§§ 24, 33, 34), Verfahren, Gebühren, § 10 Abs 6 (Bundesregierung), § 11a Abs 2 und 3, § 12 Abs 2 im Bild (Modell: nein), § 14 im Einzelnen, §§ 59 und 64a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 10, 10a, 11a, 12, 15, 16, 17, 57, 58c StbG als Entscheidungsbaum | `dauer_wie_modell`, `ausschluesse_wie_modell`, `antrag_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.StbG.DiagrammVerleihung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open StbG.Verleihung

def linkV (n : Lean.Name) : String := docs `AustrianLawLean.StbG.Verleihung (`AustrianLawLean.StbG.Verleihung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.StbG.Erwerb (`AustrianLawLean.StbG.Erwerb ++ n)
def linkU : String := docs `AustrianLawLean.StbG.Lebensunterhalt `AustrianLawLean.StbG.Lebensunterhalt.lebensunterhaltGesichert

inductive Blatt where
  | wohlSchon | verfolgt | behandelt | frueher | staatenlos | weiter2 | wegOffen
  | erstreckung | a30 | aEhe | weiter3 | a6 | a15 | aFlucht | e10 | derzeitNicht | dauerOffen
  | neueFrist | strafe | verfahren | aufenthaltsverbot | verwaltung | sicherheit | ausschlussOffen | weiter5 | weiter6
  | einkommen | weiter7 | deutsch | pass | antrag | unterhaltOffen
  deriving DecidableEq, Repr

structure Lage where
  abstammung : Wertung := .offen
  verfolgung : Wertung := .offen
  falsch : Wertung := .offen
  frueher : Wertung := .offen
  staatenlos : Wertung := .offen
  erstreckung : Wertung := .offen
  wohnsitz30 : Wertung := .offen
  ehe : Wertung := .offen
  sechs : Wertung := .offen
  fuenfzehn : Wertung := .offen
  fluechtling : Wertung := .offen
  zehn : Wertung := .offen
  unterbrochen : Wertung := .offen
  strafe : Wertung := .offen
  verfahren : Wertung := .offen
  aufenthaltsverbot : Wertung := .offen
  verwaltung : Wertung := .offen
  sicherheit : Wertung := .offen
  einkommen : Wertung := .offen
  unverschuldet : Wertung := .offen
  ausnahme : Wertung := .offen
  deutschPruefung : Wertung := .offen
  passBehalten : Wertung := .offen

/-! ## Die Bilder -/

def bild1 : Baum Lage Blatt :=
  .fragen3 "abst" "War bei Ihrer Geburt Ihre\nMutter Österreicherin oder Ihr\nVater Österreicher?" Lage.abstammung "NOR40154227" (linkE `abstammung)
    (.blatt .wohlSchon)
    (.fragen3 "verf" "Sind Sie oder ein Vorfahr vor\n1955 wegen der NS-Verfolgung\noder des Eintretens für\nÖsterreich geflohen, deportiert\noder ums Leben gekommen?" Lage.verfolgung "NOR40243224" (linkE `gesperrt58c)
      (.blatt .verfolgt)
      (.fragen3 "falsch" "Hat eine österreichische\nBehörde Sie jahrelang\nfälschlich als Staatsbürger\nbehandelt?" Lage.falsch "NOR40154285" (linkE `falschbehandlungJahre)
        (.blatt .behandelt)
        (.fragen3 "frueh" "Waren Sie selbst schon einmal\nösterreichische Staatsbürgerin\noder Staatsbürger?" Lage.frueher "NOR40278073" (linkV `Weg)
          (.blatt .frueher)
          (.fragen3 "stl" "Sind Sie in Österreich geboren\nund seit der Geburt staatenlos?" Lage.staatenlos "NOR40243222" (linkV `Weg)
            (.blatt .staatenlos) (.blatt .weiter2) (.blatt .wegOffen))
          (.blatt .wegOffen))
        (.blatt .wegOffen))
      (.blatt .wegOffen))
    (.blatt .wegOffen)

def bild2 : Baum Lage Blatt :=
  .fragen3 "erstr" "Wird gerade Ihr Ehepartner oder\nein Elternteil eingebürgert,\nund soll das auch für Sie\ngelten?" Lage.erstreckung "NOR40278076" (linkE `erstreckungEhegatte)
    (.blatt .erstreckung)
    (.fragen3 "w30" "Haben Sie seit mindestens 30\nJahren ununterbrochen Ihren\nHauptwohnsitz in Österreich?" Lage.wohnsitz30 "NOR40205575" (linkV `Weg.frist)
      (.blatt .a30)
      (.fragen3 "ehe" "Sind Sie seit 5 Jahren mit\neiner Österreicherin oder einem\nÖsterreicher verheiratet, leben\nzusammen und seit 6 Jahren\nrechtmäßig hier?" Lage.ehe "NOR40278074" (linkV `Weg.verfuegbar)
        (.blatt .aEhe) (.blatt .weiter3) (.blatt .dauerOffen))
      (.blatt .dauerOffen))
    (.blatt .dauerOffen)

def bild3 : Baum Lage Blatt :=
  .fragen3 "sechs" "Seit 6 Jahren rechtmäßig hier\nund eines davon:\nEWR-Staatsbürger, hier geboren,\nDeutsch B2, besonderes\nEngagement oder\naußerordentliche Leistungen?" Lage.sechs "NOR40278074" (linkV `kuerzere_wege_sechs_jahre)
          (.blatt .a6)
          (.fragen3 "w15" "Seit 15 Jahren rechtmäßig hier\nund beruflich und persönlich\nnachhaltig integriert?" Lage.fuenfzehn "NOR40205575" (linkV `Weg.frist)
            (.blatt .a15)
            (.fragen3 "fl" "Sind Sie anerkannter Flüchtling\nund seit 10 Jahren rechtmäßig\nhier?" Lage.fluechtling "NOR40278074" (linkV `Weg.verfuegbar)
              (.blatt .aFlucht)
              (.fragen3 "w10" "Seit 10 Jahren rechtmäßig hier,\ndavon 5 Jahre niedergelassen?" Lage.zehn "NOR40278073" (linkV `regulaerer_weg_zehn_jahre)
                (.blatt .e10) (.blatt .derzeitNicht) (.blatt .dauerOffen))
              (.blatt .dauerOffen))
            (.blatt .dauerOffen))
          (.blatt .dauerOffen)

def bild4 : Baum Lage Blatt :=
  .fragen3 "unter" "Gab es seit dem Beginn Ihrer\nJahre eine\nRückkehrentscheidung, ein\nAufenthaltsverbot, Haft über 6\nMonate oder mehr als ein\nFünftel Ausland?" Lage.unterbrochen "NOR40278075" (linkV `auslandUnterbricht)
    (.blatt .neueFrist)
    (.fragen3 "straf" "Wurden Sie wegen einer\nVorsatztat oder eines\nFinanzvergehens zu einer\nFreiheitsstrafe verurteilt\n(auch im Ausland, auch als\nJugendlicher)?" Lage.strafe "NOR40278073" (linkV `Allgemein)
      (.blatt .strafe)
      (.fragen3 "anh" "Läuft bei einem\nösterreichischen Gericht ein\nStrafverfahren wegen einer\nVorsatztat oder eines\nFinanzvergehens mit Haftstrafe?" Lage.verfahren "NOR40278073" (linkV `Allgemein)
        (.blatt .verfahren) (.blatt .weiter5) (.blatt .ausschlussOffen))
      (.blatt .ausschlussOffen))
    (.blatt .ausschlussOffen)

def bild5 : Baum Lage Blatt :=
  .fragen3 "verbot" "Läuft ein Verfahren zur\nAufenthaltsbeendigung, oder\ngibt es ein Einreiseverbot, eine\nAusweisung (letzte 18 Monate),\neine EU-Rückführung oder ein\nanderes Hindernis?" Lage.aufenthaltsverbot "NOR40278073" (linkV `Allgemein)
          (.blatt .aufenthaltsverbot)
          (.fragen3 "verw" "Wurden Sie mehrmals wegen\nschwerer\nVerwaltungsübertretungen\nbestraft (etwa Alkohol am\nSteuer, ohne Führerschein,\nFremdenrecht)?" Lage.verwaltung "NOR40278073" (linkV `Allgemein)
            (.blatt .verwaltung)
            (.fragen3 "sich" "Gibt es Zweifel an Ihrer\nHaltung zur Republik,\nSicherheitsbedenken,\nExtremismus oder schädliche\nKontakte zu fremden Staaten?" Lage.sicherheit "NOR40278073" (linkV `allgemeinErfuellt)
              (.blatt .sicherheit) (.blatt .weiter6) (.blatt .ausschlussOffen))
      (.blatt .ausschlussOffen))
    (.blatt .ausschlussOffen)

def bild6 : Baum Lage Blatt :=
  .fragen3 "eink" "Reichten Erwerb, Unterhalt oder\nVersicherungsleistungen im\nSchnitt von 36 Monaten aus 6\nJahren (die letzten 6 dabei),\nohne Sozialhilfe?" Lage.einkommen "NOR40278073" linkU
    (.blatt .weiter7)
    (.fragen3 "unv" "Können Sie ohne eigene Schuld\ndauerhaft nicht genug verdienen\n(etwa Behinderung, Krankheit)?" Lage.unverschuldet "NOR40278073" linkU
      (.blatt .weiter7) (.blatt .einkommen) (.blatt .unterhaltOffen))
    (.blatt .unterhaltOffen)

def bild7 : Baum Lage Blatt :=
  let pass : Baum Lage Blatt :=
    .fragen3 "pass" "Geben Sie Ihre bisherige\nStaatsangehörigkeit nicht auf,\nobwohl Sie könnten, oder\nbehalten Sie sie absichtlich?" Lage.passBehalten "NOR40278073" (linkV `Allgemein)
      (.blatt .pass) (.blatt .antrag) (.blatt .unterhaltOffen)
  .fragen3 "ausn" "Sind Sie unter 14, nicht\nhandlungsfähig, laut Amtsarzt\nzu krank, Schulkind (Volksschule\noder mit Deutsch positiv) oder\nfrüher 10 Jahre Österreicher?" Lage.ausnahme "NOR40193317" (linkE `schuelerNachweise)
    pass
    (.fragen3 "deu" "Haben Sie ausreichende\nDeutschkenntnisse (oder\nMuttersprache) und die Prüfung\nüber Österreich (oder Abschluss\nin Geschichte)?" Lage.deutschPruefung "NOR40193317" (linkV `nachweiseErfuellt)
      pass (.blatt .deutsch) (.blatt .unterhaltOffen))
    (.blatt .unterhaltOffen)

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

private def j (w : Weg) : String := toString (w.frist / 12)

def Blatt.kasten : Blatt → Kasten
  | .wohlSchon => k "wohl" "Vielleicht sind Sie schon\nÖsterreicher. Lassen Sie es bei\nder Behörde feststellen\n(Staatsbürgerschaftsnachweis).\nBei Geburt vor September 1983\ngelten andere Regeln." "NOR40154227" (linkE `abstammung)
  | .verfolgt => k "verfolgt" "Offen: Fragen Sie bei der\nBehörde (oder Botschaft) nach\nder Anzeige nach § 58c: ohne\nAufenthalt und Deutsch,\ngebührenfrei. Verlust durch\neigenen Antrag kann sie\nausschließen." "NOR40243224" (linkE `gesperrt58c)
  | .behandelt => k "behandelt" s!"Offen: Anzeige nach § 57,\nnach {Erwerb.falschbehandlungJahre false} Jahren oder\ngeleistetem Dienst, binnen\n6 Monaten ab Kenntnis des\nIrrtums. Sofort zur Behörde." "NOR40154285" (linkE `anzeigeBis)
  | .frueher => k "frueher" "Offen: Für frühere Staatsbürger\ngibt es eigene Wege (etwa\nVerlust als Kind: Frist 2 Jahre\nab Volljährigkeit). Fragen Sie\ndie Behörde. Sonst auch Bild 2." "NOR40205575" (linkV `Weg)
  | .staatenlos => k "staatenlos" "Offen: Es gibt einen eigenen\nAnspruch (Antrag bis 3 Jahre\nnach der Volljährigkeit,\nweitere Bedingungen).\nBehörde fragen." "NOR40243222" (linkV `Weg)
  | .weiter2 => k "weiter2" "Weiter mit Bild 2." "NOR40278073" (linkV `Weg.frist)
  | .wegOffen => k "wegoffen" "Offen: Fragen Sie die\nLandesregierung\n(Staatsbürgerschaft). Manche\nWege haben Fristen: nicht\nwarten." "NOR40278073" (linkV `Weg)
  | .erstreckung => k "kerstr" "Offen: Die Verleihung wird mit\nerstreckt, nur gleichzeitig.\nEhepartner: 6 Jahre hier, 5\nJahre Ehe. Kind: minderjährig\nund ledig. Fragen Sie die\nBehörde." "NOR40278076" (linkE `erstreckungKind)
  | .a30 => k "a30" s!"Weg nach {j .hauptwohnsitz30Jahre} Jahren\nWohnsitz (Anspruch, außer\nnach Entziehung oder Verzicht\nfremd geworden).\nWeiter mit Bild 4." "NOR40205575" (linkV `Weg.anspruch)
  | .aEhe => k "aehe" s!"Weg über die Ehe (Anspruch),\n{j .ehegatte} Jahre. Ausnahmen: zweite\nEhe mit derselben Person nach\nScheidung, Entziehung.\nWeiter mit Bild 4." "NOR40278074" (linkV `Weg.verfuegbar)
  | .a6 => k "a6" s!"Weg nach {j .ewrStaatsangehoerig} Jahren (Anspruch).\nEngagement und Leistungen\nprüft die Behörde.\nWeiter mit Bild 4." "NOR40278074" (linkV `ehegatte_sechs_jahre)
  | .a15 => k "a15" s!"Weg nach {j .aufenthalt15Jahre} Jahren\n(Anspruch, wenn die Behörde\ndie Integration anerkennt).\nWeiter mit Bild 4." "NOR40205575" (linkV `Weg.verfuegbar)
  | .aFlucht => k "aflucht" s!"Weg für Flüchtlinge nach\n{j .fluechtling} Jahren (Anspruch, wenn\nkein Verfahren zum Entzug\nläuft). Weiter mit Bild 4." "NOR40278074" (linkV `Weg.verfuegbar)
  | .e10 => k "e10" s!"Sie dürfen nach {j .regulaer} Jahren\neingebürgert werden. Ein\nAnspruch besteht nicht.\nWeiter mit Bild 4." "NOR40278073" (linkV `regulaer_nie_anspruch)
  | .derzeitNicht => k "derzeit" "Derzeit nicht über diese\nWege. Prüfen Sie später\nwieder. Auch möglich:\nEhepartner im Staatsdienst\nim Ausland, Kind eines\nÖsterreichers, Leistungen\n(Bundesregierung)." "NOR40278073" (linkV `kuerzesteFrist)
  | .dauerOffen => k "dauoffen" "Offen: Lassen Sie Ihre\nZeiten von der Behörde\nnachrechnen (Aufenthalt,\nNiederlassung, Wohnsitz)." "NOR40278073" (linkV `aufenthaltErfuellt)
  | .neueFrist => k "neufrist" "Die Frist läuft neu, ab der\nletzten rechtmäßigen Einreise.\nEine aufgehobene, unbegründete\nRückkehrentscheidung zählt\nnicht." "NOR40278075" (linkV `auslandUnterbricht)
  | .strafe => k "strafe" "Derzeit nicht. Eine Verurteilung\nzählt nicht mehr, wenn sie nicht\nmehr in Strafregisterauskünfte\nan die Behörde aufgenommen\nwird. Auslandsurteile nur, wenn\ndie Tat auch hier strafbar und\ndas Verfahren fair war." "NOR40278073" (linkV `Allgemein)
  | .verfahren => k "verfahren" "Warten Sie den Abschluss ab.\nSolange das Verfahren läuft,\nwird nicht verliehen." "NOR40278073" (linkV `Allgemein)
  | .aufenthaltsverbot => k "aufverbot" "Derzeit nicht. Fragen Sie eine\nRechtsberatung, was das\nHindernis beendet und wann." "NOR40278073" (linkV `Allgemein)
  | .verwaltung => k "verwaltung" "Derzeit nicht. Nach der Tilgung\nder Strafen wieder prüfen." "NOR40278073" (linkV `Allgemein)
  | .sicherheit => k "sicherheit" "Offen: Die Behörde wägt das ab.\nLassen Sie sich beraten, bevor\nSie den Antrag stellen." "NOR40278073" (linkV `Allgemein)
  | .ausschlussOffen => k "ausschlussoffen" "Offen: Holen Sie einen\nStrafregisterauszug und Ihre\nAufenthaltsunterlagen und\nfragen Sie die Behörde." "NOR40278073" (linkV `allgemeinErfuellt)
  | .weiter3 => k "weiter3" "Weiter mit Bild 3." "NOR40278074" (linkV `Weg.frist)
  | .weiter5 => k "weiter5" "Weiter mit Bild 5." "NOR40278073" (linkV `allgemeinErfuellt)
  | .weiter6 => k "weiter6" "Weiter mit Bild 6." "NOR40278073" (linkV `allgemeinErfuellt)
  | .weiter7 => k "weiter7" "Weiter mit Bild 7." "NOR40278073" linkU
  | .einkommen => k "einkommen" "Derzeit nicht. Prüfen Sie wieder,\nwenn Einkommen oder Unterhalt\nreichen. Zeiten mit\nKinderbetreuungsgeld zählen als\ngedeckt. Fragen Sie die Behörde." "NOR40278073" linkU
  | .deutsch => k "deutsch" "Noch nicht. Holen Sie den\nNachweis: Deutsch und die\nPrüfung (wiederholbar)." "NOR40193317" (linkV `nachweiseErfuellt)
  | .pass => k "kpass" "Die Staatsbürgerschaft darf dann\nnicht verliehen werden, wenn\nder Austritt möglich und\nzumutbar ist. Klären Sie ihn\nvorher mit dem anderen Staat." "NOR40278073" (linkV `allgemeinErfuellt)
  | .antrag => k "antrag" "Antrag persönlich bei der\nLandesregierung. Mit anderer\nStaatsangehörigkeit meist\nzuerst die Zusage, dann 2 Jahre\nfür den Austritt. Die Behörde\nprüft Ihr Gesamtverhalten." "NOR40112634" (linkV `pruefe)
  | .unterhaltOffen => k "unterhaltoffen" "Offen: Lassen Sie Einkommen,\nNachweise und Austritt von der\nBehörde prüfen, bevor Sie\nbeantragen." "NOR40278073" (linkV `pruefe)

def diagramm1 : Diagramm := zeichnen "Bild 1: Schon Österreicher, oder ein anderer Weg?" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Wie lange sind Sie hier? Teil 1" Blatt.kasten bild2
def diagramm3 : Diagramm := zeichnen "Bild 3: Wie lange sind Sie hier? Teil 2" Blatt.kasten bild3
def diagramm4 : Diagramm := zeichnen "Bild 4: Was schließt aus? Teil 1" Blatt.kasten bild4
def diagramm5 : Diagramm := zeichnen "Bild 5: Was schließt aus? Teil 2" Blatt.kasten bild5
def diagramm6 : Diagramm := zeichnen "Bild 6: Reicht Ihr Einkommen?" Blatt.kasten bild6
def diagramm7 : Diagramm := zeichnen "Bild 7: Deutsch und bisheriger Pass" Blatt.kasten bild7

/-- Zwei Bilder hintereinander: führt das erste auf `weiter`, zählt das Ergebnis des zweiten. -/
def danach (l : Lage) (a : Baum Lage Blatt) (weiter : Blatt) (b : Baum Lage Blatt) : Blatt :=
  if auswerten l a = weiter then auswerten l b else auswerten l a

/-! ## Vergleich mit dem Modell -/

/-- Erfüllt `w` die persönlichen Voraussetzungen und die Aufenthaltsvoraussetzung? -/
def wegPasst (p : Person) (n : Nachweise) (a : Aufenthalt) (w : Weg) : Bool := w.verfuegbar p n && aufenthaltErfuellt w a

/-- Die Antworten auf die Bilder 2 und 3 aus den Daten des Modells (ohne Erstreckung). Bei § 11a fasst eine Frage vier Wege zusammen. -/
def lageDauer (p : Person) (n : Nachweise) (a : Aufenthalt) : Lage :=
  { erstreckung := .nein,
    wohnsitz30 := .ofBool (wegPasst p n a .hauptwohnsitz30Jahre),
    ehe := .ofBool (wegPasst p n a .ehegatte),
    sechs := .ofBool (wegPasst p n a .ewrStaatsangehoerig || wegPasst p n a .imInlandGeboren || wegPasst p n a .aussergewoehnlicheLeistungen
      || wegPasst p n a .deutschB2 || wegPasst p n a .nachhaltigeIntegration),
    fuenfzehn := .ofBool (wegPasst p n a .aufenthalt15Jahre),
    fluechtling := .ofBool (wegPasst p n a .fluechtling),
    zehn := .ofBool (wegPasst p n a .regulaer) }

/-- **Satz (§§ 10, 11a, 12):** Bilder 2 und 3 sagen genau dann ‚derzeit nicht‘, wenn keiner der zehn Wege des Modells passt. -/
theorem dauer_wie_modell (p : Person) (n : Nachweise) (a : Aufenthalt) :
    danach (lageDauer p n a) bild2 .weiter3 bild3 = .derzeitNicht ↔ ∀ w : Weg, wegPasst p n a w = false := by
  have hw : (∀ w : Weg, wegPasst p n a w = false) ↔
      (wegPasst p n a .hauptwohnsitz30Jahre || wegPasst p n a .ehegatte
        || (wegPasst p n a .ewrStaatsangehoerig || wegPasst p n a .imInlandGeboren || wegPasst p n a .aussergewoehnlicheLeistungen
          || wegPasst p n a .deutschB2 || wegPasst p n a .nachhaltigeIntegration)
        || wegPasst p n a .aufenthalt15Jahre || wegPasst p n a .fluechtling || wegPasst p n a .regulaer) = false := by
    constructor
    · intro h; simp [h]
    · intro h w
      simp only [Bool.or_eq_false_iff] at h
      cases w <;> simp_all
  rw [hw]
  unfold lageDauer
  generalize wegPasst p n a .hauptwohnsitz30Jahre = b1
  generalize wegPasst p n a .ehegatte = b2
  generalize (wegPasst p n a .ewrStaatsangehoerig || wegPasst p n a .imInlandGeboren || wegPasst p n a .aussergewoehnlicheLeistungen
    || wegPasst p n a .deutschB2 || wegPasst p n a .nachhaltigeIntegration) = b3
  generalize wegPasst p n a .aufenthalt15Jahre = b4
  generalize wegPasst p n a .fluechtling = b5
  generalize wegPasst p n a .regulaer = b6
  revert b1 b2 b3 b4 b5 b6
  decide +kernel

/-- Die Antworten auf die Bilder 4 und 5 aus den Daten des Modells. -/
def lageAus (g : Allgemein) (unterbrochen : Bool) : Lage :=
  { unterbrochen := .ofBool unterbrochen,
    strafe := .ofBool (!g.keineVerurteilungenOderVerfahren), verfahren := .nein,
    aufenthaltsverbot := .ofBool g.verleihungshindernisAbs2, verwaltung := .nein,
    sicherheit := .ofBool (!(g.internationaleBeziehungenUnberuehrt && g.bejahendEingestellt && g.keineSchaedlichenBeziehungen)) }

/-- **Satz (§ 10 Abs 1 Z 2 bis 8, Abs 2):** Bilder 4 und 5 führen genau dann weiter, wenn die allgemeinen Voraussetzungen des Modells erfüllt sind (ohne § 10 Abs 3, der in Bild 7
    gefragt wird) und die Frist nicht unterbrochen ist. -/
theorem ausschluesse_wie_modell (v z s f ab unt : Bool) :
    let g : Allgemein := ⟨v, z, s, f, ab, false⟩
    (danach (lageAus g unt) bild4 .weiter5 bild5 = .weiter6 ↔ allgemeinErfuellt g = true ∧ unt = false) := by
  revert v z s f ab unt
  decide +kernel

/-- **Satz (§§ 10 Abs 1 Z 7, Abs 3, 10a):** Bilder 6 und 7 führen genau dann zum Antrag, wenn der Unterhalt gesichert oder unverschuldet nicht zu sichern ist, die Nachweise
    erbracht oder eine Ausnahme besteht und der bisherige Pass nicht zurückbehalten wird. Dieselben drei Bedingungen verlangt `pruefe`. -/
theorem antrag_wie_modell (eink unv ausn deu pass : Bool) :
    (danach { einkommen := .ofBool eink, unverschuldet := .ofBool unv, ausnahme := .ofBool ausn, deutschPruefung := .ofBool deu,
              passBehalten := .ofBool pass } bild6 .weiter7 bild7 = .antrag ↔
      (eink || unv) = true ∧ (ausn || deu) = true ∧ pass = false) ∧
    nachweiseErfuellt .regulaer
      { keineNachweise with deutschNachweis := deu, pruefungBestanden := deu, ausnahme := ausn } = (ausn || deu) := by
  revert eink unv ausn deu pass
  decide +kernel

/-! ## Struktur -/

def alleBlaetter : List Blatt :=
  [.wohlSchon, .verfolgt, .behandelt, .frueher, .staatenlos, .weiter2, .wegOffen, .erstreckung, .a30, .aEhe, .weiter3, .a6, .a15, .aFlucht, .e10, .derzeitNicht,
   .dauerOffen, .neueFrist, .strafe, .verfahren, .aufenthaltsverbot, .verwaltung, .sicherheit, .ausschlussOffen, .weiter5, .weiter6, .einkommen, .weiter7, .deutsch, .pass,
   .antrag, .unterhaltOffen]

/-- **Satz:** Jedes Ergebnis steht in einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (bild1.blaetter ++ bild2.blaetter ++ bild3.blaetter ++ bild4.blaetter ++ bild5.blaetter ++ bild6.blaetter ++ bild7.blaetter).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten [bild1, bild2, bild3, bild4, bild5, bild6, bild7] = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt und alle Kästen verlinkt. -/
theorem wohlgeformt : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7].all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7].all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.StbG.DiagrammVerleihung

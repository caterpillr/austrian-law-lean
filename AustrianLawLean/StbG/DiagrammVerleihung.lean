import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.StbG.Erwerb

/-!
# Entscheidungsbaum ‚Kann ich österreichische Staatsbürgerin oder Staatsbürger werden?‘

Zehn Bilder: andere Wege (§§ 7, 12 Abs 2, 14, 57, 58c, 59 StbG), frühere Staatsbürger (§§ 10 Abs 4, 12 Abs 1 Z 2, 13), Aufenthaltsdauer (§§ 10, 11a, 12,
16, 17), Ausschlüsse (§ 10 Abs 1 Z 2 bis 6 und 8, Abs 2, § 15), Einkommen (§ 10 Abs 1 Z 7, Abs 5), Deutsch, Prüfung und bisherige Staatsangehörigkeit
(§§ 10 Abs 3, 10a, 19, 20). Die Fragen zur Dauer stützen sich auf `StbG.Verleihung`, die übrigen Weichen auf `StbG.Erwerb`, `StbG.Lebensunterhalt` und
`StbG.Verleihung`. Nach § 60 gelten die Regeln für Ehegatten auch für eingetragene Partner (§§ 7a, 11a, 13, 16).

Fassung: RIS, 30. Dezember 2026; für 2027 ist keine Änderung kundgemacht. Gesetzesnummer `10005579`; zitiert unter anderem § 14 (`NOR40243222`),
§ 19 (`NOR40112634`), § 59 (`NOR40278077`), § 60 (`NOR40278078`), § 64a (`NOR40278079`, Abs 35).

## Befunde

* **‚Derzeit nicht‘ in den Bildern 3 bis 5 heißt: keiner der zehn Wege der Verleihung passt** (`dauer_wie_modell`).
* **Wer die Bilder 6 und 7 durchläuft, erfüllt, was das Modell an allgemeinen Voraussetzungen verlangt** (`ausschluesse_wie_modell`).
* **Die Bilder 8 bis 10 führen genau dann zum Antrag, wenn Unterhalt, Nachweise (oder eine Ausnahme nach § 10a) und der alte Pass passen**
  (`antrag_wie_modell`, `ausnahme_wie_modell`).

## Zweifel

* Die Frage nach außerordentlichen Leistungen und nachhaltiger Integration ist Wertung; ob die Behörde sie anerkennt, ist offen. § 11a Abs 6 Z 2 nennt
  nur Beispiele („insbesondere“), deshalb gibt es eine eigene Frage nach anderer Integration mit offenem Ergebnis.
* § 10 Abs 1a: Verurteilungen wegen Jugendstraftaten zählen; die Frage nennt das. VwGH 2012/01/0110 (Rechtssatz): auch eine bedingte Freiheitsstrafe
  hindert die Verleihung, auf das Ausmaß kommt es nicht an.
* § 10 Abs 2 Z 1 verweist auf bestimmte Tatsachen nach § 53 FPG; ob sie vorliegen, prüft die Behörde.

## Nicht modelliert

Erschleichung und Entziehung (§§ 24, 33, 34), Verfahren, Gebühren, § 10 Abs 6 (Bundesregierung), § 11a Abs 2 und 3 im Modell der Verleihung,
§ 14 im Einzelnen, § 10 Abs 4 Z 2, § 59 (nur Frage), § 12 Abs 1 Z 3 (nur im Text).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 10, 10a, 11a, 12, 13, 15, 16, 17, 57, 58c, 59 StbG als Entscheidungsbaum | `dauer_wie_modell`, `ausschluesse_wie_modell`, `antrag_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.StbG.DiagrammVerleihung

open Grundlagen
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open StbG.Verleihung

def linkV (n : Lean.Name) : String := docs `AustrianLawLean.StbG.Verleihung (`AustrianLawLean.StbG.Verleihung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.StbG.Erwerb (`AustrianLawLean.StbG.Erwerb ++ n)
def linkU : String := docs `AustrianLawLean.StbG.Lebensunterhalt `AustrianLawLean.StbG.Lebensunterhalt.lebensunterhaltGesichert

inductive Blatt where
  | wohlSchon | kind122 | vater59 | verfolgt | behandelt | staatenlos | weiter2 | wegOffen
  | a12z2 | a13 | ohneWarten | weiter3 | frueherOffen
  | erstreckung | a30 | aEhe | weiter4 | a6 | a6b2 | andersOffen | weiter5 | a15 | aFlucht | e10 | derzeitNicht | dauerOffen
  | neueFrist | strafe | verfahren | aufenthaltsverbot | tatsachen53 | verwaltung | sicherheit | ausschlussOffen | weiter7 | weiter8
  | einkommen | weiter9 | weiter10 | deutsch | pass | antrag | unterhaltOffen
  deriving DecidableEq, Repr

structure Lage where
  abstammung : Wertung := .offen
  kindVater : Wertung := .offen
  vaterWiderlegt : Wertung := .offen
  verfolgung : Wertung := .offen
  falsch : Wertung := .offen
  frueher : Wertung := .offen
  staatenlos : Wertung := .offen
  alsKind : Wertung := .offen
  durchEhe : Wertung := .offen
  zehnJahreStb : Wertung := .offen
  erstreckung : Wertung := .offen
  wohnsitz30 : Wertung := .offen
  ehe : Wertung := .offen
  sechsA : Wertung := .offen
  b2 : Wertung := .offen
  engagement : Wertung := .offen
  andereIntegration : Wertung := .offen
  fuenfzehn : Wertung := .offen
  fluechtling : Wertung := .offen
  zehn : Wertung := .offen
  unterbrochen : Wertung := .offen
  strafe : Wertung := .offen
  verfahren : Wertung := .offen
  aufenthaltsverbot : Wertung := .offen
  tatsachen : Wertung := .offen
  verwaltung : Wertung := .offen
  sicherheit : Wertung := .offen
  einkommen : Wertung := .offen
  unverschuldet : Wertung := .offen
  koerper : Wertung := .offen
  schule : Wertung := .offen
  sonderfall : Wertung := .offen
  deutschPruefung : Wertung := .offen
  passBehalten : Wertung := .offen

/-! ## Die Bilder -/

def bild1 : Baum Lage Blatt :=
  .fragen3 "abst" "War bei Ihrer Geburt Ihre\nMutter Österreicherin oder\nIhr Vater Österreicher?" Lage.abstammung "NOR40154227" (linkE `abstammung)
    (.blatt .wohlSchon)
    (.fragen3 "kind" "Geht es um ein Kind unter\n14, dessen Vater bei der\nGeburt Österreicher war und\ndie Vaterschaft erst später\nanerkannt oder festgestellt\nwurde?" Lage.kindVater "NOR40205575" (linkE `anspruchUnmuendigesKind)
      (.blatt .kind122)
      (.fragen3 "vater" "Hielten Sie sich für\nÖsterreicher, aber später\nwurde festgestellt, dass ein\nanderer Ihr Vater ist?" Lage.vaterWiderlegt "NOR40278077" (linkV `Weg)
        (.blatt .vater59)
        (.fragen3 "verf" "Sind Sie oder ein Vorfahr\nvor 1955 wegen der\nNS-Verfolgung oder des\nEintretens für Österreich\ngeflohen, deportiert oder\numgekommen, oder konnten Sie\nbzw. er 1933 bis 1945 aus\nAngst davor nicht\nheimkehren?" Lage.verfolgung "NOR40243224" (linkE `gesperrt58c)
          (.blatt .verfolgt)
          (.fragen3 "falsch" "Hat eine österreichische\nBehörde Sie fälschlich als\nStaatsbürger behandelt, seit\n15 Jahren, oder haben Sie\nWehr-, Ausbildungs- oder\nordentlichen Zivildienst\ngeleistet?" Lage.falsch "NOR40154285" (linkE `falschbehandlungJahre)
            (.blatt .behandelt)
            (.fragen3 "frueh" "Waren Sie selbst schon\neinmal österreichische\nStaatsbürgerin oder\nStaatsbürger?" Lage.frueher "NOR40278073" (linkE `ohneWartezeit)
              (.blatt .weiter2)
              (.fragen3 "stl" "Sind Sie in Österreich\ngeboren und seit der Geburt\nstaatenlos?" Lage.staatenlos "NOR40243222" (linkV `Weg)
                (.blatt .staatenlos) (.blatt .weiter3) (.blatt .wegOffen))
              (.blatt .wegOffen))
            (.blatt .wegOffen))
          (.blatt .wegOffen))
        (.blatt .wegOffen))
      (.blatt .wegOffen))
    (.blatt .wegOffen)

def bild2 : Baum Lage Blatt :=
  .fragen3 "kindv" "Verloren, als Sie noch nicht\nvoll handlungsfähig waren\n(meist: Kind), nicht durch\nEntziehung, seither fremd,\nrechtmäßig hier, und seit der\nVolljährigkeit höchstens\n2 Jahre?" Lage.alsKind "NOR40205575" (linkE `anspruchAlsKindVerloren)
    (.blatt .a12z2)
    (.fragen3 "ehev" "Verloren durch Heirat mit einem\nAusländer, durch Annahme seiner\nStaatsangehörigkeit oder weil Sie\nbeide zugleich dieselbe annahmen\n(auch eingetragene Partner), Ehe seit höchstens 5 Jahren\naufgelöst, seither fremd?" Lage.durchEhe "NOR40076030" (linkE `anspruchNachEhe)
      (.blatt .a13)
      (.fragen3 "zehnj" "Waren Sie mindestens 10 Jahre\nununterbrochen Österreicher,\nnicht durch Entziehung\nverloren, und leben Sie jetzt\nin Österreich?" Lage.zehnJahreStb "NOR40278073" (linkE `ohneWartezeit)
        (.blatt .ohneWarten) (.blatt .weiter3) (.blatt .frueherOffen))
      (.blatt .frueherOffen))
    (.blatt .frueherOffen)

def bild3 : Baum Lage Blatt :=
  .fragen3 "erstr" "Wird gerade Ihr Ehepartner,\neingetragener Partner oder ein\nElternteil eingebürgert, und\nsoll das auch für Sie gelten?" Lage.erstreckung "NOR40278076" (linkE `erstreckungEhegatte)
    (.blatt .erstreckung)
    (.fragen3 "w30" "Haben Sie seit mindestens 30\nJahren ununterbrochen Ihren\nHauptwohnsitz in Österreich?" Lage.wohnsitz30 "NOR40205575" (linkV `Weg.frist)
      (.blatt .a30)
      (.fragen3 "ehe" "Ihr Ehepartner oder\neingetragener Partner ist\nÖsterreicher, die Ehe dauert\nseit 5 Jahren, Sie leben\nzusammen, und Sie sind seit\n6 Jahren ununterbrochen\nrechtmäßig hier?" Lage.ehe "NOR40278074" (linkV `Weg.verfuegbar)
        (.blatt .aEhe) (.blatt .weiter4) (.blatt .dauerOffen))
      (.blatt .dauerOffen))
    (.blatt .dauerOffen)

def bild4 : Baum Lage Blatt :=
  .fragen3 "sechs" "Seit 6 Jahren\nununterbrochen rechtmäßig\nhier und EWR-Staatsbürger,\nhier geboren oder\naußerordentliche\nLeistungen für Österreich?" Lage.sechsA "NOR40278074" (linkV `kuerzere_wege_sechs_jahre)
    (.blatt .a6)
    (.fragen3 "b2" "Seit 6 Jahren\nununterbrochen rechtmäßig\nhier und ein\nDeutsch-Zeugnis auf Niveau\nB2?" Lage.b2 "NOR40278074" (linkV `deutschErbracht)
      (.blatt .a6b2)
      (.fragen3 "eng" "Seit 6 Jahren hier,\nDeutschnachweis, und seit\nmindestens 3 Jahren\nfreiwilliges Ehrenamt,\nBeruf in Bildung, Soziales\noder Gesundheit, oder\nFunktion in einer\nInteressenvertretung?" Lage.engagement "NOR40278074" (linkV `ehegatte_sechs_jahre)
        (.blatt .a6)
        (.fragen3 "and" "Seit 6 Jahren hier,\nDeutschnachweis, und auf\nandere Weise ähnlich stark\nund dauerhaft eingebunden?" Lage.andereIntegration "NOR40278074" (linkV `Weg.verfuegbar)
          (.blatt .andersOffen) (.blatt .weiter5) (.blatt .dauerOffen))
        (.blatt .dauerOffen))
      (.blatt .dauerOffen))
    (.blatt .dauerOffen)

def bild5 : Baum Lage Blatt :=
  .fragen3 "w15" "Seit 15 Jahren ununterbrochen\nrechtmäßig hier und beruflich\nund persönlich nachhaltig\nintegriert?" Lage.fuenfzehn "NOR40205575" (linkV `Weg.frist)
    (.blatt .a15)
    (.fragen3 "fl" "Sind Sie anerkannter Flüchtling\nund seit 10 Jahren\nununterbrochen rechtmäßig hier?" Lage.fluechtling "NOR40278074" (linkV `Weg.verfuegbar)
      (.blatt .aFlucht)
      (.fragen3 "w10" "Seit 10 Jahren ununterbrochen\nrechtmäßig hier, davon\n5 Jahre niedergelassen?" Lage.zehn "NOR40278073" (linkV `regulaerer_weg_zehn_jahre)
        (.blatt .e10) (.blatt .derzeitNicht) (.blatt .dauerOffen))
      (.blatt .dauerOffen))
    (.blatt .dauerOffen)

def bild6 : Baum Lage Blatt :=
  .fragen3 "unter" "Gab es in Ihren Jahren eine\ndurchsetzbare Rückkehr-\nentscheidung oder ein\nrechtskräftiges\nAufenthaltsverbot (nicht als\nunbegründet aufgehoben), über 6\nMonate Haft nach Verurteilung\noder mehr als ein Fünftel\nAusland? (Kommen Sie aus Bild 2:\nantworten Sie „nein“.)" Lage.unterbrochen "NOR40278075" (linkV `auslandUnterbricht)
    (.blatt .neueFrist)
    (.fragen3 "straf" "Wurden Sie rechtskräftig zu\neiner Freiheitsstrafe\nverurteilt, auch bedingt:\nwegen einer Vorsatztat (Gericht\nim In- oder Ausland) oder eines\nFinanzvergehens (österr.\nGericht), auch als Jugendlicher?" Lage.strafe "NOR40278073" (linkV `Allgemein)
      (.blatt .strafe)
      (.fragen3 "anh" "Läuft bei einem\nösterreichischen Gericht ein\nStrafverfahren wegen einer\nVorsatztat oder eines\nFinanzvergehens mit Haftstrafe?" Lage.verfahren "NOR40278073" (linkV `Allgemein)
        (.blatt .verfahren) (.blatt .weiter7) (.blatt .ausschlussOffen))
      (.blatt .ausschlussOffen))
    (.blatt .ausschlussOffen)

def bild7 : Baum Lage Blatt :=
  .fragen3 "verbot" "Läuft ein Verfahren zur\nAufenthaltsbeendigung, oder\ngibt es eine Rückkehr-\nentscheidung, ein Aufenthalts-\noder Einreiseverbot, eine\nAusweisung (letzte 18 Monate)\noder eine Rückführung eines\nEWR-Staats oder der Schweiz?" Lage.aufenthaltsverbot "NOR40278073" (linkV `Allgemein)
    (.blatt .aufenthaltsverbot)
    (.fragen3 "tat" "Gibt es Gründe, die ein\nEinreiseverbot tragen, etwa\nScheinehe, Scheinadoption,\nbestimmte Verurteilungen,\nProstitutionsstrafe oder\nTerror- und Gewaltbezug?" Lage.tatsachen "NOR40278073" (linkV `Allgemein)
      (.blatt .tatsachen53)
      (.fragen3 "verw" "Wurden Sie mehr als einmal\nwegen schwerer Verwaltungs-\nübertretungen bestraft (etwa\nAlkohol am Steuer, ohne\nFührerschein, Fremdenrecht)?\n(Zählt nicht bei Bild 2 mit\n10 Jahren.)" Lage.verwaltung "NOR40278073" (linkV `Allgemein)
        (.blatt .verwaltung)
        (.fragen3 "sich" "Gibt es Zweifel an Ihrer\nHaltung zur Republik,\nSicherheitsbedenken,\nExtremismus, schädliche\nKontakte zu fremden Staaten\noder Folgen für Österreichs\nBeziehungen zu anderen?" Lage.sicherheit "NOR40278073" (linkV `allgemeinErfuellt)
          (.blatt .sicherheit) (.blatt .weiter8) (.blatt .ausschlussOffen))
        (.blatt .ausschlussOffen))
      (.blatt .ausschlussOffen))
    (.blatt .ausschlussOffen)

def bild8 : Baum Lage Blatt :=
  .fragen3 "eink" "Reichten Ihre Einkünfte (Arbeit,\nUnterhalt, Versicherung) nach\nMiete über dem Freibetrag,\nKrediten und Unterhalt an andere\nim Schnitt von 36 Monaten aus\n6 Jahren (letzte 6 dabei) für\ndie Ausgleichszulagen-Richtsätze,\nohne Sozialhilfe?" Lage.einkommen "NOR40278073" linkU
    (.blatt .weiter9)
    (.fragen3 "unv" "Können Sie ohne eigene Schuld\ndauerhaft nicht genug verdienen\n(etwa Behinderung, Krankheit,\nmit ärztlichem Gutachten)?" Lage.unverschuldet "NOR40278073" linkU
      (.blatt .weiter9) (.blatt .einkommen) (.blatt .unterhaltOffen))
    (.blatt .unterhaltOffen)

def bild9 : Baum Lage Blatt :=
  .fragen3 "koerp" "Sind Sie unter 14, laut\namtsärztlichem Gutachten\ndauerhaft zu krank dafür, oder\naus anderem Grund als dem Alter\nnicht selbst handlungsfähig?" Lage.koerper "NOR40193317" (linkE `ausnahme10a)
    (.blatt .weiter10)
    (.fragen3 "sch" "Sind Sie minderjährig und in\nder Schulpflicht: Volksschule\n(auch im Semester davor), oder\nMittelschule, Gymnasium oder\nähnliche Schule mit positiver\nDeutschnote?" Lage.schule "NOR40193317" (linkE `schuelerNachweise)
      (.blatt .weiter10)
      (.fragen3 "sonder" "Gilt ein Sonderfall: früher\nmindestens 10 Jahre ununter-\nbrochen Österreicher, nicht\ndurch Entziehung verloren,\njetzt hier; 1945 verfolgt\n(Wiedererwerb); Wiedererwerb\nnach Ehe; Anzeige (Verfolgte,\nIrrtum, Vaterschaft); Bundes-\nregierung; oder Ehe mit einem\nStaatsbediensteten im Ausland?" Lage.sonderfall "NOR40193317" (linkE `ausnahme10a)
        (.blatt .weiter10)
        (.fragen3 "deu" "Haben Sie den Deutschnachweis\n(oder Deutsch als Muttersprache)\nund die Prüfung über Österreich\n(oder einen Schulabschluss in\nGeschichte)?" Lage.deutschPruefung "NOR40193317" (linkV `nachweiseErfuellt)
          (.blatt .weiter10) (.blatt .deutsch) (.blatt .unterhaltOffen))
        (.blatt .unterhaltOffen))
      (.blatt .unterhaltOffen))
    (.blatt .unterhaltOffen)

def bild10 : Baum Lage Blatt :=
  .fragen3 "pass" "Geben Sie Ihre bisherige\nStaatsangehörigkeit nicht auf,\nobwohl Sie könnten, oder\nbehalten Sie sie absichtlich?\n(Nicht bei 1945 Verfolgten.)" Lage.passBehalten "NOR40278073" (linkV `Allgemein)
    (.blatt .pass) (.blatt .antrag) (.blatt .unterhaltOffen)

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

private def j (w : Weg) : String := toString (w.frist / 12)

def Blatt.kasten : Blatt → Kasten
  | .wohlSchon => k "wohl" "Vielleicht sind Sie schon\nÖsterreicher. Lassen Sie es bei\nder Behörde feststellen\n(Staatsbürgerschaftsnachweis).\nBei Geburt vor September 1983\ngelten andere Regeln. Haben Sie\nsie verloren: Bild 2." "NOR40154227" (linkE `abstammung)
  | .kind122 => k "kind122" "Das Kind hat in der Regel einen\nAnspruch, wenn es hier\nniedergelassen ist (oder der\nVater lange im Ausland lebt) und\nnichts an Sicherheit und Haltung\nentgegensteht. Antrag stellt der\ngesetzliche Vertreter." "NOR40205575" (linkE `anspruchUnmuendigesKind)
  | .vater59 => k "vater59" "Offen: Anzeige nach § 59 bei der\nBehörde. Sie wirkt rückwirkend ab\nder Geburt, außer die Behörde\nsieht eine Absicht zu täuschen.\nGebührenfrei." "NOR40278077" (linkV `Weg)
  | .verfolgt => k "verfolgt" "Offen: Anzeige nach § 58c (ohne\nAufenthalt und Deutsch,\ngebührenfrei) oder Wiedererwerb\nnach § 10 Abs 4 bei der Behörde\noder Botschaft. Für Nachkommen,\ndie selbst seit 1. Mai 2022\nwissentlich eine fremde\nStaatsangehörigkeit erworben oder\nsie durch Entziehung oder\nVerzicht verloren haben: gesperrt." "NOR40243224" (linkE `gesperrt58c)
  | .behandelt => k "behandelt" s!"Offen: Anzeige nach § 57,\nbinnen 6 Monaten ab Kenntnis des\nIrrtums ({Erwerb.falschbehandlungJahre false} Jahre Behandlung oder\ngeleisteter Dienst). Sofort zur\nBehörde." "NOR40154285" (linkE `anzeigeBis)
  | .staatenlos => k "staatenlos" "Offen: Es gibt einen eigenen\nAnspruch (Antrag bis 3 Jahre\nnach der Volljährigkeit, weitere\nBedingungen). Behörde fragen.\nSonst: Bild 3." "NOR40243222" (linkV `Weg)
  | .weiter2 => k "weiter2" "Weiter mit Bild 2." "NOR40278073" (linkE `ohneWartezeit)
  | .wegOffen => k "wegoffen" "Offen: Fragen Sie die\nLandesregierung\n(Staatsbürgerschaft). Manche\nWege haben Fristen: nicht\nwarten." "NOR40278073" (linkV `Weg)
  | .a12z2 => k "a12z2" "Anspruch ohne Wartezeit: Antrag\nbinnen 2 Jahren nach der\nVolljährigkeit (nicht versäumen).\nDie anderen Bedingungen gelten:\nweiter mit Bild 6." "NOR40205575" (linkE `anspruchAlsKindVerloren)
  | .a13 => k "a13" "Anspruch ohne Wartezeit: Antrag\nbinnen 5 Jahren nach Auflösung\nder Ehe (nicht versäumen). Die\nanderen Bedingungen gelten:\nweiter mit Bild 6." "NOR40076030" (linkE `anspruchNachEhe)
  | .ohneWarten => k "ohnewarten" "Sie dürfen ohne Wartezeit wieder\neingebürgert werden, ein Anspruch\nbesteht nicht. Verwaltungsstrafen\nhindern nicht. Weiter mit Bild 6\n(bisherigen Pass in der Regel\naufgeben)." "NOR40278073" (linkE `ohneWartezeit)
  | .weiter3 => k "weiter3" "Weiter mit Bild 3." "NOR40278073" (linkV `Weg.frist)
  | .frueherOffen => k "fofen" "Offen: Fragen Sie die Behörde.\nDie Fristen (2 Jahre nach der\nVolljährigkeit, 5 Jahre nach\nder Ehe) laufen. Sonst: Bild 3." "NOR40205575" (linkE `anspruchNachEhe)
  | .erstreckung => k "kerstr" "Offen: Die Verleihung wird nur\ngleichzeitig mit erstreckt.\nPartner: gemeinsamer Haushalt,\n6 Jahre hier, niedergelassen\n(oder Flüchtling, Lichtbild-\nausweis), 5 Jahre Ehe. Kind:\nminderjährig (bei schwerer\nBehinderung auch älter), ledig.\nEigene Wege: antworten Sie\noben mit „nein“." "NOR40278076" (linkE `erstreckungKind)
  | .a30 => k "a30" s!"Weg nach {j .hauptwohnsitz30Jahre} Jahren\nWohnsitz (Anspruch, außer\nnach Entziehung oder Verzicht\nfremd geworden).\nWeiter mit Bild 6." "NOR40205575" (linkV `Weg.anspruch)
  | .aEhe => k "aehe" s!"Weg über die Ehe (Anspruch),\n{j .ehegatte} Jahre. Ausgeschlossen: nach\nEntziehung (Militärdienst,\nDienst), oder zweite Ehe mit\nderselben Person, der nach der\nScheidung die Staatsbürgerschaft\nwegen Heirat verliehen wurde.\nWeiter mit Bild 6." "NOR40278074" (linkV `Weg.verfuegbar)
  | .weiter4 => k "weiter4" "Weiter mit Bild 4." "NOR40278074" (linkV `Weg.frist)
  | .a6 => k "a6" s!"Weg nach {j .ewrStaatsangehoerig} Jahren\n(Anspruch). Leistungen und\nEinsatz prüft die Behörde;\nbei Einsatz braucht es eine\nschriftliche Begründung,\nauch der Stelle.\nWeiter mit Bild 6." "NOR40278074" (linkV `ehegatte_sechs_jahre)
  | .a6b2 => k "a6b2" s!"Weg nach {j .deutschB2} Jahren\n(Anspruch). Das B2-Zeugnis\nersetzt nur den Deutsch-\nnachweis, die Prüfung über\nÖsterreich bleibt.\nWeiter mit Bild 6." "NOR40278074" (linkV `deutschErbracht)
  | .andersOffen => k "andoffen" "Offen: Das Gesetz nennt\nnur Beispiele. Lassen Sie\nprüfen, ob Ihr Einsatz\nebenso zählt, und\nbegründen Sie ihn\nschriftlich, auch durch\ndie Stelle.\nWeiter mit Bild 5." "NOR40278074" (linkV `Weg.verfuegbar)
  | .weiter5 => k "weiter5" "Weiter mit Bild 5." "NOR40205575" (linkV `Weg.frist)
  | .a15 => k "a15" s!"Weg nach {j .aufenthalt15Jahre} Jahren (Anspruch,\nwenn die Behörde die Integration\nanerkennt), außer nach\nEntziehung oder Verzicht fremd\ngeworden.\nWeiter mit Bild 6." "NOR40205575" (linkV `Weg.verfuegbar)
  | .aFlucht => k "aflucht" s!"Weg für Flüchtlinge nach\n{j .fluechtling} Jahren (Anspruch, wenn kein\nVerfahren zum Entzug läuft und\nauch die Voraussetzungen dafür\nnicht vorliegen).\nWeiter mit Bild 6." "NOR40278074" (linkV `Weg.verfuegbar)
  | .e10 => k "e10" s!"Sie dürfen nach {j .regulaer} Jahren\neingebürgert werden. Ein\nAnspruch besteht nicht.\nWeiter mit Bild 6." "NOR40278073" (linkV `regulaer_nie_anspruch)
  | .derzeitNicht => k "derzeit" "Derzeit nicht über diese Wege.\nPrüfen Sie später wieder. Daneben:\nfrühere Staatsbürger (Bild 2),\nKinder eines Österreichers, Ehe\nmit einem Staatsbediensteten im\nAusland, Leistungen (Bundes-\nregierung)." "NOR40278073" (linkV `kuerzesteFrist)
  | .dauerOffen => k "dauoffen" "Offen: Lassen Sie Ihre\nZeiten von der Behörde\nnachrechnen (Aufenthalt,\nNiederlassung, Wohnsitz)." "NOR40278073" (linkV `aufenthaltErfuellt)
  | .neueFrist => k "neufrist" "Die Frist läuft neu, ab der\nletzten rechtmäßigen Einreise\n(Haft: nur nach Verurteilung).\nWenn die Jahre seit der neuen\nEinreise reichen, prüfen Sie\nweiter." "NOR40278075" (linkV `auslandUnterbricht)
  | .strafe => k "strafe" "Derzeit nicht, auch bei bedingter\nStrafe. Eine Verurteilung zählt\nnicht mehr, wenn sie in Straf-\nregisterauskünfte an die Behörde\nnicht aufgenommen werden darf.\nAuslandsurteile nur, wenn die\nTat auch hier strafbar und das\nVerfahren fair war." "NOR40278073" (linkV `Allgemein)
  | .verfahren => k "verfahren" "Warten Sie den Abschluss ab.\nSolange das Verfahren läuft,\nwird nicht verliehen." "NOR40278073" (linkV `Allgemein)
  | .aufenthaltsverbot => k "aufverbot" "Derzeit nicht. Fragen Sie eine\nRechtsberatung, was das\nHindernis beendet und wann." "NOR40278073" (linkV `Allgemein)
  | .tatsachen53 => k "tat53" "Offen: Die Behörde prüft, ob\nsolche Tatsachen vorliegen. Dann\ndarf nicht verliehen werden.\nLassen Sie sich vorher beraten." "NOR40278073" (linkV `Allgemein)
  | .verwaltung => k "verwaltung" "Derzeit nicht. Nach der Tilgung\nder Strafen wieder prüfen." "NOR40278073" (linkV `Allgemein)
  | .sicherheit => k "sicherheit" "Offen: Die Behörde wägt das ab.\nLassen Sie sich beraten, bevor\nSie den Antrag stellen." "NOR40278073" (linkV `Allgemein)
  | .ausschlussOffen => k "ausschlussoffen" "Offen: Holen Sie einen\nStrafregisterauszug und Ihre\nAufenthaltsunterlagen und\nfragen Sie die Behörde." "NOR40278073" (linkV `allgemeinErfuellt)
  | .weiter7 => k "weiter7" "Weiter mit Bild 7." "NOR40278073" (linkV `allgemeinErfuellt)
  | .weiter8 => k "weiter8" "Weiter mit Bild 8." "NOR40278073" (linkV `allgemeinErfuellt)
  | .einkommen => k "einkommen" "Derzeit nicht. Prüfen Sie wieder,\nwenn Einkommen oder Unterhalt\nreichen. Zeiten mit Kinder-\nbetreuungsgeld zählen als\ngedeckt, wenn Sie es in den\nletzten 6 Monaten vor dem\nAntrag bezogen. Beim Kind unter\n14 aus Bild 1 nicht nötig." "NOR40278073" linkU
  | .weiter9 => k "weiter9" "Weiter mit Bild 9." "NOR40278073" linkU
  | .weiter10 => k "weiter10" "Weiter mit Bild 10." "NOR40193317" (linkV `nachweiseErfuellt)
  | .deutsch => k "deutsch" "Noch nicht. Holen Sie den\nNachweis: Deutsch und die\nPrüfung (wiederholbar)." "NOR40193317" (linkV `nachweiseErfuellt)
  | .pass => k "kpass" "Die Staatsbürgerschaft darf dann\nnicht verliehen werden, wenn\nder Austritt möglich und\nzumutbar ist. Klären Sie ihn\nvorher mit dem anderen Staat." "NOR40278073" (linkV `allgemeinErfuellt)
  | .antrag => k "antrag" "Antrag persönlich bei der\nLandesregierung. Mit anderer\nStaatsangehörigkeit meist\nzuerst die Zusage, dann 2 Jahre\nfür den Austritt. Die Behörde\nprüft Ihr Gesamtverhalten." "NOR40112634" (linkV `pruefe)
  | .unterhaltOffen => k "unterhaltoffen" "Offen: Lassen Sie Einkommen,\nNachweise und Austritt von der\nBehörde prüfen, bevor Sie\nbeantragen." "NOR40278073" (linkV `pruefe)

def diagramm1 : Diagramm := zeichnen "Bild 1: Schon Österreicher, oder ein anderer Weg?" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Frühere Staatsbürger" Blatt.kasten bild2
def diagramm3 : Diagramm := zeichnen "Bild 3: Wie lange sind Sie hier? Teil 1" Blatt.kasten bild3
def diagramm4 : Diagramm := zeichnen "Bild 4: Wie lange sind Sie hier? Teil 2" Blatt.kasten bild4
def diagramm5 : Diagramm := zeichnen "Bild 5: Wie lange sind Sie hier? Teil 3" Blatt.kasten bild5
def diagramm6 : Diagramm := zeichnen "Bild 6: Was schließt aus? Teil 1" Blatt.kasten bild6
def diagramm7 : Diagramm := zeichnen "Bild 7: Was schließt aus? Teil 2" Blatt.kasten bild7
def diagramm8 : Diagramm := zeichnen "Bild 8: Reicht Ihr Einkommen?" Blatt.kasten bild8
def diagramm9 : Diagramm := zeichnen "Bild 9: Deutsch und Prüfung" Blatt.kasten bild9
def diagramm10 : Diagramm := zeichnen "Bild 10: Bisherige Staatsangehörigkeit" Blatt.kasten bild10

/-- Zwei Bilder hintereinander: führt das erste auf `weiter`, zählt das Ergebnis des zweiten. -/
def danach (l : Lage) (a : Baum Lage Blatt) (weiter : Blatt) (b : Baum Lage Blatt) : Blatt :=
  if auswerten l a = weiter then auswerten l b else auswerten l a

/-- Die Bilder 3 bis 5 hintereinander. -/
def dauer (l : Lage) : Blatt :=
  if auswerten l bild3 = .weiter4 then danach l bild4 .weiter5 bild5 else auswerten l bild3

/-! ## Vergleich mit dem Modell -/

/-- Erfüllt `w` die persönlichen Voraussetzungen und die Aufenthaltsvoraussetzung? -/
def wegPasst (p : Person) (n : Nachweise) (a : Aufenthalt) (w : Weg) : Bool := w.verfuegbar p n && aufenthaltErfuellt w a

/-- Die Antworten auf die Bilder 3 bis 5 aus den Daten des Modells (ohne Erstreckung). Bei § 11a Abs 4 fasst eine Frage drei Wege zusammen;
    die andere Integration (Beispiele des § 11a Abs 6 Z 2 nicht erfüllt) ist im Modell Teil von `nachhaltigeIntegration`. -/
def lageDauer (p : Person) (n : Nachweise) (a : Aufenthalt) : Lage :=
  { erstreckung := .nein,
    wohnsitz30 := .ofBool (wegPasst p n a .hauptwohnsitz30Jahre),
    ehe := .ofBool (wegPasst p n a .ehegatte),
    sechsA := .ofBool (wegPasst p n a .ewrStaatsangehoerig || wegPasst p n a .imInlandGeboren || wegPasst p n a .aussergewoehnlicheLeistungen),
    b2 := .ofBool (wegPasst p n a .deutschB2),
    engagement := .ofBool (wegPasst p n a .nachhaltigeIntegration),
    andereIntegration := .nein,
    fuenfzehn := .ofBool (wegPasst p n a .aufenthalt15Jahre),
    fluechtling := .ofBool (wegPasst p n a .fluechtling),
    zehn := .ofBool (wegPasst p n a .regulaer) }

/-- **Satz (§§ 10, 11a, 12):** Die Bilder 3 bis 5 sagen genau dann ‚derzeit nicht‘, wenn keiner der zehn Wege des Modells passt. -/
theorem dauer_wie_modell (p : Person) (n : Nachweise) (a : Aufenthalt) :
    dauer (lageDauer p n a) = .derzeitNicht ↔ ∀ w : Weg, wegPasst p n a w = false := by
  have hw : (∀ w : Weg, wegPasst p n a w = false) ↔
      (wegPasst p n a .hauptwohnsitz30Jahre || wegPasst p n a .ehegatte
        || (wegPasst p n a .ewrStaatsangehoerig || wegPasst p n a .imInlandGeboren || wegPasst p n a .aussergewoehnlicheLeistungen)
        || wegPasst p n a .deutschB2 || wegPasst p n a .nachhaltigeIntegration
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
  generalize (wegPasst p n a .ewrStaatsangehoerig || wegPasst p n a .imInlandGeboren || wegPasst p n a .aussergewoehnlicheLeistungen) = b3
  generalize wegPasst p n a .deutschB2 = b4
  generalize wegPasst p n a .nachhaltigeIntegration = b5
  generalize wegPasst p n a .aufenthalt15Jahre = b6
  generalize wegPasst p n a .fluechtling = b7
  generalize wegPasst p n a .regulaer = b8
  revert b1 b2 b3 b4 b5 b6 b7 b8
  decide +kernel

/-- Die Antworten auf die Bilder 6 und 7 aus den Daten des Modells. -/
def lageAus (g : Allgemein) (unterbrochen : Bool) : Lage :=
  { unterbrochen := .ofBool unterbrochen,
    strafe := .ofBool (!g.keineVerurteilungenOderVerfahren), verfahren := .nein,
    aufenthaltsverbot := .ofBool g.verleihungshindernisAbs2, tatsachen := .nein, verwaltung := .nein,
    sicherheit := .ofBool (!(g.internationaleBeziehungenUnberuehrt && g.bejahendEingestellt && g.keineSchaedlichenBeziehungen)) }

/-- **Satz (§ 10 Abs 1 Z 2 bis 8, Abs 2):** Bilder 6 und 7 führen genau dann weiter, wenn die allgemeinen Voraussetzungen des Modells erfüllt sind (ohne
    § 10 Abs 3, der in Bild 10 gefragt wird) und die Frist nicht unterbrochen ist. -/
theorem ausschluesse_wie_modell (v z s f ab unt : Bool) :
    let g : Allgemein := ⟨v, z, s, f, ab, false⟩
    (danach (lageAus g unt) bild6 .weiter7 bild7 = .weiter8 ↔ allgemeinErfuellt g = true ∧ unt = false) := by
  revert v z s f ab unt
  decide +kernel

/-- **Satz (§§ 10 Abs 1 Z 7, Abs 3):** Bilder 8 bis 10 führen genau dann zum Antrag, wenn der Unterhalt gesichert oder unverschuldet nicht zu sichern
    ist, die Nachweise erbracht sind und der bisherige Pass nicht zurückbehalten wird. -/
theorem antrag_wie_modell (eink unv deu pass : Bool) :
    let l : Lage := { einkommen := .ofBool eink, unverschuldet := .ofBool unv, koerper := .nein, schule := .nein, sonderfall := .nein,
                      deutschPruefung := .ofBool deu, passBehalten := .ofBool pass }
    ((if auswerten l bild8 = .weiter9 then danach l bild9 .weiter10 bild10 else auswerten l bild8) = .antrag ↔
      (eink || unv) = true ∧ deu = true ∧ pass = false) ∧
    nachweiseErfuellt .regulaer
      { keineNachweise with deutschNachweis := deu, pruefungBestanden := deu } = deu := by
  revert eink unv deu pass
  decide +kernel

/-- **Satz (§ 10a Abs 2 und 3):** Bild 9 überspringt die Nachweise genau dann, wenn eine Ausnahme des Abs 2 oder die Schulregel des Abs 3 gilt. -/
theorem ausnahme_wie_modell (fall unm ges hand mind prim sek pos : Bool) :
    let l : Lage := { koerper := .ofBool (Erwerb.ausnahme10a false unm ges hand), schule := .ofBool (Erwerb.schuelerNachweise mind prim sek pos),
                      sonderfall := .ofBool (Erwerb.ausnahme10a fall false false false), deutschPruefung := .nein }
    (auswerten l bild9 = .weiter10 ↔ Erwerb.ausnahme10a fall unm ges hand = true ∨ Erwerb.schuelerNachweise mind prim sek pos = true) := by
  revert fall unm ges hand mind prim sek pos
  decide +kernel

/-- **Satz (§§ 10 Abs 4, 12 Abs 1 Z 2, 13):** Bild 2 führt genau dann zu einem der drei Wege, wenn das Modell ihn bejaht. -/
theorem frueher_wie_modell (nv ent sf rm ehe sf2 auf af : Bool) (jahre : Nat) (antrag2 antrag5 : Datum) :
    let kindW := Erwerb.anspruchAlsKindVerloren nv ent sf rm ⟨2027, 1, 1⟩ antrag2
    let eheW := Erwerb.anspruchNachEhe ehe sf2 auf ⟨2027, 1, 1⟩ antrag5
    let zehnW := Erwerb.ohneWartezeit af jahre ent
    let l : Lage := { alsKind := .ofBool kindW, durchEhe := .ofBool eheW, zehnJahreStb := .ofBool zehnW }
    (auswerten l bild2 = .a12z2 ↔ kindW = true) ∧ (auswerten l bild2 = .a13 ↔ kindW = false ∧ eheW = true) ∧
    (auswerten l bild2 = .ohneWarten ↔ kindW = false ∧ eheW = false ∧ zehnW = true) := by
  have key : ∀ a b c : Bool,
      let l : Lage := { alsKind := .ofBool a, durchEhe := .ofBool b, zehnJahreStb := .ofBool c }
      (auswerten l bild2 = .a12z2 ↔ a = true) ∧ (auswerten l bild2 = .a13 ↔ a = false ∧ b = true) ∧
      (auswerten l bild2 = .ohneWarten ↔ a = false ∧ b = false ∧ c = true) := by
    intro a b c
    revert a b c
    decide +kernel
  exact key _ _ _

/-- **Satz (§ 12 Abs 2):** Bild 1 führt genau dann zum Anspruch des Kindes, wenn er nach dem Modell besteht (ohne Abstammung). -/
theorem kind_wie_modell (unm vater anerk par7 nieder : Bool) :
    auswerten { abstammung := .nein, kindVater := .ofBool (Erwerb.anspruchUnmuendigesKind unm vater anerk par7 nieder) } bild1 = .kind122 ↔
      Erwerb.anspruchUnmuendigesKind unm vater anerk par7 nieder = true := by
  revert unm vater anerk par7 nieder
  decide +kernel

/-! ## Struktur -/

def alleBlaetter : List Blatt :=
  [.wohlSchon, .kind122, .vater59, .verfolgt, .behandelt, .staatenlos, .weiter2, .wegOffen, .a12z2, .a13, .ohneWarten, .weiter3, .frueherOffen,
   .erstreckung, .a30, .aEhe, .weiter4, .a6, .a6b2, .andersOffen, .weiter5, .a15, .aFlucht, .e10, .derzeitNicht, .dauerOffen, .neueFrist, .strafe,
   .verfahren, .aufenthaltsverbot, .tatsachen53, .verwaltung, .sicherheit, .ausschlussOffen, .weiter7, .weiter8, .einkommen, .weiter9, .weiter10,
   .deutsch, .pass, .antrag, .unterhaltOffen]

def alleBilder : List (Baum Lage Blatt) := [bild1, bild2, bild3, bild4, bild5, bild6, bild7, bild8, bild9, bild10]

/-- **Satz:** Jedes Ergebnis steht in einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (alleBilder.flatMap (·.blaetter)).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten alleBilder = true := by decide +kernel

def alleDiagramme : List Diagramm :=
  [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8, diagramm9, diagramm10]

/-- **Satz:** Die Bilder sind wohlgeformt und alle Kästen verlinkt. -/
theorem wohlgeformt : alleDiagramme.all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : alleDiagramme.all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.StbG.DiagrammVerleihung

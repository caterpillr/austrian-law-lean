import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.TilgG.Auskunft
import AustrianLawLean.StGB.BedingteNachsicht
import AustrianLawLean.VStG.TilgungAnsprueche55
import AustrianLawLean.FinStrG.Tilgung

/-!
# Entscheidungsbäume ‚Ist meine Vorstrafe getilgt, und muss ich sie angeben?‘

Sieben Bilder: (1) Vorstrafe, und kann sie getilgt werden? (2) Wann beginnt die Frist? (3) Wie lange? (4) Mehrere Urteile.
(5) und (6) Strafregisterbescheinigung. (7) Muss ich es angeben? Fassung: RIS, geprüft am 30. Dezember 2026; die Fassungen zum 1. Jänner
und zum 1. Juni 2027 der verwendeten Paragraphen sind wortgleich. TilgG §§ 1 (`NOR40270719`), 2 (`NOR12029049`), 3
(`NOR40270720`), 4 (`NOR40270721`), 4a (`NOR40270718`), 5 (`NOR40105172`), 6 (`NOR40272233`), 7 (`NOR40270723`); StRegG § 10
(`NOR40270701`); VStG § 55 (`NOR40205659`); FinStrG § 186 (`NOR40161310`); StGB §§ 43 (`NOR40217845`), 48 (`NOR40250134`);
StPO § 491 (`NOR40164043`).

## Befunde

* **Frist (`dauer_wie_modell`):** Die Jahre in Bild 3 sind die `einzelfristMonate` des Modells, auch die verlängerten.
* **‚Nie‘ und ‚noch nicht‘ (`eingang_nie_wie_modell`, `eingang_noch_nicht_wie_modell`):** Sagt Bild 1 ‚wird nicht getilgt‘ oder
  Bild 2 ‚Frist läuft noch nicht‘, sagt das Modell dasselbe.
* **Bescheinigung (`bescheinigung_wie_modell`):** Bei genau einer Verurteilung stimmen die Bilder 5 und 6 mit
  `TilgG.Auskunft.erscheint` überein.
* **Angeben (`angeben_wie_modell`):** Bild 7 folgt `Empfaenger.mussAngeben`: Pflicht, keine Pflicht oder offen.

## Lesarten und Offenes

* **§ 4a Abs 4a:** Der Absatz sagt nur, dass eine verlängerte Frist die Tilgung anderer Urteile weder hindert noch verlängert. Ob
  andere Urteile die verlängerte Frist des Sexualurteils selbst verlängern, sagt er anders als Abs 4 (Unterbringung) nicht. Das
  Modell `TilgG.Tilgungsfrist.eigenstaendig` rechnet es eigenständig; Bild 4 sagt ‚offen‘.
* **Unterbringung und Schuldspruch ohne Strafe zusammen** (§ 3 Abs 1 Z 1 und 4): Das Modell rechnet 3 Jahre, Bild 3 fragt die
  Unterbringung zuerst und sagt 15 Jahre, die längere, sichere Seite; `dauer_wie_modell` schließt diesen Fall aus.
* **‚Weiß nicht‘** bei ‚getilgt‘ und ‚beschränkt‘ geht wie ‚nein‘: lieber nicht verschweigen.

## Nicht modelliert

* Ob der Arbeitgeber fragen darf (Arbeitsrecht) und sonstige Gesetze mit eigener Angabepflicht.
* § 1 Abs 5 Satz 2 (Auskünfte nach §§ 9b und 10a StRegG), die Verwertung bei Prognosen (siehe `TilgG/Anschluss.lean`),
  Verbandsgeldbußen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 7 TilgG, § 10 StRegG als Entscheidungsbäume (sieben Bilder) | `dauer_wie_modell`, `eingang_nie_wie_modell`, `eingang_noch_nicht_wie_modell`, `bescheinigung_wie_modell`, `angeben_wie_modell`, `dauer_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.TilgG.DiagrammTilgung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Tilgungsfrist
open Auskunft

/-- Was man über das eigene Urteil weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  -- Bild 1
  gericht : Wertung := .offen
  nie : Wertung := .offen
  -- Bild 2
  ausland : Wertung := .offen
  erledigt : Wertung := .offen
  mehrere : Wertung := .offen
  -- Bild 3
  sexualVerlaengert : Wertung := .offen
  sexualListe : Wertung := .offen
  unterbringung : Wertung := .offen
  jugendOhneStrafe : Wertung := .offen
  nurJugend : Wertung := .offen
  ueber3 : Wertung := .offen
  ueber1 : Wertung := .offen
  -- Bild 4
  vorherGetilgt : Wertung := .offen
  zusatz : Wertung := .offen
  eigenstaendigDabei : Wertung := .offen
  kurz : Wertung := .offen
  -- Bilder 5 und 6
  getilgt : Wertung := .offen
  besondere : Wertung := .offen
  mehrereOffen : Wertung := .offen
  bisDrei : Wertung := .offen
  bisSechs : Wertung := .offen
  dreiJahreVorbei : Wertung := .offen
  -- Bild 7
  beschraenkt : Wertung := .offen
  pflichtStelle : Wertung := .offen
  unklareStelle : Wertung := .offen

inductive Blatt where
  -- Bilder 1 und 2
  | keineVorstrafe | nieGetilgt | weiterBeginn | auslandUrteil | fristLaeuftNochNicht | mehrereUrteile | laenge | unklarEingang
  -- Bild 3
  | sexualDoppelt | sexualHalb | j15 | j3 | jugend5 | j15h | j10 | j5 | unklarDauer
  -- Bild 4
  | getrennt | eineStrafe | eigen | nurKurze | gemeinsam | unklarMehrere
  -- Bilder 5 und 6
  | getilgtKein | besondereDrin | mehrereRechnen | weiterBesch | sofortNicht | spaeterNicht | nochDrin | immerDrin | unklarBesch
  -- Bild 7
  | getilgtNein | nichtBeschraenkt | stellePflicht | stelleOffen | keineAngabe
  deriving DecidableEq, Repr

/-- Eine Frage mit ‚ja‘ und ‚nein oder unsicher‘: Unsicher zählt wie nein, die sichere Seite. -/
def jaSonst (id text : String) (wert : Lage → Wertung) (nor url : String) (ja sonst : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nunsicher", wert := fun l => if wert l = .ja then 0 else 1 }
    fun i => if i = 0 then ja else sonst

def linkT (n : Lean.Name) : String := docs `AustrianLawLean.TilgG.Tilgungsfrist (`AustrianLawLean.TilgG.Tilgungsfrist ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.TilgG.Auskunft (`AustrianLawLean.TilgG.Auskunft ++ n)

def p1 : String := "NOR40270719"
def p2 : String := "NOR12029049"
def p3 : String := "NOR40270720"
def p4 : String := "NOR40270721"
def p4a : String := "NOR40270718"
def p5 : String := "NOR40105172"
def p6 : String := "NOR40272233"
def p7 : String := "NOR40270723"

/-! ## Die Bäume -/

def eingangBaum : Baum Lage Blatt :=
  .fragen3 "gericht" "Hat ein Strafgericht Sie\nschuldig gesprochen? (Urteil\noder Strafverfügung des\nGerichts)" Lage.gericht "NOR40164043" (linkT `Verurteilung)
    (.fragen2 "nie" "Lebenslange Haft (auch in\neinem anderen Urteil) oder\nSexualstraftat mit mehr als\n5 Jahren Haft?" Lage.nie p5 (linkT `untilgbar) .unklarEingang
      (.blatt .nieGetilgt) (.blatt .weiterBeginn))
    (.blatt .keineVorstrafe) (.blatt .unklarEingang)

def beginnBaum : Baum Lage Blatt :=
  .fragen3 "ausland" "Ist das Urteil aus dem\nAusland?" Lage.ausland p7 (linkT `auslandGleich)
    (.blatt .auslandUrteil)
    (.fragen2 "erledigt" "Ist jede Strafe erledigt:\nbezahlt, verbüßt oder\nnachgesehen (auch bedingt,\nohne Widerruf), auch jede\nMaßnahme?" Lage.erledigt p2 (linkT `beginn) .unklarEingang
      (.fragen2 "mehrere" "Gibt es noch andere Urteile\neines Strafgerichts?" Lage.mehrere p4 (linkT `gemeinsamesEnde) .unklarEingang
        (.blatt .mehrereUrteile) (.blatt .laenge))
      (.blatt .fristLaeuftNochNicht))
    (.blatt .unklarEingang)

def dauerBaum : Baum Lage Blatt :=
  .fragen3 "sex" "Sexualstraftat mit\nunbedingter Haft (auch nur\nzum Teil) oder mit\nUnterbringung dafür?" Lage.sexualVerlaengert p4a (linkT `verlaengerungAktiv)
    (.fragen2 "liste" "War es Vergewaltigung,\ngeschlechtliche Nötigung,\nMissbrauch von Kindern oder\nJugendlichen, sexueller\nÜbergriff oder\nMissbrauchsmaterial (§§ 201\nbis 207b)?" Lage.sexualListe p4a (linkT `einzelfristMonate) .unklarDauer
      (.blatt .sexualDoppelt) (.blatt .sexualHalb))
    (.fragen2 "unterbr" "Wurde Ihre Unterbringung in\neinem forensisch-\ntherapeutischen Zentrum\nangeordnet?" Lage.unterbringung p3 (linkT `grundfristJahre) .unklarDauer
      (.blatt .j15)
      (.fragen2 "jofs" "Jugendstraftat: Schuldspruch\nohne Strafe oder mit\nvorbehaltener Strafe?" Lage.jugendOhneStrafe p3 (linkT `grundfristJahre) .unklarDauer
        (.blatt .j3)
        (.fragen2 "nurj" "Nur wegen Straftaten\nverurteilt, die Sie mit 14\nbis 17 begangen haben?" Lage.nurJugend p3 (linkT `grundfristJahre) .unklarDauer
          (.blatt .jugend5)
          (.fragen2 "u3" "Mehr als 3 Jahre Haft?\n(Geldstrafe daneben:\nErsatzhaft dazuzählen)" Lage.ueber3 p3 (linkT `basisJahre) .unklarDauer
            (.blatt .j15h)
            (.fragen2 "u1" "Mehr als 1 Jahr Haft?" Lage.ueber1 p3 (linkT `basisJahre) .unklarDauer
              (.blatt .j10) (.blatt .j5))))))
    (.blatt .unklarDauer)

def mehrereBaum : Baum Lage Blatt :=
  .fragen3 "vorher" "War das frühere Urteil\nschon getilgt, als das\nneue rechtskräftig\nwurde?" Lage.vorherGetilgt p4 (linkT `vorherUngetilgt)
    (.blatt .getrennt)
    (.fragen2 "zusatz" "Ist das neue Urteil eine\nZusatzstrafe zum\nfrüheren, oder dieselbe\nTat im In- und Ausland?" Lage.zusatz p4 (linkT `gemeinsamesEnde) .unklarMehrere
      (.blatt .eineStrafe)
      (.fragen2 "eigen" "Ist ein Sexualurteil mit\nunbedingter Haft oder\neine Unterbringung\ndabei?" Lage.eigenstaendigDabei p4 (linkT `eigenstaendig) .unklarMehrere
        (.blatt .eigen)
        (.fragen2 "kurz" "Haben alle Urteile bis\nauf eines höchstens 1\nMonat Haft oder\nErsatzhaft?" Lage.kurz p4 (linkT `geringfuegig) .unklarMehrere
          (.blatt .nurKurze) (.blatt .gemeinsam))))
    (.blatt .unklarMehrere)

def bescheinigungBaum : Baum Lage Blatt :=
  jaSonst "getilgt" "Ist das Urteil schon\ngetilgt? (Bilder 1 bis 4)" Lage.getilgt p1 (linkT `getilgt)
    (.blatt .getilgtKein)
    (.fragen3 "besonders" "Brauchen Sie eine besondere\nBescheinigung: Arbeit mit\nKindern, Pflege oder\nterroristische Strafsachen?" Lage.besondere "NOR40270701" (linkA `Art)
      (.blatt .besondereDrin)
      (.fragen2 "mehrereo" "Mehr als ein noch nicht\ngetilgtes Urteil?\n(Unterbringung nicht\nmitzählen)" Lage.mehrereOffen p6 (linkA `beschraenktImRegister) .unklarBesch
        (.blatt .mehrereRechnen) (.blatt .weiterBesch))
      (.blatt .unklarBesch))

def beschraenkungBaum : Baum Lage Blatt :=
  .fragen3 "bisdrei" "Haft und Ersatzhaft zusammen\nhöchstens 3 Monate (Taten\nvor 21: 6 Monate), oder\nUnterbringung?" Lage.bisDrei p6 (linkA `abs2)
    (.blatt .sofortNicht)
    (.fragen2 "bissechs" "Höchstens 6 Monate (Taten\nvor 21: 1 Jahr)?" Lage.bisSechs p6 (linkA `abs3) .unklarBesch
      (.fragen2 "dreij" "Sind 3 Jahre vorbei: ab\nFristbeginn, bei bedingter\nStrafe oder Entlassung ab\ndieser?" Lage.dreiJahreVorbei p6 (linkA `beschraenkungsbeginn) .unklarBesch
        (.blatt .spaeterNicht) (.blatt .nochDrin))
      (.blatt .immerDrin))
    (.blatt .unklarBesch)

def angebenBaum : Baum Lage Blatt :=
  jaSonst "getilgt5" "Ist das Urteil schon\ngetilgt?" Lage.getilgt p1 (linkT `getilgt)
    (.blatt .getilgtNein)
    (jaSonst "beschr" "Steht es nicht mehr in der\nnormalen\nStrafregisterbescheinigung?\n(Bilder 5 und 6)" Lage.beschraenkt p6 (linkA `beschraenktImRegister)
      (.fragen2 "pflicht" "Fragt ein Gericht oder die\nPolizei im Strafverfahren,\neine Gnadenbehörde, oder\ngeht es um eine Prüfung zu\nWaffen, Sprengmitteln,\nLuftfahrt, kritischen\nEinrichtungen, Sicherheit\noder Staatsschutz?" Lage.pflichtStelle p6 (linkA `Empfaenger.mussAngeben) .stelleOffen
        (.blatt .stellePflicht)
        (.fragen2 "unklarstelle" "Finanzstrafbehörde, Gericht\nzum Wohl einer\nschutzberechtigten Person\noder Strafvollzugsanstalt?" Lage.unklareStelle p6 (linkA `Empfaenger.mussAngeben) .stelleOffen
          (.blatt .stelleOffen) (.blatt .keineAngabe)))
      (.blatt .nichtBeschraenkt))

/-! ## Die Texte -/

def Blatt.kasten : Blatt → Kasten
  | .keineVorstrafe => ⟨"k-keine", "Keine Vorstrafe nach dem\nTilgungsgesetz.\nVerwaltungsstrafe: meist 5\nJahre nach Rechtskraft\ngetilgt. Finanzstrafe vom\nAmt: eigene Fristen.\nDiversion ist kein Urteil.", .ende, "NOR40205659", linkT `Verurteilung⟩
  | .nieGetilgt => ⟨"k-nie", "Wird nicht getilgt.\nLebenslang: nie, auch kein\nanderes Urteil.\nSexualstraftat: außer das\nGericht erklärt sie auf\nAntrag für tilgbar\n(frühestens 15 Jahre nach\nFristbeginn). Ob dann andere\nUrteile stehen bleiben, ist\noffen.", .ende, p5, linkT `untilgbar⟩
  | .weiterBeginn => ⟨"k-weiter2", "Weiter mit Bild 2: Wann\nbeginnt die Frist?", .ende, p2, linkT `beginn⟩
  | .auslandUrteil => ⟨"k-ausland", "Zählt wie ein Urteil hier,\nwenn die Tat auch hier\nstrafbar ist und das\nVerfahren fair war. Frist ab\nRechtskraft plus Strafdauer\n(Bild 3 für die Länge).\nSonst offen: Rechtsberatung.", .ende, p7, linkT `auslandBeginn⟩
  | .fristLaeuftNochNicht => ⟨"k-nochnicht", "Die Frist läuft noch nicht.\nSie beginnt erst, wenn alles\nerledigt ist. Bis dahin ist\nnichts getilgt.", .ende, p2, linkT `beginn⟩
  | .mehrereUrteile => ⟨"k-mehrere", "Weiter mit Bild 4. Urteile\nkönnen nur gemeinsam getilgt\nwerden.", .ende, p4, linkT `tilgungsende⟩
  | .laenge => ⟨"k-laenge", "Frist läuft ab dem Tag, an\ndem alles erledigt war.\nBedingte Strafe ohne\nWiderruf: ab Rechtskraft.\nBedingt entlassen: ab der\nEntlassung. Wie lange: Bild\n3.", .ende, "NOR40217845", docs `AustrianLawLean.StGB.BedingteNachsicht `AustrianLawLean.StGB.BedingteNachsicht.fristbeginn⟩
  | .unklarEingang => ⟨"k-unklar1", "Offen. Gehen Sie davon aus,\ndass noch nichts getilgt\nist. Fragen Sie beim Gericht\nnach, wann alles erledigt\nwar.", .ende, p2, linkT `beginn⟩
  | .sexualDoppelt => ⟨"k-doppelt", "Frist doppelt: statt 5, 10\noder 15 Jahre 10, 20 oder\n30. Grundfrist: nach\nHaftdauer, bei Unterbringung\n15. Teilweise bedingt:\nsicherheitshalber so\nrechnen. Verlängerung kann\ndas Gericht auf Antrag\nbeenden, frühestens nach der\nGrundfrist.", .ende, p4a, linkT `einzelfristMonate⟩
  | .sexualHalb => ⟨"k-halb", "Um die Hälfte länger: statt\n5, 10 oder 15 Jahre 7,5, 15\noder 22,5. Teilweise\nbedingt: sicherheitshalber\nso rechnen. Verlängerung\nkann das Gericht auf Antrag\nbeenden, frühestens nach der\nGrundfrist.", .ende, p4a, linkT `einzelfristMonate⟩
  | .j15 => ⟨"k-15u", "15 Jahre ab Fristbeginn. Die\nUnterbringung wird für sich\ngetilgt.", .ende, p3, linkT `grundfristJahre⟩
  | .j3 => ⟨"k-3", "3 Jahre ab Fristbeginn. Bei\neinem Schuldspruch mit\nvorbehaltener Strafe nicht\nvor dem Beschluss, dass\nendgültig abgesehen wird.", .ende, p3, linkT `grundfristJahre⟩
  | .jugend5 => ⟨"k-5j", "5 Jahre ab Fristbeginn, auch\nbei längerer Haft.", .ende, p3, linkT `grundfristJahre⟩
  | .j15h => ⟨"k-15", "15 Jahre ab Fristbeginn.", .ende, p3, linkT `basisJahre⟩
  | .j10 => ⟨"k-10", "10 Jahre ab Fristbeginn.", .ende, p3, linkT `basisJahre⟩
  | .j5 => ⟨"k-5", "5 Jahre ab Fristbeginn. Das\ngilt auch für nur eine\nGeldstrafe oder gar keine\nStrafe.", .ende, p3, linkT `basisJahre⟩
  | .unklarDauer => ⟨"k-unklar2", "Offen. Rechnen Sie mit der\nlängsten Frist, die in Frage\nkommt, und lassen Sie das\nUrteil prüfen.", .ende, p3, linkT `basisJahre⟩
  | .getrennt => ⟨"k-getrennt", "Jedes Urteil für sich:\nBild 3.", .ende, p4, linkT `vorherUngetilgt⟩
  | .eineStrafe => ⟨"k-eine", "Zählt wie ein Urteil:\nFrist nach der Summe der\nStrafen (Bild 3).", .ende, p4, linkT `gemeinsamesEnde⟩
  | .eigen => ⟨"k-eigen", "Unterbringung: wird für\nsich getilgt.\nSexualurteil: bremst die\nanderen nicht. Ob die\nanderen seine Frist\nverlängern, ist offen.\nRechtsberatung.", .ende, p4a, linkT `eigenstaendig⟩
  | .nurKurze => ⟨"k-kurz", "Die kurzen verlängern\nnichts. Getilgt wird\naber erst gemeinsam,\nwenn die letzte\nEinzelfrist abgelaufen\nist (Bild 3 je Urteil).", .ende, p4, linkT `gemeinsamesEnde⟩
  | .gemeinsam => ⟨"k-gemeinsam", "Alle gemeinsam: Frist\nnach der Summe der\nStrafen, aber mindestens\nso viele Jahre länger\nals die späteste\nEinzelfrist, wie es\nUrteile gibt (2 Urteile:\n2 Jahre). Datum\nausrechnen lassen.", .ende, p4, linkT `fristLange⟩
  | .unklarMehrere => ⟨"k-unklar3", "Offen. Rechnen Sie nicht\nselbst: Holen Sie alle\nUrteile und eine\nBeratung. Bis dahin gilt\nnichts als getilgt.", .ende, p4, linkT `tilgungsende⟩
  | .getilgtKein => ⟨"k-getilgt", "Steht in keiner\nBescheinigung, auch nicht in\neiner besonderen.", .ende, p1, linkA `getilgt_nie_in_bescheinigung⟩
  | .besondereDrin => ⟨"k-bes", "Kinder und Pflege:\nSexualstraftaten stehen\ndrin. Terror-Bescheinigung:\nTerror- und staatsfeindliche\nDelikte. Auch bei nur\nbeschränkter Auskunft. Dazu\nbestimmte Weisungen und\nVerbote.", .ende, "NOR40270701", linkA `besondere_bescheinigung_ignoriert_beschraenkung⟩
  | .mehrereRechnen => ⟨"k-mehr", "Nur verborgen, wenn jedes\neinzeln die Grenzen erfüllt,\nhöchstens 4 sind und alle\nzusammen höchstens 9 Monate\n(alle Taten vor 21: 18\nMonate). Im Zweifel: steht\ndrin.", .ende, p6, linkA `alles_oder_nichts⟩
  | .weiterBesch => ⟨"k-weiter6", "Weiter mit Bild 6.", .ende, p6, linkA `beschraenktImRegister⟩
  | .sofortNicht => ⟨"k-sofort", "Steht nicht in der normalen\nBescheinigung, ab\nRechtskraft. Getilgt ist es\ndamit nicht.", .ende, p6, linkA `kleine_strafe_sofort_beschraenkt⟩
  | .spaeterNicht => ⟨"k-spaet", "Steht nicht mehr in der\nnormalen Bescheinigung.\nGetilgt ist es damit nicht.", .ende, p6, linkA `beschraenkungsbeginn⟩
  | .nochDrin => ⟨"k-noch", "Steht noch drin, bis die 3\nJahre vorbei sind.", .ende, p6, linkA `beschraenkungsbeginn⟩
  | .immerDrin => ⟨"k-immer", "Steht drin, bis es getilgt\nist.", .ende, p6, linkA `beschraenkungsbeginn⟩
  | .unklarBesch => ⟨"k-unklar4", "Offen. Rechnen Sie damit,\ndass es drinsteht. Eine\nBescheinigung zeigt Ihnen,\nwas heute erscheint.", .ende, "NOR40270701", linkA `bescheinigung⟩
  | .getilgtNein => ⟨"k-nein-g", "Sie müssen es nicht angeben.", .ende, p1, linkA `getilgt_nie_in_auskunft⟩
  | .nichtBeschraenkt => ⟨"k-nbeschr", "Offen: Das Gesetz befreit\nSie nicht vom Angeben. Ob\njemand fragen darf, ist eine\nandere Frage. Nichts\nFalsches sagen, vorher\nberaten lassen.", .ende, p6, linkA `beschraenktImRegister⟩
  | .stellePflicht => ⟨"k-pflicht", "Die Befreiung gilt hier\nnicht. Ob Sie überhaupt\nantworten müssen, regelt das\nVerfahren (Beschuldigte\ndürfen schweigen). Nichts\nFalsches sagen.", .ende, p6, linkA `Empfaenger.mussAngeben⟩
  | .stelleOffen => ⟨"k-stelleoffen", "Offen, ob Sie es angeben\nmüssen. Nichts Falsches\nsagen und vorher\nRechtsberatung holen.", .ende, p6, linkA `Empfaenger.mussAngeben⟩
  | .keineAngabe => ⟨"k-keineang", "Nach diesem Gesetz müssen\nSie es nicht angeben. Andere\nGesetze können mehr\nverlangen.", .ende, p6, linkA `Empfaenger.mussAngeben⟩

def eingangDiagramm : Diagramm :=
  zeichnen "Vorstrafe: Kann sie getilgt werden?\nBild 1 von 7" Blatt.kasten eingangBaum
def beginnDiagramm : Diagramm :=
  zeichnen "Wann beginnt die Frist?\nBild 2 von 7" Blatt.kasten beginnBaum
def dauerDiagramm : Diagramm :=
  zeichnen "Ein Urteil: Wie lange?\nBild 3 von 7" Blatt.kasten dauerBaum
def mehrereDiagramm : Diagramm :=
  zeichnen "Mehrere Urteile\nBild 4 von 7" Blatt.kasten mehrereBaum
def bescheinigungDiagramm : Diagramm :=
  zeichnen "Steht es in der Strafregisterbescheinigung?\nBild 5 von 7" Blatt.kasten bescheinigungBaum
def beschraenkungDiagramm : Diagramm :=
  zeichnen "Nur beschränkte Auskunft?\nBild 6 von 7" Blatt.kasten beschraenkungBaum
def angebenDiagramm : Diagramm :=
  zeichnen "Muss ich es angeben?\nBild 7 von 7" Blatt.kasten angebenBaum

/-! ## Vergleich mit dem Modell -/

/-- Antworten von Bild 2 für eine Verurteilung des Modells. -/
def lageDauer (v : Verurteilung) : Lage :=
  { sexualVerlaengert := .ofBool (verlaengerungAktiv v), sexualListe := .ofBool (v.gruppe = .sexualliste),
    unterbringung := .ofBool v.unterbringung, jugendOhneStrafe := .ofBool v.jugendAbsehenOderVorbehalt,
    nurJugend := .ofBool (nurJugendFestgestellt v), ueber3 := .ofBool (decide (1080 < strafmass v)), ueber1 := .ofBool (decide (360 < strafmass v)) }

/-- Die Grundfrist in Jahren, die ein Kasten ohne Verlängerung nennt. -/
def Blatt.jahre : Blatt → Option Nat
  | .j15 | .j15h => some 15
  | .j10 => some 10
  | .j5 | .jugend5 => some 5
  | .j3 => some 3
  | _ => none

/-- **Satz (§§ 3, 4a):** Ohne Verlängerung nennt Bild 3 genau die Frist des Modells, mit Verlängerung das Doppelte oder das
    Anderthalbfache der Grundfrist. -/
theorem dauer_wie_modell (v : Verurteilung) (hk : v.unterbringung = false ∨ v.jugendAbsehenOderVorbehalt = false) :
    (verlaengerungAktiv v = false → (auswerten (lageDauer v) dauerBaum).jahre.map (12 * ·) = some (einzelfristMonate v)) ∧
    (verlaengerungAktiv v = true → v.gruppe = .sexualliste →
      auswerten (lageDauer v) dauerBaum = .sexualDoppelt ∧ einzelfristMonate v = 12 * grundfristJahre v + 12 * grundfristJahre v) ∧
    (verlaengerungAktiv v = true → v.gruppe = .zehnterAbschnittSonst →
      auswerten (lageDauer v) dauerBaum = .sexualHalb ∧ einzelfristMonate v = 12 * grundfristJahre v + 12 * grundfristJahre v / 2) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    simp only [dauerBaum, Baum.fragen2, Baum.fragen3, auswerten, Frage.janein, Frage.dreifach, drei, lageDauer, h, Wertung.ofBool, stelle]
    cases hu : v.unterbringung <;> cases hj : v.jugendAbsehenOderVorbehalt <;> cases hn : nurJugendFestgestellt v <;>
      by_cases h3 : 1080 < strafmass v <;> by_cases h1 : 360 < strafmass v <;>
      first
        | (rw [hu, hj] at hk; simp at hk; done)
        | simp [auswerten, drei, Blatt.jahre, einzelfristMonate, h, grundfristJahre, basisJahre, hu, hj, hn, h3, h1]
  · intro h hg
    refine ⟨?_, by simp [einzelfristMonate, h, hg]⟩
    simp [dauerBaum, Baum.fragen2, Baum.fragen3, auswerten, Frage.janein, Frage.dreifach, drei, lageDauer, h, hg, Wertung.ofBool, stelle]
  · intro h hg
    refine ⟨?_, by simp [einzelfristMonate, h, hg]⟩
    simp [dauerBaum, Baum.fragen2, Baum.fragen3, auswerten, Frage.janein, Frage.dreifach, drei, lageDauer, h, hg, Wertung.ofBool, stelle]

/-- Die Antworten von Bild 1 für eine inländische Verurteilung des Modells. -/
def lageEingang (v : Verurteilung) (andere : Bool) : Lage :=
  { gericht := .ja, nie := .ofBool (untilgbar v), ausland := .nein,
    erledigt := .ofBool (beginn v).isSome, mehrere := .ofBool andere }

/-- **Satz (§ 5):** Bild 1 sagt ‚wird nicht getilgt‘ genau dann, wenn die Verurteilung im Modell untilgbar ist. -/
theorem eingang_nie_wie_modell (v : Verurteilung) (andere : Bool) :
    auswerten (lageEingang v andere) eingangBaum = .nieGetilgt ↔ untilgbar v = true := by
  cases hu : untilgbar v <;>
    simp [eingangBaum, Baum.fragen2, Baum.fragen3, auswerten, Frage.janein, Frage.dreifach, drei, lageEingang, hu, Wertung.ofBool, stelle]

/-- **Satz (§ 2):** Sagt Bild 2 ‚Frist läuft noch nicht‘, hat die Frist im Modell noch nicht begonnen. -/
theorem eingang_noch_nicht_wie_modell (v : Verurteilung) (andere : Bool) (hn : untilgbar v = false)
    (h : auswerten (lageEingang v andere) beginnBaum = .fristLaeuftNochNicht) : einzelEnde v = .nochNichtBegonnen := by
  revert h
  unfold einzelEnde
  cases hb : beginn v <;> cases andere <;>
    simp [beginnBaum, Baum.fragen2, Baum.fragen3, auswerten, Frage.janein, Frage.dreifach, drei, lageEingang, hn, hb,
      Wertung.ofBool, stelle]

/-- Die Antworten der Bilder 5 und 6 für eine einzige Verurteilung im Monat `jetzt`. -/
def lageBesch (jetzt : Nat) (v : Verurteilung) : Lage :=
  { getilgt := .ofBool (getilgt jetzt [v] v), besondere := .nein, mehrereOffen := .nein,
    bisDrei := .ofBool (abs2 v), bisSechs := .ofBool (abs3 v), dreiJahreVorbei := .ofBool (beschraenktBei jetzt v) }

/-- Steht es nach diesem Kasten nicht in der allgemeinen Bescheinigung? -/
def Blatt.nichtDrin : Blatt → Bool
  | .getilgtKein | .sofortNicht | .spaeterNicht => true
  | _ => false

/-- Bild 5, und wo es auf Bild 6 verweist, dieses. -/
def besch (l : Lage) : Blatt :=
  if auswerten l bescheinigungBaum = .weiterBesch then auswerten l beschraenkungBaum else auswerten l bescheinigungBaum

/-- **Satz (§§ 1 Abs 5, 6 Abs 2 bis 4):** Bei genau einer Verurteilung mit Rechtskraft bis `jetzt` sagen die Bilder 5 und 6 ‚steht nicht drin‘
    genau dann, wenn die allgemeine Bescheinigung des Modells sie nicht zeigt. -/
theorem bescheinigung_wie_modell (jetzt : Nat) (v : Verurteilung) (hr : v.rechtskraft ≤ jetzt) :
    (besch (lageBesch jetzt v)).nichtDrin = !erscheint jetzt [v] .normal ⟨v, false⟩ := by
  have hreg : beschraenktImRegister jetzt [v] v = beschraenktBei jetzt v := by
    unfold beschraenktImRegister
    split
    · rfl
    · have : (List.filter (fun w => !w.unterbringung) (imRegister jetzt [v])).length ≤ 1 := by
        refine Nat.le_trans (List.length_filter_le _ _) ?_
        simpa [imRegister] using List.length_filter_le (fun w => !getilgt jetzt [v] w) [v]
      simp [this]
  have h2 : abs2 v = true → beschraenktBei jetzt v = true := by
    intro h; simp [beschraenktBei, beschraenkungsbeginn, h, hr]
  have h3 : abs2 v = false → abs3 v = false → beschraenktBei jetzt v = false := by
    intro h h'; simp [beschraenktBei, beschraenkungsbeginn, h, h']
  simp only [erscheint, hreg]
  cases hg : getilgt jetzt [v] v <;> cases ha : abs2 v <;> cases hb : abs3 v <;> cases hc : beschraenktBei jetzt v <;>
    first
      | (have := h2 ha; rw [hc] at this; exact Bool.noConfusion this)
      | (have := h3 ha hb; rw [hc] at this; exact Bool.noConfusion this)
      | simp [besch, bescheinigungBaum, beschraenkungBaum, jaSonst, Baum.fragen2, Baum.fragen3, auswerten, Frage.janein, Frage.dreifach, drei, lageBesch, hg, ha, hb, hc, Wertung.ofBool,
          stelle, Blatt.nichtDrin]

/-- Die Antworten von Bild 7 für eine Stelle, bei beschränkter Auskunft über eine nicht getilgte Verurteilung. -/
def lageAngeben (e : Empfaenger) : Lage :=
  { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .ofBool (e.mussAngeben = some true),
    unklareStelle := .ofBool (e.mussAngeben = none) }

/-- **Satz (§ 6 Abs 5):** Bild 7 folgt `mussAngeben`: Pflicht, offen oder keine Angabe. -/
theorem angeben_wie_modell (e : Empfaenger) :
    auswerten (lageAngeben e) angebenBaum =
      (match e.mussAngeben with | some true => .stellePflicht | none => .stelleOffen | some false => .keineAngabe) := by
  cases e <;> decide

/-- **Satz (§ 4 Abs 3):** Haben zwei Verurteilungen, die beide begonnen haben und nicht untilgbar oder eigenständig sind, die
    zweite als kurze, endet die gemeinsame Tilgung beim späteren der beiden Einzelenden (Bild 4, ‚die kurzen verlängern nichts‘). -/
theorem eine_kurze_verlaengert_nichts :
    let v : Verurteilung := { rechtskraft := 0, freiheitTage := 420 }
    let w : Verurteilung := { rechtskraft := 100, ersatzTage := 30, tagessaetze := 60 }
    tilgungsende [v, w] v = .am 160 ∧ einzelEnde v = .am 120 ∧ einzelEnde w = .am 160 := by
  decide

/-- **Satz (§ 3 Abs 1):** Die Grenzen der Stufen (ein Jahr, drei Jahre) und die Stufen selbst, wie Bild 3 sie nennt. -/
theorem dauer_grenzen :
    einzelfristMonate { rechtskraft := 0, freiheitTage := 360 } = 12 * 5 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 361 } = 12 * 10 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1080 } = 12 * 10 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1081 } = 12 * 15 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1440, unbedingt := true, gruppe := .sexualliste } = 12 * 30 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 720, unbedingt := true, gruppe := .zehnterAbschnittSonst } = 12 * 15 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1440, unbedingt := true, gruppe := .zehnterAbschnittSonst } = 12 * 22 + 6 := by
  decide

/-- **Satz (§ 6 Abs 2, 3 und 6, § 5):** Die Zahlen in Bild 1 und 6: 90 Tage (vor 21: 180) sofort, bis 180 (360) nach 36 Monaten,
    bis vier Verurteilungen mit zusammen 270 (540) Tagen; Untilgbarkeit ab 1801 Tagen Sexualtat. -/
theorem zahlen_wie_modell :
    abs2 { rechtskraft := 0, freiheitTage := 90 } = true ∧ abs2 { rechtskraft := 0, freiheitTage := 91 } = false ∧
    abs3 { rechtskraft := 0, freiheitTage := 180 } = true ∧ abs3 { rechtskraft := 0, freiheitTage := 181 } = false ∧
    abs2 { rechtskraft := 0, freiheitTage := 180, nurTatenVor21 := true } = true ∧
    abs3 { rechtskraft := 0, freiheitTage := 360, nurTatenVor21 := true } = true ∧
    abs3 { rechtskraft := 0, freiheitTage := 361, nurTatenVor21 := true } = false ∧
    beschraenkungsbeginn { rechtskraft := 0, freiheitTage := 120 } = .ab 36 ∧
    untilgbar { rechtskraft := 0, freiheitTage := 1800, gruppe := .sexualliste } = false ∧
    untilgbar { rechtskraft := 0, freiheitTage := 1801, gruppe := .sexualliste } = true := by
  decide

/-- **Satz (§ 55 Abs 1 VStG, § 186 Abs 3 FinStrG, § 43 Abs 2 StGB):** Die Zahlen und Regeln außerhalb des TilgG: Verwaltungsstrafen
    fünf Jahre nach Rechtskraft, Finanzstrafen drei (Ordnungswidrigkeit) oder fünf Jahre nach Erledigung, bedingte Strafe ohne
    Widerruf ab Rechtskraft, sonst ab Vollstreckung. -/
theorem andere_fristen :
    VStG.TilgungAnsprueche55.getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = some true ∧
    VStG.TilgungAnsprueche55.getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = some false ∧
    FinStrG.Tilgung.fristJahre true = 3 ∧ FinStrG.Tilgung.fristJahre false = 5 ∧
    StGB.BedingteNachsicht.fristbeginn true 3 12 = 3 ∧ StGB.BedingteNachsicht.fristbeginn false 3 12 = 12 := by
  decide

/-! ## Erreichbarkeit -/

/-- **Satz:** Jedes Ergebnis der Bilder 1 und 2 ist erreichbar. -/
theorem eingang_jedes_blatt :
    [ { gericht := .nein : Lage }, { gericht := .ja, nie := .ja }, { gericht := .ja, nie := .nein }, { gericht := .offen } ].map (auswerten · eingangBaum) =
      [.keineVorstrafe, .nieGetilgt, .weiterBeginn, .unklarEingang] ∧
    [ { ausland := .ja : Lage }, { ausland := .nein, erledigt := .nein }, { ausland := .nein, erledigt := .ja, mehrere := .ja },
      { ausland := .nein, erledigt := .ja, mehrere := .nein }, { ausland := .offen } ].map (auswerten · beginnBaum) =
      [.auslandUrteil, .fristLaeuftNochNicht, .mehrereUrteile, .laenge, .unklarEingang] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis von Bild 3 ist erreichbar. -/
theorem dauer_jedes_blatt :
    [ { sexualVerlaengert := .ja, sexualListe := .ja : Lage }, { sexualVerlaengert := .ja, sexualListe := .nein },
      { sexualVerlaengert := .nein, unterbringung := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .nein, ueber3 := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .nein, ueber3 := .nein, ueber1 := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .nein, ueber3 := .nein, ueber1 := .nein },
      { sexualVerlaengert := .offen } ].map (auswerten · dauerBaum) =
    [.sexualDoppelt, .sexualHalb, .j15, .j3, .jugend5, .j15h, .j10, .j5, .unklarDauer] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis von Bild 4 ist erreichbar. -/
theorem mehrere_jedes_blatt :
    [ { vorherGetilgt := .ja : Lage }, { vorherGetilgt := .nein, zusatz := .ja },
      { vorherGetilgt := .nein, zusatz := .nein, eigenstaendigDabei := .ja },
      { vorherGetilgt := .nein, zusatz := .nein, eigenstaendigDabei := .nein, kurz := .ja },
      { vorherGetilgt := .nein, zusatz := .nein, eigenstaendigDabei := .nein, kurz := .nein },
      { vorherGetilgt := .offen } ].map (auswerten · mehrereBaum) =
    [.getrennt, .eineStrafe, .eigen, .nurKurze, .gemeinsam, .unklarMehrere] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis der Bilder 5 und 6 ist erreichbar. -/
theorem bescheinigung_jedes_blatt :
    [ { getilgt := .ja : Lage }, { getilgt := .nein, besondere := .ja }, { getilgt := .nein, besondere := .nein, mehrereOffen := .ja },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .ja },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .nein, bisSechs := .ja, dreiJahreVorbei := .ja },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .nein, bisSechs := .ja, dreiJahreVorbei := .nein },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .nein, bisSechs := .nein },
      { getilgt := .offen, besondere := .offen } ].map besch =
    [.getilgtKein, .besondereDrin, .mehrereRechnen, .sofortNicht, .spaeterNicht, .nochDrin, .immerDrin, .unklarBesch] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis von Bild 7 ist erreichbar; ‚unsicher‘, ob getilgt, geht nicht zu ‚nicht angeben‘. -/
theorem angeben_jedes_blatt :
    [ { getilgt := .ja : Lage }, { getilgt := .offen, beschraenkt := .offen },
      { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .ja },
      { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .nein, unklareStelle := .ja },
      { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .nein, unklareStelle := .nein } ].map (auswerten · angebenBaum) =
    [.getilgtNein, .nichtBeschraenkt, .stellePflicht, .stelleOffen, .keineAngabe] := by
  decide +kernel

/-! ## Die Zeichnung -/

def diagramme : List Diagramm :=
  [eingangDiagramm, beginnDiagramm, dauerDiagramm, mehrereDiagramm, bescheinigungDiagramm, beschraenkungDiagramm, angebenDiagramm]

/-- **Satz:** Alle sieben Bilder sind wohlgeformt, verlinkt, und kein ‚Offen‘-Kasten liegt nur hinter einem nicht gezeichneten Pfeil. -/
theorem bilder_in_ordnung :
    diagramme.all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧
    offeneGezeichnet Blatt.kasten [eingangBaum, beginnBaum, dauerBaum, mehrereBaum, bescheinigungBaum, beschraenkungBaum, angebenBaum] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei ihren ersten Fragen. -/
theorem bilder_anfang :
    diagramme.map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["gericht"], ["ausland"], ["sex"], ["vorher"], ["getilgt"], ["bisdrei"], ["getilgt5"]] := by
  decide +kernel

end AustrianLawLean.TilgG.DiagrammTilgung

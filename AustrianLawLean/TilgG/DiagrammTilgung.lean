import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.TilgG.Auskunft
import AustrianLawLean.StGB.BedingteNachsicht
import AustrianLawLean.VStG.TilgungAnsprueche55
import AustrianLawLean.FinStrG.Tilgung

/-!
# Entscheidungsbäume ‚Ist meine Vorstrafe getilgt, und muss ich sie angeben?‘

Acht Bilder: (1) Vorstrafe, und kann sie getilgt werden? (2) Wann beginnt die Frist? (3) Sexualstraftat: längere Frist? (4) Grundfrist. (5) Mehrere
Urteile. (6) und (7) Strafregisterbescheinigung. (8) Muss ich es angeben? Fassung: RIS, geprüft am 30. Dezember 2026; die Fassungen zum 1. Jänner
und zum 1. Juni 2027 der verwendeten Paragraphen sind wortgleich. Zusätzlich gelesen: §§ 1, 3, 4, 5, 6
TilgG in der Fassung vom 31. Mai 2009 (§ 4a gab es noch nicht, § 5 erfasste nur lebenslange Strafen), § 3a StVG
(`NOR40114277`: gemeinnützige Leistung gilt als Vollzug), § 9 TilgG (`NOR40272234`). TilgG §§ 1 (`NOR40270719`), 2 (`NOR12029049`), 3
(`NOR40270720`), 4 (`NOR40270721`), 4a (`NOR40270718`), 5 (`NOR40105172`), 6 (`NOR40272233`), 7 (`NOR40270723`); StRegG § 10
(`NOR40270701`); VStG § 55 (`NOR40205659`); FinStrG § 186 (`NOR40161310`); StGB §§ 43 (`NOR40217845`), 48 (`NOR40250134`);
StPO § 491 (`NOR40164043`).

## Befunde

* **Frist (`dauer_wie_modell`):** Die Jahre in den Bildern 3 und 4 sind die `einzelfristMonate` des Modells, auch die verlängerten.
* **‚Nie‘ und ‚noch nicht‘ (`eingang_nie_wie_modell`, `eingang_noch_nicht_wie_modell`):** Sagt Bild 1 ‚wird nicht getilgt‘ oder
  Bild 2 ‚Frist läuft noch nicht‘, sagt das Modell dasselbe.
* **Bescheinigung (`bescheinigung_wie_modell`):** Bei genau einer Verurteilung stimmen die Bilder 6 und 7 mit
  `TilgG.Auskunft.erscheint` überein.
* **Angeben (`angeben_wie_modell`):** Bild 8 folgt `Empfaenger.mussAngeben`: Pflicht, keine Pflicht oder offen.
* **Alte Urteile (§ 9 Abs 1g):** §§ 4a und 5 Abs 2 gelten nur für Urteile ab dem 1. Juni 2009. Das Datum wird nur im Zweig
  Sexualstraftat gefragt; steht es nicht fest, bleibt es bei der strengeren Seite.

## Lesarten und Offenes

* **§ 4 Abs 4a:** Der Absatz nimmt nach dem Wortlaut nur die **Verlängerung** aus: Sie hindert die Tilgung anderer Urteile weder,
  noch verlängert sie deren Frist. Ob das Sexualurteil im Übrigen (Grundfrist, Strafe, Zahl) nach Abs 1 und 2 mit den anderen
  gemeinsam getilgt wird, sagt er anders als Abs 4 (Unterbringung) nicht. Die Erläuterungen (AB 106 BlgNR XXIV. GP zu Art VIII
  Z 1) sprechen von einer Klarstellung „in Anlehnung“ an die Unterbringung; „Mehrfachverurteilungen“ wegen Sexualstraftaten
  sollen „hievon jedoch ausgenommen sein“. Das Modell `TilgG.Tilgungsfrist.eigenstaendig` rechnet jedes solche Urteil
  eigenständig (Lesart); Bild 5 sagt ‚offen‘ und rät, mit der gemeinsamen Tilgung zu rechnen.
* **Unterbringung und Schuldspruch ohne Strafe zusammen** (§ 3 Abs 1 Z 1 und 4): Das Modell rechnet 3 Jahre, Bild 4 fragt die
  Unterbringung zuerst und sagt 15 Jahre, die längere, sichere Seite; `dauer_wie_modell` schließt diesen Fall aus.
* **‚Weiß nicht‘** ist eine eigene Antwort mit ‚Offen‘-Kasten oder geht auf die strengere Seite (‚getilgt‘, ‚beschränkt‘, Datum vor
  2009): Keine solche Antwort führt zu ‚keine Vorstrafe‘, ‚nicht angeben‘ oder einer kürzeren Frist.

## Nicht modelliert

* Ob der Arbeitgeber fragen darf (Arbeitsrecht) und sonstige Gesetze mit eigener Angabepflicht.
* § 1 Abs 5 Satz 2 (Auskünfte nach §§ 9b und 10a StRegG), die Verwertung bei Prognosen (siehe `TilgG/Anschluss.lean`),
  Verbandsgeldbußen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 7 TilgG, § 10 StRegG als Entscheidungsbäume (acht Bilder) | `dauer_wie_modell`, `eingang_nie_wie_modell`, `eingang_noch_nicht_wie_modell`, `bescheinigung_wie_modell`, `angeben_wie_modell`, `dauer_jedes_blatt`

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
  lebenslang : Wertung := .offen
  sexualUeber5 : Wertung := .offen
  -- Bilder 1, 3 und 5: § 9 Abs 1g
  vorJuni2009 : Wertung := .offen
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
  -- Bild 5
  vorherGetilgt : Wertung := .offen
  zusatz : Wertung := .offen
  unterbringungDabei : Wertung := .offen
  sexualDabei : Wertung := .offen
  weitereNachUnterbringung : Wertung := .offen
  kurz : Wertung := .offen
  -- Bilder 6 und 7
  getilgt : Wertung := .offen
  besondere : Wertung := .offen
  mehrereOffen : Wertung := .offen
  bisDrei : Wertung := .offen
  bisSechs : Wertung := .offen
  dreiJahreVorbei : Wertung := .offen
  -- Bild 8
  beschraenkt : Wertung := .offen
  pflichtStelle : Wertung := .offen
  unklareStelle : Wertung := .offen

inductive Blatt where
  -- Bilder 1 und 2
  | keineVorstrafe | nieGetilgt | weiterBeginn | auslandUrteil | fristLaeuftNochNicht | mehrereUrteile | laenge | unklarEingang
  -- Bilder 3 und 4
  | weiterGrund | sexualDoppelt | sexualHalb | j15 | j3 | jugend5 | j15h | j10 | j5 | unklarDauer
  -- Bild 5
  | getrennt | eineStrafe | eigen | sexualOffen | nurKurze | gemeinsam | unklarMehrere
  -- Bilder 6 und 7
  | getilgtKein | besondereDrin | mehrereRechnen | weiterBesch | sofortNicht | spaeterNicht | nochDrin | immerDrin | unklarBesch
  -- Bild 8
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
def p9 : String := "NOR40272234"

/-! ## Die Bäume -/

def eingangBaum : Baum Lage Blatt :=
  .fragen3 "gericht" "Hat ein Strafgericht Sie\nschuldig gesprochen (Urteil\noder Strafverfügung, auch im\nAusland) oder Ihre\nUnterbringung angeordnet?" Lage.gericht p1 (linkT `Verurteilung)
    (.fragen3 "leben" "Lebenslange Haft, in diesem\noder einem anderen Urteil?" Lage.lebenslang p5 (linkT `untilgbar)
      (.blatt .nieGetilgt)
      (.fragen3 "sex5" "Sexualstraftat (10. Abschnitt\nStGB) mit mehr als 5 Jahren\nHaft in einem Urteil?" Lage.sexualUeber5 p5 (linkT `untilgbar)
        (jaSonst "alt" "Wurde dieses Urteil vor dem\n1. Juni 2009 ausgesprochen?" Lage.vorJuni2009 p9 (linkT `vorJuni2009Festgestellt)
          (.blatt .weiterBeginn) (.blatt .nieGetilgt))
        (.blatt .weiterBeginn) (.blatt .unklarEingang))
      (.blatt .unklarEingang))
    (.blatt .keineVorstrafe) (.blatt .unklarEingang)

def beginnBaum : Baum Lage Blatt :=
  .fragen3 "ausland" "Ist das Urteil aus dem\nAusland?" Lage.ausland p7 (linkT `auslandGleich)
    (.blatt .auslandUrteil)
    (.fragen3 "erledigt" "Ist jede Strafe erledigt:\nbezahlt, verbüßt,\nnachgesehen (auch bedingt,\nohne Widerruf), abgearbeitet\n(gemeinnützige Leistung) oder\nwegen Verjährung nicht mehr\nvollstreckbar? Auch jede\nMaßnahme mit Freiheitsentzug" Lage.erledigt p2 (linkT `beginn)
      (.fragen3 "mehrere" "Gibt es noch andere Urteile\neines Strafgerichts?" Lage.mehrere p4 (linkT `gemeinsamesEnde)
        (.blatt .mehrereUrteile) (.blatt .laenge) (.blatt .unklarEingang))
      (.blatt .fristLaeuftNochNicht) (.blatt .unklarEingang))
    (.blatt .unklarEingang)

/-- Die Grundfrist (§ 3 Abs 1) nach Unterbringung, Jugend und Haftdauer. -/
def grundBaum : Baum Lage Blatt :=
  .fragen3 "unterbr" "Unterbringung ohne Strafe\nangeordnet (weil Sie\nzurechnungsunfähig waren)?" Lage.unterbringung p3 (linkT `grundfristJahre)
    (.blatt .j15)
    (.fragen3 "jofs" "Jugendstraftat: Schuldspruch\nohne Strafe oder mit\nvorbehaltener Strafe?" Lage.jugendOhneStrafe p3 (linkT `grundfristJahre)
      (.blatt .j3)
      (.fragen3 "nurj" "Nur wegen Straftaten\nverurteilt, die Sie mit 14\nbis 17 begangen haben?" Lage.nurJugend p3 (linkT `grundfristJahre)
        (.blatt .jugend5)
        (.fragen3 "u3" "Mehr als 3 Jahre Haft?\n(Geldstrafe daneben:\nErsatzhaft dazuzählen)" Lage.ueber3 p3 (linkT `basisJahre)
          (.blatt .j15h)
          (.fragen3 "u1" "Mehr als 1 Jahr Haft?\n(Ersatzhaft dazuzählen)" Lage.ueber1 p3 (linkT `basisJahre)
            (.blatt .j10) (.blatt .j5) (.blatt .unklarDauer))
          (.blatt .unklarDauer))
        (.blatt .unklarDauer))
      (.blatt .unklarDauer))
    (.blatt .unklarDauer)

def dauerBaum : Baum Lage Blatt :=
  .fragen3 "sex" "Sexualstraftat (10. Abschnitt\nStGB) mit unbedingter Haft\n(auch nur zum Teil) oder mit\nUnterbringung ohne Strafe,\nVerlängerung nicht vom\nGericht beendet?" Lage.sexualVerlaengert p4a (linkT `verlaengerungAktiv)
    (jaSonst "altd" "Wurde das Urteil vor dem\n1. Juni 2009 ausgesprochen?" Lage.vorJuni2009 p9 (linkT `vorJuni2009Festgestellt)
      (.blatt .weiterGrund)
      (.fragen3 "liste" "War es:\n§ 201 Vergewaltigung\n§ 202 Geschlechtliche\nNötigung\n§ 205 Sexueller Missbrauch\neiner wehrlosen oder psychisch\nbeeinträchtigten Person\n§ 205a Verletzung der\nsexuellen Selbstbestimmung\n§ 206 Schwerer sexueller\nMissbrauch von Unmündigen\n§ 207 Sexueller Missbrauch\nvon Unmündigen\n§ 207a Bildliches\nsexualbezogenes\nKindesmissbrauchsmaterial und\nbildliche sexualbezogene\nDarstellungen minderjähriger\nPersonen\n§ 207b Sexueller Missbrauch\nvon Jugendlichen" Lage.sexualListe p4a (linkT `einzelfristMonate)
        (.blatt .sexualDoppelt) (.blatt .sexualHalb) (.blatt .unklarDauer)))
    (.blatt .weiterGrund)
    (.blatt .unklarDauer)

/-- Die letzte Frage von Bild 5: die übrigen, gemeinsam getilgten Urteile. -/
def kurzBaum : Baum Lage Blatt :=
  .fragen2 "kurz" "Haben alle (übrigen) Urteile\nbis auf eines je Urteil Haft\nund Ersatzhaft zusammen\nhöchstens 1 Monat?" Lage.kurz p4 (linkT `geringfuegig) .unklarMehrere
    (.blatt .nurKurze) (.blatt .gemeinsam)

/-- Die Frage nach einem Sexualurteil mit verlängerter Frist: Ob es für sich läuft, ist offen (§ 4 Abs 4a). -/
def sexualDabeiBaum : Baum Lage Blatt :=
  .fragen2 "eigens" "Ist ein Sexualurteil mit\nunbedingter Haft dabei?" Lage.sexualDabei p4a (linkT `eigenstaendig) .unklarMehrere
    (jaSonst "altm" "Wurde es (bei mehreren:\njedes) vor dem 1. Juni 2009\nausgesprochen?" Lage.vorJuni2009 p9 (linkT `vorJuni2009Festgestellt)
      kurzBaum (.blatt .sexualOffen))
    kurzBaum

def mehrereBaum : Baum Lage Blatt :=
  .fragen3 "vorher" "Waren alle früheren Urteile\nschon getilgt, als das neue\nrechtskräftig wurde?\n(Getilgte zählen nicht mit,\ndie übrigen schon.)" Lage.vorherGetilgt p4 (linkT `vorherUngetilgt)
    (.blatt .getrennt)
    (.fragen2 "zusatz" "Ist ein Urteil eine\nZusatzstrafe zu einem anderen,\noder dieselbe Tat im In- und\nAusland abgeurteilt?" Lage.zusatz p4 (linkT `gemeinsamesEnde) .unklarMehrere
      (.blatt .eineStrafe)
      (.fragen2 "eigenu" "Ist eine Unterbringung ohne\nStrafe dabei?" Lage.unterbringungDabei p4 (linkT `eigenstaendig) .unklarMehrere
        (.fragen2 "weiteru" "Die Unterbringung läuft für\nsich. Bleiben noch 2 oder mehr\nandere Urteile?" Lage.weitereNachUnterbringung p4 (linkT `eigenstaendig) .unklarMehrere
          sexualDabeiBaum (.blatt .eigen))
        sexualDabeiBaum))
    (.blatt .unklarMehrere)

def bescheinigungBaum : Baum Lage Blatt :=
  jaSonst "getilgt" "Ist das Urteil schon\ngetilgt? (Bilder 1 bis 5)" Lage.getilgt p1 (linkT `getilgt)
    (.blatt .getilgtKein)
    (.fragen3 "besonders" "Brauchen Sie eine besondere\nBescheinigung: Arbeit mit\nKindern, Pflege oder\nterroristische Strafsachen?" Lage.besondere "NOR40270701" (linkA `Art)
      (.blatt .besondereDrin)
      (.fragen3 "mehrereo" "Mehr als ein noch nicht\ngetilgtes Urteil?\n(Unterbringung ohne Strafe\nnicht mitzählen)" Lage.mehrereOffen p6 (linkA `beschraenktImRegister)
        (.blatt .mehrereRechnen) (.blatt .weiterBesch) (.blatt .unklarBesch))
      (.blatt .unklarBesch))

def beschraenkungBaum : Baum Lage Blatt :=
  .fragen3 "bisdrei" "Haft und Ersatzhaft zusammen\nhöchstens 3 Monate (alle\nTaten vor 21: 6 Monate), oder\nUnterbringung ohne Strafe?" Lage.bisDrei p6 (linkA `abs2)
    (.blatt .sofortNicht)
    (.fragen3 "bissechs" "Höchstens 6 Monate (alle\nTaten vor 21: 1 Jahr)?" Lage.bisSechs p6 (linkA `abs3)
      (.fragen3 "dreij" "Sind 3 Jahre vorbei: ab\nFristbeginn, bei bedingter\nStrafe oder Entlassung ab\ndieser?" Lage.dreiJahreVorbei p6 (linkA `beschraenkungsbeginn)
        (.blatt .spaeterNicht) (.blatt .nochDrin) (.blatt .unklarBesch))
      (.blatt .immerDrin) (.blatt .unklarBesch))
    (.blatt .unklarBesch)

def angebenBaum : Baum Lage Blatt :=
  jaSonst "getilgt5" "Ist das Urteil schon\ngetilgt?" Lage.getilgt p1 (linkT `getilgt)
    (.blatt .getilgtNein)
    (jaSonst "beschr" "Steht es nicht mehr in der\nnormalen\nStrafregisterbescheinigung?\n(Bilder 6 und 7; unsicher:\nBescheinigung holen)" Lage.beschraenkt p6 (linkA `beschraenktImRegister)
      (.fragen3 "pflicht" "Geht es um ein Straf- oder\nUnterbringungsverfahren, ein\nGnadenverfahren, die\nVerlässlichkeit nach Waffen-\noder Sprengmittelrecht, die\nZuverlässigkeit nach\nLuftfahrtrecht oder für\nkritische Einrichtungen, eine\nSicherheitsüberprüfung oder\nden Staatsschutz?" Lage.pflichtStelle p6 (linkA `Empfaenger.mussAngeben)
        (.blatt .stellePflicht)
        (.fragen3 "unklarstelle" "Finanzstrafbehörde, Gericht\nzum Wohl einer\nschutzberechtigten Person\noder Strafvollzugsanstalt?" Lage.unklareStelle p6 (linkA `Empfaenger.mussAngeben)
          (.blatt .stelleOffen) (.blatt .keineAngabe) (.blatt .stelleOffen))
        (.blatt .stelleOffen))
      (.blatt .nichtBeschraenkt))

/-! ## Die Texte -/

def Blatt.kasten : Blatt → Kasten
  | .keineVorstrafe => ⟨"k-keine", "Keine Vorstrafe nach dem\nTilgungsgesetz.\nVerwaltungsstrafe: meist 5\nJahre nach Rechtskraft\ngetilgt. Finanzstrafe vom\nAmt: eigene Fristen.\nDiversion ist kein Urteil.", .ende, p1, linkT `Verurteilung⟩
  | .nieGetilgt => ⟨"k-nie", "Wird nicht getilgt.\nLebenslang: nie, auch kein\nanderes Urteil.\nSexualstraftat über 5 Jahre:\naußer das Gericht erklärt sie\nauf Antrag für tilgbar\n(frühestens 15 Jahre nach\nFristbeginn). Ob dann andere\nUrteile stehen bleiben, ist\noffen. Vor dem 1. Juni 2009\nausgesprochen: Dann gilt das\nfür Sexualstraftaten nicht.", .ende, p5, linkT `untilgbar⟩
  | .weiterBeginn => ⟨"k-weiter2", "Weiter mit Bild 2: Wann\nbeginnt die Frist?", .ende, p2, linkT `beginn⟩
  | .auslandUrteil => ⟨"k-ausland", "Zählt wie ein Urteil hier,\nwenn die Tat auch hier\ngerichtlich strafbar ist und\ndas Verfahren fair war (Art 6\nEMRK). Frist ab Rechtskraft\nplus Strafdauer (Länge: Bild\n3, mehrere: Bild 5). Dort\ngetilgt und mit öffentlicher\nUrkunde bescheinigt: auch\nhier getilgt, nicht bei\nSexualstraftaten. Sonst\noffen: Rechtsberatung.", .ende, p7, linkT `auslandBeginn⟩
  | .fristLaeuftNochNicht => ⟨"k-nochnicht", "Die Frist läuft noch nicht.\nSie beginnt erst, wenn alles\nerledigt ist. Bis dahin ist\nnichts getilgt. Ob eine\nStrafe verjährt ist, beim\nGericht nachfragen.", .ende, p2, linkT `beginn⟩
  | .mehrereUrteile => ⟨"k-mehrere", "Weiter mit Bild 5. Urteile\nkönnen nur gemeinsam getilgt\nwerden.", .ende, p4, linkT `tilgungsende⟩
  | .laenge => ⟨"k-laenge", "Frist läuft ab dem Tag, an\ndem alles erledigt war. Ganz\nbedingte Strafe ohne\nWiderruf: ab Rechtskraft. Zum\nTeil unbedingt: erst wenn\ndieser Teil erledigt ist.\nBedingt entlassen: ab der\nEntlassung. Wie lange: Bild\n3.", .ende, p2, docs `AustrianLawLean.StGB.BedingteNachsicht `AustrianLawLean.StGB.BedingteNachsicht.fristbeginn⟩
  | .unklarEingang => ⟨"k-unklar1", "Offen. Gehen Sie davon aus,\ndass noch nichts getilgt ist.\nBeim Gericht nachfragen:\nDatum und Inhalt des Urteils,\nob alles erledigt oder eine\nStrafe verjährt ist.", .ende, p2, linkT `beginn⟩
  | .weiterGrund => ⟨"k-weiter4", "Weiter mit Bild 4: die\nGrundfrist.", .ende, p3, linkT `grundfristJahre⟩
  | .sexualDoppelt => ⟨"k-doppelt", "Frist doppelt: statt 5, 10\noder 15 Jahre 10, 20 oder 30.\nGrundfrist nach Haft samt\nErsatzhaft: bis 1 Jahr 5, bis\n3 Jahre 10, darüber 15; bei\nUnterbringung ohne Strafe 15.\nTaten nur mit 14 bis 17:\nGrundfrist 5 Jahre, gleich\nwie hoch die Strafe ist.\nTeilweise bedingt:\nsicherheitshalber so rechnen.\nDas Gericht kann die\nVerlängerung auf Antrag\nbeenden, frühestens nach der\nGrundfrist.", .ende, p4a, linkT `einzelfristMonate⟩
  | .sexualHalb => ⟨"k-halb", "Um die Hälfte länger: statt\n5, 10 oder 15 Jahre 7,5, 15\noder 22,5.\nGrundfrist nach Haft samt\nErsatzhaft: bis 1 Jahr 5, bis\n3 Jahre 10, darüber 15; bei\nUnterbringung ohne Strafe 15.\nTaten nur mit 14 bis 17:\nGrundfrist 5 Jahre, gleich\nwie hoch die Strafe ist.\nTeilweise bedingt:\nsicherheitshalber so rechnen.\nDas Gericht kann die\nVerlängerung auf Antrag\nbeenden, frühestens nach der\nGrundfrist.", .ende, p4a, linkT `einzelfristMonate⟩
  | .j15 => ⟨"k-15u", "15 Jahre ab Fristbeginn. Die\nUnterbringung ohne Strafe\nwird für sich getilgt.", .ende, p3, linkT `grundfristJahre⟩
  | .j3 => ⟨"k-3", "3 Jahre ab Fristbeginn. Bei\neinem Schuldspruch mit\nvorbehaltener Strafe nicht\nvor dem Beschluss, dass\nendgültig abgesehen wird.", .ende, p3, linkT `grundfristJahre⟩
  | .jugend5 => ⟨"k-5j", "5 Jahre ab Fristbeginn, auch\nbei längerer Haft.", .ende, p3, linkT `grundfristJahre⟩
  | .j15h => ⟨"k-15", "15 Jahre ab Fristbeginn.", .ende, p3, linkT `basisJahre⟩
  | .j10 => ⟨"k-10", "10 Jahre ab Fristbeginn.", .ende, p3, linkT `basisJahre⟩
  | .j5 => ⟨"k-5", "5 Jahre ab Fristbeginn. Das\ngilt auch für nur eine\nGeldstrafe oder gar keine\nStrafe.", .ende, p3, linkT `basisJahre⟩
  | .unklarDauer => ⟨"k-unklar2", "Offen. Rechnen Sie mit der\nlängsten Frist, die in Frage\nkommt, und lassen Sie das\nUrteil prüfen.", .ende, p3, linkT `basisJahre⟩
  | .getrennt => ⟨"k-getrennt", "Jedes Urteil für sich: Bilder\n3 und 4.", .ende, p4, linkT `vorherUngetilgt⟩
  | .eineStrafe => ⟨"k-eine", "Diese zwei zählen wie ein\nUrteil: Frist nach der Summe\nder Strafen (Bilder 3, 4). Gibt es\nweitere Urteile, rechnen Sie\ndie zwei als eines und gehen\ndieses Bild noch einmal durch.", .ende, p4, linkT `gemeinsamesEnde⟩
  | .eigen => ⟨"k-eigen", "Jedes Urteil für sich: Bilder\n3 und 4.", .ende, p4, linkT `eigenstaendig⟩
  | .sexualOffen => ⟨"k-sexoffen", "Offen. Nur die längere Frist\ndes Sexualurteils (Bild 3)\nhält andere Urteile nicht\nauf. Ob sonst alle nur\ngemeinsam getilgt werden, ist\nnicht geklärt; mehrere\nSexualurteile wohl nur\ngemeinsam. Rechnen Sie\nvorsichtshalber mit\n‚gemeinsam‘ und lassen Sie\ndas Datum ausrechnen. Bis\ndahin gilt nichts als\ngetilgt.", .ende, p4, linkT `eigenstaendig⟩
  | .nurKurze => ⟨"k-kurz", "Die kurzen verlängern nichts,\nund ihre Frist wird nicht\nverlängert. Getilgt wird aber\nerst gemeinsam, wenn die\nletzte Einzelfrist abgelaufen\nist (Bild 3, 4 je Urteil).", .ende, p4, linkT `gemeinsamesEnde⟩
  | .gemeinsam => ⟨"k-gemeinsam", "Alle ungetilgten gemeinsam:\nFrist nach der Summe der\nStrafen, aber mindestens so\nviele Jahre länger als die\nspäteste Einzelfrist, wie\nUrteile über 1 Monat da sind\n(das neue mitgezählt). Datum\nausrechnen lassen.", .ende, p4, linkT `fristLange⟩
  | .unklarMehrere => ⟨"k-unklar3", "Offen. Rechnen Sie nicht\nselbst: Holen Sie alle\nUrteile und eine\nBeratung. Bis dahin gilt\nnichts als getilgt.", .ende, p4, linkT `tilgungsende⟩
  | .getilgtKein => ⟨"k-getilgt", "Steht in keiner\nBescheinigung, auch nicht in\neiner besonderen.", .ende, p1, linkA `getilgt_nie_in_bescheinigung⟩
  | .besondereDrin => ⟨"k-bes", "Kinder und Pflege:\nSexualstraftaten stehen\ndrin. Terror-Bescheinigung:\nTerror- und staatsfeindliche\nDelikte, Völkermord,\nVerbrechen gegen die\nMenschlichkeit,\nKriegsverbrechen. Auch bei nur\nbeschränkter Auskunft. Dazu\nbestimmte Weisungen und\nVerbote.", .ende, "NOR40270701", linkA `besondere_bescheinigung_ignoriert_beschraenkung⟩
  | .mehrereRechnen => ⟨"k-mehr", "Nur verborgen, wenn jedes\neinzeln nach Bild 7 verborgen\nwäre (auch die 3 Jahre\nWartezeit), es höchstens 4\nsind und alle zusammen\nhöchstens 9 Monate (alle\nTaten vor 21: 18 Monate). Im\nZweifel: steht drin.", .ende, p6, linkA `alles_oder_nichts⟩
  | .weiterBesch => ⟨"k-weiter6", "Weiter mit Bild 7.", .ende, p6, linkA `beschraenktImRegister⟩
  | .sofortNicht => ⟨"k-sofort", "Steht nicht in der normalen\nBescheinigung, ab\nRechtskraft. Getilgt ist es\ndamit nicht.", .ende, p6, linkA `kleine_strafe_sofort_beschraenkt⟩
  | .spaeterNicht => ⟨"k-spaet", "Steht nicht mehr in der\nnormalen Bescheinigung.\nGetilgt ist es damit nicht.", .ende, p6, linkA `beschraenkungsbeginn⟩
  | .nochDrin => ⟨"k-noch", "Steht noch drin, bis die 3\nJahre vorbei sind.", .ende, p6, linkA `beschraenkungsbeginn⟩
  | .immerDrin => ⟨"k-immer", "Steht drin, bis es getilgt\nist.", .ende, p6, linkA `beschraenkungsbeginn⟩
  | .unklarBesch => ⟨"k-unklar4", "Offen. Rechnen Sie damit,\ndass es drinsteht. Eine\nBescheinigung zeigt Ihnen,\nwas heute erscheint.", .ende, "NOR40270701", linkA `bescheinigung⟩
  | .getilgtNein => ⟨"k-nein-g", "In Österreich müssen Sie es\nnicht angeben. Ausländische\nBehörden fragen nach ihrem\neigenen Recht.", .ende, p1, linkA `getilgt_nie_in_auskunft⟩
  | .nichtBeschraenkt => ⟨"k-nbeschr", "Offen: Steht es noch in der\nnormalen Bescheinigung,\nbefreit das Gesetz Sie nicht\nvom Angeben. Unsicher?\nBescheinigung holen und\nnachsehen. Nichts Falsches\nsagen, vorher beraten lassen.", .ende, p6, linkA `beschraenktImRegister⟩
  | .stellePflicht => ⟨"k-pflicht", "Die Befreiung gilt hier\nnicht. Ob Sie überhaupt\nantworten müssen, regelt das\nVerfahren (Beschuldigte\ndürfen schweigen). Nichts\nFalsches sagen.", .ende, p6, linkA `Empfaenger.mussAngeben⟩
  | .stelleOffen => ⟨"k-stelleoffen", "Offen, ob Sie es angeben\nmüssen. Nichts Falsches\nsagen und vorher\nRechtsberatung holen.", .ende, p6, linkA `Empfaenger.mussAngeben⟩
  | .keineAngabe => ⟨"k-keineang", "Nach dem Tilgungsgesetz\nmüssen Sie es nicht angeben.\nAndere Gesetze können mehr\nverlangen, ausländische\nBehörden fragen nach ihrem\neigenen Recht.", .ende, p6, linkA `Empfaenger.mussAngeben⟩

def eingangDiagramm : Diagramm :=
  zeichnen "Vorstrafe: Kann sie getilgt werden?\nBild 1 von 8" Blatt.kasten eingangBaum
def beginnDiagramm : Diagramm :=
  zeichnen "Wann beginnt die Frist?\nBild 2 von 8" Blatt.kasten beginnBaum
def dauerDiagramm : Diagramm :=
  zeichnen "Ein Urteil: Verlängert eine Sexualstraftat die Frist?\nBild 3 von 8. Unsicher? Rechnen Sie mit der längsten Frist." Blatt.kasten dauerBaum
def grundDiagramm : Diagramm :=
  zeichnen "Grundfrist bei einem Urteil\nBild 4 von 8. Unsicher? Rechnen Sie mit der längsten Frist." Blatt.kasten grundBaum
def mehrereDiagramm : Diagramm :=
  zeichnen "Mehrere Urteile\nBild 5 von 8. Unsicher? Dann offen: Beratung holen." Blatt.kasten mehrereBaum
def bescheinigungDiagramm : Diagramm :=
  zeichnen "Steht es in der Strafregisterbescheinigung?\nBild 6 von 8" Blatt.kasten bescheinigungBaum
def beschraenkungDiagramm : Diagramm :=
  zeichnen "Nur beschränkte Auskunft? (ein Urteil; bei mehreren erst Bild 6)\nBild 7 von 8" Blatt.kasten beschraenkungBaum
def angebenDiagramm : Diagramm :=
  zeichnen "Muss ich es angeben?\nBild 8 von 8" Blatt.kasten angebenBaum

/-! ## Vergleich mit dem Modell -/

/-- Bild 3, und wo es auf Bild 4 verweist, dieses. -/
def dauer (l : Lage) : Blatt := if auswerten l dauerBaum = .weiterGrund then auswerten l grundBaum else auswerten l dauerBaum

/-- Die Tatsachen der ersten Frage von Bild 3: Sexualstraftat mit unbedingter Haft oder Unterbringung, nicht beendet. -/
def sexualTatsachen (v : Verurteilung) : Bool :=
  (v.unbedingt || v.unterbringung) && decide (v.gruppe ≠ .sonstige) && !v.verlaengerungBeendet

/-- **Satz (§ 9 Abs 1g):** § 4a gilt nicht für Urteile von vor dem 1. Juni 2009. -/
theorem verlaengerung_aus_tatsachen (v : Verurteilung) : verlaengerungAktiv v = (!vorJuni2009Festgestellt v && sexualTatsachen v) := by
  simp [verlaengerungAktiv, sexualTatsachen, Bool.and_assoc]

/-- Antworten von Bild 3 für eine Verurteilung des Modells. -/
def lageDauer (v : Verurteilung) : Lage :=
  { sexualVerlaengert := .ofBool (sexualTatsachen v), vorJuni2009 := v.vorJuni2009, sexualListe := .ofBool (v.gruppe = .sexualliste),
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
    (verlaengerungAktiv v = false → (dauer (lageDauer v)).jahre.map (12 * ·) = some (einzelfristMonate v)) ∧
    (verlaengerungAktiv v = true → v.gruppe = .sexualliste →
      dauer (lageDauer v) = .sexualDoppelt ∧ einzelfristMonate v = 12 * grundfristJahre v + 12 * grundfristJahre v) ∧
    (verlaengerungAktiv v = true → v.gruppe = .zehnterAbschnittSonst →
      dauer (lageDauer v) = .sexualHalb ∧ einzelfristMonate v = 12 * grundfristJahre v + 12 * grundfristJahre v / 2) := by
  have hg : (auswerten (lageDauer v) grundBaum).jahre = some (grundfristJahre v) := by
    simp only [grundBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, lageDauer, Wertung.ofBool, stelle]
    cases hu : v.unterbringung <;> cases hj : v.jugendAbsehenOderVorbehalt <;> cases hn : nurJugendFestgestellt v <;>
      by_cases h3 : 1080 < strafmass v <;> by_cases h1 : 360 < strafmass v <;>
      first
        | (rw [hu, hj] at hk; simp at hk; done)
        | simp [auswerten, drei, Blatt.jahre, grundfristJahre, basisJahre, hu, hj, hn, h3, h1]
  have hw : verlaengerungAktiv v = false → dauer (lageDauer v) = auswerten (lageDauer v) grundBaum := by
    rw [verlaengerung_aus_tatsachen]
    intro h
    cases hs : sexualTatsachen v <;> cases ha : v.vorJuni2009 <;> simp [vorJuni2009Festgestellt, hs, ha] at h <;>
      simp [dauer, dauerBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, stelle, lageDauer, hs, ha, Wertung.ofBool]
  have hs1 : verlaengerungAktiv v = true → v.gruppe = .sexualliste → dauer (lageDauer v) = .sexualDoppelt := by
    rw [verlaengerung_aus_tatsachen]
    intro h hgr
    cases hs : sexualTatsachen v <;> cases ha : v.vorJuni2009 <;> simp [vorJuni2009Festgestellt, hs, ha] at h <;>
      simp [dauer, dauerBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, stelle, lageDauer, hs, ha, hgr, Wertung.ofBool]
  have hs2 : verlaengerungAktiv v = true → v.gruppe = .zehnterAbschnittSonst → dauer (lageDauer v) = .sexualHalb := by
    rw [verlaengerung_aus_tatsachen]
    intro h hgr
    cases hs : sexualTatsachen v <;> cases ha : v.vorJuni2009 <;> simp [vorJuni2009Festgestellt, hs, ha] at h <;>
      simp [dauer, dauerBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, stelle, lageDauer, hs, ha, hgr, Wertung.ofBool]
  refine ⟨fun h => ?_, fun h hgr => ⟨hs1 h hgr, by simp [einzelfristMonate, h, hgr]⟩,
    fun h hgr => ⟨hs2 h hgr, by simp [einzelfristMonate, h, hgr]⟩⟩
  rw [hw h, hg]
  simp [einzelfristMonate, h]

/-- Die Antworten von Bild 1 für eine inländische Verurteilung des Modells. -/
def lageEingang (v : Verurteilung) (andere : Bool) : Lage :=
  { gericht := .ja, lebenslang := .ofBool v.lebenslang,
    sexualUeber5 := .ofBool (decide (v.gruppe ≠ .sonstige) && decide (1800 < v.freiheitTage) && !v.tilgbarkeitAusgesprochen),
    vorJuni2009 := v.vorJuni2009, ausland := .nein, erledigt := .ofBool (beginn v).isSome, mehrere := .ofBool andere }

/-- **Satz (§§ 5, 9 Abs 1g):** Bild 1 sagt ‚wird nicht getilgt‘ genau dann, wenn die Verurteilung im Modell untilgbar ist. -/
theorem eingang_nie_wie_modell (v : Verurteilung) (andere : Bool) :
    auswerten (lageEingang v andere) eingangBaum = .nieGetilgt ↔ untilgbar v = true := by
  have hu : untilgbar v = (v.lebenslang || (!vorJuni2009Festgestellt v &&
      (decide (v.gruppe ≠ .sonstige) && decide (1800 < v.freiheitTage) && !v.tilgbarkeitAusgesprochen))) := by
    simp [untilgbar, Bool.and_assoc]
  rw [hu]
  unfold lageEingang
  generalize (decide (v.gruppe ≠ .sonstige) && decide (1800 < v.freiheitTage) && !v.tilgbarkeitAusgesprochen) = x
  cases hl : v.lebenslang <;> cases x <;> cases ha : v.vorJuni2009 <;>
    simp [eingangBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, stelle, vorJuni2009Festgestellt, ha, Wertung.ofBool]

/-- **Satz (§ 2):** Sagt Bild 2 ‚Frist läuft noch nicht‘, hat die Frist im Modell noch nicht begonnen. -/
theorem eingang_noch_nicht_wie_modell (v : Verurteilung) (andere : Bool) (hn : untilgbar v = false)
    (h : auswerten (lageEingang v andere) beginnBaum = .fristLaeuftNochNicht) : einzelEnde v = .nochNichtBegonnen := by
  revert h
  unfold einzelEnde
  cases hb : beginn v <;> cases andere <;>
    simp [beginnBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, lageEingang, hn, hb, Wertung.ofBool, stelle]

/-- Die Antworten der Bilder 6 und 7 für eine einzige Verurteilung im Monat `jetzt`. -/
def lageBesch (jetzt : Nat) (v : Verurteilung) : Lage :=
  { getilgt := .ofBool (getilgt jetzt [v] v), besondere := .nein, mehrereOffen := .nein,
    bisDrei := .ofBool (abs2 v), bisSechs := .ofBool (abs3 v), dreiJahreVorbei := .ofBool (beschraenktBei jetzt v) }

/-- Steht es nach diesem Kasten nicht in der allgemeinen Bescheinigung? -/
def Blatt.nichtDrin : Blatt → Bool
  | .getilgtKein | .sofortNicht | .spaeterNicht => true
  | _ => false

/-- Bild 6, und wo es auf Bild 7 verweist, dieses. -/
def besch (l : Lage) : Blatt :=
  if auswerten l bescheinigungBaum = .weiterBesch then auswerten l beschraenkungBaum else auswerten l bescheinigungBaum

/-- **Satz (§§ 1 Abs 5, 6 Abs 2 bis 4):** Bei genau einer Verurteilung mit Rechtskraft bis `jetzt` sagen die Bilder 6 und 7 ‚steht nicht drin‘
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
      | simp [besch, bescheinigungBaum, beschraenkungBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, lageBesch, hg, ha, hb, hc, Wertung.ofBool,
          stelle, Blatt.nichtDrin]

/-- Die Antworten von Bild 8 für eine Stelle, bei beschränkter Auskunft über eine nicht getilgte Verurteilung. -/
def lageAngeben (e : Empfaenger) : Lage :=
  { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .ofBool (e.mussAngeben = some true),
    unklareStelle := .ofBool (e.mussAngeben = none) }

/-- **Satz (§ 6 Abs 5):** Bild 8 folgt `mussAngeben`: Pflicht, offen oder keine Angabe. -/
theorem angeben_wie_modell (e : Empfaenger) :
    auswerten (lageAngeben e) angebenBaum =
      (match e.mussAngeben with | some true => .stellePflicht | none => .stelleOffen | some false => .keineAngabe) := by
  cases e <;> decide

/-- **Satz (§ 4 Abs 3):** Haben zwei Verurteilungen, die beide begonnen haben und nicht untilgbar oder eigenständig sind, die
    zweite als kurze, endet die gemeinsame Tilgung beim späteren der beiden Einzelenden (Bild 5, ‚die kurzen verlängern nichts‘). -/
theorem eine_kurze_verlaengert_nichts :
    let v : Verurteilung := { rechtskraft := 0, freiheitTage := 420 }
    let w : Verurteilung := { rechtskraft := 100, ersatzTage := 30, tagessaetze := 60 }
    tilgungsende [v, w] v = .am 160 ∧ einzelEnde v = .am 120 ∧ einzelEnde w = .am 160 := by
  decide

/-- **Satz (§ 3 Abs 1):** Die Grenzen der Stufen (ein Jahr, drei Jahre) und die Stufen selbst, wie die Bilder 3 und 4 sie nennen. -/
theorem dauer_grenzen :
    einzelfristMonate { rechtskraft := 0, freiheitTage := 360 } = 12 * 5 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 361 } = 12 * 10 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1080 } = 12 * 10 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1081 } = 12 * 15 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1440, unbedingt := true, gruppe := .sexualliste } = 12 * 30 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 720, unbedingt := true, gruppe := .zehnterAbschnittSonst } = 12 * 15 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1440, unbedingt := true, gruppe := .zehnterAbschnittSonst } = 12 * 22 + 6 := by
  decide

/-- **Satz (§ 6 Abs 2, 3 und 6, § 5):** Die Zahlen in Bild 1 und 7: 90 Tage (vor 21: 180) sofort, bis 180 (360) nach 36 Monaten,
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
    [ { gericht := .nein : Lage }, { gericht := .ja, lebenslang := .ja },
      { gericht := .ja, lebenslang := .nein, sexualUeber5 := .ja, vorJuni2009 := .nein },
      { gericht := .ja, lebenslang := .nein, sexualUeber5 := .ja, vorJuni2009 := .ja },
      { gericht := .ja, lebenslang := .nein, sexualUeber5 := .nein }, { gericht := .offen } ].map (auswerten · eingangBaum) =
      [.keineVorstrafe, .nieGetilgt, .nieGetilgt, .weiterBeginn, .weiterBeginn, .unklarEingang] ∧
    [ { ausland := .ja : Lage }, { ausland := .nein, erledigt := .nein }, { ausland := .nein, erledigt := .ja, mehrere := .ja },
      { ausland := .nein, erledigt := .ja, mehrere := .nein }, { ausland := .nein, erledigt := .offen }, { ausland := .offen } ].map (auswerten · beginnBaum) =
      [.auslandUrteil, .fristLaeuftNochNicht, .mehrereUrteile, .laenge, .unklarEingang, .unklarEingang] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis der Bilder 3 und 4 ist erreichbar. -/
theorem dauer_jedes_blatt :
    [ { sexualVerlaengert := .ja, vorJuni2009 := .nein, sexualListe := .ja : Lage },
      { sexualVerlaengert := .ja, vorJuni2009 := .offen, sexualListe := .nein },
      { sexualVerlaengert := .ja, vorJuni2009 := .ja, unterbringung := .ja },
      { sexualVerlaengert := .nein, unterbringung := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .nein, ueber3 := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .nein, ueber3 := .nein, ueber1 := .ja },
      { sexualVerlaengert := .nein, unterbringung := .nein, jugendOhneStrafe := .nein, nurJugend := .nein, ueber3 := .nein, ueber1 := .nein },
      { sexualVerlaengert := .offen } ].map dauer =
    [.sexualDoppelt, .sexualHalb, .j15, .j15, .j3, .jugend5, .j15h, .j10, .j5, .unklarDauer] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis von Bild 5 ist erreichbar; eine Unterbringung neben weiteren Urteilen lässt diese gemeinsam, nach
    ihr wird noch nach einem Sexualurteil gefragt. -/
theorem mehrere_jedes_blatt :
    [ { vorherGetilgt := .ja : Lage }, { vorherGetilgt := .nein, zusatz := .ja },
      { vorherGetilgt := .nein, zusatz := .nein, unterbringungDabei := .ja, weitereNachUnterbringung := .nein },
      { vorherGetilgt := .nein, zusatz := .nein, unterbringungDabei := .ja, weitereNachUnterbringung := .ja, sexualDabei := .nein, kurz := .nein },
      { vorherGetilgt := .nein, zusatz := .nein, unterbringungDabei := .nein, sexualDabei := .nein, kurz := .ja },
      { vorherGetilgt := .nein, zusatz := .nein, unterbringungDabei := .nein, sexualDabei := .ja, vorJuni2009 := .ja, kurz := .nein },
      { vorherGetilgt := .offen } ].map (auswerten · mehrereBaum) =
    [.getrennt, .eineStrafe, .eigen, .gemeinsam, .nurKurze, .gemeinsam, .unklarMehrere] ∧
    auswerten ({ vorherGetilgt := .nein, zusatz := .nein, unterbringungDabei := .ja, weitereNachUnterbringung := .ja,
                 sexualDabei := .ja, vorJuni2009 := .nein } : Lage) mehrereBaum = .sexualOffen := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis der Bilder 6 und 7 ist erreichbar. -/
theorem bescheinigung_jedes_blatt :
    [ { getilgt := .ja : Lage }, { getilgt := .nein, besondere := .ja }, { getilgt := .nein, besondere := .nein, mehrereOffen := .ja },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .ja },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .nein, bisSechs := .ja, dreiJahreVorbei := .ja },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .nein, bisSechs := .ja, dreiJahreVorbei := .nein },
      { getilgt := .nein, besondere := .nein, mehrereOffen := .nein, bisDrei := .nein, bisSechs := .nein },
      { getilgt := .offen, besondere := .offen } ].map besch =
    [.getilgtKein, .besondereDrin, .mehrereRechnen, .sofortNicht, .spaeterNicht, .nochDrin, .immerDrin, .unklarBesch] := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis von Bild 8 ist erreichbar; ‚unsicher‘, ob getilgt, geht nicht zu ‚nicht angeben‘. -/
theorem angeben_jedes_blatt :
    [ { getilgt := .ja : Lage }, { getilgt := .offen, beschraenkt := .offen },
      { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .ja },
      { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .nein, unklareStelle := .ja },
      { getilgt := .nein, beschraenkt := .ja, pflichtStelle := .nein, unklareStelle := .nein } ].map (auswerten · angebenBaum) =
    [.getilgtNein, .nichtBeschraenkt, .stellePflicht, .stelleOffen, .keineAngabe] := by
  decide +kernel

/-! ## Die Zeichnung -/

def diagramme : List Diagramm :=
  [eingangDiagramm, beginnDiagramm, dauerDiagramm, grundDiagramm, mehrereDiagramm, bescheinigungDiagramm, beschraenkungDiagramm, angebenDiagramm]

/-- **Satz:** Alle acht Bilder sind wohlgeformt, verlinkt, und kein ‚Offen‘-Kasten liegt nur hinter einem nicht gezeichneten Pfeil. -/
theorem bilder_in_ordnung :
    diagramme.all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧
    offeneGezeichnet Blatt.kasten [eingangBaum, beginnBaum, dauerBaum, grundBaum, mehrereBaum, bescheinigungBaum, beschraenkungBaum, angebenBaum] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei ihren ersten Fragen. -/
theorem bilder_anfang :
    diagramme.map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["gericht"], ["ausland"], ["sex"], ["unterbr"], ["vorher"], ["getilgt"], ["bisdrei"], ["getilgt5"]] := by
  decide +kernel

end AustrianLawLean.TilgG.DiagrammTilgung

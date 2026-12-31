import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.GewO.Freistellungsverordnung
import AustrianLawLean.GewO.Genehmigung77
import AustrianLawLean.GewO.Gastgarten76a
import AustrianLawLean.GewO.Vereinfacht359b
import AustrianLawLean.GewO.Anzeigen345

/-!
# Entscheidungsbaum ‚Werkstatt oder Gastgarten: Brauche ich eine Betriebsanlagengenehmigung?‘

Sechs Bilder: (1) ob eine neue Anlage eine Genehmigung braucht (§§ 74, 76b GewO, 2. Genehmigungsfreistellungsverordnung), (2) Übernahme (§ 80), (3) Änderung (§§ 80a, 81), (4) welches Verfahren (§ 359b), (5) ab wann
man bauen und betreiben darf (§ 78), (6) der Gastgarten (§ 76a). Fassung: RIS, Stand 30. Dezember 2026: § 74 (`NOR40194277`), § 76a (`NOR40263413`), § 76b (`NOR40281318`), § 78 (`NOR40150218`),
§ 80 (`NOR40281311`), § 80a (`NOR40281319`), § 81 (`NOR40277601`), § 345 (`NOR40263419`), § 358 (`NOR40172646`), § 359b (`NOR40254243`), § 366 (`NOR40281314`); Verordnung § 1 (`NOR40204703`), § 2 (`NOR40204704`).
Am 1. Jänner 2027 sind alle gelesenen Bestimmungen unverändert. Anhang 1 Z 16 lit c und Z 17 lit c EABG (BGBl. I Nr. 47/2026, `NOR40278923`), auf die § 80a Abs 1 schon
verweist, treten selbst erst am 1. Jänner 2027 in Kraft und wurden in dieser Fassung gelesen.

## Befunde

* **Befund:** Schon die Eignung, jemanden zu gefährden oder zu belästigen, macht die Anlage genehmigungspflichtig; es muss noch nichts passiert sein (`braucht_wie_modell`).
* **Befund:** Vor der Rechtskraft darf man nach § 78 schon bauen und betreiben, wenn die Auflagen eingehalten werden; das Recht endet mit dem Erkenntnis oder nach drei Jahren (`beginn_wie_modell`).

## Zweifel

* **§ 78 im vereinfachten Verfahren:** § 359b Abs 4 lässt den Bescheid als Genehmigungsbescheid gelten; das Bild wendet § 78 deshalb auch auf ihn an. Rechtsprechung dazu wurde nicht gelesen.
* **§ 80a bei nicht genehmigten Anlagen:** Der Wortlaut verlangt keine genehmigte Anlage, das Bild fragt deshalb vor der Genehmigung nach Ladestationen, PV und Speicher. Das Modell
  `aenderungFrei80a` führt den Fall vorsichtiger als ‚offen‘.
* **§ 81 Abs 2 Z 7 und Z 9:** Z 7 spricht vom Emissionsverhalten zu den Nachbarn (Anzeige nötig, Abs 3), Z 9 von dem der Anlage (keine Anzeige). Ihr Verhältnis ist nicht geklärt; das Bild rät im
  Zweifel zur Anzeige. Ob etwas gar nicht nachteilig ist, ist eine Wertung; bei Zweifel führt das Bild weiter zur Frage nach der Gefährdung.
* **Übernahme:** § 80 Abs 5 sagt nur, dass der Wechsel die Genehmigung nicht berührt. Ob die Anlage noch so ist wie genehmigt, muss man selbst prüfen; das Bild fragt nur nach Stillstand, Auflassung und danach, ob alles noch wie im Bescheid ist.
* **Sonntag und Freistellungsverordnung:** siehe `Freistellungsverordnung`.

**Ab 1. Jänner 2027 (EABG):** Die Freistellung des § 80a ist von § 13 EABG zu unterscheiden: Eine Solaranlage auf oder an
einem Gebäude, die nicht vor allem der Erzeugung dient, ist in der Regel frei (§ 13 Abs 4 EABG, `EABG.Verfahren.verfahren`); für
andere Energieanlagen gilt das Verfahren nach dem EABG. Dieses Modul rechnet nur die Gewerbeordnung.

## Nicht modelliert

* Baurecht, Raumordnung, Wasserrecht, Luftreinhaltung, Gewerbeberechtigung (eigener Baum); Genehmigungen nach §§ 77a ff (IPPC), Abschnitt 8a, Versuchsbetrieb (§ 354), Generalgenehmigung (§ 356e),
  Zwangsmaßnahmen (§ 360), Nachbarrechte im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Betriebsanlagengenehmigung als Entscheidungsbaum | `braucht_wie_modell`, `aendern_wie_modell`, `aendern_80a_wie_modell`, `aendern_ungenehmigt`, `verfahren_wie_modell`, `beginn_wie_modell`, `gastgarten_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.GewO.DiagrammBetriebsanlage

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen (Datum)

/-- Der Tag, an dem die Vergleichssätze rechnen. -/
def heute : Datum := ⟨2026, 12, 30⟩

def linkP (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Genehmigungspflicht74 (`AustrianLawLean.GewO.Genehmigungspflicht74 ++ n)
def linkF (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Freistellungsverordnung (`AustrianLawLean.GewO.Freistellungsverordnung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Erloeschen80 (`AustrianLawLean.GewO.Erloeschen80 ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Vereinfacht359b (`AustrianLawLean.GewO.Vereinfacht359b ++ n)
def linkM (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Genehmigung77 (`AustrianLawLean.GewO.Genehmigung77 ++ n)
def linkG (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Gastgarten76a (`AustrianLawLean.GewO.Gastgarten76a ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.GewO.Anzeigen345 (`AustrianLawLean.GewO.Anzeigen345 ++ n)

inductive Blatt where
  /- Bild 1 -/
  | keineAnlage
  | klaeren
  | ladestationFrei
  | gastgartenBild
  | verordnungFrei
  | noetig
  | nichtNachAngaben
  /- Bild 2 -/
  | neueAnlage
  | erloschenOffen
  | weiterGilt
  | aendernWeiter
  | ladeAendernFrei
  | pvFrei
  | ungenehmigtAendern
  | ausnahmeFrei
  | ausnahmeEmission
  | aenderungNichtNoetig
  | anzeigen
  | aenderungNoetig
  /- Bild 3 -/
  | ordentlich
  | vereinfacht
  | behoerdeEntscheidet
  /- Bild 4 -/
  | warten
  | darf
  | vorRechtskraft
  | nichtVorRechtskraft
  /- Bild 5 -/
  | gartenKeineBefreiung
  | gartenErstVerbot
  | gartenFrei
  | gartenLaenger
  deriving DecidableEq, Repr

/-! ## Bild 1: Braucht eine neue Anlage eine Genehmigung? -/

structure Lage1 where
  /-- Örtlich gebunden, gewerblich, nicht bloß vorübergehend (§ 74 Abs 1). -/
  ortsfest : Wertung
  nurLadestationen : Wertung
  nurGastgarten : Wertung
  artInListe : Wertung
  zeiten : Wertung
  ausschluss : Wertung
  /-- Geeignet, zu gefährden, zu belästigen oder zu beeinträchtigen (§ 74 Abs 2 und 3). -/
  eignung : Wertung

def eignung1 : Baum Lage1 Blatt :=
  .fragen3 "eignung" "Kann der Betrieb, auch durch\nGäste, Menschen oder fremdes\nEigentum gefährden, Nachbarn\nstören (Lärm, Geruch) oder\nSchulen, Spitäler, Verkehr,\nGewässer beeinträchtigen?" Lage1.eignung "NOR40194277" (linkP `geeignet)
    (.blatt .noetig) (.blatt .nichtNachAngaben) (.blatt .klaeren)

def bild1 : Baum Lage1 Blatt :=
  .fragen2 "ortsfest" "Fester Ort, den Sie länger\nfür Ihr Gewerbe nutzen?" Lage1.ortsfest "NOR40194277" (linkP `betriebsanlage) .klaeren
    (.fragen2 "lade" "Nur E-Ladestationen,\nsonst nichts?" Lage1.nurLadestationen "NOR40281318" (linkP `freigestellt) .klaeren
      (.blatt .ladestationFrei)
      (.fragen2 "garten" "Geht es nur um einen\nGastgarten?" Lage1.nurGastgarten "NOR40263413" (linkG `betrieb) .klaeren
        (.blatt .gastgartenBild)
        (.fragen3 "liste" "Befreite Art, etwa Büro,\nFriseur, Geschäft bis 600 m²\ngesamte Betriebsfläche\n(Liste unten)?" Lage1.artInListe "NOR40204703" (linkF `artErfasst)
          (.fragen2 "zeiten" "Halten Sie deren Zeiten ein\n(meist werktags, Liste\nunten)?" Lage1.zeiten "NOR40204703" (linkF `frei) .klaeren
            (.fragen2 "aussen" "Lüftung oder Klima außen,\nMusik, besonderes Lager\n(Liste unten)?" Lage1.ausschluss "NOR40204704" (linkF `ausgeschlossen) .klaeren
              eignung1 (.blatt .verordnungFrei))
            eignung1)
          eignung1 eignung1)))
    (.blatt .keineAnlage)

/-! ## Bild 2: Änderung oder Übernahme -/

structure Lage2 where
  genehmigt : Wertung
  /-- Nie begonnen oder fünf Jahre oder länger ganz stillgestanden, oder aufgelassen. -/
  stillOderAufgelassen : Wertung
  /-- Alles noch wie im Bescheid und es bleibt so (Bild 2). -/
  wieBescheid : Wertung
  /-- § 80a Abs 1: nur Ladestationen, die zur Anlage gehören. -/
  nurLadestationen : Wertung
  /-- § 80a Abs 1: nur PV oder Batteriespeicher, zur Anlage gehörig und ihrem Betrieb dienend. -/
  nurPvSpeicher : Wertung
  /-- § 80a Abs 1 mit Anhang 1 Z 16 lit c, Z 17 lit c EABG: kein Speicher, oder ein Speicher dieser Art. -/
  speicherArt : Wertung
  /-- Ein Fall des § 81 Abs 2 Z 1 bis 6, 8, 10 oder 11. -/
  listenfall : Wertung
  /-- § 81 Abs 2 Z 9: Das Emissionsverhalten wird in keiner Hinsicht nachteilig beeinflusst. -/
  emissionNichtSchlechter : Wertung
  /-- § 81 Abs 1: Genehmigung zur Wahrung der Interessen des § 74 Abs 2 erforderlich. -/
  stoert : Wertung
  /-- § 81 Abs 2 Z 7. -/
  nachbarnGleich : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen2 "genehmigt" "Gibt es für diese Anlage\neine Genehmigung?" Lage2.genehmigt "NOR40277601" (linkP `aenderungGenehmigungspflichtig) .klaeren
    (.fragen2 "still" "Nie begonnen, oder 5 Jahre\noder länger ganz still,\noder aufgelassen?" Lage2.stillOderAufgelassen "NOR40281311" (linkE `erloschenWegenUnterbrechung) .erloschenOffen
      (.blatt .erloschenOffen)
      (.fragen3 "gleich" "Ist alles noch wie im\nBescheid, und bleibt es so?" Lage2.wieBescheid "NOR40277601" (linkP `aenderungGenehmigungspflichtig)
        (.blatt .weiterGilt)
        (.blatt .aendernWeiter)
        (.blatt .klaeren)))
    (.blatt .neueAnlage)

/-- Die Fragen zur Änderung, wenn die Anlage genehmigt ist. -/
def aendernGenehmigt : Baum Lage2 Blatt :=
  .fragen2 "liste81" "Fall aus der Liste unten,\netwa gleichartiger Ersatz?" Lage2.listenfall "NOR40277601" (linkP `ausgenommen) .klaeren
    (.blatt .ausnahmeFrei)
    (.fragen3 "emission" "Wird am Ausstoß der Anlage\n(Lärm, Abgase usw.) überhaupt\nnichts schlechter?" Lage2.emissionNichtSchlechter "NOR40277601" (linkP `ausgenommen)
      (.blatt .ausnahmeEmission)
      (.fragen3 "stoert" "Kann die Änderung Menschen\noder fremdes Eigentum\ngefährden oder Nachbarn,\nSchulen, Spitäler, Verkehr,\nGewässer mehr stören?" Lage2.stoert "NOR40277601" (linkP `aenderungGenehmigungspflichtig)
        (.fragen2 "z7" "Bleiben Nachbarn gleich\nbetroffen und alles\nsicher?" Lage2.nachbarnGleich "NOR40277601" (linkP `ausgenommen) .klaeren
          (.blatt .anzeigen) (.blatt .aenderungNoetig))
        (.blatt .aenderungNichtNoetig) (.blatt .klaeren))
      (.fragen3 "stoert" "Kann die Änderung Menschen\noder fremdes Eigentum\ngefährden oder Nachbarn,\nSchulen, Spitäler, Verkehr,\nGewässer mehr stören?" Lage2.stoert "NOR40277601" (linkP `aenderungGenehmigungspflichtig)
        (.fragen2 "z7" "Bleiben Nachbarn gleich\nbetroffen und alles\nsicher?" Lage2.nachbarnGleich "NOR40277601" (linkP `ausgenommen) .klaeren
          (.blatt .anzeigen) (.blatt .aenderungNoetig))
        (.blatt .aenderungNichtNoetig) (.blatt .klaeren)))

/-- Ladestationen, PV und Speicher zuerst (§ 80a setzt keine genehmigte Anlage voraus), dann die Genehmigung. -/
def aendernRest : Baum Lage2 Blatt :=
  .fragen3 "genehmigt" "Ist die Anlage schon\ngenehmigt?" Lage2.genehmigt "NOR40277601" (linkP `aenderungGenehmigungspflichtig)
    aendernGenehmigt (.blatt .ungenehmigtAendern) (.blatt .ungenehmigtAendern)

def bild2b : Baum Lage2 Blatt :=
  .fragen3 "lade" "Nur Ladestationen dazu,\ndie zur Anlage gehören?" Lage2.nurLadestationen "NOR40281319" (linkP `freigestellt)
    (.blatt .ladeAendernFrei)
    (.fragen3 "pv" "Nur PV oder ein Batterie-\nspeicher dazu, Teil der\nAnlage und für ihren\nBetrieb?" Lage2.nurPvSpeicher "NOR40281319" (linkP `freigestellt)
      (.fragen3 "speicher" "Kein Speicher, oder einer\nbis 20 kWh in einem Gebäude,\ndas nicht vor allem speichert,\noder bis 1 MWh in eigenem\nSpeicherbau (4 m Abstand,\nnicht Grünland, kein\nSchutzgebiet)?" Lage2.speicherArt "NOR40281319" (linkP `freigestellt)
        (.blatt .pvFrei) aendernRest (.blatt .klaeren))
      aendernRest (.blatt .klaeren))
    (.blatt .klaeren)

/-! ## Bild 3: Welches Verfahren? -/

structure Lage3 where
  /-- IPPC-Anlage, Störfallbetrieb oder durch Verordnung ausgeschlossen. -/
  gross : Wertung
  /-- Höchstens 800 m² und höchstens 300 kW. -/
  klein : Wertung
  /-- Nur Geräte nach § 76 oder wie im Haushalt, oder Art in der Verordnung nach § 359b Abs 5. -/
  geraeteOderArt : Wertung

def bild3 : Baum Lage3 Blatt :=
  .fragen3 "gross" "Große Industrieanlage (IPPC),\nStörfallbetrieb oder per\nVerordnung ausgenommen?" Lage3.gross "NOR40254243" (linkV `durchzufuehren)
    (.blatt .ordentlich)
    (.fragen3 "klein" "Alle Räume und Flächen\nzusammen höchstens 800 m²\n(nach einer Änderung) und\nhöchstens 300 kW?" Lage3.klein "NOR40254243" (linkV `kleinUndSchwach)
      (.blatt .vereinfacht)
      (.fragen2 "geraete" "Nur Haushalts- oder dafür\nfreigestellte Geräte, oder\nsteht die Art in einer\nVerordnung?" Lage3.geraeteOderArt "NOR40254243" (linkV `tatbestandZ1bis3) .behoerdeEntscheidet
        (.blatt .vereinfacht) (.blatt .ordentlich))
      (.blatt .behoerdeEntscheidet))
    (.blatt .behoerdeEntscheidet)

/-! ## Bild 4: Ab wann bauen und betreiben? -/

structure Lage4 where
  zugestellt : Wertung
  rechtskraeftig : Wertung
  auflagen : Wertung
  /-- Ausgeschlossen, Erkenntnis erlassen oder drei Jahre seit Zustellung. -/
  rechtVorbei : Wertung

def bild4 : Baum Lage4 Blatt :=
  .fragen3 "zugestellt" "Haben Sie den\nGenehmigungsbescheid\nschon bekommen?" Lage4.zugestellt "NOR40150218" (linkM `darfVorRechtskraft)
    (.fragen3 "rk" "Ist er rechtskräftig\n(keine Beschwerde mehr\nmöglich oder offen)?" Lage4.rechtskraeftig "NOR40150218" (linkM `darfVorRechtskraft)
      (.blatt .darf)
      (.fragen2 "auflagen" "Halten Sie alle Auflagen\ndes Bescheids ein?" Lage4.auflagen "NOR40150218" (linkM `darfVorRechtskraft) .nichtVorRechtskraft
        (.fragen3 "vorbei" "Behörde hat es verboten,\nGericht entschieden oder\n3 Jahre um?" Lage4.rechtVorbei "NOR40150218" (linkM `darfVorRechtskraft)
          (.blatt .nichtVorRechtskraft) (.blatt .vorRechtskraft) (.blatt .nichtVorRechtskraft))
        (.blatt .nichtVorRechtskraft))
      (.fragen2 "auflagen" "Halten Sie alle Auflagen\ndes Bescheids ein?" Lage4.auflagen "NOR40150218" (linkM `darfVorRechtskraft) .nichtVorRechtskraft
        (.fragen3 "vorbei" "Behörde hat es verboten,\nGericht entschieden oder\n3 Jahre um?" Lage4.rechtVorbei "NOR40150218" (linkM `darfVorRechtskraft)
          (.blatt .nichtVorRechtskraft) (.blatt .vorRechtskraft) (.blatt .nichtVorRechtskraft))
        (.blatt .nichtVorRechtskraft)))
    (.blatt .warten) (.blatt .warten)

/-! ## Bild 5: Gastgarten -/

structure Lage5 where
  /-- Nur Speisen und Getränke, höchstens 75 Plätze. -/
  art : Wertung
  /-- Verbot lauten Redens, Singens, Musizierens samt Anschlägen. -/
  verbot : Wertung
  /-- § 76a Abs 1 Z 4. -/
  geschuetzt : Wertung
  zeiten : Wertung

def bild5 : Baum Lage5 Blatt :=
  .fragen2 "art" "Nur Essen und Trinken,\nhöchstens 75 Plätze?" Lage5.art "NOR40263413" (linkG `voraussetzungen) .klaeren
    (.fragen2 "verbot" "Lautes Reden, Singen, Musik\nverboten und an jedem\nZugang dauerhaft\nangeschlagen?" Lage5.verbot "NOR40263413" (linkG `voraussetzungen) .klaeren
      (.fragen2 "geschuetzt" "Sind Nachbarn, Umwelt und\nVerkehr nach der Planung\ngeschützt?" Lage5.geschuetzt "NOR40263413" (linkG `voraussetzungen) .klaeren
        (.fragen2 "uhr" "Halten Sie die bei Ihnen\ngeltende Zeit ein (Verordnung\nder Gemeinde, sonst an der\nStraße 8 bis 23, sonst\n9 bis 22 Uhr)?" Lage5.zeiten "NOR40263413" (linkG `betrieb) .klaeren
          (.blatt .gartenFrei) (.blatt .gartenLaenger))
        (.blatt .klaeren))
      (.blatt .gartenErstVerbot))
    (.blatt .gartenKeineBefreiung)

def Blatt.kasten : Blatt → Kasten
  | .keineAnlage => ⟨"keine-anlage", "Keine Betriebsanlage nach\nder Gewerbeordnung. Andere\nGesetze gelten daneben.", .ende, "NOR40194277", linkP `betriebsanlage⟩
  | .klaeren => ⟨"klaeren", "Offen: Bei der Behörde\nfragen, notfalls Feststellung\nbeantragen (§ 358). Bis dahin\nnicht bauen, nicht betreiben.", .ende, "NOR40194277", linkP `geeignet⟩
  | .ladestationFrei => ⟨"lade-frei", "Keine Genehmigung. Planen\nund bauen nur uneinge-\nschränkt befugte Elektro-\ntechniker oder Baumeister,\nregelmäßig prüfen. Geräte\nvon vor dem 30.10.2026:\nPrüfpflicht, siehe unten.", .ende, "NOR40281318", linkP `freigestellt⟩
  | .gastgartenBild => ⟨"zum-garten", "Weiter mit Bild 6.", .ende, "NOR40263413", linkG `betrieb⟩
  | .verordnungFrei => ⟨"vo-frei", "Keine Genehmigung nach der\nVerordnung, solange alle\nBedingungen gelten. Baurecht\nund Gewerbe gelten daneben.", .ende, "NOR40204703", linkF `frei⟩
  | .noetig => ⟨"noetig", "Genehmigung nötig. Ohne sie\nnicht bauen, nicht betreiben.\nWeiter mit Bild 4.", .ende, "NOR40194277", linkP `genehmigungspflichtig⟩
  | .nichtNachAngaben => ⟨"nicht-noetig", "Keine Genehmigung, wenn das\nsicher stimmt. Schon die\nMöglichkeit zählt: im Zweifel\nfragen.", .ende, "NOR40194277", linkP `genehmigungspflichtig⟩
  | .neueAnlage => ⟨"neu", "Ohne Genehmigung gilt sie\nwie eine neue Anlage:\nBild 1 prüfen.", .ende, "NOR40194277", linkP `genehmigungspflichtig⟩
  | .erloschenOffen => ⟨"erloschen", "Offen: Die Genehmigung kann\nerloschen sein. Vor dem\nÖffnen bei der Behörde\nklären.", .ende, "NOR40281311", linkE `erloschenWegenUnterbrechung⟩
  | .weiterGilt => ⟨"weiter-gilt", "Die Genehmigung gilt weiter,\nauch für Sie als neue Person.\nAuflagen einhalten.", .ende, "NOR40281311", linkE `erloschenWegenUnterbrechung⟩
  | .aendernWeiter => ⟨"weiter-aendern", "Sie ändern etwas:\nweiter mit Bild 3.", .ende, "NOR40277601", linkP `aenderungGenehmigungspflichtig⟩
  | .ladeAendernFrei => ⟨"lade-aendern-frei", "Keine Genehmigung für diese\nErgänzung. Planen und bauen\nnur uneingeschränkt befugte\nElektrotechniker oder Bau-\nmeister, regelmäßig prüfen.\nOb die Anlage selbst eine\nGenehmigung braucht: Bild 1.\nAlte Geräte: siehe unten.", .ende, "NOR40281319", linkP `freigestellt⟩
  | .pvFrei => ⟨"pv-frei", "Keine Genehmigung für diese\nErgänzung. Planen und bauen\nnur uneingeschränkt befugte\nElektrotechniker oder Bau-\nmeister, regelmäßig prüfen.\nOb die Anlage selbst eine\nGenehmigung braucht: Bild 1.\nAlte Geräte: siehe unten.", .ende, "NOR40281319", linkP `freigestellt⟩
  | .ungenehmigtAendern => ⟨"ungenehmigt", "Nicht genehmigt oder unklar:\nDie ganze Anlage, so wie sie\ndanach ist, wie neu prüfen:\nBild 1.", .ende, "NOR40194277", linkP `genehmigungspflichtig⟩
  | .ausnahmeFrei => ⟨"ausnahme", "Keine Änderungsgenehmigung.\nBaurecht gilt daneben.", .ende, "NOR40277601", linkP `ausgenommen⟩
  | .ausnahmeEmission => ⟨"ausnahme-emission", "Keine Änderungsgenehmigung\nund keine Anzeige, wenn\nwirklich nichts schlechter\nwird. Im Zweifel vorher\nanzeigen.", .ende, "NOR40277601", linkP `ausgenommen⟩
  | .aenderungNichtNoetig => ⟨"aendern-frei", "Keine Genehmigung, wenn das\nsicher stimmt. Im Zweifel\nfragen.", .ende, "NOR40277601", linkP `aenderungGenehmigungspflichtig⟩
  | .anzeigen => ⟨"anzeigen", "Vorher anzeigen. Erst nach\ndem Bescheid der Behörde\nso betreiben.", .ende, "NOR40263419", linkA `betriebDerAenderungErlaubt⟩
  | .aenderungNoetig => ⟨"aendern-noetig", "Änderungsgenehmigung nötig.\nVorher nicht ändern und\nnicht so betreiben.\nWeiter mit Bild 4.", .ende, "NOR40277601", linkP `aenderungGenehmigungspflichtig⟩
  | .ordentlich => ⟨"ordentlich", "Ordentliches Verfahren:\nNachbarn sind beteiligt.\nDann Bild 5.", .ende, "NOR40254243", linkV `durchzufuehren⟩
  | .vereinfacht => ⟨"vereinfacht", "Vereinfachtes Verfahren:\nNachbarn dürfen sich äußern,\nsind nur eingeschränkt Partei.\nDann Bild 5.", .ende, "NOR40254243", linkV `durchzufuehren⟩
  | .behoerdeEntscheidet => ⟨"verfahren-offen", "Offen: Die Behörde bestimmt\ndas Verfahren. Ansuchen\nstellen und nachfragen.", .ende, "NOR40254243", linkV `durchzufuehren⟩
  | .warten => ⟨"warten", "Noch nicht bauen und nicht\nbetreiben: erst den Bescheid\nabwarten.", .ende, "NOR40150218", linkM `darfVorRechtskraft⟩
  | .darf => ⟨"darf", "Bauen und betreiben, mit\nallen Auflagen. Baubewilli-\ngung und andere Gesetze\ngesondert.", .ende, "NOR40150218", linkM `darfVorRechtskraft⟩
  | .vorRechtskraft => ⟨"vor-rk", "Schon bauen und betreiben\nerlaubt, mit allen Auflagen,\nauf eigenes Risiko. Ab dem\nUrteil gilt, was das Gericht\nsagt; längstens 3 Jahre.", .ende, "NOR40150218", linkM `darfVorRechtskraft⟩
  | .nichtVorRechtskraft => ⟨"nicht-vor-rk", "Nicht bauen und nicht\nbetreiben, bis der Bescheid\nrechtskräftig ist. Im Zweifel\nfragen.", .ende, "NOR40150218", linkM `darfVorRechtskraft⟩
  | .gartenKeineBefreiung => ⟨"garten-nein", "Keine Gartenbefreiung. Vor\ndem Öffnen bei der Behörde\nklären, ob eine Genehmigung\nnötig ist.", .ende, "NOR40263413", linkG `betrieb⟩
  | .gartenErstVerbot => ⟨"garten-verbot", "Erst Verbot und Anschläge,\nvorher gilt die Befreiung\nnicht.", .ende, "NOR40263413", linkG `voraussetzungen⟩
  | .gartenFrei => ⟨"garten-frei", "Keine Genehmigung. Vor dem\nÖffnen mit Unterlagen\nanzeigen. Auf Straßengrund\nzusätzlich StVO-Bewilligung.", .ende, "NOR40263413", linkG `anzeigeVorher⟩
  | .gartenLaenger => ⟨"garten-laenger", "Für längere Zeiten: vor dem\nÖffnen bei der Behörde\nklären, ob eine Genehmigung\nnötig ist.", .ende, "NOR40263413", linkG `betrieb⟩

def diagramm1 : Diagramm :=
  zeichnen "Genehmigung nötig? (Bild 1 von 6)\nBei Änderungen: die Anlage so,\nwie sie danach ist. Unsicher? Fragen." Blatt.kasten bild1

def diagramm2 : Diagramm :=
  zeichnen "Betrieb übernehmen (Bild 2 von 6)\nUnsicher? Erst fragen." Blatt.kasten bild2

def diagramm2b : Diagramm :=
  zeichnen "Anlage ändern (Bild 3 von 6)\nUnsicher? Nicht ändern, fragen." Blatt.kasten bild2b

def diagramm3 : Diagramm :=
  zeichnen "Welches Verfahren? (Bild 4 von 6)\nDie Behörde entscheidet." Blatt.kasten bild3

def diagramm4 : Diagramm :=
  zeichnen "Ab wann bauen? (Bild 5 von 6)\nUnsicher? Abwarten, fragen." Blatt.kasten bild4

def diagramm5 : Diagramm :=
  zeichnen "Gastgarten (Bild 6 von 6)\nUnsicher? Nicht öffnen, fragen." Blatt.kasten bild5

/-! ## Vergleich mit dem Modell -/

def lage1 (orts lade garten liste zeiten aussen eig : Bool) : Lage1 :=
  ⟨.ofBool orts, .ofBool lade, .ofBool garten, .ofBool liste, .ofBool zeiten, .ofBool aussen, .ofBool eig⟩

/-- Die Art zum Modell: ein Büro für ‚ja‘, sonst keine der Verordnung. -/
def artZu (liste : Bool) : Freistellungsverordnung.Art := if liste then .buero else .andere

def ausschluesseZu (aussen : Bool) : Freistellungsverordnung.Ausschluesse :=
  { Freistellungsverordnung.keineAusschluesse with lueftungAussen := .ofBool aussen }

/-- Die Eignung zum Modell: Lärm gegenüber Nachbarn. -/
def eignungZu (eig : Bool) : Genehmigungspflicht74.Eignung :=
  { Genehmigungspflicht74.musterEignung with belaestigtNachbarn := .ofBool eig }

/-- Die Antwort des Modells auf die Frage nach der Genehmigung (mit der Freistellung nach der Verordnung als Eingabe). -/
def modell1 (orts lade liste zeiten aussen eig : Bool) : Option Wertung :=
  Genehmigungspflicht74.genehmigungspflichtig heute (.ofBool orts) (eignungZu eig) .inhaberOderGehilfe
    ((Freistellungsverordnung.frei heute (artZu liste) (.ofBool zeiten) (ausschluesseZu aussen)).getD .offen)
    { Genehmigungspflicht74.keineFreistellung with ausschliesslichLadestationen := lade }

/-- **Satz:** Ohne Gastgarten führt Bild 1 genau dann zu ‚Genehmigung nötig‘, wenn das Modell die Genehmigungspflicht bejaht, und in jedem anderen Fall verneint das Modell sie. -/
theorem braucht_wie_modell : ∀ orts lade liste zeiten aussen eig : Bool,
    (auswerten (lage1 orts lade false liste zeiten aussen eig) bild1 = .noetig ↔ modell1 orts lade liste zeiten aussen eig = some .ja) ∧
    (auswerten (lage1 orts lade false liste zeiten aussen eig) bild1 ≠ .noetig → modell1 orts lade liste zeiten aussen eig = some .nein) := by
  decide +kernel

/-- **Satz:** Wer bei der Eignung, dem festen Ort, den Zeiten oder den Ausschlussgründen der Verordnung nicht weiter weiß, landet bei ‚Offen‘. -/
theorem braucht_unklar :
    auswerten ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein⟩ bild1 = .klaeren ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .offen, .nein, .ja⟩ bild1 = .klaeren ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .ja, .offen, .ja⟩ bild1 = .klaeren ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein, .nein, .offen⟩ bild1 = .klaeren := by
  decide +kernel

def lage2 (genehmigt still gleich liste emission stoert nachbarn : Bool) (lade pv speicher : Bool := false) : Lage2 :=
  ⟨.ofBool genehmigt, .ofBool still, .ofBool gleich, .ofBool lade, .ofBool pv, .ofBool speicher, .ofBool liste, .ofBool emission, .ofBool stoert, .ofBool nachbarn⟩

/-- Die Ausnahme zum Modell: gleichartiger Ersatz (Liste), sonst Z 9 oder Z 7. -/
def ausnahmeZu (liste emission nachbarn : Bool) : Genehmigungspflicht74.Ausnahme81 :=
  if liste then .gleichartigerErsatz .ja .ja
  else if emission then .ohneNachteiligesEmissionsverhalten .ja
  else .ohneNachteilFuerNachbarn (.ofBool nachbarn) (.ofBool nachbarn) (.ofBool nachbarn)

def modell2 (liste emission stoert nachbarn : Bool) : Option Wertung :=
  Genehmigungspflicht74.aenderungGenehmigungspflichtig heute true (.ofBool stoert) (ausnahmeZu liste emission nachbarn) Genehmigungspflicht74.keineFreistellung

/-- **Satz:** Für eine genehmigte Anlage, die etwas anderes als Ladestationen, PV oder Speicher dazubekommt: ‚Änderungsgenehmigung nötig‘ genau dann, wenn das Modell sie bejaht;
    sonst verneint es sie. -/
theorem aendern_wie_modell : ∀ liste emission stoert nachbarn : Bool,
    (auswerten (lage2 true false false liste emission stoert nachbarn) bild2b = .aenderungNoetig ↔ modell2 liste emission stoert nachbarn = some .ja) ∧
    (auswerten (lage2 true false false liste emission stoert nachbarn) bild2b ≠ .aenderungNoetig → modell2 liste emission stoert nachbarn = some .nein) := by
  decide +kernel

/-- **Satz:** An einer genehmigten Anlage sagt Bild 3 ‚keine Genehmigung‘ für Ladestationen genau dann, wenn sie nach § 80a zur Anlage gehören, und für PV oder Speicher genau dann, wenn sie zur Anlage
    gehören, ihrem Betrieb dienen und (beim Speicher) die Art des Anhangs passt. Für nicht genehmigte Anlagen lässt das Modell die Frage offen; das Bild folgt dem Wortlaut des § 80a. -/
theorem aendern_80a_wie_modell : ∀ z d a : Bool,
    (auswerten (lage2 true false false false false false false z) bild2b = .ladeAendernFrei ↔
      Genehmigungspflicht74.aenderungFrei80a heute true (.ladestationen z) = some .ja) ∧
    (auswerten (lage2 true false false false false false false false (z && d) a) bild2b = .pvFrei ↔
      Genehmigungspflicht74.aenderungFrei80a heute true (.batteriespeicher z d a) = some .ja) ∧
    (auswerten (lage2 true false false false false false false false (z && d) true) bild2b = .pvFrei ↔
      Genehmigungspflicht74.aenderungFrei80a heute true (.photovoltaik z d) = some .ja) := by
  decide +kernel

/-- **Satz:** Ohne Genehmigung sagt Bild 3 nie, die Änderung brauche keine; außer bei Ladestationen, PV und Speicher nach § 80a. -/
theorem aendern_ungenehmigt : ∀ liste emission stoert nachbarn : Bool,
    auswerten (lage2 false false false liste emission stoert nachbarn) bild2b = .ungenehmigtAendern := by
  decide +kernel

/-- **Satz:** Beim Anzeigefall (§ 81 Abs 2 Z 7) braucht es keine Änderungsgenehmigung, aber ohne Bescheid der Behörde darf noch nicht so betrieben werden. -/
theorem aendern_anzeige :
    auswerten (lage2 true false false false false true true) bild2b = .anzeigen ∧ modell2 false false true true = some .nein ∧
    Anzeigen345.betriebDerAenderungErlaubt heute none = some .nein := by
  decide +kernel

/-- **Satz:** ‚Weiß nicht‘ führt in den Bildern 2 und 3 nie zu ‚frei‘ oder ‚gilt weiter‘. -/
theorem aendern_weiss_nicht :
    auswerten ⟨.ja, .nein, .offen, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ bild2 = .klaeren ∧
    auswerten ⟨.ja, .nein, .nein, .offen, .nein, .nein, .nein, .nein, .nein, .nein⟩ bild2b = .klaeren ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .offen, .nein, .nein, .nein, .nein, .nein⟩ bild2b = .klaeren ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .ja, .offen, .nein, .nein, .nein, .nein⟩ bild2b = .klaeren ∧
    auswerten ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ bild2b = .ungenehmigtAendern := by
  decide +kernel

/-- **Satz:** Ohne Genehmigung, nach langem Stillstand oder Auflassung sagt Bild 2 nie ‚gilt weiter‘. -/
theorem aendern_still : ∀ gleich liste emission stoert nachbarn : Bool,
    auswerten (lage2 false false gleich liste emission stoert nachbarn) bild2 = .neueAnlage ∧
    auswerten (lage2 true true gleich liste emission stoert nachbarn) bild2 = .erloschenOffen := by
  decide +kernel

def lage3 (gross klein geraete : Bool) : Lage3 := ⟨.ofBool gross, .ofBool klein, .ofBool geraete⟩

def anlageZu (gross klein geraete : Bool) : Vereinfacht359b.Anlage :=
  { nurGeraeteNachZ1 := .ofBool geraete, flaecheQdm := if klein then 80000 else 80001, leistungWatt := 300000, inVerordnungAbs5 := false,
    ippc := gross, seveso := false, ausgeschlossenDurchVerordnung := false }

/-- **Satz:** Bild 3 führt genau dann zum vereinfachten Verfahren, wenn § 359b Abs 1 es nach dem Modell vorschreibt, und sonst zum ordentlichen. -/
theorem verfahren_wie_modell : ∀ gross klein geraete : Bool,
    (auswerten (lage3 gross klein geraete) bild3 = .vereinfacht ∧
      Vereinfacht359b.durchzufuehren heute .neueAnlage (anlageZu gross klein geraete) = some (.gilt .ja)) ∨
    (auswerten (lage3 gross klein geraete) bild3 = .ordentlich ∧
      Vereinfacht359b.durchzufuehren heute .neueAnlage (anlageZu gross klein geraete) = some (.gilt .nein)) := by
  decide +kernel

def lage4 (zugestellt rk auflagen vorbei : Bool) : Lage4 := ⟨.ofBool zugestellt, .ofBool rk, .ofBool auflagen, .ofBool vorbei⟩

/-- Der Vorrang vor der Rechtskraft nach dem Modell: Zustellung am 1. Dezember 2026, gefragt am 30. -/
def modell4 (auflagen vorbei : Bool) : Option Wertung :=
  Genehmigung77.darfVorRechtskraft heute ⟨2026, 12, 1⟩ auflagen vorbei none

/-- **Satz:** Bild 4 erlaubt ohne Rechtskraft das Bauen und Betreiben genau dann, wenn § 78 Abs 1 es nach dem Modell erlaubt (Bescheid zugestellt, Auflagen eingehalten, nicht ausgeschlossen). -/
theorem beginn_wie_modell : ∀ auflagen vorbei : Bool,
    (auswerten (lage4 true false auflagen vorbei) bild4 = .vorRechtskraft ↔ modell4 auflagen vorbei = some .ja) ∧
    (auswerten (lage4 true false auflagen vorbei) bild4 ≠ .vorRechtskraft → modell4 auflagen vorbei = some .nein) := by
  decide +kernel

/-- **Satz:** Ohne Bescheid sagt Bild 4 nie, man dürfe anfangen. -/
theorem beginn_ohne_bescheid : ∀ rk auflagen vorbei : Bool,
    auswerten (lage4 false rk auflagen vorbei) bild4 = .warten := by
  decide +kernel

def lage5 (art verbot geschuetzt zeiten : Bool) : Lage5 := ⟨.ofBool art, .ofBool verbot, .ofBool geschuetzt, .ofBool zeiten⟩

def gartenZu (art verbot geschuetzt : Bool) : Gastgarten76a.Garten :=
  { strassenlage := true, nurSpeisenUndGetraenke := art, plaetze := 75, laermVerboten := verbot, anschlaegeAngebracht := verbot,
    interessenGeschuetzt := .ofBool geschuetzt, umweltbelastungVermieden := .ja, verkehrNichtWesentlich := .ja, nachStvoBewilligt := false }

/-- Betrieb von 12 bis 22 Uhr (in der Zeit) oder bis 24 Uhr. -/
def modell5 (art verbot geschuetzt zeiten : Bool) : Option Gastgarten76a.Ergebnis :=
  Gastgarten76a.betrieb heute (gartenZu art verbot geschuetzt) none 720 (if zeiten then 1320 else 1440) .ja

/-- **Satz:** Bild 5 sagt ‚keine Genehmigung‘ genau dann, wenn § 76a nach dem Modell befreit; bei längeren Zeiten und erfüllten Voraussetzungen verlangt das Modell eine Genehmigung, wenn sie erforderlich ist. -/
theorem gastgarten_wie_modell : ∀ art verbot geschuetzt zeiten : Bool,
    (auswerten (lage5 art verbot geschuetzt zeiten) bild5 = .gartenFrei ↔ modell5 art verbot geschuetzt zeiten = some .genehmigungsfrei) ∧
    (auswerten (lage5 art verbot geschuetzt zeiten) bild5 = .gartenLaenger → modell5 art verbot geschuetzt zeiten = some .genehmigungErforderlich) := by
  decide +kernel

/-! ## Alle Ergebnisse, Form -/

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem betrieb_jedes_blatt :
    [lage1 false false false false false false false, ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein⟩, lage1 true true false false false false false,
      lage1 true false true false false false false, lage1 true false false true true false false, lage1 true false false false false false true,
      lage1 true false false false false false false].map (auswerten · bild1) =
      [.keineAnlage, .klaeren, .ladestationFrei, .gastgartenBild, .verordnungFrei, .noetig, .nichtNachAngaben] ∧
    [lage2 false false false false false false false, lage2 true true false false false false false, lage2 true false true false false false false,
      lage2 true false false false false false false].map (auswerten · bild2) = [.neueAnlage, .erloschenOffen, .weiterGilt, .aendernWeiter] ∧
    [lage2 true false false false false false false true, lage2 true false false false false false false false true true, lage2 false false false false false false false,
      lage2 true false false true false false false, lage2 true false false false false false false, lage2 true false false false false true true,
      lage2 true false false false false true false, lage2 true false false false true false false].map (auswerten · bild2b) =
      [.ladeAendernFrei, .pvFrei, .ungenehmigtAendern, .ausnahmeFrei, .aenderungNichtNoetig, .anzeigen, .aenderungNoetig, .ausnahmeEmission] ∧
    [lage3 true false false, lage3 false true false, ⟨.offen, .ja, .ja⟩].map (auswerten · bild3) = [.ordentlich, .vereinfacht, .behoerdeEntscheidet] ∧
    [lage4 false false false false, lage4 true true false false, lage4 true false true false, lage4 true false false false].map (auswerten · bild4) =
      [.warten, .darf, .vorRechtskraft, .nichtVorRechtskraft] ∧
    [lage5 false true true true, lage5 true false true true, lage5 true true true true, lage5 true true true false,
      ⟨.ja, .ja, .offen, .ja⟩].map (auswerten · bild5) =
      [.gartenKeineBefreiung, .gartenErstVerbot, .gartenFrei, .gartenLaenger, .klaeren] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem betrieb_offen_sichtbar : offeneGezeichnet Blatt.kasten [bild1] = true ∧ offeneGezeichnet Blatt.kasten [bild2, bild2b] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true ∧
    offeneGezeichnet Blatt.kasten [bild4] = true ∧ offeneGezeichnet Blatt.kasten [bild5] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei der ersten Frage. -/
theorem betrieb_anfang :
    [diagramm1, diagramm2, diagramm2b, diagramm3, diagramm4, diagramm5].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["ortsfest"], ["genehmigt"], ["lade"], ["gross"], ["zugestellt"], ["art"]] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem betrieb_verlinkt : [diagramm1, diagramm2, diagramm2b, diagramm3, diagramm4, diagramm5].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem betrieb_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm2b.Wohlgeformt ∧ diagramm3.Wohlgeformt ∧ diagramm4.Wohlgeformt ∧ diagramm5.Wohlgeformt := by decide +kernel

end AustrianLawLean.GewO.DiagrammBetriebsanlage

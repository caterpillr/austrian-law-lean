import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.WrVG.Anmeldung
import AustrianLawLean.WrVG.Verfahren
import AustrianLawLean.NOeVAG.Anzeige
import AustrianLawLean.NOeVAG.Geltung
import AustrianLawLean.StmkVAG.Geltung
import AustrianLawLean.KtnVAG.Anzeige
import AustrianLawLean.KtnVAG.Geltung
import AustrianLawLean.SbgVAG.Anmeldung
import AustrianLawLean.SbgVAG.Bewilligung
import AustrianLawLean.TirVAG.Anmeldung
import AustrianLawLean.TirVAG.Begriffe
import AustrianLawLean.VbgVAG.Verfahren
import AustrianLawLean.VbgVAG.Bewilligung

/-!
# Entscheidungsbaum ‚Muss ich meine Veranstaltung anmelden?‘

Acht Bilder: ein gemeinsames (private Feier, Versammlung, Gottesdienst) und je eines für Wien, Niederösterreich, die
Steiermark, Kärnten, Salzburg, Tirol und Vorarlberg. Burgenland und Oberösterreich sind nicht modelliert; die Seite
`site/veranstaltung-diagramm.md` sagt das und nennt die gelesenen Eckpunkte. Stand: 30. Dezember 2026; alle gelesenen
Bestimmungen haben zum 2. Jänner 2027 dieselbe Dokumentnummer.

Die gemeinsame Weiche ist enger als jeder Öffentlichkeitsbegriff der Länder: ‚Privat‘ verlangt private Räume, nur
persönlich eingeladene Familie und Freunde, keinen Eintritt, keinen Gewinn, keine Werbung und keinen Teil eines Fests
(`privat_in_den_modellen`). Jedes Länderbild fragt danach zuerst, ob die Veranstaltung nach dem Landesgesetz öffentlich ist; der
Begriff ist in jedem Land anders. Jede Frage führt bei ‚unklar‘ den Weg mit der strengeren Pflicht (`nicht_oeffentlich_genau` für die Öffentlichkeit).

## Zweifel

* Welcher Fall nach § 6 Abs 1 K-VAG vorliegt, rechnet kein Modell; das Kärntner Bild fragt die Fälle ab, die Fristen
  stehen in `KtnVAG.Anzeige`.
* Die Ausnahmekataloge (Wien § 2, Niederösterreich § 1 Abs 4, Steiermark § 1 Abs 2, Kärnten § 1 Abs 2, Salzburg § 1 Abs 4,
  Tirol § 1 Abs 2 und 3, Vorarlberg § 1 Abs 3) sind im Bild eine Frage; die Punkte stehen auf der Seite.

## Nicht modelliert

* Die Verordnung der Gemeinde nach § 13 Abs 3 S.VAG 2026, die Pflichten bei der Durchführung, Strafen, Genehmigungen
  nach anderen Gesetzen (Straße, Gebäude, Gewerbe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Veranstaltungsgesetze von sieben Ländern als Entscheidungsbäume | `wien_wie_modell`, `noe_wie_modell`, `stmk_wie_modell`, `salzburg_wie_modell`, `tirol_wie_modell`, `nicht_oeffentlich_genau`

set_option autoImplicit false

namespace AustrianLawLean.Veranstaltung.Diagramm

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def link (modul n : Lean.Name) : String := docs modul (modul ++ n)

def lWr (n : Lean.Name) : String := link `AustrianLawLean.WrVG.Anmeldung n
def lNoe (n : Lean.Name) : String := link `AustrianLawLean.NOeVAG.Anzeige n
def lStmk (n : Lean.Name) : String := link `AustrianLawLean.StmkVAG.Anzeige n
def lKtn (n : Lean.Name) : String := link `AustrianLawLean.KtnVAG.Anzeige n
def lSbg (n : Lean.Name) : String := link `AustrianLawLean.SbgVAG.Anmeldung n
def lSbgB (n : Lean.Name) : String := link `AustrianLawLean.SbgVAG.Bewilligung n
def lTir (n : Lean.Name) : String := link `AustrianLawLean.TirVAG.Anmeldung n
def lVbg (n : Lean.Name) : String := link `AustrianLawLean.VbgVAG.Bewilligung n

inductive Blatt where
  | privat | versammlung | land
  | wNicht | nNicht | sNicht | kNicht | gNicht | tNicht | vNicht
  | sStrittig
  | wAnmelden | wAnzeigen | wKeine
  | nAusnahme | nLand | nBezirk | nGemeinde
  | sAusnahme | sMelden | sAntrag | sAnzeigen
  | kAusnahme | kAbc | kDefgh | kIj | kFrei
  | gAusnahme | gBewilligung | gKeine | gGross | gBuerger
  | tAusnahme | tKeine | tWoche | tSechs | tVier
  | vAusnahme | vBewilligung | vFremd | vKeine
  deriving DecidableEq, Repr

/-- Eine Frage mit ‚ja‘, ‚nein‘ und ‚unklar‘ im Bild. ‚Unklar‘ geht den vorsichtigen Weg: bei `wieJa` den des ‚ja‘,
sonst den des ‚nein‘. -/
def frag {L : Type} (id text : String) (wert : L → Wertung) (nor url : String) (wieJa : Bool) (ja nein : Baum L Blatt) : Baum L Blatt :=
  .fragen3 id text wert nor url ja nein (if wieJa then ja else nein)

/-! ## Bild 0: Gemeinsame Weichen -/

structure Lage0 where
  privat : Wertung
  versammlung : Wertung

def bild0 : Baum Lage0 Blatt :=
  frag "priv" "Private Feier in privaten\nRäumen, nur persönlich\neingeladene Familie und\nFreunde, ohne Eintritt,\nGewinn und Werbung, kein\nTeil eines Fests?"
    Lage0.privat "LWI40014294" (lWr `Veranstaltung.oeffentlich) false
    (.blatt .privat)
    (frag "vers" "Gottesdienst einer\ngesetzlich anerkannten Kirche\noder Religionsgesellschaft,\noder eine Versammlung\n(Kundgebung, kein Fest)?" Lage0.versammlung
      "NOR12004654" (link `AustrianLawLean.VersG.Begriff `Einordnung) false
      (.blatt .versammlung) (.blatt .land))

/-! ## Wien -/

structure LageW where
  /-- § 1 Abs 2 und 3: öffentlich. -/
  oeffentlich : Wertung
  /-- § 2, § 35: Ausnahme, genehmigte Betriebsanlage, Buschenschankmusik oder Straßenkunst. -/
  ausnahme : Wertung
  gross : Wertung
  /-- § 4 Abs 1 Z 3 und Abs 2: feste Fälle, besondere Gefahr oder Technik. -/
  fest : Wertung
  anzeige : Wertung

def wienBaum : Baum LageW Blatt :=
  let anzeige : Baum LageW Blatt :=
    frag "wz" "Musik im Freien oder im\nZelt (Ort noch nicht\ngeeignet), bewilligte\nmobile Anlage (Zelt, Bühne,\nKarussell), Spielapparate\noder einfacher Aufbau am\nVolksfestplatz?"
      LageW.anzeige "LWI40017593" (lWr `Veranstaltung.anzeigepflichtW) true (.blatt .wAnzeigen) (.blatt .wKeine)
  let fest : Baum LageW Blatt :=
    frag "wf" "Kino, Film im Freien,\nTheater ab 51 Plätzen,\nBetrieb einer Sportstätte\nfür regelmäßige Bewerbe\nvor Publikum,\nZirkus, Feuer, Laser,\nWaffen, Striptease,\nsehr laute Musik,\nSchausteller an festem\nOrt, besondere Gefahr\noder Technik?"
      LageW.fest "LWI40017592" (lWr `Veranstaltung.festerFallAbs2) true (.blatt .wAnmelden) anzeige
  let gross : Baum LageW Blatt :=
    frag "ws" "Platz für 300 Besucher\nzugleich, oder 200 in\nRäumen oder Zelten, oder\n120 unter dem Erdgeschoß?"
      LageW.gross "LWI40017592" (lWr `Veranstaltung.schwelleAbs1) true (.blatt .wAnmelden) fest
  frag "wp" "Frei zugänglich oder\nöffentlich beworben, oder\nMitglied nur zum Teilnehmen?\n(Nicht: Familienfeier,\nFirmenfeier im Betrieb, nur\nGeladene daheim)" LageW.oeffentlich "LWI40014294" (lWr `Veranstaltung.oeffentlich) true
    (frag "wa" "Ausnahme (Liste im\nText), gewerbliche\nBetriebsanlage, die\ndafür genehmigt ist,\nBuschenschankmusik oder\nStraßenkunst?" LageW.ausnahme "LWI40014295"
      (lWr `Veranstaltung.anmeldepflichtW) false (.blatt .wKeine) gross)
    (.blatt .wNicht)

/-! ## Niederösterreich -/

structure LageN where
  /-- § 1 Abs 2: öffentlich. -/
  oeffentlich : Wertung
  ausnahme : Wertung
  land : Wertung
  bezirk : Wertung

def noeBaum : Baum LageN Blatt :=
  frag "np" "Allgemein zugänglich (auch\nwenn man Mitglied nur zum\nTeilnehmen wird)?" LageN.oeffentlich "LNO40086037" (link `AustrianLawLean.NOeVAG.Geltung `oeffentlich) true
    (frag "na" "Fällt die Veranstaltung\nunter eine Ausnahme (Liste\nim Text)? Ein Vereinsfest\nist nicht schon deshalb\nausgenommen." LageN.ausnahme "LNO40086037"
      (link `AustrianLawLean.NOeVAG.Geltung `ausnahme) false (.blatt .nAusnahme)
      (frag "nl" "Mehrere Bezirke,\nMotorsport abseits der\nStraße, Freizeitpark oder\ngefährliche Tiere, oder\nMusikfestival mit über\n50.000 Besuchern zugleich?"
        LageN.land "LNO40082633" (lNoe `zustaendigkeit) true (.blatt .nLand)
        (frag "nb" "Mehrere Gemeinden, mehr\nals 3.000 Besucher\nzugleich, oder Schaum-\noder Styroporparty?" LageN.bezirk
          "LNO40082633" (lNoe `zustaendigkeit) true (.blatt .nBezirk) (.blatt .nGemeinde))))
    (.blatt .nNicht)

/-! ## Steiermark -/

structure LageS where
  /-- § 2 Z 5 und 6: öffentlich. -/
  oeffentlich : Wertung
  ausnahme : Wertung
  /-- § 7 Abs 1 Z 3: von einer Veranstaltungsstättenbewilligung umfasst. -/
  staette : Wertung
  /-- § 7 Abs 1 Z 1 und 2: bewilligte mobile Veranstaltung oder fremder Veranstalter im genehmigten Gasthaus. -/
  mobil : Wertung
  gross : Wertung
  klein : Wertung

def stmkBaum : Baum LageS Blatt :=
  frag "sp" "Allgemein zugänglich oder\nbeworben? (Überwiegend\npersönlich Geladene: nein,\naußer sie ist Teil eines\noffenen Fests)" LageS.oeffentlich "LST40013095" (link `AustrianLawLean.StmkVAG.Geltung `oeffentlich) true
    (frag "sa" "Fällt die Veranstaltung\nunter eine Ausnahme (Liste\nim Text)?" LageS.ausnahme "LST40035704"
      (link `AustrianLawLean.StmkVAG.Geltung `ausnahme) false (.blatt .sAusnahme)
      (frag "ss" "Von einer Bewilligung der\nVeranstaltungsstätte\numfasst?" LageS.staette "LST40004493" (lStmk `verfahrenMitDeckung) false (.blatt .sMelden)
        (frag "sm" "Bewilligte mobile\nVeranstaltung, oder fremder\nVeranstalter im dafür\ngenehmigten Gasthaus?" LageS.mobil "LST40004493" (lStmk `verfahrenMitDeckung) false
          (frag "sr2" "Mehr als 20.000 Personen,\ninsgesamt oder gleichzeitig?" LageS.gross "LST40013086" (lStmk `grossveranstaltung) true
            (.blatt .sStrittig) (.blatt .sMelden))
          (frag "sr" "Mehr als 20.000 Personen,\ninsgesamt oder\ngleichzeitig?" LageS.gross "LST40013086"
            (lStmk `grossveranstaltung) true (.blatt .sAntrag)
            (frag "sk" "Höchstens 300 Personen\n(erwartet und gleichzeitig),\nhöchstens 3 Tage, keine\nGefahr, und 8 bis 23 Uhr\n(Gasthaus: in dessen\nBetriebszeiten)?" LageS.klein
              "LST40013095" (lStmk `kleinTatsachenMitGasthaus) false (.blatt .sMelden) (.blatt .sAnzeigen))))))
    (.blatt .sNicht)

/-! ## Kärnten -/

structure LageK where
  /-- § 2 Abs 2: öffentlich (allgemein zugänglich). -/
  oeffentlich : Wertung
  ausnahme : Wertung
  abc : Wertung
  defgh : Wertung
  ij : Wertung

def ktnBaum : Baum LageK Blatt :=
  frag "kp" "Allgemein zugänglich (etwa\nGasthaus, Vereinslokal)? Nicht:\nGeladene daheim, Familien-\noder Betriebsfeier." LageK.oeffentlich "LKT40016640" (link `AustrianLawLean.KtnVAG.Geltung `oeffentlich) true
    (frag "ka" "Fällt die Veranstaltung\nunter eine Ausnahme (Liste\nim Text)?" LageK.ausnahme "LKT40016640"
      (link `AustrianLawLean.KtnVAG.Geltung `ausnahme) false (.blatt .kAusnahme)
      (frag "kb" "Zieht sie mit Anlagen von\nOrt zu Ort, mehr als 20.000\nerwartet oder Platz für so\nviele, oder Motorsport,\nBungee, Sommerrodelbahn,\nPaintball, Schießanlage\n(nicht nur Jagd, Waffenbau\nund -handel)?"
        LageK.abc "LKT40011783" (lKtn `antragsfrist) true (.blatt .kAbc)
        (frag "kc" "Erotische Tanzshow, Höhle\noder Schaubergwerk (nicht\nnach Bergbau- oder\nNaturschutzrecht), Tierschau\noder Wettkampf mit Tieren\n(nicht Pferde, Heer, Polizei,\nSoziales, Medizin,\nVerbandsprüfung), oder\nRummelgeschäfte wie im\nPrater an festem Ort?"
          LageK.defgh "LKT40011783" (lKtn `antragsfrist) true (.blatt .kDefgh)
          (frag "kd" "Ort ungeeignet oder spürbare\nGefahr oder Lärm (aber noch\nzumutbar), oder nachts\n(drinnen 2 bis 6 Uhr,\nsonst 24 bis 6 Uhr)?"
            LageK.ij "LKT40011784" (lKtn `antragsfrist) true (.blatt .kIj) (.blatt .kFrei)))))
    (.blatt .kNicht)

/-! ## Salzburg -/

structure LageG where
  /-- § 1 Abs 1 und 2: öffentlich. -/
  oeffentlich : Wertung
  ausnahme : Wertung
  umher : Wertung
  frei : Wertung
  gross : Wertung

def sbgBaum : Baum LageG Blatt :=
  frag "gp" "Allgemein zugänglich (auch\nVerein, wenn man Mitglied\nnur durch die Teilnahme\nwird)?" LageG.oeffentlich "LSB40030545" (lSbg `ausgenommen) true
    (frag "ga" "Fällt die Veranstaltung\nunter eine Ausnahme (Liste\nim Text)?" LageG.ausnahme "LSB40030545"
      (lSbg `ausgenommen) false (.blatt .gAusnahme)
      (frag "gu" "Zieht sie mit technischen\nAnlagen von Ort zu Ort und\nkönnen diese Menschen\ngefährden?" LageG.umher
        "LSB40030548" (lSbgB `bewilligungspflichtig) true (.blatt .gBewilligung)
        (frag "gf" "Keine Gefahr, und Gasthaus\n(bis 500 genehmigte Plätze),\ngenehmigte Stätte oder\nAnstalt (bis 500, 7 bis 24\nUhr), oder im Freien ohne\ngefährliche oder laute\nAnlagen (bis 600, 7 bis 22\nUhr)? Ohne Motorsport,\nWaffen, Spielapparate."
          LageG.frei "LSB40030557" (lSbg `ausgenommen) false (.blatt .gKeine)
          (frag "gg" "Mehr als 2.000 Personen\ngleichzeitig?" LageG.gross "LSB40030547" (lSbg `istGrossveranstaltung) true
            (.blatt .gGross) (.blatt .gBuerger)))))
    (.blatt .gNicht)

/-! ## Tirol -/

structure LageT where
  /-- § 2 Abs 2: öffentlich. -/
  oeffentlich : Wertung
  ausnahme : Wertung
  frei : Wertung
  strasse : Wertung
  viele : Wertung

def tirBaum : Baum LageT Blatt :=
  frag "tp" "Auch für Ungeladene, oder\ngegen Entgelt oder zum\nwirtschaftlichen Vorteil,\noder Mitglied nur zum\nTeilnehmen?" LageT.oeffentlich "LTI40039592" (link `AustrianLawLean.TirVAG.Begriffe `oeffentlich) true
    (frag "ta" "Fällt die Veranstaltung\nunter eine Ausnahme (Liste\nim Text)?" LageT.ausnahme "LTI40039592"
      (link `AustrianLawLean.TirVAG.Begriffe `oeffentlich) false (.blatt .tAusnahme)
      (frag "tf" "Höchstens 1.000 Besucher,\nkeine Störung zu erwarten\nund ein Fall der Liste\n(etwa passendes Gebäude,\ngemeinnützig, Brauchtum)?"
        LageT.frei "LTI40052286" (lTir `anmeldepflichtig) false (.blatt .tKeine)
        (frag "tm" "Mehr als 1.000 Personen\ngleichzeitig?" LageT.viele "LTI40052288" (lTir `fristTage) true (.blatt .tSechs)
          (frag "ts" "Ist es Straßenmusik?" LageT.strasse "LTI40052288" (lTir `fristTage) false (.blatt .tWoche) (.blatt .tVier)))))
    (.blatt .tNicht)

/-! ## Vorarlberg -/

structure LageV where
  /-- § 1 Abs 2: öffentlich. -/
  oeffentlich : Wertung
  ausnahme : Wertung
  bewilligung : Wertung
  fremd : Wertung

def vbgBaum : Baum LageV Blatt :=
  frag "vp" "Allgemein zugänglicher Ort,\noder auch Ungeladene, oder\nmit Erwerbsabsicht?" LageV.oeffentlich "LVB40032982" (link `AustrianLawLean.VbgVAG.Verfahren `oeffentlich) true
    (frag "va" "Religionsausübung gesetzlich\nanerkannter Kirchen und\nReligionsgesellschaften,\nSpielapparate, oder eine\nSache allein des Bundes\n(Versammlung, Schule,\nGewerberecht, Bahn,\nLuftfahrt, Glücksspiel)?" LageV.ausnahme "LVB40032982" (link `AustrianLawLean.VbgVAG.Verfahren `anwendbar) false (.blatt .vAusnahme)
      (frag "vb" "Zieht sie von Ort zu Ort\n(Zirkus, Kino,\nSchaustellung,\nBelustigung, kein Vortrag,\nTheater, Musik), mit\nerheblicher Gefahr durch\nTechnik?"
        LageV.bewilligung "LVB40032984" (lVbg `bewilligungspflichtig) true
        (frag "vc" "Haben Sie schon eine\ngültige Bewilligung aus\neinem anderen Bundesland?" LageV.fremd "LVB40032984"
          (lVbg `ersetztDurchFremde) false (.blatt .vFremd) (.blatt .vBewilligung))
        (.blatt .vKeine)))
    (.blatt .vNicht)

/-! ## Die Kästen -/

def gehtNicht : String := "Dieses Gesetz gilt\ndafür nicht. Andere\nRegeln (Straße,\nGebäude, Gewerbe,\nJugendschutz) bleiben."

def nichtOeffentlich : String := "Nicht öffentlich: Dieses\nVeranstaltungsgesetz\ngilt dafür nicht. Andere\nRegeln bleiben."

def Blatt.text : Blatt → String
  | .wNicht | .nNicht | .sNicht | .kNicht | .gNicht | .tNicht | .vNicht => nichtOeffentlich
  | .sStrittig => "Offen: Mehr als 20.000\nPersonen: strittig, ob die\nMeldung genügt oder eine\nBewilligung nötig ist.\nBewilligung beantragen,\n3 Monate vorher."
  | .privat => "Keine Anmeldung nach den\nVeranstaltungsgesetzen.\nLärm und Nachbarn:\ntrotzdem Rücksicht."
  | .versammlung => "Kein Veranstaltungsgesetz.\nFür Versammlungen gilt das\nVersammlungsgesetz mit\neigener Anzeige."
  | .land => "Weiter mit dem Bild für\nIhr Bundesland. Burgenland\nund Oberösterreich: siehe\nText."
  | .wAnmelden => "Beim Magistrat anmelden.\nMobile Anlagen und\nApparate zusätzlich\nanzeigen.\nErst beginnen, wenn der\nOrt rechtskräftig als\ngeeignet festgestellt oder\ndie Kenntnisnahme da ist.\nSchweigen erlaubt nichts.\nFrüh einreichen: bis 3\nMonate Verfahren."
  | .wAnzeigen => "Beim Magistrat anzeigen:\nmobile Anlagen (auch\nZelte, Bühnen) 4 Wochen,\neinfache ungefährliche\nAufbauten am Volksfestplatz\n2 Wochen, Musik und\nApparate 1 Woche vorher."
  | .wKeine => "Nach dem Wiener\nVeranstaltungsgesetz\nkeine Anmeldung und\nkeine Anzeige. Es nennt\nkeine Verbotstage. Andere\nRegeln bleiben."
  | .nAusnahme => gehtNicht
  | .nLand => "Bei der Landesregierung\nschriftlich anmelden,\nspätestens 8 Wochen\nvorher. Umherziehende\nbrauchen dazu eine\nBewilligung."
  | .nBezirk => "Bei der\nBezirkshauptmannschaft\noder dem Magistrat\nanmelden, spätestens 8\nWochen vorher.\nUmherziehende brauchen\ndazu eine Bewilligung."
  | .nGemeinde => "Bei der Gemeinde\nschriftlich anmelden,\nspätestens 4 Wochen\nvorher. Umherziehende\nbrauchen dazu eine\nBewilligung."
  | .sAusnahme => gehtNicht
  | .sMelden => "Der Behörde schriftlich\nmelden, spätestens 2\nWochen vorher."
  | .sAntrag => "Bewilligung beantragen,\nspätestens 3 Monate\nvorher. Erst mit\nBewilligung beginnen."
  | .sAnzeigen => "Schriftlich anzeigen,\nspätestens 6 Wochen\nvorher. Bis 4 Tage vorher\nkommt Bestätigung oder\nUntersagung. Bis 1.000\nPersonen meist die\nGemeinde."
  | .kAusnahme => gehtNicht
  | .kAbc => "Bewilligung bei der\nLandesregierung,\nspätestens 2 Monate\nvorher. Versagt sie nicht\nbinnen 6 Wochen und\nverlängert nicht, gilt sie\nals erteilt. Wanderbetrieb\nmit gleichwertiger\nBerechtigung aus anderem\nLand: nur diese vorlegen."
  | .kDefgh => "Bewilligung bei der\nLandesregierung,\nspätestens 1 Monat vorher.\nVersagt sie nicht binnen 3\nWochen und verlängert\nnicht, gilt sie als\nerteilt."
  | .kIj => "Bewilligung bei der\nGemeinde, spätestens 14\nTage vorher. Bei\nunzumutbarer Störung gibt\nes keine. Schweigen nach 10\nTagen gilt zwar als\nErteilung: lassen Sie es\nbestätigen."
  | .kFrei => "Keine Bewilligung und\nkeine Anmeldung. Ort und\nAnlagen müssen geeignet\noder genehmigt sein. Nicht\nam 24. Dezember; Karfreitag\neingeschränkt, Karsamstag\nerst ab 14 Uhr."
  | .gAusnahme => gehtNicht
  | .gBewilligung => "Bewilligung der\nLandesregierung\nbeantragen, früh\n(Entscheidung bis 3\nMonate). Erst nach\nRechtskraft beginnen."
  | .gKeine => "Keine Anmeldung, solange\nkeine Gefahr für die\nTeilnehmenden zu erwarten\nist. Nicht störend am\nKarfreitag und 24.12."
  | .gGross => "Bei der Bezirksbehörde\nanmelden, 7 Werktage\nvorher (nur ausnahmsweise\n3), mit\nSicherheitskonzept. Ohne\nBescheinigung nicht\nbeginnen. Stadt mit\nPolizeidirektion: dort."
  | .gBuerger => "Beim Bürgermeister\nanmelden, 7 Werktage\nvorher (nur ausnahmsweise\n3). Ohne Bescheinigung\nnicht beginnen. Stadt mit\nPolizeidirektion: dort."
  | .tAusnahme => gehtNicht
  | .tKeine => "Keine Anmeldung. Gilt nur,\nwenn keine Störung zu\nerwarten ist. Bei\nStaatstrauer kann sie\nverboten sein."
  | .tWoche => "Beim Bürgermeister\nanmelden, mindestens 1\nWoche vorher. Untersagt er\nnicht, dürfen Sie beginnen\n(Anmeldung vollständig)."
  | .tSechs => "Anmelden, mindestens 6\nWochen vorher\n(Bürgermeister, sonst BH\noder Land). Untersagt die\nBehörde nicht, dürfen Sie\nbeginnen (Anmeldung\nvollständig)."
  | .tVier => "Anmelden, mindestens 4\nWochen vorher\n(Bürgermeister, sonst BH\noder Land). Untersagt die\nBehörde nicht, dürfen Sie\nbeginnen (Anmeldung\nvollständig)."
  | .vAusnahme => gehtNicht
  | .vBewilligung => "Bewilligung der\nBezirkshauptmannschaft\nbeantragen. Ohne\nBewilligung nicht\nbeginnen."
  | .vFremd => "Mit der fremden\nBewilligung 4 Wochen\nvorher bei der\nBezirkshauptmannschaft\nanzeigen."
  | .vKeine => "Keine Anmeldung und keine\nBewilligung. Keine\nVerbotstage im Gesetz. Die\nGemeinde kann Auflagen\nerteilen oder untersagen."

def Blatt.kurz : Blatt → String
  | .wNicht => "w-nicht" | .nNicht => "n-nicht" | .sNicht => "s-nicht" | .kNicht => "k-nicht" | .gNicht => "g-nicht"
  | .tNicht => "t-nicht" | .vNicht => "va-nicht" | .sStrittig => "s-strittig"
  | .privat => "v-privat" | .versammlung => "v-vers" | .land => "v-land" | .wAnmelden => "w-anm" | .wAnzeigen => "w-anz" | .wKeine => "w-keine" | .nAusnahme => "n-aus"
  | .nLand => "n-land" | .nBezirk => "n-bezirk" | .nGemeinde => "n-gem" | .sAusnahme => "s-aus" | .sMelden => "s-meld"
  | .sAntrag => "s-antrag" | .sAnzeigen => "s-anz" | .kAusnahme => "k-aus" | .kAbc => "k-abc" | .kDefgh => "k-defgh" | .kIj => "k-ij"
  | .kFrei => "k-frei" | .gAusnahme => "g-aus" | .gBewilligung => "g-bew" | .gKeine => "g-keine" | .gGross => "g-gross"
  | .gBuerger => "g-bgm" | .tAusnahme => "t-aus" | .tKeine => "t-keine" | .tWoche => "t-woche" | .tSechs => "t-sechs" | .tVier => "t-vier"
  | .vAusnahme => "va-aus" | .vBewilligung => "va-bew" | .vFremd => "va-fremd" | .vKeine => "va-keine"

def Blatt.nor : Blatt → String
  | .privat | .land => "NOR40277961" | .versammlung => "NOR12004654"
  | .wNicht => "LWI40014294" | .nNicht => "LNO40086037" | .sNicht => "LST40013095" | .kNicht => "LKT40016640"
  | .gNicht => "LSB40030545" | .tNicht => "LTI40039592" | .vNicht => "LVB40032982" | .sStrittig => "LST40013086"
  | .wAnmelden | .wKeine => "LWI40017592" | .wAnzeigen => "LWI40017593"
  | .nAusnahme => "LNO40086037" | .nLand | .nBezirk | .nGemeinde => "LNO40082633"
  | .sAusnahme => "LST40035704" | .sMelden => "LST40004493" | .sAntrag => "LST40013086" | .sAnzeigen => "LST40013085"
  | .kAusnahme => "LKT40016640" | .kAbc | .kDefgh | .kIj => "LKT40011790" | .kFrei => "LKT40011784"
  | .gAusnahme => "LSB40030545" | .gBewilligung => "LSB40030548" | .gKeine => "LSB40030557" | .gGross | .gBuerger => "LSB40030558"
  | .tAusnahme => "LTI40039592" | .tKeine => "LTI40052286" | .tWoche | .tSechs | .tVier => "LTI40052288"
  | .vAusnahme | .vKeine => "LVB40032982" | .vBewilligung | .vFremd => "LVB40032984"

def Blatt.url : Blatt → String
  | .privat | .land => lWr `Veranstaltung.oeffentlich
  | .wNicht => lWr `Veranstaltung.oeffentlich
  | .nNicht => link `AustrianLawLean.NOeVAG.Geltung `oeffentlich
  | .sNicht => link `AustrianLawLean.StmkVAG.Geltung `oeffentlich
  | .kNicht => link `AustrianLawLean.KtnVAG.Geltung `oeffentlich
  | .gNicht => lSbg `ausgenommen
  | .tNicht => link `AustrianLawLean.TirVAG.Begriffe `oeffentlich
  | .vNicht => link `AustrianLawLean.VbgVAG.Verfahren `oeffentlich
  | .sStrittig => lStmk `verfahrenMitDeckung
  | .versammlung => link `AustrianLawLean.VersG.Begriff `Einordnung
  | .wAnmelden | .wKeine => lWr `Veranstaltung.anmeldepflichtW
  | .wAnzeigen => lWr `Veranstaltung.anzeigepflichtW
  | .nAusnahme => link `AustrianLawLean.NOeVAG.Geltung `ausnahme
  | .nLand | .nBezirk | .nGemeinde => lNoe `anmeldefristTage
  | .sAusnahme => link `AustrianLawLean.StmkVAG.Geltung `ausnahme
  | .sMelden | .sAnzeigen => lStmk `frist
  | .sAntrag => lStmk `grossveranstaltung
  | .kAusnahme => link `AustrianLawLean.KtnVAG.Geltung `ausnahme
  | .kAbc | .kDefgh | .kIj | .kFrei => lKtn `antragsfrist
  | .gAusnahme | .gKeine => lSbg `ausgenommen
  | .gBewilligung => lSbgB `bewilligungspflichtig
  | .gGross | .gBuerger => lSbg `rechtzeitig
  | .tAusnahme => link `AustrianLawLean.TirVAG.Begriffe `oeffentlich
  | .tKeine => lTir `anmeldepflichtig
  | .tWoche | .tSechs | .tVier => lTir `fristTage
  | .vAusnahme => link `AustrianLawLean.VbgVAG.Verfahren `anwendbar
  | .vBewilligung | .vKeine => lVbg `bewilligungspflichtig
  | .vFremd => lVbg `ersetztDurchFremde

def kasten (b : Blatt) : Kasten := { id := b.kurz, text := b.text, nor := b.nor, url := b.url }

def diagramm : Diagramm := zeichnen "Muss ich meine Veranstaltung anmelden? Zuerst" kasten bild0
def wienDiagramm : Diagramm := zeichnen "Wien: Anmeldung, Anzeige oder nichts?\nBei „unklar“ gilt die Pflicht" kasten wienBaum
def noeDiagramm : Diagramm := zeichnen "Niederösterreich: Wo anmelden?" kasten noeBaum
def stmkDiagramm : Diagramm := zeichnen "Steiermark: Melden, anzeigen oder Bewilligung?" kasten stmkBaum
def ktnDiagramm : Diagramm := zeichnen "Kärnten: Bewilligung oder frei?" kasten ktnBaum
def sbgDiagramm : Diagramm := zeichnen "Salzburg: Anmeldung oder Bewilligung?" kasten sbgBaum
def tirDiagramm : Diagramm := zeichnen "Tirol: Anmelden, wann?" kasten tirBaum
def vbgDiagramm : Diagramm := zeichnen "Vorarlberg: Bewilligung nötig?" kasten vbgBaum

def alleBaeume : List Diagramm :=
  [diagramm, wienDiagramm, noeDiagramm, stmkDiagramm, ktnDiagramm, sbgDiagramm, tirDiagramm, vbgDiagramm]

/-! ## Vergleich mit den Modellen -/

open AustrianLawLean.Grundlagen (Datum)

/-- Was die Modelle zur privaten Feier sagen: Wien, Niederösterreich, Steiermark, Kärnten, Tirol, Vorarlberg nicht öffentlich. -/
theorem privat_in_den_modellen :
    { WrVG.Anmeldung.Veranstaltung.muster with geladeneGaesteImHaushalt := true }.oeffentlich = false ∧
    NOeVAG.Geltung.oeffentlich ⟨false, true, .ja, false⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    StmkVAG.Geltung.oeffentlich ⟨false, true, false, false, false⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    KtnVAG.Geltung.oeffentlich ⟨false, true, true, false⟩ ⟨2027, 1, 1⟩ = some false ∧
    TirVAG.Begriffe.oeffentlich ⟨2027, 1, 1⟩ ⟨false, false, false, false⟩ = some false ∧
    VbgVAG.Verfahren.oeffentlich ⟨2027, 1, 1⟩ false false false = some false := by decide

open Grundlagen.Wertung.Wertung in
def wienLage (v : WrVG.Anmeldung.Veranstaltung) : LageW :=
  { oeffentlich := .ofBool v.oeffentlich, ausnahme := oder v.ausnahmeAbs1Abs2 (oder v.befreit v.strassenkunst),
    gross := ofBool v.schwelleAbs1,
    fest := oder (ofBool v.festerFallAbs2)
      (oder v.musikRaumBelaestigung (oder v.schaustellereiAbs2Z5 (oder v.besonderesGefahrenpotenzial v.besondereSachkenntnisse))),
    anzeige := oder (ofBool (v.musikImFreienOderZelt && !v.staetteGeeignetFestgestellt))
      (oder (ofBool (v.aufstellungBewilligteMobileAnlage || (v.aufstellungSpielapparate && !v.nurApparateNachAbs6)))
        v.einfacherBauImVolksbelustigungsort) }

open Grundlagen.Wertung.Wertung in
/-- **Satz:** Für jede öffentliche, beantwortbare Wiener Veranstaltung gilt: ‚Keine Pflicht‘-Kästen heißen, dass das Modell
Anmeldung und Anzeige verneint; der Kasten ‚anmelden‘, dass es die Anmeldung nicht verneint; der Kasten ‚anzeigen‘, dass
es die Anzeige nicht verneint und die Anmeldung verneint. -/
theorem wien_wie_modell (v : WrVG.Anmeldung.Veranstaltung) (hb : v.beantwortbar = true) (ho : v.oeffentlich = true) :
    (auswerten (wienLage v) wienBaum = .wKeine →
      v.anmeldepflichtW = .nein ∧ v.anzeigepflichtW = .nein) ∧
    (auswerten (wienLage v) wienBaum = .wAnmelden → v.anmeldepflichtW ≠ .nein) ∧
    (auswerten (wienLage v) wienBaum = .wAnzeigen → v.anzeigepflichtW ≠ .nein ∧ v.anmeldepflichtW = .nein) := by
  simp only [wienLage, WrVG.Anmeldung.Veranstaltung.anmeldepflichtW, WrVG.Anmeldung.Veranstaltung.anzeigepflichtW,
    WrVG.Anmeldung.Veranstaltung.anmeldeGrundW, hb, ho, ite_true]
  generalize v.ausnahmeAbs1Abs2 = a
  generalize v.befreit = b
  generalize v.strassenkunst = s
  generalize v.schwelleAbs1 = g
  generalize v.festerFallAbs2 = f
  generalize Grundlagen.Wertung.Wertung.oder v.musikRaumBelaestigung (Grundlagen.Wertung.Wertung.oder v.schaustellereiAbs2Z5
    (Grundlagen.Wertung.Wertung.oder v.besonderesGefahrenpotenzial v.besondereSachkenntnisse)) = r
  generalize (v.musikImFreienOderZelt && !v.staetteGeeignetFestgestellt) = m
  generalize (v.aufstellungBewilligteMobileAnlage || (v.aufstellungSpielapparate && !v.nurApparateNachAbs6)) = z
  generalize v.einfacherBauImVolksbelustigungsort = e
  generalize Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.ofBool z) e = y
  cases a <;> cases b <;> cases s <;> cases g <;> cases f <;> cases r <;> cases m <;> cases y <;> decide

def noeLage (ausnahme : Wertung) (v : NOeVAG.Anzeige.Veranstaltung) : LageN :=
  { oeffentlich := .ja, ausnahme, land := Wertung.ofBool (decide (NOeVAG.Anzeige.landesregierungZustaendig v)),
    bezirk := Wertung.ofBool (decide (NOeVAG.Anzeige.bezirkZustaendig v)) }

/-- **Satz:** Ohne Ausnahme trifft der Kasten die Stelle, die `zustaendigkeit` nennt. -/
theorem noe_wie_modell (v : NOeVAG.Anzeige.Veranstaltung) :
    auswerten (noeLage .nein v) noeBaum =
      match NOeVAG.Anzeige.zustaendigkeit v with
      | .gemeinde => .nGemeinde | .bezirksverwaltungsbehoerde => .nBezirk | .landesregierung => .nLand := by
  unfold noeLage NOeVAG.Anzeige.zustaendigkeit
  by_cases h1 : NOeVAG.Anzeige.landesregierungZustaendig v <;>
    by_cases h2 : NOeVAG.Anzeige.bezirkZustaendig v <;> simp [h1, h2] <;> decide

/-- **Satz:** Die Fristen in den Kästen sind die des Modells: Gemeinde 4 Wochen, sonst 8. -/
theorem noe_fristen : NOeVAG.Anzeige.anmeldefristTage .gemeinde = 4 * 7 ∧
    NOeVAG.Anzeige.anmeldefristTage .bezirksverwaltungsbehoerde = 8 * 7 ∧
    NOeVAG.Anzeige.anmeldefristTage .landesregierung = 8 * 7 := by decide

def stmkLage (d : StmkVAG.Anzeige.Deckung) (i : Bool) (v : StmkVAG.Anzeige.Veranstaltung) : LageS :=
  { oeffentlich := .ja, ausnahme := .nein,
    staette := Wertung.ofBool (decide (d = .staettenbewilligung)),
    mobil := Wertung.ofBool (decide (d = .mobil) || decide (d = .gasthaus)),
    gross := Wertung.ofBool (decide (StmkVAG.Anzeige.grossveranstaltung v)),
    klein := StmkVAG.Geltung.klein v i }

/-- **Satz:** Ohne Ausnahme und öffentlich trifft der Kasten das Verfahren des Modells; bei offener Gefährdung oder wenn nur
eine der beiden Personenzahlen über 300 liegt, führt er zur Anzeige, bei strittiger Großveranstaltung zum Kasten ‚offen‘. -/
theorem stmk_wie_modell (d : StmkVAG.Anzeige.Deckung) (i : Bool) (v : StmkVAG.Anzeige.Veranstaltung) :
    auswerten (stmkLage d i v) stmkBaum =
      match StmkVAG.Anzeige.verfahrenMitDeckung d i v with
      | .melden => .sMelden | .bewilligen => .sAntrag | .anzeigen => .sAnzeigen
      | .offen => if d = .keine then .sAnzeigen else .sStrittig := by
  have hz : StmkVAG.Anzeige.grossveranstaltung
      (if i then { v with beginnStunde := 8, endeStunde := 23 } else v) ↔ StmkVAG.Anzeige.grossveranstaltung v := by
    cases i <;> exact Iff.rfl
  have hw : (if i then { v with beginnStunde := 8, endeStunde := 23 } else v).gefaehrdung = v.gefaehrdung := by
    cases i <;> rfl
  unfold stmkLage StmkVAG.Anzeige.verfahrenMitDeckung StmkVAG.Geltung.klein StmkVAG.Anzeige.verfahren
  by_cases h1 : StmkVAG.Anzeige.grossveranstaltung v <;>
    by_cases h2 : StmkVAG.Anzeige.kleinTatsachen (if i then { v with beginnStunde := 8, endeStunde := 23 } else v) <;>
    by_cases h3 : StmkVAG.Anzeige.kleinTatsachenEineZahl (if i then { v with beginnStunde := 8, endeStunde := 23 } else v) <;>
    cases d <;> simp [h1, h2, h3, hz, hw] <;> cases v.gefaehrdung <;> decide

/-- **Satz:** Melden 2 Wochen, Anzeigen 6 Wochen vorher. -/
theorem stmk_fristen : StmkVAG.Anzeige.frist .melden = some (2 * 7) ∧ StmkVAG.Anzeige.frist .anzeigen = some (6 * 7) := by decide

/-- **Satz:** Die Antragsfristen in den Kästen sind die des Modells (2 Monate, 1 Monat, 14 Tage), die Versagungsfristen
6 Wochen, 3 Wochen, 10 Tage. -/
theorem kaernten_fristen :
    KtnVAG.Anzeige.antragsfrist .abc = .monate 2 ∧ KtnVAG.Anzeige.antragsfrist .defgh = .monate 1 ∧
    KtnVAG.Anzeige.antragsfrist .ij = .tage 14 ∧ KtnVAG.Anzeige.versagungsfrist .abc = .wochen 6 ∧
    KtnVAG.Anzeige.versagungsfrist .defgh = .wochen 3 ∧ KtnVAG.Anzeige.versagungsfrist .ij = .tage 10 := by decide

def sbgLage (tag : Datum) (umher technik : Bool) (gefahr : Wertung) (a : SbgVAG.Anmeldung.Ausnahme) (teilnehmer : Nat) : LageG :=
  { oeffentlich := .ja, ausnahme := .nein, umher := (SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr).getD .offen,
    frei := (SbgVAG.Anmeldung.ausgenommen tag a).getD .offen,
    gross := Wertung.ofBool ((SbgVAG.Anmeldung.istGrossveranstaltung tag teilnehmer).getD true) }

/-- **Satz:** Ohne Ausnahme: ‚Bewilligung‘ verneint das Modell die Bewilligungspflicht nicht; die Kästen ‚keine Anmeldung‘,
‚Bezirksbehörde‘ und ‚Bürgermeister‘ stehen nur, wenn es sie verneint; ‚keine Anmeldung‘ nur, wenn es die Ausnahme bejaht. -/
theorem salzburg_wie_modell (tag : Datum) (umher technik : Bool) (gefahr : Wertung) (a : SbgVAG.Anmeldung.Ausnahme) (n : Nat)
    (hb : SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr ≠ none)
    (hf : SbgVAG.Anmeldung.ausgenommen tag a ≠ none) (hg : SbgVAG.Anmeldung.istGrossveranstaltung tag n ≠ none) :
    (auswerten (sbgLage tag umher technik gefahr a n) sbgBaum = .gBewilligung →
      SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr ≠ some .nein) ∧
    (auswerten (sbgLage tag umher technik gefahr a n) sbgBaum = .gKeine →
      SbgVAG.Anmeldung.ausgenommen tag a = some .ja ∧
        SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr = some .nein) ∧
    (auswerten (sbgLage tag umher technik gefahr a n) sbgBaum = .gGross →
      SbgVAG.Anmeldung.istGrossveranstaltung tag n ≠ some false ∧
        SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr = some .nein) ∧
    (auswerten (sbgLage tag umher technik gefahr a n) sbgBaum = .gBuerger →
      SbgVAG.Anmeldung.istGrossveranstaltung tag n = some false ∧
        SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr = some .nein) := by
  unfold sbgLage
  revert hb hf hg
  generalize SbgVAG.Bewilligung.bewilligungspflichtig tag umher technik gefahr = b
  generalize SbgVAG.Anmeldung.ausgenommen tag a = f
  generalize SbgVAG.Anmeldung.istGrossveranstaltung tag n = g
  rcases b with _ | b <;> rcases f with _ | f <;> rcases g with _ | g <;> intro hb hf hg <;>
    first
      | exact absurd rfl hb
      | exact absurd rfl hf
      | exact absurd rfl hg
      | (cases b <;> cases f <;> cases g <;> decide)

def tirLage (tag : Datum) (v : TirVAG.Anmeldung.Veranstaltung) : LageT :=
  { oeffentlich := .ja, ausnahme := .nein, frei := Wertung.nicht ((TirVAG.Anmeldung.anmeldepflichtig tag v).getD .offen),
    strasse := Wertung.ofBool v.strassenmusik, viele := Wertung.ofBool (decide (1000 < v.gleichzeitig)) }

/-- **Satz:** Ohne Ausnahme: ‚keine Anmeldung‘ nur, wenn das Modell die Anmeldepflicht verneint; die Fristkästen treffen
`fristTage`, bei Straßenmusik mit mehr als 1 000 Personen die längere der beiden Fristen. -/
theorem tirol_wie_modell (tag : Datum) (v : TirVAG.Anmeldung.Veranstaltung)
    (hd : TirVAG.Anmeldung.anmeldepflichtig tag v ≠ none) :
    (auswerten (tirLage tag v) tirBaum = .tKeine → TirVAG.Anmeldung.anmeldepflichtig tag v = some .nein) ∧
    (auswerten (tirLage tag v) tirBaum = .tSechs → 6 * 7 ∈ TirVAG.Anmeldung.fristTage v) ∧
    (auswerten (tirLage tag v) tirBaum = .tWoche → TirVAG.Anmeldung.fristTage v = [7]) ∧
    (auswerten (tirLage tag v) tirBaum = .tVier → TirVAG.Anmeldung.fristTage v = [4 * 7]) := by
  unfold tirLage TirVAG.Anmeldung.fristTage
  revert hd
  generalize TirVAG.Anmeldung.anmeldepflichtig tag v = p
  intro hd
  rcases p with _ | p
  · exact absurd rfl hd
  cases v.strassenmusik <;> by_cases hm : 1000 < v.gleichzeitig <;> simp only [hm, ite_true, ite_false, decide_true, decide_false] <;>
    cases p <;> decide

def vbgLage (tag : Datum) (v : VbgVAG.Bewilligung.Vorhaben) (fremd : Bool) : LageV :=
  { oeffentlich := .ja, ausnahme := .nein, bewilligung := (VbgVAG.Bewilligung.bewilligungspflichtig tag v).getD .offen, fremd := Wertung.ofBool fremd }

/-- **Satz:** Ohne Ausnahme steht ‚keine Anmeldung und keine Bewilligung‘ genau dann, wenn das Modell die Bewilligungspflicht
verneint. -/
theorem vorarlberg_wie_modell (tag : Datum) (v : VbgVAG.Bewilligung.Vorhaben) (fremd : Bool) :
    auswerten (vbgLage tag v fremd) vbgBaum = .vKeine ↔ VbgVAG.Bewilligung.bewilligungspflichtig tag v = some .nein := by
  unfold vbgLage
  generalize VbgVAG.Bewilligung.bewilligungspflichtig tag v = p
  rcases p with _ | p <;> (try cases p) <;> cases fremd <;> decide

/-- **Satz:** Jedes Länderbild führt bei ‚nicht öffentlich‘ in den Kasten ‚Gesetz gilt nicht‘, und nur dann: Bei ‚ja‘ und ‚unklar‘
geht es weiter. -/
theorem nicht_oeffentlich_genau (w : LageW) (n : LageN) (s : LageS) (k : LageK) (g : LageG) (t : LageT) (v : LageV) :
    (auswerten w wienBaum = .wNicht ↔ w.oeffentlich = .nein) ∧ (auswerten n noeBaum = .nNicht ↔ n.oeffentlich = .nein) ∧
    (auswerten s stmkBaum = .sNicht ↔ s.oeffentlich = .nein) ∧ (auswerten k ktnBaum = .kNicht ↔ k.oeffentlich = .nein) ∧
    (auswerten g sbgBaum = .gNicht ↔ g.oeffentlich = .nein) ∧ (auswerten t tirBaum = .tNicht ↔ t.oeffentlich = .nein) ∧
    (auswerten v vbgBaum = .vNicht ↔ v.oeffentlich = .nein) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨o, a, b, c, d⟩ := w; cases o <;> cases a <;> cases b <;> cases c <;> cases d <;> decide
  · obtain ⟨o, a, b, c⟩ := n; cases o <;> cases a <;> cases b <;> cases c <;> decide
  · obtain ⟨o, a, b, c, d, e⟩ := s; cases o <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide
  · obtain ⟨o, a, b, c, d⟩ := k; cases o <;> cases a <;> cases b <;> cases c <;> cases d <;> decide
  · obtain ⟨o, a, b, c, d⟩ := g; cases o <;> cases a <;> cases b <;> cases c <;> cases d <;> decide
  · obtain ⟨o, a, b, c, d⟩ := t; cases o <;> cases a <;> cases b <;> cases c <;> cases d <;> decide
  · obtain ⟨o, a, b, c⟩ := v; cases o <;> cases a <;> cases b <;> cases c <;> decide

/-- **Satz:** Wiener Modell: Das Bild sagt ‚nicht öffentlich‘ genau dann, wenn das Modell die Öffentlichkeit verneint. -/
theorem wien_oeffentlich (v : WrVG.Anmeldung.Veranstaltung) :
    auswerten (wienLage v) wienBaum = .wNicht ↔ v.oeffentlich = false := by
  rw [(nicht_oeffentlich_genau (wienLage v) ⟨.ja, .nein, .nein, .nein⟩ (stmkLage .keine false ⟨1, 1, 9, 10, 1, .nein⟩)
    ⟨.ja, .nein, .nein, .nein, .nein⟩ ⟨.ja, .nein, .nein, .nein, .nein⟩ ⟨.ja, .nein, .nein, .nein, .nein⟩ ⟨.ja, .nein, .nein, .nein⟩).1]
  simp only [wienLage]
  cases v.oeffentlich <;> decide

/-! ## Struktur der Bilder -/

theorem veranstaltung_anfang :
    alleBaeume.map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["priv"], ["wp"], ["np"], ["sp"], ["kp"], ["gp"], ["tp"], ["vp"]] := by
  decide +kernel

theorem veranstaltung_verlinkt : alleBaeume.all alleKnotenVerlinkt = true := by decide +kernel

theorem veranstaltung_wohlgeformt : diagramm.Wohlgeformt ∧ wienDiagramm.Wohlgeformt ∧ noeDiagramm.Wohlgeformt ∧
    stmkDiagramm.Wohlgeformt ∧ ktnDiagramm.Wohlgeformt ∧ sbgDiagramm.Wohlgeformt ∧ tirDiagramm.Wohlgeformt ∧
    vbgDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Veranstaltung.Diagramm

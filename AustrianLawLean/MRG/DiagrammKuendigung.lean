import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Kuendigung
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.TeilkuendigungRaeumung
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.ZPO.Aufkuendigung560

/-!
# Entscheidungsbaum ‚Der Vermieter kündigt: Muss ich raus?‘

Fünf Bilder: (1) was gekommen ist und was sofort zu tun ist (§ 33 Abs 1 MRG, `NOR40105103`; §§ 562, 567 ZPO, `NOR12039902`, `NOR40105065`);
(2) ob der Kündigungsgrund trägt und (3) der Eigenbedarf (§ 30 MRG, `NOR40026135`); (4) Nachzahlen beim Mietrückstand (§ 33 Abs 2 und 3 MRG, `NOR40105103`);
(5) Zeit zum Ausziehen (§§ 34, 35 MRG, `NOR40008330`, `NOR12032525`). Stand 29. Dezember 2026.
Die Weichen kommen aus `MRG.Anwendungsbereich`, `MRG.Kuendigung`, `ZPO.Aufkuendigung560`, `MRG.TeilkuendigungRaeumung` und `MRG.Verfahren`;
die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Ein Brief des Vermieters ist keine Kündigung, wenn das Mietrechtsgesetz für Kündigungen gilt; in der Ausnahme kann er wirken (`kuendigung_form_wie_modell`).
* **Befund:** Die Frist für Einwendungen endet vier Wochen nach der Zustellung, am Wochenende oder Feiertag am nächsten Werktag (`kuendigung_einwendungsfrist`).
* **Befund:** Die Zahlung des Rückstands rettet nur mit Einwendungen (bei der Kündigung), rechtzeitig, vollständig und ohne grobes Verschulden (`nachzahlen_wie_modell`).

## Spannungen

* **Zehnjahressperre.** Der OGH wendet die Sperre des § 30 Abs 3 Satz 2 nicht an, wenn schon der Rechtsvorgänger wegen desselben Eigenbedarfs hätte kündigen können (RS0118679; 8 Ob 75/20t, im Volltext
  gelesen). Der Kasten beginnt deshalb mit ‚Offen‘ und nennt die Ausnahme; 8 Ob 75/20t wendet die Sperre auch auf eine Eigentumswohnung an.

## Zweifel

* Ob der Aufschub nach § 35 MRG auch nach einem Räumungsurteil ohne Kündigung (§ 1118 ABGB) zusteht, sagt der Wortlaut nicht (‚dem rechtskräftig gekündigt worden ist‘). Der Baum sagt ‚offen‘.

## Nicht modelliert

* Die Kündigungsgründe Z 2, 7, 10 bis 16 im Einzelnen, die Kündigung des Mieters, der Tod des Mieters (§ 14 MRG), die Untermiete, Geschäftsräume im Besonderen, Pacht.
* Ob eine Befristung wirksam ist (eigener Baum), der Zahlungsbefehl über Mietzins, das Verfahren vor Gericht, Kosten, Exekution im Einzelnen.
* Die Zusatzgründe für gemeinnützige Bauvereinigungen (§ 20 Abs 2 WGG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kündigung durch den Vermieter als Entscheidungsbaum (§§ 30, 33 bis 35 MRG; §§ 562 bis 567 ZPO) | `kuendigung_form_wie_modell`, `eigenbedarf_wie_modell`, `nachzahlen_wie_modell`, `raeumungszeit_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammKuendigung

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkGeltung : String := docs `AustrianLawLean.MRG.Anwendungsbereich `AustrianLawLean.MRG.Anwendungsbereich.gilt
def linkKuend (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Kuendigung (`AustrianLawLean.MRG.Kuendigung ++ n)
def linkZpo (n : Lean.Name) : String := docs `AustrianLawLean.ZPO.Aufkuendigung560 (`AustrianLawLean.ZPO.Aufkuendigung560 ++ n)
def linkRaeum : String := docs `AustrianLawLean.MRG.TeilkuendigungRaeumung `AustrianLawLean.MRG.TeilkuendigungRaeumung.raeumungsfristVerlaengerbar
def linkAufschub : String := docs `AustrianLawLean.MRG.Verfahren `AustrianLawLean.MRG.Verfahren.aufschubZulaessig

/-- Eine Frage, bei der nur ein klares Ja den linken Weg nimmt; ‚nein‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def nurJa {L B : Type} (id text : String) (wert : L → Bool) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nweiß nicht", wert := fun l => if wert l then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Eine Frage, bei der nur ein sicheres Nein den linken Weg nimmt; ‚ja‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Die Geltungsfragen, in jedem Bild gleich und in derselben Reihenfolge -/

/-- Zuerst: gemeinnützig? (§ 20 Abs 1 Z 1 lit b WGG geht der Ausnahme vor.) -/
def gbvText : String := "Genossenschafts- oder\ngemeinnützige Wohnung? (Dann\ngilt der Kündigungsschutz auch\nim kleinen Haus.)"

/-- Danach: die Ausnahmen des § 1 Abs 2 MRG; betreutes Wohnen und die Zwei-Wohnungs-Ausnahme erst für Verträge ab 2002 (§ 49d Abs 2). -/
def ausnahmeText : String := "Ausnahme vom Mietrecht?\n(Dienst-, Hotel-, Heim-,\nErholungs-Zweitwohnung,\nberufliche Zweitwohnung bis\n6 Monate laut Vertrag; ab\n2002 auch sozialpädagogisch\nbetreutes Wohnen oder Haus\nmit höchstens 2 Wohnungen\noder Lokalen; spätere\nDachausbauten zählen nicht)"

/-- Gemeinnützig → `schutz`; sonst die Ausnahmen: sicher keine → `schutz`, sonst `ausn`. -/
def geltungsFragen {L B : Type} (gbv ausnahme : L → Wertung) (schutz ausn : Baum L B) : Baum L B :=
  nurJa "gbv" gbvText (fun l => gbv l = .ja) "NOR40244831" linkGeltung schutz
    (sicherNein "ausnahme" ausnahmeText ausnahme "NOR40105099" linkGeltung schutz ausn)

/-! ## Erstes Bild: Was ist gekommen? -/

/-- Was der Mieter bekommen hat. -/
inductive Post where
  | aufkuendigung
  | klage
  | brief
  | titel
  | unklar
  deriving DecidableEq, Repr

/-- Lage zum ersten Bild; alles darf unbekannt sein. -/
structure LageS where
  post : Post
  /-- Sind seit der Zustellung schon vier Wochen vorbei? -/
  vorbei : Wertung
  /-- Gilt für die Wohnung eine Ausnahme vom Mietrechtsgesetz (§ 1 Abs 2 MRG)? -/
  ausnahme : Wertung
  /-- Genossenschafts- oder gemeinnützige Wohnung? -/
  gbv : Wertung := .offen

inductive BlattS where
  | einwenden
  | versaeumt
  | klage
  | brief
  | briefOffen
  | titel
  | nachfragen
  deriving DecidableEq, Repr

def startBaum : Baum LageS BlattS :=
  nurJa "urt-f" "Haben Sie schon ein Urteil\noder einen Räumungstermin?" (fun l => l.post = .titel) "NOR12032525" linkAufschub (.blatt .titel)
    (nurJa "auf" "Kommt vom Gericht eine\nAufkündigung oder ein\nÜbergabsauftrag?" (fun l => l.post = .aufkuendigung) "NOR40105103" (linkKuend `formWirksam)
      (nurJa "vorbei" "Ist die Frist sicher vorbei?\n(Vier Wochen ab Zustellung;\nendet sie an Wochenende oder\nFeiertag, noch am nächsten\nWerktag. Gelber Zettel: ab\nAbholbeginn, nach Reise oft\nspäter.)" (fun l => l.vorbei = .ja) "NOR12039902" (linkZpo `einwendungsfristEnde562)
        (.blatt .versaeumt) (.blatt .einwenden))
      (nurJa "kl" "Kommt vom Gericht eine Klage\nauf Räumung?" (fun l => l.post = .klage) "NOR40105103" (linkKuend `nachzahlungRettet) (.blatt .klage)
        (nurJa "br" "Haben Sie nur einen Brief,\neine E-Mail oder ein Gespräch?" (fun l => l.post = .brief) "NOR40105103" (linkKuend `formWirksam)
          (geltungsFragen LageS.gbv LageS.ausnahme (.blatt .brief) (.blatt .briefOffen))
          (.blatt .nachfragen))))

def BlattS.kasten : BlattS → Kasten
  | .einwenden => ⟨"einwenden", "Handeln Sie jetzt:\nEinwendungen beim Gericht, das\nim Schreiben steht, binnen\nvier Wochen ab Zustellung,\nschriftlich oder dort zu\nProtokoll. Sonst müssen Sie\nräumen. Zur Ladung danach\nunbedingt hingehen. Weiter:\nBild 2.", .ende, "NOR12039902", linkZpo `einwendungsfristEnde562⟩
  | .versaeumt => ⟨"versaeumt", "Offen: War die Zustellung\nfehlerhaft oder waren Sie\nverreist, läuft die Frist\nvielleicht noch: sofort\nEinwendungen UND\nWiedereinsetzung beantragen\n(14 Tage ab Ende des\nHindernisses). Heute zum\nGericht. Sonst Bild 5.", .ende, "NOR40105103", linkZpo `einwendungsfristEnde562⟩
  | .klage => ⟨"klage", "Gehen Sie unbedingt zum\nGerichtstermin. Ein Brief\nersetzt das nicht. Sonst\nVersäumungsurteil. Steht im\nSchreiben eine Frist, halten\nSie auch die ein.\nMietrückstand: alles zahlen\n(Bild 4). Ein Anwalt ist am\nBezirksgericht nicht Pflicht.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .brief => ⟨"brief", "Das ist keine Kündigung: Ihr\nVermieter kann nur über das\nGericht kündigen. Nichts\nunterschreiben, keine\nSchlüssel zurückgeben. Miete\nweiterzahlen. Eine wirksame\nBefristung endet von selbst.\nSteht „sofortige Auflösung“\ndarin: gleich beraten lassen.", .ende, "NOR40105103", linkKuend `formWirksam⟩
  | .briefOffen => ⟨"brief-offen", "Offen: Außerhalb des\nMietrechtsgesetzes kann ein\nBrief wirken, auch ohne Grund.\nLassen Sie Brief und Vertrag\nsofort prüfen. Nichts\nunterschreiben, keine\nSchlüssel zurückgeben.", .ende, "NOR40105099", linkGeltung⟩
  | .titel => ⟨"titel", "Offen: Gehen Sie heute zum\nBezirksgericht. Gegen ein\nUrteil gibt es nur kurze\nFristen. Zum Aufschub siehe\nBild 5. Nichts unterschreiben.", .ende, "NOR12032525", linkAufschub⟩
  | .nachfragen => ⟨"s-nachfragen", "Offen: Schauen Sie auf den\nAbsender. Kommt es vom\nGericht, läuft eine Frist,\nmeist vier Wochen oder kürzer.\nBringen Sie es heute zum\nGericht oder zur Mietberatung.", .ende, "NOR12039902", linkZpo `einwendungsfristEnde562⟩

/-! ## Zweites Bild: Trägt der Grund? -/

/-- Welchen Grund die Kündigung nennt. -/
inductive Grundart where
  | rueckstand
  | eigenbedarf
  | verhalten
  | nutzung
  | sonst
  | keiner
  deriving DecidableEq, Repr

/-- Für wen der Bedarf besteht. -/
inductive Wer where
  | selbstOderKinder
  | eltern
  | andere
  | unklar
  deriving DecidableEq, Repr

/-- Lage zum zweiten Bild; alles darf unbekannt sein. -/
structure LageG where
  ausnahme : Wertung
  grund : Grundart
  /-- Bei Zustellung Miete offen, mindestens acht Tage und länger als üblich, nach Mahnung (Z 1)? -/
  rueckstandGemahnt : Wertung
  /-- Gehört dem Vermieter weniger als die Hälfte? -/
  unterHaelfte : Wertung
  wer : Wer
  ersatz : Wertung
  /-- Durch Kauf oder Schenkung erworben und bis zum Kündigungstermin keine zehn Jahre? -/
  gekauftKurz : Wertung
  /-- Genossenschafts- oder gemeinnützige Wohnung? -/
  gbv : Wertung := .offen
  /-- Waren Sie schon Mieter, als er (oder sein Erblasser) erwarb? (RS0117127) -/
  mieterBeimErwerb : Wertung := .offen
  /-- Ist das Schreiben ein Übergabsauftrag? -/
  uebergabe : Wertung := .offen

inductive BlattG where
  | ausnahme
  | keinGrund
  | uebergabe
  | bedarfBild
  | rueckstand
  | keinRueckstand
  | haelfte
  | eltern
  | sperre
  | bedarfOffen
  | bedarfAndere
  | verhalten
  | nutzung
  | sonst
  deriving DecidableEq, Repr

def bedarfBaum : Baum LageG BlattG :=
  let gekauft : Baum LageG BlattG :=
    sicherNein "gekauft" "Gekauft oder geschenkt\nbekommen (auch so geerbt), und\nbis zum Kündigungstermin\nweniger als zehn Jahre?" LageG.gekauftKurz "NOR40026135" (linkKuend `zehnJahreErfuellt)
      (.blatt .bedarfOffen)
      (sicherNein "mieter" "Waren Sie schon Mieter, als er\n(oder der Erblasser) erworben\nhat?" LageG.mieterBeimErwerb "NOR40026135" (linkKuend `zehnJahreErfuellt) (.blatt .bedarfOffen) (.blatt .sperre))
  let kinder : Baum LageG BlattG :=
    sicherNein "ersatz" "Steht in der Kündigung ein\nErsatzangebot oder ein\nVorbehalt dazu?" LageG.ersatz "NOR40026135" (linkKuend `liegtVor) gekauft (.blatt .bedarfOffen)
  let eltern : Baum LageG BlattG :=
    sicherNein "ersatz-e" "Steht in der Kündigung ein\nErsatzangebot oder ein\nVorbehalt dazu? (Für Eltern\nund Großeltern nötig.)" LageG.ersatz "NOR40026135" (linkKuend `liegtVor) (.blatt .eltern) (.blatt .bedarfOffen)
  nurJa "haelfte" "Ist der Vermieter bloß\nMiteigentümer mit weniger als\nder Hälfte?" (fun l => l.unterHaelfte = .ja) "NOR40026135" (linkKuend `liegtVor) (.blatt .haelfte)
    (nurJa "wer-k" "Braucht der Vermieter sie für\nsich, Kinder oder Enkel?" (fun l => l.wer = .selbstOderKinder) "NOR40026135" (linkKuend `liegtVor) kinder
      (nurJa "wer-e" "Braucht er sie für Eltern oder\nGroßeltern?" (fun l => l.wer = .eltern) "NOR40026135" (linkKuend `liegtVor) eltern
        (nurJa "wer-a" "Ist es jemand anderer, etwa\nGeschwister oder Partner?" (fun l => l.wer = .andere) "NOR40026135" (linkKuend `liegtVor) (.blatt .bedarfAndere) (.blatt .bedarfOffen))))

def grundBaum : Baum LageG BlattG :=
  let mahnung : Baum LageG BlattG :=
    nurJa "mahnung" "Traf bei Zustellung sicher\neines zu: keine Mahnung,\nRückstand unter 8 Tagen, oder\nnicht länger als sonst?" (fun l => l.rueckstandGemahnt = .nein) "NOR40026135" (linkKuend `liegtVor)
      (.blatt .keinRueckstand) (.blatt .rueckstand)
  let weitere : Baum LageG BlattG :=
    nurJa "g-verh" "Geht es um Ihr Verhalten oder\nschlechten Gebrauch der\nWohnung?" (fun l => l.grund = .verhalten) "NOR40026135" (linkKuend `liegtVor) (.blatt .verhalten)
      (nurJa "g-nutz" "Heißt es, Sie benützen die\nWohnung nicht oder haben sie\nweitergegeben?" (fun l => l.grund = .nutzung) "NOR40026135" (linkKuend `liegtVor) (.blatt .nutzung) (.blatt .sonst))
  nurJa "g-ueb" "Ist es ein Übergabsauftrag\n(Vertragsende einer\nBefristung)?" (fun l => l.uebergabe = .ja) "NOR40105065" (linkZpo `einwendungsfristEnde567) (.blatt .uebergabe)
    (geltungsFragen LageG.gbv LageG.ausnahme
      (nurJa "g-keiner" "Nennt die Kündigung gar keinen Grund?" (fun l => l.grund = .keiner) "NOR40105103" (linkKuend `ausgang) (.blatt .keinGrund)
        (nurJa "g-miete" "Geht es um Mietrückstand?" (fun l => l.grund = .rueckstand) "NOR40026135" (linkKuend `liegtVor) mahnung
          (nurJa "g-eigen" "Geht es um Eigenbedarf?" (fun l => l.grund = .eigenbedarf) "NOR40026135" (linkKuend `liegtVor) (.blatt .bedarfBild) weitere)))
      (.blatt .ausnahme))

def BlattG.kasten : BlattG → Kasten
  | .ausnahme => ⟨"g-aus", "Offen: Ohne Mietrechtsgesetz\nbraucht der Vermieter meist\nkeinen Grund. Prüfen Sie\nFrist, Termin und Vertrag und\nerheben Sie Einwendungen.", .ende, "NOR40105099", linkGeltung⟩
  | .uebergabe => ⟨"g-ueb-box", "Offen: Dann geht es um das\nEnde der Befristung, nicht um\nKündigungsgründe: siehe\n„Befristeter Vertrag“. Erheben\nSie trotzdem Einwendungen\nbinnen vier Wochen.", .ende, "NOR40105065", linkZpo `einwendungsfristEnde567⟩
  | .bedarfBild => ⟨"g-bedarfbild", "Weiter im dritten Bild:\nEigenbedarf.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .keinGrund => ⟨"g-kein", "Ohne Grund trägt eine\nAufkündigung nicht (anders\nbeim Übergabsauftrag). Erheben\nSie trotzdem Einwendungen,\nsonst wird sie rechtskräftig.", .ende, "NOR40105103", linkKuend `ausgang⟩
  | .rueckstand => ⟨"g-rueck", "Offen: Mietrückstand ist ein\nGrund. Zahlen kann die\nKündigung noch beseitigen:\nBild 4.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .keinRueckstand => ⟨"g-kein-rueck", "Dann liegt dieser Grund nicht\nvor: bestreiten Sie ihn in den\nEinwendungen. Zahlen Sie\nOffenes trotzdem, und prüfen\nSie jeden weiteren Grund.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .haelfte => ⟨"g-haelfte", "Offen: Ein bloßer\nMiteigentümer braucht meist\ndie Hälfte (auch zusammen).\nWohnungseigentümer der\nWohnung, wer sie allein nutzen\ndarf (etwa Fruchtgenuss,\nBenützungsregelung), kann\nkündigen. Trotzdem\nEinwendungen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .eltern => ⟨"g-eltern", "Offen: Für Eltern oder\nGroßeltern trägt Eigenbedarf\nmeist nur mit Ersatzwohnung,\naußer der Mietvertrag nennt\nden Grund schriftlich.\nTrotzdem Einwendungen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .sperre => ⟨"g-sperre", "Offen: Meist gilt eine Sperre\nvon zehn Jahren. Ausnahme:\nSchon der Vorbesitzer hätte\nwegen desselben Bedarfs\nkündigen können. Nennen Sie\ndie Sperre in den\nEinwendungen.", .ende, "NOR40026135", linkKuend `zehnJahreErfuellt⟩
  | .bedarfOffen => ⟨"g-bedarf", "Offen: Er muss dringenden\nBedarf beweisen, oft auch,\ndass ihn die Absage härter\ntrifft als Sie der Auszug. Das\nGericht wägt ab.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .bedarfAndere => ⟨"g-andere", "Offen: Als Eigenbedarf meist\nnicht genug. Anders, wenn der\nVertrag schriftlich einen\nGrund nennt oder Sie\nUntermieter sind. Trotzdem\nEinwendungen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .verhalten => ⟨"g-verhalten", "Offen: Es zählt nur erheblich\nnachteiliger Gebrauch, nichts\nGeringfügiges. Auch\nMitbewohner zählen, wenn Sie\nnichts dagegen tun, obwohl Sie\nkönnten. Sammeln Sie Belege\nund Zeugen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .nutzung => ⟨"g-nutzung", "Offen: Es zählt, ob Sie oder\nnahe Angehörige dort wirklich\nwohnen. Fort wegen Kur,\nAusbildung oder Beruf schadet\nbeim bloßen Nichtbenützen\nnicht.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .sonst => ⟨"g-sonst", "Offen: Jeder angeführte Grund\nwird einzeln geprüft, neue\ndarf er nicht nachschieben.\nLassen Sie sich beraten.", .ende, "NOR40105103", linkKuend `tragendeGruende⟩

/-! ## Drittes Bild: Nachzahlen -/

/-- Lage zum dritten Bild; alles darf unbekannt sein. -/
structure LageN where
  /-- Läuft schon ein Gerichtsverfahren wegen des Rückstands? -/
  verfahren : Wertung
  /-- Räumungsklage, oder Einwendungen gegen die Kündigung schon erhoben? -/
  einwendungen : Wertung
  /-- Ist die letzte Verhandlung erster Instanz schon geschlossen? -/
  geschlossen : Wertung
  grob : Wertung

inductive BlattN where
  | ohne
  | einwenden
  | zuSpaet
  | grob
  | rettet
  | grobOffen
  deriving DecidableEq, Repr

def zahlBaum : Baum LageN BlattN :=
  let grob : Baum LageN BlattN :=
    .fragen3 "grob" "Waren Sie grob nachlässig?\n(Wenige Tage, kurzer Engpass\noder Irrtum über die Höhe\nsprechen dagegen.)" LageN.grob "NOR40105103" (linkKuend `nachzahlungRettet)
      (.blatt .grob) (.blatt .rettet) (.blatt .grobOffen)
  let zu : Baum LageN BlattN :=
    nurJa "zu" "Ist die letzte Verhandlung in\nerster Instanz schon\ngeschlossen?" (fun l => l.geschlossen = .ja) "NOR40105103" (linkKuend `rechtzeitigEntrichtet) (.blatt .zuSpaet) grob
  let einw : Baum LageN BlattN :=
    nurJa "einw" "Ist es eine Räumungsklage,\noder haben Sie gegen die\nKündigung schon Einwendungen\nerhoben?" (fun l => l.einwendungen = .ja) "NOR40105103" (linkKuend `nachzahlungRettet) zu (.blatt .einwenden)
  nurJa "verf" "Läuft schon ein\nGerichtsverfahren wegen des\nRückstands?" (fun l => l.verfahren = .ja) "NOR40105103" (linkKuend `nachzahlungRettet)
    einw (.blatt .ohne)

def BlattN.kasten : BlattN → Kasten
  | .ohne => ⟨"n-ohne", "Offen: Zahlen Sie den\nRückstand sofort und schreiben\nSie dazu, wofür. Schauen Sie,\nob ein Schreiben vom Gericht\nkam; dann läuft eine Frist.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .einwenden => ⟨"n-einw", "Erst Einwendungen erheben\n(vier Wochen ab Zustellung).\nZahlen allein rettet die\nWohnung nicht. Zahlen Sie\ngleichzeitig alles.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .zuSpaet => ⟨"n-zu", "Offen: Meist hilft Zahlen\njetzt nicht mehr gegen die\nKündigung. Zahlen Sie trotzdem\nund fragen Sie sofort, ob eine\nBerufung hilft.", .ende, "NOR40105103", linkKuend `rechtzeitigEntrichtet⟩
  | .grob => ⟨"n-grob", "Offen: Bei grobem Verschulden\nhilft die Zahlung nicht.\nZahlen Sie trotzdem, und zwar\nalles: ob es grob war,\nentscheidet das Gericht.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .rettet => ⟨"n-rettet", "Zahlen Sie vor Ende der\nVerhandlung alles Offene, auch\nwas inzwischen fällig wurde.\nErklären Sie, warum es zu spät\nwar: Das müssen Sie beweisen.\nIst der Betrag strittig,\nverlangen Sie einen Beschluss.\nOhne grobes Verschulden wird\naufgehoben.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .grobOffen => ⟨"n-offen", "Offen: Zahlen Sie alles so\nbald wie möglich, vor Ende der\nVerhandlung, und erklären Sie\ndem Gericht, warum es zu spät\nwar.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩

/-! ## Viertes Bild: Zeit zum Ausziehen -/

/-- Wie weit das Verfahren ist. -/
inductive Stand where
  | vorUrteil
  | gekuendigt
  | raeumungsurteil
  | selbstGekuendigt
  | unklar
  deriving DecidableEq, Repr

/-- Lage zum vierten Bild; alles darf unbekannt sein. -/
structure LageR where
  ausnahme : Wertung
  stand : Stand
  obdachlos : Wertung
  /-- Genossenschafts- oder gemeinnützige Wohnung? -/
  gbv : Wertung := .offen

inductive BlattR where
  | ausnahme
  | vorUrteil
  | aufschub
  | keinAufschub
  | urteil
  | selbst
  | nachfragen
  deriving DecidableEq, Repr

def zeitBaum : Baum LageR BlattR :=
  let obd : Baum LageR BlattR :=
    nurJa "obd" "Sind Sie sicher, dass Ihnen\nkeine Obdachlosigkeit droht?" (fun l => l.obdachlos = .nein) "NOR12032525" linkAufschub (.blatt .keinAufschub) (.blatt .aufschub)
  geltungsFragen LageR.gbv LageR.ausnahme
    (nurJa "r-selbst-f" "Haben Sie selbst gekündigt?" (fun l => l.stand = .selbstGekuendigt) "NOR40008330" linkRaeum (.blatt .selbst)
      (nurJa "r-vor-f" "Gibt es noch kein Urteil und\nkeine rechtskräftige\nKündigung?" (fun l => l.stand = .vorUrteil) "NOR40008330" linkRaeum (.blatt .vorUrteil)
        (nurJa "r-kuend" "Wurde Ihnen rechtskräftig gekündigt?" (fun l => l.stand = .gekuendigt) "NOR12032525" linkAufschub obd
          (nurJa "r-urt" "Ist es ein Räumungsurteil\nohne Kündigung?" (fun l => l.stand = .raeumungsurteil) "NOR12032525" linkAufschub (.blatt .urteil) (.blatt .nachfragen)))))
    (.blatt .ausnahme)

def BlattR.kasten : BlattR → Kasten
  | .ausnahme => ⟨"r-aus", "Offen: Trifft eine Ausnahme\nsicher zu, gibt es diese\nVerlängerungen nicht. Fragen\nSie sofort beim Bezirksgericht\noder bei der Mietberatung.", .ende, "NOR40105099", linkGeltung⟩
  | .vorUrteil => ⟨"r-vor", "Beantragen Sie noch vor dem\nUrteil eine längere\nRäumungsfrist: höchstens neun\nMonate, mit wichtigen Gründen,\nwenn der Vermieter dadurch\nkeinen unverhältnismäßigen\nNachteil hat.", .ende, "NOR40008330", linkRaeum⟩
  | .aufschub => ⟨"r-aufschub", "Offen: Beantragen Sie beim\nBezirksgericht den Aufschub\nder Räumung. Meist bis drei\nMonate, mehr nur bei\nbesonderen Gründen. Er muss\ndem Vermieter zumutbar sein.\nZahlen Sie für die Wohnung\nweiter.", .ende, "NOR12032525", linkAufschub⟩
  | .keinAufschub => ⟨"r-kein", "Dieser Aufschub setzt drohende\nObdachlosigkeit voraus. Reden\nSie mit dem Vermieter und mit\neiner Delogierungsberatung.", .ende, "NOR12032525", linkAufschub⟩
  | .urteil => ⟨"r-urteil", "Offen: Nach einem\nRäumungsurteil ohne Kündigung\nist dieser Aufschub nicht\nausdrücklich vorgesehen.\nBeantragen Sie ihn trotzdem\nbeim Bezirksgericht und zahlen\nSie für die Wohnung weiter.", .ende, "NOR12032525", linkAufschub⟩
  | .selbst => ⟨"r-selbst", "Diese Verlängerungen gibt es\nnach eigener Kündigung nicht.\nReden Sie mit dem Vermieter.", .ende, "NOR40008330", linkRaeum⟩
  | .nachfragen => ⟨"r-nachfragen", "Offen: Bringen Sie alle\nGerichtsschreiben heute zum\nBezirksgericht oder zur\nMietberatung.", .ende, "NOR12032525", linkAufschub⟩

def startDiagramm : Diagramm :=
  zeichnen "Der Vermieter will Sie los:\nWas ist zu tun? Unsicher?\nHandeln Sie, als ob eine Frist\nschon läuft." BlattS.kasten startBaum

def grundDiagramm : Diagramm :=
  zeichnen "Gerichtliche Kündigung: Trägt\nder Grund? Einwendungen\nerheben Sie in jedem Fall\nbinnen vier Wochen." BlattG.kasten grundBaum

def bedarfDiagramm : Diagramm :=
  zeichnen "Kündigung wegen Eigenbedarfs:\nTrägt er? Einwendungen erheben\nSie in jedem Fall binnen vier\nWochen." BlattG.kasten bedarfBaum

def zahlDiagramm : Diagramm :=
  zeichnen "Mietrückstand: Rettet\nNachzahlen die Wohnung?\nUnsicher? Zahlen Sie alles und\nerheben Sie Einwendungen." BlattN.kasten zahlBaum

def zeitDiagramm : Diagramm :=
  zeichnen "Wie viel Zeit bleibt zum\nAusziehen? Unsicher? Fragen\nSie noch heute." BlattR.kasten zeitBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Antwort ‚Brief‘: Gilt das Mietrechtsgesetz (keine Ausnahme oder gemeinnützige Wohnung), ist der Brief keine Kündigung, weil der Vermieter nur gerichtlich
    kündigen kann; in der Vollausnahme gelten diese Regeln nicht, der Baum sagt dann und bei ‚weiß nicht‘ ‚offen‘. In Voll-, Teilbereich und Wirtschaftspark gelten die
    §§ 29 bis 36. Vor Fristablauf (auch bei ‚weiß nicht‘) führt eine Aufkündigung zu den Einwendungen. -/
theorem kuendigung_form_wie_modell (v g : Wertung) :
    Kuendigung.formWirksam .vermieter .schriftlich = false ∧ Kuendigung.formWirksam .vermieter .muendlich = false ∧ Kuendigung.formWirksam .vermieter .gerichtlich = true ∧
    Anwendungsbereich.gilt .voll .befristungKuendigung29bis36 = some true ∧ Anwendungsbereich.gilt .teil .befristungKuendigung29bis36 = some true ∧
    Anwendungsbereich.gilt .wirtschaftspark .befristungKuendigung29bis36 = some true ∧ Anwendungsbereich.gilt .vollausnahme .befristungKuendigung29bis36 = some false ∧
    auswerten ⟨.brief, v, .nein, g⟩ startBaum = .brief ∧ auswerten ⟨.brief, v, g, .ja⟩ startBaum = .brief ∧
    auswerten ⟨.brief, v, .ja, .nein⟩ startBaum = .briefOffen ∧ auswerten ⟨.brief, v, .offen, .offen⟩ startBaum = .briefOffen ∧
    auswerten ⟨.aufkuendigung, .nein, v, g⟩ startBaum = .einwenden ∧ auswerten ⟨.aufkuendigung, .offen, v, g⟩ startBaum = .einwenden ∧
    auswerten ⟨.aufkuendigung, .ja, v, g⟩ startBaum = .versaeumt := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, rfl, rfl, rfl, rfl, rfl⟩ <;> cases g <;> rfl

/-- **Satz:** Vier Wochen ab Zustellung (§ 562 ZPO, ab der Zustellung am Montag, 2. März 2026, bis Montag, 30. März); fällt der letzte Tag auf den Karsamstag, endet die Frist am Dienstag nach Ostern. -/
theorem kuendigung_einwendungsfrist :
    ZPO.Aufkuendigung560.einwendungsfristEnde562 Grundlagen.Fristende.kalender2026 (⟨2026, 3, 2⟩ : Datum).toTag = (⟨2026, 3, 30⟩ : Datum).toTag ∧
    ZPO.Aufkuendigung560.einwendungsfristEnde562 Grundlagen.Fristende.kalender2026 (⟨2026, 3, 7⟩ : Datum).toTag = (⟨2026, 4, 7⟩ : Datum).toTag := by
  decide +kernel

/-- Die Angaben zum Eigenbedarf als Modellfall, im ungünstigsten Fall für den Mieter (dringender Bedarf, größerer Nachteil beim Vermieter). `mindestensHaelfte` steht für die Berechtigung
nach § 30 Abs 3 Satz 3 (auch Wohnungseigentum oder Nutzungsrecht). -/
def modellBedarf (l : LageG) (mindestensHaelfte : Bool) : Kuendigung.Eigenbedarf :=
  { person := match l.wer with | .selbstOderKinder => .verwandteAbsteigend | .eltern => .verwandteAufsteigend | .andere => .andere | .unklar => .vermieterSelbst
    dringend := .ja
    unverhaeltnismaessigGroessererNachteil := .ja
    ersatzWirdBeschafft := decide (l.ersatz ≠ .nein)
    jahreSeitErwerbUnterLebenden := if l.gekauftKurz ≠ .nein ∧ l.mieterBeimErwerb ≠ .nein then some 9 else none
    mindestensHaelfteEigentum := mindestensHaelfte }

/-- Sagt der Kasten, dass Eigenbedarf nach Z 8 und Z 9 (meist) nicht trägt? -/
def traegtNicht : BlattG → Bool
  | .eltern | .sperre | .bedarfAndere => true
  | _ => false

/-- **Satz:** Für jede Antwort, mit bekannter Person und ohne bloße Minderheitsbeteiligung: Der Baum sagt beim Eigenbedarf genau dann, dass er (meist) nicht trägt, wenn weder Z 8 noch Z 9 im Modell
    vorliegen, auch wenn dringender Bedarf und größerer Nachteil beim Vermieter unterstellt werden. Bei bloßer Minderheitsbeteiligung sagt der Baum ‚offen‘ und nennt die Ausnahmen; ohne solche
    Ausnahme liegen Z 8 und Z 9 nach dem Modell nicht vor. -/
theorem eigenbedarf_wie_modell (ersatz gekauft mieter haelfte : Wertung) (wer : Wer) (hw : wer ≠ .unklar) :
    let l : LageG := ⟨.nein, .eigenbedarf, .offen, haelfte, wer, ersatz, gekauft, .nein, mieter, .nein⟩
    (haelfte ≠ .ja → (traegtNicht (auswerten l bedarfBaum) = true ↔
      Kuendigung.liegtVor { eigenbedarf := modellBedarf l true } .z8 = .nein ∧ Kuendigung.liegtVor { eigenbedarf := modellBedarf l true } .z9 = .nein)) ∧
    (haelfte = .ja → auswerten l bedarfBaum = .haelfte ∧
      Kuendigung.liegtVor { eigenbedarf := modellBedarf l false } .z8 = .nein ∧ Kuendigung.liegtVor { eigenbedarf := modellBedarf l false } .z9 = .nein) := by
  cases wer <;> first | exact absurd rfl hw | (cases ersatz <;> cases gekauft <;> cases mieter <;> cases haelfte <;> decide)

/-- **Satz:** ‚Dieser Grund liegt nicht vor‘ steht genau dann, wenn Z 1 nach dem Modell fehlt (Mahnung, mindestens acht Tage, länger als üblich). -/
theorem rueckstand_wie_modell (mahnung : Bool) (tage ueblich : Nat) (l : LageG)
    (h : l = ⟨.nein, .rueckstand, .ofBool (mahnung && decide (8 ≤ tage) && decide (ueblich < tage)), .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩) :
    auswerten l grundBaum = .keinRueckstand ↔
      Kuendigung.liegtVor { mahnungNachFaelligkeit := mahnung, rueckstandTage := tage, ueblicheFristTage := ueblich } .z1 = .nein := by
  subst h
  have e : ∀ b : Bool, auswerten (⟨.nein, .rueckstand, .ofBool b, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩ : LageG) grundBaum = .keinRueckstand ↔ Wertung.ofBool b = .nein := by
    intro b; cases b <;> decide
  exact e _

/-- **Satz:** Eine Kündigung ohne angeführten Grund ist nach dem Modell in keiner Lage begründet. -/
theorem ohne_grund_nicht_begruendet (l : Kuendigung.Lage) (grob : Wertung) (z : Bool) :
    Kuendigung.ausgang l [] grob z = .nichtBegruendet ∧
    auswerten (⟨.nein, .keiner, .offen, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩ : LageG) grundBaum = .keinGrund := by
  refine ⟨?_, rfl⟩
  simp [Kuendigung.ausgang, Kuendigung.andererAngefuehrterGrund]

/-- **Satz:** Nachzahlen: Läuft ein Verfahren und zahlt man jetzt alles, sagt der Baum genau dann, dass die Zahlung rettet, wenn `nachzahlungRettet` das bejaht (nach Schluss der Verhandlung nie; ein
    ungeklärtes ‚geschlossen‘ zählt als noch offen, weil man dann jedenfalls zahlen soll). Grobes Verschulden und Schluss der Verhandlung haben eigene Kästen. -/
theorem nachzahlen_wie_modell (einw zu grob : Wertung) :
    let entrichtet : Wertung := if zu = .ja then .nein else .ja
    (auswerten ⟨.ja, einw, zu, grob⟩ zahlBaum = .rettet ↔
      Kuendigung.nachzahlungRettet .kuendigungZ1 (decide (einw = .ja)) entrichtet grob = .ja) ∧
    (einw = .ja → zu = .nein → grob = .ja → auswerten ⟨.ja, einw, zu, grob⟩ zahlBaum = .grob) ∧
    (einw = .ja → zu = .ja → auswerten ⟨.ja, einw, zu, grob⟩ zahlBaum = .zuSpaet) := by
  cases einw <;> cases zu <;> cases grob <;> decide

/-- **Satz:** Die Zahlen und Ausschlüsse in Bild 4: Verlängerung im Urteil höchstens neun Monate und nicht nach eigener Kündigung; Aufschub nur bei Obdachlosigkeit, meist bis drei Monate, weitere höchstens zweimal. -/
theorem raeumungszeit_wie_modell (z : Wertung) :
    TeilkuendigungRaeumung.raeumungsfristVerlaengerbar 9 false .ja .nein = .ja ∧ TeilkuendigungRaeumung.raeumungsfristVerlaengerbar 10 false .ja .nein = .nein ∧
    TeilkuendigungRaeumung.raeumungsfristVerlaengerbar 9 true .ja .nein = .nein ∧ Verfahren.aufschubZulaessig .nein z = .nein ∧
    Verfahren.regelAufschubEingehalten 3 = true ∧ Verfahren.regelAufschubEingehalten 4 = false ∧
    Verfahren.weitererAufschub 2 3 .ja = .nein ∧
    auswerten ⟨.nein, .gekuendigt, .nein, .nein⟩ zeitBaum = .keinAufschub ∧ auswerten ⟨.nein, .gekuendigt, .ja, .nein⟩ zeitBaum = .aufschub ∧
    auswerten ⟨.ja, .gekuendigt, .ja, .nein⟩ zeitBaum = .ausnahme := by
  refine ⟨by decide, by decide, by decide, by cases z <;> rfl, by decide, by decide, by decide, rfl, rfl, rfl⟩

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

/-- **Satz:** Jedes Ergebnis der Bilder ist erreichbar. -/
theorem kuendigung_jedes_blatt :
    [(⟨.aufkuendigung, .nein, .nein, .nein⟩ : LageS), ⟨.aufkuendigung, .ja, .nein, .nein⟩, ⟨.klage, .nein, .nein, .nein⟩, ⟨.brief, .nein, .nein, .nein⟩, ⟨.brief, .nein, .ja, .nein⟩,
      ⟨.titel, .nein, .nein, .nein⟩, ⟨.unklar, .nein, .nein, .nein⟩].map (auswerten · startBaum) = [.einwenden, .versaeumt, .klage, .brief, .briefOffen, .titel, .nachfragen] ∧
    [(⟨.ja, .keiner, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩ : LageG), ⟨.nein, .keiner, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .ja⟩,
      ⟨.nein, .keiner, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .rueckstand, .ja, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .rueckstand, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .eigenbedarf, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .verhalten, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nutzung, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .sonst, .nein, .nein, .unklar, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · grundBaum) =
      [.ausnahme, .uebergabe, .keinGrund, .rueckstand, .keinRueckstand, .bedarfBild, .verhalten, .nutzung, .sonst] ∧
    [(⟨.nein, .eigenbedarf, .nein, .ja, .unklar, .nein, .nein, .nein, .nein, .nein⟩ : LageG), ⟨.nein, .eigenbedarf, .nein, .nein, .eltern, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .eigenbedarf, .nein, .nein, .selbstOderKinder, .nein, .ja, .nein, .ja, .nein⟩, ⟨.nein, .eigenbedarf, .nein, .nein, .selbstOderKinder, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .eigenbedarf, .nein, .nein, .andere, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · bedarfBaum) = [.haelfte, .eltern, .sperre, .bedarfOffen, .bedarfAndere] ∧
    [(⟨.nein, .nein, .nein, .nein⟩ : LageN), ⟨.ja, .nein, .nein, .nein⟩, ⟨.ja, .ja, .ja, .nein⟩, ⟨.ja, .ja, .nein, .ja⟩, ⟨.ja, .ja, .nein, .nein⟩,
      ⟨.ja, .ja, .nein, .offen⟩].map (auswerten · zahlBaum) = [.ohne, .einwenden, .zuSpaet, .grob, .rettet, .grobOffen] ∧
    [(⟨.ja, .unklar, .nein, .nein⟩ : LageR), ⟨.nein, .vorUrteil, .nein, .nein⟩, ⟨.nein, .gekuendigt, .ja, .nein⟩, ⟨.nein, .gekuendigt, .nein, .nein⟩, ⟨.nein, .raeumungsurteil, .nein, .nein⟩,
      ⟨.nein, .selbstGekuendigt, .nein, .nein⟩, ⟨.nein, .unklar, .nein, .nein⟩].map (auswerten · zeitBaum) = [.ausnahme, .vorUrteil, .aufschub, .keinAufschub, .urteil, .selbst, .nachfragen] := by
  decide +kernel

theorem kuendigung_anfang :
    (startDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["urt-f"] ∧
    (grundDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["g-ueb"] ∧
    (bedarfDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["haelfte"] ∧
    (zahlDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verf"] ∧
    (zeitDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gbv"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in seinem Bild. -/
theorem kuendigung_offen_sichtbar :
    offeneGezeichnet BlattS.kasten [startBaum] = true ∧ offeneGezeichnet BlattG.kasten [grundBaum] = true ∧ offeneGezeichnet BlattG.kasten [bedarfBaum] = true ∧ offeneGezeichnet BlattN.kasten [zahlBaum] = true ∧
    offeneGezeichnet BlattR.kasten [zeitBaum] = true := by decide +kernel

theorem kuendigung_verlinkt :
    alleKnotenVerlinkt startDiagramm = true ∧ alleKnotenVerlinkt grundDiagramm = true ∧ alleKnotenVerlinkt bedarfDiagramm = true ∧ alleKnotenVerlinkt zahlDiagramm = true ∧ alleKnotenVerlinkt zeitDiagramm = true := by
  decide +kernel

theorem kuendigung_wohlgeformt : startDiagramm.Wohlgeformt ∧ grundDiagramm.Wohlgeformt ∧ bedarfDiagramm.Wohlgeformt ∧ zahlDiagramm.Wohlgeformt ∧ zeitDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem kuendigung_pfeile_eindeutig :
    (startDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (grundDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (bedarfDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (zahlDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (zeitDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-- **Satz:** Die Pfeile stehen am richtigen Ast: links ‚ja‘ beziehungsweise ‚sicher nein‘, der andere sagt, wohin ‚weiß nicht‘ geht. -/
theorem pfeile_richtig_beschriftet :
    ((nurJa "q" "t" (fun b : Bool => b) "" "" (.blatt "a") (.blatt "b")).kanten id).map (fun k => (k.nach, k.beschriftung)) =
      [("a", "ja"), ("b", "nein oder\nweiß nicht")] ∧
    ((sicherNein "q" "t" (fun w : Wertung => w) "" "" (.blatt "a") (.blatt "b")).kanten id).map (fun k => (k.nach, k.beschriftung)) =
      [("a", "sicher nein"), ("b", "ja oder\nweiß nicht")] := by decide +kernel

/-- **Satz:** In jedem Bild wird zuerst nach der gemeinnützigen Wohnung und dann nach der Ausnahme gefragt, mit demselben Wortlaut. -/
theorem geltungsfragen_wortlaut :
    ((geltungsFragen (fun w : Wertung => w) (fun w => w) (.blatt "s") (.blatt "a")).fragen.map (·.text)) = [gbvText, ausnahmeText] := by
  decide +kernel

/-- **Befund:** Wer die Wohnung für jemand anderen braucht (etwa Geschwister), bekommt den Kasten dazu. -/
theorem eigenbedarf_andere :
    auswerten (⟨.nein, .eigenbedarf, .offen, .nein, .andere, .offen, .offen, .nein, .offen, .nein⟩ : LageG) bedarfBaum = .bedarfAndere := by
  decide

end AustrianLawLean.MRG.DiagrammKuendigung

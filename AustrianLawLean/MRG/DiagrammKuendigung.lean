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
  nurJa "urt-f" "Haben Sie schon ein Urteil oder\neinen Räumungstermin?" (fun l => l.post = .titel) "NOR12032525" linkAufschub (.blatt .titel)
    (nurJa "auf" "Kommt vom Gericht eine Aufkündigung\noder ein Übergabsauftrag?" (fun l => l.post = .aufkuendigung) "NOR40105103" (linkKuend `formWirksam)
      (.fragen2 "vorbei" "Sind seit der Zustellung schon vier\nWochen vorbei? (Gelber Zettel: ab dem\nersten Tag der Abholfrist)" LageS.vorbei "NOR12039902" (linkZpo `einwendungsfristEnde562) .einwenden
        (.blatt .versaeumt) (.blatt .einwenden))
      (nurJa "kl" "Kommt vom Gericht eine Klage\nauf Räumung?" (fun l => l.post = .klage) "NOR40105103" (linkKuend `nachzahlungRettet) (.blatt .klage)
        (nurJa "br" "Haben Sie nur einen Brief, eine\nE-Mail oder ein Gespräch?" (fun l => l.post = .brief) "NOR40105103" (linkKuend `formWirksam)
          (nurJa "ausnahme" "Gilt eine Ausnahme vom Mietrecht,\noder sind Sie unsicher? (Haus mit\nhöchstens zwei Wohnungen, Dienst-,\nFerien- oder Heimwohnung)" (fun l => l.ausnahme ≠ .nein) "NOR40105099" linkGeltung
            (.blatt .briefOffen) (.blatt .brief))
          (.blatt .nachfragen))))

def BlattS.kasten : BlattS → Kasten
  | .einwenden => ⟨"einwenden", "Handeln Sie jetzt: Einwendungen beim\nGericht, das im Schreiben steht, binnen\nvier Wochen ab Zustellung. Schriftlich\noder dort mündlich zu Protokoll. Sonst\nmüssen Sie räumen. Schreiben Sie auch,\nwenn es spät kam. Weiter: Bild 2.", .ende, "NOR12039902", linkZpo `einwendungsfristEnde562⟩
  | .versaeumt => ⟨"versaeumt", "Offen: Wahrscheinlich rechtskräftig.\nGehen Sie heute zum Gericht. War die\nZustellung fehlerhaft, oder hat Sie\netwas ohne grobes Verschulden abge-\nhalten: Wiedereinsetzung, 14 Tage ab\nEnde des Hindernisses. Sonst Bild 5.", .ende, "NOR40105103", linkZpo `einwendungsfristEnde562⟩
  | .klage => ⟨"klage", "Gehen Sie zum Gerichtstermin oder\nantworten Sie in der Frist im Schreiben.\nSonst Versäumungsurteil. Bei Mietrück-\nstand: alles zahlen (Bild 4). Ein Anwalt\nist am Bezirksgericht nicht Pflicht.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .brief => ⟨"brief", "Das ist keine Kündigung: Ihr Vermieter\nkann nur über das Gericht kündigen.\nNichts unterschreiben, keine Schlüssel\nzurückgeben. Miete weiterzahlen. Eine\nwirksame Befristung endet von selbst.\nSteht „sofortige Auflösung“ darin:\ngleich beraten lassen.", .ende, "NOR40105103", linkKuend `formWirksam⟩
  | .briefOffen => ⟨"brief-offen", "Offen: Außerhalb des Mietrechtsgesetzes\nkann ein Brief wirken, auch ohne Grund.\nLassen Sie Brief und Vertrag sofort\nprüfen. Nichts unterschreiben, keine\nSchlüssel zurückgeben.", .ende, "NOR40105099", linkGeltung⟩
  | .titel => ⟨"titel", "Offen: Gehen Sie heute zum Bezirks-\ngericht. Gegen ein Urteil gibt es nur\nkurze Fristen. Zum Aufschub siehe\nBild 5. Nichts unterschreiben.", .ende, "NOR12032525", linkAufschub⟩
  | .nachfragen => ⟨"s-nachfragen", "Offen: Schauen Sie auf den Absender.\nKommt es vom Gericht, läuft eine Frist,\nmeist vier Wochen oder kürzer. Bringen\nSie es heute zum Gericht oder zur\nMietberatung.", .ende, "NOR12039902", linkZpo `einwendungsfristEnde562⟩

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

inductive BlattG where
  | ausnahme
  | keinGrund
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
    nurJa "gekauft" "Gekauft oder geschenkt bekommen, und\nbis zum Kündigungstermin weniger als\nzehn Jahre?" (fun l => l.gekauftKurz = .ja) "NOR40026135" (linkKuend `zehnJahreErfuellt)
      (.blatt .sperre) (.blatt .bedarfOffen)
  let kinder : Baum LageG BlattG :=
    nurJa "ersatz" "Bietet man Ihnen eine\nErsatzwohnung an?" (fun l => l.ersatz ≠ .nein) "NOR40026135" (linkKuend `liegtVor) (.blatt .bedarfOffen) gekauft
  let eltern : Baum LageG BlattG :=
    nurJa "ersatz-e" "Bietet man Ihnen eine Ersatzwohnung\nan? (Für Eltern und Großeltern nötig.)" (fun l => l.ersatz ≠ .nein) "NOR40026135" (linkKuend `liegtVor) (.blatt .bedarfOffen) (.blatt .eltern)
  nurJa "haelfte" "Gehört dem Vermieter weniger als die\nHälfte des Hauses oder der Wohnung?" (fun l => l.unterHaelfte = .ja) "NOR40026135" (linkKuend `liegtVor) (.blatt .haelfte)
    (nurJa "wer-k" "Braucht der Vermieter sie für sich,\nKinder oder Enkel?" (fun l => l.wer = .selbstOderKinder) "NOR40026135" (linkKuend `liegtVor) kinder
      (nurJa "wer-e" "Braucht er sie für Eltern oder\nGroßeltern?" (fun l => l.wer = .eltern) "NOR40026135" (linkKuend `liegtVor) eltern
        (nurJa "wer-a" "Ist es jemand anderer, etwa Geschwister\noder Partner?" (fun l => l.wer = .andere) "NOR40026135" (linkKuend `liegtVor) (.blatt .bedarfAndere) (.blatt .bedarfOffen))))

def grundBaum : Baum LageG BlattG :=
  let mahnung : Baum LageG BlattG :=
    nurJa "mahnung" "Sind Sie sicher, dass bei Zustellung\ndieser Rückstand NICHT bestand: keine\nMahnung, unter 8 Tagen oder nicht\nlänger als sonst?" (fun l => l.rueckstandGemahnt = .nein) "NOR40026135" (linkKuend `liegtVor)
      (.blatt .keinRueckstand) (.blatt .rueckstand)
  let weitere : Baum LageG BlattG :=
    nurJa "g-verh" "Geht es um Ihr Verhalten oder\nschlechten Gebrauch der Wohnung?" (fun l => l.grund = .verhalten) "NOR40026135" (linkKuend `liegtVor) (.blatt .verhalten)
      (nurJa "g-nutz" "Heißt es, Sie benützen die Wohnung\nnicht oder haben sie weitergegeben?" (fun l => l.grund = .nutzung) "NOR40026135" (linkKuend `liegtVor) (.blatt .nutzung) (.blatt .sonst))
  nurJa "g-ausnahme" "Gilt eine Ausnahme vom Mietrecht?\n(siehe Bild 1)" (fun l => l.ausnahme = .ja) "NOR40105099" linkGeltung (.blatt .ausnahme)
    (nurJa "g-keiner" "Nennt die Kündigung gar keinen Grund?" (fun l => l.grund = .keiner) "NOR40105103" (linkKuend `ausgang) (.blatt .keinGrund)
      (nurJa "g-miete" "Geht es um Mietrückstand?" (fun l => l.grund = .rueckstand) "NOR40026135" (linkKuend `liegtVor) mahnung
        (nurJa "g-eigen" "Geht es um Eigenbedarf?" (fun l => l.grund = .eigenbedarf) "NOR40026135" (linkKuend `liegtVor) (.blatt .bedarfBild) weitere)))

def BlattG.kasten : BlattG → Kasten
  | .ausnahme => ⟨"g-aus", "Offen: Ohne Mietrechtsgesetz braucht\nder Vermieter meist keinen Grund.\nPrüfen Sie Frist, Termin und Vertrag\nund erheben Sie Einwendungen.", .ende, "NOR40105099", linkGeltung⟩
  | .bedarfBild => ⟨"g-bedarfbild", "Weiter im dritten Bild:\nEigenbedarf.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .keinGrund => ⟨"g-kein", "Ohne Grund trägt die Kündigung nicht.\nErheben Sie trotzdem Einwendungen,\nsonst wird sie rechtskräftig.", .ende, "NOR40105103", linkKuend `ausgang⟩
  | .rueckstand => ⟨"g-rueck", "Offen: Mietrückstand ist ein Grund.\nZahlen kann die Kündigung noch\nbeseitigen: Bild 4.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .keinRueckstand => ⟨"g-kein-rueck", "Dann liegt dieser Grund nicht vor:\nbestreiten Sie ihn in den Einwendungen.\nZahlen Sie Offenes trotzdem.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .haelfte => ⟨"g-haelfte", "Wegen Eigenbedarf kann er so nicht\nkündigen: ihm muss mindestens die\nHälfte gehören. Trotzdem Einwendungen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .eltern => ⟨"g-eltern", "Für Eltern oder Großeltern reicht\nEigenbedarf nur mit Ersatzwohnung.\nSo trägt er nicht. Trotzdem Einwendungen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .sperre => ⟨"g-sperre", "Offen: Meist gilt eine Sperre von zehn\nJahren. Ausnahme: Schon der Vorbesitzer\nhätte wegen desselben Bedarfs kündigen\nkönnen. Nennen Sie die Sperre in den\nEinwendungen.", .ende, "NOR40026135", linkKuend `zehnJahreErfuellt⟩
  | .bedarfOffen => ⟨"g-bedarf", "Offen: Er muss dringenden Bedarf be-\nweisen, oft auch, dass ihn die Absage\nhärter trifft als Sie der Auszug. Das\nGericht wägt ab.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .bedarfAndere => ⟨"g-andere", "Offen: Als Eigenbedarf meist nicht genug.\nAnders, wenn der Vertrag schriftlich\neinen Grund nennt oder Sie Unter-\nmieter sind. Trotzdem Einwendungen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .verhalten => ⟨"g-verhalten", "Offen: Es zählt nur erheblich nach-\nteiliger Gebrauch, nichts Geringfügiges.\nAuch Mitbewohner zählen. Sammeln Sie\nBelege und Zeugen.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .nutzung => ⟨"g-nutzung", "Offen: Es zählt, ob Sie oder nahe An-\ngehörige dort wirklich wohnen. Fort\nwegen Kur, Ausbildung oder Beruf schadet\nbeim bloßen Nichtbenützen nicht.", .ende, "NOR40026135", linkKuend `liegtVor⟩
  | .sonst => ⟨"g-sonst", "Offen: Jeder angeführte Grund wird\neinzeln geprüft, neue darf er nicht\nnachschieben. Lassen Sie sich beraten.", .ende, "NOR40105103", linkKuend `tragendeGruende⟩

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
    .fragen3 "grob" "Waren Sie grob nachlässig? (Wenige\nTage, kurzer Engpass oder Irrtum über\ndie Höhe sprechen dagegen.)" LageN.grob "NOR40105103" (linkKuend `nachzahlungRettet)
      (.blatt .grob) (.blatt .rettet) (.blatt .grobOffen)
  let zu : Baum LageN BlattN :=
    nurJa "zu" "Ist die letzte Verhandlung in erster\nInstanz schon geschlossen?" (fun l => l.geschlossen = .ja) "NOR40105103" (linkKuend `rechtzeitigEntrichtet) (.blatt .zuSpaet) grob
  let einw : Baum LageN BlattN :=
    nurJa "einw" "Ist es eine Räumungsklage, oder haben\nSie gegen die Kündigung schon Einwen-\ndungen erhoben?" (fun l => l.einwendungen = .ja) "NOR40105103" (linkKuend `nachzahlungRettet) zu (.blatt .einwenden)
  nurJa "verf" "Läuft schon ein Gerichtsverfahren\nwegen des Rückstands?" (fun l => l.verfahren = .ja) "NOR40105103" (linkKuend `nachzahlungRettet)
    einw (.blatt .ohne)

def BlattN.kasten : BlattN → Kasten
  | .ohne => ⟨"n-ohne", "Offen: Zahlen Sie den Rückstand sofort\nund schreiben Sie dazu, wofür. Schauen\nSie, ob ein Schreiben vom Gericht kam;\ndann läuft eine Frist.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .einwenden => ⟨"n-einw", "Erst Einwendungen erheben (vier Wochen\nab Zustellung). Zahlen allein rettet die\nWohnung nicht. Zahlen Sie gleichzeitig\nalles.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .zuSpaet => ⟨"n-zu", "Offen: Meist hilft Zahlen jetzt nicht\nmehr gegen die Kündigung. Zahlen Sie\ntrotzdem und fragen Sie sofort, ob eine\nBerufung hilft.", .ende, "NOR40105103", linkKuend `rechtzeitigEntrichtet⟩
  | .grob => ⟨"n-grob", "Offen: Bei grobem Verschulden hilft die\nZahlung nicht. Zahlen Sie trotzdem, und\nzwar alles: ob es grob war, entscheidet\ndas Gericht.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .rettet => ⟨"n-rettet", "Zahlen Sie vor Ende der Verhandlung\nalles Offene, auch was inzwischen fällig\nwurde. Sieht das Gericht kein grobes Ver-\nschulden, wird die Kündigung oder Auflö-\nsung aufgehoben. Kosten meist ersetzen.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩
  | .grobOffen => ⟨"n-offen", "Offen: Zahlen Sie alles so bald wie\nmöglich, vor Ende der Verhandlung, und\nerklären Sie dem Gericht, warum es zu\nspät war.", .ende, "NOR40105103", linkKuend `nachzahlungRettet⟩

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
    nurJa "obd" "Sind Sie sicher, dass Ihnen keine\nObdachlosigkeit droht?" (fun l => l.obdachlos = .nein) "NOR12032525" linkAufschub (.blatt .keinAufschub) (.blatt .aufschub)
  nurJa "r-ausnahme" "Gilt eine Ausnahme vom Mietrecht?\n(siehe Bild 1)" (fun l => l.ausnahme = .ja) "NOR40105099" linkGeltung (.blatt .ausnahme)
    (nurJa "r-selbst-f" "Haben Sie selbst gekündigt?" (fun l => l.stand = .selbstGekuendigt) "NOR40008330" linkRaeum (.blatt .selbst)
      (nurJa "r-vor-f" "Gibt es noch kein Urteil und keine\nrechtskräftige Kündigung?" (fun l => l.stand = .vorUrteil) "NOR40008330" linkRaeum (.blatt .vorUrteil)
        (nurJa "r-kuend" "Wurde Ihnen rechtskräftig gekündigt?" (fun l => l.stand = .gekuendigt) "NOR12032525" linkAufschub obd
          (nurJa "r-urt" "Ist es ein Räumungsurteil\nohne Kündigung?" (fun l => l.stand = .raeumungsurteil) "NOR12032525" linkAufschub (.blatt .urteil) (.blatt .nachfragen)))))

def BlattR.kasten : BlattR → Kasten
  | .ausnahme => ⟨"r-aus", "Offen: Die Verlängerungen des Miet-\nrechts gelten dann nicht. Fragen Sie\nsofort beim Bezirksgericht oder bei\nder Mietberatung.", .ende, "NOR40105099", linkGeltung⟩
  | .vorUrteil => ⟨"r-vor", "Beantragen Sie noch vor dem Urteil eine\nlängere Räumungsfrist: höchstens neun\nMonate, mit wichtigen Gründen, wenn der\nVermieter dadurch keinen unverhältnis-\nmäßigen Nachteil hat.", .ende, "NOR40008330", linkRaeum⟩
  | .aufschub => ⟨"r-aufschub", "Offen: Beantragen Sie beim Bezirksgericht\nden Aufschub der Räumung. Meist bis drei\nMonate, mehr nur bei besonderen Gründen.\nEr muss dem Vermieter zumutbar sein.\nZahlen Sie für die Wohnung weiter.", .ende, "NOR12032525", linkAufschub⟩
  | .keinAufschub => ⟨"r-kein", "Dieser Aufschub setzt drohende Obdach-\nlosigkeit voraus. Reden Sie mit dem\nVermieter und mit einer Delogierungs-\nberatung.", .ende, "NOR12032525", linkAufschub⟩
  | .urteil => ⟨"r-urteil", "Offen: Nach einem Räumungsurteil ohne\nKündigung ist dieser Aufschub nicht\nausdrücklich vorgesehen. Fragen Sie\nsofort beim Gericht.", .ende, "NOR12032525", linkAufschub⟩
  | .selbst => ⟨"r-selbst", "Diese Verlängerungen gibt es nach\neigener Kündigung nicht. Reden Sie\nmit dem Vermieter.", .ende, "NOR40008330", linkRaeum⟩
  | .nachfragen => ⟨"r-nachfragen", "Offen: Bringen Sie alle Gerichtsschreiben\nheute zum Bezirksgericht oder zur\nMietberatung.", .ende, "NOR12032525", linkAufschub⟩

def startDiagramm : Diagramm :=
  zeichnen "Der Vermieter will Sie los: Was ist zu tun?\nUnsicher? Handeln Sie, als ob eine Frist schon läuft." BlattS.kasten startBaum

def grundDiagramm : Diagramm :=
  zeichnen "Gerichtliche Kündigung: Trägt der Grund?\nEinwendungen erheben Sie in jedem Fall binnen vier Wochen." BlattG.kasten grundBaum

def bedarfDiagramm : Diagramm :=
  zeichnen "Kündigung wegen Eigenbedarfs: Trägt er?\nEinwendungen erheben Sie in jedem Fall binnen vier Wochen." BlattG.kasten bedarfBaum

def zahlDiagramm : Diagramm :=
  zeichnen "Mietrückstand: Rettet Nachzahlen die Wohnung?\nUnsicher? Zahlen Sie alles und erheben Sie Einwendungen." BlattN.kasten zahlBaum

def zeitDiagramm : Diagramm :=
  zeichnen "Wie viel Zeit bleibt zum Ausziehen?\nUnsicher? Fragen Sie noch heute." BlattR.kasten zeitBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Antwort ‚Brief‘: Gilt das Mietrechtsgesetz (keine Ausnahme), ist der Brief keine Kündigung, weil der Vermieter nur gerichtlich kündigen kann; in der Vollausnahme gelten diese Regeln nicht,
    der Baum sagt dann und bei ‚weiß nicht‘ ‚offen‘. In Voll-, Teilbereich und Wirtschaftspark gelten die §§ 29 bis 36. -/
theorem kuendigung_form_wie_modell (v : Wertung) :
    Kuendigung.formWirksam .vermieter .schriftlich = false ∧ Kuendigung.formWirksam .vermieter .muendlich = false ∧ Kuendigung.formWirksam .vermieter .gerichtlich = true ∧
    Anwendungsbereich.gilt .voll .befristungKuendigung29bis36 = some true ∧ Anwendungsbereich.gilt .teil .befristungKuendigung29bis36 = some true ∧
    Anwendungsbereich.gilt .wirtschaftspark .befristungKuendigung29bis36 = some true ∧ Anwendungsbereich.gilt .vollausnahme .befristungKuendigung29bis36 = some false ∧
    auswerten ⟨.brief, v, .nein⟩ startBaum = .brief ∧ auswerten ⟨.brief, v, .ja⟩ startBaum = .briefOffen ∧ auswerten ⟨.brief, v, .offen⟩ startBaum = .briefOffen ∧
    auswerten ⟨.aufkuendigung, .nein, v⟩ startBaum = .einwenden ∧ auswerten ⟨.aufkuendigung, .offen, v⟩ startBaum = .einwenden ∧
    auswerten ⟨.aufkuendigung, .ja, v⟩ startBaum = .versaeumt := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz:** Vier Wochen ab Zustellung (§ 562 ZPO, ab der Zustellung am Montag, 2. März 2026, bis Montag, 30. März); fällt der letzte Tag auf den Karsamstag, endet die Frist am Dienstag nach Ostern. -/
theorem kuendigung_einwendungsfrist :
    ZPO.Aufkuendigung560.einwendungsfristEnde562 Grundlagen.Fristende.kalender2026 (⟨2026, 3, 2⟩ : Datum).toTag = (⟨2026, 3, 30⟩ : Datum).toTag ∧
    ZPO.Aufkuendigung560.einwendungsfristEnde562 Grundlagen.Fristende.kalender2026 (⟨2026, 3, 7⟩ : Datum).toTag = (⟨2026, 4, 7⟩ : Datum).toTag := by
  decide +kernel

/-- Die Angaben zum Eigenbedarf als Modellfall, im ungünstigsten Fall für den Mieter (dringender Bedarf, größerer Nachteil beim Vermieter). -/
def modellBedarf (l : LageG) : Kuendigung.Eigenbedarf :=
  { person := match l.wer with | .selbstOderKinder => .verwandteAbsteigend | .eltern => .verwandteAufsteigend | .andere => .andere | .unklar => .vermieterSelbst
    dringend := .ja
    unverhaeltnismaessigGroessererNachteil := .ja
    ersatzWirdBeschafft := decide (l.ersatz ≠ .nein)
    jahreSeitErwerbUnterLebenden := if l.gekauftKurz = .ja then some 9 else none
    mindestensHaelfteEigentum := decide (l.unterHaelfte ≠ .ja) }

/-- Sagt der Kasten, dass Eigenbedarf nach Z 8 und Z 9 nicht trägt? -/
def traegtNicht : BlattG → Bool
  | .haelfte | .eltern | .sperre | .bedarfAndere => true
  | _ => false

/-- **Satz:** Für jede Antwort, mit bekannter Person: Der Baum sagt beim Eigenbedarf genau dann, dass er nicht (oder wegen der Sperre meist nicht) trägt, wenn weder Z 8 noch Z 9 im Modell vorliegen, auch wenn dringender Bedarf und
    größerer Nachteil beim Vermieter unterstellt werden. -/
theorem eigenbedarf_wie_modell (ersatz gekauft haelfte : Wertung) (wer : Wer) (hw : wer ≠ .unklar) :
    let l : LageG := ⟨.nein, .eigenbedarf, .offen, haelfte, wer, ersatz, gekauft⟩
    traegtNicht (auswerten l bedarfBaum) = true ↔
      Kuendigung.liegtVor { eigenbedarf := modellBedarf l } .z8 = .nein ∧ Kuendigung.liegtVor { eigenbedarf := modellBedarf l } .z9 = .nein := by
  cases wer <;> first | exact absurd rfl hw | (cases ersatz <;> cases gekauft <;> cases haelfte <;> decide)

/-- **Satz:** ‚Dieser Grund liegt nicht vor‘ steht genau dann, wenn Z 1 nach dem Modell fehlt (Mahnung, mindestens acht Tage, länger als üblich). -/
theorem rueckstand_wie_modell (mahnung : Bool) (tage ueblich : Nat) (l : LageG)
    (h : l = ⟨.nein, .rueckstand, .ofBool (mahnung && decide (8 ≤ tage) && decide (ueblich < tage)), .nein, .unklar, .nein, .nein⟩) :
    auswerten l grundBaum = .keinRueckstand ↔
      Kuendigung.liegtVor { mahnungNachFaelligkeit := mahnung, rueckstandTage := tage, ueblicheFristTage := ueblich } .z1 = .nein := by
  subst h
  have e : ∀ b : Bool, auswerten (⟨.nein, .rueckstand, .ofBool b, .nein, .unklar, .nein, .nein⟩ : LageG) grundBaum = .keinRueckstand ↔ Wertung.ofBool b = .nein := by
    intro b; cases b <;> decide
  exact e _

/-- **Satz:** Eine Kündigung ohne angeführten Grund ist nach dem Modell in keiner Lage begründet. -/
theorem ohne_grund_nicht_begruendet (l : Kuendigung.Lage) (grob : Wertung) (z : Bool) :
    Kuendigung.ausgang l [] grob z = .nichtBegruendet ∧
    auswerten (⟨.nein, .keiner, .offen, .nein, .unklar, .nein, .nein⟩ : LageG) grundBaum = .keinGrund := by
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
    auswerten ⟨.nein, .gekuendigt, .nein⟩ zeitBaum = .keinAufschub ∧ auswerten ⟨.nein, .gekuendigt, .ja⟩ zeitBaum = .aufschub ∧
    auswerten ⟨.ja, .gekuendigt, .ja⟩ zeitBaum = .ausnahme := by
  refine ⟨by decide, by decide, by decide, by cases z <;> rfl, by decide, by decide, by decide, rfl, rfl, rfl⟩

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

/-- **Satz:** Jedes Ergebnis der Bilder ist erreichbar. -/
theorem kuendigung_jedes_blatt :
    [(⟨.aufkuendigung, .nein, .nein⟩ : LageS), ⟨.aufkuendigung, .ja, .nein⟩, ⟨.klage, .nein, .nein⟩, ⟨.brief, .nein, .nein⟩, ⟨.brief, .nein, .ja⟩, ⟨.titel, .nein, .nein⟩,
      ⟨.unklar, .nein, .nein⟩].map (auswerten · startBaum) = [.einwenden, .versaeumt, .klage, .brief, .briefOffen, .titel, .nachfragen] ∧
    [(⟨.ja, .keiner, .nein, .nein, .unklar, .nein, .nein⟩ : LageG), ⟨.nein, .keiner, .nein, .nein, .unklar, .nein, .nein⟩,
      ⟨.nein, .rueckstand, .ja, .nein, .unklar, .nein, .nein⟩, ⟨.nein, .rueckstand, .nein, .nein, .unklar, .nein, .nein⟩,
      ⟨.nein, .eigenbedarf, .nein, .nein, .unklar, .nein, .nein⟩, ⟨.nein, .verhalten, .nein, .nein, .unklar, .nein, .nein⟩,
      ⟨.nein, .nutzung, .nein, .nein, .unklar, .nein, .nein⟩, ⟨.nein, .sonst, .nein, .nein, .unklar, .nein, .nein⟩].map (auswerten · grundBaum) =
      [.ausnahme, .keinGrund, .rueckstand, .keinRueckstand, .bedarfBild, .verhalten, .nutzung, .sonst] ∧
    [(⟨.nein, .eigenbedarf, .nein, .ja, .unklar, .nein, .nein⟩ : LageG), ⟨.nein, .eigenbedarf, .nein, .nein, .eltern, .nein, .nein⟩,
      ⟨.nein, .eigenbedarf, .nein, .nein, .selbstOderKinder, .nein, .ja⟩, ⟨.nein, .eigenbedarf, .nein, .nein, .selbstOderKinder, .nein, .nein⟩,
      ⟨.nein, .eigenbedarf, .nein, .nein, .andere, .nein, .nein⟩].map (auswerten · bedarfBaum) = [.haelfte, .eltern, .sperre, .bedarfOffen, .bedarfAndere] ∧
    [(⟨.nein, .nein, .nein, .nein⟩ : LageN), ⟨.ja, .nein, .nein, .nein⟩, ⟨.ja, .ja, .ja, .nein⟩, ⟨.ja, .ja, .nein, .ja⟩, ⟨.ja, .ja, .nein, .nein⟩,
      ⟨.ja, .ja, .nein, .offen⟩].map (auswerten · zahlBaum) = [.ohne, .einwenden, .zuSpaet, .grob, .rettet, .grobOffen] ∧
    [(⟨.ja, .unklar, .nein⟩ : LageR), ⟨.nein, .vorUrteil, .nein⟩, ⟨.nein, .gekuendigt, .ja⟩, ⟨.nein, .gekuendigt, .nein⟩, ⟨.nein, .raeumungsurteil, .nein⟩,
      ⟨.nein, .selbstGekuendigt, .nein⟩, ⟨.nein, .unklar, .nein⟩].map (auswerten · zeitBaum) = [.ausnahme, .vorUrteil, .aufschub, .keinAufschub, .urteil, .selbst, .nachfragen] := by
  decide +kernel

theorem kuendigung_anfang :
    (startDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["urt-f"] ∧
    (grundDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["g-ausnahme"] ∧
    (bedarfDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["haelfte"] ∧
    (zahlDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verf"] ∧
    (zeitDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["r-ausnahme"] := by decide +kernel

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

end AustrianLawLean.MRG.DiagrammKuendigung

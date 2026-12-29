import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis
import AustrianLawLean.ABGB.VorausvermaechtnisHausrat

/-!
# Entscheidungsbaum ‚Wer erbt, wenn kein Testament da ist?‘

Fünf Bilder: (1) welcher Weg gilt (Testament, Ausland, Todesdatum, Ehe), (2) mit Ehegatte oder eingetragener Partnerin oder Partner (§§ 744, 746 ABGB), (3) ohne: Kinder, Eltern, Geschwister
(§§ 732 bis 737), (4) entferntere Familie, Lebensgefährte, Vermächtnisnehmer, Staat (§§ 738 bis 741, 748 bis 750), (5) Wohnung und Hausrat (§ 745). Stand 29. Dezember 2026.

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ABGB (`10001622`): § 727 (`NOR40172953`), § 732 (`NOR40172958`), § 741 (`NOR40172967`), § 744 (`NOR40173040`), § 745 (`NOR40173041`),
§ 746 (`NOR40173042`), § 748 (`NOR40173044`), § 749 (`NOR40173045`), § 750 (`NOR40173051`), § 1503 (`NOR40279769`); Verordnung (EU) Nr. 650/2012 (EuErbVO), Art 21, 22 (gelesen über CELLAR).

## Befunde

* **Befund:** Mit Kindern bekommt der Ehegatte ein Drittel, neben beiden Eltern zwei Drittel, neben einem Elternteil fünf Sechstel, ohne Kinder und Eltern alles (`partner_wie_modell`).
* **Befund:** Geschwister erben nichts, wenn der Verstorbene verheiratet war und noch ein Elternteil lebt (`geschwister_neben_ehegatte_nichts`).
* **Befund:** Der Lebensgefährte erbt erst, wenn kein Verwandter der vier Linien und kein Ehegatte erbt (`ferner_wie_modell`).

## Spannungen

* **Kein Ergebnis bei Auslandsbezug.** Art 21 EuErbVO stellt auf den gewöhnlichen Aufenthalt ab, Art 22 lässt eine Rechtswahl zu. Der Baum sagt ‚offen‘.

## Nicht modelliert

* Testament, Erbvertrag, Vermächtnisse; Erbunwürdigkeit und Enterbung (nur genannt); Anrechnung von Zuwendungen (§§ 744 Abs 2, 752, 753); Unterhalt des überlebenden Ehegatten (§ 747);
  das Recht vor 2017; die Aufteilung innerhalb der Linien im Einzelnen (Modul `ABGB.Erbrecht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gesetzliche Erbfolge als Entscheidungsbaum (§§ 732 bis 750 ABGB) | `partner_wie_modell`, `ohnePartner_wie_modell`, `ferner_wie_modell`, `wohnung_wie_modell`, `geschwister_neben_ehegatte_nichts`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammErbfolge

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.ABGB.Erbrecht
open AustrianLawLean.ABGB.VorausvermaechtnisHausrat (hausrat745 neuesErbrecht)

def linkErb (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Erbrecht (`AustrianLawLean.ABGB.Erbrecht ++ n)
def linkHausrat (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.VorausvermaechtnisHausrat (`AustrianLawLean.ABGB.VorausvermaechtnisHausrat ++ n)

/-- Eine Frage, bei der nur ein klares Ja den ersten Weg nimmt; ‚nein‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def nurJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Eine Frage, bei der nur ein sicheres Nein den ersten Weg nimmt; ‚ja‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Die Lage -/

/-- Wie viele Elternteile der verstorbenen Person noch leben. -/
inductive ElternStand where
  | beide
  | einer
  | keiner
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Todesfall weiß; alles darf unbekannt sein. -/
structure Lage where
  /-- Gibt es ein Testament, einen Erbvertrag oder ein Vermächtnis? -/
  testament : Wertung
  /-- Gewöhnlicher Aufenthalt in Österreich, ohne Wahl eines anderen Rechts und ohne offensichtlich engere Bindung anderswo? -/
  oesterreich : Wertung
  /-- Gestorben nach dem 31. Dezember 2016? -/
  nachReform : Wertung
  /-- Verheiratet oder eingetragen verpartnert? -/
  partner : Wertung
  /-- Ehe aufgelöst, oder Verfahren mit Aufteilungsvereinbarung (§ 746)? -/
  aufgeloest : Wertung
  /-- Leben Kinder oder deren Nachkommen? -/
  kinder : Wertung
  eltern : ElternStand
  /-- Hat der verstorbene Elternteil (bei einem lebenden) andere Nachkommen als die verstorbene Person? -/
  halbseite : Wertung
  /-- Beide Eltern tot: gibt es Geschwister, Nichten oder Neffen? -/
  geschwister : Wertung
  grosseltern : Wertung
  urgrosseltern : Wertung
  lebensgefaehrte : Wertung
  vermaechtnis : Wertung
  /-- Bild 5: Die fragende Person war verheiratet oder verpartnert mit der verstorbenen. -/
  selbstPartner : Wertung
  /-- Bild 5: sicher wirksam enterbt? -/
  enterbt : Wertung
  /-- Bild 5: drei Jahre Lebensgefährte im gemeinsamen Haushalt, Verstorbene Person unverheiratet. -/
  lgDrei : Wertung

inductive Blatt where
  | testament
  | ausland
  | alt
  | weiterPartner
  | weiterOhne
  | klaeren
  | ex
  | ehekinder
  | eltBeide
  | eltEiner
  | eltKeiner
  | kinder
  | hBeide
  | hEinerGeschwister
  | hEinerAllein
  | geschwister
  | weiterFern
  | dritte
  | vierte
  | lg
  | vermaechtnis
  | staat
  | keinWohnrecht
  | enterbtWohnung
  | ehewohnung
  | lgWohnung
  | lgOffen
  deriving DecidableEq, Repr

/-! ## Die Bilder -/

def startBaum : Baum Lage Blatt :=
  sicherNein "s-test" "Gibt es ein Testament,\neinen Erbvertrag oder\nein Vermächtnis (auch\nnur auf einem Zettel)?" Lage.testament "NOR40172953" (linkErb `gesetzlicheErbfolge)
    (nurJa "s-inland" "Lebte die verstorbene\nPerson zuletzt\ngewöhnlich in\nÖsterreich und hat kein\nanderes Recht gewählt?" Lage.oesterreich "NOR40172953" (linkErb `gesetzlicheErbfolge)
      (nurJa "s-datum" "Ist sie nach dem 31.\nDezember 2016\ngestorben?" Lage.nachReform "NOR40279769" (linkHausrat `neuesErbrecht)
        (.fragen3 "s-ehe" "War sie beim Tod\nverheiratet oder\neingetragen verpartnert\n(nicht nur\nLebensgefährtin oder\nLebensgefährte)?" Lage.partner "NOR40173040" (linkErb `gesetzlicheErbfolge)
          (.blatt .weiterPartner) (.blatt .weiterOhne) (.blatt .klaeren))
        (.blatt .alt))
      (.blatt .ausland))
    (.blatt .testament)

def partnerBaum : Baum Lage Blatt :=
  nurJa "p-aus" "Sicher geschieden oder\naufgelöst, oder lief\nein Scheidungsverfahren\nmit fertiger\nVereinbarung über die\nAufteilung?" Lage.aufgeloest "NOR40173042" (linkErb `EhegattenStatus.hatGesetzlichesErbrecht)
    (.blatt .ex)
    (.fragen3 "p-kinder" "Leben Kinder, Enkel\noder Urenkel der\nverstorbenen Person?" Lage.kinder "NOR40173040" (linkErb `gesetzlicheErbfolge)
      (.blatt .ehekinder)
      (.frage { id := "p-eltern", text := "Wie viele Elternteile\nder verstorbenen Person\nleben noch?", zahl := 4
                antwort := fun i => if i = 0 then "beide" else if i = 1 then "einer" else if i = 2 then "keiner" else "weiß nicht"
                wert := fun l => match l.eltern with | .beide => 0 | .einer => 1 | .keiner => 2 | .unklar => 3
                nor := "NOR40173040", url := linkErb `gesetzlicheErbfolge }
        fun i => .blatt (if i = 0 then .eltBeide else if i = 1 then .eltEiner else if i = 2 then .eltKeiner else .klaeren))
      (.blatt .klaeren))

def ohneBaum : Baum Lage Blatt :=
  .fragen3 "o-kinder" "Leben Kinder, Enkel\noder Urenkel der\nverstorbenen Person?" Lage.kinder "NOR40172958" (linkErb `gesetzlicheErbfolge)
    (.blatt .kinder)
    (.frage { id := "o-eltern", text := "Wie viele Elternteile\nder verstorbenen Person\nleben noch?", zahl := 4
              antwort := fun i => if i = 0 then "beide" else if i = 1 then "einer" else if i = 2 then "keiner" else "weiß nicht"
              wert := fun l => match l.eltern with | .beide => 0 | .einer => 1 | .keiner => 2 | .unklar => 3
              nor := "NOR40172961", url := linkErb `verteileElternPaar }
      fun i =>
        if i = 0 then .blatt .hBeide
        else if i = 1 then
          .fragen3 "o-halb" "Hat der verstorbene\nElternteil noch andere\nKinder oder Enkel\n(Geschwister,\nHalbgeschwister,\nNichten, Neffen)?" Lage.halbseite "NOR40172961" (linkErb `verteileElternPaar)
            (.blatt .hEinerGeschwister) (.blatt .hEinerAllein) (.blatt .klaeren)
        else if i = 2 then
          .fragen3 "o-geschw" "Gibt es Geschwister,\nNichten oder Neffen\n(auch nur halb\nverwandt)?" Lage.geschwister "NOR40172963" (linkErb `verteileElternPaar)
            (.blatt .geschwister) (.blatt .weiterFern) (.blatt .klaeren)
        else .blatt .klaeren)
    (.blatt .klaeren)

def fernBaum : Baum Lage Blatt :=
  .fragen3 "f-gross" "Leben Großeltern,\nOnkel, Tanten, Cousins\noder deren Kinder?" Lage.grosseltern "NOR40172964" (linkErb `verteileDritteLinie)
    (.blatt .dritte)
    (.fragen3 "f-urgross" "Lebt noch eine\nUrgroßmutter oder ein\nUrgroßvater?" Lage.urgrosseltern "NOR40172967" (linkErb `verteileVierteLinie)
      (.blatt .vierte)
      (.fragen3 "f-lg" "Gibt es eine\nLebensgefährtin oder\neinen Lebensgefährten\nseit mindestens drei\nJahren im gemeinsamen\nHaushalt (oder bei\ngewichtigem Grund\ngetrennt)?" Lage.lebensgefaehrte "NOR40173044" (linkErb `LebensgefaehrtenStatus.erbberechtigt748)
        (.blatt .lg)
        (.fragen3 "f-verm" "Hat die verstorbene\nPerson jemandem etwas\nvermacht (Vermächtnis)?" Lage.vermaechtnis "NOR40173045" (docs `AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis `AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis.erbrecht749)
          (.blatt .vermaechtnis) (.blatt .staat) (.blatt .klaeren))
        (.blatt .lgOffen))
      (.blatt .klaeren))
    (.blatt .klaeren)

def wohnBaum : Baum Lage Blatt :=
  .fragen3 "w-selbst" "Waren Sie mit der\nverstorbenen Person\nverheiratet oder\neingetragen\nverpartnert?" Lage.selbstPartner "NOR40173041" (linkErb `pruefeVorausvermaechtnisWohnrecht)
    (nurJa "w-aus" "Sicher aufgelöst, oder\nlief ein\nScheidungsverfahren mit\nfertiger Vereinbarung\nüber die Aufteilung?" Lage.aufgeloest "NOR40173042" (linkErb `EhegattenStatus.hatGesetzlichesErbrecht)
      (.blatt .keinWohnrecht)
      (nurJa "w-enterbt" "Wurden Sie sicher\nwirksam enterbt (mit\ngesetzlichem Grund)?" Lage.enterbt "NOR40173041" (linkErb `pruefeVorausvermaechtnisWohnrecht)
        (.blatt .enterbtWohnung) (.blatt .ehewohnung)))
    (.fragen3 "w-lg" "Seit mindestens drei\nJahren Lebensgefährtin\noder -gefährte im\ngemeinsamen Haushalt,\nund die Person war\nunverheiratet und nicht\neingetragen\nverpartnert?" Lage.lgDrei "NOR40173041" (linkErb `pruefeVorausvermaechtnisWohnrecht)
      (.blatt .lgWohnung) (.blatt .keinWohnrecht) (.blatt .lgOffen))
    (.blatt .klaeren)

def bilder : List (Baum Lage Blatt) := [startBaum, partnerBaum, ohneBaum, fernBaum, wohnBaum]

def Blatt.kasten : Blatt → Kasten
  | .testament => ⟨"testament", "Zuerst zählt das\nTestament. Die\ngesetzliche Erbfolge\ngilt nur für das, was\nnicht vergeben ist.\nFragen Sie den Notar.\nZu wenig bekommen?\nSiehe Pflichtteil\n(Frist!).", .ende, "NOR40172953", linkErb `gesetzlicheErbfolge⟩
  | .ausland => ⟨"ausland", "Offen: Dann kann ein\nanderes Recht gelten\n(nach dem letzten\ngewöhnlichen Aufenthalt\noder durch Rechtswahl).\nLassen Sie das vom\nNotar oder Anwalt\nprüfen.", .ende, "NOR40172953", linkErb `gesetzlicheErbfolge⟩
  | .alt => ⟨"alt", "Offen: Für Todesfälle\nbis Ende 2016 gilt das\nalte Erbrecht. Sehen\nSie in der\nSterbeurkunde nach und\nfragen Sie den Notar\noder Anwalt.", .ende, "NOR40279769", linkHausrat `neuesErbrecht⟩
  | .weiterPartner => ⟨"weiter-partner", "Weiter: Bild 2 (mit Ehe\noder Partnerschaft)", .ende, "NOR40173040", linkErb `gesetzlicheErbfolge⟩
  | .weiterOhne => ⟨"weiter-ohne", "Weiter: Bild 3 (ohne\nEhe und Partnerschaft)", .ende, "NOR40172958", linkErb `gesetzlicheErbfolge⟩
  | .klaeren => ⟨"klaeren", "Offen: Das lässt sich\nklären. Der Notar, der\ndas Verfahren führt,\nermittelt die Familie.\nSagen Sie ihm alles,\nwas Sie wissen.", .ende, "NOR40172956", linkErb `gesetzlicheErbfolge⟩
  | .ex => ⟨"ex", "Die frühere Partnerin\noder der frühere\nPartner erbt nicht\ngesetzlich. Rechnen Sie\ndann mit Bild 3. Ein\nTestament kann anderes\nsagen.", .ende, "NOR40173042", linkErb `EhegattenStatus.hatGesetzlichesErbrecht⟩
  | .ehekinder => ⟨"ehekinder", "Ehe- oder\nPartnerperson: ein\nDrittel. Die Kinder\nteilen zwei Drittel\ngleich. Für ein\nverstorbenes Kind\ntreten dessen Kinder\nein. Siehe auch Bild 5.", .ende, "NOR40173040", linkErb `gesetzlicheErbfolge⟩
  | .eltBeide => ⟨"elt-beide", "Ehe- oder\nPartnerperson: zwei\nDrittel. Jeder\nElternteil: ein\nSechstel. Siehe auch\nBild 5.", .ende, "NOR40173040", linkErb `gesetzlicheErbfolge⟩
  | .eltEiner => ⟨"elt-einer", "Ehe- oder\nPartnerperson: fünf\nSechstel. Der lebende\nElternteil: ein\nSechstel. Geschwister\nerben nichts. Siehe\nauch Bild 5.", .ende, "NOR40173040", linkErb `gesetzlicheErbfolge⟩
  | .eltKeiner => ⟨"elt-keiner", "Ehe- oder Partnerperson\nerbt alles. Geschwister\nund andere Verwandte\nerben nichts. Siehe\nauch Bild 5.", .ende, "NOR40173040", linkErb `gesetzlicheErbfolge⟩
  | .kinder => ⟨"kinder", "Die Kinder erben alles,\nzu gleichen Teilen. Für\nein verstorbenes Kind\ntreten dessen Kinder\nein. Adoptierte Kinder\nund Kinder ohne Ehe\nzählen auch\n(Vaterschaft muss\nfeststehen),\nStiefkinder nicht.", .ende, "NOR40172958", linkErb `verteileStaemme⟩
  | .hBeide => ⟨"h-beide", "Die Eltern erben je die\nHälfte. Geschwister\nerben nichts.", .ende, "NOR40172961", linkErb `verteileElternPaar⟩
  | .hEinerGeschwister => ⟨"h-einer-g", "Der lebende Elternteil:\ndie Hälfte. Die andere\nHälfte geht an die\nKinder und Enkel des\nverstorbenen\nElternteils\n(Geschwister, Nichten,\nNeffen).", .ende, "NOR40172961", linkErb `verteileElternPaar⟩
  | .hEinerAllein => ⟨"h-einer-a", "Der lebende\nElternteil erbt\nalles.", .ende, "NOR40172963", linkErb `verteileElternPaar⟩
  | .geschwister => ⟨"geschwister", "Geschwister erben, für\nein verstorbenes\nGeschwister dessen\nKinder. Jede\nElternseite hat die\nHälfte. Halbgeschwister\nbekommen nur aus ihrer\nSeite. Gibt es auf\neiner Seite niemanden,\ngeht sie an die andere.", .ende, "NOR40172962", linkErb `verteileElternPaar⟩
  | .weiterFern => ⟨"weiter-fern", "Weiter: Bild 4\n(weitere\nVerwandte,\nLebensgefährte,\nStaat)", .ende, "NOR40172964", linkErb `verteileDritteLinie⟩
  | .dritte => ⟨"dritte", "Großeltern, Onkel,\nTanten und deren\nNachkommen erben. Jede\nElternseite zählt zur\nHälfte. Die genauen\nTeile rechnet der\nNotar.", .ende, "NOR40172964", linkErb `verteileDritteLinie⟩
  | .vierte => ⟨"vierte", "Die Urgroßeltern erben.\nIhre Kinder (Großonkel,\nGroßtanten) erben\nnicht.", .ende, "NOR40172967", linkErb `verteileVierteLinie⟩
  | .lg => ⟨"lg", "Dann erbt die\nLebensgefährtin oder\nder Lebensgefährte\nalles. Der Notar prüft\ndie drei Jahre.", .ende, "NOR40173044", linkErb `LebensgefaehrtenStatus.erbberechtigt748⟩
  | .vermaechtnis => ⟨"vermaechtnis", "Die Bedachten werden\nwie Erben behandelt, im\nVerhältnis. Fragen Sie\nden Notar.", .ende, "NOR40173045", docs `AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis `AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis.erbrecht749⟩
  | .staat => ⟨"staat", "Gibt es niemanden, darf\nder Bund das Vermögen\nan sich nehmen. Melden\nSie sich beim Notar,\nwenn Sie Ansprüche\nhaben könnten.", .ende, "NOR40173051", linkErb `gesetzlicheErbfolge⟩
  | .keinWohnrecht => ⟨"kein-wohnrecht", "Dieses Recht haben Sie\nnicht. Wohnen Sie zur\nMiete, gilt etwas\nEigenes: Beim Tod des\nMieters läuft eine\nFrist von 14 Tagen.\nSofort klären.", .ende, "NOR40173041", linkErb `pruefeVorausvermaechtnisWohnrecht⟩
  | .enterbtWohnung => ⟨"enterbt-w", "Offen: Bei wirksamer\nEnterbung fällt das\nRecht weg. Ob der Grund\nträgt, muss der\nbeweisen, der sich\ndarauf beruft. Holen\nSie Rat, ehe Sie\nausziehen oder etwas\nherausgeben.", .ende, "NOR40173041", linkErb `pruefeVorausvermaechtnisWohnrecht⟩
  | .ehewohnung => ⟨"ehewohnung", "Sie dürfen weiter in\nder Ehe- oder\nPartnerwohnung wohnen\nund behalten den\nnötigen Hausrat. Das\ngilt zusätzlich zum\nErbteil. Bei neuer Ehe\nendet das Wohnrecht.", .ende, "NOR40173041", linkHausrat `hausrat745⟩
  | .lgWohnung => ⟨"lg-wohnung", "Sie dürfen noch ein\nJahr ab dem Tod in der\nWohnung bleiben und den\nnötigen Hausrat nutzen.\nWohnen Sie zur Miete,\nläuft für den Vertrag\neine eigene Frist von\n14 Tagen.", .ende, "NOR40173041", linkHausrat `hausrat745⟩
  | .lgOffen => ⟨"lg-offen", "Offen: Ob Sie als\nLebensgefährtin oder\n-gefährte zählen, hängt\nvom Einzelfall ab.\nMelden Sie sich beim\nNotar und fordern Sie\nIhre Rechte bald an.", .ende, "NOR40173041", linkErb `pruefeVorausvermaechtnisWohnrecht⟩

def startDiagramm : Diagramm := zeichnen "Wer erbt ohne Testament? Bild 1: Welcher Weg gilt?" Blatt.kasten startBaum
def partnerDiagramm : Diagramm := zeichnen "Bild 2: Mit Ehe oder eingetragener Partnerschaft" Blatt.kasten partnerBaum
def ohneDiagramm : Diagramm := zeichnen "Bild 3: Ohne Ehe und Partnerschaft" Blatt.kasten ohneBaum
def fernDiagramm : Diagramm := zeichnen "Bild 4: Entferntere Verwandte, Lebensgefährte, Staat" Blatt.kasten fernBaum
def wohnDiagramm : Diagramm := zeichnen "Bild 5: Darf ich in der Wohnung bleiben?" Blatt.kasten wohnBaum

/-! ## Vergleich mit dem Modell -/

/-- Keine Antwort bekannt. -/
def leer : Lage := ⟨.offen, .offen, .offen, .offen, .offen, .offen, .unklar, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen⟩

/-- Die Antworten, die sich aus einem Erbfall des Modells ergeben. -/
def lageAus (f : Erbfall) : Lage :=
  { leer with
    partner := .ofBool f.ehegatte.isSome
    aufgeloest := .ofBool (f.ehegatte.isSome && !hatErbberechtigtenEhegatten f)
    kinder := .ofBool (Stamm.hatErbenListe f.ersteLinie)
    eltern := match f.zweiteLinie.seiteA, f.zweiteLinie.seiteB with
      | .lebend _, .lebend _ => .beide
      | .lebend _, .vorverstorben _ => .einer
      | .vorverstorben _, .lebend _ => .einer
      | .vorverstorben _, .vorverstorben _ => .keiner
    halbseite := match f.zweiteLinie.seiteA, f.zweiteLinie.seiteB with
      | .lebend _, .vorverstorben ks => .ofBool (Stamm.hatErbenListe ks)
      | .vorverstorben ks, .lebend _ => .ofBool (Stamm.hatErbenListe ks)
      | _, _ => .nein
    geschwister := .ofBool f.zweiteLinie.hatErben
    grosseltern := .ofBool f.dritteLinie.hatErben
    urgrosseltern := .ofBool f.vierteLinie.hatErben
    lebensgefaehrte := match f.lebensgefaehrte with
      | some l => .ofBool l.erbberechtigt748
      | none => .nein
    vermaechtnis := .nein }

theorem ehegatte_nicht_bei_verwandten (l : List (Nat × Quote)) :
    ((l.map (fun p => (Erbe.verwandter p.1, p.2))).filter (fun p => p.1 == Erbe.ehegatte)) = [] := by
  induction l with
  | nil => rfl
  | cons a r ih => simp [ih]

/-! Was die Bilder aus den Antworten machen. -/

theorem partner_auswerten (l : Lage) : auswerten l partnerBaum =
    if l.aufgeloest = .ja then .ex else
    match l.kinder with
    | .ja => .ehekinder
    | .offen => .klaeren
    | .nein => match l.eltern with
      | .beide => .eltBeide
      | .einer => .eltEiner
      | .keiner => .eltKeiner
      | .unklar => .klaeren := by
  rcases l with ⟨_, _, _, _, a, k, e, _, _, _, _, _, _, _, _, _⟩
  cases a <;> cases k <;> cases e <;> rfl

theorem ohne_auswerten (l : Lage) : auswerten l ohneBaum =
    match l.kinder with
    | .ja => .kinder
    | .offen => .klaeren
    | .nein => match l.eltern with
      | .beide => .hBeide
      | .einer => (match l.halbseite with | .ja => .hEinerGeschwister | .nein => .hEinerAllein | .offen => .klaeren)
      | .keiner => (match l.geschwister with | .ja => .geschwister | .nein => .weiterFern | .offen => .klaeren)
      | .unklar => .klaeren := by
  rcases l with ⟨_, _, _, _, _, k, e, h, g, _, _, _, _, _, _, _⟩
  cases k <;> cases e <;> cases h <;> cases g <;> rfl

theorem fern_auswerten (l : Lage) : auswerten l fernBaum =
    match l.grosseltern with
    | .ja => .dritte
    | .offen => .klaeren
    | .nein => match l.urgrosseltern with
      | .ja => .vierte
      | .offen => .klaeren
      | .nein => match l.lebensgefaehrte with
        | .ja => .lg
        | .offen => .lgOffen
        | .nein => match l.vermaechtnis with
          | .ja => .vermaechtnis
          | .nein => .staat
          | .offen => .klaeren := by
  rcases l with ⟨_, _, _, _, _, _, _, _, _, g, u, lg, v, _, _, _⟩
  cases g <;> cases u <;> cases lg <;> cases v <;> rfl

/-- **Satz (§§ 744, 746):** Mit erbberechtigtem Ehegatten passt das Ergebnis von Bild 2 für jeden Erbfall zum Modell: ein Drittel neben Kindern, zwei Drittel neben beiden Eltern, fünf Sechstel neben einem, sonst alles. -/
theorem partner_wie_modell (f : Erbfall) (h : hatErbberechtigtenEhegatten f = true) :
    match auswerten (lageAus f) partnerBaum with
    | .ehekinder => (erbquoteVon .ehegatte (gesetzlicheErbfolge f)).gleich Quote.drittel
    | .eltBeide => (erbquoteVon .ehegatte (gesetzlicheErbfolge f)).gleich Quote.zweiDrittel
    | .eltEiner => (erbquoteVon .ehegatte (gesetzlicheErbfolge f)).gleich Quote.fuenfSechstel
    | .eltKeiner => (erbquoteVon .ehegatte (gesetzlicheErbfolge f)).gleich Quote.eins
    | _ => False := by
  have ha : (lageAus f).aufgeloest = .nein := by simp [lageAus, h, Wertung.ofBool]
  have hk' : (lageAus f).kinder = .ofBool (Stamm.hatErbenListe f.ersteLinie) := rfl
  rw [partner_auswerten, ha, hk']
  cases hk : Stamm.hatErbenListe f.ersteLinie
  · cases hA : f.zweiteLinie.seiteA <;> cases hB : f.zweiteLinie.seiteB <;>
      simp [Wertung.ofBool, lageAus, hA, hB, gesetzlicheErbfolge, h, hk, erbquoteVon] <;> decide
  · have : erbquoteVon .ehegatte (gesetzlicheErbfolge f) = Quote.summe [Quote.drittel] := by
      simp [erbquoteVon, gesetzlicheErbfolge, h, hk, ehegatte_nicht_bei_verwandten]
    simp [Wertung.ofBool, this]
    decide

/-- **Satz (§§ 732 bis 737):** Ohne erbberechtigten Ehegatten führt Bild 3 bei Nachkommen zu ‚Kinder‘, sonst je nach Eltern zu den Ergebnissen, die die Verteilung des Modells ergibt: Kinder erben
alles; leben beide Eltern, sind es zwei Hälften; lebt einer ohne andere Nachkommen des toten Elternteils, erbt er allein. -/
theorem ohnePartner_wie_modell (f : Erbfall) (h : hatErbberechtigtenEhegatten f = false) :
    match auswerten (lageAus f) ohneBaum with
    | .kinder => gesetzlicheErbfolge f = (verteileStaemme Quote.eins f.ersteLinie).map (fun p => (.verwandter p.1, p.2))
    | .hBeide => ∀ a b, f.zweiteLinie = ⟨.lebend a, .lebend b⟩ →
        (gesetzlicheErbfolge f).map (·.1) = [.verwandter a, .verwandter b] ∧ (gesetzlicheErbfolge f).all (fun p => decide (p.2.gleich Quote.halb)) = true
    | .hEinerAllein => ∀ a, f.zweiteLinie = ⟨.lebend a, .vorverstorben []⟩ → (gesetzlicheErbfolge f).map (·.1) = [.verwandter a] ∧
        (gesetzlicheErbfolge f).all (fun p => decide (p.2.gleich Quote.eins)) = true
    | .hEinerGeschwister => f.zweiteLinie.hatErben = true
    | .geschwister => f.zweiteLinie.hatErben = true ∧ gesetzlicheErbfolge f = (verteileElternPaar Quote.eins f.zweiteLinie).map (fun p => (.verwandter p.1, p.2))
    | .weiterFern => f.zweiteLinie.hatErben = false
    | _ => False := by
  have hk' : (lageAus f).kinder = .ofBool (Stamm.hatErbenListe f.ersteLinie) := rfl
  have e2 : f.zweiteLinie.hatErben = (f.zweiteLinie.seiteA.hatErben || f.zweiteLinie.seiteB.hatErben) := rfl
  rw [ohne_auswerten, hk']
  cases hk : Stamm.hatErbenListe f.ersteLinie
  · cases hA : f.zweiteLinie.seiteA with
    | lebend a =>
      cases hB : f.zweiteLinie.seiteB with
      | lebend b =>
        simp only [Wertung.ofBool, lageAus, hA, hB]
        intro a' b' e
        have hz : f.zweiteLinie.hatErben = true := by simp [e2, hA, ElternKnoten.hatErben]
        have : gesetzlicheErbfolge f = [(.verwandter a', Quote.mul Quote.halb Quote.eins), (.verwandter b', Quote.mul Quote.halb Quote.eins)] := by
          simp only [gesetzlicheErbfolge, h, hk, hz, Bool.false_eq_true, ite_false, ite_true]
          rw [e]; rfl
        rw [this]
        exact ⟨rfl, rfl⟩
      | vorverstorben ks =>
        cases hks : Stamm.hatErbenListe ks
        · simp only [Wertung.ofBool, lageAus, hA, hB, hks]
          intro a' e
          have hz : f.zweiteLinie.hatErben = true := by simp [e2, hA, ElternKnoten.hatErben]
          have : gesetzlicheErbfolge f = [(.verwandter a', Quote.eins)] := by
            simp only [gesetzlicheErbfolge, h, hk, hz, Bool.false_eq_true, ite_false, ite_true]
            rw [e]; rfl
          rw [this]
          exact ⟨rfl, rfl⟩
        · simp only [Wertung.ofBool, lageAus, hA, hB, hks]
          simp [e2, hA, ElternKnoten.hatErben]
    | vorverstorben ks =>
      cases hB : f.zweiteLinie.seiteB with
      | lebend b =>
        cases hks : Stamm.hatErbenListe ks
        · simp only [Wertung.ofBool, lageAus, hA, hB, hks]
          intro a' e
          rw [e] at hA
          exact absurd hA (by simp)
        · simp only [Wertung.ofBool, lageAus, hA, hB, hks]
          simp [e2, hB, ElternKnoten.hatErben]
      | vorverstorben ks' =>
        have hg : (lageAus f).geschwister = .ofBool f.zweiteLinie.hatErben := rfl
        cases hz : f.zweiteLinie.hatErben
        · rw [hz] at hg
          simp [Wertung.ofBool, lageAus, hA, hB, hz]
        · rw [hz] at hg
          simp only [Wertung.ofBool, lageAus, hA, hB, hz]
          refine ⟨trivial, ?_⟩
          simp [gesetzlicheErbfolge, h, hk, hz]
  · simp [Wertung.ofBool, gesetzlicheErbfolge, h, hk]

/-- **Satz (§§ 738 bis 741, 748, 750):** Ohne Ehegatte, Kinder und Eltern samt Geschwistern folgt Bild 4 dem Modell: dritte, vierte Linie, dann der Lebensgefährte, dann der Bund (ohne Vermächtnis). -/
theorem ferner_wie_modell (f : Erbfall) (h : hatErbberechtigtenEhegatten f = false) (h1 : Stamm.hatErbenListe f.ersteLinie = false)
    (h2 : f.zweiteLinie.hatErben = false) :
    match auswerten (lageAus f) fernBaum with
    | .dritte => gesetzlicheErbfolge f = (verteileDritteLinie Quote.eins f.dritteLinie).map (fun p => (.verwandter p.1, p.2))
    | .vierte => gesetzlicheErbfolge f = (verteileVierteLinie Quote.eins f.vierteLinie).map (fun p => (.verwandter p.1, p.2))
    | .lg => gesetzlicheErbfolge f = [(.lebensgefaehrte, Quote.eins)]
    | .staat => gesetzlicheErbfolge f = [(.bund, Quote.eins)]
    | _ => False := by
  have e3 : (lageAus f).grosseltern = .ofBool f.dritteLinie.hatErben := rfl
  have e4 : (lageAus f).urgrosseltern = .ofBool f.vierteLinie.hatErben := rfl
  have e5 : (lageAus f).vermaechtnis = .nein := rfl
  rw [fern_auswerten, e3, e4, e5]
  cases h3 : f.dritteLinie.hatErben
  · cases h4 : f.vierteLinie.hatErben
    · cases hl : f.lebensgefaehrte with
      | none =>
        have e6 : (lageAus f).lebensgefaehrte = .nein := by simp [lageAus, hl]
        rw [e6]
        simp [Wertung.ofBool, gesetzlicheErbfolge, h, h1, h2, h3, h4, hl]
      | some l =>
        cases hb : l.erbberechtigt748
        · have e6 : (lageAus f).lebensgefaehrte = .nein := by simp [lageAus, hl, hb, Wertung.ofBool]
          rw [e6]
          simp [Wertung.ofBool, gesetzlicheErbfolge, h, h1, h2, h3, h4, hl, hb]
        · have e6 : (lageAus f).lebensgefaehrte = .ja := by simp [lageAus, hl, hb, Wertung.ofBool]
          rw [e6]
          simp [Wertung.ofBool, gesetzlicheErbfolge, h, h1, h2, h3, h4, hl, hb]
    · simp [Wertung.ofBool, gesetzlicheErbfolge, h, h1, h2, h3, h4]
  · simp [Wertung.ofBool, gesetzlicheErbfolge, h, h1, h2, h3]

/-- **Satz (§ 744 Abs 1 Satz 2):** Neben Ehegatte und einem lebenden Elternteil bekommen die Geschwister nichts. -/
theorem geschwister_neben_ehegatte_nichts :
    let f : Erbfall := ⟨some ⟨true, false, false, false⟩, [], ⟨.lebend 1, .vorverstorben [.lebend 2]⟩, leereDritteLinie, leereVierteLinie, none⟩
    auswerten (lageAus f) partnerBaum = .eltEiner ∧ (erbquoteVon (.verwandter 2) (gesetzlicheErbfolge f)).gleich Quote.null := by
  decide

/-- **Satz (§ 745):** Bild 5 endet für Ehegatten ohne Auflösung und Enterbung beim Wohnrecht, wie das Modell (Wohnrecht und erforderlicher Hausrat); für den Lebensgefährten nach drei Jahren beim befristeten. -/
theorem wohnung_wie_modell :
    let e : EhegattenStatus := ⟨true, false, false, false⟩
    let f : Erbfall := ⟨some e, [], leereZweiteLinie, leereDritteLinie, leereVierteLinie, none⟩
    let g : Erbfall := ⟨none, [], leereZweiteLinie, leereDritteLinie, leereVierteLinie, some ⟨true, false⟩⟩
    auswerten { leer with selbstPartner := .ja, aufgeloest := .nein, enterbt := .nein } wohnBaum = .ehewohnung ∧
    pruefeVorausvermaechtnisWohnrecht f = .ehegatteUnbefristet ∧ hausrat745 (some e) none .ja = .ja ∧
    auswerten { leer with selbstPartner := .nein, lgDrei := .ja } wohnBaum = .lgWohnung ∧
    pruefeVorausvermaechtnisWohnrecht g = .lebensgefaehrteBefristet12Monate ∧ hausrat745 none (some ⟨true, false⟩) .ja = .ja ∧
    auswerten { leer with selbstPartner := .ja, aufgeloest := .ja } wohnBaum = .keinWohnrecht ∧
    pruefeVorausvermaechtnisWohnrecht { f with ehegatte := some ⟨false, false, false, false⟩ } = .keines ∧
    auswerten { leer with selbstPartner := .ja, aufgeloest := .nein, enterbt := .ja } wohnBaum = .enterbtWohnung ∧
    pruefeVorausvermaechtnisWohnrecht { f with ehegatte := some ⟨true, false, true, false⟩ } = .keines := by
  decide

/-- **Satz (Startbild):** Ein Testament, ein Ausland oder ein Todesfall vor 2017 führt nie zu einer Quote; unbekannt bleibt nie ein Ergebnis mit Quote. -/
theorem start_vorsichtig (l : Lage) (h : l.testament ≠ .nein ∨ l.oesterreich ≠ .ja ∨ l.nachReform ≠ .ja) :
    auswerten l startBaum = .testament ∨ auswerten l startBaum = .ausland ∨ auswerten l startBaum = .alt := by
  rcases l with ⟨t, o, n, p, _, _, _, _, _, _, _, _, _, _, _, _⟩
  cases t <;> cases o <;> cases n <;> cases p <;> simp_all [startBaum, sicherNein, nurJa, Baum.fragen3, auswerten, Frage.dreifach, stelle]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem jedes_blatt :
    [({ leer with testament := .ja }, startBaum), ({ leer with testament := .nein, oesterreich := .nein }, startBaum),
      ({ leer with testament := .nein, oesterreich := .ja, nachReform := .nein }, startBaum), ({ leer with testament := .nein, oesterreich := .ja, nachReform := .ja, partner := .ja }, startBaum),
      ({ leer with testament := .nein, oesterreich := .ja, nachReform := .ja, partner := .nein }, startBaum), ({ leer with testament := .nein, oesterreich := .ja, nachReform := .ja }, startBaum),
      ({ leer with aufgeloest := .ja }, partnerBaum), ({ leer with kinder := .ja }, partnerBaum), ({ leer with kinder := .nein, eltern := .beide }, partnerBaum),
      ({ leer with kinder := .nein, eltern := .einer }, partnerBaum), ({ leer with kinder := .nein, eltern := .keiner }, partnerBaum),
      ({ leer with kinder := .ja }, ohneBaum), ({ leer with kinder := .nein, eltern := .beide }, ohneBaum), ({ leer with kinder := .nein, eltern := .einer, halbseite := .ja }, ohneBaum),
      ({ leer with kinder := .nein, eltern := .einer, halbseite := .nein }, ohneBaum), ({ leer with kinder := .nein, eltern := .keiner, geschwister := .ja }, ohneBaum),
      ({ leer with kinder := .nein, eltern := .keiner, geschwister := .nein }, ohneBaum),
      ({ leer with grosseltern := .ja }, fernBaum), ({ leer with grosseltern := .nein, urgrosseltern := .ja }, fernBaum),
      ({ leer with grosseltern := .nein, urgrosseltern := .nein, lebensgefaehrte := .ja }, fernBaum),
      ({ leer with grosseltern := .nein, urgrosseltern := .nein, lebensgefaehrte := .nein, vermaechtnis := .ja }, fernBaum),
      ({ leer with grosseltern := .nein, urgrosseltern := .nein, lebensgefaehrte := .nein, vermaechtnis := .nein }, fernBaum),
      ({ leer with selbstPartner := .ja, aufgeloest := .ja }, wohnBaum), ({ leer with selbstPartner := .ja, enterbt := .ja }, wohnBaum),
      ({ leer with selbstPartner := .ja }, wohnBaum), ({ leer with selbstPartner := .nein, lgDrei := .ja }, wohnBaum), ({ leer with selbstPartner := .nein }, wohnBaum)].map
        (fun p => auswerten p.1 p.2) =
      [.testament, .ausland, .alt, .weiterPartner, .weiterOhne, .klaeren, .ex, .ehekinder, .eltBeide, .eltEiner, .eltKeiner, .kinder, .hBeide, .hEinerGeschwister, .hEinerAllein, .geschwister, .weiterFern,
        .dritte, .vierte, .lg, .vermaechtnis, .staat, .keinWohnrecht, .enterbtWohnung, .ehewohnung, .lgWohnung, .lgOffen] := by
  decide

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt, der Anfang ist die erste Frage, kein Offen-Kasten bleibt unsichtbar. -/
theorem bilder_wohlgeformt :
    ([startDiagramm, partnerDiagramm, ohneDiagramm, fernDiagramm, wohnDiagramm].all fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧
    [startDiagramm, partnerDiagramm, ohneDiagramm, fernDiagramm, wohnDiagramm].map (fun d => (d.knoten.head?.map (·.id))) =
      [some "s-test", some "p-aus", some "o-kinder", some "f-gross", some "w-selbst"] ∧
    offeneGezeichnet Blatt.kasten bilder = true := by
  decide +kernel

end AustrianLawLean.ABGB.DiagrammErbfolge

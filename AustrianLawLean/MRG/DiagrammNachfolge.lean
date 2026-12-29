import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Eintritt
import AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege
import AustrianLawLean.WGG.Wiedervermietung
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbaum ‚Mieter gestorben oder Wohnung weitergeben: Wer darf bleiben?‘

Vier Bilder (dazu § 20 Abs 1 Z 1 lit b und c WGG, `NOR40244831`; 3 Ob 241/14h): (1) Gelten die Regeln, (2) Eintritt nach dem Tod des Hauptmieters (§ 14 MRG, `NOR40080536`; § 1116a ABGB, `NOR12018846`); (2b) der Lebensgefährte (§ 14 Abs 3 Satz 2); (3) die Miete nach dem Eintritt oder der
Abtretung (§ 46 MRG, `NOR40080544`); (4) Abtretung zu Lebzeiten (§ 12 MRG, `NOR40080533`). Eingetragene Partner stehen Ehegatten gleich (§ 43 Abs 1 Z 10 EPG, `NOR40233249`). Stand 29. Dezember 2026.
Die Weichen kommen aus `MRG.Eintritt` und `MRG.BestimmungenBestehendeMietvertraege`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Steht alles fest (außerhalb der Ausnahme), sagen die Bilder 1 bis 2b ‚Sie treten ein‘ genau dann, wenn das Modell ‚ja‘ rechnet, und sonst verneint auch das Modell
  (`eintritt_ja_wie_modell`, `eintritt_nein_wie_modell`).

## Zweifel

* Die Grenze des § 46 Abs 2 bei Bauvereinigungen ist eigen (§ 20 Abs 1 Z 1 lit b WGG: nach Maßgabe der §§ 13 Abs 4 und 6, 39 Abs 18 Z 2;
  RS0133811 nur zu § 13 Abs 6): Das Bild nennt dort keinen Betrag.
* Die 14 Tage rechnet der Kasten ohne Verschiebung bei Wochenende oder Feiertag (früherer Tag).

## Nicht modelliert

* Die Verlassenschaft, die Rechte anderer Erben, der Eintritt nach §§ 87, 88 EheG, Geschäftsräume, Wohnungseigentum (§ 14 WEG), Genossenschaftsmitgliedschaft.
* § 12 Abs 2: Ab welchem Zinstermin der Vermieter die Folgen der Abtretung geltend machen kann.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Eintritt und Abtretung als Entscheidungsbaum (§§ 12, 14, 46 MRG; § 1116a ABGB) | `eintritt_nein_wie_modell`, `eintritt_ja_wie_modell`, `abtretung_wie_modell`, `miete_nachfolge_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammNachfolge

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein ausnahmeText linkGeltung)
open AustrianLawLean.MRG.Eintritt (Person Wohnung Verhaeltnis trittEin abtretungBerechtigt absteigendeAusgeschlossen)
open AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege (betraegeAb2026 zins46 Eintretende Zins46)

def linkE (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Eintritt (`AustrianLawLean.MRG.Eintritt ++ n)
def linkB : String := docs `AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege `AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege.zins46
def linkT : String := docs `AustrianLawLean.ABGB.BestandErneuerung `AustrianLawLean.ABGB.BestandErneuerung.loesbarNachTod1116a

/-! ## Erstes Bild: Eintritt nach dem Tod -/

/-- Lage zum Eintritt; alles darf unbekannt sein. -/
structure LageT where
  /-- Stehen Sie selbst im Vertrag, oder war die verstorbene Person nur Untermieter? -/
  fremd : Wertung := .offen
  /-- Genossenschaftsvertrag nach § 20 Abs 1 Z 1 lit c WGG (Heim, Betreuung, Pflege, vor Sanierung)? -/
  litC : Wertung := .offen
  gbv : Wertung := .offen
  ausnahme : Wertung := .offen
  verhaeltnis : Verhaeltnis := .sonstige
  /-- Ist das Verhältnis zum Verstorbenen klar? (`nein`: keine der genannten Personen.) -/
  imKreis : Wertung := .offen
  haushalt : Wertung := .offen
  wohnbeduerfnis : Wertung := .offen
  /-- Betreute Seniorenwohnung mit Grundversorgung, Mieter bei Vertrag schon 60? -/
  senioren : Wertung := .offen
  verzichtet : Wertung := .offen
  /-- Lebensgefährte: mindestens drei Jahre in der Wohnung oder gemeinsam bezogen? -/
  dreiJahre : Wertung := .offen
  wirtschaft : Wertung := .offen

/-- Die Person, die das Modell prüft. -/
def person (l : LageT) : Person :=
  { verhaeltnis := l.verhaeltnis, haushaltJahre := 0, gemeinsamerHaushalt := l.haushalt ≠ .nein, gemeinsamBezogen := l.dreiJahre = .ja,
    dringendesWohnbeduerfnis := l.wohnbeduerfnis, wirtschaftsgemeinschaft := l.wirtschaft, verzichtetBinnen14Tagen := l.verzichtet = .ja }

def wohnung (l : LageT) : Wohnung :=
  { seniorenwohnung := l.senioren = .ja, grundversorgungVereinbart := l.senioren = .ja, hauptmieterBeiAbschlussMindestens60 := l.senioren = .ja }

inductive BlattT where
  | nichtHier
  | weiter
  | ausnahme
  | keinKreis
  | keinHaushalt
  | keinBedarf
  | lgBild
  | ausgeschlossen
  | verzichtet
  | eintritt
  deriving DecidableEq, Repr

/-- Die Frage nach der Ablehnung binnen 14 Tagen; danach `weiter`. -/
def ablehnFrage (weiter : Baum LageT BlattT) : Baum LageT BlattT :=
  nurJa "verz" "Haben Sie dem Vermieter\nbinnen 14 Tagen gesagt\noder geschrieben, dass\nSie nicht bleiben?" (fun l => l.verzichtet = .ja) "NOR40080536" (linkE `ablehnung_verhindert_eintritt) (.blatt .verzichtet) weiter

/-- Die letzten Fragen für alle außer Lebensgefährten: betreute Seniorenwohnung (nur Kinder und Enkel), dann die Ablehnung. -/
def rest (weiter : Baum LageT BlattT) : Baum LageT BlattT :=
  nurJa "senior" "Sind Sie Kind oder Enkel\nund es war eine betreute\nSeniorenwohnung (Mieter\nbeim Vertrag schon 60)?" (fun l => l.senioren = .ja && l.verhaeltnis = .verwandterAbsteigend) "NOR40080536" (linkE `seniorenwohnung_absteigende_ausgeschlossen) (.blatt .ausgeschlossen)
    (ablehnFrage weiter)

def haushaltFragen (weiter : Baum LageT BlattT) : Baum LageT BlattT :=
  sicherNein "haus" "Haben Sie bis zuletzt\nmit dem Verstorbenen in\nder Wohnung gelebt? (Ein\nSpitalsaufenthalt\nbeendet das meist\nnicht.)" LageT.haushalt "NOR40080536" (linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt) (.blatt .keinHaushalt)
    (nurJa "bedarf" "Haben Sie sicher eine\nandere, ausreichende\nWohnung, in die Sie\nziehen können?" (fun l => l.wohnbeduerfnis = .nein) "NOR40080536" (linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt) (.blatt .keinBedarf) weiter)

/-- Die Fragen nach Personenkreis, Haushalt und Lebensgefährten; `lg` steht an der Stelle der Fragen an Lebensgefährten. -/
def kreisFragen (lg : Baum LageT BlattT) : Baum LageT BlattT :=
  sicherNein "kreis" "Sind Sie Ehe- oder\nPartnerperson\n(eingetragen),\nLebensgefährte, in\ngerader Linie verwandt\n(Kinder, Eltern usw.),\nSchwester oder Bruder?" LageT.imKreis "NOR40080536" (linkE `eintrittsberechtigt) (.blatt .keinKreis)
    (haushaltFragen
      (nurJa "lg" "Sind Sie Lebensgefährtin\noder Lebensgefährte\n(nicht verheiratet,\nnicht eingetragen)?" (fun l => l.verhaeltnis = .lebensgefaehrte) "NOR40080536" (linkE `istLebensgefaehrte) lg
        (rest (.blatt .eintritt))))

/-- Die Fragen, ob der Baum passt und die Regeln gelten (gemeinnützig vor den Ausnahmen); danach `weiter`. -/
def geltungKern (weiter : Baum LageT BlattT) : Baum LageT BlattT :=
  nurJa "fremd" "Stehen Sie selbst im\nMietvertrag, oder war\ndie verstorbene Person\nnur Untermieterin oder\nUntermieter?" (fun l => l.fremd = .ja) "NOR40080536" (linkE `eintrittsfrage) (.blatt .nichtHier)
    (nurJa "gbv" "Genossenschafts- oder\ngemeinnützige Wohnung?\n(Dann gelten diese\nRegeln auch im kleinen\nHaus.)" (fun l => l.gbv = .ja) "NOR40244831" linkGeltung
      (sicherNein "litc" "Vertrag für Heim,\nBetreuung, Pflege (auch\nAngehörige), Gastplatz\nim Studentenheim oder\nvor einer Sanierung?" LageT.litC "NOR40244831" (linkE `paragraf12bis14Gilt) weiter (.blatt .ausnahme))
      (sicherNein "ausnahme" ausnahmeText LageT.ausnahme "NOR40105099" linkGeltung weiter (.blatt .ausnahme)))

def lgBaum : Baum LageT BlattT :=
  sicherNein "drei" "Haben Sie mindestens\ndrei Jahre in der\nWohnung zusammengelebt,\noder sind Sie gemeinsam\neingezogen?" LageT.dreiJahre "NOR40080536" (linkE `istLebensgefaehrte) (.blatt .keinKreis)
    (sicherNein "wirt" "Haben Sie wie ein\nEhepaar zusammen\ngewirtschaftet\n(Alltagskosten\ngemeinsam)?" LageT.wirtschaft "NOR40080536" (linkE `istLebensgefaehrte) (.blatt .keinKreis)
      (ablehnFrage (.blatt .eintritt)))

/-- Der ganze Baum aus den Bildern 1, 2 und 2b. -/
def eintrittBaum : Baum LageT BlattT := geltungKern (kreisFragen lgBaum)
def geltungBildBaum : Baum LageT BlattT := geltungKern (.blatt .weiter)
def eintrittBildBaum : Baum LageT BlattT := kreisFragen (.blatt .lgBild)

def BlattT.kasten : BlattT → Kasten
  | .nichtHier => ⟨"t-nichthier", "Offen: Dieses Bild passt\ndann nicht. Wer selbst\nim Vertrag steht, bleibt\nMieter. Nach dem Tod von\nUntermietern gibt es\nkeinen Eintritt. Lassen\nSie klären, wer kündigen\ndarf.", .ende, "NOR40080536", linkE `eintrittsfrage⟩
  | .weiter => ⟨"t-weiter", "Weiter mit Bild 2: Darf\nich bleiben?", .ende, "NOR40080536", linkE `eintrittsberechtigt⟩
  | .ausnahme => ⟨"t-ausnahme", "Offen: Gilt eine\nAusnahme, gibt es keinen\nEintritt; Erben und\nVermieter können\nkündigen. Gilt keine,\nsind Sie von selbst\nMieter und haften.\nWollen Sie das nicht:\nbinnen 14 Tagen ab dem\nTod dem Vermieter sagen\n(Nachweis). Sofort\nberaten lassen.", .ende, "NOR12018846", linkT⟩
  | .keinKreis => ⟨"t-kreis", "Sie treten nicht ein.\nTritt niemand sonst ein,\ngeht der Vertrag an die\nErben; der Vermieter\nkann über das Gericht\nkündigen. Nichts\nunterschreiben. Wollen\nSie nicht bleiben:\ntrotzdem binnen 14 Tagen\nablehnen.", .ende, "NOR40080536", linkE `eintrittsberechtigt⟩
  | .keinHaushalt => ⟨"t-haushalt", "Offen: Ohne gemeinsamen\nHaushalt kein Eintritt.\nIm Zweifel beraten\nlassen; wollen Sie nicht\nbleiben, trotzdem binnen\n14 Tagen ablehnen.", .ende, "NOR40080536", linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt⟩
  | .keinBedarf => ⟨"t-bedarf", "Offen: Ohne dringendes\nWohnbedürfnis kein\nEintritt. Prüfen Sie, ob\ndie andere Wohnung\nwirklich gesichert und\nzumutbar ist. Wollen Sie\nnicht bleiben: trotzdem\nbinnen 14 Tagen\nablehnen.", .ende, "NOR40080536", linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt⟩
  | .lgBild => ⟨"t-lg", "Weiter mit Bild 2b:\nLebensgefährten.", .ende, "NOR40080536", linkE `istLebensgefaehrte⟩
  | .ausgeschlossen => ⟨"t-senior", "Kein Eintritt: In der\nbetreuten\nSeniorenwohnung sind\nKinder und Enkel\nausgeschlossen.", .ende, "NOR40080536", linkE `seniorenwohnung_absteigende_ausgeschlossen⟩
  | .verzichtet => ⟨"t-verz", "Sie treten nicht ein:\nSie haben rechtzeitig\nabgelehnt. Heben Sie den\nNachweis auf.", .ende, "NOR40080536", linkE `ablehnung_verhindert_eintritt⟩
  | .eintritt => ⟨"t-eintritt", "Offen: Passt das so,\nsind Sie von selbst\nMieter und haften für\nMiete und Schulden aus\ndem Vertrag (mehrere:\njede Person für alles).\nNicht bleiben: binnen 14\nTagen ab dem Tod dem\nVermieter sagen, auch\nwenn Sie spät davon\nerfahren. Am besten\nschriftlich mit\nNachweis.", .ende, "NOR40080536", linkE `verzichtFristEnde⟩

/-! ## Zweites Bild: Die Miete nach dem Eintritt -/

/-- Lage zur Miete. -/
structure LageM where
  /-- Bestand der Mietvertrag schon am 1. März 1994? -/
  altvertrag : Wertung := .offen
  /-- Tritt eine Ehe- oder Partnerperson, Lebensgefährte oder minderjähriges Kind ein (auch zusammen mit anderen)? -/
  naheGenannt : Wertung := .offen
  /-- Genossenschafts- oder gemeinnützige Wohnung? -/
  gbv : Wertung := .offen
  /-- Offene Investitionsansprüche aus der Zeit vor 1994, die der Vermieter nicht zahlt? -/
  ersatzOffen : Wertung := .offen

inductive BlattM where
  | keineErhoehung
  | gleich
  | eigeneGrenze
  | ersatz
  | erhoehung
  deriving DecidableEq, Repr

def mieteBaum : Baum LageM BlattM :=
  sicherNein "alt" "Gab es den Mietvertrag\nschon am 1. März 1994?" LageM.altvertrag "NOR40080544" linkB (.blatt .keineErhoehung)
    (nurJa "nah" "Treten Ehe- oder\nPartnerperson,\nLebensgefährte oder ein\nminderjähriges Kind ein\n(auch mit anderen)?" (fun l => l.naheGenannt = .ja) "NOR40080544" linkB (.blatt .gleich)
      (sicherNein "gbvm" "Genossenschafts- oder\ngemeinnützige Wohnung?" LageM.gbv "NOR40244831" linkGeltung
        (nurJa "ers" "Hat der Vorgänger vor\nMärz 1994 investiert,\nund Sie verlangen dafür\nErsatz, den der\nVermieter nicht zahlt?" (fun l => l.ersatzOffen = .ja) "NOR40080544" linkB (.blatt .ersatz) (.blatt .erhoehung))
        (.blatt .eigeneGrenze)))

def BlattM.kasten : BlattM → Kasten
  | .keineErhoehung => ⟨"e-keine", "Wegen des Eintritts oder\nder Abtretung darf der\nVermieter nicht erhöhen.\nDie Wertsicherung laut\nVertrag gilt weiter.", .ende, "NOR40080544", linkB⟩
  | .gleich => ⟨"e-gleich", "Die Miete bleibt.\nErhöhen darf er erst,\nwenn Ehe- oder\nPartnerperson und\nLebensgefährte\nausgezogen sind und\nKinder ausgezogen oder\nvolljährig geworden\nsind.", .ende, "NOR40080544", linkB⟩
  | .eigeneGrenze => ⟨"e-gbv", "Offen: Bei\nGenossenschaften gilt\neine eigene Grenze, die\nauch höher sein kann.\nEin Verlangen prüfen\nlassen; Einspruch bei\nGericht oder\nSchlichtungsstelle\nbinnen 3 Jahren ab dem\nSchreiben.", .ende, "NOR40244831", linkGeltung⟩
  | .ersatz => ⟨"e-ersatz", "Offen: Solange der\nErsatz offen ist, darf\ner nicht anheben.\nBeraten lassen.", .ende, "NOR40080544", linkB⟩
  | .erhoehung => ⟨"e-hoch", "Offen: Er darf anheben\n(auch bis 3 Jahre\nrückwirkend), bis zur\nzulässigen Miete,\nhöchstens 4,51 € je m²\n(Stand 2026), nur wenn\ndie alte Miete niedriger\nist, mit schriftlichem\nVerlangen. Prüfen; zu\nhoch: binnen 3 Jahren ab\ndem Schreiben bei\nGericht oder\nSchlichtungsstelle.", .ende, "NOR40080544", linkB⟩

/-! ## Drittes Bild: Zu Lebzeiten weitergeben -/

/-- Lage zur Abtretung. -/
structure LageA where
  /-- Genossenschaftsvertrag nach § 20 Abs 1 Z 1 lit c WGG? -/
  litC : Wertung := .offen
  /-- Ziehen Sie selbst aus? -/
  zieht : Wertung := .offen
  /-- Gilt das MRG voll, oder ist es eine gemeinnützige Wohnung? -/
  voll : Wertung := .offen
  verhaeltnis : Verhaeltnis := .sonstige
  /-- Zwei Jahre (Geschwister fünf) zusammen gewohnt, oder gemeinsam bezogen, seit Hochzeit oder Geburt? -/
  dauer : Wertung := .offen

inductive BlattA where
  | bleiben
  | vertrag
  | abtretbar
  | zuKurz
  | andere
  deriving DecidableEq, Repr

/-- Eltern, Großeltern, Ehegatten, Kinder und Enkel. -/
def nahe (v : Verhaeltnis) : Bool := v = .ehegatte || v = .verwandterAufsteigend || v = .verwandterAbsteigend

def abtretenBaum : Baum LageA BlattA :=
  sicherNein "aus" "Ziehen Sie selbst aus\nder Wohnung aus?" LageA.zieht "NOR40080533" (linkE `abtretungBerechtigt) (.blatt .bleiben)
    (nurJa "voll" "Gilt das\nMietrechtsgesetz voll,\noder ist es eine\ngemeinnützige Wohnung?\n(siehe Miethöhe, Bild 1)" (fun l => l.voll = .ja) "NOR40080533" (linkE `abtretungBerechtigt)
      (sicherNein "litc-a" "Genossenschaft und\nVertrag für Heim,\nBetreuung, Pflege oder\nvor einer Sanierung?" LageA.litC "NOR40244831" (linkE `paragraf12bis14Gilt)
       (nurJa "n" "An Ehe- oder\nPartnerperson, Eltern,\nGroßeltern, Kinder oder\nEnkel?" (fun l => nahe l.verhaeltnis) "NOR40080533" (linkE `abtretungBerechtigt)
        (nurJa "d" "Gemeinsamer Haushalt\nseit 2 Jahren? (Oder\ngemeinsam eingezogen,\nEhe- oder Partnerperson\nseit Hochzeit, Kind seit\nGeburt.)" (fun l => l.dauer = .ja) "NOR40080533" (linkE `wohndauerAbtretung) (.blatt .abtretbar) (.blatt .zuKurz))
        (nurJa "g" "An eine Schwester oder\neinen Bruder?" (fun l => l.verhaeltnis = .geschwister) "NOR40080533" (linkE `abtretungBerechtigt)
          (nurJa "d5" "Gemeinsamer Haushalt\nseit 5 Jahren, oder\ngemeinsam eingezogen?" (fun l => l.dauer = .ja) "NOR40080533" (linkE `wohndauerAbtretung) (.blatt .abtretbar) (.blatt .zuKurz))
          (.blatt .andere)))
       (.blatt .vertrag))
      (.blatt .vertrag))

def BlattA.kasten : BlattA → Kasten
  | .bleiben => ⟨"a-bleiben", "Ohne Auszug keine\nAbtretung nach dem\nGesetz. Zum\nUntervermieten siehe den\nBaum Umbauen und\nUntervermieten.", .ende, "NOR40080533", linkE `abtretungBerechtigt⟩
  | .vertrag => ⟨"a-vertrag", "Offen: Dann braucht es\nmeist die Zustimmung des\nVermieters. Schriftlich\nfragen. Die Wohnung\nnicht vorher\nweitergeben:\nKündigungsgefahr.", .ende, "NOR40080533", linkE `abtretungBerechtigt⟩
  | .abtretbar => ⟨"a-ja", "Offen: Sie dürfen\nabtreten, auch ohne\nZustimmung. Beide zeigen\nes dem Vermieter sofort\nan (am besten\nschriftlich). Nicht an\nKinder oder Enkel in\nbetreuten\nSeniorenwohnungen.", .ende, "NOR40080533", linkE `abtretungBerechtigt⟩
  | .zuKurz => ⟨"a-kurz", "Offen: Reicht die Dauer\nnicht, gibt es keine\nAbtretung nach dem\nGesetz. Zustimmung des\nVermieters holen; vorher\nnicht weitergeben\n(Kündigungsgefahr).", .ende, "NOR40080533", linkE `wohndauerAbtretung⟩
  | .andere => ⟨"a-andere", "Lebensgefährten, Freunde\nund andere: kein Recht\nauf Abtretung. Nur mit\nZustimmung des\nVermieters; vorher nicht\nweitergeben.", .ende, "NOR40080533", linkE `lebensgefaehrte_eintritt_nicht_abtretung⟩

/-! ## Die Bilder -/

def geltungDiagramm : Diagramm := zeichnen "Mieter gestorben: gelten diese Regeln?" BlattT.kasten geltungBildBaum
def eintrittDiagramm : Diagramm := zeichnen "Mieter gestorben: darf ich bleiben?" BlattT.kasten eintrittBildBaum
def lgDiagramm : Diagramm := zeichnen "Lebensgefährten: Eintritt" BlattT.kasten lgBaum
def mieteDiagramm : Diagramm := zeichnen "Miete nach Eintritt oder Abtretung" BlattM.kasten mieteBaum
def abtretenDiagramm : Diagramm := zeichnen "Wohnung zu Lebzeiten weitergeben" BlattA.kasten abtretenBaum

/-! ## Sätze -/

/-- Eine Lage außerhalb der Ausnahme, in der alle Angaben feststehen. -/
def fest (v : Verhaeltnis) (ha wb se vz dj wi : Bool) : LageT :=
  let w (b : Bool) : Wertung := if b then .ja else .nein
  { fremd := .nein, litC := .nein, gbv := .nein, ausnahme := .nein, verhaeltnis := v, imKreis := w (v ≠ .sonstige), haushalt := w ha, wohnbeduerfnis := w wb,
    senioren := w se, verzichtet := w vz, dreiJahre := w dj, wirtschaft := w wi }

/-- **Befund:** Stehen alle Angaben fest, sagen die Bilder 1 bis 2b ‚Sie treten ein‘ genau dann, wenn das Modell ‚ja‘ rechnet. -/
theorem eintritt_ja_wie_modell (v : Verhaeltnis) (ha wb se vz dj wi : Bool) :
    auswerten (fest v ha wb se vz dj wi) eintrittBaum = .eintritt ↔
      trittEin (wohnung (fest v ha wb se vz dj wi)) (person (fest v ha wb se vz dj wi)) = .ja := by
  cases v <;> cases ha <;> cases wb <;> cases se <;> cases vz <;> cases dj <;> cases wi <;> decide

/-- **Befund:** Stehen alle Angaben fest und sagen die Bilder 1 bis 2b, dass Sie nicht eintreten, verneint auch das Modell. -/
theorem eintritt_nein_wie_modell (v : Verhaeltnis) (ha wb se vz dj wi : Bool)
    (h : auswerten (fest v ha wb se vz dj wi) eintrittBaum ≠ .eintritt) :
    trittEin (wohnung (fest v ha wb se vz dj wi)) (person (fest v ha wb se vz dj wi)) = .nein := by
  revert h
  cases v <;> cases ha <;> cases wb <;> cases se <;> cases vz <;> cases dj <;> cases wi <;> decide

/-- **Befund:** Die Teilung in drei Bilder ändert kein Ergebnis, wenn die Angaben feststehen. -/
theorem eintritt_geteilt (v : Verhaeltnis) (ha wb se vz dj wi : Bool) :
    auswerten (fest v ha wb se vz dj wi) eintrittBaum = (match auswerten (fest v ha wb se vz dj wi) geltungBildBaum with
      | .weiter => (match auswerten (fest v ha wb se vz dj wi) eintrittBildBaum with
        | .lgBild => auswerten (fest v ha wb se vz dj wi) lgBaum
        | b => b)
      | b => b) := by
  cases v <;> cases ha <;> cases wb <;> cases se <;> cases vz <;> cases dj <;> cases wi <;> decide

/-- **Befund:** Wo nur etwas unbekannt ist, sagt Bild 1 nie ‚Sie treten nicht ein‘: Die offene Angabe führt zum vorsichtigen Ausgang. -/
theorem eintritt_unbekannt_bleibt_offen :
    auswerten ({ ausnahme := .nein } : LageT) eintrittBaum = .eintritt ∧
    auswerten ({ ausnahme := .nein, verhaeltnis := .lebensgefaehrte } : LageT) eintrittBaum = .eintritt ∧
    auswerten ({ } : LageT) eintrittBaum = .ausnahme := by decide

/-- **Befund:** Mit Angaben, die alle feststehen, sagt Bild 3 ‚Sie dürfen abtreten‘ genau dann, wenn das Modell die Abtretung erlaubt
(volle Geltung oder gemeinnützig, Auszug). -/
theorem abtretung_wie_modell (v : Verhaeltnis) (d : Bool) :
    let l : LageA := { litC := .nein, zieht := .ja, voll := .ja, verhaeltnis := v, dauer := if d then .ja else .nein }
    auswerten l abtretenBaum = .abtretbar ↔
      abtretungBerechtigt { } { verhaeltnis := v, haushaltJahre := 0, gemeinsamerHaushalt := true, gemeinsamBezogen := d } = true := by
  cases v <;> cases d <;> decide

/-- **Befund:** Die Jahreszahlen der Fragen sind die des Modells: ein Jahr zu wenig reicht nicht. -/
theorem abtretung_jahre :
    abtretungBerechtigt { } { verhaeltnis := .ehegatte, haushaltJahre := 2 } = true ∧
    abtretungBerechtigt { } { verhaeltnis := .ehegatte, haushaltJahre := 1 } = false ∧
    abtretungBerechtigt { } { verhaeltnis := .geschwister, haushaltJahre := 5 } = true ∧
    abtretungBerechtigt { } { verhaeltnis := .geschwister, haushaltJahre := 4 } = false := by decide

/-- **Befund:** Das Bild zur Miete folgt § 46 (außerhalb der Bauvereinigungen): ohne Altvertrag keine Erhöhung; bei genannten Personen bleibt
die Miete; sonst höchstens die Schwelle (4,51 Euro je Quadratmeter ab April 2026), außer offener Ersatz hindert. -/
theorem miete_nachfolge_wie_modell (alt nah ers : Bool) :
    let w (b : Bool) : Wertung := if b then .ja else .nein
    auswerten ({ altvertrag := w alt, naheGenannt := w nah, gbv := .nein, ersatzOffen := w ers } : LageM) mieteBaum =
      (match zins46 betraegeAb2026 alt (⟨nah, false, !nah⟩ : Eintretende) false 800 100 ers with
       | .nichtErfasst => BlattM.keineErhoehung
       | .bisherigerZins => .gleich
       | .gehindertDurchErsatz => .ersatz
       | .erhoehungBis _ => .erhoehung
       | _ => .gleich) := by
  cases alt <;> cases nah <;> cases ers <;> decide

/-- **Befund:** Bei einer Bauvereinigung (oder offen) nennt das Bild die 4,51 Euro nicht: Die Deckelung gilt im Bereich des § 13 Abs 6 WGG
nicht (RS0133811). -/
theorem miete_gbv_wie_modell :
    auswerten ({ altvertrag := .ja, naheGenannt := .nein, gbv := .ja } : LageM) mieteBaum = .eigeneGrenze ∧
    auswerten ({ altvertrag := .ja, naheGenannt := .nein } : LageM) mieteBaum = .eigeneGrenze ∧
    AustrianLawLean.WGG.Wiedervermietung.deckelNach46Abs2 true = .nein := by decide

/-- **Befund:** Wo das Modell die §§ 12 bis 14 bei einer Bauvereinigung nicht anwendet, sagt kein Bild ‚Sie treten ein‘ oder ‚abtreten‘. -/
theorem litC_wie_modell (w : Wertung) (h : AustrianLawLean.MRG.Eintritt.paragraf12bis14Gilt .ja w ≠ .ja) :
    auswerten ({ fremd := .nein, gbv := .ja, litC := w } : LageT) eintrittBaum = .ausnahme ∧
    auswerten ({ zieht := .ja, voll := .ja, verhaeltnis := .ehegatte, dauer := .ja, litC := w } : LageA) abtretenBaum = .vertrag := by
  cases w <;> first | decide | exact absurd (by decide) h

/-- **Befund:** Die erste Frage nimmt nur heraus, wen das Modell nicht fragt. -/
theorem nichtHier_wie_modell :
    auswerten ({ fremd := .ja } : LageT) eintrittBaum = .nichtHier ∧
    AustrianLawLean.MRG.Eintritt.eintrittsfrage .ja .ja = .nein ∧ AustrianLawLean.MRG.Eintritt.eintrittsfrage .nein .nein = .nein := by decide

/-- **Befund:** Die Schwelle im Kasten ist die des Modells. -/
theorem schwelle_2026 : betraegeAb2026.schwelle = 451 := by decide

/-- **Befund:** Die 14 Tage im Kasten sind die des Modells. -/
theorem verzicht_frist : AustrianLawLean.MRG.Eintritt.verzichtFristEnde ⟨2027, 5, 3⟩ = ⟨2027, 5, 17⟩ := by decide +kernel

/-- **Befund:** Jedes Blatt aller Bäume ist erreichbar. -/
theorem nachfolge_jedes_blatt :
    [({ fremd := .ja } : LageT), { ausnahme := .ja }, { ausnahme := .nein }, { gbv := .ja, litC := .nein }, { gbv := .ja }].map (auswerten · geltungBildBaum) =
        [.nichtHier, .ausnahme, .weiter, .weiter, .ausnahme] ∧
    [({ imKreis := .nein } : LageT), { haushalt := .nein }, { wohnbeduerfnis := .nein }, { verhaeltnis := .lebensgefaehrte },
      { senioren := .ja, verhaeltnis := .verwandterAbsteigend }, { verzichtet := .ja }, {}].map (auswerten · eintrittBildBaum) =
        [.keinKreis, .keinHaushalt, .keinBedarf, .lgBild, .ausgeschlossen, .verzichtet, .eintritt] ∧
    [({ dreiJahre := .nein } : LageT), { wirtschaft := .nein }, { verzichtet := .ja }, {}].map (auswerten · lgBaum) =
        [.keinKreis, .keinKreis, .verzichtet, .eintritt] ∧
    [({ altvertrag := .nein } : LageM), { naheGenannt := .ja }, { gbv := .ja }, { gbv := .nein, ersatzOffen := .ja }, { gbv := .nein }].map (auswerten · mieteBaum) =
        [.keineErhoehung, .gleich, .eigeneGrenze, .ersatz, .erhoehung] ∧
    [({ zieht := .nein } : LageA), { }, { litC := .nein, voll := .ja, verhaeltnis := .ehegatte, dauer := .ja }, { litC := .nein, voll := .ja, verhaeltnis := .ehegatte },
      { litC := .nein, voll := .ja, verhaeltnis := .geschwister, dauer := .ja }, { litC := .nein, voll := .ja },
      { litC := .nein, voll := .ja, verhaeltnis := .geschwister }].map (auswerten · abtretenBaum) =
        [.bleiben, .vertrag, .abtretbar, .zuKurz, .abtretbar, .andere, .zuKurz] := by
  decide

theorem nachfolge_anfang :
    (geltungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["fremd"] ∧
    (eintrittDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["kreis"] ∧
    (lgDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["drei"] ∧
    (mieteDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["alt"] ∧
    (abtretenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["aus"] := by decide +kernel

theorem nachfolge_offen_sichtbar :
    offeneGezeichnet BlattT.kasten [geltungBildBaum, eintrittBildBaum, lgBaum] = true ∧ offeneGezeichnet BlattM.kasten [mieteBaum] = true ∧
    offeneGezeichnet BlattA.kasten [abtretenBaum] = true := by decide +kernel

theorem nachfolge_verlinkt : alleKnotenVerlinkt geltungDiagramm = true ∧ alleKnotenVerlinkt eintrittDiagramm = true ∧ alleKnotenVerlinkt lgDiagramm = true ∧ alleKnotenVerlinkt mieteDiagramm = true ∧ alleKnotenVerlinkt abtretenDiagramm = true := by decide +kernel

theorem nachfolge_wohlgeformt : geltungDiagramm.Wohlgeformt ∧ eintrittDiagramm.Wohlgeformt ∧ lgDiagramm.Wohlgeformt ∧ mieteDiagramm.Wohlgeformt ∧ abtretenDiagramm.Wohlgeformt := by decide +kernel

theorem nachfolge_pfeile_eindeutig :
    (geltungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (eintrittDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (lgDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (mieteDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (abtretenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.MRG.DiagrammNachfolge

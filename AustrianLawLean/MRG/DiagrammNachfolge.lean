import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Eintritt
import AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbaum ‚Mieter gestorben oder Wohnung weitergeben: Wer darf bleiben?‘

Vier Bilder: (1) Eintritt nach dem Tod des Hauptmieters (§ 14 MRG, `NOR40080536`; § 1116a ABGB, `NOR12018846`); (1b) der Lebensgefährte (§ 14 Abs 3 Satz 2); (2) die Miete nach dem Eintritt oder der
Abtretung (§ 46 MRG, `NOR40080544`); (3) Abtretung zu Lebzeiten (§ 12 MRG, `NOR40080533`). Eingetragene Partner stehen Ehegatten gleich (§ 43 Abs 1 Z 10 EPG, `NOR40233249`). Stand 29. Dezember 2026.
Die Weichen kommen aus `MRG.Eintritt` und `MRG.BestimmungenBestehendeMietvertraege`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Steht alles fest (außerhalb der Ausnahme), sagt Bild 1 mit 1b ‚Sie treten ein‘ genau dann, wenn das Modell ‚ja‘ rechnet, und sonst verneint auch das Modell
  (`eintritt_ja_wie_modell`, `eintritt_nein_wie_modell`).

## Zweifel

* Die Liste der Ausnahmen für gemeinnützige Bauvereinigungen (§ 20 Abs 1 Z 1 lit c WGG: Heim-, betreute oder Sanierungsverträge ohne §§ 12 bis 14 MRG) ist nicht als Frage im Bild; die Seite nennt sie.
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
  | ausnahme
  | keinKreis
  | keinHaushalt
  | keinBedarf
  | lgBild
  | ausgeschlossen
  | verzichtet
  | eintritt
  deriving DecidableEq, Repr

/-- Die Fragen nach dem Lebensgefährten, die vor allem anderen gestellt werden, wenn er einer ist (Bild 1b). -/
def rest (weiter : Baum LageT BlattT) : Baum LageT BlattT :=
  nurJa "senior" "Sind Sie Kind oder Enkel und\nes war eine betreute\nSeniorenwohnung (Mieter beim\nVertrag schon 60)?" (fun l => l.senioren = .ja && l.verhaeltnis = .verwandterAbsteigend) "NOR40080536" (linkE `seniorenwohnung_absteigende_ausgeschlossen) (.blatt .ausgeschlossen)
    (nurJa "verz" "Haben Sie dem Vermieter schon\nbinnen 14 Tagen geschrieben,\ndass Sie nicht bleiben?" (fun l => l.verzichtet = .ja) "NOR40080536" (linkE `ablehnung_verhindert_eintritt) (.blatt .verzichtet) weiter)

def haushaltFragen (weiter : Baum LageT BlattT) : Baum LageT BlattT :=
  sicherNein "haus" "Haben Sie bis zuletzt mit dem\nVerstorbenen in der Wohnung\ngelebt? (Ein Spitalsaufenthalt\nbeendet das meist nicht.)" LageT.haushalt "NOR40080536" (linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt) (.blatt .keinHaushalt)
    (nurJa "bedarf" "Haben Sie sicher eine andere,\nausreichende Wohnung, in die\nSie ziehen können?" (fun l => l.wohnbeduerfnis = .nein) "NOR40080536" (linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt) (.blatt .keinBedarf) weiter)

/-- Die Fragen nach Personenkreis, Haushalt und Lebensgefährten; `lg` steht an der Stelle der Fragen an Lebensgefährten. -/
def kreisFragen (lg : Baum LageT BlattT) : Baum LageT BlattT :=
  sicherNein "kreis" "Sind Sie Ehe- oder\neingetragene Partnerperson,\nLebensgefährte, Kind, Enkel,\nElternteil, Großelternteil oder\nSchwester oder Bruder?" LageT.imKreis "NOR40080536" (linkE `eintrittsberechtigt) (.blatt .keinKreis)
    (haushaltFragen
      (nurJa "lg" "Sind Sie Lebensgefährtin oder\nLebensgefährte (nicht\nverheiratet, nicht eingetragen)?" (fun l => l.verhaeltnis = .lebensgefaehrte) "NOR40080536" (linkE `istLebensgefaehrte) lg
        (rest (.blatt .eintritt))))

/-- Der ganze Baum: zuerst die Geltung (gemeinnützig vor den Ausnahmen). -/
def eintrittKern (lg : Baum LageT BlattT) : Baum LageT BlattT :=
  nurJa "gbv" "Genossenschafts- oder\ngemeinnützige Wohnung? (Dann\ngelten diese Regeln auch im\nkleinen Haus.)" (fun l => l.gbv = .ja) "NOR40244831" linkGeltung (kreisFragen lg)
    (sicherNein "ausnahme" ausnahmeText LageT.ausnahme "NOR40105099" linkGeltung (kreisFragen lg) (.blatt .ausnahme))

def lgBaum : Baum LageT BlattT :=
  sicherNein "drei" "Haben Sie mindestens drei\nJahre in der Wohnung\nzusammengelebt, oder sind Sie\ngemeinsam eingezogen?" LageT.dreiJahre "NOR40080536" (linkE `istLebensgefaehrte) (.blatt .keinKreis)
    (sicherNein "wirt" "Haben Sie wie ein Ehepaar\nzusammen gewirtschaftet\n(Alltagskosten gemeinsam)?" LageT.wirtschaft "NOR40080536" (linkE `istLebensgefaehrte) (.blatt .keinKreis)
      (rest (.blatt .eintritt)))

def eintrittBaum : Baum LageT BlattT := eintrittKern lgBaum
def eintrittBildBaum : Baum LageT BlattT := eintrittKern (.blatt .lgBild)

def BlattT.kasten : BlattT → Kasten
  | .ausnahme => ⟨"t-ausnahme", "Offen: Gilt eine Ausnahme,\ngibt es keinen Eintritt nach\ndiesem Gesetz; der Vertrag\ngeht an die Erben. Sofort\nberaten lassen und dem\nVermieter schreiben, ob Sie\nbleiben wollen.", .ende, "NOR12018846", linkT⟩
  | .keinKreis => ⟨"t-kreis", "Sie treten nicht ein. Der\nVertrag geht an die Erben; der\nVermieter kann ihn über das\nGericht kündigen. Nichts\nunterschreiben, Miete klären.", .ende, "NOR40080536", linkE `eintrittsberechtigt⟩
  | .keinHaushalt => ⟨"t-haushalt", "Ohne gemeinsamen Haushalt kein\nEintritt. Der Vertrag geht an\ndie Erben, der Vermieter kann\nkündigen. Im Zweifel beraten\nlassen.", .ende, "NOR40080536", linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt⟩
  | .keinBedarf => ⟨"t-bedarf", "Ohne dringendes Wohnbedürfnis\nkein Eintritt. Prüfen Sie, ob\ndie andere Wohnung wirklich\ngesichert und zumutbar ist.", .ende, "NOR40080536", linkE `eintritt_braucht_wohnbeduerfnis_und_haushalt⟩
  | .lgBild => ⟨"t-lg", "Weiter mit Bild 1b:\nLebensgefährten.", .ende, "NOR40080536", linkE `istLebensgefaehrte⟩
  | .ausgeschlossen => ⟨"t-senior", "Kein Eintritt: In der\nbetreuten Seniorenwohnung sind\nKinder und Enkel\nausgeschlossen.", .ende, "NOR40080536", linkE `seniorenwohnung_absteigende_ausgeschlossen⟩
  | .verzichtet => ⟨"t-verz", "Sie treten nicht ein: Sie\nhaben rechtzeitig abgelehnt.", .ende, "NOR40080536", linkE `ablehnung_verhindert_eintritt⟩
  | .eintritt => ⟨"t-eintritt", "Offen: Passt das so, sind Sie\nautomatisch Mieter und haften\nauch für offene Miete.\nBleiben wollen: Miete zahlen,\nVermieter verständigen.\nNicht bleiben: binnen 14\nTagen ab dem Tod schriftlich\nablehnen (Nachweis).", .ende, "NOR40080536", linkE `verzichtFristEnde⟩

/-! ## Zweites Bild: Die Miete nach dem Eintritt -/

/-- Lage zur Miete. -/
structure LageM where
  /-- Bestand der Mietvertrag schon am 1. März 1994? -/
  altvertrag : Wertung := .offen
  /-- Tritt eine Ehe- oder Partnerperson, Lebensgefährte oder minderjähriges Kind ein (auch zusammen mit anderen)? -/
  naheGenannt : Wertung := .offen
  /-- Offene Investitionsansprüche aus der Zeit vor 1994, die der Vermieter nicht zahlt? -/
  ersatzOffen : Wertung := .offen

inductive BlattM where
  | keineErhoehung
  | gleich
  | ersatz
  | erhoehung
  deriving DecidableEq, Repr

def mieteBaum : Baum LageM BlattM :=
  sicherNein "alt" "Gab es den Mietvertrag schon\nvor März 1994?" LageM.altvertrag "NOR40080544" linkB (.blatt .keineErhoehung)
    (nurJa "nah" "Treten Ehe- oder\nPartnerperson, Lebensgefährte\noder ein minderjähriges Kind\nein (auch mit anderen)?" (fun l => l.naheGenannt = .ja) "NOR40080544" linkB (.blatt .gleich)
      (nurJa "ers" "Hat der Vorgänger vor 1994\ninvestiert, und Sie verlangen\ndafür Ersatz, den der\nVermieter nicht zahlt?" (fun l => l.ersatzOffen = .ja) "NOR40080544" linkB (.blatt .ersatz) (.blatt .erhoehung)))

def BlattM.kasten : BlattM → Kasten
  | .keineErhoehung => ⟨"e-keine", "Wegen des Eintritts oder der\nAbtretung darf der Vermieter\nnicht erhöhen. Die\nWertsicherung laut Vertrag\ngilt weiter.", .ende, "NOR40080544", linkB⟩
  | .gleich => ⟨"e-gleich", "Die Miete bleibt. Erhöhen darf\ner erst, wenn alle diese\nPersonen ausgezogen oder\nvolljährig sind.", .ende, "NOR40080544", linkB⟩
  | .ersatz => ⟨"e-ersatz", "Offen: Solange der Ersatz\noffen ist, darf er nicht\nanheben. Beraten lassen.", .ende, "NOR40080544", linkB⟩
  | .erhoehung => ⟨"e-hoch", "Offen: Ab dem nächsten\nZinstermin darf er anheben, bis\nzur zulässigen Miete, höchstens\n4,51 € je m² (Stand 2026). Nur\nwenn die alte Miete niedriger\nist. Prüfen lassen.", .ende, "NOR40080544", linkB⟩

/-! ## Drittes Bild: Zu Lebzeiten weitergeben -/

/-- Lage zur Abtretung. -/
structure LageA where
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
  sicherNein "aus" "Ziehen Sie selbst aus der\nWohnung aus?" LageA.zieht "NOR40080533" (linkE `abtretungBerechtigt) (.blatt .bleiben)
    (nurJa "voll" "Gilt das Mietrechtsgesetz\nvoll, oder ist es eine\ngemeinnützige Wohnung? (siehe\nMiethöhe, Bild 1)" (fun l => l.voll = .ja) "NOR40080533" (linkE `abtretungBerechtigt)
      (nurJa "n" "An Ehe- oder Partnerperson,\nEltern, Großeltern, Kinder\noder Enkel?" (fun l => nahe l.verhaeltnis) "NOR40080533" (linkE `abtretungBerechtigt)
        (nurJa "d" "Wohnt die Person mindestens\nzwei Jahre mit Ihnen dort\n(oder seit gemeinsamem Einzug,\nHochzeit, Geburt)?" (fun l => l.dauer = .ja) "NOR40080533" (linkE `wohndauerAbtretung) (.blatt .abtretbar) (.blatt .zuKurz))
        (nurJa "g" "An eine Schwester oder einen\nBruder?" (fun l => l.verhaeltnis = .geschwister) "NOR40080533" (linkE `abtretungBerechtigt)
          (nurJa "d5" "Mindestens fünf Jahre mit\nIhnen dort gewohnt, oder\ngemeinsam eingezogen?" (fun l => l.dauer = .ja) "NOR40080533" (linkE `wohndauerAbtretung) (.blatt .abtretbar) (.blatt .zuKurz))
          (.blatt .andere)))
      (.blatt .vertrag))

def BlattA.kasten : BlattA → Kasten
  | .bleiben => ⟨"a-bleiben", "Ohne Auszug keine Abtretung\nnach dem Gesetz. Zum\nUntervermieten siehe den Baum\nUmbauen und Untervermieten.", .ende, "NOR40080533", linkE `abtretungBerechtigt⟩
  | .vertrag => ⟨"a-vertrag", "Offen: Ohne volles\nMietrechtsgesetz braucht es\nmeist die Zustimmung des\nVermieters. Schriftlich\nfragen.", .ende, "NOR40080533", linkE `abtretungBerechtigt⟩
  | .abtretbar => ⟨"a-ja", "Offen: Sie dürfen abtreten,\nauch ohne Zustimmung. Beide\nmüssen es dem Vermieter sofort\nschriftlich anzeigen. Nicht für\nKinder in betreuten\nSeniorenwohnungen.", .ende, "NOR40080533", linkE `abtretungBerechtigt⟩
  | .zuKurz => ⟨"a-kurz", "Offen: Reicht die Dauer nicht,\ngibt es keine Abtretung nach\ndem Gesetz. Sammeln Sie\nNachweise, oder fragen Sie den\nVermieter um Zustimmung.", .ende, "NOR40080533", linkE `wohndauerAbtretung⟩
  | .andere => ⟨"a-andere", "Lebensgefährten, Freunde und\nandere: kein Recht auf\nAbtretung. Nur mit Zustimmung\ndes Vermieters.", .ende, "NOR40080533", linkE `lebensgefaehrte_eintritt_nicht_abtretung⟩

/-! ## Die Bilder -/

def eintrittDiagramm : Diagramm := zeichnen "Mieter gestorben: darf ich bleiben?" BlattT.kasten eintrittBildBaum
def lgDiagramm : Diagramm := zeichnen "Lebensgefährten: Eintritt" BlattT.kasten lgBaum
def mieteDiagramm : Diagramm := zeichnen "Miete nach Eintritt oder Abtretung" BlattM.kasten mieteBaum
def abtretenDiagramm : Diagramm := zeichnen "Wohnung zu Lebzeiten weitergeben" BlattA.kasten abtretenBaum

/-! ## Sätze -/

/-- Eine Lage außerhalb der Ausnahme, in der alle Angaben feststehen. -/
def fest (v : Verhaeltnis) (ha wb se vz dj wi : Bool) : LageT :=
  let w (b : Bool) : Wertung := if b then .ja else .nein
  { gbv := .nein, ausnahme := .nein, verhaeltnis := v, imKreis := w (v ≠ .sonstige), haushalt := w ha, wohnbeduerfnis := w wb,
    senioren := w se, verzichtet := w vz, dreiJahre := w dj, wirtschaft := w wi }

/-- **Befund:** Stehen alle Angaben fest, sagt Bild 1 mit 1b ‚Sie treten ein‘ genau dann, wenn das Modell ‚ja‘ rechnet. -/
theorem eintritt_ja_wie_modell (v : Verhaeltnis) (ha wb se vz dj wi : Bool) :
    auswerten (fest v ha wb se vz dj wi) eintrittBaum = .eintritt ↔
      trittEin (wohnung (fest v ha wb se vz dj wi)) (person (fest v ha wb se vz dj wi)) = .ja := by
  cases v <;> cases ha <;> cases wb <;> cases se <;> cases vz <;> cases dj <;> cases wi <;> decide

/-- **Befund:** Stehen alle Angaben fest und sagt Bild 1 oder 1b, dass Sie nicht eintreten, verneint auch das Modell. -/
theorem eintritt_nein_wie_modell (v : Verhaeltnis) (ha wb se vz dj wi : Bool)
    (h : auswerten (fest v ha wb se vz dj wi) eintrittBaum ≠ .eintritt) :
    trittEin (wohnung (fest v ha wb se vz dj wi)) (person (fest v ha wb se vz dj wi)) = .nein := by
  revert h
  cases v <;> cases ha <;> cases wb <;> cases se <;> cases vz <;> cases dj <;> cases wi <;> decide

/-- **Befund:** Die Teilung in zwei Bilder ändert kein Ergebnis, wenn die Angaben feststehen. -/
theorem eintritt_geteilt (v : Verhaeltnis) (ha wb se vz dj wi : Bool) :
    auswerten (fest v ha wb se vz dj wi) eintrittBaum = (match auswerten (fest v ha wb se vz dj wi) eintrittBildBaum with
      | .lgBild => auswerten (fest v ha wb se vz dj wi) lgBaum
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
    let l : LageA := { zieht := .ja, voll := .ja, verhaeltnis := v, dauer := if d then .ja else .nein }
    auswerten l abtretenBaum = .abtretbar ↔
      abtretungBerechtigt { } { verhaeltnis := v, haushaltJahre := 0, gemeinsamerHaushalt := true, gemeinsamBezogen := d } = true := by
  cases v <;> cases d <;> decide

/-- **Befund:** Die Jahreszahlen der Fragen sind die des Modells: ein Jahr zu wenig reicht nicht. -/
theorem abtretung_jahre :
    abtretungBerechtigt { } { verhaeltnis := .ehegatte, haushaltJahre := 2 } = true ∧
    abtretungBerechtigt { } { verhaeltnis := .ehegatte, haushaltJahre := 1 } = false ∧
    abtretungBerechtigt { } { verhaeltnis := .geschwister, haushaltJahre := 5 } = true ∧
    abtretungBerechtigt { } { verhaeltnis := .geschwister, haushaltJahre := 4 } = false := by decide

/-- **Befund:** Das Bild zur Miete folgt § 46: ohne Altvertrag keine Erhöhung; bei genannten Personen bleibt die Miete; sonst höchstens die Schwelle
(4,51 Euro je Quadratmeter ab April 2026), außer offener Ersatz hindert. -/
theorem miete_nachfolge_wie_modell (alt nah ers : Bool) :
    let w (b : Bool) : Wertung := if b then .ja else .nein
    auswerten ({ altvertrag := w alt, naheGenannt := w nah, ersatzOffen := w ers } : LageM) mieteBaum =
      (match zins46 betraegeAb2026 alt (⟨nah, false, !nah⟩ : Eintretende) false 800 100 ers with
       | .nichtErfasst => BlattM.keineErhoehung
       | .bisherigerZins => .gleich
       | .gehindertDurchErsatz => .ersatz
       | .erhoehungBis _ => .erhoehung
       | _ => .gleich) := by
  cases alt <;> cases nah <;> cases ers <;> decide

/-- **Befund:** Die Schwelle im Kasten ist die des Modells. -/
theorem schwelle_2026 : betraegeAb2026.schwelle = 451 := by decide

/-- **Befund:** Die 14 Tage im Kasten sind die des Modells. -/
theorem verzicht_frist : AustrianLawLean.MRG.Eintritt.verzichtFristEnde ⟨2027, 5, 3⟩ = ⟨2027, 5, 17⟩ := by decide +kernel

/-- **Befund:** Jedes Blatt aller Bäume ist erreichbar. -/
theorem nachfolge_jedes_blatt :
    [({ ausnahme := .ja } : LageT), { ausnahme := .nein, imKreis := .nein }, { ausnahme := .nein, haushalt := .nein },
      { ausnahme := .nein, wohnbeduerfnis := .nein }, { ausnahme := .nein, verhaeltnis := .lebensgefaehrte },
      { ausnahme := .nein, senioren := .ja, verhaeltnis := .verwandterAbsteigend }, { ausnahme := .nein, verzichtet := .ja }, { ausnahme := .nein }].map (auswerten · eintrittBildBaum) =
        [.ausnahme, .keinKreis, .keinHaushalt, .keinBedarf, .lgBild, .ausgeschlossen, .verzichtet, .eintritt] ∧
    [({ dreiJahre := .nein } : LageT), { senioren := .ja, verhaeltnis := .verwandterAbsteigend }, { verzichtet := .ja }, {}].map (auswerten · lgBaum) =
        [.keinKreis, .ausgeschlossen, .verzichtet, .eintritt] ∧
    [({ altvertrag := .nein } : LageM), { naheGenannt := .ja }, { ersatzOffen := .ja }, {}].map (auswerten · mieteBaum) =
        [.keineErhoehung, .gleich, .ersatz, .erhoehung] ∧
    [({ zieht := .nein } : LageA), { }, { voll := .ja, verhaeltnis := .ehegatte, dauer := .ja }, { voll := .ja, verhaeltnis := .ehegatte },
      { voll := .ja, verhaeltnis := .geschwister, dauer := .ja }, { voll := .ja }].map (auswerten · abtretenBaum) =
        [.bleiben, .vertrag, .abtretbar, .zuKurz, .abtretbar, .andere] := by
  decide

theorem nachfolge_anfang :
    (eintrittDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gbv"] ∧
    (lgDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["drei"] ∧
    (mieteDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["alt"] ∧
    (abtretenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["aus"] := by decide +kernel

theorem nachfolge_offen_sichtbar :
    offeneGezeichnet BlattT.kasten [eintrittBildBaum, lgBaum] = true ∧ offeneGezeichnet BlattM.kasten [mieteBaum] = true ∧
    offeneGezeichnet BlattA.kasten [abtretenBaum] = true := by decide +kernel

theorem nachfolge_verlinkt : alleKnotenVerlinkt eintrittDiagramm = true ∧ alleKnotenVerlinkt lgDiagramm = true ∧ alleKnotenVerlinkt mieteDiagramm = true ∧ alleKnotenVerlinkt abtretenDiagramm = true := by decide +kernel

theorem nachfolge_wohlgeformt : eintrittDiagramm.Wohlgeformt ∧ lgDiagramm.Wohlgeformt ∧ mieteDiagramm.Wohlgeformt ∧ abtretenDiagramm.Wohlgeformt := by decide +kernel

theorem nachfolge_pfeile_eindeutig :
    (eintrittDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (lgDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (mieteDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (abtretenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.MRG.DiagrammNachfolge

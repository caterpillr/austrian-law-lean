import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung
import AustrianLawLean.ABGB.BestandAufhebung
import AustrianLawLean.MRG.Erhaltung
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.WGG.ErhaltungVerbesserung

/-!
# Entscheidungsbaum ‚Schimmel oder Heizung kaputt: Darf ich weniger zahlen?‘

Drei Bilder: (1) ob die Miete gemindert ist (§ 1096 Abs 1 ABGB, `NOR12018825`; § 1097, RS0126618); (2) wie man zahlt und zurückfordert (§§ 1431, 1432 ABGB,
`NOR12019177`, `NOR12019178`; 8 Ob 526/90); (3) wer reparieren muss (§§ 3, 8 MRG, `NOR40167127`, `NOR40167128`; § 14a WGG, `NOR40216874`; § 1096 ABGB; § 1117 ABGB,
`NOR12018847`). Stand 29. Dezember 2026. Die Weichen kommen aus `ABGB.BestandErhaltungZinsbefreiung`, `ABGB.BestandAufhebung`, `MRG.Erhaltung` und
`WGG.ErhaltungVerbesserung`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Die Miete ist nur dann nicht gemindert, wenn der Baum das sagt: Sagt er ‚Keine Minderung‘, verneint auch das Modell (`minderung_nein_wie_modell`).
* **Befund:** Steht alles fest, sagt der Baum ‚gemindert‘ genau dann, wenn das Modell ‚ja‘ rechnet (`minderung_ja_wie_modell`).
* **Befund:** Ohne Vorbehalt voll bezahlt und alles gewusst: kein Zurück (`zahlen_wie_modell`).

## Zweifel

* Die Höhe der Minderung ist eine Wertung (RS0021324: Grad und Dauer); der Baum nennt keinen Prozentsatz.
* RS0116111 (7 Ob 242/01s, im Volltext gelesen): Wer die Höhe der Minderung falsch einschätzt, trifft nach dieser Entscheidung kein grobes Verschulden, **wenn er sein Vorbringen beweisen
  kann**, und kann vor Verhandlungsschluss nachzahlen. Der Baum verlässt sich nicht darauf, sondern rät zur vollen Zahlung unter Vorbehalt.
* RS0119040: Das Minderungsrecht verdrängt das allgemeine Zurückbehaltungsrecht. Die Miete als Druckmittel zurückzuhalten ist daher nicht vorgesehen.

## Nicht modelliert

* Zufälle nach §§ 1104, 1105 (etwa Hochwasser), Geschäftsräume und Pacht, Schadenersatz bei Verschulden des Vermieters, Ersatz von selbst bezahlten Reparaturen (§ 1097 Satz 2, sechs Monate
  nach Zurückstellung).
* Die Durchsetzung bei Schlichtungsstelle oder Gericht (§§ 6, 37 MRG), Verjährung der Rückforderung.
* Ob Schimmel vom Lüften kommt, ist Beweisfrage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schimmel und Heizung als Entscheidungsbaum (§§ 1096, 1431, 1432 ABGB; §§ 3, 8 MRG) | `minderung_nein_wie_modell`, `minderung_ja_wie_modell`, `zahlen_wie_modell`, `reparatur_voll_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammSchimmel

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein)
open AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung (befreitDemGrunde befreiungNachVerhinderung zinsRueckforderbar)
open AustrianLawLean.MRG.Erhaltung (Arbeit vermieterMuss)
open AustrianLawLean.WGG.ErhaltungVerbesserung (Wohnungsarbeit Massnahmenart Zustaendigkeit fallZ2b)

def linkZ (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung (`AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Erhaltung (`AustrianLawLean.MRG.Erhaltung ++ n)
def linkW : String := docs `AustrianLawLean.WGG.ErhaltungVerbesserung `AustrianLawLean.WGG.ErhaltungVerbesserung.fallZ2b
def linkR : String := docs `AustrianLawLean.ABGB.BestandAufhebung `AustrianLawLean.ABGB.BestandAufhebung.ruecktritt1117

/-! ## Erstes Bild: Ist die Miete gemindert? -/

/-- Lage zum ersten Bild; alles darf unbekannt sein. -/
structure LageM where
  /-- War der Mangel schon bei der Übergabe da? -/
  beiUebergabe : Wertung := .offen
  /-- Ist die Nutzung beeinträchtigt? -/
  unbrauchbar : Wertung := .offen
  /-- Entstand der Mangel ohne Ihr Verschulden? -/
  ohneSchuld : Wertung := .offen
  /-- Haben Sie den Zustand hingenommen? -/
  hingenommen : Wertung := .offen
  /-- Gemeldet, dem Vermieter bekannt, oder unverschuldet nicht gekannt. -/
  angezeigt : Wertung := .offen
  vermieterKennt : Wertung := .offen
  unwissend : Wertung := .offen
  /-- Verweigern Sie dauernd den Handwerkern den Zutritt? -/
  verhindert : Wertung := .offen

/-- Was das Modell rechnet. Ist unbekannt, ob der Mangel schon bei der Übergabe da war, rechnet es so wie bei „da“ (nicht zu Lasten des Mieters). -/
def modellM (l : LageM) : Wertung :=
  befreiungNachVerhinderung
    (befreitDemGrunde (l.beiUebergabe ≠ .nein) l.unbrauchbar l.ohneSchuld l.hingenommen l.angezeigt l.vermieterKennt l.unwissend) l.verhindert

/-- Ist dem Vermieter der Mangel sicher bekannt (oder war er nicht zu kennen)? -/
def bekannt (l : LageM) : Bool := l.angezeigt.oder (l.vermieterKennt.oder l.unwissend) = .ja

inductive BlattM where
  | keineStoerung
  | eigeneSchuld
  | verhindert
  | abgefunden
  | melden
  | gemindert
  deriving DecidableEq, Repr

def minderungBaum : Baum LageM BlattM :=
  sicherNein "stoer" "Ist die Wohnung dadurch\nschlechter zu benützen\n(kalt, feucht, Schimmel,\nkein Warmwasser)?" LageM.unbrauchbar "NOR12018825" (linkZ `befreiungCent) (.blatt .keineStoerung)
    (nurJa "schuld" "Haben Sie den Schaden\nsicher selbst\nverschuldet, und gab es\nihn beim Einzug noch\nnicht?" (fun l => l.ohneSchuld = .nein && l.beiUebergabe = .nein) "NOR12018825" (linkZ `eigene_schuld_keine_befreiung) (.blatt .eigeneSchuld)
      (nurJa "zutritt" "Lassen Sie Handwerker\nsicher dauerhaft nicht\nherein?" (fun l => l.verhindert = .ja) "NOR12018825" (linkZ `befreiungNachVerhinderung) (.blatt .verhindert)
        (nurJa "hin" "Haben Sie den Zustand\nsicher akzeptiert (etwa\nso gemietet und sich\ndamit abgefunden)?" (fun l => l.hingenommen = .ja) "NOR12018825" (linkZ `hinnahme_keine_befreiung) (.blatt .abgefunden)
          (nurJa "meld" "Weiß der Vermieter\nsicher davon (gemeldet\noder selbst gesehen),\noder konnten Sie den\nMangel unverschuldet\nnicht kennen?" bekannt "NOR12018825" (linkZ `befreitDemGrunde) (.blatt .gemindert) (.blatt .melden)))))

def BlattM.kasten : BlattM → Kasten
  | .keineStoerung => ⟨"m-keine", "Ohne Störung beim Wohnen\nkeine Minderung. Melden\nSie den Schaden trotzdem\nsofort schriftlich.", .ende, "NOR12018825", linkZ `befreitDemGrunde⟩
  | .eigeneSchuld => ⟨"m-schuld", "Keine Minderung, wenn\nSie den Schaden selbst\nverschuldet haben.\nMelden Sie ihn dem\nVermieter. Ist strittig,\nwer schuld ist (etwa\nSchimmel), lassen Sie es\nprüfen.", .ende, "NOR12018825", linkZ `eigene_schuld_keine_befreiung⟩
  | .verhindert => ⟨"m-zutritt", "Keine Minderung, solange\nSie die Reparatur\nverhindern. Lassen Sie\ndie Handwerker zu einem\nTermin herein.", .ende, "NOR12018825", linkZ `befreiungNachVerhinderung⟩
  | .abgefunden => ⟨"m-hin", "Offen: Wer den Zustand\nakzeptiert, mindert\nnicht. Ob Sie das getan\nhaben, ist oft strittig:\nberaten lassen und\nschriftlich rügen.", .ende, "NOR12018825", linkZ `hinnahme_keine_befreiung⟩
  | .melden => ⟨"m-melden", "Zuerst melden:\nschriftlich, mit Datum\nund Fotos, Nachweis\naufheben. Ohne Meldung\nin der Regel keine\nMinderung; und Sie\nhaften für Folgeschäden.\nBis dahin Miete ganz\nzahlen, danach unter\nVorbehalt (Bild 2).", .ende, "NOR12018825", linkZ `befreitDemGrunde⟩
  | .gemindert => ⟨"m-gemindert", "Offen: Die Miete ist\nwohl von selbst\ngemindert, auch wenn im\nMietvertrag ein Verzicht\nsteht. Wie viel, ist\noffen. Kürzen Sie nicht\nselbst: Ein Rückstand\nkann die Wohnung kosten.\nWeiter: Bild 2.", .ende, "NOR12018825", linkZ `befreiungCent⟩

/-! ## Zweites Bild: Wie zahlen? -/

/-- Lage zum zweiten Bild. -/
structure LageZ where
  /-- Haben Sie schon weniger als die volle Miete gezahlt? -/
  gekuerzt : Wertung := .offen
  /-- Haben Sie unter Vorbehalt der Rückforderung gezahlt? -/
  vorbehalt : Wertung := .offen
  /-- Wussten Sie beim Zahlen, dass Sie das nicht schulden? -/
  kenntnis : Wertung := .offen

inductive BlattZ where
  | gekuerzt
  | zurueck
  | verloren
  | pruefen
  deriving DecidableEq, Repr

def zahlenBaum : Baum LageZ BlattZ :=
  nurJa "k" "Haben Sie schon weniger\nals die volle Miete\ngezahlt?" (fun l => l.gekuerzt = .ja) "NOR12018825" (linkZ `befreiungCent) (.blatt .gekuerzt)
    (nurJa "v" "Haben Sie\ndazugeschrieben: unter\nVorbehalt der\nRückforderung?" (fun l => l.vorbehalt = .ja) "NOR12019177" (linkZ `zinsRueckforderbar) (.blatt .zurueck)
      (nurJa "w" "Haben Sie voll gezahlt\nund wussten sicher schon\nalles (Mangel und\nMinderung)?" (fun l => l.kenntnis = .ja) "NOR12019178" (linkZ `zinsRueckforderbar) (.blatt .verloren) (.blatt .pruefen)))

def BlattZ.kasten : BlattZ → Kasten
  | .gekuerzt => ⟨"z-gekuerzt", "Offen: War die Kürzung\nzu hoch, ist das ein\nRückstand: Kündigung\noder Klage droht. Zahlen\nSie den Unterschied\nunter Vorbehalt nach.\nKommt Post vom Gericht:\nFrist am Blatt beachten\n(bei Kündigung 4\nWochen), Termine\nwahrnehmen, sofort\nberaten. Zahlen vor Ende\nder Verhandlung kann die\nWohnung retten.", .ende, "NOR12018825", linkZ `befreiungCent⟩
  | .zurueck => ⟨"z-zurueck", "Ja: Zu viel Gezahltes\nkönnen Sie\nzurückfordern. Wie viel\nzu viel war, klärt\nnotfalls das Gericht.", .ende, "NOR12019177", linkZ `zinsRueckforderbar⟩
  | .verloren => ⟨"z-verloren", "Das Geld bekommen Sie\nmeist nicht zurück. Ab\njetzt bei jeder Zahlung\nschriftlich dazusetzen:\nunter Vorbehalt der\nRückforderung.", .ende, "NOR12019178", linkZ `zinsRueckforderbar⟩
  | .pruefen => ⟨"z-pruefen", "Offen: Zurück geht es,\nwenn Sie sich über Art\noder Höhe geirrt haben.\nAb jetzt immer\nschriftlich unter\nVorbehalt zahlen.", .ende, "NOR12019177", linkZ `zinsRueckforderbar⟩

/-! ## Drittes Bild: Wer muss reparieren? -/

/-- Lage zum dritten Bild. -/
structure LageR where
  /-- Ist die Gesundheit erheblich gefährdet? -/
  gesundheit : Wertung := .offen
  gbv : Wertung := .offen
  /-- Nur eine Kleinigkeit (Glühbirne, Bagatellreparatur, Malerei, Tapete)? -/
  kleinigkeit : Wertung := .offen
  /-- Gilt das MRG voll? -/
  voll : Wertung := .offen
  /-- Gilt sicher eine Ausnahme vom Mietrecht? -/
  ausnahme : Wertung := .offen
  therme : Wertung := .offen
  /-- Gemeinsame Teile oder Anlagen (Dach, Stiegenhaus, Zentralheizung, Aufzug)? -/
  gemeinschaft : Wertung := .offen
  ernsterSchaden : Wertung := .offen

inductive BlattR where
  | gefahr
  | bagatell
  | bauvereinigung
  | vertrag
  | therme
  | haus
  | ernst
  | klein
  deriving DecidableEq, Repr

def reparaturBaum : Baum LageR BlattR :=
  nurJa "ges" "Ist Ihre Gesundheit\nerheblich gefährdet\n(viel Schimmel, Gas,\nlange kein Wasser,\nKälte)?" (fun l => l.gesundheit = .ja) "NOR12018847" linkR (.blatt .gefahr)
    (nurJa "gbv" "Genossenschafts- oder\ngemeinnützige Wohnung?" (fun l => l.gbv = .ja) "NOR40216874" linkW
      (nurJa "klein-g" "Sicher nur eine\nKleinigkeit (Glühbirne,\nkleine Reparatur,\nMalerei, Tapete)?" (fun l => l.kleinigkeit = .ja) "NOR40216874" linkW (.blatt .bagatell) (.blatt .bauvereinigung))
      (nurJa "voll" "Gilt das\nMietrechtsgesetz voll?\n(siehe Miethöhe, Bild 1)" (fun l => l.voll = .ja) "NOR40167127" (linkE `vermieterMuss)
        (nurJa "haus" "Betrifft es Teile für\nalle (Dach, Stiegenhaus,\nAufzug, Zentralheizung)?" (fun l => l.gemeinschaft = .ja) "NOR40167127" (linkE `vermieterMuss) (.blatt .haus)
          (nurJa "th" "Ist es eine mitgemietete\nTherme, ein Boiler oder\nein Heizgerät?" (fun l => l.therme = .ja) "NOR40167127" (linkE `therme_genuegt) (.blatt .therme)
            (nurJa "ernst" "Ist es ein ernster\nSchaden des Hauses (etwa\nWasser in der Mauer)?" (fun l => l.ernsterSchaden = .ja) "NOR40167127" (linkE `vermieterMuss) (.blatt .ernst) (.blatt .klein))))
        (nurJa "aus" "Gilt sicher eine\nAusnahme vom Mietrecht\n(Dienst-, Heim-,\nErholungswohnung; ab\n2002 auch kleines Haus\noder sozialpädagogisch\nbetreutes Wohnen)?" (fun l => l.ausnahme = .ja) "NOR40167127" (linkE `vermieterMuss) (.blatt .vertrag)
          (nurJa "th-t" "Ist es eine mitgemietete\nTherme, ein Boiler oder\nein Heizgerät?" (fun l => l.therme = .ja) "NOR40167127" (linkE `thermeTeilzwingend) (.blatt .therme) (.blatt .vertrag)))))

def BlattR.kasten : BlattR → Kasten
  | .gefahr => ⟨"r-gefahr", "Offen: Sofort\nschriftlich melden, bei\nGas 128 anrufen.\nReparieren muss meist\nder Vermieter. Machen\ndie Räume krank, dürfen\nSie den Vertrag\nauflösen, trotz\nVerzicht. Das erklären,\nnicht nur ausziehen. Bei\nkleinen, leicht\nbehebbaren Mängeln\nzuerst Frist setzen.", .ende, "NOR12018847", linkR⟩
  | .bagatell => ⟨"r-bagatell", "Offen: Kleinigkeiten\nmacht in der Regel nicht\ndie Genossenschaft.\nMelden und nachfragen.", .ende, "NOR40216874", linkW⟩
  | .bauvereinigung => ⟨"r-gbv", "Offen: Die\nBauvereinigung muss die\nWohnung und ihre\nEinbauten erhalten,\naußer das ist nach dem\nGesetz Ihre Pflicht.\nSchriftlich melden.", .ende, "NOR40216874", linkW⟩
  | .vertrag => ⟨"r-vertrag", "Offen: Ihr Vertrag\nentscheidet. Ohne\nwirksame Abrede muss der\nVermieter erhalten; im\nVertragsformular auf Sie\nüberwälzt wirkt nur mit\ngutem Grund. Melden.", .ende, "NOR12018825", linkZ `erhaltung⟩
  | .therme => ⟨"r-therme", "Meist muss der Vermieter\ndie Therme erhalten, bei\nWohnungen auch im\nNeubau. Schriftlich\nmelden, Frist setzen.", .ende, "NOR40167127", linkE `therme_genuegt⟩
  | .haus => ⟨"r-haus", "Der Vermieter muss das\nerledigen, soweit es\nwirtschaftlich möglich\nist. Schriftlich melden.\nTut er nichts:\nSchlichtungsstelle oder\nBezirksgericht.", .ende, "NOR40167127", linkE `vermieterMuss⟩
  | .ernst => ⟨"r-ernst", "Offen: Bei einem ernsten\nSchaden muss der\nVermieter reparieren.\nSofort schriftlich\nmelden, sonst haften Sie\nfür Schäden.", .ende, "NOR40167127", linkE `vermieterMuss⟩
  | .klein => ⟨"r-klein", "Offen: Kleine Schäden in\nder Wohnung muss der\nVermieter oft nicht\nbeheben; Sie müssen\nwarten und instand\nhalten, dass niemandem\nein Nachteil entsteht.\nGrößeres: melden und\nberaten. Weniger Miete\nist trotzdem möglich.", .ende, "NOR40167128", linkE `mieterHaeltInstand⟩

/-! ## Die Bilder -/

def minderungDiagramm : Diagramm := zeichnen "Schimmel, Kälte: ist die Miete gemindert?" BlattM.kasten minderungBaum
def zahlenDiagramm : Diagramm := zeichnen "Miete mit Mangel: wie zahlen?" BlattZ.kasten zahlenBaum
def reparaturDiagramm : Diagramm := zeichnen "Wer muss reparieren?" BlattR.kasten reparaturBaum

/-! ## Sätze -/

/-- **Befund:** Sagt das erste Bild ‚Keine Minderung‘ (oder akzeptiert), verneint auch das Modell. -/
theorem minderung_nein_wie_modell (l : LageM)
    (h : auswerten l minderungBaum ∈ [BlattM.keineStoerung, .eigeneSchuld, .verhindert, .abgefunden]) : modellM l = .nein := by
  obtain ⟨bu, ub, os, hi, az, vk, uw, vh⟩ := l
  cases bu <;> cases ub <;> cases os <;> cases hi <;> cases az <;> cases vk <;> cases uw <;> cases vh <;> revert h <;> decide

/-- **Befund:** Sagt das erste Bild ‚zuerst melden‘, rechnet das Modell nicht ‚ja‘; sagt es ‚gemindert‘, rechnet das Modell nicht ‚nein‘. -/
theorem minderung_melden_wie_modell (l : LageM) :
    (auswerten l minderungBaum = .melden → modellM l ≠ .ja) ∧ (auswerten l minderungBaum = .gemindert → modellM l ≠ .nein) := by
  obtain ⟨bu, ub, os, hi, az, vk, uw, vh⟩ := l
  cases bu <;> cases ub <;> cases os <;> cases hi <;> cases az <;> cases vk <;> cases uw <;> cases vh <;> decide

/-- **Befund:** Stehen alle Tatsachen fest, sagt das Bild ‚gemindert‘ genau dann, wenn das Modell ‚ja‘ rechnet. -/
theorem minderung_ja_wie_modell (ub os hi vh : Bool) (bu kenn : Bool) :
    let w (b : Bool) : Wertung := if b then .ja else .nein
    auswerten ({ beiUebergabe := w bu, unbrauchbar := w ub, ohneSchuld := w os, hingenommen := w hi, angezeigt := w kenn,
                 vermieterKennt := .nein, unwissend := .nein, verhindert := w vh } : LageM) minderungBaum = .gemindert ↔
      modellM { beiUebergabe := w bu, unbrauchbar := w ub, ohneSchuld := w os, hingenommen := w hi, angezeigt := w kenn,
                 vermieterKennt := .nein, unwissend := .nein, verhindert := w vh } = .ja := by
  cases ub <;> cases os <;> cases hi <;> cases vh <;> cases bu <;> cases kenn <;> decide

/-- **Befund:** Das zweite Bild sagt ‚zurück‘ nur, wo das Modell es so rechnet (unter Vorbehalt), und ‚meist nicht zurück‘ nur, wo ohne Vorbehalt
alles bekannt war; sonst ist es offen. -/
theorem zahlen_wie_modell (l : LageZ) :
    (auswerten l zahlenBaum = .zurueck → zinsRueckforderbar l.vorbehalt l.kenntnis = .ja) ∧
    (auswerten l zahlenBaum = .verloren → l.vorbehalt = .nein → zinsRueckforderbar l.vorbehalt l.kenntnis = .nein) ∧
    (auswerten l zahlenBaum = .pruefen → zinsRueckforderbar l.vorbehalt l.kenntnis ≠ .nein ∨ l.vorbehalt = .offen ∨ l.kenntnis = .offen) := by
  obtain ⟨g, v, k⟩ := l
  cases g <;> cases v <;> cases k <;> decide

/-- **Befund:** Im Vollbereich sagt das Bild ‚Vermieter‘ (Haus, Therme, ernster Schaden) nur, wo das Modell des § 3 mit zumutbarer Maßgabe ‚ja‘ rechnet. -/
theorem reparatur_voll_wie_modell (g t s : Bool) :
    let w (b : Bool) : Wertung := if b then .ja else .nein
    let l : LageR := { gesundheit := .nein, gbv := .nein, voll := .ja, gemeinschaft := w g, therme := w t, ernsterSchaden := w s }
    auswerten l reparaturBaum ∈ [BlattR.haus, .therme, .ernst] ↔
      vermieterMuss .ja { allgemeinerTeil := w g, ernsterSchaden := w s, gesundheit := .nein, uebergabe := .nein, therme := w t, gemeinsameAnlage := w g } = .ja := by
  cases g <;> cases t <;> cases s <;> decide

/-- Die Arbeit, die das Modell der Z 2b beim Vergleich prüft: eine erforderliche Arbeit in der Wohnung, die nicht Mieterpflicht ist. -/
def gbvArbeit (klein : Bool) : Wohnungsarbeit where
  inWohnung := true
  waehrendMietverhaeltnis := true
  erforderlichFuerVereinbartenZustand := .ja
  obliegtNach8Abs1MRGDemMieter := .nein
  art := if klein then .bagatellreparatur else .sonstige
  brauchbarkeitWesentlichBeeintraechtigt := .ja

/-- **Befund:** Bei Gemeinnützigen folgen ‚Kleinigkeit‘ und ‚Bauvereinigung‘ der Z 2b des § 14a WGG: Die Kleinigkeit ist ausgenommen, eine
erforderliche sonstige Arbeit ohne Mieterpflicht obliegt der Bauvereinigung. -/
theorem reparatur_gbv_wie_modell :
    auswerten ({ gesundheit := .nein, gbv := .ja, kleinigkeit := .ja } : LageR) reparaturBaum = .bagatell ∧
    fallZ2b (gbvArbeit true) = .nichtBauvereinigung ∧
    auswerten ({ gesundheit := .nein, gbv := .ja, kleinigkeit := .nein } : LageR) reparaturBaum = .bauvereinigung ∧
    fallZ2b (gbvArbeit false) = .bauvereinigung := by decide

/-- **Befund:** Bei Gesundheitsgefahr verweist das Bild auf den Ausstieg, den auch das Modell trotz Verzicht gibt. -/
theorem gefahr_wie_modell (s : AustrianLawLean.ABGB.BestandAufhebung.Gebrauchsstoerung) (v : Bool) :
    auswerten ({ gesundheit := .ja } : LageR) reparaturBaum = .gefahr ∧
    AustrianLawLean.ABGB.BestandAufhebung.ruecktritt1117 s .ja v = .ja := by
  refine ⟨by decide, ?_⟩
  cases v
  · exact (AustrianLawLean.ABGB.BestandAufhebung.gesundheit_trotz_verzicht s).2
  · exact (AustrianLawLean.ABGB.BestandAufhebung.gesundheit_trotz_verzicht s).1

/-- **Befund:** Jedes Blatt aller drei Bäume ist erreichbar. -/
theorem schimmel_jedes_blatt :
    [({ unbrauchbar := .nein } : LageM), { ohneSchuld := .nein, beiUebergabe := .nein }, { verhindert := .ja }, { hingenommen := .ja }, {}, { angezeigt := .ja }].map
        (auswerten · minderungBaum) = [.keineStoerung, .eigeneSchuld, .verhindert, .abgefunden, .melden, .gemindert] ∧
    [({ gekuerzt := .ja } : LageZ), { vorbehalt := .ja }, { kenntnis := .ja }, {}].map (auswerten · zahlenBaum) =
        [.gekuerzt, .zurueck, .verloren, .pruefen] ∧
    [({ gesundheit := .ja } : LageR), { gbv := .ja, kleinigkeit := .ja }, { gbv := .ja }, { ausnahme := .ja }, { therme := .ja },
      { voll := .ja, gemeinschaft := .ja }, { voll := .ja, ernsterSchaden := .ja }, { voll := .ja }].map (auswerten · reparaturBaum) =
        [.gefahr, .bagatell, .bauvereinigung, .vertrag, .therme, .haus, .ernst, .klein] := by
  decide

theorem schimmel_anfang :
    (minderungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["stoer"] ∧
    (zahlenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["k"] ∧
    (reparaturDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ges"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem schimmel_offen_sichtbar :
    offeneGezeichnet BlattM.kasten [minderungBaum] = true ∧ offeneGezeichnet BlattZ.kasten [zahlenBaum] = true ∧
    offeneGezeichnet BlattR.kasten [reparaturBaum] = true := by decide +kernel

theorem schimmel_verlinkt : alleKnotenVerlinkt minderungDiagramm = true ∧ alleKnotenVerlinkt zahlenDiagramm = true ∧ alleKnotenVerlinkt reparaturDiagramm = true := by decide +kernel

theorem schimmel_wohlgeformt : minderungDiagramm.Wohlgeformt ∧ zahlenDiagramm.Wohlgeformt ∧ reparaturDiagramm.Wohlgeformt := by decide +kernel

theorem schimmel_pfeile_eindeutig :
    (minderungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (zahlenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (reparaturDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.MRG.DiagrammSchimmel

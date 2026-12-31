import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.WEG.Minderheit
import AustrianLawLean.WEG.Verwaltung

/-!
# Entscheidungsbaum ‚Beschluss der Eigentümergemeinschaft: anfechten, bis wann?‘

Vier Bilder zu §§ 24, 29, 30, 52 WEG 2002. Fassung: RIS, geltende Fassung am 31. Dezember 2026, unverändert zum 1. Jänner 2027:
§ 24 (`NOR40240614`), § 29 (`NOR40240617`), § 30 (`NOR40240618`), § 17 (`NOR40029901`), § 32 (`NOR40240620`), § 52 (`NOR40240622`),
alle in Kraft. Die Fristen rechnet `WEG.Minderheit`.

## Befunde

* **Zwei Wege mit verschiedenen Fristen:** Formfehler, Gesetzwidrigkeit und fehlende Mehrheit: ein Monat ab Anschlag (§ 24 Abs 6).
  Gegen Änderungen über die Erhaltung hinaus daneben drei Monate, ohne Verständigung sechs, nur für Überstimmte (§ 29 Abs 1).
* **Die Frist läuft ab dem Anschlag, nicht ab der Übersendung.** Ohne Anschlag läuft sie nicht (§ 24 Abs 5 und 6).
* **Nichtigkeit ohne Frist nur als Ausnahme:** Nach OGH RS0118450 ist ein Beschluss ohne den Anschein eines Mehrheitsbeschlusses
  unheilbar nichtig; im Zweifel gilt die Frist (RS0118451).

## Zweifel

* Ob ein Antrag, der vor dem Anschlag eingebracht wird, wirkt, ist offen (siehe `Minderheit.antragInFrist`).
* Wer nicht abgestimmt hat: Ob er als „Überstimmter“ nach § 29 gilt, sagt der Text nicht; der Baum lässt ihn antragen.
* Ob Eigentümerpartner nur gemeinsam anfechten können (§ 13 Abs 5 spricht von Minderheitsrechten bei der Willensbildung), wurde
  nicht entschieden gefunden; die Seite rät zum gemeinsamen Antrag.

## Nicht modelliert

* Ob ein Mangel vorliegt, ob die Beeinträchtigung übermäßig ist und ob die Rücklage reicht (Gericht; `Minderheit.entscheidung`).
* Verfahrenskosten, Gebühren, Vertretung, Wiedereinsetzung (materiellrechtliche Fristen kennen sie nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 29, 30, 52 WEG 2002 als Entscheidungsbaum, OGH RS0118450 | `monatsfrist_wie_modell`, `aufhebung_wie_modell`, `stimme_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.WEG.DiagrammBeschluss

open Grundlagen
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Fristende (argKalender)
open WEG.Minderheit
open WEG.Frist (Tag)

def linkM (n : Lean.Name) : String := docs `AustrianLawLean.WEG.Minderheit (`AustrianLawLean.WEG.Minderheit ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.WEG.Verwaltung (`AustrianLawLean.WEG.Verwaltung ++ n)

def n24 : String := "NOR40240614"
def n29 : String := "NOR40240617"
def n30 : String := "NOR40240618"

inductive Blatt where
  | mieter | eigenOffen | sonderregel | weiterAnschlag | nichtAngeschlagen | anschlagOffen | nichtig | weiter3
  | andereWege | antrag24 | laeuft | spaet24 | sofort | eingangOffen
  | ordentlich | kein29 | jaStimme | antrag29 | antrag29Sechs | antragUnklar
  deriving DecidableEq, Repr

structure Lage where
  eigentuemer : Wertung := .offen
  schluessel : Wertung := .offen
  angeschlagen : Wertung := .offen
  minderheit : Wertung := .offen
  formgrund : Wertung := .offen
  monatVorbei : Wertung := .offen
  eingebracht : Wertung := .offen
  aenderung : Wertung := .offen
  nachteil : Wertung := .offen
  stimme : Stimme := .keine
  verstaendigt : Wertung := .offen

/-! ## Die Bilder -/

def bild1 : Baum Lage Blatt :=
  .fragen3 "eig" "Sind Sie Wohnungseigentümerin\noder Wohnungseigentümer\ndieses Hauses (auch nur\nAbstellplatz)?" Lage.eigentuemer n24 (linkM `anfechtungInFrist)
    (.fragen3 "schl" "Ändert der Beschluss, wie\nKosten aufgeteilt oder\nallgemeine Teile benützt\nwerden?" Lage.schluessel "NOR40240620" (linkV `schluessel)
      (.blatt .sonderregel) (.blatt .weiterAnschlag) (.blatt .weiterAnschlag))
    (.blatt .mieter)
    (.blatt .eigenOffen)

def bild2 : Baum Lage Blatt :=
  .fragen3 "ansch" "Hängt das Ergebnis schon\nals Anschlag im Haus?" Lage.angeschlagen n24 (linkM `anfechtungInFrist)
    (.fragen3 "mind" "Hat nur eine Minderheit\nabgestimmt, ohne die übrigen\nEigentümer einzubeziehen?" Lage.minderheit n24 (linkM `befristetAnfechtbar)
      (.blatt .nichtig) (.blatt .weiter3) (.blatt .weiter3))
    (.blatt .nichtAngeschlagen)
    (.blatt .anschlagOffen)

def monatFrage : Baum Lage Blatt :=
  .fragen3 "monat" "Ist seit dem Tag des\nAnschlags schon mehr als\nein Monat vergangen?\n(Fällt das Ende auf Sa, So\noder Feiertag, zählt der\nnächste Werktag.)" Lage.monatVorbei n24 (linkM `anfechtungInFrist)
    (.fragen3 "gebr" "Ist Ihr Antrag rechtzeitig\nbeim Bezirksgericht\nangekommen?" Lage.eingebracht n24 (linkM `anfechtungInFrist)
      (.blatt .laeuft) (.blatt .spaet24) (.blatt .eingangOffen))
    (.blatt .antrag24)
    (.blatt .sofort)

def bild3 : Baum Lage Blatt :=
  .fragen3 "grund" "Stört Sie ein Fehler: bei\nLadung oder Abstimmung, ein\nGesetzesverstoß oder zu\nwenig Stimmen?" Lage.formgrund n24 (linkM `anfechtungInFrist)
    monatFrage
    (.blatt .andereWege)
    monatFrage

def stimmeFrage : Frage Lage :=
  { id := "stim", text := "Wie haben Sie beim Beschluss\ngestimmt?", zahl := 3,
    antwort := fun i => if i = 0 then "dafür" else if i = 1 then "dagegen" else "gar nicht\noder unsicher",
    wert := fun l => match l.stimme with | .dafuer => 0 | .dagegen => 1 | .keine => 2,
    nor := n29, url := linkM `antragsberechtigtP29 }

def verstAst : Baum Lage Blatt :=
  .fragen3 "verst" "Wurden Sie vorher verständigt,\ndass und worüber\nbeschlossen wird?" Lage.verstaendigt n29 (linkM `fristMonateP29)
    (.blatt .antrag29) (.blatt .antrag29Sechs) (.blatt .antragUnklar)

def nachteilAst : Baum Lage Blatt :=
  .fragen3 "nach" "Belastet Sie die Änderung\nstark, oder reicht die\nRücklage nicht für die\nKosten?" Lage.nachteil n29 (linkM `entscheidung)
    (.frage stimmeFrage (drei (.blatt .jaStimme) verstAst verstAst))
    (.blatt .kein29)
    (.frage stimmeFrage (drei (.blatt .jaStimme) verstAst verstAst))

def bild4 : Baum Lage Blatt :=
  .fragen3 "aend" "Geht es um eine Änderung an\nallgemeinen Teilen, die über\ndas Erhalten hinausgeht (etwa\nUmbau oder Verbesserung)?" Lage.aenderung n29 (linkM `aufhebungsantragRechtzeitig)
    nachteilAst
    (.blatt .ordentlich)
    nachteilAst

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

private def dreiText : String := toString (fristMonateP29 true)
private def sechsText : String := toString (fristMonateP29 false)
private def einText : String := toString fristMonateP24

def Blatt.kasten : Blatt → Kasten
  | .mieter => k "mieter" "Anfechten können nur\nWohnungseigentümer. Als\nMieter wenden Sie sich an\nden Vermieter." n24 (linkM `anfechtungInFrist)
  | .eigenOffen => k "eigoffen" ("Offen: Holen Sie sofort\neinen Grundbuchauszug.\nStehen Sie darin, gilt die\nFrist von " ++ einText ++ " Monat ab\nAnschlag (Bild 2).") n24 (linkM `anfechtungInFrist)
  | .sonderregel => k "sonder" ("Eigene Regeln: Schlüssel\nund Benützung ändern\ngrundsätzlich alle schriftlich\noder das Gericht. Verbrauch:\nzwei Drittel. Energie bei\nAnlagen: Mehrheit.\nVorsorglich binnen " ++ einText ++ " Monat\nanfechten (Bild 2).") "NOR40240620" (linkV `schluessel)
  | .weiterAnschlag => k "w1" "Weiter mit Bild 2." n24 (linkM `anfechtungInFrist)
  | .nichtAngeschlagen => k "kein" "Die Frist läuft noch nicht:\nSie beginnt erst mit dem\nAnschlag, nicht mit der\nÜbersendung. Ob ein Antrag\nschon vorher wirkt, ist offen.\nNach dem Anschlag: Bild 3." n24 (linkM `anfechtungInFrist)
  | .anschlagOffen => k "ansoffen" "Offen: Sehen Sie im Haus\nnach und fragen Sie den\nVerwalter. Rechnen Sie vom\nfrühesten Tag, an dem er\nhängen konnte: Bild 3." n24 (linkM `anfechtungInFrist)
  | .nichtig => k "nichtig" ("Vielleicht liegt gar kein\nwirksamer Beschluss vor.\nIm Zweifel gilt trotzdem die\nFrist: Antrag binnen " ++ einText ++ " Monat\n(Bild 3).") n24 (linkM `befristetAnfechtbar)
  | .weiter3 => k "w3" "Fehler beim Beschluss:\nBild 3. Änderung am Haus:\nauch Bild 4." n24 (linkM `befristetAnfechtbar)
  | .andereWege => k "andere" ("Dafür gibt es diese\nAnfechtung nicht. Änderung\nam Haus: Bild 4. Sonst\nAntrag als Einzelne oder\nEinzelner, oder gegen einen\nMehrheitseigentümer. Im\nZweifel binnen " ++ einText ++ " Monat\nanfechten.") n30 (linkM `gegner)
  | .antrag24 => k "antrag" ("Antrag binnen " ++ einText ++ " Monat ab\nAnschlag beim Bezirksgericht\ndes Hauses, gegen alle\nübrigen Eigentümer. Er muss\nbis dahin dort ankommen.") n24 (linkM `anfechtungInFrist)
  | .laeuft => k "laeuft" "Das Gericht entscheidet.\nIn erster und zweiter\nInstanz ohne Anwalt\nmöglich." "NOR40240622" (linkM `gegner)
  | .spaet24 => k "spaet" ("Dafür ist es zu spät. Offen\nbleiben: bei Änderungen am\nHaus Bild 4; Anträge als\nEinzelne (Rücklage, Arbeiten,\nVerwalter); gegen einen\nMehrheitseigentümer (bei\ngetroffener Maßnahme binnen\ndrei Monaten); Rechte an\nIhrer Wohnung.") n30 (linkM `antragGegenMehrheitseigentuemerInFrist)
  | .sofort => k "sofort" "Offen: Stellen Sie den\nAntrag sofort und klären Sie\nden Tag des Anschlags." n24 (linkM `anfechtungInFrist)
  | .eingangOffen => k "eingang" "Offen: Fragen Sie beim\nGericht, wann er einlangte.\nDer Poststempel zählt nicht.\nIst noch Zeit, sofort\neinbringen." n24 (linkM `anfechtungInFrist)
  | .ordentlich => k "ordent" ("Diese Aufhebung gibt es\nnur bei Änderungen über\ndie Erhaltung hinaus. Fehler\nbeim Beschluss: Bild 3\n(" ++ einText ++ " Monat).") n29 (linkM `aufhebungsantragRechtzeitig)
  | .kein29 => k "kein29" ("Die Aufhebung braucht\nstarke Belastung oder\nfehlende Rücklage. Fehler\nbeim Beschluss: Bild 3\n(" ++ einText ++ " Monat).") n29 (linkM `entscheidung)
  | .jaStimme => k "jastim" ("Aufheben lassen können nur\nÜberstimmte. Wer dafür\nwar, kann es nicht. Fehler:\nBild 3 (" ++ einText ++ " Monat).") n29 (linkM `antragsberechtigtP29)
  | .antrag29 => k "auf3" ("Aufhebung beantragen binnen\n" ++ dreiText ++ " Monaten ab Anschlag beim\nBezirksgericht, gegen alle\nübrigen. Die Frist ist\nzwingend: Danach ist dieser\nWeg zu.") n29 (linkM `aufhebungsantragRechtzeitig)
  | .antrag29Sechs => k "auf6" ("Aufhebung beantragen binnen\n" ++ sechsText ++ " Monaten ab Anschlag beim\nBezirksgericht, gegen alle\nübrigen. Danach ist dieser\nWeg zu.") n29 (linkM `aufhebungsantragRechtzeitig)
  | .antragUnklar => k "aufu" ("Sofort beantragen, möglichst\nbinnen " ++ dreiText ++ " Monaten ab Anschlag.\nWurden Sie nicht verständigt,\nsind es " ++ sechsText ++ " Monate. Danach\nist dieser Weg zu.") n29 (linkM `fristMonateP29)

def diagramm1 : Diagramm := zeichnen "Bild 1: Kann ich anfechten?" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Läuft schon die Frist?" Blatt.kasten bild2
def diagramm3 : Diagramm := zeichnen "Bild 3: Fehler beim Beschluss" Blatt.kasten bild3
def diagramm4 : Diagramm := zeichnen "Bild 4: Änderung am Haus aufheben" Blatt.kasten bild4

def alleBlaetter : List Blatt :=
  [.mieter, .eigenOffen, .sonderregel, .weiterAnschlag, .nichtAngeschlagen, .anschlagOffen, .nichtig, .weiter3, .andereWege,
   .antrag24, .laeuft, .spaet24, .sofort, .eingangOffen, .ordentlich, .kein29, .jaStimme, .antrag29, .antrag29Sechs, .antragUnklar]

/-! ## Vergleich mit dem Modell -/

/-- Die Antwort auf ‚mehr als die Frist vergangen?‘ aus dem Ergebnis der Rechtzeitigkeit: rechtzeitig heißt ‚nein‘. -/
def vorbei : Wertung → Wertung
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- **Satz:** Für jeden Anschlagstag und jeden Tag, an dem Sie fragen: Die Frage zur Monatsfrist führt genau dann zum Antrag,
    wenn `anfechtungInFrist` `ja` sagt; bei `nein` und ohne Antrag zu ‚zu spät‘, bei `offen` zu ‚sofort‘. -/
theorem monatsfrist_wie_modell (a h : Tag) :
    (auswerten { monatVorbei := vorbei (anfechtungInFrist a h), eingebracht := .nein } monatFrage = .antrag24 ↔
      anfechtungInFrist a h = .ja) ∧
    (auswerten { monatVorbei := vorbei (anfechtungInFrist a h), eingebracht := .nein } monatFrage = .spaet24 ↔
      anfechtungInFrist a h = .nein) ∧
    (auswerten { monatVorbei := vorbei (anfechtungInFrist a h), eingebracht := .nein } monatFrage = .sofort ↔
      anfechtungInFrist a h = .offen) := by
  cases hw : anfechtungInFrist a h <;> decide

/-- **Satz:** Bei den Fragen zu § 29 führt die Antwort, ob man verständigt wurde, zur Karte mit den Monaten des Modells. -/
theorem aufhebung_wie_modell (v : Bool) :
    auswerten { verstaendigt := .ofBool v } verstAst = (if v then Blatt.antrag29 else Blatt.antrag29Sechs) ∧
    fristMonateP29 v = (if v then 3 else 6) := by
  cases v <;> decide

/-- **Satz:** Weiß man nicht, ob verständigt wurde, nennt der Baum sofortiges Handeln mit beiden Fristen. -/
theorem unklar_vorsichtig : auswerten { verstaendigt := .offen } verstAst = .antragUnklar := by decide

/-- **Satz:** Ist unklar, ob der Monat vorbei ist oder der Antrag rechtzeitig ankam, sagt der Baum nicht ‚zu spät‘. -/
theorem unklar_nie_zu_spaet (g m e : Wertung) (h : m = .offen ∨ e = .offen) :
    auswerten { formgrund := g, monatVorbei := m, eingebracht := e } bild3 ≠ .spaet24 := by
  revert h; cases g <;> cases m <;> cases e <;> decide

/-- **Satz:** Nur wer nach dem Modell nicht antragsberechtigt ist, landet bei ‚wer dafür war, kann es nicht‘. -/
theorem stimme_wie_modell (s : Stimme) :
    auswerten { aenderung := .ja, nachteil := .ja, stimme := s } bild4 = .jaStimme ↔ antragsberechtigtP29 s = .nein := by
  cases s <;> decide

/-- **Satz:** Die Fristzahlen in den Kästen sind die des Modells. -/
theorem fristzahlen : einText = "1" ∧ dreiText = "3" ∧ sechsText = "6" := by decide

/-- **Satz:** Führt der Baum bei ‚Nachteil: nein‘ aus § 29 heraus, hebt auch das Gericht nach § 29 Abs 2 nichts auf, wenn weder
    übermäßige Beeinträchtigung noch fehlende Deckung vorliegt. -/
theorem kein_nachteil_keine_aufhebung (a : Antrag29) (h1 : a.uebermaessigBeeintraechtigt = false)
    (h2 : a.nichtAusRuecklageGedeckt = false) : entscheidung a = .bleibt := by
  simp [entscheidung, h1, h2]

/-- **Satz:** Jedes Ergebnis steht in mindestens einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (bild1.blaetter ++ bild2.blaetter ++ bild3.blaetter ++ bild4.blaetter).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten [bild1, bild2, bild3, bild4] = true := by decide +kernel

theorem wohlgeformt : [diagramm1, diagramm2, diagramm3, diagramm4].all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : [diagramm1, diagramm2, diagramm3, diagramm4].all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.WEG.DiagrammBeschluss

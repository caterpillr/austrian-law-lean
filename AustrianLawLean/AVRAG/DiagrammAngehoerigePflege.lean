import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AVRAG.Pflegekarenz14c
import AustrianLawLean.BPGG.Pflegekarenzgeld
import AustrianLawLean.UrlG.Pflegefreistellung

/-!
# Entscheidungsbaum ‚Angehörige pflegen‘

Vier Bilder: (1) welche Freistellung passt (§§ 14a, 14b, 14e AVRAG, `NOR40151314`, `NOR40255843`, `NOR40260835`; § 16 UrlG, `NOR40255835`); (2) und (3) Pflegekarenz und
Pflegeteilzeit: für wen, Anspruch oder Vereinbarung (§§ 14c, 14d AVRAG, `NOR40255844`, `NOR40255845`); (4) Antrag auf Pflegekarenzgeld (§§ 21c, 21d BPGG, `NOR40254038`).
Stand 30. Dezember 2026. Die Texte wurden am 29. und 30. Dezember 2026 im RIS gelesen; die Fassung zum 1. Juli 2027 ist bei den verglichenen Paragraphen (AVRAG §§ 14a,
14c, 14d, 14e; BPGG §§ 21c, 21d, 21f) wortgleich.

## Rechtsprechung

Am 30. Dezember 2026 im RIS (Justiz) nach Normen abgefragt: zu §§ 14a, 14c AVRAG und §§ 21c, 21d BPGG kein Treffer; zu § 15 AVRAG nur RS0122892 (ohne Aussage zu einer Anfechtungsfrist,
Volltextsuche nach den Wörtern AVRAG, Motivkündigung und Anfechtungsfrist ohne Treffer). Zu § 16 UrlG (7 Rechtssätze) und § 21h BPGG (RS0142813, RS0143682) sind die Entscheidungen
nicht im Volltext gelesen; kein Kasten stützt sich auf eine Entscheidung.

## Befunde

* **Befund:** Bild 3 nennt den Rechtsanspruch und die mögliche Vereinbarung genau dann, wenn die Modelle `rechtsanspruch` und `vereinbarungMoeglich` sie bejahen
  (`pflege_karenz_wie_modell`); Bild 2 prüft Kreis und Pflegegeld (`pflege_person_wie_modell`).
* **Befund:** Bild 4 nennt den Ausgang des Antrags wie `antragsausgang` (`pflege_geld_wie_modell`).
* **Befund:** Bild 1 fragt zuerst nach dem schwerst kranken Kind: § 14b gibt dafür längere Zeiten als § 14a für die Sterbebegleitung (`pflege_art_reihenfolge`).

## Zweifel

* Ob Geschwister, Schwiegerleute und die übrigen Personen des § 14a Abs 1 Satz 2 auch für §§ 14c, 14d zählen, ist offen; die Bilder schicken dorthin ins Offene.
* Ob die drei Monate auch für den Rechtsanspruch des § 14c Abs 4a gelten, ist offen.
* § 14c Abs 1 letzter Satz und § 14d Abs 1 letzter Satz schließen Karenz und Teilzeit für dieselbe Person nacheinander aus; ob schon die zwei Wochen des Rechtsanspruchs
  zählen, ist offen.

## Nicht modelliert

* Kollektivvertrag, Betriebsvereinbarung, die Ausnahmen des § 1 AVRAG (Länder und Gemeinden, teilweise Bund, Landarbeit; für Hausgehilfen gelten §§ 12 bis 14b nicht), freie
  Dienstverträge, Arbeitslose (Abmeldung nach § 32 AlVG), Höhe des Pflegekarenzgeldes, Angehörigenbonus (siehe `BPGG.Angehoerigenbonus`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 14b, 14c, 14d, 14e AVRAG, § 16 UrlG, §§ 21c, 21d BPGG (Entscheidungsbaum Angehörige pflegen) | `pflege_art_wie_modell`, `pflege_art_reihenfolge`, `pflege_person_wie_modell`, `pflege_karenz_wie_modell`, `pflege_geld_wie_modell`, `pflege_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.AVRAG.DiagrammAngehoerigePflege

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)
open AustrianLawLean.AVRAG.Familienhospiz14a (Kreis rehaAnspruch)
open AustrianLawLean.AVRAG.Pflegekarenz14c (vereinbarungMoeglich rechtsanspruch)
open AustrianLawLean.BPGG.Pflegekarenzgeld (antragsausgang Antragsausgang)
open AustrianLawLean.AVRAG.Pflegekarenz14c (stufeReicht)
open AustrianLawLean.UrlG.Pflegefreistellung (weitereWoche)

def norHospiz : String := "NOR40151314"
def norKind : String := "NOR40255843"
def norReha : String := "NOR40260835"
def norUrlg : String := "NOR40255835"
def norKarenz : String := "NOR40255844"
def norGeld : String := "NOR40254038"

def linkHospiz : String := docs `AustrianLawLean.AVRAG.Familienhospiz14a `AustrianLawLean.AVRAG.Familienhospiz14a.hoechstdauer
def linkReha : String := docs `AustrianLawLean.AVRAG.Familienhospiz14a `AustrianLawLean.AVRAG.Familienhospiz14a.rehaAnspruch
def linkVereinbarung : String := docs `AustrianLawLean.AVRAG.Pflegekarenz14c `AustrianLawLean.AVRAG.Pflegekarenz14c.vereinbarungMoeglich
def linkAnspruch : String := docs `AustrianLawLean.AVRAG.Pflegekarenz14c `AustrianLawLean.AVRAG.Pflegekarenz14c.rechtsanspruch
def linkGeld : String := docs `AustrianLawLean.BPGG.Pflegekarenzgeld `AustrianLawLean.BPGG.Pflegekarenzgeld.antragsausgang

/-- Zwei sichtbare Antworten: Nur ein sicheres Ja führt zum ersten Ast, sonst zum zweiten. -/
def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Nur ein sicheres Nein führt zum ersten Ast, sonst zum zweiten. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Erstes Bild: Welche Freistellung passt? -/

structure LageA where
  /-- Privater Arbeitsvertrag (nicht frei, nicht arbeitslos, nicht bei Bund, Land oder Gemeinde; § 1 AVRAG)? -/
  dienst : Wertung := .offen
  /-- § 14a: Sterbebegleitung? -/
  sterbe : Wertung := .offen
  /-- § 14b: schwerst krankes Kind? -/
  kind : Wertung := .offen
  /-- § 14e: Kind unter 14 mit bewilligtem stationärem Rehabilitationsaufenthalt? -/
  reha : Wertung := .offen
  /-- § 16 UrlG: nur ein paar Tage wegen Krankheit? -/
  kurz : Wertung := .offen

inductive BlattA where
  | andere
  | hospiz
  | hospizKind
  | reha
  | kurz
  | laenger
  deriving DecidableEq, Repr

def artBaum : Baum LageA BlattA :=
  sicherJa "dienst" "Privater Arbeitsvertrag?\nNicht frei, nicht arbeitslos,\nnicht bei Bund, Land oder\nGemeinde, nicht in Land- und\nForstarbeit oder Haushalt." LageA.dienst norKarenz linkVereinbarung
    (sicherJa "kind" "Ist Ihr Kind, auch\nStief- oder Pflegekind,\nschwerst krank?" LageA.kind norKind linkHospiz (.blatt .hospizKind)
      (sicherJa "sterbe" "Wollen Sie einen\nsterbenden Menschen\nbegleiten?" LageA.sterbe norHospiz linkHospiz (.blatt .hospiz)
        (sicherJa "reha" "Ihr Kind unter 14 mit\nbewilligter Reha mit\nAufenthalt?" LageA.reha norReha linkReha (.blatt .reha)
          (sicherJa "kurz" "Nur ein paar Tage,\nweil jemand krank ist?" LageA.kurz norUrlg linkHospiz (.blatt .kurz) (.blatt .laenger)))))
    (.blatt .andere)

def BlattA.kasten : BlattA → Kasten
  | .andere => { id := "a-andere", text := "Offen: Andere, oft\nähnliche Regeln. Fragen\nSie Kammer, Dienststelle\noder AMS vor dem\nFernbleiben.", nor := norKarenz, url := linkVereinbarung }
  | .hospiz => { id := "a-hospiz", text := "Familienhospiz, nahe\nAngehörige: schriftlich\nverlangen, Beginn und\nDauer. Höchstens 3,\nverlängert 6 Monate.\nGeld: Bild 4.", nor := norHospiz, url := linkHospiz }
  | .hospizKind => { id := "a-hkind", text := "Familienhospiz:\nschriftlich verlangen.\nZuerst bis 5, verlängert\n9 Monate. Voll genutzt\nund neue Therapie: noch\n2× je bis 9.\nGeld: Bild 4.", nor := norKind, url := linkHospiz }
  | .reha => { id := "a-reha", text := "Anspruch auf bis zu\n4 Wochen pro Jahr,\nunbezahlt. Bewilligung\nbinnen 1 Woche vorlegen.\nGeld: Bild 4.", nor := norReha, url := linkReha }
  | .kurz => { id := "a-kurz", text := "Pflegefreistellung:\nbezahlt, 1 Woche im\nArbeitsjahr, für Kinder\nbis 12 eine zweite. Für\nnahe Angehörige oder\nim Haushalt.", nor := norUrlg, url := linkHospiz }
  | .laenger => { id := "a-lang", art := .zwischen, text := "Pflegekarenz oder\nPflegeteilzeit.\nWeiter mit Bild 2.", nor := norKarenz, url := linkVereinbarung }

/-! ## Zweites Bild: Pflegekarenz und Pflegeteilzeit -/

structure LageK where
  /-- Ehe-, eingetragene oder Lebenspartner, gerade Linie, Wahl- und Pflegekinder, Kinder des Partners im Haushalt? -/
  nah : Wertung := .offen
  /-- Geschwister, Schwiegerleute, Wahl- oder Pflegeeltern, andere Kinder des Partners? -/
  weit : Wertung := .offen
  /-- § 14c Abs 1: Pflegegeld ab Stufe 3, bei Demenz oder Minderjährigen ab Stufe 1? -/
  stufe : Wertung := .offen
  /-- § 14c Abs 4a: mehr als fünf Beschäftigte? -/
  gross : Wertung := .offen
  /-- § 14c Abs 1: Arbeitsverhältnis seit drei Monaten? -/
  dreiMonate : Wertung := .offen

inductive BlattK where
  | keinAngehoeriger
  | weitUnklar
  | pflegegeld
  | zuNiedrig
  | weiter
  deriving DecidableEq, Repr

/-- Wer die Person ist: sicher nah `ja`, sicher keiner der beiden Kreise `nein`, sonst `offen`. -/
def LageK.kreis (l : LageK) : Wertung := if l.nah = .ja then .ja else if l.nah = .nein ∧ l.weit = .nein then .nein else .offen

def karenzBaum : Baum LageK BlattK :=
  .fragen3 "nah" "Wer ist die Person?\nJa: Partner, Eltern,\nGroßeltern, Kind, Enkel,\nPflegekind, Kind des\nPartners im Haushalt.\nUnklar: Geschwister,\nSchwiegerleute o. Ä." LageK.kreis norKarenz linkVereinbarung
    (.fragen3 "stufe" "Pflegegeld Stufe 3+\nbeim Antritt? Bei Demenz\noder unter 18: Stufe 1." LageK.stufe norKarenz linkVereinbarung
      (.blatt .weiter) (.blatt .zuNiedrig) (.blatt .pflegegeld))
    (.blatt .keinAngehoeriger) (.blatt .weitUnklar)

def BlattK.kasten : BlattK → Kasten
  | .keinAngehoeriger => { id := "k-kein", text := "Offen: Keine gesetzliche\nPflegekarenz. Fragen Sie\nnach unbezahltem Urlaub.", nor := norKarenz, url := linkVereinbarung }
  | .weitUnklar => { id := "k-weit", text := "Offen: Nicht sicher, ob\nsie zählen. Vor dem\nFernbleiben schriftlich\nvereinbaren, Kammer\nfragen.", nor := norKarenz, url := linkVereinbarung }
  | .pflegegeld => { id := "k-pg", text := "Offen: Erst Pflegegeld\nklären. Früh beantragen:\nEs gebührt erst ab dem\nMonat nach dem Antrag.", nor := norKarenz, url := linkVereinbarung }
  | .zuNiedrig => { id := "k-nied", text := "Offen: Dafür keine\nPflegekarenz. Höheres\nPflegegeld prüfen oder\nunbezahlten Urlaub.", nor := norKarenz, url := linkVereinbarung }
  | .weiter => { id := "k-weiter", art := .zwischen, text := "Die Person passt.\nWeiter mit Bild 3.", nor := norKarenz, url := linkVereinbarung }

/-! ## Drittes Bild: Anspruch oder Vereinbarung? -/

structure LageB where
  /-- § 14c Abs 4a: mehr als fünf Beschäftigte? -/
  gross : Wertung := .offen
  /-- § 14c Abs 1: Arbeitsverhältnis seit drei Monaten? -/
  dreiMonate : Wertung := .offen

inductive BlattB where
  | anspruch
  | anspruchUnklar
  | vereinbarung
  | zuKurz
  | betriebUnklar
  deriving DecidableEq, Repr

def betriebBaum : Baum LageB BlattB :=
  .fragen3 "gross" "Arbeiten im Betrieb\nmehr als 5 Menschen?" LageB.gross norKarenz linkAnspruch
    (sicherJa "d3a" "Arbeiten Sie dort seit\nmindestens 3 Monaten?" LageB.dreiMonate norKarenz linkAnspruch (.blatt .anspruch) (.blatt .anspruchUnklar))
    (sicherJa "d3b" "Arbeiten Sie dort seit\nmindestens 3 Monaten?" LageB.dreiMonate norKarenz linkVereinbarung (.blatt .vereinbarung) (.blatt .zuKurz))
    (.blatt .betriebUnklar)

def BlattB.kasten : BlattB → Kasten
  | .anspruch => { id := "b-ja", text := "Anspruch auf 2 Wochen,\nweitere 2 ohne Einigung.\nBis 3 Monate nur mit\nschriftlicher\nVereinbarung. Karenz\noder Teilzeit, nicht\nbeides; ob die 2 Wochen\nschon zählen, ist offen.", nor := norKarenz, url := linkAnspruch }
  | .anspruchUnklar => { id := "b-unk", text := "Offen: Unter 3 Monaten\nist der 2-Wochen-\nAnspruch unklar. Vorher\nschriftlich vereinbaren.", nor := norKarenz, url := linkAnspruch }
  | .vereinbarung => { id := "b-ver", text := "Nur mit schriftlicher\nVereinbarung, 1 bis 3\nMonate. Anspruch erst\nab 6 Beschäftigten.\nKarenz oder Teilzeit,\nnicht nacheinander.", nor := norKarenz, url := linkVereinbarung }
  | .zuKurz => { id := "b-kurz", text := "Offen: Noch keine\nVereinbarung (3 Monate).\nSaisonbetrieb: eigene\nRegel. Kammer fragen.", nor := norKarenz, url := linkVereinbarung }
  | .betriebUnklar => { id := "b-gross", text := "Offen: Betriebsgröße\nklären (Betriebsrat,\nKammer). Mehr als 5:\nAnspruch auf 2 Wochen,\nsonst nur vereinbaren.", nor := norKarenz, url := linkAnspruch }

/-! ## Viertes Bild: Pflegekarenzgeld -/

structure LageG where
  /-- § 21c Abs 2: drei Monate vor Beginn voll versichert? -/
  versichert : Wertung := .offen
  /-- § 21d Abs 3: höchstens zwei Monate seit Beginn? -/
  zweiMonate : Wertung := .offen
  /-- Ist die Karenz schon vorbei? -/
  vorbei : Wertung := .offen
  /-- § 21d Abs 3 Satz 1: nur auf Grund des Rechtsanspruchs, ohne Vereinbarung? -/
  nurAnspruch : Wertung := .offen

inductive BlattG where
  | versicherung
  | abBeginn
  | abAntrag
  | spaet
  deriving DecidableEq, Repr

def geldBaum : Baum LageG BlattG :=
  sicherJa "vers" "Vor dem Beginn 3 Monate\nin diesem Job voll\nversichert?" LageG.versichert norGeld linkGeld
    (sicherJa "zwei" "Höchstens 2 Monate\nseit dem Beginn?" LageG.zweiMonate norGeld linkGeld
      (sicherNein "vorb" "Schon wieder zurück?" LageG.vorbei norGeld linkGeld (.blatt .abBeginn)
        (sicherNein "nur" "Nur die 2 oder 4 Wochen\nPflegekarenz oder -teilzeit\nohne Vereinbarung? (Nein\nbei Hospiz und Kinder-Reha.)" LageG.nurAnspruch norGeld linkGeld (.blatt .abBeginn) (.blatt .spaet)))
      (sicherNein "vorb2" "Schon wieder zurück?" LageG.vorbei norGeld linkGeld (.blatt .abAntrag) (.blatt .spaet)))
    (.blatt .versicherung)

def BlattG.kasten : BlattG → Kasten
  | .versicherung => { id := "g-vers", text := "Offen: Vielleicht kein\nGeld. Sofort beantragen:\nFrist 2 Monate ab Beginn;\nnur 2 bis 4 Wochen ohne\nVereinbarung: bis zum Ende.", nor := norGeld, url := linkGeld }
  | .abBeginn => { id := "g-ab", text := "Antrag jetzt beim\nSozialministeriumservice.\nGeld ab Beginn.", nor := norGeld, url := linkGeld }
  | .abAntrag => { id := "g-tag", text := "Antrag heute stellen:\nGeld erst ab diesem\nTag, früheres ist weg.", nor := norGeld, url := linkGeld }
  | .spaet => { id := "g-spaet", text := "Offen: Wohl zu spät.\nTrotzdem sofort\nbeantragen und einen\nBescheid verlangen.", nor := norGeld, url := linkGeld }

def artDiagramm : Diagramm := zeichnen "Angehörige pflegen: Was passt?" BlattA.kasten artBaum
def karenzDiagramm : Diagramm := zeichnen "Pflegekarenz: Für wen geht das?" BlattK.kasten karenzBaum
def betriebDiagramm : Diagramm := zeichnen "Pflegekarenz: Anspruch oder Vereinbarung?" BlattB.kasten betriebBaum
def geldDiagramm : Diagramm := zeichnen "Pflegekarenzgeld beantragen" BlattG.kasten geldBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Bild 1 nennt die Rehabilitation genau dann, wenn `rehaAnspruch` sie bejaht und weder ein schwerst krankes Kind noch eine Sterbebegleitung angegeben ist. -/
theorem pflege_art_wie_modell (sterbe kind u b k : Bool) :
    auswerten { dienst := .ja, sterbe := .ofBool sterbe, kind := .ofBool kind, reha := .ofBool (rehaAnspruch (if u then 13 else 14) b), kurz := .ofBool k } artBaum = .reha ↔
      rehaAnspruch (if u then 13 else 14) b = true ∧ kind = false ∧ sterbe = false := by
  cases sterbe <;> cases kind <;> cases u <;> cases b <;> cases k <;> decide

/-- **Satz:** Bei sicherem Arbeitsvertrag geht das schwerst kranke Kind allen anderen Antworten vor, auch der Sterbebegleitung; danach kommt die Sterbebegleitung. Ohne sicheres
Ja zum Arbeitsvertrag endet das Bild im Offenen. -/
theorem pflege_art_reihenfolge (l : LageA) :
    (l.dienst ≠ .ja → auswerten l artBaum = .andere) ∧
    (l.dienst = .ja → l.kind = .ja → auswerten l artBaum = .hospizKind) ∧
    (l.dienst = .ja → l.kind ≠ .ja → l.sterbe = .ja → auswerten l artBaum = .hospiz) := by
  obtain ⟨d, s, c, r, k⟩ := l
  cases d <;> cases s <;> cases c <;> cases r <;> cases k <;> decide

/-- **Satz:** Die Zahlen in Bild 1 stehen in den Modellen: Höchstdauern drei und sechs, fünf und neun Monate; erneut nur nach voller Ausschöpfung und höchstens zweimal; die
weitere Woche Pflegefreistellung unter 12 Jahren, mit 12 offen. -/
theorem pflege_dauern_wie_modell :
    Familienhospiz14a.hoechstdauer false = (3, 6) ∧ Familienhospiz14a.hoechstdauer true = (5, 9) ∧ Familienhospiz14a.rehaHoechstWochen = 4 ∧
    Familienhospiz14a.rehaVorlageTage = 7 ∧ Familienhospiz14a.erneutMoeglich true 1 .ja = .ja ∧ Familienhospiz14a.erneutMoeglich true 2 .ja = .nein ∧
    Familienhospiz14a.erneutMoeglich false 0 .ja = .nein ∧ weitereWoche 11 = some true ∧ weitereWoche 12 = none ∧ weitereWoche 13 = some false := by
  decide

/-- Der Angehörigenkreis des Modells zu den Antworten in Bild 2. -/
def kreisAus (nah weit : Bool) : Kreis := if nah then .urlg16 else if weit then .erweitert else .andere

/-- **Satz:** Bild 2 schickt genau dann zu Bild 3, wenn `vereinbarungMoeglich` (bei drei Monaten Dienst) für Kreis, Stufe und Demenz oder Minderjährigkeit ja sagt. -/
theorem pflege_person_wie_modell (nah weit demenz : Bool) (s : Fin 8) :
    auswerten { nah := .ofBool nah, weit := .ofBool weit, stufe := .ofBool (stufeReicht s.val demenz) } karenzBaum = .weiter ↔
      vereinbarungMoeglich 3 s.val demenz (kreisAus nah weit) = .ja := by
  revert nah weit demenz s; decide +kernel

/-- **Satz:** Bild 3 nennt (für eine passende Person) den Rechtsanspruch genau dann, wenn `rechtsanspruch` ihn bejaht, und die Vereinbarung ohne Anspruch genau dann,
wenn `vereinbarungMoeglich` sie bejaht und der Betrieb klein ist; ist die Betriebsgröße unklar, sagt das Bild das. -/
theorem pflege_karenz_wie_modell (gross d3 : Bool) :
    (auswerten { gross := .ofBool gross, dreiMonate := .ofBool d3 } betriebBaum = .anspruch ↔
      rechtsanspruch (if gross then 6 else 5) (if d3 then 3 else 2) 3 false .urlg16 = .ja) ∧
    (auswerten { gross := .ofBool gross, dreiMonate := .ofBool d3 } betriebBaum = .vereinbarung ↔
      (vereinbarungMoeglich (if d3 then 3 else 2) 3 false .urlg16 = .ja ∧ gross = false)) ∧
    auswerten { gross := .offen, dreiMonate := .ofBool d3 } betriebBaum = .betriebUnklar := by
  cases gross <;> cases d3 <;> decide

/-- Der Antrag des Modells zu den Antworten in Bild 3 (Beginn 2. März 2026, Fristende 4. Mai 2026). -/
def antragAus (zwei vorbei nur : Bool) : Antragsausgang :=
  antragsausgang kalender2026 ⟨2026, 3, 2⟩
    (if vorbei then (if zwei then tagNr 2026 3 20 else tagNr 2026 5 20) else tagNr 2026 7 1)
    (if zwei then tagNr 2026 4 1 else tagNr 2026 6 1) nur

/-- **Satz:** Bild 4 nennt den Ausgang wie `antragsausgang`. -/
theorem pflege_geld_wie_modell (zwei vorbei nur : Bool) :
    auswerten { versichert := .ja, zweiMonate := .ofBool zwei, vorbei := .ofBool vorbei, nurAnspruch := .ofBool nur } geldBaum =
      (match antragAus zwei vorbei nur with | .abBeginn => .abBeginn | .abAntragstag => .abAntrag | .zurueckgewiesen => .spaet) := by
  cases zwei <;> cases vorbei <;> cases nur <;> decide +kernel

/-- **Satz:** Ohne sicheres Ja zur Versicherung führt Bild 4 immer zum offenen Kasten, der zum sofortigen Antrag rät. -/
theorem pflege_geld_ohne_versicherung (l : LageG) (h : l.versichert ≠ .ja) : auswerten l geldBaum = .versicherung := by
  obtain ⟨v, z, w, n⟩ := l
  cases v <;> cases z <;> cases w <;> cases n <;> first | exact absurd rfl h | decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem pflege_jedes_blatt :
    (∀ b : BlattA, b ∈ artBaum.blaetter) ∧ (∀ b : BlattK, b ∈ karenzBaum.blaetter) ∧ (∀ b : BlattB, b ∈ betriebBaum.blaetter) ∧ (∀ b : BlattG, b ∈ geldBaum.blaetter) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem pflege_anfang : artDiagramm.knoten.head?.map (·.id) = some "dienst" ∧ karenzDiagramm.knoten.head?.map (·.id) = some "nah" ∧ betriebDiagramm.knoten.head?.map (·.id) = some "gross" ∧
    geldDiagramm.knoten.head?.map (·.id) = some "vers" := by
  decide +kernel

theorem pflege_offen_sichtbar : offeneGezeichnet BlattA.kasten [artBaum] = true ∧ offeneGezeichnet BlattK.kasten [karenzBaum] = true ∧ offeneGezeichnet BlattB.kasten [betriebBaum] = true ∧
    offeneGezeichnet BlattG.kasten [geldBaum] = true := by
  decide +kernel

theorem pflege_verlinkt : alleKnotenVerlinkt artDiagramm = true ∧ alleKnotenVerlinkt karenzDiagramm = true ∧ alleKnotenVerlinkt betriebDiagramm = true ∧ alleKnotenVerlinkt geldDiagramm = true := by
  decide +kernel

theorem pflege_wohlgeformt : artDiagramm.Wohlgeformt ∧ karenzDiagramm.Wohlgeformt ∧ betriebDiagramm.Wohlgeformt ∧ geldDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.AVRAG.DiagrammAngehoerigePflege

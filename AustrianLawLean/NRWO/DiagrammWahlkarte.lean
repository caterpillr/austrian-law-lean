import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.NRWO.Wahlkarte
import AustrianLawLean.BPraesWG.Wahlkarte
import AustrianLawLean.EuWO.Wahlkarte

/-!
# Entscheidungsbaum: Wahlkarte beantragen und rechtzeitig zurückgeben

Fünf Bilder zur Nationalratswahl: der Anspruch (Bild 1), die Termine für den Antrag (Bild 2), nicht ins Wahllokal (Spital, Haft, Ausland, bettlägerig;
Bild 3), Probleme mit der Karte (Bild 4) und der Rückweg (Bild 5). Grundlage: §§ 38, 39, 56, 60, 70, 72, 73 NRWO 1992 und § 28 (Berichtigung des Wählerverzeichnisses), gelesen in der am
30. Dezember 2026 geltenden Fassung; die Liste des RIS zum 1. Jänner 2027 weist für diese Paragraphen keine neue Fassung aus. Die Fristen der Kästen
stammen aus `NRWO.Wahlkarte`; Bundespräsidentenwahl und Europawahl rechnen beim Antrag gleich (`antrag_wie_bpraes`, `antrag_wie_europa`).

## Rechtsprechung

Zu den Kästen dieser Bäume wurde keine gesondert gelesen; die eingebundenen Module nennen ihre.

## Befunde

* **‚Zu spät‘ nur, wenn auch der mündliche Antrag nicht mehr geht (`antrag_spaet_wie_modell`):** Der Kasten erscheint erst, wenn das Modell den schriftlichen Antrag mit Übergabe und den mündlichen verneint.
* **Was unklar ist, führt nie zur Verneinung (`antrag_unklar_nie_spaet`).**

## Zweifel

* Ob jemand, dessen Wahlkarte abhanden gekommen ist, im Wahllokal ohne sie wählen darf, sagt die NRWO nicht ausdrücklich. § 70 verlangt von Wählern mit Wahlkarte, sie der Behörde zu übergeben;
  § 39 Abs 7 schließt ein Duplikat aus. Der Baum sagt ‚offen‘ und rät, nicht damit zu rechnen.
* Ob ‚bis … 12.00 Uhr‘ die volle Minute noch einschließt, ist offen; der Baum sagt ‚vor 12 Uhr‘.
* Am letzten Tag des schriftlichen Antrags nennt § 39 keine Uhrzeit; ob die Behörde nach den Amtsstunden noch empfängt, ist nicht geregelt.

## Nicht modelliert

* Die Verhinderung selbst (Eingabe), die Glaubhaftmachung der Identität, Abholung durch Bevollmächtigte, Abholung hinterlegter Sendungen (§ 39 Abs 8), besondere Wahlsprengel (§ 72).
* Die Mängel der Stimmabgabe (Unterschrift, Zukleben) rechnet `NRWO.Wahlkarte.gruende`; die Kästen nennen nur die häufigen.
* Der zweite Wahlgang der Bundespräsidentenwahl und die Landtags- und Gemeinderatswahlen (Tabelle auf der Seite, `Wahlen.Wahlkarte`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume zur Wahlkarte (§§ 38, 39, 60, 70, 72, 73 NRWO) | `antrag_wie_modell`, `antrag_spaet_wie_modell`, `antrag_wie_bpraes`, `antrag_wie_europa`, `rueckweg_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.NRWO.DiagrammWahlkarte

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open NRWO.Wahlkarte

inductive Blatt where
  | berichtigen | nichtImVerzeichnis | gemeinde | keinAnspruch | termine | schonDa | frueh | beide | persoenlich | spaet
  | auslandWeg | anstalt | anstaltFragen | besuch | gewoehnlich
  | nichtAngekommen | verlorenOffen | duplikat | keinDuplikat | gewaehlt | weiter
  | lokal | unfertig | botschaft | post | abgeben
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  /-- Im Wählerverzeichnis eingetragen. -/
  verzeichnis : Wertung
  /-- Der Einsichtszeitraum läuft noch. -/
  berichtigen : Wertung
  /-- Verhindert oder nicht imstande, ins Wahllokal zu kommen (§ 38). -/
  verhindert : Wertung
  beantragt : Wertung
  /-- Spätestens der vierte Tag vor dem Wahltag. -/
  vierterTag : Wertung
  /-- Noch vor dem zweiten Tag vor dem Wahltag, 12 Uhr. -/
  zweiterMittag : Wertung
  bevollmaechtigt : Wertung
  ausland : Wertung
  einrichtung : Wertung
  anstaltslokal : Wertung
  gebunden : Wertung
  erhalten : Wertung
  verloren : Wertung
  kaputt : Wertung
  verschlossen : Wertung
  abgegeben : Wertung
  imLokal : Wertung
  fertig : Wertung
  botschaft : Wertung
  post : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlAnspruch : String := link `AustrianLawLean.NRWO.Wahlkarte `anspruch
def urlAntrag : String := link `AustrianLawLean.NRWO.Wahlkarte `antragRechtzeitig
def urlDuplikat : String := link `AustrianLawLean.NRWO.Wahlkarte `duplikat
def urlBrief : String := link `AustrianLawLean.NRWO.Wahlkarte `rechtzeitig
def urlWeiter : String := link `AustrianLawLean.NRWO.Wahlkarte `weiterleitungPflicht
def urlPost : String := link `AustrianLawLean.NRWO.Wahlkarte `postZusage
def urlVerzeichnis : String := link `AustrianLawLean.NRWO.Waehlerverzeichnis `berichtigungZulaessig

def nor28 : String := "NOR40188340"
def nor38 : String := "NOR40250833"
def nor39 : String := "NOR40250834"
def nor60 : String := "NOR40250843"
def nor70 : String := "NOR40250851"
def nor72 : String := "NOR40250854"

def jn (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar"
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => antwort i, wert := fun l => stelle (wert l) } (drei ja nein offen)

/-- Bild 2: die Termine für den Antrag. Bei ‚unklar‘ nimmt der Baum den sicheren Weg. -/
def zeitBaum : Baum Lage Blatt :=
  jn "vierter" "Ist heute noch der vierte Tag\nvor dem Wahltag oder früher?\n(Sonntagswahl: bis Mittwoch)" Lage.vierterTag nor39 urlAntrag (.blatt .frueh)
    (jn "zweiter" "Ist es noch vor dem zweiten Tag\nvor dem Wahltag, 12 Uhr?\n(Freitag, 12 Uhr)" Lage.zweiterMittag nor39 urlAntrag
      (jn "bevoll" "Kann eine von Ihnen bevoll-\nmächtigte Person die Karte\npersönlich entgegennehmen?" Lage.bevollmaechtigt nor39 urlAntrag (.blatt .beide) (.blatt .persoenlich) (.blatt .persoenlich))
      (.blatt .spaet) (.blatt .persoenlich))
    (.blatt .persoenlich)

def terminBaum : Baum Lage Blatt :=
  jn "beantragt" "Haben Sie die Wahlkarte\nschon rechtzeitig beantragt?" Lage.beantragt nor39 urlAntrag (.blatt .schonDa) zeitBaum zeitBaum

/-- Bild 1: Gibt es eine Wahlkarte? Wer bei der Verhinderung unklar ist, liest wie ‚ja‘: Die Termine stehen in Bild 2. -/
def anspruchBaum : Baum Lage Blatt :=
  jn "verzeichnis" "Stehen Sie für diese Wahl im\nWählerverzeichnis einer Gemeinde?\n(auch aus dem Ausland)" Lage.verzeichnis nor39 urlVerzeichnis
    (jn "verhindert" "Können Sie am Wahltag nicht in\nIhr Wahllokal (verreist, Ausland,\nkrank, alt, Haft)?" Lage.verhindert nor38 urlAnspruch (.blatt .termine) (.blatt .keinAnspruch) (.blatt .termine))
    (jn "berichtigen" "Liegt das Verzeichnis noch zur\nEinsicht auf (Kundmachung\nder Gemeinde)?" Lage.berichtigen nor28 urlVerzeichnis (.blatt .berichtigen) (.blatt .nichtImVerzeichnis) (.blatt .berichtigen))
    (.blatt .gemeinde)

/-- Bild 2: nicht ins Wahllokal. -/
def ortBaum : Baum Lage Blatt :=
  jn "ausland" "Sind Sie am Wahltag\nim Ausland?" Lage.ausland nor39 urlAntrag (.blatt .auslandWeg)
    (jn "einrichtung" "Sind Sie in einem Spital,\nPflegeheim, Wohnheim oder\nin Haft?" Lage.einrichtung nor72 urlAnspruch
      (jn "anstaltslokal" "Gibt es dort ein eigenes\nWahllokal (besonderer\nSprengel)?" Lage.anstaltslokal nor72 urlAnspruch (.blatt .anstalt) (.blatt .anstaltFragen) (.blatt .anstaltFragen))
      (jn "gebunden" "Können Sie wegen Krankheit,\nAlter oder Behinderung nicht\nins Wahllokal?" Lage.gebunden nor38 urlAnspruch (.blatt .besuch) (.blatt .gewoehnlich) (.blatt .besuch))
      (.blatt .anstaltFragen))
    (.blatt .auslandWeg)

/-- Bild 3: die Karte. -/
def karteBaum : Baum Lage Blatt :=
  jn "erhalten" "Haben Sie die Wahlkarte\nin der Hand?" Lage.erhalten nor39 urlAntrag
    (jn "kaputt" "Ist sie beschädigt oder haben\nSie sie falsch ausgefüllt?" Lage.kaputt nor39 urlDuplikat
      (jn "verschlossen" "Ist sie schon zugeklebt oder\ndie Erklärung unterschrieben?" Lage.verschlossen nor39 urlDuplikat (.blatt .keinDuplikat) (.blatt .duplikat) (.blatt .keinDuplikat))
      (jn "abgegeben" "Haben Sie sie schon abgeschickt\noder abgegeben?" Lage.abgegeben nor60 urlBrief (.blatt .gewaehlt) (.blatt .weiter) (.blatt .gewaehlt))
      (.blatt .keinDuplikat))
    (jn "verloren" "War die Karte schon bei Ihnen\nund ist jetzt weg?" Lage.verloren nor39 urlDuplikat (.blatt .verlorenOffen) (.blatt .nichtAngekommen) (.blatt .verlorenOffen))
    (.blatt .nichtAngekommen)

/-- Ab der Frage, ob die Karte fertig ausgefüllt ist. -/
def fertigBaum : Baum Lage Blatt :=
  jn "fertig" "Ist die Karte ausgefüllt,\nunterschrieben und zugeklebt?" Lage.fertig nor60 urlBrief
    (jn "botschaft" "Sind Sie im Ausland und geben\nsie bei Botschaft, Konsulat\noder Truppe ab?" Lage.botschaft nor60 urlWeiter (.blatt .botschaft)
      (jn "post" "Bringen Sie sie bis Samstag,\n9 Uhr, in Österreich zur Post?\n(Sonntagswahl)" Lage.post nor60 urlPost (.blatt .post) (.blatt .abgeben) (.blatt .abgeben))
      (.blatt .abgeben))
    (.blatt .unfertig) (.blatt .unfertig)

/-- Bild 5: der Rückweg. -/
def rueckBaum : Baum Lage Blatt :=
  jn "lokal" "Wollen Sie am Wahltag im\nWahllokal wählen (Karte noch\nnicht benützt)?" Lage.imLokal nor70 urlBrief (.blatt .lokal) fertigBaum fertigBaum

def Blatt.text : Blatt → String
  | .berichtigen => "Offen: Heute bei der\nGemeinde Berichtigung\nbeantragen, sonst\nkeine Wahlkarte."
  | .nichtImVerzeichnis => "Keine Wahlkarte.\nNur wenn schon ein\nAntrag zum Verzeichnis\nläuft: bei der\nGemeinde nachfragen."
  | .gemeinde => "Offen: Heute bei der\nGemeinde fragen, ob\nSie im Wähler-\nverzeichnis stehen."
  | .keinAnspruch => "Kein Anspruch auf\neine Karte: Wählen\nSie in Ihrem\nWahllokal."
  | .termine => "Weiter mit Bild 2\n(bis wann beantragen)."
  | .schonDa => "Weiter mit Bild 4\n(Karte) und Bild 5\n(Rückweg)."
  | .frueh => "Jetzt beantragen, bei\nder Gemeinde, nur selbst:\nschriftlich (muss bis\nMittwoch dort sein,\nSonntagswahl) oder\npersönlich. Grund und\nAusweis. Kein Telefon."
  | .beide => "Bis Freitag, 12 Uhr\n(Sonntagswahl):\nschriftlich oder\npersönlich, die Karte\nholt die bevollmächtigte\nPerson. Grund, Ausweis."
  | .persoenlich => "Sofort selbst zur\nGemeinde und mündlich\nbeantragen: bis Freitag,\n12 Uhr (Sonntagswahl),\nmit Ausweis und Grund.\nKein Telefon."
  | .spaet => "Für eine Wahlkarte zu\nspät. Gehen Sie am\nWahltag mit Ausweis in\nIhr Wahllokal (oder das\nim Heim, Spital, in Haft)."
  | .auslandWeg => "Wahlkarte beantragen,\nauch bei der Botschaft.\nStimme: Briefwahl, Ankunft\nWahltag 17 Uhr (Bild 5).\nAuslandsösterreicher:\nDauerantrag möglich."
  | .anstalt => "Dort wählen. Wer mobil\nist, muss dorthin. Zu\nBettlägerigen kann die\nBehörde kommen. In anderer\nGemeinde eingetragen:\nWahlkarte (Bild 2)."
  | .anstaltFragen => "Offen: Leitung und Gemeinde\nfragen. Sonst Wahlkarte\nbeantragen (Bild 2) und\num Besuch der besonderen\nWahlbehörde ersuchen."
  | .besuch => "Wahlkarte beantragen und\num Besuch der besonderen\nWahlbehörde ersuchen\n(Räume genau angeben),\nauch nachträglich bis\nFreitag, 12 Uhr. Oder\nBriefwahl."
  | .gewoehnlich => "Wahlkarte wie\nüblich: Bild 1 und 2."
  | .nichtAngekommen => "Offen: Bei der\nGemeinde fragen\n(Status). Nicht\nabgeholte Post\nholt die Gemeinde\nund gibt sie am\nWahltag aus."
  | .verlorenOffen => "Offen: Kein\nDuplikat. Suchen,\nGemeinde fragen.\nOhne Karte dürfen\nSie vermutlich\nnicht wählen."
  | .duplikat => "Sofort zur\nGemeinde zurück-\nbringen. Sie kann\neine neue Karte\nausstellen."
  | .keinDuplikat => "Offen: Für diese\nKarte ist kein\nDuplikat vorge-\nsehen. Karte be-\nhalten, Gemeinde\nfragen."
  | .gewaehlt => "Die Stimme zählt\nnur, wenn die Karte\nrechtzeitig\neinlangt (Stand\nprüfen). Keine\nzweite Karte."
  | .weiter => "Weiter mit Bild 5."
  | .lokal => "Karte unbenützt und\nAusweis mitnehmen. In\njedem Wahllokal für\nKartenwähler, während\nder Öffnungszeit."
  | .unfertig => "Ins Wahllokal mit der\nKarte, oder: Stimmzettel\nins Kuvert, in die Karte,\nunterschreiben, zukleben.\nSonst ist die Stimme\nungültig."
  | .botschaft => "Bis zum 6. Tag vor dem\nWahltag dort abgeben\n(außerhalb EWR und\nSchweiz: 9. Tag). Später:\nselbst so schicken, dass\nsie am Wahltag bis\n17 Uhr einlangt."
  | .post => "Absenden. Es zählt das\nEinlangen: am Wahltag\nbis 17 Uhr bei der\nBezirkswahlbehörde, nicht\nder Poststempel."
  | .abgeben => "Am Wahltag selbst oder\ndurch jemanden abgeben:\nim Wahllokal (Öffnungs-\nzeit) oder bei der\nBezirkswahlbehörde\nbis 17 Uhr."

def Blatt.kennung : Blatt → String
  | .berichtigen => "a-berichtigen" | .nichtImVerzeichnis => "a-nicht" | .gemeinde => "a-gemeinde" | .keinAnspruch => "a-kein" | .schonDa => "a-schon" | .termine => "a-termine" | .frueh => "a-frueh"
  | .beide => "a-beide" | .persoenlich => "a-persoenlich" | .spaet => "a-spaet"
  | .auslandWeg => "o-ausland" | .anstalt => "o-anstalt" | .anstaltFragen => "o-fragen" | .besuch => "o-besuch" | .gewoehnlich => "o-gewoehnlich"
  | .nichtAngekommen => "k-nicht" | .verlorenOffen => "k-verloren" | .duplikat => "k-duplikat" | .keinDuplikat => "k-keinduplikat" | .gewaehlt => "k-gewaehlt" | .weiter => "k-weiter"
  | .lokal => "r-lokal" | .unfertig => "r-unfertig" | .botschaft => "r-botschaft" | .post => "r-post" | .abgeben => "r-abgeben"

def Blatt.norm : Blatt → String
  | .berichtigen | .nichtImVerzeichnis => nor28
  | .keinAnspruch => nor38
  | .gemeinde | .schonDa | .termine | .frueh | .beide | .persoenlich | .spaet | .auslandWeg | .gewoehnlich | .nichtAngekommen | .verlorenOffen | .duplikat | .keinDuplikat => nor39
  | .anstalt | .anstaltFragen => nor72
  | .besuch => nor38
  | .gewaehlt | .weiter | .unfertig | .botschaft | .post | .abgeben => nor60
  | .lokal => nor70

def Blatt.url : Blatt → String
  | .berichtigen | .nichtImVerzeichnis | .gemeinde => urlVerzeichnis
  | .keinAnspruch | .anstalt | .anstaltFragen | .besuch | .gewoehnlich => urlAnspruch
  | .termine | .schonDa | .frueh | .beide | .persoenlich | .spaet | .auslandWeg | .nichtAngekommen => urlAntrag
  | .verlorenOffen | .duplikat | .keinDuplikat => urlDuplikat
  | .gewaehlt | .weiter | .lokal | .unfertig | .abgeben => urlBrief
  | .botschaft => urlWeiter
  | .post => urlPost

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def anspruchDiagramm : Diagramm := zeichnen "Wahlkarte: Bekomme ich eine?" Blatt.kasten anspruchBaum
def terminDiagramm : Diagramm := zeichnen "Wahlkarte: bis wann beantragen?" Blatt.kasten terminBaum
def ortDiagramm : Diagramm := zeichnen "Wahlkarte: nicht ins Wahllokal" Blatt.kasten ortBaum
def karteDiagramm : Diagramm := zeichnen "Wahlkarte: Problem mit der Karte" Blatt.kasten karteBaum
def rueckDiagramm : Diagramm := zeichnen "Wahlkarte: zurück oder ins Wahllokal" Blatt.kasten rueckBaum

/-! ## Vergleich mit den Modellen -/

/-- Die Lage, in der alle Antworten ‚nein‘ sind. -/
def leer : Lage := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- „Bis 12 Uhr“ als Antwort: davor ja, danach nein, die volle Minute unklar. -/
def wertungVon : Option Bool → Wertung
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Die Lage aus Wahltag, Zeitpunkt des Antrags und der Frage, ob eine bevollmächtigte Person die Karte nehmen kann. -/
def lageZeit (wahltag : Nat) (t : Zeitpunkt) (bevollmaechtigte : Bool) : Lage :=
  { leer with
    verzeichnis := .ja, verhindert := .ja, beantragt := .nein
    vierterTag := .ofBool (decide (t.tag + 4 ≤ wahltag))
    zweiterMittag := wertungVon (bisUhr ⟨wahltag - 2, 720⟩ t)
    bevollmaechtigt := .ofBool bevollmaechtigte }

/-- **Satz (§ 39 Abs 1):** Zu jedem Zeitpunkt ab der Ausschreibung endet Bild 1 bei dem Kasten, dessen Wege das Modell erlaubt:
    Bis zum vierten Tag gehen schriftlich und mündlich; danach, vor dem Freitag 12 Uhr, mündlich, und schriftlich nur mit Übergabe an Bevollmächtigte. -/
theorem antrag_wie_modell (w au : Nat) (t : Zeitpunkt) (b : Bool) (hw : geltungsbeginn ≤ w) (hau : au ≤ t.tag) :
    (auswerten (lageZeit w t b) terminBaum = .frueh →
      antragRechtzeitig w au .schriftlich t false false = some true) ∧
    (auswerten (lageZeit w t b) terminBaum = .beide →
      antragRechtzeitig w au .schriftlich t true false = some true ∧ antragRechtzeitig w au .muendlich t true false = some true) ∧
    (auswerten (lageZeit w t b) terminBaum = .persoenlich →
      antragRechtzeitig w au .schriftlich t false false = some false ∨ bisUhr ⟨w - 2, 720⟩ t = none) := by
  have hn : ¬ w < geltungsbeginn := by omega
  have hau' : ¬ t.tag < au := by omega
  have hv : antragRechtzeitig w au .schriftlich t false false =
      (if t.tag ≤ w - 4 then some true else some false) := by
    simp [antragRechtzeitig, hn, hau']
  have hv' : antragRechtzeitig w au .schriftlich t true false =
      (if t.tag ≤ w - 4 then some true else bisUhr ⟨w - 2, 720⟩ t) := by
    simp [antragRechtzeitig, hn, hau']
  have hm : antragRechtzeitig w au .muendlich t true false = bisUhr ⟨w - 2, 720⟩ t := by
    simp [antragRechtzeitig, hn, hau']
  have h4 : 4 ≤ w := Nat.le_trans (by decide : 4 ≤ geltungsbeginn) hw
  by_cases h : t.tag + 4 ≤ w
  · have h' : t.tag ≤ w - 4 := by omega
    have e : auswerten (lageZeit w t b) terminBaum = .frueh := by
      simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, h]
    refine ⟨fun _ => by simp [hv, h'], fun hc => (by rw [e] at hc; simp at hc), fun hc => (by rw [e] at hc; simp at hc)⟩
  · have h' : ¬ t.tag ≤ w - 4 := by omega
    rcases hb : bisUhr ⟨w - 2, 720⟩ t with _ | ⟨_ | _⟩
    · have e : auswerten (lageZeit w t b) terminBaum = .persoenlich := by
        simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, wertungVon, h, hb]
      refine ⟨fun hc => (by rw [e] at hc; simp at hc), fun hc => (by rw [e] at hc; simp at hc), fun _ => .inr rfl⟩
    · have e : auswerten (lageZeit w t b) terminBaum = .spaet := by
        simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, wertungVon, h, hb]
      refine ⟨fun hc => (by rw [e] at hc; simp at hc), fun hc => (by rw [e] at hc; simp at hc), fun hc => (by rw [e] at hc; simp at hc)⟩
    · cases b
      · have e : auswerten (lageZeit w t false) terminBaum = .persoenlich := by
          simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, wertungVon, h, hb]
        refine ⟨fun hc => (by rw [e] at hc; simp at hc), fun hc => (by rw [e] at hc; simp at hc), fun _ => .inl (by simp [hv, h'])⟩
      · have e : auswerten (lageZeit w t true) terminBaum = .beide := by
          simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, wertungVon, h, hb]
        refine ⟨fun hc => (by rw [e] at hc; simp at hc), fun _ => ⟨by simp [hv', h', hb], by simp [hm, hb]⟩,
          fun hc => (by rw [e] at hc; simp at hc)⟩

/-- **Satz:** ‚Zu spät‘ erscheint nur, wenn das Modell sowohl den schriftlichen Antrag mit Übergabe als auch den mündlichen verneint. -/
theorem antrag_spaet_wie_modell (w au : Nat) (t : Zeitpunkt) (b : Bool) (hw : geltungsbeginn ≤ w) (hau : au ≤ t.tag)
    (h : auswerten (lageZeit w t b) terminBaum = .spaet) :
    antragRechtzeitig w au .muendlich t true false = some false ∧ antragRechtzeitig w au .schriftlich t true false = some false := by
  have hn : ¬ w < geltungsbeginn := by omega
  have hau' : ¬ t.tag < au := by omega
  have h4 : 4 ≤ w := Nat.le_trans (by decide : 4 ≤ geltungsbeginn) hw
  by_cases hv : t.tag + 4 ≤ w
  · simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, hv] at h
  · have h' : ¬ t.tag ≤ w - 4 := by omega
    rcases hb : bisUhr ⟨w - 2, 720⟩ t with _ | ⟨_ | _⟩
    · simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, wertungVon, hv, hb] at h
    · exact ⟨by simp [antragRechtzeitig, hn, hau', hb], by simp [antragRechtzeitig, hn, hau', h', hb]⟩
    · cases b <;> simp [terminBaum, zeitBaum, jn, auswerten, drei, stelle, lageZeit, leer, Wertung.ofBool, wertungVon, hv, hb] at h

set_option linter.unusedSimpArgs false in
/-- **Satz:** Wer bei einem Termin unklar ist, liest nie ‚zu spät‘. -/
theorem antrag_unklar_nie_spaet (l : Lage) (h : l.vierterTag = .offen ∨ l.zweiterMittag = .offen) : auswerten l terminBaum ≠ .spaet := by
  intro hc
  have hz : auswerten l zeitBaum ≠ .spaet := by
    intro hc
    rcases h with h | h
    · simp [zeitBaum, jn, auswerten, drei, stelle, h] at hc
    · cases hv : l.vierterTag <;> cases hb : l.bevollmaechtigt <;> simp [zeitBaum, jn, auswerten, drei, stelle, h, hv, hb] at hc
  cases hbe : l.beantragt <;> simp [terminBaum, jn, auswerten, drei, stelle, hbe] at hc <;> exact hz hc

/-- **Satz (§ 38 Abs 1 und 2):** ‚Kein Anspruch‘ nur, wenn weder Verhinderung noch Unmöglichkeit des Besuchs vorliegen. -/
theorem anspruch_wie_modell :
    auswerten { leer with verzeichnis := .ja, verhindert := .nein } anspruchBaum = .keinAnspruch ∧
    anspruch false false false false = false ∧ anspruch true false false false = true := by decide

/-- **Satz (§ 39 Abs 1):** Bundespräsidentenwahl: außerhalb der Minute 12:00 ist der mündliche Antrag dort genauso rechtzeitig wie bei der Nationalratswahl. -/
theorem antrag_wie_bpraes (w : Nat) (t : Zeitpunkt) (h2 : 2 ≤ w) (h : t.minute ≠ 720) :
    bisUhr ⟨w - 2, 720⟩ t = some (BPraesWG.Wahlkarte.bisZweiterTagMittag w t.tag t.minute) := by
  unfold bisUhr BPraesWG.Wahlkarte.bisZweiterTagMittag
  simp only
  split
  · have : t.tag + 2 < w := by omega
    simp [this]
  split
  · have : ¬ t.tag + 2 < w := by omega
    have : ¬ t.tag + 2 = w := by omega
    simp [*]
  have he : t.tag + 2 = w := by omega
  have : ¬ t.tag + 2 < w := by omega
  split
  · have : t.minute ≤ 720 := by omega
    simp [he, this]
  split
  · have : ¬ t.minute ≤ 720 := by omega
    simp [*]
  omega

/-- **Satz (§ 27 EuWO):** An beiden Grenzen rechnet die Europawahl wie die Nationalratswahl (Beispiele für den Wahltag 2029). -/
theorem antrag_wie_europa :
    let w := AVG.Fristen.tagNr 2029 6 10
    EuWO.Wahlkarte.antragswegUndFrist w 0 (w - 4) 1000 .schriftlich false false = some true ∧
    EuWO.Wahlkarte.antragswegUndFrist w 0 (w - 3) 0 .schriftlich false false = some false ∧
    EuWO.Wahlkarte.antragswegUndFrist w 0 (w - 2) 719 .muendlich false false = some true ∧
    EuWO.Wahlkarte.antragswegUndFrist w 0 (w - 2) 721 .muendlich false false = some false ∧
    EuWO.Wahlkarte.antragswegUndFrist w 0 (w - 2) 719 .schriftlich true false = some true := by decide

/-- **Satz (§ 39 Abs 7):** Die Kästen zum Duplikat folgen dem Modell. -/
theorem duplikat_wie_modell :
    auswerten { leer with erhalten := .ja, kaputt := .ja, verschlossen := .nein } karteBaum = .duplikat ∧ duplikat false true false false true = true ∧
    auswerten { leer with erhalten := .ja, kaputt := .ja, verschlossen := .ja } karteBaum = .keinDuplikat ∧
    duplikat false true true false true = false ∧ duplikat false true false true true = false ∧
    auswerten { leer with verloren := .ja } karteBaum = .verlorenOffen ∧ duplikat true true false false true = false := by decide

/-- **Satz (§ 60 Abs 2 und 3):** Die Zeiten der Kästen: Einlangen bis 17 Uhr am Wahltag, bei Vertretungsbehörden bis zum 6. bzw. 9. Tag davor,
    die Zusage der Post für Aufgabe vor 9 Uhr am Tag davor. -/
theorem rueckweg_wie_modell :
    let w := beispielWahltag
    rechtzeitig w { beispielKarte with eingelangt := ⟨w, 1019⟩ } = some true ∧
    rechtzeitig w { beispielKarte with eingelangt := ⟨w, 1021⟩ } = some false ∧
    weiterleitungPflicht w (w - 6) true false = some true ∧ weiterleitungPflicht w (w - 5) true false = some false ∧
    weiterleitungPflicht w (w - 9) true true = some true ∧ weiterleitungPflicht w (w - 8) true true = some false ∧
    postZusage w ⟨w - 1, 539⟩ = some true ∧ postZusage w ⟨w - 1, 541⟩ = some false := by decide

/-- **Satz:** Zur Post führt Bild 5 nur mit fertiger Karte, nicht bei der Botschaft, vor Samstag 9 Uhr. -/
theorem post_nur_sicher (l : Lage) (h : auswerten l rueckBaum = .post) :
    l.imLokal ≠ .ja ∧ l.fertig = .ja ∧ l.botschaft = .nein ∧ l.post = .ja := by
  cases h1 : l.imLokal <;> cases h2 : l.fertig <;> cases h3 : l.botschaft <;> cases h4 : l.post <;>
    simp [rueckBaum, fertigBaum, jn, auswerten, drei, stelle, h1, h2, h3, h4] at h ⊢

def bilder : List (Baum Lage Blatt) := [anspruchBaum, terminBaum, ortBaum, karteBaum, rueckBaum]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem jedes_blatt :
    ([(anspruchBaum, { leer with verzeichnis := .nein, berichtigen := .ja }), (anspruchBaum, { leer with verzeichnis := .nein }),
      (anspruchBaum, { leer with verzeichnis := .offen }), (anspruchBaum, { leer with verzeichnis := .ja }),
      (anspruchBaum, { leer with verzeichnis := .ja, verhindert := .ja }),
      (terminBaum, { leer with beantragt := .ja }), (terminBaum, { leer with vierterTag := .ja }),
      (terminBaum, { leer with zweiterMittag := .ja, bevollmaechtigt := .ja }),
      (terminBaum, { leer with zweiterMittag := .ja }), (terminBaum, leer),
      (ortBaum, { leer with ausland := .ja }), (ortBaum, { leer with einrichtung := .ja, anstaltslokal := .ja }),
      (ortBaum, { leer with einrichtung := .ja }), (ortBaum, { leer with gebunden := .ja }), (ortBaum, leer),
      (karteBaum, leer), (karteBaum, { leer with verloren := .ja }), (karteBaum, { leer with erhalten := .ja, kaputt := .ja }),
      (karteBaum, { leer with erhalten := .ja, kaputt := .ja, verschlossen := .ja }), (karteBaum, { leer with erhalten := .ja, abgegeben := .ja }),
      (karteBaum, { leer with erhalten := .ja }), (rueckBaum, { leer with imLokal := .ja }), (rueckBaum, leer),
      (rueckBaum, { leer with fertig := .ja, botschaft := .ja }), (rueckBaum, { leer with fertig := .ja, post := .ja }),
      (rueckBaum, { leer with fertig := .ja })]).map (fun x => auswerten x.2 x.1) =
    [.berichtigen, .nichtImVerzeichnis, .gemeinde, .keinAnspruch, .termine, .schonDa, .frueh, .beide, .persoenlich, .spaet, .auslandWeg, .anstalt, .anstaltFragen, .besuch,
      .gewoehnlich, .nichtAngekommen, .verlorenOffen, .duplikat, .keinDuplikat, .gewaehlt, .weiter, .lokal, .unfertig, .botschaft, .post, .abgeben] := by
  decide

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt, und sie beginnen bei der ersten Frage. -/
theorem wohlgeformt :
    anspruchDiagramm.Wohlgeformt ∧ terminDiagramm.Wohlgeformt ∧ ortDiagramm.Wohlgeformt ∧ karteDiagramm.Wohlgeformt ∧ rueckDiagramm.Wohlgeformt ∧
    alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt terminDiagramm = true ∧ alleKnotenVerlinkt ortDiagramm = true ∧ alleKnotenVerlinkt karteDiagramm = true ∧ alleKnotenVerlinkt rueckDiagramm = true ∧
    [anspruchDiagramm, terminDiagramm, ortDiagramm, karteDiagramm, rueckDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) =
      [["verzeichnis"], ["beantragt"], ["ausland"], ["erhalten"], ["lokal"]] ∧
    offeneGezeichnet Blatt.kasten bilder = true := by
  decide +kernel

end AustrianLawLean.NRWO.DiagrammWahlkarte

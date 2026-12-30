import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ORFBeitrG.Befreiung
import AustrianLawLean.ORFBeitrG.Verfahren
/-!
# Entscheidungsbaum ‚ORF-Beitrag: Muss ich zahlen, kann ich befreit werden?‘

Drei Bäume: (1) Beitragspflicht (§§ 3, 4, 6 ORF-Beitrags-Gesetz 2024), (2) Befreiung (§§ 5, 15), (3) Zahlen und Bescheid (§§ 12, 15, 17 ORF-Beitrags-Gesetz,
§ 7 Abs 4 VwGVG, `NOR40235305`, vier Wochen). Fassung: RIS, Abfragen zum 30. Dezember 2026 und zum 1. Jänner 2027, die §§ 3, 5, 8, 9, 10, 12, 15 und
17 wortgleich. Ab 1. Jänner 2028
neue Fassungen von § 4 und § 5 (`ORFBeitrG.Befreiung`). Die Grenze 2027 rechnet mit dem Richtsatz 1 351,57 Euro (BGBl. II Nr. 386/2026).

## Befunde

* **Befund:** Die §§ 47 bis 53 der Fernmeldegebührenordnung gelten nach § 21 Abs 11 nur noch für anhängige Verfahren; neue Befreiungen richten sich nach § 5.

## Zweifel

* Ab wann eine Befreiung wirkt, sagen die §§ 5 und 15 nicht.
* Welcher Richtsatz bei mehreren Personen im Haushalt gilt, sagt § 5 Abs 2 nicht.
* § 5 Abs 5 (Einkommen im Jahr gesunken) nennt weder Grund noch Grenze; der Kasten bleibt offen.

## Nicht modelliert

* Die Höhe von Landesabgaben, die mit dem Beitrag eingehoben werden, die Fassung ab 2028, Verjährung (`ORFBeitrG.Verfahren`), Ratenzahlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 6, 12, 15, 17 ORF-Beitrags-Gesetz als Entscheidungsbaum | `orf_befreiung_wie_modell`, `orf_betraege_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ORFBeitrG.DiagrammBeitrag

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

inductive Blatt where
  | betrieb | keineAdresse | betriebDeckt | sonderfall | zahlen | pflichtOffen
  | antrag | keinGrund | gesunken | zuHoch | befreiungOffen
  | zahlung | einspruch | beschwerde | bescheidOffen
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  /-- Es geht um ein Unternehmen. -/
  unternehmen : Wertung
  /-- Mindestens eine volljährige Person hat an der Adresse den Hauptwohnsitz. -/
  volljaehrig : Wertung
  /-- § 3 Abs 4: Betriebsstätte an der Adresse, selbst betrieben oder deren Unterkunft. -/
  betriebDeckt : Wertung
  /-- § 3 Abs 3, 5 oder 6. -/
  sonderfall : Wertung
  /-- Ein Grund des § 5 Abs 1. -/
  grund : Wertung
  gesunken : Wertung
  unterGrenze : Wertung
  unterNachAbzug : Wertung
  bescheid : Wertung
  automatisiert : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlPflicht : String := link `AustrianLawLean.ORFBeitrG.Beitragspflicht `adresseBeitragspflichtig
def urlBetrieb : String := link `AustrianLawLean.ORFBeitrG.Beitragspflicht `staffelung
def urlBefreiung : String := link `AustrianLawLean.ORFBeitrG.Befreiung `pruefen
def urlZahlung : String := link `AustrianLawLean.ORFBeitrG.Verfahren `zahlweiseZulaessig

def nor3 : String := "NOR40271872"
def nor4 : String := "NOR40271873"
def nor5 : String := "NOR40271875"
def nor12 : String := "NOR40271882"
def nor15 : String := "NOR40271883"

def jn (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar"
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => antwort i, wert := fun l => stelle (wert l) } (drei ja nein offen)

/-- Bild 1: Muss ich zahlen? -/
def pflichtBaum : Baum Lage Blatt :=
  jn "unternehmen" "Geht es um ein\nUnternehmen?" Lage.unternehmen nor4 urlBetrieb (.blatt .betrieb)
    (jn "volljaehrig" "Ist an der Adresse\njemand ab 18 mit\nHauptwohnsitz im\nMelderegister?" Lage.volljaehrig nor3 urlPflicht
      (jn "betrieb" "Zahlt für die Adresse ein\nBetrieb (auch: befreit),\nden eine dort Gemeldete\nselbst führt, oder wohnen\ndie dort Gemeldeten in\nseinen Unterkünften?" Lage.betriebDeckt nor3 urlPflicht
        (.blatt .betriebDeckt)
        (jn "sonder" "Diplomatisches Vorrecht,\nHaft in einer Justizanstalt\noder Unterkunft einer\nöffentlichen Einrichtung?" Lage.sonderfall nor3 urlPflicht
          (.blatt .sonderfall) (.blatt .zahlen) (.blatt .pflichtOffen))
        (.blatt .pflichtOffen))
      (.blatt .keineAdresse) (.blatt .pflichtOffen))
    (.blatt .pflichtOffen)

/-- Bild 2: Befreiung. -/
def befreiungBaum : Baum Lage Blatt :=
  jn "grund" "Hat jemand in Ihrem\nHaushalt, ab 18 und dort\ngemeldet (auch Sie):\nPflegegeld, AMS-,\nPensions-, Studien- oder\nSozialleistungen, ist\nLehrling, gehörlos oder\nschwer hörbehindert?" Lage.grund nor5 urlBefreiung
    (jn "grenze" "Haushaltsnettoeinkommen\nim Monat höchstens\nIhre Grenze (allein:\n1 465,39 Euro;\n2027: 1 513,75)?" Lage.unterGrenze nor5 urlBefreiung (.blatt .antrag)
      (jn "abzug" "Darunter, wenn 500 Euro\n(oder die höhere Miete samt\nBetriebskosten) abgezogen\nwerden?" Lage.unterNachAbzug nor5 urlBefreiung (.blatt .antrag)
        (jn "gesunken-hoch" "Ist das Einkommen Ihres\nHaushalts heuer gesunken\n(auch nur bei Partner oder\nanderen; noch nicht in der\nDatenbank sichtbar)?" Lage.gesunken nor5 urlBefreiung (.blatt .gesunken) (.blatt .zuHoch) (.blatt .befreiungOffen))
        (.blatt .befreiungOffen))
      (.blatt .befreiungOffen))
    (jn "gesunken" "Ist das Einkommen Ihres\nHaushalts heuer gesunken\n(auch nur bei Partner oder\nanderen; noch nicht in der\nDatenbank sichtbar)?" Lage.gesunken nor5 urlBefreiung (.blatt .gesunken) (.blatt .keinGrund) (.blatt .befreiungOffen))
    (.blatt .befreiungOffen)

/-- Bild 3: Zahlen und Rechtsmittel. -/
def zahlungBaum : Baum Lage Blatt :=
  jn "bescheid" "Haben Sie einen\nBescheid bekommen?" Lage.bescheid nor12 urlZahlung
    (jn "auto" "Steht darauf, dass er\nvollständig automatisch\nerstellt wurde?" Lage.automatisiert nor12 urlZahlung (.blatt .einspruch) (.blatt .beschwerde) (.blatt .bescheidOffen))
    (.blatt .zahlung) (.blatt .bescheidOffen)

def Blatt.text : Blatt → String
  | .betrieb => "Betrieb: Beitrag,\nwenn im Vorjahr\nKommunalsteuer:\n1 bis 50 Beiträge\nnach Löhnen, höchstens\n100. Neu gegründet:\nauch für das erste\nJahr, rückwirkend.\nMeldung bis 15. April."
  | .keineAdresse => "Keine private\nPflicht für diese\nAdresse (Neben-\nwohnsitz zählt\nnicht)."
  | .betriebDeckt => "Keine private\nPflicht: Der\nBetrieb zahlt\noder ist befreit."
  | .sonderfall => "Offen: Dann kann\nkeine Pflicht\nbestehen. Beim\nORF-Service\nklären."
  | .zahlen => "Ja: 15,30 Euro\nmonatlich (183,60\nim Jahr), einmal\nje Adresse; alle\nhaften. In manchen\nLändern dazu eine\nLandesabgabe. Ab dem\nMonat nach der\nAnmeldung. Sofort\nmelden."
  | .pflichtOffen => "Offen: Im Melde-\nregister nachsehen\noder beim ORF-\nService fragen."
  | .antrag => "Antrag stellt die\nPerson mit dem Grund:\nLeistung, Haushalt,\nEinkommen belegen.\nHöchstens 5 Jahre,\nWegfall melden. Beim\nUmzug neu beantragen."
  | .keinGrund => "Keine Befreiung:\nNiemand im Haushalt\nhat einen Grund\nnach dem Gesetz."
  | .gesunken => "Offen: Antrag\nbeim ORF-Service\nstellen (Einkommen\ngesunken)."
  | .zuHoch => "Keine Befreiung:\nEinkommen zu hoch\n(bei mehreren\nPersonen zuerst die\nhöhere Grenze\nprüfen)."
  | .befreiungOffen => "Offen: Bezüge und\nEinkommen prüfen\nund Antrag\nstellen."
  | .zahlung => "Innerhalb 14 Tagen nach\nder Zahlungsaufforderung\n(jährlich), mit SEPA auf\nAntrag alle 2 oder 6\nMonate. Sonst Bescheid\nund bis 10 % Zuschlag.\nBescheid verlangen ist\nmöglich."
  | .einspruch => "Einspruch beim ORF-\nBeitragsservice binnen\nzwei Wochen; der Bescheid\ntritt außer Kraft."
  | .beschwerde => "Beschwerde an das\nBundesverwaltungsgericht,\nbinnen vier Wochen ab\nZustellung."
  | .bescheidOffen => "Offen: Binnen zwei Wochen\nEinspruch erheben und die\nBelehrung im Bescheid\nlesen."

def Blatt.kennung : Blatt → String
  | .betrieb => "p-betrieb" | .keineAdresse => "p-keine" | .betriebDeckt => "p-deckt" | .sonderfall => "p-sonder" | .zahlen => "p-ja" | .pflichtOffen => "p-offen"
  | .antrag => "b-antrag" | .keinGrund => "b-kein" | .gesunken => "b-gesunken" | .zuHoch => "b-hoch" | .befreiungOffen => "b-offen"
  | .zahlung => "z-zahlen" | .einspruch => "z-einspruch" | .beschwerde => "z-beschwerde" | .bescheidOffen => "z-offen"

def Blatt.norm : Blatt → String
  | .betrieb => nor4
  | .keineAdresse | .betriebDeckt | .sonderfall | .zahlen | .pflichtOffen => nor3
  | .antrag | .keinGrund | .gesunken | .zuHoch | .befreiungOffen => nor5
  | .zahlung | .einspruch | .beschwerde | .bescheidOffen => nor12

def Blatt.url : Blatt → String
  | .betrieb => urlBetrieb
  | .keineAdresse | .betriebDeckt | .sonderfall | .zahlen | .pflichtOffen => urlPflicht
  | .antrag | .keinGrund | .gesunken | .zuHoch | .befreiungOffen => urlBefreiung
  | .zahlung | .einspruch | .beschwerde | .bescheidOffen => urlZahlung

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def pflichtDiagramm : Diagramm := zeichnen "ORF-Beitrag: Muss ich zahlen?" Blatt.kasten pflichtBaum
def befreiungDiagramm : Diagramm := zeichnen "ORF-Beitrag: Kann ich befreit werden?" Blatt.kasten befreiungBaum
def zahlungDiagramm : Diagramm := zeichnen "ORF-Beitrag: zahlen und sich wehren" Blatt.kasten zahlungBaum

/-! ## Vergleich mit den Modellen -/

def lageAus (grund grenze abzug : Bool) : Lage :=
  { unternehmen := .nein, volljaehrig := .ja, betriebDeckt := .nein, sonderfall := .nein, grund := .ofBool grund, gesunken := .nein,
    unterGrenze := .ofBool grenze, unterNachAbzug := .ofBool abzug, bescheid := .nein, automatisiert := .nein }

/-- Ein Haushaltseinkommen (Cent) zu den zwei Antworten: unter der Grenze, erst nach Abzug von 500 Euro darunter, oder auch dann darüber. -/
def beispielEinkommen (grenze abzug : Bool) : Nat := if grenze then 100000 else if abzug then 190000 else 250000

/-- **Satz (§ 5 Abs 1 bis 3):** ‚Befreiung beantragen‘ erscheint genau dann, wenn das Modell befreit, für den Richtsatz 2026 und 2027 (Beispiele zu jeder
    Antwortkombination). -/
theorem orf_befreiung_wie_modell (g u a : Bool) :
    (auswerten (lageAus g u a) befreiungBaum = .antrag ↔
      Befreiung.pruefen .bis2027 Befreiung.richtsatz2026 (beispielEinkommen u a) none true (if g then some .pflegegeld else none) = .befreit) ∧
    (auswerten (lageAus g u a) befreiungBaum = .antrag ↔
      Befreiung.pruefen .bis2027 EO.Existenzminimum.richtsatz2027 (beispielEinkommen u a) none true (if g then some .pflegegeld else none) = .befreit) := by
  cases g <;> cases u <;> cases a <;> decide

/-- **Satz:** Die Beträge in den Kästen: 15,30 Euro im Monat, die Grenzen 1 465,39 (2026) und 1 513,75 Euro (2027) und die Staffel der Betriebe. -/
theorem orf_betraege_wie_modell :
    Beitragspflicht.beitragMonat = 1530 ∧ 12 * Beitragspflicht.beitragMonat = 18360 ∧
    Befreiung.innerhalbGrenze Befreiung.richtsatz2026 146539 = true ∧ Befreiung.innerhalbGrenze Befreiung.richtsatz2026 146540 = false ∧
    Befreiung.innerhalbGrenze EO.Existenzminimum.richtsatz2027 151375 = true ∧ Befreiung.innerhalbGrenze EO.Existenzminimum.richtsatz2027 151376 = false ∧
    [1, 160000001, 300000001, 1000000001, 5000000001, 9000000001].map Beitragspflicht.staffelung = [1, 2, 7, 10, 20, 50] ∧
    Beitragspflicht.hoechstzahl = 100 ∧ Verfahren.zahlungsfristTage = 14 := by decide

/-- **Satz:** ‚Keine Pflicht‘ und ‚keine Befreiung‘ brauchen bejahte oder verneinte Merkmale; ‚unklar‘ führt nie dorthin. -/
theorem orf_entwarnung_nur_mit_merkmalen (l : Lage) :
    (auswerten l pflichtBaum = .keineAdresse → l.unternehmen = .nein ∧ l.volljaehrig = .nein) ∧
    (auswerten l pflichtBaum = .betriebDeckt → l.betriebDeckt = .ja) ∧
    (auswerten l befreiungBaum = .keinGrund → l.grund = .nein ∧ l.gesunken = .nein) ∧
    (auswerten l befreiungBaum = .zuHoch → l.unterGrenze = .nein ∧ l.unterNachAbzug = .nein ∧ l.gesunken = .nein) := by
  obtain ⟨unt, voll, betr, sonder, grund, ges, grenz, abz, besch, auto⟩ := l
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases unt <;> cases voll <;> cases betr <;> cases sonder <;> simp [pflichtBaum, jn, auswerten, drei, stelle]
  · cases unt <;> cases voll <;> cases betr <;> cases sonder <;> simp [pflichtBaum, jn, auswerten, drei, stelle]
  · cases grund <;> cases ges <;> cases grenz <;> cases abz <;> simp [befreiungBaum, jn, auswerten, drei, stelle]
  · cases grund <;> cases ges <;> cases grenz <;> cases abz <;> simp [befreiungBaum, jn, auswerten, drei, stelle]

theorem orf_jedes_blatt :
    [Blatt.betrieb, .keineAdresse, .betriebDeckt, .sonderfall, .zahlen, .pflichtOffen].all (pflichtBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.antrag, .keinGrund, .gesunken, .zuHoch, .befreiungOffen].all (befreiungBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.zahlung, .einspruch, .beschwerde, .bescheidOffen].all (zahlungBaum.alleBlaetter.contains ·) = true := by decide +kernel

theorem orf_offen_sichtbar : offeneGezeichnet Blatt.kasten [pflichtBaum, befreiungBaum, zahlungBaum] = true := by decide +kernel

theorem orf_anfang :
    [pflichtDiagramm, befreiungDiagramm, zahlungDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["unternehmen"], ["grund"], ["bescheid"]] := by decide +kernel

theorem orf_verlinkt : [pflichtDiagramm, befreiungDiagramm, zahlungDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem orf_wohlgeformt : pflichtDiagramm.Wohlgeformt ∧ befreiungDiagramm.Wohlgeformt ∧ zahlungDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.ORFBeitrG.DiagrammBeitrag

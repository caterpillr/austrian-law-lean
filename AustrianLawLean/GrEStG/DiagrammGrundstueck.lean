import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Ehewohnung
/-!
# Entscheidungsbaum ‚Haus geerbt, geschenkt oder gekauft: Wie viel Grunderwerbsteuer?‘

Sechs Bäume: (1) Wege zur Befreiung (§ 3 Abs 1 Z 1, 2, 2a), (2) Wohnstätte beim Tod (Z 7a), (3) Ehewohnung unter Lebenden (Z 7), (4) Land- und
Forstwirtschaft (§ 4 Abs 2), (5) Tarif (§ 7 Abs 1), (6) wer meldet und zahlt (§§ 8, 9, 10, 11, 13 GrEStG, § 210 BAO). Der Personenkreis ist § 26a Abs 1 Z 1
GGG (`NOR40243698`), vom Überträger aus gesehen. Fassung: RIS, Abfragen zum 30. Dezember 2026 und zum 1. Jänner 2027 (§§ 3, 4, 7, 9, 10, 11, 13 wortgleich): § 3 (`NOR40269927`),
§ 4 (`NOR40273537`), § 7 (`NOR40273538`), § 8 (`NOR40162267`), § 9 (`NOR40273543`), § 10 (`NOR40269933`), § 13 (`NOR40269935`), § 210 BAO
(`NOR40013957`). Ab 1. Oktober 2027 neue Fassungen von § 10 (`NOR40273544`) und § 13 (`NOR40273547`): Fristen und Vertretung bleiben.

## Befunde

* **Befund:** Die befristete Befreiung von der Eintragungsgebühr (§§ 25a bis 25c GGG) gilt nur noch für Grundbuchsanträge, die vor dem 1. Juli 2026
  eingelangt sind (`GGG.TarifGrundbuch`).
* **Befund:** Die Ehewohnungs-Befreiung (Z 7) kommt nur beim Erwerb vom Ehe- oder eingetragenen Partner in Betracht: ErläutRV 684 BlgNR 25. GP,
  zu Z 2 lit c (parlament.gv.at, gelesen). Ein gemeinsamer Kauf von Dritten führt daher zum Tarif.
* **Befund:** Die Hälfte der schon bewohnten Ehewohnung wurde in BFG 15. 2. 2016, RV/7102272/2012, und UFS 2. 3. 2012, RV/0120-I/11 (zur Fassung vor 2016,
  im Volltext gelesen), befreit. Das Modell lässt die Frage als Wertung offen.
* **Befund:** Die Ratenzahlung nach § 7 Abs 3 ist ab 1. Oktober 2027 aufgehoben (§ 18 Abs 2x), für Erklärungen vom April bis 28. Dezember 2026 offen
  (`GrEStG.Tarif.jahresbetrag`).

## Zweifel

* Ob die Ehegatten-Voraussetzung des § 3 Abs 1 Z 7a für alle Erwerbswege gilt, folgt der Lesart von `GrEStG.Ehewohnung.z7a`.
* Der Kasten zum Betrieb bleibt offen: Die Voraussetzungen des Freibetrags sind zu viele für diesen Baum.

## Nicht modelliert

* Befreiungen nach § 3 Abs 1 Z 1 lit b, 3 bis 6, 8 und 9, Realteilung (Abs 2), Gesellschaftsanteile und Umgründungen, Grundstückswert selbst (§ 6 und
  Grundstückswertverordnung), Nichtfestsetzung bei Rückgängigmachung (§ 17), Ratenzahlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 7 bis 13 GrEStG als Entscheidungsbaum | `grest_tarif_wie_einstufung`, `grest_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GrEStG.DiagrammGrundstueck

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Steuer (Erwerb Entgeltlichkeit einstufung betrag entgeltlichkeit)
open GGG.Eintragungsgebuehr (Verhaeltnis beguenstigt)

inductive Blatt where
  | klein | betrieb | zumTod | zumEhe | freiTod | anteilTod | freiEhe | anteilEhe | weiter | befreiungOffen
  | zumTarif | einheit | stufen | teil | voll | gegenOffen | tarifOffen
  | selbst | todFinanzamt | vertragFinanzamt | zahlenOffen
  deriving DecidableEq, Repr

/-- Wie viel gezahlt wird, im Verhältnis zum Grundstückswert. -/
inductive Gegen where
  | wenig | halb | viel | unklar
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  /-- Maßgebender Wert höchstens 1 100 Euro. -/
  klein : Wertung
  betrieb : Wertung
  /-- Erbanfall, Vermächtnis, Pflichtteil, Schenkung auf den Todesfall, Anwachsung nach § 14 Abs 1 Z 1 WEG. -/
  vonTodes : Wertung
  /-- Ehe- oder eingetragener Partner, und die Wohnung war beim Tod sein Hauptwohnsitz. -/
  partnerWohnte : Wertung
  /-- Unmittelbar zur gleichteiligen Anschaffung oder Errichtung der gemeinsamen Wohnstätte vom Ehe- oder eingetragenen Partner. -/
  ehewohnung : Wertung
  /-- Wohnnutzfläche höchstens 150 m². -/
  flaecheBis150 : Wertung
  /-- Land- oder forstwirtschaftliches Grundstück. -/
  luf : Wertung
  /-- § 26a Abs 1 Z 1 GGG: Ehe- oder eingetragener Partner, während der Ehe oder bei ihrer Auflösung. -/
  ehePartner : Wertung
  /-- Lebensgefährten mit jetzt oder früher gemeinsamem Hauptwohnsitz. -/
  lebensgefaehrte : Wertung
  /-- Gerade Linie (auch verschwägert), Stief-, Wahl-, Pflegekind und deren Kinder und Partner, Geschwister, Nichten, Neffen des Überträgers. -/
  verwandt : Wertung
  gegen : Gegen
  /-- Berechnet ein Notar oder Rechtsanwalt selbst? -/
  selbst : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlSteuer : String := link `AustrianLawLean.GrEStG.Steuer `betrag
def urlEhe : String := link `AustrianLawLean.GrEStG.Ehewohnung `z7
def urlTod : String := link `AustrianLawLean.GrEStG.Ehewohnung `z7a
def urlSchuld : String := link `AustrianLawLean.GrEStG.Steuerschuld `entstehung
def urlBetrieb : String := link `AustrianLawLean.GrEStG.Betriebsfreibetrag `betriebsbefreiung
def urlFamilie : String := link `AustrianLawLean.GGG.Eintragungsgebuehr `beguenstigt

def nor3 : String := "NOR40269927"
def nor4 : String := "NOR40273537"
def nor7 : String := "NOR40273538"
def nor10 : String := "NOR40269933"
def nor13 : String := "NOR40269935"

def jn (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar"
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => antwort i, wert := fun l => stelle (wert l) } (drei ja nein offen)

/-- Bild 1: Wert, Betrieb, Erwerb von Todes wegen. -/
def befreiungBaum : Baum Lage Blatt :=
  jn "klein" "Ist der maßgebende\nWert höchstens\n1 100 Euro?" Lage.klein nor3 urlSteuer (.blatt .klein)
    (jn "betrieb" "Wird ein Betrieb oder\nein Anteil daran samt\nGrund mitübergeben?" Lage.betrieb nor3 urlBetrieb (.blatt .betrieb)
      (jn "todes" "Erbschaft, Vermächtnis,\nPflichtteil, Schenkung\nauf den Todesfall oder\nAnteil am Eigentum des\nverstorbenen Partners?" Lage.vonTodes nor3 urlTod
        (.blatt .zumTod) (.blatt .zumEhe) (.blatt .befreiungOffen))
      (.blatt .befreiungOffen))
    (.blatt .befreiungOffen)

/-- Bild 2: Wohnung oder Haus beim Tod. -/
def todBaum : Baum Lage Blatt :=
  jn "partnerTod" "Sind Sie Ehe- oder\neingetragener Partner\nder verstorbenen Person\nund wohnten beim Tod\nhauptsächlich dort?" Lage.partnerWohnte nor3 urlTod
    (jn "flaecheTod" "Wohnfläche\nhöchstens 150 m²?" Lage.flaecheBis150 nor3 urlTod
      (.blatt .freiTod) (.blatt .anteilTod) (.blatt .befreiungOffen))
    (.blatt .weiter) (.blatt .befreiungOffen)

/-- Bild 3: Die Ehewohnung unter Lebenden. -/
def eheBaum : Baum Lage Blatt :=
  jn "ehewohnung" "Bekommen Sie vom Ehe-\noder eingetr. Partner\n(nicht gemeinsam von\nDritten gekauft) die\nHälfte, damit beide zu\ngleichen Teilen die\ngemeinsame Wohnung\nhaben?" Lage.ehewohnung nor3 urlEhe
    (jn "flaecheEhe" "Wohnfläche\nhöchstens 150 m²?" Lage.flaecheBis150 nor3 urlEhe
      (.blatt .freiEhe) (.blatt .anteilEhe) (.blatt .befreiungOffen))
    (.blatt .weiter) (.blatt .befreiungOffen)

/-- Die Gegenleistung als Frage mit vier Antworten. -/
def gegenFrage : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "bis 30 %" else if i = 1 then "30 bis 70 %" else if i = 2 then "über 70 %" else "unklar"
  let wert : Lage → Fin 4 := fun l => match l.gegen with | .wenig => 0 | .halb => 1 | .viel => 2 | .unklar => 3
  .frage
    { id := "gegen", text := "Wie viel zahlen Sie\n(auch übernommene\nSchulden, Wohnrecht)\nim Vergleich zum\nGrundstückswert?", nor := nor7, url := urlSteuer,
      zahl := 4, antwort := fun i => antwort i, wert := wert }
    (fun i => match i with | 0 => .blatt .stufen | 1 => .blatt .teil | 2 => .blatt .voll | _ => .blatt .gegenOffen)

/-- Der Personenkreis des § 26a Abs 1 Z 1 GGG in drei Fragen, vom Überträger aus gesehen. -/
def familieFrage (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  jn "ehe" "Sind Sie Ehe- oder einge-\ntragener Partner der Person,\ndie überträgt (während der\nEhe oder bei ihrer Auflösung)?" Lage.ehePartner nor7 urlFamilie ja
    (jn "lg" "Sind Sie mit ihr Lebens-\ngefährten und haben oder\nhatten einen gemeinsamen\nHauptwohnsitz?" Lage.lebensgefaehrte nor7 urlFamilie ja
      (jn "verwandt" "Sind Sie, von der übertragenden\nPerson aus gesehen: Vorfahr\noder Nachkomme (auch ver-\nschwägert), Stief-, Wahl- oder\nPflegekind (auch dessen Kind\noder Partner), Geschwister,\nNichte oder Neffe?" Lage.verwandt nor7 urlFamilie ja nein offen)
      offen)
    offen

/-- Bild 4: Land- und Forstwirtschaft. -/
def lufBaum : Baum Lage Blatt :=
  jn "luf" "Ist es land- oder\nforstwirtschaftlicher\nGrund?" Lage.luf nor4 urlSteuer
    (familieFrage (.blatt .einheit) (.blatt .zumTarif) (.blatt .tarifOffen))
    (.blatt .zumTarif) (.blatt .tarifOffen)

/-- Bild 5: Welcher Tarif? -/
def tarifBaum : Baum Lage Blatt :=
  jn "todesTarif" "Erbschaft, Vermächtnis,\nAnwachsung am Wohnungs-\neigentum oder Pflichtteil\nmit Grund statt Geld, noch\nvor Ende des Verfahrens\nvereinbart?" Lage.vonTodes nor7 urlSteuer (.blatt .stufen)
    (familieFrage (.blatt .stufen) gegenFrage (.blatt .tarifOffen))
    (.blatt .tarifOffen)

/-- Bild 6: Wer meldet, bis wann? -/
def zahlenBaum : Baum Lage Blatt :=
  jn "selbst" "Berechnet ein Notar\noder Anwalt die Steuer\nselbst?" Lage.selbst nor10 urlSchuld (.blatt .selbst)
    (jn "todesZahlen" "Erwerb von Todes wegen\n(Erbschaft, Vermächtnis,\nSchenkung auf den\nTodesfall)?" Lage.vonTodes nor10 urlSchuld
      (.blatt .todFinanzamt) (.blatt .vertragFinanzamt) (.blatt .zahlenOffen))
    (.blatt .zahlenOffen)

def Blatt.text : Blatt → String
  | .zumTod => "Weiter mit Bild 2\n(Wohnung beim Tod)."
  | .zumEhe => "Weiter mit Bild 3\n(Ehewohnung)."
  | .zumTarif => "Weiter mit Bild 5\n(Tarif)."
  | .klein => "Keine Grunderwerb-\nsteuer. Trotzdem\nanzeigen (Bild 6).\nDie Eintragung im\nGrundbuch kostet extra."
  | .betrieb => "Offen: Betriebsfreibetrag\nbis 900 000 Euro (Land-\nwirtschaft: 365 000),\ndarüber höchstens 0,5 %.\nBedingungen im Text.\nSchenkung eines Betriebs\nzusätzlich melden."
  | .freiTod => "Befreit (ganze Wohnung\nbis 150 m²). Anzeigen\nmuss man trotzdem, die\nGrundbuchgebühr kommt\ndazu. Pflichtteil: nur\nwenn vor Ende des\nVerfahrens als Wohnung\nvereinbart."
  | .anteilTod => "Befreit ist der Anteil\nbis 150 m². Für den\nRest gilt Bild 4.\nPflichtteil: nur wenn\nvor Verfahrensende so\nvereinbart. Anzeigen;\nGrundbuchgebühr extra."
  | .freiEhe => "Befreit. Aber: binnen\n3 Monaten einziehen\n(Neubau: ab Fertigstel-\nlung, spätestens nach\n8 Jahren), alte Wohn-\nrechte aufgeben, 5 Jahre\nohne Änderung des Eigen-\ntums nutzen, sonst\nNachzahlung (binnen\n1 Monat melden).\nSchon bewohnte Wohnung:\nsiehe Text. Anzeigen;\nGrundbuchgebühr extra."
  | .anteilEhe => "Befreit ist der Anteil\nbis 150 m² (Einzug,\n5 Jahre ohne Eigentums-\nwechsel, alte Rechte\naufgeben; Wegfall binnen\n1 Monat melden). Rest:\nBild 4. Anzeigen;\nGrundbuchgebühr extra."
  | .weiter => "Keine dieser Befreiun-\ngen (weitere im Text):\nweiter mit Bild 4."
  | .befreiungOffen => "Offen: Nicht mit einer\nBefreiung rechnen.\nNotar oder Anwalt\nfragen. Anzeigefrist\nbeachten (Bild 6)."
  | .einheit => "2 % vom Einheitswert\n(Familie, Land- und\nForstwirtschaft)."
  | .stufen => "Stufentarif vom\nGrundstückswert: bis\n250 000 Euro 0,5 %, bis\n400 000 Euro 2 %, darüber\n3,5 %. Frühere Erwerbe\nzählen mit (5 Jahre).\nBeispiel: 300 000 Euro\nergeben 2 250 Euro."
  | .teil => "Stufentarif nur vom Wert\nminus Ihre Zahlung, dazu\n3,5 % Ihrer Zahlung.\nBeispiel: Wert 300 000,\nZahlung 150 000 Euro:\n6 000 Euro."
  | .voll => "3,5 % vom Kaufpreis,\nmindestens vom\nGrundstückswert.\nBeispiel: 300 000 Euro\nergeben 10 500 Euro."
  | .gegenOffen => "Offen: Zahlung genau\nermitteln. Lässt sie sich\nnicht feststellen, gelten\n50 % des Grundstücks-\nwerts als Zahlung."
  | .tarifOffen => "Offen: Vorher klären\n(Notar, Finanzamt).\nNicht mit dem günstigen\nTarif rechnen."
  | .selbst => "Notar oder Anwalt: Er\nberechnet bis 15. des\nzweitfolgenden Monats nach\ndem Monat, in dem die\nSteuerschuld entstand.\nZahlung bis 15. des zweit-\nfolgenden Monats nach dem\nMonat der Berechnung.\nEr haftet."
  | .todFinanzamt => "Anzeige durch Notar\noder Anwalt bis 15. des\nzweitfolgenden Monats\nnach Einantwortung,\nBestätigung des Vermächt-\nnisses oder Tod. Zahlen\nSie (Erwerber) ein Monat\nnach dem Bescheid."
  | .vertragFinanzamt => "Anzeige durch Notar oder\nAnwalt bis 15. des zweit-\nfolgenden Monats nach dem\nVertrag (bei Genehmigung\noder Bedingung: danach).\nBeide Seiten schulden.\nZahlen ein Monat nach\ndem Bescheid."
  | .zahlenOffen => "Offen: Notar oder Anwalt\nfragen. Frist: 15. des\nzweitfolgenden Monats\nnach dem Ereignis; sie\nläuft schon."

def Blatt.kennung : Blatt → String
  | .zumTod => "b-zutod" | .zumEhe => "b-zuehe" | .zumTarif => "t-zutarif" | .klein => "b-klein" | .betrieb => "b-betrieb" | .freiTod => "b-tod" | .anteilTod => "b-todanteil" | .freiEhe => "b-ehe" | .anteilEhe => "b-eheanteil"
  | .weiter => "b-weiter" | .befreiungOffen => "b-offen" | .einheit => "t-einheit" | .stufen => "t-stufen" | .teil => "t-teil" | .voll => "t-voll"
  | .gegenOffen => "t-gegen" | .tarifOffen => "t-offen" | .selbst => "z-selbst" | .todFinanzamt => "z-tod" | .vertragFinanzamt => "z-vertrag"
  | .zahlenOffen => "z-offen"

def Blatt.norm : Blatt → String
  | .klein | .betrieb | .zumTod | .zumEhe | .freiTod | .anteilTod | .freiEhe | .anteilEhe | .weiter | .befreiungOffen => nor3
  | .zumTarif | .einheit => nor4
  | .stufen | .teil | .voll | .gegenOffen | .tarifOffen => nor7
  | .selbst => nor13
  | .todFinanzamt | .vertragFinanzamt | .zahlenOffen => nor10

def Blatt.url : Blatt → String
  | .betrieb => urlBetrieb
  | .freiTod | .anteilTod | .zumTod => urlTod
  | .freiEhe | .anteilEhe | .zumEhe => urlEhe
  | .selbst | .todFinanzamt | .vertragFinanzamt | .zahlenOffen => urlSchuld
  | _ => urlSteuer

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def befreiungDiagramm : Diagramm := zeichnen "Grunderwerbsteuer: Gibt es eine Befreiung?" Blatt.kasten befreiungBaum
def todDiagramm : Diagramm := zeichnen "Befreiung: Wohnung beim Tod" Blatt.kasten todBaum
def eheDiagramm : Diagramm := zeichnen "Befreiung: Ehewohnung" Blatt.kasten eheBaum
def lufDiagramm : Diagramm := zeichnen "Grunderwerbsteuer: Land und Forst" Blatt.kasten lufBaum
def tarifDiagramm : Diagramm := zeichnen "Grunderwerbsteuer: Wie viel?" Blatt.kasten tarifBaum
def zahlenDiagramm : Diagramm := zeichnen "Grunderwerbsteuer: Wer meldet und zahlt?" Blatt.kasten zahlenBaum

/-! ## Vergleich mit den Modellen -/

/-- Die Antworten auf die drei Familienfragen zu einem Verhältnis: Ehegatte oder Partner, Lebensgefährte, Verwandte. -/
def familienAntworten : GGG.Eintragungsgebuehr.Verhaeltnis → Wertung × Wertung × Wertung
  | .ehegatte b => (.ofBool b, .nein, .nein)
  | .lebensgefaehrte b => (.nein, .ofBool b, .nein)
  | .geradeLinie | .stiefWahlPflegekind | .geschwisterNichteNeffe => (.nein, .nein, .ja)
  | .sonstige => (.nein, .nein, .nein)

/-- Die Lage zu einem Kauf oder einer Schenkung unter Lebenden, wie das Modell ihn beschreibt. -/
def lageAus (e : Erwerb) : Lage :=
  { klein := .nein, betrieb := .nein, vonTodes := .nein, partnerWohnte := .nein, ehewohnung := .nein, flaecheBis150 := .ja, luf := .nein,
    ehePartner := (familienAntworten e.verhaeltnis).1, lebensgefaehrte := (familienAntworten e.verhaeltnis).2.1,
    verwandt := (familienAntworten e.verhaeltnis).2.2,
    gegen := match entgeltlichkeit e.gegenleistung e.grundstueckswert with | .unentgeltlich => .wenig | .teilentgeltlich => .halb | .entgeltlich => .viel,
    selbst := .nein }

/-- **Satz (§ 7 Abs 1 Z 1):** Unter Lebenden führt das fünfte Bild für jeden Erwerb (beliebige Beträge, jedes Verhältnis) zu der Tarifart, die das
    Modell einstuft; das vierte führt bei land- und forstwirtschaftlichem Grund genau beim begünstigten Personenkreis zum Einheitswert. -/
theorem grest_tarif_wie_einstufung (e : Erwerb) :
    auswerten (lageAus e) tarifBaum =
      (match einstufung e with | .unentgeltlich => .stufen | .teilentgeltlich => .teil | .entgeltlich => .voll) ∧
    auswerten { lageAus e with luf := .ja } lufBaum = (if beguenstigt e.verhaeltnis then .einheit else .zumTarif) := by
  have h : auswerten (lageAus e) tarifBaum = (if beguenstigt e.verhaeltnis then .stufen else
      (match entgeltlichkeit e.gegenleistung e.grundstueckswert with | .unentgeltlich => .stufen | .teilentgeltlich => .teil | .entgeltlich => .voll)) := by
    cases hb : e.verhaeltnis <;> (try rename_i b; cases b) <;> cases hg : entgeltlichkeit e.gegenleistung e.grundstueckswert <;>
      simp [tarifBaum, familieFrage, gegenFrage, jn, auswerten, drei, stelle, lageAus, familienAntworten, beguenstigt, hb, hg, Wertung.ofBool]
  refine ⟨?_, ?_⟩
  · rw [h]
    unfold einstufung
    cases hb : beguenstigt e.verhaeltnis <;> simp
  · cases hb : e.verhaeltnis <;> (try rename_i b; cases b) <;>
      simp [lufBaum, familieFrage, jn, auswerten, drei, stelle, lageAus, familienAntworten, beguenstigt, hb, Wertung.ofBool]

/-- **Satz:** Die Beispiele in den Kästen sind die Ergebnisse des Modells: 2 250 Euro in der Familie, 10 500 Euro beim Kauf von Fremden, 6 000 Euro
    bei einer Zahlung der Hälfte; und eine Wohnung bis 150 m² ist für den Partner beim Tod ganz befreit. -/
theorem grest_beispiele :
    betrag { gegenleistung := 0, grundstueckswert := 30000000, verhaeltnis := .geradeLinie } = 225000 ∧
    betrag { gegenleistung := 30000000, grundstueckswert := 30000000, verhaeltnis := .sonstige } = 1050000 ∧
    betrag { gegenleistung := 15000000, grundstueckswert := 30000000, verhaeltnis := .sonstige } = 600000 ∧
    Ehewohnung.z7a .ehegatte .erbanfall true 150 30000000 ⟨2026, 12, 30⟩ = .befreit 30000000 ∧
    Ehewohnung.z7a .ehegatte .erbanfall true 200 30000000 ⟨2027, 1, 1⟩ = .befreit 22500000 ∧
    Ehewohnung.z7a .andere .erbanfall true 100 30000000 ⟨2027, 1, 1⟩ = .keine ∧
    Ehewohnung.z7a .ehegatte .erbanfall false 100 30000000 ⟨2027, 1, 1⟩ = .keine := by
  decide

/-- **Satz:** ‚Befreit‘ und ‚keine Steuer‘ erscheinen nur, wenn die Merkmale bejaht sind; ‚unklar‘ führt nie dorthin. -/
theorem grest_befreit_nur_mit_merkmalen (l : Lage) :
    (auswerten l befreiungBaum = .klein → l.klein = .ja) ∧
    (auswerten l todBaum = .freiTod → l.partnerWohnte = .ja ∧ l.flaecheBis150 = .ja) ∧
    (auswerten l eheBaum = .freiEhe → l.ehewohnung = .ja ∧ l.flaecheBis150 = .ja) := by
  obtain ⟨klein, betrieb, todes, partner, ehe, flaeche, luf, ehep, lg, verw, gegen, selbst⟩ := l
  cases klein <;> cases betrieb <;> cases todes <;> cases partner <;> cases ehe <;> cases flaeche <;>
    simp [befreiungBaum, todBaum, eheBaum, jn, auswerten, drei, stelle]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem grest_jedes_blatt :
    [Blatt.klein, .betrieb, .zumTod, .zumEhe, .befreiungOffen].all (befreiungBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.freiTod, .anteilTod, .weiter, .befreiungOffen].all (todBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.freiEhe, .anteilEhe, .weiter, .befreiungOffen].all (eheBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.einheit, .zumTarif, .tarifOffen].all (lufBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.stufen, .teil, .voll, .gegenOffen, .tarifOffen].all (tarifBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.selbst, .todFinanzamt, .vertragFinanzamt, .zahlenOffen].all (zahlenBaum.alleBlaetter.contains ·) = true := by decide +kernel

theorem grest_offen_sichtbar : offeneGezeichnet Blatt.kasten [befreiungBaum, todBaum, eheBaum, lufBaum, tarifBaum, zahlenBaum] = true := by decide +kernel

theorem grest_anfang :
    [befreiungDiagramm, todDiagramm, eheDiagramm, lufDiagramm, tarifDiagramm, zahlenDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["klein"], ["partnerTod"], ["ehewohnung"], ["luf"], ["todesTarif"], ["selbst"]] := by decide +kernel

theorem grest_verlinkt : [befreiungDiagramm, todDiagramm, eheDiagramm, lufDiagramm, tarifDiagramm, zahlenDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem grest_wohlgeformt : befreiungDiagramm.Wohlgeformt ∧ todDiagramm.Wohlgeformt ∧ eheDiagramm.Wohlgeformt ∧ lufDiagramm.Wohlgeformt ∧ tarifDiagramm.Wohlgeformt ∧
    zahlenDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.GrEStG.DiagrammGrundstueck

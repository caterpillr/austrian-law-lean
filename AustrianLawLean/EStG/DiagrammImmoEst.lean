import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.EStG.Immobilienertragsteuer
import AustrianLawLean.EStG.ImmoEStParteienvertreter
/-!
# Entscheidungsbaum ‚Haus oder Wohnung verkauft: Fällt Immobilienertragsteuer an?‘

Vier Bäume: (1) ob es ein steuerpflichtiger privater Verkauf ist, (2) Befreiung für Haus und Wohnung (§ 30 Abs 1 und 2 EStG), (3) wie viel zu versteuern ist (§ 30 Abs 3 bis 6a, § 30a Abs 1), (4) wer meldet und zahlt
(§§ 30b, 30c). Fassung: RIS, Abfragen zum 30. Dezember 2026 und zum 1. Jänner 2027, für §§ 30, 30a, 30b und 30c wortgleich; § 30 (`NOR40279891`), § 30a
(`NOR40174041`), § 30b (`NOR40279892`), § 30c (`NOR40254903`), § 124b (`NOR40282710`, Z 473 und 498). Die pauschalen Sätze beim Altvermögen hängen vom
Verkaufstag ab (`EStG.Immobilienertragsteuer.pauschaleAnschaffungProzent`). Unbekanntes führt nie zu einer Entwarnung.

## Befunde

* **Befund:** Die beiden Hauptwohnsitzbefreiungen im Baum stimmen für jede Dauer mit `EStG.Immobilienertragsteuer.hauptwohnsitzBefreit` überein (`immoest_wohnsitz_wie_modell`).
* **Befund:** Wer bei der Zwei-Jahres-Befreiung schon vor dem Verkauf ausgezogen ist, landet bei ‚offen‘, nicht bei ‚steuerpflichtig‘
  (`immoest_frueher_auszug_offen`). VwGH 24. 10. 2019, Ra 2018/15/0115 (Rechtssatz gelesen): Auszug und Verkauf müssen in angemessener Frist
  zusammenhängen. Bei der Fünf-Jahres-Befreiung schadet ein früherer Auszug nicht (VwGH 1. 6. 2017, Ro 2015/15/0006, Rechtssatz gelesen).
* **Befund:** Selbst hergestellt ist auch ein Gebäude, das man als Bauherr mit uneingeschränktem Bauherrenrisiko errichten lässt, nur als
  erstmalige Errichtung (VwGH 20. 9. 2001, 98/15/0071, Rechtssätze gelesen, zur Fassung vor dem 1. StabG 2012; nur als Stütze).
* **Befund:** ‚Vor April 2002 gekauft‘ ist die Regel für den Altbestand, nicht das Merkmal. § 30 Abs 1 Z 1 lit a in der Fassung zum
  31. März 2012 (`NOR40124303`) verlängert die Frist auf 15 Jahre, wenn Herstellungsaufwendungen in Teilbeträgen abgesetzt wurden.
* **Befund:** Beim Altvermögen gelten bis Ende 2026 andere Prozentsätze als ab 2027, obwohl der Wortlaut im RIS schon die neuen nennt (`immoest_saetze_wie_modell`).

## Zweifel

* Ob bei einem geerbten oder geschenkten Objekt die Zwei-Jahres-Befreiung (lit a) mit der eigenen Wohnzeit seit dem Erbfall gilt, ist offen (`EStG.GeerbteWohnung`);
  der Baum endet dort offen. Die Fünf-von-zehn-Jahre-Befreiung mit eigenen Wohnjahren fragt er davor.
* Die 1 000 m² stammen aus VwGH Ro 2022/15/0020 und Ro 2025/13/0024 (Stelle im Entscheidungstext und Rechtssatz gelesen), nicht aus dem Gesetz. Der Baum sagt für den Mehrgrund nur ‚offen‘.
* Die Frist zum Ausziehen nach dem Verkauf: VwGH Ra 2022/13/0091 (Rechtssatz) verlangt eine angemessene Frist, die auch über ein Jahr gehen kann.
* Ob der Umwidmungszuschlag (§ 30 Abs 6a) auch Grund trifft, der nach dem 31. März 2012 gekauft und erst nach dem Verkauf umgewidmet wurde, ist eine
  Lesart: Abs 6a verweist auf Abs 4 Z 1 zweiten und dritten Satz und erfasst die Einkünfte aus Abs 3 bis 6. § 30b Abs 2 letzter Satz verweist
  für den Wegfall der Abgeltung nur auf Abs 4 Z 1.

## Nicht modelliert

* Betriebsvermögen und Körperschaften (§ 30a Abs 3, § 30b Abs 1a): eigene Weiche ‚offen‘. Ermäßigung bei Doppelbelastung (§ 30 Abs 8), Verlustverteilung im Einzelnen
  (§ 30 Abs 7), Vorsteuerberichtigung, gemischte Schenkung im Einzelnen (Aufteilung), Fälle des § 30 Abs 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30 bis 30c EStG als Entscheidungsbaum | `immoest_wohnsitz_wie_modell`, `immoest_saetze_wie_modell`, `immoest_zahlen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.EStG.DiagrammImmoEst

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Immobilienertragsteuer (Hauptwohnsitz hauptwohnsitzBefreit pauschaleAnschaffungProzent)
open ImmoEStParteienvertreter (Unterbleiben vorauszahlungEntfaellt faelligkeit)

/-- Die Ergebnisse aller drei Bilder. -/
inductive Blatt where
  | betrieb | unentgeltlich | gemischt | enteignung | tausch | weiter | wohnsitz | mehrgrund | hersteller | teilHersteller | fruehAus | steuer | gebaeudeOffen
  | geerbt | offen
  | neu | altBis26 | altAb27 | umBis26 | umAb27 | altOffen
  | zahlenBefreit | rente | abgegolten | vorauszahlung | zahlenOffen
  deriving DecidableEq, Repr

/-- Wurde das selbst gebaute Gebäude in den letzten zehn Jahren zur Erzielung von Einkünften genutzt? -/
inductive Nutzung where
  | nie | teil | ganz | unklar
  deriving DecidableEq, Repr

/-- Was man über den Verkauf weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  betrieb : Wertung
  /-- ja: Verkauf oder Tausch; nein: ganz ohne Gegenleistung; offen: nur teilweise. -/
  entgelt : Wertung
  /-- ja: behördlicher Eingriff; offen: Tausch in einem Bodenverfahren. -/
  eingriff : Wertung
  wohnhaus : Wertung
  fuenfVonZehn : Wertung
  /-- ja: selbst gekauft oder gebaut und seither mindestens zwei Jahre durchgehend Hauptwohnsitz; offen: geerbt, geschenkt oder unklar. -/
  seitAnschaffung : Wertung
  /-- Fünf-Jahres-Befreiung: schon ausgezogen oder beim oder bald nach dem Verkauf. -/
  aufgegeben : Wertung
  /-- Zwei-Jahres-Befreiung: ja: Auszug beim oder nach dem Verkauf; nein: gar nicht; offen: schon vorher oder unklar. -/
  auszug : Wertung
  grosserGrund : Wertung
  selbstGebaut : Wertung
  genutzt : Nutzung
  altvermoegen : Wertung
  umgewidmet : Wertung
  /-- Wird der Vertrag erst ab 1. Jänner 2027 geschlossen? -/
  ab2027 : Wertung
  befreit : Wertung
  rente : Wertung
  vertreter : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlModell : String := link `AustrianLawLean.EStG.Immobilienertragsteuer `beurteile
def urlWohnsitz : String := link `AustrianLawLean.EStG.Immobilienertragsteuer `hauptwohnsitzBefreit
def urlSatz : String := link `AustrianLawLean.EStG.Immobilienertragsteuer `pauschaleAnschaffungProzent
def urlEinkuenfte : String := link `AustrianLawLean.EStG.Immobilienertragsteuer `einkuenfte
def urlZahlen : String := link `AustrianLawLean.EStG.ImmoEStParteienvertreter `vorauszahlungEntfaellt
def urlFaellig : String := link `AustrianLawLean.EStG.ImmoEStParteienvertreter `faelligkeit

def nor30 : String := "NOR40279891"
def nor30b : String := "NOR40279892"
def nor30c : String := "NOR40254903"
def nor124b : String := "NOR40282710"

/-- Eine Frage mit drei eigenen Antworten. -/
def weiche (id text : String) (ja nein offen : String) (wert : Lage → Wertung) (nor url : String) (a b c : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => if i = 0 then ja else if i = 1 then nein else offen, wert := fun l => stelle (wert l) } (drei a b c)

def genutztFrage : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "nein, nie" else if i = 1 then "ja, ein\nTeil" else if i = 2 then "ja, das\nganze" else "unklar"
  let wert : Lage → Fin 4 := fun l => match l.genutzt with | .nie => 0 | .teil => 1 | .ganz => 2 | .unklar => 3
  .frage
    { id := "genutzt", text := "Wurde das Gebäude in den letzten\n10 Jahren vermietet oder sonst für\nEinkünfte genutzt?", nor := nor30, url := urlModell,
      zahl := 4, antwort := fun i => antwort i, wert := wert }
    (fun i => match i with | 0 => .blatt .hersteller | 1 => .blatt .teilHersteller | 2 => .blatt .steuer | _ => .blatt .offen)

def herstellerFrage : Baum Lage Blatt :=
  weiche "hersteller" "Haben Sie das Gebäude neu gebaut,\nselbst oder auf eigenes Risiko\nbauen lassen? (Sanieren zählt nicht.)" "ja" "nein" "unklar" Lage.selbstGebaut nor30 urlModell
    genutztFrage (.blatt .steuer) (.blatt .offen)

def grundFrage : Baum Lage Blatt :=
  weiche "grund" "Verkaufen Sie mehr als etwa 1000 m²\nGrund mit (bei einem Haus)?" "ja" "nein" "unklar" Lage.grosserGrund nor30 urlWohnsitz
    (.blatt .mehrgrund) (.blatt .wohnsitz) (.blatt .mehrgrund)

/-- Nach fünf von zehn Jahren: Ein früherer Auszug schadet nicht. -/
def aufgebenFrage : Baum Lage Blatt :=
  weiche "aufgeben" "Sind Sie dort schon ausgezogen oder\nziehen Sie beim Verkauf oder bald\ndanach aus?" "ja" "nein" "unklar" Lage.aufgegeben nor30 urlWohnsitz
    grundFrage herstellerFrage (.blatt .offen)

/-- Bei zwei Jahren seit der Anschaffung: Der Hauptwohnsitz läuft grundsätzlich bis zum Verkauf. -/
def auszugFrage : Baum Lage Blatt :=
  weiche "auszug" "Wann ziehen Sie dort als\nHauptwohnsitz aus?" "beim oder\nnach dem\nVerkauf" "gar\nnicht" "schon vorher\noder unklar" Lage.auszug nor30 urlWohnsitz
    grundFrage herstellerFrage (.blatt .fruehAus)

/-- Bild 1: Ist es ein privater Verkauf? -/
def befreiungBaum : Baum Lage Blatt :=
  weiche "betrieb" "Gehört es zu einem\nBetrieb, oder verkauft\neine Gesellschaft\noder ein Verein?" "ja" "nein" "unklar" Lage.betrieb nor30 urlModell
    (.blatt .betrieb)
    (weiche "entgelt" "Bekommen Sie dafür\nGeld oder anderes\nWertvolles (auch:\nSchuldenübernahme)?" "ja, Verkauf\noder Tausch" "nein, gar\nnichts" "nur ein Teil\ndes Werts" Lage.entgelt nor30 urlModell
      (weiche "eingriff" "Verkauf wegen eines\nbehördlichen Eingriffs\n(etwa Enteignung) oder\num einen nachweisbar\nunmittelbar drohenden\nzu vermeiden?" "ja" "nein" "Tausch: Boden-\nverfahren oder\nGrenzausgleich" Lage.eingriff nor30 urlModell
        (.blatt .enteignung)
        (.blatt .weiter)
        (.blatt .tausch))
      (.blatt .unentgeltlich) (.blatt .gemischt))
    (.blatt .betrieb)

/-- Bild 2: Haus oder Wohnung. -/
def hausBaum : Baum Lage Blatt :=
        (weiche "wohnhaus" "Haus mit höchstens zwei Wohnungen oder\nEigentumswohnung, zu mindestens\nzwei Dritteln zum Wohnen genutzt?" "ja" "nein" "unklar" Lage.wohnhaus nor30 urlWohnsitz
          (weiche "fuenf" "Hatten Sie selbst dort in den letzten\n10 Jahren mindestens 5 Jahre am Stück\nIhren Hauptwohnsitz (eigene Wohnjahre)?" "ja" "nein" "unklar" Lage.fuenfVonZehn nor30 urlWohnsitz
            aufgebenFrage
            (weiche "seit" "Selbst gekauft oder gebaut und gleich\nab da mindestens 2 Jahre am Stück\ndort Ihr Hauptwohnsitz?" "ja" "nein" "geerbt,\ngeschenkt\noder unklar" Lage.seitAnschaffung nor30 urlWohnsitz
              auszugFrage herstellerFrage (.blatt .geerbt))
            (.blatt .offen))
          herstellerFrage (.blatt .gebaeudeOffen))

/-- Bild 3: Wie viel ist zu versteuern? -/
def rechnenBaum : Baum Lage Blatt :=
  weiche "alt" "Zuletzt vor April 2002\ngekauft (auch von Vor-\nbesitzern) und keine\nAusnahme: nichts in\nTeilbeträgen abgesetzt,\nnicht aus einem Betrieb,\nnie vermietet?" "ja" "nein, später\ngekauft" "unklar oder\nAusnahme" Lage.altvermoegen nor30 urlEinkuenfte
    (weiche "um" "Wurde der Grund seit diesem Kauf\n(und ab 1988) erstmals zu\nBauland umgewidmet?" "ja" "nein" "unklar" Lage.umgewidmet nor30 urlEinkuenfte
      (weiche "datum-u" "Vertrag erst ab\n1. Jänner 2027?" "ja" "nein" "unklar" Lage.ab2027 nor124b urlSatz
        (.blatt .umAb27) (.blatt .umBis26) (.blatt .altOffen))
      (weiche "datum-n" "Vertrag erst ab\n1. Jänner 2027?" "ja" "nein" "unklar" Lage.ab2027 nor124b urlSatz
        (.blatt .altAb27) (.blatt .altBis26) (.blatt .altOffen))
      (.blatt .altOffen))
    (.blatt .neu) (.blatt .altOffen)

/-- Bild 4: Wer meldet und zahlt? -/
def zahlenBaum : Baum Lage Blatt :=
  weiche "befreit" "Ist der ganze Verkauf befreit\n(Bild 1 und 2)?" "ja" "nein" "unklar" Lage.befreit nor30c urlZahlen
    (.blatt .zahlenBefreit)
    (weiche "rente" "Zahlt der Käufer den Preis\nals Rente?" "ja" "nein" "unklar" Lage.rente nor30c urlZahlen
      (.blatt .rente)
      (weiche "vertreter" "Rechnet der Notar oder Anwalt die Steuer\naus (er meldet die Grunderwerbsteuer\nselbst) und fließt das Geld binnen\neines Jahres, keine Versteigerung?" "ja" "nein" "unklar" Lage.vertreter nor30c urlZahlen
        (.blatt .abgegolten) (.blatt .vorauszahlung) (.blatt .zahlenOffen))
      (.blatt .zahlenOffen))
    (.blatt .zahlenOffen)

def Blatt.text : Blatt → String
  | .betrieb => "Offen: Für Betriebe\nund Gesellschaften\ngelten eigene Regeln.\nSteuerberatung fragen.\nVerkauf erklären."
  | .unentgeltlich => "Keine Immobilien-\nertragsteuer: Schenken\nist kein Verkauf.\nAber: Die neue Person\nzahlt meist Grund-\nerwerbsteuer und\nGrundbuchgebühr und\nübernimmt Ihr altes\nKaufdatum."
  | .gemischt => "Offen: teils\ngeschenkt, teils\nverkauft. Davon\nhängt die Steuer ab.\nVor dem Vertrag zur\nSteuerberatung."
  | .enteignung => "Keine Immobilien-\nertragsteuer:\nbehördlicher Eingriff.\nGrunderwerbsteuer\nkann trotzdem\nanfallen."
  | .tausch => "Offen: Tausch in\neinem Bodenverfahren\nkann frei sein\n(Grenzausgleich nur\nbis 730 Euro).\nUnterlagen zur\nSteuerberatung."
  | .weiter => "Weiter mit Bild 2\n(Haus oder Wohnung).\nBei bloßem Grund\ndort „nein“."
  | .wohnsitz => "Keine Immobilien-\nertragsteuer für\nHaus oder Wohnung\nsamt Grund.\nDer Käufer zahlt\nGrunderwerbsteuer."
  | .mehrgrund => "Haus oder Wohnung\nsind frei. Offen ist\nder Grund über etwa\n1000 m² (nachmessen).\nDafür meist Steuer:\nBild 3 und 4."
  | .hersteller => "Nur das Gebäude ist\nfrei (selbst gebaut).\nFür den Grund fällt\nSteuer an:\nBild 3 und 4."
  | .teilHersteller => "Nur der nie so genutzte\nTeil des Gebäudes ist\nfrei. Der genutzte Teil\nund der Grund sind\nsteuerpflichtig:\nBild 3 und 4."
  | .fruehAus => "Offen: Schon vorher\nausgezogen. Frei nur,\nwenn der Verkauf in\nangemessener Frist\ngefolgt ist. Beratung\nfragen. Sonst Steuer\nrechnen (Bild 3, 4)."
  | .steuer => "Steuerpflichtig:\nkeine Befreiung\npasst. Weiter mit\nBild 3 (wie viel)\nund 4 (wer zahlt)."
  | .gebaeudeOffen => "Offen: Wohnungen und\nWohnanteil zählen.\nOhne Klarheit mit\nSteuer rechnen. Selbst\nneu gebaute Gebäude\nsind frei, soweit nicht\nvermietet."
  | .geerbt => "Offen: Für Erben\nzählen nach der Praxis\nnur eigene 5 Wohnjahre.\nOb 2 Jahre seit dem\nErbfall genügen, ist\nstrittig. Wohnzeit\nunklar: Meldezettel\nholen. Beratung fragen. Sonst Steuer\nrechnen (Bild 3, 4)."
  | .offen => "Offen: Meldezettel,\nKauf- und Bauunterlagen\nsammeln, nachfragen.\nVorsichtshalber mit\nSteuer rechnen\n(Bild 3 und 4)."
  | .neu => "Gewinn: Erlös minus\nKaufpreis, Bau- und\nSanierungskosten,\nMeldekosten, plus\nAbschreibung.\nDavon 30 %. Ab 2025\numgewidmet: 30 %\nZuschlag auf den\nGrundgewinn."
  | .altBis26 => "Bis 2026: Gewinn\npauschal 14 %,\nSteuer 4,2 %\nvom Erlös. Auf\nAntrag echter\nGewinn."
  | .altAb27 => "Ab 2027: Gewinn\npauschal 20 %,\nSteuer 6 %\nvom Erlös. Auf\nAntrag echter\nGewinn."
  | .umBis26 => "Bis 2026, Bauland:\nGewinn pauschal\n60 %, Steuer 18 %\nvom Erlös. Ab 2025\numgewidmet: auf den\nGrundanteil kommen\n30 % Zuschlag dazu.\nAuf Antrag echter\nGewinn."
  | .umAb27 => "Ab 2027, Bauland:\nGewinn pauschal\n70 %, Steuer 21 %\nvom Erlös. Ab 2025\numgewidmet: auf den\nGrundanteil kommen\n30 % Zuschlag dazu.\nAuf Antrag echter\nGewinn."
  | .altOffen => "Offen: Kaufjahr,\nAusnahmen, Umwidmung\noder Tag klären.\nPauschal bis 2026\n4,2 % (Bauland\n18 %), ab 2027\n6 % (21 %); sonst\nechter Gewinn\nmit 30 %."
  | .zahlenBefreit => "Keine Vorauszahlung.\nDer Notar meldet das\nGeschäft mit dem\nGrund. Geben Sie es\nin Ihrer Steuer-\nerklärung an, wenn\nSie eine abgeben."
  | .rente => "Keine Vorauszahlung.\nEine Rente wird mit\ndem normalen Tarif\nbesteuert. Steuer-\nerklärung nötig.\nBeratung fragen."
  | .abgegolten => "Notar oder Anwalt\nzahlt die Steuer;\ndamit erledigt, wenn\nIhre Angaben stimmen.\nSpätere Umwidmung\nbei altem Grund:\nmelden. Zahltag: 15.\ndes zweiten Monats\nnach dem Geld.\nUnterlagen schriftlich\nbestätigen."
  | .vorauszahlung => "Sie zahlen 30 % vom\nGewinn als besondere\nVorauszahlung bis 15. des\nzweiten Monats nach\ndem Geld und geben\neine Steuererklärung\nab."
  | .zahlenOffen => "Offen: Vor dem Vertrag\nden Notar fragen, wer\nrechnet und zahlt.\nIm Zweifel bis 15. des\nzweiten Monats zahlen\nund den Verkauf\nerklären."

def Blatt.kennung : Blatt → String
  | .betrieb => "b-betrieb" | .unentgeltlich => "b-unent" | .gemischt => "b-gemischt" | .enteignung => "b-enteig" | .tausch => "b-tausch" | .weiter => "b-weiter"
  | .wohnsitz => "b-wohn" | .mehrgrund => "b-mehr" | .hersteller => "b-herst" | .teilHersteller => "b-teil" | .fruehAus => "b-frueh" | .steuer => "b-steuer" | .gebaeudeOffen => "b-gebaeude"
  | .geerbt => "b-geerbt" | .offen => "b-offen"
  | .neu => "r-neu" | .altBis26 => "r-alt26" | .altAb27 => "r-alt27" | .umBis26 => "r-um26" | .umAb27 => "r-um27"
  | .altOffen => "r-offen"
  | .zahlenBefreit => "z-befreit" | .rente => "z-rente" | .abgegolten => "z-abg" | .vorauszahlung => "z-voraus" | .zahlenOffen => "z-offen"

def Blatt.norm : Blatt → String
  | .betrieb => nor30 | .unentgeltlich => nor30 | .gemischt => nor30 | .enteignung => nor30 | .tausch => nor30 | .weiter => nor30 | .wohnsitz => nor30
  | .mehrgrund => nor30 | .hersteller => nor30 | .teilHersteller => nor30 | .fruehAus => nor30 | .steuer => nor30 | .gebaeudeOffen => nor30 | .geerbt => nor30 | .offen => nor30
  | .neu => nor30 | .altBis26 => nor124b | .altAb27 => nor30 | .umBis26 => nor124b | .umAb27 => nor30
  | .altOffen => nor30
  | .zahlenBefreit => nor30c | .rente => nor30c | .abgegolten => nor30b | .vorauszahlung => nor30b | .zahlenOffen => nor30c

def Blatt.url : Blatt → String
  | .wohnsitz | .mehrgrund | .geerbt | .gebaeudeOffen | .fruehAus => urlWohnsitz
  | .altBis26 | .altAb27 | .umBis26 | .umAb27 => urlSatz
  | .neu | .altOffen => urlEinkuenfte
  | .zahlenBefreit | .rente | .zahlenOffen => urlZahlen
  | .abgegolten | .vorauszahlung => urlFaellig
  | _ => urlModell

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def befreiungDiagramm : Diagramm := zeichnen "Privater Verkauf? Unklar? Dann wie im Kasten." Blatt.kasten befreiungBaum
def hausDiagramm : Diagramm := zeichnen "Haus oder Wohnung: befreit? Unklar? Dann wie im Kasten." Blatt.kasten hausBaum
def rechnenDiagramm : Diagramm := zeichnen "Wie viel ist zu versteuern? Unklar? Dann wie im Kasten." Blatt.kasten rechnenBaum
def zahlenDiagramm : Diagramm := zeichnen "Wer meldet und zahlt? Unklar? Dann wie im Kasten." Blatt.kasten zahlenBaum

/-! ## Vergleich mit den Modellen -/

/-- Eine Lage, in der nichts außer der Hauptwohnsitzfrage zählt: privater Verkauf, kein Eingriff, kein großer Grund, nicht selbst gebaut. -/
def lageAus (h : Hauptwohnsitz) : Lage :=
  { betrieb := .nein, entgelt := .ja, eingriff := .nein, wohnhaus := .ofBool h.eigenheimOderWohnung,
    fuenfVonZehn := .ofBool (decide (60 ≤ h.laengsterDurchgehenderInLetzten10Jahren)),
    seitAnschaffung := .ofBool (h.durchgehendSeitAnschaffung && decide (24 ≤ h.monateSeitAnschaffung)),
    aufgegeben := .ofBool h.aufgegeben, auszug := .ofBool h.aufgegeben, grosserGrund := .nein, selbstGebaut := .nein, genutzt := .nie,
    altvermoegen := .nein, umgewidmet := .nein, ab2027 := .nein, befreit := .nein, rente := .nein, vertreter := .ja }

/-- **Satz (§ 30 Abs 2 Z 1):** Für jede Dauer sagt Bild 2 genau dann ‚Hauptwohnsitzbefreiung‘, wenn das Modell befreit; sonst ‚steuerpflichtig‘. Die Angaben lesen ‚durchgehend seit
    Anschaffung‘ wie das Modell als ‚bis zum Verkauf‘; wer vorher auszieht, beantwortet Bild 2 mit ‚schon vorher‘ (`immoest_frueher_auszug_offen`). -/
theorem immoest_wohnsitz_wie_modell (h : Hauptwohnsitz) :
    auswerten (lageAus h) befreiungBaum = .weiter ∧ auswerten (lageAus h) hausBaum = (if hauptwohnsitzBefreit h then .wohnsitz else .steuer) := by
  obtain ⟨e, d, m, l, a⟩ := h
  simp only [lageAus, hauptwohnsitzBefreit]
  by_cases h24 : 24 ≤ m <;> by_cases h60 : 60 ≤ l <;> simp only [h24, h60, decide_true, decide_false] <;> cases e <;> cases d <;> cases a <;> exact ⟨rfl, rfl⟩

/-- Die Prozentzahlen der Pauschalkästen: Einkünfte und Steuer in Promille vom Erlös. -/
def pauschalZahl : Blatt → Option (Nat × Nat)
  | .altBis26 => some (14, 42)
  | .altAb27 => some (20, 60)
  | .umBis26 => some (60, 180)
  | .umAb27 => some (70, 210)
  | _ => none

/-- Kommt `teil` im Text vor? -/
def enthaelt (text teil : String) : Bool :=
  let rec suche : List Char → Bool
    | [] => teil.toList.isEmpty
    | c :: r => teil.toList.isPrefixOf (c :: r) || suche r
  suche text.toList

/-- **Satz (§ 30 Abs 4, § 30a Abs 1, § 124b Z 498):** Jeder Pauschalkasten folgt dem Modell: Die Einkünfte sind 100 minus die pauschalen Anschaffungskosten, die
    Steuer 30 % davon, und beide Zahlen stehen im Text. -/
theorem immoest_saetze_wie_modell (ab2027 um : Bool) :
    let b : Blatt := match ab2027, um with | false, false => .altBis26 | true, false => .altAb27 | false, true => .umBis26 | true, true => .umAb27
    let e := 100 - pauschaleAnschaffungProzent ab2027 um
    auswerten { lageAus ⟨false, false, 0, 0, false⟩ with altvermoegen := .ja, umgewidmet := .ofBool um, ab2027 := .ofBool ab2027 } rechnenBaum = b ∧
      pauschalZahl b = some (e, e * 3) ∧ enthaelt b.text (toString e ++ " %") = true ∧
      enthaelt b.text (if e * 3 % 10 = 0 then toString (e * 3 / 10) ++ " %" else toString (e * 3 / 10) ++ "," ++ toString (e * 3 % 10) ++ " %") = true := by
  cases ab2027 <;> cases um <;> decide +kernel

/-- **Satz (§ 30b Abs 4, § 30c Abs 4):** Wo Bild 3 keine Vorauszahlung verlangt (befreit, Rente), lässt das Modell sie entfallen; bei spätem Zufluss und bei
    Versteigerung nicht. Die Fälligkeit ist der 15. des zweitfolgenden Monats: Geld im März 2026, Zahlung bis 15. Mai 2026. -/
theorem immoest_zahlen_wie_modell :
    vorauszahlungEntfaellt .befreit = true ∧ vorauszahlungEntfaellt .rente = true ∧
    vorauszahlungEntfaellt .zuflussSpaeter = false ∧ vorauszahlungEntfaellt .zwangsversteigerung = false ∧
    faelligkeit ⟨2026, 3, 5⟩ = ⟨2026, 5, 15⟩ ∧
    auswerten { lageAus ⟨false, false, 0, 0, false⟩ with befreit := .ja } zahlenBaum = .zahlenBefreit ∧
    auswerten { lageAus ⟨false, false, 0, 0, false⟩ with rente := .ja } zahlenBaum = .rente ∧
    auswerten { lageAus ⟨false, false, 0, 0, false⟩ with vertreter := .nein } zahlenBaum = .vorauszahlung ∧
    auswerten (lageAus ⟨false, false, 0, 0, false⟩) zahlenBaum = .abgegolten := by
  decide +kernel

/-- **Satz (§ 30 Abs 2 Z 1):** Wer die zwei Jahre ab der Anschaffung hat, die fünf Jahre nicht und schon vorher ausgezogen ist, bekommt ‚offen‘, nicht
    ‚steuerpflichtig‘ und nicht ‚frei‘. Bei fünf von zehn Jahren führt jeder frühere Auszug zur Befreiung (bei kleinem Grund). -/
theorem immoest_frueher_auszug_offen :
    auswerten { lageAus ⟨true, true, 30, 30, true⟩ with auszug := .offen } hausBaum = .fruehAus ∧
    auswerten { lageAus ⟨true, false, 0, 72, true⟩ with auszug := .offen } hausBaum = .wohnsitz ∧
    auswerten { lageAus ⟨true, true, 30, 30, true⟩ with auszug := .nein } hausBaum = .steuer := by
  decide +kernel

/-- So wertet eine Weiche aus. -/
theorem auswerten_weiche (v : Lage) (id text ja nein offen : String) (wert : Lage → Wertung) (nor url : String) (a b c : Baum Lage Blatt) :
    auswerten v (weiche id text ja nein offen wert nor url a b c) =
      (match wert v with | .ja => auswerten v a | .nein => auswerten v b | .offen => auswerten v c) := by
  simp only [weiche, auswerten]
  cases wert v <;> rfl

/-- **Satz (alle Merkmale vor einer Entwarnung):** Bild 1 sagt ‚keine Steuer‘ nur bei privatem Verkauf und ganz ohne Gegenleistung oder bei einem Eingriff;
    weiter zu Bild 2 nur bei privatem, entgeltlichem Verkauf ohne Eingriff. -/
theorem immoest_entwarnung_nur_mit_merkmalen (v : Lage) :
    (auswerten v befreiungBaum = .unentgeltlich → v.betrieb = .nein ∧ v.entgelt = .nein) ∧
    (auswerten v befreiungBaum = .enteignung → v.betrieb = .nein ∧ v.entgelt = .ja ∧ v.eingriff = .ja) ∧
    (auswerten v befreiungBaum = .weiter → v.betrieb = .nein ∧ v.entgelt = .ja ∧ v.eingriff = .nein) := by
  obtain ⟨b, e, g, w, f, s, a, az, gr, se, gn, al, um, ab, be, re, ve⟩ := v
  simp only [befreiungBaum, auswerten_weiche, auswerten]
  cases b <;> cases e <;> cases g <;> simp

/-- **Satz:** Bild 2 sagt ‚Hauptwohnsitzbefreiung‘ nur bei Wohnhaus oder Eigentumswohnung mit höchstens etwa 1 000 m² Grund und entweder fünf von zehn
    Jahren samt Auszug oder zwei Jahren seit der Anschaffung mit Auszug beim oder nach dem Verkauf; ‚nur das Gebäude‘ nur bei selbst neu gebautem,
    nie für Einkünfte genutztem Gebäude. -/
theorem immoest_haus_nur_mit_merkmalen (v : Lage) :
    (auswerten v hausBaum = .wohnsitz → v.wohnhaus = .ja ∧ v.grosserGrund = .nein ∧
      ((v.fuenfVonZehn = .ja ∧ v.aufgegeben = .ja) ∨ (v.fuenfVonZehn = .nein ∧ v.seitAnschaffung = .ja ∧ v.auszug = .ja))) ∧
    (auswerten v hausBaum = .hersteller → v.selbstGebaut = .ja ∧ v.genutzt = .nie) := by
  obtain ⟨b, e, g, w, f, s, a, az, gr, se, gn, al, um, ab, be, re, ve⟩ := v
  simp only [hausBaum, aufgebenFrage, auszugFrage, grundFrage, herstellerFrage, genutztFrage, auswerten_weiche, auswerten]
  cases w <;> cases f <;> cases s <;> simp <;> cases a <;> cases az <;> cases gr <;> cases se <;> cases gn <;> simp [auswerten]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem immoest_jedes_blatt :
    [Blatt.betrieb, .unentgeltlich, .gemischt, .enteignung, .tausch, .weiter].all (befreiungBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.wohnsitz, .mehrgrund, .hersteller, .teilHersteller, .fruehAus, .steuer, .gebaeudeOffen, .geerbt, .offen].all (hausBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.neu, .altBis26, .altAb27, .umBis26, .umAb27, .altOffen].all (rechnenBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.zahlenBefreit, .rente, .abgegolten, .vorauszahlung, .zahlenOffen].all (zahlenBaum.alleBlaetter.contains ·) = true := by
  decide +kernel

theorem immoest_offen_sichtbar : offeneGezeichnet Blatt.kasten [befreiungBaum, hausBaum, rechnenBaum, zahlenBaum] = true := by decide +kernel

theorem immoest_anfang :
    (befreiungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["betrieb"] ∧
    (hausDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["wohnhaus"] ∧
    (rechnenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["alt"] ∧
    (zahlenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["befreit"] := by decide +kernel

theorem immoest_verlinkt :
    alleKnotenVerlinkt befreiungDiagramm = true ∧ alleKnotenVerlinkt hausDiagramm = true ∧ alleKnotenVerlinkt rechnenDiagramm = true ∧ alleKnotenVerlinkt zahlenDiagramm = true := by decide +kernel

theorem immoest_wohlgeformt : befreiungDiagramm.Wohlgeformt ∧ hausDiagramm.Wohlgeformt ∧ rechnenDiagramm.Wohlgeformt ∧ zahlenDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.EStG.DiagrammImmoEst

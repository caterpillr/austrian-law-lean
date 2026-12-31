import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MeldeG.Meldepflicht

/-!
# Entscheidungsbaum ‚Muss ich mich anmelden, Haupt- oder Nebenwohnsitz?‘

Neun Bilder zu §§ 1 bis 5, 7, 11 und 22 MeldeG. Fassung: RIS, geltende Fassung am 31. Dezember 2026, unverändert zum
1. Jänner 2027: § 1 (`NOR40247577`), § 2 (`NOR40231598`), § 3 (`NOR40257117`), § 4 (`NOR40257118`), § 5 (`NOR40247580`),
§ 7 (`NOR40205592`), § 8 (`NOR12063634`), § 11 (`NOR40257120`), § 22 (`NOR40257125`). Die Fragen folgen `Meldepflicht.meldepflicht`.

## Befunde

* **Drei Tage, zwei Monate:** Eine Unterkunft bis drei Tage ist in einer Wohnung nicht zu melden; bis zwei Monate nur, wenn man
  schon anderswo gemeldet ist und nichts bezahlt (§ 2 Abs 2 Z 1, Abs 3 Z 1).
* **Hauptwohnsitz ist eine Wertung:** Bei mehreren Wohnsitzen zählt das überwiegende Naheverhältnis; ist es gleich oder unklar,
  sagt das Gesetz nichts.

## Zweifel

* § 3 Abs 3 Satz 2 (gleichzeitige Ab- oder Ummeldung beim neuen Hauptwohnsitz) und § 4 Abs 1 (drei Tage) können
  auseinanderfallen, wenn der Auszug viel früher liegt; der Baum nennt beide Fristen.

* **Vertretung (§ 7 Abs 3):** Zu den gesetzlichen Vertretern nach § 1034 ABGB zählen auch Vorsorgebevollmächtigte und
  Erwachsenenvertreter; Bild 8 nennt sie.
* **Verlängerter Aufenthalt:** Ab wann die Frist läuft, wenn man länger bleibt als geplant, sagt das Gesetz nicht; die Kästen raten,
  sofort anzumelden.

## Nicht modelliert

* Obdachlose (§ 19a), Meldung über die E-ID, die Schutzadresse des § 2 Abs 4, das Reklamationsverfahren (§ 17), Unterkunftgeber
  und Gästeverzeichnis im Einzelnen, die Anmeldebescheinigung für EWR-Bürger und Aufenthaltstitel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5, 7, 11 MeldeG als Entscheidungsbaum, VwGH 2002/05/0929 | `meldepflicht_wie_modell`, `wer_meldet_wie_modell`, `hauptwohnsitz_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MeldeG.DiagrammMeldepflicht

open Grundlagen
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open MeldeG.Meldepflicht

def linkM (n : Lean.Name) : String := docs `AustrianLawLean.MeldeG.Meldepflicht (`AustrianLawLean.MeldeG.Meldepflicht ++ n)

def m1 : String := "NOR40247577"
def m2 : String := "NOR40231598"
def m3 : String := "NOR40257117"
def m4 : String := "NOR40257118"
def m5 : String := "NOR40247580"
def m7 : String := "NOR40205592"

inductive Blatt where
  | artOffen | weiterAusnahmen | weiterHotel | weiterDauer | frei3 | gastKurz | gastLang | gastOffen | freiAmt | pflicht | freiSpitalHeim | freiDienst | frei2
  | entgeltOffen | umzug | anmelden | abmeldenUmzug | abmelden | ummeldung | wasOffen
  | selbst | obsorge | unterkunftgeber | weiterVertretung | vertreter | werOffen
  | hauptwohnsitz | weiterer | mittelOffen | gleichOffen | anderer
  deriving DecidableEq, Repr

/-- Art der Unterkunft, wie die erste Frage sie unterscheidet. -/
inductive Art where
  | wohnung
  | betrieb
  | unbekannt
  deriving DecidableEq, Repr

/-- Was passiert ist (Bild zum Ausziehen). -/
inductive Was where
  | aus
  | tausch
  | unbekannt
  deriving DecidableEq, Repr

/-- Wer Unterkunft nimmt (Bild 3). -/
inductive Wer where
  | erwachsen
  | kind
  | vertreten
  | unbekannt
  deriving DecidableEq, Repr

/-- Welche Bindung stärker ist (Bild 4). -/
inductive Staerke where
  | diese
  | andere
  | gleichOderUnklar
  deriving DecidableEq, Repr

structure Lage where
  art : Art := .unbekannt
  zweiMonateHotel : Wertung := .offen
  dreiTage : Wertung := .offen
  sonder : Wertung := .offen
  gemeldet : Wertung := .offen
  gruppeSpital : Wertung := .offen
  gruppeDienst : Wertung := .offen
  zweiMonate : Wertung := .offen
  entgelt : Wertung := .offen
  was : Was := .unbekannt
  neuerHwsEin : Wertung := .offen
  neuerHwsAus : Wertung := .offen
  wer : Wer := .unbekannt
  beiSorge : Wertung := .offen
  bereich : Wertung := .offen
  beiVertreter : Wertung := .offen
  mittelpunkt : Wertung := .offen
  andererMittelpunkt : Wertung := .offen
  staerke : Staerke := .gleichOderUnklar

/-! ## Die Bilder -/

def artFrage : Frage Lage :=
  { id := "art", text := "Wo nehmen Sie Unterkunft?", zahl := 3,
    antwort := fun i => if i = 0 then "Wohnung, Heim,\nSpital, Kaserne,\nHaft; Wohnwagen,\nZelt" else if i = 1 then "Hotel, Hütte,\nCampingplatz\nmit Aufsicht" else "weiß nicht",
    wert := fun l => match l.art with | .wohnung => 0 | .betrieb => 1 | .unbekannt => 2,
    nor := m1, url := linkM `istWohnung }

def bild1 : Baum Lage Blatt :=
  .frage artFrage (drei
    (.fragen3 "drei" "Länger als drei Tage?\n(Wohnwagen, Zelt: in\nderselben Gemeinde)" Lage.dreiTage m1 (linkM `istWohnung)
      (.blatt .weiterAusnahmen) (.blatt .frei3) (.blatt .weiterAusnahmen))
    (.blatt .weiterHotel)
    (.blatt .artOffen))

def bild1b : Baum Lage Blatt :=
  .fragen3 "hzwei" "Bleiben Sie im Betrieb\nlänger als zwei Monate?" Lage.zweiMonateHotel m5 (linkM `langzeitgast)
    (.blatt .gastLang) (.blatt .gastKurz) (.blatt .gastOffen)

def gruppenAst : Baum Lage Blatt :=
  .fragen3 "spi" "Vorübergehend im Spital, oder\nunter 18 im Kinder-, Schüler-,\nStudenten-, Jugend- oder\nSportheim?" Lage.gruppeSpital m2 (linkM `meldepflicht)
    (.blatt .freiSpitalHeim)
    (.fragen3 "dst" "Heer, Polizei, Justizwache\noder Katastrophenhilfe, in einer\nGemeinschaftsunterkunft?" Lage.gruppeDienst m2 (linkM `meldepflicht)
      (.blatt .freiDienst) (.blatt .weiterDauer) (.blatt .weiterDauer))
    (.fragen3 "dst" "Heer, Polizei, Justizwache\noder Katastrophenhilfe, in einer\nGemeinschaftsunterkunft?" Lage.gruppeDienst m2 (linkM `meldepflicht)
      (.blatt .freiDienst) (.blatt .weiterDauer) (.blatt .weiterDauer))

def bild2 : Baum Lage Blatt :=
  .fragen3 "son" "Sind Sie in Haft oder sonst\nangehalten, Staatsgast, oder\nmit Ausweis nach dem\nAmtssitzgesetz?" Lage.sonder m2 (linkM `meldepflicht)
    (.blatt .freiAmt)
    (.fragen3 "gem" "Sind Sie schon anderswo in\nÖsterreich gemeldet?" Lage.gemeldet m2 (linkM `meldepflicht)
      gruppenAst (.blatt .pflicht) (.blatt .pflicht))
    (.fragen3 "gem" "Sind Sie schon anderswo in\nÖsterreich gemeldet?" Lage.gemeldet m2 (linkM `meldepflicht)
      gruppenAst (.blatt .pflicht) (.blatt .pflicht))

def bild2b : Baum Lage Blatt :=
  .fragen3 "zwei" "Bleiben Sie länger als zwei\nMonate?" Lage.zweiMonate m2 (linkM `hoechstensZweiMonate)
    (.blatt .pflicht)
    (.fragen3 "ent" "Zahlen Sie etwas für die\nUnterkunft?" Lage.entgelt m2 (linkM `meldepflicht)
      (.blatt .pflicht) (.blatt .frei2) (.blatt .entgeltOffen))
    (.blatt .pflicht)

def bild3 : Baum Lage Blatt :=
  .fragen3 "hwe" "Ziehen Sie ein: Melden Sie\ndamit einen neuen\nHauptwohnsitz und haben\nschon einen in Österreich?" Lage.neuerHwsEin m3 (linkM `umzugErfuellt)
    (.blatt .umzug) (.blatt .anmelden) (.blatt .umzug)

def wasFrage : Frage Lage :=
  { id := "was", text := "Was ist passiert?", zahl := 3,
    antwort := fun i => if i = 0 then "ich bin ausgezogen\noder ziehe aus" else if i = 1 then "Haupt- und Neben-\nwohnsitz getauscht" else "weiß nicht",
    wert := fun l => match l.was with | .aus => 0 | .tausch => 1 | .unbekannt => 2,
    nor := m4, url := linkM `abmeldungRechtzeitig }

def bild4 : Baum Lage Blatt :=
  .frage wasFrage (drei
    (.fragen3 "hwa" "Melden Sie gleichzeitig\neinen neuen Hauptwohnsitz\nan?" Lage.neuerHwsAus m3 (linkM `umzugErfuellt)
      (.blatt .abmeldenUmzug) (.blatt .abmelden) (.blatt .abmeldenUmzug))
    (.blatt .ummeldung)
    (.blatt .wasOffen))

def werFrage : Frage Lage :=
  { id := "wer", text := "Wer nimmt Unterkunft\noder zieht aus?", zahl := 4,
    antwort := fun i => if i = 0 then "volljährig und\nentscheidungs-\nfähig" else if i = 1 then "unter 18"
      else if i = 2 then "volljährig,\nnicht\nentscheidungs-\nfähig" else "weiß nicht",
    wert := fun l => match l.wer with | .erwachsen => 0 | .kind => 1 | .vertreten => 2 | .unbekannt => 3,
    nor := m7, url := linkM `meldender }

/-- Die vier Äste einer Frage mit vier Antworten. -/
def vier (a b c d : Baum Lage Blatt) : Fin 4 → Baum Lage Blatt := fun i => if i = 0 then a else if i = 1 then b else if i = 2 then c else d

def bild5 : Baum Lage Blatt :=
  .frage werFrage (vier
    (.blatt .selbst)
    (.fragen3 "sorge" "Wohnt das Kind bei oder\nmit jemandem, dem Pflege\nund Erziehung zustehen?" Lage.beiSorge m7 (linkM `meldender)
      (.blatt .obsorge) (.blatt .unterkunftgeber) (.blatt .werOffen))
    (.blatt .weiterVertretung)
    (.blatt .werOffen))

def bild6 : Baum Lage Blatt :=
  .fragen3 "ber" "Gehört die Meldung zum\nAufgabenbereich der Vertretung\n(auch Vorsorgevollmacht, gewählte\noder gerichtliche Erwachsenen-\nvertretung)?" Lage.bereich m7 (linkM `meldender)
    (.fragen3 "beiv" "Wohnt die Person bei oder\nmit der Vertretung?" Lage.beiVertreter m7 (linkM `meldender)
      (.blatt .vertreter) (.blatt .unterkunftgeber) (.blatt .werOffen))
    (.blatt .werOffen) (.blatt .werOffen)

def staerkeFrage : Frage Lage :=
  { id := "stark", text := "Zu welcher Unterkunft ist Ihre\nBindung stärker?", zahl := 3,
    antwort := fun i => if i = 0 then "zu dieser" else if i = 1 then "zur anderen" else "gleich oder\nunsicher",
    wert := fun l => match l.staerke with | .diese => 0 | .andere => 1 | .gleichOderUnklar => 2,
    nor := m1, url := linkM `hauptwohnsitz }

def bild7 : Baum Lage Blatt :=
  .fragen3 "mittel" "Soll diese Unterkunft der\nMittelpunkt Ihres Lebens sein?" Lage.mittelpunkt m1 (linkM `hauptwohnsitz)
    (.fragen3 "andere" "Ist auch eine andere Unterkunft\nso ein Mittelpunkt?" Lage.andererMittelpunkt m1 (linkM `hauptwohnsitz)
      (.frage staerkeFrage (drei (.blatt .hauptwohnsitz) (.blatt .anderer) (.blatt .gleichOffen)))
      (.blatt .hauptwohnsitz)
      (.blatt .mittelOffen))
    (.blatt .weiterer)
    (.blatt .mittelOffen)

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

private def strafe : String := toString (hoechststrafeCent false / 100)
private def strafeWied : String := toString (hoechststrafeCent true / 100)

def Blatt.kasten : Blatt → Kasten
  | .artOffen => k "artoffen" "Offen: Fragen Sie beim\nMeldeamt. Bis dahin binnen\ndrei Tagen nach dem\nEinzug anmelden." m1 (linkM `istWohnung)
  | .weiterAusnahmen => k "wa" "Weiter mit Bild 3\n(Ausnahmen)." m2 (linkM `meldepflicht)
  | .weiterDauer => k "wd" "Weiter mit Bild 4\n(Dauer und Entgelt)." m2 (linkM `meldepflicht)
  | .weiterHotel => k "wh" "Weiter mit Bild 2\n(Beherbergung)." m5 (linkM `langzeitgast)
  | .frei3 => k "frei3" "Nicht zu melden: höchstens\ndrei Tage. Sobald klar ist,\ndass Sie länger bleiben:\nbinnen drei Tagen anmelden." m2 (linkM `hoechstensDreiTage)
  | .gastKurz => k "gast" "Im Gästeverzeichnis\nanmelden: sofort, spätestens\n24 Stunden nach Ankunft.\nFamilie: eine Anmeldung mit\nden Namen der anderen;\nGruppen ab acht, höchstens\nzwei Wochen: Sammelliste\ndes Reiseleiters." m5 (linkM `gastAnmeldung)
  | .gastLang => k "gastlang" "Im Gästeverzeichnis\nanmelden: sofort, spätestens\n24 Stunden nach Ankunft.\nZusätzlich beim Meldeamt,\nspätestens am dritten Tag\nnach Ablauf der zwei Monate." m5 (linkM `langzeitgast)
  | .gastOffen => k "gastoffen" "Gästeverzeichnis binnen 24\nStunden. Werden es mehr als\nzwei Monate, auch zum\nMeldeamt, spätestens am\ndritten Tag danach." m5 (linkM `langzeitgastFrist)
  | .freiAmt => k "freiamt" "Nicht zu melden.\nDer Ausweis nach\ndem Amtssitz-\ngesetz hilft nur\nin Wohnungen." m2 (linkM `meldepflicht)
  | .pflicht => k "pflicht" ("Anmelden: binnen\ndrei Tagen nach dem\nEinzug beim Meldeamt,\nmit Unterschrift des\nUnterkunftgebers.\nEnde an Sa, So oder\nFeiertag: besser vorher.\nStrafe bis " ++ strafe ++ " Euro,\nwieder bis " ++ strafeWied ++ " Euro.") m3 (linkM `meldepflicht)
  | .freiSpitalHeim => k "freisp" "Nicht zu melden, solange\nSie anderswo gemeldet sind.\nSpital: nur vorübergehend." m2 (linkM `meldepflicht)
  | .freiDienst => k "freidst" "Nicht zu melden, solange\nSie anderswo gemeldet sind." m2 (linkM `meldepflicht)
  | .frei2 => k "frei2" "Nicht zu melden:\nhöchstens zwei Monate\nunentgeltlich. Sobald klar\nist, dass Sie länger bleiben:\nbinnen drei Tagen anmelden." m2 (linkM `hoechstensZweiMonate)
  | .entgeltOffen => k "entoffen" "Offen: Ob ein Beitrag\nschon Entgelt ist, ist\noffen. Vorsorglich binnen\ndrei Tagen anmelden." m2 (linkM `meldepflicht)
  | .umzug => k "umzug" "Binnen drei Tagen nach dem\nEinzug anmelden (Ende an\nSa, So, Feiertag: besser\nvorher). Gibt es schon einen\nHauptwohnsitz: gleichzeitig\ndie alte Wohnung abmelden\noder, wenn Sie sie behalten,\nummelden." m3 (linkM `umzugErfuellt)
  | .anmelden => k "anm" "Binnen drei Tagen nach dem\nEinzug anmelden: Meldezettel,\nUnterschrift des Unterkunft-\ngebers, Ausweisurkunden.\nEnde an Sa, So oder Feiertag:\nbesser vorher." m3 (linkM `anmeldung)
  | .abmeldenUmzug => k "abmu" "Mit der neuen Anmeldung\ngleichzeitig: ausgezogen,\nabmelden; alte Wohnung\nbehalten, ummelden." m3 (linkM `umzugErfuellt)
  | .abmelden => k "abm" "Abmelden: drei Tage vor bis\ndrei Tage nach dem Auszug,\nbei jedem Meldeamt. Ende an\nSa, So oder Feiertag: besser\nvorher. Wer nicht zu melden\nwar (Bild 1, 3 oder 4), muss\nsich auch nicht abmelden." m4 (linkM `abmeldungRechtzeitig)
  | .ummeldung => k "umm" "Ummelden binnen eines\nMonats ab der Änderung.\nEndet er an Sa, So oder\nFeiertag: besser vorher.\nKommt eine neue Wohnung als\nHauptwohnsitz dazu: gleich\nmit der Anmeldung." "NOR40257120" (linkM `ummeldungQualitaetRechtzeitig)
  | .wasOffen => k "wasoffen" "Offen: Fragen Sie beim\nMeldeamt. An- und Abmeldung\nhaben drei Tage, die\nUmmeldung einen Monat." m3 (linkM `umzugErfuellt)
  | .selbst => k "selbst" "Die Person selbst muss\nmelden. Der Unterkunftgeber\nunterschreibt." m7 (linkM `meldender)
  | .obsorge => k "obs" "Melden muss, wer Pflege\nund Erziehung hat." m7 (linkM `meldender)
  | .unterkunftgeber => k "ukg" "Melden muss der\nUnterkunftgeber." m7 (linkM `meldender)
  | .weiterVertretung => k "wv" "Weiter mit Bild 8\n(Vertretung)." m7 (linkM `meldender)
  | .vertreter => k "vertr" "Melden muss die Vertretung\n(auch Vorsorgebevollmächtigte,\nErwachsenenvertretung)." m7 (linkM `meldender)
  | .werOffen => k "weroffen" "Offen: Fragen Sie beim\nMeldeamt und melden Sie\nvorsorglich fristgerecht." m7 (linkM `meldender)
  | .hauptwohnsitz => k "hws" "Hauptwohnsitz." m1 (linkM `hauptwohnsitz)
  | .weiterer => k "weit" "Kein Hauptwohnsitz: als\nweiteren Wohnsitz melden,\nwenn zu melden ist." m1 (linkM `hauptwohnsitz)
  | .mittelOffen => k "miof" "Offen: Vergleichen Sie\nArbeit, Familie, Aufenthalt\nund Weg zur Arbeit. Sie\nbenennen selbst; die Gemeinde\nkann ein Verfahren\nbeantragen." m1 (linkM `hauptwohnsitz)
  | .gleichOffen => k "glof" "Offen: Es zählt die\nüberwiegende Nähe. Bei\nGleichstand sagt das Gesetz\nnichts. Die Gemeinde kann\nein Verfahren beantragen." m1 (linkM `hauptwohnsitz)
  | .anderer => k "andh" "Der andere Ort ist der\nHauptwohnsitz; diesen als\nweiteren Wohnsitz melden." m1 (linkM `hauptwohnsitz)

def diagramm1 : Diagramm := zeichnen "Bild 1: Wo und wie lange?" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Hotel, Hütte, Camping" Blatt.kasten bild1b
def diagramm3 : Diagramm := zeichnen "Bild 3: Ausnahmen: wer nicht zu melden ist" Blatt.kasten bild2
def diagramm4 : Diagramm := zeichnen "Bild 4: Ausnahmen: Dauer und Entgelt" Blatt.kasten bild2b
def diagramm5 : Diagramm := zeichnen "Bild 5: Anmelden, bis wann?" Blatt.kasten bild3
def diagramm6 : Diagramm := zeichnen "Bild 6: Abmelden und Ummelden" Blatt.kasten bild4
def diagramm7 : Diagramm := zeichnen "Bild 7: Wer muss melden?" Blatt.kasten bild5
def diagramm8 : Diagramm := zeichnen "Bild 8: Wer muss melden? Vertretung" Blatt.kasten bild6
def diagramm9 : Diagramm := zeichnen "Bild 9: Haupt- oder Nebenwohnsitz?" Blatt.kasten bild7

def alleBlaetter : List Blatt :=
  [.artOffen, .weiterAusnahmen, .weiterHotel, .weiterDauer, .frei3, .gastKurz, .gastLang, .gastOffen, .freiAmt, .pflicht, .freiSpitalHeim, .freiDienst, .frei2,
   .entgeltOffen, .umzug, .anmelden, .abmeldenUmzug, .abmelden, .ummeldung, .wasOffen, .selbst, .obsorge, .unterkunftgeber,
   .weiterVertretung, .vertreter, .werOffen, .hauptwohnsitz, .weiterer, .mittelOffen, .gleichOffen, .anderer]

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten zu einer Unterkunftnahme des Modells: Art, Dauer, Gruppe, Entgelt und andere Meldung. -/
def lageZu (a : Aufnahme) : Lage :=
  { art := match a.art with | .beherbergungsbetrieb => .betrieb | _ => .wohnung
    dreiTage := .ofBool (!hoechstensDreiTage a)
    sonder := .ofBool (a.gruppe == .staatsgast || a.gruppe == .amtssitzausweis || a.gruppe == .angehalten)
    gemeldet := .ofBool a.anderswoGemeldet
    gruppeSpital := .ofBool (a.gruppe == .pflegling || a.gruppe == .minderjaehrigImHeim)
    gruppeDienst := .ofBool (a.gruppe == .gemeinschaftsunterkunft)
    zweiMonate := .ofBool (!hoechstensZweiMonate a)
    entgelt := Wertung.nicht a.unentgeltlich }

/-- Das Ergebnis über Bild 1 und, wenn Bild 1 auf die Ausnahmen verweist, die Bilder 3 und 4. -/
def ausBildern (l : Lage) : Blatt :=
  match auswerten l bild1 with
  | .weiterAusnahmen =>
    match auswerten l bild2 with
    | .weiterDauer => auswerten l bild2b
    | b => b
  | b => b

/-- Welches Ergebnis der Bilder zu welchem Ergebnis des Modells gehört. -/
def passt (b : Blatt) : Meldepflicht → Bool
  | .pflicht => b == .pflicht
  | .keineWohnung => b == .frei3
  | .offen => b == .entgeltOffen
  | .ausgenommen .kurzaufenthalt => b == .frei3
  | .ausgenommen .staatsgast => b == .freiAmt
  | .ausgenommen .amtssitzausweis => b == .freiAmt
  | .ausgenommen .angehalten => b == .freiAmt
  | .ausgenommen .pflegling => b == .freiSpitalHeim
  | .ausgenommen .heim => b == .freiSpitalHeim
  | .ausgenommen .gemeinschaftsunterkunft => b == .freiDienst
  | .ausgenommen .unentgeltlichZweiMonate => b == .frei2

/-- **Satz:** Für jede Unterkunft in einer Wohnung oder in einem Fahrzeug oder Zelt führen die Bilder zum selben Ergebnis wie
    `meldepflicht`. Beim Beherbergungsbetrieb nennt Bild 2 stattdessen die Fristen nach § 5. -/
theorem meldepflicht_wie_modell (a : Aufnahme) (h : a.art ≠ .beherbergungsbetrieb) :
    passt (ausBildern (lageZu a)) (meldepflicht a) = true := by
  obtain ⟨art, gruppe, beginn, ende, u, anderswo⟩ := a
  simp only [lageZu, meldepflicht]
  generalize hd : hoechstensDreiTage _ = d3
  generalize hz : hoechstensZweiMonate _ = z2
  cases art <;> first | exact absurd rfl h | skip
  all_goals cases gruppe <;> cases d3 <;> cases z2 <;> cases u <;> cases anderswo <;> decide

/-- **Satz:** Die Fragen, wer meldet, führen zum Ergebnis von `meldender`. -/
theorem wer_meldet_wie_modell (b w v : Bool) :
    auswerten { wer := .erwachsen } bild5 = .selbst ∧ meldender .volljaehrig = .selbst ∧
    (auswerten { wer := .kind, beiSorge := .ofBool b } bild5 = .obsorge ↔ meldender (.minderjaehrig b) = .pflegeUndErziehung) ∧
    (auswerten { wer := .kind, beiSorge := .ofBool b } bild5 = .unterkunftgeber ↔ meldender (.minderjaehrig b) = .unterkunftgeber) ∧
    auswerten { wer := .vertreten } bild5 = .weiterVertretung ∧
    (auswerten { bereich := .ofBool w, beiVertreter := .ofBool v } bild6 = .vertreter ↔
      meldender (.entscheidungsunfaehig w v) = .gesetzlicherVertreter) ∧
    (auswerten { bereich := .ofBool w, beiVertreter := .ofBool v } bild6 = .unterkunftgeber ↔
      meldender (.entscheidungsunfaehig w v) = .unterkunftgeber) := by
  cases b <;> cases w <;> cases v <;> decide

/-- Die Antwort zur stärkeren Bindung aus den zwei Werten des Modells. -/
def staerkeZu (a b : Nat) : Staerke := if b < a then .diese else if a < b then .andere else .gleichOderUnklar

/-- **Satz:** Für zwei Orte, die beide Mittelpunkt sind, und jede Stärke der Bindung führt Bild 9 zum Ergebnis von
    `hauptwohnsitz`: stärker hier, stärker dort oder Gleichstand. -/
theorem hauptwohnsitz_wie_modell (a b : Nat) :
    auswerten { mittelpunkt := .ja, andererMittelpunkt := .ja, staerke := staerkeZu a b } bild7 =
      (match hauptwohnsitz [⟨1, true, a⟩, ⟨2, true, b⟩] with
       | .eindeutig 1 => .hauptwohnsitz
       | .eindeutig _ => .anderer
       | _ => .gleichOffen) := by
  rcases Nat.lt_trichotomy a b with h | h | h
  · have h1 : ¬b < a := by omega
    have h2 : max a b = b := by omega
    have h3 : (a == b) = false := by simp; omega
    simp [staerkeZu, h, h1, hauptwohnsitz, h2, h3]
    decide
  · subst h
    simp [staerkeZu, hauptwohnsitz]
    decide
  · have h2 : max a b = a := by omega
    have h3 : (b == a) = false := by simp; omega
    simp [staerkeZu, h, hauptwohnsitz, h2, h3]
    decide

/-- **Satz:** Ohne Mittelpunkt nennt der Baum keinen Hauptwohnsitz und mit nur einem Mittelpunkt diesen. -/
theorem hauptwohnsitz_einfach :
    (auswerten { mittelpunkt := .nein } bild7 = .weiterer ∧ hauptwohnsitz [⟨1, false, 1⟩] = .keiner) ∧
    (auswerten { mittelpunkt := .ja, andererMittelpunkt := .nein } bild7 = .hauptwohnsitz ∧
      hauptwohnsitz [⟨1, true, 1⟩] = .eindeutig 1) := by
  decide

/-- **Satz:** Die Fristen in den Kästen sind die des Modells: drei Tage für An- und Abmeldung, die Strafe 726 und 2 180 Euro. -/
theorem zahlen_wie_modell :
    anmeldung 10 13 = .rechtzeitig ∧ anmeldung 10 14 = .verspaetet ∧ abmeldungRechtzeitig 10 13 = true ∧
    abmeldungRechtzeitig 10 14 = false ∧ strafe = "726" ∧ strafeWied = "2180" := by decide

/-- **Satz:** Jedes Ergebnis steht in mindestens einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (bild1.blaetter ++ bild1b.blaetter ++ bild2.blaetter ++ bild2b.blaetter ++ bild3.blaetter ++ bild4.blaetter ++ bild5.blaetter ++ bild6.blaetter ++ bild7.blaetter).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten [bild1, bild1b, bild2, bild2b, bild3, bild4, bild5, bild6, bild7] = true := by decide +kernel

theorem wohlgeformt : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8, diagramm9].all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8, diagramm9].all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.MeldeG.DiagrammMeldepflicht

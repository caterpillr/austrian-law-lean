import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bergführergesetz: Fortbildung, Ruhen, Erlöschen, Widerruf, Anwärter, Entscheidungsfrist, Strafen, Altrechte

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 24. Dezember 2026). Dokumentnummern und Beginn der verwendeten
Fassung: §§ 17 und 19 `LVB40011829` und `LVB40011831` (13. 5. 2016), §§ 18, 20, 46, 48 `LVB40039722`, `LVB40039723`, `LVB40039738`,
`LVB40039739` (1. 3. 2020), § 44 `LVB40042310` (1. 7. 2022), § 47 `LVB40011865` (13. 5. 2016).

## Geltungsbeginn

Jede Funktion nimmt den maßgeblichen Tag und antwortet vor dem Beginn der jeweils verwendeten Fassung mit `none`.

## Wortlaut

* **§ 1 Abs 2:** nimmt unter anderem das unentgeltliche Führen im Familien- und Freundeskreis, dienstliche Tätigkeiten, Schulen, Vereine
  und leicht begehbare Wanderwege aus (nicht wörtlich zitiert).
* **§ 17 Abs 1:** „Jeder Bergführer, Canyoning-Führer bzw. Sportkletterlehrer ist verpflichtet, alle drei Jahre an einem Fortbildungskurs
  teilzunehmen. Ist die Teilnahme am Fortbildungskurs aus gesundheitlichen, beruflichen oder sonstigen wichtigen Gründen nicht möglich,
  kann der Bergführerverband die Verpflichtung um ein Jahr aufschieben.“
* **§ 18 Abs 2 lit b:** „der Bergführer, der Canyoning-Führer oder der Sportkletterlehrer wegen einer mit mehr als einjähriger
  Freiheitsstrafe bedrohten Handlung, die in unmittelbarem Zusammenhang mit der Berufsausübung getätigt wurde, von einem ordentlichen
  Gericht verurteilt worden ist und diese Verurteilung weder getilgt worden ist noch der beschränkten Auskunft nach dem Tilgungsgesetz
  1972 oder vergleichbaren Vorschriften eines anderen Staates unterliegt, oder“
* **§ 18 Abs 3:** „Die Konzession erlischt, wenn nach Eintritt ihres Ruhens (§ 19) mehr als zehn Jahre verstrichen sind.“
* **§ 19 Satz 1:** „Wenn ein Bergführer, ein Canyoning-Führer bzw. ein Sportkletterlehrer den vorgeschriebenen Fortbildungskurs nicht
  besucht hat, ruht seine Konzession bis zum späteren Besuch eines solchen Kurses.“
* **§ 20 Abs 1 lit b:** „das 17. Lebensjahr vollendet haben“
* **§ 20 Abs 4 Satz 1:** „Die Anerkennung des Bergführeranwärters, des Canyoning-Führeranwärters sowie des Sportkletterlehreranwärters
  ist auf drei Jahre befristet.“
* **§ 46 Abs 2:** „Übertretungen gemäß Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 5.000 Euro zu bestrafen.“
* **§ 46 Abs 3:** „Der Versuch ist strafbar.“
* **§ 47 Abs 2:** „Die nach der Bergführerordnung zugelassenen Winterbergführer gelten als konzessionierte Bergführer (§ 3) mit der
  Einschränkung, dass sie den Bergführerberuf nur in den Monaten November bis Mai ausüben dürfen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

LVwG Vorarlberg 27. 1. 2025, LVwG-1-1062/2024-R22, Entscheidung des Landesverwaltungsgerichts (zwei Rechtssätze):

* ECLI:AT:LVWGVO:2025:LVwG.1.1062.2024.R22 zu § 46 Abs 1 lit a: »Allein das Anwerben von Personen stellt nach dem Vorarlberger Bergführergesetz keine Verwaltungsübertretung dar.« Modelliert in `tatbestandFuehren`.
* ECLI:AT:LVWGVO:2025:LVwG.1.1062.2024.R22 zu § 46 Abs 1 lit c und § 3 Abs 3: »Personen, die außerhalb des Landes als Bergführer anerkannt sind, ist es nicht verwehrt, auch in Vorarlberg auf die ihnen erteilte Berechtigung hinzuweisen.« Modelliert in `tatbestandAusgeben` (**Lesart**: der Hinweis auf die auswärtige Berechtigung ist der ganze Vorwurf; wer sich darüber hinaus als
  in Vorarlberg konzessioniert ausgibt, fällt nicht darunter; § 3 Abs 2 letzter Satz erlaubt auswärts Befugten die dort zulässige Bezeichnung). Die Entscheidung stützt sich dafür auf die Materialien (18. Beilage 1982); diese sind nicht selbst gelesen.

Suche im RIS am 24. 12. 2026 (Suchwort ‚Bergführergesetz‘, Justiz, Vwgh, Lvwg, Vfgh, Rechtssätze): zu diesem Gesetz nur die beiden
Rechtssätze oben; zu §§ 17 bis 20, 44 und 47, 48 nichts.

## Befunde

* **Ruhen und Erlöschen:** Die Konzession ruht schon beim versäumten Kurs (§ 19); sie erlischt erst, wenn seit Eintritt des Ruhens mehr
  als zehn Jahre verstrichen sind (`vbg_erlischt_grenze`). Am zehnten Jahrestag besteht sie noch.
* **Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt):** „alle drei Jahre“ kann taggenau oder nach Kalenderjahren
  gezählt werden; `kursRechtzeitig` sagt `ja` bis zum dritten (mit Aufschub vierten) Jahrestag, `nein` erst nach dem Ende des folgenden
  Kalenderjahres, dazwischen `offen`. Ob am letzten Tag der drei Jahre die Anerkennung als Anwärter noch gilt, sagt § 20 Abs 4 nicht:
  am dritten Jahrestag ist das Ergebnis `offen`.

## Nicht modelliert

* § 2 Abs 1 lit a und c (Umfang der Berechtigung des Bergführers und des Sportkletterlehrers): `berechtigt` ist eine Eingabe.
* §§ 12 bis 16 und 25 stehen in `VbgBergfG.Fuehrerpflichten`, §§ 21 und 34 in `VbgBergfG.Ausflugsverkehr`, §§ 8, 11 und 24 in
  `VbgBergfG.Anerkennung`, §§ 22, 23 und 26 in `VbgBergfG.Wanderfuehrer`, §§ 27 bis 33 in `VbgBergfG.Schulen` und
  `VbgBergfG.SchulBetrieb`, §§ 36 bis 42 in `VbgBergfG.Verband`; § 35 ist nicht modelliert.
* § 46 Abs 1 lit d bis h, k, l und n stehen in `VbgBergfG.Strafen`; lit b, i, j, m, o und p sind nicht gerechnet. Abs 4 ist als
  `auslandstatStrafbar` modelliert.
* § 47 Abs 3 und 6 (Canyoning-Abschlussprüfung vor 2002, Abzeichen); Abs 4 steht in `VbgBergfG.Wanderfuehrer`.
* § 48 Abs 2 (Abs 3 steht in `VbgBergfG.Schulen`); § 45 steht in `VbgBergfG.Strafen`.
* Verfolgungsverjährung (§ 31 VStG) und das Günstigkeitsprinzip (§ 1 Abs 2 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18, 19, 20, 44, 46, 47, 48 Vorarlberger Bergführergesetz | `vbg_erlischt_grenze`, `winterbergfuehrer_monate`, `vbg_strafe_hoechstens`

namespace AustrianLawLean.VbgBergfG.Befugnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- `some antwort` ab dem Beginn der verwendeten Fassung, sonst `none`. -/
def ab {α : Type} (beginn tag : Datum) (antwort : α) : Option α :=
  if Datum.le beginn tag then some antwort else none

/-- Beginn der verwendeten Fassung von §§ 17, 19 und 47. -/
def geltungsbeginn2016 : Datum := ⟨2016, 5, 13⟩
/-- Beginn der verwendeten Fassung von §§ 18, 20, 46 und 48. -/
def geltungsbeginn2020 : Datum := ⟨2020, 3, 1⟩
/-- Beginn der verwendeten Fassung von § 44. -/
def geltungsbeginn2022 : Datum := ⟨2022, 7, 1⟩

/-! ## Fortbildung und Ruhen (§§ 17, 19) -/

/-- § 17 Abs 1: War der Kurs am Tag `naechster` rechtzeitig? `aufgeschoben`: der Bergführerverband hat um ein Jahr aufgeschoben. -/
def kursRechtzeitig (letzter naechster : Datum) (aufgeschoben : Bool) : Option Wertung :=
  let jahre := if aufgeschoben then 4 else 3
  if Datum.lt naechster letzter then none else
  ab geltungsbeginn2016 naechster <|
    if Datum.le naechster (letzter.plusJahre jahre) then .ja
    else if letzter.jahr + jahre < naechster.jahr then .nein
    else .offen

/-- Die drei Jahre und der Aufschub, beide Seiten. -/
theorem vbg_kurs_grenzen :
    kursRechtzeitig ⟨2023, 6, 1⟩ ⟨2026, 6, 1⟩ false = some .ja ∧
    kursRechtzeitig ⟨2023, 6, 1⟩ ⟨2026, 6, 2⟩ false = some .offen ∧
    kursRechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 1, 1⟩ false = some .nein ∧
    kursRechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 6, 1⟩ true = some .ja ∧
    kursRechtzeitig ⟨2023, 6, 1⟩ ⟨2028, 1, 1⟩ true = some .nein ∧
    kursRechtzeitig ⟨2012, 6, 1⟩ ⟨2016, 5, 12⟩ false = none := by decide

/-- § 19: Die Konzession ruht, solange der versäumte Kurs nicht nachgeholt ist. -/
def ruht (tag : Datum) (kursVersaeumt nachgeholt : Bool) : Option Bool :=
  ab geltungsbeginn2016 tag (kursVersaeumt && !nachgeholt)

/-- Vier Fälle zum Ruhen. -/
theorem vbg_ruht_beispiele :
    ruht ⟨2026, 1, 1⟩ true false = some true ∧
    ruht ⟨2026, 1, 1⟩ true true = some false ∧
    ruht ⟨2026, 1, 1⟩ false false = some false ∧
    ruht ⟨2016, 5, 12⟩ true false = none := by decide

/-! ## Ende der Konzession (§ 18) -/

/-- § 18 Abs 3: Ist die Konzession durch das Ruhen erloschen? Ja, wenn seit Eintritt des Ruhens mehr als zehn Jahre verstrichen sind.
`ruhtSeit` ist der Beginn eines noch andauernden Ruhens (**Lesart**: am zehnten Jahrestag sind nicht „mehr als zehn Jahre“ verstrichen).
`none`, wenn `tag` vor `ruhtSeit` liegt. -/
def erloschen (ruhtSeit tag : Datum) : Option Bool :=
  if Datum.lt tag ruhtSeit then none else
  ab geltungsbeginn2020 tag (Datum.lt (ruhtSeit.plusJahre 10) tag)

/-- Am zehnten Jahrestag sind nicht „mehr als zehn Jahre“ verstrichen. -/
theorem vbg_erlischt_grenze :
    erloschen ⟨2015, 7, 1⟩ ⟨2025, 7, 1⟩ = some false ∧
    erloschen ⟨2015, 7, 1⟩ ⟨2025, 7, 2⟩ = some true ∧
    erloschen ⟨2015, 7, 1⟩ ⟨2020, 2, 29⟩ = none := by decide

/-- Umstände für den Widerruf nach § 18 Abs 2. -/
structure Widerrufslage where
  /-- Tag der Entscheidung. -/
  tag : Datum
  /-- lit a: eine Voraussetzung des § 4 Abs 1 ist weggefallen. -/
  voraussetzungWeggefallen : Wertung
  /-- lit b: Verurteilung wegen einer mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung in unmittelbarem Zusammenhang mit der
      Berufsausübung. -/
  verurteiltImZusammenhang : Bool
  /-- lit b: die Verurteilung ist getilgt oder unterliegt der beschränkten Auskunft. -/
  getilgtOderBeschraenkt : Bool
  /-- lit c: wiederholt grober Verstoß gegen das Gesetz. -/
  wiederholtGrob : Wertung

/-- § 18 Abs 2: Hat die Landesregierung die Konzession zu widerrufen? -/
def widerruf (l : Widerrufslage) : Option Wertung :=
  ab geltungsbeginn2020 l.tag <|
    if l.verurteiltImZusammenhang && !l.getilgtOderBeschraenkt then .ja
    else l.voraussetzungWeggefallen.oder l.wiederholtGrob

/-- Eine Lage ohne Widerrufsgrund. -/
def beispielLage : Widerrufslage :=
  { tag := ⟨2026, 1, 1⟩, voraussetzungWeggefallen := .nein, verurteiltImZusammenhang := false, getilgtOderBeschraenkt := false,
    wiederholtGrob := .nein }

/-- Die Ausgänge des Widerrufs. -/
theorem vbg_widerruf_beispiele :
    widerruf beispielLage = some .nein ∧
    widerruf { beispielLage with verurteiltImZusammenhang := true } = some .ja ∧
    widerruf { beispielLage with verurteiltImZusammenhang := true, getilgtOderBeschraenkt := true } = some .nein ∧
    widerruf { beispielLage with wiederholtGrob := .offen } = some .offen ∧
    widerruf { beispielLage with voraussetzungWeggefallen := .ja } = some .ja ∧
    widerruf { beispielLage with tag := ⟨2020, 2, 29⟩ } = none := by decide

/-! ## Anwärter (§ 20) -/

/-- Antrag auf Anerkennung als Anwärter (§ 20 Abs 1). -/
structure Anwaerterantrag where
  /-- Tag der Entscheidung. -/
  tag : Datum
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- lit a: österreichische Staatsbürgerschaft oder Gleichstellung. -/
  staatsbuergerschaft : Bool
  /-- lit c: verlässlich (§ 4 Abs 3 bis 7). -/
  verlaesslich : Wertung
  /-- lit c: körperlich und geistig geeignet. -/
  geeignet : Bool
  /-- lit c: Teile einer Ausbildung erfolgreich besucht, nach § 9 oder nach § 20 Abs 2 und 3 anerkannt. -/
  ausbildungsteile : Bool

/-- § 20 Abs 1: `ja` nur bei allen Voraussetzungen, Vollendung des 17. Lebensjahres inbegriffen (**Lesart**: am Jahrestag). -/
def anwaerter (a : Anwaerterantrag) : Option Wertung :=
  ab geltungsbeginn2020 a.tag <|
    if !a.staatsbuergerschaft || !Datum.le (a.geburt.plusJahre 17) a.tag || !a.geeignet || !a.ausbildungsteile then .nein
    else a.verlaesslich

/-- Ein vollständiger Antrag. -/
def beispielAnwaerter : Anwaerterantrag :=
  { tag := ⟨2026, 8, 1⟩, geburt := ⟨2009, 8, 1⟩, staatsbuergerschaft := true, verlaesslich := .ja, geeignet := true,
    ausbildungsteile := true }

/-- Altersgrenze 17, beide Seiten; ein fehlendes Merkmal schlägt die offene Verlässlichkeit. -/
theorem anwaerter_grenzen :
    anwaerter beispielAnwaerter = some .ja ∧
    anwaerter { beispielAnwaerter with geburt := ⟨2009, 8, 2⟩ } = some .nein ∧
    anwaerter { beispielAnwaerter with verlaesslich := .offen } = some .offen ∧
    anwaerter { beispielAnwaerter with verlaesslich := .offen, geeignet := false } = some .nein ∧
    anwaerter { beispielAnwaerter with staatsbuergerschaft := false } = some .nein ∧
    anwaerter { beispielAnwaerter with ausbildungsteile := false } = some .nein := by decide

/-- § 20 Abs 4 und 5: Gilt die Anerkennung am Tag `tag` noch? Drei Jahre ab der Anerkennung; am dritten Jahrestag `offen`. `widerrufen`: der
    Bergführerverband hat sie bis zum Tag `tag` widerrufen (Abs 5 mit § 18 sinngemäß; ob er das durfte, prüft das Modell nicht). -/
def anerkennungGilt (anerkannt tag : Datum) (widerrufen : Bool) : Option Wertung :=
  ab geltungsbeginn2020 tag <|
    if widerrufen then .nein
    else if Datum.lt tag anerkannt then .nein
    else if Datum.lt tag (anerkannt.plusJahre 3) then .ja
    else if tag = anerkannt.plusJahre 3 then .offen
    else .nein

/-- Die Befristung, beide Seiten. -/
theorem vbg_anerkennung_grenzen :
    anerkennungGilt ⟨2023, 9, 15⟩ ⟨2026, 9, 14⟩ false = some .ja ∧
    anerkennungGilt ⟨2023, 9, 15⟩ ⟨2026, 9, 15⟩ false = some .offen ∧
    anerkennungGilt ⟨2023, 9, 15⟩ ⟨2026, 9, 16⟩ false = some .nein ∧
    anerkennungGilt ⟨2023, 9, 15⟩ ⟨2023, 9, 14⟩ false = some .nein ∧
    anerkennungGilt ⟨2023, 9, 15⟩ ⟨2024, 1, 1⟩ true = some .nein ∧
    anerkennungGilt ⟨2023, 9, 15⟩ ⟨2023, 9, 15⟩ false = some .ja ∧
    anerkennungGilt ⟨2020, 3, 1⟩ ⟨2021, 1, 1⟩ false = some .ja := by decide

/-! ## Entscheidungsfrist (§ 44 Abs 2) -/

/-- Die Verfahrensart. § 44 Abs 2 gilt nur für die dort genannten Verfahren. -/
inductive Verfahren where
  /-- § 4: Konzession. -/
  | konzession
  /-- § 10: Anerkennung von Prüfungen und Ausbildungen. -/
  | pruefungsanerkennung
  /-- § 11: Anerkennung von Ausbildungsnachweisen nach dem Unionsrecht. -/
  | unionsnachweis
  /-- § 20: Anwärter (Bescheinigung). -/
  | anwaerterbescheinigung
  /-- § 23: Wanderführer (Bescheinigung). -/
  | wanderfuehrer
  /-- § 24: Wanderführerausbildung. -/
  | wanderfuehrerausbildung
  /-- § 27: Bewilligung einer Schule. -/
  | schulbewilligung
  /-- Ein in § 44 Abs 2 nicht genanntes Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Ist der Bescheid oder die Bescheinigung in der Frist ergangen? Vier Monate „nach Antragstellung und Vorlage der
    erforderlichen Unterlagen“: die Frist läuft ab dem späteren der beiden Tage. Ob das Ende an einem freien Tag rückt, ist offen. `ja` heißt nur,
    dass die Höchstfrist eingehalten ist, nicht dass „ohne unnötigen Aufschub“ entschieden wurde. `none` für Verfahren, die Abs 2 nicht nennt. -/
def behoerdeRechtzeitig (v : Verfahren) (antrag unterlagen erledigt : Datum) : Option Wertung :=
  let beginn := if Datum.le antrag unterlagen then unterlagen else antrag
  if v = .sonstiges || Datum.lt erledigt antrag then none else
  ab geltungsbeginn2022 erledigt (rechtzeitigMitOderOhneVerschiebung (beginn.plusMonate 4) erledigt)

/-- Die spätere Vorlage der Unterlagen verschiebt den Beginn; ein freies Fristende (Samstag, 9. 5. 2026) ergibt am Montag `offen`. Für ein nicht
    genanntes Verfahren gibt es keine Antwort. -/
theorem frist44_beispiele :
    behoerdeRechtzeitig .konzession ⟨2026, 1, 9⟩ ⟨2026, 1, 9⟩ ⟨2026, 5, 9⟩ = some .ja ∧
    behoerdeRechtzeitig .konzession ⟨2026, 1, 9⟩ ⟨2026, 1, 9⟩ ⟨2026, 5, 11⟩ = some .offen ∧
    behoerdeRechtzeitig .konzession ⟨2026, 1, 9⟩ ⟨2026, 1, 9⟩ ⟨2026, 5, 12⟩ = some .nein ∧
    behoerdeRechtzeitig .anwaerterbescheinigung ⟨2026, 1, 9⟩ ⟨2026, 2, 9⟩ ⟨2026, 6, 9⟩ = some .ja ∧
    behoerdeRechtzeitig .sonstiges ⟨2026, 1, 9⟩ ⟨2026, 1, 9⟩ ⟨2026, 5, 9⟩ = none ∧
    behoerdeRechtzeitig .konzession ⟨2026, 1, 9⟩ ⟨2026, 1, 9⟩ ⟨2026, 1, 9⟩ = some .ja ∧
    behoerdeRechtzeitig .konzession ⟨2022, 1, 10⟩ ⟨2022, 1, 10⟩ ⟨2022, 6, 30⟩ = none := by decide +kernel

/-! ## Strafen (§ 46) -/

/-- § 46 Abs 2: höchste Geldstrafe in Cent, auch für den Versuch (Abs 3). -/
def strafrahmen (tattag : Datum) : Option Nat :=
  ab geltungsbeginn2020 tattag 500000

/-- Kein Rahmen übersteigt 5 000 Euro. -/
theorem vbg_strafe_hoechstens (t : Datum) (b : Nat) (h : strafrahmen t = some b) : b ≤ 500000 := by
  unfold strafrahmen ab at h
  split at h
  · injection h with h; omega
  · cases h

example : (500000 : Nat) ≤ 500000 := vbg_strafe_hoechstens ⟨2026, 1, 1⟩ _ (by decide)

/-- Handlung, die unter § 46 Abs 1 lit a fallen kann. -/
inductive Handlung where
  /-- Als Führer oder Begleiter tatsächlich tätig gewesen. -/
  | gefuehrt
  /-- Versucht, als Führer oder Begleiter tätig zu werden (Abs 3). -/
  | versucht
  /-- Bloß Kunden angeworben. -/
  | angeworben
  deriving DecidableEq, Repr

/-- § 46 Abs 1 lit a mit Abs 3 und LVwG-1-1062/2024: `ja` heißt Übertretung (oder strafbarer Versuch). Bloßes Anwerben erfüllt lit a
    nicht (Landesverwaltungsgericht); ob es einen Versuch bildet, sagt die Entscheidung nicht ausdrücklich, das Modell folgt ihr mit `nein`
    (**Lesart**). `ausgenommen`: ob die Tätigkeit nach § 1 Abs 2 nicht unter das Gesetz fällt. `berechtigt` umfasst jede Berechtigung nach
    diesem Gesetz, auch die im Ausflugsverkehr (§ 21) und die der Anwärter (§ 20). -/
def tatbestandFuehren (tattag : Datum) (h : Handlung) (berechtigt : Bool) (ausgenommen : Wertung) : Option Wertung :=
  ab geltungsbeginn2020 tattag <|
    if berechtigt then .nein
    else match h with
      | .angeworben => .nein
      | .gefuehrt | .versucht =>
        match ausgenommen with
        | .ja => .nein
        | .nein => .ja
        | .offen => .offen

/-- Die Fälle zu lit a. -/
theorem vbg_fuehren_beispiele :
    tatbestandFuehren ⟨2024, 2, 5⟩ .gefuehrt false .nein = some .ja ∧
    tatbestandFuehren ⟨2024, 2, 5⟩ .versucht false .nein = some .ja ∧
    tatbestandFuehren ⟨2024, 2, 5⟩ .gefuehrt false .ja = some .nein ∧
    tatbestandFuehren ⟨2024, 2, 5⟩ .gefuehrt false .offen = some .offen ∧
    tatbestandFuehren ⟨2024, 2, 5⟩ .angeworben false .offen = some .nein ∧
    tatbestandFuehren ⟨2024, 2, 5⟩ .gefuehrt true .nein = some .nein ∧
    tatbestandFuehren ⟨2020, 2, 29⟩ .gefuehrt false .nein = none := by decide

/-- § 46 Abs 1 lit c mit § 3: Sich als Bergführer ausgeben. Wer außerhalb des Landes als Bergführer anerkannt ist und auf diese
    Berechtigung hinweist, begeht die Übertretung nicht (LVwG-1-1062/2024). -/
def tatbestandAusgeben (tattag : Datum) (konzessioniert anderswoAnerkanntUndHingewiesen gibtSichAus : Bool) : Option Bool :=
  ab geltungsbeginn2020 tattag (gibtSichAus && !konzessioniert && !anderswoAnerkanntUndHingewiesen)

/-- Der Fall des LVwG: anerkannt außerhalb, Hinweis darauf. -/
theorem ausgeben_beispiele :
    tatbestandAusgeben ⟨2024, 2, 5⟩ false true true = some false ∧
    tatbestandAusgeben ⟨2024, 2, 5⟩ false false true = some true ∧
    tatbestandAusgeben ⟨2024, 2, 5⟩ true false true = some false := by decide

/-- § 46 Abs 4: Eine außerhalb Vorarlbergs begangene Übertretung wird gleich bestraft, wenn der Erfolg in Vorarlberg eingetreten ist. -/
def auslandstatStrafbar (tattag : Datum) (begangenInVorarlberg erfolgInVorarlberg : Bool) : Option Bool :=
  ab geltungsbeginn2020 tattag (begangenInVorarlberg || erfolgInVorarlberg)

/-- Die drei Fälle. -/
theorem auslandstat_beispiele :
    auslandstatStrafbar ⟨2026, 1, 1⟩ false true = some true ∧
    auslandstatStrafbar ⟨2026, 1, 1⟩ false false = some false ∧
    auslandstatStrafbar ⟨2026, 1, 1⟩ true false = some true := by decide

/-! ## Altrechte (§§ 47, 48) -/

/-- § 47 Abs 2 (nur reine Winterbergführer, § 47 Abs 1; Ruhen und Widerruf sind nicht geprüft): Darf ein nach der Bergführerordnung zugelassener Winterbergführer im Monat von `tag` den Beruf ausüben? -/
def winterbergfuehrerDarf (tag : Datum) : Option Bool :=
  ab geltungsbeginn2016 tag (11 ≤ tag.monat || tag.monat ≤ 5)

/-- November bis Mai, beide Grenzen. -/
theorem winterbergfuehrer_monate :
    winterbergfuehrerDarf ⟨2026, 10, 31⟩ = some false ∧
    winterbergfuehrerDarf ⟨2026, 11, 1⟩ = some true ∧
    winterbergfuehrerDarf ⟨2026, 5, 31⟩ = some true ∧
    winterbergfuehrerDarf ⟨2026, 6, 1⟩ = some false := by decide

/-- § 47 Abs 5: Sportlehrer, die vor LGBl.Nr. 59/2016 aufgrund einer Anzeige beim Sportklettern tätig waren, durften die Tätigkeit eines
    Sportkletterlehrers „bis zum 31. Dezember 2018“ weiter ausüben. -/
def altSportkletterlehrer (tag : Datum) (vorherTaetig : Bool) : Option Bool :=
  ab geltungsbeginn2016 tag (vorherTaetig && Datum.le tag ⟨2018, 12, 31⟩)

/-- Das Ende 2018, beide Seiten. -/
theorem sportkletterlehrer_grenze :
    altSportkletterlehrer ⟨2018, 12, 31⟩ true = some true ∧
    altSportkletterlehrer ⟨2019, 1, 1⟩ true = some false ∧
    altSportkletterlehrer ⟨2018, 1, 1⟩ false = some false := by decide

/-- § 48 Abs 4: Gilt am Tag der Entscheidung die Erleichterung für eine Schule für Sportklettern (zwei Jahre Berufsausübung genügen)?
    Fünf Jahre ab dem Inkrafttreten am 1. März 2020; der letzte Tag der fünf Jahre ist der 28. Februar 2025, der 1. März 2025 `offen`. `tag` ist der Tag der Entscheidung (**Lesart**). -/
def erleichterungKletterschule (tag : Datum) (zweiJahreSportkletterlehrer : Bool) : Option Wertung :=
  ab geltungsbeginn2020 tag <|
    if !zweiJahreSportkletterlehrer then .nein
    else if Datum.le tag ⟨2025, 2, 28⟩ then .ja
    else if tag = ⟨2025, 3, 1⟩ then .offen
    else .nein

/-- Die fünf Jahre, beide Seiten. -/
theorem erleichterung_grenzen :
    erleichterungKletterschule ⟨2025, 2, 28⟩ true = some .ja ∧
    erleichterungKletterschule ⟨2025, 3, 1⟩ true = some .offen ∧
    erleichterungKletterschule ⟨2025, 3, 2⟩ true = some .nein ∧
    erleichterungKletterschule ⟨2021, 1, 1⟩ false = some .nein := by decide

end AustrianLawLean.VbgBergfG.Befugnis

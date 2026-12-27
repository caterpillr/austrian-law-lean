import AustrianLawLean.ARG.Wochenruhe
import AustrianLawLean.ARG.SonntagsarbeitGruende10

/-!
# Schichtarbeit, Ersatzruhe, Rufbereitschaft und religiöse Pflichten (§§ 3 Abs 3, 5 bis 9 ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 3 (`NOR40090346`),
§ 5 (`NOR40243256`), § 6 (`NOR12099993`), § 6a (`NOR12113677`), § 7 (`NOR40213419`), § 8 (`NOR12099996`), § 9 (`NOR40243257`). Das Modul
ergänzt `ARG.Wochenruhe` (§§ 3, 4, 6) und `ARG.Feiertage` (§§ 7, 9) und ändert an ihnen nichts.

Zitate:
* **§ 3 Abs 3 ARG:** „In Betrieben mit einer werktags durchlaufenden mehrschichtigen Arbeitsweise hat die Wochenendruhe spätestens mit Ende der Nachtschicht zum Sonntag zu beginnen und darf frühestens mit Beginn der Nachtschicht zum Montag enden.“
* **§ 5 ARG:**
  * § 5 Abs 1: „Zur Ermöglichung der Schichtarbeit kann im Schichtplan die wöchentliche Ruhezeit abweichend von den §§ 3 und 4 geregelt werden.“
  * § 5 Abs 2 Satz 1: „Das Ausmaß der wöchentlichen Ruhezeit kann in den Fällen des Abs. 1 bis auf 24 Stunden gekürzt werden.“
  * § 5 Abs 2 Satz 2: „In einem Durchrechnungszeitraum von vier Wochen muß dem Arbeitnehmer jedoch eine durchschnittliche wöchentliche Ruhezeit von 36 Stunden gesichert sein.“
  * § 5 Abs 2 Satz 3: „Zur Berechnung dürfen nur mindestens 24stündige Ruhezeiten herangezogen werden.“
  * § 5 Abs 3 Satz 1: „Die Bundesministerin bzw. der Bundesminister für Arbeit kann auf Antrag des Arbeitgebers nach Anhörung der gesetzlichen Interessenvertretungen der Arbeitgeber und Arbeitnehmer abweichend von Abs. 2 Schichtpläne zulassen.“
  * § 5 Abs 3 Satz 2: „Sie können die wöchentliche Ruhezeit von mindestens 24 Stunden unterschreiten oder den vierwöchigen Durchrechnungszeitraum überschreiten, wenn dies aus wichtigen Gründen erforderlich und mit den Interessen der Arbeitnehmer vereinbar ist.“
  * § 5 Abs 3 Satz 3: „Solche Schichtpläne können befristet werden.“
  * § 5 Abs 4: „Die Bundesministerin bzw. der Bundesminister für Arbeit hat Ausnahmen gemäß Abs. 3 von Amts wegen oder auf Antrag einer der gesetzlichen Interessenvertretungen der Arbeitgeber oder Arbeitnehmer, des Arbeitgebers oder von Organen der Arbeitnehmerschaft des Betriebes abzuändern oder zu widerrufen, wenn die Voraussetzungen des Abs. 3 nicht mehr vorliegen.“
  * § 5 Abs 5 Satz 1: „Für Arbeitnehmer, die auf im öffentlichen Interesse betriebenen Großbaustellen oder auf Baustellen der Wildbach- und Lawinenverbauung in Gebirgsregionen beschäftigt sind, kann durch Kollektivvertrag die wöchentliche Ruhezeit abweichend von den §§ 3 und 4 geregelt werden.“
  * § 5 Abs 5 Satz 2: „Die wöchentliche Ruhezeit kann für einzelne Wochen gekürzt werden oder zur Gänze entfallen, wenn in einem vierwöchigen Durchrechnungszeitraum eine durchschnittliche wöchentliche Ruhezeit von 36 Stunden gesichert ist. Abs. 2 dritter Satz gilt sinngemäß.“
  * § 5 Abs 5 Satz 3 (im RIS mit ‚(6)‘ am Satzanfang): „(6) Für Arbeitnehmer, die bei der Herstellung oder beim Vertrieb von Tageszeitungen und Montagfrühblättern beschäftigt sind, kann durch Kollektivvertrag die wöchentliche Ruhezeit abweichend von den §§ 3 und 4 geregelt werden.“
  * § 5 Abs 5 Satz 4: „Die wöchentliche Ruhezeit kann bis auf 24 Stunden gekürzt werden, wenn in einem vierwöchigen Durchrechnungszeitraum eine durchschnittliche wöchentliche Ruhezeit von 36 Stunden gesichert ist. Abs. 2 dritter Satz gilt sinngemäß.“
* **§ 6 ARG:**
  * § 6 Abs 2: „Während der Ersatzruhe nach Abs. 1 dürfen Arbeitnehmer nur im Rahmen der §§ 11 oder 14 beschäftigt werden.“
  * § 6 Abs 4 Satz 1: „Während der Ersatzruhe nach Abs. 3 dürfen Arbeitnehmer nur zur Abwendung einer unmittelbaren Gefahr für die Sicherheit des Lebens oder für die Gesundheit von Menschen oder bei Notstand beschäftigt werden.“
  * § 6 Abs 4 Satz 2: „Hiefür gebührt keine weitere Ersatzruhe.“
  * § 6 Abs 5: „Die Ersatzruhe hat unmittelbar vor dem Beginn der folgenden wöchentlichen Ruhezeit zu liegen, soweit vor Antritt der Arbeit, für die Ersatzruhe gebührt, nicht anderes vereinbart wurde.“
* **§ 6a ARG:** „Rufbereitschaft außerhalb der Arbeitszeit darf nur während zwei wöchentlicher Ruhezeiten pro Monat vereinbart werden.“
* **§ 7 ARG:**
  * § 7 Abs 4: „Feiertage dürfen auf die wöchentliche Ruhezeit nur angerechnet werden, soweit sie in die Zeit der wöchentlichen Ruhezeit fallen.“
  * § 7 Abs 5: „In Betrieben mit einer werktags durchlaufenden mehrschichtigen Arbeitsweise hat die Feiertagsruhe spätestens mit Ende der Nachtschicht zum Feiertag zu beginnen und darf frühestens mit Beginn der Nachtschicht zum nächsten Werktag enden.“
* **§ 8 ARG:**
  * § 8 Abs 1: „Der Arbeitnehmer, der während der Wochenend- oder Feiertagsruhe beschäftigt wird, hat auf Verlangen Anspruch auf die zur Erfüllung seiner religiösen Pflichten notwendige Freizeit, wenn diese Pflichten nicht außerhalb der Arbeitszeit erfüllt werden können und die Freistellung von der Arbeit mit den Erfordernissen des Betriebes vereinbar ist.“
  * § 8 Abs 2: „Der Arbeitnehmer hat diesen Anspruch bei Vereinbarung der Wochenend- oder Feiertagsarbeit, spätestens jedoch zwei Tage vorher, bei späterer Vereinbarung sofort, dem Arbeitgeber gegenüber geltend zu machen.“
* **§ 9 ARG:**
  * § 9 Abs 1: „Der Arbeitnehmer behält für die infolge eines Feiertages oder der Ersatzruhe (§ 6) ausgefallene Arbeit seinen Anspruch auf Entgelt.“
  * § 9 Abs 3 Satz 2: „Hat der Arbeitnehmer nach Antritt des Arbeitsverhältnisses noch keine 13 Wochen voll gearbeitet, so ist das Entgelt nach dem Durchschnitt der seit Antritt des Arbeitsverhältnisses voll gearbeiteten Zeiten zu berechnen.“
  * § 9 Abs 4 Satz 1: „Durch Kollektivvertrag im Sinne des § 18 Abs. 4 Arbeitsverfassungsgesetz (ArbVG), BGBl. Nr. 22/1974, kann geregelt werden, welche Leistungen des Arbeitgebers als Entgelt anzusehen sind.“
  * § 9 Abs 4 Satz 2: „Die Berechnungsart für die Ermittlung der Höhe des Entgelts kann durch Kollektivvertrag abweichend von Abs. 2 und 3 geregelt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG §5‘, ‚§6a‘: je 0 Treffer; VwGH, Norm ‚ARG §6a‘: 0 Treffer; Volltext ‚§ 6a ARG
Rufbereitschaft‘ (Justiz): 3 Entscheidungen. VwGH, Norm ‚ARG §8‘: gelesen 2006/08/0228. Zu den §§ 6, 7 und 9 siehe die Module
`ARG.Wochenruhe` und `ARG.Feiertage`.

* OGH 23. Oktober 2023, 1 Ob 82/23z (`ECLI:AT:OGH0002:2023:0010OB00082.23Z.1023.000`, Rn 58, zu einem Landesbedienstetenrecht): Der OGH gibt unter
  Berufung auf Literatur zu § 6a ARG wieder: »Reine Rufbereitschaft ohne Arbeitseinsatz begründet allerdings keinen Ersatzruheanspruch«.
* VwGH 15. Mai 2009, 2006/08/0228 (`ECLI:AT:VWGH:2009:2006080228.X01`, zum AlVG): § 8 regelt die Kollision von Sonntagsarbeit und religiösen
  Pflichten (nicht wörtlich zitiert).

## Spannungen

**Wortlautfragen.**
* § 3 Abs 3 und § 7 Abs 5 (durchlaufende Schichtbetriebe) nennen Beginn und Ende, aber keine Dauer. Das Modell verlangt daneben die 36 Stunden
  des § 3 Abs 1 und die 24 Stunden des § 7 Abs 1. Ob der ganze Sonntag erfasst sein muss, sagt Abs 3 nicht; das Modell verlangt es dort nicht.
* § 5 Abs 5 und Abs 6 stehen im RIS in einem Absatz; der Satz über Tageszeitungen beginnt mit ‚(6)‘. Das Modell liest ihn als eigenen Absatz.
* § 8 Abs 2: ‚bei Vereinbarung …, spätestens jedoch zwei Tage vorher‘. Das Modell liest: jederzeit bis zwei Tage vor der Arbeit; wird erst später
  vereinbart, sofort, also noch am Tag der Vereinbarung.

## Befunde

* **Schichtplan bis 24 Stunden, im Schnitt 36 (`arg_schicht_durchschnitt`):** Jede wöchentliche Ruhe mindestens 24 Stunden, in vier Wochen
  zusammen mindestens 144 Stunden.
* **Großbaustellen und Zeitungen (`arg_baustelle_und_zeitung`):** Auf Großbaustellen kann ein Kollektivvertrag die Ruhe auch ganz entfallen
  lassen, bei Zeitungen nur bis auf 24 Stunden kürzen.
* **Rufbereitschaft (`arg_rufbereitschaft_zwei`):** Höchstens in zwei wöchentlichen Ruhezeiten im Monat.
* **Freizeit für religiöse Pflichten (`arg_religion_drei_bedingungen`, `arg_religion_frist`):** Verlangen, keine Möglichkeit außerhalb der
  Arbeitszeit und Vereinbarkeit mit dem Betrieb; das Verlangen muss spätestens zwei Tage vorher da sein.
* **Ersatzruhe ist geschützt (`arg_ersatzruhe_arbeit`):** Während der Ersatzruhe nur im Rahmen der §§ 11 oder 14.

**Annahme:** Die Funktionen ohne Stichtag rechnen die gelesene Fassung.

**Annahmen:** Zeiten in Minuten (§ 3 Abs 3 ab Samstag 0 Uhr, § 7 ab 0 Uhr des Vortags des Feiertags, sonst frei gewählt); Rufbereitschaft wird als
Zahl der betroffenen wöchentlichen Ruhezeiten im Monat angegeben.

## Nicht modelliert

* @nicht-modelliert p5/abs3/satz3: Die Befristung ist eine Befugnis ohne Voraussetzung.
* @nicht-modelliert p9/abs4/satz1: Was nach Kollektivvertrag als Entgelt gilt, regelt der Kollektivvertrag selbst.
* Die Ruhezeit nach § 12 AZG und die Aufzeichnungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 3, 5, 6 Abs 2 bis 5, 6a, 7 Abs 4 und 5, 8, 9 ARG, OGH 1 Ob 82/23z, VwGH 2006/08/0228 | `arg_schicht_durchschnitt`, `arg_baustelle_und_zeitung`, `arg_rufbereitschaft_zwei`, `arg_religion_frist`

set_option autoImplicit false

namespace AustrianLawLean.ARG.SchichtUndErsatzruhe5

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)

/-! ## § 3 Abs 3 und § 7 Abs 4, 5 -/

/-- § 3 Abs 3: Wochenendruhe im werktags durchlaufenden Schichtbetrieb: Beginn spätestens mit Ende der Nachtschicht zum Sonntag, Ende frühestens
    mit Beginn der Nachtschicht zum Montag, und 36 Stunden. Minuten ab Samstag 0 Uhr.
    @key p3/abs3 -/
def durchlaufendWochenendruheOk (beginn dauer endeNachtschichtZumSonntag beginnNachtschichtZumMontag : Nat) : Bool :=
  decide (beginn ≤ endeNachtschichtZumSonntag) && decide (beginnNachtschichtZumMontag ≤ beginn + dauer) && decide (36 * 60 ≤ dauer)

/-- § 7 Abs 5: Feiertagsruhe im werktags durchlaufenden Schichtbetrieb: Beginn spätestens mit Ende der Nachtschicht zum Feiertag, Ende frühestens
    mit Beginn der Nachtschicht zum nächsten Werktag, und 24 Stunden. Minuten ab 0 Uhr des Tages vor dem Feiertag.
    @key p7/abs5 -/
def durchlaufendFeiertagsruheOk (beginn dauer endeNachtschichtZumFeiertag beginnNaechsteNachtschicht : Nat) : Bool :=
  decide (beginn ≤ endeNachtschichtZumFeiertag) && decide (beginnNaechsteNachtschicht ≤ beginn + dauer) && decide (24 * 60 ≤ dauer)

/-- § 7 Abs 4: Angerechnet werden darf nur der Teil der Feiertagsruhe (`fBeginn`, `fEnde`), der in die wöchentliche Ruhezeit (`wBeginn`,
    `wEnde`) fällt. Alle Zeiten in Minuten derselben Zählung.
    @key p7/abs4 -/
def anrechenbar (fBeginn fEnde wBeginn wEnde : Nat) : Nat := min fEnde wEnde - max fBeginn wBeginn

/-! ## § 5: Schichtarbeit -/

/-- Summe der Ruhezeiten von mindestens 24 Stunden (in Minuten), § 5 Abs 2 Satz 3. -/
def summeGezaehlt (ruhen : List Nat) : Nat := (ruhen.filter (fun r => decide (24 * 60 ≤ r))).foldl (· + ·) 0

/-- § 5 Abs 2 Satz 2: durchschnittlich 36 Stunden in vier Wochen; nur Ruhezeiten von mindestens 24 Stunden zählen. -/
def durchschnitt36 (ruhen : List Nat) : Bool := decide (4 * (36 * 60) ≤ summeGezaehlt ruhen)

/-- Jede wöchentliche Ruhezeit dauert mindestens 24 Stunden. -/
def jedeMindestens24 (ruhen : List Nat) : Bool := ruhen.all (fun r => decide (24 * 60 ≤ r))

/-- § 5 Abs 1 bis 3: Ist der Schichtplan mit den wöchentlichen Ruhezeiten `ruhen` (Minuten, je Woche eine, vier Wochen) zulässig? `none`: nicht
    vier Angaben. Nur für Schichtarbeit darf von den §§ 3 und 4 abgewichen werden. Hält der Plan Abs 2 nicht ein, kommt es darauf an, ob er nach
    Abs 3 zugelassen ist (`zugelassen`); unbekannt ergibt `offen`.
    @key p5/abs1
    @key p5/abs2/satz1
    @key p5/abs2/satz2
    @key p5/abs2/satz3 -/
def schichtplanOk (schichtarbeit : Wertung) (ruhen : List Nat) (zugelassen : Wertung) : Option Wertung :=
  if ruhen.length = 4 then some (.und schichtarbeit (.oder (.ofBool (jedeMindestens24 ruhen && durchschnitt36 ruhen)) zugelassen)) else none

/-- § 5 Abs 3 Satz 1 und 2: Darf die Ministerin oder der Minister einen Schichtplan abweichend von Abs 2 zulassen (‚kann‘)? Antrag des
    Arbeitgebers, Anhörung der Interessenvertretungen, wichtige Gründe, Vereinbarkeit mit den Interessen der Arbeitnehmer.
    @key p5/abs3/satz1
    @key p5/abs3/satz2 -/
def zulassungErlaubt (antrag angehoert : Bool) (wichtigeGruendeErforderlich interessenVereinbar : Wertung) : Wertung :=
  .und (.ofBool (antrag && angehoert)) (.und wichtigeGruendeErforderlich interessenVereinbar)

/-- § 5 Abs 4: Muss die Ausnahme geändert oder widerrufen werden? Wenn die Voraussetzungen des Abs 3 nicht mehr vorliegen.
    @key p5/abs4 -/
def widerrufPflicht (wichtigeGruendeErforderlich interessenVereinbar : Wertung) : Wertung :=
  .nicht (.und wichtigeGruendeErforderlich interessenVereinbar)

/-- Baustellen des § 5 Abs 5. -/
inductive Baustelle where
  | oeffentlicheGrossbaustelle
  | wildbachOderLawinenverbauungImGebirge
  | andere
  deriving DecidableEq, Repr

/-- § 5 Abs 5: Kann ein Kollektivvertrag die Ruhezeiten so regeln? Nur auf den genannten Baustellen; einzelne Wochen dürfen kürzer sein oder
    ganz entfallen, wenn der Durchschnitt von 36 Stunden (nur aus Ruhezeiten ab 24 Stunden) gesichert ist. `kvRegelt`: Der Kollektivvertrag
    sieht es vor. `none`: nicht vier Angaben.
    @key p5/abs5/satz1
    @key p5/abs5/satz2 -/
def baustelleOk (b : Baustelle) (kvRegelt : Bool) (ruhen : List Nat) : Option Bool :=
  if ruhen.length = 4 then some (decide (b ≠ .andere) && kvRegelt && durchschnitt36 ruhen) else none

/-- § 5 Abs 6: Tageszeitungen und Montagfrühblätter (Herstellung oder Vertrieb): nur durch Kollektivvertrag, je Woche mindestens 24 Stunden,
    im Schnitt 36 Stunden. `none`: nicht vier Angaben.
    @key p5/abs5/satz3
    @key p5/abs5/satz4 -/
def zeitungOk (herstellungOderVertrieb kvRegelt : Bool) (ruhen : List Nat) : Option Bool :=
  if ruhen.length = 4 then some (herstellungOderVertrieb && kvRegelt && jedeMindestens24 ruhen && durchschnitt36 ruhen) else none

/-! ## § 6: Ersatzruhe, § 6a: Rufbereitschaft -/

/-- § 6 Abs 2: Darf während der Ersatzruhe gearbeitet werden? Nur im Rahmen des § 11 (außergewöhnlicher Fall) oder des § 14 (Verordnung im
    öffentlichen Interesse).
    @key p6/abs2 -/
def arbeitInErsatzruheZulaessig (notfall11 verordnung14 : Wertung) : Wertung := .oder notfall11 verordnung14

/-- § 6 Abs 4 Satz 1: Während der nachgeholten Ersatzruhe (Abs 3) nur bei unmittelbarer Gefahr für Leben oder Gesundheit oder bei Notstand.
    @key p6/abs4/satz1 -/
def arbeitInNachgeholterErsatzruheZulaessig (gefahr notstand : Wertung) : Wertung := .oder gefahr notstand

/-- § 6 Abs 4 Satz 2: Für Arbeit während der nachgeholten Ersatzruhe gebührt keine weitere Ersatzruhe (`some 0`, in Minuten). Für andere Arbeit
    sagt der Satz nichts (`none`).
    @key p6/abs4/satz2 -/
def neueErsatzruheMinuten (waehrendNachgeholterErsatzruhe : Bool) : Option Nat :=
  if waehrendNachgeholterErsatzruhe then some 0 else none

/-- § 6 Abs 5: Liegt die Ersatzruhe richtig? Unmittelbar vor der folgenden wöchentlichen Ruhezeit (`ruheBeginn`), außer vor Antritt der Arbeit
    wurde ein anderer Beginn vereinbart (`vereinbarterBeginn`).
    @key p6/abs5 -/
def ersatzruheLageOk (ersatzBeginn ersatzDauer ruheBeginn : Nat) (vereinbarterBeginn : Option Nat) : Bool :=
  match vereinbarterBeginn with
  | some b => decide (ersatzBeginn = b)
  | none => decide (ersatzBeginn + ersatzDauer = ruheBeginn)

/-- § 6a: Rufbereitschaft außerhalb der Arbeitszeit darf nur während zwei wöchentlicher Ruhezeiten pro Monat vereinbart werden.
    `ruhezeiten`: Zahl der wöchentlichen Ruhezeiten im Monat, in denen Rufbereitschaft vereinbart ist.
    @key p6a/t1 -/
def rufbereitschaftOk (ruhezeiten : Nat) : Bool := decide (ruhezeiten ≤ 2)

/-! ## § 8: Religiöse Pflichten -/

/-- § 8 Abs 1: Anspruch auf die notwendige Freizeit: auf Verlangen, bei Beschäftigung in der Wochenend- oder Feiertagsruhe, wenn die Pflichten
    nicht außerhalb der Arbeitszeit erfüllt werden können und die Freistellung mit den Betriebserfordernissen vereinbar ist.
    @key p8/abs1 -/
def religionsfreizeit (beschaeftigtInRuhe verlangt : Bool) (ausserhalbNichtMoeglich mitBetriebVereinbar : Wertung) : Wertung :=
  .und (.ofBool (beschaeftigtInRuhe && verlangt)) (.und ausserhalbNichtMoeglich mitBetriebVereinbar)

/-- § 8 Abs 2: Ist das Verlangen am Tag `geltend` rechtzeitig? `vereinbart`: Tag der Vereinbarung der Arbeit, `arbeit`: Arbeitstag. Spätestens
    zwei Tage vorher (fällt dieser Tag auf einen Sonn- oder Feiertag, ist zwischen diesem und dem vorangehenden Werktag offen); wird erst später
    vereinbart, sofort, also am Tag der Vereinbarung. Wer am Tag der Vereinbarung verlangt, ist immer rechtzeitig. `none`: Das Verlangen läge vor
    der Vereinbarung oder die Arbeit läge vor ihr. Jahre vor 2000: `offen`.
    @key p8/abs2 -/
def verlangenRechtzeitig (vereinbart arbeit geltend : Datum) : Option Wertung :=
  if Datum.lt geltend vereinbart || Datum.lt arbeit vereinbart then none
  else if vereinbart.jahr < 2000 then some .offen
  else if geltend.toTag = vereinbart.toTag then some .ja
  else some ((Fristfunktion.rueckwaerts.ende (argKalender .offen) (arbeit.toTag - 2)).rechtzeitig geltend.toTag)

/-! ## § 9: Entgelt -/

/-- § 9 Abs 1 und 2: Für Arbeit, die wegen eines Feiertags oder einer Ersatzruhe ausfällt, gebührt das Entgelt, das ohne Ausfall gebührt hätte.
    `none`: Aus einem anderen Grund ausgefallen, § 9 sagt dazu nichts.
    @key p9/abs1
    @key p9/abs2 -/
def ausfallEntgelt (wegenFeiertag wegenErsatzruhe : Bool) (entgeltOhneAusfall : Nat) : Option Nat :=
  if wegenFeiertag || wegenErsatzruhe then some entgeltOhneAusfall else none

/-- § 9 Abs 4 Satz 2: Ein Kollektivvertrag (§ 18 Abs 4 ArbVG) kann die Berechnung abweichend regeln; sonst gilt die gesetzliche.
    @key p9/abs4/satz2 -/
def entgeltBerechnung (nachKollektivvertrag : Option Nat) (gesetzlich : Nat) : Nat := nachKollektivvertrag.getD gesetzlich

/-! ## Sätze -/

/-- Befund (§ 5 Abs 2 und 3): Vier mal 36 Stunden genügen, auch mit 24 und 48 Stunden gemischt; eine Minute weniger oder eine Woche unter 24
    Stunden nur mit Zulassung nach Abs 3, deren Vorliegen unbekannt sein kann. -/
theorem arg_schicht_durchschnitt :
    schichtplanOk .ja [2160, 2160, 2160, 2160] .nein = some .ja ∧ schichtplanOk .ja [1440, 2880, 1440, 2880] .offen = some .ja ∧
    schichtplanOk .ja [2160, 2160, 2160, 2159] .nein = some .nein ∧ schichtplanOk .ja [1439, 2881, 2160, 2160] .nein = some .nein ∧
    schichtplanOk .ja [1439, 2881, 2160, 2160] .ja = some .ja ∧ schichtplanOk .ja [1439, 2881, 2160, 2160] .offen = some .offen ∧
    schichtplanOk .nein [2160, 2160, 2160, 2160] .ja = some .nein ∧ schichtplanOk .ja [2160, 2160, 2160] .ja = none := by
  decide

/-- Befund (§ 5 Abs 5 und 6): Auf der Großbaustelle darf eine Woche ganz ohne Ruhe bleiben, wenn die anderen drei den Schnitt tragen; bei Zeitungen
    nicht. Ohne Kollektivvertrag und auf anderen Baustellen nicht. -/
theorem arg_baustelle_und_zeitung :
    baustelleOk .oeffentlicheGrossbaustelle true [0, 2880, 2880, 2880] = some true ∧
    zeitungOk true true [0, 2880, 2880, 2880] = some false ∧ zeitungOk true true [1440, 2880, 1440, 2880] = some true ∧
    baustelleOk .oeffentlicheGrossbaustelle false [2880, 2880, 2880, 2880] = some false ∧
    baustelleOk .andere true [2880, 2880, 2880, 2880] = some false ∧ zeitungOk false true [2880, 2880, 2880, 2880] = some false ∧
    zeitungOk true false [2880, 2880, 2880, 2880] = some false ∧
    baustelleOk .wildbachOderLawinenverbauungImGebirge true [0, 0, 2880, 2880] = some false := by
  decide

/-- Befund (§ 5 Abs 3 und 4): Zulassen darf die Behörde nur bei allen vier Voraussetzungen; fallen Gründe oder Vereinbarkeit weg, muss sie
    ändern oder widerrufen. -/
theorem arg_schicht_behoerde :
    zulassungErlaubt true true .ja .ja = .ja ∧ zulassungErlaubt false true .ja .ja = .nein ∧ zulassungErlaubt true false .ja .ja = .nein ∧
    zulassungErlaubt true true .nein .ja = .nein ∧ zulassungErlaubt true true .ja .offen = .offen ∧
    widerrufPflicht .ja .ja = .nein ∧ widerrufPflicht .nein .ja = .ja ∧ widerrufPflicht .ja .nein = .ja := by
  decide

/-- Befund (§ 3 Abs 3 und § 7 Abs 5): Nachtschicht zum Sonntag bis Sonntag 6 Uhr, nächste ab Sonntag 22 Uhr: Beginn Sonntag 6 Uhr mit 40 Stunden
    genügt (Ende Montag 22 Uhr); Beginn 7 Uhr ist zu spät. -/
theorem arg_durchlaufend :
    durchlaufendWochenendruheOk 1800 2400 1800 2760 = true ∧ durchlaufendWochenendruheOk 1860 2400 1800 2760 = false ∧
    durchlaufendWochenendruheOk 1800 2100 1800 2760 = false ∧ durchlaufendWochenendruheOk 1500 2160 1800 3800 = false ∧
    durchlaufendFeiertagsruheOk 1800 1440 1800 2760 = true ∧ durchlaufendFeiertagsruheOk 1800 1439 1800 2760 = false := by
  decide

/-- Befund (§ 7 Abs 4): Angerechnet wird nur die Überschneidung; ein Feiertag außerhalb der wöchentlichen Ruhe zählt nicht. -/
theorem arg_anrechnung (a b c : Nat) : anrechenbar a b c c = 0 ∧ anrechenbar 100 200 150 400 = 50 ∧ anrechenbar 100 200 300 400 = 0 := by
  refine ⟨?_, by decide, by decide⟩
  unfold anrechenbar
  omega

/-- Befund (§ 6a): Zwei wöchentliche Ruhezeiten im Monat ja, drei nicht. -/
theorem arg_rufbereitschaft_zwei : rufbereitschaftOk 0 = true ∧ rufbereitschaftOk 2 = true ∧ rufbereitschaftOk 3 = false := by decide

/-- Befund (§ 6 Abs 2 und 4): Während der Ersatzruhe genügt § 11 oder § 14; während der nachgeholten nur Gefahr oder Notstand, und es entsteht
    keine weitere Ersatzruhe. -/
theorem arg_ersatzruhe_arbeit :
    arbeitInErsatzruheZulaessig .ja .nein = .ja ∧ arbeitInErsatzruheZulaessig .nein .ja = .ja ∧
    arbeitInErsatzruheZulaessig .nein .nein = .nein ∧ arbeitInNachgeholterErsatzruheZulaessig .nein .nein = .nein ∧
    arbeitInNachgeholterErsatzruheZulaessig .nein .ja = .ja ∧ neueErsatzruheMinuten true = some 0 ∧ neueErsatzruheMinuten false = none ∧
    ersatzruheLageOk 100 50 150 none = true ∧ ersatzruheLageOk 90 50 150 none = false ∧ ersatzruheLageOk 90 50 150 (some 90) = true := by
  decide

/-- Befund (§ 8 Abs 1): Verlangen, Unmöglichkeit außerhalb der Arbeitszeit und Vereinbarkeit müssen zusammen vorliegen. -/
theorem arg_religion_drei_bedingungen :
    religionsfreizeit true true .ja .ja = .ja ∧ religionsfreizeit true false .ja .ja = .nein ∧ religionsfreizeit false true .ja .ja = .nein ∧
    religionsfreizeit true true .nein .ja = .nein ∧ religionsfreizeit true true .ja .nein = .nein ∧
    religionsfreizeit true true .ja .offen = .offen := by
  decide

/-- Befund (§ 8 Abs 2): Arbeit am Sonntag 13. September 2026, vereinbart am 1.: Freitag 11. ja, Samstag 12. nein. Erst am Samstag vereinbart:
    noch am selben Tag ja, am Sonntag nein. Arbeit am Dienstag 15.: zwei Tage vorher ist Sonntag 13.; Samstag 12. ja, Sonntag 13. offen. -/
theorem arg_religion_frist :
    verlangenRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 11⟩ = some .ja ∧
    verlangenRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 12⟩ = some .nein ∧
    verlangenRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 12⟩ = some .ja ∧
    verlangenRechtzeitig ⟨2026, 9, 12⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 13⟩ = some .nein ∧
    verlangenRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 12⟩ = some .ja ∧
    verlangenRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 13⟩ = some .offen ∧
    verlangenRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 1⟩ = none ∧
    verlangenRechtzeitig ⟨1999, 9, 1⟩ ⟨1999, 9, 15⟩ ⟨1999, 9, 2⟩ = some .offen := by
  decide +kernel

/-- Befund (§ 9 Abs 1, 3 und 4): Ausfall wegen Feiertag oder Ersatzruhe wird bezahlt, anderer Ausfall ist nicht geregelt; bei weniger als
    13 voll gearbeiteten Wochen zählt der Schnitt der vorhandenen; ein Kollektivvertrag kann anders rechnen. -/
theorem arg_entgelt :
    ausfallEntgelt false true 10000 = some 10000 ∧ ausfallEntgelt true false 10000 = some 10000 ∧ ausfallEntgelt false false 10000 = none ∧
    ARG.Feiertage.akkordFeiertagsentgelt [70000, 80000] 5 = 15000 ∧ entgeltBerechnung (some 12000) 10000 = 12000 ∧
    entgeltBerechnung none 10000 = 10000 := by
  decide

/-- Befund (Grenzfälle §§ 3, 5, 7, 8): die 24 Stunden auf die Minute, Beginn und Ende im Schichtbetrieb, die Zahl der Angaben und der Tag der
    Vereinbarung. -/
theorem arg_schicht_grenzen :
    schichtplanOk .ja [1439, 2880, 2880, 2880] .nein = some .nein ∧
    baustelleOk .oeffentlicheGrossbaustelle true [1439, 2401, 2400, 2400] = some false ∧
    baustelleOk .oeffentlicheGrossbaustelle true [1440, 2400, 2400, 2400] = some true ∧
    baustelleOk .oeffentlicheGrossbaustelle true [2880, 2880, 2880] = none ∧ zeitungOk true true [2880, 2880, 2880] = none ∧
    zeitungOk true true [1439, 2880, 2880, 2880] = some false ∧ zeitungOk true true [1440, 1440, 1440, 1440] = some false ∧
    durchlaufendWochenendruheOk 1800 2160 1800 3960 = true ∧ durchlaufendWochenendruheOk 1800 2160 1800 3961 = false ∧
    durchlaufendFeiertagsruheOk 1800 1440 1800 3240 = true ∧ durchlaufendFeiertagsruheOk 1800 1440 1800 3241 = false ∧
    verlangenRechtzeitig ⟨2026, 9, 11⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 11⟩ = some .ja ∧
    verlangenRechtzeitig ⟨2026, 9, 10⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 11⟩ = some .ja ∧
    verlangenRechtzeitig ⟨1999, 12, 1⟩ ⟨2000, 1, 20⟩ ⟨1999, 12, 2⟩ = some .offen ∧
    verlangenRechtzeitig ⟨2000, 3, 1⟩ ⟨2000, 3, 15⟩ ⟨2000, 3, 2⟩ = some .ja ∧
    verlangenRechtzeitig ⟨2026, 9, 13⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 13⟩ = some .ja ∧
    verlangenRechtzeitig ⟨2026, 9, 14⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 14⟩ = none ∧
    verlangenRechtzeitig ⟨2026, 9, 13⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 13⟩ = some .ja ∧
    durchlaufendWochenendruheOk 1800 2159 1800 2760 = false := by
  decide +kernel

end AustrianLawLean.ARG.SchichtUndErsatzruhe5

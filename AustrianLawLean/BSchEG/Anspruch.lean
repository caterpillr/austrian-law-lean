import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage

/-!
# Bauarbeiter-Schlechtwetterentschädigung: Geltungsbereich, Schlechtwetter und Anspruch (§§ 1 bis 5 BSchEG 1957)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (abgefragt am 13. 12. 2026), CC BY 4.0.
Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG 1957), BGBl. Nr. 129/1957, Gesetzesnummer `10008167`:
§ 1 (`NOR40279684`, Fassung ab 30. 7. 2026), § 2 (`NOR40263567`, ab 1. 11. 2024), § 3 (`NOR40185940`, ab 1. 1. 2017),
§ 4 (`NOR40279685`, ab 1. 11. 2026), § 5 (`NOR40163642`, ab 1. 11. 2014).

Zitate:
* **§ 1 Abs 1 BSchEG:** „Unter den Geltungsbereich dieses [...] fallen Betriebe folgender Art: Hoch- und
  Tiefbaubetriebe einschließlich der Schachtbaubetriebe sowie Eisenbiegerbetriebe, Straßenbaubetriebe einschließlich
  des Güterwegebaues, Brückenbaubetriebe mit Ausnahme der Stahlbrückenbaubetriebe, Bahnoberbaubetriebe, Erdbaubetriebe,
  Gewässerbau-, Wildbachverbauungs- und Lawinenschutzbaubetriebe, Feuerungstechnische Baubetriebe, Demolierungsbetriebe,
  Zimmereibetriebe, Gipserbetriebe, Dachdeckerbetriebe, Pflastererbetriebe und Spenglerbetriebe mit Ausnahme der
  Lüftungs- und Galanteriespenglerbetriebe,, Gerüsteaufbau- und Gerüstverleihbetriebe, Brunnenmeisterbetriebe.“
* **§ 1 Abs 4 und 5 BSchEG:** „(4) Wenn Arbeitnehmer in anderen als den im Abs. 1 angeführten Betrieben in ähnlicher
  Weise arbeitsbehindernden Einwirkungen durch Schlechtwetter ausgesetzt sind, die die Gewährung einer
  Schlechtwetterentschädigung notwendig machen, sind diese Betriebe durch Verordnung des des Bundesministers für
  Wirtschaft und Arbeit in den Geltungsbereich dieses Bundesgesetzes einzubeziehen. (5) Arbeitskräfteüberlassungsbetriebe
  fallen bezüglich jener Arbeitnehmer in den Geltungsbereich dieses Bundesgesetzes, die an Betriebe gemäß Abs. 1
  überlassen werden.“
* **§ 1 Abs 6 Satz 1 BSchEG:** „Die Bestimmungen dieses Bundesgesetzes finden keine Anwendung auf Betriebe, die über
  eine unbeschränkte oder eingeschränkte Gewerbeberechtigung Metalltechnik im Sinne der Gewerbeordnung 1994 – GewO 1994,
  BGBl. Nr. 194/1994, verfügen.“
* **§ 2 BSchEG:** „Die Bestimmungen dieses Bundesgesetzes finden keine Anwendung auf Personen, a) die vorwiegend
  Angestelltentätigkeit im Sinne des Angestelltengesetzes, BGBl. Nr. 292/1921, verrichten; b) deren Arbeitsverhältnis
  durch das Vertragsbedienstetengesetz 1948, BGBl. Nr. 86, geregelt ist; c) deren Arbeitsverhältnis durch das
  Landarbeitsgesetz 2021, BGBl. I Nr. 78/2021, geregelt ist; d) die bis zur Höchstdauer von drei Monaten zu
  Ausbildungszwecken beschäftigt werden; e) die in einem öffentlich-rechtlichen Dienstverhältnis stehen; f) die
  Arbeitnehmer öffentlicher Eisenbahnen einschließlich der Straßenbahnen sind; g) die bei Eigenregiearbeiten
  öffentlich-rechtlicher Körperschaften (§ 1 Abs. 3) beschäftigt werden, wenn für sie auf Grund einer anderen
  gesetzlichen Vorschrift, einer dienstrechtlichen Regelung (Dienstordnung und dergleichen) oder eines Kollektivvertrages
  eine Schlechtwetterregelung besteht, die nicht ungünstiger ist als die in diesem Bundesgesetz vorgesehene Regelung;
  h) die gleichzeitig in zwei Lehrberufen ausgebildet und nicht nur in einem Betrieb nach § 1 beschäftigt werden.“
* **§ 3 Abs 1 BSchEG:** „Schlechtwetter im Sinne dieses Bundesgesetzes liegt vor, wenn: a) arbeitsbehindernde
  atmosphärische Einwirkungen (Regen, Schnee, Frost, Hitze und dergleichen) so stark oder so nachhaltig sind, daß die
  Arbeit nicht aufgenommen oder fortgesetzt oder die Aufnahme oder Fortsetzung der Arbeit den Arbeitnehmern nicht
  zugemutet werden kann oder b) die Folgewirkungen dieser arbeitsbehindernden atmosphärischen Einwirkungen die Arbeit so
  erschweren, daß die Aufnahme und Fortsetzung der Arbeit technisch unmöglich ist oder den Arbeitnehmern nicht zugemutet
  werden kann. Dies gilt nicht in Bezug auf Hitze.“
* **§ 4 Abs 1 und 2 Satz 1 BSchEG:** „(1) Die Arbeitgeber haben den Arbeitnehmern die wegen Schlechtwetters einen
  Arbeitsausfall erleiden, der mit einem Lohnausfall verbunden ist, eine Schlechtwetterentschädigung nach den folgenden
  Bestimmungen zu gewähren. (2) Die Schlechtwetterentschädigung ist, soweit Abs. 3 nicht anderes bestimmt, für
  ausgefallene Arbeitsstunden zu leisten, in denen ohne Störung durch Schlechtwetter nach der für die Arbeitsstelle
  geltenden betrieblichen Arbeitszeit gearbeitet worden wäre.“
* **§ 5 Abs 2 und 4 BSchEG:** „(2) Der Arbeitnehmer ist verpflichtet, in der Zeit, in der Schlechtwetter vorliegt, ohne
  Schmälerung des bisherigen Lohnes eine andere zumutbare Arbeit im Betrieb zu verrichten, widrigenfalls er den Anspruch
  auf Schlechtwetterentschädigung verliert. Zumutbar ist eine Arbeit, die den körperlichen Fähigkeiten des Arbeitnehmers
  angemesen ist. Bei Vorliegen von Schlechtwetter ist auf Anordnung des Arbeitgebers der Arbeitnehmer verhalten, auf der
  Arbeitsstelle zum Zwecke der Wiederaufnahme der Arbeit bei Ende des Schlechtwetters zu verbleiben, widrigenfalls er den
  Anspruch auf Schlechtwetterentschädigung verliert; die Anwesenheit darf jedoch für nicht länger als drei Stunden im Tag
  und nur dann angeordnet werden, wenn entsprechende Unterkünfte zur Verfügung stehen.“ „(4) Die Bestimmungen über die
  Schlechtwetterentschädigung gelten nicht für gesetzliche Feiertage.“

## Rechtsprechung

Abfrage `ris.py judikatur "BSchEG" --gericht Justiz` (auch mit `§3` bis `§6`), `--gericht Vwgh` und `--gericht Vfgh`: je 0 Treffer;
die Rechtssätze stehen unter der Kurzbezeichnung `BArbSchlwEntschG` (Abfrage `ris.py judikatur "BArbschlwEntschG" --gericht Justiz
--text` und Suchwort `Schlechtwetterentschädigung`, am 13. 12. 2026). Gelesen:
* **OGH 4 Ob 21/77, 22. 3. 1977 (RS0058741, ECLI:AT:OGH0002:1977:RS0058741; ebenso RS0052182, ECLI:AT:OGH0002:1977:RS0052182, mit 8 ObA 407/97d):** »Ein "allgemeiner" Arbeitsausfall, der alle Dienstnehmer eines Betriebes oder einen Teil davon ohne
  Rücksicht auf eine Krankheit (oder einen Unglücksfall) des einzelnen Arbeitnehmers betrifft, geht der Arbeitsverhinderung
  des einzelnen Dienstnehmers durch Krankheit oder Unglücksfall vor.« Das geht über den Gesetzestext hinaus; modelliert in
  `Anspruch.Verhinderung` und `vorrang_allgemeiner_ausfall` (Rechtsprechungssatz; Anwendung: wegen des Vorrangs bleibt der
  Krankenstand eines Arbeitnehmers, der sonst Schlechtwetterentschädigung bezogen hätte, ohne Einfluss auf diese).
* **OGH 4 Ob 39/83, 26. 4. 1983 (RS0052174, ECLI:AT:OGH0002:1983:RS0052174):** »Ein Lehrling erhält, wenn er wegen Schlechtwetter
  einen Arbeitsausfall erleidet, keine Schlechtwetterentschädigung, weil der Gesetzgeber davon ausgeht, daß der Lehrling auch in
  einem solchen Fall ohnehin einen (unverkürzten) Anspruch auf Lehrlingsentschädigung hat.« Der Rechtssatz bezieht sich nach seinen
  Normangaben auf § 2 lit h in der Fassung BGBl. Nr. 219/1975. Die geltende lit h nennt nur Personen, die „gleichzeitig in zwei
  Lehrberufen ausgebildet und nicht nur in einem Betrieb nach § 1 beschäftigt werden“; ob der Rechtssatz zum geltenden Text noch
  trägt, ist hier nicht entschieden und nicht modelliert (siehe `## Spannungen`).

## Spannungen

### Lehrlinge: ältere Rechtsprechung zu einer früheren Fassung des § 2 lit h
**Art:** Novelle

**Wortlaut:** § 2 lit h BSchEG: „die gleichzeitig in zwei Lehrberufen ausgebildet und nicht nur in einem Betrieb nach § 1
beschäftigt werden“ (`NOR40263567`)

**Rechtsprechung:** OGH 4 Ob 39/83, 26. 4. 1983 (RS0052174): „Ein Lehrling erhält, wenn er wegen Schlechtwetter einen
Arbeitsausfall erleidet, keine Schlechtwetterentschädigung, [...]“ (Normangabe: § 2 lit h in der Fassung BGBl. Nr. 219/1975)

**Modell:** Das Modell folgt dem geltenden Wortlaut: Lehrlinge sind nur in den Fällen des § 2 lit d (bis drei Monate zu
Ausbildungszwecken) und lit h (zwei Lehrberufe) ausgenommen; für einen Lehrling sonst spricht der Wortlaut der geltenden lit h gegen eine Ausnahme;
weil RS0052174 anders ausging (zur Altfassung) und nicht geklärt ist, ob sie noch trägt, hält das Modell das im Feld
`Person.ausbildung` als Wertung offen (`ausnahme_lehrling_offen`), statt es zu entscheiden.

## Befunde

* **Schlechtwetter bei Hitze hat nur eine Tür** (`schlechtwetter_hitze_nur_lit_a`, `schlechtwetter_nicht_hitze`, Lesart: der Satz „Dies gilt nicht in Bezug auf
  Hitze“ steht am Ende der lit b und wird auf diese bezogen): Bei Hitze zählen die Folgewirkungen (lit b) nicht; bei jeder anderen
  Einwirkung (Regen, Schnee, Frost, andere) genügt eine der beiden Türen (`schlechtwetter_nicht_hitze`, Beispiel
  `schlechtwetter_regen_lit_b`).
* **Feststehend schlägt offen** (`anspruchW_feiertag_nein_allgemein` und `anspruchW_keinLohnausfall_nein_allgemein` für jede Lage; Beispiele
  `anspruchW_feiertag_nein`, `anspruchW_keinLohnausfall_nein`): Steht fest, dass der Tag ein
  gesetzlicher Feiertag ist oder kein Lohnausfall entsteht, ist die Antwort „nein“, auch wenn die Wertungen (Schlechtwetter,
  Ausnahme, Zumutbarkeit) offen sind.
* **Die Anwesenheitsanordnung hat eine scharfe Grenze** (`verbleib_grenze`): Bis 180 Minuten am Tag und mit Unterkunft kann der
  Arbeitgeber den Verbleib anordnen, bei 181 Minuten nicht mehr; wer dann geht, behält den Anspruch.
* **Monotonie** (`anspruchW_monoton`): Entscheidet man eine offene Wertung (Ausnahme, Schlechtwetter, Zumutbarkeit), verfeinert sich
  das Ergebnis; Entschiedenes bleibt (Schnittstelle `Grundlagen.WertungSchnittstelle`).

## Nicht modelliert

* § 1 Abs 2 (Betriebe öffentlich-rechtlicher Körperschaften), Abs 4 (Einbeziehung weiterer Betriebe durch
  Verordnung: ein Betrieb außerhalb des Katalogs ergibt `Geltung.nichtImKatalog`, nie „nein“), die Wertung der „Gewerbeberechtigung“.
  Ein Metalltechnikbetrieb ergibt hier `Geltung.metalltechnik`, ebenfalls offen; die Fassaden des Abs 6 und 7 und die Eigenregie des
  Abs 3 stehen in `BSchEG/Geltung.lean`.
* § 2 lit g (Gleichwertigkeit einer anderen Schlechtwetterregelung) als Tatsache `Person.eigenregieGleichwertig`, nicht als Vergleich
  der Regelungen. Die Umrechnung ausgefallener Minuten in Halbstunden (§ 4 Abs 2 Satz 2 „in vollen halben Stunden“) ist nicht
  modelliert; Halbstunden sind Eingabe (`Hoehe.lean`).
* § 3 Abs 2 (Schlechtwetterkriterien der Bauarbeiter-Urlaubs- und Abfertigungskasse): die Wertung des Schlechtwetters bleibt Parameter.
* § 5 Abs 1 (Entscheidung des Arbeitgebers nach Anhörung des Betriebsrats); die Anrechnung des Abs 3 steht in `BSchEG/Rueckerstattung.lean`.
* Ob eine Unterkunft „entsprechend“ im Sinn des § 5 Abs 2 Satz 3 ist: Das Feld `Lage.unterkunftVorhanden` nimmt das Ergebnis
  dieser Wertung als festgestellte Tatsache, eine offene Wertung kennt es nicht.
* Der Entsendungsabschnitt steht in `BSchEG/Entsendung.lean`, Prüfung und Rückforderung in `BSchEG/Rueckerstattung.lean`, die
  Sozialversicherung und der Beitrag in `BSchEG/Beitragspflicht.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5 BSchEG 1957, OGH RS0058741, RS0052182, RS0052174 | `anspruchW_monoton`, `pruefe_anspruch_ja`, `verbleib_grenze`, `vorrang_allgemeiner_ausfall`

namespace AustrianLawLean.BSchEG.Anspruch

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung (und oder nicht ofBool und_mono nicht_mono)
open Grundlagen.WertungSchnittstelle (Monoton)

/-! ## Geltungsbereich (§ 1) -/

/-- § 1 Abs 1 BSchEG: die Betriebsarten des Katalogs, dazu die ausdrücklich ausgenommenen Arten (Stahlbrückenbau, Lüftungs- und
    Galanteriespenglerei) und `sonstige` für jeden anderen Betrieb. -/
inductive Betriebsart where
  /-- Hoch- und Tiefbau einschließlich Schachtbau. -/
  | hochTiefbau
  /-- Eisenbiegerbetriebe. -/
  | eisenbieger
  /-- Straßenbau einschließlich Güterwegebau. -/
  | strassenbau
  /-- Brückenbau (ohne Stahlbrückenbau). -/
  | brueckenbau
  /-- Bahnoberbau. -/
  | bahnoberbau
  /-- Erdbau. -/
  | erdbau
  /-- Gewässerbau, Wildbachverbauung, Lawinenschutzbau. -/
  | gewaesserbau
  /-- Feuerungstechnische Baubetriebe. -/
  | feuerungstechnisch
  /-- Demolierungsbetriebe. -/
  | demolierung
  /-- Zimmerei. -/
  | zimmerei
  /-- Gipserbetriebe. -/
  | gipser
  /-- Dachdeckerbetriebe. -/
  | dachdecker
  /-- Pflastererbetriebe. -/
  | pflasterer
  /-- Spenglerbetriebe (ohne Lüftungs- und Galanteriespenglerbetriebe). -/
  | spengler
  /-- Gerüsteaufbau- und Gerüstverleihbetriebe. -/
  | geruest
  /-- Brunnenmeisterbetriebe. -/
  | brunnenmeister
  /-- Stahlbrückenbaubetriebe: nach Abs 1 ausdrücklich nicht erfasst. -/
  | stahlbrueckenbau
  /-- Lüftungs- und Galanteriespenglerbetriebe: nach Abs 1 ausdrücklich nicht erfasst. -/
  | lueftungsGalanteriespengler
  /-- Jeder andere Betrieb (etwa Tischlerei, Handel, Gastgewerbe). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Steht die Betriebsart im Katalog? Die ausdrücklichen Ausnahmen (Stahlbrückenbau, Lüftungs- und
    Galanteriespengler) und `sonstige` stehen nicht darin. -/
def imKatalog : Betriebsart → Bool
  | .stahlbrueckenbau => false
  | .lueftungsGalanteriespengler => false
  | .sonstige => false
  | _ => true

/-- Der Geltungsbereich für einen Betrieb: erfasst, oder ehrlich nicht entschieden (nicht im Katalog; Metalltechnik). Ein
    „ausgenommen“ im Sinne von „nein“ gibt es im Modell nicht. -/
inductive Geltung where
  /-- Der Betrieb steht im Katalog des § 1 Abs 1 oder überlässt an einen solchen Betrieb (Abs 5). -/
  | erfasst
  /-- Der Betrieb steht nicht im Katalog des Abs 1; ob eine Verordnung nach Abs 4 ihn einbezieht, ist nicht modelliert. -/
  | nichtImKatalog
  /-- Der Betrieb hat eine Gewerbeberechtigung Metalltechnik (Abs 6 Satz 1); die Rückausnahme des Abs 7 steht in
      `BSchEG/Geltung.lean`, nicht hier. -/
  | metalltechnik
  deriving DecidableEq, Repr

/-- § 1 Abs 1, 5 und 6: Geltung für einen Betrieb. Der Vorrang der Metalltechnik (Abs 6 Satz 1, „keine Anwendung“) geht vor; sonst
    erfasst der Katalog (Abs 1) oder die Überlassung an einen Betrieb des Abs 1 (Abs 5); alles andere ist `nichtImKatalog`. -/
def geltung (art : Betriebsart) (metalltechnikBerechtigung ueberlassungAnKatalogbetrieb : Bool) : Geltung :=
  if metalltechnikBerechtigung then .metalltechnik
  else if imKatalog art || ueberlassungAnKatalogbetrieb then .erfasst
  else .nichtImKatalog

/-- Die Geltung als Wertung für die praktische Antwort: `erfasst` ja, `metalltechnik` und `nichtImKatalog` offen. Ein „nein“ gibt
    es hier nicht, denn Verordnung nach Abs 4 ist nicht modelliert, die Rückausnahme nach Abs 7 wertet diese Funktion nicht aus (`BSchEG/Geltung.lean`). -/
def Geltung.alsWertung : Geltung → Wertung
  | .erfasst => .ja
  | _ => .offen

/-! ## Ausnahmen für Personen (§ 2) -/

/-- Tatsachen und Wertungen zu § 2 lit a bis h. Alle Felder sind Pflichtfelder; die Wertung `angestelltentaetigkeit` hat keine
    Voreinstellung. -/
structure Person where
  /-- § 2 lit a: Wird vorwiegend Angestelltentätigkeit im Sinne des Angestelltengesetzes verrichtet? (Wertung.) -/
  angestelltentaetigkeit : Wertung
  /-- § 2 lit b: Das Arbeitsverhältnis ist durch das Vertragsbedienstetengesetz 1948 geregelt. -/
  vertragsbediensteter : Bool
  /-- § 2 lit c: Das Arbeitsverhältnis ist durch das Landarbeitsgesetz 2021 geregelt. -/
  landarbeiter : Bool
  /-- § 2 lit d: Beschäftigung zu Ausbildungszwecken; `some n` mit der Dauer `n` dieser Beschäftigung in Monaten (Lesart: die
      „Höchstdauer von drei Monaten“ betrifft die Dauer der Ausbildungsbeschäftigung insgesamt, nicht die ersten drei Monate einer
      längeren), `none` sonst. -/
  ausbildungsbeschaeftigungDauerMonate : Option Nat
  /-- § 2 lit e: öffentlich-rechtliches Dienstverhältnis. -/
  oeffentlichRechtlich : Bool
  /-- § 2 lit f: Arbeitnehmer öffentlicher Eisenbahnen einschließlich der Straßenbahnen. -/
  eisenbahn : Bool
  /-- § 2 lit g: bei Eigenregiearbeiten öffentlich-rechtlicher Körperschaften beschäftigt und eine nicht ungünstigere
      Schlechtwetterregelung besteht (Tatsache; Vergleich der Regelungen nicht modelliert). -/
  eigenregieGleichwertig : Bool
  /-- § 2 lit h: gleichzeitig in zwei Lehrberufen ausgebildet und nicht nur in einem Betrieb nach § 1 beschäftigt. -/
  zweiLehrberufeNichtNurEinBetrieb : Bool
  /-- Sonstige Lehrlingsausbildung ohne die Fälle der lit d und h: nach dem Wortlaut der geltenden lit h sind
      sonstige Lehrlinge nicht ausgenommen; ob RS0052174 (Altfassung) dennoch trägt, ist offen (siehe `## Spannungen`); die Wertung
      bleibt dem Aufrufer überlassen. -/
  ausbildung : Wertung

/-- § 2 lit d: Die Ausnahme gilt für Beschäftigungen zu Ausbildungszwecken bis zur Höchstdauer von drei Monaten (Dauer höchstens 3
    Monate, Grenze beidseitig; Lesart: Gesamtdauer der Beschäftigung). -/
def ausbildungAusgenommen : Option Nat → Bool
  | some n => decide (n ≤ 3)
  | none => false

/-- § 2: Ist die Person aus dem Gesetz ausgenommen? Eine feststehende Ausnahme (lit b bis h, lit d bis 3 Monate) ergibt `ja`,
    auch wenn die Wertung zu lit a offen ist; sonst entscheidet lit a (`ja` oder `offen`), dann die Lehrlingswertung, sonst
    `nein`. `ausbildung` zählt nur, wenn keine feste Ausnahme besteht und lit a nicht `ja` ist. -/
def Person.ausgenommen (p : Person) : Wertung :=
  let fest : Bool := p.vertragsbediensteter || p.landarbeiter || ausbildungAusgenommen p.ausbildungsbeschaeftigungDauerMonate ||
    p.oeffentlichRechtlich || p.eisenbahn || p.eigenregieGleichwertig || p.zweiLehrberufeNichtNurEinBetrieb
  if fest then .ja
  else oder p.angestelltentaetigkeit p.ausbildung

/-! ## Schlechtwetter (§ 3) -/

/-- Art der atmosphärischen Einwirkung (§ 3 Abs 1 lit a: „Regen, Schnee, Frost, Hitze und dergleichen“). -/
inductive Einwirkung where
  /-- Regen. -/
  | regen
  /-- Schnee. -/
  | schnee
  /-- Frost. -/
  | frost
  /-- Hitze: für Hitze gilt lit b nicht (Satz am Ende des Abs 1). -/
  | hitze
  /-- Eine andere Einwirkung („und dergleichen“). -/
  | andere
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Schlechtwetter. Lit a (Einwirkung so stark oder nachhaltig, dass die Arbeit nicht aufgenommen oder fortgesetzt oder
    nicht zugemutet werden kann) und lit b (Folgewirkungen) sind Wertungen; bei Hitze bleibt nur lit a (Lesart: „Dies gilt nicht
    in Bezug auf Hitze“ bezieht sich auf lit b). -/
def schlechtwetter (art : Einwirkung) (litA litB : Wertung) : Wertung :=
  match art with
  | .hitze => litA
  | _ => oder litA litB

/-! ## Anspruchsprüfung (§§ 4 und 5) -/

/-- Gründe, aus denen feststeht, dass kein Anspruch besteht. -/
inductive Grund where
  /-- § 2: Die Person ist ausgenommen. -/
  | ausgenommenePerson
  /-- § 3: Kein Schlechtwetter. -/
  | keinSchlechtwetter
  /-- § 4 Abs 1: Kein Lohnausfall. -/
  | keinLohnausfall
  /-- § 5 Abs 4: gesetzlicher Feiertag. -/
  | feiertag
  /-- § 5 Abs 2 Satz 1: andere zumutbare Arbeit ohne Lohnschmälerung verweigert. -/
  | andereArbeitVerweigert
  /-- § 5 Abs 2 Satz 3: Verbleib auf der Arbeitsstelle trotz rechtmäßiger Anordnung verweigert. -/
  | verbleibVerweigert
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung: Anspruch, kein Anspruch mit Grund, oder ehrlich offen (nicht entschieden). -/
inductive Ergebnis where
  /-- Anspruch auf Schlechtwetterentschädigung für die ausgefallenen Stunden dieses Tages. -/
  | anspruch
  /-- Feststehend kein Anspruch. -/
  | keinAnspruch (g : Grund)
  /-- Nicht entschieden: eine Wertung ist offen oder die Geltung ist im Modell nicht entscheidbar. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Lage eines Arbeitnehmers an einem Tag. Alle Felder sind Pflichtfelder. -/
structure Lage where
  /-- Geltung für den Betrieb (§ 1). -/
  geltung : Geltung
  /-- Ausnahme nach § 2 (Wertung, siehe `Person.ausgenommen`). -/
  ausnahme : Wertung
  /-- Schlechtwetter nach § 3 (Wertung, siehe `schlechtwetter`). -/
  schlechtwetter : Wertung
  /-- § 4 Abs 1: Der Arbeitsausfall ist mit einem Lohnausfall verbunden. -/
  lohnausfall : Bool
  /-- Der Tag. -/
  tag : Datum
  /-- § 5 Abs 2 Satz 1: Eine andere Arbeit im Betrieb wurde ohne Lohnschmälerung angeordnet und vom Arbeitnehmer nicht
      verrichtet. -/
  andereArbeitVerweigert : Bool
  /-- § 5 Abs 2 Satz 1 und 2: Ist die andere Arbeit den körperlichen Fähigkeiten angemessen (zumutbar)? (Wertung.) -/
  andereArbeitZumutbar : Wertung
  /-- § 5 Abs 2 Satz 3: Anwesenheit auf der Arbeitsstelle angeordnet; `some m` mit `m` Minuten am Tag, `none` sonst. -/
  anwesenheitAngeordnetMin : Option Nat
  /-- § 5 Abs 2 Satz 3: Es stehen entsprechende Unterkünfte zur Verfügung. Eine festgestellte Tatsache: Ob eine Unterkunft
      „entsprechend“ ist, wertet das Modell nicht (siehe `## Nicht modelliert`). -/
  unterkunftVorhanden : Bool
  /-- Der Arbeitnehmer ist auf der Arbeitsstelle geblieben. -/
  verblieben : Bool

/-- § 5 Abs 2 Satz 3 letzter Halbsatz: Die Anwesenheit darf für nicht länger als drei Stunden im Tag und nur bei vorhandenen
    Unterkünften angeordnet werden (180 Minuten noch zulässig, 181 nicht mehr). -/
def anordnungRechtmaessig (minuten : Nat) (unterkunft : Bool) : Bool := decide (minuten ≤ 180) && unterkunft

/-- § 5 Abs 2 Satz 3: Der Anspruch geht verloren, wenn der Arbeitnehmer trotz rechtmäßiger Anordnung nicht verblieben ist. -/
def verbleibVerloren (l : Lage) : Bool :=
  match l.anwesenheitAngeordnetMin with
  | some m => anordnungRechtmaessig m l.unterkunftVorhanden && !l.verblieben
  | none => false

/-- § 5 Abs 4: Feiertage nach § 7 Abs 2 ARG (die dreizehn Feiertage; Lesart: „gesetzliche Feiertage“ bedeutet diese). -/
def istFeiertag (d : Datum) : Bool := ARG.Feiertage.istFeiertag d

/-- Die Tatsachen, aus denen feststeht, dass kein Anspruch besteht (ohne Wertungen), in der Prüfreihenfolge. -/
def feststehenderGrund (l : Lage) : Option Grund :=
  if !l.lohnausfall then some .keinLohnausfall
  else if istFeiertag l.tag then some .feiertag
  else if verbleibVerloren l then some .verbleibVerweigert
  else none

/-- Der Verlust wegen verweigerter anderer Arbeit als Wertung: nur wenn die Arbeit angeordnet und verweigert wurde, hängt er an
    der Zumutbarkeit (§ 5 Abs 2 Satz 1 und 2). -/
def arbeitVerlust (l : Lage) : Wertung := und (ofBool l.andereArbeitVerweigert) l.andereArbeitZumutbar

/-- **Die praktische Antwort** („Feststehend schlägt offen“): feststehende Tatsachen (`feststehenderGrund`) gehen vor; sonst werden
    Geltung (`alsWertung`, offen bei nicht erfasster Geltung), nicht ausgenommen, Schlechtwetter und kein Verlust wegen verweigerter
    Arbeit nach Kleene verknüpft. Ein feststehendes „nein“ aus einer Wertung schlägt auch eine offene Geltung. -/
def anspruchW (l : Lage) : Wertung :=
  if feststehenderGrund l ≠ none then .nein
  else und l.geltung.alsWertung (und (nicht l.ausnahme) (und l.schlechtwetter (nicht (arbeitVerlust l))))

/-- Prüfung mit Grund. Feststehende Tatsachen zuerst (`feststehenderGrund`), dann die Wertungen: eine feststehende Ausnahme, ein
    feststehend fehlendes Schlechtwetter oder ein feststehender Verlust ergeben „kein Anspruch“ mit ihrem Grund; sind alle
    Voraussetzungen `ja` und ist die Geltung erfasst, besteht der Anspruch; sonst `offen`. -/
def pruefe (l : Lage) : Ergebnis :=
  match feststehenderGrund l with
  | some g => .keinAnspruch g
  | none =>
    if l.ausnahme = .ja then .keinAnspruch .ausgenommenePerson
    else if l.schlechtwetter = .nein then .keinAnspruch .keinSchlechtwetter
    else if arbeitVerlust l = .ja then .keinAnspruch .andereArbeitVerweigert
    else if l.geltung = .erfasst && l.ausnahme = .nein && l.schlechtwetter = .ja && arbeitVerlust l = .nein then .anspruch
    else .offen

/-- Die Lage als Verfeinerbares: nur die Wertungen verfeinern sich, der Rest ist gleich. Für die Monotonie wird `anspruchW` als
    Funktion der drei Wertungen gelesen (Ausnahme, Schlechtwetter, Zumutbarkeit) bei festen Tatsachen. -/
def anspruchWAus (fest : Bool) (geltungW : Wertung) (verweigert : Bool) :
    Wertung × Wertung × Wertung → Wertung :=
  fun p =>
    if fest then .nein
    else und geltungW (und (nicht p.1) (und p.2.1 (nicht (und (ofBool verweigert) p.2.2))))

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man Ausnahme, Schlechtwetter oder Zumutbarkeit, verfeinert sich das Ergebnis der
    Anspruchsprüfung (`Monoton.bestimmt_bleibt`: Entschiedenes ändert sich nicht mehr). -/
theorem anspruchW_monoton (fest : Bool) (geltungW : Wertung) (verweigert : Bool) :
    Monoton (anspruchWAus fest geltungW verweigert) := by
  intro a a' h
  obtain ⟨h1, h2, h3⟩ := h
  unfold anspruchWAus
  cases fest
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
      (und_mono (nicht_mono h1) (und_mono h2 (nicht_mono (und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) h3))))
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- Die Wertungsfunktion `anspruchW` ist die Funktion `anspruchWAus` an den Wertungen der Lage. -/
theorem anspruchW_eq (l : Lage) :
    anspruchW l = anspruchWAus (decide (feststehenderGrund l ≠ none)) l.geltung.alsWertung l.andereArbeitVerweigert
      (l.ausnahme, l.schlechtwetter, l.andereArbeitZumutbar) := by
  unfold anspruchW anspruchWAus arbeitVerlust
  by_cases h : feststehenderGrund l ≠ none <;> simp [h]

/-- **Satz (Verträglichkeit, Teil 1):** Ein Anspruch in `pruefe` bedeutet `ja` in `anspruchW`. -/
theorem pruefe_anspruch_ja (l : Lage) (h : pruefe l = .anspruch) : anspruchW l = .ja := by
  have h' := h
  unfold pruefe at h
  cases hg : feststehenderGrund l with
  | some g => simp [hg] at h
  | none =>
    simp only [hg] at h
    unfold anspruchW
    rw [hg]
    simp only [ne_eq, not_true_eq_false, ↓reduceIte]
    by_cases h1 : l.ausnahme = .ja
    · simp [h1] at h
    by_cases h2 : l.schlechtwetter = .nein
    · simp [h1, h2] at h
    by_cases h3 : arbeitVerlust l = .ja
    · simp [h1, h2, h3] at h
    simp only [h1, h2, h3, ↓reduceIte] at h
    by_cases h4 : (l.geltung = .erfasst && l.ausnahme = .nein && l.schlechtwetter = .ja && arbeitVerlust l = .nein) = true
    · simp only [Bool.and_eq_true, decide_eq_true_eq] at h4
      obtain ⟨⟨⟨g1, g2⟩, g3⟩, g4⟩ := h4
      rw [g2, g3, g4, g1]
      decide
    · simp [h4] at h

/-- **Satz (Verträglichkeit, Teil 2):** Ein feststehender Ausschluss in `pruefe` bedeutet `nein` in `anspruchW`. -/
theorem pruefe_kein_anspruch_nein (l : Lage) (g : Grund) (h : pruefe l = .keinAnspruch g) : anspruchW l = .nein := by
  unfold pruefe at h
  unfold anspruchW
  cases hg : feststehenderGrund l with
  | some g' => simp
  | none =>
    simp only [hg] at h
    simp only [ne_eq, not_true_eq_false, ↓reduceIte]
    generalize arbeitVerlust l = v at h ⊢
    generalize l.geltung = ge at h ⊢
    generalize l.ausnahme = a at h ⊢
    generalize l.schlechtwetter = s at h ⊢
    cases ge <;> cases a <;> cases s <;> cases v <;> first | decide | (simp at h)

/-- **Satz (Verträglichkeit, Teil 3):** Ist das Ergebnis von `pruefe` offen, ist die praktische Antwort nicht `ja`. -/
theorem pruefe_offen_nicht_ja (l : Lage) (h : pruefe l = .offen) : anspruchW l ≠ .ja := by
  intro hja
  have key : pruefe l = .anspruch := by
    unfold anspruchW at hja
    unfold pruefe
    cases hg : feststehenderGrund l with
    | some g => simp [hg] at hja
    | none =>
      simp only [hg, ne_eq, not_true_eq_false, ↓reduceIte] at hja ⊢
      generalize arbeitVerlust l = v at hja ⊢
      generalize l.geltung = g at hja ⊢
      generalize l.ausnahme = a at hja ⊢
      generalize l.schlechtwetter = s at hja ⊢
      revert hja
      cases g <;> cases a <;> cases s <;> cases v <;> decide
  rw [key] at h
  exact absurd h (by decide)

/-- **Satz (Feststehend schlägt offen, für jede Lage):** An einem gesetzlichen Feiertag ist die praktische Antwort `nein`, was auch
    immer die Wertungen sind. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem anspruchW_feiertag_nein_allgemein (l : Lage) (h : istFeiertag l.tag = true) : anspruchW l = .nein := by
  unfold anspruchW feststehenderGrund
  by_cases h1 : l.lohnausfall = false <;> simp [h1, h]

/-- **Satz (Feststehend schlägt offen, für jede Lage):** Ohne Lohnausfall ist die praktische Antwort `nein`, was auch immer die
    Wertungen sind. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem anspruchW_keinLohnausfall_nein_allgemein (l : Lage) (h : l.lohnausfall = false) : anspruchW l = .nein := by
  unfold anspruchW feststehenderGrund
  simp [h]

/-- **Satz:** Die Geltung ist nie `nein`: `alsWertung` liefert `ja` oder `offen`, für jeden Betrieb. -/
theorem geltung_nie_nein (g : Geltung) : g.alsWertung ≠ .nein := by cases g <;> decide

/-! ## Rechtsprechung: Vorrang des allgemeinen Arbeitsausfalls (RS0058741) -/

/-- Rechtsprechungssatz (OGH 4 Ob 21/77, RS0058741): Bei einem Arbeitsausfall wegen Schlechtwetters und gleichzeitiger Krankheit
    eines einzelnen Arbeitnehmers geht der allgemeine Ausfall vor. Der Ausgang: Schlechtwetterentschädigung oder Krankenstand. -/
inductive Verhinderung where
  /-- Der allgemeine Arbeitsausfall (Schlechtwetter) geht vor: Schlechtwetterentschädigung. -/
  | allgemeinerAusfall
  /-- Krankenstand des einzelnen Arbeitnehmers. -/
  | krankenstand
  /-- Weder noch. -/
  | keine
  deriving DecidableEq, Repr

/-- Rechtsprechungssatz (RS0058741 und RS0052182): „zu prüfen, ob der wegen Krankheit an der Arbeit verhinderte Arbeitnehmer ohne diese
    Krankheit gearbeitet oder Schlechtwetterentschädigung bezogen hätte.“ Bezieht der Arbeitnehmer ohne die Krankheit
    Schlechtwetterentschädigung (`ohneKrankheitEntschaedigung`), ist es der allgemeine Ausfall; sonst gilt die Krankheit, wenn er
    krank ist. -/
def verhinderung (krank ohneKrankheitEntschaedigung : Bool) : Verhinderung :=
  if ohneKrankheitEntschaedigung then .allgemeinerAusfall
  else if krank then .krankenstand
  else .keine

/-- **Satz (Rechtsprechung, RS0058741):** Wäre ohne die Krankheit Schlechtwetterentschädigung bezogen worden, geht der allgemeine
    Ausfall vor, ob der Arbeitnehmer krank ist oder nicht. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem vorrang_allgemeiner_ausfall (krank : Bool) :
    verhinderung krank true = .allgemeinerAusfall := by
  simp [verhinderung]

/-! ## Beispiele und Grenzen -/

/-- Eine Lage mit Anspruch: erfasster Betrieb, Schlechtwetter ja, keine Ausnahme, Lohnausfall, ein Werktag (Dienstag, 15. 12. 2026; § 4 in der Fassung ab 1. 11. 2026). -/
def musterAnspruch : Lage where
  geltung := .erfasst
  ausnahme := .nein
  schlechtwetter := .ja
  lohnausfall := true
  tag := ⟨2026, 12, 15⟩
  andereArbeitVerweigert := false
  andereArbeitZumutbar := .nein
  anwesenheitAngeordnetMin := none
  unterkunftVorhanden := false
  verblieben := false

/-- Nicht-Leerheit: Das Muster hat Anspruch, und die Wertung sagt `ja`. -/
theorem muster_anspruch : pruefe musterAnspruch = .anspruch ∧ anspruchW musterAnspruch = .ja := by decide

/-- § 5 Abs 4: Am gesetzlichen Feiertag (8. Dezember 2026) besteht kein Anspruch, am Tag danach schon. -/
theorem feiertag_grenze :
    pruefe { musterAnspruch with tag := ⟨2026, 12, 8⟩ } = .keinAnspruch .feiertag ∧
    pruefe { musterAnspruch with tag := ⟨2026, 12, 9⟩ } = .anspruch := by decide

/-- § 4 Abs 1: Ohne Lohnausfall kein Anspruch. -/
theorem keinLohnausfall_grund : pruefe { musterAnspruch with lohnausfall := false } = .keinAnspruch .keinLohnausfall := by decide

/-- § 5 Abs 2 Satz 3: Anordnung bis 180 Minuten mit Unterkunft ist rechtmäßig, 181 Minuten nicht; wer dann nicht bleibt, verliert nur
    im ersten Fall den Anspruch. -/
theorem verbleib_grenze :
    pruefe { musterAnspruch with anwesenheitAngeordnetMin := some 180, unterkunftVorhanden := true, verblieben := false }
      = .keinAnspruch .verbleibVerweigert ∧
    pruefe { musterAnspruch with anwesenheitAngeordnetMin := some 181, unterkunftVorhanden := true, verblieben := false }
      = .anspruch ∧
    pruefe { musterAnspruch with anwesenheitAngeordnetMin := some 180, unterkunftVorhanden := false, verblieben := false }
      = .anspruch ∧
    pruefe { musterAnspruch with anwesenheitAngeordnetMin := some 180, unterkunftVorhanden := true, verblieben := true }
      = .anspruch := by decide

/-- § 5 Abs 2 Satz 1: Verweigert der Arbeitnehmer eine zumutbare andere Arbeit, verliert er den Anspruch; ist die Zumutbarkeit
    offen, ist das Ergebnis offen, und ist die Arbeit nicht zumutbar, bleibt der Anspruch. -/
theorem andere_arbeit :
    pruefe { musterAnspruch with andereArbeitVerweigert := true, andereArbeitZumutbar := .ja } = .keinAnspruch .andereArbeitVerweigert ∧
    pruefe { musterAnspruch with andereArbeitVerweigert := true, andereArbeitZumutbar := .offen } = .offen ∧
    pruefe { musterAnspruch with andereArbeitVerweigert := true, andereArbeitZumutbar := .nein } = .anspruch := by decide

/-- Feststehend schlägt offen: Am Feiertag ist die Antwort „nein“, auch bei offenen Wertungen (ohne Lohnausfall:
    `anspruchW_keinLohnausfall_nein`). -/
theorem anspruchW_feiertag_nein :
    anspruchW { musterAnspruch with tag := ⟨2026, 12, 8⟩, schlechtwetter := .offen, ausnahme := .offen } = .nein := by decide

/-- Feststehend schlägt offen (Lohnausfall). -/
theorem anspruchW_keinLohnausfall_nein :
    anspruchW { musterAnspruch with lohnausfall := false, schlechtwetter := .offen, andereArbeitZumutbar := .offen } = .nein := by
  decide

/-- Bei offener Wertung bleibt auch das Ergebnis offen. -/
theorem offen_bleibt_offen : pruefe { musterAnspruch with schlechtwetter := .offen } = .offen ∧
    anspruchW { musterAnspruch with schlechtwetter := .offen } = .offen := by decide

/-- Ein Betrieb außerhalb des Katalogs ergibt bei sonst erfüllten Voraussetzungen „offen“, nie „nein“ (Abs 4: Verordnung nicht
    modelliert); ein feststehender Ausschlussgrund wie ein Feiertag schlägt das (siehe `anspruchW_feiertag_nein_allgemein`). -/
theorem betrieb_nicht_im_katalog :
    pruefe { musterAnspruch with geltung := geltung .sonstige false false } = .offen ∧
    pruefe { musterAnspruch with geltung := geltung .dachdecker false false } = .anspruch := by decide

/-- § 1 Abs 1 und 5: Katalogbetrieb, ausdrückliche Ausnahmen und Überlassung. -/
theorem geltung_faelle :
    geltung .hochTiefbau false false = .erfasst ∧ geltung .stahlbrueckenbau false false = .nichtImKatalog ∧
    geltung .lueftungsGalanteriespengler false false = .nichtImKatalog ∧ geltung .sonstige false true = .erfasst ∧
    geltung .zimmerei true false = .metalltechnik := by decide

/-- § 3 Abs 1: Bei Hitze zählt nur lit a: Sind die Folgewirkungen (lit b) `ja`, aber lit a `nein`, ist es bei Hitze kein Schlechtwetter. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem schlechtwetter_hitze_nur_lit_a (a b : Wertung) : schlechtwetter .hitze a b = a := rfl

/-- **Satz:** Bei jeder Einwirkung außer Hitze genügt eine der beiden Türen (`oder`). (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem schlechtwetter_nicht_hitze (art : Einwirkung) (h : art ≠ .hitze) (a b : Wertung) :
    schlechtwetter art a b = oder a b := by
  cases art <;> simp_all [schlechtwetter]

/-- § 3 Abs 1 lit b: Bei Regen genügt die Folgewirkung allein. -/
theorem schlechtwetter_regen_lit_b : schlechtwetter .regen .nein .ja = .ja ∧ schlechtwetter .hitze .nein .ja = .nein := by decide

/-- Muster einer Person ohne jede Ausnahme (alle Tatsachen `false`, Wertungen `nein`). -/
def musterPerson : Person where
  angestelltentaetigkeit := .nein
  vertragsbediensteter := false
  landarbeiter := false
  ausbildungsbeschaeftigungDauerMonate := none
  oeffentlichRechtlich := false
  eisenbahn := false
  eigenregieGleichwertig := false
  zweiLehrberufeNichtNurEinBetrieb := false
  ausbildung := .nein

/-- § 2 lit d: Eine Ausbildungsbeschäftigung von drei Monaten Dauer ist noch ausgenommen, eine von vier Monaten nicht mehr; ohne
    Ausbildungsbeschäftigung keine Ausnahme. -/
theorem ausbildung_grenze :
    ({ musterPerson with ausbildungsbeschaeftigungDauerMonate := some 3 }).ausgenommen = .ja ∧
    ({ musterPerson with ausbildungsbeschaeftigungDauerMonate := some 4 }).ausgenommen = .nein ∧
    musterPerson.ausgenommen = .nein := by decide

/-- § 2: Eine feststehende Ausnahme (Vertragsbediensteter) gilt auch, wenn lit a offen ist; ohne feste Ausnahme bleibt die offene
    lit a offen. -/
theorem ausnahme_fest_schlaegt_offen :
    ({ musterPerson with vertragsbediensteter := true, angestelltentaetigkeit := .offen }).ausgenommen = .ja ∧
    ({ musterPerson with angestelltentaetigkeit := .offen }).ausgenommen = .offen := by decide

/-- Lehrling ohne die Fälle der lit d und h: Der Wortlaut spricht gegen eine Ausnahme, RS0052174 (Altfassung) dafür; das Modell
    entscheidet nicht, die Wertung bleibt offen (siehe `## Spannungen`). -/
theorem ausnahme_lehrling_offen :
    ({ musterPerson with ausbildung := .offen }).ausgenommen = .offen := by decide

/-- Eine Person, die vorwiegend Angestelltentätigkeit verrichtet, ist ausgenommen (lit a), ebenso jede der Ausnahmen b, c, e, f, g und h für sich. -/
theorem jede_ausnahme_wirkt :
    ({ musterPerson with angestelltentaetigkeit := .ja }).ausgenommen = .ja ∧
    ({ musterPerson with vertragsbediensteter := true }).ausgenommen = .ja ∧
    ({ musterPerson with landarbeiter := true }).ausgenommen = .ja ∧
    ({ musterPerson with oeffentlichRechtlich := true }).ausgenommen = .ja ∧
    ({ musterPerson with eisenbahn := true }).ausgenommen = .ja ∧
    ({ musterPerson with eigenregieGleichwertig := true }).ausgenommen = .ja ∧
    ({ musterPerson with zweiLehrberufeNichtNurEinBetrieb := true }).ausgenommen = .ja := by decide

/-- Ausnahme in der Anspruchsprüfung: Die Person ist ausgenommen, kein Anspruch. -/
theorem ausnahme_in_pruefung :
    pruefe { musterAnspruch with ausnahme := musterPerson.ausgenommen } = .anspruch ∧
    pruefe { musterAnspruch with ausnahme := ({ musterPerson with landarbeiter := true }).ausgenommen }
      = .keinAnspruch .ausgenommenePerson := by decide

end AustrianLawLean.BSchEG.Anspruch

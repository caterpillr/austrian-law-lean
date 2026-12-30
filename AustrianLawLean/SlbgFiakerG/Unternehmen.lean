import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Fiakergesetz: vorübergehende Tätigkeit, Verlässlichkeit, Untersagung des Lenkens, Geldstrafe

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Fiakergesetz (Salzburg; Gesetzesnummer 10000905), Fassung in Kraft am 30. Dezember 2026, abgerufen am
29. Dezember 2026. Dokumentnummern der modellierten Stellen (Fassung in Kraft): § 3 `LSB40019495`, § 4 `LSB40019496`,
§ 5 `LSB12010194`, § 12 `LSB40002427`.

**§ 3 Abs 1 (Wortlaut):** „Die entgeltliche Beförderung von Personen mit Fuhrwerken ist nur auf Grund einer Bewilligung gemäß § 4 zulässig.“

**§ 3 Abs 2 (Wortlaut, Auszug):** „… bedürfen zur Ausübung dieser Tätigkeiten bei Gegenseitigkeit dann keiner Bewilligung
gemäß Abs 1, wenn sie bloß vorübergehend durch einen Zeitraum von höchstens zwei Wochen im Kalenderjahr erfolgt.“

**§ 5 Abs 3 (Wortlaut, Auszug):** „Die Behörde hat Personen das Lenken von Fuhrwerken im Rahmen von Fiaker- oder
Pferdemietwagenunternehmen zu untersagen, wenn eine der folgenden Bestrafungen vorliegt:“ Dann: „Die erstmalige Untersagung
ist zu befristen.“ Und: „Bei neuerlicher Bestrafung gemäß lit. a oder b hat die Untersagung unbefristet zu erfolgen“, wenn
nicht besondere Umstände anzunehmen sind.

**§ 12 Abs 2 (Wortlaut):** „Verwaltungsübertretungen gemäß Abs. 1 sind mit Geldstrafe bis 3.700 € zu ahnden.“

## Lesarten

* **Zwei Wochen (Lesart):** Alle Tage der Tätigkeit im Kalenderjahr zählen, auch Sonn- und Feiertage; `tageImJahr ≤ 14`
  ist die Grenze „höchstens zwei Wochen“. „Durch einen Zeitraum“ kann auch einen einzigen zusammenhängenden Zeitraum meinen: Bei
  verstreuten Tagen (`einZeitraum` falsch) ist ein sonst mögliches „ja“ deshalb `offen` (`fiaker_gast_verstreut`).
* **Begünstigte (Lesart):** § 3 Abs 3 erstreckt Abs 2 auf begünstigte Staatsangehörige. Die aufrechte Bewilligung eines anderen
  Bundeslandes bleibt Voraussetzung; ob der Kreis der Begünstigten sie ersetzt, sagt der Text nicht. Das Modell nimmt die
  Bewilligung als Eingabe, die für beide Gruppen gleich gilt.
* **Hinreichende Bedingung (Lesart):** „hat … zu untersagen, wenn …“ nennt in § 5 Abs 3 einen Grund, der die Untersagung
  verlangt. Dass ohne ihn nicht untersagt wird, sagt der Text nicht; daher steht dort `offen`, nicht `nein`.
* **Zählung der Strafen (Lesart):** Die Zahl der rechtskräftigen Strafen wegen „schwerwiegender“ Übertretungen wird als
  Eingabe übernommen; die Beurteilung der Schwere liegt bei der Behörde und ist nicht im Modell.
* **Befristung (Lesart):** „zu befristen“ sagt nicht, wie lange. Die Länge ist nicht modelliert; das Ergebnis heißt nur
  `befristet`.
* **Ausschlussgründe der Verlässlichkeit (Lesart):** § 4 Abs 2 nennt Fälle, in denen die Verlässlichkeit „nicht gegeben“ ist.
  Ob die Liste abschließend ist, sagt der Paragraph nicht. `nein` heißt daher nur: kein Ausschlussgrund aus lit a bis d steht fest.

* **Anzeige (§ 3 Abs 2 Satz 2, Lesart):** Die Anzeige an die Landesregierung ist spätestens eine Woche vor Beginn fällig
  (`anzeigeRechtzeitig`). Der Satz nennt keine Folge für die Ausnahme; `gastregelGreift` hängt deshalb nicht von ihr ab.
  Liegt der letzte Tag an einem Wochenende, rückt er nach keiner Lesart näher an den Beginn.

## Nicht modelliert

* @nicht-modelliert 10000905/p3/abs1: Bewilligungspflicht selbst (nur die Ausnahme ist gerechnet)
* @nicht-modelliert 10000905/p3/abs2/satz3: Anwendung des § 5
* @nicht-modelliert 10000905/p3/abs3/satz2: Anwendung des BQ-AnerG bei Dienstleistungsfreiheit
* @nicht-modelliert 10000905/p3/abs4: Pferdemietwagen als landwirtschaftliches Nebengewerbe (eigene Ausnahme)
* @nicht-modelliert 10000905/p4/abs1: Voraussetzungen der Bewilligung außer der Verlässlichkeit
* @nicht-modelliert 10000905/p4/abs3-5: sachliche Voraussetzungen, Anhörung, Zahl der Fuhrwerke
* @nicht-modelliert 10000905/p5/abs1-2: Voraussetzungen und Prüfung der Lenker
* @nicht-modelliert 10000905/p5/abs3/s1/satz2: Nachschulung als Bedingung des Fristablaufs (‚kann‘)
* @nicht-modelliert 10000905/p5/abs4: Mitteilung der Strafen an die Behörde
* @nicht-modelliert 10000905/p12/abs1: Tatbestände der Verwaltungsübertretung
* § 3 Abs 2 Satz 3: Die Ausübung ist nach § 5 zu behandeln (Lenker, Kenntnisse); nicht modelliert.
* § 3 Abs 3 Satz 2: bei Ausübung im Rahmen der Dienstleistungsfreiheit gilt der 3. Abschnitt des BQ-AnerG; nicht modelliert.
* § 3 Abs 4: Pferdemietwagenunternehmen als landwirtschaftliches Nebengewerbe brauchen keine Bewilligung nach Abs 1; nicht
  modelliert (eigene Ausnahme, die das Ergebnis ändert).
* § 4 Abs 1 lit a bis d und Abs 3 (sachliche Voraussetzungen, Verordnung der Landesregierung), Abs 4 (Anhörung), § 4 Abs 1 lit d
  und § 8 (fachliche Befähigung), § 5 Abs 1 und 2 (Kenntnisse, Prüfung), § 6 (Stellvertretung), § 7 (Erlöschen, Fortbetrieb),
  § 9 (Standplätze), § 10 (Betriebs- und Beförderungsordnung, Höchsttarife; Fassung seit 1. Juni 2026), § 11 (Pferdemietwagen),
  § 13 und § 13a.
* § 14 Abs 2 (Lenker beim Inkrafttreten) und § 15 Abs 7 (Wirkung rechtskräftiger Bescheide seit 2014).
* § 5 Abs 3 Satz 2 (Nachschulung als Bedingung des Fristablaufs) und die Länge der Frist.
* § 12 Abs 1 (Tatbestände der Verwaltungsübertretung) und die Verjährung; nur die Obergrenze des Abs 2 ist modelliert.
* § 14 (Berechtigungen nach dem Gelegenheitsverkehrs-Gesetz 1952 und der Gewerbeordnung 1973 gelten als Unternehmerbewilligungen).

## Geltungsbeginn

Die Funktionen mit `…Am` nehmen einen `stichtag` und geben vor dem Beginn der geprüften Fassung `offen`, nie die heutige
Regel. Geprüft ist der Wortlaut der Fassung in Kraft am 30. Dezember 2026. Für § 3 Abs 2 und § 4 Abs 2 wird der Beginn mit
1. August 2010 angesetzt (§ 15 Abs 4 nennt § 4 Abs 2 in der Fassung LGBl. Nr. 51/2010). Für § 3 Abs 2 ist das nicht vollständig
verglichen: die Fassung vor 2010 wurde nicht gelesen. Die Änderung LGBl. Nr. 35/2017 (§ 15 Abs 8) betrifft nach dem Wortlaut
§ 3 Abs 3, § 4 Abs 1 und § 8 Abs 6, nicht diese Absätze. § 5 Abs 3 gilt seit dem Inkrafttreten am 1. Juni 1995 (§ 15 Abs 1).
§ 12 Abs 2 gilt in der Fassung seit 1. Jänner 2002 (LGBl. Nr. 46/2001, § 15 Abs 3).

## Rechtsprechung

Die Suche im RIS nach „Fiakergesetz“ (Vwgh, Lvwg, Vfgh) fand keinen Rechtssatz zu diesem Gesetz (Stand 29. Dezember 2026).
Das Modell folgt dem Wortlaut.

## Befunde

* **Gastfahrt nur mit auswärtiger Bewilligung:** Ohne aufrechte auswärtige Bewilligung greift die Ausnahme nie (`nein`).
  Über 14 Tage greift sie nie (`nein`), auch wenn die Gegenseitigkeit offen ist. Nur mit Bewilligung, Gegenseitigkeit und
  höchstens 14 zusammenhängenden Tagen greift sie (`ja`).
* **Zwei Gründe verlangen die Untersagung:** Zwei rechtskräftige Strafen als Lenker oder eine Verurteilung als Lenker machen
  die Untersagung vorgeschrieben (`ja`). Bei einer Strafe allein steht nichts fest (`offen`).
* **Befristung:** Die erstmalige Untersagung ist befristet. Nach neuerlicher Bestrafung ist sie unbefristet, nur wenn besondere
  Umstände ausdrücklich nicht anzunehmen sind (`wiedererlangt = nein`); bei `ja` oder `offen` bleibt die Dauer offen.
-/

-- Modultabelle: § 3 Abs 2 und 3 Salzburger Fiakergesetz (vorübergehende Tätigkeit), § 4 Abs 2 (Ausschluss der Verlässlichkeit), § 5 Abs 3 (Untersagung des Lenkens), § 12 Abs 2 (Geldstrafe bis 3.700 Euro) | `fiaker_gast_grenze_14_15`, `gast_ueber_14_nie`, `verl_getilgt_kein_ausschluss`, `fiaker_untersagung_grenze`, `fiaker_geldstrafe_grenze`, `fiaker_anzeige_eine_woche`

namespace AustrianLawLean.SlbgFiakerG.Unternehmen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Tatsachen und Wertungen für die vorübergehende Tätigkeit nach § 3 Abs 2 und 3. Alle Felder sind Pflicht, es gibt keine Voreinstellung. -/
structure Gastfall where
  /-- Aufrechte Bewilligung eines anderen Bundeslandes nach vergleichbaren Vorschriften (§ 3 Abs 2; nach Abs 3 gilt das ebenso für begünstigte Staatsangehörige). Eine Wertung, weil „vergleichbar“ beurteilt werden muss. -/
  auswaertigeBewilligung : Wertung
  /-- Gegenseitigkeit (§ 3 Abs 2): eine Rechtsfrage, daher eine Wertung. -/
  gegenseitigkeit : Wertung
  /-- Tage der Tätigkeit im Kalenderjahr (Lesart: alle Tage zählen). -/
  tageImJahr : Nat
  /-- Die Tage bilden einen zusammenhängenden Zeitraum. -/
  einZeitraum : Bool

/-- § 3 Abs 2 und 3: Greift die Ausnahme von der Bewilligungspflicht nach § 4 Abs 1? `nein`: die Ausnahme greift nicht (die
Bewilligung bleibt nötig, soweit nichts anderes gilt). Feststehende Gründe gehen vor: über 14 Tage ist es `nein`; sonst gilt
die Konjunktion aus auswärtiger Bewilligung und Gegenseitigkeit; bei nicht zusammenhängenden Tagen höchstens `offen`.
    @key 10000905/p3/abs2/satz1
    @key 10000905/p3/abs3/satz1 -/
def gastregelGreift (g : Gastfall) : Wertung :=
  if 14 < g.tageImJahr then nein
  else if g.einZeitraum then und g.auswaertigeBewilligung g.gegenseitigkeit
  else und (und g.auswaertigeBewilligung g.gegenseitigkeit) offen

/-- Beidseitige Grenze der zwei Wochen: 14 Tage mit Bewilligung und Gegenseitigkeit greifen, 15 Tage nicht mehr. -/
theorem fiaker_gast_grenze_14_15 :
    gastregelGreift ⟨ja, ja, 14, true⟩ = ja ∧ gastregelGreift ⟨ja, ja, 15, true⟩ = nein := by
  decide

/-- Feststehend schlägt offen: über 14 Tage ist die Ausnahme ausgeschlossen, auch wenn die Gegenseitigkeit offen ist. -/
theorem fiaker_gast_feststehend_schlaegt_offen :
    gastregelGreift ⟨ja, offen, 15, true⟩ = nein := by
  decide

/-- Verstreute Tage: kein sicheres „ja“, aber ein feststehendes „nein“ bleibt. -/
theorem fiaker_gast_verstreut :
    gastregelGreift ⟨ja, ja, 14, false⟩ = offen ∧ gastregelGreift ⟨ja, nein, 14, false⟩ = nein := by
  decide

/-- Über 14 Tage greift die Ausnahme nie. -/
theorem gast_ueber_14_nie (g : Gastfall) (h : 14 < g.tageImJahr) : gastregelGreift g = nein := by
  simp [gastregelGreift, h]

example : gastregelGreift ⟨ja, ja, 30, true⟩ = nein := gast_ueber_14_nie _ (by decide)

/-- Ohne auswärtige Bewilligung greift die Ausnahme nie. -/
theorem gast_ohne_bewilligung_nie (g : Wertung) (t : Nat) (z : Bool) : gastregelGreift ⟨nein, g, t, z⟩ = nein := by
  unfold gastregelGreift
  cases g <;> cases z <;> simp [und]

example : gastregelGreift ⟨nein, ja, 3, true⟩ = nein := gast_ohne_bewilligung_nie ja 3 true

/-- Beispiele: Ohne auswärtige Bewilligung greift die Ausnahme nie, auch bei Gegenseitigkeit; ist die Gegenseitigkeit ungeklärt,
bleibt es offen; ist die Bewilligung offen, bleibt es offen. -/
theorem fiaker_gast_beispiele :
    gastregelGreift ⟨nein, ja, 3, true⟩ = nein ∧ gastregelGreift ⟨ja, offen, 3, true⟩ = offen ∧
    gastregelGreift ⟨offen, ja, 3, true⟩ = offen := by
  decide

/-- Tatsachen nach § 4 Abs 2 lit a bis d. Alle Felder sind Pflicht. -/
structure Verlaesslichkeitsfakten where
  /-- lit a: gerichtliche Verurteilung zu einer drei Monate übersteigenden Freiheitsstrafe. -/
  freiheitsstrafeUeber3Monate : Bool
  /-- lit a: gerichtliche Verurteilung zu einer Geldstrafe von mehr als 180 Tagessätzen. -/
  tagessaetzeUeber180 : Bool
  /-- lit a: gerichtliche Verurteilung wegen Tierquälerei (§ 222 StGB). -/
  tierquaelerei : Bool
  /-- lit a: die Verurteilung ist weder getilgt noch der Beschränkung der Auskunft aus dem Strafregister (§ 6 Tilgungsgesetz 1972) unterworfen. -/
  nichtGetilgt : Bool
  /-- lit b: rechtskräftiger Entzug der Unternehmerbewilligung nach § 7 Abs 3. -/
  entzug : Bool
  /-- lit c: rechtskräftige Verwaltungsstrafen wegen schwerwiegender oder wiederholter Verstöße. Eine Wertung, weil „schwerwiegend“ und „wiederholt“ beurteilt werden müssen. -/
  verwaltungsstrafen : Wertung
  /-- lit d: vergleichbare Entscheidungen eines anderen Staates. -/
  auslaendisch : Wertung

/-- § 4 Abs 2: Ausschlussgrund der Verlässlichkeit aus lit a bis d. `ja`: ein Ausschlussgrund steht fest. `nein`: kein Ausschlussgrund
aus diesen Buchstaben steht fest (Lesart, siehe Kopf: der Text sagt nicht, ob die Liste abschließend ist). `offen`: nur eine
Wertung ist offen.
    @key 10000905/p4/abs2/satz1
    @key 10000905/p4/abs2/lita
    @key 10000905/p4/abs2/litb
    @key 10000905/p4/abs2/litc
    @key 10000905/p4/abs2/litd -/
def verlaesslichkeitAusgeschlossen (f : Verlaesslichkeitsfakten) : Wertung :=
  oder (ofBool (f.nichtGetilgt && (f.freiheitsstrafeUeber3Monate || f.tagessaetzeUeber180 || f.tierquaelerei)))
    (oder (ofBool f.entzug) (oder f.verwaltungsstrafen f.auslaendisch))

/-- Getilgte Verurteilung löst lit a nicht aus; eine Verurteilung über der Schwelle ohne Tilgung schon. -/
theorem verl_getilgt_kein_ausschluss :
    verlaesslichkeitAusgeschlossen ⟨true, false, false, false, false, nein, nein⟩ = nein ∧
    verlaesslichkeitAusgeschlossen ⟨true, false, false, true, false, nein, nein⟩ = ja := by
  decide

/-- Beispiele: eine offene Wertung in lit c macht den Ausschluss offen, nicht „nein“; ein Entzug schließt aus. -/
theorem verl_beispiele :
    verlaesslichkeitAusgeschlossen ⟨false, false, false, false, false, offen, nein⟩ = offen ∧
    verlaesslichkeitAusgeschlossen ⟨false, false, false, false, true, nein, nein⟩ = ja ∧
    verlaesslichkeitAusgeschlossen ⟨false, false, false, false, false, nein, nein⟩ = nein := by
  decide

/-- Tatsachen für § 5 Abs 3. Die Zahl zählt nur rechtskräftige Strafen wegen schwerwiegender Übertretungen der straßenverkehrs-
oder tierschutzrechtlichen Vorschriften als Lenker (lit a; Lesart der Zählung, siehe Kopf). Die Verurteilung als Lenker nach § 4
Abs 2 lit a (lit b) ist eine Tatsache. -/
structure Lenkerfall where
  verwaltungsstrafen : Nat
  /-- Verurteilung im Sinne des § 4 Abs 2 lit a (Schwellen erfüllt, weder getilgt noch beschränkte Auskunft) wegen einer als Lenker
  begangenen Tat; wer die Eingabe setzt, hat das geprüft. -/
  verurteilungAlsLenker : Bool

/-- § 5 Abs 3: Die Untersagung ist vorgeschrieben (`ja`), wenn lit a oder lit b vorliegt. Das ist nur ein hinreichender Grund
(„wenn“, Lesart); sonst sagt der Text nichts, daher `offen`, nicht `nein`.
    @key 10000905/p5/abs3/satz1
    @key 10000905/p5/abs3/lita
    @key 10000905/p5/abs3/litb -/
def untersagungVorgeschrieben (f : Lenkerfall) : Wertung :=
  if (decide (2 ≤ f.verwaltungsstrafen) || f.verurteilungAlsLenker) = true then ja else offen

/-- Grenze der Anzahl: zwei Strafen lösen aus, eine nicht (dann steht nichts fest); eine Verurteilung löst allein aus. -/
theorem fiaker_untersagung_grenze :
    untersagungVorgeschrieben ⟨2, false⟩ = ja ∧ untersagungVorgeschrieben ⟨1, false⟩ = offen ∧
    untersagungVorgeschrieben ⟨0, true⟩ = ja := by
  decide

/-- Länge der Untersagung nach ihrer Art. `befristet` heißt nur: mit Frist. Die Länge der Frist steht nicht im Gesetz. -/
inductive Dauer where
  /-- Mit einer Frist zu erlassen. -/
  | befristet
  /-- Ohne Frist zu erlassen. -/
  | unbefristet
  /-- Nicht entschieden: die besonderen Umstände sind offen. -/
  | offen
  deriving DecidableEq

instance : Verfeinerbar Dauer := Verfeinerbar.flach .offen

/-- § 5 Abs 3 Schlussteil: Die erstmalige Untersagung ist zu befristen. Nach einer neuerlichen Bestrafung ist sie unbefristet,
wenn nicht besondere Umstände anzunehmen sind, dass die Person wieder zuverlässig wird. `wiedererlangt` ist diese Wertung:
nur `nein` (es ist nicht anzunehmen) ergibt „unbefristet“; `ja` oder `offen` lassen die Dauer offen.
    @key 10000905/p5/abs3/s1/satz1
    @key 10000905/p5/abs3/s1/satz3 -/
def untersagungsDauer (neuerlicheBestrafung : Bool) (wiedererlangt : Wertung) : Dauer :=
  if neuerlicheBestrafung = false then .befristet
  else match wiedererlangt with
    | nein => .unbefristet
    | _ => .offen

/-- Eine entschiedene Wertung ändert nie ein schon entschiedenes Ergebnis. -/
theorem untersagungsDauer_monoton (n : Bool) : Monoton (untersagungsDauer n) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases n <;> simp [untersagungsDauer]

/-- Beispiele: Die erste Untersagung ist befristet; nach neuerlicher Bestrafung ohne besondere Umstände unbefristet; mit
besonderen Umständen offen. -/
theorem untersagungsDauer_beispiele :
    untersagungsDauer false nein = .befristet ∧ untersagungsDauer true nein = .unbefristet ∧
    untersagungsDauer true ja = .offen := by
  decide

/-- § 12 Abs 2: Die Geldstrafe für eine Verwaltungsübertretung nach Abs 1 ist höchstens 3.700 Euro, in Cent: 370 000.
Die Vorschrift nennt keine Wertsicherung; der Betrag gilt für die Fassung seit 1. Jänner 2002.
    @key 10000905/p12/abs2 -/
def geldstrafeFiakerInRahmen (cent : Nat) : Bool := decide (cent ≤ 370000)

/-- Grenze beidseitig: 3.700 Euro sind noch im Rahmen, 3.700,01 Euro nicht mehr. -/
theorem fiaker_geldstrafe_grenze : geldstrafeFiakerInRahmen 370000 = true ∧ geldstrafeFiakerInRahmen 370001 = false := by
  decide

/-! ## Fassungen nach Datum

Vor dem Geltungsbeginn der geprüften Fassung steht nichts fest (`offen`), nicht die heutige Regel. -/

/-- § 3 Abs 2 Satz 2: Ist die Anzeige an die Landesregierung spätestens eine Woche vor Beginn der Tätigkeit erfolgt? Vor dem
1. August 2010 `offen`.
    @key 10000905/p3/abs2/satz2 -/
def anzeigeRechtzeitig (angezeigt beginn : Datum) : Wertung :=
  if Datum.lt beginn ⟨2010, 8, 1⟩ then offen else ofBool (Datum.le (angezeigt.plusTage 7) beginn)

/-- Beginn 15. Juni 2026: die Anzeige am 8. Juni ist rechtzeitig, am 9. Juni nicht mehr. -/
theorem fiaker_anzeige_eine_woche :
    anzeigeRechtzeitig ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ = ja ∧ anzeigeRechtzeitig ⟨2026, 6, 9⟩ ⟨2026, 6, 15⟩ = nein ∧
    anzeigeRechtzeitig ⟨2010, 7, 1⟩ ⟨2010, 7, 31⟩ = offen := by decide +kernel

/-- § 3 Abs 2 in der Fassung seit 1. August 2010 (siehe Kopf; § 3 Abs 3 wurde 2017 neu gefasst, die Funktion hängt nicht davon ab). -/
def gastregelGreiftAm (stichtag : Datum) (g : Gastfall) : Wertung :=
  if Datum.lt stichtag ⟨2010, 8, 1⟩ then offen else gastregelGreift g

/-- § 4 Abs 2 in der Fassung seit 1. August 2010 (siehe Kopf). -/
def verlaesslichkeitAusgeschlossenAm (stichtag : Datum) (f : Verlaesslichkeitsfakten) : Wertung :=
  if Datum.lt stichtag ⟨2010, 8, 1⟩ then offen else verlaesslichkeitAusgeschlossen f

/-- § 5 Abs 3 seit dem Inkrafttreten des Gesetzes am 1. Juni 1995. -/
def untersagungVorgeschriebenAm (stichtag : Datum) (f : Lenkerfall) : Wertung :=
  if Datum.lt stichtag ⟨1995, 6, 1⟩ then offen else untersagungVorgeschrieben f

/-- § 5 Abs 3 Schlussteil (Dauer) seit dem Inkrafttreten am 1. Juni 1995. -/
def untersagungsDauerAm (stichtag : Datum) (neuerlicheBestrafung : Bool) (wiedererlangt : Wertung) : Dauer :=
  if Datum.lt stichtag ⟨1995, 6, 1⟩ then .offen else untersagungsDauer neuerlicheBestrafung wiedererlangt

example : untersagungsDauerAm ⟨1995, 5, 31⟩ false nein = .offen ∧ untersagungsDauerAm ⟨1995, 6, 1⟩ false nein = .befristet := by decide

/-- § 12 Abs 2 in der Fassung seit 1. Jänner 2002 (Geldstrafe bis 3.700 Euro). -/
def geldstrafeFiakerAm (stichtag : Datum) (cent : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then offen else ofBool (geldstrafeFiakerInRahmen cent)

/-- Beispiele: am 31. Juli 2010 steht nichts fest, am 1. August 2010 gilt die Regel; die Geldstrafe vor 2002 ist offen. -/
theorem fiaker_geltungsbeginn :
    gastregelGreiftAm ⟨2010, 7, 31⟩ ⟨ja, ja, 3, true⟩ = offen ∧
    gastregelGreiftAm ⟨2010, 8, 1⟩ ⟨ja, ja, 3, true⟩ = ja ∧
    verlaesslichkeitAusgeschlossenAm ⟨2010, 7, 31⟩ ⟨false, false, false, false, false, nein, nein⟩ = offen ∧
    untersagungVorgeschriebenAm ⟨1995, 5, 31⟩ ⟨2, false⟩ = offen ∧
    geldstrafeFiakerAm ⟨2001, 12, 31⟩ 370000 = offen ∧
    geldstrafeFiakerAm ⟨2002, 1, 1⟩ 370001 = nein := by
  decide

/-- Beginn am 1. August 2010: die Regel gilt schon. -/
example : anzeigeRechtzeitig ⟨2010, 7, 24⟩ ⟨2010, 8, 1⟩ = ja := by decide +kernel

end AustrianLawLean.SlbgFiakerG.Unternehmen

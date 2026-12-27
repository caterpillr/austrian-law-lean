import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StmkGVBG.Freistellung

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gem-VBG): Sonderurlaub, Karenzurlaub, Frühkarenz und Freistellungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
27. Dezember 2026.

**§ 49 Gem-VBG (LSB40026946, in Kraft seit 1. Jänner 2023).** Sonderurlaub „kann“ gewährt werden; Abs 2: volle Bezüge;
Abs 3: „nur gewährt werden, wenn keine zwingenden dienstlichen Erfordernisse entgegenstehen“.

**§ 50 Gem-VBG (LSB40027303, in Kraft seit 8. Juli 2023).** Abs 1: Karenzurlaub „kann“ gewährt werden, „wenn nicht zwingende
dienstliche Gründe entgegenstehen.“ Abs 3: Er „endet spätestens mit Ablauf des Kalendermonats, in dem er gemeinsam mit
früheren Karenzurlauben eine Gesamtdauer von zehn Jahren erreicht.“ Abs 4: Das gilt nicht für Karenzurlaube zur
Kinderbetreuung bis zum achten Lebensjahr, mit Rechtsanspruch oder kraft Gesetzes.

**§ 51 Gem-VBG (LSB40031453, in Kraft seit 16. Juli 2026).** Abs 2: Karenz nach MSchG und VKG bleibt zur Gänze wirksam.
Abs 3: „Die Zeit eines sonstigen Karenzurlaubs wird mit dem Tag des Wiederantritts des Dienstes zur Gänze für die
Vorrückung wirksam.“

**§ 52a Gem-VBG (LSB40031454, in Kraft seit 16. Juli 2026).** Abs 1: Frühkarenzurlaub von der Geburt „bis längstens zum Ende
des Beschäftigungsverbotes der Mutter“ im „Ausmaß von bis zu 31 Kalendertagen“, wenn „mit der Mutter in einer
Lebensgemeinschaft und der Mutter und dem Kind“ im gemeinsamen Haushalt. Abs 2: gleichgeschlechtliche Lebensgemeinschaft: ab
der Begründung des gemeinsamen Haushalts mit dem Kind unter zwei Jahren. Abs 3: Annahme oder unentgeltliche Pflege eines
Kindes unter zwei Jahren: ab diesem Tag. Abs 4: Meldung „spätestens eine Woche vor dem beabsichtigten Antritt bzw
spätestens am Tag der Annahme“.

**§ 55 Gem-VBG (LSB40031456, in Kraft seit 16. Juli 2026).** Abs 1 Z 3: Begleitung beim stationären Aufenthalt, „sofern das
Kind das 14. Lebensjahr noch nicht vollendet hat.“ Abs 3: je Kalenderjahr höchstens das Ausmaß einer Woche Dienstzeit. Abs 4:
eine weitere Woche, wenn der Anspruch „verbraucht“ ist, für das erkrankte Kind im gemeinsamen Haushalt, das „das 12.
Lebensjahr noch nicht überschritten hat“; „Für Kinder, für die erhöhte Familienbeihilfe“ gewährt wird, „entfällt diese
Altersgrenze.“ Abs 6: Umrechnung bei Änderung des Beschäftigungsausmaßes, Bruchteile auf volle Stunden aufgerundet.

**§ 55a Gem-VBG (LSB40031457, in Kraft seit 16. Juli 2026).** Familienhospizfreistellung höchstens drei Monate, Verlängerung bis
zu „sechs Monaten je Anlassfall, bei schwerst erkrankten Kindern von 12 Monaten“.

**§ 55b Gem-VBG (LSB40031459, in Kraft seit 16. Juli 2026).** Abs 1: Begleitung beim Rehabilitationsaufenthalt „für höchstens
vier Wochen pro Kalenderjahr“, Kind unter 14, Aufenthalt bewilligt, gegen Entfall des Entgelts. Abs 2: nicht beide Eltern
zugleich außer bei therapeutischer Notwendigkeit, dann zusammen höchstens vier Wochen; ein Teil mindestens eine Woche.

**§ 56 Gem-VBG (LSB40031460, in Kraft seit 16. Juli 2026).** Abs 1: Bei Kur ist Dienstbefreiung „zu gewähren“, wenn ein Träger die
Kosten trägt oder beiträgt, die Kur ärztlich angeordnet und überwacht wird und keine zwingenden dienstlichen Gründe
entgegenstehen; Abs 4: gilt als Abwesenheit wegen Krankheit.

**Geltungsbereich (§ 1, § 2):** Gemeinden und Gemeindeverbände im Land Salzburg ohne die Landeshauptstadt Salzburg, mit den Ausnahmen des § 1 Abs 4 und allfälliger Verordnungen nach § 2. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

§ 130 Abs 32: Die Fassungen der LGBl. Nr. 66/2026 gelten seit dem Tag nach der Kundmachung (laut RIS 16. Juli 2026). Jede
Funktion mit Stichtag gibt vor der genannten Fassung `none`: §§ 49 ab 1. Jänner 2023, 50 ab 8. Juli 2023, 51, 52a, 55, 55a,
55b, 56 ab 16. Juli 2026. Frühere Fassungen sind nicht modelliert. Für Personen in einer am 16. Juli 2026 laufenden
Bildungskarenz oder Bildungsteilzeit gelten nach § 130 Abs 32 alte Regeln weiter; diese betreffen die hier modellierten Stellen nicht.

## Lesarten

* **Lebensgemeinschaft (§ 52a Abs 1):** Der Text nennt nur die Lebensgemeinschaft; ob eine Ehe oder eingetragene Partnerschaft
  darunter fällt, sagt er nicht. Die Eingabe ist deshalb eine Wertung.
* **12. Lebensjahr (§ 55 Abs 4):** „noch nicht überschritten“ wie in der Steiermark gelesen
  (`StmkGVBG.Freistellung.zwoelftesNichtUeberschritten`).
* **Zweite Woche ohne Haushalt (§ 55 Abs 4 und 8):** Abs 8 nennt den Anspruch nach Abs 4 für das eigene erkrankte Kind auch ohne
  gemeinsamen Haushalt.
* **Zehn Jahre (§ 50 Abs 3):** Frühere Karenzurlaube werden in vollen Monaten eingegeben.
* **Eine Woche (§ 52a Abs 4):** sieben Tage vor dem Antritt; fällt der Tag auf keinen Werktag, ist `offen`.

## Befunde

* **Vorrückung (`sbg_vorrueckung_voll`):** Ein sonstiger Karenzurlaub zählt nach der Rückkehr ganz, in der Steiermark nach § 30a
  Abs 5 nur auf Antrag und zur Hälfte.
* **Begleitung eines Kindes (`sbg_begleitung_bis_vierzehn`):** Ohne erhöhte Familienbeihilfe trägt die Begleitung in Salzburg bis
  14, in der Steiermark bis 10 Jahre (dort ohne Grenze für ein behindertes Kind mit erhöhter Familienbeihilfe, § 30b Abs 1 Z 4
  lit b; insoweit reicht sie weiter als in Salzburg).

## Rechtsprechung

Abfragen (RIS, 27. 12. 2026, Rechtssätze der Justiz): ‚Sbg Gem-VBG §49‘, ‚§50‘, ‚§51‘, ‚§52a‘, ‚§55‘, ‚§55a‘, ‚§55b‘, ‚§56‘:
keine Treffer.

## Nicht modelliert

* § 49a (Dienstfreistellung bei außergewöhnlichen Verhältnissen), § 52 (Arbeitsplatz nach der Rückkehr).
@nicht-modelliert 20000153/p49/abs1: Gewährung aus wichtigen Gründen steht im Ermessen.
@nicht-modelliert 20000153/p49/abs2: Volle Bezüge während des Sonderurlaubs, ohne Voraussetzung oder Rechnung.
@nicht-modelliert 20000153/p50/abs2: Befristete Mitgliedschaft in zwischenstaatlichen Einrichtungen (Sonderfall mit Verweisen).
@nicht-modelliert 20000153/p52a/abs5: Vorzeitiges Ende mit Aufhebung des gemeinsamen Haushalts, ohne weiteres Merkmal.
@nicht-modelliert 20000153/p52a/abs6: Verweis auf die Behandlung der Karenz nach dem VKG.
@nicht-modelliert 20000153/p55/abs2: Liste der nahen Angehörigen; die Zugehörigkeit ist Eingabe `naherAngehoeriger`.
@nicht-modelliert 20000153/p55/abs5: Verbrauch tageweise, halbtageweise oder in vollen Stunden.
@nicht-modelliert 20000153/p55a/abs2: Dienstbetrieb und Verweise auf §§ 89 und 51 Abs 2.
@nicht-modelliert 20000153/p55a/abs3: Glaubhaftmachung und Bescheinigung.
@nicht-modelliert 20000153/p55a/abs4: Entscheidungsfristen der Behörde in Arbeitstagen.
@nicht-modelliert 20000153/p55b/abs3: Vorlage der Bewilligung.
@nicht-modelliert 20000153/p56/abs4: Die Freistellung gilt als Abwesenheit wegen Krankheit (Verweis auf deren Rechtsfolgen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 50, 51, 52a, 55, 55a, 55b, 56 Gem-VBG (Salzburg) | `sbg_vorrueckung_voll`, `sbg_begleitung_bis_vierzehn`

namespace AustrianLawLean.SbgGVBG.Freistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassungen der LGBl. Nr. 66/2026. -/
def seit2026 : Datum := ⟨2026, 7, 16⟩

/-! ## Sonderurlaub und Karenzurlaub (§§ 49, 50) -/

/-- § 49 Abs 3: Ist die Gewährung eines Sonderurlaubs zulässig? `nein` bei zwingenden dienstlichen Erfordernissen oder unangemessener Dauer; `ja` heißt nur
zulässig („kann“). `none` vor 2023.

@key 20000153/p49/abs3 -/
def sonderurlaubZulaessig (stichtag : Datum) (zwingend angemessen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none else some (Wertung.und angemessen (Wertung.nicht zwingend))

/-- § 50 Abs 1: Ist ein Karenzurlaub zulässig? `none` vor dem 8. Juli 2023.

@key 20000153/p50/abs1 -/
def karenzurlaubZulaessig (stichtag : Datum) (zwingend : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 7, 8⟩ then none else some (Wertung.nicht zwingend)

/-- Ergebnis der Zehnjahresgrenze des § 50 Abs 3. -/
inductive Grenze where
  /-- Keine Grenze (Ausnahme des Abs 4). -/
  | keine
  /-- Die zehn Jahre sind schon erreicht. -/
  | erreicht
  /-- Der Karenzurlaub endet spätestens mit diesem Tag. -/
  | bis (tag : Datum)
  deriving DecidableEq, Repr

/-- § 50 Abs 3 und 4: Spätestes Ende eines am `beginn` angetretenen Karenzurlaubs, wenn früher schon `fruehere` volle Monate
Karenzurlaub verbraucht sind: Ende des Kalendermonats, in dem zusammen 120 Monate erreicht werden; keine Grenze, wenn die
Ausnahme des Abs 4 greift; `erreicht`, wenn die zehn Jahre schon verbraucht sind. `none` vor dem 8. Juli 2023.

@key 20000153/p50/abs3
@key 20000153/p50/abs4 -/
def spaetestesEnde (beginn : Datum) (fruehere : Nat) (ausgenommen : Bool) : Option Grenze :=
  if Datum.lt beginn ⟨2023, 7, 8⟩ then none
  else if ausgenommen then some .keine
  else if 120 ≤ fruehere then some .erreicht
  else
    let d := Datum.vortag (Datum.plusMonate beginn (120 - fruehere))
    some (.bis ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩)

/-- § 51 Abs 3: Für die Vorrückung wirksame halbe Tage von `tage` Tagen sonstigen Karenzurlaubs: ab dem Wiederantritt alle,
also `2 * tage` halbe Tage. `none` vor dem 16. Juli 2026.

@key 20000153/p51/abs3 -/
def vorrueckungHalbeTage (wiederantritt : Datum) (tage : Nat) : Option Nat :=
  if Datum.lt wiederantritt seit2026 then none else some (2 * tage)

/-! ## Frühkarenzurlaub (§ 52a) -/

/-- § 52a Abs 1: Frühkarenzurlaub nach der Geburt: höchstens 31 Kalendertage, zwischen Geburt und Ende des
Beschäftigungsverbots, im gemeinsamen Haushalt, in Lebensgemeinschaft mit der Mutter. Dienstliche Interessen nennt der Text
nicht. `none` vor dem 16. Juli 2026.

@key 20000153/p52a/abs1 -/
def fruehkarenz (geburt verbotsEnde beginn : Datum) (tage : Nat) (lebensgemeinschaft : Wertung) (haushalt : Bool) :
    Option Wertung :=
  if Datum.lt beginn seit2026 then none
  else if !haushalt || tage = 0 || 31 < tage || Datum.lt beginn geburt
      || Datum.lt verbotsEnde (Datum.plusTage beginn (tage - 1)) then some .nein
  else some lebensgemeinschaft

/-- § 52a Abs 2 und 3: Frühkarenzurlaub ab der Begründung des gemeinsamen Haushalts (gleichgeschlechtliche
Lebensgemeinschaft) oder ab der Annahme: höchstens 31 Tage, Kind unter zwei Jahren am Beginn, gemeinsamer Haushalt mit dem
Kind. Ob die Lebensgemeinschaft bzw. bei Pflege die Adoptionsabsicht vorliegt, ist vorausgesetzt. `none` vor dem 16. Juli 2026.

@key 20000153/p52a/abs2
@key 20000153/p52a/abs3 -/
def fruehkarenzAnnahme (geburt ereignis beginn : Datum) (tage : Nat) (haushalt : Bool) : Option Bool :=
  if Datum.lt beginn seit2026 then none
  else some (haushalt && decide (beginn = ereignis) && decide (1 ≤ tage) && decide (tage ≤ 31)
    && Datum.lt ereignis (Datum.plusJahre geburt 2))

/-- § 52a Abs 4: Bei Annahme an Kindes statt oder Übernahme in unentgeltliche Pflege ist spätestens am Tag `ereignis` zu melden.
`none` vor dem 16. Juli 2026.

@key 20000153/p52a/abs4 -/
def meldungAnnahme (ereignis tag : Datum) : Option Bool :=
  if Datum.lt ereignis seit2026 then none else some (Datum.le tag ereignis)

/-- § 52a Abs 4: Ist die Meldung am `tag` für einen Antritt am `antritt` rechtzeitig (eine Woche vorher)? Für Annahme und
Übernahme siehe `meldungAnnahme`.

@key 20000153/p52a/abs4 -/
def meldungRechtzeitig (k : Fristende.Fristkalender) (antritt tag : Datum) : Option Wertung :=
  if Datum.lt antritt seit2026 then none
  else
    let d := Datum.ofTag (antritt.toTag - 7)
    some (if Datum.lt d tag then .nein
      else if tag.toTag ≤ Fristende.vorangehenderWerktag k d.toTag then .ja
      else .offen)

/-! ## Pflegefreistellung (§ 55) -/

/-- § 55 Abs 1: Der Grund der Verhinderung. -/
inductive Grund where
  /-- Z 1: notwendige Pflege eines erkrankten oder verunglückten nahen Angehörigen (kein gemeinsamer Haushalt verlangt). -/
  | pflege
  /-- Z 2: Betreuung des Kindes, weil die Betreuungsperson ausfällt. -/
  | betreuungsausfall
  /-- Z 3: Begleitung des erkrankten Kindes beim stationären Aufenthalt, ärztlich geboten. -/
  | begleitung
  deriving DecidableEq, Repr

/-- § 55 Abs 1: Trägt der Grund die Pflegefreistellung? `naherAngehoeriger` nach Abs 2 (nur Z 1), `kindImSinnDerZ2`: eigenes Kind,
Wahl- oder Pflegekind oder Kind der eingetragenen Partnerin oder des Partners (Z 2 und 3), `alter` in vollendeten
Jahren. `none` vor dem 16. Juli 2026.

@key 20000153/p55/abs1/satz1
@key 20000153/p55/abs1 -/
def grundTraegt (stichtag : Datum) (g : Grund) (naherAngehoeriger kindImSinnDerZ2 : Bool) (alter : Nat) (notwendig : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (match g with
    | .pflege => if naherAngehoeriger then notwendig else .nein
    | .betreuungsausfall => if kindImSinnDerZ2 then notwendig else .nein
    | .begleitung => if kindImSinnDerZ2 && alter < 14 then notwendig else .nein)

/-- § 55 Abs 4 mit Abs 8: Trägt die Pflege die zweite Woche? Nur das erkrankte Kind, das das 12. Lebensjahr noch nicht
überschritten hat (bei erhöhter Familienbeihilfe ohne Altersgrenze), im gemeinsamen Haushalt; für das eigene erkrankte Kind
(Wahl- oder Pflegekind) entfällt der Haushalt (Abs 8).

@key 20000153/p55/abs4
@key 20000153/p55/abs8 -/
def zweiteWocheGrund (kindKrank haushalt eigenesKind erhoehteFbh : Bool) (alter : Nat) (notwendig : Wertung) : Wertung :=
  Wertung.und notwendig (
    if !kindKrank || !(haushalt || eigenesKind) then .nein
    else if erhoehteFbh then .ja
    else StmkGVBG.Freistellung.zwoelftesNichtUeberschritten alter)

/-- § 55 Abs 3 und 4: Reicht der Anspruch für `begehrt` Stunden bei `verbraucht` Stunden und `wochenstunden` Stunden
Wochendienstzeit?

@key 20000153/p55/abs3 -/
def anspruchStunden (stichtag : Datum) (wochenstunden verbraucht begehrt : Nat) (zweiteWoche : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else if verbraucht + begehrt ≤ wochenstunden then some .ja
  else if 2 * wochenstunden < verbraucht + begehrt then some .nein
  else some zweiteWoche

/-- § 55 Abs 6: Verbrauchte Stunden bei einer Änderung des Beschäftigungsausmaßes von `alt` auf `neu` Wochenstunden, auf volle
Stunden aufgerundet. `none` ohne alte Wochenstunden und vor dem 16. Juli 2026.

@key 20000153/p55/abs6 -/
def umgerechnet (stichtag : Datum) (alt neu verbraucht : Nat) : Option Nat :=
  if Datum.lt stichtag seit2026 then none else StmkGVBG.Freistellung.umgerechnet stichtag alt neu verbraucht

/-- § 55 Abs 7: Erholungsurlaub ohne vorherige Vereinbarung zu einem Zweck des Abs 4, wenn die zwei Wochen erschöpft sind.
`none` vor dem 16. Juli 2026.

@key 20000153/p55/abs7 -/
def urlaubOhneVereinbarung (stichtag : Datum) (wochenstunden verbraucht : Nat) (zweck : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else StmkGVBG.Freistellung.urlaubOhneFestlegung stichtag wochenstunden verbraucht zweck

/-! ## Rechte aus der Dienstzeit (§ 51 Abs 1 und 2) -/

/-- § 51 Abs 1 und 2: Zählt die Zeit des Karenzurlaubs für Rechte, die von der Dauer des Dienstverhältnisses abhängen? Nur bei
Zeiten, die wie eine Karenz nach MSchG oder VKG zu behandeln sind (`gleichgestellt`: Karenz nach MSchG oder VKG,
Frühkarenzurlaub nach § 52a Abs 6, gänzliche Hospizfreistellung nach § 55a Abs 2); die Vorrückung regelt Abs 3 gesondert. `none` vor dem 16. Juli 2026.

@key 20000153/p51/abs1
@key 20000153/p51/abs2 -/
def dienstzeitWirksam (stichtag : Datum) (gleichgestellt : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none else some gleichgestellt

/-! ## Familienhospiz, Rehabilitation und Kur (§§ 55a, 55b, 56) -/

/-- § 55a Abs 1: Zulässige Dauer: zunächst höchstens drei Monate, mit Verlängerung sechs, bei schwerst erkrankten Kindern zwölf.
`none` vor dem 16. Juli 2026.

@key 20000153/p55a/abs1 -/
def hospizDauerZulaessig (stichtag : Datum) (kind : Bool) (erste gesamt : Nat) : Option Bool :=
  if Datum.lt stichtag seit2026 then none
  else some (decide (erste ≤ 3 ∧ gesamt ≤ (if kind then 12 else 6) ∧ erste ≤ gesamt))

/-- § 55b Abs 1 und 2: Freistellung zur Begleitung beim Rehabilitationsaufenthalt: höchstens vier Wochen im Jahr
(`bereitsWochen` schon genommen, gemeinsam mit dem anderen Elternteil bei gleichzeitiger Inanspruchnahme), ein Teil mindestens
eine Woche (ganze Wochen als Eingabe), gleichzeitig nur bei therapeutischer Notwendigkeit; nur zur notwendigen Begleitung
des eigenen, Wahl- oder Pflegekindes oder des leiblichen Kindes der Partnerin oder des Partners (`kind`). `none` vor dem 16. Juli 2026.

@key 20000153/p55b/abs1
@key 20000153/p55b/abs2 -/
def rehaBegleitung (stichtag : Datum) (alter : Nat) (kind bewilligt : Bool) (notwendig : Wertung) (bereitsWochen wochen : Nat)
    (gleichzeitig : Bool) (therapeutisch : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else if 14 ≤ alter || !kind || !bewilligt || wochen < 1 || 4 < bereitsWochen + wochen then some .nein
  else some (Wertung.und notwendig (if gleichzeitig then therapeutisch else .ja))

/-- § 55a Abs 1 Satz 1: Anlass der Familienhospizfreistellung: Sterbebegleitung eines nahen Angehörigen oder der Schwiegereltern
oder -kinder, oder Betreuung eines schwerst erkrankten Kindes im gemeinsamen Haushalt. `none` vor dem 16. Juli 2026.

@key 20000153/p55a/abs1/satz1 -/
def hospizAnlass (stichtag : Datum) (sterbebegleitung kindSchwerstkrankImHaushalt : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none else some (sterbebegleitung || kindSchwerstkrankImHaushalt)

/-- § 55b Abs 2: Neben der Reha-Freistellung ist für denselben Anlassfall keine Pflegefreistellung zulässig. `none` vor dem
16. Juli 2026. Der weitere Satz des Absatzes zu § 113 Abs. 7 ist ein Verweis und nicht modelliert.

@key 20000153/p55b/abs2 -/
def pflegefreistellungNebenReha (stichtag : Datum) (gleicherAnlass : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none else some (!gleicherAnlass)

/-- § 56 Abs 1: Ist bei einer Kur Dienstbefreiung zu gewähren? `none` vor dem 16. Juli 2026.

@key 20000153/p56/abs1
@key 20000153/p56/abs3 -/
def kurDienstbefreiung (stichtag : Datum) (kostenGetragen angeordnetUndUeberwacht auslandMitGutachten : Bool)
    (zwingend : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else if !((kostenGetragen && angeordnetUndUeberwacht) || auslandMitGutachten) then some .nein
  else some (Wertung.nicht zwingend)

/-- § 56 Abs 2 und 3: Dienstbefreiung für die Unterbringung in einem Rehabilitationszentrum: Einweisung nach Eingriff oder
schwerer Erkrankung und Kostentragung durch den Träger (Abs 2), oder bei Dienst im Ausland ein Gutachten eines Trägers
(Abs 3), jeweils ohne zwingende dienstliche Gründe. `none` vor dem 16. Juli 2026.

@key 20000153/p56/abs2
@key 20000153/p56/abs3 -/
def rehaDienstbefreiung (stichtag : Datum) (eingewiesen kostenGetragen auslandMitGutachten : Bool) (zwingend : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else if !((eingewiesen && kostenGetragen) || auslandMitGutachten) then some .nein
  else some (Wertung.nicht zwingend)

/-! ## Sätze -/

/-- In Salzburg zählt ein sonstiger Karenzurlaub nach der Rückkehr ganz für die Vorrückung, in der Steiermark auch mit Antrag
nur zur Hälfte. -/
theorem sbg_vorrueckung_voll (t : Nat) (d : Datum) (h : Datum.lt d seit2026 = false)
    (hs : Datum.lt d ⟨2002, 8, 20⟩ = false) :
    vorrueckungHalbeTage d t = some (2 * t) ∧
    StmkGVBG.Freistellung.vorrueckungHalbeTage d true t = some t := by
  simp [vorrueckungHalbeTage, StmkGVBG.Freistellung.vorrueckungHalbeTage, h, hs]

example : vorrueckungHalbeTage ⟨2027, 1, 1⟩ 200 = some 400 :=
  (sbg_vorrueckung_voll 200 ⟨2027, 1, 1⟩ (by decide) (by decide)).1

/-- Die Begleitung eines 12-jährigen Kindes (ohne erhöhte Familienbeihilfe) trägt in Salzburg die Freistellung, in der
Steiermark nicht. -/
theorem sbg_begleitung_bis_vierzehn :
    grundTraegt ⟨2027, 1, 1⟩ .begleitung true true 12 .ja = some .ja ∧
    StmkGVBG.Freistellung.grundTraegt ⟨2027, 1, 1⟩
      { StmkGVBG.Freistellung.beispielFall with grund := .begleitung, alter := 12 } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ .begleitung true true 13 .ja = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ .begleitung true true 14 .ja = some .nein := by decide +kernel

theorem sbg_freistellung_grenzen :
    sonderurlaubZulaessig ⟨2023, 1, 1⟩ .nein .ja = some .ja ∧
    sonderurlaubZulaessig ⟨2022, 12, 31⟩ .nein .ja = none ∧
    sonderurlaubZulaessig ⟨2027, 1, 1⟩ .ja .ja = some .nein ∧
    sonderurlaubZulaessig ⟨2027, 1, 1⟩ .nein .offen = some .offen ∧
    karenzurlaubZulaessig ⟨2023, 7, 8⟩ .offen = some .offen ∧
    karenzurlaubZulaessig ⟨2023, 7, 7⟩ .nein = none ∧
    spaetestesEnde ⟨2027, 3, 15⟩ 108 false = some (.bis ⟨2028, 3, 31⟩) ∧
    spaetestesEnde ⟨2027, 3, 1⟩ 108 false = some (.bis ⟨2028, 2, 29⟩) ∧
    spaetestesEnde ⟨2027, 3, 1⟩ 108 true = some .keine ∧
    spaetestesEnde ⟨2027, 3, 1⟩ 120 false = some .erreicht ∧
    spaetestesEnde ⟨2023, 7, 7⟩ 0 false = none ∧
    vorrueckungHalbeTage ⟨2026, 7, 15⟩ 10 = none := by decide +kernel

theorem sbg_fruehkarenz_grenzen :
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 31 .ja true = some .ja ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 32 .ja true = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 0 .ja true = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 27⟩ 31 .ja true = some .ja ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 28⟩ 31 .ja true = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 2, 28⟩ 7 .ja true = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 7 .ja false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 7 .offen true = some .offen ∧
    fruehkarenz ⟨2026, 6, 1⟩ ⟨2026, 7, 27⟩ ⟨2026, 7, 15⟩ 7 .ja true = none ∧
    fruehkarenzAnnahme ⟨2025, 4, 2⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 31 true = some true ∧
    fruehkarenzAnnahme ⟨2025, 4, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 31 true = some false ∧
    fruehkarenzAnnahme ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ 10 true = some false ∧
    fruehkarenzAnnahme ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 32 true = some false ∧
    fruehkarenzAnnahme ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 0 true = some false ∧
    fruehkarenzAnnahme ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 31 false = some false ∧
    meldungAnnahme ⟨2027, 4, 19⟩ ⟨2027, 4, 19⟩ = some true ∧ meldungAnnahme ⟨2027, 4, 19⟩ ⟨2027, 4, 20⟩ = some false ∧
    meldungAnnahme ⟨2026, 7, 15⟩ ⟨2026, 7, 1⟩ = none := by decide +kernel

/-- Antritt Montag, 19. April 2027: eine Woche vorher ist Montag, der 12.; bei Antritt Montag, 22. März 2027, liegt der Stichtag
(Montag, 15.) ebenso auf einem Werktag. -/
theorem sbg_fruehkarenz_meldung_grenze :
    meldungRechtzeitig Fristende.argKalender ⟨2027, 4, 19⟩ ⟨2027, 4, 12⟩ = some .ja ∧
    meldungRechtzeitig Fristende.argKalender ⟨2027, 4, 19⟩ ⟨2027, 4, 13⟩ = some .nein ∧
    meldungRechtzeitig Fristende.argKalender ⟨2027, 4, 18⟩ ⟨2027, 4, 11⟩ = some .offen ∧
    meldungRechtzeitig Fristende.argKalender ⟨2027, 4, 18⟩ ⟨2027, 4, 10⟩ = some .ja ∧
    meldungRechtzeitig Fristende.argKalender ⟨2026, 7, 15⟩ ⟨2026, 7, 1⟩ = none := by decide +kernel

theorem sbg_pflege_grenzen :
    grundTraegt ⟨2027, 1, 1⟩ .pflege true true 70 .ja = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ .pflege false false 7 .ja = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ .betreuungsausfall true true 3 .offen = some .offen ∧
    grundTraegt ⟨2027, 1, 1⟩ .betreuungsausfall false false 3 .ja = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ .begleitung false false 3 .ja = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ .begleitung true false 3 .ja = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ .betreuungsausfall true false 3 .ja = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ .begleitung false true 3 .ja = some .ja ∧
    grundTraegt ⟨2026, 7, 15⟩ .pflege true true 3 .ja = none ∧
    zweiteWocheGrund true true false false 11 .ja = .ja ∧ zweiteWocheGrund true true false false 13 .ja = .nein ∧
    zweiteWocheGrund true true false true 30 .ja = .ja ∧ zweiteWocheGrund true false true false 7 .ja = .ja ∧
    zweiteWocheGrund true false false true 3 .ja = .nein ∧ zweiteWocheGrund false true true true 3 .ja = .nein ∧
    zweiteWocheGrund true true false false 7 .nein = .nein ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 0 40 .nein = some .ja ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 40 40 .ja = some .ja ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 40 41 .ja = some .nein ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 40 1 .nein = some .nein ∧
    anspruchStunden ⟨2026, 7, 15⟩ 40 0 1 .ja = none := by decide +kernel

theorem sbg_hospiz_reha_kur :
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 3 6 = some true ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 4 6 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 3 7 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ true 3 12 = some true ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ true 3 13 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 3 2 = some false ∧
    hospizDauerZulaessig ⟨2026, 7, 15⟩ false 1 1 = none ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true true .ja 0 4 false .nein = some .ja ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 14 true true .ja 0 4 false .nein = some .nein ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true false .ja 0 4 false .nein = some .nein ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true true .ja 0 0 false .nein = some .nein ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true true .ja 2 3 false .nein = some .nein ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true true .ja 2 2 true .nein = some .nein ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true true .ja 2 2 true .offen = some .offen ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 false true .ja 0 1 false .nein = some .nein ∧
    rehaBegleitung ⟨2027, 1, 1⟩ 13 true true .nein 0 1 false .nein = some .nein ∧
    hospizAnlass ⟨2027, 1, 1⟩ false false = some false ∧ hospizAnlass ⟨2027, 1, 1⟩ true false = some true ∧
    hospizAnlass ⟨2027, 1, 1⟩ false true = some true ∧ hospizAnlass ⟨2026, 7, 15⟩ true true = none ∧
    pflegefreistellungNebenReha ⟨2027, 1, 1⟩ true = some false ∧ pflegefreistellungNebenReha ⟨2027, 1, 1⟩ false = some true ∧
    pflegefreistellungNebenReha ⟨2026, 7, 15⟩ false = none ∧
    rehaBegleitung ⟨2026, 7, 15⟩ 13 true true .ja 0 1 false .nein = none ∧
    kurDienstbefreiung ⟨2027, 1, 1⟩ true true false .nein = some .ja ∧
    kurDienstbefreiung ⟨2027, 1, 1⟩ false true false .nein = some .nein ∧
    kurDienstbefreiung ⟨2027, 1, 1⟩ true false false .nein = some .nein ∧
    kurDienstbefreiung ⟨2027, 1, 1⟩ true true false .ja = some .nein ∧
    kurDienstbefreiung ⟨2027, 1, 1⟩ false false true .nein = some .ja ∧
    kurDienstbefreiung ⟨2026, 7, 15⟩ true true false .nein = none := by decide +kernel

theorem sbg_umrechnung_urlaub_reha :
    umgerechnet ⟨2027, 1, 1⟩ 40 20 15 = some 8 ∧ umgerechnet ⟨2027, 1, 1⟩ 0 20 15 = none ∧
    umgerechnet ⟨2026, 7, 15⟩ 40 20 15 = none ∧
    urlaubOhneVereinbarung ⟨2027, 1, 1⟩ 40 79 .ja = some .nein ∧
    urlaubOhneVereinbarung ⟨2027, 1, 1⟩ 40 80 .ja = some .ja ∧
    urlaubOhneVereinbarung ⟨2026, 7, 15⟩ 40 80 .ja = none ∧
    dienstzeitWirksam ⟨2027, 1, 1⟩ false = some false ∧ dienstzeitWirksam ⟨2027, 1, 1⟩ true = some true ∧
    dienstzeitWirksam ⟨2026, 7, 15⟩ true = none ∧
    rehaDienstbefreiung ⟨2027, 1, 1⟩ true true false .nein = some .ja ∧
    rehaDienstbefreiung ⟨2027, 1, 1⟩ true false false .nein = some .nein ∧
    rehaDienstbefreiung ⟨2027, 1, 1⟩ false true false .nein = some .nein ∧
    rehaDienstbefreiung ⟨2027, 1, 1⟩ false false true .nein = some .ja ∧
    rehaDienstbefreiung ⟨2027, 1, 1⟩ true true false .ja = some .nein ∧
    rehaDienstbefreiung ⟨2026, 7, 15⟩ true true true .nein = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Freistellung

import AustrianLawLean.TirGVBG.Erfahrungsanstieg

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Verwendungsänderung, Höherstufung, Wechsel und Rückstufung (§§ 117, 127 bis 130, 139)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
18. Dezember 2026. Fassung: § 117 `LTI40051671` (seit 1. Jänner 2025; davor seit 2020 `LTI40041619` mit demselben
Wortlaut in Abs 2 und 4), § 139 `LTI40047861`, § 127 `LTI40041629`, § 128 `LTI40041630`, § 129 `LTI40041631` (alle seit 1. Jänner
2020), § 130 `LTI40043535` (seit 4. Jänner 2020). Frühere Fassung (nur zum Vergleich gelesen): § 130 `LTI40041632`
(1. bis 3. Jänner 2020), deren Abs 2 lit d Z 1 auf eine Leistungsbeurteilung „auf nicht aufgewiesenen Arbeitserfolg“
abstellte.

**§ 117 G-VBG:** Abs 2 „Eine Verwendungsänderung ist ohne Zustimmung des Vertragsbediensteten nur zulässig, wenn sie ihm
zumutbar ist.“ „Als zumutbar gilt eine Verwendungsänderung jedenfalls dann, wenn“ eine der lit a bis d zutrifft. Abs 4
„Hat die Verwendungsänderung eine Höherstufung um mindestens zwei Entlohnungsklassen zur Folge, so gilt sie als für ein
Jahr befristet.“ „Sie gilt als unbefristet verlängert, wenn bis zum Ablauf dieses Jahres keine neuerliche
Verwendungsänderung erfolgt.“

**§ 139 G-VBG:** Karenzurlaubszeiten, die nach § 86 Abs 2 bis 5 zu berücksichtigen sind, sind „auch als Erfahrungszeit im
Sinn des § 128 Abs. 1 lit. b nach Maßgabe des § 128 Abs. 2, 3 und 4 anrechenbar.“

**§ 128 G-VBG:** Abs 1 „ausgehend von seiner derzeitigen Entlohnungsstufe“, „unter Abzug der für die neue Modellstelle
geforderten Erfahrungszeit“; „würde der Vertragsbedienstete aufgrund dieser Einstufung länger als zwei Jahre in dieser
Entlohnungsstufe verbleiben, so ist der Tag der Verwendungsänderung als neuer Vorrückungsstichtag festzulegen.“ Abs 2 lit a
„zur Gänze“, lit b „zur Hälfte“, lit c „zu einem Viertel“. Abs 4 „sind Bruchteile von Tagen auf ganze Tage aufzurunden.“

**§ 129 G-VBG:** „Ergibt sich daraus eine Verschlechterung der Einstufung, so ist die nächste Vorrückung unter Wahrung der
derzeitigen Entlohnungsstufe entsprechend hinauszuschieben“.

**§ 130 G-VBG:** Abs 2 „Eine Rückstufung nach Abs. 1 ist nur zulässig, wenn“ eine der lit a bis d zutrifft; „Gründe, die
nicht vom Vertragsbediensteten zu vertreten sind, sind insbesondere Änderungen in der Verwaltungsorganisation“. Abs 3
„gebührt dem Vertragsbediensteten das Monatsentgelt seiner bisherigen Entlohnungsklasse und Entlohnungsstufe so lange
weiter, bis dieses durch das Monatsentgelt, das ihm in seiner neuen Entlohnungsklasse einschließlich des
Erfahrungsanstieges in dieser Entlohnungsklasse zustünde, erreicht wird“. Abs 4 „gebührt dem Vertragsbediensteten
abweichend vom Abs. 3 das aliquote Monatsentgelt seiner bisherigen Entlohnungsklasse einschließlich des
Erfahrungsanstieges in dieser Entlohnungsklasse für die Dauer dieser Inanspruchnahme weiter.“ Abs 5 „bleibt die Entlohnung
des Vertragsbediensteten nach Abs. 3 oder 4 gewahrt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 29. Dezember 2026 in den Rechtssätzen der Justiz zur Norm ‚G-VBG Tir 2012‘ für §§ 128 und 130 und mit den
Wörtern ‚Modellstelle Rückstufung Vertragsbedienstete‘ beim Landesverwaltungsgericht: keine Treffer. §§ 117, 127, 129 und
139 nicht eigens abgefragt.

**Analogie, nicht zum G-VBG:** OLG Innsbruck 13 Ra 17/23g, 30. August 2023 (RI0100180), hält die Zuordnung zu Modellfunktion und
Modellstelle nach § 40 des Tiroler Landesbedienstetengesetzes für zwingendes Recht. Das Modell rechnet die Zuordnung nicht,
sie ist Eingabe.

## Geltungsbeginn

Wie `TirGVBG.Erfahrungsanstieg`: `neuerStichtag` und `alsBefristet` geben für Verwendungsänderungen vor 2020 `none`, `ohneZustimmungZulaessig` `offen`, `entgeltNachRueckstufung`
für Verwendungsänderungen vor dem 4. Jänner 2020 `offen`.

## Befunde

* **Eine Höherstufung um zwei Klassen ist auf Probe (`hoeherstufung_probejahr_grenze`):** Sie gilt ein Jahr als befristet; ändert die
  Gemeinde innerhalb des Jahres nichts, wird sie unbefristet.
* **Die Anrechnung allein verschiebt den Stichtag nie nach vorne (`hoeherstufung_nie_frueher`):** Die Sonderregel für die
  Stufe 1 kann ihn dagegen nach vorne setzen (`neuer_stichtag_grenze`). Anrechenbar ist höchstens die
  für die neue Stelle geforderte Erfahrungszeit, die zugleich abgezogen wird. Das gilt in der Lesart, dass die
  Einstufung als Verschiebung des Stichtags gerechnet wird.
* **Wer selbst wegen eines Kindes die Stunden verringert, kann unter zwei Regeln fallen (`teilzeit_und_eigenes_interesse`):**
  Abs 2 lit b nennt die gewünschte Teilzeit als eigenes Interesse, Abs 4 lit a und b geben gerade dann das bisherige
  Entgelt anteilig weiter. Abs 4 weicht aber nur von Abs 3 ab, der Fälle ohne Grund nach Abs 2 betrifft. Das Modell
  antwortet dort `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 130 Abs 2 lit b und Abs 4: Nennt Abs 2 lit b die gewünschte Teilzeit, gibt Abs 4 bei der Teilzeit zur Kinderbetreuung
  trotzdem das aliquote bisherige Entgelt; Abs 4 sagt aber „abweichend vom Abs. 3“, und Abs 3 gilt nur, wenn keiner der
  Fälle nach Abs 2 vorliegt.
* § 128 Abs 1: „ausgehend von seiner derzeitigen Entlohnungsstufe“ lässt offen, ob die in der Stufe schon verbrachte Zeit
  mitzählt. Das Modell verschiebt den Stichtag (**Lesart**).
* § 128 Abs 4: Ob je Zeitraum oder erst die Summe auf ganze Tage aufgerundet wird, sagt der Text nicht.

## Nicht modelliert

* @nicht-modelliert 20000488/p127/abs1: Zuordnung zu Modellfunktion und Modellstelle durch den Dienstgeber, auch
  anteilig.
* @nicht-modelliert 20000488/p127/abs2: Die Zuordnung steht im Dienstvertrag.
* @nicht-modelliert 20000488/p128/abs2/litd: Ob Zeiten aus einer anderen Funktionsgruppe zweckdienlich sind, ist eine
  Wertung; sie ist Eingabe von `faktorViertel`.
* @nicht-modelliert 20000488/p117/abs1: Vorübergehende Aufgabenänderung nach § 18 Abs 4 lit c ist keine
  Verwendungsänderung.
* @nicht-modelliert 20000488/p117/abs3: Befristung und Verlängerung ohne Zahl.
* @nicht-modelliert 20000488/p139: Welche Karenzzeiten nach § 86 Abs 2 bis 5 zählen, ist Eingabe; sie gehen als
  Zeiträume in `anrechnung` ein.
* @nicht-modelliert 20000488/p130/abs1/satz2: Neuer Vorrückungstermin „gegebenenfalls“; die Stufe in der neuen Klasse ist
  Eingabe (Entgelt `neu`).
* @nicht-modelliert 20000488/p130/abs1/satz3: Verweis auf § 123 Abs 3 (`TirGVBG.Erfahrungsanstieg.terminStufe`).
* @nicht-modelliert 20000488/p130/abs1/satz4: Verweis auf § 128 Abs 2 bis 4 (`anrechnung`).
* § 130a (Wechsel aus dem Schema, Stichtag nach § 44) und § 45a (Wechsel in das Schema).
-/

-- Modultabelle: §§ 127 bis 130 G-VBG 2012 Tirol: Höherstufung, Wechsel und Rückstufung im Entlohnungsschema Gesundheit und Sozialbetreuung | `hoeherstufung_nie_frueher`, `wechsel_nie_tiefer`

namespace AustrianLawLean.TirGVBG.Stufenwechsel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirGVBG.Erfahrungsanstieg (terminStufe)

/-! ## Zumutbarkeit und Befristung (§ 117) -/

/-- § 117 Abs 2 lit a bis d: die Fälle, in denen eine Verwendungsänderung jedenfalls zumutbar ist. -/
structure Zumutbar where
  /-- lit a: dieselbe Modellfunktion wie bisher oder wie die ihr vorangegangene Verwendung -/
  selbeModellfunktion : Bool
  /-- lit b: dieselbe oder vergleichbare Art der Ausbildung erforderlich -/
  vergleichbareAusbildung : Wertung
  /-- lit c: für Zwecke der dienstlichen Aus- und Weiterbildung -/
  ausbildungszweck : Bool
  /-- lit d: im Interesse des Dienstes notwendig, auch aus zu vertretenden Gründen -/
  dienstinteresse : Wertung

/-- § 117 Abs 2: ob eine Verwendungsänderung ohne Zustimmung zulässig ist. Die lit a bis d sind nur Fälle, in denen die
    Zumutbarkeit „jedenfalls“ besteht: Fehlen sie alle, entscheidet die Zumutbarkeit im Einzelfall (`zumutbarSonst`). Vor 2020: `offen`.
    @key 20000488/p117/abs2/satz1
    @key 20000488/p117/abs2/satz2
    @key 20000488/p117/abs2/lita
    @key 20000488/p117/abs2/litb
    @key 20000488/p117/abs2/litc
    @key 20000488/p117/abs2/litd -/
def ohneZustimmungZulaessig (tag : Datum) (z : Zumutbar) (zumutbarSonst : Wertung) : Wertung :=
  if Datum.lt tag ⟨2020, 1, 1⟩ then .offen else
  Wertung.oder (Wertung.ofBool (z.selbeModellfunktion || z.ausbildungszweck))
    (Wertung.oder z.vergleichbareAusbildung (Wertung.oder z.dienstinteresse zumutbarSonst))

/-- § 117 Abs 4: Am Tag `tag` gilt eine Höherstufung von `alt` nach `neu` als befristet, wenn sie mindestens zwei Klassen
    umfasst und das Jahr seit dem `beginn` noch läuft. Ohne neuerliche Verwendungsänderung bis zum Ablauf gilt sie danach als
    unbefristet. Das Jahr endet mit dem Vortag des Jahrestages (**Lesart**). `some false` heißt nur ‚nicht kraft Abs 4 befristet‘:
    § 117 Abs 3 erlaubt eine Befristung auch sonst. Vor dem `beginn` und für Wechsel vor 2020: `none`.
    @key 20000488/p117/abs4/satz1
    @key 20000488/p117/abs4/satz2 -/
def alsBefristet (alt neu : Nat) (beginn tag : Datum) : Option Bool :=
  if Datum.lt beginn ⟨2020, 1, 1⟩ || Datum.lt tag beginn then none
  else some (decide (alt + 2 ≤ neu) && Datum.lt tag (beginn.plusJahre 1))

/-! ## Art des Wechsels (§ 127 Abs 3) -/

/-- § 127 Abs 3: welche Regel bei einem Wechsel von der Klasse `alt` in die Klasse `neu` gilt.
    @key 20000488/p127/abs3 -/
inductive Art where
  | hoeherstufung
  | gleicheKlasse
  | rueckstufung
  deriving DecidableEq, Repr

/-- § 128, § 129, § 130: nach den Entlohnungsklassen.
    @key 20000488/p127/abs3/satz1
    @key 20000488/p127/abs3/satz2 -/
def art (alt neu : Nat) : Art :=
  if alt < neu then .hoeherstufung else if neu == alt then .gleicheKlasse else .rueckstufung

/-! ## Anrechnung von Erfahrungszeiten (§ 128 Abs 2 bis 4) -/

/-- Wo die bisherige Zeit verbracht wurde, bezogen auf die neue Modellstelle. -/
structure Stelle where
  /-- dieselbe Modellstelle -/
  selbeModellstelle : Bool
  /-- dieselbe Funktionsgruppe -/
  selbeGruppe : Bool
  /-- um wie viele Entlohnungsklassen die alte Stelle unter der neuen liegt (0: gleich oder höher) -/
  klassenDarunter : Nat
  /-- andere Funktionsgruppe: die Zeit ist für die neue Stelle zweckdienlich und bedeutsam -/
  zweckdienlich : Wertung
  /-- die neue Stelle gehört zu einer Funktionsgruppe „Führungsfunktionen“ -/
  zielFuehrung : Bool

/-- Der Anteil nach Abs 2 lit a bis c, in Vierteln, nach dem Abstand der Klassen. Drei oder mehr Klassen darunter nennt die
    Aufzählung nicht: nichts. -/
def vierteljeKlasse (darunter : Nat) : Nat :=
  if darunter == 0 then 4 else if darunter == 1 then 2 else if darunter == 2 then 1 else 0

/-- § 128 Abs 2 und 3: der anrechenbare Anteil in Vierteln. In derselben Funktionsgruppe nach dem Klassenabstand; dieselbe
    Modellstelle voll; bei einem Wechsel zu Führungsfunktionen zählt Zeit derselben Gruppe voll; aus einer anderen Gruppe
    nur, wenn zweckdienlich (`none`: die Wertung ist offen und ändert das Ergebnis).
    @key 20000488/p128/abs2/lita
    @key 20000488/p128/abs2/litb
    @key 20000488/p128/abs2/litc
    @key 20000488/p128/abs2/litd
    @key 20000488/p128/abs3 -/
def faktorViertel (s : Stelle) : Option Nat :=
  if s.selbeModellstelle || (s.selbeGruppe && s.zielFuehrung) then some 4
  else if s.selbeGruppe then some (vierteljeKlasse s.klassenDarunter)
  else if vierteljeKlasse s.klassenDarunter == 0 then some 0
  else match s.zweckdienlich with
    | .ja => some (vierteljeKlasse s.klassenDarunter)
    | .nein => some 0
    | .offen => none

/-- § 128 Abs 4: `tage` Tage zu `viertel` Vierteln, auf ganze Tage aufgerundet (je Zeitraum, **Lesart**).
    @key 20000488/p128/abs4 -/
def angerechneteTage (viertel tage : Nat) : Nat := (viertel * tage + 3) / 4

/-- § 128 Abs 2 Einleitung: alle Zeiträume zusammen, höchstens bis zur geforderten Erfahrungszeit `gefordert`.
    @key 20000488/p128/abs2 -/
def anrechnung (gefordert : Nat) (zeiten : List (Nat × Nat)) : Nat :=
  min gefordert ((zeiten.map fun z => angerechneteTage z.1 z.2).sum)

/-! ## Höherstufung (§ 128 Abs 1) -/

/-- § 128 Abs 1: der neue Stichtag vor der Sonderregel für Stufe 1: der alte, um die geforderte Erfahrungszeit nach hinten
    und um die angerechnete nach vorne verschoben, in Tagen (**Lesart**, siehe Spannungen). Angerechnet ist nach
    `anrechnung` nie mehr als gefordert.
    @key 20000488/p128/abs1/satz1
    @key 20000488/p128/abs1/s1/satz1
    @key 20000488/p128/abs1/lita
    @key 20000488/p128/abs1/litb -/
def verschobenerStichtag (alt : Datum) (gefordert angerechnet : Nat) : Datum :=
  alt.plusTage (gefordert - angerechnet)

/-- § 128 Abs 1 letzter Satz: Ergibt sich Stufe 1 und würde die Person länger als zwei Jahre darin bleiben, ist der Tag der
    Verwendungsänderung der neue Stichtag. Vor 2020: `none`.
    @key 20000488/p128/abs1/s1/satz2
    @key 20000488/p128/abs1/s1/satz3 -/
def neuerStichtag (tag stichtag : Datum) : Option Datum :=
  if Datum.lt tag ⟨2020, 1, 1⟩ then none
  else if Datum.lt (tag.plusJahre 2) (terminStufe stichtag 2) then some tag
  else some stichtag

/-! ## Gleiche Entlohnungsklasse (§ 129) -/

/-- § 129: die Stufe nach dem Wechsel und ob die nächste Vorrückung hinauszuschieben ist. `rechnerisch` ist die Stufe, als
    ob die Zeit in der Klasse auf der neuen Stelle verbracht worden wäre. Ist sie schlechter, bleibt die derzeitige Stufe.
    @key 20000488/p129 -/
def gleicheKlasse (derzeit rechnerisch : Nat) : Nat × Bool :=
  if rechnerisch < derzeit then (derzeit, true) else (rechnerisch, false)

/-! ## Rückstufung (§ 130) -/

/-- § 130 Abs 2 lit a bis d: die Gründe. -/
structure Gruende where
  zustimmung : Bool
  /-- überwiegendes Interesse der Person, etwa eine von ihr gewünschte Teilzeit -/
  interessePerson : Wertung
  /-- befristete Betrauung nicht verlängert -/
  befristungEndet : Bool
  /-- lit d Z 1: die Leistungsbeurteilung stellt fest, dass die Erwartungen nicht erfüllt sind -/
  erwartungenNichtErfuellt : Bool
  /-- lit d Z 2: Pflichtverletzung, und eine weitere Belassung scheint nicht vertretbar -/
  pflichtverletzungUnvertretbar : Wertung
  /-- lit d: ein anderer von der Person zu vertretender Grund („insbesondere“ nennt Z 1 und Z 2 nur als Beispiele) -/
  sonstigerVertretbarerGrund : Wertung

/-- § 130 Abs 2: die Gründe zu vertreten (lit d).
    @key 20000488/p130/abs2/litd -/
def vertreten (g : Gruende) : Wertung :=
  Wertung.oder (Wertung.ofBool g.erwartungenNichtErfuellt)
    (Wertung.oder g.pflichtverletzungUnvertretbar g.sonstigerVertretbarerGrund)

/-- § 130 Abs 2: ob eine Rückstufung nach Abs 1 zulässig ist, also ein Grund nach lit a bis d vorliegt. Änderungen der
    Organisation, des Interesses des Dienstgebers oder eine nicht vorsätzlich herbeigeführte Krankheit sind keine Gründe.
    @key 20000488/p130/abs2/satz1
    @key 20000488/p130/abs2/lita
    @key 20000488/p130/abs2/litb
    @key 20000488/p130/abs2/litc -/
def rueckstufungZulaessig (g : Gruende) : Wertung :=
  Wertung.oder (Wertung.ofBool (g.zustimmung || g.befristungEndet)) (Wertung.oder g.interessePerson (vertreten g))

/-- Was gebührt, wenn der Wechsel in eine niedrigere Klasse führt. -/
inductive Entgelt where
  /-- § 130 Abs 1: das Entgelt in der neuen Klasse -/
  | neu (cent : Nat)
  /-- § 130 Abs 3: das bisherige, bis das neue es erreicht -/
  | bedingt (cent : Nat)
  /-- § 130 Abs 4: das bisherige, anteilig nach dem Beschäftigungsausmaß -/
  | aliquot (cent : Rat)
  | offen
  deriving DecidableEq, Repr

/-- § 130 Abs 3 und 4. `alt` ist das laufende Entgelt der bisherigen Klasse (bei Abs 4 samt Erfahrungsanstieg), `neu` das
    der neuen Klasse samt Erfahrungsanstieg; `anlassTeilzeit` die Teilzeit oder Herabsetzung nach Abs 4 lit a oder b,
    `anteil` das Beschäftigungsausmaß daraus (0 bis 1), `tag` der Tag der Verwendungsänderung (vor dem 4. Jänner 2020: `offen`,
    frühere Fassung). Beim Anlass des Abs 4 mit einem Grund nach Abs 2 sagt der Text nicht,
    welche Regel gilt: `offen`. Eine offene Zulässigkeit ergibt `offen`, außer beide Wege führen zum selben Betrag.
    @key 20000488/p130/abs1/satz1
    @key 20000488/p130/abs3
    @key 20000488/p130/abs4 -/
def entgeltNachRueckstufung (tag : Datum) (g : Gruende) (anlassTeilzeit : Bool) (alt neu : Nat) (anteil : Rat) : Entgelt :=
  if Datum.lt tag ⟨2020, 1, 4⟩ then .offen else
  match rueckstufungZulaessig g with
  | .ja => if anlassTeilzeit then .offen else .neu neu
  | .nein => if anlassTeilzeit then .aliquot (alt * anteil) else .bedingt (max alt neu)
  | .offen => if anlassTeilzeit || neu < alt then .offen else .neu neu

/-- § 130 Abs 5: ob die Wahrung nach Abs 3 oder 4 bei einer neuerlichen Verwendungsänderung bleibt. Sie endet, wenn eine
    Höherstufung mehr bringt, oder wenn Zustimmung, eigenes Interesse oder ein zu vertretender Grund vorliegen (die
    Befristung nach lit c nennt Abs 5 nicht).
    @key 20000488/p130/abs5 -/
def wahrungBleibt (hoeherUndMehr : Bool) (g : Gruende) : Wertung :=
  if hoeherUndMehr then .nein
  else Wertung.nicht (Wertung.oder (Wertung.ofBool g.zustimmung) (Wertung.oder g.interessePerson (vertreten g)))

/-! ## Sätze -/

/-- § 128 Abs 1: Die angerechnete Zeit ist nie mehr als die geforderte. -/
theorem anrechnung_hoechstens_gefordert (gefordert : Nat) (z : List (Nat × Nat)) : anrechnung gefordert z ≤ gefordert :=
  Nat.min_le_left _ _

example : anrechnung 365 [(4, 1000)] ≤ 365 := anrechnung_hoechstens_gefordert 365 [(4, 1000)]

/-- § 128 Abs 1: Der verschobene Stichtag liegt nie vor dem alten: Er liegt um genau so viele Tage später, als von der
    geforderten Erfahrungszeit nicht angerechnet werden (in der Lesart von `verschobenerStichtag`). -/
theorem hoeherstufung_nie_frueher (alt : Datum) (gefordert angerechnet : Nat) :
    (verschobenerStichtag alt gefordert angerechnet).toTag = alt.toTag + (gefordert - angerechnet) ∧
      alt.toTag ≤ (verschobenerStichtag alt gefordert angerechnet).toTag := by
  have h := Datum.toTag_plusTage alt (gefordert - angerechnet)
  exact ⟨h, by unfold verschobenerStichtag; omega⟩

example : (verschobenerStichtag ⟨2026, 3, 1⟩ 365 100).toTag = (⟨2026, 3, 1⟩ : Datum).toTag + 265 :=
  (hoeherstufung_nie_frueher ⟨2026, 3, 1⟩ 365 100).1

example : verschobenerStichtag ⟨2026, 3, 1⟩ 365 0 = ⟨2027, 3, 1⟩ := by decide +kernel
example : verschobenerStichtag ⟨2026, 3, 1⟩ 365 365 = ⟨2026, 3, 1⟩ := by decide +kernel

/-- § 128 Abs 2 und 4: 90 Tage zu einem Viertel sind 23 Tage (22,5 aufgerundet). -/
theorem aufrunden_viertel : angerechneteTage 1 90 = 23 ∧ angerechneteTage 2 91 = 46 ∧ angerechneteTage 4 91 = 91 := by
  decide

/-- § 128 Abs 2: Eine Klasse darunter zählt halb, zwei darunter ein Viertel, drei darunter nichts. -/
theorem faktor_nach_klasse :
    vierteljeKlasse 0 = 4 ∧ vierteljeKlasse 1 = 2 ∧ vierteljeKlasse 2 = 1 ∧ vierteljeKlasse 3 = 0 := by decide

/-- § 128 Abs 3: Zeiten derselben Gruppe zählen beim Wechsel zu Führungsfunktionen voll, auch zwei Klassen darunter. -/
theorem fuehrung_voll :
    faktorViertel ⟨false, true, 2, .nein, true⟩ = some 4 ∧ faktorViertel ⟨false, true, 2, .nein, false⟩ = some 1 := by
  decide

/-- § 128 Abs 2 lit d: Aus einer anderen Gruppe nur bei Zweckdienlichkeit, sonst nichts; offen bleibt offen. -/
theorem andere_gruppe :
    faktorViertel ⟨false, false, 1, .ja, false⟩ = some 2 ∧ faktorViertel ⟨false, false, 1, .nein, false⟩ = some 0 ∧
      faktorViertel ⟨false, false, 1, .offen, false⟩ = none := by decide

/-- § 128 Abs 1 letzter Satz: Mehr als zwei Jahre in Stufe 1 setzen den Stichtag auf den Tag des Wechsels. -/
theorem neuer_stichtag_grenze :
    neuerStichtag ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = some ⟨2026, 1, 1⟩ ∧ neuerStichtag ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ =
      some ⟨2026, 1, 1⟩ ∧ neuerStichtag ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ = some ⟨2025, 1, 1⟩ := by decide +kernel

/-- § 128 Abs 1 letzter Satz: die Zwei-Jahres-Grenze. -/
theorem zwei_jahres_grenze :
    neuerStichtag ⟨2026, 1, 1⟩ ⟨2026, 3, 31⟩ = some ⟨2026, 3, 31⟩ ∧
      neuerStichtag ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ = some ⟨2026, 1, 1⟩ := by decide +kernel

/-- § 129: Die Stufe sinkt durch den Wechsel nie. -/
theorem wechsel_nie_tiefer (derzeit rechnerisch : Nat) : derzeit ≤ (gleicheKlasse derzeit rechnerisch).1 := by
  unfold gleicheKlasse
  split
  · simp
  · simp; omega

example : 5 ≤ (gleicheKlasse 5 3).1 := wechsel_nie_tiefer 5 3
example : gleicheKlasse 5 3 = (5, true) ∧ gleicheKlasse 3 5 = (5, false) := by decide

/-- Keiner der Gründe. -/
def musterOhneGrund : Gruende := ⟨false, .nein, false, false, .nein, .nein⟩

/-- § 130 Abs 3: Ohne Grund nach Abs 2 bleibt das bisherige Entgelt, solange das neue darunter liegt. -/
theorem bedingte_rueckstufung (alt neu : Nat) (h : neu ≤ alt) :
    entgeltNachRueckstufung ⟨2026, 3, 1⟩ musterOhneGrund false alt neu 1 = .bedingt alt := by
  have hd : Datum.lt ⟨2026, 3, 1⟩ ⟨2020, 1, 4⟩ = false := by decide
  simp [hd, entgeltNachRueckstufung, rueckstufungZulaessig, vertreten, musterOhneGrund, Wertung.oder, Wertung.ofBool,
    Nat.max_eq_left h]

example : entgeltNachRueckstufung ⟨2026, 3, 1⟩ musterOhneGrund false 320000 300000 1 = .bedingt 320000 :=
  bedingte_rueckstufung 320000 300000 (by decide)

/-- § 130 Abs 4: Teilzeit zur Kinderbetreuung ohne sonstigen Grund: das bisherige Entgelt anteilig. -/
theorem teilzeit_aliquot :
    entgeltNachRueckstufung ⟨2026, 3, 1⟩ musterOhneGrund true 320000 300000 (1 / 2) = .aliquot 160000 := by decide +kernel

/-- § 130 Abs 2 und 4: Teilzeit, die zugleich im eigenen Interesse liegt: `offen`. -/
theorem teilzeit_und_eigenes_interesse :
    entgeltNachRueckstufung ⟨2026, 3, 1⟩ { musterOhneGrund with interessePerson := .ja } true 320000 300000 (1 / 2) = .offen := by
  decide +kernel

/-- § 130: Für Verwendungsänderungen vor dem 4. Jänner 2020 rechnet das Modell nicht. -/
theorem vor_4_jaenner_offen :
    entgeltNachRueckstufung ⟨2020, 1, 3⟩ musterOhneGrund false 320000 300000 1 = .offen ∧
      entgeltNachRueckstufung ⟨2020, 1, 4⟩ musterOhneGrund false 320000 300000 1 = .bedingt 320000 := by decide +kernel

/-- § 130 Abs 2: Eine zu vertretende Leistungsbeurteilung macht die Rückstufung zulässig, eine Organisationsänderung nicht. -/
theorem vertreten_oder_nicht :
    rueckstufungZulaessig { musterOhneGrund with erwartungenNichtErfuellt := true } = .ja ∧
      rueckstufungZulaessig musterOhneGrund = .nein ∧
      rueckstufungZulaessig { musterOhneGrund with pflichtverletzungUnvertretbar := .offen } = .offen := by decide

/-- § 130 Abs 2 lit d: Auch ein anderer zu vertretender Grund als die beiden Beispiele macht die Rückstufung zulässig. -/
theorem anderer_vertretbarer_grund :
    rueckstufungZulaessig { musterOhneGrund with sonstigerVertretbarerGrund := .ja } = .ja ∧
      wahrungBleibt false { musterOhneGrund with sonstigerVertretbarerGrund := .ja } = .nein := by decide

/-- § 130 Abs 5: Die Wahrung bleibt ohne Grund, endet mit Zustimmung oder höherem Entgelt aus Höherstufung, nicht mit dem
    Ende einer Befristung. -/
theorem wahrung_grenzen :
    wahrungBleibt false musterOhneGrund = .ja ∧ wahrungBleibt false { musterOhneGrund with zustimmung := true } = .nein ∧
      wahrungBleibt true musterOhneGrund = .nein ∧
      wahrungBleibt false { musterOhneGrund with befristungEndet := true } = .ja := by decide

/-- § 117 Abs 4: zwei Klassen höher: am Tag vor dem Jahrestag befristet, am Jahrestag nicht mehr; eine Klasse höher nie. -/
theorem hoeherstufung_probejahr_grenze :
    alsBefristet 8 10 ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = some true ∧ alsBefristet 8 10 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some false ∧
      alsBefristet 8 9 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = some false ∧ alsBefristet 8 10 ⟨2019, 12, 31⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

/-- § 117 Abs 4: Eine Höherstufung um nur eine Klasse gilt nie als befristet. -/
theorem eine_klasse_nie_befristet (alt : Nat) (beginn tag : Datum) : alsBefristet alt (alt + 1) beginn tag ≠ some true := by
  unfold alsBefristet; split <;> simp

example : alsBefristet 8 10 ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none := by decide
example : alsBefristet 7 8 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ≠ some true := eine_klasse_nie_befristet 7 _ _

/-- § 117 Abs 2: Ohne einen der Fälle und bei unzumutbarer Änderung im Einzelfall nicht ohne Zustimmung; mit derselben
    Modellfunktion zulässig. -/
theorem wechsel_zustimmung_grenze :
    ohneZustimmungZulaessig ⟨2026, 3, 1⟩ ⟨false, .nein, false, .nein⟩ .nein = .nein ∧
      ohneZustimmungZulaessig ⟨2026, 3, 1⟩ ⟨true, .nein, false, .nein⟩ .nein = .ja ∧
      ohneZustimmungZulaessig ⟨2026, 3, 1⟩ ⟨false, .nein, false, .nein⟩ .offen = .offen := by decide

/-- § 127 Abs 3: die drei Fälle. -/
theorem art_faelle : art 8 9 = .hoeherstufung ∧ art 8 8 = .gleicheKlasse ∧ art 8 7 = .rueckstufung := by decide

end AustrianLawLean.TirGVBG.Stufenwechsel

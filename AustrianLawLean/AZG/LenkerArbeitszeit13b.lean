import AustrianLawLean.AZG.Nachtarbeit12a
import AustrianLawLean.AZG.Ueberstunden7
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitszeit, Ruhepausen und Nachtarbeit am Steuer (§§ 13b, 13c, 14 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 13b (`NOR40080992`),
§ 13c (`NOR40188869`), § 14 (`NOR40080994`).

§ 13b und § 14 gelten ab 1. Juli 2006, § 13c ab 1. Jänner 2017.

Alles gilt nur für Lenker im Arbeitsverhältnis ab 18 Jahren (§§ 1, 13a AZG, `AZG.Fahrzeuge13`). Gerechnet wird die geltende
Fassung. Nur `tagHoechstLenker` hat ein Datum; die übrigen Funktionen rechnen auch für frühere Tage die geltende Fassung. Ob sie am Tag
des Sachverhalts galt, muss der Aufrufer prüfen.

Zitate:
* **§ 13b AZG:**
  * § 13b Abs 1 Satz 1: „Die Arbeitszeit für Lenker umfasst die Lenkzeiten, die Zeiten für sonstige Arbeitsleistungen und die Zeiten der Arbeitsbereitschaft ohne die Ruhepausen.“
  * § 13b Abs 1 Satz 2: „Bei Teilung der täglichen Ruhezeit oder bei Unterbrechung der täglichen Ruhezeit bei kombinierter Beförderung beginnt eine neue Tagesarbeitszeit nach Ablauf der gesamten Ruhezeit.“
  * § 13b Abs 2 Satz 1: „Der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, kann zusätzlich zu den nach § 7 Abs. 1 zulässigen Überstunden weitere Überstunden zulassen.“
  * § 13b Abs 2 Satz 2: „Die wöchentliche Höchstarbeitszeit darf in einzelnen Wochen 60 Stunden und innerhalb eines Durchrechnungszeitraumes von bis zu 17 Wochen im Durchschnitt 48 Stunden nicht überschreiten.“
  * § 13b Abs 2 Satz 3: „Der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, kann den Durchrechnungszeitraum aus objektiven, technischen oder arbeitsorganisatorischen Gründen auf bis zu 26 Wochen verlängern.“
  * § 13b Abs 3: „Der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, kann abweichend von Abs. 2 eine durchschnittliche wöchentliche Höchstarbeitszeit von bis zu 55 Stunden zulassen, wenn zumindest die über 48 Stunden hinausgehende Arbeitszeit in Form von Arbeitsbereitschaft geleistet wird.“
  * § 13b Abs 4: „Der Arbeitgeber hat den Lenker bei Begründung des Arbeitsverhältnisses bzw. vor dem erstmaligen Einsatz als Lenker schriftlich aufzufordern, ihm schriftliche Aufzeichnungen über all jene bei einem anderen Arbeitgeber geleisteten Arbeitszeiten vorzulegen, die ihm nicht ohnehin aufgrund des Herunterladens von der Fahrerkarte gemäß § 17a Abs. 2 bekannt sind.“
* **§ 13c AZG:**
  * § 13c Abs 1 Satz 1: „Abweichend von § 11 Abs. 1 ist die Tagesarbeitszeit“
  * § 13c Abs 1 Z 1: „bei einer Gesamtdauer zwischen sechs und neun Stunden durch eine Ruhepause von mindestens 30 Minuten,“
  * § 13c Abs 1 Z 2: „bei einer Gesamtdauer von mehr als neun Stunden durch eine Ruhepause von mindestens 45 Minuten,“
  * § 13c Abs 1 Schlussteil Satz 1: „zu unterbrechen.“
  * § 13c Abs 1 Schlussteil Satz 2: „Die Ruhepause ist spätestens nach sechs Stunden einzuhalten.“
  * § 13c Abs 2: „Die Ruhepause kann in mehrere Teile von mindestens 15 Minuten aufgeteilt werden.“
  * § 13c Abs 3: „Für den regionalen Kraftfahrlinienverkehr kann durch Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, durch Betriebsvereinbarung, auch zugelassen werden, dass die Ruhepause in einen Teil von mindestens 20 Minuten und einen bzw. mehrere Teile von mindestens zehn Minuten geteilt wird.“
  * § 13c Abs 4: „Bei Teilung der Ruhepause nach Abs. 2 oder 3 ist der erste Teil nach spätestens sechs Stunden einzuhalten.“
  * § 13c Abs 5 Satz 1: „Bei Mehrfahrerbetrieb gemäß Art. 4 lit. o der Verordnung (EG) Nr. 561/2006 kann die Ruhepause bei Tourneetransporten mit Spezialkraftwagen zur Personenbeförderung im fahrenden Fahrzeug verbracht werden.“
  * § 13c Abs 5 Satz 2: „Die Ruhepause gilt in diesen Fällen als Arbeitszeit.“
  * § 13c Abs 5 Satz 3: „Beginn und Ende der Ruhepause sind spätestens am Ende der Einsatzzeit handschriftlich auf einem Ausdruck aus dem Kontrollgerät zu vermerken.“
  * § 13c Abs 6 Satz 1: „Spezialkraftwagen zur Personenbeförderung bei Tourneetransporten im Sinne des Abs. 5 sind Fahrzeuge, die“
  * § 13c Abs 6 Z 1: „im Rahmen der nichtlinienmäßigen Personenbeförderung verwendet werden, jedoch nicht als Fahrzeuge der Klassen M1, M2 oder M3 gemäß § 3 Abs. 1 des Kraftfahrgesetzes 1967 (KFG), BGBl. Nr. 267, zugelassen sowie mit einem digitalen Kontrollgerät ausgestattet sind und“
  * § 13c Abs 6 Z 2 Satz 1: „aufgrund besonderer konstruktiver Merkmale über eine Ausrüstung verfügen, die den Lenkerinnen und Lenkern eine erholungswirksame Ruhepause auch während der Fahrt ermöglichen.“
  * § 13c Abs 6 Z 2 Satz 2: „Während der Ruhepause muss eine Sitzgelegenheit sowie eine Schlafgelegenheit zur Verfügung stehen, die nach den kraftfahrrechtlichen Vorschriften für die Beförderung von Personen im Liegen zugelassen ist.“
  * § 13c Abs 6 Z 2 Satz 3: „Die Schlafgelegenheit muss unfallsicher konstruiert und entsprechend geprüft sein.“
  * § 13c Abs 6 Schlussteil: „Abs. 5 gilt nicht für Leer- oder Überstellungsfahrten.“
* **§ 14 AZG:**
  * § 14 Abs 1 Satz 1: „Im Sinne dieser Bestimmung gilt“
  * § 14 Abs 1 Z 1: „als Nacht die Zeit zwischen 0.00 Uhr und 04.00 Uhr,“
  * § 14 Abs 1 Z 2: „als Nachtarbeit jede Tätigkeit, die in diesem Zeitraum ausgeübt wird.“
  * § 14 Abs 2: „Die Tagesarbeitszeit eines Lenkers darf an Tagen, an denen er Nachtarbeit leistet, zehn Stunden nicht überschreiten.“
  * § 14 Abs 3: „Dem Lenker gebührt für Nachtarbeit binnen 14 Tagen ein Ausgleich durch eine Verlängerung einer täglichen oder wöchentlichen Ruhezeit im Ausmaß der geleisteten Nachtarbeit.“
  * § 14 Abs 4: „Der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, kann aus objektiven, technischen oder arbeitsorganisatorischen Gründen Abweichungen von Abs. 1 bis 3 zulassen.“
  * § 14 Abs 5: „§ 12a Abs. 4 bis 6 ist nicht anzuwenden.“
  * § 14 Abs 6: „Die Definition der Nacht gemäß § 12a Abs. 1 bleibt hinsichtlich des Versetzungsanspruches (§ 12c) und des Rechts auf Information (§ 12d), die Definition der Nacht gemäß § 12b Abs. 2 Z 1 hinsichtlich der Untersuchungen (§ 12b) unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: ‚AZG §13b‘ 0, ‚§13c‘ 0, ‚§14‘ 8 Treffer (gelesen), ‚§13a‘ 0; VwGH ‚AZG §13‘ 1 Treffer; VwGH zu
§§ 13c und 14 in der geltenden Fassung nicht abgefragt. Der Volltext wurde nur für die unten genannte Entscheidung 8ObA35/20k gelesen.

* **OGH 8ObA35/20k** (27. Mai 2020, `ECLI:AT:OGH0002:2020:008OBA00035.20K.0527.000`, außerordentliche Revision zurückgewiesen): Zu
  § 13b Abs 1 rechnet das Gericht Be- und Entladen, Wartung und Formalitäten zu den sonstigen Arbeitsleistungen. Arbeitsbereitschaft
  sind vor allem Wartezeiten, während derer sich der Lenker ständig zur Weiterfahrt bereithalten und grundsätzlich beim Fahrzeug
  bleiben muss; eine Zeit, über die er nach Belieben verfügen kann, ist keine Arbeitszeit.
* **OGH RS0051919** (`ECLI:AT:OGH0002:1993:RS0051919`): »Soweit die Einsatzzeit nicht Arbeitszeit im Sinne des § 14 Abs 1 AZG umfasst und auf Ruhepausen nach § 11 AZG oder diesen gleichzuhaltende Lenkpausen entfällt, steht dafür nach dem Gesetz keine Entlohnung zu, und zwar auch dann nicht, wenn sie das in § 11 AZG bzw in Abschn III Z 2 lit KollV vorgesehene Mindestausmaß von einer halben Stunde überschreiten.« Der Satz ergeht zur alten
  Gliederung (§ 14 als Arbeitszeit); die Rechtssatzkette reicht bis 2025.
* **OGH RS0051964** (`ECLI:AT:OGH0002:1993:RS0051964`): »Liegt bei einem sogenannten "Zweiteiler - Dienst" eines Kraftfahrers, der bei einem städtischen Verkehrsunternehmen im Linienverkehr (Personenbeförderung) tätig ist, zwischen dem ersten und dem zweiten Teil des Dienstes eine Pause von zwei bis fünf Stunden, handelt es sich bei diesem Zeiten um keine Arbeitszeit, zumal nach den Feststellungen kein Anhaltspunkt dafür vorliegt, dass es sich dabei um Wartezeiten während einer Einsatzzeit handelt.«
* **VwGH 93/18/0147** (8. Juli 1993, `ECLI:AT:VWGH:1993:1993180147.X01`, zu §§ 5, 13, 14 in der alten Gliederung): Auch bei Lenkern
  kann der Kollektivvertrag die Tagesarbeitszeit unter den Voraussetzungen des § 5 Abs 1 verlängern. Nicht gerechnet.
* Gestrichen: RS0038089 (Mitverschulden, Modul `AZG.EinsatzUndKontrolle16`), RS0051945, RS0051961, RS0051968 (Lenkpausen, Modul
  `AZG.SonstigeFahrzeuge14a`), RS0051949 (Wettbewerbsrecht), RS0109386 (bezahlte Stehzeit, Modul `AZG.EinsatzUndKontrolle16`).

## Spannungen

**Wortlautfragen.**
* § 13c Abs 1 Z 1 nennt ‚zwischen sechs und neun Stunden‘, § 11 Abs 1 ‚mehr als sechs Stunden‘. Bei genau sechs Stunden
  Tagesarbeitszeit ist offen, ob die halbe Stunde nötig ist.
* § 13b Abs 3 sagt ‚die über 48 Stunden hinausgehende Arbeitszeit‘ müsse Arbeitsbereitschaft sein. Ob je Woche oder im Ganzen des
  Durchrechnungszeitraums gerechnet wird, steht dort nicht; wo beide Lesarten auseinandergehen, ist das Ergebnis offen
  (`azg_bereitschaft_je_woche_oder_gesamt`).
* § 13b Abs 2 nennt den Kollektivvertrag und nur ‚für Betriebe, für die kein Kollektivvertrag wirksam ist‘ die Betriebsvereinbarung. Ob
  daneben eine Ermächtigung des Kollektivvertrags an die Betriebsvereinbarung nach § 1a Z 1 wirkt, sagt der Satz nicht (`offen`).
* § 14 Abs 4 erlaubt ‚Abweichungen von Abs. 1 bis 3‘ durch Kollektivvertrag aus objektiven Gründen. Welche Grenzen dann gelten, sagt das
  Gesetz nicht; das Modell gibt dann keine Zahl.
* § 9 Abs 2 lässt die Tagesarbeitszeit ‚im Falle des § 13b Abs. 2 und 3‘ zwölf Stunden überschreiten, ohne eine neue Grenze zu nennen.
  Das Modell gibt dann keine Tagesgrenze an; die übrigen Grenzen (Nachtarbeit, Woche, Einsatzzeit) bleiben.

## Befunde

* **Befund:** Die Lenkerwoche darf 60 Stunden erreichen, im Schnitt von höchstens 17 Wochen aber nur 48 (`azg_wochen_60_und_48`).
* **Befund:** An Tagen mit Arbeit zwischen 0 und 4 Uhr sind höchstens zehn Stunden Tagesarbeitszeit erlaubt (`azg_nacht_zehn_stunden`).
* **Befund:** Lässt der Kollektivvertrag für Lenker längere Wochen zu, gilt an Tagen ohne Nachtarbeit die Grenze von zwölf Stunden nicht
  (`azg_zwoelf_stunden_nicht_immer`).
* **Befund:** Eine zusätzliche kurze Unterbrechung macht eine genügende Ruhepause nicht ungültig (`azg_pause_ueberzaehliger_teil`).
* **Befund:** Für die Pause zählt die Tagesarbeitszeit; bei mehr als neun Stunden sind es 45 Minuten, spätestens nach sechs Stunden
  (`azg_pausen_grenzen`).

**Annahmen:** Zeiten in Minuten, Wochen als Liste mit einem Eintrag je Woche, Tage als Tageszahlen. Die Frist von 14 Tagen für den
Ausgleich ist eine Verlängerung der Ruhe und rückt nicht auf den nächsten Werktag (Lesart: bloßer Zeitablauf).

## Nicht modelliert

* @nicht-modelliert p14/abs1/satz1: Einleitungssatz der Begriffe.
* Kollektivvertragliche Abweichungen im Einzelnen, die Verordnungen nach § 15e, Strafen (§ 28).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13b, 13c, 14 AZG, OGH RS0051919, RS0051964, VwGH 93/18/0147 | `azg_wochen_60_und_48`, `azg_pausen_grenzen`, `azg_nacht_zehn_stunden`

set_option autoImplicit false

namespace AustrianLawLean.AZG.LenkerArbeitszeit13b

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## § 13b Abs 1: Arbeitszeit und neue Tagesarbeitszeit -/

/-- Was der Lenker in einem Zeitabschnitt tut. -/
inductive Taetigkeit where
  | lenken
  | sonstigeArbeit
  | bereitschaft
  | ruhepause
  /-- Ruhepause, die im fahrenden Fahrzeug verbracht wird (§ 13c Abs 5). -/
  | ruhepauseImFahrendenFahrzeug
  deriving DecidableEq, Repr

/-- § 13b Abs 1 Satz 1: Arbeitszeit sind Lenkzeit, sonstige Arbeitsleistungen und Arbeitsbereitschaft ohne die Ruhepausen (Minuten).
    @key p13b/abs1/satz1 -/
def arbeitszeit (abschnitte : List (Taetigkeit × Nat)) : Nat :=
  ((abschnitte.filter (fun a => decide (a.1 ≠ .ruhepause) && decide (a.1 ≠ .ruhepauseImFahrendenFahrzeug))).map Prod.snd).foldl (· + ·) 0

/-- Ab wann nach einer besonderen Ruhezeit ein neuer Arbeitstag beginnt. -/
inductive Tagesbeginn where
  | nachGesamterRuhezeit
  | nachAchtstuendigemTeil
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 13b Abs 1 Satz 2, § 15a Abs 2 Satz 2 und § 16 Abs 1 Satz 2: neuer Arbeitstag bzw. neue Einsatzzeit nach Teilung oder
    Unterbrechung der täglichen Ruhezeit. Bei Teilung im regionalen Linienverkehr schon nach dem achtstündigen Teil, sonst nach der
    gesamten Ruhezeit. Ohne Teilung und Unterbrechung sagt der Satz nichts.
    @key p13b/abs1/satz2
    @key p15a/abs2/satz2 -/
def neuerTag (regionaleLinie geteilt unterbrochenKombinierteBefoerderung : Bool) : Tagesbeginn :=
  if unterbrochenKombinierteBefoerderung then .nachGesamterRuhezeit
  else if geteilt then (if regionaleLinie then .nachAchtstuendigemTeil else .nachGesamterRuhezeit)
  else .nichtGeregelt

/-! ## Zulassung durch Kollektivvertrag oder Betriebsvereinbarung -/

/-- Der Weg der §§ 13b bis 16: der Kollektivvertrag; ‚für Betriebe, für die kein Kollektivvertrag wirksam ist‘, die
    Betriebsvereinbarung. Ist ein Kollektivvertrag wirksam, lässt er die Sache nicht zu, aber ermächtigt die Betriebsvereinbarung,
    die sie zulässt (§ 1a Z 1), ist es `offen`. -/
def zulassung (kvWirksam kvLaesstZu kvErmaechtigtBv bvLaesstZu : Bool) : Wertung :=
  if kvWirksam then (if kvLaesstZu then .ja else if kvErmaechtigtBv && bvLaesstZu then .offen else .nein)
  else .ofBool bvLaesstZu

/-! ## § 13b Abs 2 und 3: Höchstarbeitszeit -/

/-- § 13b Abs 2 Satz 1: Sind `ueberstunden` in der Woche über die 20 des § 7 Abs 1 hinaus zulässig? Bis 20 sagt der Satz nichts (`offen`;
    die Voraussetzungen stehen in § 7 Abs 1), darüber braucht es die Zulassung.
    @key p13b/abs2/satz1 -/
def weitereUeberstunden (ueberstunden : Nat) (z : Wertung) : Wertung := if ueberstunden ≤ 20 then .offen else z

/-- § 13b Abs 2 Satz 3: Der Durchrechnungszeitraum: bis 17 Wochen; länger bis 26 nur mit Zulassung durch Kollektivvertrag oder
    Betriebsvereinbarung aus objektiven, technischen oder arbeitsorganisatorischen Gründen.
    @key p13b/abs2/satz3 -/
def zeitraumZulaessig (wochen : Nat) (z gruende : Wertung) : Wertung :=
  if wochen = 0 then .offen else if wochen ≤ 17 then .ja else if wochen ≤ 26 then .und z gruende else .nein

/-- § 13b Abs 2 Satz 2: keine Woche über 60 Stunden. `wochen` in Minuten. -/
def einzelwochenOk (wochen : List Nat) : Bool := wochen.all (fun w => decide (w ≤ 3600))

/-- Durchschnitt höchstens `hoechstMinuten` je Woche im Zeitraum. -/
def schnittOk (hoechstMinuten : Nat) (wochen : List Nat) : Bool :=
  decide (wochen.foldl (· + ·) 0 ≤ hoechstMinuten * wochen.length)

/-- § 13b Abs 2 Satz 2 und 3: Hält der Durchrechnungszeitraum (je Woche ein Eintrag in Minuten) die Grenzen? 60 Stunden je Woche,
    48 im Schnitt, zulässiger Zeitraum. Ohne Wochen gibt es keine Antwort.
    @key p13b/abs2/satz2 -/
def abs2Ok (wochen : List Nat) (z gruende : Wertung) : Wertung :=
  if wochen.isEmpty then .offen else
  .und (zeitraumZulaessig wochen.length z gruende) (.ofBool (einzelwochenOk wochen && schnittOk 2880 wochen))

/-- Lesart ‚im Ganzen‘: Die Stunden über 48 im Schnitt sind höchstens so viele wie die Arbeitsbereitschaft des Zeitraums. -/
def bereitschaftGesamt (wochen : List (Nat × Nat)) : Bool :=
  decide ((wochen.map Prod.fst).foldl (· + ·) 0 ≤ 2880 * wochen.length + (wochen.map Prod.snd).foldl (· + ·) 0)

/-- Lesart ‚je Woche‘: In jeder Woche sind die Stunden über 48 Arbeitsbereitschaft. -/
def bereitschaftJeWoche (wochen : List (Nat × Nat)) : Bool := wochen.all (fun w => decide (w.1 ≤ 2880 + w.2))

/-- Beide Lesarten, nur bei Übereinstimmung ja oder nein. -/
def bereitschaftDeckt (wochen : List (Nat × Nat)) : Wertung :=
  if bereitschaftGesamt wochen && bereitschaftJeWoche wochen then .ja
  else if !bereitschaftGesamt wochen && !bereitschaftJeWoche wochen then .nein
  else .offen

/-- § 13b Abs 3: durchschnittlich bis 55 Stunden, wenn zugelassen und die Stunden über 48 zumindest Arbeitsbereitschaft sind. Die
    60 Stunden je Woche des Abs 2 bleiben, weil Abs 3 nur vom Durchschnitt abweicht. `wochen`: je Woche Arbeitszeit und davon
    Arbeitsbereitschaft in Minuten; `z55` die Zulassung von Abs 3, `zRaum` und `gruende` die für den verlängerten Zeitraum.
    @key p13b/abs3 -/
def abs3Ok (wochen : List (Nat × Nat)) (z55 zRaum gruende : Wertung) : Wertung :=
  if wochen.isEmpty then .offen else
  .und (.und z55 (zeitraumZulaessig wochen.length zRaum gruende))
    (.und (.ofBool (einzelwochenOk (wochen.map Prod.fst) && schnittOk 3300 (wochen.map Prod.fst))) (bereitschaftDeckt wochen))

/-! ## § 13b Abs 4: Stunden bei anderen Arbeitgebern -/

/-- § 13b Abs 4: Nur die Zeiten bei anderen Arbeitgebern, die nicht ohnehin durch das Herunterladen der Fahrerkarte bekannt sind, sind
    anzufordern. `zeiten`: je Zeitraum die Stunden und ob sie aus der Karte bekannt sind.
    @key p13b/abs4 -/
def anzufordern (zeiten : List (Nat × Bool)) : List Nat := (zeiten.filter (fun z => !z.2)).map Prod.fst

/-- § 13b Abs 4: Die Aufforderung ist schriftlich und bei Begründung des Arbeitsverhältnisses bzw. vor dem erstmaligen Einsatz als
    Lenker. Tageszahlen: am Tag des ersten Einsatzes ist wegen ‚vor‘ offen.
    @key p13b/abs4 -/
def aufforderungOk (schriftlich : Bool) (aufforderungTag ersterEinsatzTag : Nat) : Wertung :=
  if !schriftlich || decide (ersterEinsatzTag < aufforderungTag) then .nein
  else if aufforderungTag = ersterEinsatzTag then .offen else .ja

/-! ## Höchste Tagesarbeitszeit (§ 9 Abs 1 und 2, § 14 Abs 2 und 4) -/

/-- Höchste Tagesarbeitszeit eines Lenkers. -/
inductive Tagesgrenze where
  | hoechstens (minuten : Nat)
  /-- § 9 Abs 2: Die zwölf Stunden des § 9 Abs 1 dürfen überschritten werden; eine neue Zahl nennt der Satz nicht. -/
  | keineNachParagraf9
  | offen
  deriving DecidableEq, Repr

/-- Seit diesem Tag gelten §§ 13b und 14 in der geltenden Fassung. -/
def paragraf14Ab : Datum := ⟨2006, 7, 1⟩

/-- Höchste Tagesarbeitszeit. An Tagen mit Nachtarbeit zehn Stunden (§ 14 Abs 2), außer ein Kollektivvertrag weicht nach § 14 Abs 4 ab
    (dann offen). Sonst zwölf Stunden (§ 9 Abs 1, `Ueberstunden7.tagHoechst`; offen vor dem 1. September 2018), außer im Fall des § 13b
    Abs 2 oder 3: `zulassung13b` ist die Zulassung der Verlängerung durch Kollektivvertrag oder Betriebsvereinbarung (`zulassung`).
    @key p14/abs2
    @key p14/abs4
    @key p9/abs2 -/
def tagHoechstLenker (tag : Datum) (nachtarbeit : Bool) (abweichung zulassung13b : Wertung) : Tagesgrenze :=
  if Datum.lt tag paragraf14Ab then .offen
  else if nachtarbeit then (match abweichung with | .nein => .hoechstens 600 | _ => .offen)
  else match Ueberstunden7.tagHoechst tag false with
    | none => .offen
    | some stunden => match zulassung13b with
      | .nein => .hoechstens (stunden * 60)
      | .ja => .keineNachParagraf9
      | .offen => .offen

/-! ## § 13c: Ruhepausen -/

/-- § 13c Abs 1 Z 1 und 2: Mindestpause in Minuten nach der Tagesarbeitszeit `t` in Minuten. Unter sechs Stunden verlangt weder § 13c
    noch § 11 eine Pause; bei genau sechs Stunden ist es offen.
    @key p13c/abs1/satz1
    @key p13c/abs1/z1
    @key p13c/abs1/z2
    @key p13c/abs1/s1/satz1 -/
def mindestPause (t : Nat) : Option Nat :=
  if t < 360 then some 0 else if t = 360 then none else if t ≤ 540 then some 30 else some 45

/-- Nur Teile ab der Mindestlänge zählen; kürzere Unterbrechungen sind kein Teil der Pause (wie bei der Lenkpause, RS0051945). -/
def tragendeTeile (mindest : Nat) (teile : List Nat) : List Nat := teile.filter (fun t => decide (mindest ≤ t))

/-- § 13c Abs 2 und 3: Genügt die Teilung? Entweder Teile ab 15 Minuten, die zusammen die Mindestpause `noetig` ergeben; oder, im
    regionalen Linienverkehr und wenn zugelassen, Teile ab zehn Minuten, davon einer ab 20. Zusätzliche kürzere Unterbrechungen
    schaden nicht.
    @key p13c/abs2
    @key p13c/abs3 -/
def teilungOk (noetig : Nat) (teile : List Nat) (linieZugelassen : Wertung) : Wertung :=
  if noetig ≤ (tragendeTeile 15 teile).foldl (· + ·) 0 then .ja
  else if decide (noetig ≤ (tragendeTeile 10 teile).foldl (· + ·) 0) && teile.any (fun t => decide (20 ≤ t)) then linieZugelassen
  else .nein

/-- § 13c Abs 1 und 4: Genügen die Pausen? `t` Tagesarbeitszeit, `vorErsterPause` Arbeitsminuten vor dem ersten anrechenbaren Teil (höchstens
    sechs Stunden, wenn eine Pause nötig ist), `teile` die Teile in Minuten.
    @key p13c/abs1/s1/satz2
    @key p13c/abs4 -/
def pausenOk (t vorErsterPause : Nat) (teile : List Nat) (linieZugelassen : Wertung) : Wertung :=
  match mindestPause t with
  | some 0 => .ja
  | some n => .und (.ofBool (decide (vorErsterPause ≤ 360))) (teilungOk n teile linieZugelassen)
  | none => if decide (vorErsterPause ≤ 360) && teilungOk 30 teile linieZugelassen == .ja then .ja else .offen

/-! ### § 13c Abs 5 und 6: Tourneetransporte -/

/-- Umstände der Pause im fahrenden Fahrzeug. -/
structure Tournee where
  /-- Mehrfahrerbetrieb nach Art 4 lit o der VO (EG) Nr. 561/2006. -/
  mehrfahrer : Bool
  tourneetransport : Bool
  /-- Nichtlinienmäßige Personenbeförderung. -/
  nichtLinienmaessig : Bool
  /-- Nicht als Klasse M1, M2 oder M3 (§ 3 Abs 1 KFG) zugelassen. -/
  nichtKlasseM : Bool
  digitalesKontrollgeraet : Bool
  /-- Ausrüstung, die eine erholungswirksame Ruhepause während der Fahrt ermöglicht. -/
  erholungsausruestung : Bool
  /-- Sitz- und zum Liegen zugelassene Schlafgelegenheit während der Pause. -/
  sitzUndLiegeplatz : Bool
  /-- Schlafgelegenheit unfallsicher konstruiert und geprüft. -/
  unfallsicherGeprueft : Bool
  leerOderUeberstellung : Bool
  deriving DecidableEq, Repr

/-- § 13c Abs 6: Spezialkraftwagen zur Personenbeförderung.
    @key p13c/abs6/satz1
    @key p13c/abs6/z1
    @key p13c/abs6/z2/satz1
    @key p13c/abs6/z2/satz2
    @key p13c/abs6/z2/satz3 -/
def spezialkraftwagen (t : Tournee) : Bool :=
  t.nichtLinienmaessig && t.nichtKlasseM && t.digitalesKontrollgeraet && t.erholungsausruestung && t.sitzUndLiegeplatz &&
    t.unfallsicherGeprueft

/-- § 13c Abs 5 Satz 1 und Abs 6 Schlussteil: Darf die Pause im fahrenden Fahrzeug verbracht werden?
    @key p13c/abs5/satz1
    @key p13c/abs6/s1 -/
def pauseImFahrzeug (t : Tournee) : Bool := t.mehrfahrer && t.tourneetransport && spezialkraftwagen t && !t.leerOderUeberstellung

/-- § 13c Abs 5 Satz 2: Eine Pause, die tatsächlich im fahrenden Fahrzeug verbracht wird, zählt zur Arbeitszeit, wenn Abs 5 und 6 das
    erlauben; Pausen im Stand zählen nicht. Wird im fahrenden Fahrzeug pausiert, ohne dass es erlaubt ist, sagt der Satz nichts
    (`none`).
    @key p13c/abs5/satz2 -/
def arbeitszeitMitTournee (abschnitte : List (Taetigkeit × Nat)) (t : Tournee) : Option Nat :=
  let fahrend := (abschnitte.filter (fun a => decide (a.1 = .ruhepauseImFahrendenFahrzeug))).map Prod.snd
  if fahrend.isEmpty then some (arbeitszeit abschnitte)
  else if pauseImFahrzeug t then some (arbeitszeit abschnitte + fahrend.foldl (· + ·) 0)
  else none

/-- § 13c Abs 5 Satz 3: Beginn und Ende sind handschriftlich auf einem Ausdruck aus dem Kontrollgerät spätestens am Ende der
    Einsatzzeit zu vermerken (Zeitpunkte in Minuten).
    @key p13c/abs5/satz3 -/
def tourneeVermerkOk (handschriftlich aufAusdruck : Bool) (vermerkt einsatzEnde : Nat) : Bool :=
  handschriftlich && aufAusdruck && decide (vermerkt ≤ einsatzEnde)

/-! ## § 14: Nachtarbeit -/

/-- § 14 Abs 1: Minuten zwischen 0 und 4 Uhr der Schicht ab `von` (Minuten ab Mitternacht) mit Dauer `dauer`.
    @key p14/abs1/z1 -/
def nachtMinutenLenker (von dauer : Nat) : Nat :=
  let ende := von + dauer
  (min ende 240 - von) + (min ende 1680 - max von 1440) + (min ende 3120 - max von 2880)

/-- § 14 Abs 1 Z 2: Nachtarbeit ist jede Tätigkeit in diesem Zeitraum.
    @key p14/abs1/z2 -/
def nachtarbeit (von dauer : Nat) : Bool := decide (0 < nachtMinutenLenker von dauer)

/-- § 14 Abs 3: Ausgleich durch Verlängerung einer täglichen oder wöchentlichen Ruhezeit im Ausmaß der Nachtarbeit binnen 14 Tagen;
    vor der Nacht ist keiner. Weicht ein Kollektivvertrag nach § 14 Abs 4 ab, ist offen, was dann gilt.
    @key p14/abs3
    @key p14/abs4 -/
def nachtausgleichOk (nachtTag ausgleichTag nachtMinuten ausgleichMinuten : Nat) (abweichung : Wertung) : Wertung :=
  if abweichung = .nein then
    .ofBool (decide (nachtTag ≤ ausgleichTag) && decide (ausgleichTag ≤ nachtTag + 14) && decide (nachtMinuten ≤ ausgleichMinuten))
  else .offen

/-- Wofür ‚Nacht‘ gilt. -/
inductive Nachtzweck where
  | lenkerArbeitszeit
  | versetzungUndInformation
  | untersuchung
  deriving DecidableEq, Repr

/-- § 14 Abs 6: Für Versetzung (§ 12c) und Information (§ 12d) gilt die Nacht von 22 bis 5 Uhr (§ 12a Abs 1), für die Untersuchungen
    (§ 12b) die von 22 bis 6 Uhr (§ 12b Abs 2 Z 1), für die Arbeitszeit des Lenkers die von 0 bis 4 Uhr.
    @key p14/abs6 -/
def nachtMinutenFuer (z : Nachtzweck) (von dauer : Nat) : Nat :=
  match z with
  | .lenkerArbeitszeit => nachtMinutenLenker von dauer
  | .versetzungUndInformation => Nachtarbeit12a.nachtMinuten 5 von dauer
  | .untersuchung => Nachtarbeit12a.nachtMinuten 6 von dauer

/-- § 14 Abs 5: Die zusätzlichen Ruhezeiten nach § 12a Abs 4 bis 6 gelten für Lenker nicht (Abs 4 gerechnet; 0 Sekunden).
    @key p14/abs5 -/
def zusatzRuheSekunden (lenker : Bool) (nachtarbeitnehmer : Wertung) (bereitschaft : Bool) (tage : List Nat) : Option Nat :=
  if lenker then some 0 else Nachtarbeit12a.zusatzRuheSekunden4 nachtarbeitnehmer bereitschaft tage

/-! ## Sätze -/

/-- Befund (§ 13b Abs 1): Ruhepausen zählen nicht, Bereitschaft schon. -/
theorem azg_lenker_arbeitszeit :
    arbeitszeit [(.lenken, 240), (.ruhepause, 30), (.sonstigeArbeit, 60), (.bereitschaft, 45)] = 345 ∧
    neuerTag true true false = .nachAchtstuendigemTeil ∧ neuerTag false true false = .nachGesamterRuhezeit ∧
    neuerTag true true true = .nachGesamterRuhezeit ∧ neuerTag true false false = .nichtGeregelt := by
  decide

/-- Befund (§ 13b Abs 2): 60 Stunden in einzelnen Wochen, 48 im Schnitt; länger als 17 Wochen nur mit Zulassung und Gründen. -/
theorem azg_wochen_60_und_48 :
    abs2Ok [3600, 2160] .nein .nein = .ja ∧ abs2Ok [3601, 0] .nein .nein = .nein ∧ abs2Ok [2881] .nein .nein = .nein ∧
    abs2Ok (List.replicate 17 2880) .nein .nein = .ja ∧ abs2Ok (List.replicate 18 2880) .nein .ja = .nein ∧
    abs2Ok (List.replicate 26 2880) .ja .ja = .ja ∧ abs2Ok (List.replicate 26 2880) .ja .offen = .offen ∧
    abs2Ok (List.replicate 27 2880) .ja .ja = .nein ∧ abs2Ok [] .ja .ja = .offen ∧ abs3Ok [] .ja .ja .ja = .offen ∧
    zeitraumZulaessig 0 .ja .ja = .offen ∧ weitereUeberstunden 20 .nein = .offen ∧ weitereUeberstunden 21 .nein = .nein ∧ weitereUeberstunden 21 .ja = .ja := by
  decide +kernel

/-- § 13b Abs 3: bis 55 Stunden im Schnitt, mit Zulassung und Arbeitsbereitschaft. -/
theorem azg_bis_55_mit_bereitschaft :
    abs3Ok [(3300, 420), (3300, 420)] .ja .nein .nein = .ja ∧ abs3Ok [(3301, 500), (3300, 420)] .ja .nein .nein = .nein ∧
    abs3Ok [(3300, 420), (3300, 420)] .nein .nein .nein = .nein ∧ abs3Ok [(3300, 0)] .ja .nein .nein = .nein ∧
    abs3Ok [(3601, 3601)] .ja .nein .nein = .nein ∧ abs3Ok [(3000, 120)] .ja .nein .nein = .ja ∧
    abs3Ok [(3000, 119)] .ja .nein .nein = .nein := by
  decide

/-- Befund (§ 13b Abs 3): Je Woche oder im Ganzen ist offen. -/
theorem azg_bereitschaft_je_woche_oder_gesamt :
    bereitschaftDeckt [(3300, 0), (2400, 420)] = .offen ∧ bereitschaftDeckt [(3300, 420), (2880, 0)] = .ja ∧
    bereitschaftDeckt [(3000, 0), (3000, 0)] = .nein := by
  decide

/-- § 13b Abs 4: nur die nicht schon bekannten Zeiten, vor dem ersten Einsatz. -/
theorem azg_aufforderung :
    anzufordern [(20, false), (15, true), (10, false)] = [20, 10] ∧ aufforderungOk true 9 10 = .ja ∧
    aufforderungOk true 10 10 = .offen ∧ aufforderungOk true 11 10 = .nein ∧ aufforderungOk false 9 10 = .nein := by
  decide

/-- Befund (§ 13c): Schwellen der Pause. -/
theorem azg_pausen_grenzen :
    mindestPause 359 = some 0 ∧ mindestPause 360 = none ∧ mindestPause 361 = some 30 ∧ mindestPause 540 = some 30 ∧
    mindestPause 541 = some 45 ∧ pausenOk 600 360 [45] .nein = .ja ∧ pausenOk 600 361 [45] .nein = .nein ∧
    pausenOk 600 300 [44] .nein = .nein ∧ pausenOk 600 300 [30, 15] .nein = .ja ∧ pausenOk 600 300 [31, 14] .nein = .nein ∧
    pausenOk 500 300 [30] .nein = .ja ∧ pausenOk 500 300 [20, 10] .ja = .ja ∧ pausenOk 500 300 [20, 10] .nein = .nein ∧
    pausenOk 500 300 [20, 9] .ja = .nein ∧ pausenOk 500 300 [19, 11] .ja = .nein ∧ pausenOk 360 300 [] .nein = .offen ∧
    pausenOk 360 300 [30] .nein = .ja ∧ pausenOk 300 300 [] .nein = .ja := by
  decide

/-- § 13c Abs 5 und 6: alle Voraussetzungen; die Pause zählt dann als Arbeitszeit. -/
theorem azg_tournee_pause :
    pauseImFahrzeug ⟨true, true, true, true, true, true, true, true, false⟩ = true ∧
    pauseImFahrzeug ⟨true, true, true, true, true, true, true, true, true⟩ = false ∧
    pauseImFahrzeug ⟨false, true, true, true, true, true, true, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, false, true, true, true, true, true, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, true, false, true, true, true, true, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, true, true, false, true, true, true, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, true, true, true, false, true, true, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, true, true, true, true, false, true, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, true, true, true, true, true, false, true, false⟩ = false ∧
    pauseImFahrzeug ⟨true, true, true, true, true, true, true, false, false⟩ = false ∧
    arbeitszeit [(.lenken, 100), (.ruhepauseImFahrendenFahrzeug, 30)] = 100 ∧
    arbeitszeitMitTournee [(.lenken, 100), (.ruhepauseImFahrendenFahrzeug, 30), (.ruhepause, 20)]
      ⟨true, true, true, true, true, true, true, true, false⟩ = some 130 ∧
    arbeitszeitMitTournee [(.lenken, 100), (.ruhepause, 30)] ⟨true, true, true, true, true, true, true, true, false⟩ = some 100 ∧
    arbeitszeitMitTournee [(.lenken, 100), (.ruhepauseImFahrendenFahrzeug, 30)]
      ⟨true, true, true, true, true, true, true, true, true⟩ = none ∧
    tourneeVermerkOk true true 600 600 = true ∧ tourneeVermerkOk true true 601 600 = false ∧
    tourneeVermerkOk false true 1 600 = false ∧ tourneeVermerkOk true false 1 600 = false := by
  decide

/-- Befund (§ 14 Abs 1 und 2): Nachtarbeit ab der ersten Minute zwischen 0 und 4 Uhr begrenzt den Tag auf zehn Stunden. -/
theorem azg_nacht_zehn_stunden :
    nachtarbeit 0 1 = true ∧ nachtarbeit 240 600 = false ∧ nachtarbeit 1380 60 = false ∧ nachtarbeit 1380 61 = true ∧
    nachtMinutenLenker 1380 360 = 240 ∧ tagHoechstLenker ⟨2026, 1, 1⟩ true .nein .nein = .hoechstens 600 ∧
    tagHoechstLenker ⟨2026, 1, 1⟩ false .nein .nein = .hoechstens 720 ∧ tagHoechstLenker ⟨2026, 1, 1⟩ true .ja .nein = .offen ∧
    tagHoechstLenker ⟨2026, 1, 1⟩ true .nein .ja = .hoechstens 600 ∧ tagHoechstLenker ⟨2017, 1, 1⟩ false .nein .nein = .offen ∧
    tagHoechstLenker ⟨2006, 7, 1⟩ true .nein .nein = .hoechstens 600 ∧ tagHoechstLenker ⟨2006, 6, 30⟩ true .nein .nein = .offen := by
  decide

/-- Befund (§ 9 Abs 2): Mit Zulassung nach § 13b Abs 2 oder 3 gibt es keine Tagesgrenze von zwölf Stunden; das passt zur Liste in
    `Ueberstunden7.tagUeberZwoelfMoeglich`. -/
theorem azg_zwoelf_stunden_nicht_immer :
    tagHoechstLenker ⟨2026, 1, 1⟩ false .nein .ja = .keineNachParagraf9 ∧
    tagHoechstLenker ⟨2026, 1, 1⟩ false .nein .offen = .offen ∧
    Ueberstunden7.tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .lenker13b = some true := by
  decide

/-- Befund (§ 13c Abs 2): Die Pause von 45 Minuten am Stück oder in genügenden Teilen bleibt trotz eines zusätzlichen kurzen Teils
    gültig. -/
theorem azg_pause_ueberzaehliger_teil :
    teilungOk 30 [30, 5] .nein = .ja ∧ teilungOk 45 [45, 10] .nein = .ja ∧ teilungOk 45 [30, 15, 14] .nein = .ja ∧
    teilungOk 45 [30, 14] .nein = .nein ∧ teilungOk 45 [20, 14, 10] .ja = .nein ∧ teilungOk 30 [20, 10, 5] .ja = .ja ∧ teilungOk 30 [20, 10, 5] .nein = .nein ∧
    pausenOk 600 300 [45, 10] .nein = .ja ∧ pausenOk 500 300 [30, 5] .nein = .ja := by
  decide

/-- § 14 Abs 3: 14 Tage, Ausgleich im Ausmaß der Nachtarbeit. -/
theorem azg_nachtausgleich :
    nachtausgleichOk 100 114 180 180 .nein = .ja ∧ nachtausgleichOk 100 115 180 180 .nein = .nein ∧
    nachtausgleichOk 100 99 180 180 .nein = .nein ∧ nachtausgleichOk 100 101 180 179 .nein = .nein ∧
    nachtausgleichOk 100 115 180 180 .ja = .offen ∧ nachtausgleichOk 100 101 180 180 .offen = .offen := by
  decide

/-- Befund (§ 14 Abs 5 und 6): Drei Nachtbegriffe nebeneinander; § 12a Abs 4 gilt für Lenker nicht. -/
theorem azg_drei_naechte :
    nachtMinutenFuer .lenkerArbeitszeit 1320 120 = 0 ∧ nachtMinutenFuer .versetzungUndInformation 1320 120 = 120 ∧
    nachtMinutenFuer .versetzungUndInformation 300 60 = 0 ∧ nachtMinutenFuer .untersuchung 300 60 = 60 ∧
    zusatzRuheSekunden true .ja true [600, 600] = some 0 ∧ zusatzRuheSekunden false .ja true [600, 600] = some 9600 := by
  decide

/-- Zulassung: der wirksame Kollektivvertrag geht vor; die bloße Ermächtigung der Betriebsvereinbarung ist offen. -/
theorem azg_zulassung_kv_oder_bv :
    zulassung true true false false = .ja ∧ zulassung true false true true = .offen ∧ zulassung true false false true = .nein ∧
    zulassung true false true false = .nein ∧ zulassung false false false true = .ja ∧ zulassung false true true false = .nein := by
  decide

/-- Randwerte der Pause (§ 13c) und der Nacht (§ 14). -/
theorem azg_pause_und_nacht_raender :
    pausenOk 360 360 [30] .nein = .ja ∧ pausenOk 360 361 [30] .nein = .offen ∧ pausenOk 360 300 [29] .nein = .offen ∧
    pausenOk 500 300 [25, 9] .ja = .nein ∧ nachtMinutenLenker 0 240 = 240 ∧ nachtMinutenLenker 2880 240 = 240 ∧
    nachtMinutenLenker 2880 241 = 240 ∧ nachtMinutenLenker 2879 2 = 1 ∧ nachtausgleichOk 100 100 180 180 .nein = .ja ∧
    nachtMinutenFuer .versetzungUndInformation 240 60 = 60 ∧ nachtMinutenFuer .untersuchung 360 60 = 0 := by
  decide

end AustrianLawLean.AZG.LenkerArbeitszeit13b

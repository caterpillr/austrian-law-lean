import AustrianLawLean.VbgStrG.Enteignung
import AustrianLawLean.VbgStrG.Pflichten

/-!
# Vorarlberger Straßengesetz: Eigentum, Grundbuch, Bau und Entschädigungen der Nachbarn (§§ 7 Abs 2 und 3, 38, 44, 46)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 7 `LVB40041423` (gültig ab
18. 2. 2021), § 38 `LVB40009719` (ab 1. 1. 2014), § 44 `LVB40009722` (ab 1. 1. 2014), § 46 `LVB40009724` (ab 10. 9. 2014).
Zitate (RIS):
* **§ 7 Abs 2:** „Landesstraßen und Gemeindestraßen müssen im Eigentum des Straßenerhalters stehen. Dies gilt nicht für Tunnels im Zuge solcher Straßen.“
* **§ 7 Abs 3:** „Der Straßenerhalter ist verpflichtet, die Eintragung der im § 2 Abs. 4 vorgeschriebenen Bezeichnung zu beantragen.“ „Falls eine Straße infolge Auflassung oder Verlegung nicht mehr die Eigenschaft als öffentliche Straße besitzt, hat der Eigentümer die im § 2 Abs. 5 vorgeschriebene Löschung zu beantragen.“
* **§ 38 Abs 2:** „Wenn es die Verhältnisse erfordern, sind zum Schutz der Fußgänger innerhalb des Ortsgebietes an Landesstraßen und Gemeindestraßen Gehsteige oder kombinierte Geh- und Radwege zu errichten.“
* **§ 38 Abs 4:** „Unter Bau einer Straße ist der Neubau, der Ausbau, die Verlegung oder die Instandsetzung einer Straße zu verstehen.“
* **§ 38 Abs 5:** „Wenn aufgrund der geographischen und hydrogeologischen Verhältnisse zu befürchten ist, dass im Falle ihres Auslaufens wassergefährdende Flüssigkeiten von einer öffentlichen Straße in den Bodensee gelangen können, sind entsprechende Schutzvorkehrungen zu treffen.“
* **§ 38 Abs 6 Satz 1:** „Wird durch den Bau einer öffentlichen Straße die Bewirtschaftung von Grundstücken ausgeschlossen oder wesentlich beeinträchtigt, so hat der Straßenerhalter, soweit ihm dies zumutbar ist, durch geeignete Vorkehrungen (Abgrabungen, Auffüllungen, Unter- und Überführungen, Zäune, Zufahrten u.dgl.) dafür zu sorgen, dass solche Grundstücke in der bisher üblichen Weise bewirtschaftet werden können.“
* **§ 38 Abs 6 Satz 2:** „Wenn solche Vorkehrungen nicht getroffen werden und eine zweckmäßige Bewirtschaftung eines Grundstückes nicht mehr möglich ist, hat der Straßenerhalter die betroffenen Grundeigentümer, dinglich Berechtigten oder sonst Nutzungsberechtigten für die verursachten vermögensrechtlichen Nachteile angemessen zu entschädigen.“
* **§ 44 Abs 1 Sätze 2 bis 5:** „Die Behörde kann an öffentlichen Straßen die Beseitigung bestehender Einfriedungen mit Bescheid verfügen, wenn diese geeignet sind, die Benützung der Straße zu beeinträchtigen. Falls die Beseitigung von Einfriedungen verfügt wird, ist der Grundeigentümer oder Nutzungsberechtigte vom Straßenerhalter für vermögensrechtliche Nachteile angemessen zu entschädigen. Ein solcher Anspruch ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Rechtskraft der Verfügung geltend zu machen. Kommt eine Einigung über die Entschädigung nicht zustande, so kann der Anspruchsberechtigte bei sonstigem Verlust des Anspruchs spätestens ein Jahr nach Geltendmachung des Anspruchs die Festsetzung der Entschädigung bei der Landesregierung beantragen.“
* **§ 44 Abs 3 Satz 2:** „Die einem Grundeigentümer oder Nutzungsberechtigten dadurch entstehenden Kosten sind zu ersetzen; der Abs. 1 vierter bis sechster Satz gilt sinngemäß.“
* **§ 46 Abs 2 Satz 5:** „Bei Maßnahmen nach Abs. 1 lit. a ist der Straßenerhalter überdies verpflichtet, den früheren Zustand wieder herzustellen.“
* **§ 46 Abs 5:** „Die Behörde hat auf Antrag des Straßenerhalters die Beseitigung eines durch vorschriftswidriges Verhalten nach Abs. 3 oder 4 herbeigeführten Zustandes auf Kosten des Betroffenen mit Bescheid anzuordnen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 27. 12. 2026: `LStG Vlbg 2013` §§ 7, 38, 44 und 46 je 0 Treffer. OGH, VfGH und Entscheidungstexte
dazu nicht abgefragt.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none`: § 7 ab 18. 2. 2021, §§ 38 und 44 ab 1. 1. 2014, § 46 ab 10. 9. 2014.
Frühere Fassungen sind nicht ausgewertet. Entschädigungsverfahren nach den §§ 38 Abs 7, 44 Abs 1 und 46 Abs 2, die am 31. 12. 2013 beim
ordentlichen Gericht anhängig waren, sind nach altem Recht zu beenden (§ 65 Abs 2).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 44 Abs 3 Satz 2 („gilt sinngemäß“):** Satz 4 des Abs 1 rechnet ab „Rechtskraft der Verfügung“. Nach Abs 3 gibt es keine Verfügung,
  nur ein Verlangen des Straßenerhalters. Ab wann die zwei Jahre laufen, sagt der Text nicht; das Modell rechnet hier keine Frist.

## Befunde

* **Unzumutbare Vorkehrungen nehmen die Entschädigung nicht (`unzumutbar_aber_entschaedigt`):** Satz 1 verpflichtet nur „soweit zumutbar“,
  Satz 2 stellt allein darauf ab, dass Vorkehrungen nicht getroffen werden.
* **Zum Geld bei bloß wesentlicher Beeinträchtigung sagt Satz 2 nichts (`beeintraechtigung_ohne_unmoeglichkeit_geld_offen`):** Für die
  Vorkehrungen genügt sie; Satz 2 nennt für die Entschädigung nur den Fall ohne Vorkehrungen, in dem eine zweckmäßige Bewirtschaftung
  nicht mehr möglich ist, und kein ‚nur‘.

## Nicht modelliert

* § 38 Abs 5 und § 44 Abs 1 Satz 2: Die Rechtsfolge folgt allein aus der Voraussetzung (eine Funktion gäbe nur die Eingabe
  zurück).
* § 7 Abs 5: Kostentragung, soweit das Gesetz nichts anderes bestimmt.
* § 38 Abs 1 und 3, § 39 Abs 1 und 2: Bau- und Erhaltungsmaßstab (Wertung) und Verordnungsermächtigungen; § 38 Abs 8 („möglichst“).
* § 44 Abs 1 Satz 1 und § 45 Abs 2 hängen allein an der Eignung, die Benützung zu beeinträchtigen (Wertung).
* Die Höhe aller Entschädigungen und Kosten; § 46 Abs 3 Satz 2 und Abs 4 letzter Satz (Bedingungen und Vorkehrungen ohne Maß).
-/

-- Modultabelle: §§ 7, 38, 44, 46 Vorarlberger Straßengesetz (Eigentum und Grundbuch, Gehsteige, Entschädigung der Nachbarn) | `unzumutbar_aber_entschaedigt`, `beeintraechtigung_ohne_unmoeglichkeit_geld_offen`

namespace AustrianLawLean.VbgStrG.Erhaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.NOeStrG.Enteignung (beispielKalender)

/-- Inkrafttreten der Fassung des § 7 (LGBl. Nr. 10/2021). -/
def ab7 : Datum := ⟨2021, 2, 18⟩
/-- Inkrafttreten der Fassungen der §§ 38 und 44 (LGBl. Nr. 44/2013). -/
def ab2014 : Datum := ⟨2014, 1, 1⟩
/-- Inkrafttreten der Fassung des § 46. -/
def ab46 : Datum := ⟨2014, 9, 10⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-! ## Eigentum, Grundbuch, Kosten (§ 7) -/

/-- Die Straßengruppen des § 2 Abs 3. -/
inductive Gruppe where
  | landesstrasse
  | gemeindestrasse
  | genossenschaftsstrasse
  | privatstrasse
  deriving DecidableEq, Repr

/-- **§ 7 Abs 2**: Muss die Fläche im Eigentum des Straßenerhalters stehen? Nur bei Landes- und Gemeindestraßen, nicht bei deren Tunnels.
    `false` heißt: § 7 Abs 2 verlangt es nicht. Zum Eigentum an alten Gehsteigen siehe § 64 Abs 3 (dort bleibt fremdes Eigentum unberührt).
    @key 20000752/p7@LVB40041423/abs2
    @key 20000752/p64/abs3 -/
def eigentumDesErhaltersNoetig (tag : Datum) (g : Gruppe) (tunnel altGehsteig : Bool) : Option Bool :=
  seit ab7 tag ((g == .landesstrasse || g == .gemeindestrasse) && !tunnel && !altGehsteig)

/-- Die beiden Grundbuchsanträge des § 7 Abs 3. -/
inductive Grundbuchsantrag where
  /-- Eintragung der Bezeichnung nach § 2 Abs 4. -/
  | eintragung
  /-- Löschung nach § 2 Abs 5, weil die Straße nicht mehr öffentlich ist. -/
  | loeschung
  deriving DecidableEq, Repr

/-- Wer den Antrag zu stellen hat. -/
inductive Antragsteller where
  | strassenerhalter
  | eigentuemer
  deriving DecidableEq, Repr

/-- **§ 7 Abs 3**: Wer hat den Antrag zu stellen?
    @key 20000752/p7@LVB40041423/abs3 -/
def antragsteller (tag : Datum) (a : Grundbuchsantrag) : Option Antragsteller :=
  seit ab7 tag (match a with | .eintragung => .strassenerhalter | .loeschung => .eigentuemer)

/-! ## Bau (§ 38) -/

/-- **§ 38 Abs 2**: Sind Gehsteige oder kombinierte Geh- und Radwege zu errichten? Nur innerhalb des Ortsgebiets, an Landes- und
    Gemeindestraßen und wenn die Verhältnisse es erfordern. `nein` heißt: Abs 2 verpflichtet nicht.
    @key 20000752/p38/abs2 -/
def gehsteigZuErrichten (tag : Datum) (g : Gruppe) (ortsgebiet : Bool) (erfordern : Wertung) : Option Wertung :=
  seit ab2014 tag (if ortsgebiet && (g == .landesstrasse || g == .gemeindestrasse) then erfordern else .nein)

/-- Die Maßnahmen an einer Straße. -/
inductive Massnahme where
  | neubau
  | ausbau
  | verlegung
  | instandsetzung
  /-- Etwa Reinigung oder Winterdienst. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 38 Abs 4**: Ist die Maßnahme „Bau einer Straße“?
    @key 20000752/p38/abs4 -/
def istBau (tag : Datum) (m : Massnahme) : Option Bool := seit ab2014 tag (m != .andere)

/-- **§ 38 Abs 6 Satz 1**: Hat der Straßenerhalter für Vorkehrungen zu sorgen? `betroffen`: die Bewirtschaftung wird durch den Bau
    ausgeschlossen oder wesentlich beeinträchtigt; `zumutbar`: ihm zumutbar.
    @key 20000752/p38/abs6/satz1 -/
def vorkehrungenPflicht (tag : Datum) (betroffen zumutbar : Wertung) : Option Wertung :=
  seit ab2014 tag (Wertung.und betroffen zumutbar)

/-- **§ 38 Abs 6 Satz 2**: Ist angemessen zu entschädigen? Wenn geeignete Vorkehrungen (Satz 1: „solche“) nicht getroffen werden und eine zweckmäßige
    Bewirtschaftung nicht mehr möglich ist (`unmoeglich`: nicht mehr möglich, und zwar verursacht durch den Bau). Der Satz nennt eine
    hinreichende Bedingung und kein ‚nur‘: Fehlt sie, ist das Ergebnis `offen`, nicht `nein`. Die Fristen rechnet `VbgStrG.Pflichten.bauEntschaedigungRechtzeitig`.
    @key 20000752/p38/abs6/satz2 -/
def entschaedigungBau (tag : Datum) (geeigneteVorkehrungenGetroffen : Bool) (unmoeglich : Wertung) : Option Wertung :=
  seit ab2014 tag (if geeigneteVorkehrungenGetroffen = false ∧ unmoeglich = .ja then .ja else .offen)

/-! ## Einfriedungen (§ 44) -/

/-- **§ 44 Abs 1 Sätze 3 und 4**: Entschädigung nach verfügter Beseitigung: Ist der Anspruch am `tag` noch rechtzeitig geltend gemacht?
    Zwei Jahre nach Rechtskraft der Verfügung; gerechnet wie `VbgStrG.Enteignung.anspruchRechtzeitig`. `nein` auch, wenn keine
    Beseitigung verfügt wurde (dann gibt Satz 3 keinen Anspruch).
    @key 20000752/p44/abs1/satz3
    @key 20000752/p44/abs1/satz4 -/
def einfriedungAnspruchRechtzeitig (k : Fristkalender) (verfuegt : Bool) (rechtskraft tag : Datum) : Option Wertung :=
  if verfuegt then VbgStrG.Enteignung.anspruchRechtzeitig k ab2014 rechtskraft tag
  else seit ab2014 tag .nein

/-- **§ 44 Abs 1 Satz 5**: Antrag auf Festsetzung bei der Landesregierung spätestens ein Jahr nach der Geltendmachung.
    @key 20000752/p44/abs1/satz5 -/
def einfriedungFestsetzungRechtzeitig (k : Fristkalender) (geltendmachung tag : Datum) : Option Wertung :=
  VbgStrG.Enteignung.festsetzungRechtzeitig k ab2014 geltendmachung tag

/-- **§ 44 Abs 3 Satz 2**: Sind Kosten zu ersetzen, die durch das Entfernen auf Verlangen wegen der Schneeräumung entstehen?
    `berechtigtVerlangt` wie in `VbgStrG.Pflichten.entfernungVerlangbar`; entfernt wurde nach dem Verlangen. Ohne beides sagt der Satz
    nichts (`some none`).
    @key 20000752/p44/abs3/satz2 -/
def entfernungskostenErsatz (tag : Datum) (berechtigtVerlangt entfernt : Bool) : Option (Option Bool) :=
  seit ab2014 tag (if berechtigtVerlangt && entfernt then some true else none)

/-! ## Anrainer (§ 46) -/

/-- **§ 46 Abs 2 Satz 5**: Muss der Straßenerhalter den früheren Zustand wiederherstellen? Nach Materiallagerung im Rahmen des Abs 1 lit a (höchstens
    2 m, Ablagerung auf der Straße nicht möglich, vorübergehend), unabhängig von einer Ertragseinbuße. Sonst sagt der Satz nichts
    (`some none`).
    @key 20000752/p46/abs2/satz5 -/
def wiederherstellungNoetig (tag : Datum) (d : VbgStrG.Pflichten.Duldung) : Option (Option Bool) :=
  seit ab46 tag (match d with
    | .material breite ungeeignet voruebergehend => if breite ≤ 200 && ungeeignet && voruebergehend then some true else none
    | _ => none)

/-- **§ 46 Abs 5**: Hat die Behörde die Beseitigung auf Kosten des Betroffenen anzuordnen? Bei einem durch vorschriftswidriges Verhalten
    nach Abs 3 oder 4 herbeigeführten Zustand und nur auf Antrag des Straßenerhalters. `false` heißt: Abs 5 verpflichtet nicht.
    @key 20000752/p46/abs5 -/
def beseitigungAnzuordnen (tag : Datum) (vorschriftswidrig antragErhalter : Bool) : Option Bool :=
  seit ab46 tag (vorschriftswidrig && antragErhalter)

/-! ## Sätze -/

/-- **Auch wenn Vorkehrungen dem Straßenerhalter nicht zumutbar sind, schuldet er die Entschädigung**, wenn sie nicht getroffen werden
    und eine zweckmäßige Bewirtschaftung unmöglich ist: Satz 1 verneint die Pflicht zur Vorkehrung, Satz 2 bejaht das Geld. -/
theorem unzumutbar_aber_entschaedigt (tag : Datum) (h : tag.lt ab2014 = false) (b : Wertung) :
    vorkehrungenPflicht tag b .nein = some .nein ∧ entschaedigungBau tag false .ja = some .ja := by
  cases b <;> simp [vorkehrungenPflicht, entschaedigungBau, seit, h, Wertung.und]

/-- **Wird die Bewirtschaftung wesentlich beeinträchtigt, bleibt aber zweckmäßig möglich**, sind (zumutbare) Vorkehrungen zu treffen;
    ob Geld gebührt, sagt Satz 2 nicht. -/
theorem beeintraechtigung_ohne_unmoeglichkeit_geld_offen (tag : Datum) (h : tag.lt ab2014 = false) (g : Bool) :
    vorkehrungenPflicht tag .ja .ja = some .ja ∧ entschaedigungBau tag g .nein = some .offen := by
  cases g <;> simp [vorkehrungenPflicht, entschaedigungBau, seit, h, Wertung.und]

example : eigentumDesErhaltersNoetig ⟨2026, 1, 1⟩ .landesstrasse false false = some true ∧
    eigentumDesErhaltersNoetig ⟨2026, 1, 1⟩ .gemeindestrasse true false = some false ∧
    eigentumDesErhaltersNoetig ⟨2026, 1, 1⟩ .gemeindestrasse false true = some false ∧
    eigentumDesErhaltersNoetig ⟨2026, 1, 1⟩ .genossenschaftsstrasse false false = some false ∧
    eigentumDesErhaltersNoetig ⟨2021, 2, 17⟩ .landesstrasse false false = none := by decide
example : antragsteller ⟨2026, 1, 1⟩ .eintragung = some .strassenerhalter ∧ antragsteller ⟨2026, 1, 1⟩ .loeschung = some .eigentuemer := by decide
example : gehsteigZuErrichten ⟨2026, 1, 1⟩ .gemeindestrasse true .ja = some .ja ∧
    gehsteigZuErrichten ⟨2026, 1, 1⟩ .landesstrasse false .ja = some .nein ∧
    gehsteigZuErrichten ⟨2026, 1, 1⟩ .privatstrasse true .ja = some .nein ∧
    gehsteigZuErrichten ⟨2013, 12, 31⟩ .landesstrasse true .ja = none ∧
    istBau ⟨2026, 1, 1⟩ .instandsetzung = some true ∧ istBau ⟨2026, 1, 1⟩ .andere = some false := by decide
example : vorkehrungenPflicht ⟨2026, 1, 1⟩ .ja .offen = some .offen ∧ entschaedigungBau ⟨2026, 1, 1⟩ true .ja = some .offen ∧
    entschaedigungBau ⟨2014, 1, 1⟩ false .offen = some .offen ∧ entschaedigungBau ⟨2013, 12, 31⟩ false .ja = none := by decide
example : einfriedungAnspruchRechtzeitig beispielKalender true ⟨2024, 5, 6⟩ ⟨2026, 5, 6⟩ = some .ja ∧
    einfriedungAnspruchRechtzeitig beispielKalender true ⟨2024, 5, 6⟩ ⟨2026, 5, 7⟩ = some .nein ∧
    einfriedungAnspruchRechtzeitig beispielKalender false ⟨2024, 5, 6⟩ ⟨2025, 1, 1⟩ = some .nein ∧
    einfriedungFestsetzungRechtzeitig beispielKalender ⟨2025, 5, 6⟩ ⟨2026, 5, 6⟩ = some .ja ∧
    einfriedungFestsetzungRechtzeitig beispielKalender ⟨2025, 5, 6⟩ ⟨2026, 5, 7⟩ = some .nein := by decide
example : entfernungskostenErsatz ⟨2026, 1, 1⟩ true true = some (some true) ∧ entfernungskostenErsatz ⟨2026, 1, 1⟩ true false = some none ∧
    entfernungskostenErsatz ⟨2026, 1, 1⟩ false true = some none := by decide
example : wiederherstellungNoetig ⟨2026, 1, 1⟩ (.material 200 true true) = some (some true) ∧
    wiederherstellungNoetig ⟨2026, 1, 1⟩ .schnee = some none ∧
    wiederherstellungNoetig ⟨2026, 1, 1⟩ (.material 201 true true) = some none ∧ wiederherstellungNoetig ⟨2014, 9, 9⟩ .schnee = none ∧
    beseitigungAnzuordnen ⟨2026, 1, 1⟩ true true = some true ∧ beseitigungAnzuordnen ⟨2026, 1, 1⟩ true false = some false ∧
    beseitigungAnzuordnen ⟨2026, 1, 1⟩ false true = some false := by decide
example : entschaedigungBau ⟨2026, 3, 1⟩ false .ja = some .ja := (unzumutbar_aber_entschaedigt _ (by decide) .ja).2
example : entschaedigungBau ⟨2026, 3, 1⟩ false .nein = some .offen :=
  (beeintraechtigung_ohne_unmoeglichkeit_geld_offen _ (by decide) false).2
-- Der Unterschied: Nur die beschriebene Lage gibt ein `ja`; Vorkehrungen oder fortbestehende Bewirtschaftung geben kein `nein`.
example : entschaedigungBau ⟨2026, 3, 1⟩ false .ja = some .ja ∧ entschaedigungBau ⟨2026, 3, 1⟩ true .ja = some .offen ∧
    entschaedigungBau ⟨2026, 3, 1⟩ false .offen = some .offen := by decide

end AustrianLawLean.VbgStrG.Erhaltung

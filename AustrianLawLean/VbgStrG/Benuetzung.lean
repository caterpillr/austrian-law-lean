import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Straßengesetz: Gemeingebrauch, Sondergebrauch, Anschlüsse und Räumpflicht (§§ 4, 5, 6, 7 Abs 4, 39 Abs 3 und 4, 64)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 4 `LVB40041422` (gültig ab
18. 2. 2021), § 5 `LVB40009669` und § 6 `LVB40009670` (ab 1. 1. 2013), § 7 `LVB40041423` (ab 18. 2. 2021), § 39 `LVB40009697` (ab
1. 1. 2013), § 64 `LVB40009730` (ab 1. 1. 2014).
Zitate (RIS):
* **§ 4 Abs 1:** „Der Gemeingebrauch einer Straße ist die jeder Person unter den gleichen Bedingungen und innerhalb der durch die Art der Straße sowie durch die straßenpolizeilichen und kraftfahrrechtlichen Vorschriften festgelegten Grenzen ohne ausdrückliche Bewilligung zustehende Benützung der unmittelbar dem Verkehr dienenden Flächen einer Straße zum Fußgänger-, Radfahrer- oder Fahrzeugverkehr sowie zum Reiten oder Viehtrieb.“
* **§ 4 Abs 2:** „Der Gemeingebrauch darf – unbeschadet der straßenpolizeilichen und kraftfahrrechtlichen Vorschriften und des § 33 Abs. 2 – nur durch den Straßenerhalter beschränkt werden; eine Beschränkung ist nur zulässig, soweit dies a) wegen des Zustandes der Straße zur Vermeidung oder Behebung von Schäden an der Straße oder von Gefahren für die Straßenbenützer notwendig ist, oder b) im öffentlichen Interesse im Sinne der Grundsätze nach § 3 liegt.“
* **§ 4 Abs 6:** „Wenn eine öffentliche Straße wegen der im Rahmen des Gemeingebrauchs erfolgenden besonderen Art oder Häufigkeit der Benützung durch ein Unternehmen oder durch deren Kunden oder Lieferanten in einer kostspieligeren Weise geplant, gebaut oder erhalten werden muss, hat das Unternehmen auf Verlangen des Straßenerhalters zu den Kosten angemessen beizutragen.“
* **§ 4 Abs 7:** „Der Abs. 6 gilt nicht für Einsätze des Bundesheeres nach § 2 Abs. 1 des Wehrgesetzes.“
* **§ 5 Abs 1:** „Jede über den Gemeingebrauch hinausgehende Benützung einer öffentlichen Straße sowie des darüber befindlichen, für die Sicherheit des Verkehrs in Betracht kommenden Luftraumes (Sondergebrauch) bedarf – unbeschadet der nach anderen, insbesondere straßenpolizeilichen oder kraftfahrrechtlichen Vorschriften erforderlichen behördlichen Bewilligung – der Zustimmung des Straßenerhalters. Für Anschlüsse und Zu- und Abfahrten gilt der § 6.“
* **§ 5 Abs 2:** „Die Zustimmung nach Abs. 1 darf nicht erteilt werden, wenn Schäden an der Straße, sonstige Beeinträchtigungen des Gemeingebrauchs oder die Behinderung künftiger Straßenbauvorhaben zu erwarten sind.“
* **§ 5 Abs 3:** „Der Straßenerhalter kann jederzeit, ohne Entschädigung zu leisten, eine entsprechende Abänderung der hergestellten Einrichtungen verlangen, falls dies wegen einer baulichen Umgestaltung der Straße oder aus Verkehrsrücksichten notwendig wird.“
* **§ 5 Abs 5:** „Bund, Länder und Gemeinden (Gemeindeverbände) unterliegen den Bestimmungen der Abs. 1 bis 4 nicht, wenn sie in Vollziehung der Gesetze tätig werden.“
* **§ 6 Abs 1:** „Anschlüsse von Straßen an öffentliche Straßen sowie Zu- und Abfahrten auf öffentliche Straßen bzw. von öffentlichen Straßen dürfen nur mit Zustimmung des Straßenerhalters (Gebrauchserlaubnis) hergestellt werden. Die Zustimmung darf nicht erteilt werden, wenn Interessen des Straßenbaus oder des Verkehrs beeinträchtigt werden.“
* **§ 6 Abs 2:** „Bei Änderungen von Anschlüssen und Zu- und Abfahrten sowie bei wesentlichen Änderungen in der Art oder im Ausmaß der Benutzung eines Anschlusses oder einer Zu- bzw. Abfahrt ist eine neuerliche Zustimmung des Straßenerhalters nach Abs. 1 erforderlich.“
* **§ 7 Abs 4:** „Falls eine öffentliche Straße infolge ihres Zustandes nicht mehr ohne Gefahr benützbar ist, hat der Straßenerhalter unverzüglich die ihm zumutbaren Vorkehrungen zur Beseitigung der Gefahr zu treffen, insbesondere für den Straßenbenützer nicht ohne weiteres erkennbare Schadensstellen zu kennzeichnen und erforderlichenfalls abzusperren. Dies gilt – unbeschadet einer allfälligen Verantwortung nach anderen Vorschriften – nicht für öffentliche Straßen, die nach ihrer Art nur für den Verkehr von Fußgängern oder Tieren benützbar sind.“
* **§ 39 Abs 3:** „Der Straßenerhalter hat die öffentlichen Straßen unter Beachtung der Grundsätze nach § 3 von Schmutz und anderen Verunreinigungen sowie von Schnee und Eis zu säubern und Gefahren, besonders solche infolge Schneeglätte oder Glatteis, zu beseitigen, soweit er diese Arbeiten im Rahmen seiner wirtschaftlichen Leistungsfähigkeit mit eigenen oder fremden Arbeitskräften und Geräten bewältigen kann.“
* **§ 39 Abs 4:** „Für das Säubern und Bestreuen der Gehsteige und Gehwege gilt der § 93 der Straßenverkehrsordnung 1960.“
* **§ 64 Abs 1:** „Eine Zustimmung zu einer über den Gemeingebrauch hinausgehenden Benützung einer öffentlichen Straße, die nach § 3 des Straßengesetzes in der Fassung vor LGBl.Nr. 72/2012 erteilt wurde, gilt als Zustimmung nach § 5 oder im Falle eines Anschlusses oder einer Zu- bzw. Abfahrt als Zustimmung nach § 6.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026: `LStG Vlbg 2013` § 4 10 Treffer, §§ 5 und 6 je 0 Treffer; §§ 7 und 39 nicht abgefragt.
OGH (Normsuche und Suchworte) ohne Treffer zu diesen Bestimmungen. Von den Treffern zu § 4 betreffen die gelesenen die Feststellung der
Widmung (§ 4 Abs 4: Parteien, Erhalter) und Hinderungshandlungen nach § 30, nicht die hier gerechneten Absätze 1 bis 3, 6 und 7.

## Geltungsbeginn

Die Funktionen nehmen den Tag der Handlung (`tag`) und sagen davor `none`: § 4 und § 7 gelten in der Fassung LGBl. Nr. 10/2021 ab
18. 2. 2021, §§ 5, 6 und 39 ab 1. 1. 2013 (Neukundmachung). Frühere Fassungen sind nicht ausgewertet. Zustimmungen aus der Zeit vor der
Novelle LGBl. Nr. 72/2012 gelten nach § 64 weiter und sind die Eingabe `altZustimmung`; dazu zählen auch die nach § 64 Abs 2 gleichgestellten
Zustimmungen nach dem Bundesstraßengesetz 1971 und die nach § 63 Abs 6 weitergeltenden Sondergebrauchsrechte aus der Zeit vor 1969.

## Befunde

* **Eine noch aufrechte alte Zustimmung reicht (`alte_zustimmung_genuegt`).**
* **Für Fuß- und Viehwege gilt die Sicherungspflicht des § 7 Abs 4 nicht (`fussweg_keine_gefahrenpflicht`).**

## Nicht modelliert

* § 4 Abs 3 bis 5: Verfahren (nur der Kern von Abs 3 ist `rueckgaengigAnzuordnen`; Feststellung der Widmung und Aufhebung für Flächen).
* Die Höhe von Kostenbeitrag (§ 4 Abs 6), Kostenersatz und Entgelt (§ 5 Abs 4, § 6 Abs 4).
* Bedingungen, Befristung und Widerruf der Zustimmung (§ 5 Abs 2 Sätze 2 bis 4, § 6 Abs 1 Sätze 3 bis 5) und die Beseitigung nach § 6
  Abs 3; straßenpolizeiliche und kraftfahrrechtliche Bewilligungen.
* § 39 Abs 1 und 2 (Erhaltungszustand, Verordnung); § 93 StVO selbst.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000752/p4/abs3/satz2: Zuständigkeit und Parteistellung, Verfahrensablauf, in diesem Paket nicht modelliert
* @nicht-modelliert 20000752/p4/abs4: Zuständigkeit und Parteistellung, Verfahrensablauf, in diesem Paket nicht modelliert
* @nicht-modelliert 20000752/p4/abs5: Zuständigkeit und Parteistellung, Verfahrensablauf, in diesem Paket nicht modelliert
* @nicht-modelliert 20000752/p7/abs1: Zuständigkeit und Parteistellung, Verfahrensablauf, in diesem Paket nicht modelliert
* @nicht-modelliert 20000752/p4/abs6/satz2: Höhe von Entgelt und Kostenersatz sowie Rechtsweg, nicht modelliert
* @nicht-modelliert 20000752/p4/abs6/satz3: Höhe von Entgelt und Kostenersatz sowie Rechtsweg, nicht modelliert
* @nicht-modelliert 20000752/p5/abs4: Höhe von Entgelt und Kostenersatz sowie Rechtsweg, nicht modelliert
* @nicht-modelliert 20000752/p5/abs2/satz2: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p5/abs2/satz3: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p6/abs1/satz3: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p6/abs1/satz4: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p6/abs1/satz5: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p6/abs3: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p6/abs4: Bedingungen, Widerruf, Wirkung, Beseitigung und Kosten der Zustimmung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p7/abs2: Pflichten des Straßenerhalters zu Eigentum, Grundbuch und Kosten; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p7/abs3: Pflichten des Straßenerhalters zu Eigentum, Grundbuch und Kosten; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p7/abs5: Pflichten des Straßenerhalters zu Eigentum, Grundbuch und Kosten; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p39/abs1: Erhaltungsmaßstab und Verordnungsermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p39/abs2: Erhaltungsmaßstab und Verordnungsermächtigung; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs2: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs3: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs4: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs5: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs6: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs7: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p64/abs8: Übergangsbestimmungen zu übernommenen Bundesstraßen, Gehsteigeigentum und älteren Verfahren; in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
-/

-- Modultabelle: §§ 4 bis 7, 39, 64 Vorarlberger Straßengesetz (Gemeingebrauch und Beschränkung, Sondergebrauch, Zufahrten, Gefahren- und Räumpflicht) | `alte_zustimmung_genuegt`, `fussweg_keine_gefahrenpflicht`

namespace AustrianLawLean.VbgStrG.Benuetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten der Fassung LGBl. Nr. 10/2021 (§§ 4 und 7). -/
def ab2021 : Datum := ⟨2021, 2, 18⟩
/-- Inkrafttreten der Neukundmachung (§§ 5, 6 und 39). -/
def ab2013 : Datum := ⟨2013, 1, 1⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-- Die Art der Benützung. -/
inductive Benuetzung where
  | fussverkehr
  | radverkehr
  | fahrzeugverkehr
  | reiten
  | viehtrieb
  /-- Jede andere, etwa Lagern, Verkaufen, Plakatieren. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1**: Ist die Benützung Gemeingebrauch (ohne Bewilligung)? Nur auf den unmittelbar dem Verkehr dienenden Flächen
    (`verkehrsflaeche`), nur innerhalb der Grenzen der Straßenart, des Straßenpolizei- und Kraftfahrrechts (`inGrenzen`).
    @key 20000752/p4/abs1 -/
def gemeingebrauch (tag : Datum) (b : Benuetzung) (verkehrsflaeche inGrenzen : Bool) : Option Bool :=
  seit ab2021 tag (b != .andere && verkehrsflaeche && inGrenzen)

/-- **§ 4 Abs 2**: Darf der Gemeingebrauch nach dieser Bestimmung beschränkt werden? Nur durch den Straßenerhalter, und nur soweit lit a
    (Zustand der Straße: Schäden oder Gefahren, `zustand`) oder lit b (öffentliches Interesse nach § 3, `interesse`). Straßenpolizei,
    Kraftfahrrecht und § 33 Abs 2 (Wanderwege) bleiben daneben bestehen und sind hier nicht gefragt. „nur zulässig, soweit“: `ja`
    heißt nur, dass Abs 2 die Beschränkung nicht ausschließt.
    @key 20000752/p4/abs2 -/
def beschraenkungNichtAusgeschlossen (tag : Datum) (durchStrassenerhalter : Bool) (zustand interesse : Wertung) : Option Wertung :=
  seit ab2021 tag (if durchStrassenerhalter then Wertung.oder zustand interesse else .nein)

/-- **§ 4 Abs 3 Satz 1**: Die Behörde hat vorzuschreiben, die Beschränkung rückgängig zu machen, wenn weder die Voraussetzungen nach Abs 2
    (`nachAbs2`) noch nach § 33 Abs 2 (`nachWanderweg`) vorliegen.
    @key 20000752/p4/abs3/satz1 -/
def rueckgaengigAnzuordnen (tag : Datum) (nachAbs2 nachWanderweg : Wertung) : Option Wertung :=
  seit ab2021 tag (Wertung.und (Wertung.nicht nachAbs2) (Wertung.nicht nachWanderweg))

/-- **§ 4 Abs 6 und 7**: Muss ein Unternehmen auf Verlangen zu den Mehrkosten beitragen? `mehrkosten`: die Straße muss wegen der Art oder
    Häufigkeit der Benützung durch das Unternehmen, seine Kunden oder Lieferanten kostspieliger geplant, gebaut oder erhalten werden.
    @key 20000752/p4/abs6/satz1
    @key 20000752/p4/abs7 -/
def mehrkostenBeitrag (tag : Datum) (mehrkosten verlangt bundesheerEinsatz : Bool) : Option Bool :=
  seit ab2021 tag (mehrkosten && verlangt && !bundesheerEinsatz)

/-- Das Ergebnis der Frage, ob eine Benützung erlaubt ist. -/
inductive Sonder where
  /-- Keine Zustimmung des Straßenerhalters nötig (andere Bewilligungen bleiben vorbehalten). -/
  | keineZustimmungNoetig
  /-- Die nötige Zustimmung liegt vor. -/
  | zustimmungVorhanden
  /-- Ohne Zustimmung nicht erlaubt. -/
  | zustimmungFehlt
  /-- Keine neuerliche Zustimmung nötig; ob die bestehende Zufahrt bewilligt ist, sagt das nicht. -/
  | keineNeueZustimmung
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1 und 5 mit § 64 Abs 1**: Sondergebrauch. `uebersGemeingebrauch`: die Benützung geht über den Gemeingebrauch hinaus und
    ist kein Anschluss und keine Zu- oder Abfahrt (dafür § 6, `zufahrt`). `koerperschaft`: Bund, Land, Gemeinde oder Gemeindeverband in
    Vollziehung der Gesetze. `zustimmung`: Zustimmung nach § 5; `altZustimmung`: nach § 3 der Fassung vor LGBl. Nr. 72/2012 erteilt. Beide nur, wenn sie noch
    gelten: nicht widerrufen, eine Befristung nicht abgelaufen (§ 5 Abs 2); ein Recht aus der Zeit vor 1969 nur, soweit es heute neu
    begründet werden könnte (§ 63 Abs 6).
    @key 20000752/p5/abs1
    @key 20000752/p5/abs5
    @key 20000752/p64/abs1 -/
def sondergebrauch (tag : Datum) (uebersGemeingebrauch koerperschaft zustimmung altZustimmung : Bool) : Option Sonder :=
  seit ab2013 tag (
    if !uebersGemeingebrauch || koerperschaft then .keineZustimmungNoetig
    else if zustimmung || altZustimmung then .zustimmungVorhanden else .zustimmungFehlt)

/-- **§ 5 Abs 2 Satz 1**: Darf der Straßenerhalter zustimmen? Nicht, wenn Schäden, sonstige Beeinträchtigungen des Gemeingebrauchs oder
    die Behinderung künftiger Bauvorhaben zu erwarten sind. `ja` heißt nur, dass dieser Satz nicht entgegensteht; einen Anspruch auf die
    Zustimmung gibt er nicht.
    @key 20000752/p5/abs2/satz1 -/
def sondergebrauchZustimmungNichtAusgeschlossen (tag : Datum) (schaeden beeintraechtigung behinderung : Wertung) : Option Wertung :=
  seit ab2013 tag (Wertung.nicht (Wertung.oder schaeden (Wertung.oder beeintraechtigung behinderung)))

/-- **§ 5 Abs 3**: Darf der Straßenerhalter ohne Entschädigung die Abänderung der Einrichtung verlangen?
    @key 20000752/p5/abs3 -/
def abaenderungVerlangbar (tag : Datum) (umgestaltungNoetig verkehrNoetig : Wertung) : Option Wertung :=
  seit ab2013 tag (Wertung.oder umgestaltungNoetig verkehrNoetig)

/-- Was mit dem Anschluss geschieht. -/
inductive Vorhaben where
  /-- Ein neuer Anschluss oder eine neue Zu- oder Abfahrt. -/
  | neu
  /-- Eine bauliche Änderung. -/
  | aenderung
  /-- Geänderte Benützung; `wesentlich`: in Art oder Ausmaß wesentlich. -/
  | geaenderteBenuetzung (wesentlich : Bool)
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1 und 2 mit § 64 Abs 1**: Braucht das Vorhaben eine (neuerliche) Zustimmung, und liegt sie vor? `zustimmung`: Zustimmung für
    genau dieses Vorhaben; `altZustimmung`: eine alte Zustimmung für die bestehende Zufahrt, die nur für die unveränderte Zufahrt trägt.
    Eine unwesentlich geänderte Benützung verlangt keine neuerliche Zustimmung.
    @key 20000752/p6/abs1/satz1
    @key 20000752/p6/abs2 -/
def zufahrt (tag : Datum) (v : Vorhaben) (zustimmung altZustimmung : Bool) : Option Sonder :=
  seit ab2013 tag (match v with
    | .geaenderteBenuetzung false =>
      if zustimmung || altZustimmung then .zustimmungVorhanden else .keineNeueZustimmung
    | _ => if zustimmung then .zustimmungVorhanden else .zustimmungFehlt)

/-- **§ 6 Abs 1 Satz 2**: Darf zugestimmt werden? Nicht, wenn Interessen des Straßenbaus oder des Verkehrs beeinträchtigt werden.
    @key 20000752/p6/abs1/satz2 -/
def zufahrtZustimmungNichtAusgeschlossen (tag : Datum) (strassenbau verkehr : Wertung) : Option Wertung :=
  seit ab2013 tag (Wertung.nicht (Wertung.oder strassenbau verkehr))

/-- **§ 7 Abs 4**: Muss der Straßenerhalter die ihm zumutbaren Vorkehrungen gegen eine Gefahr aus dem Straßenzustand treffen? Nicht für
    Straßen, die nach ihrer Art nur für Fußgänger oder Tiere benützbar sind (`nurFussOderTier`). `false` sagt nichts über eine
    Verantwortung nach anderen Vorschriften (etwa § 1319a ABGB).
    @key 20000752/p7/abs4 -/
def gefahrenpflicht (tag : Datum) (gefahr nurFussOderTier : Bool) : Option Bool :=
  seit ab2021 tag (gefahr && !nurFussOderTier)

/-- Wer für das Räumen und Streuen nach § 39 Abs 3 und 4 die Regel liefert. -/
inductive Raeumung where
  /-- Der Straßenerhalter hat zu räumen und Gefahren zu beseitigen. -/
  | strassenerhalter
  /-- Soweit seine wirtschaftliche Leistungsfähigkeit nicht reicht, verpflichtet § 39 Abs 3 ihn nicht. -/
  | nichtZumutbar
  /-- Gehsteige und Gehwege: es gilt § 93 StVO (hier nicht modelliert). -/
  | stvoParagraf93
  deriving DecidableEq, Repr

/-- **§ 39 Abs 3 und 4**: `bewaeltigbar`: im Rahmen der wirtschaftlichen Leistungsfähigkeit mit eigenen oder fremden Kräften zu bewältigen.
    @key 20000752/p39/abs3
    @key 20000752/p39/abs4 -/
def raeumung (tag : Datum) (gehsteigOderGehweg bewaeltigbar : Bool) : Option Raeumung :=
  seit ab2013 tag (
    if gehsteigOderGehweg then .stvoParagraf93
    else if bewaeltigbar then .strassenerhalter else .nichtZumutbar)

/-- **Eine Zustimmung aus der Zeit vor der Novelle LGBl. Nr. 72/2012 trägt den Sondergebrauch auch heute.** -/
theorem alte_zustimmung_genuegt (tag : Datum) (h : tag.lt ab2013 = false) (z : Bool) :
    sondergebrauch tag true false z true = some .zustimmungVorhanden := by
  simp [sondergebrauch, seit, h]

/-- **Auf Fuß- und Viehwegen besteht die Sicherungspflicht des § 7 Abs 4 nie.** -/
theorem fussweg_keine_gefahrenpflicht (tag : Datum) (h : tag.lt ab2021 = false) (g : Bool) :
    gefahrenpflicht tag g true = some false := by
  simp [gefahrenpflicht, seit, h]

/-- **Wird die Beschränkung nicht vom Straßenerhalter verfügt, ist sie nach § 4 Abs 2 nie zulässig**, gleich wie gewichtig die Gründe sind. -/
theorem fremde_beschraenkung_ausgeschlossen (tag : Datum) (h : tag.lt ab2021 = false) (a b : Wertung) :
    beschraenkungNichtAusgeschlossen tag false a b = some .nein := by
  simp [beschraenkungNichtAusgeschlossen, seit, h]

example : gemeingebrauch ⟨2026, 1, 1⟩ .reiten true true = some true ∧ gemeingebrauch ⟨2026, 1, 1⟩ .andere true true = some false ∧
    gemeingebrauch ⟨2026, 1, 1⟩ .radverkehr false true = some false ∧ gemeingebrauch ⟨2026, 1, 1⟩ .radverkehr true false = some false ∧
    gemeingebrauch ⟨2021, 2, 17⟩ .fussverkehr true true = none ∧ gemeingebrauch ⟨2021, 2, 18⟩ .fussverkehr true true = some true := by decide
example : beschraenkungNichtAusgeschlossen ⟨2026, 1, 1⟩ true .nein .ja = some .ja ∧ beschraenkungNichtAusgeschlossen ⟨2026, 1, 1⟩ true .nein .nein = some .nein ∧
    beschraenkungNichtAusgeschlossen ⟨2026, 1, 1⟩ true .offen .nein = some .offen ∧ rueckgaengigAnzuordnen ⟨2026, 1, 1⟩ .nein .nein = some .ja ∧
    rueckgaengigAnzuordnen ⟨2026, 1, 1⟩ .nein .ja = some .nein ∧ rueckgaengigAnzuordnen ⟨2026, 1, 1⟩ .ja .nein = some .nein := by decide
example : mehrkostenBeitrag ⟨2026, 1, 1⟩ true true false = some true ∧ mehrkostenBeitrag ⟨2026, 1, 1⟩ true false false = some false ∧
    mehrkostenBeitrag ⟨2026, 1, 1⟩ true true true = some false := by decide
example : sondergebrauch ⟨2026, 1, 1⟩ true false false false = some .zustimmungFehlt ∧
    sondergebrauch ⟨2026, 1, 1⟩ true true false false = some .keineZustimmungNoetig ∧
    sondergebrauch ⟨2026, 1, 1⟩ false false false false = some .keineZustimmungNoetig ∧
    sondergebrauch ⟨2012, 12, 31⟩ true false true false = none ∧
    sondergebrauchZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .nein .nein .nein = some .ja ∧ sondergebrauchZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .nein .ja .nein = some .nein ∧
    abaenderungVerlangbar ⟨2026, 1, 1⟩ .nein .ja = some .ja := by decide
example : zufahrt ⟨2026, 1, 1⟩ .neu false true = some .zustimmungFehlt ∧ zufahrt ⟨2026, 1, 1⟩ .aenderung true false = some .zustimmungVorhanden ∧
    zufahrt ⟨2026, 1, 1⟩ (.geaenderteBenuetzung true) false true = some .zustimmungFehlt ∧
    zufahrt ⟨2026, 1, 1⟩ (.geaenderteBenuetzung false) false true = some .zustimmungVorhanden ∧
    zufahrt ⟨2026, 1, 1⟩ (.geaenderteBenuetzung false) false false = some .keineNeueZustimmung ∧
    zufahrtZustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .nein .offen = some .offen := by decide
example : gefahrenpflicht ⟨2026, 1, 1⟩ true false = some true ∧ gefahrenpflicht ⟨2026, 1, 1⟩ false false = some false ∧
    raeumung ⟨2026, 1, 1⟩ false true = some .strassenerhalter ∧ raeumung ⟨2026, 1, 1⟩ false false = some .nichtZumutbar ∧
    raeumung ⟨2026, 1, 1⟩ true true = some .stvoParagraf93 := by decide
example : sondergebrauch ⟨2026, 3, 1⟩ true false false true = some .zustimmungVorhanden := alte_zustimmung_genuegt _ (by decide) false
example : gefahrenpflicht ⟨2026, 3, 1⟩ true true = some false := fussweg_keine_gefahrenpflicht _ (by decide) true
example : beschraenkungNichtAusgeschlossen ⟨2026, 3, 1⟩ false .ja .ja = some .nein := fremde_beschraenkung_ausgeschlossen _ (by decide) .ja .ja

end AustrianLawLean.VbgStrG.Benuetzung

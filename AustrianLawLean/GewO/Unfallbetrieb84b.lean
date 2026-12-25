import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Betriebe mit Gefahr schwerer Unfälle, Einstufung und Übergang (§§ 84a, 84b, 84o GewO 1994)

Für gewerbliche Betriebsanlagen, in denen große Mengen gefährlicher Stoffe vorhanden sind, gelten zusätzliche Pflichten (Sevesorecht). Es gibt zwei Stufen: den ‚Betrieb der unteren Klasse‘ und den
‚Betrieb der oberen Klasse‘ (Betrieb mit besonders großen Mengen). Welche Mengen die Schwellen sind, steht in Anlage 5 (Paket 11) und ist hier Eingabe. Außerdem unterscheidet das Gesetz neue, bestehende
und sonstige Betriebe nach dem Stichtag 1. Juni 2015, und für bestehende Betriebe gab es Übergangsfristen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 84a (`NOR40172607`), § 84b (`NOR40177489`), § 84o (`NOR40172626`). § 84a und § 84o seit 10. Juli 2015, § 84b seit 29. Dezember 2015.
Das Modul gibt vor diesem Beginn keine Antwort.

Zitate:
* **§ 84a GewO 1994:**
  * § 84a Abs 1: „Ziel dieses Abschnitts ist es, schwere Unfälle mit gefährlichen Stoffen zu verhüten und ihre Folgen zu begrenzen.“
  * § 84a Abs 2: „Dieser Abschnitt gilt für Betriebe im Sinne des § 84b Z 1.“
  * § 84a Abs 3: „Die Anforderungen dieses Abschnitts müssen zusätzlich zu den Anforderungen nach anderen Bestimmungen dieses Bundesgesetzes erfüllt sein; sie sind keine Genehmigungsvoraussetzung im Sinne der §§ 77 und 77a und begründen keine Parteistellung im Sinne des § 356.“
  * § 84a Abs 4 Satz 1: „Dieser Abschnitt gilt nicht für“
  * § 84a Abs 4 Z 1: „von Stoffen ausgehende Gefahren durch ionisierende Strahlung,“
  * § 84a Abs 4 Z 2: „Deponien.“
* **§ 84b GewO 1994:**
  * § 84b Satz 1: „Im Sinne dieses Abschnitts ist bzw. sind:“
  * § 84b Z 1: „Betrieb … der unter der Aufsicht eines Inhabers stehende Bereich (gewerbliche Betriebsanlage im Sinne des § 74 Abs. 1), in dem gefährliche Stoffe in einer oder in mehreren technischen Anlagen (Z 8) vorhanden sind, einschließlich gemeinsamer oder verbundener Infrastrukturen und Tätigkeiten; Betriebe sind entweder Betriebe der unteren Klasse (Z 2) oder Betriebe der oberen Klasse (Z 3);“
  * § 84b Z 2: „Betrieb der unteren Klasse … ein Betrieb, in dem gefährliche Stoffe in Mengen vorhanden sind, die den in Anlage 5 Teil 1 Spalte 2 oder in Anlage 5 Teil 2 Spalte 2 genannten Mengen entsprechen oder diese überschreiten, aber unter den in Anlage 5 Teil 1 Spalte 3 oder Anlage 5 Teil 2 Spalte 3 genannten Mengen liegen, wobei gegebenenfalls die Additionsregel gemäß den Anmerkungen zur Anlage 5 Z 4 Anwendung findet;“
  * § 84b Z 3: „Betrieb der oberen Klasse … ein Betrieb, in dem gefährliche Stoffe in Mengen vorhanden sind, die den in Anlage 5 Teil 1 Spalte 3 oder in Anlage 5 Teil 2 Spalte 3 genannten Mengen entsprechen oder diese überschreiten, wobei gegebenenfalls die Additionsregel gemäß den Anmerkungen zur Anlage 5 Z 4 Anwendung findet;“
  * § 84b Z 4: „benachbarter Betrieb … ein Betrieb, der sich so nah bei einem anderen Betrieb befindet, dass dadurch das Risiko oder die Folgen eines schweren Unfalls vergrößert werden;“
  * § 84b Z 5 Satz 1: „neuer Betrieb“
  * § 84b Z 5 lit a: „ein Betrieb, der am oder nach dem 1. Juni 2015 errichtet oder in Betrieb genommen wird,“
  * § 84b Z 5 lit b: „eine nicht unter die Z 1 fallende gewerbliche Betriebsanlage, die am oder nach dem 1. Juni 2015 auf Grund von Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe (§ 84d Abs. 1 Z 3) zur Folge haben, unter diesen Abschnitt fällt,“
  * § 84b Z 5 lit c: „ein Betrieb der unteren Klasse, der am oder nach dem 1. Juni 2015 auf Grund von Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben, zu einem Betrieb der oberen Klasse wird,“
  * § 84b Z 5 lit d: „ein Betrieb der oberen Klasse, der am oder nach dem 1. Juni 2015 auf Grund von Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben, zu einem Betrieb der unteren Klasse wird;“
  * § 84b Z 6: „bestehender Betrieb … ein Betrieb, der nach der bis zum 31. Mai 2015 geltenden Rechtslage unter das gewerbliche Industrieunfallrecht gefallen ist und der ab dem 1. Juni 2015 ohne Änderung der Einstufung der gefährlichen Stoffe unter diesen Abschnitt fällt;“
  * § 84b Z 7 Satz 1: „sonstiger Betrieb“
  * § 84b Z 7 lit a: „ein Betrieb, der am oder nach dem 1. Juni 2015 aus anderen als in der Z 5 lit. b genannten Gründen unter diesen Abschnitt fällt,“
  * § 84b Z 7 lit b: „ein Betrieb der unteren Klasse, der am oder nach dem 1. Juni 2015 aus anderen als in der Z 5 lit. c genannten Gründen zu einem Betrieb der oberen Klasse wird,“
  * § 84b Z 7 lit c: „ein Betrieb der oberen Klasse, der am oder nach dem 1. Juni 2015 aus anderen als in der Z 5 lit. d genannten Gründen zu einem Betrieb der unteren Klasse wird;“
  * § 84b Z 8 Satz 1: „technische Anlage … eine technische Einheit innerhalb eines Betriebs, unabhängig davon, ob ober- oder unterirdisch, in der gefährliche Stoffe hergestellt, verwendet, gehandhabt oder gelagert werden.“
  * § 84b Z 8 Satz 2: „Sie umfasst alle Einrichtungen, Bauwerke, Rohrleitungen, Maschinen, Werkzeuge, Lager, Privatgleisanschlüsse, Hafenbecken, Umschlageinrichtungen, Anlegebrücken oder ähnliche, auch schwimmende, Konstruktionen, die für den Betrieb der technischen Anlage erforderlich sind;“
  * § 84b Z 9: „gefährliche Stoffe … Stoffe oder Gemische, die in der Anlage 5 Teil 2 angeführt sind oder die die in der Anlage 5 Teil 1 festgelegten Kriterien erfüllen, einschließlich in Form eines Rohstoffs, End-, Zwischen- oder Nebenprodukts oder Rückstands;“
  * § 84b Z 10: „Gemisch … ein Gemisch oder eine Lösung, die aus zwei oder mehr Stoffen besteht;“
  * § 84b Z 11: „Vorhandensein gefährlicher Stoffe … das tatsächliche oder vorgesehene Vorhandensein gefährlicher Stoffe im Betrieb oder von gefährlichen Stoffen, bei denen vernünftigerweise vorhersehbar ist, dass sie bei außer Kontrolle geratenen Prozessen, einschließlich Lagerungstätigkeiten, die in einer der technischen Anlagen innerhalb des Betriebs anfallen, und zwar in Mengen, die den in der Anlage 5 Teil 1 oder Teil 2 angeführten Mengenschwellen entsprechen oder darüber liegen;“
  * § 84b Z 12: „schwerer Unfall … ein Ereignis, das sich aus unkontrollierten Vorgängen in einem unter diesen Abschnitt fallenden Betrieb ergibt (etwa eine Emission, ein Brand oder eine Explosion größeren Ausmaßes), das unmittelbar oder später innerhalb oder außerhalb des Betriebs zu einer ernsten Gefahr für die menschliche Gesundheit oder die Umwelt führt und bei dem ein oder mehrere gefährliche Stoffe beteiligt sind;“
  * § 84b Z 13: „Beinahe-Unfall … ein im Betrieb aufgetretener Vorfall, der zu einem schweren Unfall hätte führen können;“
  * § 84b Z 14: „Gefahr … das Wesen eines gefährlichen Stoffes oder einer konkreten Situation, das darin besteht, der menschlichen Gesundheit oder der Umwelt Schaden zufügen zu können;“
  * § 84b Z 15: „Risiko … die Wahrscheinlichkeit, dass innerhalb einer bestimmten Zeitspanne oder unter bestimmten Umständen eine bestimmte Wirkung eintritt;“
  * § 84b Z 16: „Lagerung … das Vorhandensein einer Menge gefährlicher Stoffe (Z 9) zum Zweck der Einlagerung, der Hinterlegung zur sicheren Aufbewahrung oder der Lagerhaltung;“
  * § 84b Z 17: „Inspektion … alle Maßnahmen, einschließlich Besichtigungen vor Ort, Überprüfungen von internen Maßnahmen, Systemen, Berichten und Folgedokumenten sowie alle notwendigen Folgemaßnahmen, die von der Behörde durchgeführt werden, um die Einhaltung der Bestimmungen dieses Abschnitts zu überprüfen und zu fördern.“
* **§ 84o GewO 1994:**
  * § 84o Satz 1: „Inhaber bestehender Betriebe müssen der Behörde die Angaben gemäß § 84d Abs. 1 Z 1, 3 und 4 bis spätestens 31. Dezember 2015 übermitteln.“
  * § 84o Satz 2: „Im Übrigen müssen sie den §§ 84d Abs. 1, 84e, 84f und 84h nur dann und in dem Maß nachkommen, als der Behörde die entsprechenden Informationen noch nicht übermittelt worden sind oder nicht mehr aktuell sind.“
  * § 84o Satz 3: „Für die Übermittlung der ergänzten bzw. aktualisierten Unterlagenteile gelten die Fristen des § 84d Abs. 2 Z 2 (für Mitteilungen), des § 84e Abs. 2 Z 2 (für Sicherheitskonzepte), und des § 84f Abs. 2 Z 2 (für Sicherheitsberichte) sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den §§ 84a, 84b und 84o ist im RIS nichts abgefragt.

## Befunde

* **Die Schwellen sind schon erreicht, wenn die Menge genau gleich ist (`schwelle_erreicht_genuegt`).** ‚Entsprechen oder diese überschreiten‘.
* **Auch die Additionsregel kann eine Stufe auslösen (`additionsregel_genuegt`).** Mehrere Stoffe zusammen, wo einer allein nicht reicht; ob die Summe reicht, ist Eingabe.
* **Ein Betrieb ist ‚neu‘ ab dem 1. Juni 2015 (`neu_ab_stichtag`).** Vorher errichtet zählt nicht dazu.
* **Fällt ein Betrieb wegen eines geänderten Stoffverzeichnisses in eine andere Stufe, ist er neu, aus anderen Gründen sonstig (`ursache_entscheidet`).**
* **Bestehende Betriebe: Name, Anschrift, Stoffverzeichnis und Tätigkeiten waren bis 31. Dezember 2015 zu melden, alles Übrige bis 1. Juni 2016 (`bestehende_zwei_termine`).** § 84o Satz 3 verweist für die
  ergänzten Teile auf die Fristen des § 84d Abs 2 Z 2 (ein Jahr) und § 84e Abs 2 Z 2 (ein Jahr) sowie auf § 84f Abs 2 Z 2 (1. Juni 2016). Gerechnet ab dem 1. Juni 2015 fällt das eine Jahr auf den
  1. Juni 2016: Die drei Fristen stimmen überein. Der 31. Dezember 2015 in Satz 1 ist davon unabhängig und kürzer; er betrifft nur die Angaben nach § 84d Abs 1 Z 1, 3 und 4.

## Annahmen

* Die Frist von einem Jahr nach § 84d Abs 2 Z 2 und § 84e Abs 2 Z 2 beginnt für bestehende Betriebe am 1. Juni 2015, dem Tag, ab dem sie unter den Abschnitt fallen (Lesart).
* Die Übermittlungsfristen sind Pflichten des Betriebsinhabers, keine Verfahrensfristen: Fällt der letzte Tag auf einen freien Tag, ist zwischen beiden Tagen das Ergebnis offen.

## Nicht modelliert

* @nicht-modelliert 10007517/p84a/abs1: Zielbestimmung ohne eigene Rechtsfolge.
* @nicht-modelliert 10007517/p84b/t1/satz1: Einleitungssatz der Begriffsbestimmungen.
* @nicht-modelliert 10007517/p84b/z4: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Benachbarter Betrieb‘; die Nähe ist eine Wertung, die nur im Domino-Effekt gebraucht wird.
* @nicht-modelliert 10007517/p84b/z8/satz1: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Technische Anlage‘.
* @nicht-modelliert 10007517/p84b/z8/satz2: Begriffsbestimmung ohne eigene Rechtsfolge: Bestandteile der technischen Anlage.
* @nicht-modelliert 10007517/p84b/z9: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Gefährliche Stoffe‘ (Anlage 5, Paket 11).
* @nicht-modelliert 10007517/p84b/z10: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Gemisch‘.
* @nicht-modelliert 10007517/p84b/z11: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Vorhandensein gefährlicher Stoffe‘; die Menge ist Eingabe.
* @nicht-modelliert 10007517/p84b/z13: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Beinahe-Unfall‘.
* @nicht-modelliert 10007517/p84b/z14: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Gefahr‘.
* @nicht-modelliert 10007517/p84b/z15: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Risiko‘.
* @nicht-modelliert 10007517/p84b/z16: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Lagerung‘.
* @nicht-modelliert 10007517/p84b/z17: Begriffsbestimmung ohne eigene Rechtsfolge: ‚Inspektion‘.

Die Industrieunfallverordnung 2015, die Richtlinie 2012/18/EU und die Anlage 5 (Paket 11) sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84a, 84b, 84o GewO 1994 | `schwelle_erreicht_genuegt`, `additionsregel_genuegt`, `neu_ab_stichtag`, `ursache_entscheidet`, `bestehende_zwei_termine`

namespace AustrianLawLean.GewO.Unfallbetrieb84b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 84a und 84o. -/
def fassung84a : Datum := ⟨2015, 7, 10⟩
/-- Beginn der gelesenen Fassung des § 84b. -/
def fassung84b : Datum := ⟨2015, 12, 29⟩
/-- Der Stichtag für neue, bestehende und sonstige Betriebe. -/
def stichtag2015 : Datum := ⟨2015, 6, 1⟩

/-! ## § 84a: Anwendungsbereich -/

/-- Woher eine Gefahr stammt. -/
inductive Gefahrart where
  /-- Von Stoffen ausgehende Gefahr durch ionisierende Strahlung. -/
  | ionisierendeStrahlung
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 84a Abs 2 und 4:** Ob der Abschnitt für eine Gefahr eines Betriebs gilt: nur für Betriebe im Sinn des § 84b Z 1, nicht für Gefahren durch ionisierende Strahlung und nicht für Deponien.
    * @key 10007517/p84a/abs2
    * @key 10007517/p84a/abs4/satz1
    * @key 10007517/p84a/abs4/z1
    * @key 10007517/p84a/abs4/z2 -/
def abschnittGilt (tag : Datum) (betriebNachZ1 deponie : Bool) (gefahr : Gefahrart) : Option Bool :=
  seit fassung84a tag (betriebNachZ1 && !deponie && decide (gefahr ≠ .ionisierendeStrahlung))

/-- Woher eine Anforderung stammt. -/
inductive Herkunft84 where
  | dieserAbschnitt
  | anderesRecht
  deriving DecidableEq, Repr

/-- Die Folge einer Anforderung im Genehmigungsverfahren. -/
inductive Genehmigungsfolge where
  /-- Weder Genehmigungsvoraussetzung (§§ 77, 77a) noch Grundlage einer Parteistellung (§ 356). -/
  | keineVoraussetzungKeineParteistellung
  /-- Dazu sagt § 84a Abs 3 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 84a Abs 3:** Die Anforderungen des Abschnitts gelten zusätzlich, sind aber keine Genehmigungsvoraussetzung und geben keine Parteistellung.
    * @key 10007517/p84a/abs3 -/
def genehmigungsfolge (tag : Datum) (h : Herkunft84) : Option Genehmigungsfolge :=
  seit fassung84a tag (match h with
    | .dieserAbschnitt => .keineVoraussetzungKeineParteistellung
    | .anderesRecht => .nichtGeregelt)

/-! ## § 84b Z 2 und 3: untere und obere Klasse -/

/-- Die Mengen gefährlicher Stoffe im Betrieb und die beiden Schwellen (Anlage 5, Spalte 2 und Spalte 3), in derselben Einheit. -/
structure Mengenlage where
  /-- Vorhandene (auch vorgesehene) Menge. -/
  menge : Nat
  /-- Schwelle der unteren Klasse (Spalte 2). -/
  schwelleUnten : Nat
  /-- Schwelle der oberen Klasse (Spalte 3). -/
  schwelleOben : Nat
  /-- Die Additionsregel (Anlage 5 Anmerkung Z 4) führt zum Erreichen der unteren Schwelle. -/
  additionUnten : Bool
  /-- Die Additionsregel führt zum Erreichen der oberen Schwelle. -/
  additionOben : Bool
  deriving Repr

/-- Die Einstufung des Betriebs. -/
inductive Klasse84 where
  | obere
  | untere
  /-- Keine der Mengenschwellen ist erreicht. -/
  | keine
  /-- Die obere Schwelle liegt unter der unteren: keine Anlage-5-Zeile. -/
  | unmoeglicheSchwellen
  deriving DecidableEq, Repr

/-- **§ 84b Z 1 bis 3:** Die obere Klasse ab Erreichen der oberen Schwelle, sonst die untere ab Erreichen der unteren; ‚entsprechen oder überschreiten‘, gegebenenfalls über die Additionsregel.
    * @key 10007517/p84b/z1
    * @key 10007517/p84b/z2
    * @key 10007517/p84b/z3 -/
def klasse (tag : Datum) (m : Mengenlage) : Option Klasse84 :=
  seit fassung84b tag (
    if m.schwelleOben < m.schwelleUnten then .unmoeglicheSchwellen
    else if decide (m.schwelleOben ≤ m.menge) || m.additionOben then .obere
    else if decide (m.schwelleUnten ≤ m.menge) || m.additionUnten then .untere
    else .keine)

/-! ## § 84b Z 5 bis 7: neu, bestehend, sonstig -/

/-- Wie und wann der Betrieb unter den Abschnitt gekommen ist. -/
inductive Anlass84 where
  /-- Errichtet oder in Betrieb genommen am Tag. -/
  | errichtetOderInBetrieb (am : Datum)
  /-- Eine nicht unter Z 1 fallende gewerbliche Betriebsanlage fällt ab dem Tag unter den Abschnitt. `verzeichnis`: wegen Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben. -/
  | neuErfasst (am : Datum) (verzeichnis : Bool)
  /-- Ein Betrieb wechselt die Klasse (untere zu obere oder umgekehrt). -/
  | klasseWechselt (am : Datum) (verzeichnis : Bool)
  /-- Schon nach der bis 31. Mai 2015 geltenden Rechtslage erfasst; ab 1. Juni 2015 unter diesem Abschnitt. `ohneAenderungDerEinstufung`: ohne Änderung der Einstufung der gefährlichen Stoffe. -/
  | altesRecht (ohneAenderungDerEinstufung : Bool)
  deriving Repr

/-- Die Betriebsart nach Z 5 bis 7. -/
inductive Betriebsart where
  | neu
  | bestehend
  | sonstig
  /-- Keine der drei Definitionen passt (etwa Wechsel vor dem 1. Juni 2015). -/
  | nichtBeschrieben
  /-- Die Eingabe sagt nicht genug. -/
  | offen
  deriving DecidableEq, Repr

private def abStichtag (d : Datum) : Bool := Datum.le stichtag2015 d

/-- **§ 84b Z 5 bis 7:** Neuer Betrieb (errichtet, oder durch Verzeichnisänderung erfasst oder umgestuft, ab 1. Juni 2015), bestehender Betrieb (altes Recht ohne Änderung der Einstufung), sonstiger Betrieb (aus anderen
    Gründen ab 1. Juni 2015 erfasst oder umgestuft).
    * @key 10007517/p84b/z5/satz1
    * @key 10007517/p84b/z5/lita
    * @key 10007517/p84b/z5/litb
    * @key 10007517/p84b/z5/litc
    * @key 10007517/p84b/z5/litd
    * @key 10007517/p84b/z6
    * @key 10007517/p84b/z7/satz1
    * @key 10007517/p84b/z7/lita
    * @key 10007517/p84b/z7/litb
    * @key 10007517/p84b/z7/litc -/
def betriebsart (tag : Datum) (a : Anlass84) : Option Betriebsart :=
  seit fassung84b tag (match a with
    | .errichtetOderInBetrieb am => if abStichtag am then .neu else .nichtBeschrieben
    | .neuErfasst am v => if !abStichtag am then .nichtBeschrieben else if v then .neu else .sonstig
    | .klasseWechselt am v => if !abStichtag am then .nichtBeschrieben else if v then .neu else .sonstig
    | .altesRecht ohne => if ohne then .bestehend else .offen)

/-! ## § 84b Z 12: Begriffe -/

/-- Ein ‚schwerer Unfall‘: ein Ereignis aus unkontrollierten Vorgängen in einem erfassten Betrieb mit ernster Gefahr für Gesundheit oder Umwelt und Beteiligung gefährlicher Stoffe.
    * @key 10007517/p84b/z12 -/
def schwererUnfall (tag : Datum) (unkontrollierteVorgaenge erfassterBetrieb gefaehrlicheStoffeBeteiligt : Bool) (ernsteGefahr : Wertung) : Option Wertung :=
  seit fassung84b tag (Wertung.und (.ofBool (unkontrollierteVorgaenge && erfassterBetrieb && gefaehrlicheStoffeBeteiligt)) ernsteGefahr)

/-! ## § 84o: Übergang für bestehende Betriebe -/

/-- Die Angaben des § 84o Satz 1: § 84d Abs 1 Z 1, 3 und 4. -/
def angabenSatz1 : List Nat := [1, 3, 4]

/-- Frist für die Angaben nach Satz 1. -/
def fristSatz1 : Datum := ⟨2015, 12, 31⟩
/-- Ein Jahr ab dem 1. Juni 2015 (§§ 84d Abs 2 Z 2, 84e Abs 2 Z 2) und der Tag des § 84f Abs 2 Z 2: derselbe Tag. -/
def fristSatz3 : Datum := ⟨2016, 6, 1⟩

/-- Ob die Übermittlung am Tag `am` (für die Ziffer des § 84d Abs 1) für einen bestehenden Betrieb rechtzeitig war; `informationFehlt`: die Information ist der Behörde noch nicht übermittelt oder nicht mehr aktuell
    (Satz 2: nur dann ist nachzuliefern).
    * @key 10007517/p84o/t1/satz1
    * @key 10007517/p84o/t1/satz2
    * @key 10007517/p84o/t1/satz3 -/
def bestandMeldung (tag : Datum) (ziffer : Nat) (informationFehlt : Bool) (am : Datum) : Option Wertung :=
  seit fassung84a tag (
    if angabenSatz1.contains ziffer then rechtzeitigMitOderOhneVerschiebung fristSatz1 am
    else if !informationFehlt then .ja
    else rechtzeitigMitOderOhneVerschiebung fristSatz3 am)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

private def lage (menge : Nat) : Mengenlage := ⟨menge, 100, 500, false, false⟩

/-- **§ 84b Z 2 und 3:** 99 keine, 100 untere, 499 untere, 500 obere. -/
theorem schwelle_erreicht_genuegt :
    klasse heute (lage 99) = some .keine ∧ klasse heute (lage 100) = some .untere ∧ klasse heute (lage 499) = some .untere ∧
    klasse heute (lage 500) = some .obere ∧ klasse heute { lage 500 with schwelleOben := 99 } = some .unmoeglicheSchwellen ∧
    klasse ⟨2015, 12, 28⟩ (lage 100) = none ∧ klasse ⟨2015, 12, 29⟩ (lage 100) = some .untere := by decide

/-- **§ 84b Z 2 und 3:** Die Additionsregel löst die Stufe auch unter der Einzelschwelle aus. -/
theorem additionsregel_genuegt :
    klasse heute { lage 10 with additionUnten := true } = some .untere ∧ klasse heute { lage 10 with additionOben := true } = some .obere ∧
    klasse heute { lage 200 with additionOben := true } = some .obere := by decide

/-- **§ 84b Z 5 lit a:** Am 31. Mai 2015 errichtet ist nicht neu, am 1. Juni 2015 schon. -/
theorem neu_ab_stichtag :
    betriebsart heute (.errichtetOderInBetrieb ⟨2015, 5, 31⟩) = some .nichtBeschrieben ∧
    betriebsart heute (.errichtetOderInBetrieb ⟨2015, 6, 1⟩) = some .neu ∧
    betriebsart heute (.altesRecht true) = some .bestehend ∧ betriebsart heute (.altesRecht false) = some .offen ∧
    betriebsart heute (.klasseWechselt ⟨2015, 5, 31⟩ true) = some .nichtBeschrieben ∧
    betriebsart heute (.neuErfasst ⟨2015, 5, 31⟩ false) = some .nichtBeschrieben ∧
    betriebsart ⟨2015, 12, 28⟩ (.altesRecht true) = none := by decide

/-- **§ 84o und § 84d Abs 2 Z 2:** Die Frist der ergänzten Angaben ist ein Jahr ab dem Stichtag, die Angaben nach Satz 1 sind früher fällig; beides widerspricht sich nicht. -/
theorem bestandsfrist_wie_jahresfrist :
    fristSatz3 = Datum.plusJahre stichtag2015 1 ∧ Datum.lt fristSatz1 fristSatz3 = true := by decide

/-- **§ 84b Z 5 lit b bis d, Z 7:** Verzeichnisänderung: neu; andere Ursache: sonstig. -/
theorem ursache_entscheidet :
    betriebsart heute (.neuErfasst ⟨2020, 1, 1⟩ true) = some .neu ∧ betriebsart heute (.neuErfasst ⟨2020, 1, 1⟩ false) = some .sonstig ∧
    betriebsart heute (.klasseWechselt ⟨2020, 1, 1⟩ true) = some .neu ∧ betriebsart heute (.klasseWechselt ⟨2020, 1, 1⟩ false) = some .sonstig := by decide

/-- **§ 84a Abs 2 und 4:** Betrieb, keine Deponie, keine Strahlung; und die Folgen der Anforderungen. -/
theorem anwendung_und_folge :
    abschnittGilt heute true false .sonstige = some true ∧ abschnittGilt heute false false .sonstige = some false ∧
    abschnittGilt heute true true .sonstige = some false ∧ abschnittGilt heute true false .ionisierendeStrahlung = some false ∧
    abschnittGilt ⟨2015, 7, 9⟩ true false .sonstige = none ∧ abschnittGilt ⟨2015, 7, 10⟩ true false .sonstige = some true ∧
    genehmigungsfolge heute .dieserAbschnitt = some .keineVoraussetzungKeineParteistellung ∧
    genehmigungsfolge heute .anderesRecht = some .nichtGeregelt ∧ genehmigungsfolge ⟨2015, 7, 9⟩ .dieserAbschnitt = none := by decide

/-- **§ 84b Z 12:** Ohne jeden der Umstände kein schwerer Unfall; die ernste Gefahr ist Wertung. -/
theorem unfall_braucht_alles :
    schwererUnfall heute true true true .ja = some .ja ∧ schwererUnfall heute false true true .ja = some .nein ∧
    schwererUnfall heute true false true .ja = some .nein ∧ schwererUnfall heute true true false .offen = some .nein ∧
    schwererUnfall heute true true true .offen = some .offen ∧ schwererUnfall heute true true true .nein = some .nein := by decide

/-- **§ 84o:** Z 1, 3 und 4 bis 31. Dezember 2015; der Rest bis 1. Juni 2016, und nur, wenn er fehlt. -/
theorem bestehende_zwei_termine :
    bestandMeldung heute 1 true ⟨2015, 12, 31⟩ = some .ja ∧ bestandMeldung heute 4 false ⟨2016, 1, 1⟩ = some .nein ∧
    bestandMeldung heute 3 true ⟨2016, 1, 1⟩ = some .nein ∧ bestandMeldung heute 5 true ⟨2016, 6, 1⟩ = some .ja ∧
    bestandMeldung heute 5 true ⟨2016, 6, 2⟩ = some .nein ∧ bestandMeldung heute 2 false ⟨2018, 1, 1⟩ = some .ja ∧
    bestandMeldung ⟨2015, 7, 9⟩ 1 true ⟨2015, 1, 1⟩ = none := by decide

/-- **Stichtage:** jede Funktion antwortet ab dem Beginn der gelesenen Fassung. -/
theorem stichtage_unfallbetrieb84b :
    (((schwererUnfall ⟨2015, 12, 28⟩ true true true .ja).isNone && (schwererUnfall ⟨2015, 12, 29⟩ true true true .ja).isSome) &&
    ((betriebsart ⟨2015, 12, 28⟩ (.altesRecht true)).isNone && (betriebsart ⟨2015, 12, 29⟩ (.altesRecht true)).isSome)) = true := by decide

/-- **§§ 84a und 84o antworten seit 10. Juli 2015; gleiche Schwellen sind möglich; auch die Angabe Z 1 hat die frühere Frist.** -/
theorem beginn_und_grenzen_84b :
    ((genehmigungsfolge ⟨2015, 7, 10⟩ .dieserAbschnitt).isSome &&
    (bestandMeldung ⟨2015, 7, 10⟩ 1 true ⟨2015, 7, 10⟩).isSome &&
    decide (klasse ⟨2016, 1, 1⟩ ⟨100, 100, 100, false, false⟩ = some .obere) &&
    decide (bestandMeldung ⟨2026, 1, 1⟩ 1 true ⟨2016, 1, 1⟩ = some .nein)) = true := by decide +kernel

end AustrianLawLean.GewO.Unfallbetrieb84b

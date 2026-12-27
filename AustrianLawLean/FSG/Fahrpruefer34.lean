import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.FSG.Klassen

/-!
# Sachverständige Ärzte und Fahrprüfer (§§ 34 bis 34b FSG)

Wer darf als Fahrprüfer bestellt werden, für welche Klassen darf man prüfen, und wann ruht die Berechtigung mangels Prüfungen?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 34 (`NOR40277354`), § 34a (`NOR40277355`), § 34b (`NOR40277416`), § 41a (`NOR40185002`) FSG, Gesetzesnummer `10012723`. Von § 41a gehören die Abs 9 und 14 hierher. Die Voraussetzungen für die Klasse B gelten so seit 1. Oktober
2015, jene für weitere Klassen seit 1. Jänner 2016 (§ 43 Abs 23), die Klasse BE bei der CE-Prüfberechtigung seit 1. September 2026 (§ 43 Abs 36).

Für die Klasse F reichte bei weiteren Klassen auch die Lenkberechtigung B und BE: In der Fassung vom 1. Jänner 2019 steht in § 34b Abs 2 Z 2 noch ‚für den Erwerb der Prüfberechtigung für die Klasse F ist auch eine Lenkberechtigung für die
Klassen B und BE ausreichend‘, in der Fassung vom 31. August 2019 nicht mehr (beide im RIS mit diesem Datum gelesen). Für die Tage dazwischen ist die Antwort dafür `offen`.

§ 34 Abs 1 und 2 FSG (Auszug): „Der Landeshauptmann hat zur Begutachtung der gesundheitlichen Eignung von Bewerbern um eine Lenkberechtigung sachverständige Ärzte zu bestellen. Diese sind auf die Dauer von höchstens fünf Jahren zu bestellen, müssen für diese
Begutachtung besonders geeignet sein und unterliegen den allgemeinen Bestimmungen des § 128 KFG 1967 über Sachverständige.“ „Zu sachverständigen Ärzten dürfen nur vertrauenswürdige Personen bestellt werden, die EWR-Staatsbürger sind und die besonderen im
Verordnungswege festgelegten Anforderungen erfüllen.“

§ 34a Abs 1 und 2 FSG (Auszug): „Diese sind auf die Dauer von höchstens fünf Jahren zu bestellen, müssen EWR-Staatsbürger, vertrauenswürdig und für diese Begutachtung besonders geeignet sein […]“ „Bedienstete aus dem Personalstand einer Gebietskörperschaft dürfen
vom Landeshauptmann überdies nur dann zum Fahrprüfer bestellt werden, wenn die Zustimmung der Dienstbehörde zu seiner Heranziehung als Sachverständiger, auch hinsichtlich des Ausmaßes und der Zeiten, vorliegt.“

§ 34b Abs 1 FSG: „Zum Fahrprüfer für die Klasse B darf nur bestellt werden, wer 1. seit mindestens drei Jahren ununterbrochen die Lenkberechtigung für die Klassen B besitzt und sich nicht mehr in der Probezeit gemäß § 4 befindet, […] 3. das 27. Lebensjahr
vollendet hat, 4. die entsprechende Grundausbildung absolviert und eine Befähigungsprüfung als Fahrprüfer erfolgreich abgelegt hat, 5. ein in Österreich gültiges Reifeprüfungszeugnis, ein gleichwertiges Reifeprüfungszeugnis aus dem EWR oder eine
Studienberechtigungsprüfung besitzt, 6. innerhalb der letzten drei Jahre vor der Bestellung keinen Entzug der Lenkberechtigung wegen eines der in § 7 Abs. 3 genannten Delikte hatte und 7. eine mindestens zweijährige Tätigkeit im Verkehrsbereich glaubhaft macht.“

§ 34b Abs 2 FSG (Auszug): „Zum Fahrprüfer weiterer Klassen darf nur bestellt werden, wer 1. entweder a) mindestens drei Jahre lang als Fahrprüfer für die Klasse B tätig war oder b) eine mindestens fünfjährige Fahrpraxis mit Fahrzeugen der entsprechenden
Klasse nachweisen kann, oder c) über einen Nachweis einer Fahrpraxis von höherem Niveau […] verfügt, 2. die Lenkberechtigung für die betreffende Klasse besitzt; 3. die entsprechende Prüferausbildung absolviert und eine Befähigungsprüfung als Fahrprüfer für
die entsprechende Klasse erfolgreich abgelegt hat und 4. innerhalb der letzten drei Jahre vor der Bestellung keinen Entzug der Lenkberechtigung wegen eines der in § 7 Abs. 3 genannten Delikte hatte.“

§ 34b Abs 3 FSG: „Ein Fahrprüfer darf Fahrprüfungen für die Klassen A1, A2 und A abnehmen, wenn er die Prüfberechtigung für die Klasse A erworben hat. Ein Fahrprüfer darf Fahrprüfungen für die Klassen C(C1), und C1E abnehmen, wenn er die Prüfberechtigung für
die Klasse CE erworben hat. Die Prüfberechtigung für die Klassen B oder CE umfasst auch jene für die Klasse F. Ein Fahrprüfer darf Fahrprüfungen für die Klassen D(D1) und D1E abnehmen, wenn er die Prüfberechtigung für die Klasse DE erworben hat. Die
Prüfberechtigung für die Klasse CE umfasst auch jene für die Klasse BE.“

§ 34b Abs 4a und 5 FSG (Auszug): „Personen, die seit mindestens fünf Jahren Besitzer einer Fahrschullehrerberechtigung sind und während dieses Zeitraumes zumindest als Fahrlehrer tätig gewesen sind, sind von der Voraussetzung des Abs. 1 Z 4 und Abs. 2 Z 3
jeweils hinsichtlich der Ausbildung befreit […] Darüberhinaus können Besitzer einer Fahrschullehrerberechtigung, die die Anforderung des Abs. 1 Z 5 nicht erfüllen, zum Fahrprüfer bestellt werden, wenn sie mindestens insgesamt zehn Jahre als Fahrlehrer oder
mindestens insgesamt fünf Jahre als Fahrschullehrer tätig waren.“ „Besitzer einer Fahrlehrer- oder Fahrschullehrerberechtigung dürfen nur dann zum Fahrprüfer bestellt werden, wenn und solange sie von ihrer Fahrlehrer- oder Fahrschullehrerberechtigung keinen
Gebrauch machen.“

§ 34b Abs 6 FSG (Auszug): „Hat ein Fahrprüfer innerhalb eines Zeitraumes von 24 Monaten für eine Klasse, für die er berechtigt ist, Fahrprüfungen abzunehmen, keine Fahrprüfung abgenommen, so hat er, bevor er wiederum eingeteilt werden darf, eine Weiterbildung
insbesondere für diese Klasse nachzuweisen.“

§ 34a Abs 3 Satz 2 FSG: „Fahrprüfer dürfen praktische Fahrprüfungen nur für jene Fahrzeugklassen abnehmen, für die sie selbst eine gültige Lenkberechtigung besitzen, wobei § 34b Abs. 3 anzuwenden ist.“

§ 41a Abs 9 und 14 FSG (Auszug): „Vor dem 19. Jänner 2013 bereits bestellte Fahrprüfer sind vom Nachweis der Grundausbildung sowie von der Verpflichtung zur Ablegung einer Befähigungsprüfung zum Fahrprüfer für jene Klasse(n) ausgenommen, für die sie bereits
vor dem 19. Jänner 2013 zum Fahrprüfer bestellt wurden.“ „Fahrprüfer die bis zum 19. Jänner 2013 Fahrprüfungen für die Klasse D und DE abgenommen haben, dürfen auch weiterhin Fahrprüfungen für Klasse D(DE) und D1(D1E) abnehmen, auch wenn sie nicht die in
§ 34b Abs. 3 dritter Satz genannte Prüfberechtigung besitzen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 24. 2. 2005, 2004/11/0130** (`ECLI:AT:VWGH:2005:2004110130.X01`): »Als Voraussetzung für die Bestellung zum Sachverständigen sind die "besondere Eignung" einerseits (§ 34 Abs. 1 FSG 1997) und die Vertrauenswürdigkeit der zu bestellenden Person
  andererseits (§ 34 Abs. 2 FSG 1997) zu prüfen und zu beurteilen.«
* **VwGH 16. 12. 2015, Ra 2015/03/0094** (`ECLI:AT:VWGH:2015:RA2015030094.L01`): § 34 Abs 2 FSG 1997 enthält, wie auch andere Gesetze mit dieser Voraussetzung, keine nähere Begriffsbestimmung der Vertrauenswürdigkeit.

Abgefragt am 27. 12. 2026: VwGH zu „FSG 1997 §34“ (7 Treffer), „§34b“ (0); OGH laut Paketvorbereitung zu §§ 34, 34a, 34b je 0.

## Befunde

**Befund:** Die Voraussetzungen des § 34b Abs 1 und 2 sind notwendig, nicht hinreichend: Erfüllt jemand alle, sagt das Gesetz nur, dass er bestellt werden darf (`fsg_pruefer_b`).

**Befund:** Wer vor dem 19. Jänner 2013 für eine Klasse bestellt war, braucht dafür weder Grundausbildung noch Befähigungsprüfung neu (`fsg_pruefer_alt_bestellt`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 41a Abs 14 verweist auf § 34b Abs 3 dritter Satz; die dort gemeinte Berechtigung für die Klasse DE steht seit 1. Jänner 2016 im vierten Satz. Siehe die Fehlerseite.

## Annahmen

Ob die Person vertrauenswürdig und besonders geeignet ist, ist Eingabe. Was § 34b Abs 3 für eine Klasse verlangt, gilt nach § 34a Abs 3 Satz 2 auch für die eigene Lenkberechtigung (`FSG.Fahrpruefer34.eigeneBerechtigungReicht`).
Eine Prüfberechtigung umfasst nach dem Modell nicht sich selbst, wenn Abs 3 für diese Klasse eine andere verlangt (C, C1, C1E, A1, A2, D, D1, D1E): dann `offen`. Bei weiteren Klassen ist offen, ob die alte Bestellung auch die besondere Prüferausbildung ersetzt, wenn sie fehlt.
`ausbildung` heißt absolviert oder nach Abs 4a befreit.

## Nicht modelliert

* @nicht-modelliert 10012723/p34/abs1/satz1: Bestellungspflicht des Landeshauptmanns, keine Rechnung.
* @nicht-modelliert 10012723/p34/abs1/satz3: Sprengelbeschränkungen in alten Bescheiden.
* @nicht-modelliert 10012723/p34/abs3/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34/abs3/z1: Verordnungsermächtigung zur Vergütung.
* @nicht-modelliert 10012723/p34/abs3/z2: Verordnungsermächtigung zu den Kosten.
* @nicht-modelliert 10012723/p34a/abs1/satz1: Bestellungspflicht, keine Rechnung.
* @nicht-modelliert 10012723/p34a/abs1/s1/satz1: Inhalt des Bestellungsdekrets.
* @nicht-modelliert 10012723/p34a/abs1/s1/satz2: Kein Rechtsanspruch auf Beiziehung, Aussage ohne Rechnung.
* @nicht-modelliert 10012723/p34a/abs2/satz2: Pflichten gegenüber der Dienstbehörde bleiben, keine Rechnung.
* @nicht-modelliert 10012723/p34a/abs3/satz1: Einteilung der Prüfer, Aufgabe der Behörde.
* @nicht-modelliert 10012723/p34a/abs4/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z2: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z4: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z5: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z6: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z7: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z8: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z9: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34a/abs4/z10: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p34b/abs4/satz1: Ablauf der Befähigungsprüfung.
* @nicht-modelliert 10012723/p34b/abs4/satz2: Ablauf der Befähigungsprüfung.
* @nicht-modelliert 10012723/p34b/abs4/satz3: Inhalt der theoretischen Prüfung.
* @nicht-modelliert 10012723/p34b/abs4/satz4: Reihenfolge und Fahrzeuge der Prüfung.
* @nicht-modelliert 10012723/p34b/abs5/satz2: Anzeigepflicht bei Wiederaufnahme der Tätigkeit; die Folge steht in `keinGebrauch`.
* @nicht-modelliert 10012723/p34b/abs6/satz1: Allgemeine Weiterbildungspflicht ohne Zahl.
* @nicht-modelliert 10012723/p34b/abs7/satz1: Zuständigkeit für die Ausbildung.
* @nicht-modelliert 10012723/p34b/abs7/satz2: Dokumentation und Aufbewahrung.
* @nicht-modelliert 10012723/p34b/abs7/satz3: Nachweis und Registereintrag.
* @nicht-modelliert 10012723/p34b/abs8/satz1: Überwachung der Prüfer, Aufgabe des Landeshauptmanns.
* @nicht-modelliert 10012723/p34b/abs8/satz2: Statistik des Ministeriums.
* @nicht-modelliert 10012723/p34b/abs8/satz4: Wer das Audit durchführt.
* @nicht-modelliert 10012723/p34b/abs8/satz5: Jahresbericht an das Ministerium.
* @nicht-modelliert 10012723/p41a/abs14/satz2: Die Ausnahme gilt auch für die Wiederbestellung; die Funktion fragt nicht nach ihr.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 34a, 34b FSG (Ärzte, Fahrprüfer) | `fsg_pruefer_dauer`, `fsg_pruefer_arzt`, `fsg_pruefer_eigene`, `fsg_pruefer_alt_bestellt`, `fsg_pruefer_b`, `fsg_pruefer_weitere`, `fsg_pruefer_fahrschule`, `fsg_pruefer_klassen`, `fsg_pruefer_weiterbildung`, `fsg_pruefer_alt`, `fsg_pruefer_stichtage`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Fahrpruefer34

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 34 Abs 1 Satz 2 und § 34a Abs 1 Satz 2: höchstens fünf Jahre Bestellung.

* @key 10012723/p34/abs1/satz2
* @key 10012723/p34a/abs1/satz2 -/
def bestelldauerZulaessig (monate : Nat) : Bool := monate ≤ 60

/-- § 34 Abs 1 Satz 2 und Abs 2: Ist der Arzt von der Bestellung ausgeschlossen? Ohne besondere Eignung, Vertrauenswürdigkeit, EWR-Staatsbürgerschaft oder die Anforderungen ja; sonst sagen die Sätze nur, was nötig ist.

* @key 10012723/p34/abs2
* @key 10012723/p34/abs1/satz2 -/
def arztAusgeschlossen (vertrauenswuerdig besondersGeeignet : Wertung) (ewr anforderungen : Bool) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.nicht vertrauenswuerdig) (Wertung.nicht besondersGeeignet)) (if ewr && anforderungen then .nein else .ja)

/-- § 34a Abs 1: Fehlt eine Eigenschaft des Fahrprüfers? Die Kenntnisse der Z 1 bis 5 sind zusammen eine Eingabe.

* @key 10012723/p34a/abs1/satz3
* @key 10012723/p34a/abs1/z1
* @key 10012723/p34a/abs1/z2
* @key 10012723/p34a/abs1/z3
* @key 10012723/p34a/abs1/z4
* @key 10012723/p34a/abs1/z5 -/
def eigenschaftFehlt (ewr : Bool) (vertrauenswuerdig besondersGeeignet : Wertung) (kenntnisseZ1bis5 : Bool) : Wertung :=
  if !ewr || !kenntnisseZ1bis5 then .ja else Wertung.oder (Wertung.nicht vertrauenswuerdig) (Wertung.nicht besondersGeeignet)

/-- § 34a Abs 2 Satz 1: Bedienstete einer Gebietskörperschaft nur mit Zustimmung der Dienstbehörde.

* @key 10012723/p34a/abs2/satz1 -/
def bediensteterBestellbar (bediensteter zustimmung : Bool) : Bool := !bediensteter || zustimmung

/-- Der Bewerber für die Klasse B. `jahreOhneUnterbrechungB` sind volle Jahre; `entzugDreiJahre`: in den letzten drei Jahren eine Entziehung wegen eines Delikts des § 7 Abs 3. -/
structure BewerberB where
  jahreOhneUnterbrechungB : Nat
  inProbezeit : Bool
  alter : Nat
  ausbildung : Bool
  befaehigungspruefung : Bool
  matura : Bool
  entzugDreiJahre : Bool
  jahreVerkehrsbereich : Nat
  /-- Volle Jahre der Fahrschullehrerberechtigung mit Tätigkeit (mindestens als Fahrlehrer) in dieser Zeit. -/
  jahreFahrschullehrerberechtigungAktiv : Nat
  /-- Insgesamt als Fahrlehrer tätig. -/
  jahreAlsFahrlehrer : Nat
  /-- Insgesamt als Fahrschullehrer tätig. -/
  jahreAlsFahrschullehrer : Nat
  fahrschullehrerberechtigung : Bool
  /-- Die Fahrschullehrerberechtigung erstreckt sich auf die Klasse B (Abs 4a). -/
  erstrecktAufB : Bool
  /-- Vor dem 19. Jänner 2013 bereits für die Klasse B zum Fahrprüfer bestellt (§ 41a Abs 9). -/
  vor2013FuerBBestellt : Bool

/-- § 34b Abs 4a Satz 1: von der Grundausbildung befreit, wer seit fünf Jahren die Fahrschullehrerberechtigung hat und in der Zeit zumindest Fahrlehrer war.

* @key 10012723/p34b/abs4a/satz1 -/
def ausbildungBefreit (b : BewerberB) : Bool := b.fahrschullehrerberechtigung && b.erstrecktAufB && 5 ≤ b.jahreFahrschullehrerberechtigungAktiv

/-- § 34b Abs 4a Satz 2: ohne Reifeprüfung bestellbar mit Fahrschullehrerberechtigung und zehn Jahren als Fahrlehrer oder fünf als Fahrschullehrer.

* @key 10012723/p34b/abs4a/satz2 -/
def maturaErsetzt (b : BewerberB) : Bool := b.fahrschullehrerberechtigung && (10 ≤ b.jahreAlsFahrlehrer || 5 ≤ b.jahreAlsFahrschullehrer)

/-- § 34b Abs 1: Erfüllt der Bewerber die notwendigen Voraussetzungen für die Klasse B? `ja` heißt nicht, dass er bestellt werden muss. Vor dem 1. Oktober 2015 `offen`.

* @key 10012723/p34b/abs1/satz1
* @key 10012723/p34b/abs1/z1
* @key 10012723/p34b/abs1/z3
* @key 10012723/p34b/abs1/z4
* @key 10012723/p34b/abs1/z5
* @key 10012723/p34b/abs1/z6
* @key 10012723/p34b/abs1/z7
* @key 10012723/p41a/abs9/satz1 -/
def voraussetzungenB (b : BewerberB) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2015, 10, 1⟩ tag
    (if 3 ≤ b.jahreOhneUnterbrechungB && !b.inProbezeit && 27 ≤ b.alter && (b.ausbildung || ausbildungBefreit b || b.vor2013FuerBBestellt) && (b.befaehigungspruefung || b.vor2013FuerBBestellt) &&
        (b.matura || maturaErsetzt b) && !b.entzugDreiJahre && 2 ≤ b.jahreVerkehrsbereich then .ja else .nein)

/-- Die Lenkberechtigung des Bewerbers für die weitere Klasse. -/
inductive Besitz where
  | klasse
  /-- Für die Klasse F: nur die Lenkberechtigung B und BE (bis längstens August 2019 ausreichend). -/
  | nurBUndBEFuerF
  | fehlt
  deriving DecidableEq, Repr

/-- § 34b Abs 2 Z 2: Genügt der Besitz? Die Ausnahme für F galt am 1. Jänner 2019 noch, am 31. August 2019 nicht mehr. -/
def besitzReicht (b : Besitz) (tag : Datum) : Wertung :=
  match b with
  | .klasse => .ja
  | .nurBUndBEFuerF => if Datum.le tag ⟨2019, 1, 1⟩ then .ja else if tag.lt ⟨2019, 8, 31⟩ then .offen else .nein
  | .fehlt => .nein

/-- § 34b Abs 2: die notwendigen Voraussetzungen für eine weitere Klasse. `hoeheresNiveau` steht für die Fahrpraxis von höherem Niveau (Z 1 lit c). `vor2013Bestellt`: vor dem 19. Jänner 2013 für diese Klasse bestellt (§ 41a Abs 9). Fehlt dann
die Prüferausbildung, ist das `offen`. Vor dem 1. Jänner 2016 `offen`.

* @key 10012723/p34b/abs2/satz1
* @key 10012723/p34b/abs2/z1/satz1
* @key 10012723/p34b/abs2/z1/lita
* @key 10012723/p34b/abs2/z1/litb
* @key 10012723/p34b/abs2/z1/litc
* @key 10012723/p34b/abs2/z2
* @key 10012723/p34b/abs2/z3
* @key 10012723/p34b/abs2/z4
* @key 10012723/p41a/abs9/satz1 -/
def voraussetzungenWeitere (jahreAlsPrueferB jahreFahrpraxis : Nat) (hoeheresNiveau : Bool) (besitz : Besitz) (ausbildung pruefung vor2013Bestellt entzugDreiJahre : Bool) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2016, 1, 1⟩ tag
    (Wertung.und (if (3 ≤ jahreAlsPrueferB || 5 ≤ jahreFahrpraxis || hoeheresNiveau) && !entzugDreiJahre && (pruefung || vor2013Bestellt) then .ja else .nein)
      (Wertung.und (besitzReicht besitz tag) (if ausbildung then .ja else if vor2013Bestellt then .offen else .nein)))

/-- § 34b Abs 5 Satz 1: Fahrlehrer oder Fahrschullehrer nur, solange sie von der Berechtigung keinen Gebrauch machen.

* @key 10012723/p34b/abs5/satz1 -/
def keinGebrauch (hatBerechtigung machtGebrauch : Bool) : Bool := !(hatBerechtigung && machtGebrauch)

/-- § 34b Abs 3, als eine Tabelle: Welche Klassen umfasst die erworbene Prüfberechtigung? -/
def abs3Tabelle : Klasse → List Klasse
  | .A => [.A1, .A2]
  | .CE => [.C, .C1, .C1E, .F, .BE]
  | .B => [.F]
  | .DE => [.D, .D1, .D1E]
  | _ => []

/-- Klassen, für die § 34b Abs 3 eine andere Prüfberechtigung verlangt. -/
def verlangtAndereBerechtigung : Klasse → Bool
  | .A1 | .A2 | .C | .C1 | .C1E | .D | .D1 | .D1E => true
  | _ => false

/-- § 34b Abs 3: Umfasst die Prüfberechtigung `erworben` die Klasse `k`? Vor dem 1. Jänner 2016 `offen`; BE über CE seit 1. September 2026. Die eigene Klasse ist umfasst, außer Abs 3 verlangt für sie eine andere (dann `offen`).

* @key 10012723/p34b/abs3/satz1
* @key 10012723/p34b/abs3/satz2
* @key 10012723/p34b/abs3/satz3
* @key 10012723/p34b/abs3/satz4 -/
def pruefberechtigungUmfasst (erworben k : Klasse) (tag : Datum) : Wertung :=
  if tag.lt ⟨2016, 1, 1⟩ then .offen
  else if (abs3Tabelle erworben).contains k then
    if erworben == .CE && k == .BE then FSG.Stichtag.seit ⟨2026, 9, 1⟩ tag .ja else .ja
  else if erworben == k then (if verlangtAndereBerechtigung k then .offen else .ja) else .nein

/-- § 34a Abs 3 Satz 2: Reicht die eigene gültige Lenkberechtigung für eine praktische Prüfung der Klasse `k`? Die eigene Klasse reicht; sonst entscheidet § 34b Abs 3 (dieselbe Tabelle).

* @key 10012723/p34a/abs3/satz2 -/
def eigeneBerechtigungReicht (eigeneKlassen : List Klasse) (k : Klasse) (tag : Datum) : Wertung :=
  if eigeneKlassen.contains k then .ja
  else eigeneKlassen.foldr (fun e acc => Wertung.oder (pruefberechtigungUmfasst e k tag) acc) .nein

/-- § 34b Abs 6 Satz 2: Steht eine Pause von 24 Monaten ohne Prüfung der Einteilung entgegen? `ja` heißt nur: deswegen nicht. Die übrigen Voraussetzungen (§ 34a Abs 3, § 34b Abs 5) prüft diese Funktion nicht. Genau am letzten Tag `offen`.

* @key 10012723/p34b/abs6/satz2 -/
def pruefpauseHindertNicht (letztePruefung tag : Datum) (weiterbildungNachgewiesen : Bool) : Wertung :=
  if weiterbildungNachgewiesen || tag.lt (letztePruefung.plusMonate 24) then .ja
  else if Datum.le tag (letztePruefung.plusMonate 24) then .offen else .nein

/-- § 34b Abs 8 Satz 3: Bis zum Ende des Zeitraums von fünf Jahren muss es zumindest ein Audit gegeben haben.

* @key 10012723/p34b/abs8/satz3 -/
def auditPflichtErfuellt (audits : Nat) : Bool := 1 ≤ audits

/-- § 41a Abs 9 Satz 2: Bis wann musste die erste Weiterbildung nachgewiesen werden?

* @key 10012723/p41a/abs9/satz2 -/
def ersteWeiterbildungBis (praktisch : Bool) : Datum := if praktisch then ⟨2018, 1, 19⟩ else ⟨2015, 1, 19⟩

/-- § 41a Abs 14 Satz 1 und 3: Reicht die Berechtigung des Prüfers für die Klasse D nach § 34b Abs 3? Wer D und DE bis 19. Jänner 2013 abgenommen hat, auch ohne DE-Prüfberechtigung. Wer zwischen dem 19. Jänner 2013 und dem 1. Jänner 2016 für CE
bestellt wurde, braucht sie ab dem 1. Juni 2016. Für alle anderen `offen`. Die übrigen Voraussetzungen (eigene Lenkberechtigung, keine aktive Fahrlehrertätigkeit) prüft diese Funktion nicht.

* @key 10012723/p41a/abs14/satz1
* @key 10012723/p41a/abs14/satz3 -/
def klasseDBerechtigungReicht (dAbgenommenBis2013 ceBestelltZwischen2013und2016 hatDEBerechtigung : Bool) (tag : Datum) : Wertung :=
  if dAbgenommenBis2013 || hatDEBerechtigung then .ja
  else if ceBestelltZwischen2013und2016 then FSG.Stichtag.seit ⟨2016, 6, 1⟩ tag .nein
  else .offen

private def heute : Datum := ⟨2026, 12, 27⟩
private def guter : BewerberB := ⟨3, false, 27, true, true, true, false, 2, 0, 0, 0, false, false, false⟩

/-- Fünf Jahre Bestelldauer, keine längere. -/
theorem fsg_pruefer_dauer : bestelldauerZulaessig 60 = true ∧ bestelldauerZulaessig 61 = false := by decide

/-- Ärzte und Prüfer: was fehlt, schließt aus; `offen` bleibt offen. -/
theorem fsg_pruefer_arzt :
    arztAusgeschlossen .ja .ja true true = .nein ∧ arztAusgeschlossen .nein .ja true true = .ja ∧ arztAusgeschlossen .ja .nein true true = .ja ∧
    arztAusgeschlossen .ja .ja false true = .ja ∧ arztAusgeschlossen .offen .ja true true = .offen ∧ arztAusgeschlossen .ja .offen true true = .offen ∧
    arztAusgeschlossen .ja .ja true false = .ja ∧ eigenschaftFehlt true .ja .ja true = .nein ∧ eigenschaftFehlt false .ja .ja true = .ja ∧
    eigenschaftFehlt true .ja .offen true = .offen ∧ eigenschaftFehlt true .ja .ja false = .ja ∧
    bediensteterBestellbar true false = false ∧ bediensteterBestellbar true true = true ∧ bediensteterBestellbar false false = true := by decide

/-- Die eigene Lenkberechtigung: die Klasse selbst oder eine, die § 34b Abs 3 umfassen lässt. -/
theorem fsg_pruefer_eigene :
    eigeneBerechtigungReicht [.B] .B heute = .ja ∧ eigeneBerechtigungReicht [.B] .A heute = .nein ∧ eigeneBerechtigungReicht [.B] .F heute = .ja ∧
    eigeneBerechtigungReicht [.CE] .C heute = .ja ∧ eigeneBerechtigungReicht [.A] .A1 heute = .ja ∧ eigeneBerechtigungReicht [.DE] .D heute = .ja ∧
    eigeneBerechtigungReicht [.CE] .D heute = .nein ∧ eigeneBerechtigungReicht [.D] .D heute = .ja ∧ eigeneBerechtigungReicht [] .B heute = .nein ∧
    eigeneBerechtigungReicht [.B] .F ⟨2015, 12, 31⟩ = .offen := by decide

/-- Vor 2013 bestellt: Grundausbildung und Befähigungsprüfung sind nicht nötig; ohne Ausbildung bei weiteren Klassen offen. -/
theorem fsg_pruefer_alt_bestellt :
    voraussetzungenB { guter with ausbildung := false, befaehigungspruefung := false, vor2013FuerBBestellt := true } heute = .ja ∧
    voraussetzungenB { guter with ausbildung := false, befaehigungspruefung := false } heute = .nein ∧
    voraussetzungenWeitere 3 0 false .klasse true false true false heute = .ja ∧ voraussetzungenWeitere 3 0 false .klasse false false true false heute = .offen ∧
    voraussetzungenWeitere 3 0 false .klasse true false false false heute = .nein := by decide

/-- Klasse B an den Grenzen: 3 Jahre, 27 Jahre, 2 Jahre Verkehrsbereich; Probezeit und Entzug schließen aus; vor dem 1. Oktober 2015 offen. -/
theorem fsg_pruefer_b :
    voraussetzungenB guter heute = .ja ∧ voraussetzungenB { guter with jahreOhneUnterbrechungB := 2 } heute = .nein ∧
    voraussetzungenB { guter with alter := 26 } heute = .nein ∧ voraussetzungenB { guter with inProbezeit := true } heute = .nein ∧
    voraussetzungenB { guter with entzugDreiJahre := true } heute = .nein ∧ voraussetzungenB { guter with jahreVerkehrsbereich := 1 } heute = .nein ∧
    voraussetzungenB { guter with befaehigungspruefung := false } heute = .nein ∧ voraussetzungenB guter ⟨2015, 9, 30⟩ = .offen := by decide

/-- Weitere Klassen: eine der drei Arten von Erfahrung, Besitz der Klasse, Ausbildung, Prüfung, kein Entzug; für F reichte B und BE bis 2019. -/
theorem fsg_pruefer_weitere :
    voraussetzungenWeitere 3 0 false .klasse true true false false heute = .ja ∧ voraussetzungenWeitere 0 5 false .klasse true true false false heute = .ja ∧
    voraussetzungenWeitere 0 0 true .klasse true true false false heute = .ja ∧ voraussetzungenWeitere 2 4 false .klasse true true false false heute = .nein ∧
    voraussetzungenWeitere 3 0 false .fehlt true true false false heute = .nein ∧ voraussetzungenWeitere 3 0 false .klasse true true false true heute = .nein ∧
    voraussetzungenWeitere 3 0 false .klasse false true false false heute = .nein ∧ voraussetzungenWeitere 3 0 false .klasse true true false false ⟨2015, 12, 31⟩ = .offen ∧
    voraussetzungenWeitere 3 0 false .nurBUndBEFuerF true true false false ⟨2019, 1, 1⟩ = .ja ∧ voraussetzungenWeitere 3 0 false .nurBUndBEFuerF true true false false ⟨2019, 1, 2⟩ = .offen ∧
    voraussetzungenWeitere 3 0 false .nurBUndBEFuerF true true false false ⟨2019, 8, 30⟩ = .offen ∧ voraussetzungenWeitere 3 0 false .nurBUndBEFuerF true true false false ⟨2019, 8, 31⟩ = .nein := by decide

/-- Fahrschullehrer: Befreiung von der Ausbildung ab fünf Jahren, ohne Matura ab zehn Jahren als Fahrlehrer oder fünf als Fahrschullehrer; kein Gebrauch der Berechtigung. -/
theorem fsg_pruefer_fahrschule :
    ausbildungBefreit { guter with fahrschullehrerberechtigung := true, jahreFahrschullehrerberechtigungAktiv := 5, erstrecktAufB := true } = true ∧
    ausbildungBefreit { guter with fahrschullehrerberechtigung := true, jahreFahrschullehrerberechtigungAktiv := 4, erstrecktAufB := true } = false ∧
    ausbildungBefreit { guter with fahrschullehrerberechtigung := true, jahreFahrschullehrerberechtigungAktiv := 5 } = false ∧
    maturaErsetzt { guter with fahrschullehrerberechtigung := true, jahreAlsFahrlehrer := 10 } = true ∧
    maturaErsetzt { guter with fahrschullehrerberechtigung := true, jahreAlsFahrlehrer := 9, jahreAlsFahrschullehrer := 4 } = false ∧
    maturaErsetzt { guter with fahrschullehrerberechtigung := true, jahreAlsFahrschullehrer := 5 } = true ∧
    maturaErsetzt { guter with jahreAlsFahrlehrer := 20 } = false ∧
    keinGebrauch true true = false ∧ keinGebrauch true false = true ∧ keinGebrauch false true = true := by decide

/-- Umfang der Prüfberechtigung. -/
theorem fsg_pruefer_klassen :
    pruefberechtigungUmfasst .A .A1 heute = .ja ∧ pruefberechtigungUmfasst .CE .C1E heute = .ja ∧ pruefberechtigungUmfasst .B .F heute = .ja ∧
    pruefberechtigungUmfasst .DE .D1 heute = .ja ∧ pruefberechtigungUmfasst .CE .BE heute = .ja ∧ pruefberechtigungUmfasst .CE .BE ⟨2026, 8, 31⟩ = .offen ∧
    pruefberechtigungUmfasst .D .D heute = .offen ∧ pruefberechtigungUmfasst .C .C heute = .offen ∧ pruefberechtigungUmfasst .D1 .D1 heute = .offen ∧
    pruefberechtigungUmfasst .DE .DE heute = .ja ∧ pruefberechtigungUmfasst .A .A heute = .ja ∧ pruefberechtigungUmfasst .A .A2 heute = .ja ∧ pruefberechtigungUmfasst .DE .D1E heute = .ja ∧
    pruefberechtigungUmfasst .CE .C ⟨2020, 1, 1⟩ = .ja ∧ pruefberechtigungUmfasst .B .BE ⟨2020, 1, 1⟩ = .nein ∧ pruefberechtigungUmfasst .CE .CE heute = .ja ∧
    pruefberechtigungUmfasst .CE .D heute = .nein ∧ pruefberechtigungUmfasst .B .B heute = .ja ∧ pruefberechtigungUmfasst .B .BE heute = .nein ∧
    pruefberechtigungUmfasst .A .A1 ⟨2015, 12, 31⟩ = .offen := by decide

/-- 24 Monate ohne Prüfung: danach nur mit Weiterbildung; ein Audit in fünf Jahren. -/
theorem fsg_pruefer_weiterbildung :
    pruefpauseHindertNicht ⟨2024, 12, 27⟩ ⟨2026, 12, 26⟩ false = .ja ∧ pruefpauseHindertNicht ⟨2024, 12, 27⟩ ⟨2026, 12, 27⟩ false = .offen ∧
    pruefpauseHindertNicht ⟨2024, 12, 27⟩ ⟨2026, 12, 28⟩ false = .nein ∧ pruefpauseHindertNicht ⟨2020, 1, 1⟩ heute true = .ja ∧
    auditPflichtErfuellt 1 = true ∧ auditPflichtErfuellt 0 = false := by decide +kernel

/-- Vor 2013 bestellte Prüfer: erste Weiterbildung bis 2015 und 2018; Klasse D ohne DE nur für die alten Prüfer. -/
theorem fsg_pruefer_alt :
    ersteWeiterbildungBis false = ⟨2015, 1, 19⟩ ∧
    ersteWeiterbildungBis true = ⟨2018, 1, 19⟩ ∧ klasseDBerechtigungReicht true false false heute = .ja ∧
    klasseDBerechtigungReicht false true false heute = .nein ∧ klasseDBerechtigungReicht false true false ⟨2016, 5, 31⟩ = .offen ∧
    klasseDBerechtigungReicht false true true heute = .ja ∧ klasseDBerechtigungReicht false false false heute = .offen := by decide

/-- Die Stichtage: am Tag selbst gilt die neue Regel. -/
theorem fsg_pruefer_stichtage :
     voraussetzungenB guter ⟨2015, 10, 1⟩ = .ja ∧ voraussetzungenWeitere 3 0 false .klasse true true false false ⟨2016, 1, 1⟩ = .ja ∧
    pruefberechtigungUmfasst .A .A1 ⟨2016, 1, 1⟩ = .ja ∧ pruefberechtigungUmfasst .CE .BE ⟨2026, 9, 1⟩ = .ja ∧
    klasseDBerechtigungReicht false true false ⟨2016, 6, 1⟩ = .nein ∧
    voraussetzungenB { guter with ausbildung := false } heute = .nein ∧
    voraussetzungenB { guter with ausbildung := false, fahrschullehrerberechtigung := true, jahreFahrschullehrerberechtigungAktiv := 5, erstrecktAufB := true } heute = .ja ∧
    voraussetzungenB { guter with matura := false } heute = .nein ∧
    voraussetzungenB { guter with matura := false, fahrschullehrerberechtigung := true, jahreAlsFahrschullehrer := 5 } heute = .ja := by decide

end AustrianLawLean.FSG.Fahrpruefer34

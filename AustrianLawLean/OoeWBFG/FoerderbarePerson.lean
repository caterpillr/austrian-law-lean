import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Wohnbauförderungsgesetz 1993: Gleichstellung und förderbare Person (§ 2 Z 12 und 13, § 6 Abs 9 bis 14)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbauförderungsgesetz 1993 (Gesetzesnummer `10000366`), abgefragt am
28. Dezember 2026. § 6 Abs 9 bis 14 gelten in dieser Form seit 1. Jänner 2020 (`LOO40020561`, seit 8. September 2021
`LOO40022899`; die Absätze 9 bis 14 sind in beiden gleich, geändert wurde nur Abs 3 Z 3). § 2 Z 12 und 13 in der Fassung ab
8. September 2021 (`LOO40022898`).

* **§ 6 Abs 9** (`LOO40022899`): „Förderungen nach diesem Landesgesetz sind österreichischen Staatsbürgern,
  Staatsangehörigen eines EWR-Staates und Unionsbürgern sowie deren Familienangehörigen im Sinn der RL 2004/38/EG, ABl.
  Nr. L 158 vom 30.4.2004, S 77, zu gewähren.“ Ebenso gleichgestellt sind zurückgekehrte Vertriebene (Satz 2). „Sonstigen
  Personen, sofern ihnen nicht auf Grund eines Staatsvertrags eine Förderung wie Inländern zu gewähren ist, darf eine
  Förderung nur gewährt werden, wenn diese 1. ununterbrochen und rechtmäßig mehr als fünf Jahre in Österreich ihren
  Hauptwohnsitz haben, 2. Einkünfte beziehen, die der Einkommensteuer in Österreich unterliegen, oder auf Grund der
  Ausübung einer Erwerbstätigkeit Beiträge an die gesetzliche Sozialversicherung in Österreich entrichtet haben und nunmehr
  Leistungen aus dieser erhalten, sowie innerhalb der letzten fünf Jahre 54 Monate lang oben genannte Einkünfte oder
  Leistungen bezogen haben oder in Summe über 240 Monate derartiger Zeiten verfügen und 3. Deutschkenntnisse nach Maßgabe
  einer Verordnung gemäß § 33 Abs. 1 Z 14 nachweisen.“
* **§ 6 Abs 10:** „Der rechtmäßige Aufenthalt ist von allen im gemeinsamen Haushalt lebenden Personen nachzuweisen.“
* **§ 6 Abs 11:** „Für den Nachweis des Bezugszeitraums nach Abs. 9 Z 2 werden Zeiten angerechnet, in denen
  Kinderbetreuungsgeld bezogen wird, oder in denen eine nahestehende Person, die Pflegegeld der Stufe 3 bezieht, gepflegt
  wird. Zeiten, in denen Notstandshilfe bezogen wird, werden nicht angerechnet.“
* **§ 6 Abs 12:** „Die Voraussetzungen des Abs. 9 Z 2 und 3 müssen nicht erfüllt werden, wenn dies auf Grund eines physisch
  oder psychisch dauerhaft schlechten Gesundheitszustands nicht zugemutet werden kann, wobei der Nachweis durch ein
  amtsärztliches Gutachten zu erfolgen hat.“
* **§ 6 Abs 13:** „Die Voraussetzungen des Abs. 9 Z 2 müssen von jenen Personen nicht erfüllt werden, die nach Vollendung
  des 60. Lebensjahres erstmals ihren Hauptwohnsitz in Österreich begründet haben oder Leistungen aus der gesetzlichen
  österreichischen Pensionsversicherung auf Grund des Versicherungsfalls der geminderten Arbeitsfähigkeit beziehen.“
* **§ 6 Abs 14:** „Die Voraussetzungen des Abs. 9 Z 3 müssen von jenen Personen nicht erfüllt werden, die vor dem 1. Jänner
  1959 geboren wurden und Leistungen aus der gesetzlichen österreichischen Pensionsversicherung auf Grund der
  Versicherungsfälle des Alters, der geminderten Arbeitsfähigkeit oder des Todes beziehen.“
* **§ 2 Z 13** (`LOO40022898`): förderbar ist „jene Person, a) welche die Voraussetzungen gemäß § 6 Abs. 9 bis 13 erfüllt, b)
  die beabsichtigt, die geförderte Wohnung ausschließlich zur Befriedigung ihres dauernden Wohnbedürfnisses zu verwenden, c)
  die volljährig ist und d) deren Jahreshaushaltseinkommen“ die Grenzen der Verordnung nicht übersteigt.

## Geltungsbeginn

§ 6 Abs 9 bis 14 in dieser Form ab 1. Jänner 2020, § 2 Z 12 und 13 ab 8. September 2021. Die Übergangsbestimmungen der
Novellen sind in der konsolidierten Fassung nicht enthalten und nicht gelesen; für frühere Ansuchen antworten die Funktionen
`none`.

## Lesarten

* „Mehr als fünf Jahre“: am fünften Jahrestag des Beginns sind es genau fünf Jahre, also noch nicht mehr; erfüllt ist Z 1 ab
  dem folgenden Tag.
* „54 Monate“ sind mindestens 54, „über 240 Monate“ sind mehr als 240. Die Anrechnung nach Abs 11 wird für beide Zahlen
  angewandt. Sie nennt Pflegegeld der Stufe 3; ob Zeiten der Pflege bei anderer Stufe zählen, sagt Abs 11 nicht.
* Z 2: Der Satzbau lässt offen, ob die 240 Monate nur die 54 Monate ersetzen oder auch den laufenden Bezug. Gehen beide
  Lesarten verschieden aus, ist das Ergebnis `offen`.
* „Nach Vollendung des 60. Lebensjahres“: ab dem 60. Geburtstag (§ 903 ABGB).
* **Asylberechtigte und subsidiär Schutzberechtigte:** Ein eigener Wert. Erfüllen sie die Voraussetzungen wie sonstige
  Personen, ist das Ergebnis `erfuellt`; sonst `offen`: Ob ihnen ‚auf Grund eines Staatsvertrags‘ eine Förderung wie
  Inländern zu gewähren ist, ist nicht geprüft. Die Richtlinie 2011/95/EU gewährt in Art 29 die ‚notwendige Sozialhilfe
  wie Staatsangehörige‘ (für subsidiär Schutzberechtigte auf Kernleistungen beschränkbar) und in Art 32 Zugang zu
  Wohnraum nur wie anderen rechtmäßig aufhältigen Drittstaatsangehörigen; ob die Wohnbauförderung Sozialhilfe ist, ist
  offen.
* **Personen mit vorübergehendem Schutz** (nicht zu verwechseln mit den zurückgekehrten Vertriebenen des Satzes 2): ebenso,
  ihre Gleichstellung ist nicht geprüft.
* **‚Daueraufenthalt-EU‘:** Fehlen einer Person mit fünf Jahren Hauptwohnsitz nur die Deutschkenntnisse oder die Zeiten der
  Z 2, ist das Ergebnis `offen` (siehe Spannungen).
* Abs 10 wendet das Modell auf alle Gruppen an (der Text sagt ‚von allen im gemeinsamen Haushalt lebenden Personen‘); weil er
  keine Folge nennt, ist ein fehlender Nachweis `offen`, nie `nicht`.
* § 2 Z 13 lit a nennt die Abs 9 bis 13; Abs 14 wirkt als Ausnahme innerhalb von Abs 9 Z 3 auch hier.

## Spannungen

### Deutschkenntnisse als Voraussetzung der Wohnbeihilfe für langfristig Aufenthaltsberechtigte
**Art:** Unionsrecht

**Wortlaut:** § 6 Abs 9 Z 3 Oö. WBFG 1993: „Deutschkenntnisse nach Maßgabe einer Verordnung gemäß § 33 Abs. 1 Z 14
nachweisen“ (`LOO40022899`)

**Rechtsprechung:** EuGH C-94/20, 10. 6. 2021, Land Oberösterreich gegen KV: Art 11 Abs 1 lit d der Richtlinie 2003/109/EG
steht einer solchen Voraussetzung für langfristig Aufenthaltsberechtigte entgegen, ‚sofern‘ die Wohnbeihilfe eine
Kernleistung ist (das hat das vorlegende Gericht zu beurteilen); das Urteil erging zur früheren Fassung (Abs 9 und 11).
LG Linz 32 R 119/19d, 8. 7. 2021 (ECLI:AT:LG00458:2021:03200R00119.19D.0708.000): Schadenersatzklage nach dem Oö.
Antidiskriminierungsgesetz abgewiesen, weil keine Diskriminierung wegen der ethnischen Herkunft vorliegt; die Frage der
Kernleistung war dafür nicht mehr entscheidungsrelevant.

**Modell:** `abs9` folgt sonst dem Wortlaut. Es sagt `offen`, wenn einer Person mit dem Titel ‚Daueraufenthalt-EU‘ nach
fünf Jahren Hauptwohnsitz nur die Deutschkenntnisse oder die Zeiten der Z 2 fehlen (Beispiel
`beispiel_daueraufenthalt_offen`); `pruefeAbs9` und `foerderbar` rechnen damit. Für Z 2 und für andere Förderungen als die
Wohnbeihilfe ist das eine **Analogie**; auf Z 1 wendet das Modell sie nicht an (**Lesart**). Das Erstgericht hatte die Wohnbeihilfe als Kernleistung angesehen, das
Berufungsgericht ließ es offen.

## Rechtsprechung

* EuGH C-94/20 und LG Linz 32 R 119/19d (siehe `## Spannungen`).
* Gesucht am 28. Dezember 2026 (Normsuche in Rechtssätzen und Entscheidungstexten von VwGH, VfGH, LVwG und OGH zu § 6 Abs 9):
  keine weiteren Treffer.

## Befunde

* Wer ‚Daueraufenthalt-EU‘ hat und nur den Deutschnachweis nicht erbringt, ist nach dem Modell nicht sicher ausgeschlossen
  (`beispiel_daueraufenthalt_offen`).
* Wer Staatsbürger, EWR- oder Unionsbürger, Familienangehöriger im Sinn der Richtlinie, Heimkehrer oder durch Staatsvertrag
  gleichgestellt ist, braucht weder die fünf Jahre noch Einkünfte noch Deutschkenntnisse (`gleichbehandelt_ohne_nachweise`; der Aufenthalt im Haushalt nach Abs 10 bleibt nachzuweisen).
* Die fünf Jahre Hauptwohnsitz (Z 1) erspart keine der Ausnahmen der Abs 12 bis 14 (`ausnahmen_nicht_fuer_hauptwohnsitz`).

## Nicht modelliert

* Die Verordnung über die Deutschkenntnisse (§ 33 Abs 1 Z 14) und die Einkommensgrenzen (Z 11): Nachweis und Grenze sind Eingaben.
* Die Übergangsbestimmungen der Novellen LGBl. Nr. 110/2019 und 91/2021 (in der konsolidierten Fassung nicht enthalten, nicht
  gelesen): Die Funktionen prüfen nur Ansuchen ab 1. Jänner 2020 (§ 6) bzw. 8. September 2021 (§ 2) und sonst `none`.
* Ob Unionsrecht auch die Zeiten der Z 2 für langfristig Aufenthaltsberechtigte verdrängt, ist nicht entschieden gefunden
  (im Modell `offen`).
* Die Gleichstellung von Personen mit internationalem oder vorübergehendem Schutz: nicht geprüft (im Modell `offen`, wenn
  sie nicht schon wie sonstige Personen gefördert werden dürfen).
* § 6 Abs 12: ob die Unzumutbarkeit vorliegt, entscheidet das Gutachten; hier Tatsache.

* @nicht-modelliert 10000366/p2/t1: Einleitung der Begriffsbestimmungen.
* @nicht-modelliert 10000366/p2/z1: Begriff der Wohnung.
* @nicht-modelliert 10000366/p2/z2: Begriff des Wohnhauses.
* @nicht-modelliert 10000366/p2/z3: Begriff der Eigenheime; welches Objekt vorliegt, ist Eingabe.
* @nicht-modelliert 10000366/p2/z4: Begriff der Reihenhäuser; Eingabe.
* @nicht-modelliert 10000366/p2/z5: Begriff des Wohnheims; Eingabe.
* @nicht-modelliert 10000366/p2/z6: Begriff ‚gefördert‘; Tatsache.
* @nicht-modelliert 10000366/p2/z7: Begriff der normalen Ausstattung; die Prüfung des § 6 Abs 3 ist Eingabe.
* @nicht-modelliert 10000366/p2/z8: Berechnung der Nutzfläche aus dem Plan; die Nutzfläche ist Eingabe.
* @nicht-modelliert 10000366/p2/z9: Gesamtbaukosten; Grenzen stehen in der Verordnung.
* @nicht-modelliert 10000366/p2/z10: Baukosten einer Wohnung; von den modellierten Voraussetzungen nicht berechnet.
* @nicht-modelliert 10000366/p2/z11: Ermittlung des Einkommens nach dem EStG; das Einkommen je Person ist Eingabe.
* @nicht-modelliert 10000366/p2/z14: Begriff der nahestehenden Person. Er wirkt in § 6 Abs 11 (Pflege); ob die gepflegte
  Person nahestehend ist, ist Teil der Eingabe `pflegeStufe3`.
* @nicht-modelliert 10000366/p2/z15: Begriff des Förderungsdarlehens.
* @nicht-modelliert 10000366/p2/z16: Begriff des Hypothekardarlehens.
* @nicht-modelliert 10000366/p2/s1: Novellenvermerk.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Z 12 und 13, § 6 Abs 9 bis 14 Oö. WBFG 1993 | `gleichbehandelt_ohne_nachweise`, `ausnahmen_nicht_fuer_hauptwohnsitz`

namespace AustrianLawLean.OoeWBFG.FoerderbarePerson

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gruppen des § 6 Abs 9. Die Z 1 bis 3 gelten für `sonstige` und, soweit nicht gleichgestellt, für die beiden
Schutzstatus. -/
inductive Herkunft where
  | oesterreich
  /-- Satz 2: nach dem 6. März 1933 aus politischen, rassischen oder religiösen Gründen ausgewandert, zurückgekehrt. -/
  | heimkehrer
  | ewr
  | unionsbuerger
  /-- Familienangehörige im Sinn der RL 2004/38/EG. -/
  | familienangehoeriger
  /-- Auf Grund eines Staatsvertrags wie Inländer zu fördern. -/
  | staatsvertrag
  /-- Asylberechtigte und subsidiär Schutzberechtigte. -/
  | internationalerSchutz
  /-- Vorübergehend Schutzberechtigte (nicht die zurückgekehrten Vertriebenen des Satzes 2). -/
  | voruebergehenderSchutz
  | sonstige
  deriving DecidableEq, Repr

/-- Zeiten in Monaten innerhalb eines Betrachtungszeitraums, ohne Überschneidung (§ 6 Abs 9 Z 2, Abs 11). Unmögliche
Angaben (mehr Monate als der Zeitraum hat) prüft das Modell nicht. -/
structure Zeiten where
  /-- Einkünfte mit österreichischer Einkommensteuer oder Leistungen aus der Sozialversicherung nach eigener Erwerbstätigkeit. -/
  einkuenfte : Nat
  /-- Bezug von Kinderbetreuungsgeld. -/
  kinderbetreuungsgeld : Nat
  /-- Pflege einer nahestehenden Person mit Pflegegeld der Stufe 3. -/
  pflegeStufe3 : Nat
  /-- Pflege einer nahestehenden Person mit Pflegegeld einer anderen Stufe (in Abs 11 nicht genannt). -/
  pflegeAndereStufe : Nat
  /-- Bezug von Notstandshilfe (wird nicht angerechnet). -/
  notstandshilfe : Nat
  deriving Repr

/-- § 6 Abs 11: die sicher anrechenbaren Monate. -/
def angerechnet (z : Zeiten) : Nat := z.einkuenfte + z.kinderbetreuungsgeld + z.pflegeStufe3

/-- Erreichen die Zeiten `n` Monate? Reichen erst die Zeiten der Pflege bei anderer Stufe, ist es `offen`. -/
def erreicht (z : Zeiten) (n : Nat) : Wertung :=
  if n ≤ angerechnet z then .ja
  else if n ≤ angerechnet z + z.pflegeAndereStufe then .offen
  else .nein

/-- § 6 Abs 9 Z 2 in beiden Lesarten des Satzbaus: (A) laufender Bezug und (54 in fünf Jahren oder über 240 gesamt);
    (B) (laufender Bezug und 54) oder über 240 gesamt. Gehen sie verschieden aus, ist das Ergebnis `offen`. -/
def z2 (laufenderBezug : Bool) (letzteFuenf gesamt : Zeiten) : Wertung :=
  let m54 := erreicht letzteFuenf 54
  let m240 := erreicht gesamt 241
  let a := Wertung.und (Wertung.ofBool laufenderBezug) (Wertung.oder m54 m240)
  let b := Wertung.oder (Wertung.und (Wertung.ofBool laufenderBezug) m54) m240
  if a = b then a else .offen

/-- Versicherungsfall, aus dem eine Leistung der österreichischen Pensionsversicherung bezogen wird. -/
inductive Pension where
  | alter
  | geminderteArbeitsfaehigkeit
  | tod
  deriving DecidableEq, Repr

/-- Die Person und ihre Nachweise. Alle Tatsachen sind Pflichtfelder. -/
structure Person where
  herkunft : Herkunft
  geburt : Datum
  /-- Beginn des ununterbrochenen und rechtmäßigen Hauptwohnsitzes in Österreich; `none`: keiner. -/
  hauptwohnsitzSeit : Option Datum
  /-- Tag, an dem erstmals ein Hauptwohnsitz in Österreich begründet wurde. -/
  ersterHauptwohnsitz : Datum
  /-- § 6 Abs 9 Z 2: bezieht Einkünfte mit Einkommensteuer in Österreich oder nach entrichteten Beiträgen Leistungen. -/
  laufenderBezug : Bool
  letzteFuenfJahre : Zeiten
  gesamt : Zeiten
  deutschNachgewiesen : Bool
  /-- § 6 Abs 12: amtsärztliches Gutachten über die Unzumutbarkeit. -/
  gutachtenUnzumutbar : Bool
  /-- Bezogene Leistung der österreichischen Pensionsversicherung. -/
  pension : Option Pension
  /-- § 6 Abs 10: rechtmäßiger Aufenthalt aller im Haushalt nachgewiesen. -/
  haushaltAufenthaltNachgewiesen : Bool
  /-- Aufenthaltstitel ‚Daueraufenthalt-EU‘ (langfristig aufenthaltsberechtigt, Richtlinie 2003/109/EG). -/
  daueraufenthaltEU : Bool
  deriving Repr

/-- § 6 Abs 9 Z 1: mehr als fünf Jahre am Tag des Ansuchens. -/
def z1 (p : Person) (stichtag : Datum) : Bool :=
  match p.hauptwohnsitzSeit with
  | none => false
  | some s => Datum.lt (s.plusJahre 5) stichtag

/-- § 6 Abs 13: von Z 2 befreit. -/
def befreitVonZ2 (p : Person) : Bool :=
  p.gutachtenUnzumutbar
    || Datum.vollendetAmAnfang p.geburt p.ersterHauptwohnsitz 60
    || p.pension == some .geminderteArbeitsfaehigkeit

/-- § 6 Abs 12 und 14: von Z 3 befreit. -/
def befreitVonZ3 (p : Person) : Bool :=
  p.gutachtenUnzumutbar || (Datum.lt p.geburt ⟨1959, 1, 1⟩ && p.pension.isSome)

/-- Ausgang des § 6 Abs 9. -/
inductive Abs9 where
  /-- Satz 1, 2 oder Staatsvertrag: wie Österreicher zu fördern. -/
  | gleichbehandelt
  /-- Sonstige, die Z 1 bis 3 erfüllen oder davon befreit sind: eine Förderung darf gewährt werden. -/
  | erfuellt
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- Der Weg der Z 1 bis 3 samt Ausnahmen (Abs 12 bis 14), ohne Datum. Fehlt Z 1 oder eine nicht erlassene Voraussetzung,
steht `nicht` fest; ist nur der Nachweis nach Abs 10 nicht erbracht, ist es `offen` (er gilt für alle im Haushalt, das
Gesetz nennt keine Folge). Fehlt bei ‚Daueraufenthalt-EU‘ nach fünf Jahren Hauptwohnsitz nur Z 2 oder Z 3, ist es `offen`
(EuGH C-94/20, für Z 2 **Analogie**). -/
def nachZ1bis3 (p : Person) (stichtag : Datum) : Abs9 :=
  let zwei := if befreitVonZ2 p then Wertung.ja else z2 p.laufenderBezug p.letzteFuenfJahre p.gesamt
  let drei := Wertung.ofBool (befreitVonZ3 p || p.deutschNachgewiesen)
  match Wertung.und (Wertung.ofBool (z1 p stichtag)) (Wertung.und zwei drei) with
  | .ja => if p.haushaltAufenthaltNachgewiesen then .erfuellt else .offen
  | .nein => if p.daueraufenthaltEU && z1 p stichtag then .offen else .nicht
  | .offen => .offen

/-- § 6 Abs 9 bis 14 ohne Datum. Gleichgestellte sind wie Österreicher zu fördern. Internationaler und vorübergehender
Schutz: `erfuellt`, wenn die Person auch als sonstige gefördert werden darf, sonst `offen` (Gleichstellung nicht
geprüft). -/
def abs9 (p : Person) (stichtag : Datum) : Abs9 :=
  match p.herkunft with
  | .sonstige => nachZ1bis3 p stichtag
  | .internationalerSchutz | .voruebergehenderSchutz =>
    if nachZ1bis3 p stichtag = .erfuellt then .erfuellt else .offen
  | _ => if p.haushaltAufenthaltNachgewiesen then .gleichbehandelt else .offen

/-- Beginn der geltenden Abs 9 bis 14 (LGBl. Nr. 110/2019). -/
def abs9Seit : Datum := ⟨2020, 1, 1⟩

/-- § 6 Abs 9 bis 14 für ein Ansuchen am `stichtag`; `none` vor dem 1. Jänner 2020.
    @key 10000366/p6/abs9
    @key 10000366/p6/abs10
    @key 10000366/p6/abs11
    @key 10000366/p6/abs12
    @key 10000366/p6/abs13
    @key 10000366/p6/abs14 -/
def pruefeAbs9 (p : Person) (stichtag : Datum) : Option Abs9 :=
  if Datum.lt stichtag abs9Seit then none else some (abs9 p stichtag)

/-- Rechtsform der Nutzung, nach der sich der Zeitpunkt der Einkommensgrenze richtet (§ 2 Z 13 lit d). -/
inductive Form where
  | eigenheimEigentum
  | reihenhausEigentum
  | eigentumswohnung
  | mietwohnung
  | reihenhausMietkauf
  deriving DecidableEq, Repr

/-- Der Zeitpunkt, für den das Einkommen mit der Grenze verglichen wird. -/
inductive Zeitpunkt where
  | antragstellung
  | zusicherung
  | vergabeOderBezug
  deriving DecidableEq, Repr

/-- § 2 Z 13 lit d. -/
def einkommensZeitpunkt : Form → Zeitpunkt
  | .eigenheimEigentum | .reihenhausEigentum => .antragstellung
  | .eigentumswohnung => .zusicherung
  | .mietwohnung | .reihenhausMietkauf => .vergabeOderBezug

/-- Die lit b bis d neben § 6. `grenzeCent`: die Grenze der Verordnung (`none`: nicht angegeben). -/
structure Uebriges where
  nurDauerndesWohnbeduerfnis : Bool
  geburt : Datum
  einkommenCent : Nat
  grenzeCent : Option Nat
  deriving Repr

/-- § 2 Z 13 lit d: „nicht übersteigen“. -/
def litD (u : Uebriges) : Wertung :=
  match u.grenzeCent with
  | none => .offen
  | some g => Wertung.ofBool (decide (u.einkommenCent ≤ g))

/-- § 2 Z 13 lit a als Wertung. -/
def litA : Abs9 → Wertung
  | .gleichbehandelt | .erfuellt => .ja
  | .nicht => .nein
  | .offen => .offen

/-- Beginn der geltenden Fassung des § 2 (LGBl. Nr. 91/2021). -/
def paragraph2Seit : Datum := ⟨2021, 9, 8⟩

/-- § 2 Z 13: förderbare Person. Die Einkommensgrenze entfällt in den Fällen des § 7 Abs 1a und § 13 Abs 2a (nicht hier
    geprüft). `alterAm` ist der Tag, an dem die Volljährigkeit vorliegen muss (im Modell der Tag des
    Ansuchens, **Lesart**). `none` vor dem 8. September 2021.
    @key 10000366/p2/z13 -/
def foerderbar (p : Person) (u : Uebriges) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag paragraph2Seit then none
  else some (Wertung.und (litA (abs9 p stichtag))
    (Wertung.und (Wertung.ofBool u.nurDauerndesWohnbeduerfnis)
      (Wertung.und (Wertung.ofBool (Datum.vollendetAmAnfang u.geburt stichtag 18)) (litD u))))

/-- Zweck, für den das Haushaltseinkommen gebildet wird (§ 2 Z 12). -/
inductive Zweck where
  | errichtungOderSanierung
  | wohnbeihilfe
  deriving DecidableEq, Repr

/-- Stellung im gemeinsamen Haushalt. -/
inductive Rolle where
  | antragsteller
  | ehegatte
  | lebensgefaehrte
  | eingetragenerPartner
  | andere
  deriving DecidableEq, Repr

/-- Eine Person im gemeinsamen Haushalt. -/
structure Mitglied where
  rolle : Rolle
  /-- Einkommen ohne die Einkünfte aus Präsenz- oder Zivildienst, in Cent. -/
  einkommenCent : Nat
  /-- Einkünfte aus Präsenz- oder Zivildienst in Cent. -/
  wehrOderZivildienstCent : Nat
  familienbeihilfeBezogenFuerSie : Bool
  deriving Repr

/-- Der Beitrag eines Haushaltsmitglieds (§ 2 Z 12). -/
def beitrag : Zweck → Mitglied → Nat
  | .errichtungOderSanierung, m =>
    if m.rolle == .andere then 0 else m.einkommenCent + m.wehrOderZivildienstCent
  | .wohnbeihilfe, m => if m.familienbeihilfeBezogenFuerSie then 0 else m.einkommenCent

/-- § 2 Z 12: Haushaltseinkommen; `none` vor dem 8. September 2021.
    @key 10000366/p2/z12 -/
def haushaltseinkommen (z : Zweck) (h : List Mitglied) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag paragraph2Seit then none else some ((h.map (beitrag z)).foldl (· + ·) 0)

/-! ## Sätze -/

/-- Österreicher, Heimkehrer, EWR- und Unionsbürger, deren Familienangehörige und durch Staatsvertrag Gleichgestellte
brauchen keinen Nachweis nach Abs 9 Z 1 bis 3 (nur den Aufenthalt im Haushalt, Abs 10). -/
theorem gleichbehandelt_ohne_nachweise (p : Person) (stichtag : Datum) (h : p.herkunft ≠ .sonstige)
    (hi : p.herkunft ≠ .internationalerSchutz) (hv : p.herkunft ≠ .voruebergehenderSchutz)
    (h10 : p.haushaltAufenthaltNachgewiesen = true) : abs9 p stichtag = .gleichbehandelt := by
  unfold abs9
  split
  · exact absurd ‹_› h
  · exact absurd ‹_› hi
  · exact absurd ‹_› hv
  · simp [h10]

/-- Ohne die fünf Jahre Hauptwohnsitz hilft keine Ausnahme der Abs 12 bis 14. -/
theorem ausnahmen_nicht_fuer_hauptwohnsitz (p : Person) (stichtag : Datum) (h : p.herkunft = .sonstige)
    (h1 : z1 p stichtag = false) : abs9 p stichtag = .nicht := by
  unfold abs9
  rw [h]
  simp [nachZ1bis3, h1, Wertung.ofBool, Wertung.und]

/-! ## Beispiele -/

/-- Monate nur aus Einkünften. -/
def monate (n : Nat) : Zeiten := ⟨n, 0, 0, 0, 0⟩

/-- Muster: sonstige Person, Hauptwohnsitz seit 1. März 2018, alle Nachweise. -/
def muster : Person :=
  { herkunft := .sonstige, geburt := ⟨1985, 6, 15⟩, hauptwohnsitzSeit := some ⟨2018, 3, 1⟩,
    ersterHauptwohnsitz := ⟨2018, 3, 1⟩, laufenderBezug := true, letzteFuenfJahre := monate 54, gesamt := monate 90,
    deutschNachgewiesen := true, gutachtenUnzumutbar := false, pension := none, haushaltAufenthaltNachgewiesen := true,
    daueraufenthaltEU := false }

/-- Der Tag des Muster-Ansuchens. -/
def musterTag : Datum := ⟨2027, 1, 11⟩

example : pruefeAbs9 muster musterTag = some .erfuellt := by decide
/- Fünf Jahre: am Jahrestag noch nicht, am Tag danach schon. -/
example : abs9 { muster with hauptwohnsitzSeit := some ⟨2022, 1, 11⟩ } musterTag = .nicht := by decide
example : abs9 { muster with hauptwohnsitzSeit := some ⟨2022, 1, 10⟩ } musterTag = .erfuellt := by decide
example : abs9 { muster with hauptwohnsitzSeit := none } musterTag = .nicht := by decide
/- 54 Monate und über 240 Monate. -/
example : abs9 { muster with letzteFuenfJahre := monate 53 } musterTag = .nicht := by decide
example : abs9 { muster with letzteFuenfJahre := monate 10, gesamt := monate 240 } musterTag = .nicht := by decide
example : abs9 { muster with letzteFuenfJahre := monate 10, gesamt := monate 241 } musterTag = .erfuellt := by decide
/- Ohne laufenden Bezug, aber über 240 Monate: die Lesarten gehen verschieden aus. -/
example : abs9 { muster with laufenderBezug := false, gesamt := monate 241 } musterTag = .offen := by decide
example : abs9 { muster with laufenderBezug := false } musterTag = .nicht := by decide
/- Kinderbetreuungsgeld zählt, Notstandshilfe nicht, Pflege bei anderer Stufe ist offen. -/
example : abs9 { muster with letzteFuenfJahre := ⟨40, 14, 0, 0, 0⟩ } musterTag = .erfuellt := by decide
example : abs9 { muster with letzteFuenfJahre := ⟨40, 0, 14, 0, 0⟩ } musterTag = .erfuellt := by decide
example : abs9 { muster with letzteFuenfJahre := ⟨40, 0, 0, 0, 14⟩ } musterTag = .nicht := by decide
example : abs9 { muster with letzteFuenfJahre := ⟨40, 0, 0, 14, 0⟩ } musterTag = .offen := by decide
/- Befreiungen. -/
example : abs9 { muster with laufenderBezug := false, deutschNachgewiesen := false, gutachtenUnzumutbar := true }
    musterTag = .erfuellt := by decide
example : abs9 { muster with laufenderBezug := false, pension := some .geminderteArbeitsfaehigkeit } musterTag
    = .erfuellt := by decide
example : abs9 { muster with laufenderBezug := false, pension := some .alter } musterTag = .nicht := by decide
example : abs9 { muster with laufenderBezug := false, geburt := ⟨1958, 3, 1⟩ } musterTag = .erfuellt := by decide
example : abs9 { muster with laufenderBezug := false, geburt := ⟨1958, 3, 2⟩ } musterTag = .nicht := by decide
example : abs9 { muster with deutschNachgewiesen := false } musterTag = .nicht := by decide
example : abs9 { muster with deutschNachgewiesen := false, geburt := ⟨1958, 12, 31⟩, pension := some .tod }
    musterTag = .erfuellt := by decide
example : abs9 { muster with deutschNachgewiesen := false, geburt := ⟨1959, 1, 1⟩, pension := some .tod }
    musterTag = .nicht := by decide
example : abs9 { muster with haushaltAufenthaltNachgewiesen := false } musterTag = .offen := by decide
example : abs9 { muster with herkunft := .unionsbuerger, hauptwohnsitzSeit := none } musterTag = .gleichbehandelt := by
  decide
example : pruefeAbs9 muster ⟨2019, 12, 31⟩ = none := by decide
example : (pruefeAbs9 muster ⟨2020, 1, 1⟩).isSome = true := by decide

/-- C-94/20: Fehlt mit ‚Daueraufenthalt-EU‘ nur Deutsch, ist das Ergebnis `offen`, ohne den Titel `nicht`; auch die
Prüfung mit Datum und die der förderbaren Person sagen dasselbe. -/
theorem beispiel_daueraufenthalt_offen :
    pruefeAbs9 { muster with deutschNachgewiesen := false } musterTag = some .nicht ∧
    pruefeAbs9 { muster with deutschNachgewiesen := false, daueraufenthaltEU := true } musterTag = some .offen ∧
    abs9 { muster with deutschNachgewiesen := false, daueraufenthaltEU := true } musterTag = .offen := by decide

example : abs9 { muster with deutschNachgewiesen := false, laufenderBezug := false, daueraufenthaltEU := true } musterTag
    = .offen := by decide
example : abs9 { muster with hauptwohnsitzSeit := none, daueraufenthaltEU := true } musterTag = .nicht := by decide
example : abs9 { muster with daueraufenthaltEU := true } musterTag = .erfuellt := by decide
example : abs9 { muster with herkunft := .oesterreich, haushaltAufenthaltNachgewiesen := false } musterTag = .offen := by
  decide

/- Schutzstatus: wie sonstige erfüllt, sonst offen (nicht `nicht`). -/
example : abs9 { muster with herkunft := .internationalerSchutz, hauptwohnsitzSeit := none } musterTag = .offen := by
  decide
example : abs9 { muster with herkunft := .internationalerSchutz } musterTag = .erfuellt := by decide
example : abs9 { muster with herkunft := .voruebergehenderSchutz, deutschNachgewiesen := false } musterTag = .offen := by
  decide

/-- Muster zu § 2 Z 13. -/
def musterUebriges : Uebriges := ⟨true, ⟨1985, 6, 15⟩, 4000000, some 4000000⟩

example : foerderbar muster musterUebriges musterTag = some .ja := by decide
example : foerderbar { muster with deutschNachgewiesen := false, daueraufenthaltEU := true } musterUebriges musterTag
    = some .offen := by decide
example : foerderbar { muster with deutschNachgewiesen := false } musterUebriges musterTag = some .nein := by decide
example : foerderbar muster { musterUebriges with einkommenCent := 4000001 } musterTag = some .nein := by decide
example : foerderbar muster { musterUebriges with grenzeCent := none } musterTag = some .offen := by decide
example : foerderbar muster { musterUebriges with geburt := ⟨2009, 1, 11⟩ } musterTag = some .ja := by decide
example : foerderbar muster { musterUebriges with geburt := ⟨2009, 1, 12⟩ } musterTag = some .nein := by decide
example : foerderbar muster { musterUebriges with nurDauerndesWohnbeduerfnis := false } musterTag = some .nein := by
  decide
example : foerderbar muster musterUebriges ⟨2021, 9, 7⟩ = none := by decide
example : einkommensZeitpunkt .eigentumswohnung = .zusicherung ∧ einkommensZeitpunkt .eigenheimEigentum = .antragstellung
    ∧ einkommensZeitpunkt .reihenhausMietkauf = .vergabeOderBezug := by decide

/-- Muster-Haushalt: Antragstellerin, Partner, ein Kind mit Familienbeihilfe, ein Zivildiener. -/
def musterHaushalt : List Mitglied :=
  [⟨.antragsteller, 300, 0, false⟩, ⟨.lebensgefaehrte, 200, 0, false⟩, ⟨.andere, 50, 0, true⟩, ⟨.andere, 10, 40, false⟩]

example : haushaltseinkommen .errichtungOderSanierung musterHaushalt musterTag = some 500 := by decide
example : haushaltseinkommen .wohnbeihilfe musterHaushalt musterTag = some 510 := by decide

end AustrianLawLean.OoeWBFG.FoerderbarePerson

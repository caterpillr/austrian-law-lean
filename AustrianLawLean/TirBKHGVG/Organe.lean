import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Bezirkskrankenhäuser-Gemeindeverbände-Gesetz: Organe, Beschlüsse und Wahlen (§§ 3 bis 7, 10 BKH-GVG)

Fassung: § 3 (`LTI40050139`), § 4 (`LTI40050140`), § 5 (`LTI40050141`), § 6 (`LTI40050142`), § 7 (`LTI40050143`), § 10 (`LTI40050146`), § 12a (`LTI40050147`). Gesetzesnummer `20000095` (Tirol).

Quelle: RIS, Gesamtfassung des Bezirkskrankenhäuser-Gemeindeverbände-Gesetzes (Tirol, Gesetzesnummer 20000095), abgerufen am 1. Januar 2027, Geltung am 2. Januar 2027. Die Paragraphen stehen in der Fassung seit 29. Dezember 2023 (Geltungsbeginn im RIS).

Wörtlich (Auszüge aus der Fassung):

§ 3 Abs 6 Satz 1: „beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und der Gemeindeverbandsobmann oder ein Gemeindeverbandsobmann-Stellvertreter und insgesamt mehr als die Hälfte der Mitglieder anwesend sind.“

§ 3 Abs 7: „Zu einem gültigen Beschluss der Gemeindeverbandsversammlung ist die Mehrheit der Stimmen der anwesenden Mitglieder, für Beschlüsse nach Abs. 2 lit. f und g jedoch die Einstimmigkeit erforderlich.“

§ 3 Abs 4 Satz 2: „Eine Sitzung ist innerhalb von vier Wochen abzuhalten, wenn ein Drittel der Mitglieder dies verlangt.“

§ 4 Abs 1 lit b: „durchschnittlich mindestens 20 v.H. der nicht gedeckten jährlichen Auszahlungen“; lit d: „sechs bis zehn weiteren Mitgliedern“.

§ 5 Abs 4: „doppelt so viele Namen von wählbaren Personen“ und „mindestens einem Fünftel der Mitglieder der Gemeindeverbandsversammlung“.

§ 6 Abs 1: „zwei oder mehreren weiteren Mitgliedern“ und „sie darf ein Drittel der Mitglieder des Gemeindeverbandsausschusses nicht übersteigen“.

§ 7 Abs 5: „hat dieser die Mehrheit der abgegebenen Stimmen erhalten“.

§ 10 Abs 1: „aus drei bis fünf Mitgliedern bestehenden Überprüfungsausschuss“.

§ 12a Abs 5 Satz 2: „Eine Sitzung ist innerhalb von vier Wochen abzuhalten, wenn ein Zehntel der Mitglieder dies verlangt.“

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Gesetzestitel in Vwgh, Lvwg und Vfgh ergab keinen Rechtssatz (Abruf 1. Januar 2027). Ohne Rechtsprechung gibt es bei den Lesarten unten keine Auslegung durch ein Gericht.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Einstimmigkeit ist strenger als die einfache Mehrheit (`einstimmig_ist_mehrheit`):** Wer bei Übertragung der Anstaltsträgerschaft einstimmig beschließt, erfüllt auch die einfache Mehrheit der anwesenden Mitglieder. Das Gegenteil gilt nicht: Fünf Anwesende mit vier Ja-Stimmen genügen der Mehrheit, nicht der Einstimmigkeit (`beispiel_mehrheit_nicht_einstimmig`).
* **Die Wahl zählt andere Stimmen als der Beschluss (`wahl_zaehlt_anders`):** Der Beschluss stellt auf die anwesenden Mitglieder, die Wahl eines einzigen Vorschlags auf die gültig abgegebenen Stimmen (§ 7 Abs 5). Sechs Anwesende mit drei Ja-Stimmen erreichen bei der ersten Abstimmung keine Mehrheit, und dieselben drei Stimmen wählen bei vier gültigen Stimmen (Lesart: gültig
  abgegebene Stimmen).
* **Ein Gleichstand ist ein eigener Ausgang (`beschlussErgebnis`):** Gleich viele Ja- und Nein-Stimmen führen nicht zu „abgelehnt“, sondern zur Wiederholung nach § 13 lit a Z 7.

## Annahmen

* § 5 Abs 9 und 11: Die zwei Wochen zählen ab dem Wahltag, die vier Wochen ab der Zustellung des Aufhebungsbescheides, jeweils als
  Kalendertage. Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG, Art 5 EuFrÜb), ist offen, wo
  die Regeln auseinandergehen. Eine Handlung vor dem Ereignis ergibt `offen`.
* Unmögliche Zahlen (mehr Ja-Stimmen als Anwesende, mehr Anwesende als Mitglieder, Anteile über 1000 Promille) ergeben nie ein
  günstiges Ergebnis.

* Die Zahlen der Sitzung (Mitglieder, Anwesende, Ja-Stimmen, Stimmzettel, Unterschriften) sind Eingaben. Das Modell rechnet sie nicht aus Personen.
* Die Tatsachen (ordnungsgemäß eingeladen, Obmann anwesend, Ermächtigung nach § 12a Abs 3, Wählbarkeit zum Landtag) sind Pflichtfelder ohne Voreinstellung.
* Lesart zu § 3 Abs 7 Satz 1 und § 4 Abs 8: Die „Mehrheit der Stimmen der anwesenden Mitglieder“ ist mehr als die Hälfte der Anwesenden; Enthaltungen zählen nicht als Ja. Eine Mehrheit nur der abgegebenen Stimmen ist eine andere Lesart, die hier nicht gerechnet wird.
* Lesart zu § 3 Abs 7 Satz 2: „Einstimmigkeit“ heißt, dass alle anwesenden Mitglieder zustimmen. Ob Abwesende mitzählen, sagt der Text nicht; die strengere Lesart (alle Mitglieder) steht als `einstimmigAlle`.
* Lesart zu § 4 Abs 1 lit b und c: Der „Durchschnitt“ der drei Jahresanteile (im zweiten, dritten und vierten Finanzjahr vor dem Finanzjahr der Bestellung) ist das ungewichtete Mittel. Die Anteile gibt man als Promille-Ganzzahl ein; wie genau sie gerundet wurden, prüft das Modell nicht.
* § 7 Abs 5 „abgegebene Stimmen“ rechnet das Modell als gültig abgegebene Stimmen.
* Ob die Unterschriften der Vorgeschlagenen beim Fünftel der Mitglieder (§ 5 Abs 4) mitzählen, sagt der Text nicht; das Modell
  nimmt die Zahl der Unterschriften als Eingabe.

## Geltungsbeginn

Die Funktionen beschreiben die Fassung seit 29. Dezember 2023. Für Vorgänge vor diesem Tag gibt es hier keine Aussage; die frühere Fassung der §§ 3 bis 7, 10 und 12a ist nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 20000095/p3/abs1: Vertretung eines verhinderten Bürgermeisters; Zusammensetzung, keine Rechnung.
* @nicht-modelliert 20000095/p3/abs2: Zuständigkeitskatalog der Versammlung; gerechnet wird nur die Einstimmigkeit nach Satz 2 (Abs 7).
* @nicht-modelliert 20000095/p3/abs3: konstituierende Sitzung. Offen, ob ein vertretender Bürgermeister für „mehr als die Hälfte von ihnen anwesend“ zählt.
* @nicht-modelliert 20000095/p3/abs4/satz1: Mindestzahl von zwei Sitzungen im Jahr; keine Rechtsfolge gerechnet.
* @nicht-modelliert 20000095/p3/abs5: Videokonferenz; Verfahren.
* @nicht-modelliert 20000095/p3/abs8: Umlaufweg; Fristen für die Stimmabgabe nicht gerechnet.
* Stimmengleichheit (§ 13 lit a Z 7, Verweis auf § 45 TGO 2001): `beschlussErgebnis` nennt den Gleichstand; die Wiederholung und der Stichentscheid des Vorsitzenden sind nicht gerechnet. Für Wahlen gilt § 7 Abs 5 statt dessen.
* Übrige Verweise des § 13 (lit a Z 1 bis 6 und 8 bis 13, lit b und c) sind nicht geprüft; die Tiroler Gemeindeordnung 2001 ist nicht gelesen.
* @nicht-modelliert 20000095/p4/abs1/satz1: Aufzählung des Ausschusses; die Glieder lit a bis d stehen einzeln darunter.
* @nicht-modelliert 20000095/p4/abs1/lita: Obmann und Stellvertreter, Zusammensetzung von Amts wegen.
* @nicht-modelliert 20000095/p4/abs1/s1: Nachwahl nach dem Ausscheiden eines Mitglieds.
* @nicht-modelliert 20000095/p4/abs2: beratende Stimmen (ärztlicher Leiter, Verwaltungsleiter, Betriebsrat); Zusammensetzung.
* @nicht-modelliert 20000095/p4/abs3: Zuständigkeit des Ausschusses; Katalog.
* @nicht-modelliert 20000095/p4/abs4: erste Sitzung nach der Konstituierung; Verfahren.
* @nicht-modelliert 20000095/p4/abs5/satz1: vierteljährliche Sitzung; keine Rechnung.
* @nicht-modelliert 20000095/p4/abs6: Videokonferenz; verweist auf § 3 Abs 5.
* @nicht-modelliert 20000095/p4/abs9: Umlaufweg; verweist auf § 3 Abs 8.
* @nicht-modelliert 20000095/p5/abs1: Entsendung des Gemeinderates; Beschluss in einer Gemeinde, keine Rechnung.
* @nicht-modelliert 20000095/p5/abs2: Wahl der weiteren Ausschussmitglieder; Verfahren.
* @nicht-modelliert 20000095/p5/abs3: Ersatzmitglieder; Zahl folgt aus Abs 1 und 2.
* @nicht-modelliert 20000095/p5/abs5: Bezeichnung und Verbesserung der Wahlvorschläge; Verfahren.
* @nicht-modelliert 20000095/p5/abs6: Personen auf mehreren Wahlvorschlägen; Verfahren.
* @nicht-modelliert 20000095/p5/abs7: Stimmzettel; Verfahren.
* @nicht-modelliert 20000095/p5/abs8: Zuteilung nach § 67 der Tiroler Gemeindewahlordnung 1994; Verweis auf ein anderes Gesetz, nicht gerechnet.
* @nicht-modelliert 20000095/p5/abs10: Aufhebung der Wahl durch die Landesregierung; Rechtsfolge am Verfahren.
* @nicht-modelliert 20000095/p5/abs11/satz1: Richtigstellung des Wahlergebnisses durch den Vorsitzenden; Verfahren.
* @nicht-modelliert 20000095/p6/abs1/satz2: beratende Stimmen nach § 4 Abs 2, verweist nur.
* @nicht-modelliert 20000095/p6/abs2: Wahl der weiteren Vorstandsmitglieder; Verfahren.
* @nicht-modelliert 20000095/p6/abs3: Zuständigkeit des Vorstandes; Katalog.
* @nicht-modelliert 20000095/p6/abs4: Einberufung; Verfahren.
* @nicht-modelliert 20000095/p6/abs5: Videokonferenz; verweist auf § 3 Abs 5.
* @nicht-modelliert 20000095/p6/abs8: Umlaufweg; verweist auf § 3 Abs 8.
* @nicht-modelliert 20000095/p7/abs1/satz1: Wahl in getrennten Wahlgängen; Verfahren.
* @nicht-modelliert 20000095/p7/abs3: Prüfung und Verbesserung des Wahlvorschlags; Verfahren.
* @nicht-modelliert 20000095/p7/abs4: Stimmzettel; Verfahren.
* @nicht-modelliert 20000095/p7/abs5/satz1: Ermittlung der Stimmen; Verfahren.
* @nicht-modelliert 20000095/p7/abs6: mehrere Wahlvorschläge; Verfahren und Wahlgänge.
* @nicht-modelliert 20000095/p7/abs7: Vertretung des Obmannes; Zusammensetzung.
* @nicht-modelliert 20000095/p7/abs8: Aufgaben des Obmannes, lit f Dienstverhältnisse bis sechs Monate; Dauer in Monaten nicht gerechnet.
* @nicht-modelliert 20000095/p7/abs9: Unterfertigung von Urkunden; Zeichnungsbefugnis.
* @nicht-modelliert 20000095/p7/abs10: Entscheidung des Obmannes in dringenden Fällen; Zuständigkeit.
* @nicht-modelliert 20000095/p7/abs11: Verantwortung des Obmannes; keine Rechnung.
* @nicht-modelliert 20000095/p10/abs1/satz2: Wählbarkeit (Ratsmitglieder, ohne Ausschussmitglieder); keine Rechnung.
* @nicht-modelliert 20000095/p10/abs1/satz3: Ersatzmitglieder; Verfahren.
* @nicht-modelliert 20000095/p10/abs1/satz4: Wahl des Obmannes und seines Stellvertreters aus der Mitte; Verfahren.
* @nicht-modelliert 20000095/p10/abs2: Prüfung zweimal jährlich; Pflicht ohne Rechtsfolge gerechnet.
* @nicht-modelliert 20000095/p10/abs3: Sachverständige; Ermessen.
* @nicht-modelliert 20000095/p12a/abs1: Vertrag über die Übertragung; Voraussetzung ohne Rechnung.
* @nicht-modelliert 20000095/p12a/abs2: Ausnahme von § 4 Abs 2 erster Satz (beratende Personen entfallen); nicht gerechnet.
* @nicht-modelliert 20000095/p12a/abs3: Ermächtigung des Ausschusses durch die Versammlung; ihre Wirkung geht als Eingabe (`ermaechtigt`) ein.
* @nicht-modelliert 20000095/p12a/abs4: Unterlagen an die Gemeinden; Verfahren.
* @nicht-modelliert 20000095/p12a/abs5/satz1: „nach Bedarf einzuberufen“; keine Rechnung.
* @nicht-modelliert 20000095/p12a/abs6: Ausschuss während der Ermächtigung: Einberufung zweimal im Jahr und Zehntel; mit `verlangenVierWochen` rechenbar, nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 6, 7, 10, 12a BKH-GVG (Beschlüsse, Ausschuss, Wahlvorschläge, Anfechtung, Obmann, Überprüfung) | `beispiel_mehrheit_nicht_einstimmig`, `wahl_zaehlt_anders`, `einstimmig_ist_mehrheit`, `tirBkh_wahlfristen`

set_option autoImplicit false

namespace AustrianLawLean.TirBKHGVG.Organe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen

/-- Eingaben einer Sitzung: Zahlen und Tatsachen, ohne Voreinstellung. -/
structure Sitzung where
  /-- Zahl der Mitglieder des Gremiums. -/
  mitglieder : Nat
  /-- Zahl der anwesenden Mitglieder. -/
  anwesend : Nat
  /-- Alle Mitglieder sind ordnungsgemäß eingeladen (Tatsache); bei § 4 Abs 7 und § 6 Abs 6 auch die beratenden Personen nach § 4 Abs 2 (Tatsache). -/
  alleEingeladen : Bool
  /-- Der Obmann oder ein Obmann-Stellvertreter ist anwesend (Tatsache; § 3 Abs 6). -/
  obmannOderStellvertreterAnwesend : Bool
  /-- Der Vertreter des Obmannes nach § 7 Abs 7 (das älteste weitere Vorstandsmitglied) ist anwesend (Tatsache; für § 4 Abs 7 und § 6 Abs 6). -/
  vertreterNachSiebenAnwesend : Bool
  deriving Repr

/-- Beschlussfähigkeit der Versammlung (§ 3 Abs 6 Satz 1), außer der konstituierenden Sitzung (§ 3 Abs 3, dort gibt es noch keinen
    Obmann; nicht gerechnet): alle eingeladen, der Obmann oder ein Stellvertreter und mehr als die Hälfte der Mitglieder anwesend.
    @key 20000095/p3/abs6 -/
def beschlussfaehig (s : Sitzung) : Bool :=
  s.alleEingeladen && s.obmannOderStellvertreterAnwesend && decide (s.mitglieder < 2 * s.anwesend) &&
    decide (s.anwesend ≤ s.mitglieder)

/-- Beschlussfähigkeit des Ausschusses und des Vorstandes (§ 4 Abs 7, § 6 Abs 6): wie § 3 Abs 6, aber der Obmann oder sein Vertreter nach § 7 Abs 7 genügt.
    @key 20000095/p4/abs7
    @key 20000095/p6/abs6 -/
def beschlussfaehigAusschuss (s : Sitzung) : Bool :=
  s.alleEingeladen && (s.obmannOderStellvertreterAnwesend || s.vertreterNachSiebenAnwesend) && decide (s.mitglieder < 2 * s.anwesend) &&
    decide (s.anwesend ≤ s.mitglieder)

/-- Mehrheit der anwesenden Mitglieder (§ 3 Abs 7 Satz 1, § 4 Abs 8, § 6 Abs 7). Lesart: mehr als die Hälfte der Anwesenden stimmt mit Ja; Enthaltungen zählen nicht als Ja. Ob ein Gleichstand vorliegt, zeigt `beschlussErgebnis`.
    @key 20000095/p3/abs7
    @key 20000095/p4/abs8
    @key 20000095/p6/abs7 -/
def mehrheitAnwesende (ja anwesend : Nat) : Bool := decide (anwesend < 2 * ja) && decide (ja ≤ anwesend)

/-- Ergebnis eines Beschlusses im ersten Wahlgang. `gleichstand`: gleich viele Ja und Nein; nach § 13 lit a Z 7 folgen eine Wiederholung und der Stichentscheid des Vorsitzenden, die nicht gerechnet sind.
    Die Mehrheit der Anwesenden (§ 3 Abs 7) gilt dabei unverändert (`mehrheitAnwesende`). -/
inductive BeschlussAusgang where
  | angenommen
  | abgelehnt
  | gleichstand
  /-- Die Zahlen sind nicht möglich (mehr Stimmen als Anwesende). -/
  | offen
  deriving DecidableEq, Repr

/-- Beschlussergebnis aus Ja-Stimmen, Nein-Stimmen und Anwesenden, nur für Beschlüsse mit einfacher Mehrheit; die Beschlüsse nach
    § 3 Abs 2 lit f und g brauchen Einstimmigkeit (`einstimmigAnwesende`). Gleichstand nur, wenn Ja und Nein gleich sind und die Mehrheit der Anwesenden nicht erreicht ist. -/
def beschlussErgebnis (ja nein anwesend : Nat) : BeschlussAusgang :=
  if decide (anwesend < ja + nein) then .offen
  else if decide (anwesend < 2 * ja) then .angenommen
  else if decide (ja = nein) then .gleichstand
  else .abgelehnt

/-- Einstimmigkeit für die Beschlüsse nach § 3 Abs 2 lit f und g (§ 3 Abs 7 Satz 2). Lesart: alle anwesenden Mitglieder stimmen zu.
    @key 20000095/p3/abs7 -/
def einstimmigAnwesende (ja anwesend : Nat) : Bool :=
  decide (0 < anwesend) && decide (ja = anwesend)

/-- Strengere Lesart der Einstimmigkeit: alle Mitglieder stimmen zu, auch die Abwesenden. Der Text entscheidet das nicht. -/
def einstimmigAlle (ja mitglieder : Nat) : Bool :=
  decide (0 < mitglieder) && decide (ja = mitglieder)

/-- Sechs bis zehn weitere Mitglieder des Ausschusses (§ 4 Abs 1 lit d).
    @key 20000095/p4/abs1/litd -/
def weitereAusschussmitglieder (n : Nat) : Bool := decide (6 ≤ n) && decide (n ≤ 10)

/-- Durchschnittlich mindestens 20 Prozent der nicht gedeckten Auszahlungen im zweiten, dritten und vierten Finanzjahr vor dem Finanzjahr der Bestellung (§ 4 Abs 1 lit b und c). Eingaben p2, p3, p4 sind die Anteile in Promille; Lesart: ungewichteter Durchschnitt.
    @key 20000095/p4/abs1/litb
    @key 20000095/p4/abs1/litc -/
def zwanzigProzent (p2 p3 p4 : Nat) : Bool :=
  decide (600 ≤ p2 + p3 + p4) && decide (p2 ≤ 1000 ∧ p3 ≤ 1000 ∧ p4 ≤ 1000)

/-- Bürgermeister im Ausschuss (§ 4 Abs 1 lit b): eine Gemeinde, in der die Krankenanstalt oder eine Abteilung oder ein
    Ambulatorium der Krankenanstalt gelegen ist (`inAnstaltsgemeinde`), oder eine Gemeinde mit 20 Prozent.
    @key 20000095/p4/abs1/litb -/
def buergermeisterImAusschuss (inAnstaltsgemeinde tragt20 : Bool) : Bool :=
  inAnstaltsgemeinde || tragt20

/-- Ein Drittel der Mitglieder verlangt eine Sitzung (§ 3 Abs 4 Satz 2; für den Ausschuss § 4 Abs 5 Satz 2). Die Frist von vier Wochen ist nicht gerechnet.
    @key 20000095/p3/abs4/satz2
    @key 20000095/p4/abs5/satz2 -/
def drittelVerlangt (k n : Nat) : Bool := decide (n ≤ 3 * k) && decide (k ≤ n)

/-- Verlangen einer Sitzung während einer Ermächtigung nach § 12a Abs 3: ein Zehntel (§ 12a Abs 5 Satz 2); sonst ein Drittel. `ermaechtigt` ist Tatsache.
    @key 20000095/p12a/abs5/satz2 -/
def verlangenVierWochen (ermaechtigt : Bool) (k n : Nat) : Bool :=
  if ermaechtigt then decide (n ≤ 10 * k) && decide (k ≤ n) else drittelVerlangt k n

/-- Wahlvorschlag für den Ausschuss (§ 5 Abs 4): Zahl der Namen wählbarer Personen (Wählbarkeit selbst ist nicht geprüft); mindestens doppelt so viele Namen wie zu wählende Mitglieder k; überzählige Namen streicht der Vorsitzende (§ 5 Abs 5 Satz 4). Unterschriften: alle vorgeschlagenen Personen und mindestens ein Fünftel der n Mitglieder, also 5 s ≥ n.
    @key 20000095/p5/abs4 -/
def wahlvorschlagAnforderung (k namen s n : Nat) (allePersonenUnterschrieben : Bool) : Bool :=
  decide (2 * k ≤ namen) && decide (n ≤ 5 * s) && decide (s ≤ n) && allePersonenUnterschrieben

/-- Vorschlag für den Obmann oder Stellvertreter (§ 7 Abs 1 Satz 2, Abs 2): wählbar zum Landtag (Tatsache) und von mindestens einem Fünftel der Mitglieder unterfertigt (5 s ≥ n).
    @key 20000095/p7/abs1/satz2
    @key 20000095/p7/abs2/satz1 -/
def obmannVorschlagAnforderung (wahlbarZumLandtag : Bool) (s n : Nat) : Bool :=
  wahlbarZumLandtag && decide (n ≤ 5 * s) && decide (s ≤ n)

/-- Ausgang einer Wahl nach § 7 Abs 5. -/
inductive WahlAusgang where
  /-- Die vorgeschlagene Person ist gewählt. -/
  | gewaehlt
  /-- Die Wahl ist zu wiederholen. -/
  | wiederholen
  /-- Die Zahlen sind nicht möglich (mehr Ja-Stimmen als gültige Stimmen) oder es gibt keine gültige Stimme. -/
  | offen
  deriving DecidableEq, Repr

/-- Einziger Wahlvorschlag (§ 7 Abs 5): gewählt, wenn die Stimmen mehr als die Hälfte der gültig abgegebenen sind (Lesart „abgegebene Stimmen“). Sonst Wiederholung; bei der Wiederholung gilt die Person als gewählt (Satz 4). Satz 3 „neue Wahlvorschläge“ statt Wiederholung ist nicht gerechnet: `wiederholen` gilt nur ohne neue Vorschläge. `gueltig` sind die gültig abgegebenen Stimmen (Lesart).
    @key 20000095/p7/abs5/satz2
    @key 20000095/p7/abs5/satz3
    @key 20000095/p7/abs5/satz4 -/
def einzelvorschlag (ja gueltig : Nat) (wiederholt : Bool) : WahlAusgang :=
  if decide (gueltig < ja) || decide (gueltig = 0) then .offen
  else if decide (gueltig < 2 * ja) then .gewaehlt
  else if wiederholt then .gewaehlt
  else .wiederholen

/-- Weitere Vorstandsmitglieder (§ 6 Abs 1): zwei oder mehr, und nicht mehr als ein Drittel der n Ausschussmitglieder (3 m ≤ n).
    @key 20000095/p6/abs1/satz1 -/
def vorstandWeitere (m n : Nat) : Bool := decide (2 ≤ m) && decide (3 * m ≤ n)

/-- Überprüfungsausschuss aus drei bis fünf Mitgliedern (§ 10 Abs 1 Satz 1).
    @key 20000095/p10/abs1/satz1 -/
def ueberpruefungsausschuss (n : Nat) : Bool := decide (3 ≤ n) && decide (n ≤ 5)

/-- Beginn der Fassung (RIS: 29. Dezember 2023) für §§ 3 bis 7, 10 und 12a. -/
def fassungBeginn : Datum := ⟨2023, 12, 29⟩

/-- Beschlussfähigkeit zu einem Stichtag: vor der Fassung `offen` (`none`), sonst wie `beschlussfaehig`. -/
def beschlussfaehigAm (stichtag : Datum) (s : Sitzung) : Option Bool :=
  if Datum.le fassungBeginn stichtag then some (beschlussfaehig s) else none

example : beschlussfaehigAm ⟨2023, 12, 28⟩ { mitglieder := 6, anwesend := 4, alleEingeladen := true, obmannOderStellvertreterAnwesend := true, vertreterNachSiebenAnwesend := false } = none := by decide
example : beschlussfaehigAm ⟨2023, 12, 29⟩ { mitglieder := 6, anwesend := 4, alleEingeladen := true, obmannOderStellvertreterAnwesend := true, vertreterNachSiebenAnwesend := false } = some true := by decide

/-! ## Anfechtung und Neuwahl (§ 5 Abs 9 und 11) -/

/-- Ist die Anfechtung der Wahl der Ausschussmitglieder nach § 4 Abs 1 lit d am Tag `antrag` noch rechtzeitig? Zwei Wochen nach der
    Wahl (`wahl`), schriftlich bei der Landesregierung. Vor der Wahl und vor der Fassung `offen`.
    @key 20000095/p5/abs9 -/
def tirBkh_anfechtungRechtzeitig (wahl antrag : Datum) : Wertung :=
  if Datum.lt wahl fassungBeginn || Datum.lt antrag wahl then .offen
  else Fristende.rechtzeitigAvgOderArt5 (Datum.plusTage wahl 14) antrag

/-- Ist die Neuwahl nach der Aufhebung (§ 5 Abs 11 Satz 2) am Tag `neuwahl` noch in der Frist? Vier Wochen nach der Zustellung
    des Bescheides (`zustellung`).
    @key 20000095/p5/abs11/satz2 -/
def tirBkh_neuwahlRechtzeitig (zustellung neuwahl : Datum) : Wertung :=
  if Datum.lt zustellung fassungBeginn || Datum.lt neuwahl zustellung then .offen
  else Fristende.rechtzeitigAvgOderArt5 (Datum.plusTage zustellung 28) neuwahl

/-- Wahl am 1. März 2027: Anfechtung am 15. März rechtzeitig, am 16. März nicht mehr; Zustellung am 1. März: Neuwahl bis
    29. März, am 31. März (der 29. ist Ostermontag) nicht mehr. Eine Handlung vor dem Ereignis ist offen. -/
theorem tirBkh_wahlfristen :
    tirBkh_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ tirBkh_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    tirBkh_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    tirBkh_neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ tirBkh_neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- Unmögliche Zahlen ergeben kein günstiges Ergebnis: mehr Stimmen als Anwesende, mehr Ja als gültige Stimmen, Anteile über
    1000 Promille, mehr Unterschriften als Mitglieder. -/
theorem tirBkh_unmoegliche_zahlen :
    mehrheitAnwesende 7 6 = false ∧ beschlussErgebnis 4 3 6 = .offen ∧ einzelvorschlag 11 10 false = .offen ∧
    einzelvorschlag 0 0 true = .offen ∧ zwanzigProzent 1001 0 0 = false ∧ drittelVerlangt 8 7 = false ∧
    wahlvorschlagAnforderung 3 6 12 11 true = false := by decide

/-! ## Beispiele und Sätze -/

/-- Beispiel: sechs Mitglieder, drei anwesend: nicht beschlussfähig; vier anwesend: beschlussfähig; ohne Einladung aller nicht. -/
example : beschlussfaehig { mitglieder := 6, anwesend := 3, alleEingeladen := true, obmannOderStellvertreterAnwesend := true, vertreterNachSiebenAnwesend := false } = false := by decide

/-- Beispiel: der Vertreter nach § 7 Abs 7 genügt im Ausschuss, nicht in der Versammlung. -/
example : beschlussfaehigAusschuss { mitglieder := 6, anwesend := 4, alleEingeladen := true, obmannOderStellvertreterAnwesend := false, vertreterNachSiebenAnwesend := true } = true := by decide
example : beschlussfaehig { mitglieder := 6, anwesend := 4, alleEingeladen := true, obmannOderStellvertreterAnwesend := false, vertreterNachSiebenAnwesend := true } = false := by decide
example : beschlussfaehig { mitglieder := 6, anwesend := 4, alleEingeladen := true, obmannOderStellvertreterAnwesend := true, vertreterNachSiebenAnwesend := false } = true := by decide
example : beschlussfaehig { mitglieder := 6, anwesend := 4, alleEingeladen := false, obmannOderStellvertreterAnwesend := true, vertreterNachSiebenAnwesend := false } = false := by decide

/-- Sind nicht mehr als die Hälfte der Mitglieder anwesend, ist die Sitzung nicht beschlussfähig. -/
theorem beschlussfaehig_ohne_mehrheit_der_mitglieder (s : Sitzung) (h : 2 * s.anwesend ≤ s.mitglieder) :
    beschlussfaehig s = false := by
  unfold beschlussfaehig
  have h2 : decide (s.mitglieder < 2 * s.anwesend) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [h2]

/-- Beispiel: fünf Anwesende, drei Ja-Stimmen genügen; zwei nicht. Zwei Ja-Stimmen unter vier Anwesenden sind genau die Hälfte und reichen nicht. -/
example : mehrheitAnwesende 3 5 = true := by decide
example : mehrheitAnwesende 2 5 = false := by decide
example : mehrheitAnwesende 2 4 = false := by decide

/-- Beispiel: vier von vier Anwesenden stimmen einstimmig, auch wenn zwei Mitglieder fehlen (Lesart). -/
example : einstimmigAlle 4 5 = false ∧ einstimmigAnwesende 4 4 = true := by decide

/-- Beispiel: fünf von sechs anwesend, vier Ja: Mehrheit ja, Einstimmigkeit nein. -/
theorem beispiel_mehrheit_nicht_einstimmig : mehrheitAnwesende 4 5 = true ∧ einstimmigAnwesende 4 5 = false := by
  decide

/-- Einstimmigkeit erfüllt die einfache Mehrheit der Anwesenden. -/
theorem einstimmig_ist_mehrheit (ja anwesend : Nat) (h : einstimmigAnwesende ja anwesend = true) :
    mehrheitAnwesende ja anwesend = true := by
  unfold einstimmigAnwesende at h
  unfold mehrheitAnwesende
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h3, h4⟩ := h
  exact ⟨by omega, by omega⟩

/-- Wer alle Mitglieder gewinnt, gewinnt auch die Einstimmigkeit der Anwesenden (unter ja ≤ anwesend ≤ mitglieder). -/
theorem einstimmig_alle_impliziert (ja anwesend mitglieder : Nat) (h1 : ja ≤ anwesend)
    (h2 : anwesend ≤ mitglieder) (h : einstimmigAlle ja mitglieder = true) :
    einstimmigAnwesende ja anwesend = true := by
  unfold einstimmigAlle at h
  unfold einstimmigAnwesende
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h3, h4⟩ := h
  exact ⟨by omega, by omega⟩

/-- Die Wahl zählt die abgegebenen Stimmen, der Beschluss die Anwesenden: sechs Anwesende mit drei Ja beschließen nicht; drei Ja unter vier gültigen Stimmen wählen. -/
theorem wahl_zaehlt_anders :
    mehrheitAnwesende 3 6 = false ∧ einzelvorschlag 3 4 false = .gewaehlt := by
  decide

/-- Ein Gleichstand ist kein „abgelehnt“; mit sechs Anwesenden: drei Ja, drei Nein ist Gleichstand, drei Ja und eine Nein-Stimme ist abgelehnt. -/
example : beschlussErgebnis 3 3 6 = .gleichstand ∧ beschlussErgebnis 3 1 6 = .abgelehnt ∧ beschlussErgebnis 4 0 6 = .angenommen := by
  decide

/-- Genau die Hälfte reicht nicht: zwei Ja unter vier gültigen Stimmen führen zur Wiederholung. Mit ungültigen Stimmzetteln zählt die Lesart nur die gültigen: sechs Ja unter zehn gültigen wählen, unter zwölf abgegebenen (zwei ungültig) wären es nur die Hälfte. -/
example : einzelvorschlag 2 4 false = .wiederholen := by decide
example : einzelvorschlag 6 12 false = .wiederholen ∧ einzelvorschlag 6 10 false = .gewaehlt := by decide
example : einzelvorschlag 2 4 true = .gewaehlt := by decide
example : einzelvorschlag 6 10 false = .gewaehlt ∧ einzelvorschlag 5 10 false = .wiederholen := by decide

/-- Ein Drittel reicht auch während der Ermächtigung; das Zehntel ist die leichtere Schwelle. -/
theorem drittel_impliziert_zehntel (k n : Nat) (h : drittelVerlangt k n = true) :
    verlangenVierWochen true k n = true := by
  unfold drittelVerlangt at h
  unfold verlangenVierWochen
  simp only [ite_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

example : verlangenVierWochen false 2 7 = false ∧ verlangenVierWochen false 3 7 = true := by decide
example : verlangenVierWochen true 1 10 = true ∧ verlangenVierWochen true 1 11 = false := by decide

/-- Zwanzig Prozent: Durchschnitt 20 Prozent genügt; 199 Promille im Schnitt nicht. -/
example : zwanzigProzent 200 200 200 = true ∧ zwanzigProzent 200 200 199 = false := by decide
example : buergermeisterImAusschuss false (zwanzigProzent 200 200 200) = true := by decide
example : buergermeisterImAusschuss false (zwanzigProzent 200 200 199) = false := by decide

/-- Wahlvorschlag: bei elf Mitgliedern reichen zwei Unterschriften nicht, drei schon. -/
example : wahlvorschlagAnforderung 3 6 2 10 true = true ∧ wahlvorschlagAnforderung 3 6 2 11 true = false := by decide
example : wahlvorschlagAnforderung 3 6 3 11 true = true ∧ wahlvorschlagAnforderung 3 5 2 10 true = false := by decide
example : wahlvorschlagAnforderung 3 7 2 10 true = true := by decide

example : obmannVorschlagAnforderung true 1 5 = true ∧ obmannVorschlagAnforderung true 1 6 = false := by decide
example : obmannVorschlagAnforderung false 3 5 = false := by decide

/-- Weitere Vorstandsmitglieder: bei acht Ausschussmitgliedern höchstens zwei, bei neun drei. -/
example : vorstandWeitere 2 8 = true ∧ vorstandWeitere 3 8 = false := by decide
example : vorstandWeitere 3 9 = true ∧ vorstandWeitere 1 9 = false := by decide

example : ueberpruefungsausschuss 2 = false ∧ ueberpruefungsausschuss 3 = true ∧ ueberpruefungsausschuss 5 = true ∧ ueberpruefungsausschuss 6 = false := by decide

example : weitereAusschussmitglieder 5 = false ∧ weitereAusschussmitglieder 6 = true ∧ weitereAusschussmitglieder 10 = true ∧ weitereAusschussmitglieder 11 = false := by decide

/-! ## Grenzfälle -/

example : beschlussfaehig ⟨6, 6, true, true, false⟩ = true ∧ beschlussfaehigAusschuss ⟨6, 6, true, true, false⟩ = true ∧
    beschlussfaehigAusschuss ⟨6, 4, true, false, true⟩ = true ∧ beschlussfaehigAusschuss ⟨6, 4, false, true, true⟩ = false ∧
    beschlussfaehigAusschuss ⟨6, 4, true, false, false⟩ = false ∧ beschlussfaehigAusschuss ⟨6, 3, true, true, false⟩ = false ∧
    beschlussfaehigAusschuss ⟨6, 7, true, true, false⟩ = false := by decide

example : zwanzigProzent 1000 1000 1000 = true ∧ zwanzigProzent 0 1001 0 = false ∧ zwanzigProzent 0 0 1001 = false ∧
    zwanzigProzent 1001 0 0 = false ∧ drittelVerlangt 1 3 = true ∧ drittelVerlangt 3 3 = true ∧
    wahlvorschlagAnforderung 1 2 3 3 true = true ∧ obmannVorschlagAnforderung true 3 3 = true ∧
    obmannVorschlagAnforderung true 2 10 = true ∧ einzelvorschlag 5 5 false = .gewaehlt := by decide

example : tirBkh_anfechtungRechtzeitig ⟨2023, 12, 29⟩ ⟨2023, 12, 29⟩ = .ja ∧
    tirBkh_anfechtungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧
    tirBkh_neuwahlRechtzeitig ⟨2023, 12, 29⟩ ⟨2023, 12, 29⟩ = .ja ∧
    tirBkh_neuwahlRechtzeitig ⟨2023, 12, 28⟩ ⟨2024, 1, 5⟩ = .offen ∧
    tirBkh_neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    tirBkh_neuwahlRechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 5, 4⟩ = .ja ∧
    tirBkh_neuwahlRechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 5, 5⟩ = .nein := by decide +kernel

end AustrianLawLean.TirBKHGVG.Organe

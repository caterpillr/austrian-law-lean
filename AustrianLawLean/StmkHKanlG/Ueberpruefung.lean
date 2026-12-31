import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StmkHKanlG.Begriffe

/-!
# Steiermärkisches Heizungs- und Klimaanlagengesetz 2021 (StHKanlG 2021): Überprüfung und Inspektion

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Heizungs- und Klimaanlagengesetz 2021 – StHKanlG 2021
(Gesetzesnummer 20001304), in Kraft am 31. Dezember 2026. Abgerufen am 30. und 31. Dezember 2026. Fassung: § 1 (`LST40028416`),
§ 19 (`LST40028419`), § 31 (`LST40028423`), § 20 (`LST40023403`), § 21 (`LST40023404`), § 23 (`LST40023406`), § 24 (`LST40028420`), § 24a (`LST40028431`). Die Fassung seit 8. Oktober 2021
(LGBl. Nr. 92/2021, § 39a Abs 3) hat § 1 Abs 2 und 3 und § 24 geändert; deshalb beginnt die Modellierung an diesem Tag.

## Geltungsbeginn

`erstpruefung` und `wiederkehrend` geben für Tage vor dem 8. Oktober 2021 `vorGeltungsbeginn`, `inspektionspflicht`, `klimaInspektionspflicht`,
`zweijaehrigeKontrolle`, `erstpruefungRechtzeitig` und `nachkontrolleRechtzeitig` geben `.offen`. Die übrigen Funktionen haben keinen
Tag als Eingabe; sie gelten nur für die geltende Fassung. Für frühere Tage ist die Fassung nicht gelesen; das ist eine Modellgrenze, kein Befund.
Die Fristen der §§ 20 und 23 gelten in der Fassung, die seit 2019 unverändert ist; die Fassung von 2016 bis 2019 ist
nicht verglichen.

## Lesarten

* **Fristen nach § 20 Abs 1 und § 23 Abs 2: vier Wochen, Ende an freien Tagen offen.** Die Frist ist 28 Tage ab dem Tag der
  Erstinbetriebnahme bzw. ab dem Ende der Behebungsfrist. Ob das Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten
  Werktag rückt, sagt der Text nicht; bis dorthin ist die Antwort `offen`. Die Frist des § 23 Abs 2 trifft die prüfberechtigte
  Person, nicht die verfügungsberechtigte.
* **§ 21 Abs 1 Z 2 gegen § 12 Abs 1 Z 3 der Verordnung.** Für Anlagen ab 50 MW Brennstoffwärme verlangt das Gesetz „die in der
  Verordnung nach § 3 Abs. 1 Z 5 vorgesehene einfache Überprüfung“; die Verordnung sieht dort die umfassende jährliche Überprüfung vor. Das
  Modell gibt für diesen Bereich `widerspruch` und entscheidet nicht.
* **§ 21 Abs 3 nur bei Nachweis, nicht bei 250 Stunden.** Der Text verlangt „nachweislich weniger als 250 h/a“: ohne nachgewiesene Stunden steht
  die Tatfrage offen; eine nachgewiesene Zahl von 250 oder mehr gibt für diesen Absatz „nein“. Bis 250 Stunden nimmt die Verordnung
  (§ 10 Abs 3 Z 1) die Anlage ganz aus der Überprüfung aus; das kommt über `verordnungAusnahme` in die Art (`ausgenommenVO`).
  Dieselbe Ziffer verlangt, dass die verfügungsberechtigte Person das Vorliegen der Voraussetzung alle zwei Jahre kontrolliert und
  dokumentiert, also auch bei genau 250 Stunden. Diese Pflicht ist nicht modelliert; `zweijaehrigeKontrolle` beantwortet nur
  § 21 Abs 3 des Gesetzes.
* **§ 23 Abs 5: Bescheid oder Mitteilung.** Die Behörde trägt die Behebung mit Bescheid auf oder verständigt die zuständigen Stellen.
  Die Stilllegung folgt nach dem Wortlaut auf den fruchtlosen Ablauf der Frist; das Modell setzt dafür die Frist eines Bescheids
  voraus (Lesart).
* **§ 23 Abs 1 Satz 2 verdrängt die acht Wochen.** Bei mittelgroßen Anlagen mit verfehlten Emissionsgrenzwerten ist „eine solche
  Frist“ zu setzen, dass die Werte ohne vermeidbare Verzögerungen wieder eingehalten werden können. Das Modell liest das als
  eigene Regel ohne die Obergrenze des ersten Satzes.
* **§ 23 Abs 3 knüpft an die neuerliche Überprüfung.** Verlängert wird erst, wenn die Überprüfung nach Abs 2 ergibt, dass nur
  eine Erneuerung hilft. Die Eingabe `erneuerungNoetig` meint genau dieses Ergebnis.
* **§ 23 Abs 3 Satz 2 setzt die Erneuerung aus Satz 1 voraus.** Der Satz beginnt mit „Die Frist verlängert sich“ und bezieht sich
  damit auf die Frist des ersten Satzes. Die Prozentwerte sind ganze Prozent, eingeschlossen.
* **Ausnahme von der Inspektion nur mit Bescheid (§ 24 Abs 5).** Ohne Bescheid bleibt die Pflicht. Die Tatbestände der Ausnahme
  (Energieleistungsverträge, Versorgungsunternehmen, Gebäudeautomation) sind nicht nachgebaut; der Bescheid ist eine Eingabe.

## Spannungen

**Bundesrecht und Anwendungsbereich (§ 1 Abs 3).** Ist die Heizung nach gewerbe-, abfall-, elektrizitäts- oder kesselrechtlichen
Vorschriften des Bundes genehmigungspflichtig, prüft dieses Gesetz sie nicht. Für gewerbliche Betriebsanlagen gelten dann die
Bundesregeln: § 82b GewO 1994 (wiederkehrende Prüfung, ohne andere Regel alle sechs Jahre bei Anlagen nach § 359b, sonst alle fünf Jahre,
`NOR40212622`), die Feuerungsanlagen-Verordnung 2019 ab 0,1 MW Brennstoffwärme (§ 2, `NOR40218330`) und für Dampfkessel und größere
Gasturbinen das Emissionsschutzgesetz für Kesselanlagen 2013 (§ 1, `NOR40258013`; ab 50 MW verweist auch die Verordnung darauf,
§ 10 Abs 1, `NOR40218338`). Ob und welches davon eine bestimmte Anlage erfasst, rechnet das Modell nicht.

## Nicht modelliert

* Die Prüfpunkte des § 21 Abs 2 und § 20 Abs 2, der Inhalt der Prüfprotokolle und des Inspektionsberichts: Arbeitsanweisungen an die
  prüfberechtigte Person.
* Die Stichjahre aus den Übergangsvorschriften (§ 36, Verordnung § 17 und § 17a): hängen an Daten der Anlage und an früheren Berichten.
* Die Strafen (§ 35) und die Registrierung mittelgroßer Anlagen (§ 10 Abs 7, § 36 Abs 5).
* Die Frist der Behörde für Sofortmaßnahmen und ihre Kosten (§ 23 Abs 5 letzter Satz nur als Schritt).

@key 20001304/p1/abs2/satz1
@key 20001304/p1/abs3/satz1
@nicht-modelliert 20001304/p1/abs1: Gegenstand des Gesetzes (Übersicht der Regelungsbereiche), keine Rechtsfolge.
@nicht-modelliert 20001304/p1/abs3/satz2: Anmerkung des RIS zur Fassung (LGBl. Nr. 26/2019 und 92/2021), kein Normsatz.
@key 20001304/p19/abs1
@key 20001304/p19/abs2
@key 20001304/p20/abs1
@nicht-modelliert 20001304/p20/abs2: Prüfpunkte, die die prüfberechtigte Person bei Kleinfeuerungen kontrolliert (Typenschild, Dokumentation, Umbauten, Pufferspeicher), ohne eigene Rechtsfolge.
@nicht-modelliert 20001304/p20/abs3/satz1: Pflicht der prüfberechtigten Person, ein Protokoll zu erstellen.
@nicht-modelliert 20001304/p20/abs3/satz2: Übergabe des Protokolls an die verfügungsberechtigte Person durch die prüfberechtigte Person.
@key 20001304/p20/abs3/satz3
@nicht-modelliert 20001304/p20/abs3/satz4: Anmerkung des RIS zur Fassung, kein Normsatz.
@key 20001304/p21/abs1
@nicht-modelliert 20001304/p21/abs2: Prüfpunkte, die die prüfberechtigte Person bei der Überprüfung kontrolliert, ohne eigene Rechtsfolge.
@key 20001304/p21/abs3
@key 20001304/p21/abs3a
@nicht-modelliert 20001304/p21/abs4/satz1: Pflicht der prüfberechtigten Person, ein Protokoll zu erstellen.
@nicht-modelliert 20001304/p21/abs4/satz2: Übergabe des Protokolls durch die prüfberechtigte Person.
@key 20001304/p21/abs4/satz3
@nicht-modelliert 20001304/p21/abs4/satz4: Anmerkung des RIS zur Fassung, kein Normsatz.
@key 20001304/p23/abs1
@key 20001304/p23/abs2
@key 20001304/p23/abs3
@key 20001304/p23/abs4
@key 20001304/p23/abs5
@key 20001304/p23/abs6/satz1
@nicht-modelliert 20001304/p23/abs6/satz2: Anmerkung des RIS zur Fassung, kein Normsatz.
@key 20001304/p24/abs1
@nicht-modelliert 20001304/p24/abs2/satz1: Pflicht der prüfberechtigten Person zum Inspektionsbericht mit Empfehlungen.
@nicht-modelliert 20001304/p24/abs2/satz2: Aushändigung des Berichts durch die prüfberechtigte Person.
@key 20001304/p24/abs2/satz3
@key 20001304/p24/abs3
@nicht-modelliert 20001304/p24/abs4: Liste der Nachweise zum Antrag auf Ausnahme; der Antrag selbst wirkt nur über den Bescheid (Abs 5).
@key 20001304/p24/abs5/satz1
@nicht-modelliert 20001304/p24/abs5/satz2: Erfassung der Daten in der Datenbank durch die Behörde.
@nicht-modelliert 20001304/p24/abs5/satz3: Nach rechtskräftiger Versagung gelten die Abs 1 und 2; das ist der Fall ohne Bescheid (`inspektionspflicht`).
@nicht-modelliert 20001304/p24/abs5/satz4: Befugnis der Behörde zur Kontrolle der Maßnahme.
@nicht-modelliert 20001304/p24/abs5/satz5: Anmerkung des RIS zur Fassung, kein Normsatz.
@key 20001304/p24a/abs1
@nicht-modelliert 20001304/p24a/abs2/satz1: Pflicht der prüfberechtigten Person zum Inspektionsbericht mit Empfehlungen.
@nicht-modelliert 20001304/p24a/abs2/satz2: Aushändigung des Berichts durch die prüfberechtigte Person.
@key 20001304/p24a/abs2/satz3
@key 20001304/p24a/abs3
@nicht-modelliert 20001304/p24a/abs4: Liste der Nachweise zum Antrag auf Ausnahme; der Antrag selbst wirkt nur über den Bescheid (Abs 5).
@key 20001304/p24a/abs5/satz1
@nicht-modelliert 20001304/p24a/abs5/satz2: Erfassung der Daten in der Datenbank durch die Behörde.
@nicht-modelliert 20001304/p24a/abs5/satz3: Nach rechtskräftiger Versagung gelten die Abs 1 und 2; das ist der Fall ohne Bescheid (`klimaInspektionspflicht`).
@nicht-modelliert 20001304/p24a/abs5/satz4: Befugnis der Behörde zur Kontrolle der Maßnahme.
@nicht-modelliert 20001304/p24a/abs5/satz5: Anmerkung des RIS zur Fassung, kein Normsatz.


@nicht-modelliert 20001304/p31/abs1: Zuständigkeit der Überwachungsstelle zur Kontrolle, ohne eigenes Ergebnis.
@nicht-modelliert 20001304/p31/abs3: Befehls- und Zwangsgewalt zur Durchsetzung der §§ 29 bis 31, Vollzugsbefugnis ohne eigenes Ergebnis.

## Rechtsprechung

Abfrage nach dem Titel des Steiermärkischen Heizungs- und Klimaanlagengesetzes im RIS (Vwgh, Lvwg, Vfgh) am 30. Dezember 2026: kein Rechtssatz
zu diesem Gesetz gefunden. Abfrage nach Norm am 31. Dezember 2026 (Vwgh und Lvwg Steiermark): § 20 und § 23 ohne Treffer. Nicht
abgefragt sind § 1, § 21 und § 24 (offen). Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: §§ 19, 20, 21, 23, 24 StHKanlG 2021 (Erst- und wiederkehrende Überprüfung mit Fristen, Mängel, Behörde, Inspektion über 70 kW) | `kontrolle_schwelle`, `hkanl_verlaengerung_grenzen`, `stmk_erstpruefung_frist`, `stmk_behoerdenfolge`

namespace AustrianLawLean.StmkHKanlG.Ueberpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkHKanlG.Begriffe

/-- Geltungsbeginn der modellierten Fassung: 8. Oktober 2021 (LGBl. Nr. 92/2021, § 39a Abs 3). -/
def giltAb : Datum := ⟨2021, 10, 8⟩

/-- Art einer Überprüfung nach der Verordnung: einfach oder umfassend (§ 20 Abs 1 und § 21 Abs 1). -/
inductive Art where
  | einfach
  | umfassend
  deriving DecidableEq, Repr

/-- Ergebnis der Zuordnung zu einer Überprüfung. -/
inductive Pruefung where
  /-- Die Überprüfung gilt in der Art `a`. -/
  | art (a : Art)
  /-- § 1 Abs 2 und 3: keine Überprüfung nach diesem Gesetz (anderer Betriebszweck, oder Genehmigungspflicht nach gewerbe-, abfall-,
  elektrizitäts- oder kesselrechtlichen Vorschriften des Bundes). -/
  | nichtImAnwendungsbereich
  /-- § 19 Abs 1 StHKanlG: die Verordnung nimmt die Anlage aus der Überprüfung aus (§ 10 Abs 3 StHKanlVO 2021). -/
  | ausgenommenVO
  /-- § 21 Abs 1 Z 2 und die Verordnung sagen für diese Größe Verschiedenes (Lesart oben): offen, kein „nein“. -/
  | widerspruch
  /-- Vor dem 8. Oktober 2021: die Fassung ist nicht modelliert. -/
  | vorGeltungsbeginn
  deriving DecidableEq, Repr

/-- § 1 Abs 2 und 3: Anwendungsbereich der Überprüfung. Erfasst sind nur Anlagen, deren Betriebszweck die Beheizung, Kühlung,
oder Lüftung von Räumen oder die Warmwasserbereitung ist (Abs 2). Unterliegen sie einer Genehmigungspflicht nach gewerbe-,
abfall-, elektrizitäts- oder kesselrechtlichen Vorschriften des Bundes (`bundesGenehmigungspflichtig` meint nur diese), beschränkt
sich das Gesetz auf Inverkehrbringen und Inspektion (Abs 3). Beide Eingaben sind Tatsachen. -/
def imAnwendungsbereich (betriebszweckRaum bundesGenehmigungspflichtig : Bool) : Bool :=
  betriebszweckRaum && !bundesGenehmigungspflichtig

/-- **Satz (Anwendungsbereich):** Eine Genehmigungspflicht im Sinne des § 1 Abs 3 nimmt die Anlage aus der Überprüfung, auch wenn der
Betriebszweck Raumheizung ist. -/
theorem genehmigt_nicht_im_bereich (betrieb : Bool) : imAnwendungsbereich betrieb true = false := by
  cases betrieb <;> rfl

/-- § 10 Abs 3 StHKanlVO 2021 (vom Gesetz § 19 Abs 1 vorbehalten): ausgenommen sind Anlagen unter 1 MW Brennstoffwärme, die nur als
Ausfallreserve dienen oder nachweislich nicht mehr als 250 Stunden im Jahr laufen; Anlagen in isolierten Lagen; Raumheizgeräte;
bestehende Anlagen, bei denen eine Messöffnung nur mit unverhältnismäßig großem Aufwand eingebaut werden kann. Die
Voraussetzungen sind Tatsachen der Eingabe. Ausfallreserve und höchstens 250 Stunden (die Verordnung sagt „nicht mehr als“,
eingeschlossen) stehen in einer Eingabe; bei der Messöffnung meint die Eingabe eine bestehende Anlage mit diesem Aufwand. -/
def verordnungsAusnahme (bwlKW : Nat) (ausfallOder250h isoliert raumheizgeraet bestehendOhneZumutbareMessoeffnung : Bool) : Bool :=
  (decide (bwlKW < 1000) && ausfallOder250h) || isoliert || raumheizgeraet || bestehendOhneZumutbareMessoeffnung

/-- § 20 Abs 1 (Erstinbetriebnahme, Art): umfassend bei Blockheizkraftwerken und Gasturbinen (Z 1 lit c und d), bei
Feuerungsanlagen über 400 kW Nennwärmeleistung (Z 1 lit b) und bei Kleinfeuerungen mit nicht standardisierten biogenen
Brennstoffen (Z 1 lit a); einfach bei den übrigen Kleinfeuerungen (Z 2). Die Frist von vier Wochen rechnet `erstpruefungRechtzeitig`.
Die Kleinfeuerungsgrenze (bis zu 400 kW Nennwärmeleistung) ist eingeschlossen (§ 2 Z 22). Eingaben sind Tatsachen ohne Vorgabewert.
@key 20001304/p20/abs1 -/
def erstpruefung (tag : Datum) (betriebszweckRaum bundesGenehmigungspflichtig : Bool) (nennKW : Nat)
    (brennstoff : Brennstoff) (bhkwOderGasturbine verordnungAusnahme : Bool) : Pruefung :=
  if Datum.lt tag giltAb then .vorGeltungsbeginn
  else if !imAnwendungsbereich betriebszweckRaum bundesGenehmigungspflichtig then .nichtImAnwendungsbereich
  else if verordnungAusnahme then .ausgenommenVO
  else if bhkwOderGasturbine then .art .umfassend
  else if !istKleinfeuerung nennKW then .art .umfassend
  else if brennstoff = .nichtStandardisiertBiogen then .art .umfassend
  else .art .einfach

/-- § 21 Abs 1 (wiederkehrend, Art): umfassend bei mittelgroßen Feuerungsanlagen, Blockheizkraftwerken und Gasturbinen von
1 MW bis unter 50 MW Brennstoffwärmeleistung (Z 1); einfach bei den übrigen unter 1 MW (Z 2). Ab 50 MW ist es `widerspruch`
(siehe Kopf). Die Grenze 1 MW ist eingeschlossen, 50 MW nicht mehr.
@key 20001304/p21/abs1 -/
def wiederkehrend (tag : Datum) (betriebszweckRaum bundesGenehmigungspflichtig : Bool) (bwlKW : Nat)
    (verordnungAusnahme : Bool) : Pruefung :=
  if Datum.lt tag giltAb then .vorGeltungsbeginn
  else if !imAnwendungsbereich betriebszweckRaum bundesGenehmigungspflichtig then .nichtImAnwendungsbereich
  else if verordnungAusnahme then .ausgenommenVO
  else if bwlKW < 1000 then .art .einfach
  else if bwlKW < 50000 then .art .umfassend
  else .widerspruch

/-- § 21 Abs 3: Feuerungsanlagen, Blockheizkraftwerke oder Gasturbinen unter 1 MW Brennstoffwärmeleistung, die nachweislich
weniger als 250 Stunden im Jahr betrieben werden, sind alle zwei Jahre hinsichtlich Nutzung, Zustand und Änderung zu
kontrollieren. Die Stunden sind eine Tatsache: ohne Nachweis (`none`) steht sie offen. Ab 1 MW gilt Abs 3 nicht: `nein`.
Vor dem Geltungsbeginn `offen`.
@key 20001304/p21/abs3 -/
def zweijaehrigeKontrolle (tag : Datum) (betriebszweckRaum bundesGenehmigungspflichtig : Bool) (bwlKW : Nat)
    (betriebsstunden : Option Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt tag giltAb then .offen
  else if !imAnwendungsbereich betriebszweckRaum bundesGenehmigungspflichtig then .nein
  else if 1000 ≤ bwlKW then .nein
  else match betriebsstunden with
    | none => .offen
    | some h => if h < 250 then .ja else .nein

/-- § 23 Abs 1 und Satz 2: Die Frist zur Mängelbehebung, die der Prüfberechtigte im Prüfprotokoll setzt, beträgt höchstens acht
Wochen, außer bei Gefahr im Verzug. Bei einer mittelgroßen Anlage mit überschrittenen Emissionsgrenzwerten setzt die Frist so, dass
die Grenzwerte ohne vermeidbare Verzögerung wieder eingehalten werden: auch dort `none` (keine Zahl im Gesetz).
@key 20001304/p23/abs1 -/
def mangelfristHoechstWochen (gefahrImVerzug emissionsverstossMittelgross : Bool) : Option Nat :=
  if gefahrImVerzug || emissionsverstossMittelgross then none else some 8

/-- Verlängerung der Mängelfrist nach § 23 Abs 3 (Obergrenze, nicht die Frist selbst). -/
inductive Verlaengerung where
  /-- Keine Verlängerung nach Abs 3 (die Frist bleibt bei Abs 1). -/
  | keine
  /-- Höchstens zwei Jahre (Abs 3 Satz 1). -/
  | zweiJahre
  /-- Höchstens fünf Jahre (Abs 3 Satz 2). -/
  | fuenfJahre
  deriving DecidableEq, Repr

/-- § 23 Abs 3 (Obergrenze): Bei einer Anlage unter 1 MW Brennstoffwärmeleistung, die erneuert werden muss (Wartung oder
Reparatur genügt nicht; Ergebnis der neuerlichen Überprüfung nach Abs 2), höchstens zwei Jahre. Höchstens fünf Jahre, wenn die Emissionsgrenzwerte um nicht mehr als 100 %
und der Abgasverlust um nicht mehr als 20 % überschritten sind (beide Grenzen eingeschlossen). Lesart: Der Satz über fünf
Jahre setzt die Erneuerung voraus. Die Prozentwerte sind ganze Prozent.
@key 20001304/p23/abs3 -/
def verlaengerung (bwlKW : Nat) (erneuerungNoetig : Bool) (egUeberschreitung avUeberschreitung : Nat) : Verlaengerung :=
  if bwlKW < 1000 && erneuerungNoetig then
    if egUeberschreitung ≤ 100 && avUeberschreitung ≤ 20 then .fuenfJahre else .zweiJahre
  else .keine

/-- § 24 Abs 1 und 5: Eine Heizungsanlage (auch kombiniert mit Lüftung) zur Gebäudeheizung mit mehr als 70 kW
Nennwärmeleistung ist der regelmäßigen Inspektion zu unterziehen. Eine Ausnahme (Abs 3) gilt nur, wenn die Behörde sie
bescheidförmig festgestellt hat (`ausnahmeBescheid`). Die Grenze 70 kW ist nicht eingeschlossen. Vor dem Geltungsbeginn `offen`.
@key 20001304/p24/abs1 -/
def inspektionspflicht (tag : Datum) (zurGebaeudeheizung : Bool) (nennKW : Nat) (ausnahmeBescheid : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt tag giltAb then .offen
  else if zurGebaeudeheizung && 70 < nennKW && !ausnahmeBescheid then .ja
  else .nein

/-- § 24a Abs 1 und 5: Eine Klimaanlage (auch kombiniert mit Lüftung) mit mehr als 70 kW Nennkälteleistung ist der regelmäßigen
Inspektion zu unterziehen. Eine Ausnahme (Abs 3) gilt nur, wenn die Behörde sie bescheidförmig festgestellt hat
(`ausnahmeBescheid`). Die Grenze 70 kW ist nicht eingeschlossen. Vor dem Geltungsbeginn `offen`.
@key 20001304/p24a/abs1
@key 20001304/p24a/abs5/satz1 -/
def klimaInspektionspflicht (tag : Datum) (nennKaelteKW : Nat) (ausnahmeBescheid : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt tag giltAb then .offen
  else if 70 < nennKaelteKW && !ausnahmeBescheid then .ja
  else .nein

/-- § 19 Abs 2: Feuerungsanlagen, Blockheizkraftwerke und Gasturbinen über 10 MW Brennstoffwärmeleistung sind außerdem
kontinuierlich auf ihre Emissionen zu überwachen, außer die Verordnung sieht eine Ausnahme vor (`verordnungAusnahme`).
@key 20001304/p19/abs2 -/
def kontinuierlicheUeberwachung (bwlKW : Nat) (verordnungAusnahme : Bool) : Bool :=
  decide (10000 < bwlKW) && !verordnungAusnahme

/-- § 20 Abs 1: Die Erstüberprüfung ist binnen vier Wochen nach der Erstinbetriebnahme durchführen zu lassen. Gilt für die
Anlagen, für die `erstpruefung` eine Art nennt. Fällt das Ende auf einen freien Tag, ist bis zum nächsten Werktag `offen`; vor
dem Geltungsbeginn `offen`.
@key 20001304/p20/abs1 -/
def erstpruefungRechtzeitig (inbetriebnahme pruefung : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt inbetriebnahme giltAb then .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage inbetriebnahme 28) pruefung

/-- § 31 Abs 2 Satz 2: Nach der schriftlichen Information durch die Überwachungsstelle (am `information`) muss der Nachweis der
Überprüfung oder Inspektion binnen acht Wochen bei ihr sein (`nachweis`); sonst informiert sie die Behörde, die die Überprüfung
auf Kosten der verfügungsberechtigten Person anordnet (Satz 3).
@key 20001304/p31/abs2/satz2
@key 20001304/p31/abs2/satz3 -/
def nachweisRechtzeitig (information nachweis : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt information giltAb then .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage information 56) nachweis

/-- § 31 Abs 2 Satz 1: Die Überwachungsstelle informiert schriftlich, wenn keine Überprüfung oder Inspektion durchgeführt wurde
oder die letzte länger als zulässig zurückliegt.
@key 20001304/p31/abs2/satz1 -/
def informationNoetig (nieDurchgefuehrt zuLangeHer : Bool) : Bool := nieDurchgefuehrt || zuLangeHer

/-- **Satz (Nachweisfrist):** Information am 1. März 2027: Nachweis bis 26. April rechtzeitig, ab dem 27. April zu spät. -/
theorem stmk_nachweis_frist :
    nachweisRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ nachweisRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
      nachweisRechtzeitig ⟨2021, 1, 1⟩ ⟨2021, 2, 1⟩ = .offen ∧ informationNoetig false false = false ∧
      informationNoetig true false = true ∧ informationNoetig false true = true := by
  decide +kernel

/-- § 23 Abs 2: Die prüfberechtigte Person kontrolliert die Mängelbehebung binnen vier Wochen nach Ablauf der Frist aus dem
Prüfprotokoll (`fristEnde` ist deren letzter Tag).
@key 20001304/p23/abs2 -/
def nachkontrolleRechtzeitig (fristEnde pruefung : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt fristEnde giltAb then .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage fristEnde 28) pruefung

/-- § 20 Abs 3 und § 21 Abs 4: Mindestdauer der Aufbewahrung des Prüfprotokolls in Jahren. Bei mittelgroßen
Feuerungsanlagen sechs Jahre; sonst bis zur nächsten Überprüfung (`none`, keine Zahl).
@key 20001304/p20/abs3/satz3
@key 20001304/p21/abs4/satz3 -/
def protokollAufbewahrungJahre (mittelgross : Bool) : Option Nat := if mittelgross then some 6 else none

/-- § 23 Abs 6: Jahre, die Aufzeichnungen über verfehlte Emissionsgrenzwerte bei mittelgroßen Feuerungsanlagen aufzubewahren sind.
`none`, wenn die Pflicht nicht besteht.
@key 20001304/p23/abs6/satz1 -/
def maengelAufzeichnungJahre (mittelgross grenzwertVerfehlt : Bool) : Option Nat :=
  if mittelgross && grenzwertVerfehlt then some 6 else none

/-- § 21 Abs 3a: Mittelgroße Anlagen mit zulässigen Ausnahmen oder Abweichungen von den Emissionsgrenzwerten sind auch auf die
tatsächliche Nutzung zu kontrollieren.
@key 20001304/p21/abs3a -/
def nutzungKontrollieren (mittelgross ausnahmeZulaessig : Bool) : Bool := mittelgross && ausnahmeZulaessig

/-- § 23 Abs 4: Muss die prüfberechtigte Person die Behörde unverzüglich verständigen? Jeder der vier Gründe genügt.
@key 20001304/p23/abs4 -/
def behoerdeZuVerstaendigen (gefahrImVerzug inverkehrbringenMangel nichtFristgerechtBehoben unzulaessigeBrennstoffe : Bool) : Bool :=
  gefahrImVerzug || inverkehrbringenMangel || nichtFristgerechtBehoben || unzulaessigeBrennstoffe

/-- Was die Behörde nach der Verständigung zu tun hat (§ 23 Abs 5). -/
inductive BehoerdenSchritt where
  /-- Keine Verständigung nach Abs 4, also kein Schritt nach Abs 5. -/
  | keiner
  /-- Behebung mit Bescheid auftragen oder Mitteilung an die zuständigen Stellen (Satz 1). -/
  | bescheidOderMitteilung
  /-- Stilllegung auftragen, weil die Frist des Bescheids fruchtlos abgelaufen ist (Satz 2). -/
  | stilllegung
  /-- Bei Gefahr im Verzug: die nötigen Maßnahmen sofort, ohne weiteres Verfahren, auf Gefahr und Kosten der verfügungsberechtigten
  Person (Satz 4). -/
  | sofortmassnahmen
  deriving DecidableEq, Repr

/-- § 23 Abs 5: Schritte der Behörde. `verstaendigt`: ein Grund nach Abs 4 ist angezeigt; `fristFruchtlos`: die im Bescheid gesetzte
Frist ist ohne Behebung verstrichen. Gefahr im Verzug geht vor.
@key 20001304/p23/abs5 -/
def behoerdenSchritt (verstaendigt gefahrImVerzug fristFruchtlos : Bool) : BehoerdenSchritt :=
  if !verstaendigt then .keiner
  else if gefahrImVerzug then .sofortmassnahmen
  else if fristFruchtlos then .stilllegung
  else .bescheidOderMitteilung

/-- § 23 Abs 5 Satz 3: Die stillgelegte Anlage darf erst wieder in Betrieb, wenn eine prüfberechtigte Person die Behebung überprüft
und bestätigt hat. Ohne Bestätigung `nein`; mit ihr sagt der Satz nichts Weiteres (`offen`).
@key 20001304/p23/abs5/satz3 -/
def wiederinbetriebnahme (behebungBestaetigt : Bool) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if behebungBestaetigt then .offen else .nein

/-- § 24 Abs 2 Satz 3 und § 24a Abs 2 Satz 3: Der Inspektionsbericht ist bis zum Austausch oder zur Stilllegung der Heizungs- oder
Klimaanlage aufzubewahren.
@key 20001304/p24/abs2/satz3
@key 20001304/p24a/abs2/satz3 -/
def inspektionsberichtAufbewahren (ausgetauschtOderStillgelegt : Bool) : Bool := !ausgetauschtOderStillgelegt

/-- § 24 Abs 3 und § 24a Abs 3: Liegt ein Tatbestand der Ausnahme von der Inspektion vor? Energieleistungsvertrag oder Versorger nur mit gleichwertiger
Wirkung, Gebäudeautomation nach § 80f Baugesetz ohne diesen Zusatz. Die Pflicht entfällt erst mit dem Bescheid (Abs 5).
@key 20001304/p24/abs3
@key 20001304/p24a/abs3 -/
def ausnahmeTatbestand (energieleistungsvertrag versorgerBetrieb gleichwertig gebaeudeautomation : Bool) : Bool :=
  ((energieleistungsvertrag || versorgerBetrieb) && gleichwertig) || gebaeudeautomation

/-- **Satz (Erstüberprüfung, Art):** Eine Kleinfeuerung mit fossilen Brennstoffen und 300 kW braucht die einfache Überprüfung. -/
theorem klein_fossil_einfach :
    erstpruefung ⟨2026, 1, 1⟩ true false 300 .fossilOderStandardisiert false false = .art .einfach := by
  decide

/-- **Satz (Erstüberprüfung, Grenze):** 400 kW (eingeschlossen) bleibt einfach, 401 kW wird umfassend. -/
theorem grenze_400_erst :
    erstpruefung ⟨2026, 1, 1⟩ true false 400 .fossilOderStandardisiert false false = .art .einfach ∧
      erstpruefung ⟨2026, 1, 1⟩ true false 401 .fossilOderStandardisiert false false = .art .umfassend := by
  decide

/-- **Satz (Erstüberprüfung, biogene Kleinfeuerung):** Auch eine Kleinfeuerung mit nicht standardisierten biogenen Brennstoffen
(Stroh) ist umfassend zu prüfen (Z 1 lit a), ein Blockheizkraftwerk ebenso (Z 1 lit c). -/
theorem biogen_und_bhkw_umfassend :
    erstpruefung ⟨2026, 1, 1⟩ true false 300 .nichtStandardisiertBiogen false false = .art .umfassend ∧
      erstpruefung ⟨2026, 1, 1⟩ true false 30 .fossilOderStandardisiert true false = .art .umfassend := by
  decide

/-- **Satz (Geltungsbeginn):** An jedem Tag vor dem 8. Oktober 2021 gibt die Erstüberprüfung kein Ergebnis aus der modellierten
Fassung. -/
theorem vor_geltungsbeginn_erst (tag : Datum) (h : Datum.lt tag giltAb = true) (zweck genehmigt : Bool) (nennKW : Nat)
    (b : Brennstoff) (bhkw ausnahme : Bool) :
    erstpruefung tag zweck genehmigt nennKW b bhkw ausnahme = .vorGeltungsbeginn := by
  simp [erstpruefung, h]

example : Datum.lt ⟨2021, 10, 7⟩ giltAb = true := by decide

/-- **Satz (Anwendungsbereich):** Ab dem Geltungsbeginn hat eine nach § 1 Abs 3 genehmigungspflichtige Anlage keine
Erstüberprüfung nach diesem Gesetz. -/
theorem genehmigt_keine_erstpruefung (tag : Datum) (h : Datum.lt tag giltAb = false) (zweck : Bool) (nennKW : Nat)
    (b : Brennstoff) (bhkw ausnahme : Bool) :
    erstpruefung tag zweck true nennKW b bhkw ausnahme = .nichtImAnwendungsbereich := by
  simp [erstpruefung, h, imAnwendungsbereich]

example : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide

/-- **Satz (wiederkehrend, Grenzen):** 999 kW sind einfach, 1 000 kW (eingeschlossen) umfassend, 49 999 kW umfassend,
50 000 kW ist der Widerspruch zur Verordnung. -/
theorem wiederkehrend_grenzen :
    wiederkehrend ⟨2026, 1, 1⟩ true false 999 false = .art .einfach ∧
      wiederkehrend ⟨2026, 1, 1⟩ true false 1000 false = .art .umfassend ∧
      wiederkehrend ⟨2026, 1, 1⟩ true false 49999 false = .art .umfassend ∧
      wiederkehrend ⟨2026, 1, 1⟩ true false 50000 false = .widerspruch := by
  decide

/-- **Satz (Kontrolle, Schwelle):** Mit nachgewiesenen 249 Stunden ist die zweijährige Kontrolle Pflicht, mit 250 Stunden nach § 21 Abs 3
nicht (die Kontrolle der Ausnahme-Voraussetzung nach der Verordnung bleibt, siehe Kopf); ohne Nachweis bleibt die Tatfrage offen. (Nicht-Leerheit: alle drei Werte kommen vor.) -/
theorem kontrolle_schwelle :
    zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 500 (some 249) = .ja ∧
      zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 500 (some 250) = .nein ∧
      zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 500 none = .offen := by
  decide

/-- **Satz (Kontrolle, ab 1 MW):** Ab dem Geltungsbeginn gibt § 21 Abs 3 ab 1 MW immer `nein`, egal wie viele Stunden die
Anlage läuft. -/
theorem kontrolle_ab_1mw (tag : Datum) (hg : Datum.lt tag giltAb = false) (zweck genehmigt : Bool) (h : Option Nat) (b : Nat)
    (hb : 1000 ≤ b) : zweijaehrigeKontrolle tag zweck genehmigt b h = .nein := by
  simp [zweijaehrigeKontrolle, hg, hb]

example : zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 1000 (some 100) = .nein := by decide

/-- **Satz (Frist der Erstüberprüfung):** Inbetriebnahme am Montag, 1. März 2027: 28 Tage später ist Montag, 29. März. Der 29. März
ist Ostermontag, also ein Feiertag; der 29. ist rechtzeitig, der 30. März offen, der 31. März zu spät. -/
theorem stmk_erstpruefung_frist :
    erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
      erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
      erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
      erstpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧
      erstpruefungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein ∧
      erstpruefungRechtzeitig ⟨2021, 10, 7⟩ ⟨2021, 10, 8⟩ = .offen ∧
      erstpruefungRechtzeitig ⟨2021, 10, 8⟩ ⟨2021, 11, 5⟩ = .ja := by
  decide +kernel

/-- **Satz (Nachkontrolle):** Endet die Behebungsfrist am Dienstag, 2. März 2027, sind die vier Wochen am Dienstag, 30. März, um. -/
theorem stmk_nachkontrolle_frist :
    nachkontrolleRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧ nachkontrolleRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein ∧
      nachkontrolleRechtzeitig ⟨2021, 10, 7⟩ ⟨2021, 10, 8⟩ = .offen ∧
      nachkontrolleRechtzeitig ⟨2021, 10, 8⟩ ⟨2021, 11, 5⟩ = .ja := by
  decide +kernel

/-- **Satz (Behörde):** Werden Mängel nicht fristgerecht behoben, muss die prüfberechtigte Person die Behörde verständigen; ohne
Grund nicht. Die Behörde trägt die Behebung auf; nach fruchtloser Frist ordnet sie die Stilllegung an, bei Gefahr im Verzug sofort
die nötigen Maßnahmen. Ohne Bestätigung darf die Anlage nicht wieder laufen. -/
theorem stmk_behoerdenfolge :
    behoerdeZuVerstaendigen false false true false = true ∧ behoerdeZuVerstaendigen false false false false = false ∧
      behoerdeZuVerstaendigen true false false false = true ∧ behoerdeZuVerstaendigen false true false false = true ∧
      behoerdeZuVerstaendigen false false false true = true ∧
      behoerdenSchritt false true true = .keiner ∧ behoerdenSchritt true false false = .bescheidOderMitteilung ∧
      behoerdenSchritt true false true = .stilllegung ∧ behoerdenSchritt true true false = .sofortmassnahmen ∧
      wiederinbetriebnahme false = .nein ∧ wiederinbetriebnahme true = .offen := by
  decide

/-- **Satz (Protokolle und Berichte):** Sechs Jahre nur bei mittelgroßen Anlagen; der Inspektionsbericht bis zum Austausch. -/
theorem stmk_aufbewahrung :
    protokollAufbewahrungJahre true = some 6 ∧ protokollAufbewahrungJahre false = none ∧
      maengelAufzeichnungJahre true true = some 6 ∧ maengelAufzeichnungJahre true false = none ∧
      maengelAufzeichnungJahre false true = none ∧ inspektionsberichtAufbewahren false = true ∧
      inspektionsberichtAufbewahren true = false := by
  decide

/-- **Satz (Überwachung, Nutzung, Ausnahme):** Kontinuierlich überwacht wird erst über 10 MW; die Nutzung wird nur bei mittelgroßen
Anlagen mit zulässiger Abweichung kontrolliert; die Inspektionsausnahme braucht bei Vertrag oder Versorger die gleichwertige
Wirkung. -/
theorem stmk_schwellen_und_ausnahmen :
    kontinuierlicheUeberwachung 10000 false = false ∧ kontinuierlicheUeberwachung 10001 false = true ∧
      kontinuierlicheUeberwachung 10001 true = false ∧
      nutzungKontrollieren true true = true ∧ nutzungKontrollieren true false = false ∧ nutzungKontrollieren false true = false ∧
      ausnahmeTatbestand true false true false = true ∧ ausnahmeTatbestand true false false false = false ∧
      ausnahmeTatbestand false true true false = true ∧ ausnahmeTatbestand false false true false = false ∧
      ausnahmeTatbestand false false false true = true := by
  decide

/-- **Satz (Mängelfrist):** Acht Wochen gelten, außer bei Gefahr im Verzug und bei einer mittelgroßen Anlage mit verfehlten
Emissionsgrenzwerten; dort gibt das Modell keine Höchstfrist aus. -/
theorem mangel_frist :
    mangelfristHoechstWochen false false = some 8 ∧ mangelfristHoechstWochen true false = none ∧
      mangelfristHoechstWochen false true = none := by
  decide

/-- **Satz (Ausnahme der Verordnung):** Eine Ausfallreserve unter 1 MW ist ausgenommen; ab 1 MW hilft diese Ausnahme nicht. -/
theorem ausfall_nur_unter_1mw :
    verordnungsAusnahme 500 true false false false = true ∧
      verordnungsAusnahme 1000 true false false false = false := by
  decide

/-- **Satz (Ausnahme, Art):** Eine Anlage unter 1 MW, die nachweislich ausschließlich Ausfallreserve ist, wird nicht geprüft
(`ausgenommenVO`), auch wenn sie fossil ist und 300 kW hat. -/
theorem ausfall_ausgenommen :
    erstpruefung ⟨2026, 1, 1⟩ true false 300 .fossilOderStandardisiert false
      (verordnungsAusnahme 300 true false false false) = .ausgenommenVO := by
  decide

/-- **Satz (Verlängerung, Grenzen):** Bei Erneuerung unter 1 MW sind 100 % und 20 % (eingeschlossen) noch fünf Jahre; ein Prozent
mehr bei den Emissionen oder ein Prozent mehr beim Abgasverlust nimmt die Verlängerung auf zwei Jahre zurück. Ohne Erneuerung
und ab 1 MW gibt es keine Verlängerung. -/
theorem hkanl_verlaengerung_grenzen :
    verlaengerung 500 true 100 20 = .fuenfJahre ∧
      verlaengerung 500 true 101 20 = .zweiJahre ∧
      verlaengerung 500 true 100 21 = .zweiJahre ∧
      verlaengerung 500 false 0 0 = .keine ∧
      verlaengerung 1000 true 0 0 = .keine := by
  decide

/-- **Satz (Klimaanlagen):** Ab mehr als 70 kW Nennkälteleistung ist zu inspizieren, außer die Behörde hat die Ausnahme festgestellt. -/
theorem klima_inspektion_schwelle :
    klimaInspektionspflicht ⟨2026, 1, 1⟩ 70 false = .nein ∧ klimaInspektionspflicht ⟨2026, 1, 1⟩ 71 false = .ja ∧
      klimaInspektionspflicht ⟨2026, 1, 1⟩ 71 true = .nein ∧ klimaInspektionspflicht ⟨2021, 10, 7⟩ 71 false = .offen := by
  decide

/-- **Satz (Inspektion, Schwelle):** 70 kW sind nicht über 70 kW; 71 kW sind es. Ein Bescheid über eine Ausnahme hebt die Pflicht
auf. -/
theorem inspektion_schwelle :
    inspektionspflicht ⟨2026, 1, 1⟩ true 70 false = .nein ∧
      inspektionspflicht ⟨2026, 1, 1⟩ true 71 false = .ja ∧
      inspektionspflicht ⟨2026, 1, 1⟩ true 71 true = .nein := by
  decide

/-- **Satz (erster Tag):** Am 8. Oktober 2021 selbst wird schon gerechnet. -/
theorem stmk_erster_tag :
    klimaInspektionspflicht ⟨2021, 10, 8⟩ 71 false = .ja ∧ nachweisRechtzeitig ⟨2021, 10, 8⟩ ⟨2021, 10, 8⟩ = .ja := by
  decide +kernel

end AustrianLawLean.StmkHKanlG.Ueberpruefung

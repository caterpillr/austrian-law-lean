import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Konzessionen der gewerbsmäßigen Schifffahrt (Schifffahrtsgesetz 1997, §§ 75, 76, 78, 79, 81, 83 und 85 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 25. Dezember 2026. § 75 (`NOR40104784`) (gültig ab 26. März 2009), § 76 (`NOR40270553`) und § 78 (`NOR40270555`) (ab 24. Juli 2025), § 79 (`NOR40240184`)
(ab 31. Dezember 2021), § 81 (`NOR40215338`) (ab 1. Jänner 2020), § 83 (`NOR40240186`) (ab 17. Jänner 2022), § 85 (`NOR40170219`)
(ab 28. Mai 2015). CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 75 Abs 2:** „Die Schifffahrt wird dann gewerbsmäßig ausgeübt, wenn sie selbständig, regelmäßig und in der Absicht
  betrieben wird, einen Ertrag oder sonstigen wirtschaftlichen Vorteil zu erzielen“
* **§ 79 Abs 1 Z 1:** „sie oder er von einem Gericht zu einer drei Monate übersteigenden Freiheitsstrafe oder zu einer
  Geldstrafe von mehr als 180 Tagessätzen verurteilt wurde, solange die Verurteilung nicht getilgt ist oder der Beschränkung der
  Auskunft aus dem Strafregister unterliegt“
* **§ 81 Abs 1:** „die zu mehr als 50 vom Hundert von EWR-Staatsangehörigen stammen“
* **§ 83 Abs 5:** „eine angemessene Frist von höchstens einem Jahr“ und „spätestens jedoch ein Monat nach erfolgter Aufnahme“
* **§ 85 Abs 2 Z 2 und 3:** „trotz zweier Mahnungen seitens der Behörde, zwischen und nach denen ein Zeitraum von wenigstens
  vier Wochen zu liegen hat“ und „länger als zwei Jahre keine Dienstleistung, zu der die Konzession berechtigt, erbracht wird“
* **§ 85 Abs 4:** „bzw. bis zur Vollendung des 24. Lebensjahres der Kinder von diesen ausgeübt werden, sofern dies innerhalb
  eines Jahres nach dem Tod des Konzessionsinhabers angezeigt wird“

## Geltungsbeginn

Je Paragraph ab dem oben genannten Tag der Dokumentfassung; die Funktionen geben für frühere Stichtage `none` oder `.offen`.
Übergangsrecht zu alten Konzessionen ist nicht modelliert.
**Örtlich:** vorausgesetzt ist ein Gewässer, auf dem der 4. Teil gilt (§§ 1, 74).

## Rechtsprechung

Zu den modellierten Absätzen ist kein einschlägiger Rechtssatz gefunden. Abgefragt am 25. Dezember 2026 (RIS, Rechtssätze zur Norm ‚SchFG‘): Justiz zu den §§ 6, 42, 76, 79, 85, 101, 106, 155 und 156 keine Treffer, zu § 117 ein Rechtssatz zu einer früheren Gliederung (RS0053060, § 117 Z 7, Frachtrecht); VwGH alle 16 Treffer angesehen. Entscheidungstexte und LVwG nicht abgefragt.

## Befunde

* **Ein Kind des Konzessionsinhabers kann die Konzession nur bis zum 24. Geburtstag weiter ausüben.**
* **Eine nicht bezeichnete Verurteilung macht noch nicht verlässlich:** § 79 Abs 1 zählt nur
  Fälle auf, in denen die Verlässlichkeit fehlt (‚insbesondere‘); sonst bleibt das Ergebnis offen.

**Annahmen und Lesarten:** (1) ‚Drei Monate übersteigend‘ und ‚mehr als 180 Tagessätze‘: Monate und Tagessätze sind
ganze Zahlen; eine Freiheitsstrafe mit zusätzlichen Tagen wird aufgerundet. (2) Vier Wochen sind 28 Tage; die zweite Mahnung und der Widerruf sind schon am 28. Tag danach möglich (Lesart: man kann auch
28 volle Tage dazwischen verlangen). (3) Jahres- und
Monatsfristen enden am entsprechenden Tag (§ 902 Abs 2 ABGB); eine Verschiebung auf den Werktag nimmt das Modell nicht vor
(die Frist der Meldung nach § 83 Abs 5 und die der Anzeige nach § 85 Abs 4 sind keine Fristen eines anhängigen Verfahrens;
Lesart, das Ergebnis am Ende eines freien Tages wäre nach § 903 Satz 3 ABGB bei Anwendbarkeit später). (4) Das
Lebensalter ist mit dem Anfang des Geburtstags vollendet (§ 903 ABGB). (5) Vor dem Beginn der jeweiligen Fassung sagt das
Modell nichts.

## Nicht modelliert

* Die Ausnahmen für ausländische Unternehmen (§ 76 Abs 1 Z 2, 3, 5 und Abs 4) und die Anzeigen nach § 76 Abs 3 bis 3c.
* Die Voraussetzungen des § 78 (Staatsangehörigkeit, Gesellschaften, finanzielle und fachliche Eignung im Übrigen) außer der
  Vertretung eines ausgeschiedenen Betriebsleiters.
* Die Fortführung durch die Verlassenschaft und den Ehegatten sowie der Betriebsführer (§ 85 Abs 4); dass das Kind erbberechtigt
  ist, ist vorausgesetzt. Der Widerruf nach § 85 Abs 2 Z 1 und 4.
* Die Nachsicht (§ 79 Abs 4), die Nachweise (§§ 80, 82), Auflagen und Beförderungspflichten (§§ 83 Abs 1 bis 4, 84), die
  Aufsicht (§ 87) und das Fährverkehrsrecht.
* Ob Rückstände ‚erheblich‘ sind und ob ein Verstoß ‚schwerwiegend‘ ist (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75, 76 Abs 1 Z 1, 4, 6, 7, 78 Abs 2 Z 1, 79, 81, 83 Abs 5, 85 SchFG | `mahnungen_grenzen`, `fortfuehrung_grenzen`

namespace AustrianLawLean.SchFG.Konzession

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)
open AustrianLawLean.Grundlagen.Wertung

/-- § 75 Abs 2 und 3 SchFG: Wird die Schifffahrt gewerbsmäßig ausgeübt oder dem gleichgehalten? Selbständig, regelmäßig und mit
Ertragsabsicht (Abs 2), oder die Tätigkeit wird einem größeren Personenkreis oder bei Ausschreibungen angeboten (Abs 3,
`angeboten`). `none` vor dem 26. März 2009.
@key 10012703/p75/abs2
@key 10012703/p75/abs3 -/
def gewerbsmaessig (stichtag : Datum) (selbstaendig regelmaessig ertragsabsicht angeboten : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2009, 3, 26⟩ then none else some ((selbstaendig && regelmaessig && ertragsabsicht) || angeboten)

/-- Beispiele: alle drei Merkmale, oder das Anbieten allein. -/
theorem gewerbsmaessig_merkmale :
    gewerbsmaessig ⟨2026, 7, 1⟩ true true true false = some true ∧ gewerbsmaessig ⟨2026, 7, 1⟩ false true true false = some false ∧
    gewerbsmaessig ⟨2026, 7, 1⟩ true false true false = some false ∧ gewerbsmaessig ⟨2026, 7, 1⟩ true true false false = some false ∧
    gewerbsmaessig ⟨2026, 7, 1⟩ false false false true = some true ∧ gewerbsmaessig ⟨2009, 3, 25⟩ true true true true = none := by decide

/-- Die Merkmale des Werkverkehrs bei der Güterbeförderung (§ 76 Abs 2 Z 2) und bei der Beförderung von Arbeitnehmern (Z 1). -/
structure Werkverkehr where
  /-- Z 1: Arbeitnehmer, ausschließlich zum Erreichen des Unternehmens, der Arbeitsstätte oder der Wohnung. -/
  arbeitnehmerfahrt : Bool
  /-- Z 2 lit a: Güter im Eigentum des Unternehmens oder von diesem verkauft, gekauft, verliehen, gemietet, erzeugt, bearbeitet oder gefördert. -/
  eigeneGueter : Bool
  /-- Z 2 lit b: unmittelbar zum oder vom Unternehmen zum Eigengebrauch. -/
  eigengebrauch : Bool
  /-- Z 2 lit c: nur Hilfstätigkeit. -/
  hilfstaetigkeit : Bool
  /-- Fahrzeuge in der Verfügungsberechtigung, Besatzung Arbeitnehmer des Unternehmens, keine Remorkleistung. -/
  eigeneFahrzeugeUndBesatzungOhneRemork : Bool
  deriving DecidableEq, Repr

/-- § 76 Abs 2: Liegt Werkverkehr vor? Die Arbeitnehmerfahrt (Z 1) oder die Güterbeförderung mit allen Voraussetzungen der Z 2;
das Merkmal Fahrzeuge und Besatzung gilt für beide (Lesart: ‚mit Fahrzeugen …‘ schließt sich an beide Ziffern an).
@key 10012703/p76/abs2 -/
def istWerkverkehr (w : Werkverkehr) : Bool :=
  (w.arbeitnehmerfahrt || (w.eigeneGueter && w.eigengebrauch && w.hilfstaetigkeit)) && w.eigeneFahrzeugeUndBesatzungOhneRemork

/-- § 76 Abs 1: Die nicht ausländerbezogenen Ausnahmen von der Konzession. -/
structure Ausnahmen where
  werkverkehr : Werkverkehr
  /-- Z 4: Personenbeförderung im Gelegenheitsverkehr mit Ruder- oder Segelfahrzeugen ohne Zulassungspflicht, bei denen die
  Mitwirkung weiterer Personen an Bord zur Fortbewegung gewöhnlich notwendig ist. -/
  rudergelegenheit : Bool
  /-- Z 6: Schifffahrt zur gewerbsmäßigen Schulung von Schiffsführern. -/
  schulung : Bool
  /-- Z 7: Rafting auf Wildwasser mit aufblasbaren Ruderfahrzeugen. -/
  rafting : Bool
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Z 1, 4, 6, 7: Ist eine Konzession wegen einer dieser Ausnahmen nicht erforderlich? Die Ausnahmen für
ausländische Unternehmen sind nicht erfasst, `some false` heißt nur: keine dieser vier greift. `none` vor dem 24. Juli 2025.
@key 10012703/p76/abs1/satz1
@key 10012703/p76/abs1/z1
@key 10012703/p76/abs1/z4
@key 10012703/p76/abs1/z6
@key 10012703/p76/abs1/z7 -/
def eigeneAusnahme (stichtag : Datum) (a : Ausnahmen) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 7, 24⟩ then none
  else some (istWerkverkehr a.werkverkehr || a.rudergelegenheit || a.schulung || a.rafting)

/-- Beispiele zum Werkverkehr (beide Wege) und zum Rafting. -/
theorem schfg_ausnahmen_beispiele :
    eigeneAusnahme ⟨2026, 7, 1⟩ ⟨⟨true, false, false, false, true⟩, false, false, false⟩ = some true ∧
    eigeneAusnahme ⟨2026, 7, 1⟩ ⟨⟨false, true, true, true, true⟩, false, false, false⟩ = some true ∧
    eigeneAusnahme ⟨2026, 7, 1⟩ ⟨⟨false, true, true, false, true⟩, false, false, false⟩ = some false ∧
    eigeneAusnahme ⟨2026, 7, 1⟩ ⟨⟨false, true, true, true, false⟩, false, false, false⟩ = some false ∧
    eigeneAusnahme ⟨2026, 7, 1⟩ ⟨⟨true, false, false, false, false⟩, false, false, false⟩ = some false ∧
    eigeneAusnahme ⟨2026, 7, 1⟩ ⟨⟨false, false, false, false, false⟩, false, false, true⟩ = some true ∧
    eigeneAusnahme ⟨2025, 7, 23⟩ ⟨⟨false, false, false, false, false⟩, false, false, true⟩ = none := by decide

/-- § 79 Abs 1 SchFG: Die Tatsachen für die Verlässlichkeit. -/
structure Strafen where
  /-- Gerichtlich verhängte Freiheitsstrafe in Monaten (aufgerundet). -/
  freiheitsstrafeMonate : Nat
  geldstrafeTagessaetze : Nat
  /-- Verurteilung nicht getilgt oder der Beschränkung der Auskunft aus dem Strafregister unterliegend. -/
  wirktNoch : Bool
  /-- Rechtskräftiges Straferkenntnis wegen eines schwerwiegenden oder wiederholten Verstoßes der in Z 2 genannten Art. -/
  verwaltungsstrafe : Bool
  deriving DecidableEq, Repr

/-- § 79 Abs 1 (ohne die Nachsicht nach Abs 4, die auch bei `.nein` zu erteilen sein kann): `.nein`, wenn ein genannter Fall vorliegt, sonst `.offen` (die Fälle sind Beispiele). `.offen` auch vor dem
31. Dezember 2021.
@key 10012703/p79/abs1 -/
def verlaesslichkeit (stichtag : Datum) (s : Strafen) : Wertung :=
  if Datum.lt stichtag ⟨2021, 12, 31⟩ then .offen
  else if ((decide (3 < s.freiheitsstrafeMonate) || decide (180 < s.geldstrafeTagessaetze)) && s.wirktNoch) || s.verwaltungsstrafe
  then .nein else .offen

/-- Das Modell sagt nie ja: § 79 Abs 1 nennt nur, wann die Verlässlichkeit fehlt. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem schfg_verlaesslichkeit_nie_ja (t : Datum) (s : Strafen) : verlaesslichkeit t s ≠ .ja := by
  unfold verlaesslichkeit
  split
  · simp
  · split <;> simp

/-- Beispiel zum Satz und zu den Grenzen: drei Monate und 180 Tagessätze genügen noch nicht, darüber schon; nach Tilgung
nicht mehr. -/
theorem verlaesslichkeit_grenzen :
    verlaesslichkeit ⟨2026, 7, 1⟩ ⟨3, 180, true, false⟩ = .offen ∧
    verlaesslichkeit ⟨2026, 7, 1⟩ ⟨4, 0, true, false⟩ = .nein ∧
    verlaesslichkeit ⟨2026, 7, 1⟩ ⟨0, 181, true, false⟩ = .nein ∧
    verlaesslichkeit ⟨2026, 7, 1⟩ ⟨12, 500, false, false⟩ = .offen ∧
    verlaesslichkeit ⟨2026, 7, 1⟩ ⟨0, 0, false, true⟩ = .nein ∧
    verlaesslichkeit ⟨2021, 12, 30⟩ ⟨12, 0, true, false⟩ = .offen := by decide

example := schfg_verlaesslichkeit_nie_ja ⟨2026, 7, 1⟩ ⟨12, 0, true, false⟩

/-- § 81 Abs 1 SchFG: Sind die wirtschaftlichen Mittel als hinreichend ausgeschlossen? Ja, wenn höchstens die Hälfte von
EWR-Staatsangehörigen stammt oder erhebliche Steuer- oder Beitragsrückstände bestehen; sonst sagt das nichts über die
Höhe. `nurAbs2Z5`: Konzessionsart nach § 78 Abs 3 (etwa Fährverkehr, Güterbeförderung bis 200 t), für die keine finanzielle
Leistungsfähigkeit verlangt ist; dann greift dieser Ausschluss nicht. In `ewrCent` zählen auch die nach § 78 Abs 5
Gleichgehaltenen. `none` vor dem 1. Jänner 2020.
@key 10012703/p81/abs1 -/
def finanziellAusgeschlossen (stichtag : Datum) (nurAbs2Z5 : Bool) (ewrCent gesamtCent : Nat) (erheblicheRueckstaende : Bool) :
    Option Bool :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then none
  else some (!nurAbs2Z5 && (decide (2 * ewrCent ≤ gesamtCent) || erheblicheRueckstaende))

/-- Beispiele: genau die Hälfte reicht nicht, ein Cent mehr schon. -/
theorem finanz_grenzen :
    finanziellAusgeschlossen ⟨2026, 7, 1⟩ false 50000 100000 false = some true ∧
    finanziellAusgeschlossen ⟨2026, 7, 1⟩ false 50001 100000 false = some false ∧
    finanziellAusgeschlossen ⟨2026, 7, 1⟩ false 100000 100000 true = some true ∧
    finanziellAusgeschlossen ⟨2019, 12, 31⟩ false 0 100000 false = none ∧
    finanziellAusgeschlossen ⟨2026, 7, 1⟩ true 0 100000 true = some false := by decide

/-- § 83 Abs 5 SchFG: Ist die in der Konzession festgesetzte Aufnahmefrist zulässig? Mehr als ein Jahr ab Erteilung: nein; sonst
offen, denn die Frist muss auch ‚angemessen‘ sein. `none` vor dem 17. Jänner 2022 und bei einem Fristende vor der Erteilung.
@key 10012703/p83/abs5/satz1 -/
def aufnahmefristZulaessig (erteilung fristEnde : Datum) : Option Wertung :=
  if Datum.lt erteilung ⟨2022, 1, 17⟩ || Datum.lt fristEnde erteilung then none
  else some (if Datum.le fristEnde (erteilung.plusJahre 1) then .offen else .nein)

/-- § 83 Abs 5 Satz 2: letzter Tag der Meldung der Aufnahme (ein Monat nach der Aufnahme; davor ‚unverzüglich‘). `none` vor dem
17. Jänner 2022.
@key 10012703/p83/abs5/satz2 -/
def meldungSpaetestens (aufnahme : Datum) : Option Datum :=
  if Datum.lt aufnahme ⟨2022, 1, 17⟩ then none else some (aufnahme.plusMonate 1)

/-- Beispiele: ein Jahr kann zulässig sein, ein Tag mehr nicht; Meldung einen Monat nach der Aufnahme. -/
theorem schfg_aufnahme_grenzen :
    aufnahmefristZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    aufnahmefristZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    aufnahmefristZulaessig ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none ∧
    meldungSpaetestens ⟨2026, 1, 31⟩ = some ⟨2026, 2, 28⟩ ∧
    meldungSpaetestens ⟨2022, 1, 16⟩ = none := by decide

/-- § 85 Abs 1 SchFG: die Erlöschensgründe. -/
structure Erloeschen where
  zeitAbgelaufen : Bool
  zurueckgelegt : Bool
  /-- Z 3: Tod oder Erlöschen der Rechtspersönlichkeit, ausgenommen die Fortführung nach Abs 4. -/
  inhaberWeggefallenOhneFortfuehrung : Bool
  /-- Z 4: Betrieb nicht innerhalb der in der Konzession festgesetzten Frist aufgenommen. -/
  nichtRechtzeitigAufgenommen : Bool
  deriving DecidableEq, Repr

/-- § 85 Abs 1: Ist die Konzession erloschen? `none` vor dem 28. Mai 2015.
@key 10012703/p85/abs1 -/
def erloschen (stichtag : Datum) (e : Erloeschen) : Option Bool :=
  if Datum.lt stichtag ⟨2015, 5, 28⟩ then none
  else some (e.zeitAbgelaufen || e.zurueckgelegt || e.inhaberWeggefallenOhneFortfuehrung || e.nichtRechtzeitigAufgenommen)

/-- Beispiele: jeder Grund allein genügt. -/
theorem erloeschen_gruende :
    erloschen ⟨2026, 7, 1⟩ ⟨true, false, false, false⟩ = some true ∧ erloschen ⟨2026, 7, 1⟩ ⟨false, true, false, false⟩ = some true ∧
    erloschen ⟨2026, 7, 1⟩ ⟨false, false, true, false⟩ = some true ∧ erloschen ⟨2026, 7, 1⟩ ⟨false, false, false, true⟩ = some true ∧
    erloschen ⟨2026, 7, 1⟩ ⟨false, false, false, false⟩ = some false ∧ erloschen ⟨2015, 5, 27⟩ ⟨true, true, true, true⟩ = none := by
  decide

/-- § 85 Abs 2 Z 2: Ist am Tag `stichtag` wegen der Mahnungen zu widerrufen? Zwischen den Mahnungen und nach der zweiten
liegen wenigstens 28 Tage, und der Konzessionsinhaber kommt den Pflichten weiter nicht nach (`pflichtWeiterVerletzt`: §§ 83
oder 84 nicht erfüllt, Auskünfte nach § 87 nicht erteilt oder Mitwirkung nach § 87a Abs 3 verweigert). `none` vor dem
28. Mai 2015. Vor dem 1. Jänner 2000 liegende erste Mahnungen beurteilt das Modell nicht (`none`). Lesart: Am 28. Tag danach ist
der Zeitraum erfüllt.
@key 10012703/p85/abs2/z2 -/
def mahnungenGenuegen (mahnung1 mahnung2 stichtag : Datum) (pflichtWeiterVerletzt : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2015, 5, 28⟩ then none
  else if Datum.lt mahnung1 ⟨2000, 1, 1⟩ then none
  else some (Wertung.und
    (Wertung.ofBool (decide (mahnung1.toTag + 28 ≤ mahnung2.toTag) && decide (mahnung2.toTag + 28 ≤ stichtag.toTag)))
    pflichtWeiterVerletzt)

/-- Beispiele: 27 und 28 Tage zwischen und nach den Mahnungen, mit und ohne fortdauernde Pflichtverletzung. -/
theorem mahnungen_grenzen :
    mahnungenGenuegen ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 4, 26⟩ .ja = some .ja ∧
    mahnungenGenuegen ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 4, 26⟩ .nein = some .nein ∧
    mahnungenGenuegen ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 4, 26⟩ .offen = some .offen ∧
    mahnungenGenuegen ⟨2026, 3, 1⟩ ⟨2026, 3, 28⟩ ⟨2026, 4, 26⟩ .ja = some .nein ∧
    mahnungenGenuegen ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ ⟨2026, 4, 25⟩ .offen = some .nein ∧
    mahnungenGenuegen ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ ⟨2015, 5, 27⟩ .ja = none ∧
    mahnungenGenuegen ⟨1999, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ .ja = none ∧
    mahnungenGenuegen ⟨2015, 1, 1⟩ ⟨2015, 2, 1⟩ ⟨2015, 5, 28⟩ .ja = some .ja ∧
    mahnungenGenuegen ⟨2000, 1, 1⟩ ⟨2000, 2, 1⟩ ⟨2026, 7, 1⟩ .ja = some .ja ∧
    mahnungenGenuegen ⟨1999, 12, 31⟩ ⟨2000, 2, 1⟩ ⟨2026, 7, 1⟩ .ja = none := by decide

/-- § 85 Abs 2 Z 3: Wird am Tag `tag` länger als zwei Jahre keine Dienstleistung erbracht? Gerechnet ab der letzten
Dienstleistung. `none` vor dem 28. Mai 2015.
@key 10012703/p85/abs2/z3 -/
def ruhtZuLange (letzteLeistung stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2015, 5, 28⟩ then none else some (Datum.lt (letzteLeistung.plusJahre 2) stichtag)

/-- Beispiele: am zweiten Jahrestag noch nicht, am Tag danach schon. -/
theorem schfg_ruhen_grenzen :
    ruhtZuLange ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = some false ∧ ruhtZuLange ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = some true ∧
    ruhtZuLange ⟨2012, 1, 1⟩ ⟨2015, 5, 27⟩ = none := by decide

/-- § 85 Abs 4 SchFG: Darf ein erbberechtigtes Kind nach dem rechtskräftigen Ende des Verlassenschaftsverfahrens die Konzession
ausüben? Voraussetzung: Anzeige binnen eines Jahres nach dem Tod und das Kind hat am Tag `tag` das 24. Lebensjahr noch nicht
vollendet. Ohne Anzeige offen, solange das Jahr läuft, danach nein. Die weiteren Erfordernisse (Betriebsführer, wenn § 78
nicht erfüllt ist, § 85 Abs 4 Satz 2) sind die Eingabe `erfordernisse`: Sie ist auch dann nötig, wenn Alter und Anzeige passen.
`.offen` vor dem 28. Mai 2015.
@key 10012703/p85/abs4 -/
def kindDarfFortfuehren (geburt tod : Datum) (anzeige : Option Datum) (stichtag : Datum) (erfordernisse : Wertung := .offen) :
    Wertung :=
  if Datum.lt tod ⟨2015, 5, 28⟩ then .offen
  else if vollendetAmAnfang geburt stichtag 24 then .nein
  else match anzeige with
    | some a => if Datum.le a (tod.plusJahre 1) then erfordernisse else .nein
    | none => if Datum.le stichtag (tod.plusJahre 1) then .offen else .nein

/-- Ab dem 24. Geburtstag nie mehr. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem kind_ab_vierundzwanzig_nein (g tod tag : Datum) (a : Option Datum) (ht : Datum.lt tod ⟨2015, 5, 28⟩ = false)
    (h : vollendetAmAnfang g tag 24 = true) (e : Wertung) : kindDarfFortfuehren g tod a tag e = .nein := by
  simp [kindDarfFortfuehren, ht, h]

/-- Beispiel zum Satz. -/
example := kind_ab_vierundzwanzig_nein ⟨2002, 7, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ none (by decide) (by decide) .ja

/-- Beispiele: Geburtstag, Anzeige am letzten Tag und einen Tag danach, ohne Anzeige vor und nach dem Jahr. -/
theorem fortfuehrung_grenzen :
    kindDarfFortfuehren ⟨2002, 7, 2⟩ ⟨2026, 1, 1⟩ (some ⟨2027, 1, 1⟩) ⟨2026, 7, 1⟩ .ja = .ja ∧
    kindDarfFortfuehren ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2027, 1, 1⟩) ⟨2026, 7, 1⟩ = .offen ∧
    kindDarfFortfuehren ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2027, 1, 1⟩) ⟨2026, 7, 1⟩ .nein = .nein ∧
    kindDarfFortfuehren ⟨2002, 7, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2027, 1, 1⟩) ⟨2026, 7, 1⟩ = .nein ∧
    kindDarfFortfuehren ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2027, 1, 2⟩) ⟨2027, 2, 1⟩ = .nein ∧
    kindDarfFortfuehren ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ none ⟨2027, 1, 1⟩ = .offen ∧
    kindDarfFortfuehren ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ none ⟨2027, 1, 2⟩ = .nein ∧
    kindDarfFortfuehren ⟨2010, 1, 1⟩ ⟨2015, 5, 27⟩ none ⟨2016, 1, 1⟩ = .offen := by decide

/-- § 78 Abs 2 Z 1 SchFG: letzter Tag, bis zu dem der Betrieb nach dem Ausscheiden des Betriebsleiters längstens ohne
genehmigten Nachfolger weiter ausgeübt werden darf. `none` vor dem 24. Juli 2025.
@key 10012703/p78/abs2/z1 -/
def ohneBetriebsleiterBis (ausscheiden : Datum) : Option Datum :=
  if Datum.lt ausscheiden ⟨2025, 7, 24⟩ then none else some (ausscheiden.plusMonate 1)

/-- Beispiele. -/
theorem betriebsleiter_grenzen :
    ohneBetriebsleiterBis ⟨2026, 3, 15⟩ = some ⟨2026, 4, 15⟩ ∧ ohneBetriebsleiterBis ⟨2026, 1, 31⟩ = some ⟨2026, 2, 28⟩ ∧
    ohneBetriebsleiterBis ⟨2025, 7, 23⟩ = none := by decide

/-! ### Bewusst offen gelassene Stellen

* @nicht-modelliert p75/abs1: Offene Lücke: Konzessionspflicht auf den Gewässern des § 74
* @nicht-modelliert p76/abs1/z2: Ausnahme für ausländische Unternehmen; nicht modelliert.
* @nicht-modelliert p76/abs1/z3: Kabotage nach der Verordnung (EWG) Nr. 3921/91; nicht modelliert.
* @nicht-modelliert p76/abs1/z5: Ausnahme für ausländische Unternehmen; nicht modelliert.
* @nicht-modelliert p78/abs2/satz1: Einleitungssatz der weiteren Voraussetzungen.
* @nicht-modelliert p78/abs2/z2: Finanzielle Leistungsfähigkeit selbst nicht modelliert; `finanziellAusgeschlossen` prüft nur den Ausschluss nach § 81 Abs 1.
* @nicht-modelliert p78/abs2/z5: Zustimmung des über ein Privatgewässer Verfügungsberechtigten.
* @nicht-modelliert p83/abs5/satz3: Vorzulegende Nachweise bei der Meldung der Aufnahme.
* @nicht-modelliert p85/abs2/satz1: Einleitungssatz des Widerrufs; gerechnet sind die Z 2 und 3.
* @nicht-modelliert p85/abs2/z1: Wegfall eines Erfordernisses nach § 78; diese sind nicht vollständig modelliert.
* @nicht-modelliert p85/abs2/z4: Fehlen eines nach Abs 4 erforderlichen Betriebsführers.
* @nicht-modelliert p76/abs3: Offene Lücke: Anzeige des Werkverkehrs
* @nicht-modelliert p76/abs3a: Offene Lücke: Anzeige der Schulung, Frist von zwei Wochen
* @nicht-modelliert p76/abs3b: Offene Lücke: Anzeige des Rafting, Frist von zwei Wochen
* @nicht-modelliert p76/abs3c: Offene Lücke: Prüfung und Untersagung durch die Behörde
* @nicht-modelliert p76/abs4: Offene Lücke: Grenzen der Ausnahme für ausländische Unternehmen
* @nicht-modelliert p78/abs1: Offene Lücke: persönliche Voraussetzungen und Anteilsverhältnisse
* @nicht-modelliert p78/abs3: Offene Lücke: nur teilweise abgebildet, als Eingabe nurAbs2Z5 bei der finanziellen Leistungsfähigkeit
* @nicht-modelliert p78/abs4: Gleichstellung der Gebietskörperschaften als Gesellschafter, gehört zum nicht abgebildeten Abs 1
* @nicht-modelliert p78/abs5: Offene Lücke: Gleichstellung bei der finanziellen Leistungsfähigkeit
* @nicht-modelliert p79/abs2: Offene Lücke: Nachweise der Verlässlichkeit, Frist von einem Jahr
* @nicht-modelliert p79/abs3: Offene Lücke: Nachweise nicht älter als drei Monate
* @nicht-modelliert p79/abs4: Offene Lücke: Nachsicht vom Ausschluss
* @nicht-modelliert p81/abs2: Beispiele für Nachweise
* @nicht-modelliert p81/abs3: Offene Lücke: Nachweise nicht älter als drei Monate
* @nicht-modelliert p83/abs1: Ermessen der Behörde zu Zahl, Art und Tragfähigkeit der Fahrzeuge
* @nicht-modelliert p83/abs2: Ermessen der Behörde zu Einschränkungen und Auflagen
* @nicht-modelliert p83/abs3: Offene Lücke: Anforderungen an die verwendeten Fahrzeuge
* @nicht-modelliert p83/abs4: Offene Lücke: erforderliche Schifffahrtsanlagen
-/

end AustrianLawLean.SchFG.Konzession

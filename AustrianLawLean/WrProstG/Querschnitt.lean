/-!
# Wiener Prostitutionsgesetz 2011 (Querschnitt: Alter, Meldung, Fristen, Straßenprostitution, Strafrahmen)

Fassung: RIS, Wiener Prostitutionsgesetz 2011 (WPG 2011), LGBl. Nr. 24/2011 zuletzt geändert durch
LGBl. Nr. 8/2023, abgefragt am 15. Dezember 2026. Gesetzesnummer 20000170. Dokumentnummern der
zitierten Bestimmungen: § 2 LWI40016023, § 4 LWI40016024, § 5 LWI40016025, § 7 LWI40016027,
§ 9 LWI40016029, § 14 LWI40016034, § 17 LWI40016036.

§ 4 Abs 1 lit a WPG 2011: „(1) Prostitution darf nicht ausgeübt werden von a) minderjährigen Personen;
b) Personen, gegen deren Prostitutionsausübung pflegschaftsbehördliche Bedenken bestehen; c) Personen,
die die gesundheitspolizeilichen Voraussetzungen […] nicht erfüllen.“

§ 5 Abs 3 WPG 2011: „Personen, die Prostitution ausüben, haben unbeschadet bundesgesetzlicher
Verpflichtungen der Behörde alle Änderungen von Daten gemäß Abs. 1 binnen einer Woche anzuzeigen.“

§ 7 Abs 2 lit c bis f WPG 2011 (Auszug): „[…] c) binnen einer Woche die Änderung der Zustelladresse
[…]; d) binnen einer Woche nach dem Ausscheiden einer betrieblichen Geschäftsführerin oder eines
betrieblichen Geschäftsführers […]; e) binnen zwei Wochen Änderungen der in § 8 Abs. 2 lit. b)
genannten Personen; f) binnen zwei Wochen Änderungen der Personendaten […]“

§ 7 Abs 3a Satz 1 WPG 2011: „Die Betreiberin oder der Betreiber kann die gemäß Abs. 2 lit. g) angezeigte
Änderung vornehmen, sofern die Behörde diese nicht binnen einer Frist von vier Wochen ab Einlangen
bescheidmäßig untersagt.“

§ 9 Abs 2 lit a und Abs 3 WPG 2011: „(2) Die Straßenprostitution ist unzulässig a) innerhalb von Wohngebieten (§ 2 Abs. 8); b) auf Flächen, die als Friedhöfe oder Haltestellenbereiche öffentlicher Verkehrsmittel verwendet werden; c) im Bereich einer Beschränkung gemäß § 10. (3) Die Behörde (§ 3 Abs. 3) kann durch Verordnung Ausnahmen von den Verboten des Abs. 2 bestimmen (Erlaubniszonen für Straßenprostitution) […]“

§ 17 Abs 4 WPG 2011 (Auszug): „[…] begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis
800 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Tagen, im Wiederholungsfall mit
einer Geldstrafe bis 1.600 Euro […], zu bestrafen.“ Die Tatbestände: a) entgegen den Beschränkungen des
§ 4 Abs. 1; b) ohne dass eine Meldung gemäß § 5 Abs. 1, 3 oder 7 vorliegt; c) an verbotenen Orten (§ 6 Abs 1 lit a oder c).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH Ra 2024/03/0002, 25. Juni 2025, ECLI:AT:VWGH:2025:RA2024030002.L08 (zu § 14 Abs 1 WPG 2011):
  Die Schließung setzt „der bloße Verdacht einer bestimmten Verwaltungsübertretung“ voraus. Der Satz
  geht über den Wortlaut („begründeter Verdacht“) hinaus und ist deshalb eine Auslegung, kein
  Gesetzessatz. Das Modell bildet ihn nicht ab (siehe `## Nicht modelliert`).
* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und
  „Bordellbewilligung“ (VwGH, LVwG). Zu § 4, § 5, § 7 und § 17 WPG 2011 kein Rechtssatz im Ergebnis.

## Befunde

* **Drei Verbotsgründe für die Ausübung (§ 4 Abs 1), jeder für sich ausreichend:** Minderjährigkeit,
  pflegschaftsbehördliche Bedenken und fehlende gesundheitspolizeiliche Voraussetzungen. Die Grenze
  liegt bei 18 vollendeten Lebensjahren (`ausuebungVerboten_grenze`); der Tag der Vollendung ist nicht
  modelliert.
* **Eine Woche für die Änderungsanzeige der Ausübenden, zwei Wochen für Betreiber:** § 5 Abs 3 verlangt
  eine Woche, § 7 Abs 2 lit e und f zwei Wochen. Das Modell prüft beide Fristen am Tag 7 und Tag 14
  (`frist_eine_woche_grenze`, `frist_zwei_wochen_grenze`).
* **Der Wiederholungszuschlag ist nicht einheitlich:** Die Höchststrafe wird bei „Minderjährigkeit“ und
  bei „ohne Meldung“ verdoppelt (800 auf 1.600), beim Betrieb ohne rechtskräftige Kenntnisnahme aber
  nur von 7.000 auf 10.000 (`betrieb_nicht_verdoppelt`).
* **Straßenprostitution ist zulässig, solange kein Verbot des § 9 Abs 2 greift** (Wohngebiet, Friedhof, Haltestelle,
  Beschränkung nach § 10). Eine Erlaubniszone nach § 9 Abs 3 hebt die Verbote auf; das Modell nimmt sie als
  Tatsache (`erlaubniszone`) und prüft ihre Voraussetzungen nicht.

## Nicht modelliert

* § 2 Abs 8 (Wohngebiet über den Flächenwidmungsplan) ist Tatsache im Modell; die Flächenwidmung wird
  nicht hergeleitet.
* § 5 (Meldeverfahren, Beratung, Löschung), § 6 und § 7 Abs 1 bis 3b (Lokalbewilligung, Kenntnisnahme,
  Änderungsanzeigen samt Pläne und Ziviltechnikerbestätigung), § 8 (Betreiberprüfung), § 10 Abs 1
  (zeitliche und örtliche Beschränkungen), § 11 bis § 14 (Aufträge, Untersagung, Schließung), § 15
  (Befugnisse), § 17 Abs 1 bis 3, 5 bis 12 außer den modellierten Höchstsätzen.
* Die Schließungsfrist von einem Monat (§ 14 Abs 2) und die Wiederholungsregeln des VStG.
* Der Verzicht auf Strafe bei Anbahnung im Fahrzeug (§ 17 Abs 9a) und der Strafverzicht für 14- bis 17-Jährige
  nach § 17 Abs 8 (Beratungsgespräch; bei Nichtteilnahme Geldstrafe bis 200 Euro). `Delikt.minderjaehrig` gibt
  die Höchststrafe ohne diesen Strafverzicht an.
* § 17 Abs 4 lit c (Gebäude mit verbotener Ausübung nach § 6 Abs 1 lit a oder c) und Abs 4a (Werbung nach § 10 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrProstG

/-- § 4 Abs 1 lit a WPG 2011 mit § 21 Abs 2 ABGB: minderjährig ist, wer das 18. Lebensjahr noch nicht
vollendet hat. Eingabe ist die Zahl der vollendeten Lebensjahre (Tatsache). -/
def minderjaehrig (vollendeteJahre : Nat) : Bool := decide (vollendeteJahre < 18)

/-- § 4 Abs 1 WPG 2011: die Ausübung ist verboten bei Minderjährigkeit (lit a), pflegschaftsbehördlichen
Bedenken (lit b) oder fehlenden gesundheitspolizeilichen Voraussetzungen (lit c). Alle drei Eingaben sind
Tatsachen ohne Voreinstellung. -/
def ausuebungVerboten (vollendeteJahre : Nat) (pflegschaftsBedenken gesundheitlichUnzulaessig : Bool) : Bool :=
  minderjaehrig vollendeteJahre || pflegschaftsBedenken || gesundheitlichUnzulaessig

/-- Grenze § 4 Abs 1 lit a: am 17. Geburtstag noch minderjährig, am 18. nicht mehr (nur diese Eigenschaft
gerechnet). -/
theorem ausuebungVerboten_grenze :
    ausuebungVerboten 17 false false = true ∧ ausuebungVerboten 18 false false = false := by decide

/-- Nicht-Leerheit: Pflegschaftsbedenken allein genügen, auch bei volljährigen Personen. -/
example : ausuebungVerboten 30 true false = true := by decide

/-- § 5 Abs 3 WPG 2011: Änderungen binnen einer Woche anzeigen. Lesart: eine Woche sind sieben Tage nach
dem Tag der Änderung, der siebte Tag ist der letzte; eine Verschiebung auf den nächsten Werktag ist nicht
modelliert. -/
def aenderungAnzeigeRechtzeitig (tageNachAenderung : Nat) : Bool := decide (tageNachAenderung ≤ 7)

theorem frist_eine_woche_grenze :
    aenderungAnzeigeRechtzeitig 7 = true ∧ aenderungAnzeigeRechtzeitig 8 = false := by decide

/-- § 7 Abs 2 lit c und d WPG 2011: binnen einer Woche. -/
def betreiberAnzeigeWoche (tage : Nat) : Bool := decide (tage ≤ 7)

/-- Nicht-Leerheit: auch die Wochenfrist der Betreiber (§ 7 Abs 2 lit c, d) wird rechtzeitig eingehalten. -/
example : betreiberAnzeigeWoche 7 = true := by decide

/-- § 7 Abs 2 lit e und f WPG 2011: binnen zwei Wochen (14 Tage). -/
def betreiberAnzeigeZweiWochen (tage : Nat) : Bool := decide (tage ≤ 14)

theorem frist_zwei_wochen_grenze :
    betreiberAnzeigeZweiWochen 14 = true ∧ betreiberAnzeigeZweiWochen 15 = false ∧
    betreiberAnzeigeWoche 14 = false := by decide

/-- § 7 Abs 3a Satz 1 WPG 2011 (Lesart): Die angezeigte Änderung darf vorgenommen werden, wenn die Behörde
sie nicht binnen vier Wochen (28 Tage) ab Einlangen bescheidmäßig untersagt hat. Der Wortlaut lässt offen,
ob vor Ablauf der vier Wochen begonnen werden darf; das Modell verlangt den Ablauf der Frist. -/
def aenderungDarfBegonnen (tageSeitEinlangen : Nat) (untersagt : Bool) : Bool :=
  !untersagt && decide (28 ≤ tageSeitEinlangen)

theorem aenderung_grenze :
    aenderungDarfBegonnen 28 false = true ∧ aenderungDarfBegonnen 27 false = false ∧
    aenderungDarfBegonnen 28 true = false := by decide

/-- Art der Verwaltungsübertretung nach § 17 WPG 2011, mit der Höchststrafe in Euro (je nach
Wiederholung). Eine Auswahl der Tatbestände; die übrigen Absätze des § 17 stehen unter `## Nicht modelliert`. -/
inductive Delikt where
  /-- § 17 Abs 4 lit a: Ausübung trotz Verbot des § 4 Abs 1 (hier: Minderjährigkeit). -/
  | minderjaehrig
  /-- § 17 Abs 4 lit b: ohne Meldung nach § 5 Abs 1, 3 oder 7. -/
  | ohneMeldung
  /-- § 17 Abs 5 lit a: außerhalb eines erlaubten Bereichs. Das Gesetz nennt keine Wiederholungsstufe. -/
  | ausserhalbErlaubt
  /-- § 17 Abs 3: Freier nimmt entgegen § 16 Kontakt auf. Keine Wiederholungsstufe. -/
  | freierKontakt
  /-- § 17 Abs 2 lit a: Betrieb ohne rechtskräftige Kenntnisnahme nach § 7 Abs 3. -/
  | betriebOhneKenntnis
  /-- § 17 Abs 6 lit a: Anzeige nach § 7 Abs 2 lit a bis f nicht fristgerecht. -/
  | anzeigeUnterlassen
  deriving DecidableEq, Repr

/-- Höchststrafe in Euro. `wiederholt` ist die Tatsache, ob eine frühere Strafe rechtskräftig ist. -/
def Delikt.hoechststrafe : Delikt → (wiederholt : Bool) → Nat
  | .minderjaehrig, false => 800
  | .minderjaehrig, true => 1600
  | .ohneMeldung, false => 800
  | .ohneMeldung, true => 1600
  | .ausserhalbErlaubt, _ => 500
  | .freierKontakt, _ => 500
  | .betriebOhneKenntnis, false => 7000
  | .betriebOhneKenntnis, true => 10000
  | .anzeigeUnterlassen, false => 3500
  | .anzeigeUnterlassen, true => 7000

/-- Die Wiederholung senkt nie die Höchststrafe. -/
theorem wiederholung_nie_niedriger (d : Delikt) :
    d.hoechststrafe false ≤ d.hoechststrafe true := by
  cases d <;> decide

/-- Nicht-Leerheit: beim Betrieb ohne Kenntnisnahme steigt die Höchststrafe im Wiederholungsfall. -/
example : Delikt.betriebOhneKenntnis.hoechststrafe true = 10000 := by decide

/-- Der Wiederholungszuschlag ist nicht einheitlich: 800 wird verdoppelt auf 1.600, 7.000 nur auf 10.000. -/
theorem betrieb_nicht_verdoppelt :
    Delikt.betriebOhneKenntnis.hoechststrafe true ≠ 2 * Delikt.betriebOhneKenntnis.hoechststrafe false ∧
    Delikt.ohneMeldung.hoechststrafe true = 2 * Delikt.ohneMeldung.hoechststrafe false := by decide

/-- Ort für Straßenprostitution (§ 9 WPG 2011). Alle Felder sind Tatsachen. -/
structure Ort where
  /-- § 2 Abs 8: Wohngebiet. -/
  wohngebiet : Bool
  /-- § 9 Abs 2 lit b: Friedhof oder Haltestellenbereich. -/
  friedhofOderHaltestelle : Bool
  /-- § 9 Abs 2 lit c in Verbindung mit § 10: Beschränkung durch Bescheid. -/
  beschraenkung : Bool
  /-- § 9 Abs 3: Ort liegt in einer Erlaubniszone nach Verordnung. -/
  erlaubniszone : Bool

/-- § 9 Abs 1 bis 3 WPG 2011: Straßenprostitution ist zulässig, wenn kein Verbot des Abs 2 greift oder
eine Erlaubniszone nach Abs 3 den Ort erfasst. Die Verordnung selbst wird nicht geprüft. -/
def Ort.strassenZulaessig (o : Ort) : Bool :=
  !(o.wohngebiet || o.friedhofOderHaltestelle || o.beschraenkung) || o.erlaubniszone

/-- Nicht-Leerheit: in einem Wohngebiet unzulässig, in einer Erlaubniszone zulässig. -/
example : (Ort.mk true false false false).strassenZulaessig = false := by decide
example : (Ort.mk true false false true).strassenZulaessig = true := by decide

/-- Nicht-Leerheit: außerhalb von Wohngebiet, Friedhof und Beschränkung zulässig. -/
example : (Ort.mk false false false false).strassenZulaessig = true := by decide

end AustrianLawLean.WrProstG

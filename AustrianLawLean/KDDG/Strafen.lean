import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NISG.Einstufung

/-!
# KDD-G: Strafrahmen, Zwangsgeld und Außerkrafttreten des KoPl-G (§§ 5, 6, 10 KDD-G)

Das Kommunikationsplattformen-Gesetz (KoPl-G) ist seit 17. Februar 2024 außer Kraft (§ 10 Abs 1 KDD-G). An seine Stelle trat das Koordinator-für-digitale-Dienste-Gesetz (KDD-G), das die
Verordnung (EU) 2022/2065 (Gesetz über digitale Dienste, DSA) durchführt. Dieses Paket modelliert deshalb das KDD-G, nicht das KoPl-G (Verzeichnis KDDG statt KoPlG).

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Koordinator-für-digitale-Dienste-Gesetz (KDD-G, BGBl. I Nr. 182/2023, Artikel 1 des DSA-Begleitgesetzes,
Gesetzesnummer 20012478): § 5 (`NOR40258862`), § 6 (`NOR40258863`), § 10 (`NOR40258867`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten 2. Jänner 2027 und 1. Jänner 2030
liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 5 Abs 1 KDD-G (Einleitung):** „Wer als Anbieter eines Vermittlungsdienstes 1. entgegen Art. 9 Abs. 1 der Verordnung nicht unverzüglich die Behörde, die die Anordnung zum Vorgehen gegen bestimmte
  rechtswidrige Inhalte erlassen hat, oder eine andere in dieser Anordnung genannte Behörde über die Ausführung der Anordnung informiert, […] begeht eine Verwaltungsübertretung und ist gemäß § 6 zu bestrafen.“
* **§ 6 Abs 1 KDD-G:** „Wer eine der in § 5 genannten Verwaltungsübertretungen begeht, ist von der KommAustria 1. soweit sich diese Verwaltungsübertretung auf a) die Bereitstellung unrichtiger,
  unvollständiger oder irreführender Informationen, b) die Unterlassung einer Antwort oder der Berichtigung unrichtiger, unvollständiger oder irreführender Informationen oder c) die Nichtduldung einer
  Nachprüfung bezieht, mit einer Geldstrafe in Höhe von bis zu 1 % des jährlichen Einkommens oder weltweiten Jahresumsatzes des betreffenden Anbieters von Vermittlungsdiensten oder der betreffenden anderen
  Person im vorangegangenen Geschäftsjahr, 2. in allen anderen Fällen mit einer Geldstrafe in Höhe von bis zu 6 % des weltweiten Jahresumsatzes dieses Anbieters von Vermittlungsdiensten im
  vorangegangenen Geschäftsjahr zu bestrafen.“
* **§ 6 Abs 2 Satz 2 und 3 KDD-G:** „Zudem hat die KommAustria gemäß Art. 51 Abs. 2 lit. d in Verbindung mit Art. 52 Abs. 4 der Verordnung eine Geldstrafe als Zwangsgeld von bis zu 5 % des durchschnittlichen
  weltweiten Tagesumsatzes oder der durchschnittlichen weltweiten Tageseinnahmen im vorangegangenen Geschäftsjahr für jeden Tag der Nichtbefolgung von einem in diesem Bescheid genannten Datum an anzudrohen.
  Kommt der Anbieter von Vermittlungsdiensten oder die betreffende andere Person einer derartigen Aufforderung nicht fristgerecht nach, so hat die KommAustria die Geldstrafe als Zwangsgeld mit Bescheid zu verhängen.“
* **§ 6 Abs 5 KDD-G:** „Für Geldstrafen wegen Pflichtverstößen, die von Anbietern von Vermittlungsdiensten ohne Niederlassung in der Europäischen Union begangen wurden, haftet der in Österreich ansässige
  gesetzliche Vertreter gemäß Art. 13 Abs. 3 der Verordnung.“
* **§ 6 Abs 6 KDD-G:** „Die nach diesem Bundesgesetz verhängten Geldstrafen fließen dem Bund zu. Insgesamt ist der RTR-GmbH jährlich die Hälfte der Summe der verhängten Geldstrafen als finanzieller
  Beitrag zur Erfüllung der in diesem Bundesgesetz vorgesehenen Aufgaben zu überweisen.“
* **§ 10 Abs 1 KDD-G:** „Dieses Bundesgesetz tritt mit 17. Februar 2024 in Kraft. Gleichzeitig tritt das Bundesgesetz über Maßnahmen zum Schutz der Nutzer auf Kommunikationsplattformen
  (Kommunikationsplattformen-Gesetz – KoPl-G), BGBl. I Nr. 151/2020, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 112/2023, außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KDD-G"` (VwGH, VfGH, BVwG): je 0 Treffer. Keine Rechtsprechung zum KDD-G. Zum alten KoPl-G gibt es zwei VwGH-Rechtssätze (Ro 2021/03/0032, Ra 2022/03/0111; beide zum
Feststellungsverfahren nach § 1 Abs 5 KoPl-G 2021) und zwölf Treffer beim BVwG; sie betreffen nicht die hier modellierten Paragraphen des KDD-G und werden nicht zitiert.

## Befunde

* **Zwei Rahmen je nach Gegenstand (`rahmen_information_ein_prozent`, `rahmen_sonst_sechs_prozent`):** Für unrichtige Informationen, unterlassene Antworten und nicht geduldete Nachprüfungen gilt bis zu 1 % des jährlichen Einkommens oder
  weltweiten Jahresumsatzes, für alle anderen Verstöße nach § 5 bis zu 6 % des weltweiten Jahresumsatzes. Der Rahmen ist ein Höchstbetrag („bis zu“), die Strafe im Einzelfall folgt aus § 6 Abs 4 (nicht modelliert).
* **Das Zwangsgeld rechnet pro Tag der Nichtbefolgung (`zwangsgeld_beispiel`):** bis zu 5 % des durchschnittlichen weltweiten Tagesumsatzes für jeden Tag ab dem im Bescheid genannten Datum; das Modell rechnet in Cent mit einer einzigen
  Abrundung (`zwangsgeldHoechstens`).
* **Das KoPl-G galt bis einschließlich 16. Februar 2024 (`kopl_g_bis_16_2_2024`):** § 10 Abs 1 setzt das KDD-G am 17. Februar 2024 in Kraft und das KoPl-G gleichzeitig außer Kraft; der 17. Februar 2024 ist der erste Tag des KDD-G.
* **Die Hälfte der Geldstrafen geht jährlich an die RTR-GmbH (`rtr_anteil_beispiel`):** Die Strafen selbst fließen dem Bund zu.

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* **Bemessungsgrundlage des 1 %-Rahmens:** jährliches Einkommen oder weltweiter Jahresumsatz: Das Gesetz sagt (anders als § 45 Abs 2 NISG 2026) nicht, dass der höhere Betrag gilt; das Modell nimmt eine einzige Bemessungsgrundlage als Parameter und rechnet nicht selbst die höhere aus.
* **Tagesumsatz:** durchschnittlicher weltweiter Tagesumsatz = Jahresumsatz geteilt durch die Zahl der Tage des vorangegangenen Geschäftsjahres (365 oder 366); das Gesetz sagt es nicht ausdrücklich. Gerechnet wird `Umsatz * 5 * Tage / (Tage des Geschäftsjahrs * 100)` mit einer Abrundung am Ende (weniger als ein Cent Unterschied).
* **„Für jeden Tag der Nichtbefolgung von einem in diesem Bescheid genannten Datum an“:** Das Modell zählt den im Bescheid genannten Tag und den Tag der Beurteilung mit (`tageDerNichtbefolgung`); das Gesetz regelt das nicht ausdrücklich.
* **Rundung der Hälfte (Abs 6):** Das Gesetz sagt nicht, wie bei ungerader Centzahl gerundet wird; das Modell rundet ab (`rtrAnteil`).

## Nicht modelliert

* Die rund siebzig einzelnen Tatbestände des § 5 Abs 1 bis 7 (je ein Verstoß gegen einen Artikel der Verordnung): Sie sind nur nach ihrem Gegenstand in zwei Rahmen eingeteilt (`Gegenstand`); welcher Tatbestand erfüllt ist, setzt das Modell voraus.
* Die Zuständigkeit der KommAustria (§ 2), die Bemessung nach § 6 Abs 4 (acht Umstände), die Schätzung des Umsatzes (Abs 3), die Haftung des gesetzlichen Vertreters (Abs 5, nur genannt), die Einschränkung des Zugangs
  (§ 4: Antrag beim Bundesverwaltungsgericht, Entscheidung binnen zwei Monaten), die Löschung personenbezogener Daten (§ 3 Abs 2), die Übergangsregel für am 16. Februar 2024 anhängige Verfahren (§ 10 Abs 2).
* Die Verordnung (EU) 2022/2065 selbst (Pflichten der Anbieter), Art 52 und Art 74 der Verordnung (Obergrenzen des Unionsrechts).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KDDG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.NISG.Einstufung (euro)

/-! ## Rahmen der Geldstrafe (§ 6 Abs 1) -/

/-- Gegenstand der Verwaltungsübertretung nach § 5, soweit § 6 Abs 1 danach unterscheidet. -/
inductive Gegenstand where
  /-- § 6 Abs 1 Z 1 lit a: Bereitstellung unrichtiger, unvollständiger oder irreführender Informationen. -/
  | unrichtigeInformation
  /-- § 6 Abs 1 Z 1 lit b: Unterlassung einer Antwort oder der Berichtigung. -/
  | unterlasseneAntwort
  /-- § 6 Abs 1 Z 1 lit c: Nichtduldung einer Nachprüfung. -/
  | nachpruefungNichtGeduldet
  /-- § 6 Abs 1 Z 2: alle anderen Verstöße nach § 5. -/
  | sonstigerVerstoss
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent: 1 % für die Gegenstände der Z 1 (Bemessungsgrundlage: jährliches Einkommen oder weltweiter Jahresumsatz), sonst 6 % des weltweiten Jahresumsatzes
    (Z 2). Auf ganze Cent abgerundet. -/
def hoechststrafe (g : Gegenstand) (basisCent : Nat) : Nat :=
  match g with
  | .unrichtigeInformation => basisCent / 100
  | .unterlasseneAntwort => basisCent / 100
  | .nachpruefungNichtGeduldet => basisCent / 100
  | .sonstigerVerstoss => basisCent * 6 / 100

/-- Weltumsatz 2 Milliarden Euro, unrichtige Information: bis zu 20 Millionen Euro. -/
theorem rahmen_information_ein_prozent :
    hoechststrafe .unrichtigeInformation (euro 2000000000) = euro 20000000 := by
  decide

/-- Weltumsatz 2 Milliarden Euro, sonstiger Verstoß: bis zu 120 Millionen Euro. -/
theorem rahmen_sonst_sechs_prozent :
    hoechststrafe .sonstigerVerstoss (euro 2000000000) = euro 120000000 := by
  decide

/-- Der Rahmen für sonstige Verstöße ist nie niedriger als der für die Informationsverstöße (bei gleicher Grundlage; Hilfssatz). -/
theorem sonstig_nicht_milder (g : Gegenstand) (u : Nat) : hoechststrafe g u ≤ hoechststrafe .sonstigerVerstoss u := by
  cases g <;> simp only [hoechststrafe] <;> omega

/-! ## Zwangsgeld (§ 6 Abs 2) -/

/-- Zahl der Tage der Nichtbefolgung vom im Bescheid genannten Tag `ab` bis zum Tag `bis` (beide eingeschlossen, Lesart); 0, wenn `bis` vor `ab` liegt. -/
def tageDerNichtbefolgung (ab bis : Datum) : Nat :=
  if Datum.le ab bis then bis.toTag - ab.toTag + 1 else 0

/-- Höchstbetrag des Zwangsgelds in Cent: 5 % des durchschnittlichen weltweiten Tagesumsatzes (Jahresumsatz geteilt durch die Tage des Geschäftsjahrs) für jeden Tag der Nichtbefolgung, mit einer Abrundung am Ende. -/
def zwangsgeldHoechstens (jahresumsatzCent tageGeschaeftsjahr tageNichtbefolgt : Nat) : Nat :=
  jahresumsatzCent * 5 * tageNichtbefolgt / (tageGeschaeftsjahr * 100)

/-- Beispiel: Jahresumsatz 10 Milliarden Euro, Geschäftsjahr mit 365 Tagen, 30 Tage Nichtbefolgung: bis zu 41 095 890,41 Euro. -/
theorem zwangsgeld_beispiel :
    zwangsgeldHoechstens (euro 10000000000) 365 30 = 4109589041 := by
  decide

/-- Beispiel: Bescheid nennt den 1. März 2027; am 30. März 2027 sind 30 Tage der Nichtbefolgung zu zählen. -/
theorem tage_nichtbefolgung_beispiel :
    tageDerNichtbefolgung ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = 30 := by
  decide +kernel

/-- Das Zwangsgeld sinkt mit jedem weiteren Tag der Nichtbefolgung nie (schwach monoton; Hilfssatz zu Abs 2: „für jeden Tag“). -/
theorem zwangsgeld_monoton (u t d d' : Nat) (h : d ≤ d') :
    zwangsgeldHoechstens u t d ≤ zwangsgeldHoechstens u t d' := by
  unfold zwangsgeldHoechstens
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-! ## Verteilung der Geldstrafen (§ 6 Abs 6) -/

/-- Die Hälfte der Summe der verhängten Geldstrafen geht jährlich an die RTR-GmbH (abgerundet, Lesart). -/
def rtrAnteil (summeCent : Nat) : Nat := summeCent / 2

/-- Beispiel: Strafen von 3 Millionen Euro im Jahr: 1,5 Millionen Euro an die RTR-GmbH. -/
theorem rtr_anteil_beispiel : rtrAnteil (euro 3000000) = euro 1500000 := by
  decide

/-! ## Außerkrafttreten des KoPl-G (§ 10 Abs 1) -/

/-- Tag des Inkrafttretens des KDD-G und des Außerkrafttretens des KoPl-G: 17. Februar 2024. -/
def koplGAusserKraft : Datum := ⟨2024, 2, 17⟩

/-- Gilt das KoPl-G am Tag `d` noch? Es tritt „gleichzeitig“ mit dem Inkrafttreten des KDD-G am 17. Februar 2024 außer Kraft, gilt also bis einschließlich 16. Februar 2024. -/
def koplGGilt (d : Datum) : Bool := Datum.lt d koplGAusserKraft

/-- Das KoPl-G gilt am 16. Februar 2024 noch, am 17. Februar 2024 nicht mehr. -/
theorem kopl_g_bis_16_2_2024 : koplGGilt ⟨2024, 2, 16⟩ = true ∧ koplGGilt ⟨2024, 2, 17⟩ = false := by
  decide

end AustrianLawLean.KDDG.Strafen

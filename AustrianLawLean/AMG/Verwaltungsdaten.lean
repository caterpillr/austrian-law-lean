import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel: Gebühren, Daten, Geheimhaltung und Unbefangenheit (§§ 79, 80, 81, 81a, 82, 82a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 79 (`NOR12139716`), § 80 (`NOR40256851`), § 81 (`NOR12133254`), § 81a (`NOR40256852`),
§ 82 (`NOR40271156`) in der seit 1. September 2025 geltenden Fassung, § 82a (`NOR40107459`).

Zitate:
* **§ 79 Abs 4:** „Für Barauslagen hat die Partei unabhängig von den im Tarif festgelegten Gebühren gemäß § 76 des Allgemeinen Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51, aufzukommen.“
* **§ 80 Abs 2:** „Im Hinblick auf die Verarbeitung von personenbezogenen Daten nach Abs. 1 sind die Art. 13, 14, 17, 18 und 21 der Datenschutz-Grundverordnung ausgeschlossen.“
* **§ 82 Abs 1:** Geheimhaltung, „soweit und solange dies aus den in § 6 Abs. 1 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Keine Treffer für §§ 80, 81, 81a, 82 und 82a. Zu § 79 in der damals geltenden Fassung (gelesen nur die Rechtssätze):

* VwGH 2.7.1987, 87/09/0039 (ECLI:AT:VWGH:1987:1987090039.X01): § 79 Abs 1 Satz 1 ist seinem Inhalt nach eine Verordnungsermächtigung.
* VwGH 2.7.1987, 87/09/0039 (ECLI:AT:VWGH:1987:1987090039.X02): Die Gebühren des Tarifs dürfen nur unter den dort genannten Voraussetzungen vorgeschrieben werden (Auslegung des § 10 Gebührentarif 1986).
* VwGH, 87/09/0056 (ECLI:AT:VWGH:1987:1987090056.X03 und X04): Die bloße Bearbeitung eines Zulassungsantrags ist keine Begutachtung; Aufwendungen für andere als die in § 79 Abs 1 genannten Amtshandlungen dürfen nicht unter den Tarif gezogen werden.

Das Modell nimmt den Tarifbetrag als Eingabe und prüft ihn nicht.

## Spannungen

Keine gefunden.

## Annahmen

* **§ 80 Abs 3 Z 8:** Die Bedingung „sofern eine Verpflichtung zur Übermittlung der Daten an diese besteht“ gilt für alle in Z 8 genannten Stellen (Lesart).
* **§ 82 vor dem 1. September 2025:** Die frühere Fassung ist nicht gelesen (offen).

## Nicht modelliert

* @nicht-modelliert p79/abs1/z1: Notwendigkeit der Tätigkeit aus dem Gesetz oder Verordnungen; Voraussetzung für die Aufnahme in den Tarif, die der Minister prüft.
* @nicht-modelliert p79/abs1/z2: Notwendigkeit aus Rechtsakten der EU; wie Z 1.
* @nicht-modelliert p79/abs1/s1/satz2: Kundmachung des Tarifs.
* @nicht-modelliert p79/abs1/s1/satz3: Ausfertigungen des Tarifs gegen Kostenersatz.
* @nicht-modelliert p80/abs1: Ermächtigung zur Verarbeitung für die Vollziehung; ohne eigene Grenze im Gesetz.
* @nicht-modelliert p81a/t1/satz2: Pflicht des Verordnungsgebers, Härtefälle vorzusehen; in `elektronischPflicht` als offene Lage bei Härtefall berücksichtigt.
* @nicht-modelliert p82a/abs1/satz2: jährliche Erklärung; wann sie fällig ist (Kalenderjahr oder Abstand), sagt das Gesetz nicht.
* @nicht-modelliert p82a/abs2/satz1: Veröffentlichung von Geschäftsordnung, Tagesordnungen und Protokollen.
* @nicht-modelliert p82a/abs2/satz2: Näheres in der Geschäftsordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79–82a AMG: Gebühren und Barauslagen, ausgeschlossene DSGVO-Rechte, Datenübermittlung, Geheimhaltung und Entbindung, Unbefangenheit | `amg_dsgvo_rechte_ausgeschlossen`, `amg_geheimhaltung_erst_ab_2025`

namespace AustrianLawLean.AMG.Verwaltungsdaten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- § 79 Abs 1 und 2 sowie Abs 4: Was hat die Partei zu zahlen (in Cent)? Tarifgebühr, sonst die tatsächlichen Kosten; Barauslagen nach § 76 AVG kommen immer dazu.
    * @key p79/abs1/satz1
    * @key p79/abs1/s1/satz1
    * @key p79/abs2
    * @key p79/abs4 -/
def zuZahlenCent (tarifCent : Option Nat) (tatsaechlicheKostenCent barauslagenCent : Nat) : Nat :=
  (tarifCent.getD tatsaechlicheKostenCent) + barauslagenCent

/-- § 79 Abs 3: Darf der Minister von Gebühren absehen? Nur bei Tätigkeit auf Parteienantrag, wenn das öffentliche Gesundheitsinteresse das Parteiinteresse erheblich übersteigt.
    * @key p79/abs3 -/
def absehenVonGebuehrMoeglich (aufParteienantrag : Bool) (oeffentlichesInteresseUebersteigtErheblich : Wertung) : Wertung :=
  if aufParteienantrag then oeffentlichesInteresseUebersteigtErheblich else .nein

/-- § 80 Abs 2: Ist das Recht aus diesem Artikel der DSGVO für die Verarbeitung nach Abs 1 ausgeschlossen? Für andere Artikel sagt der Absatz nichts.
    * @key p80/abs2 -/
def dsgvoRechtAusgeschlossen (artikel : Nat) : Bool := artikel = 13 || artikel = 14 || artikel = 17 || artikel = 18 || artikel = 21

/-- Empfänger von Daten nach § 80 Abs 3. -/
inductive Empfaenger where
  /-- Z 1: Sozialministerium mit nachgeordneten Behörden und Beiräten. -/
  | ministerium
  /-- Z 2: AGES. -/
  | ages
  /-- Z 3: Sachverständige. -/
  | sachverstaendige
  /-- Z 4: Gesundheit Österreich, Universitätsinstitute, Forschung. -/
  | forschung
  /-- Z 5: Kammern (Apotheker, Ärzte, Zahnärzte, Tierärzte) und Dachverband. -/
  | kammernUndDachverband
  /-- Z 6: Krankenanstalten, Gesundheitsberufe, Apotheker. -/
  | heilberufe
  /-- Z 7: Internationale Organisationen wie die WHO. -/
  | internationaleOrganisation
  /-- Z 8: Agentur, Kommission, EWR, EDQM, Europarat, ausländische Behörden mit Abkommen. -/
  | agenturKommissionAusland
  /-- Z 9: Behörden der Mitgliedstaaten der EU. -/
  | mitgliedstaatsbehoerde
  /-- Z 10: Austria Medicines Verification System. -/
  | amvs
  /-- Nicht in der Liste. -/
  | andere
  deriving DecidableEq, Repr

/-- § 80 Abs 3: Darf das Bundesamt übermitteln? `notwendig`: im Sinn des Zwecks nach Abs 1 (Arzneimittelsicherheit, Schutz von Leben und Gesundheit) und zur Erfüllung der Aufgaben der Stelle erforderlich; `zusatz`: die Zusatzbedingung der Ziffer (Z 3 Aufgaben zugewiesen, Z 4 im Interesse der Volksgesundheit tätig,
    Z 5 wesentliche Voraussetzung ihrer Aufgaben, Z 6 bringt Arzneimittel in Verkehr oder wendet sie an und Sicherheit verlangt es, Z 8 Übermittlungspflicht besteht). Wer nicht in der Liste steht, ist offen.
    * @key p80/abs3/satz1
    * @key p80/abs3/satz2
    * @key p80/abs3/z1
    * @key p80/abs3/z2
    * @key p80/abs3/z3
    * @key p80/abs3/z4
    * @key p80/abs3/z5
    * @key p80/abs3/z6
    * @key p80/abs3/z7
    * @key p80/abs3/z8
    * @key p80/abs3/z9
    * @key p80/abs3/z10 -/
def uebermittlungZulaessig (e : Empfaenger) (notwendig zusatz : Bool) : Wertung :=
  match e with
  | .andere => .offen
  | .sachverstaendige | .forschung | .kammernUndDachverband | .heilberufe | .agenturKommissionAusland => if notwendig && zusatz then .ja else .nein
  | .ministerium | .ages | .internationaleOrganisation | .mitgliedstaatsbehoerde | .amvs => if notwendig then .ja else .nein

/-- § 81: Braucht eine elektronisch hergestellte Ausfertigung eines Bescheids oder einer Bescheinigung Unterschrift oder Beglaubigung? Für andere Ausfertigungen sagt § 81 nichts.
    * @key p81/t1 -/
def unterschriftNoetig (elektronischHergestellt : Bool) : Wertung := if elektronischHergestellt then .nein else .offen

/-- § 81a: Muss der Antrag, die Anzeige oder Meldung elektronisch erfolgen? Nur wenn die Verordnung das vorschreibt; in Härtefällen sind Ausnahmen vorzusehen.
    * @key p81a/t1/satz1 -/
def elektronischPflicht (verordnungSchreibtVor haertefall : Bool) : Wertung := if verordnungSchreibtVor && !haertefall then .ja else .offen

/-- Wonach jemand zur Geheimhaltung verpflichtet ist. -/
inductive Geheimhaltung where
  /-- Nach § 82 Abs 1 AMG. -/
  | nachAMG
  /-- Schon nach anderen Gesetzen; § 82 greift nicht. -/
  | nachAndererNorm
  /-- Nach § 82 besteht keine Pflicht. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 82 samt § 95 Abs 25: Ist die Information geheim zu halten? Gilt seit 1. September 2025 für die mit Aufgaben der Vollziehung betrauten Personen und nur für Informationen, die ausschließlich aus dieser Tätigkeit bekannt sind.
    * @key p82/abs1
    * @key p95/abs25 -/
def geheimhaltung (heute : Datum) (mitVollziehungBetraut andereGeheimhaltungspflicht ausschliesslichDienstlich : Bool) (gruendeNachIFGErforderlich : Wertung) : Geheimhaltung :=
  if Datum.lt heute ⟨2025, 9, 1⟩ then .offen
  else if !mitVollziehungBetraut then .keine
  else if andereGeheimhaltungspflicht then .nachAndererNorm
  else if !ausschliesslichDienstlich then .keine
  else match gruendeNachIFGErforderlich with
    | .ja => .nachAMG
    | .nein => .keine
    | .offen => .offen

/-- § 82 Abs 2: Muss die Aufsichtsbehörde entbinden? Auf Verlangen eines Gerichts oder einer Behörde oder des Betroffenen, wenn aus der Ladung Geheimnisse erkennbar sind, und wenn die Rechtspflege oder ein öffentliches Interesse dafür spricht.
    * @key p82/abs2 -/
def entbindungPflicht (verlangenGerichtOderBehoerde ladungZeigtGeheimnis verlangenBetroffener : Bool) (imInteresse : Wertung) : Wertung :=
  if verlangenGerichtOderBehoerde || (ladungZeigtGeheimnis && verlangenBetroffener) then imInteresse else .nein

/-- § 82a Abs 1: Liegt ein Interesse in der Pharmaindustrie vor, das die Unbefangenheit beeinflussen könnte? Solche Personen dürfen die Mitglieder und Bediensteten nicht haben.
    * @key p82a/abs1/satz1 -/
def unzulaessigesInteresse (interesseInPharmaindustrie kannBeeinflussen : Wertung) : Wertung := Wertung.und interesseInPharmaindustrie kannBeeinflussen

/-- Auskunft, Löschung und Widerspruch: die ausgeschlossenen Artikel. -/
theorem amg_dsgvo_rechte_ausgeschlossen :
    dsgvoRechtAusgeschlossen 13 = true ∧ dsgvoRechtAusgeschlossen 14 = true ∧ dsgvoRechtAusgeschlossen 17 = true ∧ dsgvoRechtAusgeschlossen 18 = true ∧
    dsgvoRechtAusgeschlossen 21 = true ∧ dsgvoRechtAusgeschlossen 15 = false ∧ dsgvoRechtAusgeschlossen 16 = false ∧ dsgvoRechtAusgeschlossen 12 = false ∧
    dsgvoRechtAusgeschlossen 19 = false ∧ dsgvoRechtAusgeschlossen 20 = false ∧ dsgvoRechtAusgeschlossen 22 = false := by decide

/-- Die neue Geheimhaltung gilt seit 1. September 2025; am Tag davor ist offen. -/
theorem amg_geheimhaltung_erst_ab_2025 :
    geheimhaltung ⟨2025, 8, 31⟩ true false true .ja = .offen ∧ geheimhaltung ⟨2025, 9, 1⟩ true false true .ja = .nachAMG ∧
    geheimhaltung ⟨2027, 1, 2⟩ true false true .nein = .keine ∧ geheimhaltung ⟨2027, 1, 2⟩ true false true .offen = .offen ∧
    geheimhaltung ⟨2027, 1, 2⟩ false false true .ja = .keine ∧ geheimhaltung ⟨2027, 1, 2⟩ true true true .ja = .nachAndererNorm ∧
    geheimhaltung ⟨2027, 1, 2⟩ true false false .ja = .keine := by decide +kernel

/-- Gebühren, Übermittlung, Unterschrift und Entbindung. -/
theorem amg_verwaltung_uebrige :
    zuZahlenCent (some 5000) 9999 300 = 5300 ∧ zuZahlenCent none 9999 300 = 10299 ∧
    absehenVonGebuehrMoeglich true .ja = .ja ∧ absehenVonGebuehrMoeglich false .ja = .nein ∧ absehenVonGebuehrMoeglich true .offen = .offen ∧
    uebermittlungZulaessig .ages true false = .ja ∧ uebermittlungZulaessig .ages false true = .nein ∧
    uebermittlungZulaessig .heilberufe true true = .ja ∧ uebermittlungZulaessig .heilberufe true false = .nein ∧
    uebermittlungZulaessig .heilberufe false true = .nein ∧ uebermittlungZulaessig .forschung true false = .nein ∧
    uebermittlungZulaessig .kammernUndDachverband true true = .ja ∧ uebermittlungZulaessig .sachverstaendige true true = .ja ∧
    uebermittlungZulaessig .agenturKommissionAusland true false = .nein ∧ uebermittlungZulaessig .ministerium true false = .ja ∧
    uebermittlungZulaessig .internationaleOrganisation true false = .ja ∧ uebermittlungZulaessig .mitgliedstaatsbehoerde true false = .ja ∧
    uebermittlungZulaessig .amvs true false = .ja ∧ uebermittlungZulaessig .andere true true = .offen ∧
    unterschriftNoetig true = .nein ∧ unterschriftNoetig false = .offen ∧
    elektronischPflicht true false = .ja ∧ elektronischPflicht true true = .offen ∧ elektronischPflicht false false = .offen ∧
    entbindungPflicht true false false .ja = .ja ∧ entbindungPflicht false true true .ja = .ja ∧ entbindungPflicht false true false .ja = .nein ∧
    entbindungPflicht false false true .ja = .nein ∧ entbindungPflicht true false false .nein = .nein ∧
    unzulaessigesInteresse .ja .ja = .ja ∧ unzulaessigesInteresse .ja .nein = .nein ∧ unzulaessigesInteresse .nein .ja = .nein := by decide

end AustrianLawLean.AMG.Verwaltungsdaten

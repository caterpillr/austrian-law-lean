import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen
import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.GBG.Anmerkung
import AustrianLawLean.GBG.Urkundennachweis

/-!
# Inkrafttreten, Stichtage, Übergang und Vollziehung (GBG §§ 137 bis 140)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 137 (`NOR40225239`), § 138 (`NOR12025653`), § 139 (`NOR12025654`), § 140 (`NOR12025655`).

Zitate:
* **§ 137 GBG:**
  * § 137 Abs 1: „Dieses Bundesgesetz tritt drei Monate nach seiner Kundmachung in Kraft.“
  * § 137 Abs 2 Satz 1: „Gleichzeitig treten außer Kraft:“
  * § 137 Abs 2 Z 1: „das Gesetz vom 25. Juli 1871, RGBl. Nr. 95, über die Einführung eines Allgemeinen Grundbuchsgesetzes;“
  * § 137 Abs 2 Z 2: „die §§ 1 und 3 des Gesetzes vom 4. Juni 1882, RGBl. Nr. 67, enthaltend Bestimmungen über die Entbehrlichkeit der Legalisierung gewisser Unterschriften auf Tabularurkunden und über Erleichterungen des Beweises der Identität einer Person bei Legalisierungen und anderen Beurkundungen;“
  * § 137 Abs 2 Z 3: „das Gesetz vom 5. Juni 1890, RGBl. Nr. 109, betreffend die grundbücherliche Einverleibung auf Grund von Privaturkunden in geringfügigen Grundbuchsachen;“
  * § 137 Abs 2 Z 4: „Artikel XXXIX des Gesetzes vom 1. August 1895, RGBl. Nr. 112, betreffend die Einführung des Gesetzes über das gerichtliche Verfahren in bürgerlichen Rechtsstreitigkeiten (Zivilprozeßordnung);“
  * § 137 Abs 2 Z 5: „die §§ 37 erster und zweiter Satz, 38 bis 41, 44 bis 46, 47 Abs. 1, 48 bis 50 sowie die Worte … des § 30 des Allgemeinen Grundbuchsgesetzes und … in § 51 Abs. 2 der Kaiserlichen Verordnung vom 19. März 1916, RGBl. Nr. 69, über die dritte Teilnovelle zum Allgemeinen Bürgerlichen Gesetzbuch;“
  * § 137 Abs 2 Z 6: „das Bundesgesetz vom 4. Juni 1923, BGBl. Nr. 306, über die Erhöhung der Wertgrenze im Gesetz vom 5. Juni 1890, RGBl. Nr. 109, betreffend die grundbücherliche Einverleibung auf Grund von Privaturkunden in geringfügigen Grundbuchsachen;“
  * § 137 Abs 2 Z 7: „die Artikel I bis III des Bundesgesetzes vom 31. März 1927, BGBl. Nr. 118, betreffend geringfügige Grundbuchsachen;“
  * § 137 Abs 2 Z 8: „Artikel 1 der Grundbuchsnovelle BGBl. Nr. 4/1930;“
  * § 137 Abs 2 Z 9: „die Verordnung zur Änderung und Ergänzung des Grundbuchsrechts im Geltungsbereich des Österreichischen Allgemeinen Grundbuchsgesetzes vom 19. Jänner 1942, Deutsches RGBl. I S. 37, in der Fassung der Druckfehlerberichtigung Deutsches RGBl. 1942 I S. 50; § 10 Abs. 2 dieser Verordnung tritt jedoch erst am 1. Jänner 1960 außer Kraft;“
  * § 137 Abs 2 Z 10: „die §§ 1 und 3 des Bundesgesetzes vom 21. Juni 1950, BGBl. Nr. 141, über die Änderung einiger grundbuchsrechtlicher Vorschriften;“
  * § 137 Abs 2 Z 11: „Artikel XXVI des Einführungsgesetzes zur Exekutionsordnung, BGBl. Nr. 6/1953.“
  * § 137 Abs 3: „Andere Vorschriften grundbuchsrechtlichen Inhaltes bleiben unberührt.“
  * § 137 Abs 4 Satz 1: „§ 27 Abs. 2 und 3, § 31 Abs. 6, § 33 Abs. 1, § 82a und § 98 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2008 treten mit 1. Jänner 2009 in Kraft.“
  * § 137 Abs 4 Satz 2: „Vor dem 1. Jänner 2009 datierte Urkunden, auf Grund deren eine bücherliche Eintragung geschehen soll, müssen bloß den zu diesem Zeitpunkt geltenden gesetzlichen Bestimmungen entsprechen.“
  * § 137 Abs 4 Satz 3: „Dies gilt auch, wenn nur eine der Vertragserklärungen vor dem 1. Jänner 2009 unterfertigt wurde.“
  * § 137 Abs 5 Satz 1: „§ 27 Abs. 1, § 53 Abs. 4, § 54, § 56 Abs. 1, § 57 Abs. 3, § 57a, § 82a Abs. 3, 6 und 7, § 84, § 86, § 119 und § 131 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2012 treten mit 1. Mai 2012 in Kraft.“
  * § 137 Abs 5 Satz 2: „§ 83 in der Fassung dieses Bundesgesetzes tritt mit 1. November 2012 in Kraft.“
  * § 137 Abs 5 Satz 3: „Vor dem 1. Mai 2012 datierte Urkunden, auf Grund deren eine bücherliche Eintragung geschehen soll, müssen bloß den bis zum Inkrafttreten dieses Bundesgesetzes geltenden gesetzlichen Bestimmungen entsprechen.“
  * § 137 Abs 5 Satz 4: „Dies gilt auch, wenn nur eine der Vertragserklärungen vor dem 1. Mai 2012 unterfertigt wurde.“
  * § 137 Abs 6 Z 1: „§ 33 Abs. 1 in der Fassung des Erbrechts-Änderungsgesetzes 2015 (ErbRÄG 2015), BGBl. I Nr. 87/2015, tritt mit 17. August 2015 in Kraft und ist anzuwenden, wenn der Verstorbene an oder nach diesem Tag gestorben ist; in Fällen, in denen er vorher gestorben ist, sind sie weiterhin in der nicht geänderten Fassung anzuwenden.“
  * § 137 Abs 6 Z 2: „§ 23 und die Aufhebung des § 24 in der Fassung des ErbRÄG 2015 treten mit 1. Jänner 2017 in Kraft.“
  * § 137 Abs 7 Satz 1: „Die §§ 20 und 31 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, treten mit 1. August 2018 in Kraft.“
  * § 137 Abs 7 Satz 2: „Anmerkungen über die Bestellung eines Sachwalters sind nach Ablauf des 30. Juni 2019 über Auftrag des Bundesministers für Verfassung, Reformen, Deregulierung und Justiz automatisiert zu löschen.“
  * § 137 Abs 8: „§ 57a Abs. 2a, 5 und 6, § 76a und § 119 Abs. 1 in der Fassung der Grundbuchs-Novelle 2020, BGBl. I Nr. 81/2020, treten mit 1. Oktober 2020 in Kraft.“
* **§ 138 GBG:**
  * § 138: „In Ansehung der Bergbücher sind nebst diesem Bundesgesetz auch die Vorschriften des Berggesetzes BGBl. Nr. 73/1954 zu beachten.“
* **§ 139 GBG:**
  * § 139: „Soweit in anderen Bundesgesetzen die durch dieses Bundesgesetz aufgehobenen Vorschriften zitiert sind, treten an deren Stelle die entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **§ 140 GBG:**
  * § 140 Satz 1: „Mit der Vollziehung sind betraut:“
  * § 140 lit a: „hinsichtlich des § 90, soweit sich dieser auf die Befreiung von Stempelgebühren bezieht, das Bundesministerium für Finanzen;“
  * § 140 lit b: „hinsichtlich des § 137 Abs. 2 Z. 9, soweit sich diese Bestimmung auf die Aufhebung des § 10 Abs. 2 der in § 137 Abs. 2 Z. 9 genannten Verordnung bezieht, das Bundesministerium für Inneres;“
  * § 140 lit c: „im übrigen das Bundesministerium für Justiz.“

Frühere Fassungen (am RIS gelesen): § 137 bis 31. Dezember 2008 (`NOR12025652`), bis 31. Juli 2009 ohne Abs 4 Satz 3 (`NOR40099859`), ab 1. August 2009 mit diesem
Satz (`NOR40108461`, AktRÄG 2009). Der heutige Abs 6 (ErbRÄG 2015) wird von der Stellenzerlegung als Teil des Abs 5 geführt (`p137/abs5/satz5`, `p137/abs5/z2`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 137 zwei Treffer, §§ 138 bis 140 keine. VwGH (Rechtssätze) und VfGH: keine Treffer.

* § 137, OGH **RS0126075** (`ECLI:AT:OGH0002:2010:RS0126075`): Für Gesuche vor dem 1. August 2009 zählt die letzte Unterschrift (in `massgeblicheUnterfertigung137`). »Das Gesetz ordnet keine Rückwirkung des mit dem AktRÄG 2009 an § 137 Abs 4 GBG angeführten dritten Satzes an. Wenn das Gesuch vor Inkrafttreten dieser Änderung bei Gericht eingebracht wurde, genügt bei zweiseitig verbindlichen Rechtsgeschäften die Unterfertigung nur einer der Vertragserklärungen vor dem 1. 1. 2009 allein nicht, um die Übereinstimmung der Urkunde mit den Erfordernissen nach § 27 Abs 2 GBG idF vor der GB-Novelle 2008 (nach denen die Angabe der Firmenbuchnummer nicht zwingend ist) für die Verbücherung ausreichen zu lassen. In einem solchen Fall ist auf die zeitlich letzte, die Willenseinigung dokumentierende Unterschrift der Vertragsparteien abzustellen.«
* § 137, OGH **RS0125360** (`ECLI:AT:OGH0002:2009:RS0125360`): Gesuche vor dem 1. Jänner 2009 sind nicht nach § 82a verbesserbar (siehe `GBG.Gesuchsverbesserung`). »Bei Grundbuchsgesuchen, die vor dem 1. 1. 2009 bei Gericht eingelangt sind, kommt eine Beseitigung von Formgebrechen nach § 82a GBG in der Fassung der GB-Nov 2008 (noch) nicht in Frage.«

## Spannungen

* **§ 137 Abs 4 Satz 3 und RS0126075:** Der Wortlaut lässt für die alte Rechtslage schon eine Unterschrift vor dem 1. Jänner 2009 genügen; die Rechtsprechung wendet den
  Satz 3 (seit 1. August 2009) auf vorher eingebrachte Gesuche nicht rückwirkend an, dort zählt die letzte Unterschrift (`massgeblicheUnterfertigung137`).

## Befunde

* **Eine Stichtagsliste für alle (`stichtage_wie_verwendet`):** Die in den anderen Modulen gerechneten Stichtage sind dieselben wie die der Zuordnung hier.
* **Urkundenbestandsschutz (`uebergangUrkunden_wie_maengel`):** Eine vor dem 1. Jänner 2009 datierte Urkunde braucht keine Firmenbuchnummer.

## Annahmen

* Der Tag, an dem sich die Rechtslage richtet, ist: bei Gesuchen der Tag des Einlangens, bei Urkunden der der maßgeblichen Unterfertigung
  (`massgeblicheUnterfertigung137`; `GBG.Eintragung.maengel` erhält diesen Tag), bei Erbfällen der Todestag.

## Nicht modelliert

Die Vorschriften des Berggesetzes (§ 138) und der genaue Inhalt der aufgehobenen Vorschriften.


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 137 bis 140 GBG, OGH RS0126075, RS0125360 | `stichtage_wie_verwendet`, `uebergangUrkunden_wie_maengel`, `massgeblicheUnterfertigung137_beispiele`

namespace AustrianLawLean.GBG.Schlussbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (Stichtag neuesRecht)
open AustrianLawLean.GBG.Eintragung (Urkunde Mangel maengel)
open AustrianLawLean.GBG.Anmerkung (sachwalterAnmerkungZuLoeschen)
open AustrianLawLean.GBG.Urkundennachweis (oeffentlicheUrkundeGeeignet)

/-! ## § 137 Abs 1 bis 3: Inkrafttreten und Aufhebungen -/

/-- § 137 Abs 1: Das Inkrafttreten des Stammgesetzes: drei Monate nach der Kundmachung.
    @key 10001941/p137/abs1 -/
def inkrafttretenStamm137 (kundmachung : Datum) : Datum := Datum.plusMonate kundmachung 3

/-- Die nach § 137 Abs 2 und 3 betroffenen Vorschriften. -/
inductive Aufgehoben137 where
  /-- Z 1 bis 11 (ohne § 10 Abs 2 der Verordnung der Z 9). -/
  | ziffer (n : Nat)
  /-- § 10 Abs 2 der Verordnung der Z 9. -/
  | ziffer9Paragraph10Abs2
  /-- Andere grundbuchsrechtliche Vorschriften (Abs 3). -/
  | andereGrundbuchsvorschrift
  deriving DecidableEq, Repr

/-- § 137 Abs 2 und 3: Ist die Vorschrift an diesem Tag außer Kraft? Die Z 1 bis 11 mit dem Inkrafttreten des Gesetzes, § 10 Abs 2 der Verordnung der Z 9 erst am
    1. Jänner 1960, andere bleiben unberührt.
    @key 10001941/p137/abs2/satz1
    @key 10001941/p137/abs2/z1
    @key 10001941/p137/abs2/z2
    @key 10001941/p137/abs2/z3
    @key 10001941/p137/abs2/z4
    @key 10001941/p137/abs2/z5
    @key 10001941/p137/abs2/z6
    @key 10001941/p137/abs2/z7
    @key 10001941/p137/abs2/z8
    @key 10001941/p137/abs2/z9
    @key 10001941/p137/abs2/z10
    @key 10001941/p137/abs2/z11
    @key 10001941/p137/abs3 -/
def ausserKraft137 (vorschrift : Aufgehoben137) (inkrafttreten tag : Datum) : Wertung :=
  match vorschrift with
  | .ziffer n => if 1 ≤ n ∧ n ≤ 11 then .ofBool (Datum.le inkrafttreten tag) else .offen
  | .ziffer9Paragraph10Abs2 => .ofBool (Datum.le ⟨1960, 1, 1⟩ tag)
  | .andereGrundbuchsvorschrift => .nein

/-! ## § 137 Abs 4 bis 8: die Stichtage der Novellen -/

/-- Die Änderungen, für die § 137 Abs 4 bis 8 einen Stichtag setzt. -/
inductive Aenderung137 where
  /-- § 27 Abs 2 und 3, § 31 Abs 6, § 33 Abs 1, § 82a, § 98 (BGBl I Nr 100/2008). -/
  | novelle2008
  /-- §§ 27 Abs 1, 53 Abs 4, 54, 56 Abs 1, 57 Abs 3, 57a, 82a Abs 3, 6, 7, 84, 86, 119, 131 Abs 2 (BGBl I Nr 30/2012). -/
  | novelle2012
  | paragraph83
  /-- § 33 Abs 1 idF ErbRÄG 2015 (maßgeblich: Todestag). -/
  | paragraph33ErbRAEG
  /-- § 23 und Aufhebung des § 24 idF ErbRÄG 2015. -/
  | paragraphen23und24
  /-- §§ 20 und 31 idF BGBl I Nr 58/2018. -/
  | paragraphen20und31
  /-- Automatisierte Löschung der Sachwalter-Anmerkungen. -/
  | sachwalterAnmerkungen
  /-- §§ 57a Abs 2a, 5, 6, 76a, 119 Abs 1 (GB-Novelle 2020). -/
  | novelle2020
  deriving DecidableEq, Repr

/-- § 137 Abs 4 bis 8: der Stichtag jeder Änderung (die Anwendung selbst rechnet `neuesRecht`).
    @key 10001941/p137/abs4/satz1
    @key 10001941/p137/abs5/satz1
    @key 10001941/p137/abs5/satz2
    @key 10001941/p137/abs5/satz5
    @key 10001941/p137/abs5/z2
    @key 10001941/p137/abs7/satz1
    @key 10001941/p137/abs7/satz2
    @key 10001941/p137/abs8 -/
def stichtag137 : Aenderung137 → Stichtag
  | .novelle2008 => .jaenner2009
  | .novelle2012 => .mai2012
  | .paragraph83 => .november2012
  | .paragraph33ErbRAEG => .august2015
  | .paragraphen23und24 => .jaenner2017
  | .paragraphen20und31 => .august2018
  | .sachwalterAnmerkungen => .juli2019
  | .novelle2020 => .oktober2020

/-- § 137 Abs 4 Satz 2 und 3, Abs 5 Satz 3 und 4: Muss die Urkunde bloß dem alten Recht entsprechen? Wenn sie vor dem Stichtag datiert ist (bei zweiseitigen Rechtsgeschäften
    ist die maßgebliche Unterschrift die von `massgeblicheUnterfertigung137`); nur für die Änderungen von 2008 und 2012 geregelt.
    @key 10001941/p137/abs4/satz2
    @key 10001941/p137/abs4/satz3
    @key 10001941/p137/abs5/satz3
    @key 10001941/p137/abs5/satz4 -/
def urkundeNurAltesRecht137 (aenderung : Aenderung137) (massgeblicheUnterfertigung : Datum) : Wertung :=
  match aenderung with
  | .novelle2008 | .novelle2012 => .ofBool (!neuesRecht (stichtag137 aenderung) massgeblicheUnterfertigung)
  | _ => .offen

/-- § 137 Abs 4 Satz 3 und RS0126075: Welche Unterschrift zählt? Für Gesuche ab dem 1. August 2009 die erste; davor die zeitlich letzte.
    @key 10001941/p137/abs4/satz3 -/
def massgeblicheUnterfertigung137 (erste letzte gesuch : Datum) : Datum := if neuesRecht .august2009 gesuch then erste else letzte

/-! ## §§ 138 bis 140 -/

/-- § 139: Treten an die Stelle zitierter aufgehobener Vorschriften die entsprechenden Bestimmungen dieses Gesetzes? Ja, soweit andere Bundesgesetze sie zitieren.
    @key 10001941/p139/t1
    @nicht-modelliert 10001941/p138/t1: Verweis, nebst diesem Gesetz das Berggesetz zu beachten; dessen Inhalt ist nicht Teil des Modells. -/
def ersetztDurchGBG139 (inAnderemBundesgesetzZitiertUndAufgehoben : Bool) : Wertung := if inAnderemBundesgesetzZitiertUndAufgehoben then .ja else .offen

/-- Gegenstände der Vollziehung. -/
inductive Vollziehung140 where
  | stempelgebuehrenBefreiung90
  | aufhebungVerordnungsparagraph10Abs2
  | uebriges
  deriving DecidableEq, Repr

/-- Die vollziehenden Bundesministerien. -/
inductive Ressort140 where
  | finanzen
  | inneres
  | justiz
  deriving DecidableEq, Repr

/-- § 140: Wer vollzieht?
    @key 10001941/p140/t1/satz1
    @key 10001941/p140/lita
    @key 10001941/p140/litb
    @key 10001941/p140/litc -/
def vollziehung140 : Vollziehung140 → Ressort140
  | .stempelgebuehrenBefreiung90 => .finanzen
  | .aufhebungVerordnungsparagraph10Abs2 => .inneres
  | .uebriges => .justiz

/-! ## Sätze -/

/-- § 137 Abs 1 bis 3. -/
theorem ausserKraft137_beispiele :
    inkrafttretenStamm137 ⟨1955, 2, 1⟩ = ⟨1955, 5, 1⟩ ∧ ausserKraft137 (.ziffer 1) ⟨1955, 5, 1⟩ ⟨1955, 4, 30⟩ = .nein ∧
      ausserKraft137 (.ziffer 1) ⟨1955, 5, 1⟩ ⟨1955, 5, 1⟩ = .ja ∧ ausserKraft137 (.ziffer 11) ⟨1955, 5, 1⟩ ⟨1956, 1, 1⟩ = .ja ∧
      ausserKraft137 (.ziffer 12) ⟨1955, 5, 1⟩ ⟨1956, 1, 1⟩ = .offen ∧ ausserKraft137 (.ziffer 0) ⟨1955, 5, 1⟩ ⟨1956, 1, 1⟩ = .offen ∧
      ausserKraft137 .ziffer9Paragraph10Abs2 ⟨1955, 5, 1⟩ ⟨1959, 12, 31⟩ = .nein ∧
      ausserKraft137 .ziffer9Paragraph10Abs2 ⟨1955, 5, 1⟩ ⟨1960, 1, 1⟩ = .ja ∧
      ausserKraft137 .andereGrundbuchsvorschrift ⟨1955, 5, 1⟩ ⟨2024, 1, 1⟩ = .nein := by decide

/-- § 137: Die Stichtage der Zuordnung sind die, mit denen die anderen Module rechnen. -/
theorem stichtage_wie_verwendet (tag : Datum) :
    sachwalterAnmerkungZuLoeschen tag = neuesRecht (stichtag137 .sachwalterAnmerkungen) tag ∧
      oeffentlicheUrkundeGeeignet (.europaeischesNachlasszeugnis tag) =
        (if !neuesRecht (stichtag137 .paragraph33ErbRAEG) tag then .offen else .ja) := ⟨rfl, rfl⟩

/-- § 137 Abs 4 bis 8: Stichtag je Änderung, beide Seiten der Urkundenregel. -/
theorem urkundenregel137_beispiele :
    urkundeNurAltesRecht137 .novelle2008 ⟨2008, 12, 31⟩ = .ja ∧ urkundeNurAltesRecht137 .novelle2008 ⟨2009, 1, 1⟩ = .nein ∧
      urkundeNurAltesRecht137 .novelle2012 ⟨2012, 4, 30⟩ = .ja ∧ urkundeNurAltesRecht137 .novelle2012 ⟨2012, 5, 1⟩ = .nein ∧
      urkundeNurAltesRecht137 .novelle2020 ⟨2000, 1, 1⟩ = .offen ∧ urkundeNurAltesRecht137 .paragraph83 ⟨2000, 1, 1⟩ = .offen := by decide

/-- § 137 Abs 4: alle Stichtage der Zuordnung. -/
theorem stichtag137_zuordnung :
    stichtag137 .novelle2008 = .jaenner2009 ∧ stichtag137 .novelle2012 = .mai2012 ∧ stichtag137 .paragraph83 = .november2012 ∧
      stichtag137 .paragraph33ErbRAEG = .august2015 ∧ stichtag137 .paragraphen23und24 = .jaenner2017 ∧
      stichtag137 .paragraphen20und31 = .august2018 ∧ stichtag137 .sachwalterAnmerkungen = .juli2019 ∧ stichtag137 .novelle2020 = .oktober2020 := by decide

/-- RS0126075: erste oder letzte Unterschrift, je nach Tag des Gesuches. -/
theorem massgeblicheUnterfertigung137_beispiele :
    massgeblicheUnterfertigung137 ⟨2008, 12, 1⟩ ⟨2009, 2, 1⟩ ⟨2009, 7, 31⟩ = ⟨2009, 2, 1⟩ ∧
      massgeblicheUnterfertigung137 ⟨2008, 12, 1⟩ ⟨2009, 2, 1⟩ ⟨2009, 8, 1⟩ = ⟨2008, 12, 1⟩ := by decide

/-- § 137 Abs 4 Satz 2 mit §§ 27 Abs 2 und 32: Ist die Urkunde nach altem Recht zu messen, so fehlt ihr nichts wegen der Registernummer. -/
theorem uebergangUrkunden_wie_maengel (u : Urkunde) (d : Datum) (h : urkundeNurAltesRecht137 .novelle2008 d = .ja) (hp : u.personenBezeichnet = true) :
    Mangel.personenNichtBezeichnet ∉ maengel u d := by
  have h' : neuesRecht .jaenner2009 d = false := by
    cases hn : neuesRecht .jaenner2009 d
    · rfl
    · simp [urkundeNurAltesRecht137, stichtag137, hn, Wertung.ofBool] at h
  simp [maengel, hp, h']

/-- § 137 Abs 4 Satz 3 und RS0126075 mit §§ 27 Abs 2 und 32: Bei einer ersten Unterschrift 2008 und einer letzten 2009 fehlt der Urkunde die Registernummer nur dem
    vor dem 1. August 2009 eingebrachten Gesuch (dort zählt die letzte Unterschrift). -/
theorem maengel_nach_massgeblicher_unterfertigung :
    maengel { GBG.Eintragung.musterUrkunde with registernummernAngegeben := false }
        (massgeblicheUnterfertigung137 ⟨2008, 12, 1⟩ ⟨2009, 2, 1⟩ ⟨2009, 7, 31⟩) = [Mangel.personenNichtBezeichnet] ∧
      maengel { GBG.Eintragung.musterUrkunde with registernummernAngegeben := false }
        (massgeblicheUnterfertigung137 ⟨2008, 12, 1⟩ ⟨2009, 2, 1⟩ ⟨2009, 8, 1⟩) = [] := by decide

/-- §§ 139 und 140. -/
theorem vollziehung140_und_139 :
    ersetztDurchGBG139 true = .ja ∧ ersetztDurchGBG139 false = .offen ∧ vollziehung140 .stempelgebuehrenBefreiung90 = .finanzen ∧
      vollziehung140 .aufhebungVerordnungsparagraph10Abs2 = .inneres ∧ vollziehung140 .uebriges = .justiz := by decide

end AustrianLawLean.GBG.Schlussbestimmungen

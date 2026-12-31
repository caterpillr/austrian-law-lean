import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Volksbefragungsgesetz: Antrag, Unterstützungen, Ausschreibung, Stimmverzeichnis, Stimmzettel und Einspruch

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Volksbefragungsgesetz (LGBl. Nr. 1/1985 ff., Gesetzesnummer 10000486), Gesamtfassung in Kraft am
31. Dezember 2026, Text aus dem nächtlichen Abruf vom 30. Dezember 2026 (Fleet-Index `volksrechte-2`). Fassung:
§ 1 (`LSB40009720`) (ab 1. September 2008), § 3 (`LSB12005735`), § 4 (`LSB40028194`) (ab 1. Juli 2024), § 7 (`LSB40028195`) (ab 1. Juli 2024),
§ 8 (`LSB40028196`), § 9 (`LSB40028197`), § 10 (`LSB40028198`), § 12 (`LSB40028200`), § 13 (`LSB40028201`), § 14 (`LSB40028202`),
§ 15 (`LSB40028203`), § 17 (`LSB40028204`), § 19 (`LSB12005751`), § 22 (`LSB40012614`) (ab 1. Juni 2011), § 23 (`LSB40028205`).

Wortlaut (Auszug, geprüft gegen den Gesetzestext der Gesamtfassung):
* § 3 Abs 1 Z 2: Die Landesregierung schreibt aus, wenn die Volksbefragung „a) von wenigstens einem Drittel der Mitglieder des
  Landtages oder b) von wenigstens 10.000 Antragsberechtigten oder c) von wenigstens 10 v. H. der Einwohner jener Gemeinde(n) …
  beantragt“ wird.
* § 3 Abs 2: „Als Einwohnerzahl der Gemeinde … hat das festgestellte Ergebnis der letzten Volkszählung vor der Antragstellung zu gelten.“
* § 7 Abs 2 lit b: „Es zählen nur solche Unterstützungserklärungen, die innerhalb der letzten sechs Monate vor dem Tag der
  Einbringung des Antrages bestätigt wurden.“
* § 7 Abs 4: „Wenn über zwei oder mehrere, höchstens aber fünf Möglichkeiten entschieden werden soll“; § 7 Abs 5: „Die Zahl von fünf
  Fragen darf jedoch nicht überschritten werden.“
* § 9 Abs 3 lit a: der Abstimmungstag „ein Sonntag oder ein anderer öffentlicher Ruhetag zu sein hat“.
* § 9 Abs 4: „Am zwölften Tag vor dem Abstimmungstag ist die Verordnung … zu verlautbaren.“
* § 10 Abs 3: „Die Stimmverzeichnisse müssen spätestens am 21. Tag nach dem Stichtag fertiggestellt sein.“
* § 13 Abs 4: „Werden bei mehreren Möglichkeiten mehrere vorgeschlagene Entscheidungen gekennzeichnet, gilt die Frage als nicht
  beantwortet.“
* § 17 Abs 2: Einspruch „innerhalb einer Woche nach der gemäß Abs 1 erfolgten Verlautbarung“ bei der Landeswahlbehörde.
* § 19 Abs 1 und 2: Der Beginn und Lauf einer Frist wird durch Sonntage und Ruhetage nicht behindert; Postlauftage zählen mit.

## Geltungsbeginn

Gültig ist die Fassung vom 31. Dezember 2026. § 7 und § 9 Abs 4 gelten in dieser Fassung seit 1. Juli 2024 (Novelle LGBl. Nr. 52/2024,
§ 23 Abs 4: Monatserster nach der Kundmachung). Ältere Anträge werden nicht nach dieser Fassung beurteilt; das Modell hat dafür
keinen Stichtag.

Die Funktionen beurteilen Verfahren, die nach dem 31. Dezember 2026 beginnen. Fristen aus der Zeit der COVID-19-Maßnahmen (22. März bis 30. April 2020) kommen darin nicht vor; das Modell rechnet sie nicht.

## Zählweise (Annahmen)

* Sechs Monate (§ 7 Abs 2 lit b): Rückrechnung nach `Datum.plusMonate` mit der Klemmregel dieses Bausteins. Die Zählweise am
  Monatsende ist nicht festgelegt; das Modell beurteilt dort nicht.
* Zwölf Tage (§ 9 Abs 4) und einundzwanzig Tage (§ 10 Abs 3) sind feste Abstände von dem genannten Tag.
* Eine Woche (§ 17 Abs 2): Lesart, der Verlautbarungstag zählt nicht mit, der letzte Tag ist der siebte danach.
* Einwohnerzahl: das Ergebnis der letzten Volkszählung vor der Antragstellung (§ 3 Abs 2) ist eine Eingabe.

* Rückwärts gerechnete Fristen (ein Tag oder eine Anzahl Wochen vor einem Ereignis): der Text verschiebt ihr Ende nicht auf einen Werktag, und das Modell verschiebt nicht. Fällt ein solches Ende auf einen Sonn- oder Feiertag, beurteilt das Modell diesen Fall nicht.

## Rechtsprechung

Suche im RIS nach dem Titel „Salzburger Volksbefragungsgesetz“ (VwGH, LVwG, VfGH): kein Treffer.

## Befunde

* Für eine Volksbefragung auf Antrag genügt eines von drei Quoren: ein Drittel der Landtagsmitglieder, 10 000 Antragsberechtigte
  oder 10 v. H. der Einwohner der betroffenen Gemeinde(n) (§ 3 Abs 1 Z 2). Zu den Mitgliederzahlen des Landtages steht im Gesetz
  nichts; sie ist eine Eingabe.
* Unterstützungserklärungen zählen nur, wenn sie in den letzten sechs Monaten vor der Einbringung bestätigt wurden (§ 7 Abs 2 lit b).
  Ältere Bestätigungen zählen nicht, auch wenn sie gültig unterschrieben sind.
* Mehr als fünf Fragen sind nicht zulässig (§ 7 Abs 5). Ist bei einer Mehrfachfrage mehr als eine Möglichkeit gekennzeichnet, ist die
  Frage unbeantwortet (§ 13 Abs 4). Für eine Ja-Nein-Frage, bei der beide Kreise gekennzeichnet sind, nennt der Text diese Regel nicht;
  das Modell modelliert sie nicht und lässt sie offen.
* Ein Abstimmungstag, der auf das Ende einer Frist fällt, wird nicht verschoben: § 19 Abs 1 Satz 2 verlangt nur Vorsorge der
  Behörden, dass sie auch an Sonn- und Ruhetagen Handlungen entgegennehmen können.

## Nicht modelliert

* § 1, § 2 (Gegenstand: Angelegenheiten der Landesverwaltung, Ausnahmen in Abs 3), § 5, § 6, § 16: Gegenstand, Abstimmungsgebiet,
  Behörden und Gesamtergebnis ohne Frist oder Zahl, die dieses Modul rechnet.
* § 4 (Stimmberechtigung nach der LTWO 1998): Die Wahlberechtigung ist eine Eingabe am Tag der Befragung.
* § 7 Abs 1, 3 und 4 erster Satz (Antrag bei der Landeswahlbehörde, Form und Pflichtangaben): Formvorschriften ohne Rechtsfolge.
* § 8 (Feststellung der Zulässigkeit, Verbesserung nach § 13 Abs 3 AVG): nicht als Frist modelliert.
* § 11 (Stimmkarte), § 12 (Abstimmung nach LTWO 1998, Abstimmungszeugen bis zum 10. Tag, Kostenersatz 1,15 Euro): Verfahren
  und Betrag ohne Entscheidungswirkung.
* § 13 Abs 1 bis 3, 5 bis 8 und § 14, § 15 (Stimmzählung): nicht modelliert; § 13 Abs 8 und § 13 Abs 7 (Strafen) sind Verwaltungsrecht.
* § 18 (Wirkungen: Sperre der Landesregierung bei Gefahr im Verzug): Eine Wertung über „wesentliche Entscheidungen“ ist nicht in
  dieses Modul gehoben.
* § 22 und § 23 (Inkrafttreten einzelner Fassungen): nur die Fassung vom 31. Dezember 2026 ist modelliert.

## Modell

-/

namespace AustrianLawLean.SlbgVolksbefragungsG

open AustrianLawLean.Grundlagen

/-- § 3 Abs 1 Z 2 lit a: wenigstens ein Drittel der Mitglieder des Landtages. Die Zahl der Mitglieder ist eine Eingabe. -/
def drittelDerLandtagsmitglieder (mitglieder unterschrieben : Nat) : Bool :=
  decide (mitglieder ≤ 3 * unterschrieben)

/-- § 3 Abs 1 Z 2 lit b: wenigstens 10 000 Antragsberechtigte. -/
def antragsberechtigteMindestzahl : Nat := 10000

/-- § 3 Abs 1 Z 2 lit c: wenigstens 10 v. H. der Einwohner der Gemeinde, gezählt nach der letzten Volkszählung (§ 3 Abs 2). Die
    Rechnung „10 · Unterstützer ≥ Einwohner“ ist die genaue Form von „mindestens 10 v. H.“ ohne Rundung. -/
def zehnProzentDerEinwohner (einwohner unterstuetzer : Nat) : Bool :=
  decide (einwohner ≤ 10 * unterstuetzer)

/-- § 3 Abs 1 Z 2: Der Antrag genügt, wenn eines der drei Quoren erreicht ist. Die drei Quoren sind Alternativen. Der Beschluss der
    Landesregierung (Z 1) ist ein eigener Weg und hier nicht gemessen. -/
def antragsWegErfuellt (mitglieder unterschriftenLandtag antragsberechtigte einwohner unterstuetzerGemeinde : Nat) : Bool :=
  drittelDerLandtagsmitglieder mitglieder unterschriftenLandtag ||
    decide (antragsberechtigteMindestzahl ≤ antragsberechtigte) ||
    zehnProzentDerEinwohner einwohner unterstuetzerGemeinde

/-- § 7 Abs 2 lit b: Eine Unterstützung zählt, wenn sie höchstens sechs Monate vor der Einbringung bestätigt wurde. Die Richtung
    ist: Bestätigung nicht nach der Einbringung und Einbringung nicht nach sechs Monaten ab der Bestätigung. -/
def unterstuetzungZaehlt (bestaetigt einbringung : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le bestaetigt einbringung &&
    Grundlagen.Datum.le einbringung (bestaetigt.plusMonate 6)

/-- § 7 Abs 4 und 5: Eine Volksbefragung hat höchstens fünf Fragen beziehungsweise höchstens fünf Entscheidungsmöglichkeiten. -/
def hoechstensFuenf (anzahl : Nat) : Bool := decide (anzahl ≤ 5)

/-- § 9 Abs 3 lit a: Der Abstimmungstag ist ein Sonntag oder ein öffentlicher Ruhetag; die Eingabe `feiertag` erfasst die Ruhetage
    außer dem Sonntag. -/
def abstimmungstagZulaessig (abstimmung : Grundlagen.Datum) (feiertag : Bool) : Bool :=
  decide (abstimmung.wochentag = 6) || feiertag

/-- § 9 Abs 4: Die Verordnung wird am zwölften Tag vor dem Abstimmungstag verlautbart. -/
def verlautbarungZwoelfTage (verlautbarung abstimmung : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le (verlautbarung.plusTage 12) abstimmung && Grundlagen.Datum.le abstimmung (verlautbarung.plusTage 12)

/-- § 10 Abs 3: Die Stimmverzeichnisse sind spätestens am 21. Tag nach dem Stichtag fertig. -/
def stimmverzeichnisRechtzeitig (stichtag fertig : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le fertig (stichtag.plusTage 21)

/-- § 13 Abs 4 zweiter Satz: Bei einer Mehrfachfrage ist die Frage nur beantwortet, wenn genau eine Möglichkeit gekennzeichnet ist. -/
def mehrfachfrageBeantwortet (gekennzeichnet : Nat) : Bool := decide (gekennzeichnet = 1)

/-- § 17 Abs 2: Der Einspruch ist innerhalb einer Woche nach der Verlautbarung zu erheben. Lesart: der Verlautbarungstag zählt nicht
    mit, der letzte Tag ist der siebte danach. -/
def einspruchRechtzeitig (verlautbarung eingang : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le eingang (verlautbarung.plusTage 7)

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen: Das Drittelquorum liegt bei 36 Mitgliedern genau bei zwölf Unterschriften. -/
theorem beispiel_drittel_landtag :
    drittelDerLandtagsmitglieder 36 12 = true ∧
    drittelDerLandtagsmitglieder 36 11 = false := by
  decide

/-- Ausgewiesen: Die Zehn-Prozent-Regel ist genau, ohne Rundung: bei 2 000 Einwohnern genügen 200 Unterstützer, 199 nicht. -/
theorem beispiel_zehn_prozent_genau :
    zehnProzentDerEinwohner 2000 200 = true ∧
    zehnProzentDerEinwohner 2000 199 = false := by
  decide

/-- Die Antragsquoren sind Alternativen: Erfüllt eines, genügt der Antrag; keines, nicht. Bei 36 Mitgliedern genügen zwölf
    Unterschriften allein; mit elf Unterschriften und 9 999 Antragsberechtigten reicht es nicht, mit 10 000 schon. -/
theorem beispiel_antragsweg_alternativen :
    antragsWegErfuellt 36 12 0 2000 0 = true ∧
    antragsWegErfuellt 36 11 9999 2000 199 = false ∧
    antragsWegErfuellt 36 11 10000 2000 199 = true := by
  decide

/-- Unterstützungen: Eine am 2. Jänner 2027 bestätigte Erklärung zählt für einen Antrag bis zum 2. Juli 2027, nicht mehr am 3. Juli. -/
theorem beispiel_unterstuetzung_sechs_monate :
    unterstuetzungZaehlt ⟨2027, 1, 2⟩ ⟨2027, 7, 2⟩ = true ∧
    unterstuetzungZaehlt ⟨2027, 1, 2⟩ ⟨2027, 7, 3⟩ = false := by
  decide

/-- Eine Bestätigung nach der Einbringung zählt nicht. -/
theorem beispiel_unterstuetzung_nach_einbringung :
    unterstuetzungZaehlt ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-- Fünf Fragen sind zulässig, sechs nicht. -/
theorem beispiel_fuenf_fragen :
    hoechstensFuenf 5 = true ∧ hoechstensFuenf 6 = false := by
  decide

/-- Am Sonntag 14. Februar 2027 ist die Abstimmung zulässig, am Montag 15. Februar nur bei einem Ruhetag. Die Verlautbarung liegt zwölf
    Tage vorher, am 2. Februar 2027. -/
theorem beispiel_ausschreibung_sonntag :
    abstimmungstagZulaessig ⟨2027, 2, 14⟩ false = true ∧
    abstimmungstagZulaessig ⟨2027, 2, 15⟩ false = false ∧
    abstimmungstagZulaessig ⟨2027, 2, 15⟩ true = true ∧
    verlautbarungZwoelfTage ⟨2027, 2, 2⟩ ⟨2027, 2, 14⟩ = true ∧
    verlautbarungZwoelfTage ⟨2027, 2, 1⟩ ⟨2027, 2, 14⟩ = false := by
  decide

/-- Stimmverzeichnis: fertig am 21. Tag nach dem Stichtag, nicht am 22. -/
theorem beispiel_stimmverzeichnis_einundzwanzig :
    stimmverzeichnisRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = true ∧
    stimmverzeichnisRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 23⟩ = false := by
  decide

/-- Eine Mehrfachfrage, bei der zwei Möglichkeiten gekennzeichnet sind, ist unbeantwortet. -/
theorem beispiel_mehrfachfrage :
    mehrfachfrageBeantwortet 1 = true ∧
    mehrfachfrageBeantwortet 2 = false ∧
    mehrfachfrageBeantwortet 0 = false := by
  decide

/-- Einspruch: am siebten Tag nach der Verlautbarung rechtzeitig, am achten nicht. -/
theorem beispiel_einspruch_eine_woche_slbg :
    einspruchRechtzeitig ⟨2027, 2, 14⟩ ⟨2027, 2, 21⟩ = true ∧
    einspruchRechtzeitig ⟨2027, 2, 14⟩ ⟨2027, 2, 22⟩ = false := by
  decide

end AustrianLawLean.SlbgVolksbefragungsG

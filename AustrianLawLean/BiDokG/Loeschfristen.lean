import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bildungsdokumentationsgesetz 2020: Löschfristen für Schüler- und Studierendendaten (§ 4 Abs 7 und 8, § 6 Abs 2, § 10 Abs 11)

Fassung: RIS, Bildungsdokumentationsgesetz 2020 (BiDokG 2020, Gesetzesnummer 20011451, BGBl. I Nr. 25/2020), geltende Fassung am
31. Dezember 2026. Dokumentnummern: § 4 (`NOR40269769`), § 6 (`NOR40269771`) und § 10 (`NOR40269775`), alle seit 1. September 2025.

Vorfassungen, gelesen und Absatz für Absatz verglichen: § 4 in den Fassungen seit 8. Jänner 2021 (`NOR40230940`) und seit 23. Juli 2024
(`NOR40264679`): Abs 7 und 8 sind wortgleich. § 10 seit 8. Jänner 2021 (`NOR40230947`): die Speicherregel stand dort in Abs 10, mit zehn
Jahren, 99 Jahren „gerechnet ab dem Zeitpunkt der Beendigung des Studiums“ und dem Verweis auf § 4 Abs. 7 erster Satz (Zwecke und
Merkmale sind kürzer aufgezählt, die Zahlen dieselben). Deshalb rechnet das Modul diese Fristen ab dem 8. Jänner 2021. § 6 Abs 2 in der
Fassung seit 23. Juli 2024 (`NOR40264682`) ist wortgleich mit der geltenden; die Fassung davor (`NOR40230943`, seit 8. Jänner 2021)
kennt weder die Aufbewahrungsdauern noch das Löschen auf Antrag.

Die Fristen werden als Kalendertage gerechnet, nicht als ganze Jahre: Das Datum des Abgangs plus eine Zahl von Jahren mit der
Klemmregel aus `Grundlagen/Datum.lean` (29. Februar wird zum 28. Februar). Ob eine Frist an einem freien Tag verschoben wird, sagt der
Wortlaut nicht; die Frist ist ein Löschtermin ohne Verschiebung (Lesart, siehe unten).

Zitate (wörtlich):

* **§ 4 Abs 7 Satz 1 BiDokG 2020:** „Die in den Evidenzen der Schülerinnen und Schüler bzw. jenen der Studierenden enthaltenen
  Sozialversicherungsnummern oder Ersatzkennzeichen … sind spätestens zwei Jahre nach dem Abgang von der Bildungseinrichtung zu löschen.“
* **§ 4 Abs 7 Satz 2 BiDokG 2020:** „Die Schulleiterinnen und Schulleiter haben darüber hinaus 1. die Daten gemäß § 5 Abs. 1 Z 3, 8 und
  11 sowie der Anlage 1 Z 7, 9, 11 und 12 spätestens zwei Jahre und 2. die Daten gemäß der Anlage 2 Z 6, 7 und 8 60 Jahre nach dem Abgang
  der Schülerin oder des Schülers von der Bildungseinrichtung aus den Evidenzen der Schülerinnen und Schüler zu löschen.“ (Der Schlussteil
  „nach dem Abgang“ steht im RIS nach Z 2; die Markierung „[Schlussteil …]“ des Datenauszugs ist nicht Teil des Wortlauts.)
* **§ 4 Abs 8 BiDokG 2020:** „… hinsichtlich der gemäß § 18 Abs. 2 … übermittelten Daten in jedem Datensatz spätestens 60 Jahre nach der
  letzten Datenmeldung zu dieser Schülerin oder diesem Schüler bzw. dieser oder diesem Studierenden den Personenbezug zu löschen.
  Davon abweichend ist der Personenbezug zum Datum gemäß § 18 Abs. 2 Z 1 lit. o spätestens 20 Jahre nach der letzten Datenmeldung zu
  dieser Schülerin oder diesem Schüler zu löschen.“
* **§ 10 Abs 11 BiDokG 2020:** „Der Datenverbund der Universitäten und Hochschulen hat die Daten der letzten acht Semester zu enthalten.
  Ältere Daten sind zu löschen, doch sind die Anschrift am Heimatort und die Zustelladresse zehn Jahre und folgende Merkmale der
  Studierenden … 99 Jahre – gerechnet ab dem Zeitpunkt der Beendigung des Studiums – zu speichern.“
* **§ 10 Abs 11 letzter Satz BiDokG 2020:** „§ 4 Abs. 7 erster Satz ist anzuwenden.“ Die Löschung der Sozialversicherungsnummern und
  Ersatzkennzeichen spätestens zwei Jahre nach dem Abgang gilt also auch im Datenverbund der Universitäten und Hochschulen.

* **§ 6 Abs 2 Satz 2 und 3 BiDokG 2020:** „Der Name, das Geburtsdatum, die E-Mailadresse sowie das bereichsspezifische
  Personenkennzeichen (BF) sind nach dem letzten Schulbesuch sieben Schuljahre, Daten der abschließenden Prüfungen, der
  Externistenprüfungen, die abschließenden Prüfungen entsprechen sowie der Berufsreifeprüfungen nach Ablegung der letzten Teilprüfung
  drei Jahre und weitere Personenstammdaten sowie Bildungsdaten ein Schuljahr lang im Datenverbund aufzubewahren. Wenn eine Person nach
  Ablauf eines Jahres nach dem Ende ihres Schulbesuches die Löschung der sie betreffenden Daten beantragt, so sind diese Daten im
  Datenverbund zu löschen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Schlussteil (§ 4 Abs 7 Satz 2).** Der Satz „nach dem Abgang … zu löschen“ gilt nach dem Wortlaut für beide Punkte, Z 1 mit zwei und
  Z 2 mit 60 Jahren (der Schlussteil steht nach Z 2 und gilt für alle Punkte davor). Die Modelle rechnen daher beide ab dem Abgang.
* **„Spätestens“ (§ 4 Abs 7 und 8).** Der Wortlaut setzt einen spätesten Tag. Das Modul liest ihn so: Der Tag der Frist ist noch zulässig;
  eine Evidenz, die am Tag danach noch Daten enthält, verstößt gegen die Pflicht (`loeschungUeberfaellig`). Vor dem Fristtag ist keine
  Löschung verlangt, aber auch nicht verboten: die Antwort ‚nicht überfällig‘ sagt nichts darüber, ob die Löschung schon erfolgt ist.
  Für § 10 Abs 11 gilt das nicht: dort ist die Frist eine Speicherpflicht (Mindestdauer), keine Löschfrist.
  Das Wort „spätestens“ steht in Z 1; dass es auch für die 60 Jahre der Z 2 gilt (Löschtermin, nicht nur Aufbewahrung bis dahin), ist
  eine Lesart. Der gerechnete Tag ist in beiden Lesarten derselbe.
* **Pflicht zur Verarbeitung.** Ob eine Löschung nach § 4 Abs 7 oder 8 durch eine andere Pflicht zur Verarbeitung ausgeschlossen ist
  (Art 17 Abs 3 lit b DSGVO, DSB 2025, siehe „Rechtsprechung“), sagt das Modul nicht: es rechnet nur den Termin. Ob die Pflicht noch besteht,
  ist offen.
* **Ende an einem freien Tag.** Der Wortlaut verschiebt keinen Löschtermin. Das Modul rechnet den Tag ohne Verschiebung (Lesart).
* **Speicherdauer nach § 10 Abs 11.** Der Einschub „gerechnet ab dem Zeitpunkt der Beendigung des Studiums“ steht nach „99 Jahre“. Ob er
  auch für die zehn Jahre der Anschrift und der Zustelladresse gilt, ist offen. Das Modul rechnet beide Fristen ab einem Beginn, den die
  Eingabe nennt, und legt die Wahl nicht fest.
* **Personenbezug (§ 4 Abs 8).** Die 60 Jahre gelten je Datensatz ab der letzten Datenmeldung; die Ausnahme von 20 Jahren gilt nur für
  das Datum nach § 18 Abs 2 Z 1 lit o, die Information, ob ein sonderpädagogischer Förderbedarf festgestellt wurde (eigene Funktion
  `personenbezugStatistikLitO`).

* **Löschung auf Antrag (§ 6 Abs 2 Satz 3).** „nach Ablauf eines Jahres nach dem Ende ihres Schulbesuches“: Am gleich bezeichneten
  Tag ein Jahr danach gibt das Modul `offen` (ob er noch zum Jahr gehört, sagt der Wortlaut nicht), davor `nein` (nach diesem Satz
  besteht der Anspruch nicht; andere Rechte, etwa nach der DSGVO, sind nicht geprüft), danach `ja`. Der Satz betrifft nur den
  Datenverbund der Schulen (nicht die Evidenzen der Schule und nicht die Hochschulen).

## Geltungsbeginn

Die Fristen nach § 4 Abs 7 und 8 und § 10 Abs 11 rechnet das Modul ab einem Abgang, einer letzten Datenmeldung oder einem Studienende
ab dem 8. Jänner 2021 (früher: `none`; `loeschungUeberfaellig` ist dann `.offen`). Das Löschen auf Antrag nach § 6 Abs 2 rechnet es für
Anträge ab dem 23. Juli 2024, davor `offen` (die frühere Fassung kennt dieses Recht nicht; andere Rechte sind nicht geprüft).

## Nicht modelliert

* § 4 Abs 7 Satz 3: „Alle übrigen Daten sind nach Maßgabe schul- und hochschulrechtlicher Bestimmungen zu dem jeweils festgelegten
  Zeitpunkt zu löschen.“ Diese Fristen stehen in anderen Gesetzen und sind nicht gerechnet.
* § 4 Abs 7 Satz 4: Bundesarchivgesetz bleibt unberührt (Verweis; kein eigener Fristwert hier).
* § 4 Abs 1 bis 6 und Abs 7 Satz 2 Z 1 und 2 im Einzelnen: Datenarten (Anlagen 1 und 2) und Zugriffsrechte (§ 4 Abs 4 bis 6).
* § 10 Abs 1 bis 10: Datenverbund, Zweck und Zugriff; Speicherfristen der Semester sind mit der Zahl acht Semester nur als Satzteil
  erwähnt, ohne Rechnung in Tagen (Semesterzählung ist nicht im Gesetz festgelegt).
* § 5a Abs 4 (die wöchentlichen Abgleichdatensätze sind mit Ende des Schuljahres zu löschen) und § 6a Abs 3 Z 2 (Datensätze nicht
  erziehungsberechtigter Eltern sind unverzüglich zu löschen): interne Arbeitsdaten der Behörden, nicht gerechnet. § 6 Abs 1, 3 und 4: Zwecke,
  Abfragerechte und Verordnungsermächtigung des Datenverbunds der Schulen.
* § 18 und § 19 (Bundesstatistik, Bildungsstandregister) und § 20: Speicherung durch die Statistik Austria (nur § 4 Abs 8 ist gerechnet).

## Rechtsprechung

Abgerufen am 31. Dezember 2026 im RIS (Suchworte ‚Bildungsdokumentationsgesetz‘ und ‚Bildungsdokumentationsgesetz Löschung‘ bei Datenschutzbehörde, Bundesverwaltungsgericht, VwGH und OGH):

* In den durchgesehenen Treffern keine Entscheidung zu § 4 Abs 7, § 4 Abs 8 oder § 10 Abs 11 gefunden. Die Fristen dieses Moduls sind nicht ausgelegt.
* DSB 2025-0.710.441 (5. 11. 2025): Die Pflicht zur Verarbeitung nach dem BilDokG 2020 (§ 4 Abs 1 Z 3 mit § 5 Abs 3 und 4) nimmt die Daten
  nach Art 17 Abs 3 lit b DSGVO von der Löschung aus. Die Löschfristen des § 4 Abs 7 nennt die Entscheidung nicht; ob das auch für sie
  gilt, ist offen. Das Modul rechnet die Fristen des § 4 Abs 7 und 8 als
  Löschtermine und sagt nicht, ob die Verarbeitung nach anderen Vorschriften noch verlangt ist (offen, siehe Lesart oben).
* DSK 2005 und 2012 (K120991, K121765, K121917 u. a.): alte Fassung (BildDokG 2002, vor BilDokG 2020), nicht die hier modellierte Fassung.
* BVwG 2026 (W292, W298, W254, W291): Informationsrecht nach § 21 Abs 5 BilDokG 2020, kein Löschungsfall.

Ergebnis: Kein Rechtsprechungssatz zu den modellierten Fristen. Die Zitate bestätigen den Wortlaut der Pflichten, nicht die Auslegung.

Keine Rechtsauskunft. Siehe README.

-/
-- Modultabelle: § 4 Abs 7 und 8, § 6 Abs 2, § 10 Abs 11 BiDokG 2020 (Löschfristen für Schüler- und Studierendendaten) | `loeschfristSvNummer`, `loeschfristSchulleitungZ1`, `loeschfristSchulleitungZ2`, `personenbezugStatistik`, `personenbezugStatistikLitO`, `datenverbundAufbewahrung`, `loeschungAufAntrag`, `zustelladresseSpeicherende`, `studiumMerkmaleSpeicherende`, `loeschungUeberfaellig`

namespace AustrianLawLean.BiDokG.Loeschfristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Datum, ab dem die Fristen von § 4 Abs 7 und 8 und § 10 Abs 11 unverändert gelten (8. Jänner 2021, siehe Kopf). -/
def fassungsDatum : Datum := ⟨2021, 1, 8⟩

/-- Ungeklärte Eingaben: vor der Fassung. -/
def ungeklaert (d : Datum) : Bool := Datum.lt d fassungsDatum

/-- § 4 Abs 7 Satz 1 BiDokG 2020: das Löschdatum der Sozialversicherungsnummer, zwei Jahre nach dem Abgang (`none` vor der Fassung).
    Nach § 10 Abs 11 letzter Satz gilt das auch für den Datenverbund der Universitäten und Hochschulen.
    @key 20011451/p4/abs7/satz1
    @key 20011451/p10/abs11
    @nicht-modelliert 20011451/p4/abs1: Verantwortliche nach Art 4 Z 7 DSGVO und Zuständigkeit, kein Fristwert
    @nicht-modelliert 20011451/p4/abs3: Verordnung über technische und organisatorische Maßnahmen, keine Frist
    @nicht-modelliert 20011451/p4/abs4: Abfrageberechtigungen für Verarbeitung und Zweck, keine Frist
    @nicht-modelliert 20011451/p4/abs5: Maßnahmen gegen unbefugte Abfragen (Z 1 bis 7), keine Frist
    @nicht-modelliert 20011451/p4/abs6: Entzug der Abfrageberechtigung, keine Frist
    @nicht-modelliert 20011451/p4/abs7/s1/satz2: Verweis auf Fristen anderer schul- und hochschulrechtlicher Bestimmungen
    @nicht-modelliert 20011451/p4/abs7/s1/satz3: Bundesarchivgesetz bleibt unberührt, kein Fristwert -/
def loeschfristSvNummer (abgang : Datum) : Option Datum :=
  if ungeklaert abgang then none else some (abgang.plusJahre 2)

/-- § 4 Abs 7 Satz 2 Z 1 BiDokG 2020: die genannten Daten der Schulleitung, zwei Jahre nach dem Abgang (Schlussteil, Lesart oben).
    @key 20011451/p4/abs7/satz2
    @key 20011451/p4/abs7/z1
    @key 20011451/p4/abs7/s1/satz1 -/
def loeschfristSchulleitungZ1 (abgang : Datum) : Option Datum :=
  if ungeklaert abgang then none else some (abgang.plusJahre 2)

/-- § 4 Abs 7 Satz 2 Z 2 BiDokG 2020: die Daten der Anlage 2 Z 6, 7 und 8, 60 Jahre nach dem Abgang (Schlussteil, Lesart oben).
    @key 20011451/p4/abs7/satz2
    @key 20011451/p4/abs7/z2
    @key 20011451/p4/abs7/s1/satz1 -/
def loeschfristSchulleitungZ2 (abgang : Datum) : Option Datum :=
  if ungeklaert abgang then none else some (abgang.plusJahre 60)

/-- § 4 Abs 8 Satz 1 BiDokG 2020: der Personenbezug der Statistik Austria, 60 Jahre nach der letzten Datenmeldung.
    @key 20011451/p4/abs8/satz1 -/
def personenbezugStatistik (letzteMeldung : Datum) : Option Datum :=
  if ungeklaert letzteMeldung then none else some (letzteMeldung.plusJahre 60)

/-- § 4 Abs 8 Satz 2 BiDokG 2020: für das Datum nach § 18 Abs 2 Z 1 lit o nur 20 Jahre nach der letzten Datenmeldung (Ausnahme, Eingabe des Datums).
    @key 20011451/p4/abs8/satz2 -/
def personenbezugStatistikLitO (letzteMeldung : Datum) : Option Datum :=
  if ungeklaert letzteMeldung then none else some (letzteMeldung.plusJahre 20)

/-- Die drei Gruppen von Daten im Datenverbund der Schulen (§ 6 Abs 2 Satz 2). -/
inductive DatenverbundArt where
  /-- Name, Geburtsdatum, E-Mailadresse und bereichsspezifisches Personenkennzeichen (BF). -/
  | stammdaten
  /-- Daten der abschließenden Prüfungen, der entsprechenden Externistenprüfungen und der Berufsreifeprüfungen. -/
  | pruefungsdaten
  /-- Weitere Personenstammdaten und Bildungsdaten. -/
  | uebrige
  deriving DecidableEq

/-- § 6 Abs 2 Satz 2: Wie lange sind die Daten im Datenverbund aufzubewahren? Die Zahl: sieben Schuljahre nach dem letzten
    Schulbesuch (Stammdaten), drei Jahre nach Ablegung der letzten Teilprüfung (Prüfungsdaten), ein Schuljahr (übrige). Die Einheit
    (Schuljahre oder Jahre) folgt dem Wortlaut. Eine Aufbewahrungsdauer, keine Löschfrist.
    @key 20011451/p6/abs2/satz2
    @nicht-modelliert 20011451/p6/abs1: Zwecke des Datenverbunds der Schulen
    @nicht-modelliert 20011451/p6/abs2/satz1: Inhalt des Datenverbunds
    @nicht-modelliert 20011451/p6/abs3: Abfrageberechtigungen
    @nicht-modelliert 20011451/p6/abs4: Verordnung zu Verfahren und Formaten -/
def datenverbundAufbewahrung : DatenverbundArt → Nat
  | .stammdaten => 7
  | .pruefungsdaten => 3
  | .uebrige => 1

/-- Ab diesem Tag kennt § 6 Abs 2 das Löschen auf Antrag (Fassung seit 23. Juli 2024). -/
def antragsrechtSeit : Datum := ⟨2024, 7, 23⟩

/-- § 6 Abs 2 Satz 3: Sind die Daten im Datenverbund der Schulen auf den Antrag am Tag `antrag` zu löschen, wenn der Schulbesuch am
    Tag `schulende` endete? `ja`, wenn der Antrag nach dem Tag ein Jahr danach gestellt wird; `offen` an diesem Tag; davor `nein`.
    Vor dem 23. Juli 2024 und für einen Antrag vor dem Schulende `offen`.
    @key 20011451/p6/abs2/satz3 -/
def loeschungAufAntrag (schulende antrag : Datum) : Wertung :=
  if Datum.lt antrag antragsrechtSeit || Datum.lt antrag schulende then .offen
  else if Datum.lt (schulende.plusJahre 1) antrag then .ja
  else if antrag = schulende.plusJahre 1 then .offen
  else .nein

/-- § 10 Abs 11 BiDokG 2020: Anschrift am Heimatort und Zustelladresse sind „zehn Jahre“ zu speichern. Der Beginn ist eine Eingabe; ob der
    Einschub ‚ab der Beendigung des Studiums‘ auch hier gilt, ist offen (Kopf). Eine Speicherpflicht, keine Löschfrist.
    @key 20011451/p10/abs11 -/
def zustelladresseSpeicherende (beginn : Datum) : Option Datum :=
  if ungeklaert beginn then none else some (beginn.plusJahre 10)

/-- § 10 Abs 11 BiDokG 2020: die Merkmale der Studierenden (Matrikelnummern und anderes) sind 99 Jahre „ab dem Zeitpunkt der Beendigung des
    Studiums“ zu speichern; das Datum ist die Beendigung (Kopf: Einschub, Lesart offen).
    @key 20011451/p10/abs11
    @nicht-modelliert 20011451/p10/abs1: Datenverbund der Universitäten und Hochschulen, Zweck und Umfang, keine Frist
    @nicht-modelliert 20011451/p10/abs2: Studierendenregister, Inhalt der Daten, keine Frist
    @nicht-modelliert 20011451/p10/abs3: Gemeinsame Verantwortliche, keine Frist
    @nicht-modelliert 20011451/p10/abs4: Zwecke des Datenverbunds, keine Frist
    @nicht-modelliert 20011451/p10/abs5: Pflicht der Einrichtungen zur Übermittlung, keine Frist
    @nicht-modelliert 20011451/p10/abs6: Abfrageberechtigung zur Vollziehung, keine Frist
    @nicht-modelliert 20011451/p10/abs7: Abfrageberechtigung aufgrund sondergesetzlicher Regelungen, keine Frist
    @nicht-modelliert 20011451/p10/abs8: Abfrageberechtigung hochschülerschaftsrechtlicher Normen, keine Frist
    @nicht-modelliert 20011451/p10/abs9: Abfrage durch Universitäten und Ministerium, keine Frist
    @nicht-modelliert 20011451/p10/abs10: Vergünstigungen für Studierende, Abfrage ohne Frist
    @nicht-modelliert 20011451/p10/abs12: Auftragsverarbeitung durch die BRZ GmbH, keine Frist
    @nicht-modelliert 20011451/p10/abs13: Verordnung zu Übermittlung, Stichtagen und Formaten, keine Frist -/
def studiumMerkmaleSpeicherende (studiumEnde : Datum) : Option Datum :=
  if ungeklaert studiumEnde then none else some (studiumEnde.plusJahre 99)

/-- Ist eine Löschfrist des § 4 mit dem Tag `frist` am Tag `heute` überfällig? (Nur für § 4, nicht für die Speicherpflicht des § 10.) `ja`, wenn der Tag `frist` vorbei ist (Lesart: „spätestens“ lässt den
    Tag der Frist zu); `nein` am Fristtag und davor (nicht überfällig, damit nicht gelöscht sein muss). `.offen` heißt: keine Frist gerechnet. -/
def loeschungUeberfaellig (frist : Option Datum) (heute : Datum) : Wertung :=
  match frist with
  | none => .offen
  | some f => Wertung.ofBool (Datum.lt f heute)

/-! ## Beispiele und Sätze -/

-- Abgang am 30. Juni 2026: die SV-Nummer ist bis 30. Juni 2028 zu löschen, die Daten nach Anlage 2 bis 30. Juni 2086.
example : loeschfristSvNummer ⟨2026, 6, 30⟩ = some ⟨2028, 6, 30⟩ := by decide
example : loeschfristSchulleitungZ2 ⟨2026, 6, 30⟩ = some ⟨2086, 6, 30⟩ := by decide

-- Löschen auf Antrag (§ 6 Abs 2): Schulende am 4. Juli 2025; am 3. Juli 2026 noch nicht, am Jahrestag offen, ab dem 5. Juli 2026 ja.
example : loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 3⟩ = .nein := by decide
example : loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 4⟩ = .offen := by decide
example : loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 5⟩ = .ja := by decide
-- Grenze des Rechts: 23. Juli 2024.
example : loeschungAufAntrag ⟨2022, 7, 1⟩ ⟨2024, 7, 22⟩ = .offen := by decide
example : loeschungAufAntrag ⟨2022, 7, 1⟩ ⟨2024, 7, 23⟩ = .ja := by decide
-- Antrag am Tag des Schulendes: noch kein Jahr; davor kein Schulende, also offen.
example : loeschungAufAntrag ⟨2026, 7, 3⟩ ⟨2026, 7, 3⟩ = .nein := by decide
example : loeschungAufAntrag ⟨2026, 7, 3⟩ ⟨2026, 7, 2⟩ = .offen := by decide

example : datenverbundAufbewahrung .stammdaten = 7 ∧ datenverbundAufbewahrung .pruefungsdaten = 3 ∧
    datenverbundAufbewahrung .uebrige = 1 := by decide

-- Schaltjahr: Abgang am 29. Februar 2028, zwei Jahre danach gibt es keinen 29. Februar 2030; die Frist endet am 28. Februar 2030.
example : loeschfristSvNummer ⟨2028, 2, 29⟩ = some ⟨2030, 2, 28⟩ := by decide

-- Die Ausnahme (20 Jahre) ist kürzer als die Regel (60 Jahre); beide ab derselben letzten Meldung (ab 8. Jänner 2021).
example : personenbezugStatistikLitO ⟨2025, 10, 1⟩ = some ⟨2045, 10, 1⟩ := by decide
example : personenbezugStatistik ⟨2025, 10, 1⟩ = some ⟨2085, 10, 1⟩ := by decide

-- Vor dem 8. Jänner 2021 wird keine Frist gerechnet, sondern `none`; ab dem Tag schon. Abgang im Juni 2024: Löschung bis Juni 2026.
example : loeschfristSvNummer ⟨2021, 1, 7⟩ = none := by decide
example : loeschfristSvNummer ⟨2021, 1, 8⟩ = some ⟨2023, 1, 8⟩ := by decide
example : loeschfristSvNummer ⟨2024, 6, 28⟩ = some ⟨2026, 6, 28⟩ := by decide

-- Überfälligkeit: am Fristtag noch nicht überfällig, am Tag danach schon.
example : loeschungUeberfaellig (loeschfristSvNummer ⟨2026, 6, 30⟩) ⟨2028, 6, 30⟩ = .nein := by decide
example : loeschungUeberfaellig (loeschfristSvNummer ⟨2026, 6, 30⟩) ⟨2028, 7, 1⟩ = .ja := by decide

-- Nicht-Leerheit der Überfälligkeit: `offen`, wenn keine Frist gerechnet werden kann.
example : loeschungUeberfaellig (loeschfristSvNummer ⟨2021, 1, 7⟩) ⟨2028, 7, 1⟩ = .offen := by decide

-- § 4 Abs 7 Z 1: Daten der Schulleitung zwei Jahre nach dem Abgang.
example : loeschfristSchulleitungZ1 ⟨2026, 6, 30⟩ = some ⟨2028, 6, 30⟩ := by decide
-- § 10 Abs 11: zehn Jahre für Anschrift und Zustelladresse, 99 Jahre für die Merkmale der Studierenden.
example : zustelladresseSpeicherende ⟨2026, 6, 30⟩ = some ⟨2036, 6, 30⟩ := by decide
example : studiumMerkmaleSpeicherende ⟨2026, 6, 30⟩ = some ⟨2125, 6, 30⟩ := by decide

end AustrianLawLean.BiDokG.Loeschfristen

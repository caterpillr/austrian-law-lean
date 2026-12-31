import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bildungsdokumentationsgesetz 2020: Löschfristen für Schüler- und Studierendendaten (§ 4 Abs 7 und 8, § 10 Abs 11)

Fassung: RIS, Bildungsdokumentationsgesetz 2020 (BiDokG 2020, Gesetzesnummer 20011451, BGBl. I Nr. 25/2020), geltende Fassung am
31. Dezember 2026. Dokumentnummern: § 4 `NOR40269769` und § 10 `NOR40269775` (seit 1. September 2025). Die Fassungen davor
(§ 4 seit 23. Juli 2024 und 8. Jänner 2021, § 10 seit 8. Jänner 2021) sind nicht verglichen: Eine Frage zu Daten, deren Abgang oder
letzte Meldung vor dem 1. September 2025 liegt, bekommt keine Frist.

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

## Geltungsbeginn

Die Fassungen von § 4 und § 10 gelten seit 1. September 2025 (Dokumentnummern oben). Für einen Abgang, eine letzte Datenmeldung oder ein
Studienende vor diesem Tag rechnet das Modul keine Frist (`none`; `loeschungUeberfaellig` ist dann `.offen`).

## Nicht modelliert

* § 4 Abs 7 Satz 3: „Alle übrigen Daten sind nach Maßgabe schul- und hochschulrechtlicher Bestimmungen zu dem jeweils festgelegten
  Zeitpunkt zu löschen.“ Diese Fristen stehen in anderen Gesetzen und sind nicht gerechnet.
* § 4 Abs 7 Satz 4: Bundesarchivgesetz bleibt unberührt (Verweis; kein eigener Fristwert hier).
* § 4 Abs 1 bis 6 und Abs 7 Satz 2 Z 1 und 2 im Einzelnen: Datenarten (Anlagen 1 und 2) und Zugriffsrechte (§ 4 Abs 4 bis 6).
* § 10 Abs 1 bis 10: Datenverbund, Zweck und Zugriff; Speicherfristen der Semester sind mit der Zahl acht Semester nur als Satzteil
  erwähnt, ohne Rechnung in Tagen (Semesterzählung ist nicht im Gesetz festgelegt).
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
-- Modultabelle: § 4 Abs 7 und 8, § 10 Abs 11 BiDokG 2020 (Löschfristen für Schüler- und Studierendendaten) | `loeschfristSvNummer`, `loeschfristSchulleitungZ1`, `loeschfristSchulleitungZ2`, `personenbezugStatistik`, `personenbezugStatistikLitO`, `zustelladresseSpeicherende`, `studiumMerkmaleSpeicherende`, `loeschungUeberfaellig`

namespace AustrianLawLean.BiDokG.Loeschfristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Datum, ab dem die Fassung von § 4 und § 10 gilt (1. September 2025). -/
def fassungsDatum : Datum := ⟨2025, 9, 1⟩

/-- Ungeklärte Eingaben: vor der Fassung (nicht verglichen). -/
def ungeklaert (d : Datum) : Bool := Datum.lt d fassungsDatum

/-- § 4 Abs 7 Satz 1 BiDokG 2020: das Löschdatum der Sozialversicherungsnummer, zwei Jahre nach dem Abgang (`none` vor der Fassung).
    Nach § 10 Abs 11 letzter Satz gilt das auch für den Datenverbund der Universitäten und Hochschulen.
    @key 20011451/p4/abs7/satz1
    @key 20011451/p10/abs11
    @nicht-modelliert 20011451/p4/abs1: Verantwortliche nach Art 4 Z 7 DSGVO und Zuständigkeit, kein Fristwert
    @nicht-modelliert 20011451/p4/abs3: Verordnung über technische und organisatorische Maßnahmen, keine Frist
    @nicht-modelliert 20011451/p4/abs4: Abfrageberechtigungen für Verarbeitung und Zweck, keine Frist
    @nicht-modelliert 20011451/p4/abs5: Maßnahmen gegen unbefugte Abfragen (Z 1 bis 7), keine Frist
    @nicht-modelliert 20011451/p4/abs6: Entzug der Abfrageberechtigung, keine Frist -/
def loeschfristSvNummer (abgang : Datum) : Option Datum :=
  if ungeklaert abgang then none else some (abgang.plusJahre 2)

/-- § 4 Abs 7 Satz 2 Z 1 BiDokG 2020: die genannten Daten der Schulleitung, zwei Jahre nach dem Abgang (Schlussteil, Lesart oben).
    @key 20011451/p4/abs7/satz2 -/
def loeschfristSchulleitungZ1 (abgang : Datum) : Option Datum :=
  if ungeklaert abgang then none else some (abgang.plusJahre 2)

/-- § 4 Abs 7 Satz 2 Z 2 BiDokG 2020: die Daten der Anlage 2 Z 6, 7 und 8, 60 Jahre nach dem Abgang (Schlussteil, Lesart oben).
    @key 20011451/p4/abs7/satz2 -/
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

-- Schaltjahr: Abgang am 29. Februar 2028, zwei Jahre danach gibt es keinen 29. Februar 2030; die Frist endet am 28. Februar 2030.
example : loeschfristSvNummer ⟨2028, 2, 29⟩ = some ⟨2030, 2, 28⟩ := by decide

-- Die Ausnahme (20 Jahre) ist kürzer als die Regel (60 Jahre); beide ab derselben letzten Meldung (nach der Fassung).
example : personenbezugStatistikLitO ⟨2025, 10, 1⟩ = some ⟨2045, 10, 1⟩ := by decide
example : personenbezugStatistik ⟨2025, 10, 1⟩ = some ⟨2085, 10, 1⟩ := by decide

-- Eingabe vor der Fassung (1. September 2025): keine Frist gerechnet, sondern `none` (nicht verglichen).
example : loeschfristSvNummer ⟨2025, 8, 31⟩ = none := by decide
example : loeschfristSvNummer ⟨2025, 9, 1⟩ = some ⟨2027, 9, 1⟩ := by decide

-- Überfälligkeit: am Fristtag noch nicht überfällig, am Tag danach schon.
example : loeschungUeberfaellig (loeschfristSvNummer ⟨2026, 6, 30⟩) ⟨2028, 6, 30⟩ = .nein := by decide
example : loeschungUeberfaellig (loeschfristSvNummer ⟨2026, 6, 30⟩) ⟨2028, 7, 1⟩ = .ja := by decide

-- Nicht-Leerheit der Überfälligkeit: `offen`, wenn keine Frist gerechnet werden kann.
example : loeschungUeberfaellig (loeschfristSvNummer ⟨2025, 8, 31⟩) ⟨2028, 7, 1⟩ = .offen := by decide

end AustrianLawLean.BiDokG.Loeschfristen

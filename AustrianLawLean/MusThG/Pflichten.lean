import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Berufspflichten der Musiktherapie (§§ 24, 27, 27a, 28 bis 31, 33, 34, 36 Abs 5 und 37 Abs 5 Musiktherapiegesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Musiktherapiegesetz (MusThG), Gesetzesnummer `20005868`: § 24 (`NOR40099607`),
§ 28 (`NOR40099611`), § 29 (`NOR40161762`), § 30 (`NOR40205099`), § 31 (`NOR40205100`), § 33 (`NOR40099616`), § 34 (`NOR40205102`),
§ 27 (`NOR40261853`), § 27a (`NOR40261860`), § 36 (`NOR40261855`), § 37 (`NOR40205104`).

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 24 Abs 1:** „binnen einem Monat zu erstatten“; Z 9 „Unterbrechung der Berufsausübung, wenn sie voraussichtlich mehr als drei
  Monate übersteigen wird“
* **§ 27 Abs 4:** „dürfen eine Person nur mit deren Einwilligung oder erforderlichenfalls mit Einwilligung (Zustimmung) deren
  gesetzlichen Vertreters (Vertreterin) behandeln.“
* **§ 27a Abs 1:** „bei fachlich oder örtlich begründeter Notwendigkeit im Einvernehmen mit Patientinnen bzw. Patienten“
* **§ 28:** „insgesamt zumindest im Ausmaß von 90 Einheiten innerhalb eines Zeitraumes von drei Jahren, zu entsprechen.“
* **§ 29 Abs 2:** „Nach erbrachter musiktherapeutischer Leistung haben Musiktherapeuten (Musiktherapeutinnen), sofern nicht eine direkte
  Abrechnung mit einem inländischen Träger der Sozialversicherung oder der Krankenfürsorge erfolgt, eine Rechnung über diese
  auszustellen.“
* **§ 30 Abs 4:** „haben die Dokumentation gemäß Abs. 1 mindestens zehn Jahre aufzubewahren.“
* **§ 31 Abs 2:** „insofern Auskünfte über die Behandlung zu erteilen, als diese das Vertrauensverhältnis zur behandelten Person nicht
  gefährden.“
* **§ 33 Abs 2:** „Rechtsgeschäfte, die gegen dieses Verbot verstoßen, sind nichtig.“
* **§ 34 Abs 2 Z 1:** „Die Mindestversicherungssumme hat 400 000 Euro für jeden Versicherungsfall zu betragen.“
* **§ 36 Abs 5:** „insgesamt im Ausmaß von 180 Einheiten innerhalb eines Zeitraumes von drei Jahren ab dem Zeitpunkt der Eintragung in
  die Musiktherapeutenliste zu absolvieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§§ 24, 28 und 33 gelten seit dem 1. 7. 2009 unverändert. Die Mindestversicherungssumme von 400 000 Euro und das Verbot der
beschränkten Nachhaftung (§ 34) sowie die zehn Jahre Aufbewahrung (§ 30 Abs 4) lauten seit dem 1. 7. 2009 gleich; die früheren
Fassungen sind am 30. Dezember 2026 gelesen. § 27a gilt seit dem 1. 1. 2025. Funktionen mit Datum geben für frühere Tage `none` oder
offen. Die Funktionen ohne Datum (Einwilligung, Aufklärung, Rechnung, Einsicht, Auskunft, Vergütungen) antworten nur für die heutige
Rechtslage.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Titelsuche „Musiktherapiegesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz.

## Lesarten

* **Monatsfrist der Meldung (§ 24 Abs 1):** Sie beginnt mit dem Sachverhalt und endet am gleich bezeichneten Tag des Folgemonats. Ob
  sich ein Ende an einem freien Tag verschiebt, ist offen; ebenso, ob eine vor dem Ende abgesendete, danach eingelangte Meldung genügt.
* **Frühjahr 2020:** Die Monatsfrist des § 24 Abs 1 ist eine Meldepflicht außerhalb eines Verfahrens; die Fristenunterbrechung
  des COVID-19-VwBG für Verwaltungsverfahren wendet das Modell auf sie nicht an.
* **Online-Musiktherapie (§ 27a Abs 1):** Der Satz nennt „jeweils synchrone audio- und videobasierte Musiktherapie“. Ohne Bild deckt
  § 27a die Leistung nicht; ob eine andere Bestimmung sie zulässt oder verbietet, ist offen. Die Dokumentation der Notwendigkeit
  (Abs 2) ist eine Pflicht, keine Bedingung der Zulässigkeit.
* **Aufbewahrung (§ 30 Abs 4):** Der Text nennt keinen Beginn der zehn Jahre. Sicher aufzubewahren ist bis zehn Jahre nach der
  Aufzeichnung; nach Ablauf von zehn Jahren ab dem Ende der Behandlung verlangt Abs 4 nichts mehr; dazwischen offen. „mindestens“:
  Ein Ende der Aufbewahrung, das die Vernichtung geböte, ordnet Abs 4 nicht an.
* **Sonderfortbildung (§ 36 Abs 5, § 37 Abs 5):** „ab dem Zeitpunkt der Eintragung“ beschreibt einen einzigen Zeitraum; danach gilt
  wieder § 28. Ein Dreijahreszeitraum, der teils davor und teils danach liegt, ist nicht geregelt.
* **Zeitraum nach § 28:** „innerhalb eines Zeitraumes von drei Jahren“ sagt nicht, wann er beginnt. Das Modell bewertet den Zeitraum,
  den der Aufrufer angibt.

## Befunde

* **Eine Versicherungssumme unter 400 000 Euro je Versicherungsfall genügt nicht (`versicherung_zu_klein`):** für eigenverantwortlich
  Berechtigte an Tagen seit dem 1. 7. 2009.

## Nicht modelliert

* @nicht-modelliert 20005868/p29/abs2/satz2: diskriminierungsfreie Rechnungslegung (Maßstab ohne Zahl).
* §§ 6 Abs 3, 7 Abs 2 (Zuweisung vor der zweiten Behandlung) und 8 (Anstellung, Anordnung, Aufsicht): nicht modelliert.
* @nicht-modelliert 20005868/p37/abs1: Voraussetzungen der damaligen Eintragung (Antrag bis 1. 7. 2011); nur ihr Ergebnis ist Eingabe.
* @nicht-modelliert 20005868/p37/abs2: Verfahren der damaligen Eintragung.
* @nicht-modelliert 20005868/p37/abs3: Umfang der Berechtigung (mitverantwortlich).
* @nicht-modelliert 20005868/p37/abs4: Berufsbezeichnung und Hinweis auf den Umfang der Berechtigung.
* @nicht-modelliert 20005868/p37/abs6: Verweis auf die übrigen Bestimmungen.
* @nicht-modelliert 20005868/p33/abs2/satz3: Rückforderung von Leistungen aus nichtigen Geschäften („kann“; Bereicherungsrecht).
* @nicht-modelliert 20005868/p37/abs5/satz2: schriftlicher Nachweis der Sonderfortbildung unmittelbar nach Ablauf.
* @nicht-modelliert 20005868/p37/abs5/satz3: Die ungerechtfertigte Nichterfüllung gilt als Wegfall einer Voraussetzung; die
  Folge für mitverantwortlich Berechtigte führt das Modell nicht.
* @nicht-modelliert 20005868/p24/abs2: Registerführung durch die Bundesministerin.
* @nicht-modelliert 20005868/p27/abs1: Sorgfaltspflicht nach wissenschaftlichen Methoden (Maßstab ohne Zahl).
* @nicht-modelliert 20005868/p27/abs2: Persönliche Berufsausübung und Hilfspersonen unter Anordnung und Aufsicht.
* @nicht-modelliert 20005868/p27/abs3: Beschränkung auf nachweislich beherrschte Gebiete.
* @nicht-modelliert 20005868/p27/abs5: Rechtzeitige Mitteilung des Rücktritts (ohne Zahl).
* @nicht-modelliert 20005868/p27/abs6: Qualitätsberichterstattung und Patientenbefragungen.
* @nicht-modelliert 20005868/p30/abs1: Inhalte der Dokumentation (zehn Punkte, „sofern sie Gegenstand … sind“).
* @nicht-modelliert 20005868/p30/abs5: Übergabe der Dokumentation nach dem Tod.
* @nicht-modelliert 20005868/p30/abs6: Pflichten der Übernehmer und Vernichtung nach Ablauf.
* @nicht-modelliert 20005868/p33/abs1: Verbot unsachlicher und unwahrer Information.
* @nicht-modelliert 20005868/p34/abs3: Meldepflicht der Versicherer.
* @nicht-modelliert 20005868/p34/abs4: Nachweis des Bestands auf Verlangen.
* @nicht-modelliert 20005868/p34/abs5: Auskunft über die Versicherung an Patienten.
* @nicht-modelliert 20005868/p34/abs6: Direktanspruch gegen den Versicherer (zivilrechtlich, ohne Schadensberechnung).
* @nicht-modelliert 20005868/p26: Führen der Berufsbezeichnungen.
* § 32 (Verschwiegenheit und Anzeigepflicht): in `AustrianLawLean.MusThG.Verschwiegenheit`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 24, 27, 27a, 28 bis 31, 33, 34, 36 Abs 5 und 37 Abs 5 Musiktherapiegesetz | `versicherung_zu_klein`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende

namespace AustrianLawLean.MusThG.Pflichten

/-- Inkrafttreten des Gesetzes (§ 39 Abs 1). -/
def inkrafttreten : Datum := ⟨2009, 7, 1⟩


/-! ## Meldepflichten (§ 24 Abs 1) -/

/-- Die Sachverhalte des § 24 Abs 1 Z 1 bis 10. -/
inductive Sachverhalt where
  /-- Z 1: Namensänderung. -/
  | name
  /-- Z 2: Änderung oder Erwerb von akademischen Graden. -/
  | akademischerGrad
  /-- Z 3: Änderung der Staatsangehörigkeit. -/
  | staatsangehoerigkeit
  /-- Z 4: Änderung des Hauptwohnsitzes oder gewöhnlichen Aufenthalts. -/
  | wohnsitz
  /-- Z 5: Änderung der Zustelladresse. -/
  | zustelladresse
  /-- Z 6: Änderung von Arbeitsorten; `nurWebOderEmail` betrifft nur Web- oder E-Mail-Adresse, `eingetragenInListe`, ob diese
  eingetragen ist. -/
  | arbeitsort (nurWebOderEmail eingetragenInListe : Bool)
  /-- Z 7: Änderung von Arbeitsschwerpunkten; nur, wenn sie in die Liste eingetragen sind. -/
  | arbeitsschwerpunkt (eingetragenInListe : Bool)
  /-- Z 8: Änderung der Befähigung in Fremdsprachen; nur, wenn sie in die Liste eingetragen ist. -/
  | fremdsprache (eingetragenInListe : Bool)
  /-- Z 9: Unterbrechung der Berufsausübung; `voraussichtlichMehrAlsDreiMonate`. -/
  | unterbrechung (voraussichtlichMehrAlsDreiMonate : Bool)
  /-- Z 10: Verzicht auf die Berufsausübung. -/
  | verzicht

/-- @key 20005868/p24/abs1

§ 24 Abs 1: ob der Sachverhalt zu melden ist. -/
def meldepflichtig : Sachverhalt → Bool
  | .name | .akademischerGrad | .staatsangehoerigkeit | .wohnsitz | .zustelladresse | .verzicht => true
  | .arbeitsort nurWeb eingetragen => !nurWeb || eingetragen
  | .arbeitsschwerpunkt e | .fremdsprache e => e
  | .unterbrechung mehr => mehr

/-- @key 20005868/p24/abs1

§ 24 Abs 1: ob eine am `abgesendet` abgeschickte und am `meldung` eingelangte Meldung die Monatsfrist ab dem Sachverhalt (`eintritt`) wahrt. `none`: nicht meldepflichtig. Vor dem
1. 7. 2009 oder vor dem Sachverhalt offen. -/
def meldungRechtzeitigW (s : Sachverhalt) (eintritt abgesendet meldung : Datum) : Option Wertung :=
  if !meldepflichtig s then none
  else if Datum.le inkrafttreten eintritt && Datum.le eintritt meldung then
    let eingelangt := rechtzeitigMitOderOhneVerschiebung (eintritt.plusMonate 1) meldung
    some (if eingelangt = nein ∧ rechtzeitigMitOderOhneVerschiebung (eintritt.plusMonate 1) abgesendet ≠ nein then offen else eingelangt)
  else some offen

example : meldepflichtig .name ∧ meldepflichtig .akademischerGrad ∧ meldepflichtig .staatsangehoerigkeit ∧ meldepflichtig .wohnsitz ∧
    meldepflichtig .zustelladresse ∧ meldepflichtig .verzicht ∧ meldepflichtig (.arbeitsort false false) ∧
    meldepflichtig (.arbeitsort true true) ∧ meldepflichtig (.arbeitsort true false) = false ∧
    meldepflichtig (.arbeitsschwerpunkt true) ∧ meldepflichtig (.arbeitsschwerpunkt false) = false ∧
    meldepflichtig (.fremdsprache true) ∧ meldepflichtig (.fremdsprache false) = false ∧
    meldepflichtig (.unterbrechung true) ∧ meldepflichtig (.unterbrechung false) = false := by decide

/-- 10. 3. 2027 (Mittwoch): bis zum 10. 4. 2027, einem Samstag, sicher; am Montag, dem 12., offen; ab dem 13. verspätet. -/
example : meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ ⟨2027, 4, 10⟩ = some ja ∧
    meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ ⟨2027, 4, 12⟩ = some offen ∧
    meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ ⟨2027, 4, 13⟩ = some nein ∧
    meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ ⟨2027, 4, 15⟩ = some offen ∧
    meldungRechtzeitigW (.unterbrechung false) ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ ⟨2027, 4, 10⟩ = none ∧
    meldungRechtzeitigW .name ⟨2009, 6, 30⟩ ⟨2009, 7, 1⟩ ⟨2009, 7, 1⟩ = some offen ∧
    meldungRechtzeitigW .name ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ ⟨2027, 3, 9⟩ = some offen := by decide +kernel

/-! ## Behandlung (§§ 27 Abs 4, 27a) -/

/-- @key 20005868/p27/abs4

§ 27 Abs 4: ohne Einwilligung der Person, erforderlichenfalls der gesetzlichen Vertretung, darf nicht behandelt werden.
`vertreterErforderlich` sagt, ob es auf die Vertretung ankommt. Das Ergebnis `true` heißt nur, dass Abs 4 nicht entgegensteht. -/
def einwilligungSteht (person vertreterErforderlich vertreter : Bool) : Bool :=
  if vertreterErforderlich then vertreter else person

/-- Die Voraussetzungen des § 27a Abs 1. -/
structure Online where
  /-- Fachlich oder örtlich begründete Notwendigkeit. -/
  notwendig : Wertung
  /-- Einvernehmen mit der Patientin bzw. dem Patienten. -/
  einvernehmen : Bool
  /-- Synchrone audio- und videobasierte Erbringung. -/
  synchronAudioVideo : Bool
  /-- Nur fernmündlich (Telefon ohne Bild). -/
  nurFernmuendlich : Bool
  /-- Berufspflichten, Verschwiegenheit und bestmögliche Barrierefreiheit gewährleistet. -/
  gewaehrleistet : Wertung

/-- Beginn des § 27a (BGBl. I Nr. 49/2024). -/
def onlineAb : Datum := ⟨2025, 1, 1⟩

/-- @key 20005868/p27a/abs1

§ 27a Abs 1: ob die IT-gestützte oder fernmündliche Leistung von § 27a gedeckt ist (`nein` heißt nur: nicht durch § 27a). Vor dem
1. 1. 2025 offen. Für die nur fernmündliche Leistung ist das Ergebnis, soweit sonst alles vorliegt, `offen`: Nach der einen Lesart
gilt „synchrone audio- und videobasierte“ auch für das Telefon, nach der anderen nennt das Wort „fernmündlich“ eine eigene Form. -/
def onlineVonParagraph27aGedecktW (o : Online) (tag : Datum) : Wertung :=
  if Datum.le onlineAb tag then
    und o.notwendig (und (ofBool o.einvernehmen)
      (und (if o.nurFernmuendlich && !o.synchronAudioVideo then offen else ofBool o.synchronAudioVideo) o.gewaehrleistet))
  else offen

/-- @key 20005868/p27a/abs2

§ 27a Abs 2: eine erbrachte Online-Leistung ohne dokumentierte Begründung der Notwendigkeit verletzt die Dokumentationspflicht. -/
def onlineDokumentationVerletzt (onlineErbracht begruendungDokumentiert : Bool) : Bool := onlineErbracht && !begruendungDokumentiert

example : einwilligungSteht true false false = true ∧ einwilligungSteht false false true = false ∧
    einwilligungSteht true true false = false ∧ einwilligungSteht false true true = true := by decide
example : onlineVonParagraph27aGedecktW ⟨ja, true, true, false, ja⟩ ⟨2026, 1, 1⟩ = ja ∧
    onlineVonParagraph27aGedecktW ⟨ja, true, false, false, ja⟩ ⟨2026, 1, 1⟩ = nein ∧
    onlineVonParagraph27aGedecktW ⟨ja, false, true, false, ja⟩ ⟨2026, 1, 1⟩ = nein ∧
    onlineVonParagraph27aGedecktW ⟨offen, true, true, false, ja⟩ ⟨2026, 1, 1⟩ = offen ∧
    onlineVonParagraph27aGedecktW ⟨ja, true, true, false, nein⟩ ⟨2026, 1, 1⟩ = nein ∧
    onlineVonParagraph27aGedecktW ⟨ja, true, true, false, ja⟩ ⟨2024, 12, 31⟩ = offen ∧
    onlineVonParagraph27aGedecktW ⟨ja, true, false, true, ja⟩ ⟨2026, 1, 1⟩ = offen := by decide
example : onlineDokumentationVerletzt true false = true ∧ onlineDokumentationVerletzt true true = false ∧
    onlineDokumentationVerletzt false false = false := by decide

/-! ## Fortbildung (§ 28, § 36 Abs 5, § 37 Abs 5) -/

/-- Auf welchem Weg die Person in die Liste gekommen ist, soweit das die Fortbildung betrifft. -/
inductive Uebergang where
  /-- Nicht nach den Übergangsbestimmungen, oder nach § 36 Abs 1 Z 6 (nur § 28). -/
  | keiner
  /-- § 36 Abs 1 Z 7. -/
  | p36z7
  /-- § 37 (mitverantwortlich). -/
  | p37
  deriving DecidableEq

/-- @key 20005868/p28
@key 20005868/p36/abs5/satz1
@key 20005868/p37/abs5/satz1

Mindesteinheiten an Fortbildung und Supervision in einem Zeitraum von drei Jahren, der am `beginn` anfängt: 180 im ersten Zeitraum
ab der Eintragung bei § 36 Abs 1 Z 7 und § 37, sonst 90. `none`: der Zeitraum liegt teils in, teils nach dem Sonderzeitraum, er
beginnt vor der Eintragung, oder die Eintragung liegt vor dem 1. 7. 2009. -/
def mindestEinheiten (u : Uebergang) (eintragung beginn : Datum) : Option Nat :=
  if !Datum.le inkrafttreten eintragung || !Datum.le eintragung beginn then none
  else if u = .keiner then some 90
  else if beginn = eintragung then some 180
  else if Datum.lt (eintragung.plusJahre 3) beginn then some 90
  else none

/-- Ob die Fortbildung für diesen Zeitraum genügt: die Zahl der Einheiten und `artEntspricht` (regelmäßiger Besuch von
Veranstaltungen über aktuelle Entwicklungen und Inanspruchnahme von Supervision). -/
def fortbildungGenuegtW (u : Uebergang) (eintragung beginn : Datum) (einheiten : Nat) (artEntspricht : Wertung) : Wertung :=
  match mindestEinheiten u eintragung beginn with
  | some m => und (ofBool (m ≤ einheiten)) artEntspricht
  | none => offen

example : mindestEinheiten .keiner ⟨2015, 1, 1⟩ ⟨2027, 1, 1⟩ = some 90 ∧ mindestEinheiten .p36z7 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ = some 180 ∧
    mindestEinheiten .p37 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ = some 180 ∧ mindestEinheiten .p37 ⟨2010, 1, 1⟩ ⟨2013, 1, 1⟩ = none ∧ mindestEinheiten .p37 ⟨2010, 1, 1⟩ ⟨2013, 1, 2⟩ = some 90 ∧
    mindestEinheiten .p37 ⟨2010, 1, 1⟩ ⟨2012, 12, 31⟩ = none ∧ mindestEinheiten .keiner ⟨2009, 6, 30⟩ ⟨2027, 1, 1⟩ = none ∧ mindestEinheiten .keiner ⟨2015, 1, 1⟩ ⟨2014, 12, 31⟩ = none := by
  decide +kernel
example : fortbildungGenuegtW .keiner ⟨2015, 1, 1⟩ ⟨2024, 1, 1⟩ 90 ja = ja ∧
    fortbildungGenuegtW .keiner ⟨2015, 1, 1⟩ ⟨2024, 1, 1⟩ 89 ja = nein ∧ fortbildungGenuegtW .keiner ⟨2015, 1, 1⟩ ⟨2024, 1, 1⟩ 90 offen = offen ∧
    fortbildungGenuegtW .p37 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ 179 ja = nein ∧ fortbildungGenuegtW .p37 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ 180 ja = ja ∧
    fortbildungGenuegtW .p37 ⟨2010, 1, 1⟩ ⟨2011, 1, 1⟩ 200 ja = offen := by decide +kernel

/-- Ausgewiesen (folgt aus der Definition). § 36 Abs 5 und § 37 Abs 5 gegenüber § 28: im ersten Zeitraum ab der Eintragung das Doppelte. -/
theorem fortbildung_doppelt_im_ersten_zeitraum (u : Uebergang) (e : Datum) (hu : u ≠ .keiner)
    (hi : Datum.le inkrafttreten e = true) :
    mindestEinheiten u e e = (mindestEinheiten .keiner e e).map (· * 2) := by
  have he : Datum.le e e = true := by simp [Datum.le]
  simp [mindestEinheiten, hi, he, hu]

example : mindestEinheiten .p36z7 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ = (mindestEinheiten .keiner ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩).map (· * 2) :=
  fortbildung_doppelt_im_ersten_zeitraum _ _ (by decide) (by decide)

/-! ## Aufklärung, Rechnung, Einsicht und Auskunft (§§ 29 bis 31) -/

/-- @key 20005868/p29/abs1

§ 29 Abs 1: Ablauf, Risiken und Alternativen immer; die Preise nicht, wenn direkt mit Sozialversicherung oder Krankenfürsorge
abgerechnet wird. -/
def aufklaerungVollstaendig (ablauf risiken alternativen preise direktAbrechnung : Bool) : Bool :=
  ablauf && risiken && alternativen && (direktAbrechnung || preise)

/-- @key 20005868/p29/abs2/satz1

§ 29 Abs 2: Rechnungspflicht nach erbrachter Leistung, außer bei direkter Abrechnung. -/
def rechnungspflicht (leistungErbracht direktAbrechnung : Bool) : Bool := leistungErbracht && !direktAbrechnung

/-- Wer Einsicht oder Auskunft verlangt. -/
inductive Verlangende where
  /-- Die behandelte Person. -/
  | behandelte
  /-- Die gesetzliche Vertretung. -/
  | vertretung
  /-- Von der behandelten Person als berechtigt benannte Person. -/
  | benannte
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq

/-- @key 20005868/p30/abs2

§ 30 Abs 2: Einsicht in die Dokumentation auf Verlangen, Kopien gegen Kostenersatz. Für die gesetzliche Vertretung heißt es
„erforderlichenfalls“ (`vertretungErforderlich`). `offen`: Abs 2 nennt die Person nicht. -/
def einsichtW (w : Verlangende) (vertretungErforderlich : Bool) : Wertung :=
  match w with
  | .behandelte | .benannte => ja
  | .vertretung => if vertretungErforderlich then ja else offen
  | .andere => offen

/-- @key 20005868/p31/abs1
@key 20005868/p31/abs2

§ 31: Auskunft über die Behandlung; der behandelten Person vollständig, gesetzlicher Vertretung und benannten Personen nur, soweit
sie das Vertrauensverhältnis nicht gefährdet (`gefaehrdet`). Für andere sagt § 31 nichts (offen). -/
def auskunftW (w : Verlangende) (gefaehrdet : Wertung) : Wertung :=
  match w with
  | .behandelte => ja
  | .vertretung | .benannte => nicht gefaehrdet
  | .andere => offen

/-- @key 20005868/p30/abs4

§ 30 Abs 4: ob am `tag` die Aufzeichnung noch aufzubewahren ist. Bis zehn Jahre nach der Aufzeichnung sicher, nach zehn Jahren ab
dem Behandlungsende nicht mehr nach Abs 4, dazwischen offen. Vor dem 1. 7. 2009 aufgezeichnet: offen. -/
def aufbewahrungPflichtW (aufzeichnung behandlungsende tag : Datum) : Wertung :=
  if Datum.le inkrafttreten aufzeichnung && Datum.le aufzeichnung behandlungsende then
    if Datum.le tag (aufzeichnung.plusJahre 10) then ja
    else if Datum.le tag (behandlungsende.plusJahre 10) then offen else nein
  else offen

example : aufklaerungVollstaendig true true true false true = true ∧ aufklaerungVollstaendig true true true false false = false ∧
    aufklaerungVollstaendig true true true true false = true ∧ aufklaerungVollstaendig false true true true false = false ∧
    aufklaerungVollstaendig true false true true false = false ∧ aufklaerungVollstaendig true true false true false = false := by decide
example : rechnungspflicht true false = true ∧ rechnungspflicht true true = false ∧ rechnungspflicht false false = false := by decide
example : einsichtW .behandelte false = ja ∧ einsichtW .benannte false = ja ∧ einsichtW .vertretung true = ja ∧
    einsichtW .vertretung false = offen ∧ einsichtW .andere true = offen := by decide
example : auskunftW .behandelte ja = ja ∧ auskunftW .vertretung ja = nein ∧ auskunftW .benannte nein = ja ∧
    auskunftW .vertretung offen = offen ∧ auskunftW .andere nein = offen := by decide
example : aufbewahrungPflichtW ⟨2016, 3, 1⟩ ⟨2016, 6, 1⟩ ⟨2026, 3, 1⟩ = ja ∧
    aufbewahrungPflichtW ⟨2016, 3, 1⟩ ⟨2016, 6, 1⟩ ⟨2026, 3, 2⟩ = offen ∧
    aufbewahrungPflichtW ⟨2016, 3, 1⟩ ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ = offen ∧
    aufbewahrungPflichtW ⟨2016, 3, 1⟩ ⟨2016, 6, 1⟩ ⟨2026, 6, 2⟩ = nein ∧
    aufbewahrungPflichtW ⟨2009, 6, 1⟩ ⟨2016, 6, 1⟩ ⟨2012, 1, 1⟩ = offen := by decide +kernel

/-! ## Provisionsverbot (§ 33 Abs 2 und 3) -/

/-- @key 20005868/p33/abs2/satz1
@key 20005868/p33/abs3

§ 33 Abs 2 Satz 1 und Abs 3: verboten sind Geben, Nehmen und Sich-zusichern-Lassen von Vergütungen für die Zuweisung oder
Empfehlung zur Musiktherapie, auch durch andere physische und juristische Personen. -/
def verguetungVerboten (verguetung fuerZuweisungOderEmpfehlung : Bool) : Bool := verguetung && fuerZuweisungOderEmpfehlung

/-- @key 20005868/p33/abs2/satz2

§ 33 Abs 2 Satz 2: verbotswidrige Rechtsgeschäfte sind nichtig (Satz 3: Leistungen können zurückgefordert werden). `false` heißt
nur, dass § 33 sie nicht nichtig macht. -/
def nichtigNachParagraph33 (verguetung fuerZuweisungOderEmpfehlung : Bool) : Bool :=
  verguetungVerboten verguetung fuerZuweisungOderEmpfehlung

example : nichtigNachParagraph33 true true = true ∧ nichtigNachParagraph33 true false = false ∧
    nichtigNachParagraph33 false true = false := by decide

/-! ## Haftpflichtversicherung (§ 34 Abs 1 und 2) -/

/-- Ein Versicherungsvertrag, soweit § 34 ihn prüft. -/
structure Versicherung where
  /-- Versicherungssumme je Versicherungsfall, in Cent. -/
  summeJeFall : Nat
  /-- Die Nachhaftung ist ausgeschlossen oder zeitlich begrenzt. -/
  nachhaftungBeschraenkt : Bool
  /-- Gedeckt sind die aus der Berufsausübung entstehenden Schadenersatzansprüche (§ 34 Abs 1). -/
  decktBerufsausuebung : Bool
  /-- Der Versicherer ist zum Geschäftsbetrieb in Österreich berechtigt. -/
  versichererZugelassen : Bool

/-- Mindestversicherungssumme (§ 34 Abs 2 Z 1), in Cent. -/
def mindestsumme : Nat := 40000000

/-- @key 20005868/p34/abs2

§ 34 Abs 2: ob der Vertrag die Mindestanforderungen erfüllt. -/
def vertragGenuegt (v : Versicherung) : Bool :=
  mindestsumme ≤ v.summeJeFall && !v.nachhaftungBeschraenkt && v.decktBerufsausuebung && v.versichererZugelassen

/-- @key 20005868/p34/abs1

§ 34 Abs 1: die Versicherungspflicht trifft die eigenverantwortlich Berechtigten; sie muss während der ganzen Berechtigung bestehen.
`none`: § 34 verlangt von anderen keine Versicherung, oder der `stichtag` liegt vor dem 1. 7. 2009. -/
def versicherungErfuellt (stichtag : Datum) (eigenverantwortlich : Bool) (v : Option Versicherung) : Option Bool :=
  if Datum.le inkrafttreten stichtag && eigenverantwortlich then some (v.any vertragGenuegt) else none

/-- Muster-Stichtag. -/
def musterTag : Datum := ⟨2026, 12, 29⟩

example : versicherungErfuellt musterTag true (some ⟨40000000, false, true, true⟩) = some true ∧
    versicherungErfuellt musterTag true (some ⟨39999999, false, true, true⟩) = some false ∧
    versicherungErfuellt musterTag true (some ⟨40000000, true, true, true⟩) = some false ∧
    versicherungErfuellt musterTag true (some ⟨40000000, false, true, false⟩) = some false ∧
    versicherungErfuellt musterTag true (some ⟨40000000, false, false, true⟩) = some false ∧
    versicherungErfuellt musterTag true none = some false ∧ versicherungErfuellt musterTag false none = none ∧
    versicherungErfuellt ⟨2009, 6, 30⟩ true none = none ∧ versicherungErfuellt ⟨2009, 7, 1⟩ true none = some false := by decide

/-- Unter 400 000 Euro je Versicherungsfall ist § 34 Abs 1 nie erfüllt. -/
theorem versicherung_zu_klein (d : Datum) (v : Versicherung) (hd : Datum.le inkrafttreten d = true)
    (h : v.summeJeFall < mindestsumme) : versicherungErfuellt d true (some v) = some false := by
  have h' : ¬ mindestsumme ≤ v.summeJeFall := Nat.not_le.mpr h
  simp [versicherungErfuellt, vertragGenuegt, hd, h']

example : versicherungErfuellt musterTag true (some ⟨1000000, false, true, true⟩) = some false :=
  versicherung_zu_klein _ _ (by decide) (by decide)

end AustrianLawLean.MusThG.Pflichten

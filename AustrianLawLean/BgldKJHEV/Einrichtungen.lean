import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Kinder- und Jugendhilfeeinrichtungsverordnung (Bgld. KJHEV), Gesetzesnummer 20001232

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026. Dokumentnummern der geprüften Fassung (LGBl. Nr. 47/2024,
in Kraft seit 19. Juli 2024): § 2 `LBG40026769`, § 11 `LBG40026772`, § 12 `LBG40026773`, § 13 `LBG40026774`,
§ 14 `LBG40026775` (Abs 4 und 7 geändert, Abs 6 seit 2019 unverändert), § 15 `LBG40026776`, § 19 `LBG40026778`,
§ 20 `LBG40026779`, § 21 `LBG40026780`, § 22 `LBG40026781`. Unverändert seit 1. Oktober 2019: § 10 Abs 3 und 6
(in § 10 `LBG40026771`), § 14 Abs 6, § 18 `LBG40021373`. Die Fassung 2019 ist nicht geprüft. Gesetzesnummer 20001232. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Rechtsprechung: die Titelsuche im RIS (Vwgh, Lvwg, Vfgh) ergab in der Abfrage vom 30. Dezember 2026 keinen Rechtssatz.
Nach §§, Kurztiteln und dem früheren Gesetz (Bgld. KJHG) ist nicht gesucht; das ist offen.

Wortlaut (Auszug, gekürzt): § 13 Abs 2 „Die Mindestzahl an Betreuungspersonen darf 5,5 VZÄ nicht unterschreiten.“
§ 15 Abs 4: „… ausschließlich zur Sicherung des Kindeswohls in besonders zu begründenden Fällen mit Zustimmung der
Landesregierung überschritten werden.“

## Geltungsbeginn

Die Fassung LGBl. Nr. 47/2024 gilt seit 19. Juli 2024 (§ 21 Abs 2: Inkrafttreten mit dem Tag nach der Kundmachung).
Die Funktionen zu §§ 11, 12, 13, 15, 19 und 22 rechnen nur für Stichtage ab diesem Tag; davor
antworten sie `none` oder `offen`, weil die Fassung 2019 hier nicht ausgewertet ist. Die Fristen der §§ 10 Abs 3 und 6 und
§ 14 Abs 6 gelten seit 1. Oktober 2019 (`fassung2019Ab`), § 18 ebenso. § 20 Abs 2 ist seit 2019 unverändert.

Frühjahr 2020 (COVID-19-Gesetze, 22. März bis 30. April 2020): ein Zeitraum, der diese Tage berührt, kann gehemmt sein.
Die Funktionen der Fristen geben dann `none` (`fruehjahr2020Beruehrt`); das Modell rechnet die Hemmung selbst nicht.

## Lesarten (ausdrücklich)

* **Betreuungsschlüssel (§ 13 Abs 1):** Die Kopfzeile der Tabelle lautet „Betreuungsschlüssel Vollzeitäquivalente (VZÄ):
  betreute Personen“, die Zeilen „1:1,75“, „1:1,25“, „1:0,75“. Gelesen als: je 1 VZÄ dürfen 1,75 (1,25; 0,75)
  betreute Personen versorgt werden, also verlangt eine Belegung von n Personen n : 1,75 VZÄ. Die Lesart
  „1,75 VZÄ je Person“ ergäbe für zwölf Kinder über 20 VZÄ und ist nicht gemeint; die Tabelle im RIS-Text ist
  zusammengezogen, daher vor einer Auswertung im Landesgesetzblatt nachsehen.
* **Rundung:** Der Text sagt nichts über Rundung. Die Mindest-VZÄ werden exakt als Bruch gerechnet, nicht aufgerundet.
* **Zusatz-VZÄ (§ 13 Abs 6 und 7):** „zusätzlich“ steht nur in Abs 6; die halbe Stelle für Biografie- und Elternarbeit
  (Abs 7) wird als zusätzlich zu Abs 1 gelesen. Das ist eine Lesart. Ebenso ist es eine Lesart, dass im Krisenzentrum
  Leitung und Biografiearbeit zu den neun und dem einen VZÄ des Abs 4 hinzukommen (`krisenMindestVZAE`).
* **Eltern-Kind-Einrichtungen (§ 2):** Sie sind ‚Einrichtungen im Sinne der Z 4‘. Ob deshalb die Fachkräftequote und die
  Doppelbesetzung der sozialpädagogischen Form für sie gelten, ist offen; `fachkraftQuote` und `intensivBesetzungMindest`
  geben für sie `none`.
* **Bestandsfrist (§ 22):** „spätestens ein Jahr nach Inkrafttreten“ wird als Jahrestag gelesen: am 19. Juli 2025 ist die
  Frist noch offen, ab dem 20. Juli 2025 nicht mehr. `gruppe` und `gesamtVZAEStationaer` wenden die neuen §§ 13 und 15 an,
  ohne die Übergangsfrist zu prüfen. Für Einrichtungen, die § 22 erfasst (bewilligt schon bei Inkrafttreten des Bgld. KJHG
  in der Fassung LGBl. Nr. 4/2019), gelten ihre Ergebnisse erst ab dem 20. Juli 2025 (`bestandMussErfuellen`).
* **Fristen in Monaten (§§ 10, 11, 12, 14, 18):** „innerhalb eines Monats“ usw. rechnet `Datum.plusMonate` bzw. `plusTage`
  (Klemmregel: 31. Jänner + 1 Monat = 28. Februar). Das Ergebnis ist der Kalendertag. Ob er auf Samstag, Sonntag oder
  Feiertag rückt, regelt die Verordnung nicht; das Modell verschiebt nicht und zeigt das nicht an (offen).
* **Einschulung (§ 14 Abs 6):** Der Monat ist mit `plusMonate` vollendet; hauptverantwortlich ist man ab diesem Tag (Lesart).
  Gegenlesart: Der Monat endet erst mit Ablauf dieses Tages, hauptverantwortlich wäre man erst am Tag danach.
  Nicht gerechnet: Personen nach § 11 Abs 5 Z 2 dürfen nie hauptverantwortlich arbeiten (Eingabe fehlt).
* **Leitungsausbildung (§ 11 Abs 4):** „innerhalb weiterer zwei Jahre“ wird als zwei Jahre nach dem ersten Jahr gelesen,
  also 36 Monate ab Aufnahme (Lesart); beginnt die Frist erst mit dem tatsächlichen Beginn, verschiebt sich das Ende.
* **Lebensalter am Geburtstag (§ 20 Abs 2):** „bis zum vollendeten vierten Lebensjahr“ ist am Geburtstag selbst offen,
  weil die Rechtsprechung zum Vollendungszeitpunkt uneinheitlich ist (`altersgrenzePflicht`).
* **Vollzeitäquivalent (§ 2 Z 12 und 13):** Die zweite Z 12 nennt 38 Stunden, Z 13 verweist auf den SWÖ-KV. Das sind
  zwei Definitionen; das Modell rechnet mit keiner von beiden als Zahl, sondern mit dem Stellenanteil der Eingabe.
  Das ist eine Frage des Wortlauts.

## Inhalt

Modelliert (mit Wortlaut-Bezug im Docstring): § 10 Abs 3 und 6 (Nachweisfristen), § 11 Abs 3, 4, 5 Z 1, 6 Z 1 und Abs 9
(Fortbildung, Leitungsausbildung, Fachkräftequote), § 12 Abs 1 (Erste Hilfe), § 13 Abs 1 bis 8 (Betreuungsschlüssel,
Untergrenze, Zusatz-VZÄ, Krisenzentrum, betreuungsintensive Zeiten), § 14 Abs 6 (Einschulung), § 15 Abs 1, 2 und 4
(Gruppengröße, Familienzahl), § 18 (Meldefrist von drei Tagen), § 19 Abs 5 und 7 (Mindestflächen), § 20 Abs 2 (kleine
Kinder), § 22 (Bestandsfrist).

## Nicht modelliert

* § 3, § 4 bis § 6, § 7 (Konzept, Evaluierung nach drei Jahren), § 8 (Gesundheitsversorgung: jährliche Untersuchungen nach Abs 3,
  Untersuchung bei Aufnahme, weibliche Jugendliche ab dem 14. Lebensjahr), § 9 (auch Abs 3: Psychopharmaka nur durch Fachärztinnen
  und Fachärzte für Kinder- und Jugendpsychiatrie), § 10 Abs 1, 2, 5, § 11 Abs 1, 2 (Gleichwertigkeit: fünf Jahre Berufserfahrung, 80 Einheiten), 4 erster Satz (fünf Jahre Berufserfahrung der
  Leitung), 5 Z 2
  Satz 1 und 2 (zwei Drittel des Lehrplans; kein hauptverantwortlicher Dienst), 6 Z 1 zweiter Satz (drei Jahre), 6 Z 2 und 3 (höchstens ein VZÄ), 7, 8 und 10, § 14 Abs 1 bis 5, 7 und 8, § 16, § 17, § 19
  Abs 1 bis 4, den Schlussteil des Abs 5 (Einfachbelegung ab zwölf Jahren), 6, 8 bis 10, § 20 Abs 1 und 3 bis 7: Konzept,
  Gesundheit, Aufsicht, Dokumentation, Ausstattung und Sicherheit. Nicht alles davon ist ohne Zahl (etwa die jährlichen
  Pflichten in § 8 Abs 3 und § 17 Abs 5 und 6); es ist hier nicht modelliert.
* Zahlen der Aus- und Fortbildung und der Supervision, Summen über einen Zeitraum: § 11 Abs 3 (vier Einheiten je Thema),
  § 11 Abs 4 (150 Unterrichtseinheiten), § 12 Abs 1 (acht Stunden Erste Hilfe), § 12 Abs 2 (acht Stunden alle vier Jahre,
  16 Stunden jährlich), § 14 Abs 3 und 4 (drei Einheiten Teamsupervision monatlich, 45 Einheiten Einzelsupervision jährlich).
* § 11
  Abs 6 Z 2 verweist auf „Abs. 3“ (gemeint wohl Abs 4): Fehlerverdacht, nicht entschieden.
* § 13 Abs 5, § 11 Abs 10 und § 15 Abs 3: Festlegung durch Bescheid der Landesregierung; § 13 Abs 3: Abstimmung mit der
  Bezirksverwaltungsbehörde; § 13 Abs 9 bis 11: Dienstplan, Übergabe, Rufbereitschaft.
* § 11 Abs 1 Z 1 lit d und Abs 1 letzter Satz: Gleichwertigkeit von Ausbildungen nach fachlicher Prüfung (Wertung).
* Die Frist des § 22 aus der früheren Fassung (1. Oktober 2023 für § 11 der Verordnung LGBl. Nr. 65/2019) ist abgelaufen.

Keine Rechtsauskunft. Die Funktionen rechnen nach Eingaben, die der Benutzer angibt; wo der Text nichts sagt oder die
Eingaben fehlen, antworten sie `none` oder `offen`, nie `nein`.
-/

namespace AustrianLawLean.BgldKJHEV

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wohnformen (§ 2 Z 4 bis 10), nur soweit die Rechnungen sie brauchen. -/
inductive Wohnform where
  | sozialpaedagogisch
  | sozialtherapeutisch
  | sozialpsychiatrisch
  | betreutesAussenwohnen
  | krisenzentrum
  | elternKind
  | bedarf
  deriving DecidableEq, Repr

/-- § 1 Z 1 (stationär, volle Erziehung) oder Z 2 (teilstationär, Unterstützung der Erziehung). -/
inductive Betriebsform where
  | stationaer
  | teilstationaer
  deriving DecidableEq, Repr

/-- Die Fassung LGBl. Nr. 47/2024 gilt am Stichtag (ab 19. Juli 2024, siehe Geltungsbeginn im Kopf). -/
def fassung2024Ab (stichtag : Datum) : Bool := Datum.le ⟨2024, 7, 19⟩ stichtag

/-- Die Fassung seit 1. Oktober 2019 gilt am Stichtag (§ 10 Abs 3 und 6, § 14 Abs 6, § 18). -/
def fassung2019Ab (stichtag : Datum) : Bool := Datum.le ⟨2019, 10, 1⟩ stichtag

/-- Frühjahr 2020: ein Zeitraum von `a` bis `b`, der den 22. März bis 30. April 2020 berührt, kann gehemmt sein. -/
def fruehjahr2020Beruehrt (a b : Datum) : Bool :=
  Datum.le a ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ b

/-- § 13 Abs 1, Tabelle: wie viele betreute Personen je ein VZÄ (Lesart: siehe Kopf). `none`, wo die Tabelle
    keine Zeile hat (Krisenzentrum: Abs 4; Außenwohnen, Eltern-Kind: Abs 3; Bedarf: Abs 5). -/
def betreutePersonenJeVZAE : Wohnform → Option Rat
  | .sozialpaedagogisch => some (7 / 4)
  | .sozialtherapeutisch => some (5 / 4)
  | .sozialpsychiatrisch => some (3 / 4)
  | _ => none

/-- § 13 Abs 2: die Mindestzahl an Betreuungspersonen darf 5,5 VZÄ nicht unterschreiten. -/
def untergrenzeVZAE : Rat := 11 / 2

/-- Der größere zweier Brüche (ohne `max`-Instanz). -/
def groesserRat (a b : Rat) : Rat := if a ≤ b then b else a

/-- § 13 Abs 1 und 2: Mindest-VZÄ für eine stationäre Wohnform mit Betreuungsschlüssel bei `n` betreuten Personen:
    `n` geteilt durch die Zahl je VZÄ, mindestens 5,5 VZÄ. Exakt gerechnet, ohne Rundung (siehe Kopf). -/
def mindestVZAEStationaer (w : Wohnform) (n : Nat) : Option Rat :=
  (betreutePersonenJeVZAE w).map fun j => groesserRat untergrenzeVZAE ((n : Rat) / j)

/-- § 13 Abs 6 und 7: zusätzlich zu Abs 1 die pädagogische Leitung (1/2 VZÄ; in Eltern-Kind-Einrichtungen
    und Bedarfseinrichtungen 1/4 VZÄ) und 1/2 VZÄ für Biografie- und Elternarbeit (Lesart im Kopf). Bedarfseinrichtungen:
    Bescheid (`none`). -/
def zusatzVZAE : Wohnform → Option Rat
  | .elternKind => some (1 / 4 + 1 / 2)
  | .bedarf => none
  | _ => some (1 / 2 + 1 / 2)

/-- § 13 Abs 1, 2, 6 und 7 zusammen: Mindest-VZÄ einer stationären Wohnform mit Schlüssel bei `n` betreuten
    Personen am Stichtag. Vor dem 19. Juli 2024 `none`. -/
def gesamtVZAEStationaer (stichtag : Datum) (w : Wohnform) (n : Nat) : Option Rat :=
  if fassung2024Ab stichtag = false then none
  else match mindestVZAEStationaer w n, zusatzVZAE w with
    | some a, some z => some (a + z)
    | _, _ => none

/-- § 13 Abs 4 im Krisenzentrum: neun VZÄ für die Betreuung, ein VZÄ mit klinisch-psychologischer Ausbildung
    (‚zusätzlich‘) und die Zusatz-VZÄ des Abs 6 und 7. Vor dem 19. Juli 2024 `none`. -/
def krisenBetreuungVZAE : Rat := 9

def krisenPsychologieVZAE : Rat := 1

def krisenMindestVZAE (stichtag : Datum) : Option Rat :=
  if fassung2024Ab stichtag = false then none
  else match zusatzVZAE .krisenzentrum with
    | some z => some (krisenBetreuungVZAE + krisenPsychologieVZAE + z)
    | none => none

/-- § 15 Abs 1: höchstzulässige Gruppengröße je Wohnform und Betriebsform. `none` heißt: keine Zeile der Tabelle
    (Eltern-Kind: Abs 2 mit Familienzahl; Außenwohnen teilstationär; Bedarf: Abs 3 mit Bescheid). -/
def hoechstGruppe : Wohnform → Betriebsform → Option Nat
  | .sozialpaedagogisch, .stationaer => some 12
  | .sozialpaedagogisch, .teilstationaer => some 10
  | .sozialtherapeutisch, .stationaer => some 10
  | .sozialtherapeutisch, .teilstationaer => some 8
  | .sozialpsychiatrisch, .stationaer => some 6
  | .sozialpsychiatrisch, .teilstationaer => some 4
  | .betreutesAussenwohnen, .stationaer => some 4
  | .krisenzentrum, .stationaer => some 10
  | _, _ => none

/-- Ergebnis der Gruppenprüfung. `mitZustimmung`: über der Höchstzahl, aber nach § 15 Abs 4 zugelassen;
    `nichtGeregelt`: der Text nennt für diesen Fall keine Höchstzahl; `offen`: auch vor dem 19. Juli 2024. -/
inductive Gruppenergebnis where
  | zulaessig
  | mitZustimmung
  | unzulaessig
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 4: Gruppe mit `n` betreuten Personen am Stichtag. Über der Höchstzahl gilt nur die Zustimmung der
    Landesregierung nach Abs 4 (‚in besonders zu begründenden Fällen‘); die Eingabe `zustimmung` fasst diese
    Voraussetzungen zusammen und ist ohne Angabe `offen`. -/
def gruppe (stichtag : Datum) (w : Wohnform) (b : Betriebsform) (n : Nat) (zustimmung : Wertung) : Gruppenergebnis :=
  if fassung2024Ab stichtag = false then .offen
  else match hoechstGruppe w b with
  | none => .nichtGeregelt
  | some h =>
    if n ≤ h then .zulaessig
    else match zustimmung with
      | .ja => .mitZustimmung
      | .nein => .unzulaessig
      | .offen => .offen

/-- § 15 Abs 2: in Eltern-Kind-Einrichtungen höchstens fünf Familien. Die Zustimmung des Abs 4 bezieht sich nur auf
    Abs 1 und gilt hier nicht. Vor dem 19. Juli 2024 `offen`. -/
def familienGruppe (stichtag : Datum) (familien : Nat) : Gruppenergebnis :=
  if fassung2024Ab stichtag = false then .offen
  else if familien ≤ 5 then .zulaessig else .unzulaessig

/-- § 11 Abs 5 Z 1 (50 %), Abs 6 Z 1 und Abs 9 (75 %): Anteil der Fachkräfte mit einer Ausbildung der
    Ausbildungsgruppe 1 (§ 11 Abs 1 Z 1). Abs 9 bezieht die 75 % im Krisenzentrum auf das Betreuungspersonal.
    `none` für die übrigen Wohnformen (kein fester Anteil im Text). -/
def fachkraftQuote : Wohnform → Option Rat
  | .sozialpaedagogisch => some (1 / 2)
  | .sozialtherapeutisch => some (3 / 4)
  | .sozialpsychiatrisch => some (3 / 4)
  | .krisenzentrum => some (3 / 4)
  | _ => none

/-- Erfüllt die Fachkräftequote am Stichtag? Zählt `ausbildung1` von `gesamt` Fachkräften, ist die Quote erfüllt, wenn der
    Anteil mindestens so groß ist (‚zumindest‘). Die Zählung ist eine Tatsache; `false` heißt ‚Zahl zu klein‘. Vor dem
    19. Juli 2024 `none`. -/
def fachkraftQuoteErfuellt (stichtag : Datum) (w : Wohnform) (gesamt ausbildung1 : Nat) : Option Bool :=
  if fassung2024Ab stichtag = false then none
  else (fachkraftQuote w).map fun q => decide (q * (gesamt : Rat) ≤ (ausbildung1 : Rat))

/-- § 22: Bestehende Einrichtungen müssen spätestens ein Jahr nach Inkrafttreten der Fassung LGBl. Nr. 47/2024 den
    §§ 13 und 15 entsprechen. Inkrafttreten: 19. Juli 2024 (RIS). Lesart: der Jahrestag ist noch Frist. -/
def bestandsfristEnde : Datum := ⟨2025, 7, 19⟩

/-- Müssen Einrichtungen, die § 22 erfasst (bewilligt schon bei Inkrafttreten des Bgld. KJHG in der Fassung LGBl. Nr. 4/2019),
    am Prüftag die §§ 13 und 15 schon erfüllen (Lesart: nach dem Jahrestag)? -/
def bestandMussErfuellen (pruefTag : Datum) : Bool :=
  decide (Datum.lt bestandsfristEnde pruefTag = true)

/-- Altersgrenze ‚bis zum vollendeten n. Lebensjahr‘ (§ 20 Abs 2): `ja`, solange das Lebensalter am Stichtag unter n ist;
    am Geburtstag selbst `offen` (Lesart im Kopf); danach `nein`. -/
def altersgrenzePflicht (geburt stichtag : Datum) (n : Nat) : Wertung :=
  if Datum.lebensalter geburt stichtag < n then .ja
  else if Datum.geburtstag geburt n = stichtag then .offen
  else .nein

/-- § 20 Abs 2 Z 1: Treppenschutzgitter, wenn Kinder bis zum vollendeten vierten Lebensjahr betreut werden.
    Vor dem 1. Oktober 2019 `offen`. -/
def treppenschutzPflicht (geburt stichtag : Datum) : Wertung :=
  if fassung2019Ab stichtag = false then .offen else altersgrenzePflicht geburt stichtag 4

/-- § 20 Abs 2 Z 2: Steckdosen mit Berührungsschutz bis zum vollendeten sechsten Lebensjahr. -/
def steckdosenSchutzPflicht (geburt stichtag : Datum) : Wertung :=
  if fassung2019Ab stichtag = false then .offen else altersgrenzePflicht geburt stichtag 6

/-- § 19 Abs 5 Z 1 und 2: Mindestgröße des Schlafzimmers in m² bei Einfachbelegung (10 m²) bzw. Zweifachbelegung
    (14 m²). `none` bei anderer Belegung. Vor dem 19. Juli 2024 `none`. -/
def schlafzimmerMindestM2 (stichtag : Datum) (belegung : Nat) : Option Rat :=
  if fassung2024Ab stichtag = false then none
  else if belegung = 1 then some 10
  else if belegung = 2 then some 14
  else none

/-- Erfüllt das Schlafzimmer die Mindestgröße (§ 19 Abs 5)? `none`, wo der Text keine Größe nennt. -/
def schlafzimmerGroesseErfuellt (stichtag : Datum) (belegung : Nat) (flaecheM2 : Rat) : Option Bool :=
  (schlafzimmerMindestM2 stichtag belegung).map fun m => decide (m ≤ flaecheM2)

/-- § 19 Abs 7: beim Betreuten Außenwohnen mindestens 20 m² Gesamtwohnfläche je Jugendlichem oder jungem Erwachsenen.
    Vor dem 19. Juli 2024 `none`. -/
def aussenwohnenFlaecheErfuellt (stichtag : Datum) (personen : Nat) (flaecheM2 : Rat) : Option Bool :=
  if fassung2024Ab stichtag = false then none
  else some (decide ((20 : Rat) * personen ≤ flaecheM2))

/-- § 13 Abs 8: in betreuungsintensiven Zeiten mindestens doppelt (sozialpädagogisch) bzw. dreifach (sozialtherapeutisch,
    sozialpsychiatrisch) besetzt. `none` für die übrigen Wohnformen. Vor dem 19. Juli 2024 `none`. -/
def intensivBesetzungMindest (stichtag : Datum) (w : Wohnform) : Option Nat :=
  if fassung2024Ab stichtag = false then none
  else match w with
    | .sozialpaedagogisch => some 2
    | .sozialtherapeutisch => some 3
    | .sozialpsychiatrisch => some 3
    | _ => none

/-- Ist eine betreuungsintensive Zeit mit `n` Betreuungspersonen ausreichend besetzt? -/
def intensivBesetzungErfuellt (stichtag : Datum) (w : Wohnform) (n : Nat) : Option Bool :=
  (intensivBesetzungMindest stichtag w).map fun m => decide (m ≤ n)

/-- § 10 Abs 3 und 6: Strafregisternachweis und Gesundheitsnachweis „innerhalb eines Monats ab Beginn des
    Arbeitsverhältnisses“. Das Ende ist der Kalendertag `plusMonate` (Klemmregel, siehe Kopf). `none` vor dem 1. Oktober
    2019 und in der Frühjahr-2020-Hemmung. -/
def nachweisFristEnde (beginn : Datum) : Option Datum :=
  let e := Datum.plusMonate beginn 1
  if fassung2019Ab beginn = false || fruehjahr2020Beruehrt beginn e then none else some e

/-- § 10 Abs 4: die Strafregisterbescheinigungen sind innerhalb eines Monats ab Beginn des Arbeitsverhältnisses vorzulegen. `none`
vor dem 19. Juli 2024 (Fassung LGBl. Nr. 47/2024). -/
def strafregisterErstvorlageBis (beginn : Datum) : Option Datum :=
  if fassung2024Ab beginn = false then none else some (Datum.plusMonate beginn 1)

/-- § 10 Abs 4: „sowie alle zwei Jahre aktualisiert“. Lesart: spätestens zwei Jahre nach der letzten Vorlage. -/
def strafregisterNaechsteBis (letzteVorlage : Datum) : Option Datum :=
  if fassung2024Ab letzteVorlage = false then none else some (Datum.plusJahre letzteVorlage 2)

/-- § 11 Abs 5 Z 2 Satz 3: wer berufsbegleitend ausbildet, weist den Abschluss spätestens zwei Jahre nach Beginn des
Arbeitsverhältnisses nach. `none` vor dem 19. Juli 2024. -/
def abschlussNachweisBis (beginn : Datum) : Option Datum :=
  if fassung2024Ab beginn = false then none else some (Datum.plusJahre beginn 2)

/-- § 14 Abs 6: neue Fachkräfte dürfen erst nach einer einmonatigen Einschulungszeit hauptverantwortlich Dienst
    versehen. Lesart: hauptverantwortlich ab dem Tag, an dem der Monat vollendet ist. `none` wie oben. -/
def hauptverantwortlichAb (dienstbeginn : Datum) : Option Datum :=
  let e := Datum.plusMonate dienstbeginn 1
  if fassung2019Ab dienstbeginn = false || fruehjahr2020Beruehrt dienstbeginn e then none else some e

/-- § 12 Abs 1: die pädagogische Leitung weist innerhalb von sechs Monaten ab Dienstantritt Erste Hilfe nach.
    `none` vor dem 19. Juli 2024 und in der Frühjahr-2020-Hemmung. -/
def ersteHilfeFristEnde (dienstantritt : Datum) : Option Datum :=
  let e := Datum.plusMonate dienstantritt 6
  if fassung2024Ab dienstantritt = false || fruehjahr2020Beruehrt dienstantritt e then none else some e

/-- § 11 Abs 3: Personen der Ausbildungsgruppe 2 weisen innerhalb eines Jahres nach Dienstantritt Fortbildungen nach. -/
def fortbildungFristEnde (dienstantritt : Datum) : Option Datum :=
  let e := Datum.plusMonate dienstantritt 12
  if fassung2024Ab dienstantritt = false || fruehjahr2020Beruehrt dienstantritt e then none else some e

/-- § 11 Abs 4: Beginn der Leitungsausbildung innerhalb eines Jahres (`beginnFrist`), deren Abschluss innerhalb weiterer
    zwei Jahre (Lesart: 36 Monate ab Aufnahme, siehe Kopf). -/
def leitungsausbildungBeginnFrist (aufnahme : Datum) : Option Datum :=
  let e := Datum.plusMonate aufnahme 12
  if fassung2024Ab aufnahme = false || fruehjahr2020Beruehrt aufnahme e then none else some e

def leitungsausbildungAbschlussFrist (aufnahme : Datum) : Option Datum :=
  let e := Datum.plusMonate aufnahme 36
  if fassung2024Ab aufnahme = false || fruehjahr2020Beruehrt aufnahme e then none else some e

/-- § 18: Meldungen an die Landesregierung „unverzüglich, spätestens jedoch binnen drei Tagen ab Kenntnis“.
    `none` in der Frühjahr-2020-Hemmung; Fassung seit 2019 (§ 18 unverändert). -/
def meldefristEnde (kenntnis : Datum) : Option Datum :=
  let e := Datum.plusTage kenntnis 3
  if fassung2019Ab kenntnis = false || fruehjahr2020Beruehrt kenntnis e then none else some e

/-! ## Beispiele und Sätze -/

-- § 13: 12 betreute Personen in einer sozialpädagogischen Wohnform brauchen 12 : 1,75 = 48/7 VZÄ; mit
-- Leitung (1/2) und Biografie- und Elternarbeit (1/2) sind es 48/7 + 1.
example : gesamtVZAEStationaer ⟨2026, 1, 1⟩ .sozialpaedagogisch 12 = some (48 / 7 + 1) := by decide +kernel

-- Die Untergrenze 5,5 VZÄ greift bei einer kleinen Gruppe: 1 Person in einer sozialpsychiatrischen Wohnform
-- brauchte rechnerisch 4/3 VZÄ, verlangt werden 5,5.
example : mindestVZAEStationaer .sozialpsychiatrisch 1 = some (11 / 2) := by decide +kernel

-- Über der Untergrenze: 8 Personen in einer sozialtherapeutischen Wohnform brauchen 8 : 5/4 = 32/5 VZÄ (> 5,5).
example : mindestVZAEStationaer .sozialtherapeutisch 8 = some (32 / 5) := by decide +kernel
-- Und darunter die Untergrenze: 5 Personen brauchen 4 VZÄ, verlangt werden 5,5.
example : mindestVZAEStationaer .sozialtherapeutisch 5 = some (11 / 2) := by decide +kernel

-- Krisenzentrum: 9 VZÄ für die Betreuung, ein VZÄ klinische Psychologie, dazu Leitung und Biografiearbeit.
example : krisenMindestVZAE ⟨2026, 1, 1⟩ = some 11 := by decide +kernel

-- Außenwohnen und Eltern-Kind haben keinen Schlüssel: `none`, nicht `0`.
example : mindestVZAEStationaer .betreutesAussenwohnen 4 = none := by decide

-- § 15 Abs 1: Gruppen über der Höchstzahl sind ohne Zustimmung unzulässig, mit Zustimmung erlaubt, sonst offen.
example : gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 13 .nein = .unzulaessig := by decide
example : gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 13 .ja = .mitZustimmung := by decide
example : gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 13 .offen = .offen := by decide
example : gruppe ⟨2026, 1, 1⟩ .sozialpaedagogisch .stationaer 12 .offen = .zulaessig := by decide
example : gruppe ⟨2026, 1, 1⟩ .bedarf .stationaer 30 .nein = .nichtGeregelt := by decide
-- Vor der Fassung 2024: offen, auch wenn die Zahl über der Höchstzahl läge.
example : gruppe ⟨2024, 7, 18⟩ .sozialpaedagogisch .stationaer 13 .nein = .offen := by decide
-- § 15 Abs 2: Eltern-Kind mit fünf Familien zulässig, mit sechs nicht (keine Zustimmung nach Abs 4).
example : familienGruppe ⟨2026, 1, 1⟩ 5 = .zulaessig := by decide
example : familienGruppe ⟨2026, 1, 1⟩ 6 = .unzulaessig := by decide

/-- Allgemeiner Satz (§ 15 Abs 4): Über der Höchstzahl ist die Gruppe nie ohne Weiteres zulässig, und ohne Zustimmung
    auch nicht mit Zustimmung. -/
theorem gruppe_ueber_hoechst_nicht_zulaessig (s : Datum) (w : Wohnform) (b : Betriebsform) (n h : Nat) (z : Wertung)
    (hs : fassung2024Ab s = true) (hh : hoechstGruppe w b = some h) (hn : h < n) :
    gruppe s w b n z ≠ .zulaessig ∧ (z = .nein → gruppe s w b n z ≠ .mitZustimmung) := by
  unfold gruppe
  rw [hs, hh]
  have hnle : ¬ n ≤ h := Nat.not_le.mpr hn
  simp only [hnle, ite_false]
  cases z <;> simp

/-- Fachkräftequote der sozialpädagogischen Wohnform: die Hälfte reicht (‚zumindest 50 %‘, Grenzfall). -/
example : fachkraftQuoteErfuellt ⟨2026, 1, 1⟩ .sozialpaedagogisch 6 3 = some true := by decide +kernel
example : fachkraftQuoteErfuellt ⟨2026, 1, 1⟩ .sozialpaedagogisch 6 2 = some false := by decide +kernel
example : fachkraftQuoteErfuellt ⟨2026, 1, 1⟩ .betreutesAussenwohnen 6 6 = none := by decide

/-- § 22: am Jahrestag (19. Juli 2025) ist die Bestandsfrist noch nicht verstrichen, am Tag danach schon. -/
example : bestandMussErfuellen ⟨2025, 7, 19⟩ = false := by decide
example : bestandMussErfuellen ⟨2025, 7, 20⟩ = true := by decide

/-- § 20 Abs 2: Kind geboren 1. Juni 2022. Am 31. Mai 2026 unter vier Jahren (ja), am 1. Juni 2026 (Geburtstag, offen),
    am 2. Juni 2026 nicht mehr. -/
example : treppenschutzPflicht ⟨2022, 6, 1⟩ ⟨2026, 5, 31⟩ = .ja := by decide +kernel
example : treppenschutzPflicht ⟨2022, 6, 1⟩ ⟨2026, 6, 1⟩ = .offen := by decide +kernel
example : treppenschutzPflicht ⟨2022, 6, 1⟩ ⟨2026, 6, 2⟩ = .nein := by decide +kernel

/-- § 19 Abs 5: Doppelzimmer mit 13,99 m² ist zu klein, mit 14 m² genügt es; Einzelzimmer mit 10 m² genügt. -/
example : schlafzimmerGroesseErfuellt ⟨2026, 1, 1⟩ 2 (1399 / 100) = some false := by decide +kernel
example : schlafzimmerGroesseErfuellt ⟨2026, 1, 1⟩ 2 14 = some true := by decide +kernel
example : schlafzimmerGroesseErfuellt ⟨2026, 1, 1⟩ 1 10 = some true := by decide +kernel

/-- § 13 Abs 8: zwei Betreuungspersonen genügen in einer sozialpädagogischen Wohnform, in der sozialtherapeutischen nicht. -/
example : intensivBesetzungErfuellt ⟨2026, 1, 1⟩ .sozialpaedagogisch 2 = some true := by decide +kernel
example : intensivBesetzungErfuellt ⟨2026, 1, 1⟩ .sozialtherapeutisch 2 = some false := by decide +kernel

/-- Fristen nach Monaten: „innerhalb eines Monats“ ab 15. März 2027 endet am 15. April 2027 (Kalendertag). -/
example : nachweisFristEnde ⟨2027, 3, 15⟩ = some ⟨2027, 4, 15⟩ := by decide +kernel

/-- Klemmregel: einen Monat nach dem 31. Jänner ist der 28. Februar (Lesart, siehe Kopf). -/
example : nachweisFristEnde ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ := by decide +kernel

/-- § 12 Abs 1: sechs Monate ab 15. August 2026 enden am 15. Februar 2027. -/
example : ersteHilfeFristEnde ⟨2026, 8, 15⟩ = some ⟨2027, 2, 15⟩ := by decide +kernel

/-- § 18: drei Tage nach Kenntnis, Ende am 3. Tag. -/
example : meldefristEnde ⟨2027, 2, 27⟩ = some ⟨2027, 3, 2⟩ := by decide +kernel

/-- § 14 Abs 6: Dienstbeginn 1. März 2027: der Monat ist am 1. April 2027 vollendet (Lesart). -/
example : hauptverantwortlichAb ⟨2027, 3, 1⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel

/-- Vor dem 19. Juli 2024 keine Frist aus dieser Fassung, aber die Frist des § 10 gilt seit 2019. -/
example : ersteHilfeFristEnde ⟨2024, 7, 18⟩ = none := by decide
example : nachweisFristEnde ⟨2024, 7, 18⟩ = some ⟨2024, 8, 18⟩ := by decide +kernel

/-- § 19 Abs 5 und 7, § 13 Abs 8: die Grenzen von beiden Seiten. -/
example : schlafzimmerGroesseErfuellt ⟨2026, 1, 1⟩ 1 (999 / 100) = some false := by decide +kernel
example : aussenwohnenFlaecheErfuellt ⟨2026, 1, 1⟩ 2 40 = some true := by decide +kernel
example : aussenwohnenFlaecheErfuellt ⟨2026, 1, 1⟩ 2 (399 / 10) = some false := by decide +kernel
example : intensivBesetzungErfuellt ⟨2026, 1, 1⟩ .sozialtherapeutisch 3 = some true := by decide +kernel

/-- § 11 Abs 3 und 4: ein Jahr, ein Jahr und 36 Monate ab 15. März 2027. -/
example : fortbildungFristEnde ⟨2027, 3, 15⟩ = some ⟨2028, 3, 15⟩ := by decide +kernel
example : leitungsausbildungBeginnFrist ⟨2027, 3, 15⟩ = some ⟨2028, 3, 15⟩ := by decide +kernel
example : leitungsausbildungAbschlussFrist ⟨2027, 3, 15⟩ = some ⟨2030, 3, 15⟩ := by decide +kernel

/-- § 10 Abs 4 und § 11 Abs 5 Z 2: ein Monat, dann je zwei Jahre; vor dem 19. Juli 2024 keine Antwort. -/
theorem kjhev_bgld_nachweise_alle_zwei_jahre :
    strafregisterErstvorlageBis ⟨2027, 3, 15⟩ = some ⟨2027, 4, 15⟩ ∧ strafregisterErstvorlageBis ⟨2024, 7, 18⟩ = none ∧
    strafregisterNaechsteBis ⟨2027, 4, 1⟩ = some ⟨2029, 4, 1⟩ ∧ strafregisterNaechsteBis ⟨2024, 7, 18⟩ = none ∧
    abschlussNachweisBis ⟨2027, 3, 15⟩ = some ⟨2029, 3, 15⟩ ∧ abschlussNachweisBis ⟨2024, 7, 19⟩ = some ⟨2026, 7, 19⟩ ∧
    abschlussNachweisBis ⟨2024, 7, 18⟩ = none := by decide +kernel

/-- Frühjahr 2020: eine Frist, die in den Zeitraum fällt, wird nicht gerechnet (`none`). -/
example : meldefristEnde ⟨2020, 4, 1⟩ = none := by decide +kernel

end AustrianLawLean.BgldKJHEV

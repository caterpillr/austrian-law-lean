import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Wer prüfen darf (§§ 27, 28, 31)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505): § 27 (`LWI40018233`, seit 15. Juli 2026), § 28
(`LWI40018234`, seit 15. Juli 2026), § 31 (`LWI40013298`, seit 26. Jänner 2019).

Zitate (wörtlich, gekürzt mit […]):
* **§ 27 Abs 2a** (`LWI40018233`): „Zur Durchführung von Inspektionen an gebäudetechnischen Systemen (§ 23a) dürfen nur
  fachkundige Personen gemäß § 31 Abs. 1 Z 1, Z 2 oder Z 5 herangezogen werden.“
* **§ 28 Abs 4** (`LWI40018234`, gekürzt): „[…] Prüforgane haben hinsichtlich der Kenntnisse gemäß § 27 Abs. 4 entsprechende
  Schulungen in Abständen von längstens fünf Jahren zu absolvieren.“
* **§ 28 Abs 5** (`LWI40018234`, gekürzt): „[…] Der Umfang der erstmaligen Schulung in Schulungsstellen mit einem
  Qualitätssicherungssystem muss mindestens 40 Lehrstunden zu je 45 Minuten betragen. […]“
* **§ 28 Abs 6** (`LWI40018234`): „Prüforgane, die eine entsprechende Ausbildung oder Schulung bei einem Hersteller von
  Feuerungsanlagen oder Blockheizkraftwerken absolviert haben, dürfen Messungen nur an Feuerungsanlagen und Blockheizkraftwerken
  aus dem jeweiligen Produktbereich durchführen.“
* **§ 28 Abs 7** (`LWI40018234`, gekürzt): „Die bei Überprüfungen eingesetzten Messgeräte sind vor ihrem erstmaligen Einsatz und
  sodann in Abständen von längstens zwölf Monaten auf ihre Eignung und Messgenauigkeit überprüfen zu lassen. […] Die
  Prüfberichte sind zumindest drei Jahre lang aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat am 5. Juni 2016 in Kraft. Frühere Fassungen (RIS, gelesen am 31. Dezember 2026):
* § 27 Abs 1 bis 6: unverändert seit 2016 (`LWI40010928`, `LWI40012109`); § 27 Abs 2a kam mit LGBl. Nr. 25/2026 am 15. Juli
  2026 dazu.
* § 28: Abs 1 verlangte bis 25. Jänner 2019 (`LWI40010929`) für die Zuteilung der Prüfnummer zusätzlich die Zustimmung zur
  Veröffentlichung der Daten; Abs 4 bis 10 sind in allen Fassungen gleich; Abs 3 erfasst die Inspektion erst seit dem 15. Juli
  2026.
* § 31: Abs 1 Z 5 lautete bis 25. Jänner 2019 anders („technische Büros – Ingenieurbüros im Rahmen ihrer Fachgebiete“,
  `LWI40012093`); die Funktionen geben davor `offen`.

Die Funktionen mit `stichtag` geben vor dem Beginn ihrer Regel `offen`. Nach der Übergangsbestimmung der Novelle LGBl. Nr.
25/2026 gelten für am 15. Juli 2026 anhängige Verfahren die bisherigen Bestimmungen; das betrifft Verfahren, nicht die hier
modellierten Befugnisse.

## Annahmen und Lesarten

* Ein „Fachunternehmen“ oder eine „Fachperson“ braucht für die einfache Überprüfung die Prüfnummer (§ 28 Abs 1); amtliche
  Sachverständige nicht.
* **Lesart:** Bei den Jahresabständen und Aufbewahrungszeiten zählt der Tag des Jahrestags noch mit; an Wochenenden und Feiertagen wird
  nicht verschoben, weil die Handlung an diesen Tagen auch früher möglich ist (bloßer Abstand zwischen zwei Terminen).
* **Lesart:** Die drei Jahre Aufbewahrung der Prüfberichte über Messgeräte beginnen mit dem Datum des Berichts.
* **Lesart:** § 28 Abs 6 wird auf Prüforgane bezogen, die nur beim Hersteller geschult sind.
* Die Eingabe `pruefnummer` umfasst auch eine nach § 28 Abs 2 in Wien anerkannte Prüfberechtigung eines anderen Bundeslandes.
* Ein `ja` heißt nur, dass die genannte Bestimmung nicht entgegensteht: Unabhängigkeit (§ 28 Abs 3), Entzug (§ 28 Abs 9 und
  10) und der Umfang der Befugnis oder Akkreditierung (§ 31 Abs 1 Z 3 und 4) sind gesondert zu prüfen.
* Die `Befaehigung` ist diejenige, auf die sich die Person stützt; wer mehrere hat, wird mit jeder gefragt.
* **Lesart:** Wer unter § 31 Abs 1 fällt, braucht dazu auch die Kenntnisse des § 31 Abs 2.

## Rechtsprechung

Zum Gesetz ist im RIS kein Rechtssatz verzeichnet (Suche des Titels bei VwGH, LVwG und VfGH, Stand 29. Dezember 2026). Dieses
Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Ziviltechnikerinnen und Ziviltechniker dürfen Klimaanlagen prüfen, aber nicht inspizieren.** Sie sind fachkundig nach § 31
  Abs 1 Z 3, die Inspektion nach § 23a steht aber nur Z 1, 2 und 5 offen (`ziviltechnik_keine_inspektion`).
* **Nach Ablauf der Übergangsfrist genügt die alte Bestellung nicht mehr** (Beispiele unter `uebergang_ende`).

## Nicht modelliert

* § 27 Abs 3 (Arbeitnehmerinnen und Arbeitnehmer als Prüforgane), Abs 4 (Kenntnisgebiete), § 28 Abs 1 Satz 2 und 3 (Aufbau der
  Nummer, Verzeichnis), Abs 2 (Anerkennung der Berechtigungen anderer Bundesländer), Abs 8, Abs 11 (Eintragung).
* § 29 (ausländische Berufsqualifikationen), § 31 Abs 3 Satz 2, Abs 4 und 5 (Gleichwertigkeit im Einzelnen).
* § 34 Emissionsschutzgesetz für Kesselanlagen 2013, auf den § 27 Abs 2 verweist: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27, 28 und 31 WHLKG 2015 | `ziviltechnik_keine_inspektion`

namespace AustrianLawLean.WHLKG.Pruefberechtigte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Tag des Inkrafttretens; § 27 Abs 1 und 2 gelten seither unverändert. -/
def beginnGesetz : Datum := ⟨2016, 6, 5⟩

/-- Letzter Tag der Übergangszeit des § 27 Abs 5 und 6. -/
def endeUebergang : Datum := ⟨2017, 6, 5⟩

/-- Seit diesem Tag gilt § 27 Abs 2a (Inspektion). -/
def beginnFassung2026 : Datum := ⟨2026, 7, 15⟩

/-- Seit diesem Tag gilt § 31 in der modellierten Fassung. -/
def beginnFassung31 : Datum := ⟨2019, 1, 26⟩

/-- Wer eine Überprüfung durchführen soll. -/
inductive Pruefer where
  | amtssachverstaendig
  /-- § 27 Abs 1 Z 1: Gewerbetreibende mit einschlägiger Gewerbeberechtigung. -/
  | gewerbe
  /-- § 27 Abs 1 Z 2: Ziviltechnikerin oder Ziviltechniker mit einschlägiger Befugnis. -/
  | ziviltechnik
  /-- § 27 Abs 1 Z 3: akkreditierte Überwachungs- oder Prüfstelle. -/
  | akkreditiert
  | sonstige
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Z 1 bis 3: gehört die Person zu den dort genannten Fachunternehmen oder -personen? -/
def Pruefer.fachunternehmen : Pruefer → Bool
  | .gewerbe | .ziviltechnik | .akkreditiert => true
  | _ => false

/-- § 27 Abs 1 mit § 28 Abs 1: Darf diese Person am `stichtag` eine einfache Überprüfung (§ 23) durchführen? Amtliche
Sachverständige ohne Prüfnummer, Fachunternehmen nur mit ihr. Bis 5. Juni 2017 durften auch früher bestellte Organe weiter
tätig sein (§ 27 Abs 5 und 6, `altBestellungTraegt`); ein „nein“ ist in dieser Zeit `offen`.
@key 20000505/p27/abs1
@key 20000505/p28/abs1/satz1
@nicht-modelliert 20000505/p28/abs1/satz2: Aufbau der Prüfnummer (Länderzuordnung und fortlaufende Nummer)
@nicht-modelliert 20000505/p28/abs1/satz3: Erlaubnis des Magistrats, Kontaktdaten zu verwenden und als Verzeichnis zu veröffentlichen, ohne
Pflicht und Frist -/
def einfachePruefung (stichtag : Datum) (w : Pruefer) (pruefnummer : Bool) : Wertung :=
  if Datum.lt stichtag beginnGesetz then .offen
  else match w with
    | .amtssachverstaendig => .ja
    | _ =>
      if w.fachunternehmen && pruefnummer then .ja
      else if Datum.le stichtag endeUebergang then .offen
      else .nein

/-- § 27 Abs 2: Umfassende Überprüfung (§ 22): amtliche Sachverständige, sonst wer § 34 Emissionsschutzgesetz für
Kesselanlagen 2013 erfüllt.
@key 20000505/p27/abs2
@nicht-modelliert 20000505/p27/abs3: Einsatz von Arbeitnehmerinnen und Arbeitnehmern als Prüforgane, Verantwortung des Unternehmens
@nicht-modelliert 20000505/p27/abs4: Kenntnisgebiete der Prüforgane, ohne Maß -/
def umfassendePruefung (stichtag : Datum) (w : Pruefer) (erfuellt34 : Wertung) : Wertung :=
  if Datum.lt stichtag beginnGesetz then .offen
  else match w with
    | .amtssachverstaendig => .ja
    | _ => match erfuellt34 with
      | .ja => .ja
      | x => if Datum.le stichtag endeUebergang then .offen else x

/-- § 31 Abs 1: die Wege zur Fachkunde. -/
inductive Befaehigung where
  | heizungLueftungstechnik
  | kaelteKlimatechnik
  | ziviltechnik
  | akkreditierteStelle
  | ingenieurbuero
  /-- § 31 Abs 3: Diplome oder Zeugnisse einer gleichartigen Ausbildung. -/
  | gleichwertigesZeugnis
  | keine
  deriving DecidableEq, Repr

/-- § 31 Abs 1 bis 3: fachkundige Person. `kenntnisseAbs2` = Kenntnisse des Gesetzes und der Kälte- und Klimatechnik.
@key 20000505/p31/abs1
@key 20000505/p31/abs2
@key 20000505/p31/abs3/satz1
@nicht-modelliert 20000505/p31/abs3/satz2: Gleichstellung von Ausbildungsnachweisen aus Mitgliedstaaten der Europäischen Union; ob ihre
Voraussetzungen (Ausbildung in der EU, Anerkennung, dieselben Rechte) vorliegen, ist eine Anerkennungsfrage
@nicht-modelliert 20000505/p31/abs4: fehlende Gleichwertigkeit bei Ziviltechnik-Qualifikationen
@nicht-modelliert 20000505/p31/abs5: Verfahren nach dem Ziviltechnikergesetz -/
def fachkundig (stichtag : Datum) (b : Befaehigung) (kenntnisseAbs2 : Wertung) : Wertung :=
  if Datum.lt stichtag beginnFassung31 then .offen
  else match b with
    | .keine => .nein
    | _ => kenntnisseAbs2

/-- § 27 Abs 2a: Inspektion nach § 23a nur durch fachkundige Personen nach § 31 Abs 1 Z 1, 2 oder 5.
@key 20000505/p27/abs2a -/
def inspektion (stichtag : Datum) (b : Befaehigung) (kenntnisseAbs2 : Wertung) : Wertung :=
  if Datum.lt stichtag beginnFassung2026 then .offen
  else match b with
    | .heizungLueftungstechnik | .kaelteKlimatechnik | .ingenieurbuero => fachkundig stichtag b kenntnisseAbs2
    -- § 31 Abs 3 Satz 2 stellt Nachweise gleich; welcher Ziffer das gleichwertige Zeugnis entspricht, sagt der Text nicht.
    | .gleichwertigesZeugnis => .offen
    | _ => .nein

/-- § 28 Abs 3: Die Überprüfung (seit 15. Juli 2026 auch die Inspektion) darf nur unabhängig erfolgen: kein Abhängigkeitsverhältnis
zur Betreiberin oder zum Betreiber. Unabhängigkeit ist notwendig; dass sie genügt, sagt diese Bestimmung nicht.
@key 20000505/p28/abs3 -/
def unabhaengigkeitSteht (abhaengig : Wertung) : Wertung :=
  match abhaengig with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

def tagInFassung : Datum := ⟨2026, 12, 29⟩

/-- Amtliche Sachverständige brauchen keine Prüfnummer, Gewerbetreibende schon. -/
theorem pruefnummer_noetig :
    einfachePruefung tagInFassung .amtssachverstaendig false = .ja ∧
    einfachePruefung tagInFassung .gewerbe false = .nein ∧
    einfachePruefung tagInFassung .gewerbe true = .ja ∧
    einfachePruefung tagInFassung .sonstige true = .nein ∧
    einfachePruefung ⟨2016, 6, 4⟩ .gewerbe true = .offen ∧
    einfachePruefung ⟨2017, 6, 5⟩ .gewerbe false = .offen ∧
    einfachePruefung ⟨2017, 6, 6⟩ .gewerbe false = .nein := by
  decide

example : umfassendePruefung tagInFassung .gewerbe .nein = .nein ∧
    umfassendePruefung tagInFassung .amtssachverstaendig .nein = .ja := by decide

/-- Fachkundig, aber nicht zur Inspektion zugelassen. -/
theorem ziviltechnik_keine_inspektion :
    fachkundig tagInFassung .ziviltechnik .ja = .ja ∧ inspektion tagInFassung .ziviltechnik .ja = .nein ∧
    inspektion tagInFassung .kaelteKlimatechnik .ja = .ja := by
  decide

/-- Niemand, der zur Inspektion zugelassen ist, ist nicht fachkundig. -/
theorem inspektion_nur_fachkundig (t : Datum) (b : Befaehigung) (k : Wertung) (h : inspektion t b k = .ja) :
    fachkundig t b k = .ja := by
  unfold inspektion at h
  split at h
  · cases h
  · cases b <;> first | exact h | cases h

example : fachkundig tagInFassung .ingenieurbuero .ja = .ja :=
  inspektion_nur_fachkundig _ _ _ (by decide)

example : fachkundig tagInFassung .keine .ja = .nein ∧ fachkundig tagInFassung .gleichwertigesZeugnis .offen = .offen ∧
    fachkundig ⟨2019, 1, 25⟩ .kaelteKlimatechnik .ja = .offen := by decide

example : unabhaengigkeitSteht .ja = .nein ∧ unabhaengigkeitSteht .nein = .ja ∧
    unabhaengigkeitSteht .offen = .offen := by decide

/-! ## Wiederkehrende Abstände (§ 28 Abs 4, 5 und 7) -/

/-- § 28 Abs 4 Satz 2: die nächste Schulung eines Prüforgans ist spätestens fünf Jahre nach der letzten; der Jahrestag zählt mit.
@key 20000505/p28/abs4 -/
def schulungAktuell (letzteSchulung tag : Datum) : Bool :=
  Datum.le tag (Datum.plusJahre letzteSchulung 5)

/-- § 28 Abs 5: die erstmalige Schulung in einer Schulungsstelle mit Qualitätssicherung: mindestens 40 Lehrstunden zu je 45
Minuten. Eingabe in Minuten.
@key 20000505/p28/abs5 -/
def schulungUmfangReicht (minuten : Nat) : Bool := decide (40 * 45 ≤ minuten)

/-- § 28 Abs 6: Wer nur beim Hersteller ausgebildet ist, darf Messungen nur an Anlagen aus dessen Produktbereich durchführen.
Notwendig ist das; ob sonst alles vorliegt, sagt diese Bestimmung nicht.
@key 20000505/p28/abs6 -/
def herstellerSchulungSteht (nurHerstellerSchulung ausProduktbereich : Bool) : Bool :=
  !nurHerstellerSchulung || ausProduktbereich

/-- § 28 Abs 7: Ein Messgerät darf am `tag` eingesetzt werden, wenn es vor dem ersten Einsatz geprüft wurde und die letzte Prüfung
höchstens zwölf Monate zurückliegt. `letztePruefung` = Tag der letzten Prüfung, `none` = noch nie geprüft.
@key 20000505/p28/abs7/satz1
@nicht-modelliert 20000505/p28/abs7/satz2: Prüfung nach dem Stand der Technik, ein unbestimmter Maßstab
@nicht-modelliert 20000505/p28/abs7/satz3: Anbringen der Messgerätenummer und des nächsten Prüfdatums am Gerät, ohne Frist und ohne eigene
Rechtsfolge -/
def messgeraetPruefstand (letztePruefung : Option Datum) (tag : Datum) : Bool :=
  match letztePruefung with
  | none => false
  | some p => Datum.le p tag && Datum.le tag (Datum.plusMonate p 12)

/-- § 28 Abs 7 Satz 4: Prüfberichte zumindest drei Jahre aufbewahren; `false` heißt nur, dass diese Bestimmung nichts mehr verlangt.
@key 20000505/p28/abs7/satz4 -/
def berichtAufbewahren (bericht tag : Datum) : Bool :=
  Datum.le tag (Datum.plusJahre bericht 3)

theorem schulung_fuenf_jahre :
    schulungAktuell ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ schulungAktuell ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ = false ∧
    schulungUmfangReicht 1800 = true ∧ schulungUmfangReicht 1799 = false := by
  decide

theorem messgeraet_zwoelf_monate :
    messgeraetPruefstand (some ⟨2026, 3, 10⟩) ⟨2027, 3, 10⟩ = true ∧
    messgeraetPruefstand (some ⟨2026, 3, 10⟩) ⟨2027, 3, 11⟩ = false ∧
    messgeraetPruefstand (some ⟨2026, 3, 10⟩) ⟨2026, 3, 9⟩ = false ∧
    messgeraetPruefstand none ⟨2026, 3, 10⟩ = false ∧
    berichtAufbewahren ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = true ∧ berichtAufbewahren ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ = false := by
  decide

example : herstellerSchulungSteht true false = false ∧ herstellerSchulungSteht false false = true := by decide

/-! ## Entzug der Prüfnummer (§ 28 Abs 9 und 10) -/

/-- Gründe und Umstände eines Entzugs. -/
structure Entzugslage where
  /-- Z 1: Das Fachunternehmen beantragt den Entzug. -/
  beantragt : Bool
  /-- Z 2: Eine Voraussetzung für die Zuteilung liegt nicht mehr vor. -/
  voraussetzungWeg : Wertung
  /-- Z 3: Rechtskräftig wegen Verletzung des Gesetzes bestraft. -/
  rechtskraeftigBestraft : Bool
  /-- Z 4: Besonders schwer wiegende Verstöße gegen die fachlichen Anforderungen. -/
  schwerwiegend : Wertung
  /-- Wurde eine angemessene Frist zur Rechtfertigung und Mängelbehebung eingeräumt? -/
  fristEingeraeumt : Bool
  /-- Ist der Entzug nicht unverhältnismäßig? -/
  verhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- § 28 Abs 10 (ausgewiesen: die Sätze darunter werten die Definition an Beispielen aus): Muss die Behörde die Prüfnummer auf Dauer entziehen? Z 3 nur, wenn der Entzug nicht unverhältnismäßig ist, Z 4
außerdem erst nach der Frist.
@nicht-modelliert 20000505/p28/abs10/satz1: Einleitung der Entziehungsgründe (Z 1 bis 4)
@key 20000505/p28/abs10/z1
@key 20000505/p28/abs10/z2
@key 20000505/p28/abs10/z3
@key 20000505/p28/abs10/z4 -/
def entzugAufDauer (l : Entzugslage) : Wertung :=
  let z3 : Wertung := Wertung.und (.ofBool l.rechtskraeftigBestraft) l.verhaeltnismaessig
  let z4 : Wertung := Wertung.und (.ofBool l.fristEingeraeumt) (Wertung.und l.schwerwiegend l.verhaeltnismaessig)
  Wertung.oder (.ofBool l.beantragt) (Wertung.oder l.voraussetzungWeg (Wertung.oder z3 z4))

/-- Nichts liegt vor. -/
def musterLage : Entzugslage := ⟨false, .nein, false, .nein, false, .nein⟩

/-- Antrag oder Wegfall einer Voraussetzung reichen ohne Verhältnismäßigkeitsprüfung; eine Strafe braucht sie. -/
theorem entzug_pflicht :
    entzugAufDauer musterLage = .nein ∧
    entzugAufDauer { musterLage with beantragt := true } = .ja ∧
    entzugAufDauer { musterLage with voraussetzungWeg := .ja } = .ja ∧
    entzugAufDauer { musterLage with rechtskraeftigBestraft := true } = .nein ∧
    entzugAufDauer { musterLage with rechtskraeftigBestraft := true, verhaeltnismaessig := .ja } = .ja ∧
    entzugAufDauer { musterLage with schwerwiegend := .ja, verhaeltnismaessig := .ja } = .nein ∧
    entzugAufDauer { musterLage with schwerwiegend := .ja, verhaeltnismaessig := .ja, fristEingeraeumt := true } = .ja := by
  decide

/-- § 28 Abs 9: Die Behörde **kann** bei festgestellten Verstößen nach einer Frist zur Behebung entziehen, wenn das nicht
unverhältnismäßig ist: Voraussetzungen der Befugnis, keine Pflicht.
@key 20000505/p28/abs9
@nicht-modelliert 20000505/p28/abs2: Anerkennung der Prüfberechtigungen anderer Bundesländer
@nicht-modelliert 20000505/p28/abs8: Vorlage von Unterlagen auf Verlangen
@nicht-modelliert 20000505/p28/abs11: Eintragung und Streichung im Verzeichnis -/
def entzugAufZeitZulaessig (verstoss : Wertung) (fristEingeraeumt maengelBehoben : Bool) (verhaeltnismaessig : Wertung) : Wertung :=
  if maengelBehoben then .nein
  else Wertung.und (.ofBool fristEingeraeumt) (Wertung.und verstoss verhaeltnismaessig)

example : entzugAufZeitZulaessig .ja true false .ja = .ja ∧ entzugAufZeitZulaessig .ja false false .ja = .nein ∧
    entzugAufZeitZulaessig .offen true false .ja = .offen ∧ entzugAufZeitZulaessig .ja true true .ja = .nein := by decide

/-! ## Übergang (§ 27 Abs 5 und 6) -/

/-- § 27 Abs 5 und 6: Wer nach früheren Vorschriften als Überprüfungsorgan bestellt war, durfte noch ein Jahr nach Inkrafttreten
(bis 5. Juni 2017) tätig sein. Nach Abs 5 (Anforderungen des Abs 1 erfüllt) war in dieser Zeit die Prüfnummer zu beantragen. Am
5. Juni 2017 (Pfingstmontag) wird nicht verschoben: Die Tätigkeit läuft mit Zeitablauf aus.
@key 20000505/p27/abs5
@key 20000505/p27/abs6 -/
def altBestellungTraegt (bestelltNachAltemRecht : Bool) (tag : Datum) : Wertung :=
  if Datum.lt tag beginnGesetz then .offen
  else .ofBool (bestelltNachAltemRecht && Datum.le tag endeUebergang)

theorem uebergang_ende :
    altBestellungTraegt true ⟨2017, 6, 5⟩ = .ja ∧ altBestellungTraegt true ⟨2017, 6, 6⟩ = .nein ∧
    altBestellungTraegt false ⟨2016, 6, 5⟩ = .nein ∧ altBestellungTraegt true ⟨2016, 6, 4⟩ = .offen := by
  decide

/-- § 27 Abs 5: der Antrag auf die Prüfnummer binnen einem Jahr nach Inkrafttreten. Der letzte Tag, der 5. Juni 2017, war
Pfingstmontag; die Frist endet am 6. Juni.
@key 20000505/p27/abs5/satz1 -/
def antragPruefnummerRechtzeitig (tag : Datum) : Wertung :=
  if Datum.lt tag beginnGesetz then .offen
  else rechtzeitigAvgOderArt5 endeUebergang tag

theorem antrag_pfingstmontag :
    antragPruefnummerRechtzeitig ⟨2017, 6, 6⟩ = .ja ∧ antragPruefnummerRechtzeitig ⟨2017, 6, 7⟩ = .nein := by
  decide +kernel

end AustrianLawLean.WHLKG.Pruefberechtigte

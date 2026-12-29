import AustrianLawLean.HebG.Gremium

/-!
# Berufsberechtigung der Hebamme und Qualifikationsnachweise (§§ 1, 2, 10 bis 13, 16 HebG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. Dokumentnummern: § 1 (`NOR40243905`), § 2 (`NOR40243906`),
§ 10 (`NOR40204893`), § 11 (`NOR40271187`), § 12 (`NOR40243907`), § 13 (`NOR40129999`), § 16 (`NOR40243908`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 10 HebG:** „Zur Ausübung des Hebammenberufes sind Personen berechtigt, die 1. handlungsfähig in allen Belangen im Hinblick
  auf die Berufsausübung sind,“ … „5. in das Hebammenregister eingetragen sind.“
* **§ 11 Abs 2 HebG:** „sofern dieser 1. unter der Leitung einer Hebamme steht und 2. der Verordnung gemäß Abs. 3 entspricht.“
* **§ 12 Abs 2a HebG:** „wenn sämtliche der folgenden Bedingungen erfüllt sind:“
* **§ 12 Abs 2b Z 2 HebG:** „die betroffenen Patientinnen, die Dienstgeber bzw. die Dienstleistungsempfängerinnen eindeutig
  über den eingeschränkten Umfang ihrer beruflichen Tätigkeiten zu informieren.“
* **§ 12 Abs 6 Satz 1 HebG:** „Das Österreichische Hebammengremium hat innerhalb eines Monats den Empfang der Unterlagen zu
  bestätigen und mitzuteilen, welche Unterlagen fehlen.“
* **§ 16 Abs 1 HebG:** „ist auf Antrag von der Landesgeschäftsstelle des Österreichischen Hebammengremiums jenes Bundeslandes,
  in dem der Beruf ausgeübt wird oder werden soll, ein mit einem Lichtbild versehener Hebammenausweis auszustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Beginn der gelesenen Fassung `none`: § 10 ab 1. Juli 2018 (davor verlangte Z 1
‚eigenberechtigt‘), § 11 Abs 1 bis 2a ab 27. September 2013 (die Fassung ab 25. Juli 2025 ändert nur Abs 4), § 13 ab
1. März 2012, §§ 1, 2, 12 und 16 ab 25. Mai 2022.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 mit ‚HebG 1994 §‘ 10, 11, 12 bei Justiz, VwGH und LVwG: zu § 10 vier Rechtssätze des VwGH und eine
Entscheidung des LVwG Kärnten, zu § 11 ein Rechtssatz des VwGH (zum Anerkennungsbescheid eines Studiengangs), zu § 12 nichts.

* VwGH Ro 2016/11/0020, 16. 11. 2017 (`ECLI:AT:VWGH:2017:RO2016110020.J02`): »Der Begriff der "Vertrauenswürdigkeit" wird im HebG 1994 nicht näher definiert.«
  Das Modell führt die Vertrauenswürdigkeit deshalb als Wertung.

## Befunde

* § 10 verlangt fünf Voraussetzungen zugleich; `ohne_eintragung_nicht_nach_p10` zeigt, dass ohne Eintragung in das
  Hebammenregister keine Berechtigung nach § 10 besteht (§§ 17 und 21 bleiben davon unberührt). *Annahme:* ‚eingetragen‘ heißt
  ohne wirksamen Verzicht (§ 42d) und ohne Entziehung (§ 22).
  `eingetragen_nach_42a_berechtigt`: Liegen am Stichtag alle Voraussetzungen der Eintragung nach § 42a Abs 6 sicher vor und ist
  die Person eingetragen, ist sie nach § 10 berechtigt (unter der Voraussetzung: kein Dienstverhältnis unter dem AuslBG; der
  Satz folgt fast unmittelbar aus den Definitionen).
* § 12 Abs 2a ist eine Aufzählung von sechs Bedingungen, die alle erfüllt sein müssen; eine feststehende Gegenbedingung (etwa
  eine automatische Anerkennung) schließt den partiellen Zugang aus (`automatische_anerkennung_schliesst_teilzugang_aus`).
* § 1 Abs 2 gewährt die Führung der Ausbildungsbezeichnung nur Staatsangehörigen des EWR und der Schweiz. Für andere sagt
  Abs 2 nichts; ein ‚nein‘ heißt, dass Abs 2 die Führung nicht gestattet, nicht mehr.

## Nicht modelliert

* Die Verordnungen nach § 11 Abs 3 und § 12 Abs 3 (Katalog der Nachweise und Kompetenzen).
* § 16 Abs 1: das Lichtbild auf dem Ausweis; `ausweisVollstaendig` prüft nur die Angaben des Abs 2.
* § 2 Abs 1 und 2 (Tätigkeitsbereich: Aufzählung), Abs 3 (Unberührtheit anderer Gesetze).
* § 11 Abs 3 und 4 (Verordnung, Aufgaben der AQ Austria).
* § 12 Abs 1 und 2 (Anerkennung nach der Richtlinie 2005/36/EG, Anhang V), Abs 5 (Unterlagen; das Höchstalter der Nachweise
  steht in `HebG.Gremium`), Abs 6 (Mitteilung fehlender Unterlagen; die Entscheidungsfristen stehen ebenda), Abs 7 (Meldung gefälschter Nachweise).
* § 16 Abs 3 (Verordnung über Form und Inhalt).
* @nicht-modelliert 10010804/p1/abs1: Berufsbezeichnung: steht in `HebG.Berechtigung`.
* @nicht-modelliert 10010804/p1/abs3: Verbot der Führung: steht in `HebG.Berechtigung` (für die Hauptbezeichnung).
* @nicht-modelliert 10010804/p2/abs1: Aufgabenbeschreibung.
* @nicht-modelliert 10010804/p2/abs2: Aufzählung der eigenverantwortlichen Tätigkeiten.
* @nicht-modelliert 10010804/p2/abs3: Unberührtheit anderer Gesetze.
* @nicht-modelliert 10010804/p11/abs3: Verordnungsermächtigung.
* @nicht-modelliert 10010804/p11/abs4: Aufgaben der AQ Austria.
* @nicht-modelliert 10010804/p12/abs1: Aufzählung der nach der Richtlinie 2005/36/EG anzuerkennenden Nachweise.
* @nicht-modelliert 10010804/p12/abs2: Zulassung auf Antrag; die Entscheidungsfristen stehen in `HebG.Gremium`.
* @nicht-modelliert 10010804/p12/abs3: Verordnungsermächtigung.
* @nicht-modelliert 10010804/p12/abs5: Vorzulegende Unterlagen; das Höchstalter steht in `HebG.Gremium`.
* @nicht-modelliert 10010804/p12/abs6/satz2: Entscheidungsfristen: stehen in `HebG.Gremium`.
* @nicht-modelliert 10010804/p12/abs6/z1: Entscheidungsfrist bei automatischer Anerkennung: ebenda.
* @nicht-modelliert 10010804/p12/abs6/z2: Entscheidungsfrist ohne automatische Anerkennung: ebenda.
* @nicht-modelliert 10010804/p12/abs6/s1: Fristbeginn (ebenda) und Verweis auf § 6 Dienstleistungsgesetz.
* @nicht-modelliert 10010804/p12/abs7: Meldung gefälschter Nachweise.
* @nicht-modelliert 10010804/p16/abs3: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 2, 2 Abs 2a, 10 bis 13, 16 HebG | `eingetragen_nach_42a_berechtigt`, `automatische_anerkennung_schliesst_teilzugang_aus`

namespace AustrianLawLean.HebG.Zugang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-! ## § 10: Berufsberechtigung -/

structure Berufsvoraussetzungen where
  /-- § 10 Z 1: handlungsfähig in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Wertung := .offen
  /-- § 10 Z 2: gesundheitliche Eignung. -/
  gesundheitlichGeeignet : Wertung := .offen
  /-- § 10 Z 2: Vertrauenswürdigkeit. -/
  vertrauenswuerdig : Wertung := .offen
  /-- § 10 Z 3: Qualifikationsnachweis (§§ 11 bis 13). -/
  qualifiziert : Wertung := .offen
  /-- § 10 Z 4: notwendige Sprachkenntnisse. -/
  sprachkundig : Wertung := .offen
  /-- § 10 Z 5: in das Hebammenregister eingetragen. *Annahme:* ohne wirksamen Verzicht (§ 42d) und ohne Entziehung der
  Berechtigung (§ 22). -/
  eingetragen : Bool

/-- § 10: die Berechtigung aus den fünf Voraussetzungen. Andere Wege bildet die Funktion nicht ab: § 17 Abs 1 (Fortbildung mit
Bewilligung, `HebG.Ausuebung`) und § 21 Abs 1 (vorübergehende Dienstleistung ohne Eintragung). Ein `nein` heißt nur ‚nicht nach
§ 10‘. Ist die Person eingetragen und fehlt eine Voraussetzung, ist das Ergebnis `offen`: § 22 Abs 1 verlangt dann die
Entziehung, was dafür spricht, dass die Berechtigung bis zum Bescheid besteht (*Lesart* dagegen: § 10 allein). Die vorläufige
Untersagung der Ausübung (§ 22a) ist nicht berücksichtigt.
@key 10010804/p10 -/
def berechtigtNachP10 (stichtag : Datum) (v : Berufsvoraussetzungen) : Option Wertung :=
  abStichtag ⟨2018, 7, 1⟩ stichtag
    (if v.eingetragen then
      match Wertung.und v.handlungsfaehig (Wertung.und v.gesundheitlichGeeignet (Wertung.und v.vertrauenswuerdig
        (Wertung.und v.qualifiziert v.sprachkundig))) with
      | .ja => .ja
      | _ => .offen
     else .nein)

/-- Muster: alles erfüllt. -/
def musterVoraussetzungen : Berufsvoraussetzungen := ⟨.ja, .ja, .ja, .ja, .ja, true⟩

/-- § 10 Z 5: Ohne Eintragung besteht keine Berechtigung nach § 10, was immer die anderen Voraussetzungen ergeben. -/
theorem ohne_eintragung_nicht_nach_p10 (s : Datum) (v : Berufsvoraussetzungen) (hs : Datum.lt s ⟨2018, 7, 1⟩ = false)
    (h : v.eingetragen = false) : berechtigtNachP10 s v = some .nein := by
  obtain ⟨a, b, c, d, e, f⟩ := v
  subst h
  simp [berechtigtNachP10, abStichtag, hs]

/-- § 10: ‚ja‘ genau dann, wenn alle fünf Voraussetzungen feststehen. -/
theorem berechtigt_ja_gdw (s : Datum) (v : Berufsvoraussetzungen) (hs : Datum.lt s ⟨2018, 7, 1⟩ = false) :
    berechtigtNachP10 s v = some .ja ↔
      v.handlungsfaehig = .ja ∧ v.gesundheitlichGeeignet = .ja ∧ v.vertrauenswuerdig = .ja ∧ v.qualifiziert = .ja ∧
        v.sprachkundig = .ja ∧ v.eingetragen = true := by
  obtain ⟨a, b, c, d, e, f⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [berechtigtNachP10, abStichtag, hs, Wertung.und]

example : berechtigtNachP10 ⟨2026, 12, 29⟩ musterVoraussetzungen = some .ja := by decide +kernel
example : berechtigtNachP10 ⟨2018, 6, 30⟩ musterVoraussetzungen = none := by decide +kernel
example : berechtigtNachP10 ⟨2018, 7, 1⟩ musterVoraussetzungen = some .ja := by decide +kernel
example : berechtigtNachP10 ⟨2026, 12, 29⟩ { musterVoraussetzungen with vertrauenswuerdig := .offen } = some .offen := by
  decide +kernel
example : berechtigtNachP10 ⟨2026, 12, 29⟩ { musterVoraussetzungen with vertrauenswuerdig := .offen, eingetragen := false }
    = some .nein := by decide +kernel
/-! Eingetragen, aber nicht (mehr) vertrauenswürdig: offen bis zur Entziehung. -/
example : berechtigtNachP10 ⟨2026, 12, 29⟩ { musterVoraussetzungen with vertrauenswuerdig := .nein } = some .offen := by
  decide +kernel
/-- Anwendung auf konkrete Daten: nicht eingetragen. -/
example : berechtigtNachP10 ⟨2026, 12, 29⟩ { musterVoraussetzungen with eingetragen := false } = some .nein :=
  ohne_eintragung_nicht_nach_p10 _ _ (by decide +kernel) rfl

/-- § 10 und § 42a Abs 6: Wer nach den Voraussetzungen der Eintragung (`HebG.Gremium.eintragung`, kein Dienstverhältnis unter dem
AuslBG) sicher einzutragen war und eingetragen ist, ist berechtigtNachP10. Die Eintragung prüft Eignung und Vertrauenswürdigkeit
zusammen. Ausgewiesen: folgt fast unmittelbar aus den Definitionen. -/
theorem eingetragen_nach_42a_berechtigt (s : Datum) (v : Berufsvoraussetzungen) (a : Wertung)
    (hs : Datum.lt s ⟨2022, 5, 25⟩ = false) (hs' : Datum.lt s ⟨2018, 7, 1⟩ = false)
    (he : Gremium.eintragung s v.handlungsfaehig (Wertung.und v.gesundheitlichGeeignet v.vertrauenswuerdig) v.qualifiziert
      v.sprachkundig false a = some .ja) (h : v.eingetragen = true) : berechtigtNachP10 s v = some .ja := by
  obtain ⟨p, q, r, t, u, f⟩ := v
  subst h
  cases p <;> cases q <;> cases r <;> cases t <;> cases u <;>
    simp [Gremium.eintragung, berechtigtNachP10, abStichtag, hs, hs', Wertung.und] at he ⊢

example : berechtigtNachP10 ⟨2026, 12, 29⟩ musterVoraussetzungen = some .ja :=
  eingetragen_nach_42a_berechtigt _ _ .nein (by decide +kernel) (by decide +kernel) (by decide +kernel) rfl

/-! ## § 11: Qualifikationsnachweis aus dem Inland -/

inductive Inlandsnachweis where
  /-- § 11 Abs 1 Z 1: Diplom einer Hebammenakademie nach dem HebG. -/
  | akademie
  /-- § 11 Abs 1 Z 2: Bundeshebammenlehranstalt nach dem Hebammengesetz 1963. -/
  | lehranstalt1963
  /-- § 11 Abs 1 Z 3: Bundeshebammenlehranstalt nach BGBl. Nr. 214/1925. -/
  | lehranstalt1925
  /-- § 11 Abs 2: Urkunde über einen erfolgreich abgeschlossenen FH-Bachelorstudiengang an einer österreichischen Einrichtung. -/
  | fhBachelor (erfolgreichInOesterreich leitungHebamme verordnungsgemaess : Wertung)

/-- § 11 Abs 1 und 2: Gilt der Nachweis als Qualifikationsnachweis?
@key 10010804/p11/abs1
@key 10010804/p11/abs2 -/
def inlandsnachweisGilt (stichtag : Datum) (n : Inlandsnachweis) : Option Wertung :=
  abStichtag ⟨2013, 9, 27⟩ stichtag
    (match n with
     | .akademie | .lehranstalt1963 | .lehranstalt1925 => .ja
     | .fhBachelor e l v => Wertung.und e (Wertung.und l v))

/-- § 11 Abs 2 Z 1: Ein Studiengang, der feststeht nicht unter der Leitung einer Hebamme steht, ist kein Nachweis. -/
theorem ohne_hebammenleitung_kein_nachweis (s : Datum) (e v : Wertung) (hs : Datum.lt s ⟨2013, 9, 27⟩ = false) :
    inlandsnachweisGilt s (.fhBachelor e .nein v) = some .nein := by
  cases e <;> cases v <;> simp [inlandsnachweisGilt, abStichtag, hs, Wertung.und]

example : inlandsnachweisGilt ⟨2026, 12, 29⟩ .lehranstalt1963 = some .ja := by decide +kernel
example : inlandsnachweisGilt ⟨2026, 12, 29⟩ (.fhBachelor .ja .ja .ja) = some .ja := by decide +kernel
example : inlandsnachweisGilt ⟨2026, 12, 29⟩ (.fhBachelor .ja .ja .offen) = some .offen := by decide +kernel
example : inlandsnachweisGilt ⟨2026, 12, 29⟩ (.fhBachelor .ja .nein .ja) = some .nein :=
  ohne_hebammenleitung_kein_nachweis _ _ _ (by decide +kernel)
example : inlandsnachweisGilt ⟨2013, 9, 26⟩ .akademie = none := by decide +kernel
example : inlandsnachweisGilt ⟨2013, 9, 27⟩ .akademie = some .ja := by decide +kernel

/-- § 11 Abs 2a: Die Urkunde nach Abs 2 hat die Bezeichnung ‚Hebamme‘ und den Hinweis auf Anhang V Nr 5.5.2 zu enthalten.
@key 10010804/p11/abs2a -/
def fhUrkundeVollstaendig (bezeichnungHebamme hinweisDiplom : Bool) : Bool := bezeichnungHebamme && hinweisDiplom

example : fhUrkundeVollstaendig true true = true := by decide
example : fhUrkundeVollstaendig true false = false ∧ fhUrkundeVollstaendig false true = false := by decide

/-! ## § 12 Abs 2a und 2b, § 2 Abs 2a: partieller Berufszugang -/

structure Teilzugang where
  /-- Antrag der Person. -/
  antrag : Bool
  /-- Einleitung: Qualifikationsnachweis in einem Teilgebiet des Hebammenberufs, in einem anderen EWR-Staat oder der Schweiz. -/
  teilgebietsNachweis : Wertung := .offen
  /-- Z 1: im Herkunftsstaat ohne Einschränkung zur Tätigkeit im Teilgebiet qualifiziert und berechtigt. -/
  herkunftUneingeschraenkt : Wertung := .offen
  /-- Z 2: verfügt über eine Qualifikation mit automatischer Anerkennung nach Abs 1 Z 1 bis 3. -/
  automatischAnerkennbar : Wertung := .offen
  /-- Z 3: Anerkennung in einem vergleichbaren reglementierten Beruf in Österreich möglich. -/
  vergleichbarerBeruf : Wertung := .offen
  /-- Z 4: Ausgleichsmaßnahmen kämen dem vollständigen Ausbildungsprogramm gleich. -/
  ausgleichGleichVollausbildung : Wertung := .offen
  /-- Z 5: die Tätigkeiten lassen sich objektiv abtrennen. -/
  abtrennbar : Wertung := .offen
  /-- Z 6: zwingende Gründe des Allgemeininteresses stehen entgegen. -/
  allgemeininteresseEntgegen : Wertung := .offen

/-- § 12 Abs 2a: Ist der partielle Berufszugang zu gewähren? Ohne Antrag ist er nicht zu gewähren.
@key 10010804/p12/abs2a -/
def teilzugangZuGewaehren (stichtag : Datum) (t : Teilzugang) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag
    (if t.antrag then
      Wertung.und t.teilgebietsNachweis (Wertung.und t.herkunftUneingeschraenkt (Wertung.und t.automatischAnerkennbar.nicht
        (Wertung.und t.vergleichbarerBeruf.nicht (Wertung.und t.ausgleichGleichVollausbildung
          (Wertung.und t.abtrennbar t.allgemeininteresseEntgegen.nicht)))))
     else .nein)

def musterTeilzugang : Teilzugang := ⟨true, .ja, .ja, .nein, .nein, .ja, .ja, .nein⟩

/-- § 12 Abs 2a Z 2: Eine Qualifikation mit automatischer Anerkennung schließt den partiellen Zugang aus. -/
theorem automatische_anerkennung_schliesst_teilzugang_aus (s : Datum) (t : Teilzugang)
    (hs : Datum.lt s ⟨2022, 5, 25⟩ = false) (h : t.automatischAnerkennbar = .ja) :
    teilzugangZuGewaehren s t = some .nein := by
  obtain ⟨a, b, c, d, e, f, g, i⟩ := t
  subst h
  cases a <;> cases b <;> cases c <;> cases e <;> cases f <;> cases g <;> cases i <;>
    simp [teilzugangZuGewaehren, abStichtag, hs, Wertung.und, Wertung.nicht]

example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ musterTeilzugang = some .ja := by decide +kernel
example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ { musterTeilzugang with antrag := false } = some .nein := by decide +kernel
example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ { musterTeilzugang with automatischAnerkennbar := .ja } = some .nein :=
  automatische_anerkennung_schliesst_teilzugang_aus _ _ (by decide +kernel) rfl
example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ { musterTeilzugang with vergleichbarerBeruf := .ja } = some .nein := by
  decide +kernel
example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ { musterTeilzugang with allgemeininteresseEntgegen := .ja } = some .nein := by
  decide +kernel
example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ { musterTeilzugang with ausgleichGleichVollausbildung := .nein } = some .nein := by
  decide +kernel
example : teilzugangZuGewaehren ⟨2026, 12, 29⟩ { musterTeilzugang with abtrennbar := .offen } = some .offen := by
  decide +kernel
example : teilzugangZuGewaehren ⟨2022, 5, 24⟩ musterTeilzugang = none := by decide +kernel

/-- § 2 Abs 2a: Der Tätigkeitsbereich reicht nur, soweit die Person im Herkunftsstaat dazu befähigt ist und im Rahmen der
Anerkennung dazu berechtigt wurde.
@key 10010804/p2/abs2a -/
def teiltaetigkeitErfasst (stichtag : Datum) (befaehigtImHerkunftsstaat anerkanntDazu : Wertung) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag (Wertung.und befaehigtImHerkunftsstaat anerkanntDazu)

example : teiltaetigkeitErfasst ⟨2026, 12, 29⟩ .ja .ja = some .ja := by decide +kernel
example : teiltaetigkeitErfasst ⟨2026, 12, 29⟩ .ja .nein = some .nein := by decide +kernel
example : teiltaetigkeitErfasst ⟨2026, 12, 29⟩ .nein .ja = some .nein := by decide +kernel

/-- § 12 Abs 2b: Bezeichnung und Aufklärung beim partiellen Zugang. -/
structure Teilausuebung where
  /-- Z 1: Ausübung unter der Berufsbezeichnung des Herkunftsstaats. -/
  unterHerkunftsbezeichnung : Bool
  /-- Z 1: Ob zusätzlich die deutschsprachige Bezeichnung des Anerkennungsbescheids erforderlich ist. -/
  deutscheBezeichnungErforderlich : Wertung := .offen
  unterDeutscherBezeichnung : Bool
  /-- Z 2: Patientinnen, Dienstgeber bzw. Dienstleistungsempfängerinnen eindeutig informiert. -/
  eindeutigInformiert : Bool

/-- § 12 Abs 2b Z 1 und 2.
@key 10010804/p12/abs2b -/
def teilPflichtenErfuellt (stichtag : Datum) (a : Teilausuebung) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag
    (Wertung.und (if a.unterHerkunftsbezeichnung && a.eindeutigInformiert then .ja else .nein)
      (if a.unterDeutscherBezeichnung then .ja else a.deutscheBezeichnungErforderlich.nicht))

example : teilPflichtenErfuellt ⟨2026, 12, 29⟩ ⟨true, .nein, false, true⟩ = some .ja := by decide +kernel
example : teilPflichtenErfuellt ⟨2026, 12, 29⟩ ⟨true, .ja, false, true⟩ = some .nein := by decide +kernel
example : teilPflichtenErfuellt ⟨2026, 12, 29⟩ ⟨true, .offen, false, true⟩ = some .offen := by decide +kernel
example : teilPflichtenErfuellt ⟨2026, 12, 29⟩ ⟨true, .offen, true, true⟩ = some .ja := by decide +kernel
example : teilPflichtenErfuellt ⟨2026, 12, 29⟩ ⟨true, .ja, true, false⟩ = some .nein := by decide +kernel
example : teilPflichtenErfuellt ⟨2026, 12, 29⟩ ⟨false, .nein, false, true⟩ = some .nein := by decide +kernel

/-- § 12 Abs 6 Satz 1: Der Empfang der Unterlagen ist innerhalb eines Monats ab Einlangen zu bestätigen. Fällt das Ende auf
einen freien Tag, ist die Verschiebung nicht angeordnet, der Fall ist dazwischen `offen` (*Lesart*). Die im selben Satz verlangte
Mitteilung, welche Unterlagen fehlen, bildet die Funktion nicht ab.
@key 10010804/p12/abs6/satz1 -/
def empfangRechtzeitigBestaetigt (eingelangt bestaetigt : Datum) : Option Wertung :=
  if Datum.lt bestaetigt eingelangt then none
  else abStichtag ⟨2022, 5, 25⟩ eingelangt
    (Fristende.rechtzeitigMitOderOhneVerschiebung (eingelangt.plusMonate 1) bestaetigt)

/-! Ein Monat ab Montag, dem 2. März 2026, endet am Donnerstag, dem 2. April. -/
example : empfangRechtzeitigBestaetigt ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by decide +kernel
example : empfangRechtzeitigBestaetigt ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by decide +kernel
/-! Ein Monat ab dem 2. April 2026 endet am Samstag, dem 2. Mai. -/
example : empfangRechtzeitigBestaetigt ⟨2026, 4, 2⟩ ⟨2026, 5, 4⟩ = some .offen := by decide +kernel
example : empfangRechtzeitigBestaetigt ⟨2026, 4, 2⟩ ⟨2026, 5, 5⟩ = some .nein := by decide +kernel
example : empfangRechtzeitigBestaetigt ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩ = none := by decide +kernel
/-! Monatsende: Ab 31. Jänner 2028 ist der 29. Februar der letzte Tag; ab 31. Jänner 2026 der Samstag, 28. Februar, offen bis
Montag, 2. März. -/
example : empfangRechtzeitigBestaetigt ⟨2028, 1, 31⟩ ⟨2028, 2, 29⟩ = some .ja := by decide +kernel
example : empfangRechtzeitigBestaetigt ⟨2028, 1, 31⟩ ⟨2028, 3, 1⟩ = some .nein := by decide +kernel
example : empfangRechtzeitigBestaetigt ⟨2026, 1, 31⟩ ⟨2026, 3, 2⟩ = some .offen := by decide +kernel
example : empfangRechtzeitigBestaetigt ⟨2026, 1, 31⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel

/-! ## § 13: Qualifikationsnachweise von außerhalb des EWR -/

structure Auslandsurkunde where
  /-- § 13 Abs 1: Die Urkunde fällt nicht unter § 12. -/
  nichtUnterP12 : Wertung := .offen
  /-- § 13 Abs 1: Grad als FH-Bachelorgrad gemäß § 11 Abs 2 nostrifiziert. -/
  gradNostrifiziert : Wertung := .offen
  /-- § 13 Abs 2 Z 1: Gleichwertigkeit nach § 14 aF festgestellt oder nach HG 1963 oder BGBl. Nr. 214/1925 gültig erklärt. -/
  altGleichwertigOderGueltig : Wertung := .offen
  /-- § 13 Abs 2 Z 2: Bedingungen des Nostrifikationsbescheids erfüllt. -/
  bedingungenErfuellt : Wertung := .offen

/-- § 13 Abs 1 und 2: Gilt die ausländische Urkunde als Qualifikationsnachweis? Die Einschränkung ‚nicht unter § 12‘ steht
in Abs 1; für Abs 2 liest das Modell sie nicht hinein (*Lesart*).
@key 10010804/p13 -/
def auslandsurkundeGilt (stichtag : Datum) (u : Auslandsurkunde) : Option Wertung :=
  abStichtag ⟨2012, 3, 1⟩ stichtag
    (Wertung.oder (Wertung.und u.nichtUnterP12 u.gradNostrifiziert)
      (Wertung.und u.altGleichwertigOderGueltig u.bedingungenErfuellt))

/-- § 13 Abs 2 Z 2: Eine alte Gleichwertigkeit ohne erfüllte Bedingungen trägt nicht; dann entscheidet nur Abs 1. -/
theorem ohne_bedingungen_nur_abs1 (s : Datum) (u : Auslandsurkunde) (h : u.bedingungenErfuellt = .nein) :
    auslandsurkundeGilt s u
      = abStichtag ⟨2012, 3, 1⟩ s (Wertung.und u.nichtUnterP12 u.gradNostrifiziert) := by
  obtain ⟨a, b, c, d⟩ := u
  subst h
  cases a <;> cases b <;> cases c <;> rfl

example : auslandsurkundeGilt ⟨2026, 12, 29⟩ ⟨.ja, .ja, .nein, .nein⟩ = some .ja := by decide +kernel
example : auslandsurkundeGilt ⟨2026, 12, 29⟩ ⟨.ja, .nein, .ja, .ja⟩ = some .ja := by decide +kernel
example : auslandsurkundeGilt ⟨2026, 12, 29⟩ ⟨.ja, .nein, .ja, .nein⟩ = some .nein := by decide +kernel
example : auslandsurkundeGilt ⟨2012, 2, 29⟩ ⟨.ja, .ja, .ja, .ja⟩ = none := by decide +kernel
example : auslandsurkundeGilt ⟨2012, 3, 1⟩ ⟨.ja, .ja, .ja, .ja⟩ = some .ja := by decide +kernel
example : auslandsurkundeGilt ⟨2026, 12, 29⟩ ⟨.ja, .ja, .ja, .nein⟩
    = abStichtag ⟨2012, 3, 1⟩ ⟨2026, 12, 29⟩ (Wertung.und .ja .ja) := ohne_bedingungen_nur_abs1 _ _ rfl

/-! ## § 16: Hebammenausweis -/

/-- § 16 Abs 1: Der Ausweis ist auf Antrag jeder nach § 10 berechtigten Person auszustellen.
@key 10010804/p16/abs1 -/
def ausweisAuszustellen (stichtag : Datum) (berechtigt : Wertung) (antrag : Bool) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag (if antrag then berechtigt else .nein)

example : ausweisAuszustellen ⟨2026, 12, 29⟩ .ja true = some .ja := by decide +kernel
example : ausweisAuszustellen ⟨2026, 12, 29⟩ .ja false = some .nein := by decide +kernel
example : ausweisAuszustellen ⟨2026, 12, 29⟩ .offen true = some .offen := by decide +kernel
example : ausweisAuszustellen ⟨2022, 5, 24⟩ .ja true = none := by decide +kernel
example : ausweisAuszustellen ⟨2022, 5, 25⟩ .ja true = some .ja := by decide +kernel

/-- § 16 Abs 2 Z 1 bis 5. -/
inductive Ausweisangabe where
  | berufsbezeichnung
  | namen
  | geburtsdatumUndOrt
  | staatsangehoerigkeit
  | hauptwohnsitz
  deriving DecidableEq

/-- § 16 Abs 2: Enthält der Ausweis alle fünf Angaben?
@key 10010804/p16/abs2 -/
def ausweisVollstaendig (angaben : List Ausweisangabe) : Bool :=
  [Ausweisangabe.berufsbezeichnung, .namen, .geburtsdatumUndOrt, .staatsangehoerigkeit, .hauptwohnsitz].all
    (angaben.contains ·)

example : ausweisVollstaendig [.hauptwohnsitz, .staatsangehoerigkeit, .geburtsdatumUndOrt, .namen, .berufsbezeichnung] = true := by
  decide
example : ausweisVollstaendig [.hauptwohnsitz, .staatsangehoerigkeit, .geburtsdatumUndOrt, .namen] = false := by decide
example : ausweisVollstaendig [.berufsbezeichnung, .namen, .geburtsdatumUndOrt, .staatsangehoerigkeit] = false := by decide

/-! ## § 1 Abs 2: Ausbildungsbezeichnung aus dem Heimat- oder Herkunftsstaat -/

structure Ausbildungstitel where
  /-- Staatsangehörige des EWR oder der Schweiz. -/
  ewrOderSchweiz : Bool
  /-- auf Grund des HebG zur Ausübung berechtigt. -/
  berechtigt : Wertung := .offen
  /-- im Heimat- und Herkunftsstaat gültig und rechtmäßig. -/
  imHerkunftsstaatRechtmaessig : Wertung := .offen
  /-- Z 1: identisch mit ‚Hebamme‘. -/
  identischMitHebamme : Wertung := .offen
  /-- Z 1: verwechselbar mit einer Bezeichnung, die eine zusätzliche Ausbildung voraussetzt. -/
  verwechselbarMitZusatz : Wertung := .offen
  /-- Z 2: Name und Ort der verleihenden Lehranstalt oder des Prüfungsausschusses stehen daneben. -/
  lehranstaltAngegeben : Bool

/-- § 1 Abs 2: Gestattet Abs 2 die Führung der Ausbildungsbezeichnung (samt Abkürzung)? Ein `nein` heißt nur, dass Abs 2 sie
nicht gestattet; verboten ist sie nach Abs 3 für nicht Berechtigte.
@key 10010804/p1/abs2 -/
def ausbildungstitelGestattet (stichtag : Datum) (a : Ausbildungstitel) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag
    (if a.ewrOderSchweiz && a.lehranstaltAngegeben then
      Wertung.und a.berechtigt (Wertung.und a.imHerkunftsstaatRechtmaessig
        (Wertung.und a.identischMitHebamme.nicht a.verwechselbarMitZusatz.nicht))
     else .nein)

def musterTitel : Ausbildungstitel := ⟨true, .ja, .ja, .nein, .nein, true⟩

/-- § 1 Abs 2 Z 2: Ohne Angabe der verleihenden Stelle gestattet Abs 2 die Führung nicht. -/
theorem ohne_lehranstalt_nicht_gestattet (s : Datum) (a : Ausbildungstitel) (hs : Datum.lt s ⟨2022, 5, 25⟩ = false)
    (h : a.lehranstaltAngegeben = false) : ausbildungstitelGestattet s a = some .nein := by
  simp [ausbildungstitelGestattet, abStichtag, hs, h]

example : ausbildungstitelGestattet ⟨2026, 12, 29⟩ musterTitel = some .ja := by decide +kernel
example : ausbildungstitelGestattet ⟨2022, 5, 24⟩ musterTitel = none := by decide +kernel
example : ausbildungstitelGestattet ⟨2022, 5, 25⟩ musterTitel = some .ja := by decide +kernel
example : ausbildungstitelGestattet ⟨2026, 12, 29⟩ { musterTitel with lehranstaltAngegeben := false } = some .nein :=
  ohne_lehranstalt_nicht_gestattet _ _ (by decide +kernel) rfl
example : ausbildungstitelGestattet ⟨2026, 12, 29⟩ { musterTitel with ewrOderSchweiz := false } = some .nein := by decide +kernel
example : ausbildungstitelGestattet ⟨2026, 12, 29⟩ { musterTitel with identischMitHebamme := .ja } = some .nein := by
  decide +kernel
example : ausbildungstitelGestattet ⟨2026, 12, 29⟩ { musterTitel with verwechselbarMitZusatz := .ja } = some .nein := by
  decide +kernel

end AustrianLawLean.HebG.Zugang

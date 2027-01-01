import AustrianLawLean.KtnOG.Objektivierung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Kärntner Objektivierungsgesetz (K-OG): Leitungsfunktionen, KABEG und Wechsel ohne neues Verfahren (§ 6 Abs 1a bis 1c, §§ 12 bis 23)

Fassung: RIS, Landesrecht Kärnten, K-OG, Gesetzesnummer `10000149`, Stand 30. Dezember 2026 (Abruf 29. und 31. Dezember 2026).
Dokumentnummern: § 6 `LKT40018542` (1. 1. 2024), § 12 `LKT40011316` (22. 3. 2017), § 13 `LKT40011679` (1. 8. 2017),
§ 14 `LKT40018543` (1. 1. 2024), § 15 `LKT40020666` (1. 1. 2026), § 16 `LKT40015959` (1. 1. 2022), § 17 `LKT40012598`
(1. 12. 2018), § 18 `LKT12002217` (17. 3. 2010), § 20 `LKT40012969` (15. 6. 2019), § 21 `LKT40020261` (1. 7. 2025),
§ 23 `LKT40020667` (1. 1. 2026). Frühere Fassungen, gegen die verglichen wurde: § 6 `LKT40015957` und `LKT12002205`,
§ 13 `LKT40011317`, § 14 `LKT40012967`, § 15 `LKT40012588`, § 16 `LKT40012968`, § 21 `LKT40011318`, § 23 `LKT40020263`.

@nicht-modelliert 10000149/p14/abs3: entfallen.
@nicht-modelliert 10000149/p14/abs4: Inhalt der Ausschreibung.
@nicht-modelliert 10000149/p14/abs7: Inhalt des Anforderungsprofils.
@nicht-modelliert 10000149/p14/abs6: Ausschluss vom Verfahren; steht in `KtnOG.Objektivierung.einbeziehung`.
@nicht-modelliert 10000149/p15/abs3: Maßstab der Gutachter (Anforderungsprofil).
@nicht-modelliert 10000149/p15/abs4: Gestaltung der schriftlichen Arbeit.
@nicht-modelliert 10000149/p15/abs6: Reihung und Begründung; die Reihung an erster Stelle geht in `empfehlungLeitung` ein.
@nicht-modelliert 10000149/p15/abs8: Weisungsfreiheit und Abberufung der Gutachter.
@nicht-modelliert 10000149/p16/abs1: Zuständigkeit der Landesregierung.
@nicht-modelliert 10000149/p16/abs5: formlose Verständigung der Bewerber.
@nicht-modelliert 10000149/p17/abs1: entfallen.
@nicht-modelliert 10000149/p17/abs3: Leistungsfeststellung und Abberufung nach dem Dienstrecht bleiben unberührt.
@nicht-modelliert 10000149/p18/abs3: Weisungsfreiheit und Abberufung der Gutachter.
@nicht-modelliert 10000149/p16/abs3/satz1-3: kein Rechtsanspruch auf Betrauung und keine Parteistellung.
@nicht-modelliert 10000149/p16/abs4/satz3: Dauer des neuen Dienstverhältnisses wie die Betrauung.
@nicht-modelliert 10000149/p21/abs1: Geltung für die KABEG und Zuständigkeit ihres Vorstands.
@nicht-modelliert 10000149/p23/abs1: § 22 gilt für Gesundheitsberufe nicht.
@nicht-modelliert 10000149/p23/abs2: Bedacht auf das Verfahren und Auswahl der bestgeeigneten Person, eine Wertung ohne Zahl oder Frist.
@nicht-modelliert 10000149/p23/abs7: Berichtspflicht an Landesregierung, Aufsichtsrat und Landtag ohne Frist.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Funktionen mit einem Datum rechnen erst ab der gelesenen Fassung und antworten davor mit `none` („nicht modelliert“): § 6 Abs 1a
und 1b ab 1. 1. 2022, §§ 13, 17, 18 und 20 ab dem Datum ihrer Fassung, § 14 ab 1. 1. 2024 (vorher war die Funktion des
Landesamtsdirektors in der Wiener Zeitung auszuschreiben), § 15 Abs 1a ab 1. 1. 2026 (vorher ohne psychologischen
Persönlichkeitstest), § 16 ab 1. 1. 2022 (vorher öffentlich-rechtliches Dienstverhältnis für die Funktionen nach § 13 Abs 1 lit a und
b), § 21 Abs 2 ab 1. 7. 2025, § 23 ab 1. 1. 2026 (vorher ‚medizinisch-technische Dienste‘ als Mangelberuf). § 6 Abs 1c (Hemmung)
steht erst seit 1. 1. 2024 im Gesetz. Funktionen ohne Datum (Organlisten, Befristungsdauer, Zahl der Gutachter, Berichtspflicht) geben
die geltende Fassung wieder.

Übergang (§ 39): Verfahren nach dem 3. Abschnitt, die am 1. 1. 2026 anhängig waren, laufen nach altem Recht weiter (Art X Abs 5
LGBl Nr 65/2025). Für die KABEG gilt die Novelle LGBl Nr 26/2025 nicht, wenn am 1. 7. 2025 schon ausgeschrieben war.

## Wortlaut

* **§ 6 Abs 1a:** „Mitarbeiter, die nach § 4 Abs. 6 lit. b oder c ohne Durchführung eines objektivierten Auswahlverfahrens (Abs. 1)
  aufgenommen worden sind, haben sich bei einem Wechsel auf eine Planstelle, deren Besetzung nicht nach § 4 Abs. 6 von der
  Durchführung einer Ausschreibung ausgenommen ist, keinem objektivierten Auswahlverfahren (Abs. 1) zu unterziehen, wenn sie“ „die Dienstprüfung“ … „erfolgreich absolviert haben, und“ „eine siebenjährige erfolgreiche Verwendungsdauer im Landesdienst
  aufweisen.“
* **§ 6 Abs 1b und 1c:** „wenn die Bewerbung während der Weiterverwendungszeit nach § 18 des Berufsausbildungsgesetzes, einer
  vereinbarten Weiterverwendungszeit oder binnen sechs Monaten nach Ablauf dieses Zeitraums erfolgt.“ „Der Lauf der Frist nach
  Abs. 1b wird durch die Leistung eines Präsenz- oder Ausbildungs- oder Zivildienstes gehemmt.“
* **§ 14 Abs 1:** „Die Ausschreibung hat möglichst sechs Monate vor Freiwerden der Funktion, jedenfalls aber zwei Monate nach
  Freiwerden der Funktion zu erfolgen.“
* **§ 14 Abs 5:** „Die Frist für die Übermittlung einer Bewerbung ist mit mindestens vier Wochen festzusetzen.“
* **§ 16 Abs 2a:** „Die erstmalige Betrauung mit einer Leitungsfunktion hat befristet auf die Dauer von fünf Jahren zu erfolgen.“
* **§ 16 Abs 2c:** „Teilt die Landesregierung dem Inhaber der Funktion nicht spätestens drei Monate vor Ablauf der Befristung
  nach Abs. 2a erster und zweiter Satz nachweislich schriftlich mit, dass die Absicht besteht, ihn weiter zu bestellen, endet die
  Betrauung mit der Leitungsfunktion mit dem Ablauf der Befristung.“
* **§ 17 Abs 2:** „Die Landesregierung darf auf Grund besonderer, im Einzelnen darzulegender Gründe, die die Annahme
  rechtfertigen, dass eine erfolgreiche Verwendung in der Leitungsfunktion nicht mehr gegeben ist, eine Überprüfung
  durchführen.“
* **§ 23 Abs 4:** „hat der Vorstand abweichend von Abs. 2 von einem Objektivierungsverfahren abzusehen“.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 mit `Krnt ObjektivierungsG` und Paragraph (Vwgh, Vfgh): § 6, § 17, § 18, § 20 und § 23 je 0 Treffer;
§ 14 drei, § 15 und § 16 mehrere Rechtssätze. Der Verfassungsgerichtshof wies 2020 einen Individualantrag zu den §§ 15 und 16 als
unzulässig zurück (G 3/2020, zur Fassung LGBl Nr 50/2019), ohne über den Inhalt zu entscheiden. Verwendet:

* VwGH 13. 11. 2009, AW 2009/12/0013 (ECLI:AT:VWGH:2009:AW2009120013.A02), Beschluss über die aufschiebende Wirkung: »eine
  zwischenzeitige Ausübung der Funktion und ein damit allenfalls einhergehender Erfahrungsgewinn auch im Rahmen eines allenfalls
  fortzusetzenden Verfahrens bei der nach § 16 Krnt ObjektivierungsG 1992 vorgegebenen Ermessensübung und Überprüfung dieses
  Ermessens außer Betracht zu bleiben hat«.
* VwGH 2. 7. 2009, 2009/12/0083 (ECLI:AT:VWGH:2009:2009120083.X05): »Da in dem von den Gutachtern zu beurteilenden Hearing den
  Bewerbern gemäß § 15 Abs. 5 zweiter Satz Krnt ObjektivierungsG 1992 dieselben Fragen zu stellen sind« (stützt
  `hearingChancengleichheit`).

## Befunde

* **Landeshauptmann beim Abteilungsleiter (`lh_nur_stellungnahme`):** Bei Abteilungsleitungen ist der Landeshauptmann vor der
  Weiterbestellung zur Stellungnahme berufen (§ 16 Abs 2b lit b), steht aber nicht unter denen, die eine Überprüfung anregen
  dürfen (§ 17 Abs 2 lit b), es sei denn, die Abteilung gehört zu seinem Referat (dann ist er das zuständige Regierungsmitglied). Bei den anderen Funktionen der lit a und c steht er in beiden Listen.
* **Mitteilung allein bestellt nicht (`mitteilung_allein_genuegt_nicht`):** Teilt die Landesregierung rechtzeitig die Absicht mit,
  ist eine Weiterbestellung möglich, aber sie braucht zusätzlich die schriftliche Zustimmung des Inhabers (§ 16 Abs 3).
  Ohne rechtzeitige Mitteilung endet die Betrauung mit Ablauf der Befristung.
* **Frist rückwärts (`mitteilungsfristGewahrt`):** „spätestens drei Monate vor Ablauf“ und „spätestens sechs Monate vor Ablauf“.
  Rechnerisch ist der letzte Tag der entsprechend viele Monate vor dem letzten Tag der Befristung. Ob er von einem freien Tag auf den
  Werktag davor rückt, sagt der Text nicht: dazwischen `offen`, ebenso am Monatsende. Landesfeiertage fehlen.
* **Sechs Monate für die Stellungnahme (`stellungnahmeGelegenheitRechtzeitig`):** Der Wortlaut nennt keine Folge, wenn die
  Gelegenheit zu spät gegeben wird. `nein` heißt nur „nicht rechtzeitig“, nicht „unwirksam“.
* **Ausschreibung (`ausschreibungLeitungRechtzeitig`):** Sicher ist nur die äußerste Grenze „jedenfalls … zwei Monate nach
  Freiwerden“. Die sechs Monate davor sind nur „möglichst“ und werden nicht als Frist gerechnet.
* **Siebenjährige Verwendung (`wechselOhneVerfahren`):** Der Tag vor dem siebten Jahrestag ist `offen`. Ob die sieben Jahre
  ununterbrochen sein müssen, sagt der Text nicht: Gibt es frühere Zeiten vor `beginn`, ist ein noch nicht erreichter Jahrestag
  `offen`.
* **Hemmung bei Lehre und Ausbildung:** Die Tage des Präsenz-, Ausbildungs- oder Zivildienstes verschieben das Ende der Frist um
  ebenso viele Kalendertage; das ist die übliche Lesart der Hemmung. Der Dienst muss in den Lauf der Frist fallen, sonst zählt er nicht; das prüft
  die Funktion nicht.
* **Verwendungserfahrung aus der Betrauung (`erfahrungBeruecksichtigbar`):** Der Rechtssatz schließt nur Erfahrung aus der
  zwischenzeitigen Ausübung der Funktion aus. Für jede andere Erfahrung sagt er nichts (`offen`). Er ergeht zu einer früheren
  Fassung des § 16, seine Übertragung auf die heutige Fassung ist eine Analogie.
* **Gutachter beim Landesamtsdirektor:** § 18 Abs 2 verlangt ihn als Gutachter nur bei lit b bis f.
* **Gesundheitsberufe (`mangelberufOhneVerfahren`):** § 23 Abs 4 ordnet bei Mangelberufen an, vom Verfahren abzusehen
  („hat … abzusehen“); § 23 Abs 5 gibt nur eine Befugnis.

## Nicht modelliert

* § 6 Abs 1a bis 1c: Welche Prüfung „gleichwertig“ ist (§ 35 K-DRG 1994) und ob die Verwendung erfolgreich war, sind Eingaben.
* § 14 Abs 4 und 7 (Inhalt der Ausschreibung und des Anforderungsprofils), Abs 6 steht in `KtnOG.Objektivierung.einbeziehung`.
* § 15 Abs 2 Satz 1 lit a bis c, Abs 3 bis 5: Inhalt der schriftlichen Arbeit und des Hearings; die Zuziehung der Regierungsmitglieder.
* § 16 Abs 4: Befristung des privatrechtlichen Dienstverhältnisses nur als Ergebnisart; die Aufnahme selbst.
* § 19 (Beurteilungskriterien), § 22 (Verweis auf den 2. Abschnitt), § 24 (Richtlinien), § 37 und § 38 (Übergang von 1992).
* § 21 Abs 1 (Zuständigkeit des KABEG-Vorstands), § 23 Abs 1 bis 3 und 7 (Berufsgruppe, Verweise, Berichtspflicht), Abs 3 nur
  `kabegAusnahmeGilt`.

-/

-- Modultabelle: § 6 Abs 1a bis 1c, §§ 12 bis 21 und 23 Kärntner Objektivierungsgesetz (K-OG), ein Rechtssatz des VwGH | `wechselOhneVerfahren`, `betrauungNachAblauf`, `ueberpruefungZulaessig`, `mangelberufOhneVerfahren`

namespace AustrianLawLean.KtnOG.Leitungsfunktionen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnOG.Objektivierung

/-! ## § 6 Abs 1a: Wechsel nach einer Aufnahme ohne Verfahren -/

/-- § 6 Abs 1a Z 2: Sind sieben Jahre Verwendung ab `beginn` am `tag` erreicht? Der Tag vor dem Jahrestag ist `offen`. -/
def siebenJahre (beginn tag : Datum) : Wertung :=
  let jahrestag := Datum.plusJahre beginn 7
  if Datum.le jahrestag tag then ja else if Datum.le (Datum.vortag jahrestag) tag then offen else nein

/-- § 6 Abs 1a: Braucht die Person beim Wechsel kein Objektivierungsverfahren? `aufnahme` ist die Ausnahme des § 4 Abs 6, unter der sie
    aufgenommen wurde; `zielAusgenommen`: die neue Planstelle ist selbst nach § 4 Abs 6 von der Ausschreibung ausgenommen (dann
    regelt Abs 1a nichts, `offen`); `pruefung`: Dienstprüfung, Basisausbildung oder gleichwertige Prüfung bestanden; `erfolgreich`:
    die Verwendung war erfolgreich; `fruehereZeiten`: es gibt vor `beginn` weitere, durch eine Unterbrechung getrennte Zeiten im
    Landesdienst. Ohne lit b oder c, ohne Prüfung oder vor sieben Jahren greift die Befreiung nicht (`nein`; mit früheren Zeiten
    `offen`). `offen` bei ausgenommener Zielstelle heißt nur, dass Abs 1a das nicht regelt: Ein Verfahren braucht es nach § 6 Abs 1
    ohnehin nur, wenn ausgeschrieben wird.
    @key 10000149/p6/abs1a -/
def wechselOhneVerfahren (aufnahme : Ausnahme6) (zielAusgenommen pruefung : Bool) (erfolgreich : Wertung) (beginn tag : Datum)
    (fruehereZeiten : Bool) : Option Wertung :=
  if !inFassung tag then none
  else if zielAusgenommen then some offen
  else some (und (ofBool ((aufnahme == .sekretariat || aufnahme == .klubs) && pruefung)) (und erfolgreich
    (if fruehereZeiten && siebenJahre beginn tag != ja then offen else siebenJahre beginn tag)))

/-- Außer nach lit b oder c gibt es die Befreiung beim Wechsel auf eine nicht ausgenommene Planstelle nicht (ab 2022). -/
theorem wechsel_nur_sekretariat_und_klubs (a : Ausnahme6) (h : (a == .sekretariat || a == .klubs) = false) (p : Bool) (e : Wertung)
    (b t : Datum) (ht : inFassung t = true) (f : Bool) : wechselOhneVerfahren a false p e b t f = some nein := by
  simp [wechselOhneVerfahren, ht, h, ofBool, und]

example : wechselOhneVerfahren .klubs false true .ja ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ false = some .ja ∧
    wechselOhneVerfahren .sekretariat false true .ja ⟨2020, 3, 1⟩ ⟨2027, 2, 28⟩ false = some .offen ∧
    wechselOhneVerfahren .sekretariat false true .ja ⟨2020, 3, 1⟩ ⟨2027, 2, 27⟩ false = some .nein ∧
    wechselOhneVerfahren .klubs false false .ja ⟨2015, 3, 1⟩ ⟨2027, 3, 1⟩ false = some .nein ∧
    wechselOhneVerfahren .klubs true true .ja ⟨2015, 3, 1⟩ ⟨2027, 3, 1⟩ false = some .offen ∧
    wechselOhneVerfahren .klubs false true .offen ⟨2015, 3, 1⟩ ⟨2027, 3, 1⟩ false = some .offen ∧
    wechselOhneVerfahren .klubs false true .ja ⟨2015, 3, 1⟩ ⟨2021, 12, 31⟩ false = none := by decide +kernel
example : wechselOhneVerfahren .klubs false true .ja ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ true = some .offen ∧
    wechselOhneVerfahren .klubs false true .ja ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ true = some .ja := by decide +kernel

example : wechselOhneVerfahren .ferialpraktikant false true .ja ⟨2015, 3, 1⟩ ⟨2027, 3, 1⟩ false = some .nein :=
  wechsel_nur_sekretariat_und_klubs _ (by decide) _ _ _ _ (by decide) _

/-! ## § 6 Abs 1b und 1c, § 21 Abs 2: Bewerbung nach Lehre oder Ausbildung -/

/-- Fristende mit Hemmung: `monate` nach `ende`, verlängert um die gehemmten Kalendertage. -/
def fristEndeMitHemmung (ende : Datum) (monate gehemmt : Nat) : Datum := Datum.plusTage (Datum.plusMonate ende monate) gehemmt

/-- § 6 Abs 1b und 1c: Bewirbt sich ein ehemaliger Lehrling um eine Planstelle des Landes außerhalb der KABEG ohne
    Objektivierungsverfahren? (Für die KABEG gilt § 21 Abs 2 mit einem Jahr: `absolventOhneVerfahren`.) `lehreUeberVerfahren`: Aufnahme in das
    Lehrverhältnis durch ein Verfahren; `abschluss`: Lehrabschlussprüfung bestanden; `beginn` und `ende`: erster und letzter Tag der
    Weiterverwendungszeit; `dienst`: Tage des Präsenz-, Ausbildungs- oder Zivildienstes im Lauf der Frist. Vor `beginn` ist die
    Bewerbung weder „während“ noch „binnen sechs Monaten nach Ablauf“ (`nein`). `zielAusgenommen`: die Planstelle ist selbst nach § 4
    Abs 6 ausgenommen (`offen`). Die Hemmung (Abs 1c) steht erst seit 1. 1. 2024 im Gesetz: Endete die Weiterverwendungszeit vorher,
    ist eine Verlängerung nur `offen`, wenn die ungehemmte Frist noch nach dem 31. 12. 2023 lief, sonst gibt es keine.
    @key 10000149/p6/abs1b
    @key 10000149/p6/abs1c -/
def lehrlingOhneVerfahren (lehreUeberVerfahren abschluss zielAusgenommen : Bool) (beginn ende bewerbung : Datum) (dienst : Nat) :
    Option Wertung :=
  if !inFassung bewerbung then none
  else if zielAusgenommen then some offen
  else if !(lehreUeberVerfahren && abschluss) || Datum.lt bewerbung beginn then some nein
  else if Datum.le bewerbung ende then some ja
  else
    let ungehemmt := Fristende.rechtzeitigMitOderOhneVerschiebung (fristEndeMitHemmung ende 6 0) bewerbung
    let gehemmt := Fristende.rechtzeitigMitOderOhneVerschiebung (fristEndeMitHemmung ende 6 dienst) bewerbung
    if Datum.lt ende ⟨2024, 1, 1⟩ then
      if ungehemmt = gehemmt then some ungehemmt
      else if Datum.lt bewerbung ⟨2024, 1, 1⟩ || Datum.lt (fristEndeMitHemmung ende 6 0) ⟨2024, 1, 1⟩ then some ungehemmt
      else some offen
    else some gehemmt

/- Weiterverwendung bis Dienstag, 31. 8. 2027; sechs Monate enden am Dienstag, 29. 2. 2028. -/
example : lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ 0 = some .ja ∧
    lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ 0 = some .nein ∧
    lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 8, 1⟩ 0 = some .ja ∧
    lehrlingOhneVerfahren true false false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 9, 1⟩ 0 = some .nein ∧
    lehrlingOhneVerfahren false true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 9, 1⟩ 0 = some .nein := by decide +kernel
/- Sechs Monate Zivildienst (184 Tage) verschieben das Ende auf den 31. 8. 2028. -/
example : lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 8, 31⟩ 184 = some .ja ∧
    lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 9, 1⟩ 184 = some .nein := by decide +kernel
/- Vor Beginn der Weiterverwendungszeit: nein. Altfälle: 2022 gab es keine Hemmung. -/
example : lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2027, 2, 28⟩ 0 = some .nein ∧
    lehrlingOhneVerfahren true true false ⟨2022, 3, 1⟩ ⟨2022, 8, 31⟩ ⟨2023, 4, 3⟩ 90 = some .nein ∧
    lehrlingOhneVerfahren true true false ⟨2023, 3, 1⟩ ⟨2023, 8, 31⟩ ⟨2024, 4, 2⟩ 90 = some .offen := by decide +kernel

/-- § 21 Abs 2: Bewirbt sich eine Absolventin oder ein Absolvent bei der KABEG ohne Verfahren? Ein Jahr ab `abschluss`, gehemmt wie in
    Abs 1c. `aufgenommenUeberVerfahren`, `erfolgreich`: wie im Satz. `ausschreibung`: Tag der Ausschreibung; vor dem 1. 7. 2025 gilt
    das alte Recht (`none`).
    @key 10000149/p21/abs2 -/
def absolventOhneVerfahren (aufgenommenUeberVerfahren erfolgreich zielAusgenommen : Bool) (ausschreibung abschluss bewerbung : Datum)
    (dienst : Nat) : Option Wertung :=
  if Datum.lt ausschreibung ⟨2025, 7, 1⟩ then none
  else if zielAusgenommen then some offen
  else if !(aufgenommenUeberVerfahren && erfolgreich) || Datum.lt bewerbung abschluss then some nein
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (fristEndeMitHemmung abschluss 12 dienst) bewerbung)

/- Abschluss Freitag, 30. 6. 2028; ein Jahr endet am Samstag, 30. 6. 2029, also offen bis Montag. -/
example : absolventOhneVerfahren true true false ⟨2028, 7, 1⟩ ⟨2028, 6, 30⟩ ⟨2029, 6, 29⟩ 0 = some .ja ∧
    absolventOhneVerfahren true true false ⟨2028, 7, 1⟩ ⟨2028, 6, 30⟩ ⟨2029, 7, 2⟩ 0 = some .offen ∧
    absolventOhneVerfahren true true false ⟨2028, 7, 1⟩ ⟨2028, 6, 30⟩ ⟨2029, 7, 3⟩ 0 = some .nein ∧
    absolventOhneVerfahren true true false ⟨2025, 6, 30⟩ ⟨2025, 6, 1⟩ ⟨2025, 7, 1⟩ 0 = none := by decide +kernel

/-! ## §§ 12 und 13: Leitungsfunktionen -/

/-- Die Funktionen des § 13 Abs 1. lit d und e sind entfallen. -/
inductive Funktion where
  /-- lit a: Landesamtsdirektor oder Stellvertreter. -/
  | landesamtsdirektor
  /-- lit b: Leiter einer Abteilung des Amtes der Landesregierung. -/
  | abteilungsleiter
  /-- lit c: Bezirkshauptmann. -/
  | bezirkshauptmann
  /-- lit f: Leiter einer sonstigen Organisationseinheit mit vorwiegend privatwirtschaftlichen Angelegenheiten des Landes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 12, § 13 Abs 1 und 2: Ist eine Stelle eine Leitungsfunktion dieses Abschnitts? Für die KABEG gilt der Abschnitt nicht.
    `privatwirtschaftlich`: die Einheit besorgt ausschließlich oder überwiegend Angelegenheiten des Landes als Träger von Privatrechten;
    `verordnung`: die Verordnung nach Abs 2 legt sie fest (beide nur bei lit f). `none` vor dem 1. 8. 2017 (vorher gab es lit e).
    @key 10000149/p12
    @key 10000149/p13/abs1
    @key 10000149/p13/abs2 -/
def istLeitungsfunktion (f : Funktion) (kabeg : Bool) (privatwirtschaftlich verordnung : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2017, 8, 1⟩ then none
  else if kabeg then some nein
  else some (match f with
    | .sonstige => und privatwirtschaftlich verordnung
    | _ => ja)

example : istLeitungsfunktion .bezirkshauptmann false .nein .nein ⟨2027, 1, 1⟩ = some .ja ∧
    istLeitungsfunktion .sonstige false .ja .ja ⟨2027, 1, 1⟩ = some .ja ∧
    istLeitungsfunktion .sonstige false .ja .nein ⟨2027, 1, 1⟩ = some .nein ∧
    istLeitungsfunktion .sonstige false .ja .offen ⟨2027, 1, 1⟩ = some .offen ∧
    istLeitungsfunktion .abteilungsleiter true .ja .ja ⟨2027, 1, 1⟩ = some .nein ∧
    istLeitungsfunktion .abteilungsleiter false .ja .ja ⟨2017, 7, 31⟩ = none := by decide

/-! ## § 14: Ausschreibung -/

/-- Wo eine Leitungsfunktion auszuschreiben ist. -/
inductive Ort where
  | kaerntnerLandeszeitung
  /-- Elektronische Verlautbarungs- und Informationsplattform des Bundes. -/
  | evi
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Satz 1 und Abs 2: die Orte, an denen jedenfalls auszuschreiben ist; bei der Weiterbestellung nach § 16 Abs 2a ist nicht
    auszuschreiben (leere Liste). `none` vor dem 1. 1. 2024.
    @key 10000149/p14/abs1/satz1
    @key 10000149/p14/abs2 -/
def ausschreibungsorte (f : Funktion) (weiterbestellung : Bool) (stichtag : Datum) : Option (List Ort) :=
  if Datum.lt stichtag ⟨2024, 1, 1⟩ then none
  else if weiterbestellung then some []
  else some (if f = .landesamtsdirektor then [.kaerntnerLandeszeitung, .evi] else [.kaerntnerLandeszeitung])

/-- § 14 Abs 2: Um die Funktion des Landesamtsdirektors können sich nur rechtskundige Personen bewerben. Rechtskunde ist notwendig, nicht
    hinreichend: ohne sie `nein`, sonst `offen`; für die anderen Funktionen sagt Abs 2 nichts (`offen`).
    @key 10000149/p14/abs2 -/
def bewerbungNurRechtskundig (f : Funktion) (rechtskundig : Bool) : Wertung :=
  if f = .landesamtsdirektor && !rechtskundig then nein else offen

example : ausschreibungsorte .landesamtsdirektor false ⟨2027, 1, 1⟩ = some [.kaerntnerLandeszeitung, .evi] ∧
    ausschreibungsorte .abteilungsleiter false ⟨2027, 1, 1⟩ = some [.kaerntnerLandeszeitung] ∧
    ausschreibungsorte .abteilungsleiter false ⟨2023, 12, 31⟩ = none ∧
    bewerbungNurRechtskundig .landesamtsdirektor false = .nein ∧ bewerbungNurRechtskundig .landesamtsdirektor true = .offen ∧
    bewerbungNurRechtskundig .bezirkshauptmann false = .offen := by decide
example : ausschreibungsorte .abteilungsleiter true ⟨2027, 1, 1⟩ = some [] := by decide

/-- § 14 Abs 1 Satz 2: Ist die Ausschreibung am `tag` noch in der äußersten Frist „jedenfalls aber zwei Monate nach Freiwerden“? Nur für Fälle, in
    denen auszuschreiben ist (nicht bei der Weiterbestellung). Ein Ende am freien Tag ist `offen`. `none` vor dem 1. 1. 2024.
    @key 10000149/p14/abs1/satz2 -/
def ausschreibungLeitungRechtzeitig (freiwerden tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2024, 1, 1⟩ then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate freiwerden 2) tag)

/- Frei ab Montag, 1. 3. 2027: Ende Samstag, 1. 5. (Staatsfeiertag), nächster Werktag Montag, 3. 5. -/
example : ausschreibungLeitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = some .ja ∧
    ausschreibungLeitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = some .offen ∧
    ausschreibungLeitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = some .nein ∧
    ausschreibungLeitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2026, 9, 1⟩ = some .ja := by decide +kernel

/-- § 14 Abs 5: Ist die gesetzte Bewerbungsfrist lang genug (mindestens vier Wochen)? `none` vor dem 1. 1. 2024.
    @key 10000149/p14/abs5 -/
def bewerbungsfristLeitungMindestens (ausschreibung fristende : Datum) : Option Bool :=
  if Datum.lt ausschreibung ⟨2024, 1, 1⟩ then none else some (Datum.le (Datum.plusTage ausschreibung 28) fristende)

example : bewerbungsfristLeitungMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some true ∧
    bewerbungsfristLeitungMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = some false ∧
    bewerbungsfristLeitungMindestens ⟨2023, 3, 1⟩ ⟨2023, 4, 1⟩ = none := by decide +kernel

/- Die vier Wochen der Leitungsfunktion sind strenger als die zwei Wochen der Aufnahme (§ 5 Abs 2). -/
example : bewerbungsfristMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧
    bewerbungsfristLeitungMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some false := by decide +kernel

/-! ## § 15: Objektivierungsverfahren -/

/-- Die Verfahrensschritte des § 15 Abs 1a. -/
inductive Schritt where
  | bewerbungsunterlagen
  | schriftlicheArbeit
  | persoenlichkeitstest
  | hearing
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Darf betraut werden? Nur nach einem durchgeführten Objektivierungsverfahren (`durchgefuehrt`), außer bei der
    Weiterbestellung nach § 16 Abs 2a. `true` sagt nur, dass diese Voraussetzung nicht entgegensteht.
    @key 10000149/p15/abs1 -/
def verfahrenErfuellt (weiterbestellung durchgefuehrt : Bool) : Bool := weiterbestellung || durchgefuehrt

/-- § 15 Abs 1a: die Schritte eines Verfahrens, das am `eingeleitet` beginnt. Am 1. 1. 2026 anhängige Verfahren laufen nach altem
    Recht (`none`).
    @key 10000149/p15/abs1a -/
def verfahrensschritte (eingeleitet : Datum) : Option (List Schritt) :=
  if Datum.lt eingeleitet ⟨2026, 1, 1⟩ then none
  else some [.bewerbungsunterlagen, .schriftlicheArbeit, .persoenlichkeitstest, .hearing]

/-- § 15 Abs 2 und 7: Ist die Gutachterbestellung nach den Zahlen richtig: mindestens zwei, davon mindestens einer fachlich geeignet?
    Geeignetheit im Übrigen ist nicht geprüft. Unmögliche Zahlen (mehr fachlich Geeignete als Gutachter): `none`.
    @key 10000149/p15/abs2
    @key 10000149/p15/abs7 -/
def gutachterMindestErfuellt (gutachter fachlich : Nat) : Option Bool :=
  if gutachter < fachlich then none else some (2 ≤ gutachter && 1 ≤ fachlich)

/-- § 15 Abs 5 Satz 2: Wahrt das Hearing die Chancengleichheit, wenn die Fragen und Zusatzfragen für jeden Bewerber dieselben sind
    (`gleicheFragen`)? Sind sie es nicht, nein. Sind sie es, `offen`: Der Satz verlangt auch die gleiche Art der Fragestellung.
    @key 10000149/p15/abs5 -/
def hearingChancengleichheit (gleicheFragen : Wertung) : Wertung := if gleicheFragen = nein then nein else offen

example : verfahrenErfuellt false false = false ∧ verfahrenErfuellt false true = true ∧ verfahrenErfuellt true false = true := by decide
example : (verfahrensschritte ⟨2026, 1, 1⟩).map List.length = some 4 ∧ verfahrensschritte ⟨2025, 12, 31⟩ = none := by decide
example : gutachterMindestErfuellt 2 1 = some true ∧ gutachterMindestErfuellt 1 1 = some false ∧
    gutachterMindestErfuellt 2 0 = some false ∧ gutachterMindestErfuellt 1 2 = none := by decide
example : hearingChancengleichheit .nein = .nein ∧ hearingChancengleichheit .ja = .offen ∧ hearingChancengleichheit .offen = .offen := by
  decide

/-! ## § 16 Abs 2: Empfehlung -/

/-- § 16 Abs 2 Satz 1: Gilt die Reihung als Empfehlung für diesen Bewerber? `gutachter` bestellte Gutachter, davon reihen `erste`
    ihn an erster Stelle. Die Mehrheit ist mehr als die Hälfte der Bestellten. Unmögliche Zahlen: `none`; vor dem 1. 1. 2022: `none`.
    @key 10000149/p16/abs2/satz1 -/
def empfehlungLeitung (gutachter erste : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 1⟩ || gutachter < erste || gutachter < 2 then none
  else some (gutachter < 2 * erste)

/-- Bei zwei Gutachtern braucht die Empfehlung beide. -/
theorem zwei_gutachter_beide (e : Nat) (he : e ≤ 2) (t : Datum) (ht : Datum.lt t ⟨2022, 1, 1⟩ = false) :
    empfehlungLeitung 2 e t = some (decide (e = 2)) := by
  have h : ¬ 2 < e := by omega
  have : (2 < 2 * e) ↔ e = 2 := by omega
  simp [empfehlungLeitung, ht, h, this]

example : empfehlungLeitung 2 1 ⟨2027, 1, 1⟩ = some false := by
  rw [zwei_gutachter_beide 1 (by decide) _ (by decide)]; decide
example : empfehlungLeitung 3 2 ⟨2027, 1, 1⟩ = some true ∧ empfehlungLeitung 4 2 ⟨2027, 1, 1⟩ = some false ∧
    empfehlungLeitung 1 1 ⟨2027, 1, 1⟩ = none ∧ empfehlungLeitung 2 3 ⟨2027, 1, 1⟩ = none ∧
    empfehlungLeitung 2 2 ⟨2021, 12, 31⟩ = none := by decide

/-- § 16 Abs 2 Satz 2: Muss die Landesregierung ihre Entscheidung samt Begründung dem Landtag mitteilen? Nur, wenn es eine Empfehlung
    gibt und sie jemand anderen betraut.
    @key 10000149/p16/abs2/satz2 -/
def landtagInformieren (empfehlung betrautEmpfohlenen : Bool) : Bool := empfehlung && !betrautEmpfohlenen

example : landtagInformieren true false = true ∧ landtagInformieren true true = false ∧ landtagInformieren false false = false := by
  decide

/-! ## § 16 Abs 2a bis 2c: Befristung, Stellungnahmen, Mitteilung -/

/-- § 16 Abs 2a: Dauer der `n`-ten Betrauung im Anschluss: die erste und die zweite fünf Jahre, die dritte unbefristet (`some none`).
    `n = 0`: `none`.
    @key 10000149/p16/abs2a -/
def befristungJahre : Nat → Option (Option Nat)
  | 0 => none
  | 1 => some (some 5)
  | 2 => some (some 5)
  | _ => some none

theorem ab_der_dritten_unbefristet (n : Nat) (h : 3 ≤ n) : befristungJahre n = some none := by
  match n, h with
  | m + 3, _ => rfl

example : befristungJahre 3 = some none := ab_der_dritten_unbefristet 3 (by decide)
example : befristungJahre 1 = some (some 5) ∧ befristungJahre 2 = some (some 5) ∧ befristungJahre 0 = none := by decide

/-- Rückwärtsfrist ‚spätestens `monate` Monate vor Ablauf‘: Ist eine Handlung am `tag` rechtzeitig, wenn die Befristung am Ende des
    `ablauf` (letzter Tag) endet? Rechnerisch ist der letzte Tag der `monate` Monate davor. Ob er an einem freien Tag auf den Werktag
    davor rückt, sagt der Text nicht: bis zum Werktag davor `ja`, nach dem rechnerischen Tag `nein`, dazwischen `offen`. Endet die
    Befristung am Monatsende, sind die späteren Tage des Zielmonats ebenfalls `offen`. Für Befristungen bis 2000 `offen`. -/
def mitteilungsfristGewahrt (monate : Nat) (ablauf tag : Datum) : Wertung :=
  if ablauf.jahr ≤ 2000 then offen
  else
    let spaetestens := DatumZurueck.monateZurueck ablauf monate
    if Datum.lt spaetestens tag then
      if ablauf.tag = Datum.tageImMonat ablauf.jahr ablauf.monat && tag.jahr = spaetestens.jahr && tag.monat = spaetestens.monat
      then offen else nein
    else if Datum.le tag (Datum.ofTag (Fristende.vorangehenderTagAvg (Fristende.argKalender .offen) spaetestens.toTag)) then ja
    else offen

/-- § 16 Abs 2b Satz 1: Gelegenheit zur Stellungnahme spätestens sechs Monate vor Ablauf. `nein` heißt nur „zu spät“, nicht
    „unwirksam“. `none` vor dem 1. 1. 2022 oder ab der dritten Betrauung (unbefristet).
    @key 10000149/p16/abs2b/satz1 -/
def stellungnahmeGelegenheitRechtzeitig (betrauung : Nat) (ablauf tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2022, 1, 1⟩ || befristungJahre betrauung != some (some 5) then none
  else some (mitteilungsfristGewahrt 6 ablauf tag)

/- Befristung bis Dienstag, 30. 6. 2027 (Monatsende): Mittwoch, 30. 12. 2026 liegt sicher sechs Monate davor, der 31. 12. ist
der Zweifel am Monatsende, der 4. 1. 2027 ist zu spät. -/
example : stellungnahmeGelegenheitRechtzeitig 1 ⟨2027, 6, 30⟩ ⟨2026, 12, 30⟩ = some .ja ∧
    stellungnahmeGelegenheitRechtzeitig 1 ⟨2027, 6, 30⟩ ⟨2026, 12, 31⟩ = some .offen ∧
    stellungnahmeGelegenheitRechtzeitig 2 ⟨2027, 6, 30⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    stellungnahmeGelegenheitRechtzeitig 3 ⟨2027, 6, 30⟩ ⟨2026, 12, 1⟩ = none ∧
    stellungnahmeGelegenheitRechtzeitig 1 ⟨2027, 6, 30⟩ ⟨2021, 12, 1⟩ = none := by decide +kernel

/-- § 16 Abs 2b Schlussteil: Frist von drei Wochen zur Stellungnahme (Organe) und zur Äußerung des Inhabers, ab `gelegenheit`.
    @key 10000149/p16/abs2b/s1 -/
def stellungnahmeFristGewahrt (gelegenheit eingang : Datum) : Option Wertung :=
  if Datum.lt gelegenheit ⟨2022, 1, 1⟩ then none else some (fristGewahrt gelegenheit eingang 21)

example : stellungnahmeFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    stellungnahmeFristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel

/-- Die Organe, die nach § 16 Abs 2b Stellung nehmen dürfen, und die nach § 17 Abs 2 eine Überprüfung anregen dürfen. -/
inductive Organ where
  | landeshauptmann
  | zentralpersonalvertretung
  /-- Das nach der Referatseinteilung zuständige Mitglied der Landesregierung. -/
  | zustaendigesRegierungsmitglied
  /-- Der Landesamtsdirektor, bei Verhinderung sein Stellvertreter. -/
  | landesamtsdirektor
  | dienstvorgesetzter
  deriving DecidableEq, Repr

/-- § 16 Abs 2b lit a bis d.
    @key 10000149/p16/abs2b/lita
    @key 10000149/p16/abs2b/litb
    @key 10000149/p16/abs2b/litc
    @key 10000149/p16/abs2b/litd -/
def stellungnahmeOrgane : Funktion → List Organ
  | .landesamtsdirektor => [.landeshauptmann, .zentralpersonalvertretung]
  | .abteilungsleiter => [.landeshauptmann, .zustaendigesRegierungsmitglied, .landesamtsdirektor, .zentralpersonalvertretung]
  | .bezirkshauptmann => [.landeshauptmann, .landesamtsdirektor, .zentralpersonalvertretung]
  | .sonstige => [.landesamtsdirektor, .dienstvorgesetzter, .zentralpersonalvertretung]

/-- § 17 Abs 2 lit a bis d: die Organe, die eine Überprüfung anregen dürfen.
    @key 10000149/p17/abs2/lita
    @key 10000149/p17/abs2/litb
    @key 10000149/p17/abs2/litc
    @key 10000149/p17/abs2/litd -/
def anregungsOrgane : Funktion → List Organ
  | .landesamtsdirektor => [.landeshauptmann, .zentralpersonalvertretung]
  | .abteilungsleiter => [.zustaendigesRegierungsmitglied, .landesamtsdirektor, .zentralpersonalvertretung]
  | .bezirkshauptmann => [.landeshauptmann, .landesamtsdirektor, .zentralpersonalvertretung]
  | .sonstige => [.landesamtsdirektor, .dienstvorgesetzter, .zentralpersonalvertretung]

/-- Wer anregen darf, darf auch Stellung nehmen. -/
theorem anregung_auch_stellungnahme (f : Funktion) : ∀ o ∈ anregungsOrgane f, o ∈ stellungnahmeOrgane f := by
  cases f <;> decide

/-- Der Unterschied ist genau der Landeshauptmann bei Abteilungsleitungen. -/
theorem lh_nur_stellungnahme (f : Funktion) (o : Organ) (h : o ∈ stellungnahmeOrgane f) (hn : o ∉ anregungsOrgane f) :
    f = .abteilungsleiter ∧ o = .landeshauptmann := by
  revert h hn
  cases f <;> cases o <;> decide

example : Organ.landeshauptmann ∈ stellungnahmeOrgane .abteilungsleiter ∧ Organ.landeshauptmann ∉ anregungsOrgane .abteilungsleiter :=
  by decide
example : Organ.landesamtsdirektor ∈ stellungnahmeOrgane .bezirkshauptmann :=
  anregung_auch_stellungnahme .bezirkshauptmann _ (by decide)

/-- Das Ergebnis am Ende einer befristeten Betrauung. -/
inductive NachAblauf where
  /-- Die Betrauung endet mit dem Ablauf der Befristung. -/
  | endet
  /-- Eine Weiterbestellung ist möglich; sie muss die Landesregierung aussprechen. -/
  | weiterbestellungMoeglich
  /-- Eine Weiterbestellung ist ausgeschlossen, solange die schriftliche Zustimmung fehlt. -/
  | zustimmungFehlt
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 2c und Abs 3 Satz 4: Was geschieht am Ende der `n`-ten (befristeten) Betrauung? `mitteilung`: Tag der schriftlichen Mitteilung
    der Absicht (`none`: keine; eine nicht nachweisliche zählt als keine); `zustimmung`: schriftliche Zustimmung des Inhabers liegt vor. `none`: vor dem 1. 1. 2022 oder
    unbefristet. Die Mitteilung allein bestellt nicht.
    @key 10000149/p16/abs2c
    @key 10000149/p16/abs3/satz4 -/
def betrauungNachAblauf (n : Nat) (ablauf : Datum) (mitteilung : Option Datum) (zustimmung : Bool) : Option NachAblauf :=
  if Datum.lt ablauf ⟨2022, 1, 1⟩ || befristungJahre n != some (some 5) then none
  else some (match mitteilung with
    | none => .endet
    | some t => match mitteilungsfristGewahrt 3 ablauf t with
      | .nein => .endet
      | .offen => .offen
      | .ja => if zustimmung then .weiterbestellungMoeglich else .zustimmungFehlt)

/-- Ohne Mitteilung endet die erste und die zweite Betrauung mit Ablauf, auch wenn der Inhaber zugestimmt hat. -/
theorem ohne_mitteilung_endet (n : Nat) (hn : befristungJahre n = some (some 5)) (ablauf : Datum)
    (h : Datum.lt ablauf ⟨2022, 1, 1⟩ = false) (z : Bool) : betrauungNachAblauf n ablauf none z = some .endet := by
  simp [betrauungNachAblauf, h, hn]

/-- Eine rechtzeitige Mitteilung ohne Zustimmung führt nie zur Weiterbestellung. -/
theorem mitteilung_allein_genuegt_nicht (n : Nat) (ablauf t : Datum) :
    betrauungNachAblauf n ablauf (some t) false ≠ some .weiterbestellungMoeglich := by
  unfold betrauungNachAblauf
  split
  · exact fun h => nomatch h
  · cases hm : mitteilungsfristGewahrt 3 ablauf t <;> simp [hm]

example : betrauungNachAblauf 2 ⟨2027, 3, 31⟩ none true = some .endet :=
  ohne_mitteilung_endet 2 (by decide) _ (by decide) _
/- Ablauf Mittwoch, 31. 3. 2027 (Monatsende): Mitteilung am Donnerstag, 31. 12. 2026, sicher drei Monate davor; am 5. 1. 2027 zu spät.
Ablauf Montag, 14. 6. 2027: am 15. 3. zu spät, am 12. 3. rechtzeitig. -/
example : betrauungNachAblauf 1 ⟨2027, 3, 31⟩ (some ⟨2026, 12, 30⟩) true = some .weiterbestellungMoeglich ∧
    betrauungNachAblauf 1 ⟨2027, 3, 31⟩ (some ⟨2027, 1, 5⟩) true = some .endet ∧
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 12⟩) false = some .zustimmungFehlt ∧
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 15⟩) true = some .endet ∧
    betrauungNachAblauf 3 ⟨2027, 6, 14⟩ none true = none ∧
    betrauungNachAblauf 1 ⟨2021, 6, 14⟩ none true = none := by decide +kernel
/- Ablauf Sonntag, 14. 3. 2027: drei Monate davor liegt der 14. 12. 2026 (Montag). -/
example : mitteilungsfristGewahrt 3 ⟨2027, 3, 14⟩ ⟨2026, 12, 14⟩ = .ja ∧ mitteilungsfristGewahrt 3 ⟨2027, 3, 14⟩ ⟨2026, 12, 15⟩ = .nein := by
  decide +kernel
/- Ablauf Samstag, 13. 3. 2027: der letzte Tag ist Sonntag, 13. 12. 2026; an ihm selbst offen, am Freitag, 11. 12. sicher. -/
example : mitteilungsfristGewahrt 3 ⟨2027, 3, 13⟩ ⟨2026, 12, 13⟩ = .offen ∧ mitteilungsfristGewahrt 3 ⟨2027, 3, 13⟩ ⟨2026, 12, 11⟩ = .ja :=
  by decide +kernel

/-! ## § 16 Abs 3 und 4: kein Anspruch, Dienstverhältnis -/

/-- § 16 Abs 4: Wird bei der Betrauung ein Dienstverhältnis begründet? Besteht schon eines, nicht; sonst ein privatrechtliches,
    befristet für die Dauer der Betrauung. `none` vor dem 1. 1. 2022 (vorher bei lit a und b öffentlich-rechtlich).
    @key 10000149/p16/abs4/satz1
    @nicht-modelliert 10000149/p16/abs4/satz2: der 2. Abschnitt gilt für dieses Dienstverhältnis nicht. -/
def neuesDienstverhaeltnis (besteht : Bool) (betrauung : Datum) : Option Bool :=
  if Datum.lt betrauung ⟨2022, 1, 1⟩ then none else some (!besteht)

example : neuesDienstverhaeltnis false ⟨2027, 1, 1⟩ = some true ∧ neuesDienstverhaeltnis true ⟨2027, 1, 1⟩ = some false ∧
    neuesDienstverhaeltnis false ⟨2021, 12, 31⟩ = none := by decide

/-! ## §§ 17 bis 20: Überprüfung -/

/-- § 17 Abs 2 Satz 1: Darf die Landesregierung überprüfen? Sie darf es auf Grund besonderer, im Einzelnen dargelegter Gründe, die die
    Annahme rechtfertigen, dass die Verwendung nicht mehr erfolgreich ist (`gruende`); ohne sie nicht. `none` vor dem 1. 12. 2018.
    @key 10000149/p17/abs2/satz1 -/
def ueberpruefungZulaessig (gruende : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 12, 1⟩ then none else some gruende

/-- § 17 Abs 2 Satz 2: Darf das Organ eine Überprüfung anregen? Nur ein Organ aus der Liste, und mit denselben Gründen.
    `lhReferent`: die Abteilung gehört nach der Referatseinteilung zum Referat des Landeshauptmannes (dann ist er bei lit b das
    zuständige Regierungsmitglied). Eine Anregung verpflichtet die Landesregierung nicht.
    @key 10000149/p17/abs2/satz2 -/
def anregungZulaessig (f : Funktion) (o : Organ) (lhReferent : Bool) (gruende : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 12, 1⟩ then none
  else some (und (ofBool (decide (o ∈ anregungsOrgane f) || (f == .abteilungsleiter && o == .landeshauptmann && lhReferent))) gruende)

example : ueberpruefungZulaessig .ja ⟨2027, 1, 1⟩ = some .ja ∧ ueberpruefungZulaessig .nein ⟨2027, 1, 1⟩ = some .nein ∧
    ueberpruefungZulaessig .ja ⟨2018, 11, 30⟩ = none ∧
    anregungZulaessig .abteilungsleiter .landeshauptmann false .ja ⟨2027, 1, 1⟩ = some .nein ∧
    anregungZulaessig .abteilungsleiter .landesamtsdirektor false .ja ⟨2027, 1, 1⟩ = some .ja ∧
    anregungZulaessig .abteilungsleiter .landesamtsdirektor false .nein ⟨2027, 1, 1⟩ = some .nein ∧
    anregungZulaessig .abteilungsleiter .landesamtsdirektor false .ja ⟨2018, 11, 30⟩ = none := by decide
example : anregungZulaessig .abteilungsleiter .landeshauptmann true .ja ⟨2027, 1, 1⟩ = some .ja := by decide

/-- § 18 Abs 1, 2 und 4: Ist die Gutachterbestellung der Überprüfung nach den Mindestzahlen richtig? Mindestens zwei Gutachter; bei lit b
    bis f ist der Landesamtsdirektor (oder sein Stellvertreter) Gutachter. Die Bestellung eines Gutachters aus einem Personalberatungsbüro
    auf die Funktionsperiode verlangt Abs 2 Satz 2 ebenfalls (`beratung`).
    @key 10000149/p18/abs1
    @key 10000149/p18/abs2 -/
def ueberpruefungsGutachterErfuellt (f : Funktion) (gutachter : Nat) (ladDabei beratung : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2010, 3, 17⟩ then none
  else some (2 ≤ gutachter && (f == .landesamtsdirektor || ladDabei) && beratung)

/-- § 18 Abs 4: Beim Landesamtsdirektor ist dem Landeshauptmann Gelegenheit zur Stellungnahme zu geben.
    @key 10000149/p18/abs4 -/
def lhGelegenheitNoetig (f : Funktion) : Bool := f == .landesamtsdirektor

example : ueberpruefungsGutachterErfuellt .abteilungsleiter 2 true true ⟨2027, 1, 1⟩ = some true ∧
    ueberpruefungsGutachterErfuellt .abteilungsleiter 2 false true ⟨2027, 1, 1⟩ = some false ∧
    ueberpruefungsGutachterErfuellt .landesamtsdirektor 2 false true ⟨2027, 1, 1⟩ = some true ∧
    ueberpruefungsGutachterErfuellt .landesamtsdirektor 1 false true ⟨2027, 1, 1⟩ = some false ∧
    ueberpruefungsGutachterErfuellt .landesamtsdirektor 2 false false ⟨2027, 1, 1⟩ = some false ∧
    ueberpruefungsGutachterErfuellt .landesamtsdirektor 2 false true ⟨2010, 3, 16⟩ = none ∧
    lhGelegenheitNoetig .landesamtsdirektor = true ∧ lhGelegenheitNoetig .abteilungsleiter = false := by decide

/-- Die Rechtsfolge der Überprüfung. -/
inductive Folge where
  /-- Bescheid, mit dem die erfolgreiche Verwendung festgestellt wird (Abs 1). -/
  | feststellungErfolgreich
  /-- Bescheid über die Abberufung aus der Leitungsfunktion (Abs 2). -/
  | abberufung
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 2: Folge nach dem Ergebnis anhand der Kriterien des § 19. `none` vor dem 15. 6. 2019.
    @key 10000149/p20/abs1
    @key 10000149/p20/abs2 -/
def ueberpruefungsFolge (erfolgreich : Wertung) (stichtag : Datum) : Option Folge :=
  if Datum.lt stichtag ⟨2019, 6, 15⟩ then none
  else some (match erfolgreich with
    | .ja => .feststellungErfolgreich
    | .nein => .abberufung
    | .offen => .offen)

example : ueberpruefungsFolge .nein ⟨2027, 1, 1⟩ = some .abberufung ∧ ueberpruefungsFolge .ja ⟨2027, 1, 1⟩ = some .feststellungErfolgreich ∧
    ueberpruefungsFolge .offen ⟨2027, 1, 1⟩ = some .offen ∧ ueberpruefungsFolge .nein ⟨2019, 6, 14⟩ = none := by decide

/-! ## Rechtsprechung -/

/-- VwGH 13. 11. 2009, AW 2009/12/0013: Erfahrung, die jemand nach der Betrauung durch die Ausübung der Funktion erworben hat, bleibt
    bei der Überprüfung der Betrauung und in einem fortgesetzten Verfahren außer Betracht. Sonst sagt der Rechtssatz nichts (`offen`). -/
def erfahrungBeruecksichtigbar (durchAusuebungDerFunktion : Bool) : Wertung := if durchAusuebungDerFunktion then nein else offen

/-- **Rechtsprechungssatz** (ECLI:AT:VWGH:2009:AW2009120013.A02): Erfahrung aus der zwischenzeitigen Ausübung der Funktion bleibt
    außer Betracht (entfaltet die Definition). -/
theorem amtsantritt_erfahrung_zaehlt_nicht : erfahrungBeruecksichtigbar true = nein ∧ erfahrungBeruecksichtigbar false = offen := by
  decide

/-! ## § 23: Gesundheitsberufe bei der KABEG -/

/-- § 23 Abs 3: Gelten die Ausnahmen des § 4 Abs 6 für Gesundheitsberufe? Nur lit a, e, f, h und i.
    @key 10000149/p23/abs3 -/
def kabegAusnahmeGilt : Ausnahme6 → Bool
  | .ferialpraktikant | .ams | .behinderteneinstellung | .pflegeassistenz | .naturkatastrophe => true
  | _ => false

theorem sekretariat_gilt_nicht (a : Ausnahme6) (h : a = .sekretariat ∨ a = .klubs ∨ a = .kraftwagenlenker ∨ a = .pressedienst) :
    kabegAusnahmeGilt a = false := by
  rcases h with rfl | rfl | rfl | rfl <;> rfl

example : kabegAusnahmeGilt .klubs = false := sekretariat_gilt_nicht _ (.inr (.inl rfl))
example : kabegAusnahmeGilt .ams = true ∧ kabegAusnahmeGilt .sekretariat = false := by decide

/-- § 23 Abs 4: Muss der Vorstand bei einem Pflege- oder gehobenen Gesundheitsberuf von einem Verfahren absehen? Bei einem dringenden,
    durch die verfügbaren Personen nicht gedeckten Bedarf (Mangelberuf, `bedarf`) ja; sonst gilt Abs 2 (`nein`). `beruf`: die
    Ausbildung liegt im Pflegebereich oder bei den gehobenen medizinisch-therapeutisch-diagnostischen Berufen. `none` vor dem
    1. 1. 2026.
    Nur nach § 23 Abs 4: `nein` schließt eine Befreiung nach § 21 Abs 2 oder § 23 Abs 3 nicht aus.
    @key 10000149/p23/abs4 -/
def mangelberufOhneVerfahren (beruf : Bool) (bedarf : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none else some (und (ofBool beruf) bedarf)

/-- § 23 Abs 5: Darf von der Ausschreibung einer Ausbildungsstelle zum Facharzt abgesehen werden? `ausbildung`: Basisausbildung oder
    Allgemeinmedizin in einer KABEG-Anstalt; `eignung`: ergibt sich aus den Nachweisen; `landesbediensteter`; `dienstende`: letzter Tag
    des früheren Dienstverhältnisses zum Land, für Personen, die nicht Landesbedienstete sind (ohne früheres Dienstverhältnis
    `offen`: der Satz sagt dazu nichts). `none` vor dem 1. 1. 2026.
    Nur nach § 23 Abs 5: `nein` schließt nicht aus, dass eine Ausschreibung nach § 23 Abs 3 (mit § 4 Abs 3 bis 6) unterbleibt.
    @key 10000149/p23/abs5 -/
def facharztStelleOhneAusschreibung (ausbildung : Bool) (eignung : Wertung) (landesbediensteter : Bool) (dienstende : Option Datum)
    (tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2026, 1, 1⟩ then none
  else
    let abstand : Wertung := if landesbediensteter then ja else match dienstende with
      | none => offen
      | some e => if Datum.le tag (Datum.plusJahre e 2) then ja else nein
    some (und (ofBool ausbildung) (und eignung abstand))

/-- § 23 Abs 6: Ist von der Ausschreibung einer Facharztplanstelle abzusehen? Bei einem verordneten Mangel in der Fachrichtung.
    Nur nach § 23 Abs 6: `some false` schließt nicht aus, dass eine Ausschreibung nach § 23 Abs 3 (mit § 4 Abs 3 bis 6) oder
    Abs 5 unterbleibt.
    @key 10000149/p23/abs6 -/
def facharztAusschreibungUnterbleibt (mangelVerordnet : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none else some mangelVerordnet

example : mangelberufOhneVerfahren true .ja ⟨2027, 1, 1⟩ = some .ja ∧ mangelberufOhneVerfahren false .ja ⟨2027, 1, 1⟩ = some .nein ∧
    mangelberufOhneVerfahren true .offen ⟨2027, 1, 1⟩ = some .offen ∧ mangelberufOhneVerfahren true .ja ⟨2025, 12, 31⟩ = none := by decide
example : facharztStelleOhneAusschreibung true .ja false (some ⟨2025, 3, 1⟩) ⟨2027, 3, 1⟩ = some .ja ∧
    facharztStelleOhneAusschreibung true .ja false (some ⟨2025, 3, 1⟩) ⟨2027, 3, 2⟩ = some .nein ∧
    facharztStelleOhneAusschreibung true .ja false none ⟨2027, 3, 2⟩ = some .offen ∧
    facharztStelleOhneAusschreibung true .ja true none ⟨2027, 3, 2⟩ = some .ja ∧
    facharztStelleOhneAusschreibung false .ja true none ⟨2027, 3, 2⟩ = some .nein ∧
    facharztStelleOhneAusschreibung true .offen true none ⟨2027, 3, 2⟩ = some .offen ∧
    facharztStelleOhneAusschreibung true .ja true none ⟨2025, 12, 31⟩ = none := by decide +kernel
example : facharztAusschreibungUnterbleibt true ⟨2027, 1, 1⟩ = some true ∧ facharztAusschreibungUnterbleibt false ⟨2027, 1, 1⟩ = some false ∧
    facharztAusschreibungUnterbleibt true ⟨2025, 1, 1⟩ = none := by decide

end AustrianLawLean.KtnOG.Leitungsfunktionen

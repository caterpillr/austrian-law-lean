import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: Kärntner Kinder- und Jugendhilfe Kräfte-Verordnung (K-KJHKV), Gesetzesnummer 20000589

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026 (Gesetzesnummer 20000589, Quelle: Rechtsinformationssystem
des Bundes, CC BY 4.0). Dokumentnummern der geprüften Fassung: § 2 (`LKT40017807`), § 3 (`LKT40017808`),
§ 4 (`LKT40017809`), § 5 (`LKT40017810`), § 6 (`LKT40017811`), § 7 (`LKT40017812`), § 8 (`LKT40017813`),
§ 12 (`LKT40017817`), § 13 (`LKT40017818`), § 14 (`LKT40017819`), § 16 (`LKT40017821`), § 17 (`LKT40019800`), § 18 (`LKT40017823`).

**Novelle LGBl. Nr. 70/2026** (kundgemacht am 29. Oktober 2026, ohne eigene Inkrafttretensbestimmung): Sie ist in der
Gesamtfassung des RIS am 31. Dezember 2026 noch nicht eingearbeitet und wurde im Kundmachungstext gelesen
([LGBl. Nr. 70/2026](https://www.ris.bka.gv.at/Dokumente/LgblAuth/LGBLA_KA_20261029_70/LGBLA_KA_20261029_70.html)). Die
vier Fristfunktionen rechnen ab 30. Oktober 2026 mit ihr, davor mit der alten Fassung, am 29. Oktober 2026 `offen`.

Die Fristenregeln vom Frühjahr 2020 gelten nicht: Die Fristen dieser Verordnung betreffen Einheiten und Lehrgänge, keine
Verfahren vor Behörden oder Gerichten, und beginnen frühestens am 1. Juli 2023 (§ 18 Abs 1), die Hemmungen von 2020 können sie nicht berühren.

Rechtsprechung: die Titelsuche im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz. Eine Abfrage je Paragraph ist nicht
erfolgt; das ist offen.

Wortlaut (Auszug): § 2 Abs 6 „nicht älter als drei Monate sein“; § 3 Abs 6 „ist zu berücksichtigen“; § 5 Abs 2
„über zumindest zweijährige Berufserfahrung“; § 6 Abs 4 „nur insgesamt im Ausmaß von einem Drittel“.

## Geltungsbeginn

§ 18 Abs 1: die Verordnung gilt seit 1. Juli 2023. § 18 Abs 2: § 4, § 5 Abs 3 und § 16 Abs 6 gelten seit 1. Juli 2024.
Die Funktionen `einfuehrungslehrgang`, `selbsterfahrung`, `leitungslehrgang`, `einfuehrungSonstige` antworten vor dem
1. Juli 2024 `offen`, `strafregisterFaellig` vor dem 1. Juli 2023 `none`. Die übrigen Funktionen rechnen den Wortlaut
ohne Datum und gelten nur für die Fassung in Kraft am 31. Dezember 2026.

## Lesarten (ausdrücklich)

* **Berufserfahrung in § 3 Abs 6:** „ist zu berücksichtigen“ nennt keine Schwelle. Die drei Jahre gehen in die
  Wertung `kenntnisse` ein; das Modell zieht daraus kein `nein` (Lesart).
* **Ende der Fristen (§ 4, § 5 Abs 3, § 16 Abs 6, § 17 Abs 7):** die Frist läuft bis zum Jahrestag (bzw. bis zum genannten
  Tag) einschließlich. Fällt er auf einen Samstag, Sonntag oder Feiertag, ist offen, ob sie bis zum nächsten Werktag
  läuft (Art 5 EuFrÜb gilt, wenn vor Ablauf eine Handlung vorzunehmen ist; ob er auf diese Pflichten anzuwenden ist,
  ist nicht entschieden). Gerechnet mit `Grundlagen.Fristende`.
* **Übergang (§ 17 Abs 6):** die Ausnahme (schon am 1. Juli 2024 eingesetzt oder in den zehn Jahren davor zumindest ein
  Jahr) ist die Eingabe `ausgenommen`. Der alte Abs 7 gilt für alle anderen, die vor dem 1. Juli 2025 eingesetzt wurden
  (Lehrgänge bis 1. Juli 2028, Einführung bis 1. Juli 2027).
* **Zweiter Abs 7:** LGBl. Nr. 70/2026 „fügt“ § 17 einen Abs 7 an, obwohl es schon einen gibt (Lehrgänge bis 1. Juli 2030,
  Einführung bis 1. Juli 2029, für Einsätze vor dem 1. Juli 2027). Lesart: die jüngere Bestimmung geht vor, sie erfasst
  auch alle vor dem 1. Juli 2025 Eingesetzten.
* **Inkrafttreten der Novelle:** Lesart: mit Ablauf des Kundmachungstages (30. Oktober 2026), weil sie nichts anderes
  bestimmt. Am Kundmachungstag selbst `offen`.
* **Selbsterfahrung im Übergang (§ 17 Abs 7):** die Norm nennt die ‚Lehrgänge gemäß § 4‘; ob die Selbsterfahrung nach § 4
  Abs 3 dazugehört, sagt sie nicht. Es wird `offen`, wo die beiden Lesarten (drei Jahre oder fester Termin) verschieden
  antworten.
* **Einheiten:** die Einheiten nach Anrechnung (§ 4 Abs 4) sind die Eingabe, und zwar die innerhalb der Frist besuchten; ein
  nachgeholter Lehrgang nach Fristablauf ist in der Eingabe nicht zu zählen. Das Modell rechnet die Anrechnung nicht.
* **Strafregister in Abständen von vier Jahren (§ 2 Abs 6):** fällig am Jahrestag (Lesart).
* **Drittel (§ 6 Abs 4, § 7 Abs 2, § 8 Abs 2, § 13 Abs 2):** die Grenze wird in ganzen Hundertstel VZÄ gerechnet, ohne Rundung.

Neu durch LGBl. Nr. 70/2026 und nicht gerechnet: § 2 ist neu gefasst (die modellierten Regeln zu Alter 18, drei Monaten
und vier Jahren stehen dort jetzt in Abs 4 und 7, inhaltlich gleich), § 4 Abs 3 nennt andere Personen für die
Selbsterfahrung, neue §§ 4a (Erste Hilfe mit 16 Stunden, Auffrischung spätestens alle vier Jahre) und 4b (Fort- und
Weiterbildung in den ersten drei Jahren und alle zehn Jahre), § 12 Abs 2 und § 16 Abs 4 entfallen.

## Inhalt

Modelliert: § 2 Abs 4 Z 1 (Verurteilung), § 2 Abs 6 (Aktualität der Nachweise, Erneuerung), § 3 Abs 1 bis 7 (allgemeine
Ausbildung, Umfang nach ECTS und Stunden mit Praxisdeckel, Master, andere Weise, zehn Jahre Erfahrung), § 4 Abs 1
und 3 (Einführungslehrgang, Selbsterfahrung), § 5 Abs 2 und 3 (Stellvertretung, Leitungslehrgang), § 6 Abs 4, § 7 Abs 2,
§ 8 Abs 2, § 13 Abs 2 (Drittelgrenze), § 12 Abs 3 (zwei Drittel mit Berufserfahrung), § 14 Abs 1 (zwei Drittel der
Ausbildung), § 16 Abs 6 und 7 (sonstige Kräfte: Einführung und jährlicher Nachweis), § 17 Abs 6 und 7 (Übergang), § 18 (Inkrafttreten).

## Nicht modelliert

* @nicht-modelliert 20000589/p2/abs1: persönliche Eignung als Ziel (Wertung)
* @nicht-modelliert 20000589/p2/abs2: Merkmale der persönlichen Eignung, offene Aufzählung ohne Rechnung
* @nicht-modelliert 20000589/p2/abs3: Vermutung der Eignung und Auswahlverfahren (Wertung, Verfahren)
* @nicht-modelliert 20000589/p2/abs4/satz1: Einleitungssatz; gerechnet ist nur Z 1
* @nicht-modelliert 20000589/p2/abs4/z2: mangelnde gesundheitliche Eignung (Wertung)
* @nicht-modelliert 20000589/p2/abs4/z3: sonstige Gründe (Wertung)
* @nicht-modelliert 20000589/p2/abs4/z4: bestimmte Tatsachen (Wertung)
* @nicht-modelliert 20000589/p2/abs5: Nachweise vor Beginn der Tätigkeit, Aufzählung von Unterlagen; nur Aktualität und Erneuerung (Abs 6) gerechnet
* @nicht-modelliert 20000589/p2/abs6/satz1: Bereithalten der Nachweise (Ordnungsvorschrift)
* @nicht-modelliert 20000589/p2/abs7: Mitteilung von Daten an die Aufsicht
* @nicht-modelliert 20000589/p2/abs8: Verfahren bei neuen Hinweisen
* @nicht-modelliert 20000589/p2/abs9: Nachweise in der Aufsicht
* @nicht-modelliert 20000589/p2/abs10: Hinweise und Meldung
* @nicht-modelliert 20000589/p2/abs11: Information der Fachkraft und Stellungnahme (Verfahren)
* @nicht-modelliert 20000589/p3/abs1/satz2: Ausbildungen außerhalb Österreichs: §§ 15 und 17, nicht gerechnet
* @nicht-modelliert 20000589/p4/abs2: Inhalte des Einführungslehrgangs, Katalog
* @nicht-modelliert 20000589/p4/abs4: Anrechnung von Einheiten; die Eingabe sind die Einheiten nach Anrechnung
* @nicht-modelliert 20000589/p5/abs1: fachliche Leitung: fünf Jahre Erfahrung zu berücksichtigen, Voraussetzungen nach § 15 Abs 2 K-KJHG (Wertung)
* @nicht-modelliert 20000589/p6/abs1: Verweis auf §§ 3 bis 5 (Eingabe Fachkraft)
* @nicht-modelliert 20000589/p6/abs2: weitere Berufsgruppe in Einrichtungen, nur als Gruppe des Drittels gerechnet
* @nicht-modelliert 20000589/p6/abs3: weitere Personen in Einrichtungen, nur als Gruppe des Drittels gerechnet
* @nicht-modelliert 20000589/p7/abs1: Diplom-Sozialbetreuung in ambulant-mobiler Betreuung: Zuordnung, nur als Gruppe des Drittels gerechnet
* @nicht-modelliert 20000589/p8/abs1: Elementar- und Hortpädagogik in Einrichtungen mit Kindern vor Ende der Volksschule; die Einrichtungsart ist nicht modelliert
* @nicht-modelliert 20000589/p12/abs1: Voraussetzungen der Psychotherapie-Dienste (Eingabe)
* @nicht-modelliert 20000589/p12/abs2: Fristen von drei und zehn Jahren mit Ausnahmen aus wichtigen Gründen, nicht gerechnet
* @nicht-modelliert 20000589/p12/abs4: § 3 Abs 6 gilt nicht (Ausnahme, nicht gerechnet)
* @nicht-modelliert 20000589/p13/abs1: Fachkräfte mit besonderen Kenntnissen, Frist vier Jahre, nicht gerechnet
* @nicht-modelliert 20000589/p14/abs1/satz2: Einzelsupervision bei Bedarf
* @nicht-modelliert 20000589/p14/abs2: Psychotherapie in Ausbildung unter Supervision, nicht gerechnet
* @nicht-modelliert 20000589/p14/abs3: Ausnahme von Abs 1 für einige Fachkräfte (im Kopf genannt)
* @nicht-modelliert 20000589/p16/abs1: Zulässigkeit sonstiger Kräfte (Wertung Tätigkeit und Eignung)
* @nicht-modelliert 20000589/p16/abs2: Tätigkeiten ohne Fachausbildung, Katalog
* @nicht-modelliert 20000589/p16/abs3: persönliche Eignung (Wertung)
* @nicht-modelliert 20000589/p16/abs4: Merkmale der Eignung, Katalog
* @nicht-modelliert 20000589/p16/abs5: sinngemäße Geltung von § 2, ärztliches Zeugnis bei Hinweisen, nicht gerechnet
* @nicht-modelliert 20000589/p16/abs6/satz3: Inhalte der Einführung, Katalog
* @nicht-modelliert 20000589/p16/abs6/z1: Inhalte der Einführung, Katalog
* @nicht-modelliert 20000589/p16/abs6/z2: Inhalte der Einführung, Katalog
* @nicht-modelliert 20000589/p16/abs6/z3: Inhalte der Einführung, Katalog
* @nicht-modelliert 20000589/p16/abs6/z4: Inhalte der Einführung, Katalog
* @nicht-modelliert 20000589/p16/abs7/satz2: Einzelsupervision bei Bedarf
* @nicht-modelliert 20000589/p16/abs8: fachliche Anleitung, ohne Zahl oder Frist
* @nicht-modelliert 20000589/p17/abs1: Bestandsschutz für Personen ohne Ausbildung mit Vierjahresfrist, in der Eingabe `istFachkraft`
* @nicht-modelliert 20000589/p17/abs2: Bestandsschutz der Leitung, in der Eingabe `stellvertretung`
* @nicht-modelliert 20000589/p17/abs3: Ausnahmen für Bestandspersonal
* @nicht-modelliert 20000589/p17/abs4: Nachholung von Nachweisen
* @nicht-modelliert 20000589/p17/abs5: ärztliches Zeugnis bei Bestandspersonal

* § 2 Abs 2 bis 4 Z 2 bis 4 und Abs 7 bis 11 (Eignung, Mitteilungen, Aufsicht): Wertungen und Verfahren ohne Frist oder Zahl.
* § 3 Abs 2 Z 1 bis 3 und Abs 4 Liste der Richtungen (als Eingabe `Richtung` gegeben); § 15 (Berufsqualifikationen nach K-BQAG).
* § 4 Abs 2 (Inhalte des Einführungslehrgangs, Aufzählung, Katalog).
* § 6 Abs 2 und 3, § 7 Abs 1, § 8 Abs 1, § 9 (Einrichtungen der ambulant-mobilen Betreuung: zwei Jahre Erfahrung, Reflexion), § 10 (Kinderschutzzentren), § 11 (Schulsozialarbeit), § 12 Abs 1, 2 und 4 (Psychotherapie-Frist: drei und zehn Jahre, Ausnahmen aus wichtigen Gründen), § 13 Abs 1 (vier Jahre für Fachkräfte mit besonderen Kenntnissen).
* § 14 Abs 2 (Psychotherapie in Ausbildung unter Supervision) und Abs 3 (Abs 1 gilt nicht für Fachkräfte nach § 5, § 6 Abs 2,
  § 7 Abs 1, § 8 Abs 1 und in Einrichtungen nach § 9 Abs 1, §§ 11 und 12).
* § 16 Abs 2 (Tätigkeiten ohne Fachausbildung, Aufzählung mit „insbesondere“: Katalog, Beispiele), Abs 4 und 5.
* § 17 Abs 1 bis 5 (Personen, die bei Inkrafttreten als Fachkraft, fachliche Leitung oder Stellvertretung eingesetzt waren; Nachweise, ärztliches Zeugnis): nicht gerechnet, die Eingaben `istFachkraft` und `stellvertretung` müssen sie schon enthalten. § 17 Abs 6 ist die Eingabe `ausgenommen`.
* § 5 Abs 1 (fachliche Leitung: fünf Jahre Erfahrung „zu berücksichtigen“, Voraussetzungen nach § 15 Abs 2 K-KJHG).

Keine Rechtsauskunft. Die Funktionen rechnen nach den Eingaben; wo der Text nichts sagt oder eine Eingabe fehlt,
antworten sie `offen`, nie `nein`.
-/
-- Modultabelle: §§ 2 bis 8, 12 bis 14 und 16 bis 18 K-KJHKV | `elementarHort_keine_fachkraft`, `praxisDeckel_ECTS`, `drittel_weniger_eingehalten`

namespace AustrianLawLean.KrntKJHKV

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 18 Abs 1: die Verordnung gilt am Stichtag (Inkrafttreten 1. Juli 2023).

@key 20000589/p18/abs1 -/
def inKraft2023 (stichtag : Datum) : Bool := Datum.le ⟨2023, 7, 1⟩ stichtag

/-- § 18 Abs 2: § 4, § 5 Abs 3 und § 16 Abs 6 gelten am Stichtag (seit 1. Juli 2024).

@key 20000589/p18/abs2 -/
def inKraft2024 (stichtag : Datum) : Bool := Datum.le ⟨2024, 7, 1⟩ stichtag

/-- Ausbildungsniveau nach § 3 Abs 2 Z 1 bis 4. -/
inductive Niveau where
  | hochschule
  | kollegOderBildungsanstalt
  | schuleSozialbetreuung
  | anerkannt
  deriving DecidableEq, Repr

/-- Ausbildungsrichtung: § 3 Abs 4 Z 1 bis 12; `elementarHort` (Abs 5) und `andere` (nicht in der Liste). -/
inductive Richtung where
  | sozialarbeit
  | sozialpaedagogik
  | diplomFamilienarbeit
  | paedagogik
  | psychologie
  | psychotherapie
  | lebensUndSozialberatung
  | childhoodAndYouth
  | disabilityAndDiversity
  | diplomBehindertenarbeit
  | heilpaedagogik
  | sonderpaedagogik
  | elementarHort
  | andere
  deriving DecidableEq, Repr

/-- § 3 Abs 4 und 5: gehört die Richtung zu den zwölf Ausbildungsrichtungen? Elementar- und Hortpädagogik gehört nicht dazu.

@key 20000589/p3/abs4
@key 20000589/p3/abs5 -/
def istAusbildungsrichtung : Richtung → Bool
  | .elementarHort => false
  | .andere => false
  | _ => true

/-- § 3 Abs 2 Z 4: Praxiszeiten werden höchstens mit 20 ECTS berücksichtigt. -/
def praxisDeckelECTS : Nat := 20

/-- § 3 Abs 2 Z 4: Praxiszeiten werden höchstens mit 500 Stunden berücksichtigt. -/
def praxisDeckelStunden : Nat := 500

/-- § 3 Abs 2 Z 4, ECTS-Weg: Theorieanteil plus höchstens 20 ECTS Praxis (Lesart: der Praxisanteil über 20 zählt nicht).
    `none`, wenn der Praxisanteil größer ist als der Gesamtumfang (unmögliche Eingabe).

@key 20000589/p3/abs2/z4/satz2 -/
def anrechenbareECTS (gesamt praxis : Nat) : Option Nat :=
  if praxis ≤ gesamt then some ((gesamt - praxis) + min praxis praxisDeckelECTS) else none

/-- § 3 Abs 2 Z 4, Stunden-Weg: Theorieanteil plus höchstens 500 Stunden Praxis. -/
def anrechenbareStunden (gesamt praxis : Nat) : Option Nat :=
  if praxis ≤ gesamt then some ((gesamt - praxis) + min praxis praxisDeckelStunden) else none

/-- § 3 Abs 2 Z 4: „im Umfang von zumindest 120 ECTS Punkten … oder 3000 Stunden“. Erreicht einer der beiden Wege die
    Grenze, ist `some true`. Die Umfänge sind eine notwendige Bedingung für Z 4; `none` bei unmöglichen Eingaben.

@key 20000589/p3/abs2/z4/satz1 -/
def umfangErreicht (ects praxisECTS stunden praxisStunden : Nat) : Option Bool :=
  match anrechenbareECTS ects praxisECTS, anrechenbareStunden stunden praxisStunden with
  | some e, some s => some (decide (120 ≤ e) || decide (3000 ≤ s))
  | _, _ => none

/-- § 3 Abs 1 in Verbindung mit Abs 2 bis 5: Fachkraft nach der allgemeinen Ausbildung. Die Richtung muss zu Abs 4
    gehören (Abs 5 schließt Elementar- und Hortpädagogik aus, daher `nein`). Bei Z 4 entscheidet der Umfang
    (`umfang`, siehe `umfangErreicht`); fehlt er, ist es `offen`. Master (Abs 3) gilt nur mit nachgewiesenen
    Kenntnissen der beruflichen Handlungskompetenz (Wertung `masterKenntnisse`). Die Sonderregeln der §§ 8 bis 12 (etwa
    Schulsozialarbeit, Kinderschutz, Elementarpädagogik in § 8 Abs 1) sind nicht gerechnet. Nur österreichische
    Abschlüsse: für ausländische gilt § 3 Abs 1 Satz 2 mit §§ 15 und 17 und ist nicht modelliert.

@key 20000589/p3/abs1/satz1
@key 20000589/p3/abs2/satz1
@key 20000589/p3/abs2/z1
@key 20000589/p3/abs2/z2
@key 20000589/p3/abs2/z3
@key 20000589/p3/abs3 -/
def allgemeineAusbildung (niveau : Niveau) (r : Richtung) (istMaster : Bool)
    (umfang : Option Bool) (masterKenntnisse : Wertung) : Wertung :=
  if istAusbildungsrichtung r = false then .nein
  else
    let ausreichend : Wertung :=
      match niveau with
      | .anerkannt =>
        match umfang with
        | some true => .ja
        | some false => .nein
        | none => .offen
      | _ => .ja
    if istMaster = true then Wertung.und ausreichend masterKenntnisse else ausreichend

/-- § 3 Abs 6: psychosoziale Ausbildung und Kenntnisse auf andere Weise. Die psychosoziale Ausbildung ist notwendig
    (fehlt sie, `nein`); die Kenntnisse sind eine Wertung. Die Berufserfahrung von drei Jahren „ist zu berücksichtigen“,
    sie geht in diese Wertung ein und ist keine Schwelle (Lesart im Kopf).

@key 20000589/p3/abs6 -/
def wegAbs6 (psychosozial : Bool) (kenntnisse : Wertung) : Wertung :=
  if psychosozial = false then .nein else kenntnisse

/-- § 3 Abs 7: Berufserfahrung von mindestens 10 Jahren (120 vollendete Monate) ist hinreichend, daher `ja` ab dieser Dauer.
    Darunter `offen`: der Weg schließt andere Wege nicht aus.

@key 20000589/p3/abs7 -/
def wegAbs7 (monateErfahrung : Nat) : Wertung :=
  if 120 ≤ monateErfahrung then .ja else .offen

/-- Fachkraft nach § 3 insgesamt: einer der drei Wege genügt (Abs 1, Abs 6 oder Abs 7). -/
def istFachkraft (abs1 abs6 abs7 : Wertung) : Wertung :=
  Wertung.oder abs1 (Wertung.oder abs6 abs7)

/-- § 2 Abs 4 Z 1: eine rechtskräftige Verurteilung nach § 11 Abs 3 K-KJHG schließt die persönliche Eignung aus.
    Die Art der Verurteilung ist die Eingabe `verurteilt`. Ohne Verurteilung bleiben Z 2 bis 4 (Wertungen): `offen`.

@key 20000589/p2/abs4/z1 -/
def verurteilungAusschluss (verurteilt : Bool) : Wertung :=
  if verurteilt = true then .nein else .offen

/-- § 2 Abs 6 Satz 2: Nachweise dürfen bei Vorlage „nicht älter als drei Monate sein“. Lesart: am dritten Monatstag nach
    der Ausstellung ist die Vorlage noch rechtzeitig. Eingaben: Ausstellungstag und Vorlagetag.

@key 20000589/p2/abs6/satz2 -/
def nachweisAktuell (ausgestellt vorlage : Datum) : Bool :=
  Datum.le vorlage (Datum.plusMonate ausgestellt 3)

/-- § 2 Abs 6 Satz 3: die Nachweise nach Abs 5 Z 1 und 2 sind „in Abständen von vier Jahren“ neu einzuholen.
    Lesart: am Jahrestag der letzten Einholung fällig. Vor dem Inkrafttreten (§ 18 Abs 1) `none`.

@key 20000589/p2/abs6/satz3 -/
def strafregisterFaellig (letzte stichtag : Datum) : Option Bool :=
  if inKraft2023 stichtag = false then none
  else some (Datum.le (Datum.plusJahre letzte 4) stichtag)

/-- Ergebnis einer Pflicht mit Frist (Einführungslehrgang und Ähnliches). -/
inductive Pflicht where
  | nichtPflichtig
  | erfuellt
  | fristLaeuft
  | versaeumt
  | offen
  deriving DecidableEq, Repr

/-- Ende einer Frist: bis zum rechnerischen Tag `ende` einschließlich läuft sie. Fällt er auf einen Samstag, Sonntag oder
    Feiertag, ist bis zum nächsten Werktag offen, ob sie noch läuft (Lesart im Kopf); danach ist sie versäumt. -/
def fristStand (ende stichtag : Datum) : Pflicht :=
  if Datum.le stichtag ende then .fristLaeuft
  else if stichtag.toTag ≤ Regel.art5.verschiebe argKalender true ende.toTag then .offen
  else .versaeumt

/-- Pflicht mit Frist: `benoetigt` Einheiten (von zumindest 50, seit der Novelle 45 Minuten) bis zum Ende der Frist `ende`
    (§ 4 Abs 1 und 3, § 5 Abs 3, § 16 Abs 6). `einheiten` sind die innerhalb der Frist besuchten Einheiten nach
    Anrechnung (§ 4 Abs 4). Erfüllt ist die Pflicht, sobald die Einheiten reichen. -/
def fristPflicht (pflichtig : Bool) (ende stichtag : Datum) (benoetigt einheiten : Nat) : Pflicht :=
  if pflichtig = false then .nichtPflichtig
  else if benoetigt ≤ einheiten then .erfuellt
  else fristStand ende stichtag

/-- LGBl. Nr. 70/2026 gilt am Stichtag (Lesart: ab dem Tag nach der Kundmachung). -/
def novelle70 (stichtag : Datum) : Bool := Datum.le ⟨2026, 10, 30⟩ stichtag

/-- Der Kundmachungstag der Novelle, an dem das Modell nicht entscheidet. -/
def kundmachungstag70 (stichtag : Datum) : Bool := stichtag == ⟨2026, 10, 29⟩

/-- § 17 Abs 7: nicht nach Abs 6 ausgenommen und vor dem 1. Juli 2025, seit der Novelle vor dem 1. Juli 2027 eingesetzt
    (dann gelten die festen Termine). -/
def uebergangsfall (stichtag beginn : Datum) : Bool :=
  Datum.lt beginn (if novelle70 stichtag then ⟨2027, 7, 1⟩ else ⟨2025, 7, 1⟩)

/-- § 17 Abs 7: Lehrgänge nach § 4 und § 5 Abs 3 bis 1. Juli 2028, seit der Novelle bis 1. Juli 2030. -/
def lehrgangStichtag (stichtag : Datum) : Datum := if novelle70 stichtag then ⟨2030, 7, 1⟩ else ⟨2028, 7, 1⟩

/-- § 17 Abs 7: Einführung sonstiger Kräfte nach § 16 Abs 6 bis 1. Juli 2027, seit der Novelle bis 1. Juli 2029. -/
def einfuehrungStichtag (stichtag : Datum) : Datum := if novelle70 stichtag then ⟨2029, 7, 1⟩ else ⟨2027, 7, 1⟩

/-- Einheiten der Lehrgänge (§ 4 Abs 1, § 5 Abs 3): 100 zu je 50 Minuten, seit der Novelle 96 zu je 45 Minuten. -/
def lehrgangEinheiten (stichtag : Datum) : Nat := if novelle70 stichtag then 96 else 100

/-- § 4 Abs 1: Einführungslehrgang (`lehrgangEinheiten`) innerhalb von drei Jahren, für Fachkräfte ohne Berufserfahrung im
    Bereich der Kinder- und Jugendhilfe (`ohneErfahrung`). `ausgenommen` ist § 17 Abs 6. Wer vor dem 1. Juli 2025
    (seit der Novelle: vor dem 1. Juli 2027) eingesetzt wurde, hat den Lehrgang bis zum `lehrgangStichtag` zu besuchen (§ 17 Abs 7). Vor dem 1. Juli 2024
    (§ 18 Abs 2) und am 29. Oktober 2026 `offen`.

@key 20000589/p4/abs1
@key 20000589/p17/abs6
@key 20000589/p17/abs7 -/
def einfuehrungslehrgang (ohneErfahrung ausgenommen : Bool) (aufnahme stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false ∨ kundmachungstag70 stichtag = true then .offen
  else fristPflicht (ohneErfahrung && !ausgenommen)
    (if uebergangsfall stichtag aufnahme then lehrgangStichtag stichtag else Datum.plusJahre aufnahme 3) stichtag
    (lehrgangEinheiten stichtag) einheiten

/-- § 4 Abs 3: Selbsterfahrung von 50 Einheiten (seit der Novelle zu je 45 statt 50 Minuten) innerhalb von drei Jahren.
    Im Übergang (§ 17 Abs 7) ist offen, ob statt dessen der `lehrgangStichtag`
    gilt: stimmen beide Lesarten nicht überein, `offen`.

@key 20000589/p4/abs3 -/
def selbsterfahrung (ohneErfahrung ausgenommen : Bool) (aufnahme stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false ∨ kundmachungstag70 stichtag = true then .offen
  else
    let drei := fristPflicht (ohneErfahrung && !ausgenommen) (Datum.plusJahre aufnahme 3) stichtag 50 einheiten
    if uebergangsfall stichtag aufnahme = false then drei
    else if drei = fristPflicht (ohneErfahrung && !ausgenommen) (lehrgangStichtag stichtag) stichtag 50 einheiten then drei
    else .offen

/-- § 5 Abs 3: Fachkräfte der fachlichen Leitung (`leitung`) haben innerhalb von drei Jahren ab Betrauung einen
    Leitungslehrgang (`lehrgangEinheiten`) zu besuchen; im Übergang (§ 17 Abs 7, `uebergangsfall`) bis zum
    `lehrgangStichtag`. `ausgenommen` ist § 17 Abs 6. Vor dem 1. Juli 2024 (§ 18 Abs 2) und am 29. Oktober 2026 `offen`.

@key 20000589/p5/abs3 -/
def leitungslehrgang (leitung ausgenommen : Bool) (betrauung stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false ∨ kundmachungstag70 stichtag = true then .offen
  else fristPflicht (leitung && !ausgenommen)
    (if uebergangsfall stichtag betrauung then lehrgangStichtag stichtag else Datum.plusJahre betrauung 3) stichtag
    (lehrgangEinheiten stichtag) einheiten

/-- § 16 Abs 6: sonstige Kräfte ohne Berufserfahrung oder ehrenamtliche Erfahrung, die regelmäßig mit Minderjährigen
    in Kontakt kommen, brauchen innerhalb von zwei Jahren nach Beginn eine Einführung von 16 Einheiten; im Übergang
    (§ 17 Abs 7) bis zum `einfuehrungStichtag`. `ausgenommen` ist § 17 Abs 6. Vor dem 1. Juli 2024 (§ 18 Abs 2) und am
    29. Oktober 2026 `offen`.

@key 20000589/p16/abs6/satz1
@key 20000589/p16/abs6/satz2 -/
def einfuehrungSonstige (ohneErfahrung kontakt ausgenommen : Bool) (beginn stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false ∨ kundmachungstag70 stichtag = true then .offen
  else fristPflicht (ohneErfahrung && kontakt && !ausgenommen)
    (if uebergangsfall stichtag beginn then einfuehrungStichtag stichtag else Datum.plusJahre beginn 2) stichtag 16 einheiten

/-- § 5 Abs 2: die Stellvertretung der fachlichen Leitung muss die Voraussetzungen des § 3 erfüllen (Wertung
    `fachkraft`) und über „zumindest zweijährige Berufserfahrung“ verfügen (24 Monate, notwendig: sonst `nein`).

@key 20000589/p5/abs2 -/
def stellvertretung (fachkraft : Wertung) (monateErfahrung : Nat) : Wertung :=
  Wertung.und fachkraft (if 24 ≤ monateErfahrung then .ja else .nein)

/-- § 6 Abs 4, § 7 Abs 2, § 8 Abs 2 und § 13 Abs 2: Fachkräfte der Gruppe (etwa § 3 Abs 4 Z 8 bis 12, § 6 Abs 2 und 3)
    dürfen „nur insgesamt im Ausmaß von einem Drittel“ der Fachkräfte eingesetzt werden. Beide Zahlen in Hundertstel VZÄ.

@key 20000589/p6/abs4
@key 20000589/p7/abs2
@key 20000589/p8/abs2
@key 20000589/p13/abs2 -/
def drittelEingehalten (gruppe gesamt : Nat) : Bool := 3 * gruppe ≤ gesamt

/-- § 12 Abs 3: „zumindest zwei Drittel der Fachkräfte“ mit psychologischer oder psychotherapeutischer Berufserfahrung
    von zumindest einem Jahr (`erfahren` und `gesamt` als Hundertstel VZÄ).

@key 20000589/p12/abs3 -/
def zweiDrittelErfuellt (erfahren gesamt : Nat) : Bool := 2 * gesamt ≤ 3 * erfahren

/-- § 14 Abs 1: „bereits zwei Drittel der erforderlichen Ausbildung abgeschlossen“. Die Einheit (Monate oder ECTS)
    wählt die Eingabe; beide Zahlen in derselben Einheit. Das ist nur die erste Bedingung: Abs 1 verlangt außerdem die
    engmaschige Anleitung und den Nachweis des Reflexionsgesprächs, und nach Abs 3 gilt er für einige Fachkräfte nicht.

@key 20000589/p14/abs1/satz1 -/
def zweiDrittelAusbildung (abgeschlossen erforderlich : Nat) : Bool := 2 * erforderlich ≤ 3 * abgeschlossen

/-- § 16 Abs 7: bei regelmäßigem Kontakt mit Minderjährigen vier Einheiten im Jahr; das ist notwendig (sonst `false`).
    Ohne regelmäßigen Kontakt entfällt die Pflicht (`true`).

@key 20000589/p16/abs7/satz1 -/
def jahresNachweisOk (kontakt : Bool) (einheitenJahr : Nat) : Bool :=
  if kontakt = false then true else decide (4 ≤ einheitenJahr)

/-! ## Beispiele und Sätze -/

example : allgemeineAusbildung .hochschule .paedagogik false none .offen = .ja := by decide
example : allgemeineAusbildung .hochschule .elementarHort false none .offen = .nein := by decide
example : allgemeineAusbildung .anerkannt .sozialarbeit false none .offen = .offen := by decide
example : allgemeineAusbildung .anerkannt .sozialarbeit true (some true) .offen = .offen := by decide
example : allgemeineAusbildung .anerkannt .sozialarbeit true (some true) .nein = .nein := by decide

-- Bis zu 20 ECTS Praxis zählen: 120 ECTS mit 20 Praxis erreichen die Grenze genau.
example : umfangErreicht 120 20 0 0 = some true := by decide

-- Über 20 ECTS Praxis zählt der Rest nicht: 120 ECTS mit 30 Praxis ergeben 110 anrechenbare ECTS, die
-- 3000 Stunden sind nicht angegeben, also `some false`.
example : umfangErreicht 120 30 0 0 = some false := by decide

example : umfangErreicht 120 130 0 0 = none := by decide

-- Stunden-Weg: 3000 Stunden mit 500 Praxisstunden genau erreicht.
example : umfangErreicht 0 0 3000 500 = some true := by decide

theorem praxisDeckel_ECTS (g p : Nat) (hp : p ≤ g) (h : 20 ≤ p) :
    anrechenbareECTS g p = some (g - (p - 20)) := by
  unfold anrechenbareECTS praxisDeckelECTS
  simp only [hp, ↓reduceIte, Nat.min_eq_right h]
  congr 1
  omega

theorem elementarHort_keine_fachkraft (n : Niveau) (m : Bool) (u : Option Bool) (k : Wertung) :
    allgemeineAusbildung n .elementarHort m u k = .nein := by
  simp [allgemeineAusbildung, istAusbildungsrichtung]

example : wegAbs7 119 = .offen := by decide
example : wegAbs7 120 = .ja := by decide

example : wegAbs6 false .ja = .nein := by decide
example : wegAbs6 true .offen = .offen := by decide

example : istFachkraft .nein .nein .offen = .offen := by decide
example : istFachkraft .nein .nein .nein = .nein := by decide

example : verurteilungAusschluss true = .nein := by decide
example : verurteilungAusschluss false = .offen := by decide

example : stellvertretung .ja 23 = .nein := by decide
example : stellvertretung .ja 24 = .ja := by decide
example : stellvertretung .offen 24 = .offen := by decide

-- Drittelgrenze: 33 von 100 Hundertsteln VZÄ halten die Grenze, 34 nicht.
example : drittelEingehalten 33 100 = true := by decide
example : drittelEingehalten 34 100 = false := by decide

theorem drittel_weniger_eingehalten (g gesamt g' : Nat) (h : g' ≤ g)
    (hg : drittelEingehalten g gesamt = true) : drittelEingehalten g' gesamt = true := by
  simp only [drittelEingehalten, decide_eq_true_eq] at hg ⊢
  omega

example : zweiDrittelErfuellt 2 3 = true := by decide
example : zweiDrittelErfuellt 1 2 = false := by decide

example : jahresNachweisOk true 3 = false := by decide
example : jahresNachweisOk true 4 = true := by decide
example : jahresNachweisOk false 0 = true := by decide

-- Fristbeispiel (seit LGBl. Nr. 70/2026): Aufnahme am 30. August 2027, Ende am Freitag, 30. August 2030.
example : einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 30⟩ 40 = .fristLaeuft := by decide +kernel
example : einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 40 = .versaeumt := by decide +kernel
example : einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 96 = .erfuellt := by decide +kernel
example : einfuehrungslehrgang true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 95 = .versaeumt := by decide +kernel
example : einfuehrungslehrgang false false ⟨2027, 8, 30⟩ ⟨2030, 9, 4⟩ 0 = .nichtPflichtig := by decide +kernel
example : einfuehrungslehrgang true true ⟨2027, 8, 30⟩ ⟨2030, 9, 4⟩ 0 = .nichtPflichtig := by decide +kernel
-- Ende an einem Samstag (31. August 2030): am Montag offen, danach versäumt.
example : einfuehrungslehrgang true false ⟨2027, 8, 31⟩ ⟨2030, 9, 2⟩ 0 = .offen := by decide +kernel
example : einfuehrungslehrgang true false ⟨2027, 8, 31⟩ ⟨2030, 9, 3⟩ 0 = .versaeumt := by decide +kernel
example : einfuehrungslehrgang true false ⟨2024, 8, 1⟩ ⟨2024, 6, 30⟩ 0 = .offen := by decide +kernel
example : einfuehrungslehrgang true false ⟨2024, 8, 1⟩ ⟨2024, 7, 1⟩ 0 = .fristLaeuft := by decide +kernel
-- Übergang: Einsatz im Juli 2024, seit der Novelle Termin 1. Juli 2030 (ein Montag).
example : einfuehrungslehrgang true false ⟨2024, 7, 31⟩ ⟨2030, 7, 1⟩ 0 = .fristLaeuft := by decide +kernel
example : einfuehrungslehrgang true false ⟨2024, 7, 31⟩ ⟨2030, 7, 2⟩ 0 = .versaeumt := by decide +kernel
example : einfuehrungslehrgang true false ⟨2027, 6, 30⟩ ⟨2030, 7, 2⟩ 0 = .versaeumt := by decide +kernel
example : einfuehrungslehrgang true false ⟨2027, 7, 2⟩ ⟨2030, 7, 2⟩ 0 = .fristLaeuft := by decide +kernel
-- Vor der Novelle: 100 Einheiten und die alten Termine; am Kundmachungstag offen.
example : einfuehrungslehrgang true false ⟨2024, 7, 31⟩ ⟨2026, 10, 28⟩ 96 = .fristLaeuft := by decide +kernel
example : einfuehrungslehrgang true false ⟨2024, 7, 31⟩ ⟨2026, 10, 28⟩ 100 = .erfuellt := by decide +kernel
example : einfuehrungslehrgang true false ⟨2024, 7, 31⟩ ⟨2026, 10, 29⟩ 100 = .offen := by decide +kernel
example : einfuehrungslehrgang true false ⟨2024, 7, 31⟩ ⟨2026, 10, 30⟩ 96 = .erfuellt := by decide +kernel
example : uebergangsfall ⟨2026, 10, 28⟩ ⟨2025, 7, 1⟩ = false := by decide
example : uebergangsfall ⟨2026, 10, 28⟩ ⟨2025, 6, 30⟩ = true := by decide
example : uebergangsfall ⟨2026, 10, 30⟩ ⟨2027, 7, 1⟩ = false := by decide
example : uebergangsfall ⟨2026, 10, 30⟩ ⟨2027, 6, 30⟩ = true := by decide
example : lehrgangStichtag ⟨2026, 10, 28⟩ = ⟨2028, 7, 1⟩ := by decide
example : einfuehrungStichtag ⟨2026, 10, 28⟩ = ⟨2027, 7, 1⟩ := by decide

example : selbsterfahrung true false ⟨2027, 8, 30⟩ ⟨2030, 8, 30⟩ 49 = .fristLaeuft := by decide +kernel
example : selbsterfahrung true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 49 = .versaeumt := by decide +kernel
example : selbsterfahrung true false ⟨2027, 8, 30⟩ ⟨2030, 8, 31⟩ 50 = .erfuellt := by decide
-- Selbsterfahrung im Übergang: bis zum 31. Juli 2027 antworten beide Lesarten gleich, danach nicht.
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2027, 7, 31⟩ 0 = .fristLaeuft := by decide +kernel
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2027, 8, 3⟩ 0 = .offen := by decide +kernel
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2030, 7, 2⟩ 0 = .versaeumt := by decide +kernel
example : selbsterfahrung true true ⟨2024, 7, 31⟩ ⟨2030, 7, 2⟩ 0 = .nichtPflichtig := by decide +kernel
example : selbsterfahrung true false ⟨2024, 8, 1⟩ ⟨2024, 6, 30⟩ 0 = .offen := by decide
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2026, 10, 29⟩ 50 = .offen := by decide +kernel

example : leitungslehrgang true false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 100 = .erfuellt := by decide
example : leitungslehrgang true false ⟨2025, 1, 1⟩ ⟨2030, 7, 1⟩ 0 = .fristLaeuft := by decide +kernel
example : leitungslehrgang true false ⟨2025, 7, 1⟩ ⟨2030, 7, 2⟩ 0 = .versaeumt := by decide +kernel
example : leitungslehrgang true false ⟨2027, 7, 2⟩ ⟨2030, 7, 2⟩ 95 = .fristLaeuft := by decide +kernel
example : leitungslehrgang true false ⟨2027, 7, 2⟩ ⟨2030, 7, 2⟩ 96 = .erfuellt := by decide +kernel
example : leitungslehrgang false false ⟨2025, 7, 1⟩ ⟨2030, 7, 4⟩ 0 = .nichtPflichtig := by decide
example : leitungslehrgang true true ⟨2025, 7, 1⟩ ⟨2030, 7, 4⟩ 0 = .nichtPflichtig := by decide
example : leitungslehrgang true false ⟨2025, 7, 1⟩ ⟨2024, 6, 30⟩ 0 = .offen := by decide
example : leitungslehrgang true false ⟨2025, 7, 1⟩ ⟨2026, 10, 29⟩ 0 = .offen := by decide +kernel

example : einfuehrungSonstige true true false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 16 = .erfuellt := by decide
example : einfuehrungSonstige true false false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 0 = .nichtPflichtig := by decide
example : einfuehrungSonstige false true false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 0 = .nichtPflichtig := by decide
example : einfuehrungSonstige true true true ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 0 = .nichtPflichtig := by decide
example : einfuehrungSonstige true true false ⟨2025, 1, 1⟩ ⟨2029, 7, 1⟩ 15 = .fristLaeuft := by decide +kernel
example : einfuehrungSonstige true true false ⟨2025, 1, 1⟩ ⟨2029, 7, 2⟩ 15 = .offen := by decide +kernel
example : einfuehrungSonstige true true false ⟨2025, 1, 1⟩ ⟨2029, 7, 3⟩ 15 = .versaeumt := by decide +kernel
example : einfuehrungSonstige true true false ⟨2027, 7, 5⟩ ⟨2029, 7, 5⟩ 15 = .fristLaeuft := by decide +kernel
example : einfuehrungSonstige true true false ⟨2027, 7, 5⟩ ⟨2029, 7, 6⟩ 15 = .versaeumt := by decide +kernel
example : einfuehrungSonstige true true false ⟨2025, 1, 1⟩ ⟨2026, 10, 28⟩ 0 = .fristLaeuft := by decide +kernel
example : einfuehrungSonstige true true false ⟨2025, 7, 1⟩ ⟨2024, 6, 30⟩ 0 = .offen := by decide
example : einfuehrungSonstige true true false ⟨2025, 7, 1⟩ ⟨2026, 10, 29⟩ 0 = .offen := by decide +kernel

example : nachweisAktuell ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true := by decide
example : nachweisAktuell ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by decide

example : strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 4, 30⟩ = some false := by decide
example : strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 5, 1⟩ = some true := by decide
example : strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2023, 6, 30⟩ = none := by decide

-- Grenzfälle der Ausbildung (§ 3 Abs 2): sonstige Richtung, Praxisdeckel und die Untergrenzen 120 ECTS und 3000 Stunden.
example : allgemeineAusbildung .hochschule .andere false none .offen = .nein := by decide
example : allgemeineAusbildung .anerkannt .sozialarbeit false (some false) .offen = .nein := by decide
example : umfangErreicht 0 0 3000 501 = some false := by decide
example : anrechenbareStunden 3000 100 = some 3000 := by decide
example : umfangErreicht 119 0 0 0 = some false := by decide
example : umfangErreicht 0 0 2999 0 = some false := by decide
example : strafregisterFaellig ⟨2019, 1, 1⟩ ⟨2023, 12, 1⟩ = some true := by decide
-- Ein Fristende am Karfreitag (19. April 2030) rückt auf den Dienstag nach Ostern.
example : fristStand ⟨2030, 4, 19⟩ ⟨2030, 4, 23⟩ = .offen := by decide +kernel
example : novelle70 ⟨2026, 10, 29⟩ = false := by decide
example : einfuehrungslehrgang true false ⟨2025, 8, 31⟩ ⟨2026, 10, 28⟩ 99 = .fristLaeuft := by decide +kernel
example : selbsterfahrung true false ⟨2025, 8, 31⟩ ⟨2026, 10, 28⟩ 50 = .erfuellt := by decide
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2027, 7, 31⟩ 50 = .erfuellt := by decide
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2027, 7, 31⟩ 49 = .fristLaeuft := by decide +kernel
example : selbsterfahrung true false ⟨2024, 7, 31⟩ ⟨2029, 12, 3⟩ 0 = .offen := by decide +kernel
example : leitungslehrgang true false ⟨2027, 7, 2⟩ ⟨2030, 7, 3⟩ 0 = .versaeumt := by decide +kernel
example : drittelEingehalten 1 3 = true := by decide
-- Zwei Drittel der Ausbildung (§ 14 Abs 1): 200 von 300 genügen, 199 nicht.
example : zweiDrittelAusbildung 200 300 = true := by decide
example : zweiDrittelAusbildung 199 300 = false := by decide

example : inKraft2023 ⟨2023, 6, 30⟩ = false := by decide
example : inKraft2023 ⟨2023, 7, 1⟩ = true := by decide
example : inKraft2024 ⟨2024, 6, 30⟩ = false := by decide

end AustrianLawLean.KrntKJHKV

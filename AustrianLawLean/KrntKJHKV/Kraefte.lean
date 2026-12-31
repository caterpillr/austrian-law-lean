import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: Kärntner Kinder- und Jugendhilfe Kräfte-Verordnung (K-KJHKV), Gesetzesnummer 20000589

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026 (Gesetzesnummer 20000589, Quelle: Rechtsinformationssystem
des Bundes, CC BY 4.0). Dokumentnummern der geprüften Fassung: § 2 (`LKT40017807`), § 3 (`LKT40017808`),
§ 4 (`LKT40017809`), § 5 (`LKT40017810`), § 6 (`LKT40017811`), § 7 (`LKT40017812`), § 8 (`LKT40017813`),
§ 12 (`LKT40017817`), § 13 (`LKT40017818`), § 14 (`LKT40017819`), § 16 (`LKT40017821`), § 18 (`LKT40017823`).

Ergänzend gelesen (nicht modelliert, nur für die Übergangsfrage): § 17 in der Fassung seit 20. August 2024.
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
* **Jahrestag bei Fristen (§ 4, § 5 Abs 3, § 16 Abs 6):** vor dem Jahrestag läuft die Frist. Am Jahrestag und in den drei
  Tagen danach antwortet die Funktion `offen`: ob die Frist mit dem Jahrestag oder am Tag davor endet (§ 902 ABGB, nicht
  nachgelesen), und die Verschiebung auf Wochenende oder Feiertag sind nicht modelliert.
* **Übergang (§ 17 Abs 6 und 7):** wer vor dem 1. Juli 2025 begonnen hat, fällt unter die Übergangsregeln (Ausnahme,
  eigene Fristen 2027 und 2028). Die Funktionen geben dafür `offen`, ohne Rechnung.
* **Einheiten:** die Einheiten nach Anrechnung (§ 4 Abs 4) sind die Eingabe, und zwar die innerhalb der Frist besuchten; ein
  nachgeholter Lehrgang nach Fristablauf ist in der Eingabe nicht zu zählen. Das Modell rechnet die Anrechnung nicht.
* **Strafregister in Abständen von vier Jahren (§ 2 Abs 6):** fällig am Jahrestag (Lesart).
* **Drittel (§ 6 Abs 4, § 7 Abs 2, § 8 Abs 2, § 13 Abs 2):** die Grenze wird in ganzen Hundertstel VZÄ gerechnet, ohne Rundung.

## Inhalt

Modelliert: § 2 Abs 4 Z 1 (Verurteilung), § 2 Abs 6 (Aktualität der Nachweise, Erneuerung), § 3 Abs 1 bis 7 (allgemeine
Ausbildung, Umfang nach ECTS und Stunden mit Praxisdeckel, Master, andere Weise, zehn Jahre Erfahrung), § 4 Abs 1
und 3 (Einführungslehrgang, Selbsterfahrung), § 5 Abs 2 und 3 (Stellvertretung, Leitungslehrgang), § 6 Abs 4, § 7 Abs 2,
§ 8 Abs 2, § 13 Abs 2 (Drittelgrenze), § 12 Abs 3 (zwei Drittel mit Berufserfahrung), § 14 Abs 1 (zwei Drittel der
Ausbildung), § 16 Abs 6 und 7 (sonstige Kräfte: Einführung und jährlicher Nachweis), § 18 (Inkrafttreten).

## Nicht modelliert

* § 2 Abs 2 bis 4 Z 2 bis 4 und Abs 7 bis 11 (Eignung, Mitteilungen, Aufsicht): Wertungen und Verfahren ohne Frist oder Zahl.
* § 3 Abs 2 Z 1 bis 3 und Abs 4 Liste der Richtungen (als Eingabe `Richtung` gegeben); § 15 (Berufsqualifikationen nach K-BQAG).
* § 4 Abs 2 (Inhalte des Einführungslehrgangs, Aufzählung, Katalog).
* § 6 Abs 2 und 3, § 7 Abs 1, § 8 Abs 1, § 9 (Einrichtungen der ambulant-mobilen Betreuung: zwei Jahre Erfahrung, Reflexion), § 10 (Kinderschutzzentren), § 11 (Schulsozialarbeit), § 12 Abs 1, 2 und 4 (Psychotherapie-Frist: drei und zehn Jahre, Ausnahmen aus wichtigen Gründen), § 13 Abs 1 (vier Jahre für Fachkräfte mit besonderen Kenntnissen).
* § 14 Abs 2 (Psychotherapie in Ausbildung unter Supervision) und Abs 3 (Abs 1 gilt nicht für Fachkräfte nach § 5, § 6 Abs 2,
  § 7 Abs 1, § 8 Abs 1 und in Einrichtungen nach § 9 Abs 1, §§ 11 und 12).
* § 16 Abs 2 (Tätigkeiten ohne Fachausbildung, Aufzählung mit „insbesondere“: Katalog, Beispiele), Abs 4 und 5.
* § 17 (Übergangsbestimmungen, ergänzend gelesen): Abs 1 bis 3 (Personen, die bei Inkrafttreten als Fachkraft, fachliche Leitung oder Stellvertretung eingesetzt waren, bleiben es; Ausnahme von § 10 Abs 1 Satz 2, § 11 Satz 2, § 12 Abs 4) werden nicht gerechnet: die Eingaben `istFachkraft` und `stellvertretung` müssen sie schon enthalten. Abs 4 und 5 (Nachweise, ärztliches Zeugnis) nicht gerechnet. Abs 6 nimmt Personen aus § 4, § 5 Abs 3 und § 16 Abs 6 aus; die Funktionen nehmen das als Eingabe `uebergang` auf und, für Beginn vor dem 1. Juli 2025, als `offen` (`uebergangsfall`). Abs 7 (Fristen 1. Juli 2027 und 2028) ist nicht gerechnet.
* § 5 Abs 1 (fachliche Leitung: fünf Jahre Erfahrung „zu berücksichtigen“, Voraussetzungen nach § 15 Abs 2 K-KJHG).

Keine Rechtsauskunft. Die Funktionen rechnen nach den Eingaben; wo der Text nichts sagt oder eine Eingabe fehlt,
antworten sie `offen`, nie `nein`.
-/
-- Modultabelle: §§ 2 bis 8, 12 bis 14, 16 und 18 K-KJHKV | `elementarHort_keine_fachkraft`, `praxisDeckel_ECTS`, `drittel_weniger_eingehalten`

namespace AustrianLawLean.KrntKJHKV

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 18 Abs 1: die Verordnung gilt am Stichtag (Inkrafttreten 1. Juli 2023). -/
def inKraft2023 (stichtag : Datum) : Bool := Datum.le ⟨2023, 7, 1⟩ stichtag

/-- § 18 Abs 2: § 4, § 5 Abs 3 und § 16 Abs 6 gelten am Stichtag (seit 1. Juli 2024). -/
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

/-- § 3 Abs 4 und 5: gehört die Richtung zu den zwölf Ausbildungsrichtungen? Elementar- und Hortpädagogik gehört nicht dazu. -/
def istAusbildungsrichtung : Richtung → Bool
  | .elementarHort => false
  | .andere => false
  | _ => true

/-- § 3 Abs 2 Z 4: Praxiszeiten werden höchstens mit 20 ECTS berücksichtigt. -/
def praxisDeckelECTS : Nat := 20

/-- § 3 Abs 2 Z 4: Praxiszeiten werden höchstens mit 500 Stunden berücksichtigt. -/
def praxisDeckelStunden : Nat := 500

/-- § 3 Abs 2 Z 4, ECTS-Weg: Theorieanteil plus höchstens 20 ECTS Praxis (Lesart: der Praxisanteil über 20 zählt nicht).
    `none`, wenn der Praxisanteil größer ist als der Gesamtumfang (unmögliche Eingabe). -/
def anrechenbareECTS (gesamt praxis : Nat) : Option Nat :=
  if praxis ≤ gesamt then some ((gesamt - praxis) + min praxis praxisDeckelECTS) else none

/-- § 3 Abs 2 Z 4, Stunden-Weg: Theorieanteil plus höchstens 500 Stunden Praxis. -/
def anrechenbareStunden (gesamt praxis : Nat) : Option Nat :=
  if praxis ≤ gesamt then some ((gesamt - praxis) + min praxis praxisDeckelStunden) else none

/-- § 3 Abs 2 Z 4: „im Umfang von zumindest 120 ECTS Punkten … oder 3000 Stunden“. Erreicht einer der beiden Wege die
    Grenze, ist `some true`. Die Umfänge sind eine notwendige Bedingung für Z 4; `none` bei unmöglichen Eingaben. -/
def umfangErreicht (ects praxisECTS stunden praxisStunden : Nat) : Option Bool :=
  match anrechenbareECTS ects praxisECTS, anrechenbareStunden stunden praxisStunden with
  | some e, some s => some (decide (120 ≤ e) || decide (3000 ≤ s))
  | _, _ => none

/-- § 3 Abs 1 in Verbindung mit Abs 2 bis 5: Fachkraft nach der allgemeinen Ausbildung. Die Richtung muss zu Abs 4
    gehören (Abs 5 schließt Elementar- und Hortpädagogik aus, daher `nein`). Bei Z 4 entscheidet der Umfang
    (`umfang`, siehe `umfangErreicht`); fehlt er, ist es `offen`. Master (Abs 3) gilt nur mit nachgewiesenen
    Kenntnissen der beruflichen Handlungskompetenz (Wertung `masterKenntnisse`). Die Sonderregeln der §§ 8 bis 12 (etwa
    Schulsozialarbeit, Kinderschutz, Elementarpädagogik in § 8 Abs 1) sind nicht gerechnet. Nur österreichische
    Abschlüsse: für ausländische gilt § 3 Abs 1 Satz 2 mit §§ 15 und 17 und ist nicht modelliert. -/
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
    sie geht in diese Wertung ein und ist keine Schwelle (Lesart im Kopf). -/
def wegAbs6 (psychosozial : Bool) (kenntnisse : Wertung) : Wertung :=
  if psychosozial = false then .nein else kenntnisse

/-- § 3 Abs 7: Berufserfahrung von mindestens 10 Jahren (120 vollendete Monate) ist hinreichend, daher `ja` ab dieser Dauer.
    Darunter `offen`: der Weg schließt andere Wege nicht aus. -/
def wegAbs7 (monateErfahrung : Nat) : Wertung :=
  if 120 ≤ monateErfahrung then .ja else .offen

/-- Fachkraft nach § 3 insgesamt: einer der drei Wege genügt (Abs 1, Abs 6 oder Abs 7). -/
def istFachkraft (abs1 abs6 abs7 : Wertung) : Wertung :=
  Wertung.oder abs1 (Wertung.oder abs6 abs7)

/-- § 2 Abs 4 Z 1: eine rechtskräftige Verurteilung nach § 11 Abs 3 K-KJHG schließt die persönliche Eignung aus.
    Die Art der Verurteilung ist die Eingabe `verurteilt`. Ohne Verurteilung bleiben Z 2 bis 4 (Wertungen): `offen`. -/
def verurteilungAusschluss (verurteilt : Bool) : Wertung :=
  if verurteilt = true then .nein else .offen

/-- § 2 Abs 6 Satz 2: Nachweise dürfen bei Vorlage „nicht älter als drei Monate sein“. Lesart: am dritten Monatstag nach
    der Ausstellung ist die Vorlage noch rechtzeitig. Eingaben: Ausstellungstag und Vorlagetag. -/
def nachweisAktuell (ausgestellt vorlage : Datum) : Bool :=
  Datum.le vorlage (Datum.plusMonate ausgestellt 3)

/-- § 2 Abs 6 Satz 3: die Nachweise nach Abs 5 Z 1 und 2 sind „in Abständen von vier Jahren“ neu einzuholen.
    Lesart: am Jahrestag der letzten Einholung fällig. Vor dem Inkrafttreten (§ 18 Abs 1) `none`. -/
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

/-- Pflicht mit Frist: `benoetigt` Einheiten von zumindest 50 Minuten innerhalb von `jahre` Jahren ab `beginn`
    (§ 4 Abs 1 und 3, § 5 Abs 3, § 16 Abs 6). `einheiten` sind die Einheiten nach Anrechnung (§ 4 Abs 4).
    `einheiten` sind die innerhalb der Frist besuchten Einheiten. Erfüllt ist sie, sobald die Einheiten reichen. `uebergang`: die Person ist nach § 17 Abs 6 ausgenommen oder
    fällt unter Abs 7; das Modell rechnet das nicht, daher `offen`. Vor dem Jahrestag läuft die Frist; am Jahrestag
    und in den drei Tagen danach ist das Ende offen (Wochenende, Feiertag: nicht modelliert); danach ist sie versäumt. -/
def fristPflicht (pflichtig uebergang : Bool) (jahre : Nat) (beginn stichtag : Datum)
    (benoetigt einheiten : Nat) : Pflicht :=
  if pflichtig = false then .nichtPflichtig
  else if benoetigt ≤ einheiten then .erfuellt
  else if uebergang = true then .offen
  else
    let ende := Datum.plusJahre beginn jahre
    if Datum.lt stichtag ende then .fristLaeuft
    else if Datum.lt (Datum.plusTage ende 3) stichtag then .versaeumt
    else .offen

/-- § 17 Abs 6 und 7: Beginn vor dem 1. Juli 2025 (Übergangsfälle; Ausnahme oder Sonderfristen, nicht gerechnet). -/
def uebergangsfall (beginn : Datum) : Bool := Datum.lt beginn ⟨2025, 7, 1⟩

/-- § 4 Abs 1: Einführungslehrgang von 100 Einheiten innerhalb von drei Jahren, für Fachkräfte ohne Berufserfahrung
    im Bereich der Kinder- und Jugendhilfe (`ohneErfahrung`). Der Übergang (§ 17 Abs 6) ist eine Eingabe. Vor dem
    1. Juli 2024 (§ 18 Abs 2) `offen`. -/
def einfuehrungslehrgang (ohneErfahrung uebergang : Bool) (aufnahme stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false then .offen
  else fristPflicht ohneErfahrung (uebergang || uebergangsfall aufnahme) 3 aufnahme stichtag 100 einheiten

/-- § 4 Abs 3: Selbsterfahrung von 50 Einheiten bei einer eingetragenen Psychotherapeutin oder einem eingetragenen
    Psychotherapeuten innerhalb von drei Jahren. Dieselben Lesarten und derselbe Stichtag wie bei Abs 1. -/
def selbsterfahrung (ohneErfahrung uebergang : Bool) (aufnahme stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false then .offen
  else fristPflicht ohneErfahrung (uebergang || uebergangsfall aufnahme) 3 aufnahme stichtag 50 einheiten

/-- § 5 Abs 3: Fachkräfte der fachlichen Leitung (`leitung`) haben innerhalb von drei Jahren ab Betrauung einen
    Leitungslehrgang von 100 Einheiten zu besuchen. Vor dem 1. Juli 2024 (§ 18 Abs 2) `offen`. -/
def leitungslehrgang (leitung uebergang : Bool) (betrauung stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false then .offen
  else fristPflicht leitung (uebergang || uebergangsfall betrauung) 3 betrauung stichtag 100 einheiten

/-- § 16 Abs 6: sonstige Kräfte ohne Berufserfahrung oder ehrenamtliche Erfahrung, die regelmäßig mit Minderjährigen
    in Kontakt kommen, brauchen innerhalb von zwei Jahren nach Beginn eine Einführung von 16 Einheiten. Vor dem
    1. Juli 2024 (§ 18 Abs 2) `offen`. -/
def einfuehrungSonstige (ohneErfahrung kontakt uebergang : Bool) (beginn stichtag : Datum) (einheiten : Nat) : Pflicht :=
  if inKraft2024 stichtag = false then .offen
  else fristPflicht (ohneErfahrung && kontakt) (uebergang || uebergangsfall beginn) 2 beginn stichtag 16 einheiten

/-- § 5 Abs 2: die Stellvertretung der fachlichen Leitung muss die Voraussetzungen des § 3 erfüllen (Wertung
    `fachkraft`) und über „zumindest zweijährige Berufserfahrung“ verfügen (24 Monate, notwendig: sonst `nein`). -/
def stellvertretung (fachkraft : Wertung) (monateErfahrung : Nat) : Wertung :=
  Wertung.und fachkraft (if 24 ≤ monateErfahrung then .ja else .nein)

/-- § 6 Abs 4, § 7 Abs 2, § 8 Abs 2 und § 13 Abs 2: Fachkräfte der Gruppe (etwa § 3 Abs 4 Z 8 bis 12, § 6 Abs 2 und 3)
    dürfen „nur insgesamt im Ausmaß von einem Drittel“ der Fachkräfte eingesetzt werden. Beide Zahlen in Hundertstel VZÄ. -/
def drittelEingehalten (gruppe gesamt : Nat) : Bool := 3 * gruppe ≤ gesamt

/-- § 12 Abs 3: „zumindest zwei Drittel der Fachkräfte“ mit psychologischer oder psychotherapeutischer Berufserfahrung
    von zumindest einem Jahr (`erfahren` und `gesamt` als Hundertstel VZÄ). -/
def zweiDrittelErfuellt (erfahren gesamt : Nat) : Bool := 2 * gesamt ≤ 3 * erfahren

/-- § 14 Abs 1: „bereits zwei Drittel der erforderlichen Ausbildung abgeschlossen“. Die Einheit (Monate oder ECTS)
    wählt die Eingabe; beide Zahlen in derselben Einheit. Das ist nur die erste Bedingung: Abs 1 verlangt außerdem die
    engmaschige Anleitung und den Nachweis des Reflexionsgesprächs, und nach Abs 3 gilt er für einige Fachkräfte nicht. -/
def zweiDrittelAusbildung (abgeschlossen erforderlich : Nat) : Bool := 2 * erforderlich ≤ 3 * abgeschlossen

/-- § 16 Abs 7: bei regelmäßigem Kontakt mit Minderjährigen vier Einheiten im Jahr; das ist notwendig (sonst `false`).
    Ohne regelmäßigen Kontakt entfällt die Pflicht (`true`). -/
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

-- Fristbeispiel: Aufnahme am 31. August 2025 (kein Übergangsfall). Das Ende ist der 31. August 2028. Am 30. August 2028
-- läuft die Frist, am 31. August und bis zum 3. September 2028 ist das Ende offen, am 4. September 2028 ist sie versäumt.
-- Übergangsfall: Aufnahme am 31. Januar 2024 ergibt `offen`, auch wenn die Dreijahresfrist schon abgelaufen ist.
example : einfuehrungslehrgang true false ⟨2024, 1, 31⟩ ⟨2026, 1, 31⟩ 0 = .offen := by decide
example : einfuehrungslehrgang true false ⟨2025, 8, 31⟩ ⟨2028, 8, 30⟩ 40 = .fristLaeuft := by decide
example : einfuehrungslehrgang true false ⟨2025, 8, 31⟩ ⟨2028, 8, 31⟩ 40 = .offen := by decide
example : einfuehrungslehrgang true false ⟨2025, 8, 31⟩ ⟨2028, 9, 3⟩ 40 = .offen := by decide
example : einfuehrungslehrgang true false ⟨2025, 8, 31⟩ ⟨2028, 9, 4⟩ 40 = .versaeumt := by decide
example : einfuehrungslehrgang true false ⟨2025, 8, 31⟩ ⟨2028, 9, 4⟩ 100 = .erfuellt := by decide
example : einfuehrungslehrgang false false ⟨2025, 8, 31⟩ ⟨2028, 9, 4⟩ 0 = .nichtPflichtig := by decide
example : einfuehrungslehrgang true true ⟨2025, 8, 31⟩ ⟨2026, 1, 1⟩ 0 = .offen := by decide
example : einfuehrungslehrgang true false ⟨2024, 1, 31⟩ ⟨2024, 6, 30⟩ 0 = .offen := by decide
example : leitungslehrgang true false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 100 = .erfuellt := by decide
example : einfuehrungSonstige true true false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 16 = .erfuellt := by decide
example : einfuehrungSonstige true false false ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ 0 = .nichtPflichtig := by decide
example : einfuehrungSonstige true true false ⟨2025, 8, 1⟩ ⟨2026, 1, 1⟩ 4 = .fristLaeuft := by decide

example : nachweisAktuell ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true := by decide
example : nachweisAktuell ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by decide

example : strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 4, 30⟩ = some false := by decide
example : strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 5, 1⟩ = some true := by decide
example : strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2023, 6, 30⟩ = none := by decide

example : inKraft2023 ⟨2023, 6, 30⟩ = false := by decide
example : inKraft2023 ⟨2023, 7, 1⟩ = true := by decide
example : inKraft2024 ⟨2024, 6, 30⟩ = false := by decide

end AustrianLawLean.KrntKJHKV

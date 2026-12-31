import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BgldVolksabstG.Abstimmung
import AustrianLawLean.Landesverfassung.Volksrechte

/-!
# Burgenländisches Volksbegehrensgesetz: Antrag, Gemeindeweg, Eintragung, Stichtag und Anfechtung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Volksbegehrensgesetz (LGBl. Nr. 43/1981 ff., Gesetzesnummer 10000147), Gesamtfassung in Kraft am
31. Dezember 2026, Text abgerufen am 30. Dezember 2026.
Fassung: RIS, Gesetzesnummer 10000147, § 1 (`LBG40016847`) (ab 9. Juli 2015), § 3 (`LBG40005576`), § 4 (`LBG40026857`) (ab 3. September 2024), § 5 (`LBG40005578`),
§ 6 (`LBG40005579`), § 7 (`LBG40005580`), § 9 (`LBG40005581`), § 10 (`LBG40024249`), § 11 (`LBG12002548`), § 13 (`LBG40024250`), § 14 (`LBG40005584`),
§ 15 (`LBG40005585`), § 19 (`LBG12002556`), § 21 (`LBG40005589`), § 24 (`LBG40024252`). Dazu § 88 Landtagswahlordnung 1995 (`LBG40024405`, über § 24).

Wortlaut (Auszug, geprüft gegen den Gesetzestext der Gesamtfassung):
* § 1 Abs 1: „Mindestens 6 000 zum Landtag wahlberechtigte Bürgerinnen und Bürger haben das Recht, ein Verlangen auf Erlassung,
  Änderung oder Aufhebung von Gesetzen (Volksbegehren) zu stellen.“
* § 1 Abs 3 Z 1: „mindestens zehn Gemeinden auf Grund einstimmig gefasster und übereinstimmender Gemeinderatsbeschlüsse“;
  Z 2: „mindestens 18 Gemeinden auf Grund übereinstimmender Gemeinderatsbeschlüsse“.
* § 1 Abs 4: „innerhalb von sechs Monaten beim Präsidenten des Landtages einlangen“.
* § 3 Abs 2: „von mindestens 2 000 Personen … unterzeichnet sein“.
* § 4 Abs 2 letzter Satz: „Die Bestätigung ist nur gültig, wenn sie nicht vor dem 1. Jänner des der Antragstellung vorangegangenen
  Jahres erteilt worden ist.“
* § 7 Abs 1: „Die Eintragungsfrist beträgt eine Woche. Sie darf frühestens acht Wochen nach Kundmachung der Verordnung beginnen und
  muß spätestens sechs Monate nach Kundmachung der Verordnung enden.“
* § 7 Abs 2: „Der Stichtag darf nicht vor Kundmachung der Verordnung nach § 6 und muß mindestens sechs Wochen vor Beginn der
  Eintragungsfrist liegen.“
* § 10 Abs 1: „spätestens sechs Wochen vor Beginn der … Eintragungsfrist“; § 11 Abs 1: „spätestens eine Woche vor Beginn der
  Eintragungsfrist“.
* § 15 Z 1–3 (ungültige Eintragungen), § 14 Abs 4 (Pflichtangaben der Eintragung): wie im Modell unten.
* § 21: „Innerhalb einer Woche vom Tag der Verlautbarung (§ 19 Absatz 2) an kann … angefochten werden.“

## Geltungsbeginn

Gültig ist die Fassung vom 31. Dezember 2026. Die Gemeindewege des § 1 Abs 3 und 4 gelten seit dem 9. Juli 2015 in dieser Form;
die frühere Fassung (bis 8. Juli 2015) ist nicht modelliert. Alle Funktionen messen am Text dieser Fassung, nicht an einem Stichtag
früherer Verfahren.

Die Funktionen beurteilen Verfahren, die nach dem 31. Dezember 2026 beginnen. Fristen aus der Zeit der COVID-19-Maßnahmen (22. März bis 30. April 2020) kommen darin nicht vor; das Modell rechnet sie nicht.

## Zählweise (Annahmen)

* ‚Eine Woche‘ als Eintragungsfrist (§ 7 Abs 1): Lesart, der Beginntag zählt mit, das Ende liegt sechs Tage später
  (`eintragungsEnde`).
* **Fristende an freien Tagen (§ 24 mit § 88 Abs 1 LTWO 1995):** Bei § 1 Abs 4 und § 21 ist dann der nächste Werktag der letzte Tag
  (Baustein `BgldVolksabstG.fristende`). Bei der Höchstgrenze ‚spätestens sechs Monate‘ (§ 7 Abs 1) sagt der Text nicht, ob das Ende der
  Eintragungsfrist mitwandern darf: zwischen dem rechnerischen und dem verschobenen Tag ist das Ergebnis `offen`.
* ‚Innerhalb einer Woche vom Tag der Verlautbarung an‘ (§ 21): Lesart, der Tag der Verlautbarung zählt nicht mit (wie
  § 32 Abs 2 AVG); der letzte Tag ist der siebte Tag danach (`anfechtungRechtzeitig`).
* ‚Acht Wochen‘, ‚sechs Wochen‘, ‚sechs Monate‘: Wochen als 7-Tage-Schritte, Monate nach `Datum.plusMonate` (am Monatsende
  mit der Klemmregel dieses Bausteins). Monatsende-Fälle hängen an dieser Zählweise und sind nicht eigens geprüft.
* Die Frist ‚innerhalb von sechs Monaten‘ in § 1 Abs 4 nennt keinen Anfang. Der Anfang ist eine Eingabe der Funktion
  `gemeindeBeschluesseRechtzeitig`; das Modell legt ihn nicht fest.

* Rückwärts gerechnete Fristen (ein Tag oder eine Anzahl Wochen vor einem Ereignis): das Modell verschiebt ihren Tag nicht auf einen Werktag (Lesart).

## Rechtsprechung

Suche im RIS nach dem Titel ‚Burgenländisches Volksbegehrensgesetz‘ (VwGH, LVwG, VfGH): kein Treffer. Es gibt deshalb keinen
Rechtssatz, den dieses Modul auslegt. Alle Lesarten oben sind Lesarten des Modells, nicht des Gerichts.

## Befunde

* Die Eintragungsfrist kann frühestens acht Wochen und spätestens sechs Monate nach der Kundmachung der Verordnung liegen; eine
  Woche Dauer folgt aus § 7 Abs 1 (Lesart der Zählweise oben).
* Der Stichtag muss mindestens sechs Wochen vor dem Beginn der Eintragungsfrist liegen; das Modell verlangt ihn zugleich nicht vor
  der Kundmachung.
* Die Gemeindewege (§ 1 Abs 3) erreichen das Quorum mit zehn einstimmigen oder mit 18 übereinstimmenden Beschlüssen; die
  Zahl 6 000 als Quorum der Eintragungen (Art 30 Abs 1 L-VG) steht im Modul `Landesverfassung/Volksrechte`, nicht hier.
* Negative finanzielle Auswirkungen machen ein Gemeindevolksbegehren unzulässig (§ 1 Abs 4 Satz 2): das ist eine Wertung und
  bleibt `offen`, solange niemand sie festgestellt hat.

## Nicht modelliert

* § 1 Abs 2 (Verfahren nach diesem Gesetz) und § 2, § 2a, § 8, § 12, § 16, § 20, § 22, § 24, § 24a, § 24b: Verweise,
  Wahlbehörden und Verfahrensregeln ohne eigene Frist oder Zahl.
* § 3 und § 4 Abs 1, 3 (Antrag, Unterzeichner, Bevollmächtigung, Begründung): Voraussetzungen des Stattgebens nach § 5 Abs 2. Sie sind hier nicht
  als Eingaben modelliert, nur die Zahl der Unterzeichner (§ 3 Abs 2). § 5 Abs 1 (Entscheidungsfrist von vier Wochen; ihr Beginn steht
  nicht im Gesetz) ist nicht gerechnet.
* § 9 Abs 1 (Stimmberechtigung am letzten Tag der Eintragungsfrist, und nicht an einem früheren Tag): nicht als Funktion modelliert; die
  Eintragungsberechtigung ist eine Eingabe. § 10 Abs 2 (mindestens zwei Stunden Eintragungszeit an Samstagen, Sonn- und Feiertagen).
* § 16 (Eintragungsverfahren nach §§ 45, 48, 50, 54 LTWO 1995) und die §§ 89 bis 91 LTWO 1995 (über § 24).
* § 6 (Verordnung), § 9 Abs 2 (Stimmlisten), § 13 außer der Eintragungsliste in Abs 3 (Stimmkarte nach LTWO): Verfahren, die Stimmkarten
  und Wählerevidenz voraussetzen.
* § 12 (Text des Volksbegehrens in den Eintragungsräumen), § 18 Abs 1 und 2 (Prüfung der Bezirkswahlbehörde): keine Zahl und keine Frist.
* § 19 Abs 1 und 2 (Gesamtzahl der gültigen Eintragungen; Feststellung nach Art 30 Abs 1 L-VG): das Quorum ist im Modul
  `Landesverfassung/Volksrechte` modelliert.
* § 23 (Strafen): Verwaltungsübertretung mit Geldstrafe bis 220 Euro; Strafrecht ist nicht Gegenstand dieses Moduls.
* § 25 Abs 2 bis 5 (Inkrafttreten einzelner Fassungen): nur die Fassung vom 31. Dezember 2026 ist modelliert.

-/

-- Modultabelle: §§ 1, 3, 4, 7, 10, 11, 13 bis 15, 21, 24 Burgenländisches Volksbegehrensgesetz | `beispiel_acht_wochen_grenze`, `beispiel_bestaetigung_jahreswechsel`

namespace AustrianLawLean.BgldVolksbegehrensG

open AustrianLawLean.Grundlagen

/-- § 3 Abs 2: Der Antrag muss von mindestens 2 000 Personen unterzeichnet sein. Die Zahl ist eine Tatsache aus den Antragslisten. -/
def antragsMindestzahl : Nat := 2000

/-- § 3 Abs 2: Genügt die Zahl der Unterzeichner. -/
def antragZahlReicht (unterzeichner : Nat) : Bool := decide (antragsMindestzahl ≤ unterzeichner)

/-- § 4 Abs 2 letzter Satz: Eine Bestätigung ist nur gültig, wenn sie nicht vor dem 1. Jänner des Vorjahres der Antragstellung
    erteilt wurde. -/
def bestaetigungGueltig (erteilt antrag : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le ⟨antrag.jahr - 1, 1, 1⟩ erteilt

/-- § 1 Abs 3: zehn Gemeinden mit einstimmigen (Z 1) oder 18 Gemeinden mit übereinstimmenden Beschlüssen (Z 2).
    Lesart: Die Einstimmigkeit verlangt nur Z 1; `uebereinstimmend` zählt die einstimmigen Beschlüsse mit. Die beiden Wege sind die
    Gemeindewege der Landesverfassung (Art 30 Abs 1 Bgld. L-VG, Modul `Landesverfassung/Volksrechte`). -/
def gemeindeWegErfuellt (einstimmig uebereinstimmend : Nat) : Bool :=
  let lage : AustrianLawLean.Landesverfassung.Volksrechte.Lage :=
    { gemeinden := uebereinstimmend, gemeindenEinstimmig := einstimmig }
  AustrianLawLean.Landesverfassung.Volksrechte.erreicht (.gemeinden 10 true) lage ||
    AustrianLawLean.Landesverfassung.Volksrechte.erreicht (.gemeinden 18 false) lage

/-- § 1 Abs 4 Satz 1: Die Beschlüsse müssen innerhalb von sechs Monaten beim Präsidenten des Landtages einlangen. Der Text nennt
    keinen Anfang der Frist; er ist deshalb eine Eingabe (`fristbeginn`). Ein freier letzter Tag verschiebt das Ende (§ 24). -/
def gemeindeBeschluesseRechtzeitig (fristbeginn einlangen : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le einlangen (AustrianLawLean.BgldVolksabstG.fristende (fristbeginn.plusMonate 6))

/-- § 1 Abs 4 Satz 2: Ein Gemeindevolksbegehren ist unzulässig, wenn der Gesetzesvorschlag negative finanzielle Auswirkungen hat.
    Die Wertung wird verneint, nicht als „nein“ gelesen: ist sie offen, bleibt die Zulässigkeit offen. -/
def finanzZulaessig (negativ : Wertung.Wertung) : Wertung.Wertung := Wertung.Wertung.nicht negativ

/-- § 7 Abs 1 Satz 1: Die Eintragungsfrist beträgt eine Woche. Lesart: der Beginntag zählt mit. -/
def eintragungsEnde (beginn : Grundlagen.Datum) : Grundlagen.Datum := beginn.plusTage 6

/-- § 7 Abs 1: Die Eintragungsfrist beginnt frühestens acht Wochen nach der Kundmachung und endet spätestens sechs Monate
    nach ihr. Liegt das Ende zwischen dem rechnerischen und dem auf den Werktag verschobenen Tag, ist es `offen`. -/
def eintragungsfristZulaessig (kundmachung beginn : Grundlagen.Datum) : Wertung.Wertung :=
  if !(Grundlagen.Datum.le (kundmachung.plusTage 56) beginn) then .nein
  else if Grundlagen.Datum.le (eintragungsEnde beginn) (kundmachung.plusMonate 6) then .ja
  else if Grundlagen.Datum.le (eintragungsEnde beginn) (AustrianLawLean.BgldVolksabstG.fristende (kundmachung.plusMonate 6)) then .offen
  else .nein

/-- § 7 Abs 2: Der Stichtag liegt nicht vor der Kundmachung und mindestens sechs Wochen vor dem Beginn der Eintragungsfrist. -/
def stichtagZulaessig (kundmachung stichtag beginn : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le kundmachung stichtag && Grundlagen.Datum.le (stichtag.plusTage 42) beginn

/-- § 10 Abs 1: Die Eintragungsorte sind spätestens sechs Wochen vor Beginn der Eintragungsfrist kundzumachen. -/
def eintragungsorteRechtzeitig (kundmachung beginn : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le (kundmachung.plusTage 42) beginn

/-- § 11 Abs 1: Die Eintragungslisten sind spätestens eine Woche vor Beginn der Eintragungsfrist bereitzustellen. -/
def listenRechtzeitig (bereitstellung beginn : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le (bereitstellung.plusTage 7) beginn

/-- § 15 Z 1 bis 3, § 14 Abs 4 und § 13 Abs 3: Eine Eintragung ist gültig, wenn sie von einer stimmberechtigten Person stammt, die
    Pflichtangaben und die Unterschrift enthält, die Person noch nicht eingetragen ist und die Eintragung auf einer vorschriftsmäßigen
    Eintragungsliste (§ 11) steht. Alle Eingaben sind Tatsachen. -/
def eintragungGueltig (stimmberechtigt vollstaendig schonEingetragen vorschriftsmaessigeListe : Bool) : Bool :=
  stimmberechtigt && vollstaendig && !schonEingetragen && vorschriftsmaessigeListe

/-- § 21: Die Anfechtung muss innerhalb einer Woche vom Tag der Verlautbarung nach § 19 Abs 2 an eingehen. Lesart: der
    Verlautbarungstag zählt nicht mit, der letzte Tag ist der siebte danach, ein freier Tag verschiebt ihn (§ 24). -/
def anfechtungRechtzeitig (verlautbarung eingang : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le verlautbarung eingang && Grundlagen.Datum.le eingang (AustrianLawLean.BgldVolksabstG.fristende (verlautbarung.plusTage 7))

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen: Die Acht-Wochen-Grenze liegt genau am 1. März 2027 (4. Jänner plus 56 Tage); einen Tag früher ist sie verfehlt. -/
theorem beispiel_acht_wochen_grenze :
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ = .ja ∧
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 28⟩ = .nein ∧
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 6, 28⟩ = .ja ∧
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 6, 29⟩ = .offen ∧
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 6, 30⟩ = .nein := by
  decide +kernel

/-- Der Stichtag muss sechs Wochen vor dem Beginn liegen; am Tag der Kundmachung selbst ist er zulässig, sechs Wochen minus einen Tag nicht. -/
theorem beispiel_stichtag_sechs_wochen :
    stichtagZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = true ∧
    stichtagZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 14⟩ = false ∧
    stichtagZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ ⟨2027, 2, 15⟩ = false := by
  decide

/-- Die Anfechtung endet sieben Tage nach der Verlautbarung, an einem Samstag erst am Montag. -/
theorem beispiel_anfechtung_eine_woche :
    anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧
    anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = false ∧
    anfechtungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 8⟩ = true ∧
    anfechtungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 9⟩ = false ∧
    gemeindeBeschluesseRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = true ∧
    gemeindeBeschluesseRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = false := by
  decide +kernel

/-- Gemeindeweg: zehn einstimmige oder 18 übereinstimmende Gemeinden genügen; neun einstimmige mit 17 übereinstimmenden nicht. -/
theorem beispiel_gemeindeweg :
    gemeindeWegErfuellt 10 10 = true ∧
    gemeindeWegErfuellt 9 17 = false ∧
    gemeindeWegErfuellt 9 18 = true := by
  decide

/-- Bestätigung im Jahreswechsel: Eine am 31. Dezember 2025 erteilte Bestätigung zählt für einen Antrag im Jänner 2027 nicht. -/
theorem beispiel_bestaetigung_jahreswechsel :
    bestaetigungGueltig ⟨2026, 1, 1⟩ ⟨2027, 1, 15⟩ = true ∧
    bestaetigungGueltig ⟨2025, 12, 31⟩ ⟨2027, 1, 15⟩ = false := by
  decide

/-- Eine Wertung über die negativen Auswirkungen bleibt offen, wenn sie offen ist; sie wird nicht zu „zulässig“. -/
theorem beispiel_finanz_offen :
    finanzZulaessig .offen = .offen ∧
    finanzZulaessig .ja = .nein ∧
    finanzZulaessig .nein = .ja := by
  decide

/-- Ausgewiesen: Eintragung: Eine zweite Eintragung derselben Person ist ungültig, auch wenn alle Angaben stimmen. -/
theorem beispiel_eintragung_doppelt :
    eintragungGueltig true true false true = true ∧
    eintragungGueltig true true false false = false ∧
    eintragungGueltig true true true true = false := by
  decide

/-- Der Eintragungsbeginn, der in acht Wochen liegt, verlangt eine Listenbereitstellung spätestens eine Woche vorher. -/
theorem beispiel_listen_eine_woche :
    listenRechtzeitig ⟨2027, 2, 22⟩ ⟨2027, 3, 1⟩ = true ∧
    listenRechtzeitig ⟨2027, 2, 23⟩ ⟨2027, 3, 1⟩ = false ∧
    eintragungsorteRechtzeitig ⟨2027, 1, 18⟩ ⟨2027, 3, 1⟩ = true ∧
    eintragungsorteRechtzeitig ⟨2027, 1, 19⟩ ⟨2027, 3, 1⟩ = false ∧
    antragZahlReicht 2000 = true ∧ antragZahlReicht 1999 = false := by
  decide

end AustrianLawLean.BgldVolksbegehrensG

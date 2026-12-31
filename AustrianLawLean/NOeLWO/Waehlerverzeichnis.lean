import AustrianLawLean.NOeLWO.Termine
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landwirtschaftskammer-Wahlordnung 2018: Wählerverzeichnis (§§ 16 bis 27 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026 (Gesamtfassung), CC BY 4.0.
NÖ Landwirtschaftskammer-Wahlordnung 2018 (Gesetzesnummer `20001219`): § 16 `LNO40037509`, § 17 `LNO40037510`, § 18 `LNO40063077`,
§ 19 `LNO40037512`, § 20 `LNO40037513`, § 21 `LNO40080493`, § 22 `LNO40037515`, § 24 `LNO40037517`, § 25 `LNO40037518`,
§ 27 `LNO40037520`.

Zitate (wörtlich):
* **§ 16 Abs 1:** „Der Bürgermeister oder die Bürgermeisterin hat spätestens am achtzehnten Tag nach dem Stichtag die Wahlberechtigten zu den letzten Landwirtschaftskammerwahlen in ein Wählerverzeichnis einzutragen“
* **§ 16 Abs 2 Satz 1:** „Streichungen gegenüber dem Wählerverzeichnis der letzten Wahl sind nur aus den Gründen von Hauptwohnsitz- sowie Betriebssitzverlegungen, Sterbefällen, Eigentumsänderungen an land- und forstwirtschaftlich genutzten Grundstücken und bei Vorliegen eines Wahlausschließungsgrundes zulässig.“
* **§ 16 Abs 2 Satz 2:** „sind ebenfalls zu streichen, sofern sich diese Personen nicht mehr in Schul- oder Berufsausbildung befinden oder ihre Kammerzugehörigkeit nicht auf einen anderen Tatbestand des § 4 Abs. 1 Z 1 bis 4 leg. cit. stützt“
* **§ 18 Abs 1:** „Am einundzwanzigsten Tag nach dem Stichtag ist das Wählerverzeichnis“ … „an fünf Werktagen zur öffentlichen Einsicht aufzulegen.“ Und: „Für die Einsichtnahme sind an jedem Tag mindestens vier Stunden zu bestimmen.“
* **§ 19 Abs 2:** „Die Antragsteller oder die Antragstellerinnen haben dieses Verlangen spätestens zwei Wochen vor der Auflegung des Wählerverzeichnisses zu stellen.“ Und: „Die Anmeldung verpflichtet zur Bezahlung von 50 % der voraussichtlichen Herstellungskosten.“
* **§ 20 Abs 1:** „Innerhalb von zehn Tagen ab Beginn der Einsichtsfrist kann jeder oder jede Wahlberechtigte im Sinne des § 4 Abs. 1 NÖ Landwirtschaftskammergesetz“ … „einen Berichtigungsantrag einbringen“
* **§ 20 Abs 2:** „Die Berichtigungsanträge müssen bei der Gemeindewahlbehörde noch vor Ablauf der Frist gemäß Abs. 1 einlangen.“
* **§ 20 Abs 3:** „Alle Berichtigungsanträge, auch nur mangelhaft belegte, sind von den hierzu berufenen Stellen entgegenzunehmen und weiterzuleiten.“
* **§ 20 Abs 4:** „ist mit einer Geldstrafe bis € 360,--, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche, zu bestrafen“
* **§ 21 Abs 1:** „innerhalb von 24 Stunden nach Einlangen des Antrages zu verständigen. Den Betroffenen steht es frei, binnen vier Tagen nach Zustellung der Verständigung“
* **§ 22 Abs 1:** „Über den Berichtigungsantrag hat binnen sieben Tagen nach Ablauf der Frist gemäß § 20 Abs. 1 die Gemeindewahlbehörde zu entscheiden.“
* **§ 24 Abs 1:** „binnen drei Tagen nach Zustellung der Entscheidung schriftlich Beschwerde an das Landesverwaltungsgericht erheben“
* **§ 24 Abs 4:** „Über die Beschwerde hat binnen acht Tagen nach ihrem Einlangen das Landesverwaltungsgericht“
* **§ 27 Abs 1:** „An der Wahl dürfen nur Wahlberechtigte teilnehmen, deren Namen im abgeschlossenen Wählerverzeichnis enthalten sind.“

## Geltungsbeginn

Siehe `AustrianLawLean.NOeLWO.inkraft2022`: §§ 18 und 21 sind in den Fassungen seit 8. November 2022 (§ 21 auch 1. September 2025)
modelliert; für einen Wahltag davor geben `einsichtAusreichend` und `einwendungenBis` `none`.

Fristen, die im Frühjahr 2020 liefen (COVID-19), werden nicht beurteilt: `berichtigungRechtzeitig` gibt für einen Einsichtsbeginn vor dem 1. Mai 2020
`offen`, `beschwerdeRechtzeitig` für Zustellungen davor `none`.

Die übrigen Funktionen nehmen keinen Wahltag (auch `auflageBeginn`, `berichtigungBis`, `entscheidungBis` und `abschriftVerlangenBis`, die
an § 18 anknüpfen): Sie rechnen nach der hier gelesenen Fassung.

## Befunde

* **Wahlberechtigt ohne Eintragung (`lwo_ohne_eintragung_keine_wahl`):** Nur wer im abgeschlossenen Wählerverzeichnis steht, darf
  wählen (§ 27 Abs 1).
* **Zwei Bedingungen mit „oder“ (`lwo_ausbildung_wortlaut_offen`):** § 16 Abs 2 Satz 2 knüpft die Streichung von Familienangehörigen in
  Ausbildung und von Grundwehr- und Zivildienern an zwei Bedingungen, die der Satz mit „oder“ verbindet. Liest man wörtlich „oder“, so
  wäre auch zu streichen, wer noch in Ausbildung ist, aber auf nichts anderes die Kammerzugehörigkeit stützt. Das Modell entscheidet
  nur, wo beide Lesarten übereinstimmen, sonst `offen`.
* **Mangelhafte Belege:** Auch mangelhaft belegte Berichtigungsanträge sind entgegenzunehmen (§ 20 Abs 3; im Modell die unmittelbare
  Wiedergabe des Satzes, `lwo_mangelhaft_belegt_entgegenzunehmen`).

## Annahmen (Lesarten)

(1) „Innerhalb von zehn Tagen ab Beginn der Einsichtsfrist“: Der erste Auflagetag zählt nicht mit (letzter Tag: der zehnte danach).
Zählt man ihn mit, endet die Frist einen Tag früher: `berichtigungRechtzeitig` gibt für den zehnten Tag deshalb `offen`. Der erste
Auflagetag ist Eingabe, weil § 18 Abs 1 den 21. Tag nach dem Stichtag nennt, aber Einsicht nur an Werktagen. (2) „Werktag“ ist eine Angabe je Auflagetag (Stundenzahl); welche Tage
Werktage sind, ist Sache der Eingabe. Mehr als fünf Tage nennt § 18 Abs 1 nicht (`offen`). (3) Zwei Wochen vor der Auflegung (§ 19 Abs 2) ist der
14. Tag vor dem Beginn der Auflegung, dieser Tag noch rechtzeitig.

## Nicht modelliert

§ 16 Abs 1 Sätze 1 und 3 (Zuständigkeit, Mithilfe), § 16 Abs 3 und 4 (Aufnahme auf Antrag, kein Rechtsmittel gegen Aufnahme und Streichung),
§ 16 Abs 5 und § 17 Abs 2 (Form und Zuordnung zum Sprengel), § 18 Abs 2 bis 5 (Kundmachung, Berichtigung offenbarer Unrichtigkeiten,
Datenschutz), § 19 Abs 3, § 20 Abs 3 zum Inhalt der Anträge (Ordnungsvorschriften), § 21 Abs 2, § 22 Abs 2, § 23, § 24 Abs 2, 3 und 5,
§ 25 (Abschluss und Übergabe), § 26, § 27 Abs 2 und 3 (eine Stimme, Ort der Ausübung: nur die Eintragung als Eingabe). Wer
wahlberechtigt ist, bestimmt das NÖ Landwirtschaftskammergesetz (nicht modelliert).

@nicht-modelliert p16/abs1/satz1: Zuständigkeit der Gemeinde
@nicht-modelliert p16/abs1/satz3: Mithilfe der Bezirksbauernkammer, keine Rechtsfolge
@nicht-modelliert p16/abs3: Aufnahme auf Antrag; wer wahlberechtigt ist, bestimmt das Landwirtschaftskammergesetz
@nicht-modelliert p16/abs4: kein Rechtsmittel, Verfahrensrahmen
@nicht-modelliert p16/abs5: Form und Gliederung des Verzeichnisses
@nicht-modelliert p18/abs2: Inhalt der Kundmachung
@nicht-modelliert p18/abs3: Einsichtsrecht für jede Person, keine Voraussetzung
@nicht-modelliert p18/abs4: Änderungssperre und Berichtigung offenbarer Fehler, nicht gerechnet
@nicht-modelliert p18/abs5: Datenschutzrecht
@nicht-modelliert p19/abs1: Anspruch der Parteien auf Abschriften, nur Frist und Anzahlung sind modelliert
@nicht-modelliert p19/abs2/satz3: Restkosten beim Bezug, ohne eigene Zahl
@nicht-modelliert p19/abs3: Nachträge, sinngemäß
@nicht-modelliert p20/abs3/satz1: Form und Inhalt des Antrags (Ordnungsvorschrift)
@nicht-modelliert p20/abs3/satz2: Beilagen des Antrags (Ordnungsvorschrift)
@nicht-modelliert p20/abs3/satz3: Begründung des Antrags (Ordnungsvorschrift)
@nicht-modelliert p20/abs3/satz5: Zustellungsvertretung bei mehreren Antragstellern
@nicht-modelliert p21/abs2: Geheimhaltung der Antragsteller
@nicht-modelliert p22/abs1/satz2: Verweis auf das AVG
@nicht-modelliert p22/abs2: Zustellung der Entscheidung
@nicht-modelliert p24/abs2: Verständigung der übrigen Parteien
@nicht-modelliert p24/abs3: Weiterleitung an das Landesverwaltungsgericht
@nicht-modelliert p24/abs5: sinngemäße Anwendung der §§ 20, 22 und 23
@nicht-modelliert p27/abs2: eine Stimme je Person, keine Berechnung
@nicht-modelliert p27/abs3: Ort der Ausübung; nur die Eintragung ist Eingabe

## Rechtsprechung

Im RIS (Website) gesucht am 31. Dezember 2026: Die Normsuche ‚LWKWO NÖ 2018‘ bei VfGH, VwGH und LVwG ergab keinen Treffer. Die Suche nach
Wörtern fand VfGH 23. 9. 2025, WI2/2025 (Wahlanfechtung mangels bestimmten Begehrens zurückgewiesen, keine Aussage zu den modellierten
Regeln) und LVwG NÖ 16. 1. 2015, LVwG-W-11/001-2015 (zur früheren Wahlordnung LGBl. 6050). WI-4/70 und WI-9/70 (1970) sind nicht gelesen.
Suchanfragen: `reviews/2026-12-31-noe-lwo-wahlrecht-wahlkarte.md`.
-/

-- Modultabelle: §§ 16 bis 27 NÖ LWO 2018: Wählerverzeichnis, Berichtigung, Beschwerde | `lwo_berichtigung_grenze`, `lwo_ausbildung_wortlaut_offen`, `lwo_ohne_eintragung_keine_wahl`

namespace AustrianLawLean.NOeLWO.Verzeichnis

open AustrianLawLean.Grundlagen AustrianLawLean.NOeLWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Spätester Tag, an dem das Verzeichnis anzulegen ist (§ 16 Abs 1: 18. Tag nach dem Stichtag).
    @key p16/abs1/satz2 -/
def anlegungBis (stichtag : Datum) : Datum := nachTag stichtag 18

/-- Letzter Tag, das Verzeichnis von Amts wegen zu ändern (§ 16 Abs 1: „bis einen Tag vor Beginn der Auflagefrist“). `beginn`: erster
    Tag der Auflegung.
    @key p16/abs1/satz2 -/
def amtswegigeAenderungBis (beginn : Datum) : Datum := vorWahltag beginn 1

/-- Erster Tag der Auflegung (§ 18 Abs 1: 21. Tag nach dem Stichtag). Ist dieser Tag kein Werktag, sagt der Text nicht,
    wann die Einsicht beginnt; die folgenden Fristen nehmen deshalb den tatsächlichen ersten Auflagetag als Eingabe. -/
def auflageBeginn (stichtag : Datum) : Datum := nachTag stichtag 21

/-- Genügen Zahl und Dauer der Auflagetage (§ 18 Abs 1: an fünf Werktagen, jeweils mindestens vier Stunden)? Eingabe: Einsichtsstunden
    je Auflagetag; dass es Werktage sind, wird nicht geprüft. Mehr
    als fünf Tage nennt der Text nicht (`offen`).
    @key p18/abs1 -/
def einsichtAusreichend (wahltag : Datum) (stunden : List Nat) : Option Wertung :=
  abInkraft2022 wahltag
    (if stunden.length < 5 ∨ stunden.any (fun s => decide (s < 4)) then .nein
     else if stunden.length = 5 then .ja else .offen)

/-- Der erste Grundkatalog für eine Streichung gegenüber dem Verzeichnis der letzten Wahl (§ 16 Abs 2 Satz 1). -/
inductive Streichgrund where
  | hauptwohnsitzverlegung
  | betriebssitzverlegung
  | tod
  | eigentumsaenderung
  | wahlausschliessung
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist eine Streichung aus diesem Grund zulässig (§ 16 Abs 2 Satz 1: „nur“ aus den genannten Gründen)? Für sonstige Gründe nein; die
    Streichung Familienangehöriger in Ausbildung und von Grundwehr- und Zivildienern regelt Satz 2 (`ausbildungStreichen`).
    @key p16/abs2/satz1 -/
def streichungAusGrund : Streichgrund → Bool
  | .sonstiger => false
  | _ => true

/-- § 16 Abs 2 Satz 2: Familienangehörige auf Grund land- und forstwirtschaftlicher Ausbildung sowie Grundwehr- und Zivildiener werden
    gestrichen, „sofern“ sie nicht mehr in Ausbildung sind „oder“ ihre Kammerzugehörigkeit nicht auf einen anderen Tatbestand stützen.
    Stimmen beide Lesarten („oder“, „und“) überein, entscheidet das Modell, sonst `offen`.
    @key p16/abs2/satz2 -/
def ausbildungStreichen (inAusbildung andererTatbestand : Bool) : Wertung :=
  if !inAusbildung ∧ !andererTatbestand then .ja
  else if inAusbildung ∧ andererTatbestand then .nein
  else .offen

/-- Spätester Antrag einer wahlwerbenden Partei auf Abschriften (§ 19 Abs 2: zwei Wochen vor der Auflegung).
    @key p19/abs2/satz1 -/
def abschriftVerlangenBis (beginn : Datum) : Datum := vorWahltag beginn 14

/-- Anzahlung bei der Anmeldung (§ 19 Abs 2: 50 % der voraussichtlichen Kosten in Cent). Ist der Betrag nicht in ganzen Cent teilbar, sagt
    das Gesetz keine Rundung: `none`.
    @key p19/abs2/satz2 -/
def anzahlungCent (kostenCent : Nat) : Option Nat :=
  if kostenCent % 2 = 0 then some (kostenCent / 2) else none

/-- Letzter Tag der Frist des § 20 Abs 1 (10 Tage ab Beginn der Einsichtsfrist, Lesart 1). -/
def berichtigungBis (beginn : Datum) : Datum := nachTag beginn 10

/-- Ist der Antrag rechtzeitig eingelangt (§ 20 Abs 1 und 2)? Am zehnten Tag nach dem ersten Auflagetag hängt es an der Zählweise:
    `offen`. Für einen Beginn vor dem 1. Mai 2020 `offen` (COVID-19-Unterbrechungen nicht beurteilt).
    @key p20/abs1
    @key p20/abs2 -/
def berichtigungRechtzeitig (beginn einlangen : Datum) : Wertung :=
  if Datum.lt beginn ⟨2020, 5, 1⟩ then .offen
  else if Datum.lt einlangen beginn then .nein
  else if Datum.lt einlangen (berichtigungBis beginn) then .ja
  else if einlangen = berichtigungBis beginn then .offen
  else .nein

/-- § 20 Abs 3: Ein Antrag ist entgegenzunehmen, auch wenn er mangelhaft belegt ist.
    @key p20/abs3/satz4 -/
def entgegenzunehmen (_belegeVollstaendig : Bool) : Bool := true

/-- Strafrahmen für offensichtlich mutwillige Anträge (§ 20 Abs 4): höchstens 360 Euro, ersatzweise höchstens eine Woche.
    @key p20/abs4 -/
def mutwilligStrafeZulaessig (geldCent ersatzTage : Nat) : Bool := geldCent ≤ 36000 && ersatzTage ≤ 7

/-- Verständigung der Betroffenen innerhalb von 24 Stunden (§ 21 Abs 1); Eingabe: Stunden seit dem Einlangen.
    @key p21/abs1/satz1 -/
def verstaendigungRechtzeitig (stundenSeitEinlangen : Nat) : Bool := stundenSeitEinlangen ≤ 24

/-- Letzter Tag für Einwendungen der Betroffenen (§ 21 Abs 1: vier Tage nach Zustellung der Verständigung).
    @key p21/abs1/satz2 -/
def einwendungenBis (wahltag zustellung : Datum) : Option Datum := abInkraft2022 wahltag (nachTag zustellung 4)

/-- Spätester Tag der Entscheidung der Gemeindewahlbehörde (§ 22 Abs 1: sieben Tage nach Ablauf der Frist des § 20 Abs 1), bei
    Lesart 1; zählt man den ersten Auflagetag mit, ist es ein Tag früher.
    @key p22/abs1/satz1 -/
def entscheidungBis (beginn : Datum) : Datum := nachTag (berichtigungBis beginn) 7

/-- Dasselbe Ende bei der anderen Zählweise (Lesart 1: der erste Auflagetag zählt mit): ein Tag früher.
    @key p22/abs1/satz1 -/
def entscheidungBisFrueher (beginn : Datum) : Datum := nachTag (nachTag beginn 9) 7

/-- Wer kann Beschwerde erheben (§ 24 Abs 1): Antragsteller und Betroffene, schriftlich und binnen drei Tagen nach Zustellung.
    @key p24/abs1 -/
def beschwerdeRechtzeitig (antragstellerOderBetroffen schriftlich : Bool) (zustellung einlangen : Datum) : Option Bool :=
  if Datum.lt zustellung ⟨2020, 5, 1⟩ then none
  else some (antragstellerOderBetroffen && schriftlich && rechtzeitig (nachTag zustellung 3) einlangen)

/-- Spätester Tag der Entscheidung des Landesverwaltungsgerichts (§ 24 Abs 4: acht Tage nach Einlangen).
    @key p24/abs4 -/
def gerichtEntscheidungBis (einlangen : Datum) : Datum := nachTag einlangen 8

/-- Darf teilgenommen werden (§ 27 Abs 1)? „nur Wahlberechtigte“, deren Namen im abgeschlossenen Verzeichnis stehen; beides ist nötig.
    @key p27/abs1 -/
def teilnahme (wahlberechtigt : Wertung) (imAbgeschlossenenVerzeichnis : Bool) : Wertung :=
  if imAbgeschlossenenVerzeichnis then wahlberechtigt else .nein

/-- Ohne Eintragung im abgeschlossenen Verzeichnis keine Teilnahme. -/
theorem lwo_ohne_eintragung_keine_wahl :
    teilnahme .ja false = .nein ∧ teilnahme .ja true = .ja ∧ teilnahme .nein true = .nein ∧ teilnahme .offen true = .offen := by
  decide

/-- Stichtag 4. Dezember 2029: Anlegung bis 22. Dezember; der 21. Tag ist der Christtag. Wird ab Donnerstag, 27. Dezember, aufgelegt, sind
    Abschriften bis 13. Dezember zu verlangen, Änderungen von Amts wegen bis 26. Dezember möglich. Berichtigungen sind sicher bis
    5. Jänner 2030 einzubringen (der 6. ist je nach Zählweise offen), zu entscheiden ist je nach Zählweise bis 12. oder 13. Jänner. -/
theorem lwo_beispiel_termine :
    anlegungBis ⟨2029, 12, 4⟩ = ⟨2029, 12, 22⟩ ∧ auflageBeginn ⟨2029, 12, 4⟩ = ⟨2029, 12, 25⟩ ∧
      abschriftVerlangenBis ⟨2029, 12, 27⟩ = ⟨2029, 12, 13⟩ ∧ amtswegigeAenderungBis ⟨2029, 12, 27⟩ = ⟨2029, 12, 26⟩ ∧
      berichtigungBis ⟨2029, 12, 27⟩ = ⟨2030, 1, 6⟩ ∧ entscheidungBis ⟨2029, 12, 27⟩ = ⟨2030, 1, 13⟩ ∧
      entscheidungBisFrueher ⟨2029, 12, 27⟩ = ⟨2030, 1, 12⟩ := by
  decide +kernel

/-- Grenze der Berichtigungsfrist bei Auflegung ab 27. Dezember: am neunten Tag ja, am zehnten offen (Zählweise), danach und vor Beginn
    der Einsicht nein. -/
theorem lwo_berichtigung_grenze :
    berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2030, 1, 5⟩ = .ja ∧
      berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2030, 1, 6⟩ = .offen ∧
      berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2030, 1, 7⟩ = .nein ∧
      berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2029, 12, 26⟩ = .nein := by
  decide +kernel

/-- Fünf Tage zu je vier Stunden genügen; drei Stunden an einem Tag oder nur vier Tage nicht, sechs Tage sind offen. -/
theorem lwo_einsicht_grenzen :
    einsichtAusreichend ⟨2030, 3, 3⟩ [4, 4, 4, 4, 4] = some .ja ∧
      einsichtAusreichend ⟨2030, 3, 3⟩ [4, 4, 3, 4, 4] = some .nein ∧
      einsichtAusreichend ⟨2030, 3, 3⟩ [4, 4, 4, 4] = some .nein ∧
      einsichtAusreichend ⟨2030, 3, 3⟩ [4, 4, 4, 4, 4, 4] = some .offen ∧
      einsichtAusreichend ⟨2022, 3, 6⟩ [4, 4, 4, 4, 4] = none := by
  decide +kernel

/-- Die beiden Lesarten des § 16 Abs 2 Satz 2 gehen nur bei genau einer erfüllten Bedingung auseinander; dort `offen`. -/
theorem lwo_ausbildung_wortlaut_offen :
    ausbildungStreichen false false = .ja ∧ ausbildungStreichen true true = .nein ∧
      ausbildungStreichen true false = .offen ∧ ausbildungStreichen false true = .offen := by
  decide

/-- Nur die fünf genannten Gründe (§ 16 Abs 2 Satz 1). -/
theorem lwo_streichgruende :
    streichungAusGrund .tod = true ∧ streichungAusGrund .wahlausschliessung = true ∧ streichungAusGrund .sonstiger = false := by
  decide

/-- Ein mangelhaft belegter Antrag ist wie ein vollständiger entgegenzunehmen (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem lwo_mangelhaft_belegt_entgegenzunehmen : entgegenzunehmen false = entgegenzunehmen true := rfl

/-- Grenzen: 360 Euro und eine Woche sind zulässig, ein Cent und ein Tag mehr nicht. -/
theorem lwo_mutwillig_grenze :
    mutwilligStrafeZulaessig 36000 7 = true ∧ mutwilligStrafeZulaessig 36001 7 = false ∧
      mutwilligStrafeZulaessig 36000 8 = false := by
  decide

/-- Die Anzahlung ist die Hälfte; bei einer ungeraden Centzahl sagt das Gesetz keine Rundung. -/
theorem lwo_anzahlung : anzahlungCent 10000 = some 5000 ∧ anzahlungCent 10001 = none := by
  decide

/-- Verständigung innerhalb von 24 Stunden, nicht mehr in der 25. -/
theorem lwo_verstaendigung : verstaendigungRechtzeitig 24 = true ∧ verstaendigungRechtzeitig 25 = false := by
  decide

/-- Beschwerde: am dritten Tag nach Zustellung schriftlich rechtzeitig, am vierten nicht, mündlich nicht; die Frist kann auf ein
    Wochenende fallen (Zustellung Donnerstag, 3. Jänner 2030, letzter Tag Sonntag, 6. Jänner, ein Feiertag). -/
theorem lwo_beschwerde_grenze :
    beschwerdeRechtzeitig true true ⟨2030, 1, 3⟩ ⟨2030, 1, 6⟩ = some true ∧
      beschwerdeRechtzeitig true true ⟨2030, 1, 3⟩ ⟨2030, 1, 7⟩ = some false ∧
      beschwerdeRechtzeitig true false ⟨2030, 1, 3⟩ ⟨2030, 1, 4⟩ = some false ∧
      beschwerdeRechtzeitig false true ⟨2030, 1, 3⟩ ⟨2030, 1, 4⟩ = some false ∧
      beschwerdeRechtzeitig true true ⟨2020, 3, 20⟩ ⟨2020, 3, 23⟩ = none := by
  decide +kernel

/-- Gericht: acht Tage nach Einlangen der Beschwerde; Einwendungen: vier Tage nach Zustellung. -/
theorem lwo_gericht_und_einwendungen :
    gerichtEntscheidungBis ⟨2030, 1, 7⟩ = ⟨2030, 1, 15⟩ ∧
      einwendungenBis ⟨2030, 3, 3⟩ ⟨2029, 12, 28⟩ = some ⟨2030, 1, 1⟩ ∧
      einwendungenBis ⟨2022, 3, 6⟩ ⟨2022, 1, 3⟩ = none := by
  decide +kernel

end AustrianLawLean.NOeLWO.Verzeichnis

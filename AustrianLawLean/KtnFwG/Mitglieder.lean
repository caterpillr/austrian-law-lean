import AustrianLawLean.KtnFwG.Dienstpflicht
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Feuerwehrgesetz 2021: Aufnahme, Jugendgruppe, Ruhen und Ende der Mitgliedschaft, Kommandantenwahl

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Feuerwehrgesetz 2021 (K-FWG 2021, LGBl. Nr. 32/2021; Gesetzesnummer 20000381), Gesamtfassung
abgerufen am 25. Dezember 2026, letzte Änderung LGBl. Nr. 53/2025. Dokumente: § 7 `LKT40015518`, § 8 `LKT40015519`,
§ 10 `LKT40020511`, § 11 `LKT40020512`, § 57 `LKT40015568`, § 59 `LKT40015570`, § 65 `LKT40015576`,
§ 74 `LKT40015585`, § 75 `LKT40015586`.

## Geltungsbeginn

§§ 7 bis 9 gelten seit 1. April 2021; §§ 10 und 11 in der modellierten Fassung seit 1. August 2025 (LGBl. Nr. 53/2025),
der Wahlabschnitt (7. Abschnitt) seit 1. Jänner 2022 (§ 75 Abs 2). Die Funktionen mit Stichtag geben für frühere Tage
`none` (`jugendAlter` vor dem 1. April 2021 `offen`). Bis 31. Juli 2025 durften Jugendliche erst ab dem vollendeten 10. Lebensjahr in die Jugendgruppe aufgenommen
werden (die Landesregierung konnte das Alter durch Verordnung senken); § 10 Abs 2 unterschied sich nur im Verweis.
Wer beim Inkrafttreten Kommandant war, gilt als gewählt (§ 74 Abs 1). Vor dem 1. August 2025 bestellte Führungskräfte der
Jugendgruppe hatten die Strafregisterbescheinigung binnen sechs Monaten vorzulegen (Art. II Abs 3 zu LGBl. Nr. 53/2025).

Verglichen am 25. Dezember 2026 mit den Fassungen vom 31. Juli 2025: § 10 erhielt nur einen Klammerverweis; die Funktionen
ohne Stichtag bilden Regeln ab, die seit dem 1. April 2021 unverändert sind, die des Wahlabschnitts seit dem
1. Jänner 2022. Das frühere Gesetz (1990) ist nicht modelliert.

**§ 8 Abs 2 Z 3 K-FWG 2021 (Auszug):** „… zu einer mehr als einjährigen Freiheitsstrafe rechtskräftig verurteilt worden
ist; dieser Ausschluss endet nach fünf Jahren; die Frist beginnt, sobald die Strafe vollstreckt ist …“
**§ 11 Abs 3 K-FWG 2021 (Auszug):** „In die Feuerwehrjugendgruppe dürfen Jugendliche vom vollendeten sechsten bis zum
vollendeten 15. Lebensjahr aufgenommen werden …“
**§ 57 Abs 3 K-FWG 2021 (Auszug):** „… darf eine Wahl nach Ablauf einer halben Stunde auch dann durchgeführt werden,
wenn mindestens ein Drittel der wahlberechtigten Mitglieder anwesend ist.“

## Lesarten

* **Fünf Jahre:** Der Ausschluss besteht noch am Tag fünf Jahre nach dem Fristbeginn (§ 902 ABGB analog) und endet mit
  dessen Ablauf.
* **„das 65. Lebensjahr noch nicht überschritten“ (§ 59 Abs 2 Z 1):** wie bei der Altersgrenze der Aufnahme offen beim
  Alter 65.
* **Altersrahmen der Jugendgruppe (§ 11 Abs 3, „vom vollendeten sechsten bis zum vollendeten 15. Lebensjahr“):** „bis zum vollendeten 15.“ schließt das Alter 14 ein und ab Vollendung des 15.
  aus; § 10 Abs 3 lässt die Jugendmitgliedschaft mit Vollendung des 15. enden.

## Nicht modelliert

* § 59 Abs 6 (Ausscheiden aus der Funktion beim Verlust der Wählbarkeit).
* § 11 Abs 3 Eignung und Satz 2 (§ 8 Abs 2 bis 4 gelten in gleicher Weise; `jugendAlter` prüft nur das Alter).
* § 59 Abs 1 zweiter Wahlgang, § 59 Abs 5 außer Satz 2 (`KtnFwG.Funktionen`).
* § 8 Abs 4 (Strafregisternachweis), § 9 Abs 3 bis 5, § 11 Abs 4 und 5,
  §§ 56, 58 (Wahlabschnitt, Funktionsperiode bis zur nächsten Wahl), 60, 66. §§ 61 bis 64: `KtnFwG.Funktionen`.
* Welche Gründe „sonstige schwerwiegende Gründe“ sind (§§ 10 Abs 2, 65 Abs 2), ob Lehrgänge „erforderlich“ sind.

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 (Entscheidungstexte, Suchworte ‚Kärntner Feuerwehrgesetz‘ oder ‚K-FWG‘: VwGH 4,
LVwG 5, ordentliche Gerichte 1, VfGH 0 Treffer). Gelesen und einschlägig:

* LVwG Kärnten KLVwG-76/16/2026, 24. Juli 2026: Heimliche Tonaufnahmen von Kameraden im Rüsthaus sind ein schwerwiegender
  Grund nach § 10 Abs 2; der Ausschluss wurde bestätigt. Welche Gründe schwerwiegend sind, bleibt im Modell Wertung
  (`ausschlussGrundVorliegt`).
* Die weiteren Entscheidungen zum Ausschluss (LVwG Kärnten 2017, VwGH Ra 2020/03/0170 und 94/01/0745) ergingen zu den
  früheren Kärntner Feuerwehrgesetzen und werden nicht übertragen.

Zu §§ 8, 11, 57, 59 und 65 ergaben die Abfragen keine auslegende Entscheidung; das Modell folgt dort dem Wortlaut.

## Befunde

* **Jugendgruppe ab sechs statt ab zehn (`jugend_neu_alt`):** die Fassung seit 1. August 2025 lässt Sechsjährige zu.
* **Nach der halben Stunde genügt ein Drittel (`wahlversammlung_drittel`).**
-/

-- Modultabelle: §§ 7, 8, 10, 11, 57, 59, 65 K-FWG 2021 (Aufnahme, Probejahr, Jugendgruppe, Ruhen und Ende, Kommandantenwahl) | `aufnahme_beispiele_ktn`, `jugend_neu_alt`, `wahlversammlung_drittel`

namespace AustrianLawLean.KtnFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnFwG.Dienstpflicht

/-- § 75 Abs 1: Geltungsbeginn des Gesetzes. -/
def giltAb : Datum := ⟨2021, 4, 1⟩

/-- LGBl. Nr. 53/2025: Geltungsbeginn der Fassung der §§ 10, 11, 28 und 31. -/
def giltAbNovelle2025 : Datum := ⟨2025, 8, 1⟩

/-- § 75 Abs 2: Geltungsbeginn des Wahlabschnitts. -/
def giltAbWahlen : Datum := ⟨2022, 1, 1⟩

/-! ## Ausschluss wegen Verurteilung (§ 8 Abs 2 Z 3 und Abs 3) -/

/-- Eine rechtskräftige Verurteilung durch ein ordentliches Gericht. -/
structure Verurteilung where
  vorsatz : Bool
  /-- Freiheitsstrafe in vollen Monaten; „mehr als einjährig“ ist mehr als 12 Monate. -/
  monate : Nat
  zusatzTage : Nat
  /-- Die Strafe ist bedingt nachgesehen (Abs 3 Satz 2). -/
  bedingt : Bool
  /-- Die bedingte Nachsicht ist rechtskräftig widerrufen (Abs 3 Satz 3). -/
  widerrufen : Bool
  /-- Rechtsfolgen ausgeschlossen, erloschen oder nachgesehen (Abs 3 Satz 1). -/
  rechtsfolgenWeg : Bool
  /-- Beginn der Fünfjahresfrist: die Strafe ist vollstreckt und mit Freiheitsentziehung verbundene vorbeugende
  Maßnahmen sind vollzogen oder weggefallen (bei Verbüßung nur durch Anrechnung der Vorhaft die Rechtskraft); `none`,
  solange das nicht so ist. -/
  fristBeginn : Option Datum
  deriving DecidableEq, Repr

/-- § 8 Abs 2 Z 3 und Abs 3: Schließt die Verurteilung am `stichtag` von der Aufnahme aus? Bei bedingter Nachsicht nur
nach dem Widerruf. Der Widerruf lässt den Ausschluss eintreten; wann er endet, bestimmt die Frist der Z 3. Eine
teilbedingte Nachsicht ist mit den Eingaben nicht darstellbar und nicht modelliert (`bedingt` meint die ganze Strafe). -/
def schliesstAus (v : Verurteilung) (stichtag : Datum) : Bool :=
  v.vorsatz && (decide (12 < v.monate) || (v.monate == 12 && decide (0 < v.zusatzTage))) &&
    !v.rechtsfolgenWeg && (!v.bedingt || v.widerrufen) &&
    (match v.fristBeginn with
      | none => true
      | some b => Datum.le stichtag (Datum.plusJahre b 5))

/-! ## Aufnahme auf Probe (§ 8) -/

structure Bewerber where
  alter : Nat
  eignung : Wertung := .offen
  hauptwohnsitzGemeinde : Bool
  /-- § 8 Abs 5: ein Wohnsitz (auch Nebenwohnsitz) in der Gemeinde. -/
  wohnsitzGemeinde : Bool
  wohnsitzAngrenzend : Bool
  rechtmaessigInOesterreich : Bool
  deutschAusreichend : Wertung := .offen
  verurteilungen : List Verurteilung
  zustimmungVertreter : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 2, Abs 2 Z 1 und Abs 5: die Wohnsitzvoraussetzung. Hat die Feuerwehr mindestens 20 Mitglieder mit
Hauptwohnsitz in der Gemeinde, genügt ein Wohnsitz in der Gemeinde oder in einer angrenzenden Gemeinde; die Voraussetzung
des rechtmäßigen Aufenthalts bleibt. -/
def wohnsitzErfuellt (b : Bewerber) (mitgliederMitHauptwohnsitz : Nat) : Bool :=
  b.rechtmaessigInOesterreich &&
    (b.hauptwohnsitzGemeinde ||
      (decide (20 ≤ mitgliederMitHauptwohnsitz) && (b.wohnsitzGemeinde || b.wohnsitzAngrenzend)))

/-- § 8 Abs 1 und 2: Darf die Person am `stichtag` auf Probe aufgenommen werden? Alter nach `ktnAufnahme`, bei
Minderjährigen die ausdrückliche Zustimmung des gesetzlichen Vertreters. Vor dem 1. April 2021 `none`. -/
def aufnahme (b : Bewerber) (mitgliederMitHauptwohnsitz : Nat) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else
  some (Wertung.und (ktnAufnahme b.alter) (Wertung.und b.eignung (Wertung.und
    (Wertung.ofBool (wohnsitzErfuellt b mitgliederMitHauptwohnsitz &&
      !b.verurteilungen.any (fun v => schliesstAus v stichtag) && (decide (18 ≤ b.alter) || b.zustimmungVertreter)))
    b.deutschAusreichend)))

/-- § 7 Abs 3: Nach Ablauf eines Jahres wird das Probemitglied aktiv, wenn die Ausbildung erfolgreich abgeschlossen ist.
Wer schon aktives Mitglied einer Betriebs-, Berufs- oder Freiwilligen Feuerwehr war, beginnt mit der Aufnahme als
aktives Mitglied. Vor dem 1. April 2021 `none`. -/
def aktivAb (aufnahme stichtag : Datum) (ausbildungAbgeschlossen schonAktivGewesen : Bool) : Option Bool :=
  if Datum.lt stichtag giltAb then none else
  some ((schonAktivGewesen && Datum.le aufnahme stichtag) || (ausbildungAbgeschlossen && Datum.lt (Datum.plusJahre aufnahme 1) stichtag))

/-! ## Feuerwehrjugendgruppe (§ 11) -/

/-- § 11 Abs 3 seit 1. August 2025: Aufnahme vom vollendeten 6. bis zum vollendeten 15. Lebensjahr; vorher ab dem
vollendeten 10., mit offener Verordnungssenkung (`offen` unter 10). -/
def jugendAlter (alter : Nat) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then .offen
  else if Datum.lt stichtag giltAbNovelle2025 then
    (if 15 ≤ alter then .nein else if 10 ≤ alter then .ja else .offen)
  else Wertung.ofBool (decide (6 ≤ alter) && decide (alter < 15))

/-- § 11 Abs 4a: Zur Führung der Jugendgruppe ungeeignet ist, wer wegen einer nach § 2 Abs 1a erster Satz
Strafregistergesetz 1968 gekennzeichneten Tat verurteilt ist. Vor der Novelle 2025 gab es den Ausschluss nicht. Gibt nach
dem Stichtag die Eingabe zurück (ausgewiesen). `some false` heißt nur, dass dieser Ausschluss nicht vorliegt, nicht
dass die Person geeignet ist (§ 11 Abs 4 Z 3 verlangt mehr). -/
def leiterUngeeignet (gekennzeichneteVerurteilung : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAbNovelle2025 then none else some gekennzeichneteVerurteilung

/-- § 11 Abs 6: Der Gemeinderat **kann** die Bewilligung widerrufen, wenn die Mitgliederzahl während mehr als sechs
Monaten unter vier liegt oder die Voraussetzungen des Abs 4 Z 1 oder 3 wegfallen. `true` ist eine Befugnis. Vor dem
1. August 2025 **musste** widerrufen werden. Gezählt werden angefangene Monate: sechs Monate und ein Tag sind sieben. -/
def widerrufMoeglich (mitglieder angefangeneMonateUnterVier : Nat) (voraussetzungenWeg : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAbNovelle2025 then none
  else some (voraussetzungenWeg || (decide (mitglieder < 4) && decide (6 < angefangeneMonateUnterVier)))

/-! ## Ruhen und Ende (§ 10) -/

/-- § 10 Abs 1: Die Mitgliedschaft ruht „während der Dauer eines strafgerichtlichen Verfahrens“, ab der Zustellung der
Anklageschrift, wenn die Tat mit einer Mindeststrafe von einem Jahr (12 Monate) bedroht ist. `verfahrenAnhaengig`
heißt: das Verfahren ist noch nicht beendet. -/
def ruht (mindeststrafeMonate : Nat) (anklageZugestellt verfahrenAnhaengig : Bool) : Bool :=
  anklageZugestellt && verfahrenAnhaengig && decide (12 ≤ mindeststrafeMonate)

inductive Endgrund where
  | austritt
  | ausschlussRechtskraeftig
  /-- rechtskräftige Verurteilung nach einem Ruhen. -/
  | verurteilungNachRuhen
  /-- nur Jugendgruppe: Vollendung des 15. Lebensjahres. -/
  | jugendFuenfzehn
  /-- nur Jugendgruppe: Widerruf der Bewilligung. -/
  | jugendWiderruf
  deriving DecidableEq, Repr

structure Mitgliedslage where
  jugendgruppe : Bool
  alter : Nat
  ausgetreten : Bool
  ausschlussRechtskraeftig : Bool
  verurteiltRechtskraeftig : Bool
  ruhteWegenAnklage : Bool
  bewilligungWiderrufen : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 3: die zutreffenden Gründe des Endes der Mitgliedschaft (leer: keiner der modellierten). -/
def endgruende (l : Mitgliedslage) : List Endgrund :=
  (if l.ausgetreten then [.austritt] else []) ++
  (if l.ausschlussRechtskraeftig then [.ausschlussRechtskraeftig] else []) ++
  (if l.verurteiltRechtskraeftig && l.ruhteWegenAnklage then [.verurteilungNachRuhen] else []) ++
  (if l.jugendgruppe && decide (15 ≤ l.alter) then [.jugendFuenfzehn] else []) ++
  (if l.jugendgruppe && l.bewilligungWiderrufen then [.jugendWiderruf] else [])

/-- § 10 Abs 2 Satz 2: Wurde ein Kommandant aus sonstigen schwerwiegenden Gründen nach § 65 Abs 2 abberufen, ist er
auszuschließen (Pflicht). Gibt die Eingabe zurück (ausgewiesen). -/
def ausschlussPflicht (abberufenAusSchwerwiegendemGrund : Bool) : Bool := abberufenAusSchwerwiegendemGrund

/-- § 10 Abs 2 Satz 1: Die notwendige Voraussetzung des Ausschlusses („nur … wenn“): ein hervorgekommenes
Aufnahmehindernis nach § 8 Abs 2, 3 oder 5 (Hauptwohnsitz und Abs 5 nur, soweit sie Aufnahmevoraussetzung waren) oder
ein sonstiger schwerwiegender Grund. `ja` heißt nur, dass ausgeschlossen werden darf, nicht, dass es muss. -/
def ausschlussGrundVorliegt (aufnahmehindernisHervorgekommen : Bool) (schwerwiegenderGrund : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool aufnahmehindernisHervorgekommen) schwerwiegenderGrund

/-! ## Kommandantenwahl (§§ 57, 59, 65) -/

/-- § 57 Abs 3: Die Wahl darf durchgeführt werden, wenn mehr als die Hälfte anwesend ist, nach einer halben Stunde auch
bei mindestens einem Drittel; sonst neu auszuschreiben. Mehr Anwesende als Wahlberechtigte: `none`. -/
def wahlDurchfuehrbar (wahlberechtigte anwesende : Nat) (nachHalberStunde : Bool) : Option Bool :=
  if wahlberechtigte < anwesende then none
  else some (decide (wahlberechtigte < 2 * anwesende) || (nachHalberStunde && decide (wahlberechtigte ≤ 3 * anwesende)))

/-- § 59 Abs 1 Satz 1: im ersten Wahlgang gewählt ist, wer mehr als die Hälfte der Stimmen der anwesenden
Wahlberechtigten erhält. -/
def gewaehltErsterGang (stimmen anwesende : Nat) : Bool := decide (anwesende < 2 * stimmen)

/-- § 59 Abs 2 Z 1: das 18. vollendet, das 65. noch nicht überschritten (beim Alter 65 offen). -/
def waehlbarAlter (alter : Nat) : Wertung :=
  if alter < 18 then .nein else if alter < 65 then .ja else if alter = 65 then .offen else .nein

/-- § 59 Abs 2 und 3: Wählbarkeit zum Ortsfeuerwehrkommandanten. Die dreijährige Mitgliedschaft entfällt bei der
erstmaligen Wahl nach der Bildung der Feuerwehr; Folgeausbildungen nur, wo für die Wiederwahl erforderlich. -/
def waehlbarKommandant (aktiv : Bool) (alter mitgliedsjahre : Nat) (lehrgaenge ausgeschlossen erstmaligeWahl
    folgeausbildungFehlt : Bool) (wahltag : Datum) : Option Wertung :=
  if Datum.lt wahltag giltAbWahlen then none else
  some (Wertung.und (Wertung.ofBool (aktiv && (erstmaligeWahl || decide (3 ≤ mitgliedsjahre)) && lehrgaenge &&
    !ausgeschlossen && !folgeausbildungFehlt)) (waehlbarAlter alter))

/-- § 65 Abs 1: Misstrauensvotum mit zwei Dritteln der abgegebenen Stimmen bei mindestens der Hälfte der
Stimmberechtigten. Unmögliche Zahlen (mehr Ja als abgegeben, mehr abgegeben als Anwesende, mehr Anwesende als
Stimmberechtigte): `none`. -/
def misstrauenAusgesprochen (stimmberechtigte anwesende ja abgegeben : Nat) : Option Bool :=
  if abgegeben < ja || anwesende < abgegeben || stimmberechtigte < anwesende then none
  else some (decide (stimmberechtigte ≤ 2 * anwesende) && decide (2 * abgegeben ≤ 3 * ja) && decide (0 < abgegeben))

/-- § 65 Abs 1 letzter Satz: Einberufung, wenn mindestens ein Drittel der Wahlberechtigten dies verlangt. -/
def einberufungVerlangt (wahlberechtigte verlangende : Nat) : Bool := decide (wahlberechtigte ≤ 3 * verlangende)

inductive Nachwahl where
  /-- § 65 Abs 3: ordentliche Nachwahl, Ausschreibung so, dass sie binnen acht Wochen durchgeführt werden kann. -/
  | ordentlichBinnenWochen (wochen : Nat)
  /-- § 65 Abs 4: endet der Wahlabschnitt innerhalb eines Jahres, vereinfachte Nachwahl durch den Feuerwehrausschuss. -/
  | vereinfachtBinnenWochen (wochen : Nat)
  deriving DecidableEq, Repr

/-- § 65 Abs 3 und 4: Art und Frist der Nachwahl nach dem Ausscheiden am `ausscheiden`, wenn der Wahlabschnitt am
`abschnittsende` endet. Vor dem 1. Jänner 2022 (§ 75 Abs 2) und bei einem Abschnittsende vor dem Ausscheiden `none`. -/
def nachwahl (ausscheiden abschnittsende : Datum) : Option Nachwahl :=
  if Datum.lt ausscheiden giltAbWahlen || Datum.lt abschnittsende ausscheiden then none
  else if Datum.le abschnittsende (Datum.plusJahre ausscheiden 1) then some (.vereinfachtBinnenWochen 4)
  else some (.ordentlichBinnenWochen 8)

/-! ## Sätze -/

/-- **Fünf Jahre nach der Vollstreckung:** am Jahrestag noch ausgeschlossen, am Tag danach nicht; solange nicht
vollstreckt, immer ausgeschlossen. -/
theorem ausschluss_fuenf_jahre :
    schliesstAus ⟨true, 18, 0, false, false, false, some ⟨2021, 6, 1⟩⟩ ⟨2026, 6, 1⟩ = true ∧
    schliesstAus ⟨true, 18, 0, false, false, false, some ⟨2021, 6, 1⟩⟩ ⟨2026, 6, 2⟩ = false ∧
    schliesstAus ⟨true, 18, 0, false, false, false, none⟩ ⟨2040, 1, 1⟩ = true := by decide

/-- Grenze „mehr als einjährig“ und bedingte Nachsicht. -/
theorem ausschluss_grenzen_ktn :
    schliesstAus ⟨true, 12, 0, false, false, false, none⟩ ⟨2026, 1, 1⟩ = false ∧
    schliesstAus ⟨true, 12, 1, false, false, false, none⟩ ⟨2026, 1, 1⟩ = true ∧
    schliesstAus ⟨false, 36, 0, false, false, false, none⟩ ⟨2026, 1, 1⟩ = false ∧
    schliesstAus ⟨true, 18, 0, true, false, false, none⟩ ⟨2026, 1, 1⟩ = false ∧
    schliesstAus ⟨true, 18, 0, true, true, false, none⟩ ⟨2026, 1, 1⟩ = true ∧
    schliesstAus ⟨true, 18, 0, false, false, true, none⟩ ⟨2026, 1, 1⟩ = false := by decide

private def muster : Bewerber := ⟨30, .ja, true, true, false, true, .ja, [], false⟩

/-- Die Voraussetzungen der Aufnahme: jede fehlende schließt aus, die offene Altersgrenze 60 bleibt `offen`. -/
theorem aufnahme_beispiele_ktn :
    aufnahme muster 5 ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with alter := 17 } 5 ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with alter := 17, zustimmungVertreter := true } 5 ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with alter := 60 } 5 ⟨2026, 1, 1⟩ = some .offen ∧
    aufnahme { muster with hauptwohnsitzGemeinde := false } 19 ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with hauptwohnsitzGemeinde := false } 20 ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with hauptwohnsitzGemeinde := false, wohnsitzGemeinde := false, wohnsitzAngrenzend := true } 19
      ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with hauptwohnsitzGemeinde := false, wohnsitzGemeinde := false, wohnsitzAngrenzend := true } 20
      ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with hauptwohnsitzGemeinde := false, wohnsitzGemeinde := false } 20 ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with deutschAusreichend := .nein } 5 ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme muster 5 ⟨2021, 3, 31⟩ = none := by decide

/-- Probejahr: erst nach Ablauf eines Jahres aktiv, frühere Aktive sofort. -/
theorem probejahr_grenze :
    aktivAb ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ true false = some false ∧ aktivAb ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ true false = some true ∧
    aktivAb ⟨2025, 3, 1⟩ ⟨2030, 1, 1⟩ false false = some false ∧
    aktivAb ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ false true = some true ∧ aktivAb ⟨2015, 3, 1⟩ ⟨2016, 3, 2⟩ true false = none := by
  decide

/-- **Ab sechs statt ab zehn:** seit 1. August 2025 dürfen Sechsjährige in die Jugendgruppe, davor war unter zehn nur mit
einer Verordnung möglich; 15 Jahre ist in beiden Fassungen zu alt. -/
theorem jugend_neu_alt :
    jugendAlter 6 ⟨2025, 8, 1⟩ = .ja ∧ jugendAlter 6 ⟨2025, 7, 31⟩ = .offen ∧ jugendAlter 10 ⟨2025, 7, 31⟩ = .ja ∧
    jugendAlter 5 ⟨2026, 1, 1⟩ = .nein ∧ jugendAlter 14 ⟨2026, 1, 1⟩ = .ja ∧ jugendAlter 15 ⟨2026, 1, 1⟩ = .nein ∧
    jugendAlter 15 ⟨2025, 7, 31⟩ = .nein := by decide

example : leiterUngeeignet true ⟨2026, 1, 1⟩ = some true ∧ leiterUngeeignet true ⟨2025, 1, 1⟩ = none ∧
    widerrufMoeglich 3 7 false ⟨2026, 1, 1⟩ = some true ∧ widerrufMoeglich 3 6 false ⟨2026, 1, 1⟩ = some false ∧
    widerrufMoeglich 4 12 false ⟨2026, 1, 1⟩ = some false ∧ widerrufMoeglich 10 0 true ⟨2026, 1, 1⟩ = some true := by
  decide

/-- Ruhen erst mit Zustellung und ab einem Jahr Mindeststrafe; die Verurteilung beendet nur nach einem Ruhen. -/
theorem ruhen_ende :
    ruht 12 true true = true ∧ ruht 11 true true = false ∧ ruht 24 false true = false ∧ ruht 12 true false = false ∧
    endgruende ⟨false, 30, false, false, true, false, false⟩ = [] ∧
    endgruende ⟨false, 30, false, false, true, true, false⟩ = [.verurteilungNachRuhen] ∧
    endgruende ⟨false, 30, true, true, false, false, false⟩ = [.austritt, .ausschlussRechtskraeftig] ∧
    endgruende ⟨true, 15, false, false, false, false, false⟩ = [.jugendFuenfzehn] ∧
    endgruende ⟨true, 14, false, false, false, false, true⟩ = [.jugendWiderruf] := by decide

example : ausschlussPflicht true = true ∧ ausschlussPflicht false = false := by decide

/-- **Ein Drittel genügt nach der halben Stunde:** bei 30 Wahlberechtigten 10, davor mindestens 16. -/
theorem wahlversammlung_drittel :
    wahlDurchfuehrbar 30 16 false = some true ∧ wahlDurchfuehrbar 30 15 false = some false ∧
    wahlDurchfuehrbar 30 10 true = some true ∧ wahlDurchfuehrbar 30 9 true = some false ∧
    wahlDurchfuehrbar 30 30 false = some true ∧ wahlDurchfuehrbar 30 31 false = none := by decide

/-- Ohne halbe Stunde genügt genau die Hälfte nicht (mehr als die Hälfte). -/
theorem haelfte_genuegt_nicht_ktn (n : Nat) : wahlDurchfuehrbar (2 * n) n false = some false := by
  unfold wahlDurchfuehrbar
  have h : ¬ 2 * n < n := by omega
  simp [h]

example : wahlDurchfuehrbar (2 * 7) 7 false = some false := by decide

example : gewaehltErsterGang 11 20 = true ∧ gewaehltErsterGang 10 20 = false := by decide

theorem kommandant_grenzen_ktn :
    waehlbarKommandant true 40 3 true false false false ⟨2027, 1, 1⟩ = some .ja ∧
    waehlbarKommandant true 40 2 true false false false ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbarKommandant true 40 0 true false true false ⟨2027, 1, 1⟩ = some .ja ∧
    waehlbarKommandant true 17 5 true false false false ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbarKommandant true 65 9 true false false false ⟨2027, 1, 1⟩ = some .offen ∧
    waehlbarKommandant true 66 9 true false false false ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbarKommandant true 40 5 true true false false ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbarKommandant true 40 5 true false false false ⟨2021, 12, 31⟩ = none := by decide

theorem misstrauen_grenzen :
    misstrauenAusgesprochen 30 15 10 15 = some true ∧ misstrauenAusgesprochen 30 14 14 14 = some false ∧
    misstrauenAusgesprochen 30 15 9 15 = some false ∧ misstrauenAusgesprochen 30 15 16 15 = none ∧
    misstrauenAusgesprochen 30 15 10 16 = none ∧ misstrauenAusgesprochen 30 31 20 30 = none ∧
    misstrauenAusgesprochen 30 30 20 30 = some true ∧ misstrauenAusgesprochen 30 15 1 1 = some true ∧
    misstrauenAusgesprochen 30 15 0 0 = some false ∧ einberufungVerlangt 30 10 = true ∧ einberufungVerlangt 30 9 = false := by
  decide

theorem nachwahl_grenzen :
    nachwahl ⟨2026, 5, 1⟩ ⟨2027, 5, 1⟩ = some (.vereinfachtBinnenWochen 4) ∧
    nachwahl ⟨2026, 5, 1⟩ ⟨2027, 5, 2⟩ = some (.ordentlichBinnenWochen 8) ∧
    nachwahl ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ = some (.vereinfachtBinnenWochen 4) ∧
    nachwahl ⟨2021, 12, 31⟩ ⟨2027, 5, 2⟩ = none ∧ nachwahl ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = none := by decide

/-- Ohne Aufnahmehindernis und ohne schwerwiegenden Grund kein Ausschluss. -/
theorem ausschluss_nur_mit_grund :
    ausschlussGrundVorliegt false .nein = .nein ∧ ausschlussGrundVorliegt true .nein = .ja ∧
    ausschlussGrundVorliegt false .ja = .ja ∧ ausschlussGrundVorliegt false .offen = .offen := by decide

end AustrianLawLean.KtnFwG.Mitglieder

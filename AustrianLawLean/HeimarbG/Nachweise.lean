import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heimarbeitsgesetz 1960: Meldeinhalt, Jahresliste, Dienstzettel, Abrechnung und Nachweise (§§ 5, 8, 9, 10 HeimarbG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961, Gesetzesnummer `10008186`), CC BY 4.0:
§ 5 (`NOR40181302`, seit 1. 1. 2017), § 8 (`NOR40264540`, seit 20. 7. 2024; gegenüber der Fassung ab 28. 3. 2024, `NOR40260826`, nur ein
berichtigter Tippfehler), § 9 (`NOR40108507`, seit 1. 8. 2009), § 10 (`NOR40181303`, seit 1. 1. 2017).

Zitate:
* **§ 5 Abs 5 HeimarbG:** „Bis zum 15. Jänner eines jeden Jahres ist dem zuständigen Träger der Krankenversicherung eine Liste der beschäftigten Heimarbeiter vorzulegen. Außerhalb dieses Termins
  ist die Liste der beschäftigten Heimarbeiter dem Träger der Krankenversicherung auf Verlangen vorzulegen.“
* **§ 8 Abs 1a HeimarbG:** „Jede Änderung der Angaben gemäß Abs. 1 ist dem Heimarbeiter unverzüglich, spätestens jedoch am Tag ihres Wirksamwerdens schriftlich mitzuteilen, es sei denn,
  die Änderung erfolgte durch Änderung von Gesetzen.“
* **§ 8 Abs 1b HeimarbG:** „Keine Verpflichtung zur Aushändigung eines Dienstzettels besteht, wenn ein schriftlicher Vertrag über das Beschäftigungsverhältnis ausgehändigt wurde,
  der alle in Abs. 1 genannten Angaben enthält.“
* **§ 8 Abs 1c HeimarbG:** „Hat das Beschäftigungsverhältnis bereits zum Inkrafttreten nach § 74 Abs. 10 bestanden, so ist dem Heimarbeiter auf sein Verlangen binnen zwei Monaten ein Dienstzettel
  gemäß Abs. 1 auszuhändigen.“
* **§ 9 Abs 1 HeimarbG:** „Das Entgelt ist einmal im Kalendermonat abzurechnen und auszuzahlen.“ „In jedem Fall wird das Entgelt mit der Beendigung des Heimarbeitsverhältnisses fällig.“
* **§ 10 Abs 5 HeimarbG:** „Der mit Heimarbeit Beschäftigte hat den Erhalt des auszuzahlenden Betrages auf dem Abrechnungsnachweis zu bestätigen.“
* **§ 10 Abs 6 HeimarbG:** „Die Erstausfertigung ist drei Jahre im Betrieb des Auftraggebers nach Heimarbeitern und Namen geordnet aufzubewahren“
* **§ 10 Abs 8 HeimarbG:** „Abs. 2 Z 3 findet bei der Herstellung neuer Muster, die als Einzelstücke erst auszuarbeiten sind, keine Anwendung.“

## Geltungsbeginn

§ 74 (`NOR40260827`) Abs 5 (Fassung BGBl. I Nr. 74/2009) lässt §§ 5, 8, 9 Abs 1 und 10 Abs 1 und 6 am 1. August 2009 in Kraft treten, Abs 7 die Änderungen
der §§ 5 und 10 durch BGBl. I Nr. 44/2016 am 1. Jänner 2017, Abs 10 den § 8 in der Fassung BGBl. I Nr. 11/2024 am Tag nach der Kundmachung
(RIS: 28. 3. 2024) „und gilt für ab diesem Zeitpunkt abgeschlossene Beschäftigungsverhältnisse“. Jede Funktion hat einen Stichtag und gibt vor
dem Beginn der modellierten Fassung `none`; die früheren Fassungen (§ 9 erlaubte bis Juli 2009 auch den vier- oder fünfwöchigen
Beitragszeitraum, § 8 verlangte Aushänge) sind nicht modelliert.

## Annahmen und Lesarten

1. **Jahresliste:** Der 15. Jänner ist das rechnerische Fristende; ob es an einem freien Tag auf den nächsten Werktag rückt, ist der Parameter
   `Regel` mit Kalender (Voreinstellung keine; Lesart für das Zivilrecht: Art 5 EuFrÜb, `Regel.zivilrecht`). Ob für die Vorlage beim
   Krankenversicherungsträger das Verfahrensrecht gilt, sagt das Gesetz nicht.
2. **„Einmal im Kalendermonat“:** keine Abrechnung in einem Monat ist zu wenig, eine genügt; bei mehreren sagt der Text nichts (`offen`).
   Die Vorschüsse (§ 9 Abs 1 Satz 2) sind davon nicht berührt und nicht modelliert.
3. **Aufbewahrung drei Jahre (§ 10 Abs 6):** Den Beginn nennt der Text nicht. Frühestens beginnt sie mit der Ausstellung; deshalb gilt bis drei
   Jahre danach sicher die Pflicht, danach ist es offen.
4. **Schriftlicher Vertrag (Abs 1b):** er befreit nur, wenn er alle Angaben enthält; die Aufzeichnung der Lieferungsbedingungen nach Abs 1
   Satz 1 nennt Abs 1b nicht, sie bleibt.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "HeimarbG" --gericht Justiz` (23 Rechtssätze) und `--gericht Vwgh` (0). Zu den §§ 5, 8, 10 keine; zu
§ 9 nur OGH RS0034242 (`ECLI:AT:OGH0002:1971:RS0034242`, 4 Ob 108/70, zum Verhältnis von Klage und Verfahren vor dem damaligen
Entgeltberechnungsausschuss, frühere Rechtslage, für das Modell ohne Folge). **Keine Entscheidung zu den hier gerechneten Regeln gefunden.**

VfGH (`ris.py judikatur "Heimarbeitsgesetz" --gericht Vfgh`, 25. 12. 2026): fünf Rechtssätze (B77/58, G46/58, B67/64, B309/66, V2/74), alle zu den früheren
Heimarbeitskommissionen oder Gleichstellungen; keiner berührt eine hier gerechnete Regel.

## Befunde

* **Die Jahresliste bis 15. Jänner ist auch ohne Verlangen fällig (`jahresliste_2027`).**
* **Der Dienstzettel entfällt nur bei vollständigem Vertrag (`dienstzettel_vertrag_unvollstaendig`):** Fehlt eine Angabe, bleibt die Pflicht.
* **Altverhältnisse bekommen ihn nur auf Verlangen (`altverhaeltnis_nur_auf_verlangen`).**

## Nicht modelliert

* Die Stempel- und Gebührenbefreiungen (§ 5 Abs 6, § 8 Abs 1 Satz 3), die elektronische Übermittlung als Wahlrecht, die Durchschrift der
  Abmeldung nach § 9 Abs 2 (nur die Pflicht in `abmeldungPflicht`), der Ausdruck bei automationsunterstützter Verrechnung (§ 10 Abs 7), die
  Vorrichtung zum Abheften, die Vorlage auf Verlangen an Interessenvertretungen.
* Ob eine Angabe auf dem Dienstzettel inhaltlich richtig ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 2, 3 und 5, 8, 9, 10 HeimarbG | `jahresliste_2027`, `dienstzettel_vertrag_unvollstaendig`, `altverhaeltnis_nur_auf_verlangen`, `aufbewahrung_drei_jahre`

namespace AustrianLawLean.HeimarbG.Nachweise

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassungen (§ 74 Abs 5, 7 und 10): § 5 und § 10 seit 1. 1. 2017, § 9 seit 1. 8. 2009, § 8 seit 28. 3. 2024. -/
def seit2017 : Datum := ⟨2017, 1, 1⟩

/-- Siehe `seit2017`. -/
def seit2009 : Datum := ⟨2009, 8, 1⟩

/-- Siehe `seit2017`. -/
def seit2024 : Datum := ⟨2024, 3, 28⟩

/-- Gilt die Fassung am Stichtag? -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-! ## Inhalt der Meldung (§ 5 Abs 2 und 3) -/

/-- § 5 Abs 2 und 3 HeimarbG: die Angaben der Meldung, vier über den Auftraggeber, vier über den Heimarbeiter. -/
inductive Meldeangabe where
  | auftraggeberName | betriebsart | anschriftTelefon | fachorganisation
  | heimarbeiterName | heimarbeiterAnschrift | beschaeftigungsart | beginn
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und 3: alle acht Angaben. -/
def meldeangaben : List Meldeangabe :=
  [.auftraggeberName, .betriebsart, .anschriftTelefon, .fachorganisation,
   .heimarbeiterName, .heimarbeiterAnschrift, .beschaeftigungsart, .beginn]

/-- Welche Angaben fehlen in der Meldung? `none` vor dem 1. 1. 2017. -/
def fehlendeMeldeangaben (stichtag : Datum) (vorhanden : List Meldeangabe) : Option (List Meldeangabe) :=
  if gilt seit2017 stichtag then some (meldeangaben.filter fun a => !vorhanden.contains a) else none

/-- Ohne Anschrift des Heimarbeiters ist die Meldung unvollständig, mit allen Angaben vollständig; vor 2017 sagt das Modell nichts. -/
theorem meldung_vollstaendig_beispiele :
    fehlendeMeldeangaben ⟨2026, 12, 25⟩ meldeangaben = some [] ∧
    fehlendeMeldeangaben ⟨2026, 12, 25⟩ [.auftraggeberName, .betriebsart, .anschriftTelefon, .fachorganisation,
      .heimarbeiterName, .beschaeftigungsart, .beginn] = some [.heimarbeiterAnschrift] ∧
    fehlendeMeldeangaben ⟨2016, 12, 31⟩ meldeangaben = none := by decide

/-! ## Jahresliste (§ 5 Abs 5) -/

/-- § 5 Abs 5 Satz 1: rechtzeitig vorgelegt ist die Liste des Jahres `jahr` bis zum 15. Jänner (Lesart 1 zur Verschiebung). `none` vor 2017. -/
def jahreslisteRechtzeitig (r : Regel) (k : Fristkalender) (jahr : Nat) (vorlage : Datum) : Option Wertung :=
  if gilt seit2017 ⟨jahr, 1, 15⟩ then
    some ((r.ende k (Datum.toTag ⟨jahr, 1, 15⟩)).rechtzeitig (Datum.toTag vorlage))
  else none

/-- § 5 Abs 5 Satz 2: außerhalb des Termins ist die Liste nur auf Verlangen vorzulegen; zum Termin immer. -/
def listePflicht (zumTermin verlangt : Bool) : Bool := zumTermin || verlangt

/-- 2027: am 15. Jänner (ein Freitag) rechtzeitig, am 16. nicht mehr. Für 2028 (der 15. Jänner ist ein Samstag) genügt mit Art 5 EuFrÜb der
    Montag, der 17.; ohne Verschiebung nicht. -/
theorem jahresliste_2027 :
    jahreslisteRechtzeitig .keine (argKalender .offen) 2027 ⟨2027, 1, 15⟩ = some .ja ∧
    jahreslisteRechtzeitig .keine (argKalender .offen) 2027 ⟨2027, 1, 16⟩ = some .nein ∧
    jahreslisteRechtzeitig Regel.zivilrecht (argKalender .offen) 2028 ⟨2028, 1, 17⟩ = some .ja ∧
    jahreslisteRechtzeitig .keine (argKalender .offen) 2028 ⟨2028, 1, 17⟩ = some .nein ∧
    listePflicht false false = false ∧ listePflicht false true = true := by decide +kernel

/-! ## Aufzeichnung und Dienstzettel (§ 8 Abs 1 bis 1c) -/

/-- § 8 Abs 1 Z 1 bis 7 HeimarbG: die Mindestangaben des Dienstzettels (Z 4 nur bei Befristung). -/
inductive Angabe where
  | auftraggeber | heimarbeiter | beginn | ende | beendigungsfrist | beschaeftigung | entgelt
  deriving DecidableEq, Repr

/-- § 8 Abs 1: die Angaben, die der Dienstzettel enthalten muss; das Ende (Z 4) nur bei befristetem Verhältnis. -/
def pflichtangaben (befristet : Bool) : List Angabe :=
  [.auftraggeber, .heimarbeiter, .beginn] ++ (if befristet then [.ende] else []) ++ [.beendigungsfrist, .beschaeftigung, .entgelt]

/-- Fehlende Angaben. -/
def fehlendeAngaben (befristet : Bool) (vorhanden : List Angabe) : List Angabe :=
  (pflichtangaben befristet).filter fun a => !vorhanden.contains a

/-- Z 4 wird nur bei befristetem Verhältnis verlangt. -/
theorem ende_nur_befristet (vorhanden : List Angabe) :
    Angabe.ende ∉ fehlendeAngaben false vorhanden := by
  simp [fehlendeAngaben, pflichtangaben]

/-- Pflicht zum Dienstzettel. `neu`: Verhältnis ab dem 28. 3. 2024 abgeschlossen (§ 74 Abs 10); sonst Altverhältnis (§ 8 Abs 1c). -/
inductive Dienstzettel where
  /-- § 8 Abs 1: unverzüglich nach Beginn auszuhändigen. -/
  | unverzueglich
  /-- § 8 Abs 1c: binnen zwei Monaten ab dem Verlangen. -/
  | binnenZweiMonatenAbVerlangen
  /-- Abs 1b oder Abs 1c Satz 2: ein vollständiger schriftlicher Vertrag oder eine frühere Aufzeichnung genügt. -/
  | entfaelltVertrag
  /-- § 8 Abs 1c: ohne Verlangen besteht keine Pflicht. -/
  | nurAufVerlangen
  deriving DecidableEq, Repr

/-- § 8 Abs 1, 1b und 1c HeimarbG. `vertragVollstaendig`: ein schriftlicher Vertrag (bei Altverhältnissen auch eine früher ausgestellte
    Aufzeichnung) mit allen Angaben wurde ausgehändigt. `none` vor dem 28. 3. 2024. -/
def dienstzettel (stichtag : Datum) (neu vertragVollstaendig verlangt : Bool) : Option Dienstzettel :=
  if !gilt seit2024 stichtag then none
  else some (
    if vertragVollstaendig then .entfaelltVertrag
    else if neu then .unverzueglich
    else if verlangt then .binnenZweiMonatenAbVerlangen
    else .nurAufVerlangen)

/-- Ein Vertrag, dem eine Angabe fehlt, befreit nicht: Bei neuen Verhältnissen bleibt die Pflicht. -/
theorem dienstzettel_vertrag_unvollstaendig (stichtag : Datum) (h : gilt seit2024 stichtag = true) (verlangt : Bool) :
    dienstzettel stichtag true false verlangt = some .unverzueglich ∧
    dienstzettel stichtag true true verlangt = some .entfaelltVertrag := by
  simp [dienstzettel, h]

/-- Altverhältnisse (vor dem 28. 3. 2024 abgeschlossen): ohne Verlangen nichts, mit Verlangen binnen zwei Monaten. -/
theorem altverhaeltnis_nur_auf_verlangen :
    dienstzettel ⟨2026, 12, 25⟩ false false false = some .nurAufVerlangen ∧
    dienstzettel ⟨2026, 12, 25⟩ false false true = some .binnenZweiMonatenAbVerlangen ∧
    dienstzettel ⟨2026, 12, 25⟩ false true true = some .entfaelltVertrag ∧
    dienstzettel ⟨2024, 3, 27⟩ true false false = none ∧
    dienstzettel ⟨2024, 3, 28⟩ true false false = some .unverzueglich := by decide

/-- § 8 Abs 1c: das Ende der zwei Monate ab dem Verlangen (§ 902 Abs 2 ABGB), verschoben nach der Regel `r` (Lesart). -/
def dienstzettelFristRechtzeitig (r : Regel) (k : Fristkalender) (verlangen aushaendigung : Datum) : Wertung :=
  (r.ende k (Datum.toTag (Datum.plusMonate verlangen 2))).rechtzeitig (Datum.toTag aushaendigung)

/-- Verlangen am 31. 12. 2026: zwei Monate enden am 28. Februar 2027 (Klemmregel), ein Sonntag; mit Art 5 EuFrÜb genügt der 1. März. -/
theorem dienstzettel_frist_beispiele :
    dienstzettelFristRechtzeitig .keine (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧
    dienstzettelFristRechtzeitig .keine (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .nein ∧
    dienstzettelFristRechtzeitig Regel.zivilrecht (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-- § 8 Abs 1a: die Änderung ist unverzüglich, spätestens am Tag ihres Wirksamwerdens schriftlich mitzuteilen. `durchGesetz`: keine Pflicht.
    Ob eine frühere Mitteilung „unverzüglich“ war, sagt das Modell nicht: Vor oder am Wirksamkeitstag ist sie nicht verspätet (`offen`),
    danach `nein`. -/
def aenderungRechtzeitig (stichtag wirksam mitteilung : Datum) (durchGesetz : Bool) : Option Wertung :=
  if !gilt seit2024 stichtag then none
  else some (if durchGesetz then .ja else if Datum.lt wirksam mitteilung then .nein else .offen)

/-- Am Wirksamkeitstag noch nicht verspätet, einen Tag später schon; eine Gesetzesänderung braucht keine Mitteilung. -/
theorem aenderung_grenze :
    aenderungRechtzeitig ⟨2026, 12, 25⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false = some .offen ∧
    aenderungRechtzeitig ⟨2026, 12, 25⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ false = some .nein ∧
    aenderungRechtzeitig ⟨2026, 12, 25⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ true = some .ja ∧
    aenderungRechtzeitig ⟨2024, 3, 27⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ false = none := by decide

/-- § 8 Abs 2: Welche Unterlagen sind dem Heimarbeiter abzudrucken und zu übergeben? Nur, wenn Heimarbeit regelmäßig in seine Wohnung oder
    Arbeitsstätte gebracht wird, und zwar bei der ersten Vergabe und jederzeit auf Verlangen; im Betrieb ist sonst aufzulegen. -/
def abdruckZuUebergeben (regelmaessigGebracht ersteVergabe verlangt : Bool) : Bool :=
  regelmaessigGebracht && (ersteVergabe || verlangt)

/-- Wer die Arbeit selbst abholt, hat keinen Anspruch auf den Abdruck (nur auf die Einsicht im Betrieb). -/
theorem abdruck_nur_bei_zustellung (e v : Bool) : abdruckZuUebergeben false e v = false := by
  simp [abdruckZuUebergeben]

/-! ## Abrechnung und Fälligkeit (§ 9) -/

/-- § 9 Abs 1 Satz 1: Ist in einem Kalendermonat mit Entgelt richtig abgerechnet, wenn `anzahl` mal abgerechnet und gezahlt wurde
    (Lesart 2)? `none` vor dem 1. 8. 2009. -/
def monatAbgerechnet (stichtag : Datum) (anzahl : Nat) : Option Wertung :=
  if !gilt seit2009 stichtag then none
  else some (if anzahl = 0 then .nein else if anzahl = 1 then .ja else .offen)

/-- Kein Monat ohne Abrechnung; eine genügt. -/
theorem monat_abrechnung :
    monatAbgerechnet ⟨2026, 12, 25⟩ 0 = some .nein ∧ monatAbgerechnet ⟨2026, 12, 25⟩ 1 = some .ja ∧
    monatAbgerechnet ⟨2026, 12, 25⟩ 2 = some .offen ∧ monatAbgerechnet ⟨2009, 7, 31⟩ 1 = none := by decide

/-- § 9 Abs 1 Satz 3: Mit der Beendigung wird das Entgelt fällig; es ist also spätestens dann fällig. Ob es schon vorher (mit der
    Monatsabrechnung) fällig war, hängt vom Abrechnungstag ab, den der Text nicht bestimmt (`offen`). -/
def entgeltFaellig (stichtag : Datum) (ende : Datum) (tag : Datum) : Option Wertung :=
  if !gilt seit2009 stichtag then none
  else some (if Datum.le ende tag then .ja else .offen)

/-- Am Tag der Beendigung fällig, am Vortag offen. -/
theorem faellig_mit_ende :
    entgeltFaellig ⟨2026, 12, 25⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = some .ja ∧
    entgeltFaellig ⟨2026, 12, 25⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = some .offen := by decide

/-- § 9 Abs 2: Meldet der Auftraggeber den Heimarbeiter ab, ist ihm unverzüglich eine Durchschrift zu übermitteln. -/
def abmeldungPflicht (abgemeldet : Bool) : Bool := abgemeldet

/-- Ohne Abmeldung keine Durchschrift, mit Abmeldung schon. -/
theorem abmeldung_beispiele : abmeldungPflicht false = false ∧ abmeldungPflicht true = true := by decide

/-! ## Ausgabe-, Übernahme- und Abrechnungsnachweise (§ 10) -/

/-- § 10 Abs 2 bis 4: die Angaben je Nachweis. -/
inductive Eintrag where
  | ausgabeDatum | ausgabeArtikelMenge | ausgabeEntgeltProEinheit | liefertermin
  | uebernahmeDatum | uebernahmeArtikelMenge
  | zeitraum | uebernahmeNachweise | arbeitsentgelt | entgeltKrankheit | feiertagsentgelt | urlaubsentgelt | sonderzahlungen
  | materialUnkosten | familienbeihilfe | vorschuss | brutto | abzuege | netto | auszahlbetrag | auszahlungsdatum
  deriving DecidableEq, Repr

/-- Die drei Arten von Nachweisen. -/
inductive Nachweis where
  | ausgabe | uebernahme | abrechnung
  deriving DecidableEq, Repr

/-- § 10 Abs 2 bis 4 mit Abs 8: die verlangten Angaben. `neuesMuster`: Herstellung neuer Muster, die als Einzelstücke erst auszuarbeiten
    sind (Abs 2 Z 3 entfällt). Der Liefertermin (Z 4) nur, wenn er vereinbart ist. Die Posten des Abrechnungsnachweises nach Z 4 bis 10
    (Krankheit, Feiertag, Urlaub, Sonderzahlungen, Vergütungen, Familienbeihilfe, Vorschuss) nur, soweit sie anfallen (`anfallend`). -/
def verlangt (n : Nachweis) (neuesMuster terminVereinbart : Bool) (anfallend : List Eintrag) : List Eintrag :=
  match n with
  | .ausgabe => [.ausgabeDatum, .ausgabeArtikelMenge] ++ (if neuesMuster then [] else [.ausgabeEntgeltProEinheit]) ++
      (if terminVereinbart then [.liefertermin] else [])
  | .uebernahme => [.uebernahmeDatum, .uebernahmeArtikelMenge]
  | .abrechnung => [.zeitraum, .uebernahmeNachweise, .arbeitsentgelt] ++
      ([.entgeltKrankheit, .feiertagsentgelt, .urlaubsentgelt, .sonderzahlungen, .materialUnkosten, .familienbeihilfe, .vorschuss].filter
        anfallend.contains) ++ [.brutto, .abzuege, .netto, .auszahlbetrag, .auszahlungsdatum]

/-- § 10 Abs 8: Bei neuen Mustern fehlt das Entgelt je Einheit nicht. -/
theorem neues_muster_ohne_einheitsentgelt (t : Bool) (a : List Eintrag) :
    Eintrag.ausgabeEntgeltProEinheit ∉ verlangt .ausgabe true t a ∧
    Eintrag.ausgabeEntgeltProEinheit ∈ verlangt .ausgabe false t a := by
  cases t <;> simp [verlangt]

/-- Ein vereinbarter Liefertermin gehört auf den Ausgabenachweis, ein nicht vereinbarter nicht; das Feiertagsentgelt steht im
    Abrechnungsnachweis nur, wenn es anfällt. -/
theorem verlangt_beispiele :
    Eintrag.liefertermin ∈ verlangt .ausgabe false true [] ∧ Eintrag.liefertermin ∉ verlangt .ausgabe false false [] ∧
    Eintrag.feiertagsentgelt ∈ verlangt .abrechnung false false [.feiertagsentgelt] ∧
    Eintrag.feiertagsentgelt ∉ verlangt .abrechnung false false [] ∧
    verlangt .uebernahme false false [] = [.uebernahmeDatum, .uebernahmeArtikelMenge] := by decide

/-- § 10 Abs 5: Die Bestätigung des Heimarbeiters ersetzt bei Überweisung der vom Auftraggeber eingetragene Hinweis auf die Überweisung. -/
def empfangBestaetigt (ueberweisung unterschrift hinweisUeberweisung : Bool) : Bool :=
  if ueberweisung then hinweisUeberweisung || unterschrift else unterschrift

/-- Bei Barzahlung zählt nur die Unterschrift, bei Überweisung genügt der Hinweis. -/
theorem empfang_beispiele :
    empfangBestaetigt false false true = false ∧ empfangBestaetigt true false true = true ∧
    empfangBestaetigt false true false = true := by decide

/-- § 10 Abs 6: Ist die Erstausfertigung am Tag `tag` noch aufzubewahren (Lesart 3)? `none` vor 2017. -/
def nochAufzubewahren (stichtag ausstellung tag : Datum) : Option Wertung :=
  if !gilt seit2017 stichtag then none
  else some (if Datum.le tag (Datum.plusJahre ausstellung 3) then .ja else .offen)

/-- Ausgestellt am 29. 2. 2028: drei Jahre enden am 28. 2. 2031 (Klemmregel); bis dahin sicher aufzubewahren, danach offen. -/
theorem aufbewahrung_drei_jahre :
    nochAufzubewahren ⟨2028, 3, 1⟩ ⟨2028, 2, 29⟩ ⟨2031, 2, 28⟩ = some .ja ∧
    nochAufzubewahren ⟨2028, 3, 1⟩ ⟨2028, 2, 29⟩ ⟨2031, 3, 1⟩ = some .offen ∧
    nochAufzubewahren ⟨2016, 12, 31⟩ ⟨2016, 1, 1⟩ ⟨2017, 1, 1⟩ = none := by decide

/-- § 10 Abs 7: Die Nachweise dürfen im Verfahren der automationsunterstützten Lohnverrechnung erstellt werden; ein schriftlicher Ausdruck
    muss die Nachvollziehbarkeit gewährleisten. -/
def edvZulaessig (automatisiert ausdruckGewaehrleistet : Bool) : Bool := !automatisiert || ausdruckGewaehrleistet

/-- Ohne Ausdruck ist die automatisierte Erstellung nicht genügend, ohne Automatik kommt es darauf nicht an. -/
theorem edv_beispiele : edvZulaessig true false = false ∧ edvZulaessig true true = true ∧ edvZulaessig false false = true := by decide

end AustrianLawLean.HeimarbG.Nachweise

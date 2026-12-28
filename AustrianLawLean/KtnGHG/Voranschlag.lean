import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Gemeindehaushaltsgesetz: Voranschlag

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Gemeindehaushaltsgesetz (K-GHG), LGBl. Nr. 80/2019, zuletzt geändert durch LGBl. Nr. 95/2024,
Gesetzesnummer 20000355, Fassung vom 27. Dezember 2026, CC BY 4.0. Die Bestimmungen (Dokumentnummern `LKT…`):

* **§ 1 Abs 3** (`LKT40013239`): „Die Bestimmungen dieses Gesetzes gelten nicht für die Landeshauptstadt Klagenfurt am
  Wörthersee und die Stadt Villach.“
* **§ 6 Abs 1** (`LKT40013244`): „Er ist so rechtzeitig zu beschließen, dass er mit Beginn des Finanzjahres wirksam werden
  kann.“ Nach Abs 2 ist der Entwurf vorher „für eine Woche während der Amtsstunden im Gemeindeamt zur öffentlichen Einsicht
  aufzulegen“.
* **§ 8 Abs 1 und 2** (`LKT40013246`): „Nachtragsvoranschläge sind so zu beschließen und kundzumachen, dass sie spätestens am
  1. Dezember des laufenden Finanzjahres in Kraft treten können. Sie dürfen nur für das laufende Finanzjahr beschlossen
  werden.“
* **§ 10** (`LKT40013248`): Vor dem Beschluss des Voranschlags nur Auszahlungen auf Grund der Gesetze oder bestehender
  Verpflichtungen und was „bei sparsamster Wirtschaftsführung notwendig“ ist; „Mittelverwendungen dürfen innerhalb eines
  Monats ein Zwölftel der im Voranschlag des Vorjahres beschlossenen Mittelverwendungen nicht übersteigen, sofern es sich nicht
  um termingemäß zu leistende Verpflichtungen handelt.“
* **§ 11** (`LKT40013249`): „Die Höhe der Verfügungsmittel hat ein Prozent der Summe des Abschnittes 92 „Öffentliche Abgaben“
  der Finanzierungsrechnung gemäß Anlage 2 der VRV 2015 des zweitvorangegangen Finanzjahres zu betragen.“ Abs 2: bei
  Aufteilung der Angelegenheiten des Bürgermeisters „sind zehn Prozent der Verfügungsmittel zu gleichen Teilen auf die
  Vizebürgermeister und sonstigen Mitglieder des Gemeindevorstandes, denen Aufgaben übertragen wurden, aufzuteilen“.
* **§ 13** (`LKT40013251`): außerplanmäßige Mittelverwendungen „bedürfen der vorherigen Zustimmung des Gemeinderates“; „Der
  Gemeinderat darf die Zustimmung nur erteilen, wenn für die Bedeckung der Mittelverwendungen vorgesorgt ist.“
* **§ 14** (`LKT40013252`): „Die Höhe der Verstärkungsmittel zur Deckung überplanmäßiger Mittelverwendungen darf zwei Prozent
  der Summe des Abschnittes 92“ (ebenda) „des zweitvorangegangen Finanzjahres nicht überschreiten.“
* **§ 21 Abs 1 und 2** (`LKT40018395`): mittelfristiger Plan „Für einen Zeitraum von fünf aufeinander folgenden Finanzjahren“;
  das erste fällt mit dem Finanzjahr zusammen, „das der Beschlussfassung“ über den Plan folgt.
* **Anlage 1, Art. V Abs 3** (LGBl. Nr. 80/2019, `LKT40018411`): „In den Voranschlägen für die Finanzjahre 2020 und 2021 haben
  die Beträge der Verfügungsmittel (§ 11 K-GHG) den Gesamtbeträgen der Repräsentations- und Verfügungsmittel im Voranschlag für
  das Finanzjahr 2019 und die Verstärkungsmittel (§ 14 Abs. 2 K-GHG) den Beträgen der Verstärkungsmittel im Voranschlag für das
  Finanzjahr 2019 zu entsprechen.“ Ab dem Finanzjahr 2022 „mindestens“ diesen Beträgen.

## Geltungsbeginn

§§ 1 bis 22 sind erstmals für den Voranschlag des Finanzjahres 2020 anzuwenden (Art. V Abs 2). Die Funktionen nehmen das
Finanzjahr und geben für 2019 und früher `none`, für Klagenfurt und Villach ebenfalls `none`. Das Provisorium (§ 10) gibt
erst ab 2021 eine Antwort: War der Voranschlag 2020 zu Beginn des Jahres nicht beschlossen, galt nach Art. V Abs 7 bis zum
Beschluss „§ 16 K-GHO iVm. § 89 K-AGO“ in der alten Fassung. Funktionen ohne Träger und Finanzjahr (etwa `zustimmungNoetig`,
`deckungsfaehig`, `anteilRichtig`) prüfen Beginn und Träger nicht.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen: Norm `GHG Krnt 2019` §§ 6, 8, 10 (VwGH, VfGH, LVwG) und § 11 (VwGH, LVwG) ohne Treffer. Die Volltextsuche nach ‚Kärntner Gemeindehaushaltsgesetz‘ in den
Entscheidungstexten des VwGH, VfGH und OGH blieb ohne Treffer, beim LVwG ergab sie eine Entscheidung zu Kanalgebühren ohne
Aussage zu den hier umgesetzten Bestimmungen. Übrige Paragraphen: nicht abgefragt.

## Eingaben

* **Gemeindeverbände:** § 1 Abs 2: „Der Summe des Abschnittes 92“ entspricht dort „die Summe aller Beiträge und Umlagen“.
  Das Argument `abschnitt92` ist bei Verbänden diese Summe.

## Lesarten

* **Eine Woche Auflage:** Sieben Kalendertage ab dem ersten Auflagetag. Wird erst danach beschlossen, ist die Woche vorher
  gelegen; wird am siebenten Tag selbst beschlossen, ist es `offen`.
* **Verfügungs- und Verstärkungsmittel ab 2022:** § 11 und § 14 Abs 2 verlangen einen Betrag aus den Zahlen von zwei Jahren
  davor, Art. V Abs 3 eine Untergrenze aus 2019. Liegt diese über dem Prozentsatz, verlangt der Text beides zugleich; das Modell
  gibt bei § 11 `offen`, wenn der veranschlagte Betrag mindestens so hoch wie der von 2019 ist (Art. V Abs 3 sagt „mindestens“;
  Lesart: diese Übergangsregel geht § 11 Abs 1 vor) oder dem Prozentsatz entspricht, sonst `nein`. Bei § 14 Abs 2 gibt es `offen`
  für den Betrag von 2019 und für Beträge bis zur Höchstgrenze, sonst `nein`. Die dritte Lesart, dass Art. V Abs 3 auch dort
  höhere Beträge zulässt, führt das Modell nicht: § 14 Abs 2 sagt „darf … nicht überschreiten“.
* **Deckungsfähigkeit:** „Für Abschnitte“ kann die Deckung innerhalb eines Abschnitts oder auch zwischen Abschnitten meinen.
* **Zwölftel:** Ob termingemäße Verpflichtungen den Spielraum der übrigen Ausgaben mit aufbrauchen, sagt § 10 Abs 2 nicht.

## Befunde

* **Zwei Vorgaben, die sich ausschließen können (`verfuegungsmittel_widerspruch_offen`).** Ist ein Prozent der Abgaben des
  zweitvorangegangenen Jahres kleiner als die Verfügungsmittel von 2019, kann kein Betrag beide Vorschriften erfüllen: Das Modell
  gibt dort nie `ja`.
* **Die Rundung auf den Cent** regelt das Gesetz nicht; ein Betrag, der um weniger als einen Cent vom Prozentsatz abweicht, ist
  `offen`.

## Nicht modelliert

§ 2 (Form nach der VRV 2015), § 3 (wirtschaftliche Unternehmungen im Detailnachweis), § 4, § 5 (Grundsätze), § 7 (Bindung an den
Zweck, soweit nicht in § 13; Abs 3: Verpflichtungen nur mit Deckung im Voranschlag oder mit Zustimmung), § 9 (Bestandteile,
Kataloge), § 12 (Dienstbezüge), §§ 17 bis 20 (Vorlagen), § 21 Abs 3 und 4, §§ 22 bis 28 (darunter die Sperre nach § 24, die
Ausgaben zusätzlich sperren kann), §§ 47 bis 50, § 52 Abs 1 bis 5.
-/

-- Modultabelle: §§ 1, 6, 8, 10, 11, 13, 14, 21 K-GHG samt Art. V Abs 2 und 3 der Anlage | `verfuegungsmittel_widerspruch_offen`, `zwoelftel_genau`, `nachtrag_nach_dezember_nie`

namespace AustrianLawLean.KtnGHG.Voranschlag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer den Haushalt führt. § 1 Abs 2 und 3. -/
inductive Traeger where
  | gemeinde
  | gemeindeverband
  /-- Klagenfurt am Wörthersee und Villach: § 1 Abs 3. -/
  | klagenfurtOderVillach
  deriving DecidableEq, Repr

/-- Die Antwort nur, wenn das K-GHG für den Träger gilt und das Finanzjahr mindestens 2020 ist (§ 1 Abs 3, Art. V Abs 2). -/
def ab2020 {α : Type} (t : Traeger) (finanzjahr : Nat) (x : α) : Option α :=
  if t = .klagenfurtOderVillach ∨ finanzjahr < 2020 then none else some x

/-- Klagenfurt und Villach führen ihren Haushalt nicht nach dem K-GHG, und vor 2020 gibt es keine Antwort. -/
theorem ab2020_nicht (j : Nat) (x : Wertung) :
    ab2020 .klagenfurtOderVillach j x = none ∧ ab2020 .gemeinde 2019 x = none := by
  simp [ab2020]

/-! ## §§ 6 und 8: Beschluss und Nachtragsvoranschlag -/

/-- § 6 Abs 2: Lag die Auflage von einer Woche vor dem Beschluss? `auflageAb` ist der erste Auflagetag. Ein Beschluss am siebenten
Auflagetag ist `offen`. -/
def auflageVorBeschluss (t : Traeger) (finanzjahr : Nat) (auflageAb beschluss : Datum) : Option Wertung :=
  ab2020 t finanzjahr
    (if (auflageAb.plusTage 7).toTag ≤ beschluss.toTag then .ja
     else if beschluss.toTag = (auflageAb.plusTage 6).toTag then .offen else .nein)

example : auflageVorBeschluss .gemeinde 2027 ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = some .ja ∧
    auflageVorBeschluss .gemeinde 2027 ⟨2026, 12, 1⟩ ⟨2026, 12, 7⟩ = some .offen ∧
    auflageVorBeschluss .gemeinde 2027 ⟨2026, 12, 1⟩ ⟨2026, 12, 6⟩ = some .nein ∧
    auflageVorBeschluss .klagenfurtOderVillach 2027 ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = none := by decide +kernel

/-- § 6 Abs 1: Ist der Voranschlag so rechtzeitig beschlossen, dass er mit Beginn des Finanzjahres wirksam werden kann? Ein
Beschluss ab dem 1. Jänner ist zu spät. Wird davor beschlossen, tritt die Verordnung (`inkraft`) aber erst später in Kraft, ist
es `offen`: Der Satz sagt nicht, ob eine späte Kundmachung den Beschluss verspätet macht. -/
def rechtzeitigBeschlossen (t : Traeger) (finanzjahr : Nat) (beschluss inkraft : Datum) : Option Wertung :=
  ab2020 t finanzjahr
    (if Datum.lt beschluss ⟨finanzjahr, 1, 1⟩ then
      (if Datum.le inkraft ⟨finanzjahr, 1, 1⟩ then .ja else .offen)
     else .nein)

example : rechtzeitigBeschlossen .gemeinde 2027 ⟨2026, 12, 15⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    rechtzeitigBeschlossen .gemeinde 2027 ⟨2026, 12, 15⟩ ⟨2027, 1, 2⟩ = some .offen ∧
    rechtzeitigBeschlossen .gemeinde 2027 ⟨2027, 3, 15⟩ ⟨2027, 1, 1⟩ = some .nein := by decide +kernel

/-- § 8 Abs 1: Ist ein Nachtragsvoranschlag zu beschließen? Wesentliche Veränderung des Voranschlags oder drohende wesentliche
Störung des Haushaltsausgleichs. -/
def nachtragNoetig (wesentlichVeraendert stoerungDroht : Wertung) : Wertung := wesentlichVeraendert.oder stoerungDroht

/-- Eine drohende Störung allein genügt, auch wenn die Veränderung offen ist. -/
theorem stoerung_genuegt_fuer_nachtrag (a : Wertung) : nachtragNoetig a .ja = .ja := by cases a <;> decide

/-- § 8 Abs 1 und 2: Ist der Nachtrag so beschlossen, dass er spätestens am 1. Dezember des laufenden Finanzjahres in Kraft
treten kann? Beschluss und Inkrafttreten liegen im Finanzjahr und nicht nach diesem Tag; ein Nachtrag darf nur für das laufende
Finanzjahr beschlossen werden. -/
def nachtragRechtzeitig (t : Traeger) (finanzjahr : Nat) (beschluss inkraft : Datum) : Option Wertung :=
  ab2020 t finanzjahr (Wertung.ofBool (beschluss.jahr = finanzjahr && inkraft.jahr = finanzjahr && Datum.le beschluss ⟨finanzjahr, 12, 1⟩
    && Datum.le inkraft ⟨finanzjahr, 12, 1⟩))

/-- Nach dem 1. Dezember tritt ein Nachtrag nie rechtzeitig in Kraft. -/
theorem nachtrag_nach_dezember_nie (t : Traeger) (j : Nat) (b d : Datum) (h : Datum.le d ⟨j, 12, 1⟩ = false) :
    nachtragRechtzeitig t j b d ≠ some .ja := by
  unfold nachtragRechtzeitig ab2020
  split
  · simp
  · simp [h, Wertung.ofBool]

example : nachtragRechtzeitig .gemeinde 2027 ⟨2027, 11, 20⟩ ⟨2027, 12, 1⟩ = some .ja ∧
    nachtragRechtzeitig .gemeinde 2027 ⟨2027, 11, 20⟩ ⟨2027, 12, 2⟩ = some .nein ∧
    nachtragRechtzeitig .gemeinde 2027 ⟨2027, 12, 2⟩ ⟨2027, 12, 1⟩ = some .nein ∧
    nachtragRechtzeitig .gemeinde 2027 ⟨2027, 11, 20⟩ ⟨2028, 1, 5⟩ = some .nein ∧
    nachtragRechtzeitig .gemeinde 2027 ⟨2026, 11, 15⟩ ⟨2027, 1, 1⟩ = some .nein := by decide +kernel

/-! ## § 10: Voranschlagsprovisorium -/

/-- § 10 Abs 1: Darf die Auszahlung vor dem Beschluss geleistet werden? Auf Grund der Gesetze oder einer bestehenden
Verpflichtung fällig oder bei sparsamster Wirtschaftsführung für die laufende Verwaltung notwendig. -/
def provisoriumAuszahlung (t : Traeger) (finanzjahr : Nat) (gesetzOderVerpflichtungFaellig laufendeVerwaltungNotwendig : Wertung) :
    Option Wertung :=
  if finanzjahr = 2020 then none else ab2020 t finanzjahr (gesetzOderVerpflichtungFaellig.oder laufendeVerwaltungNotwendig)

example : provisoriumAuszahlung .gemeinde 2027 .ja .nein = some .ja ∧
    provisoriumAuszahlung .gemeinde 2027 .nein .nein = some .nein ∧
    provisoriumAuszahlung .gemeinde 2027 .nein .offen = some .offen := by decide

/-- § 10 Abs 2: Bleiben die Mittelverwendungen eines Monats beim Zwölftel des Vorjahres? `uebrige` sind die Ausgaben ohne die
termingemäßen Verpflichtungen, `termin` die termingemäßen (Beträge in Cent). Liegen die übrigen darüber, `nein`; passen alle
zusammen darunter, `ja`; dazwischen `offen`. -/
def monatsZwoelftel (t : Traeger) (finanzjahr vorjahr uebrige termin : Nat) : Option Wertung :=
  if finanzjahr = 2020 then none else ab2020 t finanzjahr
    (if (uebrige + termin) * 12 ≤ vorjahr then .ja else if uebrige * 12 ≤ vorjahr then .offen else .nein)

/-- Genau ein Zwölftel ohne Terminzahlungen ist erlaubt, ein Cent mehr nicht. -/
theorem zwoelftel_genau (k : Nat) :
    monatsZwoelftel .gemeinde 2027 (12 * k) k 0 = some .ja ∧ monatsZwoelftel .gemeinde 2027 (12 * k) (k + 1) 0 = some .nein := by
  have h0 : ¬ (Traeger.gemeinde = Traeger.klagenfurtOderVillach ∨ 2027 < 2020) := by decide
  have hj : ¬ (2027 = 2020) := by decide
  have h1 : (k + 0) * 12 ≤ 12 * k := by omega
  have h2 : ¬ (k + 1 + 0) * 12 ≤ 12 * k := by omega
  have h3 : ¬ (k + 1) * 12 ≤ 12 * k := by omega
  unfold monatsZwoelftel ab2020
  constructor
  · rw [ite_eq_right hj, ite_eq_right h0, ite_eq_left h1]
  · rw [ite_eq_right hj, ite_eq_right h0, ite_eq_right h2, ite_eq_right h3]

example : monatsZwoelftel .gemeinde 2027 1200 100 0 = some .ja ∧
    monatsZwoelftel .gemeinde 2027 1200 100 1 = some .offen ∧
    monatsZwoelftel .gemeinde 2027 1200 101 0 = some .nein ∧
    monatsZwoelftel .gemeindeverband 2027 1200 50 50 = some .ja ∧
    monatsZwoelftel .gemeinde 2020 1200 101 0 = none ∧ provisoriumAuszahlung .gemeinde 2020 .ja .ja = none := by decide +kernel

/-! ## §§ 11 und 14 Abs 2 mit Art. V Abs 3: Verfügungs- und Verstärkungsmittel -/

/-- Ist `veranschlagt` genau `prozent` Prozent der Basis (Cent)? Abweichungen unter einem Cent sind `offen`. -/
def istProzent (veranschlagt basis prozent : Nat) : Wertung :=
  if veranschlagt * 100 = basis * prozent then .ja
  else if veranschlagt * 100 < basis * prozent + 100 ∧ basis * prozent < veranschlagt * 100 + 100 then .offen else .nein

/-- § 11 Abs 1 mit Art. V Abs 3: Entsprechen die veranschlagten Verfügungsmittel? `abschnitt92` sind die Abgaben des
zweitvorangegangenen Jahres, `betrag2019` die Repräsentations- und Verfügungsmittel des Voranschlags 2019. -/
def verfuegungsmittelRichtig (t : Traeger) (finanzjahr abschnitt92 betrag2019 veranschlagt : Nat) : Option Wertung :=
  ab2020 t finanzjahr
    (if finanzjahr ≤ 2021 then Wertung.ofBool (decide (veranschlagt = betrag2019))
     else if betrag2019 * 100 ≤ abschnitt92 * 1 then istProzent veranschlagt abschnitt92 1
     else if betrag2019 ≤ veranschlagt ∨ istProzent veranschlagt abschnitt92 1 ≠ .nein then .offen else .nein)

/-- Liegt ein Prozent unter dem Betrag von 2019, ergibt kein veranschlagter Betrag ein `ja`. -/
theorem verfuegungsmittel_widerspruch_offen (j b a v : Nat) (hj : 2022 ≤ j) (h : a < b * 100) :
    verfuegungsmittelRichtig .gemeinde j a b v ≠ some .ja := by
  have h1 : ¬ j ≤ 2021 := by omega
  have h2 : ¬ b * 100 ≤ a * 1 := by omega
  have h3 : ¬ j < 2020 := by omega
  have h4 : ¬ (Traeger.gemeinde = Traeger.klagenfurtOderVillach ∨ j < 2020) := by simp [h3]
  unfold verfuegungsmittelRichtig ab2020
  rw [ite_eq_right h4, ite_eq_right h1, ite_eq_right h2]
  split <;> simp

example : verfuegungsmittelRichtig .gemeinde 2027 100000000 500000 1000000 = some .ja ∧
    verfuegungsmittelRichtig .gemeinde 2027 100000000 500000 999999 = some .nein ∧
    verfuegungsmittelRichtig .gemeinde 2027 100000099 500000 1000000 = some .offen ∧
    verfuegungsmittelRichtig .gemeinde 2027 100000000 1200000 1000000 = some .offen ∧
    verfuegungsmittelRichtig .gemeinde 2027 100000000 1200000 1200000 = some .offen ∧
    verfuegungsmittelRichtig .gemeinde 2027 100000000 1200000 999999 = some .nein ∧
    verfuegungsmittelRichtig .gemeinde 2027 100000000 1200000 1200001 = some .offen ∧
    verfuegungsmittelRichtig .gemeinde 2021 100000000 500000 500000 = some .ja ∧
    verfuegungsmittelRichtig .gemeinde 2021 100000000 500000 1000000 = some .nein ∧
    verfuegungsmittelRichtig .gemeinde 2022 100000000 500000 500000 = some .nein := by decide +kernel

/-- § 14 Abs 2 mit Art. V Abs 3: Sind die veranschlagten Verstärkungsmittel zulässig? Bis 2021 genau der Betrag von 2019, ab 2022
höchstens zwei Prozent und mindestens der Betrag von 2019. -/
def verstaerkungsmittelRichtig (t : Traeger) (finanzjahr abschnitt92 betrag2019 veranschlagt : Nat) : Option Wertung :=
  ab2020 t finanzjahr
    (if finanzjahr ≤ 2021 then Wertung.ofBool (decide (veranschlagt = betrag2019))
     else if betrag2019 * 100 ≤ abschnitt92 * 2 then
       Wertung.ofBool (decide (betrag2019 ≤ veranschlagt ∧ veranschlagt * 100 ≤ abschnitt92 * 2))
     else if veranschlagt = betrag2019 ∨ veranschlagt * 100 ≤ abschnitt92 * 2 then .offen else .nein)

example : verstaerkungsmittelRichtig .gemeinde 2027 100000000 500000 2000000 = some .ja ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 500000 2000001 = some .nein ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 500000 500000 = some .ja ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 500000 499999 = some .nein ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 3000000 1500000 = some .offen ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 3000000 2500000 = some .nein ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 3000000 3000000 = some .offen ∧
    verstaerkungsmittelRichtig .gemeinde 2027 100000000 3000000 3000001 = some .nein ∧
    verstaerkungsmittelRichtig .gemeinde 2020 100000000 3000000 3000000 = some .ja ∧
    verstaerkungsmittelRichtig .klagenfurtOderVillach 2027 100000000 0 0 = none := by decide +kernel

/-- § 11 Abs 2: Ist `anteil` der Anteil je berechtigter Person an zehn Prozent der Verfügungsmittel (`anzahl` Vizebürgermeister
und Vorstandsmitglieder mit Aufgaben)? Ohne Aufteilung oder ohne berechtigte Person `none`. Eine Abweichung unter einem Cent je
Person (auf- oder abgerundet) ist `offen`. -/
def anteilRichtig (aufgeteilt : Bool) (verfuegungsmittel anzahl anteil : Nat) : Option Wertung :=
  if aufgeteilt = false ∨ anzahl = 0 then none
  else some (if anteil * 10 * anzahl = verfuegungsmittel then .ja
    else if anteil * 10 * anzahl < verfuegungsmittel + 10 * anzahl ∧ verfuegungsmittel < anteil * 10 * anzahl + 10 * anzahl then .offen
    else .nein)

example : anteilRichtig true 1000000 4 25000 = some .ja ∧ anteilRichtig true 1000000 3 33333 = some .offen ∧
    anteilRichtig true 2000000 3 66667 = some .offen ∧
    anteilRichtig true 1000000 4 25001 = some .nein ∧ anteilRichtig false 1000000 4 25000 = none ∧
    anteilRichtig true 1000000 0 0 = none := by decide

/-! ## § 13: außer- und überplanmäßige Mittelverwendungen; § 14 Abs 1: Deckungsfähigkeit -/

/-- Wie eine Mittelverwendung zum Voranschlag steht. -/
inductive Art where
  | imRahmen
  /-- Der Art nach im Voranschlag nicht vorgesehen (§ 13 Abs 1). -/
  | ausserplanmaessig
  /-- Überschreitet den vorgesehenen Betrag (§ 13 Abs 2). -/
  | ueberplanmaessig
  deriving DecidableEq, Repr

/-- § 13 Abs 1 bis 3: Ist vorher die Zustimmung des Gemeinderates nötig? Überplanmäßig nicht, wenn Ersparnisse im sachlichen
Zusammenhang oder Voranschlagsbeträge für unvermeidliche Überschreitungen decken (Abs 2) oder die Bedeckung durch
Deckungsfähigkeit oder Verstärkungsmittel erfolgt (Abs 3). § 73 K-AGO bleibt nach § 13 Abs 1 unberührt und ist nicht
modelliert. -/
def zustimmungNoetig (a : Art) (ersparnisOderUnvermeidlich deckungsfaehigOderVerstaerkung : Bool) : Bool :=
  match a with
  | .imRahmen => false
  | .ausserplanmaessig => true
  | .ueberplanmaessig => !(ersparnisOderUnvermeidlich || deckungsfaehigOderVerstaerkung)

/-- Für außerplanmäßige Verwendungen hilft keine Ersparnis und keine Verstärkung (ausgewiesen: folgt aus der Definition). -/
theorem ausserplanmaessig_immer (e d : Bool) : zustimmungNoetig .ausserplanmaessig e d = true := rfl

example : zustimmungNoetig .ueberplanmaessig true false = false ∧ zustimmungNoetig .ueberplanmaessig false true = false ∧
    zustimmungNoetig .ueberplanmaessig false false = true ∧ zustimmungNoetig .imRahmen false false = false := by decide

/-- § 13 Abs 1: Der Gemeinderat darf nur zustimmen, wenn für die Bedeckung vorgesorgt ist. Fehlt sie, `nein`; sonst `offen`, denn
der Satz nennt nur eine notwendige Bedingung. -/
def zustimmungErlaubt (bedeckungVorgesorgt : Wertung) : Wertung :=
  match bedeckungVorgesorgt with
  | .nein => .nein
  | _ => .offen

example : zustimmungErlaubt .nein = .nein ∧ zustimmungErlaubt .ja = .offen ∧ zustimmungErlaubt .offen = .offen := by decide

/-- Aufwandsart einer Kontostelle (§ 14 Abs 1). -/
inductive Aufwandart where
  | sachaufwand
  | personalaufwand
  | anderes
  deriving DecidableEq, Repr

/-- Ein Haushaltskonto in einem Abschnitt. `einheit` ist der Betrieb mit marktbestimmter Tätigkeit oder das investive
Einzelvorhaben, sonst `none`. -/
structure Konto where
  abschnitt : Nat
  art : Aufwandart
  einheit : Option Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Dürfen Einsparungen auf `a` Mehraufwand auf `b` decken? Nur mit Beschluss des Gemeinderates im Voranschlag,
nur innerhalb des Sach- oder Personalaufwandes; bei Betrieben und Einzelvorhaben nur innerhalb derselben Einheit. Über die
Grenze eines Abschnitts hinaus ist es `offen`. -/
def deckungsfaehig (imVoranschlagBeschlossen : Bool) (a b : Konto) : Wertung :=
  if imVoranschlagBeschlossen && a.art = b.art && a.art != .anderes && a.einheit = b.einheit then
    (if a.abschnitt = b.abschnitt then .ja else .offen)
  else .nein

/-- Ohne Beschluss gibt es keine Deckungsfähigkeit (ausgewiesen: folgt aus der Definition). -/
theorem ohne_beschluss_keine_deckung (a b : Konto) : deckungsfaehig false a b = .nein := rfl

/-- Sach- und Personalaufwand decken einander nie. -/
theorem sach_personal_nie (x : Bool) (n m : Nat) (e : Option Nat) :
    deckungsfaehig x ⟨n, .sachaufwand, e⟩ ⟨m, .personalaufwand, e⟩ = .nein := by
  cases x <;> simp [deckungsfaehig]

example : deckungsfaehig true ⟨21, .sachaufwand, none⟩ ⟨21, .sachaufwand, none⟩ = .ja ∧
    deckungsfaehig true ⟨21, .sachaufwand, none⟩ ⟨22, .sachaufwand, none⟩ = .offen ∧
    deckungsfaehig true ⟨21, .personalaufwand, some 1⟩ ⟨21, .personalaufwand, some 2⟩ = .nein ∧
    deckungsfaehig true ⟨21, .sachaufwand, some 1⟩ ⟨21, .sachaufwand, none⟩ = .nein ∧
    deckungsfaehig true ⟨21, .anderes, none⟩ ⟨21, .anderes, none⟩ = .nein := by decide

/-! ## § 21: mittelfristiger Plan -/

/-- § 21 Abs 1 und 2: die fünf Finanzjahre des mittelfristigen Plans, der im Jahr `beschluss` beschlossen wird. -/
def mittelfristJahre (beschluss : Nat) : List Nat := (List.range 5).map (beschluss + 1 + ·)

/-- Der Plan beginnt im Jahr nach dem Beschluss und läuft fünf Jahre. -/
theorem mittelfrist_fuenf (j : Nat) : (mittelfristJahre j).length = 5 ∧ (mittelfristJahre j).head? = some (j + 1) := by
  simp [mittelfristJahre, List.range_succ_eq_map]

example : mittelfristJahre 2026 = [2027, 2028, 2029, 2030, 2031] := by decide

end AustrianLawLean.KtnGHG.Voranschlag

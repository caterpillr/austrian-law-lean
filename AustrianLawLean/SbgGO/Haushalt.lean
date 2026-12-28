import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gemeindeordnung 2019: Voranschlag, Rechnungsabschluss und Überprüfungsausschuss

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeindeordnung 2019 (LGBl. Nr. 9/2020), Gesetzesnummer 20001240, Fassung vom 27. Dezember 2026,
CC BY 4.0. Die Gemeindeordnung gilt nicht für die Stadt Salzburg (§ 1 Abs 1). Die Bestimmungen (Dokumentnummern `LSB…`):

* **§ 55 Abs 3 bis 6** (`LSB40023470`): „Der Haushalt ist ausgeglichen, wenn die Summe der Einzahlungen im
  Finanzierungsvoranschlag jener der Auszahlungen entspricht. Ein ausgeglichener Haushalt ist auch bei einem negativen Saldo
  gegeben, wenn die Differenz zwischen Einzahlungen und Auszahlungen durch verfügbare Mittel (Abs 4) bedeckt werden kann.“
  Die verfügbaren Mittel: liquide Mittel plus kurzfristige Forderungen minus kurzfristige Verbindlichkeiten minus kurzfristige
  Finanzschulden. Nachtragsvoranschlag, wenn der Ausgleich gefährdet ist; Vorlage des Voranschlages an die Landesregierung
  bis spätestens einen Monat nach Beginn des Finanzjahres.
* **§ 56 Abs 1** (`LSB40023471`): mittelfristiger Finanzplan für „einen Zeitraum von fünf Finanzjahren“, das laufende Jahr
  ist das erste.
* **§ 57** (`LSB40032160`): Beschluss noch vor Beginn des Finanzjahres, vorher „durch wenigstens eine Woche“ Einsicht in den
  Entwurf; eine Zusammenfassung kann nur vor Ablauf der Einsichtsfrist verlangt werden.
* **§ 58** (`LSB40023473`): Voranschlagsprovisorium. **§ 59** (`LSB40023474`): „die Mittelverwendungen dürfen höchstens im
  veranschlagten Ausmaß erfolgen“, „nur bis zum Ablauf des Finanzjahres“.
* **§ 60** (`LSB40032161`): Rechnungsabschluss „spätestens 16 Wochen nach Ablauf des Finanzjahres“, eine Woche Einsicht,
  Vorlage an die Landesregierung „spätestens jedoch bis 30. April“; Abs 6: Abweichung bei außergewöhnlichen Ereignissen.
* **§ 61** (`LSB40032162`): Überprüfungsausschuss; Einberufung, „wenn es von einem Viertel der Mitglieder des Ausschusses
  verlangt wird“, binnen zwei Wochen; Förderungen über 0,3 % (Abs 6); Vorschlag für die Tagesordnung zwei Wochen vor der
  Sitzung (Abs 8).

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Jänner 2020 (§ 76 Abs 1, `LSB40032164`). Für die Jahresrechnung 2019 gilt die Gemeindeordnung
1994 weiter (§ 76 Abs 3); für Finanzjahre vor 2020 antwortet das Modell mit `none`. Funktionen ohne Finanzjahr und ohne Datum bilden nur den Wortlaut
der heutigen Fassung ab. § 60 Abs 6 gilt seit dem 4. April 2020
(LGBl. Nr. 32/2020, § 76 Abs 5). In § 61 Abs 3 Z 3 steht die Einschränkung „sofern die Gemeindevertretung aus mehr als einer
Fraktion besteht“ seit dem 9. Februar 2024 (LGBl. Nr. 19/2024); davor galt das Verbot immer (`LSB40023476`). Seit dem
23. Dezember 2026 (LGBl. Nr. 132/2026, § 76 Abs 10) verlangt § 61 Abs 3 Z 4 ein Viertel der Mitglieder statt eines Mitglieds,
und Abs 8 ist neu. Seit demselben Tag wird nach §§ 57 Abs 1 und 60 Abs 2 veröffentlicht statt aufgelegt, und
Anregungen und Einwendungen sind „Innerhalb der Wochenfrist“ zu erheben, früher „Innerhalb der Auflagefrist“
(§ 57 alt: `LSB40023472`). Lag ein Entwurf länger als eine Woche auf, war das früher länger möglich: Bei Kundmachung vor
dem 23. Dezember 2026 antwortet das Modell nach dem siebenten Tag `offen` statt nein (**Lesart**). Eine Übergangsregel für schon eingebrachte Verlangen gibt es nicht; das Modell nimmt den Tag
des Verlangens als maßgeblich (Lesart).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen (VwGH, LVwG) zu ‚GdO Slbg 2019‘ §§ 55 bis 61: kein Treffer. Die
Entscheidungstexte wurden nicht durchsucht.

## Lesarten

* **Überschuss (§ 55 Abs 3).** Der Text nennt die Gleichheit und den gedeckten negativen Saldo. Ein Überschuss entspricht
  dem Wortlaut nicht und ist nicht ausdrücklich geregelt: `offen`.
* **Einsichtswoche (§ 57 Abs 1).** Beschluss vor dem siebten Tag nach der Kundmachung: nein; nach dem Ende der Woche, an
  freien Tagen nach dem verschobenen Ende: ja; dazwischen offen (zählt der Tag der Kundmachung mit?).
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.
* **Vorlage des Voranschlages (§ 55 Abs 6).** Ob der Monat „nach Beginn des neuen Finanzjahres“ am 31. Jänner oder am 1. Februar
  endet, sagt der Text nicht: Der 1. Februar ist `offen`.
* **Ausgabe im Provisorium.** Eine Mittelverwendung, die nicht „erforderlich“ ist, ist von § 58 Z 1 nicht gedeckt.

## Befunde

* **In Ausschüssen mit mehr als vier Mitgliedern genügt seit dem 23. Dezember 2026 das Verlangen eines Mitglieds nicht mehr
  (`SbgGO.Haushalt.einberufung_ein_mitglied_alt_neu`).** Bis zum 22. Dezember 2026 reichte es, seither braucht es ein
  Viertel.
* **Defizit ist nicht gleich unausgeglichen (`SbgGO.Haushalt.defizit_gedeckt_ausgeglichen`).** Ein negativer Saldo, den die
  verfügbaren Mittel decken, gilt als ausgeglichener Haushalt.

## Nicht modelliert

* § 55 Abs 1 und 2 (Grundsätze, Darstellung nach der VRV 2015), Abs 6 Satz 1 („umgehend“ für die Beschlüsse).
* § 56 Abs 2 bis 5 (Gliederung des Finanzplans, Projekte, Stabilitätspakt).
* § 57 Abs 2 Satz 1 (Ausfertigung an die Fraktionen) und Abs 3 (Abgabenbeschlüsse).
* § 60 Abs 5: ‚unverzüglich‘ (modelliert ist nur der 30. April).
* § 61 Abs 2 Satz 3 (Vorlage des Prüfberichts), Abs 3 Z 1 (gleiche Stärke der Fraktionen), Z 4 Satz 2 (Kassenprüfung bei
  Personenwechsel).
* § 60 Abs 4 (Mängelbehebung), Abs 6 Satz 2 bis 5 (provisorischer Abschluss: Zeitpunkt ‚in aussagekräftiger Form‘).
* § 61 Abs 1, Abs 3 Z 5, Abs 4, 5 und 7 (Prüfungsmaßstab, Niederschrift, Unterstützung durch das Amt), Abs 3 Z 4 Satz 1
  (mindestens halbjährlich: ob je Kalenderhalbjahr oder in Abständen von sechs Monaten, sagt der Text nicht), Abs 8 Satz 1,
  2, 4 und 5 (Tagesordnung und Ergänzungsverlangen der Fraktionen).
* §§ 62 bis 64 (Verordnung, Abgaben, Gemeindeeigentum).

-/

-- Modultabelle: §§ 55, 56, 57, 58, 59, 60 und 61 Sbg. GdO 2019 (Salzburg) | `defizit_gedeckt_ausgeglichen`, `einberufung_ein_mitglied_alt_neu`

namespace AustrianLawLean.SbgGO.Haushalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 55: Ausgeglichener Haushalt, Nachtrag und Vorlage -/

/-- § 55 Abs 4: verfügbare Mittel in Cent (liquide Mittel plus kurzfristige Forderungen minus kurzfristige Verbindlichkeiten
minus kurzfristige Finanzschulden). -/
def verfuegbareMittel (liquide forderungen verbindlichkeiten finanzschulden : Int) : Int :=
  liquide + forderungen - verbindlichkeiten - finanzschulden

/-- § 55 Abs 3: Ist der Finanzierungshaushalt ausgeglichen? `mittel` sind die verfügbaren Mittel nach Abs 4. -/
def ausgeglichen (einzahlungen auszahlungen mittel : Int) (finanzjahr : Nat) : Option Wertung :=
  if finanzjahr < 2020 then none
  else some
    (if einzahlungen = auszahlungen then .ja
     else if auszahlungen < einzahlungen then .offen
     else if auszahlungen - einzahlungen ≤ mittel then .ja else .nein)

/-- Ein negativer Saldo bis zur Höhe der verfügbaren Mittel ist ausgeglichen. Ausgewiesen: Der Satz entfaltet nur
`ausgeglichen`. -/
theorem defizit_gedeckt_ausgeglichen (e a m : Int) (j : Nat) (hj : 2020 ≤ j) (hd : e < a) (hm : a - e ≤ m) :
    ausgeglichen e a m j = some .ja := by
  unfold ausgeglichen
  have h1 : ¬ j < 2020 := by omega
  have h2 : e ≠ a := by omega
  have h3 : ¬ a < e := by omega
  simp [h1, h2, h3, hm]

/-- Mehr verfügbare Mittel machen aus einem ausgeglichenen Haushalt keinen unausgeglichenen. -/
theorem ausgeglichen_mono (e a m m' : Int) (j : Nat) (hm : m ≤ m') (h : ausgeglichen e a m j = some .ja) :
    ausgeglichen e a m' j = some .ja := by
  unfold ausgeglichen at h ⊢
  by_cases h1 : j < 2020
  · simp [h1] at h
  · by_cases h2 : e = a
    · simp [h1, h2]
    · by_cases h3 : a < e
      · simp [h1, h2, h3] at h
      · by_cases h4 : a - e ≤ m
        · have h5 : a - e ≤ m' := by omega
          simp [h1, h2, h3, h5]
        · simp [h1, h2, h3, h4] at h

/-- Beispiel: Forderungen, Schulden und ein gedecktes, ein genau gedecktes und ein ungedecktes Defizit. -/
example : verfuegbareMittel 50000000 2000000 1000000 500000 = 50500000 ∧
    ausgeglichen 100000000 100000000 0 2026 = some .ja ∧
    ausgeglichen 100000000 150500000 50500000 2026 = some .ja ∧
    ausgeglichen 100000000 150500001 50500000 2026 = some .nein ∧
    ausgeglichen 100000001 100000000 50500000 2026 = some .offen ∧
    ausgeglichen 100000000 100000001 (-1) 2026 = some .nein ∧
    ausgeglichen 100000000 100000000 0 2019 = none := by decide +kernel

/-- § 55 Abs 5: Nachtragsvoranschlag, wenn das Ziel des ausgeglichenen Haushalts im Lauf des Jahres gefährdet ist. Die
Antwort ist die Wertung selbst, ohne Gefährdung sagt Abs 5 nichts (`offen`). -/
def nachtragNachAbs5 (gefaehrdet : Wertung) : Wertung :=
  match gefaehrdet with
  | .ja => .ja
  | _ => .offen

/-- Beispiel. -/
example : nachtragNachAbs5 .ja = .ja ∧ nachtragNachAbs5 .nein = .offen ∧ nachtragNachAbs5 .offen = .offen := by decide

/-- § 55 Abs 6 letzter Satz: Vorlage des Voranschlages an die Landesregierung bis spätestens einen Monat nach Beginn des
Finanzjahres (Kalenderjahr, Abs 1). Eine Vorlage vor Beginn ist rechtzeitig. Ob der Monat ab dem 1. Jänner mit dem 31. Jänner
oder erst mit dem 1. Februar endet, sagt der Text nicht: Bis 31. Jänner ist die Antwort `ja`, am 1. Februar (und bis zu einem
verschobenen Fristende) `offen`, danach `nein`. -/
def voranschlagVorlageRechtzeitig (finanzjahr : Nat) (vorlage : Datum) : Option Wertung :=
  if finanzjahr < 2020 then none
  else if Datum.lt vorlage ⟨finanzjahr, 2, 1⟩ then some .ja
  else some (match binnenMonaten ⟨finanzjahr, 1, 1⟩ vorlage 1 with
    | .nein => .nein
    | _ => .offen)

/-- Beispiel: Der 1. Februar 2027 ist ein Montag, der 1. Februar 2026 ein Sonntag. -/
example : voranschlagVorlageRechtzeitig 2027 ⟨2026, 12, 20⟩ = some .ja ∧
    voranschlagVorlageRechtzeitig 2027 ⟨2027, 1, 31⟩ = some .ja ∧
    voranschlagVorlageRechtzeitig 2027 ⟨2027, 2, 1⟩ = some .offen ∧
    voranschlagVorlageRechtzeitig 2027 ⟨2027, 2, 2⟩ = some .nein ∧
    voranschlagVorlageRechtzeitig 2026 ⟨2026, 2, 1⟩ = some .offen ∧
    voranschlagVorlageRechtzeitig 2026 ⟨2026, 2, 2⟩ = some .offen ∧
    voranschlagVorlageRechtzeitig 2026 ⟨2026, 2, 3⟩ = some .nein ∧
    voranschlagVorlageRechtzeitig 2019 ⟨2019, 1, 2⟩ = none := by decide +kernel

/-! ## § 56: Mittelfristiger Finanzplan -/

/-- § 56 Abs 1: Liegt `jahr` in der Planungsperiode des Plans, der im laufenden Finanzjahr `laufend` beginnt (fünf Jahre)? -/
def imFinanzplan (laufend jahr : Nat) : Bool := decide (laufend ≤ jahr ∧ jahr < laufend + 5)

/-- Die Periode hat genau fünf Jahre: das erste und das fünfte sind darin, das Jahr davor und das sechste nicht. -/
theorem finanzplan_grenzen (j : Nat) (hj : 1 ≤ j) :
    imFinanzplan j j = true ∧ imFinanzplan j (j + 4) = true ∧ imFinanzplan j (j + 5) = false ∧
      imFinanzplan j (j - 1) = false := by
  unfold imFinanzplan
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp <;> omega

/-- Beispiel. -/
example : imFinanzplan 2027 2031 = true ∧ imFinanzplan 2027 2032 = false := by decide

/-! ## § 57: Erstellung des Voranschlages -/

/-- § 57 Abs 1 Z 1: Beschluss noch vor Beginn des Finanzjahres. -/
def beschlussVorJahresbeginn (finanzjahr : Nat) (beschluss : Datum) : Option Bool :=
  if finanzjahr < 2020 then none else some (Datum.lt beschluss ⟨finanzjahr, 1, 1⟩)

/-- § 57 Abs 1 Z 2: Bestand vor dem Beschluss eine Woche Einsicht in den Entwurf? `kundmachung` ist der Tag der
Veröffentlichung. -/
def einsichtswocheGewahrt (kundmachung beschluss : Datum) : Option Wertung :=
  if kundmachung.jahr < 2020 then none
  else some
    (if Datum.lt beschluss (kundmachung.plusTage 7) then .nein
     else
       match binnenTagen kundmachung beschluss 7 with
       | .nein => .ja
       | _ => .offen)

/-- Beispiel: Kundmachung am 1. Dezember 2026. -/
example : einsichtswocheGewahrt ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .offen ∧
    einsichtswocheGewahrt ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = some .ja ∧
    einsichtswocheGewahrt ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = some .offen ∧
    einsichtswocheGewahrt ⟨2026, 12, 1⟩ ⟨2026, 12, 7⟩ = some .nein ∧
    einsichtswocheGewahrt ⟨2026, 11, 10⟩ ⟨2026, 11, 18⟩ = some .ja ∧
    einsichtswocheGewahrt ⟨2019, 12, 1⟩ ⟨2019, 12, 20⟩ = none ∧
    beschlussVorJahresbeginn 2027 ⟨2026, 12, 31⟩ = some true ∧ beschlussVorJahresbeginn 2027 ⟨2027, 1, 1⟩ = some false ∧
    beschlussVorJahresbeginn 2019 ⟨2018, 12, 1⟩ = none := by decide +kernel

/-- Vor dem 23. Dezember 2026 lief die Frist mit der Auflage, die länger als eine Woche sein konnte: Ein Nein nach dem
siebenten Tag ist dann `offen`. -/
def alteAuflagefrist (kundmachung : Datum) : Wertung → Wertung
  | .nein => if Datum.lt kundmachung ⟨2026, 12, 23⟩ then .offen else .nein
  | w => w

/-- § 57 Abs 1 letzter Satz und Abs 2 letzter Satz: Anregungen innerhalb der Wochenfrist, das Verlangen nach der
vereinfachten Zusammenfassung vor Ablauf der Einsichtsfrist (dieselbe Woche). Bei Kundmachung vor dem 23. Dezember 2026
nach dem siebenten Tag `offen`. -/
def innerhalbEinsichtswoche (kundmachung handlung : Datum) : Option Wertung :=
  if kundmachung.jahr < 2020 then none
  else some (alteAuflagefrist kundmachung (binnenTagen kundmachung handlung 7))

/-- Beispiel. -/
example : innerhalbEinsichtswoche ⟨2026, 11, 10⟩ ⟨2026, 11, 17⟩ = some .ja ∧
    innerhalbEinsichtswoche ⟨2026, 11, 10⟩ ⟨2026, 11, 18⟩ = some .offen ∧
    innerhalbEinsichtswoche ⟨2026, 12, 23⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    innerhalbEinsichtswoche ⟨2026, 12, 22⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    innerhalbEinsichtswoche ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .offen ∧
    innerhalbEinsichtswoche ⟨2019, 12, 1⟩ ⟨2019, 12, 2⟩ = none := by decide +kernel

/-! ## § 58: Voranschlagsprovisorium -/

/-- Ergebnis des § 58. `keinProvisorium`: Der Voranschlag war beschlossen. -/
inductive Provisorium where
  | keinProvisorium
  | ermaechtigt
  | nichtGedeckt
  | offen
  deriving DecidableEq, Repr

/-- § 58 Z 1: Mittelverwendungen, wenn der Voranschlag zu Beginn des Finanzjahres nicht beschlossen ist, „bis zur
Beschlussfassung“. `beschlossen`: am Tag der Mittelverwendung liegt der Beschluss vor. `erforderlich`: bei sparsamster
Verwaltung erforderlich, um Einrichtungen zu erhalten und Aufgaben und Verpflichtungen zu erfüllen. -/
def ausgabeImProvisorium (beschlossen : Bool) (erforderlich : Wertung) : Provisorium :=
  if beschlossen then .keinProvisorium
  else
    match erforderlich with
    | .ja => .ermaechtigt
    | .nein => .nichtGedeckt
    | .offen => .offen

/-- § 58 Z 2: „die feststehenden Mittelaufbringungen im Ausmaß des Vorjahres“ einheben. Nicht feststehende und mehr als im
Vorjahr deckt Z 2 nicht, weniger regelt sie nicht ausdrücklich. -/
def einnahmeImProvisorium (beschlossen feststehend : Bool) (betrag vorjahr : Nat) : Provisorium :=
  if beschlossen then .keinProvisorium
  else if !feststehend then .nichtGedeckt
  else if betrag = vorjahr then .ermaechtigt
  else if vorjahr < betrag then .nichtGedeckt
  else .offen

/-- Beispiel: alle vier Ergebnisse. -/
example : ausgabeImProvisorium true .ja = .keinProvisorium ∧ ausgabeImProvisorium false .ja = .ermaechtigt ∧
    ausgabeImProvisorium false .nein = .nichtGedeckt ∧ ausgabeImProvisorium false .offen = .offen ∧
    einnahmeImProvisorium false true 100 100 = .ermaechtigt ∧ einnahmeImProvisorium false true 101 100 = .nichtGedeckt ∧
    einnahmeImProvisorium false true 99 100 = .offen ∧ einnahmeImProvisorium false false 100 100 = .nichtGedeckt ∧
    einnahmeImProvisorium true true 101 100 = .keinProvisorium := by decide

/-! ## § 59: Bindung an den Voranschlag -/

/-- § 59: Darf `betrag` aus dem Ansatz `ansatz` des Finanzjahres `finanzjahr` am Tag `tag` verfügt werden, nachdem
`verfuegt` daraus schon verfügt ist? Höchstens im veranschlagten Ausmaß, nur bis zum Ablauf des Finanzjahres und nur soweit
erforderlich (`erforderlich`). Ein Nachtragsvoranschlag ändert `ansatz`. -/
def verfuegungImAnsatz (finanzjahr : Nat) (ansatz verfuegt betrag : Nat) (erforderlich : Wertung) (tag : Datum) :
    Option Wertung :=
  if finanzjahr < 2020 then none
  else some (if tag.jahr = finanzjahr ∧ verfuegt + betrag ≤ ansatz then erforderlich else .nein)

/-- Über den Ansatz hinaus oder außerhalb des Finanzjahres: nein. -/
theorem verfuegung_nie_ueber_ansatz (j ansatz verfuegt betrag : Nat) (w : Wertung) (t : Datum) (hj : 2020 ≤ j)
    (h : ansatz < verfuegt + betrag ∨ t.jahr ≠ j) : verfuegungImAnsatz j ansatz verfuegt betrag w t = some .nein := by
  have h1 : ¬ j < 2020 := by omega
  have h2 : ¬ (t.jahr = j ∧ verfuegt + betrag ≤ ansatz) := by
    rcases h with h | h
    · omega
    · exact fun x => h x.1
  simp [verfuegungImAnsatz, h1, h2]

/-- Beispiel. -/
example : verfuegungImAnsatz 2026 1000 600 400 .ja ⟨2026, 12, 31⟩ = some .ja ∧
    verfuegungImAnsatz 2026 1000 600 400 .offen ⟨2026, 12, 31⟩ = some .offen ∧
    verfuegungImAnsatz 2026 1000 600 401 .ja ⟨2026, 12, 31⟩ = some .nein ∧
    verfuegungImAnsatz 2026 1000 0 1 .ja ⟨2027, 1, 1⟩ = some .nein ∧
    verfuegungImAnsatz 2019 1000 0 1 .ja ⟨2019, 1, 1⟩ = none := by decide +kernel

/-! ## § 60: Rechnungsabschluss -/

/-- § 60 Abs 1: erstellt und der Gemeindevertretung vorgelegt spätestens 16 Wochen (112 Tage) nach Ablauf des Finanzjahres. -/
def abschlussRechtzeitig (finanzjahr : Nat) (vorlage : Datum) : Option Wertung :=
  if finanzjahr < 2020 then none else some (binnenTagen ⟨finanzjahr, 12, 31⟩ vorlage 112)

/-- § 60 Abs 2: schriftliche Einwendungen innerhalb der Wochenfrist der Einsicht. Bei Kundmachung vor dem
23. Dezember 2026 nach dem siebenten Tag `offen`. -/
def einwendungRechtzeitig (kundmachung einwendung : Datum) : Option Wertung :=
  if kundmachung.jahr < 2020 then none
  else some (alteAuflagefrist kundmachung (binnenTagen kundmachung einwendung 7))

/-- § 60 Abs 6 (seit 4. April 2020): Darf vom Termin des Abs 5 abgewichen werden, weil außergewöhnliche Ereignisse den
Dienstbetrieb erheblich beeinträchtigen? „kann ausnahmsweise“: eine Befugnis, keine Pflicht. -/
def abweichenErlaubt (erheblichBeeintraechtigt : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag (if Datum.lt stichtag ⟨2020, 4, 4⟩ then .nein else erheblichBeeintraechtigt)

/-- § 60 Abs 5: der beschlossene Rechnungsabschluss an die Landesregierung spätestens bis 30. April des Folgejahres.
Verschiebt sich der 30. April, ist der Werktag danach offen. Ist er verspätet und kommt die Ausnahme des Abs 6
(`erheblichBeeintraechtigt`) in Betracht, ist die Antwort `offen` (dann gelten die Pflichten des Abs 6 Satz 2 und 3). -/
def abschlussAnLandRechtzeitig (finanzjahr : Nat) (erheblichBeeintraechtigt : Wertung) (vorlage : Datum) : Option Wertung :=
  if finanzjahr < 2020 then none
  else if Datum.le vorlage ⟨finanzjahr + 1, 4, 30⟩ then some .ja
  else
    some (match binnenTagen ⟨finanzjahr + 1, 4, 30⟩ vorlage 0, erheblichBeeintraechtigt with
     | .nein, .nein => .nein
     | _, _ => .offen)

/-- Beispiel: 16 Wochen nach Ende 2026 sind der 22. April 2027, nach Ende 2027 der 21. April 2028 (Schaltjahr). -/
example : abschlussRechtzeitig 2026 ⟨2027, 4, 22⟩ = some .ja ∧ abschlussRechtzeitig 2026 ⟨2027, 4, 23⟩ = some .nein ∧
    abschlussRechtzeitig 2027 ⟨2028, 4, 21⟩ = some .ja ∧ abschlussRechtzeitig 2027 ⟨2028, 4, 22⟩ = some .nein ∧
    abschlussRechtzeitig 2019 ⟨2020, 1, 1⟩ = none ∧
    einwendungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ = some .ja ∧
    einwendungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ = some .nein ∧
    einwendungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 20⟩ = some .offen ∧
    einwendungRechtzeitig ⟨2019, 4, 1⟩ ⟨2019, 4, 2⟩ = none := by decide +kernel

/-- Beispiel: Der 30. April 2027 ist ein Freitag; der 30. April 2028 ein Sonntag, dann ist der 2. Mai offen. -/
example : abschlussAnLandRechtzeitig 2026 .nein ⟨2027, 4, 30⟩ = some .ja ∧
    abschlussAnLandRechtzeitig 2026 .nein ⟨2027, 5, 1⟩ = some .nein ∧
    abschlussAnLandRechtzeitig 2027 .nein ⟨2028, 4, 30⟩ = some .ja ∧
    abschlussAnLandRechtzeitig 2027 .nein ⟨2028, 5, 2⟩ = some .offen ∧
    abschlussAnLandRechtzeitig 2027 .nein ⟨2028, 5, 3⟩ = some .nein ∧
    abschlussAnLandRechtzeitig 2019 .nein ⟨2020, 4, 30⟩ = none ∧
    abschlussAnLandRechtzeitig 2026 .ja ⟨2027, 5, 10⟩ = some .offen ∧
    abschlussAnLandRechtzeitig 2026 .offen ⟨2027, 5, 10⟩ = some .offen ∧
    abweichenErlaubt .ja ⟨2020, 4, 4⟩ = some .ja ∧ abweichenErlaubt .ja ⟨2020, 4, 3⟩ = some .nein ∧
    abweichenErlaubt .offen ⟨2026, 4, 30⟩ = some .offen ∧ abweichenErlaubt .ja ⟨2019, 4, 30⟩ = none := by decide +kernel

/-! ## § 61: Überprüfungsausschuss -/

/-- § 61 Abs 2: Prüft der Ausschuss eine Unternehmung? Bei eigener Rechtspersönlichkeit ist entweder mindestens 50 % des
Kapitals oder tatsächliche Beherrschung nötig; eine zumindest jährliche Prüfung durch Befugte schließt ihn aus. Abs 2
erweitert die Prüfung („weiters“) und sagt nichts über Unternehmungen ohne eigene Rechtspersönlichkeit, die Teil der
Gemeindegebarung nach Abs 1 sein können: `offen`. -/
def prueftUnternehmung (eigeneRechtspersoenlichkeit : Bool) (anteil kapital : Nat) (beherrscht : Wertung)
    (jaehrlichePruefungVorgesehen : Bool) : Wertung :=
  if !eigeneRechtspersoenlichkeit then .offen
  else if jaehrlichePruefungVorgesehen then .nein
  else Wertung.oder (if kapital ≤ anteil * 2 then .ja else .nein) beherrscht

/-- Beispiel: genau die Hälfte genügt. -/
example : prueftUnternehmung true 50 100 .nein false = .ja ∧ prueftUnternehmung true 49 100 .nein false = .nein ∧
    prueftUnternehmung true 49 100 .ja false = .ja ∧ prueftUnternehmung true 49 100 .offen false = .offen ∧
    prueftUnternehmung false 100 100 .ja false = .offen ∧ prueftUnternehmung false 0 100 .nein true = .offen ∧ prueftUnternehmung true 100 100 .ja true = .nein := by decide

/-- § 61 Abs 3 Z 2: Darf die Person Mitglied oder Ersatzmitglied sein? Ausgeschlossen sind die Bürgermeisterin oder der
Bürgermeister und Gemeinderätinnen und Gemeinderäte, die in der laufenden Amtsperiode mit Angelegenheiten nach § 49 Abs 1
beauftragt sind oder waren. Andere Gründe prüft Z 2 nicht. -/
def ausschussmitgliedNachZ2 (buergermeister gemeinderatBeauftragtInPeriode : Bool) : Bool :=
  !buergermeister && !gemeinderatBeauftragtInPeriode

/-- § 61 Abs 3 Z 3: Darf eine Person der Fraktion der Bürgermeisterin oder des Bürgermeisters den Vorsitz oder die
Stellvertretung führen? Seit dem 9. Februar 2024 gilt das Verbot nur, wenn die Gemeindevertretung mehr als eine Fraktion
hat. `false` heißt: verboten. -/
def vorsitzZulaessig (fraktionDesBuergermeisters : Bool) (fraktionen : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag
    (!fraktionDesBuergermeisters || (Datum.le ⟨2024, 2, 9⟩ stichtag && decide (fraktionen ≤ 1)))

/-- § 61 Abs 3 Z 4: Muss der Ausschuss auf Verlangen einberufen werden? `verlangende` Mitglieder von `mitglieder`; bis zum
22. Dezember 2026 genügte eines, seither braucht es ein Viertel. Ein Ausschuss ohne Mitglieder und mehr Verlangende als
Mitglieder sind unmöglich: `none`. -/
def einberufungsPflicht (verlangende mitglieder : Nat) (stichtag : Datum) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < verlangende then none else
  seit ⟨2020, 1, 1⟩ stichtag
    (if Datum.le ⟨2026, 12, 23⟩ stichtag then decide (0 < verlangende ∧ mitglieder ≤ verlangende * 4)
     else decide (0 < verlangende))

/-- Ein einzelnes Mitglied von mehr als vier: bis 22. Dezember 2026 Einberufungspflicht, seit dem 23. keine mehr. -/
theorem einberufung_ein_mitglied_alt_neu (m : Nat) (hm : 4 < m) :
    einberufungsPflicht 1 m ⟨2026, 12, 22⟩ = some true ∧ einberufungsPflicht 1 m ⟨2026, 12, 23⟩ = some false := by
  have alt : Datum.le ⟨2026, 12, 23⟩ ⟨2026, 12, 22⟩ = false := by decide +kernel
  have neu : Datum.le ⟨2026, 12, 23⟩ ⟨2026, 12, 23⟩ = true := by decide +kernel
  have s1 : Datum.le ⟨2020, 1, 1⟩ ⟨2026, 12, 22⟩ = true := by decide +kernel
  have s2 : Datum.le ⟨2020, 1, 1⟩ ⟨2026, 12, 23⟩ = true := by decide +kernel
  have h : ¬ m ≤ 1 * 4 := by omega
  have g : m ≠ 0 := by omega
  have g1 : ¬ m < 1 := by omega
  simp [einberufungsPflicht, seit, alt, neu, s1, s2, h, g, g1]

/-- § 61 Abs 3 Z 4 letzter Halbsatz: die Sitzung „innerhalb von zwei Wochen ab Einbringung dieses Verlangens“. -/
def sitzungstagInFrist (verlangen sitzung : Datum) : Option Wertung :=
  if verlangen.jahr < 2020 then none else some (binnenTagen verlangen sitzung 14)

/-- § 61 Abs 6: Ist der Nachweis der widmungsgemäßen Verwendung einer Förderung dem Ausschuss zur Verfügung zu stellen?
Maß: mehr als 0,3 % der Einzahlungen der operativen Gebarung abzüglich der Interessentenbeiträge des aktuellen
Voranschlages (`basis`). -/
def nachweisAnAusschuss (foerderung basis : Nat) : Bool := !imAnteil foerderung basis 3 1000

/-- Genau 0,3 % lösen die Vorlage nicht aus. -/
theorem genau_drei_promille_nicht (k : Nat) : nachweisAnAusschuss (k * 3) (k * 1000) = false := by
  unfold nachweisAnAusschuss
  rw [imAnteil_genau]
  rfl

/-- § 61 Abs 8 (seit 23. Dezember 2026): Vorschlag für die Tagesordnung zwei Wochen vor der Sitzung an die Mitglieder.
`none`: vorher nicht geregelt. Für Sitzungen vor dem 6. Jänner 2027 lagen die zwei Wochen ganz oder teils vor dem
Inkrafttreten; ein spätes Versenden ist dann `offen`. -/
def tagesordnungsVorschlagRechtzeitig (sitzung uebermittlung : Datum) : Option Wertung :=
  if Datum.lt sitzung ⟨2026, 12, 23⟩ then none
  else
    some (match vorDemTagRueckwaerts sitzung uebermittlung 14 with
     | .ja => .ja
     | w => if Datum.lt sitzung ⟨2027, 1, 6⟩ then .offen else w)

/-- Beispiel: Vorsitz, Verlangen, Frist, Förderung und Tagesordnung. -/
example : ausschussmitgliedNachZ2 false false = true ∧ ausschussmitgliedNachZ2 true false = false ∧
    ausschussmitgliedNachZ2 false true = false ∧
    vorsitzZulaessig false 3 ⟨2026, 1, 1⟩ = some true ∧ vorsitzZulaessig true 1 ⟨2024, 2, 9⟩ = some true ∧
    vorsitzZulaessig true 1 ⟨2024, 2, 8⟩ = some false ∧ vorsitzZulaessig true 2 ⟨2026, 1, 1⟩ = some false ∧
    vorsitzZulaessig true 1 ⟨2019, 12, 31⟩ = none ∧
    einberufungsPflicht 2 8 ⟨2027, 3, 1⟩ = some true ∧ einberufungsPflicht 2 9 ⟨2027, 3, 1⟩ = some false ∧
    einberufungsPflicht 0 4 ⟨2026, 3, 1⟩ = some false ∧ einberufungsPflicht 0 0 ⟨2027, 3, 1⟩ = none ∧
    einberufungsPflicht 5 4 ⟨2027, 3, 1⟩ = none ∧ einberufungsPflicht 4 4 ⟨2027, 3, 1⟩ = some true ∧
    einberufungsPflicht 1 4 ⟨2019, 3, 1⟩ = none := by decide +kernel

/-- Beispiel. -/
example : sitzungstagInFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    sitzungstagInFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧ sitzungstagInFrist ⟨2019, 3, 1⟩ ⟨2019, 3, 2⟩ = none ∧
    nachweisAnAusschuss 300001 100000000 = true ∧ nachweisAnAusschuss 300000 100000000 = false ∧
    tagesordnungsVorschlagRechtzeitig ⟨2027, 1, 18⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    tagesordnungsVorschlagRechtzeitig ⟨2027, 1, 18⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    tagesordnungsVorschlagRechtzeitig ⟨2026, 12, 28⟩ ⟨2026, 12, 27⟩ = some .offen ∧
    tagesordnungsVorschlagRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 1⟩ = none := by decide +kernel

-- Erstes Jahr 2020, und seit dem 23. Dezember 2026 bei vier Mitgliedern eines, aber nicht null Verlangende.
example : innerhalbEinsichtswoche ⟨2020, 3, 2⟩ ⟨2020, 3, 3⟩ = some .ja ∧
    einwendungRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 3, 3⟩ = some .ja := by decide +kernel
example : einberufungsPflicht 1 4 ⟨2027, 3, 1⟩ = some true ∧ einberufungsPflicht 0 4 ⟨2027, 3, 1⟩ = some false := by
  decide +kernel

end AustrianLawLean.SbgGO.Haushalt

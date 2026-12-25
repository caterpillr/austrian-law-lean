import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Fischereiaufseher, Fangstatistik, Gastkarte und Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 29 (`LWI40015036`), § 56 (`LWI40008689`), § 57 (`LWI40015040`),
§ 57c (`LWI40015043`), § 64 (`LWI40015044`); Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen im Gebiete der Stadt
Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948; §§ 29, 57, 57c und 64 in der Fassung LGBl Nr 72/2021.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 29 Abs 2:** „Fischergastkarten gelten für die Dauer von dreißig Tagen ab Ausfolgung und nur für die darauf bezeichneten
  Fischwässer.“
* **§ 56 Abs 1:** Die Fangstatistik ist „bis spätestens 31. Jänner des folgenden Jahres zu übermitteln.“
* **§ 56 Abs 2:** Die Gesamtstatistik ist „bis spätestens 1. März des folgenden Jahres dem Wiener Fischereiausschuß vorzulegen.“
* **§ 57 Abs 4:** „Als Fischereiaufseher darf nur eine eigenberechtigte Person bestellt werden, die a) die österreichische
  Staatsbürgerschaft besitzt“
* **§ 57 Abs 5:** Nicht vertrauenswürdig ist, wer „wegen eines Verbrechens oder wegen eines gegen die Umwelt, gegen die körperliche
  Sicherheit oder gegen die Sittlichkeit verstoßenden Vergehens rechtskräftig verurteilt ist oder mindestens dreimal wegen einer
  Übertretung von Bundes- oder Landesvorschriften zum Schutz der Umwelt rechtskräftig bestraft worden ist.“
* **§ 57c Abs 6:** „Eine Wiederholung der Prüfung ist frühestens nach drei Monaten zulässig.“
* **§ 64 Abs 1:** „ist mit einer Geldstrafe bis zu 1 400 Euro zu bestrafen.“ Abs 2: bei erschwerenden Umständen „bis zu 2 100 Euro“.

## Geltungsbeginn

§§ 29, 57, 57c und 64 gelten in dieser Fassung seit 14. Dezember 2021, § 56 seit 1. Jänner 2014. Vorher galten andere Regeln: Die
Gastkarte galt drei Wochen (`LWI40008661`), Aufseher brauchten unter anderem die Prüfung und seit drei Jahren eine Fischerkarte
(`LWI40008690`); die Strafrahmen des § 64 waren dieselben (`LWI40013211`), dort am 1. Dezember 2021 gelesen. Für frühere Tage
antworten die Funktionen mit `none`.

## Lesarten

* **„rechtskräftig verurteilt ist“:** Die Eingabe meint eine noch nicht getilgte Verurteilung; § 57 Abs 5 nennt die Tilgung nicht
  (Analogie zum Tilgungsgesetz 1972).
* **Getilgte Verwaltungsstrafen:** § 57 Abs 5 zählt „mindestens dreimal“ ohne Zeitraum (anders Vorarlberg, § 20 Abs 4 lit b). Nach
  § 55 Abs 1 VStG (`NOR40205659`) gilt eine Verwaltungsstrafe, sofern gesetzlich nicht anderes bestimmt ist, fünf Jahre nach
  Rechtskraft als getilgt. Reichen erst getilgte Strafen für die Zahl drei, ist das Ergebnis offen (Übertragung der Entscheidung zur
  Jagdkarte, siehe Rechtsprechung: Analogie).
* **Gastkarte, 30 Tage ab Ausfolgung:** Die ersten 30 Tage mit dem Tag der Ausfolgung sind sicher erfasst, der 30. Tag nach ihr ist
  offen (Tag der Ausfolgung mitgezählt oder nicht, § 902 Abs 1 ABGB gegen den Wortlaut ‚für die Dauer‘).
* **Statistiktermine auf freien Tagen:** Der Text verschiebt nicht; ob § 33 Abs 2 AVG für die Übermittlung an den
  Ausübungsberechtigten oder den Ausschuss gilt, ist offen (zwischen dem Kalendertag und dem nächsten Werktag).

## Rechtsprechung

Abfragen am 25. Dezember 2026 (VwGH und Justiz, Suchwort ‚Fischereiaufseher‘): keine Treffer.

* VwGH 23. 10. 2013, 2011/03/0099 (`ECLI:AT:VWGH:2013:2011030099.X03`), zum Oö. Jagdgesetz: »sind doch die Tilgungswirkungen des § 55 VStG nicht etwa eingeschränkt auf Verwaltungsstrafverfahren«.

## Befunde

* **Drei nicht getilgte Bestrafungen schließen aus (`dreimal_nicht_getilgt`):** Einen eigenen Zeitraum wie in Vorarlberg nennt das
  Gesetz nicht; bei getilgten Strafen ist das Ergebnis offen (`dreimal_getilgt_offen`).
* **Zwei Bestrafungen allein schließen nicht aus (`zweimal_genuegt_nicht`).**

## Nicht modelliert

* @nicht-modelliert 20000446/p29/abs1: Berechtigung zur Ausstellung der Gastkarten.
* @nicht-modelliert 20000446/p29/abs3: Angaben auf der Gastkarte und Ausweispflicht; ohne Zahl oder Frist.
* @nicht-modelliert 20000446/p56/abs3: Verordnungsermächtigung zu den Fangstatistiken.
* @nicht-modelliert 20000446/p57/abs1: Aufgabe der Beaufsichtigung, ohne Schwelle.
* @nicht-modelliert 20000446/p57/abs2: Pflicht zur Bestellung in entsprechender Anzahl, ohne Zahl.
* @nicht-modelliert 20000446/p57/abs3: Ersatzbestellung durch den Magistrat.
* @nicht-modelliert 20000446/p57/abs7: Entfall einzelner Prüfungsgegenstände bei gleichwertiger Ausbildung.
* @nicht-modelliert 20000446/p57c/abs1: Zusammensetzung der Prüfungskommission.
* @nicht-modelliert 20000446/p57c/abs2/satz1: Zulassung nur mit den Voraussetzungen des § 57 Abs 4; diese prüft `bestellbar`.
* @nicht-modelliert 20000446/p57c/abs2/satz2: Einleitung zur Aufzählung der Beilagen.
* @nicht-modelliert 20000446/p57c/abs2/lita: Staatsbürgerschaftsnachweis; Beilage ohne Frist oder Schwelle.
* @nicht-modelliert 20000446/p57c/abs2/litc: Meldebestätigung; Beilage ohne Frist oder Schwelle.
* @nicht-modelliert 20000446/p57c/abs2/litd: Nachweis der gültigen Fischerkarte; die Karte selbst ist Eingabe in `kenntnisseNachgewiesen`.
* @nicht-modelliert 20000446/p57c/abs2/lite: Mitteilung des Ausübungsberechtigten über die beabsichtigte Bestellung.
* @nicht-modelliert 20000446/p57c/abs2/s1: Zuständigkeit des Magistrats und Bekanntgabe von Ort und Zeit.
* @nicht-modelliert 20000446/p57c/abs3: Leitung, Ausschluss und Rücktritt.
* @nicht-modelliert 20000446/p57c/abs4: Inhalt der Prüfung.
* @nicht-modelliert 20000446/p57c/abs5: Beurteilung und Zeugnis.
* @nicht-modelliert 20000446/p57c/abs7: Entschädigung der Kommissionsmitglieder.
* @nicht-modelliert 20000446/p57c/abs8: Kostenbeitrag in vorgeschriebener Höhe.
* @nicht-modelliert 20000446/p64/abs5: Verständigung des Ausschusses.
* @nicht-modelliert 20000446/p64/abs6: Ausschluss des § 33a VStG.
* § 26 (Fristen und Flächenschwelle), §§ 57a, 57b, 58 (Bestätigung, Befugnisse), §§ 32 bis 55, § 65 (Verfall).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 56, 57, 57c und 64 Wiener Fischereigesetz: Gastkarte, Fangstatistik, Fischereiaufseher, Strafrahmen | `dreimal_nicht_getilgt`, `zweimal_genuegt_nicht`, `strafrahmen_hoechstens_wrfisch`

namespace AustrianLawLean.WrFischG.Aufsicht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

def standNeu : Datum := ⟨2021, 12, 14⟩
def stand56 : Datum := ⟨2014, 1, 1⟩

/-! ## Fischergastkarte (§ 29) -/

/-- § 29 Abs 2: Gilt die am `ausfolgung` ausgefolgte Gastkarte am `tag`? Der 30. Tag nach der Ausfolgung ist offen.

Geprüft wird nur die Dauer, nicht das Fischwasser, die Vollständigkeit (Abs 3) oder eine Ungültigerklärung (Abs 5).

@key p29/abs2 -/
def gastkarteGilt (ausfolgung tag : Datum) : Option Wertung :=
  if Datum.lt ausfolgung standNeu then none else
    some <|
      let a := Datum.toTag ausfolgung
      let t := Datum.toTag tag
      if t < a then nein else if t ≤ a + 29 then ja else if t = a + 30 then offen else nein

example : gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = some ja ∧ gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some ja ∧
    gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = some offen ∧ gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ = some nein ∧
    gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = some nein ∧ gastkarteGilt ⟨2021, 6, 1⟩ ⟨2021, 6, 2⟩ = none := by decide +kernel

/-- § 29 Abs 4: der im Text genannte Kalendertag für das Verzeichnis der im Jahr `jahr` ausgegebenen Gastkarten. Ob sich die Frist
verschiebt, wenn er auf einen freien Tag fällt, ist offen wie bei der Fangstatistik (Lesarten im Kopf) und hier nicht gerechnet.

@key p29/abs4 -/
def gastkartenVerzeichnisBis (jahr : Nat) : Option Datum := if jahr < 2022 then none else some ⟨jahr + 1, 1, 31⟩

/-- § 29 Abs 5: Ist eine Sperre der Gastkartenausstellung über `monate` Monate zulässig? Nur bei rechtskräftiger Bestrafung wegen
der Gastkartenbestimmungen, für mindestens einen Monat (eine Sperre von null Monaten ist keine) und höchstens zwei Jahre; „angemessen“
prüft das Modell nicht.

@key p29/abs5 -/
def sperreImRahmen (tag : Datum) (bestraft : Bool) (monate : Nat) : Option Bool :=
  if Datum.lt tag standNeu then none else some (bestraft && decide (0 < monate) && decide (monate ≤ 24))

example : gastkartenVerzeichnisBis 2026 = some ⟨2027, 1, 31⟩ ∧ gastkartenVerzeichnisBis 2021 = none ∧
    sperreImRahmen ⟨2026, 1, 1⟩ true 24 = some true ∧ sperreImRahmen ⟨2026, 1, 1⟩ true 25 = some false ∧
    sperreImRahmen ⟨2026, 1, 1⟩ false 1 = some false ∧ sperreImRahmen ⟨2026, 1, 1⟩ true 0 = some false ∧
    sperreImRahmen ⟨2026, 1, 1⟩ true 1 = some true := by decide

/-- Die Fassung beginnt am 14. Dezember 2021. -/
example : sperreImRahmen ⟨2021, 12, 13⟩ true 1 = none ∧ sperreImRahmen ⟨2021, 12, 14⟩ true 1 = some true := by decide

/-! ## Fangstatistik (§ 56) -/

/-- § 56 Abs 1 und 2: die beiden Übermittlungen. -/
inductive Statistik where
  | einzeln
  | gesamt
  deriving DecidableEq, Repr

/-- Der Kalendertag nach dem Text: 31. Jänner bzw. 1. März des folgenden Jahres. -/
def stichtagStatistik (s : Statistik) (fangjahr : Nat) : Datum :=
  match s with
  | .einzeln => ⟨fangjahr + 1, 1, 31⟩
  | .gesamt => ⟨fangjahr + 1, 3, 1⟩

/-- Ist die Übermittlung der Fangstatistik des Jahres `fangjahr` am `tag` rechtzeitig? Zwischen Kalendertag und nächstem Werktag
offen (Lesart).

@key p56/abs1
@key p56/abs2 -/
def statistikRechtzeitig (k : Fristkalender) (s : Statistik) (fangjahr : Nat) (tag : Datum) : Option Wertung :=
  if fangjahr < 2014 || tag.jahr < fangjahr then none else
    let t := Datum.toTag (stichtagStatistik s fangjahr)
    some ((Ende.aus t (Regel.avg33.ende k t).spaet).rechtzeitig (Datum.toTag tag))

/-- Der 31. Jänner 2027 ist ein Sonntag: Am 1. Februar 2027 ist offen. -/
example : statistikRechtzeitig kalender2026 .einzeln 2026 ⟨2027, 1, 31⟩ = some ja ∧
    statistikRechtzeitig kalender2026 .einzeln 2026 ⟨2027, 2, 1⟩ = some offen ∧
    statistikRechtzeitig kalender2026 .einzeln 2026 ⟨2027, 2, 2⟩ = some nein ∧
    statistikRechtzeitig kalender2026 .gesamt 2025 ⟨2026, 3, 1⟩ = some ja ∧
    statistikRechtzeitig kalender2026 .gesamt 2025 ⟨2026, 3, 3⟩ = some nein ∧
    statistikRechtzeitig kalender2026 .gesamt 2013 ⟨2014, 1, 1⟩ = none := by decide +kernel

/-! ## Fischereiaufseher (§ 57) -/

/-- Wer bestellt werden soll. -/
structure Bewerber where
  eigenberechtigt : Bool
  oesterreicher : Bool
  eignung : Wertung
  /-- Verurteilung wegen eines Verbrechens oder eines in Abs 5 genannten Vergehens (nicht getilgt). -/
  verurteiltAbs5 : Bool
  /-- Zahl der nicht getilgten rechtskräftigen Bestrafungen wegen Übertretungen von Umweltschutzvorschriften. -/
  umweltStrafen : Nat
  /-- Zahl der nach § 55 VStG bereits getilgten solchen Bestrafungen. -/
  getilgteStrafen : Nat
  vertrauen : Wertung
  kenntnisse : Wertung

/-- § 57 Abs 5 mit Abs 4 lit b: Ist die Vertrauenswürdigkeit gegeben?

@key p57/abs5 -/
def vertrauenswuerdig (b : Bewerber) : Wertung :=
  if b.verurteiltAbs5 || decide (3 ≤ b.umweltStrafen) then nein
  else if 3 ≤ b.umweltStrafen + b.getilgteStrafen then und offen b.vertrauen
  else b.vertrauen

/-- § 57 Abs 4: Darf die Person bestellt werden (Bestellung am `tag`)? Die Bestellung wirkt erst mit der Bestätigung (§ 57a).

@key p57/abs4 -/
def bestellbar (tag : Datum) (b : Bewerber) : Option Wertung :=
  if Datum.lt tag standNeu then none else
    some (und (ofBool (b.eigenberechtigt && b.oesterreicher)) (und b.eignung (und (vertrauenswuerdig b) b.kenntnisse)))

def musterBewerber : Bewerber := ⟨true, true, ja, false, 0, 0, ja, ja⟩

/-- Drei nicht getilgte Bestrafungen schließen aus. (Ausgewiesen: entfaltet die Definition.) -/
theorem dreimal_nicht_getilgt (b : Bewerber) (h : 3 ≤ b.umweltStrafen) : vertrauenswuerdig b = nein := by
  simp [vertrauenswuerdig, h]

/-- Kommt die Zahl drei nur mit getilgten Strafen zustande, ist es offen. -/
theorem dreimal_getilgt_offen :
    vertrauenswuerdig { musterBewerber with getilgteStrafen := 3 } = offen ∧
    vertrauenswuerdig { musterBewerber with umweltStrafen := 2, getilgteStrafen := 1 } = offen ∧
    vertrauenswuerdig { musterBewerber with getilgteStrafen := 2 } = ja := by decide

/-- Zwei Bestrafungen allein nicht. -/
theorem zweimal_genuegt_nicht :
    vertrauenswuerdig { musterBewerber with umweltStrafen := 2 } = ja ∧
    vertrauenswuerdig { musterBewerber with umweltStrafen := 3 } = nein := by decide

example : vertrauenswuerdig { musterBewerber with umweltStrafen := 7 } = nein := dreimal_nicht_getilgt _ (by decide)

example : bestellbar ⟨2026, 1, 1⟩ musterBewerber = some ja ∧
    bestellbar ⟨2026, 1, 1⟩ { musterBewerber with verurteiltAbs5 := true } = some nein ∧
    bestellbar ⟨2026, 1, 1⟩ { musterBewerber with oesterreicher := false, eignung := offen } = some nein ∧
    bestellbar ⟨2026, 1, 1⟩ { musterBewerber with kenntnisse := offen } = some offen ∧
    bestellbar ⟨2021, 12, 13⟩ musterBewerber = none := by decide

/-- § 57 Abs 6: Sind die Kenntnisse nachgewiesen? `ja` mit bestandener Aufseherprüfung und gültiger Fischerkarte; die Prüfung
entfällt nach der Staatsprüfung für den Försterdienst oder den höheren Forstdienst. Der Text sagt „insbesondere“: sonst offen.

@key p57/abs6 -/
def kenntnisseNachgewiesen (tag : Datum) (pruefungBestanden forstStaatspruefung gueltigeFischerkarte : Bool) : Option Wertung :=
  if Datum.lt tag standNeu then none else
    some (if (pruefungBestanden || forstStaatspruefung) && gueltigeFischerkarte then ja else offen)

example : kenntnisseNachgewiesen ⟨2026, 1, 1⟩ true false true = some ja ∧
    kenntnisseNachgewiesen ⟨2026, 1, 1⟩ false true true = some ja ∧
    kenntnisseNachgewiesen ⟨2026, 1, 1⟩ true false false = some offen ∧
    kenntnisseNachgewiesen ⟨2026, 1, 1⟩ false false true = some offen ∧
    kenntnisseNachgewiesen ⟨2021, 12, 13⟩ true false true = none := by decide

/-! ## Aufseherprüfung (§ 57c) -/

/-- § 57c Abs 2 lit b: Ist die Strafregisterbescheinigung am Tag des Ansuchens nicht älter als drei Monate? Die Voraussetzungen des
§ 57 Abs 4 prüft `bestellbar`.

`none` auch für eine nach dem Ansuchen ausgestellte Bescheinigung.

@key p57c/abs2/litb -/
def bescheinigungAktuell (ausgestellt ansuchen : Datum) : Option Bool :=
  if Datum.lt ansuchen standNeu || Datum.lt ansuchen ausgestellt then none
  else some (Datum.le ansuchen (Datum.plusMonate ausgestellt 3))

/-- § 57c Abs 6: Ist die Wiederholung am `neu` zulässig (frühestens nach drei Monaten)? Am Tag, an dem die drei Monate
(§ 32 Abs 2 AVG) enden, ist es offen.

@key p57c/abs6 -/
def wiederholungZulaessig (letzterAntritt neu : Datum) : Option Wertung :=
  if Datum.lt letzterAntritt standNeu then none
  else if neu = Datum.plusMonate letzterAntritt 3 then some offen
  else some (ofBool (Datum.lt (Datum.plusMonate letzterAntritt 3) neu))

example : bescheinigungAktuell ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧ bescheinigungAktuell ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    bescheinigungAktuell ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some true ∧ bescheinigungAktuell ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some false ∧
    wiederholungZulaessig ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some offen ∧ wiederholungZulaessig ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = some nein ∧
    wiederholungZulaessig ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some ja := by
  decide

example : bescheinigungAktuell ⟨2021, 12, 1⟩ ⟨2021, 12, 13⟩ = none ∧ bescheinigungAktuell ⟨2021, 12, 1⟩ ⟨2021, 12, 14⟩ = some true := by
  decide

/-! ## Strafen (§ 64) -/

/-- Die Umstände einer Übertretung nach § 64 Abs 1. -/
structure Tat where
  /-- Fällt die Tat in die Zuständigkeit der ordentlichen Gerichte? Dann keine Verwaltungsübertretung. -/
  gerichtlich : Bool
  erschwerend : Bool
  schonBestraft : Bool
  /-- Zusammenhang mit Widerstand gegen die Staatsgewalt oder tätlichem Angriff auf einen Beamten. -/
  widerstand : Bool

/-- § 64 Abs 1 und 2: Höchststrafe in Euro; `none`: vor dem 14. Dezember 2021 oder gerichtlich strafbar.

@key p64/abs1
@key p64/abs2 -/
def hoechststrafe (tattag : Datum) (t : Tat) : Option Nat :=
  if Datum.lt tattag standNeu || t.gerichtlich then none else some (if t.erschwerend then 2100 else 1400)

/-- Nie mehr als 2 100 Euro. (Ausgewiesen: entfaltet die Definition.) -/
theorem strafrahmen_hoechstens_wrfisch (d : Datum) (t : Tat) (h : Nat) (e : hoechststrafe d t = some h) : h ≤ 2100 := by
  unfold hoechststrafe at e
  split at e
  · simp at e
  · split at e <;> simp at e <;> omega

/-- § 64 Abs 3: Höchstdauer in Monaten, auf die der Verlust der Fähigkeit zum Besitz einer Fischerkarte oder Gastkarte erkannt werden
kann (Befugnis; 0: nicht möglich).

@key p64/abs3 -/
def entzugHoechstMonate (tattag : Datum) (t : Tat) : Option Nat :=
  if Datum.lt tattag standNeu || t.gerichtlich then none else some (if t.schonBestraft || t.widerstand then 36 else 0)

/-- § 64 Abs 4: Der Versuch ist strafbar, im Rahmen derselben Höchststrafe (Lesart: keine eigene).

@key p64/abs4 -/
def hoechststrafeVersuch (tattag : Datum) (t : Tat) : Option Nat := hoechststrafe tattag t

def musterTat : Tat := ⟨false, false, false, false⟩

example : hoechststrafe ⟨2026, 1, 1⟩ musterTat = some 1400 ∧
    hoechststrafe ⟨2026, 1, 1⟩ { musterTat with erschwerend := true } = some 2100 ∧
    hoechststrafe ⟨2026, 1, 1⟩ { musterTat with gerichtlich := true } = none ∧
    hoechststrafe ⟨2021, 12, 13⟩ musterTat = none ∧
    entzugHoechstMonate ⟨2026, 1, 1⟩ musterTat = some 0 ∧
    entzugHoechstMonate ⟨2026, 1, 1⟩ { musterTat with schonBestraft := true } = some 36 ∧
    entzugHoechstMonate ⟨2026, 1, 1⟩ { musterTat with widerstand := true } = some 36 ∧
    hoechststrafeVersuch ⟨2026, 1, 1⟩ musterTat = some 1400 := by decide

example : ∀ h, hoechststrafe ⟨2026, 1, 1⟩ musterTat = some h → h ≤ 2100 := fun h e => strafrahmen_hoechstens_wrfisch _ _ h e

end AustrianLawLean.WrFischG.Aufsicht

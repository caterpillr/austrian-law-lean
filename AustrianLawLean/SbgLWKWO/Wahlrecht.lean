import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LWKammer.Wahlzahl

/-!
# Salzburger Landwirtschaftskammer-Wahlordnung 2024 (SbgLWKWO): Wahlrecht, Wählbarkeit, Wahlvorschläge, Mandate

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20001497`, in der geltenden Fassung am 2. Jänner 2027. Die Verordnung
tritt nach § 67 Abs 1 mit 17. September 2024 in Kraft; davor antworten die Funktionen mit einem Datum (Wahlberechtigung,
Wählbarkeit, Wahlvorschlagsfrist) mit `none`. Unterschriften- und Mandatsregeln hängen nicht am Datum. Dokumentnummern: § 1 `LSB40028561`, § 2 `LSB40028562`, § 13 `LSB40028573`, § 15 `LSB40028575`, § 16 `LSB40028576`,
§ 18 `LSB40028578`, § 19 `LSB40028579`, § 20 `LSB40028580`, § 24 `LSB40028584`, § 25 `LSB40028585`, § 49 `LSB40028609`,
§ 51 `LSB40028611`, § 52 `LSB40028612`, § 54 `LSB40028614`, § 55 `LSB40028615`, § 67 `LSB40028627`.

Zitate (wörtlich aus dem RIS):
* **§ 20 Abs 2 Satz 2** (`LSB40028580`): „Die Unterschriften der Wahlberechtigten können in beiden Fällen durch die Unterschrift eines gewählten Mitgliedes der Vollversammlung der Landwirtschaftskammer ersetzt werden; bei den Bezirkswahlvorschlägen genügt auch die Unterschrift eines gewählten Mitgliedes der betreffenden Bezirksbauernkammer.“ (Eingaben `mitgliedUnterschrieben` und `mitgliedBezirksbauernkammer`).
* **§ 13 Abs 2 Satz 2** (`LSB40028573`): „Für Mitglieder gemäß § 4 Z 3 lit b LWK-G gilt zusätzlich, dass die die Mitgliedschaft begründende Pflichtversicherung über einen durchgehenden Zeitraum von zumindest sechs Monaten vor dem Stichtag vorliegen muss.“
* **§ 2 Abs 4 Satz 1** (`LSB40028562`): „Als Stichtag ist ein mindestens eine Woche nach dem Tag der Kundmachung der Wahlausschreibung gelegener Tag festzusetzen.“
* **§ 2 Abs 4 Satz 2** (`LSB40028562`): „Als Wahltag ist ein mindestens elf Wochen nach dem Stichtag gelegener Tag zu bestimmen.“
* **§ 13 Abs 1 Z 1 lit a** (`LSB40028573`): „bis zum Ende des Wahltages das 16. Lebensjahr vollendet haben“
* **§ 13 Abs 2 Satz 1** (`LSB40028573`): „Das Vorliegen der Voraussetzungen für das aktive Wahlrecht ist, abgesehen von der Voraussetzung des Abs 1 Z 1 lit a, nach dem Stichtag (§ 2 Abs 4) zu beurteilen.“
* **§ 19** (`LSB40028579`): „… die bis zum Ende des Wahltages das 18. Lebensjahr vollendet haben und am Stichtag … österreichische Staatsbürger … sind.“
* **§ 20 Abs 1** (`LSB40028580`): „spätestens am 30. Tag vor dem Wahltag um 13:00 Uhr“
* **§ 20 Abs 2** (`LSB40028580`): „Jeder Landeswahlvorschlag muss von wenigstens 50 Wahlberechtigten und jeder Bezirkswahlvorschlag von wenigstens 10 Wahlberechtigten des betreffenden Wahlkreises unterschrieben sein.“
* **§ 49 Abs 1** (`LSB40028609`): „Als Wahlzahl gilt die 28größte der so angeschriebenen Zahlen.“

## Geltungsbeginn

Die Verordnung gilt seit 17. September 2024 (§ 67 Abs 1). Für Wahltage und Stichtage davor antworten die Funktionen mit `Option`-Ergebnis über Wahlberechtigung, Wählbarkeit und Wahlvorschlagsfrist mit `none`; die übrigen hängen nicht am Datum.
Die Vorgängerverordnung (LKWO 1978, LGBl Nr 66/1978, § 67 Abs 2) ist nicht gelesen und nicht modelliert.

## Zählweise (Annahmen)

* Das Lebensalter wird am Tag mit `Datum.plusJahre` gerechnet (Klemmregel der Monatsrechnung: ein 29. Februar fällt in
  einem Nichtschaltjahr auf den 28. Februar). Das ist eine Lesart; der Text sagt dazu nichts.
* Die Kundmachung, der Stichtag, der Wahltag und die Einlangensdaten sind Eingaben. Die Funktionen rechnen nur Abstände.
* Die Kammerzugehörigkeit, die Sechs-Monats-Bedingung (§ 13 Abs 2 Satz 2), die Staatsangehörigkeit und der Landtagsausschluss (§ 22 Landtagswahlordnung 1998,
  nicht gelesen) sind Eingaben, keine Voreinstellungen.

## Was nicht modelliert ist

§ 1 (Wahlkreise und Zahl der Mitglieder: nur als Daten unten), §§ 3 bis 12 (Wahlbehörden), § 14 (Anlage des Wählerverzeichnisses),
§ 13 Abs 1 Z 2 (juristische Personen), wer Kammermitglied nach § 4 LWK-G ist (nicht gelesen; Eingabe), § 16 (Ausfertigung außer der Frist), §§ 17 und 18
(Einspruchsverfahren außer den Fristen), § 21 bis § 23 (Inhalt und Prüfung der Wahlvorschläge außer den Fristen), § 26 bis § 48
(Briefwahl, Wahlhandlung, Stimmenermittlung; die Briefwahlfrist des § 26 Abs 2 zählt „Werktage“, und der Begriff ist im Text nicht
erklärt, daher nicht gerechnet), § 50 (Kundmachung), § 53 (nicht gleichzeitige Wahlen), § 54 Abs 1 bis 3 und 5 (Mandatsverlust,
Verzicht), § 56 bis § 66 (Kosten, Wiederholung, Befragungen). Gerechnet wird von § 46 nur die Wahlzahl des Bezirkswahlkreises
(Abs 2 bis 4), nicht das Verfahren der Bezirkswahl insgesamt.

## Rechtsprechung

Zu den hier gerechneten Regeln: im RIS kein Rechtssatz zur Wahlordnung (Titelsuche ohne Treffer, Vwgh, Vfgh, Lvwg).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 Abs 4, 13, 19, 20, 49 SbgLWKWO 2024 (Wahlrecht, Wahlvorschläge, Mandate) | `sbg_lwk_wahlrecht_stichtag`, `sbg_lwk_wahlrecht_wahltag`, `sbg_lwk_wahlrecht_unterschriften`

namespace AustrianLawLean.SbgLWKWO.Wahlrecht

open AustrianLawLean.Grundlagen

/-- Erster Tag der Verordnung (§ 67 Abs 1). -/
def inKraft : Datum := ⟨2024, 9, 17⟩

/-- Gilt die Verordnung am Tag `t`? Davor antworten alle Funktionen mit `none`. -/
def geltend (t : Datum) : Bool := decide (2000 ≤ t.jahr) && Datum.le inKraft t

/-- Hat die Person mit Geburtstag `geburt` bis zum Ende des Tages `ziel` das `n`. Lebensjahr vollendet (Zählweise im Dateikopf)? -/
def vollendet (geburt ziel : Datum) (n : Nat) : Bool := Datum.le (geburt.plusJahre n) ziel

/-- § 13 Abs 1 Z 1 lit a und lit b: das 16. Lebensjahr bis zum Ende des Wahltages und kein Ausschluss vom Wahlrecht zum Landtag.
Der Landtagsausschluss wird am Stichtag beurteilt (§ 13 Abs 2), die Eingabe ist deshalb der Stand am Stichtag. -/
def wahlberechtigtNatuerlich (geburt wahltag : Datum) (kammerzugehoerig versicherungsbedingungErfuellt landtagAusgeschlossen : Bool) : Bool :=
  kammerzugehoerig && versicherungsbedingungErfuellt && vollendet geburt wahltag 16 && !landtagAusgeschlossen

/-- Wahlberechtigung einer natürlichen Person, mit `none` vor dem Inkrafttreten. `versicherungsbedingungErfuellt` (§ 13 Abs 2 Satz 2):
`true`, wenn die Person nicht nach § 4 Z 3 lit b LWK-G Mitglied ist oder die Pflichtversicherung durchgehend zumindest sechs Monate vor dem Stichtag bestand. -/
def wahlberechtigt (geburt wahltag : Datum) (kammerzugehoerig versicherungsbedingungErfuellt landtagAusgeschlossen : Bool) : Option Bool :=
  if geltend wahltag then
    some (wahlberechtigtNatuerlich geburt wahltag kammerzugehoerig versicherungsbedingungErfuellt landtagAusgeschlossen)
  else none

/-- § 19: wählbar ist, wer wahlberechtigt ist (§ 13 Abs 1 Z 1 iVm Abs 2), bis zum Ende des Wahltages das 18. Lebensjahr vollendet hat
und am Stichtag die Staatsangehörigkeit nach Z 1 bis 3 hat. Der Schlussteil „zu allen Punkten davor“ gilt für die Staatsangehörigkeit.
Die Staatsangehörigkeit ist eine Eingabe (`staatsangehoerigkeitAmStichtag`). -/
def waehlbar (geburt wahltag : Datum) (wahlberechtigtAmStichtag staatsangehoerigkeitAmStichtag : Bool) : Option Bool :=
  if geltend wahltag then some (vollendet geburt wahltag 18 && wahlberechtigtAmStichtag && staatsangehoerigkeitAmStichtag)
  else none

/-- § 2 Abs 4 Satz 1: der Stichtag liegt mindestens eine Woche nach dem Tag der Kundmachung. -/
def stichtagRechtens (kundmachung stichtag : Datum) : Bool := Datum.le (kundmachung.plusTage 7) stichtag

/-- § 2 Abs 4 Satz 2: der Wahltag liegt mindestens elf Wochen (77 Tage) nach dem Stichtag. -/
def wahltagRechtens (stichtag wahltag : Datum) : Bool := Datum.le (stichtag.plusTage 77) wahltag

/-- Die Zahl der Mitglieder der Landwirtschaftskammer (§ 1 Abs 1). -/
def mandatsLandeskammer : Nat := 28

/-- Die Mandatszahlen der fünf Bezirkswahlkreise (§ 1 Abs 2, Reihenfolge der Tabelle). -/
def mandatsBezirk : List Nat := [15, 10, 12, 13, 10]

/-- § 20 Abs 2: ein Landeswahlvorschlag braucht wenigstens 50, ein Bezirkswahlvorschlag wenigstens 10 Unterschriften. Die Unterschrift
eines gewählten Mitglieds der Vollversammlung ersetzt sie (Satz 2), bei Bezirkswahlvorschlägen auch die eines gewählten Mitglieds der
betreffenden Bezirksbauernkammer. -/
def unterschriftenAusreichend (landesebene : Bool) (anzahl : Nat) (mitgliedUnterschrieben mitgliedBezirksbauernkammer : Bool) : Bool :=
  mitgliedUnterschrieben ||
    (if landesebene then decide (50 ≤ anzahl) else mitgliedBezirksbauernkammer || decide (10 ≤ anzahl))

/-- § 20 Abs 1: der Wahlvorschlag ist spätestens am 30. Tag vor dem Wahltag um 13:00 Uhr einzubringen. `vor13Uhr` ist die
Eingabe, ob am Einbringungstag bis 13:00 Uhr eingelangt. -/
def wahlvorschlagRechtzeitig (wahltag einlangen : Datum) (vor13Uhr : Bool) : Option Bool :=
  if !geltend wahltag then none
  else some (Datum.lt (einlangen.plusTage 30) wahltag || (einlangen.plusTage 30 == wahltag && vor13Uhr))

/-- § 49 Abs 1 und 2: Mandate der Landeskammer nach der Wahlzahl (28. größte Zahl). Ein Gleichstand an der Wahlzahl ergibt
`none`, weil dann das Los entscheidet und das Modell das Los nicht enthält. -/
def mandateLandeskammer (parteisummen : List Nat) : Option (List Nat) :=
  LWKammer.Wahlzahl.mandate mandatsLandeskammer parteisummen

/-- § 46 Abs 2 bis 4: Mandate eines Bezirkswahlkreises (Nummer `i` ab 0) nach derselben Wahlzahl; eine unbekannte Nummer ergibt `none`. -/
def mandateBezirk (i : Nat) (parteisummen : List Nat) : Option (List Nat) :=
  LWKammer.Wahlzahl.mandate (mandatsBezirk.getD i 0) parteisummen

/-! ## Beispiele und Grenzen -/

-- Kundmachung am 1. Jänner 2027: der Stichtag am 8. Jänner ist zulässig, der 7. Jänner nicht.
theorem sbg_lwk_wahlrecht_stichtag : stichtagRechtens ⟨2027, 1, 1⟩ ⟨2027, 1, 8⟩ = true := by decide
example : stichtagRechtens ⟨2027, 1, 1⟩ ⟨2027, 1, 7⟩ = false := by decide

-- Stichtag am 1. Februar 2027: der Wahltag am 19. April 2027 ist der früheste zulässige (77 Tage), der 18. April nicht.
theorem sbg_lwk_wahlrecht_wahltag : wahltagRechtens ⟨2027, 2, 1⟩ ⟨2027, 4, 19⟩ = true := by decide
example : wahltagRechtens ⟨2027, 2, 1⟩ ⟨2027, 4, 18⟩ = false := by decide

-- Unterschriften: 50 Landesebene, 10 Bezirksebene.
theorem sbg_lwk_wahlrecht_unterschriften : unterschriftenAusreichend true 49 false false = false := by decide
example : unterschriftenAusreichend true 50 false false = true := by decide
example : unterschriftenAusreichend false 9 false false = false := by decide
example : unterschriftenAusreichend false 10 false false = true := by decide
example : unterschriftenAusreichend true 0 true false = true := by decide
example : unterschriftenAusreichend false 0 false true = true := by decide
example : unterschriftenAusreichend true 49 false true = false := by decide

-- Wahlvorschlag am 30. Tag vor dem Wahltag 28. März 2027 (also 26. Februar 2027): 13:00 Uhr ja, 14:00 Uhr nein.
example : wahlvorschlagRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 2, 26⟩ true = some true := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 2, 26⟩ false = some false := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 2, 25⟩ false = some true := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 2, 27⟩ true = some false := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2024, 9, 16⟩ ⟨2024, 9, 16⟩ true = none := by decide +kernel

-- Aktives Wahlrecht: am Wahltag 16 Jahre, also geboren am 28. März 2011 und nicht vom Landtagswahlrecht ausgeschlossen.
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true true false = some true := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 29⟩ ⟨2027, 3, 28⟩ true true false = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true true true = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true false false = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ false true false = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2024, 9, 16⟩ true true false = none := by decide +kernel

-- Passives Wahlrecht: 18 Jahre am Wahltag, Staatsangehörigkeit am Stichtag.
example : waehlbar ⟨2009, 3, 28⟩ ⟨2027, 3, 28⟩ true true = some true := by decide +kernel
example : waehlbar ⟨2009, 3, 29⟩ ⟨2027, 3, 28⟩ true true = some false := by decide +kernel
example : waehlbar ⟨2009, 3, 28⟩ ⟨2027, 3, 28⟩ true false = some false := by decide +kernel
example : waehlbar ⟨2009, 3, 28⟩ ⟨2024, 9, 16⟩ true true = none := by decide +kernel

-- Mandate (Landeskammer, 28 Mandate): die 28. größte Zahl aus Summen und Teilzahlen. Beispiel mit drei Listen.
example : mandateLandeskammer [1000, 0] = some [28, 0] := by decide +kernel
-- Gleichstand an der 28. Zahl (Wahlzahl 3 bei 30, 30 und 28): die Mandate ergeben 29 statt 28, also `none` (Los).
example : mandateLandeskammer [30, 30, 28] = none := by decide +kernel
example : mandateLandeskammer [60, 30, 30] = some [14, 7, 7] := by decide +kernel
example : mandateBezirk 9 [100, 50] = none := by decide +kernel

end AustrianLawLean.SbgLWKWO.Wahlrecht

import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.OoeGO.Gemeinderat

/-!
# Oö. Gemeindeordnung 1990: Misstrauensantrag, Einberufung auf Verlangen, Tagesordnung, Verhandlungsschrift, Befangenheit

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 31 (`LOO40025956`), § 45 (`LOO40025958`), § 46 (`LOO40008238`), § 54 (`LOO40026263`), § 64 (`LOO40019343`).

Zitate (wörtlich, Auszüge):

* **§ 31 Abs 2:** „Der Mißtrauensantrag ist schriftlich einzubringen und zu begründen; er ist gültig, wenn er von wenigstens zwei
  Drittel der Antragsberechtigten unterschrieben ist. Das Mitglied des Gemeindevorstandes, auf das sich der Antrag bezieht, ist
  weder antrags- noch unterschriftsberechtigt. Ein Misstrauensantrag kann nicht als Dringlichkeitsantrag (§ 46 Abs. 3)
  eingebracht werden.“
* **§ 31 Abs 3:** „Über einen nach Abs. 2 eingebrachten Mißtrauensantrag ist in der nächsten Sitzung des Gemeinderates, die
  spätestens binnen acht Wochen anzuberaumen ist, in geheimer Abstimmung Beschluß zu fassen. Für diesen Beschluß ist die
  Mehrheit von zwei Dritteln der Stimmberechtigten erforderlich.“
* **§ 31 Abs 4:** „Hat der Gemeinderat einen Mißtrauensantrag gegen einen direkt gewählten Bürgermeister beschlossen, ist
  frühestens sechs und spätestens zwölf Wochen nach der Beschlußfassung eine Volksabstimmung gemäß § 31a darüber durchzuführen.“
* **§ 45 Abs 2:** „Der Bürgermeister ist verpflichtet, eine Sitzung des Gemeinderates binnen einer Woche einzuberufen, wenn
  dies wenigstens ein Viertel der Mitglieder des Gemeinderates oder die Aufsichtsbehörde verlangt.“ und „Diese Sitzung ist
  spätestens innerhalb eines Monats unter Bekanntgabe der Tagesordnung und Anschluss des schriftlichen Verlangens
  anzuberaumen.“
* **§ 46 Abs 2:** „wenn dies von einem Mitglied des Gemeinderates spätestens zwei Wochen vor der Sitzung schriftlich verlangt
  wird.“
* **§ 54 Abs 3:** „Die Verhandlungsschrift ist unverzüglich, längstens aber binnen vier Wochen nach der Sitzung in Reinschrift
  zu übertragen.“
* **§ 64 Abs 1 Z 1:** „in Sachen, an denen sie selbst, einer ihrer Angehörigen im Sinn des § 36a Allgemeines
  Verwaltungsverfahrensgesetz - AVG oder eine von ihnen vertretene schutzberechtigte Person beteiligt sind;“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung: §§ 31 und 45 ab 1. Juli 2025 (frühere Fassungen `LOO40019328` und
`LOO40019337`: Kundmachung an der Amtstafel anders gefasst, die Zahlen und Fristen gleich), § 46 ab 1. Jänner 2008, § 54 ab
1. September 2025 (`LOO40019340` davor), § 64 ab 1. Jänner 2019 (davor `LOO40012373` mit eigener Aufzählung der Verwandten).
Jede Funktion nimmt den Stichtag und antwortet für einen früheren Tag mit `none`. LGBl. Nr. 121/2026 ändert ab
1. Jänner 2027 die §§ 45 und 54 (siehe `OoeGO.Novelle2027Verfahren`). Bei § 45 Abs 2 ist neu die Monatsfrist ab dem Einlangen
des Verlangens beim Gemeindeamt, in der die Sitzung stattfinden muss; `sitzungNachVerlangenRechtzeitig` gibt daher für ein
Verlangen ab 2027 `none`. Einen Beginn der Wochenfrist für die Einberufung nennt der Text auch in der neuen Fassung nicht. Die
übrigen Beispiele dieses Moduls für 2027 betreffen unverändert gebliebene Regeln; die Frist für die Reinschrift steht seit 2027 in
§ 54 Abs 4.

## Rechtsprechung

VwGH 14. Dezember 2004, 2004/05/0089 (ECLI:AT:VWGH:2004:2004050089.X02) zur Befangenheit bei Vorhaben der Gemeinde in eigener
Sache; die Funktion `befangen` entscheidet diese Frage nicht (sie ist `wichtigeGruende`). Abfrage „GdO OÖ 1990 §64“ (VwGH):
1 Rechtssatz (25. Dezember 2026).

VfGH 14. 3. 1997, WII-1/96 (VfSlg 14804), zu einer früheren Fassung des § 31: Der Beschluss ist frühestens in der nächsten Sitzung
nach dem Einlangen zulässig; eine Sitzung nach acht Wochen oder ein Beschluss erst später macht ihn nicht ungültig. Das betroffene
Mitglied ist nicht stimmberechtigt. `sitzungRechtzeitig` prüft deshalb nur die Acht-Wochen-Vorgabe, nicht die Gültigkeit; dass
der Beschluss nicht vor der nächsten Sitzung gefasst wurde, prüft keine Funktion.

## Befunde

* Beim Misstrauensantrag zählen nur die Antragsberechtigten; das betroffene Mitglied zählt nicht mit. Die Unterschriftenschwelle
  und die Beschlussmehrheit sind verschieden benannt, aber gleich hoch: zwei Drittel (`misstrauen_zwei_drittel`).

## Lesarten

* „binnen acht Wochen anzuberaumen“: der Sitzungstag liegt höchstens 56 Tage nach der Einbringung des Antrags (das Gesetz nennt
  keinen Beginn der Frist).
* „frühestens sechs und spätestens zwölf Wochen“: 42 bis 84 Tage nach der Beschlussfassung; fällt der 84. Tag auf keinen
  Werktag, ist der spätere Tag offen (die Volksabstimmung muss ohnehin ein Sonntag oder Feiertag sein).
* „binnen einer Woche“ und „innerhalb eines Monats“: ab dem Verlangen.

## Nicht modelliert

* § 31 Abs 4 Satz 3 und 4 (Vorlage an die Landesregierung, Kundmachung der Abstimmung), Abs 5. § 31a steht in
  `OoeGO.Vorstand`.
* § 45 Abs 2a (Einberufung durch die Aufsichtsbehörde) und Abs 4 (Kundmachung).
* § 46 Abs 1 und 5 (Festsetzung der Tagesordnung, Vertagung).
* § 54 Abs 1, 2, 4 bis 6 (Inhalt, Schriftführer, Auflegung, Einwendungen, Zustellung).
* § 64 Abs 2, 4, 5 und 7.
-/

-- Modultabelle: §§ 31, 45 Abs 2, 46 Abs 2 bis 4, 54 Abs 3, 64 OÖ GemO | `misstrauen_zwei_drittel`

namespace AustrianLawLean.OoeGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Beginn der modellierten Fassung der §§ 31 und 45. -/
def beginn31 : Datum := ⟨2025, 7, 1⟩
/-- Beginn der modellierten Fassung des § 46. -/
def beginn46 : Datum := ⟨2008, 1, 1⟩
/-- Beginn der modellierten Fassung des § 54. -/
def beginn54 : Datum := ⟨2025, 9, 1⟩
/-- Beginn der modellierten Fassung des § 64. -/
def beginn64 : Datum := ⟨2019, 1, 1⟩

/-! ## § 31: Misstrauensantrag -/

/-- § 31 Abs 2: Der Antrag ist gültig, wenn er schriftlich, begründet und von wenigstens zwei Dritteln der Antragsberechtigten
unterschrieben ist und nicht als Dringlichkeitsantrag eingebracht wird. `berechtigte` enthält das betroffene Mitglied nicht. -/
def antragGueltig (schriftlich begruendet alsDringlichkeitsantrag : Bool) (unterschriften berechtigte : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit beginn31 stichtag <|
    Wertung.und (Wertung.ofBool (schriftlich && begruendet && !alsDringlichkeitsantrag))
      (pruefeZahl unterschriften berechtigte (decide (2 * berechtigte ≤ 3 * unterschriften)))

/-- § 31 Abs 3: Sitzung binnen acht Wochen nach der Einbringung. `nein` heißt nur, dass diese Vorgabe verfehlt ist; der Antrag und
ein späterer Beschluss bleiben gültig (VfGH WII-1/96, zu einer früheren Fassung). -/
def sitzungRechtzeitig (einbringung sitzung : Datum) : Option Wertung :=
  seit beginn31 einbringung (binnenTagen einbringung sitzung 56)

/-- § 31 Abs 3 Satz 2: Mehrheit von zwei Dritteln der Stimmberechtigten (nicht der Anwesenden), in geheimer Abstimmung.
`stimmberechtigte` enthält das betroffene Mitglied nicht (VfGH WII-1/96). -/
def angenommen (geheim : Bool) (ja stimmberechtigte : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn31 stichtag <|
    Wertung.und (Wertung.ofBool geheim) (pruefeZahl ja stimmberechtigte (decide (2 * stimmberechtigte ≤ 3 * ja)))

/-- § 31 Abs 4: Der Tag der Volksabstimmung liegt frühestens sechs und spätestens zwölf Wochen nach dem Beschluss und ist ein
Sonntag oder gesetzlicher Feiertag (Tatsache `sonntagOderFeiertag`). -/
def abstimmungstagZulaessig (sonntagOderFeiertag : Bool) (beschluss tag : Datum) : Option Wertung :=
  seit beginn31 beschluss <|
    if beschluss.jahr < 2000 then .offen
    else Wertung.und (Wertung.ofBool (sonntagOderFeiertag && Datum.le (beschluss.plusTage 42) tag))
      (binnenTagen beschluss tag 84)

/-! ## §§ 45 und 46: Verlangen, Tagesordnung, Dringlichkeit -/

/-- § 45 Abs 2: schriftliches Verlangen mit Gegenstand, von einem Viertel der Mitglieder oder der Aufsichtsbehörde. -/
def verlangenGueltig (schriftlich gegenstandUmschrieben aufsichtsbehoerde : Bool) (verlangende mitglieder : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit beginn31 stichtag <|
    Wertung.und (Wertung.ofBool (schriftlich && gegenstandUmschrieben))
      (Wertung.oder (Wertung.ofBool aufsichtsbehoerde)
        (AustrianLawLean.OoeGO.Gemeinderat.verlangenReicht verlangende mitglieder))

/-- § 45 Abs 2 Satz 1: Einberufung binnen einer Woche. -/
def einberufungRechtzeitig (verlangen einberufen : Datum) : Option Wertung :=
  seit beginn31 verlangen (binnenTagen verlangen einberufen 7)

/-- § 45 Abs 2 Satz 3 (Fassung bis 31. Dezember 2026): die Sitzung innerhalb eines Monats. Ab 2027 läuft der Monat ab dem
Einlangen beim Gemeindeamt (`OoeGO.Novelle2027Verfahren`), daher hier `none`. -/
def sitzungNachVerlangenRechtzeitig (verlangen sitzung : Datum) : Option Wertung :=
  if Datum.le ⟨2027, 1, 1⟩ verlangen then none
  else seit beginn31 verlangen (binnenMonaten verlangen sitzung 1)

/-- § 46 Abs 2: Ein einzelnes Mitglied verlangt schriftlich, spätestens zwei Wochen vor der Sitzung, einen Gegenstand in der
Zuständigkeit des Gemeinderates. -/
def aufzunehmen (schriftlich inZustaendigkeit : Bool) (verlangen sitzung : Datum) : Option Wertung :=
  seit beginn46 sitzung <|
    Wertung.und (Wertung.ofBool (schriftlich && inZustaendigkeit)) (vorDemTagRueckwaerts sitzung verlangen 14)

/-- § 46 Abs 3: Dringlichkeitsantrag schriftlich, begründet, vor Beginn; der Gemeinderat muss zustimmen. -/
def dringlichkeit (schriftlich begruendet vorBeginn : Bool) (ja anwesend : Nat) (stichtag : Datum) : Option Ergebnis :=
  seit beginn46 stichtag <|
    if schriftlich && begruendet && vorBeginn then einfacheMehrheit ja anwesend else .abgelehnt

/-- § 46 Abs 4: Absetzen darf der Vorsitzende nur, was nicht nach dem Gesetz in die Tagesordnung aufzunehmen war. -/
def absetzbar (gesetzlichAufzunehmen vorEintritt : Bool) (stichtag : Datum) : Option Bool :=
  seit beginn46 stichtag (vorEintritt && !gesetzlichAufzunehmen)

/-! ## § 54 Abs 3: Verhandlungsschrift -/

/-- § 54 Abs 3: Reinschrift längstens binnen vier Wochen nach der Sitzung. Geprüft ist nur die Höchstfrist, nicht
„unverzüglich“. -/
def reinschriftRechtzeitig (sitzung reinschrift : Datum) : Option Wertung :=
  seit beginn54 sitzung (binnenTagen sitzung reinschrift 28)

/-! ## § 64: Befangenheit -/

/-- Die Umstände eines Mitglieds zu einem Gegenstand. -/
structure Lage where
  /-- Z 1: selbst, ein Angehöriger nach § 36a AVG oder eine vertretene schutzberechtigte Person beteiligt. -/
  beteiligt : Wertung
  /-- Z 2: Bevollmächtigte einer Partei, früher oder noch. -/
  bevollmaechtigt : Bool
  /-- Z 3: sonstige wichtige Gründe. -/
  wichtigeGruende : Wertung
  /-- Abs 6: nur als Angehöriger einer Berufs- oder Bevölkerungsgruppe beteiligt. -/
  nurGruppeninteresse : Wertung

/-- § 64 Abs 1 und 6. Die Ausnahme des Abs 6 greift nicht für die Bevollmächtigung nach Z 2 (Lesart). -/
def befangen (l : Lage) (stichtag : Datum) : Option Wertung :=
  seit beginn64 stichtag <|
    Wertung.oder (Wertung.ofBool l.bevollmaechtigt)
      (Wertung.und (Wertung.nicht l.nurGruppeninteresse) (Wertung.oder l.beteiligt l.wichtigeGruende))

/-- § 64 Abs 3: Ist ein anderes Kollegialorgan als der Gemeinderat wegen Befangenheit beschlussunfähig, entscheidet der
Gemeinderat. Für den Gemeinderat selbst sagt § 64 nichts (`none`). -/
def gemeinderatEntscheidet (istGemeinderat unfaehigDurchBefangenheit : Bool) (stichtag : Datum) : Option Bool :=
  if istGemeinderat then none else seit beginn64 stichtag unfaehigDurchBefangenheit

/-! ## Sätze und Beispiele -/

/-- Von 24 Antragsberechtigten müssen 16 unterschreiben und 16 zustimmen; 15 reichen nicht (Beispiel an festen Daten). -/
theorem misstrauen_zwei_drittel :
    antragGueltig true true false 16 24 ⟨2027, 3, 1⟩ = some .ja ∧
    antragGueltig true true false 15 24 ⟨2027, 3, 1⟩ = some .nein ∧
    angenommen true 16 24 ⟨2027, 4, 1⟩ = some .ja ∧ angenommen true 15 24 ⟨2027, 4, 1⟩ = some .nein ∧
    angenommen false 24 24 ⟨2027, 4, 1⟩ = some .nein ∧
    antragGueltig true true true 24 24 ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

/-- Acht Wochen (56 Tage) nach Montag, dem 1. März 2027, endet am 26. April 2027. -/
example : sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = some .nein := by decide +kernel

/-- Sechs bis zwölf Wochen nach dem Beschluss vom 1. März 2027: 12. April (Feiertag angenommen) bis 24. Mai. -/
example : abstimmungstagZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 4, 11⟩ = some .nein ∧
    abstimmungstagZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some .ja ∧
    abstimmungstagZulaessig false ⟨2027, 3, 1⟩ ⟨2027, 4, 19⟩ = some .nein ∧
    abstimmungstagZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩ = some .nein := by decide +kernel

/-- Verlangen mit Gegenstand: ein Viertel von 25 sind 7 Mitglieder. -/
example : verlangenGueltig true true false 7 25 ⟨2027, 3, 1⟩ = some .ja ∧
    verlangenGueltig true true false 6 25 ⟨2027, 3, 1⟩ = some .nein ∧
    verlangenGueltig true true true 0 25 ⟨2027, 3, 1⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    sitzungNachVerlangenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    sitzungNachVerlangenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    sitzungNachVerlangenRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 29⟩ = some .ja ∧
    sitzungNachVerlangenRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ = none := by decide +kernel

/-- Ein Mitglied genügt für die Tagesordnung, aber zwei Wochen vorher; Gesetzespunkte sind nicht absetzbar. -/
example : aufzunehmen true true ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    aufzunehmen true true ⟨2027, 3, 3⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    absetzbar true true ⟨2027, 3, 16⟩ = some false ∧ absetzbar false true ⟨2027, 3, 16⟩ = some true ∧
    dringlichkeit true true false 25 25 ⟨2027, 3, 16⟩ = some .abgelehnt ∧
    dringlichkeit true true true 13 25 ⟨2027, 3, 16⟩ = some .angenommen ∧
    reinschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 4, 13⟩ = some .ja ∧
    reinschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 4, 14⟩ = some .nein ∧
    befangen ⟨.ja, false, .nein, .nein⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    befangen ⟨.nein, false, .offen, .nein⟩ ⟨2027, 3, 16⟩ = some .offen ∧
    befangen ⟨.ja, false, .nein, .ja⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    gemeinderatEntscheidet false true ⟨2027, 3, 16⟩ = some true ∧
    gemeinderatEntscheidet true true ⟨2027, 3, 16⟩ = none ∧
    befangen ⟨.ja, false, .nein, .nein⟩ ⟨2018, 12, 31⟩ = none := by decide +kernel

/-- Grenztage: der 84. Tag nach dem Beschluss und der Tag danach; vor dem Inkrafttreten der Fassungen keine Antwort. -/
example : abstimmungstagZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 5, 24⟩ = some .ja ∧
    abstimmungstagZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 5, 25⟩ = some .nein ∧
    abstimmungstagZulaessig true ⟨2025, 6, 30⟩ ⟨2025, 8, 15⟩ = none ∧
    reinschriftRechtzeitig ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = none := by decide +kernel

/-- Vor dem 1. Juli 2025 (ältere Fassung nicht gelesen) keine Antwort. -/
example : sitzungNachVerlangenRechtzeitig ⟨2025, 6, 30⟩ ⟨2025, 7, 15⟩ = none := by decide +kernel

end AustrianLawLean.OoeGO.Sitzung

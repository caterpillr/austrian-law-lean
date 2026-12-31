import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Wegfreiheit: Absperrung für die Treibjagd (§ 2 Abs 1 Gesetz über die Wegfreiheit im Berglande)

Gesetz: Gesetz über die Wegfreiheit im Berglande (Kärnten), LGBl. Nr. 18/1923, Gesetzesnummer 10000006.

Fassung: § 2 (`LKT12000002`), Fassung vom 16. Mai 1923; der RIS-Text gilt am 30. Dezember 2026 unverändert.

Zitate (RIS, CC BY 4.0):
* **§ 2 Abs 1 Satz 1:** „Dem Touristen- oder Fremdenverkehr offene Privatwege dürfen aus Rücksicht auf die Waldwirtschaft und die Jagd nur in der Zeit, in der die Treibjagd stattfindet, und nur für so lange und insoweit abgesperrt werden, als es wegen der persönlichen Sicherheit der Wegbenützer unerläßlich ist.“
* **§ 2 Abs 1 Satz 2:** „Die Dauer einer Treibjagd darf 14 Tage nicht überschreiten.“
* **§ 2 Abs 1 Satz 3:** „In den Monaten Juni, Juli, August darf ein Touristenweg aus Gründen der Treibjagd nur einmal abgesperrt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage mit der RIS-Norm ‚WegFrG Bergland Krnt 1923‘ (29. 12. 2026):

* **VwGH 13. 2. 1986, 86/06/0009** (ECLI:AT:VWGH:1986:1986060009.X01): zu §§ 4 und 7 (Bestimmtheit, Enteignung); § 2 nicht
  berührt.
* **LVwG Kärnten 14. 4. 2021, KLVwG-2483/29/2019** (ECLI:AT:LVWGKA:2021:KLVwG.2483.29.2019): liest § 2 Abs 1 und 2 als Ausnahmen
  von der Pflicht nach § 1, einen als unentbehrlich oder besonders wichtig festgestellten Weg offen zu halten.
* **LVwG Kärnten 4. 3. 2020, KLVwG-123/7/2020** (ECLI:AT:LVWGKA:2020:KLVwG.123.7.2020): Feststellungsverfahren nach § 1, nicht
  modelliert.
* **VwGH 13. 6. 2023, Ro 2020/06/0008:** hat die Revision gegen KLVwG-123/7/2020 zurückgewiesen (kein tauglicher Revisionspunkt);
  zu § 2 sagt das Modul daraus nichts.

## Geltungsbeginn

Die Bestimmung gilt seit 16. Mai 1923 (LGBl. Nr. 18/1923) und wurde im RIS nicht geändert. Der Kalenderbaustein des Modells
(`Datum.toTag`) rechnet nur ab dem 1. Jänner 2000. Vor diesem Tag gibt die Funktion `offen` aus, nie eine Rechnung; vor dem
16. Mai 1923 gibt `absperrungMitStichtag` `offen` aus.

## Annahmen

* **Verhältnis zu § 1:** Nach der Lesart von KLVwG-2483/29/2019 betrifft § 2 Wege, die die Bezirksverwaltungsbehörde nach § 1
  Abs 2 als unentbehrlich oder besonders wichtig festgestellt hat; die Eingabe zum offenen Privatweg ist so zu verstehen. Für andere
  Wege sagt das Modell nichts.
* **Anwendungsbereich:** Die Eingaben sagen, ob der Weg ein Privatweg ist, der dem Touristen- oder Fremdenverkehr offen steht,
  und ob die Sperre aus Rücksicht auf Waldwirtschaft oder Jagd erfolgt. Ist eine dieser Angaben nicht erfüllt, regelt § 2 Abs 1
  die Sperre nicht: das Ergebnis ist offen, nicht nein.
* **Dauer der Treibjagd (Lesart):** Beginn und Ende der Treibjagd werden mitgezählt; 1. bis 14. eines Monats sind 14 Tage.
* **Ganze Sperre (Lesart):** Die Sperre muss in der Zeit der Treibjagd liegen, Anfang und Ende; `sperrBeginn` und `sperrEnde`
  sind Eingaben.
* **„Einmal“ im Sommer (Lesart):** Gezählt wird je Weg und Kalenderjahr. Eine Sperre gilt als Sommersperre, wenn sie Juni, Juli oder
  August berührt (Anfang oder Ende in diesen Monaten, oder ein Zeitraum über den ganzen Sommer in einem Jahr). `bisherigeSommersperren`
  ist die Zahl der früheren Sommersperren desselben Weges (Eingabe).
* **Folge einer zu langen Treibjagd (offen):** Der Text sagt nur, dass die Dauer 14 Tage nicht überschreiten darf. Ob dann die
  ganze Sperre entfällt oder die ersten 14 Tage gedeckt sind, lässt das Modell offen (`sperrdauerWertung`).
* **Anzeige (§ 2 Abs 2, Lesart):** 21 Tage zurück vom Beginn der Sperre; fällt das Ende auf einen freien Tag, ist offen, ob es auf den
  vorangehenden Werktag rückt. Die drei Wochen werden auch auf den Anschlag bezogen.
* Die Notwendigkeit („unerläßlich“) ist eine Wertung ohne Voreinstellung.

## Befunde

* **Bei einer Treibjagd über 14 Tage ist eine Sperre über den 14. Tag hinaus unzulässig (`zu_lange_treibjagd_nein`):** Für eine
  Sperre innerhalb der ersten 14 Tage lässt der Text die Folge offen.
* **Im Sommer ist nur eine Sperre je Weg erlaubt (`sommer_zweite_sperre_nein`):** Eine zweite Sommersperre ist ausgeschlossen;
  eine Sperre im September nicht (`sommer_september_erlaubt`).
* **Eine Sperre außerhalb der Treibjagd ist nicht zulässig (`sperre_nach_der_jagd_nein`):** Der Text verlangt, dass die Sperre
  in der Zeit der Treibjagd liegt.

## Nicht modelliert

* § 1 (Wege im Berglande, Öffnung gegen Entschädigung, Bewilligung durch die Bezirksverwaltungsbehörde): Die Begriffe
  „unentbehrlich“ und „besonders wichtig“ sind Wertungen ohne Rechenregel; Bewilligung und Entschädigung nicht berechnet.
* § 2 Abs 2: Die Pflicht ist nur als Rechtzeitigkeit gerechnet (`anzeigeRechtzeitig`); ein Versäumnis hat im Gesetz keine ausdrückliche
  Rechtsfolge. Wer genau anzeigen muss (Waldbesitzer, Unternehmer, Jagdberechtigte), ist nicht geprüft.
* § 2 Abs 3 (Bürgermeister verhindert oder beseitigt eine unzulässige Absperrung, von Amts wegen oder auf Antrag): Behördenhandeln.
  `ja` von `absperrungStehtNichtEntgegen` heißt nur, dass Abs 1 die Sperre nicht ausschließt; es sagt nichts über Abs 2 oder 3.
* § 3 bis § 4 (Enteignung, Zwangsbenützung, Hütten): Verfahren nach Landesrecht, keine Fristen modelliert.
* § 5 (Ödland außerhalb von Wald, Weide und Mähgebiet ist frei): keine Zahl und keine Frist.
* § 6 Abs 1 und 2, § 7 (Zuständigkeit, Einvernehmen, Verfahren nach §§ 46 bis 49 Gefahrenpolizeiordnung): Zuständigkeit ohne
  Rechtsfolge in diesem Modell; die Fassung von § 6 und § 7 (2014) ist nicht Teil des Moduls.
* § 8 (entfällt) und § 9 (Markierungen dulden): keine Rechenregel.
* § 10 (Inkrafttreten): 1923.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 2 Gesetz über die Wegfreiheit im Berglande (Kärnten) | `zu_lange_treibjagd_nein`, `sommer_zweite_sperre_nein`, `sperre_nach_der_jagd_nein`

namespace AustrianLawLean.KrntWegfreiheitG.Wegfreiheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Wertung, Typ aus `Grundlagen.Wertung`. -/
abbrev Wert := AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Vor dem 1. Jänner 2000 rechnet der Kalenderbaustein nicht (`Datum.toTag` zählt ab 2000): dann ist nichts entschieden. -/
def vor2000 (d : Datum) : Bool :=
  Datum.lt d ⟨2000, 1, 1⟩

/-- Dauer der Treibjagd höchstens 14 Tage (§ 2 Abs 1 Satz 2). Beginn und Ende werden mitgezählt (Lesart). Ein Ende vor dem
    Beginn ist `nein`. @key 10000006/p2/abs1/satz2 -/
def treibjagdDauerWertung (beginn ende : Datum) : Wert :=
  if vor2000 beginn || vor2000 ende then offen
  else if Datum.le beginn ende && decide (Datum.toTag ende + 1 - Datum.toTag beginn ≤ 14) then ja
  else nein

/-- Was eine zu lange Treibjagd für die Sperre bedeutet, sagt § 2 Abs 1 Satz 2 nicht. Liegt die Sperre ganz in den ersten 14 Tagen
    einer längeren Jagd, sind zwei Lesarten möglich (die ganze Sperre entfällt, oder die ersten 14 Tage sind gedeckt): `offen`.
    Reicht sie darüber hinaus, ist das Ergebnis `nein`. @key 10000006/p2/abs1/satz2 -/
def sperrdauerWertung (jagdBeginn jagdEnde sperrEnde : Datum) : Wert :=
  if vor2000 jagdBeginn || vor2000 sperrEnde then offen else
  match treibjagdDauerWertung jagdBeginn jagdEnde with
  | nein => if Datum.le jagdBeginn jagdEnde && decide (Datum.toTag sperrEnde + 1 - Datum.toTag jagdBeginn ≤ 14) then offen else nein
  | w => w

/-- Juni, Juli oder August (§ 2 Abs 1 Satz 3). @key 10000006/p2/abs1/satz3 -/
def sommermonat (monat : Nat) : Bool :=
  decide (monat = 6 ∨ monat = 7 ∨ monat = 8)

/-- Die Sperre berührt den Sommer (Juni bis August): Anfang oder Ende liegt darin, oder sie reicht im selben Jahr über den
    ganzen Sommer (Lesart). @key 10000006/p2/abs1/satz3 -/
def sommerBeruehrt (sperrBeginn sperrEnde : Datum) : Bool :=
  sommermonat sperrBeginn.monat || sommermonat sperrEnde.monat
    || (decide (sperrBeginn.jahr = sperrEnde.jahr) && decide (sperrBeginn.monat < 6) && decide (8 < sperrEnde.monat))

/-- In Juni bis August darf der Weg aus Gründen der Treibjagd nur einmal abgesperrt werden (§ 2 Abs 1 Satz 3). Berührt die Sperre
    den Sommer, darf es vorher keine Sommersperre dieses Weges gegeben haben. @key 10000006/p2/abs1/satz3 -/
def sommerSperreOk (sperrBeginn sperrEnde : Datum) (bisherigeSommersperren : Nat) : Bool :=
  !sommerBeruehrt sperrBeginn sperrEnde || decide (bisherigeSommersperren = 0)

/-- Die ganze Sperre liegt in der Zeit der Treibjagd (§ 2 Abs 1 Satz 1, erster Teil): Anfang und Ende. -/
def inJagdzeit (jagdBeginn jagdEnde sperrBeginn sperrEnde : Datum) : Bool :=
  Datum.le jagdBeginn sperrBeginn && Datum.le sperrEnde jagdEnde

/-- Eine Absperrung für die Treibjagd (§ 2 Abs 1). Tatsachen sind Pflichtfelder; die Notwendigkeit ist eine Wertung ohne
    Voreinstellung. -/
structure Absperrung where
  /-- Beginn der Treibjagd (Tatsache). -/
  jagdBeginn : Datum
  /-- Ende der Treibjagd (Tatsache). -/
  jagdEnde : Datum
  /-- Beginn der Sperre (Tatsache). -/
  sperrBeginn : Datum
  /-- Ende der Sperre (Tatsache). -/
  sperrEnde : Datum
  /-- Zahl der früheren Sommersperren desselben Weges im laufenden Jahr (Tatsache). -/
  bisherigeSommersperren : Nat
  /-- Der Weg ist ein Privatweg, der dem Touristen- oder Fremdenverkehr offen steht (Tatsache, § 2 Abs 1 Satz 1). -/
  privatwegOffen : Bool
  /-- Die Sperre erfolgt aus Rücksicht auf Waldwirtschaft oder Jagd (Tatsache, § 2 Abs 1 Satz 1). -/
  ausRuecksichtAufJagd : Bool
  /-- Die Sperre ist für die persönliche Sicherheit der Wegbenützer unerläßlich (§ 2 Abs 1 Satz 1, zweiter Teil; Wertung). -/
  unerlaesslich : Wert

/-- Steht die Sperre nach § 2 Abs 1 nicht im Weg? Liegt die Sperre nicht im Anwendungsbereich (kein offener Privatweg, nicht aus
    Jagd- oder Waldgründen), ist das Ergebnis `offen`. Sonst gehen die Tatsachen vor: Fehlt eine, ist das Ergebnis `nein`. Sonst
    gilt die Dauer der Treibjagd und die Wertung „unerläßlich“ zusammen (Kleene-„und“). `ja` heißt nur, dass Abs 1 die Sperre
    nicht ausschließt; es sagt nichts zu einer Anzeige nach Abs 2 oder zu einem Einschreiten nach Abs 3.
    @key 10000006/p2/abs1
    @nicht-modelliert 10000006/p2/abs3: Einschreiten des Bürgermeisters gegen unzulässige Sperren, Behördenhandeln
    Endet die Sperre oder die Treibjagd vor ihrem Beginn (unmögliche Eingabe), ist das Ergebnis `offen`. -/
def absperrungStehtNichtEntgegen (a : Absperrung) : Wert :=
  if vor2000 a.jagdBeginn || vor2000 a.jagdEnde || vor2000 a.sperrBeginn || vor2000 a.sperrEnde then offen
  else if !a.privatwegOffen || !a.ausRuecksichtAufJagd then offen
  else if Datum.lt a.sperrEnde a.sperrBeginn || Datum.lt a.jagdEnde a.jagdBeginn then offen
  else if inJagdzeit a.jagdBeginn a.jagdEnde a.sperrBeginn a.sperrEnde
      && sommerSperreOk a.sperrBeginn a.sperrEnde a.bisherigeSommersperren then
    Wertung.Wertung.und (sperrdauerWertung a.jagdBeginn a.jagdEnde a.sperrEnde) a.unerlaesslich
  else nein

/-- Das Ende der Anzeigefrist vor `sperrBeginn`: „wenigstens drei Wochen vorher“, also 21 Tage zurück. Fällt das rechnerische Ende
    auf einen freien Tag, ist offen, ob die Frist auf den vorangehenden Werktag rückt (`Fristfunktion.rueckwaerts`, Lesart wie bei
    allen zurückberechneten Fristen). -/
def anzeigefristEnde (sperrBeginn : Datum) : Ende :=
  Fristfunktion.rueckwaerts.ende argKalender (sperrBeginn.toTag - 21)

/-- § 2 Abs 2: Sind Anzeige an Bürgermeister und alpine Vereine und der Anschlag in den Ausgangsorten rechtzeitig, wenn der letzte dieser
    Schritte am Tag `erledigt` war? Nur die Rechtzeitigkeit: Das Gesetz nennt keine Folge einer verspäteten Anzeige für die Sperre.
    Lesart: die drei Wochen gelten auch für den Anschlag. Vor 2000 `offen` (Kalenderbaustein).
    @key 10000006/p2/abs2 -/
def anzeigeRechtzeitig (sperrBeginn erledigt : Datum) : Wert :=
  if vor2000 sperrBeginn || vor2000 erledigt then offen
  else (anzeigefristEnde sperrBeginn).rechtzeitig erledigt.toTag

/-- Beispiel: Sperre ab Montag, 5. Oktober 2026; 21 Tage davor ist Montag, der 14. September. -/
theorem anzeige_drei_wochen :
    anzeigeRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 9, 14⟩ = ja ∧ anzeigeRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 9, 15⟩ = nein := by
  decide +kernel

/-- Rechnerisches Ende am Sonntag, 13. September 2026 (Sperre ab 4. Oktober): bis Freitag, 11. September rechtzeitig, am 13. offen,
    am 14. September zu spät. Vor 2000 offen. -/
example : anzeigeRechtzeitig ⟨2026, 10, 4⟩ ⟨2026, 9, 11⟩ = ja ∧ anzeigeRechtzeitig ⟨2026, 10, 4⟩ ⟨2026, 9, 13⟩ = offen ∧
    anzeigeRechtzeitig ⟨2026, 10, 4⟩ ⟨2026, 9, 14⟩ = nein ∧ anzeigeRechtzeitig ⟨1999, 10, 4⟩ ⟨1999, 9, 1⟩ = offen ∧
    anzeigeRechtzeitig ⟨2000, 1, 30⟩ ⟨1999, 12, 30⟩ = offen := by
  decide +kernel

/-- Vor 2000 ist nichts entschieden, auch wenn nur der Beginn der Jagd oder der Sperre davor liegt. -/
example : absperrungStehtNichtEntgegen ⟨⟨1999, 12, 30⟩, ⟨2000, 1, 5⟩, ⟨2000, 1, 2⟩, ⟨2000, 1, 3⟩, 0, true, true, nein⟩ = offen ∧
    absperrungStehtNichtEntgegen ⟨⟨2000, 1, 1⟩, ⟨2000, 1, 5⟩, ⟨1999, 12, 31⟩, ⟨2000, 1, 2⟩, 0, true, true, ja⟩ = offen := by
  decide

/-- Unmögliche Eingabe: die Treibjagd endet vor ihrem Beginn. -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 1⟩, ⟨2026, 10, 5⟩, ⟨2026, 10, 6⟩, 0, true, true, ja⟩ = offen := by
  decide

/-- Die Fassung gilt seit 16. Mai 1923 (LGBl. Nr. 18/1923). Vor diesem Tag ist nichts entschieden: `offen`, nie eine Rechnung.
    -/
def absperrungMitStichtag (stichtag : Datum) (a : Absperrung) : Wert :=
  if Datum.lt stichtag ⟨1923, 5, 16⟩ then offen else absperrungStehtNichtEntgegen a

/-- **Satz:** Reicht die Sperre bei einer zu langen Treibjagd über deren ersten 14 Tage hinaus (oder ist die Dauer sonst nach
    `sperrdauerWertung` `nein`), ist sie unzulässig, egal wie die Wertung „unerläßlich“ ausfällt. -/
theorem zu_lange_treibjagd_nein (a : Absperrung)
    (h1 : vor2000 a.jagdBeginn = false) (h2 : vor2000 a.jagdEnde = false)
    (h3 : vor2000 a.sperrBeginn = false) (h4 : vor2000 a.sperrEnde = false) (ho : Datum.lt a.sperrEnde a.sperrBeginn = false) (hjo : Datum.lt a.jagdEnde a.jagdBeginn = false)
    (hp : a.privatwegOffen = true) (hr : a.ausRuecksichtAufJagd = true)
    (hj : inJagdzeit a.jagdBeginn a.jagdEnde a.sperrBeginn a.sperrEnde = true)
    (hs : sommerSperreOk a.sperrBeginn a.sperrEnde a.bisherigeSommersperren = true)
    (hd : sperrdauerWertung a.jagdBeginn a.jagdEnde a.sperrEnde = nein) :
    absperrungStehtNichtEntgegen a = nein := by
  simp [absperrungStehtNichtEntgegen, ho, hjo, h1, h2, h3, h4, hp, hr, hj, hs, hd, Wertung.Wertung.und]

/-- **Satz:** Im Sommer ist nach einer früheren Sommersperre desselben Weges keine weitere Sperre zulässig (§ 2 Abs 1 Satz 3). -/
theorem sommer_zweite_sperre_nein (a : Absperrung)
    (h1 : vor2000 a.jagdBeginn = false) (h2 : vor2000 a.jagdEnde = false)
    (h3 : vor2000 a.sperrBeginn = false) (h4 : vor2000 a.sperrEnde = false) (ho : Datum.lt a.sperrEnde a.sperrBeginn = false) (hjo : Datum.lt a.jagdEnde a.jagdBeginn = false)
    (hp : a.privatwegOffen = true) (hr : a.ausRuecksichtAufJagd = true)
    (hj : inJagdzeit a.jagdBeginn a.jagdEnde a.sperrBeginn a.sperrEnde = true)
    (hs : sommerBeruehrt a.sperrBeginn a.sperrEnde = true) (hb : a.bisherigeSommersperren ≠ 0) :
    absperrungStehtNichtEntgegen a = nein := by
  simp [absperrungStehtNichtEntgegen, sommerSperreOk, ho, hjo, h1, h2, h3, h4, hp, hr, hj, hs, hb]

/-- **Satz:** Eine Sperre außerhalb der Zeit der Treibjagd ist nicht zulässig (§ 2 Abs 1 Satz 1, erster Teil). -/
theorem sperre_nach_der_jagd_nein (a : Absperrung)
    (h1 : vor2000 a.jagdBeginn = false) (h2 : vor2000 a.jagdEnde = false)
    (h3 : vor2000 a.sperrBeginn = false) (h4 : vor2000 a.sperrEnde = false) (ho : Datum.lt a.sperrEnde a.sperrBeginn = false) (hjo : Datum.lt a.jagdEnde a.jagdBeginn = false)
    (hp : a.privatwegOffen = true) (hr : a.ausRuecksichtAufJagd = true)
    (hj : inJagdzeit a.jagdBeginn a.jagdEnde a.sperrBeginn a.sperrEnde = false) :
    absperrungStehtNichtEntgegen a = nein := by
  simp [absperrungStehtNichtEntgegen, ho, hjo, h1, h2, h3, h4, hp, hr, hj]

/-- Die Sommerregel betrifft nur Juni bis August: eine Sperre im September nach einer früheren Sommersperre ist erlaubt. -/
theorem sommer_september_erlaubt :
    absperrungStehtNichtEntgegen ⟨⟨2026, 9, 1⟩, ⟨2026, 9, 10⟩, ⟨2026, 9, 2⟩, ⟨2026, 9, 3⟩, 1, true, true, ja⟩ = ja := by
  decide

/-- Dauer: der 1. bis 14. Oktober sind 14 Tage, der 1. bis 15. Oktober 15 Tage (§ 2 Abs 1 Satz 2). -/
theorem treibjagd_14_tage : treibjagdDauerWertung ⟨2026, 10, 1⟩ ⟨2026, 10, 14⟩ = ja ∧
    treibjagdDauerWertung ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ = nein := by
  decide

/-- Beispiel für `ja`: Sperre am 5. Oktober in einer 14-tägigen Treibjagd, unerläßlich. -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, 0, true, true, ja⟩ = ja := by
  decide

/-- Beispiel für `offen`: dieselbe Sperre, die Unerläßlichkeit ist nicht entschieden. -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, 0, true, true, offen⟩ = offen := by
  decide

/-- Beispiel für `nein`: Sperre vom 5. Oktober bis 30. November, ragt aus der Treibjagd hinaus. -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 5⟩, ⟨2026, 11, 30⟩, 0, true, true, ja⟩ = nein := by
  decide

/-- Beispiel für `nein`: die Sperre liegt im Juli nach einer früheren Sommersperre (zweite Sperre im Sommer). -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 7, 1⟩, ⟨2026, 7, 14⟩, ⟨2026, 7, 5⟩, ⟨2026, 7, 5⟩, 1, true, true, ja⟩ = nein := by
  decide

/-- Beispiel für `offen`: kein Privatweg, der dem Touristenverkehr offen steht; § 2 Abs 1 regelt die Sperre nicht. -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, 0, false, true, ja⟩ = offen := by
  decide

/-- Beispiel: vor dem 16. Mai 1923 nichts entschieden. -/
example : absperrungMitStichtag ⟨1922, 10, 1⟩ ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, 0, true, true, ja⟩ = offen := by
  decide

/-- Beispiel für `offen` vor 2000: der Kalenderbaustein rechnet nicht (Geltungsbeginn im Kopf). -/
example : treibjagdDauerWertung ⟨1990, 10, 1⟩ ⟨1990, 10, 14⟩ = offen := by
  decide

/-- Unmögliche Eingabe: Sperrende vor Sperrbeginn. -/
example : absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 6⟩, ⟨2026, 10, 5⟩, 0, true, true, ja⟩ = offen := by
  decide

end AustrianLawLean.KrntWegfreiheitG.Wegfreiheit

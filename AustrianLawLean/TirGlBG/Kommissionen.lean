import AustrianLawLean.TirGlBG.Organe

/-!
# Tiroler Gleichbehandlungsgesetz: Gleichbehandlungskommissionen, Aktionsplan und Antidiskriminierungsbeauftragte

Keine Rechtsauskunft. Siehe README.

Gesetz: Gleichbehandlungs- und Antidiskriminierungsgesetz (Tirol), LGBl. Nr. 39/2026, Gesetzesnummer 20001057, in der Fassung des
LGBl. Nr. 89/2026. Quellen (RIS, Landesnormen, CC BY 4.0): § 39 (LTI40054489), § 57 (LTI40054507), § 58 (LTI40054508), § 75
(LTI40054525), seit 1. 6. 2026; § 77 (LTI40056151), § 78 (LTI40056152), seit 12. 11. 2026. Frühere Fassungen zum Vergleich:
§ 78 (LTI40054528; die Fristen sind gleich geblieben, die Änderung betrifft die Unterstützung in Verfahren).

## Geltungsbeginn

Das Gesetz gilt seit 1. 6. 2026 (`geltungsbeginnKommissionTir`, § 88 Abs 1); Mängel, Vorschlagsfrist, Antwortfrist, Amtsende
und Widerruf beantwortet das Modell davor mit `none`. Die reinen Zeitrechnungen (Aktionsplan, Funktionsablauf, Verzicht)
kennen keinen Stichtag. Die
zu diesem Tag im Amt befindlichen Kommissionsmitglieder und die Beauftragte bleiben bis zur Neubestellung im Amt (§ 88 Abs 3).

## Lesarten und Annahmen

* **Mindestzahl an Frauen** (§ 39 Abs 5, § 57 Abs 3, § 58 Abs 3): „stimmberechtigte Mitglieder und Ersatzmitglieder“ zählt das
  Modell zusammen (Lesart; auch eine Lesart je Gruppe wäre möglich). Beispiel: zwei Frauen als Mitglieder und zwei als
  Ersatzmitglieder genügen beim Land.
* **Ein Mitglied und Ersatzmitglied** (§ 39 Abs 6, § 58 Abs 4): Ob eine Person in beiden Rollen oder zwei Personen
  gemeint sind, ist offen; das Modell folgt der Zählung in `mindestRechtskundigeTir` (Lesart).
* **Übergang:** Die Mängelprüfung gilt für nach dem neuen Gesetz bestellte Kommissionen; die am 1. 6. 2026 im Amt befindlichen
  bleiben bis zur Neubestellung (§ 88 Abs 3).
* **Rechtskundiger Verwaltungsdienst:** § 39 Abs 6 („müssen“, zwei) und § 58 Abs 4 („muss“, eine Person) sind Mängel; § 57 Abs 4
  sagt „sollen“, das ist eine Ordnungsvorschrift ohne genannte Rechtsfolge und kein Mangel.
* **Ende der Fristen** (vier Wochen, drei Monate, 30. Juni): mit und ohne Verschiebung nach § 33 Abs 2 AVG, dazwischen `offen`.
* **Zeiträume:** `beginn` und `letzte` sind die Tage, von denen an gezählt wird; die Jahrestage sind ohne Verschiebung.
* **Aktionsplan** (§ 75 Abs 2): „Mindestens alle fünf Jahre“; der Jahrestag selbst ist `offen`.

## Befunde

* Die verlangte Mindestzahl an Frauen übersteigt in keiner Kommission die Zahl der stimmberechtigten Sitze
  (`mindestFrauen_erfuellbar_tir`).

## Rechtsprechung

Die Abfrage vom 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Gleichbehandlungsgesetz Tirol‘, Justiz und
Landesverwaltungsgericht, siehe `TirGlBG.Entschaedigung`) ergab keine Treffer. Für die Bestimmungen dieses Moduls wurde nicht
eigens gesucht.

## Nicht modelliert

* Die Herkunft der Mitglieder (etwa Bezirkshauptmannschaft und Personalvertretung nach § 39 Abs 2 lit a, Bezirkskrankenhaus
  nach § 57 Abs 2 lit b).
* Die Vorschlagsinhalte der Personalvertretungen und Gewerkschaften, Vorsitzwahl und Einberufung der Kommissionen.
* Die Aufgaben der Antidiskriminierungsbeauftragten außer den Fristen (§ 78) und die Sach- und Geldmittel (§ 77 Abs 6).
-/

-- Modultabelle: §§ 39 Abs 2 bis 6, 57, 58, 75, 77, 78 Abs 1 lit d, 4 und 5 Tir. GlBG | `kommissionMaengelTir`, `ohneVorschlagKommissionTir`, `evaluierungUeberfaelligTir`, `antwortRechtzeitigTir`

namespace AustrianLawLean.TirGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20001057/p39@LTI40054489/abs1: Einrichtung beim Amt der Landesregierung.
@nicht-modelliert 20001057/p39@LTI40054489/abs4: Ersatzmitglieder in gleicher Weise.
@nicht-modelliert 20001057/p39@LTI40054489/abs7: Ergänzung „im Bedarfsfall“ ohne Frist.
@nicht-modelliert 20001057/p39@LTI40054489/abs8: Wahl des Vorsitzes.
@nicht-modelliert 20001057/p57@LTI40054507/abs1: Einrichtung beim Gemeindeverband.
@nicht-modelliert 20001057/p57@LTI40054507/abs4: „sollen“: Ordnungsvorschrift ohne genannte Rechtsfolge.
@nicht-modelliert 20001057/p57@LTI40054507/abs6: Ersatzmitglieder in gleicher Weise.
@nicht-modelliert 20001057/p57@LTI40054507/abs7: Ergänzung „im Bedarfsfall“ ohne Frist.
@nicht-modelliert 20001057/p57@LTI40054507/abs8: Einberufung und Vorsitzwahl.
@nicht-modelliert 20001057/p58@LTI40054508/abs1: Einrichtung beim Stadtmagistrat.
@nicht-modelliert 20001057/p58@LTI40054508/abs6: Ersatzmitglieder in gleicher Weise.
@nicht-modelliert 20001057/p58@LTI40054508/abs7: Ergänzung „im Bedarfsfall“ ohne Frist.
@nicht-modelliert 20001057/p58@LTI40054508/abs8: Einberufung und Vorsitzwahl.
@nicht-modelliert 20001057/p75@LTI40054525/abs1: Pflicht zur Erstellung ohne Stichtag.
@nicht-modelliert 20001057/p77@LTI40056151/abs1: Bestellungsvoraussetzung „persönlich und fachlich geeignet“.
@nicht-modelliert 20001057/p77@LTI40056151/abs2: Stellvertretung in gleicher Weise.
@nicht-modelliert 20001057/p77@LTI40056151/abs6: Sach- und Geldmittel.
@nicht-modelliert 20001057/p78@LTI40056152/abs1/satz1: Aufgabe ohne Frist oder Rechtsfolge.
@nicht-modelliert 20001057/p78@LTI40056152/abs1/lita: Aufgabe ohne Frist oder Rechtsfolge.
@nicht-modelliert 20001057/p78@LTI40056152/abs1/litb: Unterstützung und Teilnahme an Verfahren, eine Befugnis ohne Frist.
@nicht-modelliert 20001057/p78@LTI40056152/abs1/litc: Aufgabe ohne Frist oder Rechtsfolge.
@nicht-modelliert 20001057/p78@LTI40056152/abs1/lite: Aufgabe ohne Frist oder Rechtsfolge.
@nicht-modelliert 20001057/p78@LTI40056152/abs1/litf: Aufgabe ohne Frist oder Rechtsfolge.
@nicht-modelliert 20001057/p78@LTI40056152/abs2: Zusammenarbeit mit anderen Stellen.
@nicht-modelliert 20001057/p78@LTI40056152/abs3: Befugnis zu Maßnahmen ohne Frist.
@nicht-modelliert 20001057/p78@LTI40056152/abs6: Weitere Berichtspflichten ohne eigene Rechtsfolge.
-/

/-- Das Inkrafttreten (§ 88 Abs 1). -/
def geltungsbeginnKommissionTir : Datum := ⟨2026, 6, 1⟩

/-! ## Die drei Kommissionen (§§ 39, 57, 58) -/

/-- Welche Gleichbehandlungskommission. -/
inductive Kommission where
  /-- Beim Amt der Landesregierung (§ 39). -/
  | land
  /-- Gemeinden ohne Innsbruck und Gemeindeverbände (§ 57). -/
  | gemeinden
  /-- Stadt Innsbruck (§ 58). -/
  | innsbruck
  deriving DecidableEq, Repr

/-- Die stimmberechtigten Mitglieder (ohne die Beauftragten mit beratender Stimme).
@key 20001057/p39@LTI40054489/abs2
@key 20001057/p57@LTI40054507/abs2
@key 20001057/p58@LTI40054508/abs2 -/
def stimmberechtigteTir : Kommission → Nat
  | .land => 5 + 1 + 1
  | .gemeinden => 3 + 3
  | .innsbruck => 2 + 2

example : stimmberechtigteTir .land = 7 ∧ stimmberechtigteTir .gemeinden = 6 ∧ stimmberechtigteTir .innsbruck = 4 := by decide

/-- Die Mindestzahl an Frauen unter Mitgliedern und Ersatzmitgliedern.
@key 20001057/p39@LTI40054489/abs5
@key 20001057/p57@LTI40054507/abs3
@key 20001057/p58@LTI40054508/abs3 -/
def mindestFrauenTir : Kommission → Nat
  | .land => 4
  | .gemeinden => 3
  | .innsbruck => 2

/-- Die Mindestzahl rechtskundiger Mitglieder und Ersatzmitglieder, deren Fehlen ein Mangel ist (§ 57 Abs 4 „sollen“: 0).
@key 20001057/p39@LTI40054489/abs6
@key 20001057/p58@LTI40054508/abs4 -/
def mindestRechtskundigeTir : Kommission → Nat
  | .land => 2
  | .gemeinden => 0
  | .innsbruck => 1

/-- **Satz:** Die Mindestzahl an Frauen übersteigt in keiner Kommission die Zahl der stimmberechtigten Mitglieder. -/
theorem mindestFrauen_erfuellbar_tir (k : Kommission) : mindestFrauenTir k ≤ stimmberechtigteTir k := by
  cases k <;> decide

example : mindestFrauenTir .land ≤ stimmberechtigteTir .land := mindestFrauen_erfuellbar_tir .land

/-- Mängel der Zusammensetzung. -/
inductive KommissionsMangel where
  | zuWenigFrauen
  | zuWenigRechtskundige
  deriving DecidableEq, Repr

/-- `frauen`: unter stimmberechtigten Mitgliedern und Ersatzmitgliedern zusammen; `rechtskundige`: unter Mitgliedern und
Ersatzmitgliedern zusammen.
@key 20001057/p39@LTI40054489/abs5
@key 20001057/p39@LTI40054489/abs6 -/
def kommissionMaengelTir (stichtag : Datum) (k : Kommission) (frauen rechtskundige : Nat) : Option (List KommissionsMangel) :=
  if !Datum.le geltungsbeginnKommissionTir stichtag then none else some <|
  (if frauen < mindestFrauenTir k then [.zuWenigFrauen] else []) ++
    (if rechtskundige < mindestRechtskundigeTir k then [.zuWenigRechtskundige] else [])

example : kommissionMaengelTir ⟨2027, 1, 4⟩ .land 4 2 = some [] := by decide
example : kommissionMaengelTir ⟨2027, 1, 4⟩ .land 3 2 = some [.zuWenigFrauen] := by decide
example : kommissionMaengelTir ⟨2027, 1, 4⟩ .land 4 1 = some [.zuWenigRechtskundige] := by decide
example : kommissionMaengelTir ⟨2027, 1, 4⟩ .gemeinden 3 0 = some [] ∧
    kommissionMaengelTir ⟨2027, 1, 4⟩ .gemeinden 2 0 = some [.zuWenigFrauen] := by decide
example : kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 2 1 = some [] ∧
    kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 2 0 = some [.zuWenigRechtskundige] ∧
    kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 1 0 = some [.zuWenigFrauen, .zuWenigRechtskundige] := by decide
example : kommissionMaengelTir ⟨2026, 5, 31⟩ .land 4 2 = none := by decide

/-- **Satz:** Jede Besetzung ohne Mangel hat mindestens zwei Frauen. -/
theorem mindestens_zwei_frauen_tir (t : Datum) (k : Kommission) (f r : Nat) (h : kommissionMaengelTir t k f r = some []) :
    2 ≤ f := by
  have hm : 2 ≤ mindestFrauenTir k := by cases k <;> decide
  by_cases hf : f < mindestFrauenTir k
  · cases ht : Datum.le geltungsbeginnKommissionTir t <;> simp [kommissionMaengelTir, ht, hf] at h
  · omega

example : 2 ≤ 2 := mindestens_zwei_frauen_tir ⟨2027, 1, 4⟩ .innsbruck 2 1 (by decide)

/-- Darf am Tag `heute` ohne Vorschlag bestellt werden, weil das Vorschlagsrecht nicht binnen vier Wochen nach der Aufforderung
ausgeübt wurde? Betroffen sind die Zentralpersonalvertretung bzw. der Zentralbetriebsrat (§ 39 Abs 3), die Vorschlagsberechtigten
der Gemeinden (§ 57 Abs 5) und der Hauptausschuss (§ 58 Abs 5). `vorschlagAm`: `none`, solange keiner erstattet ist. `none`:
Aufforderung vor dem 1. 6. 2026.
@key 20001057/p39@LTI40054489/abs3
@key 20001057/p57@LTI40054507/abs5
@key 20001057/p58@LTI40054508/abs5 -/
def ohneVorschlagKommissionTir (aufforderung heute : Datum) (vorschlagAm : Option Datum) : Option Wertung :=
  if !Datum.le geltungsbeginnKommissionTir aufforderung then none
  else some (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aufforderung 28)
    (match vorschlagAm with | some d => if Datum.le d heute then d else heute | none => heute)))

/- Aufforderung Montag, 1. 2. 2027: Ende Montag, 1. 3. 2027. -/
example : ohneVorschlagKommissionTir ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ none = some .nein := by decide +kernel
example : ohneVorschlagKommissionTir ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ none = some .ja := by decide +kernel
example : ohneVorschlagKommissionTir ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = some .nein := by decide +kernel
example : ohneVorschlagKommissionTir ⟨2027, 2, 7⟩ ⟨2027, 3, 8⟩ none = some .offen := by decide +kernel
example : ohneVorschlagKommissionTir ⟨2026, 5, 31⟩ ⟨2027, 3, 8⟩ none = none := by decide

/-! ## Aktionsplan (§ 75) -/

/-- Der letzte Tag des Zehnjahreszeitraums: zehn Jahre nach dem Beginn (Lesart: Jahrestag).
@key 20001057/p75@LTI40054525/abs2 -/
def aktionsplanEndeTir (beginn : Datum) : Datum := Datum.plusJahre beginn 10

/-- Ist am `tag` die nächste Evaluierung von Teilbereichen überfällig, wenn seit `letzte` (Beginn oder letzte Evaluierung) keine
stattfand? `offen` am Jahrestag.
@key 20001057/p75@LTI40054525/abs2 -/
def evaluierungUeberfaelligTir (letzte tag : Datum) : Wertung :=
  let grenze := Datum.plusJahre letzte 5
  if Datum.lt tag grenze then .nein else if Datum.lt grenze tag then .ja else .offen

example : aktionsplanEndeTir ⟨2027, 1, 1⟩ = ⟨2037, 1, 1⟩ := by decide
example : evaluierungUeberfaelligTir ⟨2027, 1, 15⟩ ⟨2032, 1, 14⟩ = .nein := by decide
example : evaluierungUeberfaelligTir ⟨2027, 1, 15⟩ ⟨2032, 1, 15⟩ = .offen := by decide
example : evaluierungUeberfaelligTir ⟨2027, 1, 15⟩ ⟨2032, 1, 16⟩ = .ja := by decide

/-! ## Antidiskriminierungsbeauftragte (§§ 77, 78) -/

/-- Funktionsdauer: fünf Jahre (Ende am Jahrestag als Lesart).
@key 20001057/p77@LTI40056151/abs3 -/
def funktionsablaufAntidiskrTir (bestellt : Datum) : Datum := Datum.plusJahre bestellt 5

example : funktionsablaufAntidiskrTir ⟨2027, 3, 1⟩ = ⟨2032, 3, 1⟩ := by decide

/-- Endegründe des § 77 Abs 4. -/
inductive AntidiskrEnde where
  | ablauf
  | verzicht
  | widerruf
  deriving DecidableEq, Repr

/-- Bleibt die Person im Amt? Bei Ablauf und Verzicht bis zur Bestellung einer neuen Person (Abs 5 letzter Satz), beim Widerruf
nicht.
@key 20001057/p77@LTI40056151/abs4
@key 20001057/p77@LTI40056151/abs5 -/
def bleibtImAmtAntidiskrTir (stichtag : Datum) (g : AntidiskrEnde) (neueBestellt : Bool) : Option Bool :=
  if !Datum.le geltungsbeginnKommissionTir stichtag then none else some <|
  match g with
  | .widerruf => false
  | _ => !neueBestellt

example : bleibtImAmtAntidiskrTir ⟨2027, 1, 4⟩ .ablauf false = some true ∧
    bleibtImAmtAntidiskrTir ⟨2027, 1, 4⟩ .verzicht false = some true ∧
    bleibtImAmtAntidiskrTir ⟨2027, 1, 4⟩ .verzicht true = some false ∧
    bleibtImAmtAntidiskrTir ⟨2027, 1, 4⟩ .widerruf false = some false := by decide
example : bleibtImAmtAntidiskrTir ⟨2026, 5, 31⟩ .ablauf false = none := by decide

/-- Wann ein Verzicht wirkt: mit dem Einlangen, außer die Erklärung nennt einen späteren Tag.
@key 20001057/p77@LTI40056151/abs5 -/
def verzichtWirksamTir (eingelangt : Datum) (angegeben : Option Datum) : Datum :=
  match angegeben with
  | some d => if Datum.lt eingelangt d then d else eingelangt
  | none => eingelangt

example : verzichtWirksamTir ⟨2027, 5, 3⟩ none = ⟨2027, 5, 3⟩ := by decide
example : verzichtWirksamTir ⟨2027, 5, 3⟩ (some ⟨2027, 9, 1⟩) = ⟨2027, 9, 1⟩ := by decide
example : verzichtWirksamTir ⟨2027, 5, 3⟩ (some ⟨2027, 1, 1⟩) = ⟨2027, 5, 3⟩ := by decide

/-- Die Landesregierung hat die Bestellung zu widerrufen, wenn die Person nicht nur vorübergehend verhindert ist.
@key 20001057/p77@LTI40056151/abs5 -/
def widerrufPflichtTir (stichtag : Datum) (verhindert nurVoruebergehend : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginnKommissionTir stichtag then none else some <|
  Wertung.und verhindert (Wertung.nicht nurVoruebergehend)

example : widerrufPflichtTir ⟨2027, 1, 4⟩ .ja .nein = some .ja ∧ widerrufPflichtTir ⟨2027, 1, 4⟩ .ja .ja = some .nein ∧
    widerrufPflichtTir ⟨2027, 1, 4⟩ .ja .offen = some .offen ∧ widerrufPflichtTir ⟨2027, 1, 4⟩ .nein .nein = some .nein := by decide
example : widerrufPflichtTir ⟨2026, 5, 31⟩ .ja .nein = none := by decide

/-- Ob die Antwort eines Rechtsträgers auf einen Vorschlag (§ 78 Abs 1 lit d) rechtzeitig ist: „binnen einer angemessenen Frist,
längstens jedoch binnen drei Monaten“. Gerechnet wird ab dem Zugang des Vorschlags. `angemessen` ist eine Wertung. `none`: Zugang
vor dem 1. 6. 2026 oder Antwort vor dem Zugang.
@key 20001057/p78@LTI40056152/abs1/litd -/
def antwortRechtzeitigTir (zugang antwort : Datum) (angemessen : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginnKommissionTir zugang || Datum.lt antwort zugang then none
  else some (Wertung.und angemessen (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate zugang 3) antwort))

/- Zugang 1. 3. 2027: drei Monate bis Dienstag, 1. 6. 2027. -/
example : antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .ja = some .ja := by decide +kernel
example : antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ .ja = some .nein := by decide +kernel
example : antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ .nein = some .nein := by decide +kernel
example : antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ .offen = some .offen := by decide +kernel
example : antwortRechtzeitigTir ⟨2026, 5, 31⟩ ⟨2026, 7, 1⟩ .ja = none := by decide
example : antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ .ja = none := by decide

/-- Bis wann die Berichte nach Abs 4 lit b und c für das Berichtsjahr `jahr` dem Landtag vorzulegen sind: 30. Juni des
Folgejahres. `none`: Jahre vor 2026 (vor dem Gesetz).
@key 20001057/p78@LTI40056152/abs4
@key 20001057/p78@LTI40056152/abs5 -/
def berichtsfristAntidiskrTir (jahr : Nat) : Option Datum :=
  if jahr < 2026 then none else some ⟨jahr + 1, 6, 30⟩

example : berichtsfristAntidiskrTir 2026 = some ⟨2027, 6, 30⟩ ∧ berichtsfristAntidiskrTir 2025 = none := by decide

/-- Ob die Berichte für `jahr` am `tag` rechtzeitig vorgelegt werden. `offen` zwischen dem 30. Juni und dem nach § 33 Abs 2 AVG
verschobenen Tag. `none`: Jahre vor 2026.
@key 20001057/p78@LTI40056152/abs5 -/
def berichtRechtzeitigAntidiskrTir (jahr : Nat) (tag : Datum) : Option Wertung :=
  (berichtsfristAntidiskrTir jahr).map (rechtzeitigMitOderOhneVerschiebung · tag)

/- Der 30. Juni 2029 ist ein Samstag. -/
example : berichtRechtzeitigAntidiskrTir 2028 ⟨2029, 6, 30⟩ = some .ja ∧
    berichtRechtzeitigAntidiskrTir 2028 ⟨2029, 7, 2⟩ = some .offen ∧
    berichtRechtzeitigAntidiskrTir 2028 ⟨2029, 7, 3⟩ = some .nein := by decide +kernel

/-- Wie oft die Empfehlungsberichte (Abs 4 lit c) kommen: alle vier Jahre; der spätestfällige nach einem Bericht vom Jahr `letztes`.
@key 20001057/p78@LTI40056152/abs4 -/
def naechsterEmpfehlungsberichtTir (letztes : Nat) : Nat := letztes + 4

example : naechsterEmpfehlungsberichtTir 2027 = 2031 := by decide

end AustrianLawLean.TirGlBG

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Wiener Bauproduktegesetz 2013: Strafbestimmungen (Art. 1 § 24)

Keine Rechtsauskunft. Siehe README.

Fassung: Art. 1 § 24 (`LWI40015481`), Gesetzesnummer `20000459` (RIS, Landesrecht Wien), in Kraft seit 13. 7. 2022
(LGBl. Nr. 34/2022). Die frühere Fassung (`LWI40014631`, LGBl. Nr. 13/2021, 13. 2. 2021 bis 12. 7. 2022) hatte andere
Strafrahmen: Z 1 bis 4 „bis 20.000 Euro“, Z 5 bis 21 „bis 50.000 Euro“ ohne Mindestbetrag, und andere Dauerdelikte.
Sie ist hier nicht gerechnet: `ergebnis` gibt `offen` aus, wenn die maßgebliche Zeit der Tat vor dem 13. 7. 2022 liegt.

Wortlaut (Art. 1 § 24):
* Abs 1, Eingang: „Wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden
  strafbaren Handlung bildet, begeht eine Verwaltungsübertretung, wer“ (Z 1 bis 26).
* Abs 2: „in den Fällen der Z 1 bis 4 mit einer Geldstrafe bis 50.000 Euro und in den Fällen der Z 5 bis 26 mit einer
  Geldstrafe von mindestens 2.500 Euro und höchstens 50.000 Euro zu bestrafen.“
* Abs 3: „Die Verwaltungsübertretungen gemäß Abs. 1 Z 1 bis 11 und Z 13 bis 26 gelten als Dauerdelikte.“
* Abs 6: Verfall möglich bei Z 4 bis 11, 14 bis 16, 18, 19, 21 und 26.

Annahmen: Maßgeblich ist die Zeit der Tat (VStG § 1 Abs 2). Bei den Dauerdelikten (Abs 3) ist das der letzte Tag
der Tat (`tatende`; VwGH unten), sonst (Z 12) der Tag, an dem die Tat beginnt (`tatbeginn`). Dauert ein Dauerdelikt noch
an, ist `tatende` der Tag, für den gefragt wird. Die Ausnahme des VStG § 1 Abs 2 für ein zur Zeit der Entscheidung
günstigeres Recht rechnet das Modell nicht. Ein `tatende` vor dem `tatbeginn` ist bei Dauerdelikten unmöglich und
ergibt `offen`. Die Ziffer z ist die Nummer des Abs 1 (1 bis 26);
andere Zahlen sind keine Tatbestände. Ob die Tat eine gerichtlich strafbare Handlung bildet, ist eine Tatfrage und kommt
als Eingabe; die Antwort ‚keine Verwaltungsübertretung‘ gilt nur dann, wenn diese Eingabe `true` ist. Dasselbe gilt für
den Tatbestand der Ziffer: `ergebnis` setzt voraus, dass die Tat die Ziffer erfüllt (Eingabe, nicht geprüft).

## Rechtsprechung

* **VwGH 96/05/0107** (7. 3. 2000, VwSlg 15360 A/2000, ECLI:AT:VWGH:2000:1996050107.X05): »Für die Frage, wann die Zeit der Tat bzw Begehung der Tat bei einem fortgesetzten Delikt und Dauerdelikt war, ist das Tatende bzw der letzte Teilakt entscheidend« (zum VStG § 1 Abs 2; der Rechtssatz betrifft eine Wiener Bauordnung, nicht dieses Gesetz).

Die Suche nach dem Titel „Wiener Bauproduktegesetz“ (Vwgh, Lvwg, Vfgh) fand keinen Rechtssatz. Die am 30. 12. 2026 gelaufene Norm- und
Wortsuche fand keine Entscheidung, die § 24 nennt; die Wortsuche fand Entscheidungen zu §§ 11 und 12.

## Geltungsbeginn

Das Stammgesetz trat einen Monat nach seiner Kundmachung in Kraft (Art. 2). Für § 24 gilt die Fassung
`LWI40015481` seit 13. 7. 2022 (Kopf des RIS-Dokuments, Änderung LGBl. Nr. 34/2022). Endet die maßgebliche Zeit der Tat davor,
gibt `ergebnis` `offen` aus; die Fassung von 2021 wird nicht gerechnet.

## Befunde

* Das Gesetz kennt zwei Strafrahmen, und die Grenze liegt zwischen Z 4 und Z 5: Z 1 bis 4 haben keinen Mindestbetrag, Z 5 bis
  26 mindestens 2.500 Euro (`grenze_z4_z5`). Beide haben als Obergrenze 50.000 Euro (`hoechst_50000`).
* Die Ziffer 12 (Folge leisten zu Bescheiden) ist die einzige Ziffer von 1 bis 26, die kein Dauerdelikt ist (`dauerdelikt_ausnahme_z12`).
* Die Ziffern mit Verfallsmöglichkeit (Abs 6) sind alle Dauerdelikte (`verfall_nur_dauerdelikt`). Das ist eine Mengenbeziehung zwischen
  den beiden Ziffernlisten, kein Tatbestandsmerkmal des Verfalls.

## Nicht modelliert

* Anwendungsbereich (Art. 1 § 1): ausschließlich dem Bund zugewiesene Angelegenheiten sind ausgenommen, der III. Abschnitt gilt
  nur für serienmäßig hergestellte Produkte. Ob die Tat darunter fällt, gehört zur Eingabe, dass die Ziffer erfüllt ist.
* Die Tatbestände der Ziffern selbst: ob die Tat eine Ziffer erfüllt, ist Eingabe. Die Ziffern 4, 15 und 20 treffen nur
  Wirtschaftsakteure, Importeure und Hersteller.
* Versuch (§ 24 ordnet, anders als Vorarlberg § 36 Abs 6, keine Versuchsstrafbarkeit an), Teilnahme, Zusammentreffen mit
  anderen Verwaltungsstrafbestimmungen (VStG § 22 Abs 2).
* Strafbemessung innerhalb des Rahmens (VStG § 19) und außerordentliche Milderung (VStG § 20).

@nicht-modelliert 20000459/art1p24/abs1/z1-21: Tatbestände; ob die Tat die Ziffer erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000459/art1p24/abs1/z22: Tatbestand als Eingabe; ob schon das Fehlen eines der Merkmale (Leistungsanforderungen, Verwendungsbestimmungen, CE-Zeichen) genügt, sagt der Wortlaut nicht.
@nicht-modelliert 20000459/art1p24/abs1/z23-26: Tatbestände; ob die Tat die Ziffer erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000459/art1p24/abs5: Zufluss und Verwendung der Geldstrafen; keine Rechtsfolge für die Person, die bestraft wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 § 24 Wiener Bauproduktegesetz 2013 (Strafrahmen, Dauerdelikt, Verfall, Subsidiarität; Fassung ab 13. 7. 2022) | `grenze_z4_z5`, `dauerdelikt_ausnahme_z12`

namespace AustrianLawLean.WrBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Strafrahmen in Euro. `mindest = none`: die Norm nennt keinen Mindestbetrag (kein Wert gesetzt). -/
structure Strafrahmen where
  mindest : Option Nat
  hoechst : Nat
  deriving DecidableEq, Repr

/-- Ergebnis für eine Tat: ein Rahmen, oder ein benannter Grund, warum kein Rahmen ausgegeben wird. -/
inductive Ergebnis where
  /-- Verwaltungsübertretung nach § 24 Abs 1 mit diesem Rahmen. -/
  | rahmen (r : Strafrahmen)
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (Abs 1, Eingang): keine Verwaltungsübertretung. -/
  | gerichtlichStrafbar
  /-- Die Ziffer ist kein Tatbestand des Abs 1. -/
  | keinTatbestand
  /-- Offen: die maßgebliche Zeit der Tat liegt vor der gerechneten Fassung (frühere Fassung nicht gerechnet), oder die
  Daten der Tat sind unmöglich. -/
  | offen
  deriving DecidableEq, Repr

/-- Inkrafttreten der modellierten Fassung (LGBl. Nr. 34/2022). -/
def inkraft : Datum := ⟨2022, 7, 13⟩

/-- Höchststrafe in Euro (Abs 2), für beide Rahmen gleich. -/
def hoechstEuro : Nat := 50000

/-- Abs 2 Satz 1: Strafrahmen je Ziffer. Z 1 bis 4 ohne Mindestbetrag, Z 5 bis 26 mindestens 2.500 Euro, beide höchstens
    50.000 Euro. `none` für Ziffern außerhalb von 1 bis 26.

@key 20000459/art1p24/abs2/satz1
-/
def rahmenZ (z : Nat) : Option Strafrahmen :=
  if 1 ≤ z ∧ z ≤ 4 then some ⟨none, hoechstEuro⟩
  else if 5 ≤ z ∧ z ≤ 26 then some ⟨some 2500, hoechstEuro⟩
  else none

/-- Abs 2 Satz 2: Ersatzfreiheitsstrafe bei Uneinbringlichkeit höchstens sechs Wochen.

@key 20000459/art1p24/abs2/satz2
-/
def ersatzfreiheitHoechstWochen : Nat := 6

/-- Abs 3 Satz 1: Dauerdelikt bei Z 1 bis 11 und Z 13 bis 26; Z 12 ist keines.

@key 20000459/art1p24/abs3/satz1
-/
def dauerdelikt (z : Nat) : Bool := decide (1 ≤ z ∧ z ≤ 26) && decide (z ≠ 12)

/-- Abs 3 Satz 2: letzter Tag der Frist für die Verfolgungsverjährung eines Dauerdelikts. Sie beginnt mit der Herstellung
    des rechtskonformen Zustands (`herstellung`); gerechnet wird wie nach VStG § 31 Abs 1.

@key 20000459/art1p24/abs3/satz2
-/
def verfolgungsfristBis (k : Option AustrianLawLean.AVG.Fristen.Kalender) (herstellung : Datum) :
    AustrianLawLean.AVG.Fristen.Tag :=
  AustrianLawLean.VStG.Verjaehrung.verfolgungsfristEnde k { abgeschlossen := herstellung }

/-- Wo eine Kennzeichnung angebracht ist. -/
inductive Anbringung where
  | amProdukt
  | etikett
  | verpackung
  | begleitunterlagen
  | anderswo
  deriving DecidableEq, Repr

/-- Abs 4: Steht die Anbringung bei Ziffer `z` einer Kennzeichnung am Bauprodukt gleich? Für Etikett, Verpackung und
    Begleitunterlagen nur bei Z 4 bis 11, 14 bis 16, 18, 19, 21 und 22; sonst sagt Abs 4 nichts (`offen`).

@key 20000459/art1p24/abs4
-/
def kennzeichnungAmProdukt (z : Nat) : Anbringung → Wertung
  | .amProdukt => .ja
  | .anderswo => .offen
  | _ => if (4 ≤ z ∧ z ≤ 11) ∨ (14 ≤ z ∧ z ≤ 16) ∨ z = 18 ∨ z = 19 ∨ z = 21 ∨ z = 22 then .ja else .offen

/-- Die Ziffern des Abs 6: Z 4 bis 11, 14 bis 16, 18, 19, 21 und 26.

@key 20000459/art1p24/abs6
-/
def verfallMoeglich (z : Nat) : Bool :=
  decide ((4 ≤ z ∧ z ≤ 11) ∨ (14 ≤ z ∧ z ≤ 16) ∨ z = 18 ∨ z = 19 ∨ z = 21 ∨ z = 26)

/-- Abs 6: Darf das Produkt für verfallen erklärt werden? Nur bei den Ziffern des Abs 6, nur bei einer
    Verwaltungsübertretung (nicht, wenn die Tat gerichtlich strafbar ist) und nur, wenn die Wirtschaftsakteurin nicht
    sicherstellt, dass das Produkt nicht bereitgestellt wird (`sichergestellt`). `ja` heißt: möglich, nicht: geschuldet. -/
def verfall (z : Nat) (gerichtlich : Bool) (sichergestellt : Wertung) : Wertung :=
  if gerichtlich || !verfallMoeglich z then .nein else sichergestellt.nicht

/-- Der für die Rechtslage maßgebliche Tag: bei Dauerdelikten das Tatende, sonst der Beginn. -/
def massgeblich (tatbeginn tatende : Datum) (z : Nat) : Datum :=
  if dauerdelikt z then tatende else tatbeginn

/-- Ergebnis für eine Tat von `tatbeginn` bis `tatende`, Ziffer `z`. `gerichtlich` ist die Tatfrage aus Abs 1 (Eingabe).

@key 20000459/art1p24/abs1/satz1
-/
def ergebnis (tatbeginn tatende : Datum) (z : Nat) (gerichtlich : Bool) : Ergebnis :=
  if dauerdelikt z && Datum.lt tatende tatbeginn then .offen
  else if Datum.lt (massgeblich tatbeginn tatende z) inkraft then .offen
  else match rahmenZ z with
    | some r => if gerichtlich then .gerichtlichStrafbar else .rahmen r
    | none => .keinTatbestand

/-! ## Sätze und Beispiele -/

/-- Z 4 hat keinen Mindestbetrag, Z 5 mindestens 2.500 Euro; beide höchstens 50.000 Euro (Abs 2; Entfaltung der Definition). Ab Z 5 gilt der Mindestbetrag für alle Ziffern: `mindest_ab_z5`. -/
theorem grenze_z4_z5 :
    rahmenZ 4 = some ⟨none, 50000⟩ ∧ rahmenZ 5 = some ⟨some 2500, 50000⟩ := by
  decide

/-- Für alle Ziffern 1 bis 26 ist die Höchststrafe 50.000 Euro (Abs 2). Der Mindestbetrag steht in `mindest_ab_z5`. -/
theorem hoechst_50000 :
    ∀ z : Fin 27, (1 ≤ z.val ∧ z.val ≤ 26) → (rahmenZ z.val).map (·.hoechst) = some 50000 := by
  decide

theorem mindest_ab_z5 :
    ∀ z : Fin 27, 5 ≤ z.val → z.val ≤ 26 → (rahmenZ z.val).map (·.mindest) = some (some 2500) := by
  decide

/-- Z 12 ist die einzige Ziffer von 1 bis 26, die kein Dauerdelikt ist (Abs 3 Satz 1). -/
theorem dauerdelikt_ausnahme_z12 :
    ∀ z : Fin 27, (1 ≤ z.val ∧ z.val ≤ 26) → (dauerdelikt z.val = false ↔ z.val = 12) := by
  decide

/-- Jede Ziffer mit Verfallsmöglichkeit (Abs 6) ist auch ein Dauerdelikt (Abs 3); Mengenbeziehung, keine Voraussetzung des Verfalls. -/
theorem verfall_nur_dauerdelikt :
    ∀ z : Fin 27, verfallMoeglich z.val = true → dauerdelikt z.val = true := by
  decide

/-- Stellt die Wirtschaftsakteurin sicher, dass das Produkt nicht bereitgestellt wird, gibt es keinen Verfall. -/
theorem kein_verfall_bei_sicherstellung (z : Nat) (g : Bool) : verfall z g .ja = .nein := by
  unfold verfall; split <;> rfl

/-- Bei Z 12 ändert das Tatende nichts: maßgeblich ist allein der Beginn. -/
theorem z12_tatende_unerheblich (tb te te' : Datum) (g : Bool) : ergebnis tb te 12 g = ergebnis tb te' 12 g := by
  simp [ergebnis, massgeblich, dauerdelikt]

/-- Ein Dauerdelikt, das vor dem 13. 7. 2022 beginnt und am 13. 7. 2022 noch andauert, hat den neuen Rahmen; endet es
    am 12. 7. 2022, ist es offen. -/
theorem dauerdelikt_ueber_den_stichtag :
    ergebnis ⟨2022, 6, 1⟩ ⟨2022, 7, 13⟩ 5 false = .rahmen ⟨some 2500, 50000⟩ ∧
    ergebnis ⟨2022, 6, 1⟩ ⟨2022, 7, 12⟩ 5 false = .offen := by
  decide

/-- Beispiel Z 5 in Wien, Tat im Jahr 2026, keine gerichtliche Strafbarkeit: Rahmen 2.500 bis 50.000 Euro. -/
theorem beispiel_z5_2026 :
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 5 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- Beispiel: Die Tat bildet eine gerichtliche Straftat (Eingabe `true`): keine Verwaltungsübertretung nach § 24. -/
theorem beispiel_wien_gerichtlich :
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 5 true = .gerichtlichStrafbar := by
  decide

/-- Grenze zum Inkrafttreten bei Z 4 (Tat an einem Tag) und bei Z 12 (maßgeblich ist der Beginn). -/
theorem stichtag_2022 :
    ergebnis ⟨2022, 7, 12⟩ ⟨2022, 7, 12⟩ 4 false = .offen ∧
    ergebnis ⟨2022, 7, 13⟩ ⟨2022, 7, 13⟩ 4 false = .rahmen ⟨none, 50000⟩ ∧
    ergebnis ⟨2022, 7, 12⟩ ⟨2023, 1, 1⟩ 12 false = .offen ∧
    ergebnis ⟨2022, 7, 13⟩ ⟨2023, 1, 1⟩ 12 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- Kein Tatbestand (Z 0, Z 27) und unmögliche Daten eines Dauerdelikts. -/
example : ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 0 false = .keinTatbestand ∧
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 27 false = .keinTatbestand ∧
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ 5 false = .offen ∧
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ 12 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

example : ersatzfreiheitHoechstWochen = 6 := rfl

example : verfall 5 false .nein = .ja ∧ verfall 5 false .offen = .offen ∧ verfall 5 true .nein = .nein ∧
    verfall 12 false .nein = .nein ∧ verfall 3 false .nein = .nein ∧ verfall 4 false .nein = .ja ∧
    verfall 26 false .nein = .ja ∧ verfall 27 false .nein = .nein := by
  decide

example : kennzeichnungAmProdukt 4 .etikett = .ja ∧ kennzeichnungAmProdukt 11 .verpackung = .ja ∧
    kennzeichnungAmProdukt 22 .begleitunterlagen = .ja ∧ kennzeichnungAmProdukt 3 .etikett = .offen ∧
    kennzeichnungAmProdukt 12 .etikett = .offen ∧ kennzeichnungAmProdukt 13 .etikett = .offen ∧
    kennzeichnungAmProdukt 14 .etikett = .ja ∧ kennzeichnungAmProdukt 16 .etikett = .ja ∧
    kennzeichnungAmProdukt 17 .etikett = .offen ∧ kennzeichnungAmProdukt 18 .etikett = .ja ∧
    kennzeichnungAmProdukt 19 .etikett = .ja ∧ kennzeichnungAmProdukt 20 .etikett = .offen ∧
    kennzeichnungAmProdukt 21 .etikett = .ja ∧ kennzeichnungAmProdukt 23 .etikett = .offen ∧
    kennzeichnungAmProdukt 5 .amProdukt = .ja ∧ kennzeichnungAmProdukt 5 .anderswo = .offen := by
  decide

/-- Herstellung am 2. März 2026: ohne Verschiebung endet die Frist ein Jahr später. -/
example : verfolgungsfristBis none ⟨2026, 3, 2⟩ = (⟨2027, 3, 2⟩ : Datum).toTag := by
  decide +kernel

-- Mutation: Überlebt nur `5 ≤ z` → `4 ≤ z` in `rahmenZ`; gleichwertig, weil Z 4 schon der erste Zweig nimmt.
/-- Die Ziffernlisten vollständig. -/
example : (List.range 28).filter verfallMoeglich = [4, 5, 6, 7, 8, 9, 10, 11, 14, 15, 16, 18, 19, 21, 26] ∧
    (List.range 28).filter dauerdelikt = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24,
      25, 26] := by
  decide

end AustrianLawLean.WrBauprodG.Strafen

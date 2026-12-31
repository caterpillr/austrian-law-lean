import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BauprodukteLaender.Gemeinsam

/-!
# Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016: Strafbestimmungen (§ 26)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20001084` (RIS, Landesrecht Burgenland). Modelliert ist § 26 in der Fassung `LBG40026951`, in Kraft seit
26. 9. 2024 (Kopf des RIS-Dokuments). Dazu § 20 VStG (Gesetzesnummer `10005770`, `NOR12063103`); ergänzend gelesen: §§ 16
und 16d des Gesetzes (`LBG40018279`, `LBG40026958`). Frühere Fassungen (8. 11. 2016 bis 25. 9. 2024, drei ältere Fassungen) sind nicht gelesen und nicht modelliert:
`ergebnis` gibt für Taten vor dem 26. 9. 2024 `nichtGeregelt` aus.

Wortlaut (§ 26, Fassung `LBG40026951`):
* Abs 1, Eingang: „Eine Verwaltungsübertretung begeht, wer“; es folgen die Ziffern 1 bis 23. Eine eigene Regel zur gerichtlichen
  Subsidiarität enthält dieser Absatz nicht; es gilt § 22 Abs 1 VStG (`NOR40147707`, Wortlaut im Gemeinsamen Modul).
* Abs 3: „Eine Verwaltungsübertretung ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe von mindestens 2 500 Euro
  bis höchstens 50 000 Euro, im Fall der Uneinbringlichkeit der Geldstrafe mit einer Ersatzfreiheitsstrafe bis zu sechs
  Wochen, zu bestrafen.“
* Abs 4: „Übertretungen nach Abs. 1 sind, soweit der dadurch geschaffene rechtswidrige Zustand anhält, Dauerdelikte.“
* Abs 5: „Geldstrafen nach Abs. 1 fließen dem Österreichischen Institut für Bautechnik zu“.
* Abs 6: „Bauprodukte, auf die sich eine Verwaltungsübertretung nach Abs. 1 Z 1, 3 bis 14, 18, 19 und 21 bezieht, können
  für verfallen erklärt werden, wenn die Wirtschaftsakteurin oder der Wirtschaftsakteur nicht sicherstellt, dass diese
  Bauprodukte nicht auf dem Markt bereitgestellt werden.“

* § 26 Abs 1 Z 15: „die Unterlagen zur Konformitätsbewertung und die Konformitätserklärung entgegen den Bestimmungen des § 16
  Abs. 5 nicht zur Einsicht bereithält oder nach Aufforderung vorlegt oder die Unterlagen zur Konformitätsbewertung und die
  Konformitätserklärung entgegen dem § 16d Abs. 6 nicht in deutscher Sprache abfasst“.
* § 20 VStG: „Überwiegen die Milderungsgründe die Erschwerungsgründe beträchtlich oder ist der Beschuldigte ein Jugendlicher, so
  kann die Mindeststrafe bis zur Hälfte unterschritten werden.“

## Lesarten

* **Z 15 nennt „§ 16 Abs. 5“ (mutmaßlicher Verweisfehler, offen):** § 16 hat nur zwei Absätze; die Pflicht zum Bereithalten und
  Vorlegen steht in § 16d Abs 5. Auch das Landesgesetzblatt (LGBl. Nr. 59/2024, mit dem § 26 neu gefasst wurde) sagt „§ 16
  Abs. 5“. Ob die Strafe trotzdem darauf gestützt werden kann, ist offen (`verweisTrifft15`, `ergebnisZ15`); der zweite Teil (deutsche
  Sprache, § 16d Abs 6) ist davon nicht berührt. Siehe die Fehlerseite.

Annahmen: Der maßgebliche Tag (`tatzeit`) ist beim Dauerdelikt (Abs 4) der letzte Tag der Tat (VwGH 96/05/0107, Wortlaut im
Gemeinsamen Modul). Eine Tat, die vor dem 26. 9. 2024 beginnt und danach noch andauert, fällt daher unter die modellierte
Fassung; endet sie davor, ist sie `nichtGeregelt`. Die Ziffer ist die Nummer des Abs 1;
andere Zahlen sind keine Tatbestände. Ob die Tat den Tatbestand der Ziffer erfüllt, ist eine Tatfrage (Eingabe, nicht geprüft).

## Rechtsprechung

Abfragen im RIS am 30. Dezember 2026: Zu § 26 wurde bei VwGH, LVwG und OGH kein Rechtssatz und keine Entscheidung gefunden,
die die Strafbestimmung anwendet. Der VfGH-Beschluss 22 V 263/2024 nennt § 26 Abs 1 Z 9 nur im Vorbringen des Antragstellers.

## Geltungsbeginn

Die Ziffern des Abs 1 verweisen auf Vorschriften des Gesetzes selbst (etwa § 2a, §§ 16b bis 17e) und auf Verordnungen der
EU. Das Modell prüft nur, ob die Ziffer den Rahmen auslöst; ob die Verweisziele in der Fassung von damals gleich lauteten,
ist nicht geprüft. Taten vor dem 26. 9. 2024 gibt das Modell nicht nach der neueren Fassung aus.

## Befunde

* Der Strafrahmen ist für alle 23 Ziffern gleich: mindestens 2.500 Euro, höchstens 50.000 Euro (`bgldbauprodg_rahmen_alle_ziffern`).
  Anders als in Niederösterreich und in der Steiermark gibt es hier einen Mindestbetrag.
* Verfall ist nur bei den Ziffern 1, 3 bis 14, 18, 19 und 21 möglich; bei den übrigen Ziffern nie (`bgldbauprodg_verfall_nur_faehige`).
* Der Verfall ist eine Befugnis: Er entfällt, sobald die Wirtschaftsakteurin oder der Wirtschaftsakteur sicherstellt,
  dass die Bauprodukte nicht auf den Markt kommen (`bgldbauprodg_verfall_nach_sicherung`; die Verknüpfung steht im Gemeinsamen Modul
  `BauprodukteLaender.verfallMoeglichWertung`).

## Nicht modelliert

* Abs 1 Z 22 (Energieverbrauchskennzeichnung, Verordnung (EU) Nr. 2017/1369) und Z 23 (Anordnungen der Behörde, ausgenommen Entscheidungen nach § 25a): die
  Ziffern sind als Tatbestand gezählt, ihr Inhalt wird nicht geprüft.
* Abs 2 (Gleichstellung von Datenplakette, Verpackung und Begleitunterlagen mit der Kennzeichnung).
* Abs 4 Satz 2 (Verjährungsbeginn ab Herstellung des rechtskonformen Zustands) und § 31 VStG: nur als Text.
* Abs 5: Zweck der Geldstrafen (Marktüberwachung), ohne Rechtsfolge für den Betroffenen.
* Strafbemessung innerhalb des Rahmens (VStG §§ 19, 20: Milderung); Ersatzfreiheitsstrafe nur als Text (sechs Wochen).
-/

-- Modultabelle: § 26 Bgld. Bauprodukte- und Marktüberwachungsgesetz 2016 (Strafrahmen, Verfall, Dauerdelikt; Fassung ab 26. 9. 2024) | `bgldbauprodg_rahmen_alle_ziffern`, `bgldbauprodg_verfall_nur_faehige`

namespace AustrianLawLean.BgldBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BauprodukteLaender (Strafrahmen Zufluss Ergebnis verfallMoeglichWertung)

/-- Erster Tag der modellierten Fassung von § 26 (`LBG40026951`). -/
def inkraft : Datum := ⟨2024, 9, 26⟩

/-- Die Ziffern des Abs 1 sind 1 bis 23. -/
def zifferGueltig (z : Nat) : Bool := decide (1 ≤ z ∧ z ≤ 23)

/-- Abs 3: Strafrahmen 2.500 bis 50.000 Euro für alle Ziffern 1 bis 23; für andere Zahlen gibt es keinen Rahmen. -/
def rahmenZ (z : Nat) : Option Strafrahmen :=
  if zifferGueltig z then some ⟨some 2500, 50000⟩ else none

/-- Abs 6: Ziffern, bei denen Verfall in Frage kommt: 1, 3 bis 14, 18, 19 und 21. -/
def verfallFaehig (z : Nat) : Bool :=
  decide (z = 1 ∨ (3 ≤ z ∧ z ≤ 14) ∨ z = 18 ∨ z = 19 ∨ z = 21)

/-- Abs 5: Geldstrafen fließen dem Österreichischen Institut für Bautechnik zu. -/
def zufluss : Zufluss := .institut

/-- Ergebnis für eine Tat, deren maßgeblicher Tag `tatzeit` ist (beim Dauerdelikt der letzte Tag), Ziffer `z`. Vor `inkraft` gibt es kein Modell (`nichtGeregelt`).
    `gerichtlich`: bildet die Tat den Tatbestand einer gerichtlich strafbaren Handlung (§ 22 Abs 1 VStG)? -/
def ergebnis (tatzeit : Datum) (z : Nat) (gerichtlich : AustrianLawLean.Grundlagen.Wertung.Wertung) : Ergebnis :=
  if Datum.lt tatzeit inkraft then .nichtGeregelt
  else match rahmenZ z with
    | none => .nichtGeregelt
    | some r => match gerichtlich with
      | .ja => .gerichtlichStrafbar
      | .nein => if z = 15 then .offen else .rahmen r
      | .offen => .offen

/-- Die zwei Teile der Z 15. -/
inductive Teil15 where
  /-- Unterlagen nicht bereithalten oder vorlegen (Verweis auf „§ 16 Abs. 5“, den es nicht gibt). -/
  | einsicht
  /-- Unterlagen nicht in deutscher Sprache abfassen (§ 16d Abs 6). -/
  | sprache
  deriving DecidableEq, Repr

/-- Ob der Verweis des Teils trifft: beim Bereithalten offen. -/
def verweisTrifft15 : Teil15 → AustrianLawLean.Grundlagen.Wertung.Wertung
  | .einsicht => .offen
  | .sprache => .ja

/-- Ergebnis für einen Teil der Z 15: beim Bereithalten `offen`, weil der Verweis ins Leere geht. -/
def ergebnisZ15 (tatzeit : Datum) (teil : Teil15) (gerichtlich : AustrianLawLean.Grundlagen.Wertung.Wertung) : Ergebnis :=
  if Datum.lt tatzeit inkraft then .nichtGeregelt
  else match gerichtlich with
    | .ja => .gerichtlichStrafbar
    | .offen => .offen
    | .nein => match verweisTrifft15 teil with
      | .ja => .rahmen ⟨some 2500, 50000⟩
      | _ => .offen

/-- Die niedrigste Strafe, auf die die Behörde herabgehen kann (§ 20 VStG): die Hälfte des Mindestbetrags bei beträchtlich
    überwiegenden Milderungsgründen oder bei Jugendlichen; `none`, solange offen ist, ob die Milderungsgründe überwiegen. -/
def untergrenze (milderungUeberwiegt : AustrianLawLean.Grundlagen.Wertung.Wertung) (jugendlich : Bool) : Option Nat :=
  if jugendlich then some 1250
  else match milderungUeberwiegt with
    | .ja => some 1250
    | .nein => some 2500
    | .offen => none

/-- Ziffern außerhalb der Liste: `nein` (keine Befugnis). Verfall nach Abs 6 als Wertung; `sichergestellt` ist die Eingabe, ob die Wirtschaftsakteurin oder der Wirtschaftsakteur
    sicherstellt, dass die Bauprodukte nicht auf den Markt kommen. -/
def verfall (z : Nat) (sichergestellt : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  verfallMoeglichWertung (verfallFaehig z) sichergestellt

/-- Abs 4: Dauerdelikt, soweit der rechtswidrige Zustand anhält. `zustandHaeltAn` ist die Eingabe; außerhalb von 1 bis 23 gibt es
    keines. -/
def dauerdelikt (z : Nat) (zustandHaeltAn : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if zifferGueltig z then zustandHaeltAn else .nein

/-! ## Sätze und Beispiele -/

/-- Für alle Ziffern 1 bis 23 ist der Rahmen 2.500 bis 50.000 Euro (Abs 3). Der Mindestbetrag gilt hier für alle Ziffern. -/
theorem bgldbauprodg_rahmen_alle_ziffern :
    ∀ z : Fin 24, zifferGueltig z.val = true → rahmenZ z.val = some ⟨some 2500, 50000⟩ := by
  decide

/-- Ohne Ziffer (0, 24) gibt es keinen Rahmen, und das Ergebnis ist „nicht geregelt“, nie eine Strafe: Schweigen ist nicht „nein“. -/
theorem bgldbauprodg_keine_ziffer_nicht_geregelt :
    rahmenZ 0 = none ∧ rahmenZ 24 = none ∧ ergebnis ⟨2026, 1, 1⟩ 24 .nein = .nichtGeregelt := by
  decide

/-- Verfall kommt nur bei den Ziffern von Abs 6 in Frage: für alle anderen Ziffern bleibt er aus, auch bei offener Sicherung. -/
theorem bgldbauprodg_verfall_nur_faehige :
    ∀ z : Fin 24, verfallFaehig z.val = false →
      verfall z.val .ja = .nein ∧ verfall z.val .nein = .nein ∧ verfall z.val .offen = .nein := by
  decide

/-- Die Sicherung schließt den Verfall aus; ohne Sicherung ist er (als Befugnis) möglich; bei offener Sicherung bleibt er offen. -/
theorem bgldbauprodg_verfall_nach_sicherung :
    verfall 5 .ja = .nein ∧ verfall 5 .nein = .ja ∧ verfall 5 .offen = .offen := by
  decide

/-- Beispiel Z 2 (Einbauzeichen ÜA, Abs 1 Z 2): kein Verfall, auch wenn nichts sichergestellt ist. -/
theorem beispiel_z2_kein_verfall :
    verfall 2 .nein = .nein := by
  decide

/-- Beispiel Z 5, Tat am 1. 3. 2026: Rahmen 2.500 bis 50.000 Euro. -/
theorem bgld_beispiel_z5_2026 :
    ergebnis ⟨2026, 3, 1⟩ 5 .nein = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- Z 15: Beim Bereithalten der Unterlagen ist das Ergebnis offen, bei der deutschen Sprache gilt der Rahmen; gerichtliche
    Strafbarkeit geht vor; vor dem Geltungsbeginn nichts. -/
theorem bgld_z15_verweis :
    ergebnis ⟨2026, 3, 1⟩ 15 .nein = .offen ∧ ergebnis ⟨2026, 3, 1⟩ 15 .ja = .gerichtlichStrafbar ∧
    ergebnisZ15 ⟨2026, 3, 1⟩ .einsicht .nein = .offen ∧ ergebnisZ15 ⟨2026, 3, 1⟩ .sprache .nein = .rahmen ⟨some 2500, 50000⟩ ∧
    ergebnisZ15 ⟨2026, 3, 1⟩ .sprache .ja = .gerichtlichStrafbar ∧ ergebnisZ15 ⟨2026, 3, 1⟩ .sprache .offen = .offen ∧
    ergebnisZ15 ⟨2024, 9, 25⟩ .sprache .nein = .nichtGeregelt ∧
    ergebnisZ15 ⟨2024, 9, 26⟩ .sprache .nein = .rahmen ⟨some 2500, 50000⟩ ∧
    verweisTrifft15 .einsicht = .offen ∧ verweisTrifft15 .sprache = .ja := by
  decide

/-- § 20 VStG: 1 250 Euro bei Milderung oder Jugendlichen, sonst 2 500, offen ohne Wertung. -/
theorem bgld_untergrenze_milderung :
    untergrenze .ja false = some 1250 ∧ untergrenze .nein true = some 1250 ∧ untergrenze .offen true = some 1250 ∧
    untergrenze .nein false = some 2500 ∧ untergrenze .offen false = none := by
  decide

/-- Grenze zum Geltungsbeginn: am 25. 9. 2024 nichts Geregeltes, am 26. 9. 2024 der Rahmen der Ziffer 4. -/
theorem bgldbauprodg_grenze_geltungsbeginn :
    ergebnis ⟨2024, 9, 25⟩ 4 .nein = .nichtGeregelt ∧
    ergebnis ⟨2024, 9, 26⟩ 4 .nein = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- Die Liste der Ziffern mit Verfallsmöglichkeit ist genau 1, 3 bis 14, 18, 19 und 21 (Abs 6), zwischen 0 und 24. -/
theorem bgld_verfall_liste :
    (List.range 24).filter verfallFaehig = [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 18, 19, 21] := by
  decide

/-- Dauerdelikt nur, soweit der Zustand anhält (Abs 4): bei `ja` Dauerdelikt, bei offener Eingabe offen, bei `nein` keines; außerhalb der Ziffern nie. -/
theorem bgld_dauerdelikt_zustand :
    dauerdelikt 5 .ja = .ja ∧ dauerdelikt 5 .offen = .offen ∧
    dauerdelikt 5 .nein = .nein ∧ dauerdelikt 24 .ja = .nein := by
  decide

/-- Gerichtliche Subsidiarität (§ 22 Abs 1 VStG): bei gerichtlich strafbarer Tat kein Rahmen, bei offener Frage offen. -/
theorem bgld_gerichtlich_vorrang :
    ergebnis ⟨2026, 3, 1⟩ 6 .ja = .gerichtlichStrafbar ∧ ergebnis ⟨2026, 3, 1⟩ 6 .offen = .offen := by
  decide

/-- Die Grenzen der Ziffern (1 bis 23); Dauerdelikt auch bei einer Ziffer ohne Verfall. -/
example : zifferGueltig 0 = false ∧ zifferGueltig 1 = true ∧ zifferGueltig 23 = true ∧ zifferGueltig 24 = false ∧
    dauerdelikt 2 .ja = .ja := by decide

end AustrianLawLean.BgldBauprodG.Strafen

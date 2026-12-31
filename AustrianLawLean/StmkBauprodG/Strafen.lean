import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BauprodukteLaender.Gemeinsam

/-!
# Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013: Strafbestimmungen (§ 23)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000036` (RIS, Landesrecht Steiermark). Modelliert ist § 23 in der Fassung `LST40031078`, in Kraft seit
15. 7. 2023 (Kopf des RIS-Dokuments; sie bringt die Ziffern 30 und 31 und Abs 5). Frühere Fassungen (24. 8. 2013 bis 14. 7. 2023) sind nicht gelesen und nicht modelliert:
`ergebnis` gibt für Taten vor dem 15. 7. 2023 `nichtGeregelt` aus.

Wortlaut (§ 23, Fassung `LST40031078`):
* Abs 1, Eingang: „Eine Verwaltungsübertretung begeht, wer“; es folgen die Ziffern 1 bis 31. Eine eigene Regel zur gerichtlichen
  Subsidiarität enthält dieser Absatz nicht; es gilt § 22 Abs 1 VStG (`NOR40147707`, Wortlaut im Gemeinsamen Modul).
* Abs 3: „Eine Verwaltungsübertretung nach Abs. 1 Z 24 ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu
  14.000 Euro, sonstige Verwaltungsübertretungen nach Abs. 1 mit Geldstrafen bis zu 50.000 Euro, im Fall der
  Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen, zu ahnden.“ Ein Mindestbetrag ist nicht genannt.
* Abs 4: „Die Verwaltungsübertretungen gemäß Abs. 1 gelten als Dauerdelikte.“
* Abs 5: „Geldstrafen nach Abs. 1 Z 1 bis 8, 30 und 31 fließen dem Österreichischen Institut für Bautechnik zu“.
* Abs 6: „Geldstrafen nach Abs. 1 Z 9 bis 29 fließen dem Land Steiermark zu.“
* Abs 7: „Bauprodukte, auf die sich eine Verwaltungsübertretung nach Abs. 1 Z 1 bis 7, 17 bis 20, 22, 23, 25 bis 29 bezieht,
  können für verfallen erklärt werden, wenn die Wirtschaftsakteurin/der Wirtschaftsakteur nicht sicherstellt, dass diese
  Bauprodukte nicht auf dem Markt bereitgestellt werden.“

Annahmen: Der maßgebliche Tag (`tatzeit`) ist der letzte Tag der Tat, weil alle Übertretungen Dauerdelikte sind (Abs 4;
VwGH 96/05/0107, Wortlaut im Gemeinsamen Modul). Eine Tat, die vor dem 15. 7. 2023 beginnt und danach noch andauert, fällt daher
unter die modellierte Fassung; endet sie davor, ist sie `nichtGeregelt`. Die Ziffer ist die Nummer des Abs 1 (1 bis 31). Ob die
Tat den Tatbestand der Ziffer erfüllt, ist eine Tatfrage (Eingabe, nicht geprüft).

## Rechtsprechung

Abfragen im RIS am 30. Dezember 2026: Zu § 23 wurde bei VwGH, VfGH, LVwG und OGH kein Rechtssatz und keine Entscheidung
gefunden, die die Strafbestimmung anwendet.

## Geltungsbeginn

Die modellierte Fassung gilt seit 15. 7. 2023 (Kopf des Dokuments `LST40031078`). Die Übergangsbestimmungen (§ 24 Abs 1 und 2,
§ 24a) betreffen Verfahren, die bei Inkrafttreten anhängig waren, und Zulassungen; sie werden nicht modelliert. Taten vor dem
15. 7. 2023 sind `nichtGeregelt`, nicht nach einer älteren Fassung gerechnet.

## Befunde

* Der Strafrahmen hat zwei Stufen: 14.000 Euro für die Ziffer 24 (Unterrichtung der Benutzer), 50.000 Euro für alle übrigen
  Ziffern (`rahmen_z24_und_rest`). Ohne Mindestbetrag.
* Der Zufluss teilt die Ziffern zwischen zwei Empfängern: 1 bis 8 sowie 30 und 31 an das Institut für Bautechnik, 9 bis 29 an das Land
  (`stmkbauprodg_zufluss_geteilt`). Die Ziffern 30 und 31 kamen mit der Fassung von 2023 hinzu.
* Der Verfall ist eine Befugnis, die bei den Ziffern von Abs 7 in Frage kommt; bei den Ziffern 8 bis 16, 21, 24, 30 und 31
  nie (`stmkbauprodg_verfall_nur_faehige`).
* Alle Übertretungen nach Abs 1 gelten als Dauerdelikte (Abs 4). Ob eine konkrete Übertretung fortdauert, ist eine Tatfrage.

## Nicht modelliert

* Der Inhalt der Ziffern 1 bis 31 (Einbauzeichen, Kennzeichen, Leistungserklärung, Ökodesign): ob die Tat die Ziffer erfüllt,
  ist Eingabe, nicht geprüft.
* Abs 2 (Gleichstellung von Datenplakette, Verpackung und Begleitunterlagen mit der Kennzeichnung für die Ziffern 1 bis 7).
* Verjährung (Abs 4 Satz 2, Beginn ab Herstellung des rechtskonformen Zustands) und § 31 VStG: nur als Text.
* Strafbemessung innerhalb des Rahmens (VStG § 19); Versuch, Teilnahme; die Anlage 3 (Konformitätsbewertung).
-/

-- Modultabelle: § 23 Stmk. Bauprodukte- und Marktüberwachungsgesetz 2013 (Strafrahmen zweistufig, Zufluss, Verfall, Dauerdelikt; Fassung ab 15. 7. 2023) | `rahmen_z24_und_rest`, `stmkbauprodg_zufluss_geteilt`

namespace AustrianLawLean.StmkBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BauprodukteLaender (Strafrahmen Zufluss Ergebnis verfallMoeglichWertung)

/-- Erster Tag der modellierten Fassung von § 23 (`LST40031078`). -/
def inkraft : Datum := ⟨2023, 7, 15⟩

/-- Die Ziffern des Abs 1 sind 1 bis 31. -/
def zifferGueltig (z : Nat) : Bool := decide (1 ≤ z ∧ z ≤ 31)

/-- Abs 3: 14.000 Euro für die Ziffer 24, sonst 50.000 Euro; ohne Mindestbetrag. Für andere Zahlen gibt es keinen Rahmen. -/
def rahmenZ (z : Nat) : Option Strafrahmen :=
  if z = 24 then some ⟨none, 14000⟩
  else if zifferGueltig z then some ⟨none, 50000⟩
  else none

/-- Abs 5 und 6: 1 bis 8, 30 und 31 an das Institut für Bautechnik; 9 bis 29 an das Land. -/
def zufluss (z : Nat) : Option Zufluss :=
  if zifferGueltig z ∧ (z ≤ 8 ∨ z = 30 ∨ z = 31) then some .institut
  else if decide (9 ≤ z ∧ z ≤ 29) then some .land
  else none

/-- Abs 7: Ziffern, bei denen Verfall in Frage kommt: 1 bis 7, 17 bis 20, 22, 23 und 25 bis 29. -/
def verfallFaehig (z : Nat) : Bool :=
  decide ((1 ≤ z ∧ z ≤ 7) ∨ (17 ≤ z ∧ z ≤ 20) ∨ z = 22 ∨ z = 23 ∨ (25 ≤ z ∧ z ≤ 29))

/-- Ergebnis für eine Tat, deren letzter Tag `tatzeit` ist, Ziffer `z`. Vor `inkraft` gibt es kein Modell (`nichtGeregelt`).
    `gerichtlich`: bildet die Tat den Tatbestand einer gerichtlich strafbaren Handlung (§ 22 Abs 1 VStG)? -/
def ergebnis (tatzeit : Datum) (z : Nat) (gerichtlich : AustrianLawLean.Grundlagen.Wertung.Wertung) : Ergebnis :=
  if Datum.lt tatzeit inkraft then .nichtGeregelt
  else match rahmenZ z with
    | none => .nichtGeregelt
    | some r => match gerichtlich with
      | .ja => .gerichtlichStrafbar
      | .nein => .rahmen r
      | .offen => .offen

/-- Verfall nach Abs 7 als Wertung; `sichergestellt` ist die Eingabe, ob die Wirtschaftsakteurin oder der Wirtschaftsakteur
    sicherstellt, dass die Bauprodukte nicht auf den Markt kommen. -/
def verfall (z : Nat) (sichergestellt : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  verfallMoeglichWertung (verfallFaehig z) sichergestellt

/-- Abs 4: alle Übertretungen nach Abs 1 gelten als Dauerdelikte (ohne Bedingung). -/
def dauerdelikt (z : Nat) : Bool := zifferGueltig z

/-! ## Sätze und Beispiele -/

/-- Für die Ziffern 1 bis 31 gilt: 14.000 Euro bei der Ziffer 24, sonst 50.000 Euro (Abs 3). -/
theorem rahmen_z24_und_rest :
    ∀ z : Fin 32, (1 ≤ z.val ∧ z.val ≤ 31) →
      (rahmenZ z.val).map (·.hoechst) = some (if z.val = 24 then 14000 else 50000) := by
  decide

/-- Ohne Mindestbetrag: für keine der Ziffern 1 bis 31 nennt das Gesetz einen Mindestbetrag (Abs 3). -/
theorem kein_mindestbetrag :
    ∀ z : Fin 32, (1 ≤ z.val ∧ z.val ≤ 31) → (rahmenZ z.val).map (·.mindest) = some none := by
  decide

/-- Die Ziffern 1 bis 8, 30 und 31 fließen dem Institut zu, 9 bis 29 dem Land (Abs 5 und 6). -/
theorem stmkbauprodg_zufluss_geteilt :
    (∀ z : Fin 32, (1 ≤ z.val ∧ z.val ≤ 8) → zufluss z.val = some .institut) ∧
    (∀ z : Fin 32, (9 ≤ z.val ∧ z.val ≤ 29) → zufluss z.val = some .land) ∧
    zufluss 30 = some .institut ∧ zufluss 31 = some .institut := by
  decide

/-- Verfall kommt nur bei den Ziffern von Abs 7 in Frage: für alle anderen Zahlen bleibt er aus, auch bei offener Sicherung. -/
theorem stmkbauprodg_verfall_nur_faehige (z : Nat) (h : verfallFaehig z = false) :
    verfall z .ja = .nein ∧ verfall z .nein = .nein ∧ verfall z .offen = .nein := by
  simp [verfall, verfallMoeglichWertung, h]

/-- Beispiel Ziffer 24 (Benutzer nicht unterrichtet), Tat am 1. 3. 2026: Höchststrafe 14.000 Euro, und kein Verfall. -/
theorem beispiel_z24_2026 :
    ergebnis ⟨2026, 3, 1⟩ 24 .nein = .rahmen ⟨none, 14000⟩ ∧ verfall 24 .nein = .nein := by
  decide

/-- Der Verfall ist eine Befugnis: ohne Sicherung eröffnet er sich, mit Sicherung entfällt er, bei offener Sicherung bleibt er offen. -/
theorem stmkbauprodg_verfall_nach_sicherung :
    verfall 5 .ja = .nein ∧ verfall 5 .nein = .ja ∧ verfall 5 .offen = .offen := by
  decide

/-- Grenze zum Geltungsbeginn: am 14. 7. 2023 nichts Geregeltes; am 15. 7. 2023 gilt auch die neu hinzugekommene Ziffer 30. -/
theorem stmkbauprodg_grenze_geltungsbeginn :
    ergebnis ⟨2023, 7, 14⟩ 30 .nein = .nichtGeregelt ∧
    ergebnis ⟨2023, 7, 15⟩ 30 .nein = .rahmen ⟨none, 50000⟩ := by
  decide

/-- Die Ziffern mit Verfallsmöglichkeit sind genau 1 bis 7, 17 bis 20, 22, 23 und 25 bis 29 (Abs 7), zwischen 0 und 32. -/
theorem stmk_verfall_liste :
    (List.range 32).filter verfallFaehig =
      [1, 2, 3, 4, 5, 6, 7, 17, 18, 19, 20, 22, 23, 25, 26, 27, 28, 29] := by
  decide

/-- Dauerdelikt für alle Ziffern 1 bis 31 (Abs 4), für keine andere Zahl. -/
theorem stmk_dauerdelikt_alle (z : Nat) : dauerdelikt z = true ↔ 1 ≤ z ∧ z ≤ 31 := by
  simp [dauerdelikt, zifferGueltig]

/-- Beispiel: die Ziffer 31 ist ein Dauerdelikt, die Zahl 32 nicht. -/
example : dauerdelikt 31 = true ∧ dauerdelikt 32 = false ∧ verfallFaehig 32 = false := by decide

/-- Gerichtliche Subsidiarität (§ 22 Abs 1 VStG): bei gerichtlich strafbarer Tat kein Rahmen, bei offener Frage offen. -/
theorem stmk_gerichtlich_vorrang :
    ergebnis ⟨2026, 3, 1⟩ 3 .ja = .gerichtlichStrafbar ∧ ergebnis ⟨2026, 3, 1⟩ 3 .offen = .offen := by
  decide

end AustrianLawLean.StmkBauprodG.Strafen

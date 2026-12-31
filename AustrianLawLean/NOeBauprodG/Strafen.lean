import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BauprodukteLaender.Gemeinsam

/-!
# NÖ Bauprodukte- und Marktüberwachungsgesetz 2013: Strafbestimmungen (§ 24)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000942` (RIS, Landesrecht Niederösterreich). Modelliert ist § 24 in der Fassung `LNO40068028`, in Kraft
seit 29. 6. 2023 (Kopf des RIS-Dokuments). Frühere Fassungen (12. 4. 2014 bis 28. 6. 2023) sind nicht gelesen und nicht modelliert: `ergebnis` gibt für Taten vor dem 29. 6. 2023
`nichtGeregelt` aus.

Wortlaut (§ 24, Fassung `LNO40068028`):
* Abs 1, Eingang: „Eine Verwaltungsübertretung begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden Handlung bildet, wer“; es folgen die Ziffern 1 bis 29, mit der Ziffer 26a dazwischen.
* Abs 3: „Übertretungen nach Abs. 1 sind mit einer Geldstrafe bis zu € 50.000,–, zugleich für den Fall der Uneinbringlichkeit
  mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen, zu bestrafen.“ Ein Mindestbetrag ist nicht genannt.
* Abs 4: „Geldstrafen nach Abs. 1 Z 1 bis 8 fließen dem Österreichischen Institut für Bautechnik zu“.
* Abs 5: „Geldstrafen nach Abs. 1 Z 9 bis 29 fließen dem Land Niederösterreich zu.“
* Abs 6: „Ein Bauprodukt, auf das sich eine Verwaltungsübertretung nach Abs. 1 Z 1 bis 7, 10, 17 bis 20, 22, 23 oder 25 bis
  29 bezieht, kann für verfallen erklärt werden, wenn der Wirtschaftsakteur bzw. die Wirtschaftsakteurin nicht sicherstellt,
  dass dieses Bauprodukt nicht auf dem Markt bereitgestellt wird.“

Annahmen: Der maßgebliche Tag (`tatzeit`) ist der Tag der Tat, bei einem Dauerdelikt ihr letzter Tag (VwGH 96/05/0107, Wortlaut
im Gemeinsamen Modul). Ob die Übertretung ein Dauerdelikt ist, sagt das Gesetz nicht; der Aufrufer gibt den Tag an. Ob die gerichtliche Subsidiarität greift, ist eine Wertung der Eingabe `gerichtlich`; ob die Tat den
Tatbestand der Ziffer erfüllt, ist ebenfalls Eingabe und nicht geprüft.

Die Ziffer 26a (Wasser für den menschlichen Gebrauch, § 13g) steht nach der Ziffer 26 und vor der Ziffer 27. Das Modell zählt
sie zu den Ziffern 9 bis 29 des Abs 5 (Zufluss an das Land); das ist eine Lesart, der Text nennt sie nicht gesondert. Ob sie zu
den Ziffern ‚25 bis 29‘ des Abs 6 (Verfall) zählt, bleibt offen: ohne Sicherung ist der Verfall `offen`.

## Rechtsprechung

Abfragen im RIS am 30. Dezember 2026: Zu § 24 wurde bei VwGH, VfGH, LVwG und OGH kein Rechtssatz und keine Entscheidung
gefunden, die die Strafbestimmung anwendet. Entscheidungen des LVwG Niederösterreich nennen das Gesetz nur am Rand.

## Geltungsbeginn

Die modellierte Fassung gilt seit 29. 6. 2023 (Kopf des Dokuments `LNO40068028`). Die Übergangsbestimmungen (§ 26 Abs 1 und 5)
betreffen nur Verfahren, die bei Inkrafttreten anhängig waren; sie werden nicht modelliert. Taten vor dem 29. 6. 2023 sind
`nichtGeregelt`, nicht nach einer älteren Fassung gerechnet.

## Befunde

* Im Gesetz gibt es keinen Mindestbetrag: jede Ziffer hat den Rahmen ‚bis zu 50.000 Euro‘ (`noebauprodg_rahmen_alle_ziffern`).
  Hier unterscheidet sich das Gesetz vom Burgenland, wo der Mindestbetrag 2.500 Euro beträgt.
* Der Zufluss teilt die Ziffern: 1 bis 8 an das Institut für Bautechnik, 9 bis 29 an das Land (`noebauprodg_zufluss_geteilt`).
* Der Verfall ist eine Befugnis, die nur bei Ziffern von Abs 6 in Frage kommt; ob die Ziffer 26a dazu zählt, ist offen (`noebauprodg_verfall_nur_faehige`).
* Das Gesetz sagt zur Dauer der Übertretung nichts: ein Dauerdelikt ist nicht geregelt. Das Modell gibt dazu keine Aussage
  (keine Funktion im Modell). Ob eine Übertretung fortdauert, bleibt bei der Verjährung (VStG § 31) offen.

## Nicht modelliert

* Der Inhalt der einzelnen Ziffern (Einbauzeichen, Kennzeichen, Verwechslung, Anordnungen) ist nicht nachgebildet: ob die Tat
  die Ziffer erfüllt, ist Eingabe, nicht geprüft.
* Abs 2 (Gleichstellung von Datenplakette, Verpackung und Begleitunterlagen mit der Kennzeichnung).
* § 26 (Übergangsbestimmungen) und § 25 (EU-Recht): nur als Text.
* Verjährung nach VStG § 31 und Strafbemessung innerhalb des Rahmens (VStG § 19); Versuch, Teilnahme.
-/

-- Modultabelle: § 24 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013 (Strafrahmen ohne Mindestbetrag, gerichtliche Subsidiarität, Zufluss, Verfall; Fassung ab 29. 6. 2023) | `noebauprodg_rahmen_alle_ziffern`, `noebauprodg_zufluss_geteilt`

namespace AustrianLawLean.NOeBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BauprodukteLaender (Strafrahmen Zufluss Ergebnis verfallMoeglichWertung)

/-- Ziffern des Abs 1: die Ziffern 1 bis 29 und die Ziffer 26a (zwischen 26 und 27). -/
inductive Ziffer where
  /-- Die Ziffer mit dieser Nummer (1 bis 29 gelten; andere Zahlen sind keine Tatbestände). -/
  | n (k : Nat)
  /-- Die Ziffer 26a. -/
  | z26a
  deriving DecidableEq, Repr

/-- Erster Tag der modellierten Fassung von § 24 (`LNO40068028`). -/
def inkraft : Datum := ⟨2023, 6, 29⟩

/-- Abs 3: Strafrahmen ‚bis zu 50.000 Euro‘, ohne Mindestbetrag, für jede Ziffer. -/
def rahmenZ : Ziffer → Option Strafrahmen
  | .n k => if 1 ≤ k ∧ k ≤ 29 then some ⟨none, 50000⟩ else none
  | .z26a => some ⟨none, 50000⟩

/-- Abs 4 und 5: 1 bis 8 an das Institut für Bautechnik, 9 bis 29 (und 26a) an das Land. -/
def zufluss : Ziffer → Option Zufluss
  | .n k =>
    if 1 ≤ k ∧ k ≤ 8 then some .institut
    else if 9 ≤ k ∧ k ≤ 29 then some .land
    else none
  | .z26a => some .land

/-- Abs 6: Ziffern, bei denen Verfall in Frage kommt: 1 bis 7, 10, 17 bis 20, 22, 23 und 25 bis 29. Für die Ziffer 26a ist hier `true` eingetragen; `verfall` antwortet für sie dennoch nur `nein` (bei Sicherung) oder `offen`. -/
def verfallFaehig : Ziffer → Bool
  | .n k => decide ((1 ≤ k ∧ k ≤ 7) ∨ k = 10 ∨ (17 ≤ k ∧ k ≤ 20) ∨ k = 22 ∨ k = 23 ∨ (25 ≤ k ∧ k ≤ 29))
  | .z26a => true

/-- Ergebnis für eine Tat, deren maßgeblicher Tag `tatzeit` ist (siehe Kopf), Ziffer `z`. `gerichtlich` ist die Wertung des Abs 1 Eingang (Eingabe). -/
def ergebnis (tatzeit : Datum) (z : Ziffer) (gerichtlich : AustrianLawLean.Grundlagen.Wertung.Wertung) : Ergebnis :=
  if Datum.lt tatzeit inkraft then .nichtGeregelt
  else match rahmenZ z with
    | none => .nichtGeregelt
    | some r => match gerichtlich with
      | .ja => .gerichtlichStrafbar
      | .nein => .rahmen r
      | .offen => .offen

/-- Verfall nach Abs 6 als Wertung; `sichergestellt` ist die Eingabe, ob der Wirtschaftsakteur oder die Wirtschaftsakteurin
    sicherstellt, dass das Bauprodukt nicht auf den Markt kommt. -/
def verfall (z : Ziffer) (sichergestellt : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  match z, verfallMoeglichWertung (verfallFaehig z) sichergestellt with
  | .z26a, .ja => .offen
  | _, w => w

/-! ## Sätze und Beispiele -/

/-- Im Gesetz gibt es keinen Mindestbetrag: für alle Ziffern 1 bis 29 und 26a ist der Rahmen ‚bis zu 50.000 Euro‘ ohne Mindest. -/
theorem noebauprodg_rahmen_alle_ziffern :
    (∀ k : Fin 30, (1 ≤ k.val ∧ k.val ≤ 29) → rahmenZ (.n k.val) = some ⟨none, 50000⟩) ∧
      rahmenZ .z26a = some ⟨none, 50000⟩ := by
  decide

/-- Die Ziffern 1 bis 8 fließen dem Institut zu, 9 bis 29 und 26a dem Land (Abs 4 und 5): jede Ziffer hat genau einen Empfänger. -/
theorem noebauprodg_zufluss_geteilt :
    (∀ k : Fin 30, (1 ≤ k.val ∧ k.val ≤ 8) → zufluss (.n k.val) = some .institut) ∧
    (∀ k : Fin 30, (9 ≤ k.val ∧ k.val ≤ 29) → zufluss (.n k.val) = some .land) ∧
    zufluss .z26a = some .land := by
  decide

/-- Die Ziffer 8 hat keinen Verfall, auch bei offener Sicherung. Bei der Ziffer 26a, die Abs 6 nicht gesondert nennt, ist er ohne
    Sicherung offen und mit Sicherung ausgeschlossen. -/
theorem noebauprodg_verfall_nur_faehige :
    verfall (.n 8) .ja = .nein ∧ verfall (.n 8) .nein = .nein ∧ verfall (.n 8) .offen = .nein ∧
    verfall .z26a .nein = .offen ∧ verfall .z26a .ja = .nein := by
  decide

/-- Der Verfall ist eine Befugnis: nur ohne Sicherung eröffnet er sich; ist die Sicherung gegeben, schließt sie ihn aus. -/
theorem noebauprodg_verfall_nach_sicherung :
    verfall (.n 1) .ja = .nein ∧ verfall (.n 1) .nein = .ja ∧ verfall (.n 1) .offen = .offen := by
  decide

/-- Gerichtliche Subsidiarität: eine Tat, die den Tatbestand einer gerichtlich strafbaren Handlung erfüllt, ist keine
    Verwaltungsübertretung nach diesem Gesetz (Abs 1 Eingang). -/
theorem gerichtlich_vorrang :
    ergebnis ⟨2026, 3, 1⟩ (.n 1) .ja = .gerichtlichStrafbar ∧ ergebnis ⟨2026, 3, 1⟩ (.n 1) .offen = .offen := by
  decide

/-- Beispiel Ziffer 1 (ohne CE-Kennzeichnung), Tat am 1. 3. 2026, nicht gerichtlich: Rahmen bis 50.000 Euro, ohne Mindest. -/
theorem beispiel_z1_2026 :
    ergebnis ⟨2026, 3, 1⟩ (.n 1) .nein = .rahmen ⟨none, 50000⟩ := by
  decide

/-- Grenze zum Geltungsbeginn: am 28. 6. 2023 nichts Geregeltes, am 29. 6. 2023 der Rahmen. -/
theorem noebauprodg_grenze_geltungsbeginn :
    ergebnis ⟨2023, 6, 28⟩ (.n 1) .nein = .nichtGeregelt ∧
    ergebnis ⟨2023, 6, 29⟩ (.n 1) .nein = .rahmen ⟨none, 50000⟩ := by
  decide

/-- Eine Ziffer außerhalb von 1 bis 29 hat keinen Rahmen: das Ergebnis ist „nicht geregelt“, nie eine Strafe. -/
theorem noebauprodg_keine_ziffer_nicht_geregelt :
    rahmenZ (.n 0) = none ∧ ergebnis ⟨2026, 1, 1⟩ (.n 30) .nein = .nichtGeregelt := by
  decide

/-- Die Ziffern mit Verfallsmöglichkeit sind genau 1 bis 7, 10, 17 bis 20, 22, 23 und 25 bis 29 (Abs 6); die Ziffern 8, 9, 11 bis 16, 21 und 24 nicht. -/
theorem noe_verfall_liste :
    (List.range 30).filter (fun k => verfallFaehig (.n k)) =
      [1, 2, 3, 4, 5, 6, 7, 10, 17, 18, 19, 20, 22, 23, 25, 26, 27, 28, 29] := by
  decide

/-- Gerichtliche Subsidiarität erst nach Geltungsbeginn und Ziffer: vor dem 29. 6. 2023 und ohne Ziffer bleibt es `nichtGeregelt`. -/
theorem noe_gerichtlich_nach_pruefung :
    ergebnis ⟨2015, 1, 1⟩ (.n 1) .ja = .nichtGeregelt ∧
    ergebnis ⟨2026, 1, 1⟩ (.n 99) .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.NOeBauprodG.Strafen

import AustrianLawLean.VbgSpielG.Geldspielapparat
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg: Übertretungen und Geldstrafe beim Spielapparategesetz (§ 9 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000256 (Spielapparategesetz), Fassung in Kraft am 31. Dezember 2026.
Dokumentnummer: § 9 `LVB40003524` (seit 1. Jänner 2014); die Vorfassungen (1981 bis 2013) sind nur für Strafrahmen und Vorbehalt verglichen (siehe Geltungsbeginn).

Zitate (wörtlich, gekürzt mit …):
* **§ 9 Abs 1** (LVB40003524): „Eine Übertretung begeht, wer a) einen Spielapparat entgegen diesem Gesetz oder einer auf Grund dieses Gesetzes erlassenen Anordnung aufstellt oder betreibt, b) einer Verpflichtung gemäß §§ 2 Abs. 13, 5 oder 6 Abs. 1 und 2 nicht nachkommt oder eine Überprüfung gemäß § 6 Abs. 2 behindert oder c) einer Person einen Geldspielapparat zur Aufstellung oder zum Betrieb in Vorarlberg überlässt, auch wenn der Ort der Übergabe außerhalb Vorarlbergs gelegen ist.“
* **§ 9 Abs 2** (LVB40003524): „Übertretungen gemäß Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 3.000 Euro zu bestrafen.“
* **§ 9 Abs 3** (LVB40003524): „Spielapparate, die entgegen diesem Gesetz oder einer auf Grund dieses Gesetzes erlassenen Anordnung aufgestellt oder betrieben werden, können unabhängig von einer Bestrafung gemäß Abs. 2 einschließlich des darin enthaltenen Geldes für verfallen erklärt werden.“
* **§ 9 Abs 4** (LVB40003524): „Der Versuch ist strafbar.“

## Geltungsbeginn

Beantwortet wird die Fassung vom 31. Dezember 2026, die seit 1. Jänner 2014 gilt (`LVB40003524`). Die Höchststrafe von 3.000 Euro
gilt seit 1. Jänner 2002; bis 2013 hatte § 9 Abs 2 den Vorbehalt ‚sofern keine gerichtlich strafbare Handlung vorliegt‘ (1981 bis 2013), der Betrag war bis 2001
50.000 Schilling (verglichen: Fassungen 1986, 1994, 2002, 2007). `strafeZulaessig` nimmt deshalb den Tag der Tat und ist vor dem
1. Jänner 2014 `offen`. Der Verweis in lit b wechselt: ‚§§ 5 oder 6 Abs. 1 und 2‘ (1981), ‚§§ 2 Abs. 11, 5 oder 6 Abs. 1 und 2‘ (1994 bis 2007), ‚§§ 2 Abs. 13, 5 oder 6 Abs. 1 und 2‘ (seit 2007; Wortlaut der jeweiligen Fassung). Lit c steht seit 1981 im Gesetz; lit a ist als Wertung eingegeben und nicht mit den Vorfassungen verglichen.

## Lesarten

* **lit a und lit b** verweisen auf die Pflichten anderer Paragraphen. Ob die Tat „entgegen diesem Gesetz“ ist (lit a) und ob eine
  Pflicht nicht erfüllt wurde (lit b), ist eine Eingabe (`Wertung`); das Modul entscheidet es nicht.
* **lit c** nennt „Geldspielapparat“ im Sinn des § 1 Abs 3: das Gerät wird über `Geldspielapparat.geldspielapparat` geprüft. Der Ort
  der Übergabe ist nach dem Wortlaut („auch wenn“) unerheblich und deshalb kein Feld.
* **Versuch** (Abs 4): Der Versuch wird wie die Vollendung behandelt. Für lit c ist er ein eigenes Feld (`versuchtUeberlassen`); bei lit a
  und lit b fragen die Wertungen, ob die Tat begangen oder versucht wurde.
* **Geltungsbereich und Ausnahmen**: Für lit c prüft das Modell § 1 Abs 5. Bei lit a und lit b setzt die Wertung voraus, dass der
  Apparat unter das Gesetz (§ 1 Abs 5) und unter die verletzte Pflicht fällt; Apparate nach § 3 brauchen keine Bewilligung.
* **Verfall** (Abs 3) steht im Ermessen („können“), es ist kein Ergebnis dieses Moduls und unabhängig von der Strafe.

## Rechtsprechung

Abgefragt am 31. Dezember 2026.
* VwGH 2005/05/0376 (16. Mai 2006), Rechtssatz (Zusammenfassung): Beim Ausspruch des Verfalls nach § 9 Abs 3 ist der Behörde Ermessen
  eingeräumt, das im Sinn des Gesetzes zu üben ist. Das bestätigt, dass Verfall kein Ergebnis dieses Moduls ist.
* VwGH 2009/02/0337 und 2009/02/0350 (beide Entscheidungstexte, 24. Februar 2012; letztere ECLI:AT:VWGH:2012:2009020350.X00):
  Parteistellung des Beschuldigten bei der Beschlagnahme von Geräten; nicht gerechnet (Verfahrensrecht).

## Befunde

* Die Übertretung nach lit c hängt am Gerät als Geldspielapparat, am Zweck der Aufstellung in Vorarlberg, nicht am Ort der Übergabe
  (`ueberlassung_uebertretung`, `ueberlassenStrafbar`). Ein Gerät, das nach § 1 Abs 5 nicht erfasst ist, ist auch nach lit c nicht strafbar.
* Der Versuch ist strafbar (`vbg_straf_versuch_strafbar`): Eine nur versuchte Überlassung steht der Überlassung gleich (Lesart: Abs 4 erfasst den Versuch der Tat nach lit c).
* Die Geldstrafe ist nach oben mit 3 000 Euro begrenzt (`strafe_obergrenze`); § 9 nennt keine Untergrenze, allgemeine Regeln des VStG sind
  nicht gerechnet.
  Für Taten vor 2014 ist die Strafe `offen` (`strafe_vor_2014`).

## Nicht modelliert

* VStG (Bundesgesetz über Verwaltungsübertretungen): Strafbemessung (§ 19), Ersatzfreiheitsstrafe, Verjährung (§ 31) und Verfolgung (§ 22)
  gelten für Landesverwaltungsstrafen mit; sie sind hier nicht gerechnet. Das ist eine offene Frage für das VStG-Modul.
* Verfall (Abs 3): Ermessen, keine Rechtsfolge am Ergebnis.
* § 7 (Entfernung und Übergang des Eigentums) und die Pflichten nach §§ 5 und 6: `VbgSpielG/Betrieb.lean`.
-/
-- Modultabelle: § 9 Abs 1 bis 4 Vlbg SpielapparateG | `ueberlassung_uebertretung`, `strafe_obergrenze`, `vbg_straf_versuch_strafbar`

namespace AustrianLawLean.VbgSpielG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgSpielG.Geldspielapparat (Geraet geldspielapparat geltung)

/-- Tatsachen und Wertungen für die Übertretungen des § 9 Abs 1. -/
structure Tatumstand where
  /-- Ein Spielapparat wird entgegen dem Gesetz oder einer Anordnung aufgestellt oder betrieben (§ 9 Abs 1 lit a), oder dies wird versucht (Abs 4). Wertung. -/
  verstoss : Wertung
  /-- Eine Verpflichtung nach §§ 2 Abs 13, 5 oder 6 Abs 1 und 2 wird nicht erfüllt oder eine Überprüfung nach § 6 Abs 2 behindert
  (§ 9 Abs 1 lit b), oder dies wird versucht (Abs 4). Wertung. -/
  pflichtVerletzt : Wertung
  /-- Das Gerät, das überlassen wird (§ 9 Abs 1 lit c). -/
  geraet : Geraet
  /-- Einer Person wird das Gerät überlassen (§ 9 Abs 1 lit c). Tatsache. -/
  ueberlassen : Bool
  /-- Das Gerät ist zur Aufstellung oder zum Betrieb in Vorarlberg bestimmt (§ 9 Abs 1 lit c). Tatsache. -/
  zurAufstellungInVorarlberg : Bool
  /-- Die Überlassung nach lit c wurde versucht, aber nicht vollendet (§ 9 Abs 4). Tatsache. -/
  versuchtUeberlassen : Bool

/-- Die Überlassung nach lit c: ein Geldspielapparat im Geltungsbereich des § 1 Abs 5, überlassen (oder versucht, Abs 4) zur
Aufstellung oder zum Betrieb in Vorarlberg. Der Ort der Übergabe ist unerheblich (Wortlaut „auch wenn“) und deshalb kein Feld. -/
def ueberlassenStrafbar (t : Tatumstand) : Wertung :=
  und (oder (ofBool t.ueberlassen) (ofBool t.versuchtUeberlassen))
    (und (ofBool t.zurAufstellungInVorarlberg) (und (geldspielapparat t.geraet) (geltung t.geraet)))

/-- Eine Übertretung nach § 9 Abs 1 (lit a, b oder c). Ein feststehender Ausschluss ist `nein`; eine Wertung nur `offen`. -/
def uebertretung (t : Tatumstand) : Wertung :=
  oder t.verstoss (oder t.pflichtVerletzt (ueberlassenStrafbar t))

/-- Höchstbetrag der Geldstrafe in Cent (§ 9 Abs 2: bis zu 3.000 Euro). -/
def hoechststrafeCent : Nat := 300000

/-- Die Fassung seit 1. Jänner 2014 (ohne den Vorbehalt ‚sofern keine gerichtlich strafbare Handlung vorliegt‘, den die Fassungen
1981 bis 2013 hatten; davor 50.000 Schilling bis 2001). -/
def fassungAb2014 : Datum := ⟨2014, 1, 1⟩

/-- Ein Strafbetrag in Cent ist zulässig, wenn er den Höchstbetrag nicht übersteigt (§ 9 Abs 2, „bis zu“). Der Betrag ist seit 2002
derselbe; für eine Tat vor dem 1. Jänner 2014 ist es `offen`, weil dort der Vorbehalt der gerichtlich strafbaren Handlung galt
(Tatbestand nicht gerechnet). Ein Betrag von 0 ist keine Geldstrafe (`offen`). -/
def strafeZulaessig (stichtag : Datum) (cent : Nat) : Wertung :=
  if Datum.le fassungAb2014 stichtag && cent != 0 then ofBool (decide (cent ≤ hoechststrafeCent)) else offen

/-! ## Beispiel

Ein Gerät, das als Geldspielapparat gilt, wird einer Person zur Aufstellung in Vorarlberg überlassen. -/

/-- Beispiel: ein Geldspielapparat (Spielautomat, Geldgewinn, Bauart nicht zu erwarten); die Tatsachen sind Annahmen. -/
def beispielGeldGeraet : Geraet :=
  { zumSpielBestimmt := true, gegenEntgelt := true, vermoegenswert := true, bauartGeld := nein,
    verordnung := .keine, kegelOderBillard := false, warenausspielung := false, bundesVorbehalt := false,
    bundesrechtSchliesstAus := offen, hinweisGewinnAusgeschlossen := false }

/-- Beispiel: die Überlassung eines Geldspielapparats zur Aufstellung in Vorarlberg. -/
def beispielTat : Tatumstand :=
  { verstoss := nein, pflichtVerletzt := nein, geraet := beispielGeldGeraet, ueberlassen := true,
    zurAufstellungInVorarlberg := true, versuchtUeberlassen := false }

/-! ## Sätze -/

/-- Die Überlassung eines Geldspielapparats zur Aufstellung in Vorarlberg ist eine Übertretung (§ 9 Abs 1 lit c). -/
theorem ueberlassung_uebertretung : uebertretung beispielTat = ja := by decide

/-- Der Versuch ist strafbar (§ 9 Abs 4): eine nur versuchte Überlassung eines Geldspielapparats zur Aufstellung in Vorarlberg
ist eine Übertretung. -/
theorem vbg_straf_versuch_strafbar :
    uebertretung { beispielTat with ueberlassen := false, versuchtUeberlassen := true } = ja := by decide

/-- Ohne Versuch und ohne Überlassung ist es keine Übertretung nach lit c. -/
theorem ohne_versuch_keine_tat :
    uebertretung { beispielTat with ueberlassen := false, versuchtUeberlassen := false } = nein := by decide

/-- Ein Geldspielapparat, der nach § 1 Abs 5 nicht erfasst ist (Warenausspielung), ist auch nach lit c nicht strafbar. -/
theorem warenausspielung_nicht_strafbar :
    uebertretung { beispielTat with geraet := { beispielGeldGeraet with warenausspielung := true } } = nein := by
  decide

/-- Ohne den Zweck der Aufstellung in Vorarlberg ist die Überlassung nicht nach lit c strafbar. Beispiel. -/
example : ueberlassenStrafbar { beispielTat with zurAufstellungInVorarlberg := false } = nein := by decide

/-- Die Geldstrafe ist nach oben bei 3.000 Euro begrenzt, 3.000,01 Euro ist nicht zulässig (§ 9 Abs 2), für eine Tat ab 2014. -/
theorem strafe_obergrenze :
    strafeZulaessig ⟨2026, 3, 1⟩ 300000 = ja ∧ strafeZulaessig ⟨2026, 3, 1⟩ 300001 = nein := by decide

/-- Für eine Tat vor dem 1. Jänner 2014 ist die Strafe `offen` (Vorbehalt ‚gerichtlich strafbare Handlung‘ bis 2013). -/
theorem strafe_vor_2014 : strafeZulaessig ⟨2013, 12, 31⟩ 300000 = offen := by decide

/-- Eine verletzte Pflicht (lit b) ist eine Übertretung; erster Tag der Fassung; ein Betrag von 0 ist keine Strafe. Beispiel. -/
example : uebertretung { beispielTat with ueberlassen := false, pflichtVerletzt := ja } = ja ∧
    strafeZulaessig ⟨2014, 1, 1⟩ 1 = ja ∧ strafeZulaessig ⟨2026, 3, 1⟩ 0 = offen := by decide

/-- Eine offene Wertung bleibt eine offene Übertretung, sie wird nicht zu „straflos“. Beispiel. -/
example : uebertretung { beispielTat with ueberlassen := false, verstoss := offen } = offen := by decide

end AustrianLawLean.VbgSpielG.Strafen

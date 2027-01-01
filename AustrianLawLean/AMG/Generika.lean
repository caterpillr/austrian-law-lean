import AustrianLawLean.AMG.Begriff
import AustrianLawLean.AMG.Antrag

/-!
# Generika und Schutzfristen (§§ 10 bis 10b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 10 (`NOR40256800`), § 10a (`NOR40256801`), § 10b (`NOR40256802`).

* **Bezug auf fremde Daten:** Wer ein Generikum zulassen will, muss keine eigenen Studien vorlegen, wenn die erste Zulassung des Originals mindestens acht Jahre zurückliegt oder dessen Inhaber schriftlich und unwiderruflich zustimmt (§ 10 Abs 1).
* **Wann verkaufen:** „Ein Generikum, das gemäß Abs. 1 zugelassen wurde, darf erst nach Ablauf von zehn Jahren nach Erteilung der erstmaligen Zulassung für das Referenzarzneimittel in Verkehr gebracht werden.“ (Abs 2). Bei einem neuen Anwendungsgebiet mit bedeutendem Nutzen sind es elf Jahre (Abs 3).
* **Neue Studien:** Zu einem neuen Anwendungsgebiet eines gut etablierten Wirkstoffs gibt es ein Jahr Datenschutz (Abs 5).
* **Keine Patentverletzung:** Studien für die Zulassung sind kein Eingriff in ein Patent (Abs 10 mit § 22 Abs 1 Patentgesetz).
* **Seit wann:** § 10 Abs 1 und 3 bis 12 in dieser Fassung seit 1. Jänner 2024. Abs 2 und der Grundsatz der Schutzfristen sind älter; nach Abs 12 gelten sie für Referenzarzneimittel, deren Antrag nach dem 30. Oktober 2005 gestellt wurde. Für ältere gilt das frühere Recht (§ 94c Abs 13a), das hier nicht gerechnet wird.

Ergänzend gelesen, § 22 Abs 1 Satz 2 Patentgesetz 1970 (geltende Fassung am 1. Jänner 2027): ‚Die Wirkung des Patentes erstreckt sich nicht auf Studien und Versuche sowie die sich daraus ergebenden praktischen Anforderungen, soweit sie für die Erlangung einer arzneimittelrechtlichen Genehmigung, Zulassung oder Registrierung für das Inverkehrbringen erforderlich sind.‘

## Rechtsprechung

* **VwGH Ra 2015/10/0081, 9. 11. 2016** (ECLI:AT:VWGH:2016:RA2015100081.L01): Bei der bezugnehmenden Zulassung muss der Antragsteller nach § 10 Abs 1 AMG keine eigenen Versuchsergebnisse vorlegen und kann sich auf die Unterlagen des Referenzarzneimittels berufen (frühere Fassung; nur der Rechtssatz gelesen).
* **VwGH 2008/10/0291, 28. 6. 2010** (ECLI:AT:VWGH:2010:2008100291.X01): Der Rechtssatz verweist zu den Schutzfristen auf die Regierungsvorlage zu BGBl. I Nr. 153/2005; zur Rechtslage der Novelle wurde nichts übernommen.

## Annahmen

* **Welcher Tag zählt (Abs 1 Z 1):** „mindestens acht Jahre zurückliegt“ wird am Tag des Antrags auf das Generikum gemessen (Lesart).
* **Ende der Fristen (Abs 2, 3, 5):** Der Jahrestag ist noch Teil der Frist, verkauft werden darf ab dem Tag danach. Ein freier Tag verschiebt nichts, weil es keine Frist für eine Handlung ist (Lesart).
* **Beginn des Jahres (Abs 5):** Das Gesetz nennt keinen Beginn; das Modell nimmt den Tag, den der Aufrufer dafür angibt, etwa die Genehmigung der Änderung (Lesart).

## Nicht modelliert

* @nicht-modelliert p10/abs4/satz1-4: Verfahren zur Bestätigung, wenn das Original nur im übrigen EWR zugelassen ist; ob es ein Referenzarzneimittel ist, rechnet `AMG.Begriff.referenzarzneimittel`.
* @nicht-modelliert p10/abs5/satz2: Das Gesetz sagt nur, dass die Frist nicht kumulierbar ist, nicht womit; ohne eine zweite Frist gibt es hier nichts zu rechnen.
* @nicht-modelliert p10/abs6/satz2: Art und Anzahl der zusätzlichen Daten richten sich nach Unionsrecht.
* @nicht-modelliert p10/abs8: Bestimmt nur, welcher Tag in Abs 1 bis 7 zählt; die Eingabe zur ersten Zulassung ist der Tag der ersten Genehmigung, auch für spätere Stärken und Erweiterungen.
* @nicht-modelliert p10/abs11/satz1: Entscheidung der Behörde auf Antrag über die Punkte der Z 1 und 2; ihre Ergebnisse sind Eingaben der Fristen.
* @nicht-modelliert p10/abs11/z1-2: die beiden Punkte dieser Entscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 10b AMG: Bezugnahme, Schutzfristen von 8, 10 und 11 Jahren, Datenschutzjahr, Studien | `amg_generikum_erst_nach_zehn_jahren`, `amg_elf_jahre_nur_mit_nutzen`, `amg_zustimmung_oeffnet_nicht`

namespace AustrianLawLean.AMG.Generika

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- § 10 Abs 12: Die Schutzfristen dieses Paragraphen gelten, wenn der Antrag für das Referenzarzneimittel nach dem Ablauf des 30. Oktober 2005 gestellt wurde; sonst gilt altes Recht.
    * @key p10/abs12 -/
def neuesRecht (antragReferenz : Datum) : Bool := Datum.lt ⟨2005, 10, 30⟩ antragReferenz

/-! ## Abs 1: Bezugnahme auf die Unterlagen -/

/-- § 10 Abs 1: Darf der Antragsteller die nichtklinischen und klinischen Ergebnisse weglassen? `antragstag`: Tag des Antrags für das Generikum.
    * @key p10/abs1/satz1
    * @key p10/abs1/z1
    * @key p10/abs1/z2 -/
def bezugnahmeMoeglich (antragReferenz erstzulassung antragstag : Datum) (generikum : Wertung) (zustimmung : Bool) : Wertung :=
  if !neuesRecht antragReferenz then .offen
  else und generikum (ofBool (Datum.le (erstzulassung.plusJahre 8) antragstag || zustimmung))

/-! ## Abs 2 und 3: Wann darf das Generikum verkauft werden? -/

/-- § 10 Abs 3: Die Frist ist elf Jahre, wenn innerhalb der ersten acht Jahre ein neues Anwendungsgebiet zugelassen wurde, das vor der Zulassung als bedeutender klinischer Nutzen bewertet wurde. -/
structure NeuesAnwendungsgebiet where
  /-- Tag der Zulassung des neuen Anwendungsgebiets. -/
  zugelassenAm : Datum
  /-- Bei der wissenschaftlichen Bewertung als von bedeutendem klinischem Nutzen angesehen. -/
  bedeutenderNutzen : Wertung

/-- § 10 Abs 3: Gilt die Verlängerung auf elf Jahre? Ohne neues Gebiet ist der Tag vor die erste Zulassung zu setzen.
    * @key p10/abs3 -/
def verlaengertAufElf (erstzulassung : Datum) (n : NeuesAnwendungsgebiet) : Wertung :=
  und (ofBool (Datum.le erstzulassung n.zugelassenAm && Datum.le n.zugelassenAm (erstzulassung.plusJahre 8))) n.bedeutenderNutzen

/-- § 10 Abs 2 und 3: Ist die Schutzfrist am Tag `heute` abgelaufen, sodass das bezugnehmend zugelassene Generikum in Verkehr gebracht werden darf? `ja` heißt nur, dass diese Frist nicht mehr entgegensteht; die Zulassung selbst prüft `AMG.Zulassungspflicht.abgabe`, das umgekehrt die Schutzfrist nicht prüft. Die Zustimmung nach Abs 1 Z 2 ändert daran nichts.
    * @key p10/abs2 -/
def schutzfristAbgelaufen (antragReferenz erstzulassung heute : Datum) (n : NeuesAnwendungsgebiet) : Wertung :=
  if !neuesRecht antragReferenz then .offen
  else if Datum.lt (erstzulassung.plusJahre 11) heute then .ja
  else if !Datum.lt (erstzulassung.plusJahre 10) heute then .nein
  else (verlaengertAufElf erstzulassung n).nicht

/-- Ein Fall ohne neues Anwendungsgebiet: Zulassung vor der ersten Zulassung ist unmöglich, zählt also nicht. -/
def ohneNeuesGebiet : NeuesAnwendungsgebiet := ⟨⟨1900, 1, 1⟩, .nein⟩

/-- **Erst nach zehn Jahren:** Am zehnten Jahrestag noch nicht, am Tag danach schon. -/
theorem amg_generikum_erst_nach_zehn_jahren :
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2017, 3, 15⟩ ⟨2027, 3, 15⟩ ohneNeuesGebiet = .nein ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2017, 3, 15⟩ ⟨2027, 3, 16⟩ ohneNeuesGebiet = .ja := by
  decide

/-- **Elf Jahre nur mit Nutzen:** Mit einem als bedeutend bewerteten neuen Gebiet in den ersten acht Jahren erst nach elf Jahren; ein späteres oder unbedeutendes Gebiet verlängert nicht. -/
theorem amg_elf_jahre_nur_mit_nutzen :
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2027, 3, 15⟩ ⟨⟨2024, 3, 15⟩, .ja⟩ = .nein ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2027, 3, 16⟩ ⟨⟨2024, 3, 15⟩, .ja⟩ = .ja ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ ⟨⟨2024, 3, 16⟩, .ja⟩ = .ja ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ ⟨⟨2024, 3, 15⟩, .nein⟩ = .ja ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ ⟨⟨2024, 3, 15⟩, .offen⟩ = .offen ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ ⟨⟨2015, 3, 15⟩, .ja⟩ = .ja ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ ⟨⟨2016, 3, 15⟩, .ja⟩ = .nein := by
  decide

/-- **Zustimmung öffnet nicht:** Mit Zustimmung darf man sich früh auf die Unterlagen berufen, verkaufen aber erst nach der Schutzfrist. -/
theorem amg_zustimmung_oeffnet_nicht :
    bezugnahmeMoeglich ⟨2010, 1, 1⟩ ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ .ja true = .ja ∧
    schutzfristAbgelaufen ⟨2010, 1, 1⟩ ⟨2024, 1, 1⟩ ⟨2025, 1, 1⟩ ohneNeuesGebiet = .nein := by
  decide

/-- Bezugnahme und Stichtag: Acht Jahre am Antragstag, kein Generikum, altes Recht. -/
theorem amg_bezugnahme_beispiele :
    bezugnahmeMoeglich ⟨2010, 1, 1⟩ ⟨2018, 3, 15⟩ ⟨2026, 3, 15⟩ .ja false = .ja ∧
    bezugnahmeMoeglich ⟨2010, 1, 1⟩ ⟨2018, 3, 15⟩ ⟨2026, 3, 14⟩ .ja false = .nein ∧
    bezugnahmeMoeglich ⟨2010, 1, 1⟩ ⟨2018, 3, 15⟩ ⟨2026, 3, 15⟩ .nein true = .nein ∧
    bezugnahmeMoeglich ⟨2010, 1, 1⟩ ⟨2018, 3, 15⟩ ⟨2026, 3, 15⟩ .offen false = .offen ∧
    bezugnahmeMoeglich ⟨2005, 10, 30⟩ ⟨2018, 3, 15⟩ ⟨2026, 3, 15⟩ .ja true = .offen ∧
    bezugnahmeMoeglich ⟨2005, 10, 31⟩ ⟨2018, 3, 15⟩ ⟨2026, 3, 15⟩ .ja true = .ja ∧
    schutzfristAbgelaufen ⟨2005, 10, 30⟩ ⟨2016, 3, 15⟩ ⟨2030, 3, 16⟩ ohneNeuesGebiet = .offen ∧
    schutzfristAbgelaufen ⟨2005, 10, 31⟩ ⟨2016, 3, 15⟩ ⟨2030, 3, 16⟩ ohneNeuesGebiet = .ja := by
  decide

/-! ## Abs 5 bis 10, §§ 10a und 10b -/

/-- § 10 Abs 5 Satz 1: Darf bei einem Antrag nach § 10 oder einer Änderung am Tag `heute` nicht auf die neuen Studien Bezug genommen werden? `bedeutend`: die Studien zu dem neuen Anwendungsgebiet eines gut etablierten Wirkstoffs wurden als bedeutend angesehen.
    * @key p10/abs5/satz1 -/
def bezugAufNeueStudienGesperrt (bedeutend : Wertung) (beginn heute : Datum) : Wertung :=
  und bedeutend (ofBool (Datum.le beginn heute && Datum.le heute (beginn.plusJahre 1)))

/-- § 10 Abs 6 Satz 1: Ähnliches biologisches Mittel, das die Definition des Generikums nicht erfüllt: zusätzliche Daten zu den Unterschieden.
    * @key p10/abs6/satz1 -/
def zusatzdatenBiosimilar (aehnlichBiologisch : Bool) (generikum : Wertung) : Wertung := und (ofBool aehnlichBiologisch) generikum.nicht

/-- § 10 Abs 7: Müssen die Ergebnisse der Versuche vorgelegt werden? `aenderung`: Wirkstoff, Anwendungsgebiet, Stärke, Darreichungsform oder Verabreichungsweg sind gegenüber dem Referenzarzneimittel geändert. `nein` heißt: nicht nach Abs 7.
    * @key p10/abs7 -/
def studienNachAbs7 (generikum bioaequivalenzDurchStudienMoeglich : Wertung) (aenderung : Bool) : Wertung :=
  oder generikum.nicht (oder bioaequivalenzDurchStudienMoeglich.nicht (ofBool aenderung))

/-- § 10 Abs 9: Dürfen die Bioverfügbarkeitsstudien erlassen werden? ‚kann‘: Fehlt der Nachweis, nein; sonst Ermessen.
    * @key p10/abs9 -/
def studienErlassbar (kriterienNachgewiesen : Bool) : Wertung := if kriterienNachgewiesen then .offen else .nein

/-- § 10 Abs 10 mit § 22 Abs 1 Patentgesetz: Steht das Patent den Studien entgegen? Sind sie für die Zulassung erforderlich, nein; sonst sagt dieser Absatz nichts.
    * @key p10/abs10 -/
def patentSperrtStudien (fuerZulassungErforderlich : Bool) : Wertung := if fuerZulassungErforderlich then .nein else .offen

/-- § 10a: Bibliographischer Nachweis statt eigener Versuche: seit mindestens zehn Jahren in der Union allgemein medizinisch verwendet und die für die Zulassung anerkannte Wirksamkeit und Unbedenklichkeit gegeben.
    * @key p10a/t1/satz1
    * @key p10a/z1
    * @key p10a/z2 -/
def bibliographisch (jahreAllgemeinMedizinisch : Nat) (wirksamUndUnbedenklich : Wertung) : Wertung :=
  und (ofBool (decide (10 ≤ jahreAllgemeinMedizinisch))) wirksamUndUnbedenklich

/-- § 10b: Neue Kombination aus bekannten Bestandteilen: Versuchsergebnisse nur zur Kombination, nicht zu den einzelnen Bestandteilen.
    * @key p10b -/
def versucheNoetig (neueKombinationBekannterBestandteile : Bool) (zurKombination : Bool) : Wertung :=
  if !neueKombinationBekannterBestandteile then .offen else ofBool zurKombination

/-- Jeder Ausgang. -/
theorem amg_generika_weitere_beispiele :
    bezugAufNeueStudienGesperrt .ja ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧ bezugAufNeueStudienGesperrt .ja ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    bezugAufNeueStudienGesperrt .ja ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = .nein ∧ bezugAufNeueStudienGesperrt .ja ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = .ja ∧
    bezugAufNeueStudienGesperrt .nein ⟨2026, 3, 15⟩ ⟨2026, 4, 1⟩ = .nein ∧ bezugAufNeueStudienGesperrt .offen ⟨2026, 3, 15⟩ ⟨2026, 4, 1⟩ = .offen ∧
    zusatzdatenBiosimilar true .nein = .ja ∧ zusatzdatenBiosimilar true .ja = .nein ∧ zusatzdatenBiosimilar false .nein = .nein ∧
    studienNachAbs7 .ja .ja false = .nein ∧ studienNachAbs7 .nein .ja false = .ja ∧ studienNachAbs7 .ja .nein false = .ja ∧ studienNachAbs7 .ja .ja true = .ja ∧
    studienErlassbar false = .nein ∧ studienErlassbar true = .offen ∧ patentSperrtStudien true = .nein ∧ patentSperrtStudien false = .offen ∧
    bibliographisch 10 .ja = .ja ∧ bibliographisch 9 .ja = .nein ∧ bibliographisch 20 .nein = .nein ∧ bibliographisch 20 .offen = .offen ∧
    versucheNoetig true true = .ja ∧ versucheNoetig true false = .nein ∧ versucheNoetig false true = .offen := by
  decide

example : ohneNeuesGebiet = ⟨⟨1900, 1, 1⟩, .nein⟩ := rfl

end AustrianLawLean.AMG.Generika

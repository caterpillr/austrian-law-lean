import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Entfall und Kürzung der Bezüge (§§ 13, 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 13 (`LOO12005929`, seit 1. 3. 1994), § 15 (`LOO40022558`, seit 1. 8. 2021), § 80 (`LOO40010088`,
seit 1. 10. 2009), Abruf vom 28. Dezember 2026.
Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 13 Abs 4**: „wenn er dem Dienst länger als drei Arbeitstage fernbleibt oder der Vorgesetzte oder der Leiter der Dienststelle es
  verlangt.“
* **§ 13 Abs 5**: „so verliert er für die Dauer der Säumnis den Anspruch auf seine Bezüge, außer er macht glaubhaft, daß der Erfüllung
  dieser Verpflichtungen unabwendbare Hindernisse entgegengestanden sind.“
* **§ 15 Abs 3**: „gebührt dem Vertragsbediensteten für jedes Kalendervierteljahr eine Sonderzahlung in der Höhe von 50% des
  Monatsentgeltes und der Kinderbeihilfe“.
* **§ 15 Abs 4**: „ist der Monatsbezug der oder des Vertragsbediensten gemäß Abs. 1a mit Ausnahme der Kinderbeihilfe um 10% zu kürzen,
  wobei der Entfall der Leistungszulage einzurechnen ist.“
* **§ 15 Abs 5**: „um 5 % zu kürzen. Die Kürzung endet, wenn die Prüfung erfolgreich abgelegt wird, mit dem Datum der Prüfung, in den
  übrigen Fällen nach Ablauf von fünf Jahren ab Beginn der Kürzung.“
* **§ 80 Abs 7**: „erstmals mit Ablauf des 31. Dezember 2008 anzuwenden.“

## Geltungsbeginn

§ 13 hat seit 1. 3. 1994 nur eine Fassung. § 15 hat frühere Fassungen, deren Text nicht verglichen ist: `sonderzahlung`,
`abzugBeurteilung` und `pruefungsKuerzung` geben vor dem 1. August 2021 `none`. `kuerzungBeginn` betrifft die Übergangsregel von 2007.

## Rechtsprechung

Abgefragt am 28. 12. 2026 im RIS nach der Norm (Justiz, VwGH, LVwG) zu §§ 13 und 15: je 0 Treffer. Nach Wortlaut in den Entscheidungstexten wurde nicht gesucht.

## Befunde

* **Die Leistungszulage zählt zu den 10 %.** Fällt sie weg, wird nur der Rest bis 10 % zusätzlich gekürzt (`kuerzung_beispiele`).
* **Fünf-Prozent-Kürzung endet spätestens nach fünf Jahren**, auch wenn die Prüfung nie bestanden wird (`pruefung_beispiele`).

## Übergang

§ 81 Abs 1: Wer die Voraussetzungen des § 15 Abs 5 schon vor der Novelle 2009 erfüllt hat, wird ab deren Inkrafttreten für die dort
vorgesehene Dauer gekürzt; dann ist als `beginn` dieser Tag einzusetzen.

## Lesarten

* **§ 15 Abs 4:** „Einzurechnen“: Der Entfall der Leistungszulage ist ein Teil der 10 %. Ist die Leistungszulage selbst höher als 10 %
  des Bezugs, sagt der Satz nichts über eine Rückzahlung: `abzugBeurteilung` gibt dann keinen zusätzlichen Abzug; über die Gesamthöhe sagt es
  nichts.
* `monatsbezugCent` ist die Bezugsgröße des § 15 Abs 4 ohne Kinderbeihilfe, einschließlich der Leistungszulage vor ihrem Entfall (Lesart).
* **§ 15 Abs 5:** „nach Ablauf von fünf Jahren“: Der letzte gekürzte Tag ist der Tag vor dem fünften Jahrestag des Beginns. Ob die Kürzung am
  Tag der erfolgreichen Prüfung noch gilt, ist offen.
* **§ 80 Abs 7:** Die Übergangsregel betrifft nur, wer beim Inkrafttreten oder binnen sechs Monaten eine solche Beurteilung hatte
  (Eingabe); für diese gilt die Kürzung ab 1. 1. 2009.
* Rundung nennt der Text nicht; die Beträge sind `Rat` in Cent.

## Nicht modelliert

* § 2 (ausgenommene Gruppen wie Lehrlinge, Kollektivvertragsbedienstete): vorausgesetzt ist eine Person, für die das Gesetz gilt und die nicht
  Verwaltungspraktikantin oder Verwaltungspraktikant ist (§ 72a Abs 3 nimmt §§ 15 bis 20, 28 und 30 bis 30d aus).

* § 13 Abs 1 bis 3 (Meldung der Verhinderung, Glaubhaftmachung, Untersuchung), der zumutbare Zeitraum für die Bescheinigung (Wertung; `saeumig`
  ist Eingabe), § 15 Abs 1a und 2 (Zusammensetzung des Monatsbezugs), § 16 bis § 19 (Einreihung, Überstellung), § 25c Abs 7 (keine Kürzung nach § 15 Abs 4 im dort genannten Fall), das Verfahren der
  Dienstbeurteilung. §§ 15 bis 20 gelten nur, wenn das Oö. GG 2001 nicht anzuwenden ist (`gg2001`).
-/

-- Modultabelle: §§ 13, 15, 80 Abs 7 OÖ LVBG, Entfall und Kürzung der Bezüge | `kuerzung_beispiele`, `pruefung_beispiele`

namespace AustrianLawLean.OoeLVBG.Bezuege

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 13 Abs 4: ist eine ärztliche Bescheinigung vorzulegen? Bei Verhinderung durch Krankheit, Unfall oder Gebrechen, wenn länger als
    drei Arbeitstage oder auf Verlangen.
    @key 10000420/p13/abs4 -/
def bescheinigungNoetig (krankheit : Bool) (arbeitstage : Nat) (verlangt : Bool) : Bool :=
  krankheit && (decide (3 < arbeitstage) || verlangt)

/-- § 13 Abs 5: Bezüge bleiben aus, wenn die Verpflichtungen nach Abs 2 bis 4 nicht erfüllt wurden (`saeumig`), außer
    unabwendbare Hindernisse werden glaubhaft gemacht. `ja` heißt: der Anspruch entfällt für die Dauer der Säumnis.
    @key 10000420/p13/abs5
    @nicht-modelliert 10000420/p13/abs1: Begriff der Dienstverhinderung, hier vorausgesetzt
    @nicht-modelliert 10000420/p13/abs2: unverzügliche Meldung (Wertung, in `saeumig` enthalten)
    @nicht-modelliert 10000420/p13/abs3: Glaubhaftmachung und Untersuchung bei Zweifeln -/
def bezuegeEntfallen (saeumig : Wertung) (hindernisGlaubhaft : Wertung) : Wertung :=
  saeumig.und hindernisGlaubhaft.nicht

/-- § 15 Abs 3 Satz 1 bis 2: die volle Sonderzahlung eines Kalendervierteljahres, 50 % von Monatsentgelt und Kinderbeihilfe, wenn
    beides ununterbrochen voll bezogen wurde; sonst gebührt ‚nur der entsprechende Teil‘ (Anteil von Tagen als Eingabe, Lesart: nach
    Tagen). `none`: Stichtag vor dem 1. 8. 2021, Oö. GG 2001 oder unmögliche Eingabe.
    @key 10000420/p15/abs3
    @nicht-modelliert 10000420/p15/abs1: Geltung nur ohne Oö. GG 2001; als Eingabe `gg2001` geführt
    @nicht-modelliert 10000420/p15/abs1a: Zusammensetzung der Bezüge
    @nicht-modelliert 10000420/p15/abs2: Zurechnung der Zulagen zum Monatsentgelt -/
def sonderzahlung (stichtag : Datum) (gg2001 : Bool) (monatsentgeltCent kinderbeihilfeCent volleTage tageImVierteljahr : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ = true ∨ gg2001 = true ∨ tageImVierteljahr = 0 ∨ tageImVierteljahr < volleTage then none
  else some ((monatsentgeltCent + kinderbeihilfeCent : Nat) / 2 * (volleTage : Rat) / (tageImVierteljahr : Rat))

/-- § 15 Abs 4: der zusätzliche Abzug vom Monatsbezug ohne Kinderbeihilfe bei ‚nicht entsprechend‘: 10 % abzüglich der schon
    entfallenen Leistungszulage, nie unter null. `none`: Stichtag vor dem 1. 8. 2021 oder Oö. GG 2001.
    @key 10000420/p15/abs4 -/
def abzugBeurteilung (stichtag : Datum) (gg2001 : Bool) (monatsbezugCent leistungszulageEntfallenCent : Rat) : Option Rat :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ = true ∨ gg2001 = true then none
  else
    let zehn := monatsbezugCent / 10
    some (if leistungszulageEntfallenCent ≤ zehn then zehn - leistungszulageEntfallenCent else 0)

/-- § 15 Abs 4 Satz 2: Beginn der Kürzung am Monatsersten nach der Festsetzung der Beurteilung. -/
def kuerzungAb (festsetzung : Datum) : Datum :=
  if festsetzung.monat = 12 then ⟨festsetzung.jahr + 1, 1, 1⟩ else ⟨festsetzung.jahr, festsetzung.monat + 1, 1⟩

/-- § 15 Abs 4 Satz 2: besteht die Kürzung am `tag`? Ab `ab` bis zu dem Monatsersten, der auf die nächste ‚entsprechend‘ lautende
    Beurteilung folgt; an diesem Tag selbst offen. `naechste`: der Tag dieser Beurteilung, `none`, solange es keine gibt. Vorausgesetzt: das Oö.
    GG 2001 ist nicht anzuwenden und `ab` liegt nicht vor dem 1. August 2021 (Fassung des § 15).
    @key 10000420/p15/abs4 -/
def kuerzungBesteht (ab : Datum) (naechste : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt tag ab = true then .nein
  else match naechste with
    | none => .ja
    | some n => if Datum.lt tag (kuerzungAb n) = true then .ja else if tag = kuerzungAb n then .offen else .nein

/-- § 15 Abs 4: Beginn und Ende der 10-%-Kürzung. -/
theorem kuerzungBesteht_beispiele :
    kuerzungBesteht ⟨2026, 4, 1⟩ none ⟨2026, 3, 31⟩ = .nein ∧ kuerzungBesteht ⟨2026, 4, 1⟩ none ⟨2030, 1, 1⟩ = .ja ∧
    kuerzungBesteht ⟨2026, 4, 1⟩ (some ⟨2027, 2, 10⟩) ⟨2027, 2, 28⟩ = .ja ∧
    kuerzungBesteht ⟨2026, 4, 1⟩ (some ⟨2027, 2, 10⟩) ⟨2027, 3, 1⟩ = .offen ∧
    kuerzungBesteht ⟨2026, 4, 1⟩ (some ⟨2027, 2, 10⟩) ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- § 80 Abs 7: Ab wann die Kürzung bei einer Beurteilung im Übergang von 2007 erstmals wirkt: ab 1. 1. 2009, wenn die Person beim
    Inkrafttreten oder binnen sechs Monaten eine solche Beurteilung hatte.
    @key 10000420/p80/abs7
    @nicht-modelliert 10000420/p80/abs1: Übergang zum Vorrückungsstichtag (Antrag auf Vordienstzeiten)
    @nicht-modelliert 10000420/p80/abs2: Wirkung einer Verbesserung des Vorrückungsstichtags
    @nicht-modelliert 10000420/p80/abs3: besoldungsrechtliche Folgen des Vorrückungsstichtags
    @nicht-modelliert 10000420/p80/abs4: Jubiläumszuwendung nach verbessertem Stichtag
    @nicht-modelliert 10000420/p80/abs5: weitere Vordienstzeiten auf Antrag
    @nicht-modelliert 10000420/p80/abs6: Übergang zum Ersatz der Ausbildungskosten nach § 59 Vorausgesetzt: das Oö. GG 2001 ist nicht anzuwenden; eine Zeitgrenze für die Fassung prüft die Funktion nicht. -/
def kuerzungBeginn (festsetzung : Datum) (imUebergang2007 : Bool) : Datum :=
  let b := kuerzungAb festsetzung
  if imUebergang2007 = true ∧ Datum.lt b ⟨2009, 1, 1⟩ = true then ⟨2009, 1, 1⟩ else b

/-- § 15 Abs 5: wird der Monatsbezug an `tag` um 5 % gekürzt? `beginn` ist der Fristablauf oder letzte erfolglose Antritt,
    `bestanden` der Tag der erfolgreichen Prüfung. `offen` am Prüfungstag selbst (die Kürzung endet ‚mit dem Datum der Prüfung‘).
    @key 10000420/p15/abs5 -/
def pruefungsKuerzung (gg2001 : Bool) (beginn : Datum) (bestanden : Option Datum) (tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2021, 8, 1⟩ = true ∨ gg2001 = true then none
  else if Datum.lt tag beginn = true ∨ Datum.le (beginn.plusJahre 5) tag = true then some .nein
  else some (match bestanden with
    | some p => if Datum.lt tag p = true then .ja else if tag = p then .offen else .nein
    | none => .ja)

/-- § 13 Abs 4 und 5: drei Arbeitstage sind noch frei, der vierte verlangt die Bescheinigung; Verlangen genügt immer. -/
theorem bescheinigung_beispiele :
    bescheinigungNoetig true 3 false = false ∧ bescheinigungNoetig true 4 false = true ∧ bescheinigungNoetig true 1 true = true ∧
    bescheinigungNoetig false 10 true = false ∧ bezuegeEntfallen .ja .nein = .ja ∧ bezuegeEntfallen .ja .ja = .nein ∧
    bezuegeEntfallen .nein .nein = .nein ∧ bezuegeEntfallen .ja .offen = .offen := by decide

/-- § 15 Abs 3 und 4: Sonderzahlung und Kürzung an Beispielen (Beträge in Cent). -/
theorem kuerzung_beispiele :
    sonderzahlung ⟨2026, 3, 15⟩ false 300000 0 90 90 = some 150000 ∧
    sonderzahlung ⟨2026, 3, 15⟩ false 300000 2000 45 90 = some (75500 : Rat) ∧
    sonderzahlung ⟨2026, 3, 15⟩ true 300000 0 90 90 = none ∧ sonderzahlung ⟨2026, 3, 15⟩ false 300000 0 91 90 = none ∧
    sonderzahlung ⟨2021, 7, 31⟩ false 300000 0 90 90 = none ∧
    abzugBeurteilung ⟨2026, 1, 1⟩ false 300000 0 = some 30000 ∧ abzugBeurteilung ⟨2026, 1, 1⟩ false 300000 20000 = some 10000 ∧
    abzugBeurteilung ⟨2026, 1, 1⟩ false 300000 30000 = some 0 ∧ abzugBeurteilung ⟨2026, 1, 1⟩ false 300000 40000 = some 0 ∧
    abzugBeurteilung ⟨2021, 7, 31⟩ false 300000 0 = none ∧ abzugBeurteilung ⟨2026, 1, 1⟩ true 300000 0 = none := by decide +kernel

/-- § 15 Abs 4 und 5 samt § 80 Abs 7: Beginn und Ende der Kürzungen. -/
theorem pruefung_beispiele :
    kuerzungAb ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ ∧ kuerzungAb ⟨2026, 12, 1⟩ = ⟨2027, 1, 1⟩ ∧
    kuerzungBeginn ⟨2007, 10, 5⟩ true = ⟨2009, 1, 1⟩ ∧ kuerzungBeginn ⟨2007, 10, 5⟩ false = ⟨2007, 11, 1⟩ ∧
    kuerzungBeginn ⟨2009, 2, 5⟩ true = ⟨2009, 3, 1⟩ ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ none ⟨2026, 2, 28⟩ = some .nein ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ none ⟨2026, 3, 1⟩ = some .ja ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ none ⟨2031, 2, 28⟩ = some .ja ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ none ⟨2031, 3, 1⟩ = some .nein ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 9⟩ = some .ja ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 10⟩ = some .offen ∧
    pruefungsKuerzung false ⟨2026, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = some .nein ∧
    pruefungsKuerzung false ⟨2019, 3, 1⟩ none ⟨2021, 7, 31⟩ = none ∧ pruefungsKuerzung true ⟨2026, 3, 1⟩ none ⟨2026, 4, 1⟩ = none := by
  decide +kernel

/-- § 15 Abs 4: Zusätzlicher Abzug und entfallene Leistungszulage ergeben zusammen 10 %, solange die Zulage darunter liegt. -/
theorem zusammen_zehn_prozent (s : Datum) (m l : Rat) (hs : Datum.lt s ⟨2021, 8, 1⟩ = false) (h : l ≤ m / 10) :
    (abzugBeurteilung s false m l).map (fun a => a + l) = some (m / 10) := by
  have hb : (Datum.lt s ⟨2021, 8, 1⟩ = true ∨ false = true) = False := by simp [hs]
  simp only [abzugBeurteilung, hb, ite_false, ite_eq_left h, Option.map_some]
  exact congrArg some Rat.sub_add_cancel

example : (abzugBeurteilung ⟨2026, 1, 1⟩ false 300000 12000).map (fun a => a + 12000) = some ((300000 : Rat) / 10) :=
  zusammen_zehn_prozent _ _ _ (by decide) (by decide +kernel)

end AustrianLawLean.OoeLVBG.Bezuege

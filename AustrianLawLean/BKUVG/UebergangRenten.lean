import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.BKUVG.NachtraeglicheAnerkennung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Witwerrente 1981 bis 1995, Vorschüsse 1996, Funktionärspensionen, Gesamtrente (§§ 176, 181, 200, 173 Abs 3)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, B-KUVG (Gesetzesnummer `10008215`): § 173 (`NOR12116113`), § 176 (`NOR40043433`), § 181 (`NOR12116121`), § 200 (`NOR40034095`), Art. 2 (`NOR12161184`). BGBl. I Nr. 145 bis 149/2026 ändern diese Bestimmungen nicht.

Zitate:
* **Art 2 Abs 3:** „Die Bestimmungen der §§ 110, 112 Abs. 1 und 2, 113 und 114 des Beamten-Kranken- und Unfallversicherungsgesetzes in der Fassung des Art. I Z 7, 8, 9 und 10 sind hinsichtlich des Anspruches auf Witwerbeihilfe bzw. Witwerrente nur anzuwenden, wenn der Versicherungsfall nach dem 31. Mai 1981 eingetreten ist.“
* **Art 2 Abs 4:** „Der unter Anwendung der im Abs. 3 bezeichneten Bestimmungen zu bemessende Betrag einer Witwerrente gemäß den §§ 112 Abs. 1 und 2 oder 113 des Beamten-Kranken- und Unfallversicherungsgesetzes in der Fassung des Art. I Z 8 und 9 gebührt unter Bedachtnahme auf § 93 Abs. 4 des Beamten-Kranken- und Unfallversicherungsgesetzes ab 1. Juni 1981 zu einem Drittel, ab 1. Jänner 1985 zu zwei Drittel und ab 1. Jänner 1995 in voller Höhe.“
* **Art 2 Abs 5:** „Die Bestimmungen des § 112 Abs. 3 bis 7 des Beamten-Kranken- und Unfallversicherungsgesetzes in der Fassung des Art. I Z 8 sind nur in den Fällen anzuwenden, in denen die Wiederverehelichung nach dem 31. Mai 1981 erfolgt.“
* **§ 173 Abs 3 Satz 1:** „§ 32 Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 679/1991 gilt auch für Versicherungsfälle, die nach dem 30. Juni 1967 eingetreten sind.“
* **§ 176 Abs 3:** „Obmann, Obmann-Stellvertreter sowie Vorsitzende und Vorsitzenden-Stellvertreter des Überwachungsausschusses und der Landesvorstände, die nach dem 31. Dezember 1993 weiterhin eine solche Funktion ausüben, haben weiterhin Anspruch auf Anwartschaften (Pension) nach den Bestimmungen des § 132 Abs. 5 und den darauf beruhenden Rechtsvorschriften in der am 31. Dezember 1993 in Geltung gestandenen Fassung.“
* **§ 176 Abs 4:** „Den in Abs. 3 genannten Personen, deren Anwartschaften zum 31. Dezember 1993 nach den Bestimmungen des § 132 Abs. 5 und den darauf beruhenden Rechtsvorschriften in der zu diesem Zeitpunkt in Geltung gestandenen Fassung erfüllt sind, bleibt der Anspruch auf Anwartschaften (Pension) nach diesen Bestimmungen gewahrt.“
* **§ 176 Abs 5 Satz 1:** „Die Stellvertreter der Vorsitzenden der Landesvorstände, soweit sie nicht unter Abs. 3 oder 4 fallen, haben weiterhin Anspruch auf Anwartschaften (Pension) nach den Bestimmungen des § 132 Abs. 5 und den darauf beruhenden Rechtsvorschriften in der am 31. Dezember 1993 in Geltung gestandenen Fassung, wenn sie“
* **§ 176 Abs 5 Z 1:** „nach dem 31. Dezember 1993 weiterhin Versicherungsvertreter sind und“
* **§ 176 Abs 5 Z 2:** „vor dem Beginn der neuen Amtsdauer mindestens während einer vollen Amtsdauer die Funktion eines Stellvertreters des Vorsitzenden eines Landesvorstandes ausgeübt haben.“
* **§ 176 Abs 5 Schlussteil:** „Die Anwartschaft (Pension) darf das im § 132 Abs. 5 und den darauf beruhenden Rechtsvorschriften in der am 31. Dezember 1993 in Geltung gestandenen Fassung festgesetzte Mindestausmaß nicht übersteigen.“
* **§ 176 Abs 6:** „Die Bestimmungen des § 132 Abs. 5 in der am 31. Dezember 1993 in Geltung gestandenen Fassung und die darauf beruhenden Rechtsvorschriften sind, soweit sie sich auf Entschädigungsleistungen an ausgeschiedene Funktionäre und deren Hinterbliebene beziehen, auf die im Abs. 3 angeführten, aber aus ihrer Funktion bis spätestens zum Ende der Amtsdauer der alten Verwaltungskörper ausgeschiedenen Personen sowie deren Hinterbliebene weiterhin anzuwenden.“
* **§ 176 Abs 6a Satz 1:** „Bezieher von Pensionen (Hinterbliebenenpensionen) nach § 132 Abs. 5 in der am 31. Dezember 1993 in Geltung gestandenen Fassung haben ab 1. Jänner 2004 von dieser Leistung einen Pensionssicherungsbeitrag in der Höhe von 3,3% zu leisten.“
* **§ 176 Abs 6a Satz 2:** „Die im Abs. 3 genannten Personen haben ab 1. Jänner 2004 einen Beitrag in der Höhe von 8% der Funktionsgebühr zu zahlen; macht der Versicherungsträger (Hauptverband) von der Ermächtigung, eine Entschädigung nach § 132 Abs. 5 in der am 31. Dezember 1993 in Geltung gestandenen Fassung zu leisten, nicht Gebrauch, so sind die dafür entrichteten Beiträge auf Antrag zu erstatten.“
* **§ 181 Abs 2 Satz 1:** „Anstelle des verhältnismäßigen Teiles der Rente gemäß § 41 letzter Satz in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 gebührt Personen, die im Dezember 1996 eine Rente beziehen und bei denen der Leistungsanspruch am 31. Dezember 1996 aufrecht ist, für den Kalendermonat, in dem der Grund des Wegfalles der Rente eintritt, eine Vorschußzahlung.“
* **§ 181 Abs 2 Satz 2:** „Die Vorschußzahlung ist in der Höhe der im Dezember 1996 ausgezahlten Rente einschließlich der Zuschüsse spätestens am 1. Jänner 1997 flüssig zu machen.“
* **§ 181 Abs 3 Satz 1:** „Abweichend von § 32 Abs. 2 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 fallen Hinterbliebenenrenten nach dem Tode eines Rentenempfängers, der eine Vorschußzahlung gemäß Abs. 2 bezogen hat, mit Beginn des Kalendermonats, der dem Tod des Rentenempfängers folgt, an.“
* **§ 181 Abs 3 Satz 2:** „Für den Kalendermonat, in dem der Grund des Wegfalls der Hinterbliebenenrente eintritt, gebührt anstelle des verhältnismäßigen Teiles der Hinterbliebenenrente gemäß § 41 letzter Satz in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 eine Vorschußzahlung.“
* **§ 181 Abs 3 Satz 3:** „Die Vorschußzahlung ist in der Höhe der erstmalig zur Auszahlung gelangenden Hinterbliebenenrente einschließlich der Zuschüsse spätestens am Ersten des Kalendermonats, der dem Tod des Rentenempfängers folgt, flüssig zu machen.“
* **§ 181 Abs 3 Satz 4:** „Zu Vorschußzahlungen, die spätestens am 1. Mai oder am 1. Oktober flüssig zu machen sind, gebührt eine Sonderzahlung.“
* **§ 200 Abs 3:** „§ 108 in der Fassung des Bundesgesetzes BGBl. I Nr. 102/2001 ist nur auf Versicherungsfälle anzuwenden, die nach dem 31. Juli 2001 eintreten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Übergangs- und Schlussbestimmungen.

## Spannungen

**Reine Wortlautfragen**
* § 181 Abs 2 ordnet „Anstelle des verhältnismäßigen Teiles der Rente gemäß § 41 letzter Satz in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996“ einen Vorschuss, der spätestens am 1. Jänner 1997 flüssig zu machen ist; der Wortlaut nennt keine Anrechnung im Monat des Wegfalls. Das Modell gibt Betrag und Fälligkeit aus.
* § 176 Abs 6 verweist auf Personen „im Abs. 3 angeführten“, die spätestens zum Ende der alten Amtsdauer ausgeschieden sind, obwohl Abs 3 die weiter Tätigen meint; das Modell fragt beide Merkmale getrennt.

## Befunde

* **Die Witwerrente stieg in drei Stufen** (`bkuvg_witwerrente_stufen`): seit 1. Jänner 1995 voll.

## Annahmen

* Die Rundung auf Cent ist kaufmännisch (Lesart). Die Bedachtnahme auf § 93 Abs 4 rechnet das Modell nicht.

## Nicht modelliert

* @nicht-modelliert art2@NOR12161184/abs2: § 56 Abs 2 und 6 bis 8 in der Fassung 1981 gelten auch für frühere Versicherungsfälle ohne weitere Bedingung; heute gilt § 56 selbst
* @nicht-modelliert p176/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (23. Novelle) und Verlängerung der Amtsdauer 1993 und 1994
* @nicht-modelliert p176/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (23. Novelle) und Verlängerung der Amtsdauer 1993 und 1994
* @nicht-modelliert p181/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (Strukturanpassung 1996; Abs 4 betrifft Unterbringungen ab Juli 1996)
* @nicht-modelliert p181/abs4: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (Strukturanpassung 1996; Abs 4 betrifft Unterbringungen ab Juli 1996)
* @nicht-modelliert p181/abs2/satz3: Die Bestimmungen über die Rente gelten auch für den Vorschuss; welche davon trifft, hängt an der jeweiligen Bestimmung und wird nicht neu gerechnet
* @nicht-modelliert p181/abs3/satz5: Die Bestimmungen über die Rente gelten auch für den Vorschuss; welche davon trifft, hängt an der jeweiligen Bestimmung und wird nicht neu gerechnet
* @nicht-modelliert p200/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (28. Novelle)
* @nicht-modelliert p200/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (28. Novelle)

Mutationsprüfung (1. Jänner 2027): Alle gültigen Mutanten sind durch die Sätze getötet; `hinterbliebenenAnfall181` und `hinterbliebenenVorschuss181` haben keinen gültigen Mutanten und sind durch Beispiele belegt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 176, 181, 200 B-KUVG und BGBl. Nr. 285/1981 Art 2 (Renten, Funktionärspensionen) | `bkuvg_witwerrente_stufen`, `bkuvg_vorschuss_181`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.UebergangRenten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.Beitraege (rundeKaufm)
open AustrianLawLean.BKUVG.NachtraeglicheAnerkennung (folgeMonatserster)

/-! ## Witwerrenten aus der Zeit vor der vollen Gleichstellung (BGBl. Nr. 285/1981 Art 2) -/

/-- Art 2 Abs 3 und 4: Wie viel von der nach neuem Recht bemessenen Witwerrente (Cent) gebührt für den Monat mit dem Tag `tag`? Nur bei einem Versicherungsfall nach dem 31. Mai 1981 sind die neuen
    Bestimmungen anzuwenden (sonst `none`): ein Drittel ab 1. Juni 1981, zwei Drittel ab 1. Jänner 1985, voll ab 1. Jänner 1995. Die Bedachtnahme auf § 93 Abs 4 (Anpassung) rechnet das Modell nicht;
    kaufmännische Rundung auf Cent ist eine Lesart.
    @key 10008215/art2@NOR12161184/abs3
    @key 10008215/art2@NOR12161184/abs4 -/
def witwerrenteAnteil (versicherungsfall tag : Datum) (betrag : Nat) : Option Nat :=
  if versicherungsfall.toTag ≤ (⟨1981, 5, 31⟩ : Datum).toTag || tag.toTag < (⟨1981, 6, 1⟩ : Datum).toTag then none
  else if tag.toTag < (⟨1985, 1, 1⟩ : Datum).toTag then some (rundeKaufm betrag 3)
  else if tag.toTag < (⟨1995, 1, 1⟩ : Datum).toTag then some (rundeKaufm (2 * betrag) 3)
  else some betrag

theorem bkuvg_witwerrente_stufen :
    witwerrenteAnteil ⟨1981, 6, 1⟩ ⟨1981, 5, 31⟩ 90000 = none ∧ witwerrenteAnteil ⟨1981, 5, 31⟩ ⟨2027, 1, 1⟩ 90000 = none ∧
    witwerrenteAnteil ⟨1981, 6, 1⟩ ⟨1981, 6, 1⟩ 90000 = some 30000 ∧ witwerrenteAnteil ⟨1981, 6, 1⟩ ⟨1984, 12, 31⟩ 90000 = some 30000 ∧
    witwerrenteAnteil ⟨1981, 6, 1⟩ ⟨1985, 1, 1⟩ 90000 = some 60000 ∧ witwerrenteAnteil ⟨1981, 6, 1⟩ ⟨1994, 12, 31⟩ 90000 = some 60000 ∧
    witwerrenteAnteil ⟨1981, 6, 1⟩ ⟨1995, 1, 1⟩ 90000 = some 90000 ∧ witwerrenteAnteil ⟨1990, 1, 1⟩ ⟨1990, 2, 1⟩ 100001 = some 66667 := by decide +kernel

/-- Art 2 Abs 5: Gelten § 112 Abs 3 bis 7 in der Fassung 1981 für eine Wiederverehelichung? Nur, wenn sie nach dem 31. Mai 1981 erfolgt; sonst sagt der Absatz nichts.
    @key 10008215/art2@NOR12161184/abs5 -/
def neueWiederverehelichungsregel (wiederheirat : Datum) : Wertung :=
  if (⟨1981, 5, 31⟩ : Datum).toTag < wiederheirat.toTag then ja else offen

/-! ## Gesamtrente und Rechtskraft (§§ 173 Abs 3, 200 Abs 3) -/

/-- § 200 Abs 3: § 108 (Gesamtrente) in der Fassung 2001 ist auf Versicherungsfälle nach dem 31. Juli 2001 anzuwenden; für frühere sagt der Absatz nur, dass die neue Fassung nicht gilt, die alte
    rechnet das Modell nicht (`offen`).
    @key 10008215/p200/abs3 -/
def gesamtrenteNeu200 (versicherungsfall : Datum) : Wertung :=
  if (⟨2001, 7, 31⟩ : Datum).toTag < versicherungsfall.toTag then ja else offen

/-- § 173 Abs 3: § 32 Abs 3 in der Fassung 1991 gilt auch für Versicherungsfälle nach dem 30. Juni 1967; eine rechtskräftige Entscheidung steht nicht entgegen. Für frühere: `offen`.
    @key 10008215/p173/abs3/satz1
    @key 10008215/p173/abs3/satz2 -/
def anfallsRegelAnwendbar173 (versicherungsfall : Datum) (_rechtskraeftigEntschieden : Bool) : Wertung :=
  if (⟨1967, 6, 30⟩ : Datum).toTag < versicherungsfall.toTag then ja else offen

theorem bkuvg_uebergang_rente :
    gesamtrenteNeu200 ⟨2001, 8, 1⟩ = ja ∧ gesamtrenteNeu200 ⟨2001, 7, 31⟩ = offen ∧
    anfallsRegelAnwendbar173 ⟨1967, 7, 1⟩ true = ja ∧ anfallsRegelAnwendbar173 ⟨1967, 6, 30⟩ false = offen ∧
    neueWiederverehelichungsregel ⟨1981, 6, 1⟩ = ja ∧ neueWiederverehelichungsregel ⟨1981, 5, 31⟩ = offen := by decide +kernel

/-! ## Vorschusszahlungen für Rentner vom Dezember 1996 (§ 181 Abs 2 und 3) -/

/-- § 181 Abs 2: Wer im Dezember 1996 eine Rente bezog und am 31. Dezember 1996 einen aufrechten Anspruch hatte, bekommt für den Monat des Wegfalls statt des verhältnismäßigen Teils (§ 41 letzter
    Satz) eine Vorschusszahlung in der Höhe der im Dezember 1996 ausgezahlten Rente samt Zuschüssen (Cent), spätestens am 1. Jänner 1997. Für andere sagt der Absatz nichts (`none`).
    @key 10008215/p181/abs2/satz1
    @key 10008215/p181/abs2/satz2 -/
def vorschuss181 (rentenbezugDezember1996 anspruchAm31Dezember1996 : Bool) (renteDezember1996MitZuschuessen : Nat) : Option (Nat × Datum) :=
  if rentenbezugDezember1996 && anspruchAm31Dezember1996 then some (renteDezember1996MitZuschuessen, ⟨1997, 1, 1⟩) else none

/-- § 181 Abs 3 Satz 1: Die Hinterbliebenenrente nach dem Tod eines solchen Vorschussempfängers fällt mit Beginn des dem Tod folgenden Kalendermonats an (abweichend von § 32 Abs 2).
    @key 10008215/p181/abs3/satz1 -/
def hinterbliebenenAnfall181 (tod : Datum) : Datum := folgeMonatserster tod

/-- § 181 Abs 3 Satz 3 und 4: Gebührt zu der spätestens am Fälligkeitstag flüssig zu machenden Vorschusszahlung eine Sonderzahlung? Ja, wenn sie spätestens am 1. Mai oder am 1. Oktober flüssig zu
    machen ist.
    @key 10008215/p181/abs3/satz3
    @key 10008215/p181/abs3/satz4 -/
def sonderzahlungZumVorschuss181 (faelligAm : Datum) : Bool := faelligAm.tag == 1 && (faelligAm.monat == 5 || faelligAm.monat == 10)

/-- § 181 Abs 3 Satz 2: Für den Monat des Wegfalls der Hinterbliebenenrente gebührt statt des verhältnismäßigen Teils eine Vorschusszahlung in der Höhe der erstmalig ausgezahlten
    Hinterbliebenenrente samt Zuschüssen (Cent).
    @key 10008215/p181/abs3/satz2 -/
def hinterbliebenenVorschuss181 (tod : Datum) (ersteRenteMitZuschuessen : Nat) : Nat × Datum :=
  (ersteRenteMitZuschuessen, hinterbliebenenAnfall181 tod)

theorem bkuvg_vorschuss_181 :
    vorschuss181 true true 50000 = some (50000, ⟨1997, 1, 1⟩) ∧ vorschuss181 false true 50000 = none ∧ vorschuss181 true false 50000 = none ∧
    hinterbliebenenVorschuss181 ⟨2027, 4, 30⟩ 40000 = (40000, ⟨2027, 5, 1⟩) ∧ hinterbliebenenAnfall181 ⟨2027, 12, 1⟩ = ⟨2028, 1, 1⟩ ∧
    sonderzahlungZumVorschuss181 ⟨2027, 5, 1⟩ = true ∧ sonderzahlungZumVorschuss181 ⟨2027, 10, 1⟩ = true ∧
    sonderzahlungZumVorschuss181 ⟨2027, 6, 1⟩ = false ∧ sonderzahlungZumVorschuss181 ⟨2027, 5, 2⟩ = false := by decide

/-! ## Pensionen und Anwartschaften früherer Funktionäre (§ 176) -/

/-- § 176 Abs 3 bis 5: Behält eine Person den Anspruch auf Anwartschaften (Pension) nach dem § 132 Abs 5 in der Fassung vom 31. Dezember 1993? Abs 3: Obmann, Stellvertreter, Vorsitzende und
    Stellvertreter des Überwachungsausschusses und der Landesvorstände, die nach 1993 eine solche Funktion weiter ausüben; Abs 4: dieselben Personen mit bereits erfüllter Anwartschaft; Abs 5:
    Stellvertreter der Vorsitzenden der Landesvorstände, die weiter Versicherungsvertreter sind und davor mindestens eine volle Amtsdauer diese Funktion ausgeübt haben. Sonst sagt § 176 nichts
    (`offen`).
    @key 10008215/p176/abs3
    @key 10008215/p176/abs4
    @key 10008215/p176/abs5/satz1
    @key 10008215/p176/abs5/z1
    @key 10008215/p176/abs5/z2 -/
def anwartschaft176 (abs3Funktion abs4Erfuellt stellvertreterLandesvorstand weiterhinVertreter volleAmtsdauerVorher : Bool) : Wertung :=
  if abs3Funktion || abs4Erfuellt || (stellvertreterLandesvorstand && weiterhinVertreter && volleAmtsdauerVorher) then ja else offen

/-- § 176 Abs 5 Schlussteil: Die Anwartschaft (Pension) der Stellvertreter nach Abs 5 darf das Mindestausmaß nicht übersteigen.
    @key 10008215/p176/abs5/s1 -/
def pensionNachAbs5 (berechnet mindestausmass : Nat) : Nat := min berechnet mindestausmass

/-- § 176 Abs 6: Gelten die alten Regeln über Entschädigungsleistungen an ausgeschiedene Funktionäre und Hinterbliebene weiter? Für Abs-3-Personen, die bis spätestens zum Ende der Amtsdauer der
    alten Verwaltungskörper ausgeschieden sind, und deren Hinterbliebene; sonst `offen`.
    @key 10008215/p176/abs6 -/
def alteEntschaedigung176 (abs3Person ausgeschiedenBisEndeAlterAmtsdauer : Bool) : Wertung :=
  if abs3Person && ausgeschiedenBisEndeAlterAmtsdauer then ja else offen

/-- § 176 Abs 6a Satz 1: Pensionssicherungsbeitrag von 3,3 % von Pensionen (Hinterbliebenenpensionen) nach dem alten § 132 Abs 5 ab 1. Jänner 2004 (Cent, kaufmännisch gerundet); vorher regelt der
    Absatz keinen Beitrag (`none`).
    @key 10008215/p176/abs6a/satz1 -/
def pensionssicherungsbeitrag176 (tag : Datum) (pension : Nat) : Option Nat :=
  if tag.toTag < (⟨2004, 1, 1⟩ : Datum).toTag then none else some (rundeKaufm (pension * 33) 1000)

/-- § 176 Abs 6a Satz 2: Beitrag der in Abs 3 genannten Personen von 8 % der Funktionsgebühr ab 1. Jänner 2004 und, wenn der Versicherungsträger die Ermächtigung zur Entschädigung nicht nutzt, die
    Erstattung der entrichteten Beiträge auf Antrag.
    @key 10008215/p176/abs6a/satz2 -/
def funktionaersbeitrag176 (tag : Datum) (funktionsgebuehr : Nat) : Option Nat :=
  if tag.toTag < (⟨2004, 1, 1⟩ : Datum).toTag then none else some (rundeKaufm (funktionsgebuehr * 8) 100)

/-- § 176 Abs 6a Satz 2, zweiter Halbsatz: Erstattung (Cent) nur, wenn von der Ermächtigung nicht Gebrauch gemacht wird und ein Antrag gestellt ist. -/
def beitragsErstattung176 (ermaechtigungGenutzt antrag : Bool) (entrichtet : Nat) : Nat := if !ermaechtigungGenutzt && antrag then entrichtet else 0

theorem bkuvg_funktionaere_176 :
    anwartschaft176 true false false false false = ja ∧ anwartschaft176 false true false false false = ja ∧
    anwartschaft176 false false true true true = ja ∧ anwartschaft176 false false true false true = offen ∧
    anwartschaft176 false false true true false = offen ∧ anwartschaft176 false false false true true = offen ∧
    pensionNachAbs5 50000 40000 = 40000 ∧ pensionNachAbs5 30000 40000 = 30000 ∧ alteEntschaedigung176 true true = ja ∧
    alteEntschaedigung176 true false = offen ∧ alteEntschaedigung176 false true = offen ∧
    pensionssicherungsbeitrag176 ⟨2004, 1, 1⟩ 100000 = some 3300 ∧ pensionssicherungsbeitrag176 ⟨2003, 12, 31⟩ 100000 = none ∧
    funktionaersbeitrag176 ⟨2027, 1, 1⟩ 100000 = some 8000 ∧ funktionaersbeitrag176 ⟨2003, 12, 31⟩ 100000 = none ∧
    funktionaersbeitrag176 ⟨2004, 1, 1⟩ 100000 = some 8000 ∧
    beitragsErstattung176 false true 5000 = 5000 ∧ beitragsErstattung176 true true 5000 = 0 ∧ beitragsErstattung176 false false 5000 = 0 := by decide +kernel

end AustrianLawLean.BKUVG.UebergangRenten

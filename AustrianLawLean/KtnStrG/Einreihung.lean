import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Kärntner Straßengesetz 2017: Einreihung von Gemeindestraßen und Feststellung der Öffentlichkeit (§§ 4, 60)

Fassung: RIS, Landesrecht Kärnten, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 4 `LKT40011337`, § 60
`LKT40011393` (ab 10. 3. 2017).
Zitate (RIS, Landesrecht Kärnten):
* **§ 4 Abs 1 Satz 2:** „Der Gemeinderat hat am Beginn jeder zweiten Amtsperiode aufgrund allgemeiner Gemeinderatswahlen innerhalb eines Jahres die Einreihung der von der Gemeinde verwalteten Straßenflächen zu überprüfen“
* **§ 4 Abs 3 Satz 1:** „Der Entwurf der Einreihungsverordnung ist durch vier Wochen im Gemeindeamt (Magistrat) zur allgemeinen Einsicht aufzulegen.“
* **§ 4 Abs 4:** „Der Entwurf der Einreihungsverordnung ist vor der Beschlussfassung durch den Gemeinderat unter Anschluss der Äußerungen nochmals der Landesregierung zur Abgabe einer abschließenden fachlichen Stellungnahme innerhalb von drei Monaten zu übermitteln.“
* **§ 60 Abs 1:** „Über den Antrag eines Beteiligten auf Feststellung der Öffentlichkeit einer Straße hat der Bürgermeister ohne unnötigen Aufschub zu entscheiden und den Bescheid über die Öffentlichkeit der Straße längstens binnen sechs Monaten nach Einlangen des Antrages beim Gemeindeamt zu erlassen.“
* **§ 60 Abs 2:** „Der Privateigentümer kann die Ablösung des Grunds verlangen.“
* **§ 60 Abs 4:** „Der Gemeinderat hat Privatstraßen mit Öffentlichkeitscharakter innerhalb eines Jahres nach Rechtskraft des Bescheides gemäß Abs. 1 oder der Entscheidung nach Abs. 2 letzter Satz in eine der in § 3 Abs. 1 Z 5 und 6 angeführten Straßengruppen einzureihen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 28. 12. 2026 (`LStG Krnt 2017`): 3 Treffer.

* **VwGH 22. 7. 2021, Ra 2021/06/0098** (ECLI:AT:VWGH:2021:RA2021060098.L01): Wer nicht Eigentümer der vom Feststellungsverfahren erfassten
  Straße ist, hat keine Parteistellung; die zu § 58 Abs 1 des Gesetzes von 1991 ergangenen Ausführungen gelten für § 60 Abs 1
  (`nichteigentuemer_keine_partei`).
* VwGH 25. 10. 2019, Ra 2018/06/0263 (ECLI:AT:VWGH:2019:RA2018060263.L01): ebenso zu § 2; der Nichteigentümer hat nur ein Anregungsrecht.
* VwGH 17. 12. 2021, Ro 2018/06/0001 (ECLI:AT:VWGH:2021:RO2018060001.J01): zur Sache eines Revisionsverfahrens nach Zurückweisung eines
  Ablöseantrags; keine Regel, die hier gerechnet wird.

Zu § 4 `LStG Krnt 2017`: 0 Treffer. Die Rechtsprechung zum Vorgänger (`LStG Krnt 1991`) wurde nicht gelesen.

## Geltungsbeginn

Die Funktionen nehmen den Tag, an dem die Frist zu laufen beginnt, und sagen vor dem 10. 3. 2017 `none`; `auflageAusreichend` und `abloeseVerlangbar` kennen keinen Tag.

## Lesarten

* **§ 2 Abs 1 COVID-19-VwBG:** „Die Zeit vom 22. März 2020 bis zum Ablauf des 30. April 2020 wird nicht eingerechnet“ in
  Entscheidungsfristen (Z 2), und „Im Anwendungsbereich der Z 2 verlängert sich die jeweilige Entscheidungsfrist um sechs Wochen“.
  Ob die sechs Wochen zur nicht eingerechneten Zeit hinzukommen, lässt das Modell offen: Bis zum weitesten Ende sagt es `offen`.

## Befunde

* **Der Bescheid über die Öffentlichkeit muss längstens sechs Monate nach Einlangen des Antrags erlassen werden
  (`bescheid_am_letzten_tag`, `bescheid_zwei_tage_spaeter`).**
* **Die Grundablöse kann nur der Privateigentümer einer als öffentlich festgestellten Straße verlangen.**

## Nicht modelliert

* Die Unterbrechung und Hemmung von Fristen durch die COVID-19-Gesetzgebung 2020 ist nur bei der Entscheidungsfrist des § 60 Abs 1
  (§ 2 Abs 1 Z 2 und Schlussteil COVID-19-VwBG, `NOR40222503`) berücksichtigt, und dort nur als `offen`; die übrigen Fristen dieses
  Moduls sind keine Entscheidungsfristen und bleiben ungeprüft.
* § 4 Abs 2, 5 und 6 (Darstellung, Übermittlung, Verordnung über die Form), Abs 3 im Übrigen (Kundmachung, Vorschläge).
* § 60 Abs 2 Satz 3 und 4 (Bemessung der Entschädigung nach § 37, Streit um das Eigentum), Abs 3 (wer die Ablöse trägt).
* Was bei Versäumnis der Behörde geschieht (Säumnisbeschwerde nach dem VwGVG): § 60 sagt dazu nichts.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p4/abs2: Darstellungsform
* @nicht-modelliert 20000303/p4/abs5: Beschluss und Übermittlung
* @nicht-modelliert 20000303/p4/abs6: Verordnung über Planzeichen
* @nicht-modelliert 20000303/p60/abs3: Kostentragung der Ablöse als Teil der Herstellungskosten
* @nicht-modelliert 20000303/p4/abs1/satz1: Pflicht zur Einreihung durch Verordnung, ohne Zahl
* @nicht-modelliert 20000303/p4/abs3/satz2-3: Kundmachung, Mitteilung mit vierwöchiger Stellungnahmefrist und Vorschlagsrecht
* @nicht-modelliert 20000303/p60/abs1/satz1: Zuständigkeit des Bürgermeisters
* @nicht-modelliert 20000303/p60/abs1/satz3: Rechtsfolge der Rechtskraft ohne weitere Voraussetzung
* @nicht-modelliert 20000303/p60/abs2/satz1: das Privateigentum bleibt unberührt
* @nicht-modelliert 20000303/p60/abs2/satz3-4: Bemessung der Entschädigung nach § 37 und Gerichtsweg
-/

-- Modultabelle: §§ 4, 60 Kärntner Straßengesetz 2017 (Überprüfung der Einreihung, Auflage, Entscheidungsfrist, Grundablöse) | `bescheid_am_letzten_tag`

namespace AustrianLawLean.KtnStrG.Einreihung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten K-StrG 2017. -/
def ab2017 : Datum := ⟨2017, 3, 10⟩

/-- **§ 4 Abs 1 Satz 2:** Ist die Überprüfung der Einreihung am Tag `tag` noch fristgerecht? `beginnPeriode` ist der Beginn der
    Amtsperiode, mit der die Überprüfung fällig wird (welche die ‚zweite‘ ist, sagt der Aufrufer). Frist: ein Jahr. Höchstfristen der Behörde werden
    weder still verschoben noch still unverschoben gelassen: Zwischen dem rechnerischen Ende und dem nächsten Werktag ist die Antwort
    `offen` (auch für die übrigen Fristen dieses Moduls).
    @key 20000303/p4/abs1/satz2 -/
def ueberpruefungFristgerecht (beginnPeriode tag : Datum) : Option Wertung :=
  let stichtag := beginnPeriode -- Fassungsstichtag ist der Fristbeginn
  if Datum.lt stichtag ab2017 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre beginnPeriode 1) tag)

/-- **§ 4 Abs 3 Satz 1:** Lag der Entwurf lange genug auf? Vier Wochen, hier in Tagen.
    @key 20000303/p4/abs3/satz1 -/
def auflageAusreichend (tage : Nat) : Bool := decide (28 ≤ tage)

/-- **§ 4 Abs 4:** Ist die abschließende fachliche Stellungnahme der Landesregierung am Tag `tag` noch innerhalb der drei Monate?
    `uebermittelt` ist der Tag der Übermittlung.
    @key 20000303/p4/abs4 -/
def stellungnahmeFristgerecht (uebermittelt tag : Datum) : Option Wertung :=
  if Datum.lt uebermittelt ab2017 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate uebermittelt 3) tag)

/-- **§ 60 Abs 1 Satz 2:** Wird der Bescheid am Tag `erlassen` noch binnen sechs Monaten nach Einlangen des Antrags erlassen? Das ist
    die äußerste Grenze; ‚ohne unnötigen Aufschub‘ verlangt mehr und ist nicht gerechnet. Berührt die Frist den Zeitraum vom 22. März
    bis 30. April 2020 (§ 2 Abs 1 Z 2 COVID-19-VwBG), ist ein sonst verspäteter Bescheid `offen`, solange er noch in der um diese Zeit
    und um sechs Wochen verlängerten Frist liegt.
    @key 20000303/p60/abs1/satz2 -/
def bescheidInHoechstfrist (einlangen erlassen : Datum) : Option Wertung :=
  if Datum.lt einlangen ab2017 then none
  else
    let ende := Datum.plusMonate einlangen 6
    -- Nichteinrechnung und Verlängerung um sechs Wochen zusammen; ob beides gilt, lässt das Modell offen (weiteste Spanne).
    let spaet := Grundlagen.GrundverkehrFrist.verlaengertEntscheidung einlangen (Grundlagen.GrundverkehrFrist.verlaengertAntrag einlangen ende)
    some (Grundlagen.GrundverkehrFrist.offenBis (rechtzeitigMitOderOhneVerschiebung ende erlassen)
      (Grundlagen.GrundverkehrFrist.beruehrt2020 einlangen ende) (Grundlagen.GrundverkehrFrist.endeMitOderOhne spaet) erlassen)

/-- **§ 60 Abs 4:** Ist die Privatstraße mit Öffentlichkeitscharakter am Tag `tag` noch binnen eines Jahres nach Rechtskraft
    eingereiht?
    `rechtskraft` ist die des Bescheides nach Abs 1 oder der Entscheidung nach Abs 2 letzter Satz.
    @key 20000303/p60/abs4 -/
def einreihungFristgerecht (rechtskraft tag : Datum) : Option Wertung :=
  if Datum.lt rechtskraft ab2017 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre rechtskraft 1) tag)

/-- **§ 60 Abs 2 Satz 2:** Darf die Ablösung des Grunds verlangt werden? Nur vom Privateigentümer, und nur, wenn die Öffentlichkeit
    festgestellt ist.
    @key 20000303/p60/abs2/satz2 -/
def abloeseVerlangbar (festgestellt privateigentuemer : Bool) : Bool := festgestellt && privateigentuemer

/-- **§ 60 Abs 1** mit VwGH 22. 7. 2021, Ra 2021/06/0098 (ECLI:AT:VWGH:2021:RA2021060098.L01): Hat ein Beteiligter im Verfahren auf
    Feststellung der Öffentlichkeit Parteistellung? Wer nicht Eigentümer der Straße (des Straßenteils) ist, hat keine. Für den
    Eigentümer sagt dieser Rechtssatz nichts (`offen`). -/
def parteistellung (stichtag : Datum) (eigentuemer : Bool) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none else some (if eigentuemer then .offen else .nein)

/-- **Rechtsprechungssatz** (VwGH Ra 2021/06/0098): Der Antrag eines Beteiligten allein macht den Nichteigentümer nicht zur Partei. -/
theorem nichteigentuemer_keine_partei : parteistellung ⟨2026, 6, 1⟩ false = some .nein := by decide

example : parteistellung ⟨2026, 6, 1⟩ true = some .offen := by decide
example : parteistellung ⟨2016, 6, 1⟩ false = none := by decide

/-! ## Sätze -/

/-- Antrag eingelangt am 1. Juni 2026: Am 1. Dezember 2026 ist der Bescheid noch in der Frist. -/
theorem bescheid_am_letzten_tag : bescheidInHoechstfrist ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

/-- Am 3. Dezember 2026, zwei Tage nach dem Ende, nicht mehr. -/
theorem bescheid_zwei_tage_spaeter : bescheidInHoechstfrist ⟨2026, 6, 1⟩ ⟨2026, 12, 3⟩ = some .nein := by decide +kernel

/-- **Ausgewiesen:** Ohne Feststellung der Öffentlichkeit kann niemand die Ablöse nach § 60 verlangen. -/
theorem keine_abloese_ohne_feststellung (e : Bool) : abloeseVerlangbar false e = false := rfl

/-! ## Beispiele -/

/-- Antrag am 1. Dezember 2019, sechs Monate bis 1. Juni 2020: am 9. Juni 2020 wegen des Frühjahrs 2020 offen, nicht verspätet; am
    Jahresende 2020 verspätet. -/
example : bescheidInHoechstfrist ⟨2019, 12, 1⟩ ⟨2020, 6, 9⟩ = some .offen := by decide +kernel
example : bescheidInHoechstfrist ⟨2019, 12, 1⟩ ⟨2020, 12, 31⟩ = some .nein := by decide +kernel
/-- Fristende vor dem 22. März 2020: keine Verlängerung. -/
example : bescheidInHoechstfrist ⟨2019, 9, 1⟩ ⟨2020, 3, 9⟩ = some .nein := by decide +kernel
-- Erster Geltungstag.
example : bescheidInHoechstfrist ⟨2017, 3, 10⟩ ⟨2017, 9, 1⟩ = some .ja := by decide +kernel

example : ueberpruefungFristgerecht ⟨2021, 4, 1⟩ ⟨2022, 4, 1⟩ = some .ja := by decide +kernel
example : ueberpruefungFristgerecht ⟨2021, 4, 1⟩ ⟨2022, 4, 5⟩ = some .nein := by decide +kernel
example : ueberpruefungFristgerecht ⟨2015, 4, 1⟩ ⟨2016, 1, 1⟩ = none := by decide +kernel
example : auflageAusreichend 28 = true := by decide
example : auflageAusreichend 27 = false := by decide
example : stellungnahmeFristgerecht ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = some .ja := by decide +kernel
example : stellungnahmeFristgerecht ⟨2026, 6, 1⟩ ⟨2026, 9, 3⟩ = some .nein := by decide +kernel
example : stellungnahmeFristgerecht ⟨2016, 6, 1⟩ ⟨2016, 9, 1⟩ = none := by decide +kernel
example : bescheidInHoechstfrist ⟨2016, 6, 1⟩ ⟨2016, 7, 1⟩ = none := by decide +kernel
example : einreihungFristgerecht ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ = some .ja := by decide +kernel
example : einreihungFristgerecht ⟨2026, 6, 1⟩ ⟨2027, 6, 5⟩ = some .nein := by decide +kernel
example : einreihungFristgerecht ⟨2016, 6, 1⟩ ⟨2017, 1, 1⟩ = none := by decide +kernel
example : abloeseVerlangbar true true = true := by decide
example : abloeseVerlangbar true false = false := by decide

/-- Sechs Monate nach dem 2. Mai 2026 ist Montag, der 2. November: Das Ende steht fest. -/
example : bescheidInHoechstfrist ⟨2026, 5, 2⟩ ⟨2026, 11, 2⟩ = some .ja := by decide +kernel

/-- Sechs Monate nach dem 1. Mai 2026 ist Sonntag, der 1. November (Allerheiligen): Ob die Höchstfrist auf Montag rückt, ist offen. -/
example : bescheidInHoechstfrist ⟨2026, 5, 1⟩ ⟨2026, 11, 2⟩ = some .offen := by decide +kernel

end AustrianLawLean.KtnStrG.Einreihung

import AustrianLawLean.GmbHG.AuslaendischeGesellschaften107
import AustrianLawLean.AktG.GruenderFirma

/-!
# Inländische Zweigniederlassungen ausländischer Aktiengesellschaften (§ 254 AktG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 254 (`NOR40130160`), seit 1. August 2011. Die Vorfassung `NOR40070182` (Stand 31. Juli 2011) verwies in Abs 4 auf § 10 Abs 3 statt § 10 Abs 4; sie ist nicht gerechnet, davor antwortet das Modul nicht (`none`).

Zitate:
* **§ 254 AktG:**
  * § 254 Abs 1: „Liegt der Sitz einer Aktiengesellschaft im Ausland, so ist die Gesellschaft durch den Vorstand zur Eintragung in das Firmenbuch anzumelden, wenn sie eine inländische Zweigniederlassung hat.“
  * § 254 Abs 2 Satz 1: „Gesellschaften, deren Personalstatut (§ 10 des IPR-Gesetzes, BGBl. Nr. 304/1978) nicht das Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über die Schaffung eines Europäischen Wirtschaftsraumes, BGBl. Nr. 909/1993, ist, haben für den gesamten Geschäftsbetrieb der Zweigniederlassung mindestens eine Person zu bestellen, die zur ständigen gerichtlichen und außergerichtlichen Vertretung der Gesellschaft befugt ist und ihren gewöhnlichen Aufenthalt im Inland hat; eine Beschränkung des Umfangs ihrer Vertretungsmacht ist Dritten gegenüber unwirksam.“
  * § 254 Abs 2 Satz 2: „Die Vertretungsbefugnis kann jedoch an mehrere Personen gemeinschaftlich erteilt werden (Gesamtvertretung).“
  * § 254 Abs 2 Satz 3: „Gesellschaften, deren Personalstatut das Recht eines Mitgliedstaats der Europäischen Union oder des Europäischen Wirtschaftsraums ist, können einen solchen ständigen Vertreter bestellen.“
  * § 254 Abs 3: „Die Vorstandsmitglieder der Gesellschaft haben ihre Namensunterschrift zur Aufbewahrung beim Gericht zu zeichnen; wird ein ständiger Vertreter gemäß Abs. 2 bestellt, so hat auch dieser seine Namensunterschrift zur Aufbewahrung beim Gericht zu zeichnen.“
  * § 254 Abs 4 Satz 1: „Für die Anmeldung gilt § 12 Abs. 2 UGB.“
  * § 254 Abs 4 Satz 2: „In die Anmeldung sind überdies die in § 10 Abs. 4, §§ 17, 18 zweiter Satz vorgesehenen Festsetzungen aufzunehmen.“
  * § 254 Abs 4 Satz 3: „Der Anmeldung sind die Satzung in der geltenden Fassung in öffentlich beglaubigter Abschrift und, sofern die Satzung nicht in deutscher Sprache erstellt ist, eine beglaubigte Übersetzung in deutscher Sprache beizufügen.“
  * § 254 Abs 5 Satz 1: „In das Firmenbuch einzutragen sind neben den in § 12 Abs. 3 UGB geforderten auch die Angaben gemäß § 32 und gemäß §§ 3 und 5 FBG mit Ausnahme der Angaben über die Aufsichtsratsmitglieder.“
  * § 254 Abs 5 Satz 2: „Ist gemäß Abs. 2 ein ständiger Vertreter bestellt, so sind der Name, das Geburtsdatum und die für Zustellungen maßgebliche inländische Geschäftsanschrift dieses Vertreters sowie der Beginn und die Art (Einzel- oder Gesamtvertretung) seiner Vertretungsbefugnis einzutragen.“
  * § 254 Abs 6 Satz 1: „Die Eröffnung oder die Abweisung eines Insolvenz- oder ähnlichen Verfahrens über das Vermögen der Gesellschaft sowie Änderungen der Satzung sind zur Eintragung in das Firmenbuch anzumelden.“
  * § 254 Abs 6 Satz 2: „Für die Anmeldung der Satzungsänderung gilt § 148 Abs. 1 und 2 sinngemäß, soweit nicht das ausländische Recht Abweichungen notwendig macht.“
  * § 254 Abs 7 Satz 1: „Für Anmeldungen zur Eintragung in das Firmenbuch, ausgenommen die Anmeldung gemäß Abs. 1, ist neben dem Vorstand auch der ständige Vertreter gemäß Abs. 2 befugt.“
  * § 254 Abs 7 Satz 2: „Im übrigen gilt § 12 Abs. 4 UGB.“
  * § 254 Abs 8: „Die Abwicklung der Geschäfte der inländischen Zweigniederlassung hat unter sinngemäßer Anwendung der Bestimmungen über die Abwicklung von Aktiengesellschaften zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz: Rechtssätze zu § 254 (0); Suchworte ‚Zweigniederlassung ausländische Gesellschaft ständiger Vertreter‘ in Rechtssätzen (0) und Entscheidungstexten (6). VwGH und VfGH: nicht abgefragt.

* OGH 6 Ob 232/24x (28. Jänner 2026, gelesen) betrifft die inländische Zweigniederlassung einer ausländischen GmbH (§ 107 GmbHG, §§ 11 und 12 UGB): Anmeldung und Musterzeichnungen sind nach österreichischem Recht öffentlich zu beglaubigen. Zu § 254 AktG selbst wurde nichts gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mitgliedstaat‘ (Abs 2 Satz 1 und 3):** Satz 1 nennt den ‚Vertragsstaat‘ des EWR-Abkommens, Satz 3 ‚Europäischen Wirtschaftsraum‘; gerechnet wird gleich (Personalstatut im EWR).
* **Gesamtvertretung (Abs 2 Satz 2):** Ob mehrere gemeinschaftlich Vertretende zugleich die Pflicht des Satzes 1 erfüllen, wie bei § 107 GmbHG, ist Lesart (`GmbHG.AuslaendischeGesellschaften107.LesartGesamt107`).

## Befunde

* **Anmeldung (`anmeldepflicht254`):** Hat eine Gesellschaft mit Sitz im Ausland eine Zweigniederlassung in Österreich (eine Filiale ohne eigene Rechtspersönlichkeit), muss der Vorstand sie zum Firmenbuch anmelden.
* **Vertreter im Inland (`bestellpflicht254`):** Nur Gesellschaften, deren Personalstatut (das Recht, nach dem sich die Gesellschaft als solche richtet) **nicht** aus der EU oder dem EWR stammt, **müssen** eine Person mit gewöhnlichem Aufenthalt in Österreich als ständigen Vertreter bestellen. Gesellschaften aus der EU und dem EWR **können** das.
* **Wie bei der GmbH:** Abs 2 ist wortgleich mit § 107 Abs 2 GmbHG; das Ergebnis ist dasselbe (`bestellpflicht254_wie_107`).
* **Beschränkung (`beschraenkung254`):** Dritten gegenüber wirkt eine Beschränkung der Vertretungsmacht nicht.

**Annahmen:** (1) Die Rechtsprechung des EuGH zur Niederlassungsfreiheit trifft keine konkrete Stelle dieses Paragraphen und ist nicht gerechnet. (2) Das Personalstatut ist Eingabe (§ 10 IPRG).

## Nicht modelliert

* @nicht-modelliert p254/abs4/satz1: Verweis auf § 12 Abs 2 UGB für die Anmeldung; die Firmenbuchführung steht in den Modulen zum UGB.
* @nicht-modelliert p254/abs4/satz2: Aufnahme der Festsetzungen nach § 10 Abs 4, §§ 17 und 18 zweiter Satz; Verweis ohne eigene Voraussetzung.
* @nicht-modelliert p254/abs5/satz1: Eintragung der Angaben nach § 12 Abs 3 UGB, § 32 und §§ 3, 5 FBG; Aufzählung durch Verweis.
* @nicht-modelliert p254/abs7/satz2: Verweis auf § 12 Abs 4 UGB.
* @nicht-modelliert p254/abs8: Abwicklung der Geschäfte der Zweigniederlassung sinngemäß wie bei Aktiengesellschaften; Verweis ohne eigene Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 254 AktG | `bestellpflicht254_wie_107`, `anmeldebefugnis254_beispiele`, `vertreterangaben254_beispiele`

namespace AustrianLawLean.AktG.Zweigniederlassung254

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit)
open AustrianLawLean.GmbHG.AuslaendischeGesellschaften107 (Personalstatut107 Vertretung107 Beschraenkung107 LesartGesamt107 bestellpflichtNach107
  bestellpflicht107 beschraenkung107)

/-- Inkrafttreten der heutigen Fassung. -/
def ab254 : Datum := ⟨2011, 8, 1⟩

/-- **§ 254 Abs 1:** Ist die Gesellschaft mit Sitz im Ausland zum Firmenbuch anzumelden? Mit inländischer Zweigniederlassung ja (durch den Vorstand).
    * @key p254/abs1 -/
def anmeldepflicht254 (tag : Datum) (sitzImAusland inlaendischeZweigniederlassung : Bool) : Option Ausgang :=
  seit ab254 tag (if sitzImAusland && inlaendischeZweigniederlassung then .besteht else .nichtGeregelt)

/-- **§ 254 Abs 2 Satz 1 bis 3:** Muss ein ständiger Vertreter mit gewöhnlichem Aufenthalt im Inland bestellt werden, und ist die Vertretung ausreichend?
    Dieselbe Rechnung wie nach § 107 Abs 2 GmbHG (wortgleich); außerhalb von EU und EWR Pflicht, sonst sagt der Text nur ‚können‘.
    * @key p254/abs2/satz1
    * @key p254/abs2/satz2
    * @key p254/abs2/satz3 -/
def bestellpflicht254 (tag : Datum) (p : Personalstatut107) (v : Vertretung107) : Option Ausgang :=
  (bestellpflicht107 p v).bind (seit ab254 tag)

/-- **§ 254 Abs 2 Satz 1 letzter Halbsatz:** Wirkt eine Beschränkung der Vertretungsmacht gegenüber Dritten? Wie § 107 Abs 2 GmbHG (`beschraenkung107`).
    * @key p254/abs2/satz1 -/
def beschraenkung254 (tag : Datum) (p : Personalstatut107) (b : Beschraenkung107) : Option Ausgang :=
  seit ab254 tag (beschraenkung107 p b)

/-- **§ 254 Abs 3:** Wessen Namensunterschrift ist zu zeichnen? Die der Vorstandsmitglieder und, wenn bestellt, des ständigen Vertreters.
    * @key p254/abs3 -/
structure Zeichnung254 where
  vorstand : Ausgang
  vertreter : Ausgang
  deriving DecidableEq, Repr

/-- **§ 254 Abs 3:** Die Zeichnungspflichten.
    * @key p254/abs3 -/
def zeichnung254 (tag : Datum) (vertreterBestellt : Bool) : Option Zeichnung254 :=
  seit ab254 tag ⟨.besteht, if vertreterBestellt then .besteht else .nichtGeregelt⟩

/-- **§ 254 Abs 4 Satz 3:** Ist die Satzung richtig beigefügt? In der geltenden Fassung in öffentlich beglaubigter Abschrift und, wenn sie nicht deutsch
    ist, mit beglaubigter Übersetzung.
    * @key p254/abs4/satz3 -/
def satzungBeigefuegt254 (tag : Datum) (beglaubigteAbschrift deutsch beglaubigteUebersetzung : Bool) : Option Ausgang :=
  seit ab254 tag (notwendigeBedingung (Wertung.ofBool (beglaubigteAbschrift && (deutsch || beglaubigteUebersetzung))))

/-- Angaben zum ständigen Vertreter. -/
inductive Vertreterangabe254 where
  | name
  | geburtsdatum
  | zustellanschrift
  | beginn
  | art
  deriving DecidableEq, Repr

/-- **§ 254 Abs 5 Satz 2:** Die fehlenden Angaben zu einem bestellten ständigen Vertreter; ohne Bestellung ist nichts einzutragen.
    * @key p254/abs5/satz2 -/
def fehlendeVertreterangaben254 (tag : Datum) (bestellt : Bool) (eingetragen : List Vertreterangabe254) : Option (List Vertreterangabe254) :=
  seit ab254 tag (if bestellt then
    [Vertreterangabe254.name, .geburtsdatum, .zustellanschrift, .beginn, .art].filter (fun a => !eingetragen.contains a) else [])

/-- **§ 254 Abs 6 Satz 1:** Ist das Ereignis anzumelden? Eröffnung oder Abweisung eines Insolvenz- oder ähnlichen Verfahrens (`insolvenzOderAehnlich`)
    und Satzungsänderungen.
    * @key p254/abs6/satz1 -/
def anmeldepflichtAbs6_254 (tag : Datum) (insolvenzEreignisOderAehnlich : Wertung) (satzungsaenderung : Bool) : Option Wertung :=
  seit ab254 tag (if satzungsaenderung then .ja else insolvenzEreignisOderAehnlich)

/-- **§ 254 Abs 6 Satz 2:** Gilt § 148 Abs 1 und 2 für die Anmeldung der Satzungsänderung? Sinngemäß, soweit nicht das ausländische Recht Abweichungen
    notwendig macht (Wertung).
    * @key p254/abs6/satz2 -/
def verweis148_254 (tag : Datum) (abweichungNotwendig : Wertung) : Option Ausgang :=
  seit ab254 tag (match abweichungNotwendig with | .nein => .besteht | .ja => .nichtGeregelt | .offen => .offen)

/-- Wer eine Anmeldung vornimmt. -/
inductive Anmelder254 where
  | vorstand
  | staendigerVertreter
  | andere
  deriving DecidableEq, Repr

/-- **§ 254 Abs 7 Satz 1:** Wer darf anmelden? Bei anderen Anmeldungen als der nach Abs 1 neben dem Vorstand auch der ständige Vertreter; bei der nach
    Abs 1 nennt Abs 1 nur den Vorstand.
    * @key p254/abs1
    * @key p254/abs7/satz1 -/
def anmeldebefugt254 (tag : Datum) (nachAbs1 : Bool) (a : Anmelder254) : Option Ausgang :=
  seit ab254 tag (match a with
    | .vorstand => .besteht
    | .staendigerVertreter => if nachAbs1 then .nichtGeregelt else .besteht
    | .andere => .nichtGeregelt)

/-! ## Sätze -/

/-- Mit Sitz im Ausland und Zweigniederlassung anzumelden; vor dem 1. August 2011 keine Antwort. -/
theorem anmeldepflicht254_beispiele :
    anmeldepflicht254 ⟨2026, 1, 1⟩ true true = some .besteht ∧ anmeldepflicht254 ⟨2026, 1, 1⟩ false true = some .nichtGeregelt ∧
      anmeldepflicht254 ⟨2026, 1, 1⟩ true false = some .nichtGeregelt ∧ anmeldepflicht254 ⟨2011, 7, 31⟩ true true = none := by decide

/-- Wortgleich mit § 107 Abs 2 GmbHG: für jeden Sachverhalt dasselbe Ergebnis (ab 1. August 2011). -/
theorem bestellpflicht254_wie_107 (p : Personalstatut107) (v : Vertretung107) :
    bestellpflicht254 ⟨2026, 1, 1⟩ p v = bestellpflicht107 p v := by
  unfold bestellpflicht254
  cases bestellpflicht107 p v <;> rfl

/-- Die Pflicht besteht außerhalb von EU und EWR, für EU und EWR sagt der Text nur ‚können‘. -/
theorem bestellpflicht254_beispiele :
    bestellpflicht254 ⟨2026, 1, 1⟩ .drittstaat GmbHG.AuslaendischeGesellschaften107.musterEinzel107 =
      bestellpflicht107 .drittstaat GmbHG.AuslaendischeGesellschaften107.musterEinzel107 ∧
      bestellpflicht254 ⟨2026, 1, 1⟩ .euEwr GmbHG.AuslaendischeGesellschaften107.musterEinzel107 = some .nichtGeregelt := by decide

/-- Zeichnung, Satzung mit Übersetzung, Anmelder. -/
theorem anmeldebefugnis254_beispiele :
    anmeldebefugt254 ⟨2026, 1, 1⟩ true .vorstand = some .besteht ∧ anmeldebefugt254 ⟨2026, 1, 1⟩ true .staendigerVertreter = some .nichtGeregelt ∧
      anmeldebefugt254 ⟨2026, 1, 1⟩ false .staendigerVertreter = some .besteht ∧ anmeldebefugt254 ⟨2026, 1, 1⟩ false .andere = some .nichtGeregelt ∧
      zeichnung254 ⟨2026, 1, 1⟩ false = some ⟨.besteht, .nichtGeregelt⟩ ∧ zeichnung254 ⟨2026, 1, 1⟩ true = some ⟨.besteht, .besteht⟩ ∧
      satzungBeigefuegt254 ⟨2026, 1, 1⟩ true true false = some .nichtGeregelt ∧ satzungBeigefuegt254 ⟨2026, 1, 1⟩ true false false = some .ausgeschlossen ∧
      satzungBeigefuegt254 ⟨2026, 1, 1⟩ true false true = some .nichtGeregelt ∧ satzungBeigefuegt254 ⟨2026, 1, 1⟩ false true true = some .ausgeschlossen := by decide

/-- Angaben zum Vertreter; Insolvenz, Satzungsänderung und Vorbehalt des ausländischen Rechts. -/
theorem vertreterangaben254_beispiele :
    fehlendeVertreterangaben254 ⟨2026, 1, 1⟩ true [.name, .geburtsdatum, .beginn] = some [.zustellanschrift, .art] ∧
      fehlendeVertreterangaben254 ⟨2026, 1, 1⟩ false [] = some [] ∧
      anmeldepflichtAbs6_254 ⟨2026, 1, 1⟩ .nein false = some .nein ∧ anmeldepflichtAbs6_254 ⟨2026, 1, 1⟩ .nein true = some .ja ∧
      anmeldepflichtAbs6_254 ⟨2026, 1, 1⟩ .offen false = some .offen ∧ verweis148_254 ⟨2026, 1, 1⟩ .nein = some .besteht ∧
      verweis148_254 ⟨2026, 1, 1⟩ .ja = some .nichtGeregelt ∧ verweis148_254 ⟨2026, 1, 1⟩ .offen = some .offen ∧
      beschraenkung254 ⟨2026, 1, 1⟩ .drittstaat .umfang = some .ausgeschlossen := by decide

/-- Die heutige Fassung gilt ab 1. August 2011; ohne jede Angabe fehlen alle fünf zum Vertreter. -/
theorem stichtag254_grenzen :
    anmeldepflicht254 ⟨2011, 8, 1⟩ true true = some .besteht ∧
      fehlendeVertreterangaben254 ⟨2026, 1, 1⟩ true [] = some [.name, .geburtsdatum, .zustellanschrift, .beginn, .art] := by decide

end AustrianLawLean.AktG.Zweigniederlassung254

import AustrianLawLean.FSG.Klassen
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Fahrlehrer werden und bleiben (§§ 116 bis 118 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 116 (`NOR40279601`), § 117 (`NOR40277056`), § 118 (`NOR40251926`).

* **Zwei Berufe:** Fahrlehrer geben Fahrstunden. Fahrschullehrer dürfen auch Theorie unterrichten; sie brauchen Matura oder zwei Jahre Praxis und ein Modul mehr.
* **Ausbildung:** sechs Module, dazwischen eine Testprüfung. Wer sie besteht, darf als Fahrlehrassistent mindestens 160 Einheiten unterrichten.
* **Prüfung:** höchstens fünf Antritte, dazwischen je ein Monat. Danach sind zwei Jahre Pause.
* **Vom Bundesheer:** Heeresfahrlehrer bekommen die zivile Berechtigung ohne neue Ausbildung, wenn sie binnen eines Jahres nach dem Ausscheiden darum ansuchen. Heeresfahrschullehrer brauchen dazu noch ein Modul.
* **Weiterbildung:** 16 Einheiten in vier Jahren, sonst darf man nicht mehr unterrichten.
* **Ausweis:** Fahrlehrer haben ihn in der Fahrstunde mit. Direkt nach der Prüfung genügt vier Wochen lang die Bestätigung.
* **Seit wann:** Die Ausbildung in Modulen steht seit 1. Jänner 2024 im Gesetz. § 116 gilt in dieser Fassung seit 30. Juli 2026; seither ist klargestellt, dass nur Fahrschullehrer ihre Berechtigung behalten, wenn der Führerschein aus gesundheitlichen Gründen entzogen ist. § 117 gilt seit 24. April 2026, § 118 seit 1. Jänner 2024. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §118` 2 Treffer, beide gelesen; `§116` 24 und `§117` 31, alle gelesen. OGH und VfGH keine. Bis Ende 2023 stand die Fahrlehrerberechtigung in § 117.

* **VwGH 92/11/0032, 30. 6. 1992** (`ECLI:AT:VWGH:1992:1992110032.X01`): Verliert ein Fahrlehrer den Führerschein, verliert er auch die Fahrlehrerberechtigung, auch bei Krankheit. Der Fahrschullehrer kann noch Theorie unterrichten.
* **VwGH 93/11/0101, 28. 9. 1993** (`ECLI:AT:VWGH:1993:1993110101.X01`): Nach einem Alkoholdelikt am Steuer ist die Vertrauenswürdigkeit nach § 109 »nicht mehr gegeben«.
* **VwGH 2000/11/0288, 4. 7. 2002** (`ECLI:AT:VWGH:2002:2000110288.X01`): Der Entzug ist »keine Strafe, sondern eine Maßnahme zum Schutze anderer Personen«. Er braucht einen aktuellen Grund.
* **VwGH 89/11/0096, 30. 1. 1990** (`ECLI:AT:VWGH:1990:1989110096.X03`): Die Berechtigung für die Gruppe F umfasst die für B nicht.

## Zweifel

* **Vier Jahre Weiterbildung:** Das Gesetz sagt nicht, ab wann sie laufen. Das Modell prüft nur einen schon abgelaufenen Zeitraum.
* **Ein Monat Pause:** Das Modell lässt den neuen Antritt erst am Tag nach Ablauf des Monats zu, ebenso bei zwei Wochen und zwei Jahren.
* **Theorie, die sechs Monate zählt:** Nach § 118 Abs 6 wird sie bei Wiederholungen innerhalb dieser Zeit nicht noch einmal geprüft. Ob sie danach neu nötig ist und ob das auch für den ersten praktischen Antritt gilt, sagt das Gesetz nicht (`offen`).
* **Umfang für C1 und F:** Nach § 2 Abs 3 Z 4 FSG umfassen C1 und C auch F. § 116 Abs 6 nimmt das für Fahrlehrer nur bei „Klasse C oder Klasse D“ zurück und nennt C1 nicht (`offen`).
* **Antrag des Heeresfahrlehrers:** Endet das Jahr an einem freien Tag, sind die Tage danach bis zum nächsten Werktag `offen`, wie beim Heeresführerschein (`FSG.Heer22`).

## Nicht modelliert

* @nicht-modelliert 10011384/p116/abs2/s1: Präsenzunterricht und Eintrag in die Datenbank.
* @nicht-modelliert 10011384/p116/abs4: Ausbildung aus dem EWR. Die Regeln des § 109 gelten sinngemäß, siehe `KFG.Fahrschulbewilligung.hoechstensVerlangt`.
* @nicht-modelliert 10011384/p116/abs8/satz1: Zuständig ist die Behörde am Sitz der Ausbildungsstätte.
* @nicht-modelliert 10011384/p116/abs8/satz2: Freie Wahl der Ausbildungsstätte.
* @nicht-modelliert 10011384/p116/abs8/satz3: Wo man den Antrag stellt.
* @nicht-modelliert 10011384/p116/abs8/satz4: Eintrag des Antrags spätestens am nächsten Arbeitstag.
* @nicht-modelliert 10011384/p116/abs8/satz5: Mit dem Eintrag gilt der Antrag als eingelangt.
* @nicht-modelliert 10011384/p116/abs8/satz6: Prüfung der Voraussetzungen vor der Testprüfung.
* @nicht-modelliert 10011384/p116/abs8/satz7: Ohne Voraussetzungen keine Testprüfung.
* @nicht-modelliert 10011384/p116/abs8a/satz1: Abfrage im Melderegister.
* @nicht-modelliert 10011384/p116/abs8a/satz2: Personenkennzeichen für die Datenbank.
* @nicht-modelliert 10011384/p116/abs8a/satz3: Zugriff auf das Führerscheinregister.
* @nicht-modelliert 10011384/p116/abs9/satz2: Eintrag der Weiterbildung.
* @nicht-modelliert 10011384/p116/abs9/satz4: Umfang des Kursangebots.
* @nicht-modelliert 10011384/p116/abs10/satz2: Nach dem Entzug ist der Ausweis sofort abzugeben.
* @nicht-modelliert 10011384/p116/abs11/satz1: Ermächtigung der Ausbildungsstätten.
* @nicht-modelliert 10011384/p116/abs11/satz2: Anhörung der Interessenvertretungen.
* @nicht-modelliert 10011384/p116/abs12/satz1: Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z1: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z2: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z3: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z4/satz1: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z4/lita: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z4/litb: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/z4/litc: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p116/abs12/s1: Schluss der Verordnungsermächtigung.
* @nicht-modelliert 10011384/p117/abs1: Herstellung des Ausweises.
* @nicht-modelliert 10011384/p117/abs2/satz1: Auftrag zur Herstellung.
* @nicht-modelliert 10011384/p117/abs2/satz2: Der Ausweis nennt die Klassen.
* @nicht-modelliert 10011384/p117/abs3/satz2: Ohne Berechtigung ist der Ausweis abzuliefern.
* @nicht-modelliert 10011384/p117/abs4: Verordnung.
* @nicht-modelliert 10011384/p118/abs2: Die Prüfung hat einen theoretischen und einen praktischen Teil.
* @nicht-modelliert 10011384/p118/abs3/satz1: Die Theorie wird mündlich geprüft.
* @nicht-modelliert 10011384/p118/abs3/satz2: Was die Theorie umfasst.
* @nicht-modelliert 10011384/p118/abs5/satz2: Was die praktische Prüfung umfasst.
* @nicht-modelliert 10011384/p118/abs6/satz1: Die Prüfer geben das Ergebnis bekannt.
* @nicht-modelliert 10011384/p118/abs6/satz2: Sie begründen ein negatives Ergebnis.
* @nicht-modelliert 10011384/p118/abs7: Verordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 116 bis 118 KFG: Fahrlehrer und Fahrschullehrer (Ausbildung in Modulen, Prüfung, Wiederholung, Weiterbildung, Ausweis, Wechsel vom Bundesheer) | `fahrlehrer_module`, `fahrlehrer_vom_heer`, `fahrlehrer_pruefung_wiederholen`, `fahrlehrer_weiterbildung`, `fahrlehrer_ausweis`

namespace AustrianLawLean.KFG.Fahrlehrer

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open FSG.Klassen (Klasse)

/-! ### Ausbildung (§ 116 Abs 1 bis 3) -/

/-- Die Teile der Ausbildung nach § 116 Abs 2 und 3. -/
inductive Modul where
  /-- Modul 1: theoretisches Basiswissen. -/
  | basiswissen
  /-- Modul 2: theoretisches Spezialwissen. -/
  | spezialwissen
  /-- Modul 3: praktische Ausbildung I. -/
  | praxisEins
  /-- Modul 4: Multiple-Choice-Prüfung. Danach ist man Fahrlehrassistent. -/
  | testpruefung
  /-- Modul 5: praktische Ausbildung II, mindestens 160 Unterrichtseinheiten als Fahrlehrassistent. -/
  | praxisZwei
  /-- Modul 6: theoretische Abschlussausbildung. -/
  | abschluss
  /-- Zusätzliches Modul für Fahrschullehrer. -/
  | fahrschullehrer
  deriving DecidableEq, Repr

/-- § 116 Abs 2: Darf man mit dem Modul beginnen? 1 bis 3 gleichzeitig, dann die Testprüfung, danach 5, 6 und das Modul für Fahrschullehrer gleichzeitig.
    * @key 10011384/p116/abs2/satz1
    * @key 10011384/p116/abs2/z1
    * @key 10011384/p116/abs2/z2
    * @key 10011384/p116/abs2/z3
    * @key 10011384/p116/abs2/z6 -/
def darfBeginnen (fertig : List Modul) (m : Modul) : Bool :=
  match m with
  | .basiswissen | .spezialwissen | .praxisEins => true
  | .testpruefung => [Modul.basiswissen, .spezialwissen, .praxisEins].all fertig.contains
  | .praxisZwei | .abschluss | .fahrschullehrer => fertig.contains .testpruefung

/-- § 116 Abs 2 Z 4: Ab wann darf man die nicht bestandene Testprüfung wiederholen? Nach zwei Wochen.
    * @key 10011384/p116/abs2/z4 -/
def testpruefungWiederAb (nichtBestanden : Datum) : Datum := nichtBestanden.plusTage 15

/-- § 116 Abs 2 Z 5: Ist die praktische Ausbildung II erfüllt? 160 Unterrichtseinheiten in höchstens vier Monaten; aus gutem Grund auch länger. `verlaengert`: Die Verlängerung ist gerechtfertigt.
    * @key 10011384/p116/abs2/z5 -/
def praxisZweiErfuellt (einheiten : Nat) (beginn ende : Datum) (verlaengert : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (160 ≤ einheiten))) (Wertung.oder (Wertung.ofBool (Datum.le ende (beginn.plusMonate 4))) verlaengert)

/-- § 116 Abs 1: Bekommt man die Fahrlehrberechtigung auf dem gewöhnlichen Weg, über die Module? Wer vom Bundesheer kommt (`heeresfahrlehrerWerden`) oder eine Ausbildung aus einem anderen EWR-Staat hat (Abs 4), kann sie auch anders bekommen. `fuehrerscheinUndPraxis`: Es liegen drei Jahre Lenkberechtigung, Fahrpraxis und höchstens eine Strafe wegen eines schweren Verstoßes vor (§ 109 Abs 1 lit g).
    * @key 10011384/p116/abs1/satz1
    * @key 10011384/p116/abs1/z1
    * @key 10011384/p116/abs1/z2
    * @key 10011384/p116/abs1/z3 -/
def fahrlehrerUeberModule (vertrauenswuerdig : Wertung) (fuehrerscheinUndPraxis : Bool) (fertig : List Modul) (lehrpruefung : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (fuehrerscheinUndPraxis && lehrpruefung && [Modul.basiswissen, .spezialwissen, .praxisEins, .testpruefung, .praxisZwei, .abschluss].all fertig.contains)) vertrauenswuerdig

/-- § 116 Abs 3: Welche Zusätze braucht ein Fahrschullehrer? Matura oder Praxis als Fahrlehrer: das ganze letzte Jahr und insgesamt zwei der letzten fünf Jahre. Dazu das eigene Modul.
    * @key 10011384/p116/abs3/satz1
    * @key 10011384/p116/abs3/z1
    * @key 10011384/p116/abs3/z2 -/
def fahrschullehrerZusatz (matura letztesJahrUnterrichtet : Bool) (monateInFuenfJahren : Nat) (fertig : List Modul) : Bool :=
  (matura || (letztesJahrUnterrichtet && decide (24 ≤ monateInFuenfJahren))) && fertig.contains .fahrschullehrer

/-! ### Umfang (§ 116 Abs 5 bis 7) -/

/-- § 116 Abs 6: Deckt die Fahrlehrberechtigung für `hat` auch den Unterricht in `will`? Es gelten die Einschlüsse des § 2 Abs 3 FSG, etwa A für A1 und A2 oder C für C1. Aber wer C oder D unterrichten darf, darf nicht schon deshalb auch B und F unterrichten; auch F umfasst B nicht (VwGH 89/11/0096). Bei C1 und F ist es offen (siehe Zweifel). `auchD`: Er hat auch die Berechtigung für D (zählt nur bei CE und DE).
    * @key 10011384/p116/abs6 -/
def umfasst (hat will : Klasse) (auchD : Bool) : Wertung :=
  match hat, will with
  | .C, .B | .C, .F | .D, .B | .D, .F => .nein
  | .C1, .F => .offen
  | _, _ => Wertung.ofBool (FSG.Klassen.umfasst hat will auchD)

/-- § 116 Abs 7: Sind Fahrpraxis und Ausbildung für eine weitere Klasse erfüllt? Die Lehrbefähigungsprüfung und die übrigen Voraussetzungen des Abs 1 Z 1 prüft diese Funktion nicht. Nötig sind ein Jahr Fahrpraxis mit der Klasse oder ein Lehrplanseminar, dazu die Module 2, 3 und 5. Die Testprüfung fällt weg.
    * @key 10011384/p116/abs7/satz1
    * @key 10011384/p116/abs7/z1
    * @key 10011384/p116/abs7/z2
    * @key 10011384/p116/abs7/s1 -/
def ausdehnungAusbildungErfuellt (einJahrGelenkt seminar : Bool) (fertig : List Modul) : Bool :=
  (einJahrGelenkt || seminar) && [Modul.spezialwissen, .praxisEins, .praxisZwei].all fertig.contains

/-- § 116 Abs 5: Hat der Heeresfahrlehrer die zivile Berechtigung rechtzeitig beantragt? Bis ein Jahr nach dem Ausscheiden aus der Fachverwendung; endet das Jahr an einem freien Tag, sind die Tage danach bis zum nächsten Werktag offen (siehe Zweifel). -/
def heeresfahrlehrerRechtzeitig (ausgeschieden antrag : Datum) : Wertung :=
  Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (ausgeschieden.plusJahre 1) antrag

/-- § 116 Abs 5: Bekommt ein Heeresfahrlehrer die zivile Berechtigung ohne die übrige Ausbildung? Er muss vertrauenswürdig sein und Führerschein und Fahrpraxis haben (Abs 1 Z 1), eine Dienstbestätigung vorlegen und den Antrag rechtzeitig stellen. `alsFahrschullehrer`: Er war Heeresfahrschullehrer und will auch Theorie unterrichten; dann braucht er noch das Ausbildungsmodul nach Abs 3 Z 2.
    * @key 10011384/p116/abs5 -/
def heeresfahrlehrerWerden (vertrauenswuerdig : Wertung) (fuehrerscheinUndPraxis dienstbestaetigung alsFahrschullehrer zusatzmodul : Bool) (ausgeschieden antrag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (fuehrerscheinUndPraxis && dienstbestaetigung && (!alsFahrschullehrer || zusatzmodul))) (Wertung.und vertrauenswuerdig (heeresfahrlehrerRechtzeitig ausgeschieden antrag))

/-! ### Lehrbefähigungsprüfung (§ 118) -/

/-- § 118 Abs 1 Satz 6: Lautet das Gutachten „fachlich befähigt“? Nur, wenn beide Prüfer das so sehen.
    * @key 10011384/p118/abs1/satz1
    * @key 10011384/p118/abs1/satz2
    * @key 10011384/p118/abs1/satz3
    * @key 10011384/p118/abs1/satz6 -/
def befaehigt (jurist techniker : Bool) : Bool := jurist && techniker

/-- § 118 Abs 1 Satz 4 und 5: Darf man am `heute` noch einmal antreten? Erst nach Ablauf eines Monats seit dem letzten Versuch, und höchstens viermal nach dem ersten. `versuche`: bisherige Antritte.
    * @key 10011384/p118/abs1/satz4
    * @key 10011384/p118/abs1/satz5 -/
def nochmalAntreten (versuche : Nat) (letzter heute : Datum) : Bool := decide (versuche < 5) && Datum.lt (letzter.plusMonate 1) heute

/-- § 118 Abs 1 Satz 7: Ab wann ist ein neuer Antrag möglich, wenn der alte wegen fehlender Lehrbefähigung abgelehnt oder zurückgezogen wurde? Nach zwei Jahren.
    * @key 10011384/p118/abs1/satz7 -/
def neuerAntragAb (beendet : Datum) : Datum := (beendet.plusJahre 2).plusTage 1

/-- § 118 Abs 5 Satz 1 und Abs 6 Satz 3: Darf man am `heute` zur praktischen Prüfung? Die theoretische muss bestanden sein. Nach mehr als sechs Monaten ist es offen (siehe Zweifel).
    * @key 10011384/p118/abs5/satz1
    * @key 10011384/p118/abs6/satz3 -/
def praktischePruefungMoeglich (theorieBestanden : Option Datum) (heute : Datum) : Wertung :=
  match theorieBestanden with
  | none => .nein
  | some t => if Datum.lt heute t then .nein else if Datum.le heute (t.plusMonate 6) then .ja else .offen

/-- Welche Berechtigung jemand hat oder will. -/
inductive Stufe where
  | keine
  | fahrlehrer
  | fahrschullehrer
  deriving DecidableEq, Repr

/-- § 118 Abs 3 Satz 3 und Abs 4: Ist ein Vortrag Teil der Prüfung? Nur für Fahrschullehrer, und nur einmal.
    * @key 10011384/p118/abs3/satz3
    * @key 10011384/p118/abs4/satz1
    * @key 10011384/p118/abs4/satz2 -/
def vortragNoetig (hat will : Stufe) (vortragSchonGehalten : Bool) : Bool := will == .fahrschullehrer && hat != .fahrschullehrer && !vortragSchonGehalten

/-! ### Im Beruf (§ 116 Abs 9 und 10, § 117) -/

/-- § 116 Abs 9 Satz 1 und 3: Darf man nach einem abgelaufenen Zeitraum von vier Jahren weiter unterrichten? Nur mit 16 Unterrichtseinheiten Weiterbildung darin.
    * @key 10011384/p116/abs9/satz1
    * @key 10011384/p116/abs9/satz3 -/
def weiterUnterrichten (einheitenInVierJahren : Nat) : Bool := decide (16 ≤ einheitenInVierJahren)

/-- § 116 Abs 10 Satz 1: Ist die Berechtigung zu entziehen? Fällt der Führerschein nur aus gesundheitlichen Gründen weg, behält der Fahrschullehrer seine Berechtigung (für die Theorie), der Fahrlehrer nicht.
    * @key 10011384/p116/abs10/satz1 -/
def berechtigungEntziehen (s : Stufe) (voraussetzungWeg nurGesundheit : Bool) : Bool :=
  s != .keine && voraussetzungWeg && !(s == .fahrschullehrer && nurGesundheit)

/-- Was der Fahrlehrer in der Fahrstunde mithat. -/
inductive Nachweis where
  | fahrlehrausweis
  /-- Bestätigung über die bestandene Lehrbefähigungsprüfung vom angegebenen Tag. -/
  | pruefungsbestaetigung (ausgestellt : Datum)
  /-- Bestätigung als Fahrlehrassistent (§ 116 Abs 2 Z 4). -/
  | assistentenbestaetigung
  | nichts
  deriving DecidableEq, Repr

/-- § 117 Abs 3 Satz 1 und § 118 Abs 6 Satz 4 und 5: Genügt der Nachweis bei einer Fahrstunde am `heute`? Die Bestätigung über die Prüfung gilt höchstens vier Wochen und nur, bis der Ausweis da ist. `ausweisSchonZugestellt`: Der Ausweis ist schon gekommen.
    * @key 10011384/p117/abs3/satz1
    * @key 10011384/p118/abs6/satz4
    * @key 10011384/p118/abs6/satz5 -/
def nachweisGenuegt (n : Nachweis) (istAssistent ausweisSchonZugestellt : Bool) (heute : Datum) : Bool :=
  match n with
  | .fahrlehrausweis => true
  | .pruefungsbestaetigung d => !ausweisSchonZugestellt && Datum.le heute (d.plusTage 28)
  | .assistentenbestaetigung => istAssistent
  | .nichts => false

/-! ### Sätze -/

/-- **Reihenfolge der Module:** Ohne Testprüfung gibt es keine Fahrstunden als Assistent. -/
theorem fahrlehrer_module :
    darfBeginnen [] .basiswissen = true ∧ darfBeginnen [] .spezialwissen = true ∧ darfBeginnen [] .praxisEins = true ∧ darfBeginnen [.basiswissen, .spezialwissen] .testpruefung = false ∧ darfBeginnen [.spezialwissen, .praxisEins] .testpruefung = false ∧
    darfBeginnen [.basiswissen, .praxisEins] .testpruefung = false ∧ darfBeginnen [.basiswissen, .spezialwissen, .praxisEins] .testpruefung = true ∧ darfBeginnen [.basiswissen, .spezialwissen, .praxisEins] .praxisZwei = false ∧
    [Modul.praxisZwei, .abschluss, .fahrschullehrer].all (darfBeginnen [.testpruefung]) = true := by decide

set_option maxRecDepth 20000 in
/-- **Praxis II:** 160 Einheiten in vier Monaten. Die Testprüfung geht nach zwei Wochen wieder. -/
theorem fahrlehrer_praxis :
    praxisZweiErfuellt 160 ⟨2027, 1, 11⟩ ⟨2027, 5, 11⟩ .nein = .ja ∧ praxisZweiErfuellt 159 ⟨2027, 1, 11⟩ ⟨2027, 5, 11⟩ .ja = .nein ∧ praxisZweiErfuellt 160 ⟨2027, 1, 11⟩ ⟨2027, 5, 12⟩ .nein = .nein ∧
    praxisZweiErfuellt 160 ⟨2027, 1, 11⟩ ⟨2027, 5, 12⟩ .offen = .offen ∧ testpruefungWiederAb ⟨2027, 1, 11⟩ = ⟨2027, 1, 26⟩ := by decide

/-- Alle sechs Module sind erledigt. -/
def alleModule : List Modul := [.basiswissen, .spezialwissen, .praxisEins, .testpruefung, .praxisZwei, .abschluss]

/-- **Berechtigung:** alle Module, Prüfung, Fahrpraxis und Vertrauenswürdigkeit. Fahrschullehrer brauchen Matura oder zwei Jahre Praxis und ein Modul mehr. -/
theorem fahrlehrer_berechtigung :
    fahrlehrerUeberModule .ja true alleModule true = .ja ∧ fahrlehrerUeberModule .ja true alleModule false = .nein ∧ fahrlehrerUeberModule .ja false alleModule true = .nein ∧ fahrlehrerUeberModule .nein true alleModule true = .nein ∧ fahrlehrerUeberModule .offen true alleModule true = .offen ∧
    alleModule.all (fun m => fahrlehrerUeberModule .ja true (alleModule.erase m) true == .nein) = true ∧
    fahrschullehrerZusatz true false 0 [.fahrschullehrer] = true ∧ fahrschullehrerZusatz false true 24 [.fahrschullehrer] = true ∧ fahrschullehrerZusatz false true 23 [.fahrschullehrer] = false ∧ fahrschullehrerZusatz false false 24 [.fahrschullehrer] = false ∧ fahrschullehrerZusatz true false 0 alleModule = false := by decide

/-- **Umfang:** Wer Lkw unterrichten darf, darf nicht automatisch auch Autofahren unterrichten. -/
theorem fahrlehrer_umfang :
    umfasst .C .B false = .nein ∧ umfasst .C .F false = .nein ∧ umfasst .D .B true = .nein ∧ umfasst .D .F true = .nein ∧ umfasst .F .B false = .nein ∧ umfasst .B .F false = .nein ∧ umfasst .D .C true = .nein ∧ umfasst .C1 .F false = .offen ∧
    [(Klasse.C, Klasse.C), (.B, .B), (.A, .A1), (.A, .A2), (.C, .C1), (.D, .D1), (.CE, .BE)].all (fun p => umfasst p.1 p.2 false == .ja) = true ∧ umfasst .A1 .A false = .nein ∧ umfasst .CE .DE false = .nein ∧ umfasst .CE .DE true = .ja ∧
    ausdehnungAusbildungErfuellt true false [.spezialwissen, .praxisEins, .praxisZwei] = true ∧ ausdehnungAusbildungErfuellt false true [.spezialwissen, .praxisEins, .praxisZwei] = true ∧ ausdehnungAusbildungErfuellt false false [.spezialwissen, .praxisEins, .praxisZwei] = false ∧
    ausdehnungAusbildungErfuellt true false [.spezialwissen, .praxisEins] = false ∧ ausdehnungAusbildungErfuellt true false [.spezialwissen, .praxisZwei] = false ∧ ausdehnungAusbildungErfuellt true false [.praxisEins, .praxisZwei] = false := by decide

/-- **Vom Bundesheer:** ein Jahr Zeit. Der 27. Juni 2027 ist ein Sonntag, daher ist der Montag danach offen und der Dienstag zu spät. Heeresfahrschullehrer brauchen noch das Ausbildungsmodul. -/
theorem fahrlehrer_vom_heer :
    heeresfahrlehrerRechtzeitig ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .ja ∧ heeresfahrlehrerRechtzeitig ⟨2026, 6, 30⟩ ⟨2027, 7, 1⟩ = .nein ∧
    heeresfahrlehrerRechtzeitig ⟨2026, 6, 27⟩ ⟨2027, 6, 27⟩ = .ja ∧ heeresfahrlehrerRechtzeitig ⟨2026, 6, 27⟩ ⟨2027, 6, 28⟩ = .offen ∧ heeresfahrlehrerRechtzeitig ⟨2026, 6, 27⟩ ⟨2027, 6, 29⟩ = .nein ∧
    heeresfahrlehrerWerden .ja true true false false ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .ja ∧ heeresfahrlehrerWerden .ja true true true false ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .nein ∧ heeresfahrlehrerWerden .ja true true true true ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .ja ∧
    heeresfahrlehrerWerden .ja false true false false ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .nein ∧ heeresfahrlehrerWerden .ja true false false false ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .nein ∧ heeresfahrlehrerWerden .nein true true false false ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = .nein ∧
    heeresfahrlehrerWerden .ja true true false false ⟨2026, 6, 30⟩ ⟨2027, 7, 1⟩ = .nein := by decide +kernel

set_option maxRecDepth 20000 in
/-- **Prüfung wiederholen:** nach einem Monat, insgesamt höchstens fünf Antritte. Nach einer Ablehnung ist zwei Jahre Pause. -/
theorem fahrlehrer_pruefung_wiederholen :
    nochmalAntreten 1 ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = false ∧ nochmalAntreten 1 ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = true ∧ nochmalAntreten 4 ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = true ∧ nochmalAntreten 5 ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = false ∧
    neuerAntragAb ⟨2027, 2, 10⟩ = ⟨2029, 2, 11⟩ ∧ befaehigt true true = true ∧ befaehigt true false = false ∧ befaehigt false true = false ∧
    praktischePruefungMoeglich none ⟨2027, 3, 10⟩ = .nein ∧ praktischePruefungMoeglich (some ⟨2027, 3, 10⟩) ⟨2027, 3, 10⟩ = .ja ∧ praktischePruefungMoeglich (some ⟨2027, 3, 10⟩) ⟨2027, 9, 10⟩ = .ja ∧ praktischePruefungMoeglich (some ⟨2027, 3, 10⟩) ⟨2027, 9, 11⟩ = .offen ∧ praktischePruefungMoeglich (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = .nein ∧
    vortragNoetig .fahrlehrer .fahrschullehrer false = true ∧ vortragNoetig .fahrlehrer .fahrschullehrer true = false ∧ vortragNoetig .fahrschullehrer .fahrschullehrer false = false ∧ vortragNoetig .keine .fahrlehrer false = false := by decide

/-- **Weiterbildung und Entzug:** 16 Einheiten in vier Jahren. Aus gesundheitlichen Gründen verliert nur der Fahrlehrer die Berechtigung. -/
theorem fahrlehrer_weiterbildung :
    weiterUnterrichten 16 = true ∧ weiterUnterrichten 15 = false ∧ berechtigungEntziehen .fahrlehrer true true = true ∧ berechtigungEntziehen .fahrschullehrer true true = false ∧ berechtigungEntziehen .fahrschullehrer true false = true ∧
    berechtigungEntziehen .fahrlehrer false false = false ∧ berechtigungEntziehen .keine true false = false := by decide

/-- **Ausweis:** Die Bestätigung über die Prüfung ersetzt ihn vier Wochen lang. -/
theorem fahrlehrer_ausweis :
    nachweisGenuegt .fahrlehrausweis false true ⟨2027, 3, 1⟩ = true ∧ nachweisGenuegt (.pruefungsbestaetigung ⟨2027, 3, 1⟩) false false ⟨2027, 3, 29⟩ = true ∧ nachweisGenuegt (.pruefungsbestaetigung ⟨2027, 3, 1⟩) false false ⟨2027, 3, 30⟩ = false ∧
    nachweisGenuegt (.pruefungsbestaetigung ⟨2027, 3, 1⟩) false true ⟨2027, 3, 10⟩ = false ∧ nachweisGenuegt .assistentenbestaetigung true false ⟨2027, 3, 1⟩ = true ∧ nachweisGenuegt .assistentenbestaetigung false false ⟨2027, 3, 1⟩ = false ∧ nachweisGenuegt .nichts false false ⟨2027, 3, 1⟩ = false := by decide

end AustrianLawLean.KFG.Fahrlehrer

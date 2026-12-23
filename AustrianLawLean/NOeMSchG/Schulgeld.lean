import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Musikschulgesetz 2000: Schulgeld, erhöhtes Schulgeld und Ermäßigung (§ 6 NÖ MSchG 2000)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Niederösterreich, Gesamte Rechtsvorschrift vom 23. Dezember 2026 (NÖ Musikschulgesetz 2000,
Gesetzesnummer `20000771`, Gliederungszahl 5200-0). § 6 steht im RIS in der Fassung ab 18. November 2020 (Dokumentnummer
`LNO40052019`, LGBl Nr 90/2020). Die Fassung vom 1. Jänner 2015 bis 17. November 2020 (Dokumentnummer `LNO40007245`, RIS-Abfrage vom
23. Dezember 2026) sagte in Abs 3 „Für die eigenberechtigten Personen, die über ein eigenes Einkommen verfügen, und für Personen, die
außerhalb des Gebietes des Musikschulerhalters den Hauptwohnsitz haben, kann …“; Abs 4 war gleich. Vor dem 1. Jänner 2015 ist nichts
geprüft. Das Modell unterscheidet die drei Stände (`NOeFassung`).
Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 23. Dezember 2026, CC BY 4.0.

Zitate (Wortlaut der Fassung ab 18. November 2020):
* **§ 6 Abs 1 NÖ MSchG 2000:** „Für den Unterricht in der Musikschule ist vom Musikschulerhalter Schulgeld einzuheben.“
* **§ 6 Abs 2 NÖ MSchG 2000:** „Die Höhe des Schulgeldes ist durch den Schulerhalter zu regeln, wobei ein Betrag festzusetzen ist, der unter Berücksichtigung der vom Land Niederösterreich gewährten Förderung und des vom Erhalter der Musikschule zu leistenden Beitrages einen kostendeckenden Betrieb ermöglicht.“
* **§ 6 Abs 3 NÖ MSchG 2000:** „Für Personen, welche volljährig und entscheidungsfähig sind und über ein eigenes Einkommen verfügen, und für Personen, die außerhalb des Gebietes des Musikschulerhalters den Hauptwohnsitz haben, kann vom Musikschulerhalter ein erhöhtes Schulgeld festgelegt werden.“
* **§ 6 Abs 4 NÖ MSchG 2000:** „Ermäßigungen aus sozialen Gründen sowie für besonders förderungswürdige Schüler sind bis zu 50 % des vom Musikschulerhalter festgelegten Schulgeldes zulässig.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **Zwei Gruppen in Abs 3:** Die beiden Personenkreise stehen nebeneinander („für Personen … und für Personen …“). Das Modell liest
  sie als Alternativen: jede Gruppe für sich genügt.
* **Eigenberechtigt gleich volljährig und entscheidungsfähig:** Für die Fassung 2015 bis 2020 wird „eigenberechtigt“ als dieselbe
  Voraussetzung gelesen.
* **Erlass ist keine Ermäßigung:** Abs 4 nennt „Ermäßigungen“ bis zur Hälfte. Ob ein Erlass (100 %) und ein Abzug über der Hälfte
  nach Abs 4 zulässig sind, sagt der Wortlaut nicht. Das Modell führt einen Abzug über der Hälfte als ‚nein‘ (nach Abs 4 nicht gedeckt)
  und einen vollen Erlass als ‚offen‘, außer wenn keiner der beiden Gründe vorliegt (dann ‚nein‘). Die Gegenseite: § 13 Abs 3 Z 4 spricht von „kein Schulgeld“ bei Ergänzungsfächern.
* **Grenze in ganzen Cent:** „bis zu 50 %“ ist eine Obergrenze. Bei einem ungeraden Cent-Betrag wird abgerundet, damit die Grenze nicht
  überschritten wird (`ermaessigungHoechstCent`).
* **Befugnis, keine Pflicht:** „kann … festgelegt werden“ gibt die Befugnis zum erhöhten Schulgeld. Das Modell sagt nur, ob der
  Personenkreis vom Wortlaut erfasst ist (`erhoehungWortlautErfasst`).
* **Befristung der Förderung:** Die §§ 12 und 13 stehen im RIS mit einem Fassungszeitraum bis 31. Dezember 2026. Das betrifft nicht das
  Schulgeld nach § 6, ist aber für den Stand der Förderung zu beachten.

Nicht modelliert: Aufnahme und Abmeldung (§ 5; eine Abmeldung während des Schuljahres ist nur bei schwerer Krankheit, Wohnsitzwechsel oder
ähnlich schwerwiegenden Gründen zulässig: eine Wertung), Musikschulstatut (§ 8), Musikschulplan (§ 10), Musikschulbeirat (§ 11),
Förderung des Landes (§ 12 ff.; mit dem Schulgeld verknüpft).

## Geltungsbeginn

§ 6 Abs 3 und 4 in der Fassung ab 18. November 2020 (Abs 4 gleich seit 1. Jänner 2015, RIS). Das Modell unterscheidet die Stände
über `NOeFassung` und `erhoehungNachStichtag`: vor dem 1. Jänner 2015 `none`. Nach § 16 Abs 1 traten die Abschnitte I
und II am 1. September 1999 in Kraft; die früheren Fassungen vor 2015 sind nicht geprüft. Die Förderbestimmungen §§ 12 und 13
sind im RIS bis 31. Dezember 2026 befristet angegeben; das Schulgeld nach § 6 ist davon nicht berührt.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm „NÖ Musikschulgesetz 2000“ und „Musikschulgesetz 2000“): keine Treffer.
Die Lvwg-Suche setzt einen Standard ab 1. Jänner 2014. Die Lesarten sind daher Lesarten.

## Befunde

* **Abzug über der Hälfte ist nach Abs 4 nicht gedeckt (`ueber_haelfte_nicht_voll_nein`):** Ein Abzug über der Hälfte ist ‚nein‘,
  ein voller Erlass ist ‚offen‘ (Lesart), ohne jeden Grund ‚nein‘.
* **Vor dem 1. Jänner 2015 gibt das Modell keine Antwort (`vor2015_nicht_geregelt`):** ausgewiesen.

-/

-- Modultabelle: § 6 NÖ MSchG 2000 (Schulgeld, erhöhtes Schulgeld, Ermäßigung bis 50 %), Rechtsprechung: keine Treffer | `ermaessigung_hoechst_genau`

namespace AustrianLawLean.NOeMSchG.Schulgeld

open AustrianLawLean.Grundlagen.Wertung

/-- Die drei Stände des § 6 in dieser Datei. -/
inductive NOeFassung where
  /-- Vor dem 1. Jänner 2015: nicht geprüft. -/
  | vor2015
  /-- 1. Jänner 2015 bis 17. November 2020. -/
  | von2015bisNov2020
  /-- Ab 18. November 2020. -/
  | abNov2020
  deriving DecidableEq, Repr

/-- Die Tatsachen für den Personenkreis des Abs 3 (Eingaben ohne Voreinstellung). Ergebnis `true`: der Wortlaut erfasst die Person; ob das
    Schulgeld tatsächlich erhöht wird, entscheidet der Erhalter. -/
def erhoehungWortlautErfasst (volljaehrigEntscheidungsfaehig eigenesEinkommen auswaertsHauptwohnsitz : Bool) : Bool :=
  (volljaehrigEntscheidungsfaehig && eigenesEinkommen) || auswaertsHauptwohnsitz

/-- Erhöhtes Schulgeld nach der jeweiligen Fassung. Vor dem 1. Jänner 2015 `none` (nicht geprüft), sonst der Wortlaut.
    Lesart: „eigenberechtigt“ in der Fassung 2015 bis 2020 ist dieselbe Voraussetzung. -/
def erhoehungNachStichtag (stichtagFassung : NOeFassung) (v e a : Bool) : Option Bool :=
  match stichtagFassung with
  | .vor2015 => none
  | .von2015bisNov2020 => some (erhoehungWortlautErfasst v e a)
  | .abNov2020 => some (erhoehungWortlautErfasst v e a)

/-- Vor dem 1. Jänner 2015 gibt das Modell kein Ergebnis aus (ausgewiesen: nicht geprüft, nicht `nein`). -/
theorem vor2015_nicht_geregelt (v e a : Bool) : erhoehungNachStichtag .vor2015 v e a = none := rfl

/-- Wer nicht volljährig oder nicht entscheidungsfähig ist und den Hauptwohnsitz im Gebiet des Erhalters hat, fällt nicht unter den Wortlaut, auch mit eigenem Einkommen
    (ausgewiesen: Auswertung des Falls). -/
theorem ohne_volljaehrigkeit_im_gebiet_nicht_erfasst (eigenesEinkommen : Bool) :
    erhoehungWortlautErfasst false eigenesEinkommen false = false := by
  simp [erhoehungWortlautErfasst]

/-- Für einen Hauptwohnsitz außerhalb des Gebietes ist das Ergebnis in beiden Fassungen gleich (die zweite Gruppe des Abs 3 war
    unverändert). -/
theorem auswaerts_zwei_fassungen_gleich (v e : Bool) :
    erhoehungNachStichtag .von2015bisNov2020 v e true = erhoehungNachStichtag .abNov2020 v e true := by
  simp [erhoehungNachStichtag]

/-- Beispiel: Eine volljährige Schülerin mit eigenem Einkommen fällt unter den Wortlaut. -/
example : erhoehungWortlautErfasst true true false = true := rfl

/-- Beispiel: Hauptwohnsitz außerhalb des Gebietes nach der heutigen Fassung: erfasst. -/
example : erhoehungNachStichtag .abNov2020 false false true = some true := rfl

/-- Obergrenze der Ermäßigung nach § 6 Abs 4: die Hälfte des Schulgeldes in ganzen Cent, abgerundet. -/
def ermaessigungHoechstCent (schulgeldCent : Nat) : Nat := schulgeldCent / 2

/-- „Bis zu 50 %“ genau: ein Abzug ist zulässig, wenn er höchstens die Hälfte des Schulgeldes ausmacht (Abzug mal 2 ist höchstens das
    Schulgeld). Es gibt keinen größeren zulässigen Abzug. -/
theorem ermaessigung_hoechst_genau (schulgeldCent abzugCent : Nat) :
    abzugCent ≤ ermaessigungHoechstCent schulgeldCent ↔ 2 * abzugCent ≤ schulgeldCent := by
  unfold ermaessigungHoechstCent
  omega

/-- Beispiel: Bei 1 000 Cent sind 500 Cent Abzug zulässig. -/
example : ermaessigungHoechstCent 1000 = 500 := rfl

/-- Beispiel mit ungeradem Betrag: Bei 5 Cent Schulgeld sind 2 Cent Abzug zulässig; 3 Cent wären mehr als die Hälfte. -/
example : ermaessigungHoechstCent 5 = 2 := rfl

/-- Ermäßigung nach § 6 Abs 4. Zwei getrennte Merkmale: der soziale Grund und die besondere Förderungswürdigkeit sind je eine Wertung
    (`sozial`, `foerderungswuerdig`), das Ergebnis ist ihr Oder. Bis zur Hälfte: Oder der beiden Wertungen. Über der Hälfte und kein voller
    Erlass: ‚nein‘ (nach Abs 4 nicht gedeckt). Voller Erlass (Abzug gleich Schulgeld): ‚offen‘ (Lesart, Dateikopf), ‚nein‘, wenn
    keiner der Gründe vorliegt. -/
def ermaessigungZulaessig (sozial foerderungswuerdig : Wertung) (abzugCent schulgeldCent : Nat) : Wertung :=
  if 2 * abzugCent ≤ schulgeldCent then AustrianLawLean.Grundlagen.Wertung.Wertung.oder sozial foerderungswuerdig
  else if abzugCent = schulgeldCent ∧ AustrianLawLean.Grundlagen.Wertung.Wertung.oder sozial foerderungswuerdig ≠ .nein then .offen
  else .nein

/-- Über der Hälfte und unter dem vollen Erlass ist die Ermäßigung nach Abs 4 nicht gedeckt (ausgewiesen: Auswertung des Falls). -/
theorem ueber_haelfte_nicht_voll_nein (s f : Wertung) (abzugCent schulgeldCent : Nat)
    (h1 : schulgeldCent < 2 * abzugCent) (h2 : abzugCent < schulgeldCent) :
    ermaessigungZulaessig s f abzugCent schulgeldCent = .nein := by
  have hn : ¬ (2 * abzugCent ≤ schulgeldCent) := Nat.not_le.mpr h1
  have hne : abzugCent ≠ schulgeldCent := Nat.ne_of_lt h2
  simp [ermaessigungZulaessig, hn, hne]

/-- Beispiel: Abzug 500 bei 1 000 Cent, ein Grund ‚ja‘: ‚ja‘. -/
example : ermaessigungZulaessig .ja .nein 500 1000 = .ja := rfl

/-- Beispiel: Abzug 501 bei 1 000 Cent: ‚nein‘. -/
example : ermaessigungZulaessig .ja .ja 501 1000 = .nein := rfl

/-- Beispiel: Ohne jeden Grund ist auch der volle Erlass nicht gedeckt. -/
example : ermaessigungZulaessig .nein .nein 1000 1000 = .nein := rfl

/-- Beispiel: Voller Erlass bei 1 000 Cent: ‚offen‘ (Lesart). -/
example : ermaessigungZulaessig .ja .ja 1000 1000 = .offen := rfl

end AustrianLawLean.NOeMSchG.Schulgeld

import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Fleischuntersuchungsgebührengesetz 2007: Valorisierung, Fälligkeit, Vorschuss und Strafen (§§ 2, 4, 5a, 10, 12)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20000848`, abgefragt am 30. und 31. Dezember 2026 (Stichtag 31. Dezember 2026).
Fassung: § 2 (`LST40029835`), § 4 (`LST40029836`), je ab 1. Oktober 2022, § 5a (`LST40013443`), ab 1. Jänner 2014,
§ 10 (`LST40012059`), § 12 (`LST40012061`), je ab 1. Jänner 2008, § 5 (`LST40029837`), ab 1. Oktober 2022, Gesetzesnummer 20000848.
Historisch: § 4 (`LST40013441`) bis 30. September 2022, § 5 (`LST40013442`) bis 30. September 2022, § 5a (`LST40012054`) bis 31. Dezember 2013.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 2 Abs 1 Stmk. Fleischuntersuchungsgebührengesetz 2007:** „Die Höhe der Gebühr ist, soweit diese nicht gemäß § 64 Abs. 4 LMSVG von der zuständigen Bundesministerin/dem zuständigen Bundesminister festgelegt wird, von der Landesregierung mit Verordnung festzulegen.“
* **§ 2 Abs 3 Satz 2:** „Ist dies nicht der Fall, verändern sich die Gebühren erst im Folgejahr bzw. in den Folgejahren in dem Maß, in dem diese Indexerhöhung einschließlich der Indexerhöhung für das folgende Jahr bzw. die folgenden Jahre mehr als 2 % beträgt.“
* **§ 4 Abs 1:** „Die Gebührenpflicht entsteht mit dem Ende der Untersuchung oder Kontrolle. Die Gebühr wird mit Ablauf eines Monats nach der Zustellung des Bescheides der Abgabenbehörde fällig.“
* **§ 5a Abs 1:** „Die Behörde kann der Unternehmerin/dem Unternehmer von Betrieben gemäß § 64 Abs. 4 LMSVG die Zahlung eines angemessenen Vorschusses vorschreiben, wenn der begründete Verdacht besteht, dass die Zahlung der Gebühr gefährdet ist.“
* **§ 10:** „Aufsichtsorgane, die ihre Verpflichtungen gemäß § 5 Abs. 1 und 2 verletzen, begehen eine Verwaltungsübertretung und sind mit Geldstrafe bis zu 7300 Euro zu bestrafen.“

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz gefunden: Abfragen im RIS vom 31. Dezember 2026 mit den Stichwörtern Fleischuntersuchungsgebühr,
Fleischuntersuchungsgebühren und Fleischuntersuchungsgebührengesetz (VwGH, nur Rechtssätze).

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Jänner 2008 (§ 13 Abs 1). § 4 Abs 1 in der geltenden Fassung seit dem 1. Oktober 2022, § 5a in der
geltenden Fassung seit dem 1. Jänner 2014. Die Hemmungen des Frühjahrs 2020 berühren die
Fristfunktion `zahlungRechtzeitig` nicht: Sie antwortet erst für Zustellungen ab dem 1. Oktober 2022. Abgabeverfahren über eine vor 2008 entstandene Gebührenpflicht laufen nach altem Recht (§ 12 Abs 2).

## Befunde

* **Die Gebühren steigen nur, wenn der Index um mehr als 2 % gestiegen ist, und dann gerundet auf volle 10 Cent (`angepasst`).**
  Kleine Beträge bleiben dadurch lange gleich: Ein Satz von 30 Cent bleibt bei jeder Erhöhung bis 16,66 % bei 30 Cent
  (`dreissig_cent_bleiben`). Die Verordnung darf Beträge auch neu festsetzen (§ 2 Abs 1); ob die Sätze 2026 aus dieser Regel
  folgen, ist nicht geprüft. Die Sätze 2026 für Rückstandsuntersuchungen in der Verordnung sind gegenüber 2025 gestiegen
  (etwa 0,20 auf 0,30 Euro), obwohl `angepasst` bei 3,3 % nichts änderte: Sie folgen also nicht allein dieser Regel.
* **Die Gebühr ist einen Monat nach der Zustellung des Bescheides fällig (`zahlungRechtzeitig`).** Das Ende rückt nach § 108 Abs 3 BAO
  auf den nächsten Werktag.
* **Ein Vorschuss ist nur bei Betrieben nach § 64 Abs 4 LMSVG möglich; bei zwei offenen monatlichen Vorschreibungen darf die
  Gefährdung angenommen werden (`darfVorschussVorschreiben`).**
* **Ob der Samstag ein „Werktag“ für den Nachweis des Vorschusses ist, bleibt offen (`nachweisRechtzeitig`).**

**Annahmen (Lesarten):** (1) Die Eingabe der Valorisierung ist die gesamte Erhöhung des Index seit der letzten Anpassung, in
Hundertstel Prozent. (2) Auf die Fälligkeit ist die BAO anzuwenden (§ 6). (3) Kaufmännisch runden heißt: ab 5 Cent aufwärts.

## Nicht modelliert

§ 1 (Gebührenpflicht dem Grunde nach), § 3 (Gebührenpflichtige), § 5 (Bemessung), § 5a Abs 2 Z 2 und 3 (Inhalt des Bescheides) und
Abs 3 (keine aufschiebende Wirkung), § 6 (Verfahren nach der BAO), § 7 (Fleischuntersuchungskasse), § 7a (Entschädigung der
Aufsichtsorgane durch Verordnung; die Valorisierung nach Abs 3 rechnet wie § 2 Abs 3), §§ 8, 9, 11, 12 Abs 1, 12a, 12b, 13, 14.

-/

-- Modultabelle: §§ 2, 4, 5a, 10 und 12 Steiermärkisches Fleischuntersuchungsgebührengesetz 2007 | `angepasst_volle_zehn`, `dreissig_cent_bleiben`, `vorschuss_nur_grossbetrieb`

namespace AustrianLawLean.StmkFleischUGG.Gesetz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeBao108)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Valorisierung nach § 2 Abs 3: Betrag in Cent, Erhöhung des Index seit der letzten Anpassung in Hundertstel Prozent.
Nur bei mehr als 2 % ändert sich der Betrag, gerundet auf volle 10 Cent. -/
def angepasst (betrag erhoehung : Nat) : Nat :=
  if erhoehung ≤ 200 then betrag
  else (betrag * (10000 + erhoehung) + 50000) / 100000 * 10

/-- Bis einschließlich 2 % ändert sich nichts. -/
theorem angepasst_bis_zwei_prozent (b e : Nat) (h : e ≤ 200) : angepasst b e = b := by
  simp [angepasst, h]

example : angepasst 3760 200 = 3760 := angepasst_bis_zwei_prozent _ _ (by decide)

/-- Ein geänderter Betrag ist ein Vielfaches von 10 Cent. -/
theorem angepasst_volle_zehn (b e : Nat) (h : 200 < e) : angepasst b e % 10 = 0 := by
  have : ¬ e ≤ 200 := by omega
  simp [angepasst, this]

example : angepasst 3760 201 % 10 = 0 := angepasst_volle_zehn _ _ (by decide)

/-- Ein Satz von 30 Cent bleibt bei jeder Erhöhung bis 16,66 % bei 30 Cent. -/
theorem dreissig_cent_bleiben (e : Nat) (h : e ≤ 1666) : angepasst 30 e = 30 := by
  unfold angepasst
  split <;> omega

example : angepasst 30 1666 = 30 := dreissig_cent_bleiben _ (by decide)

/-- Bei 16,67 % werden aus 30 Cent 40 Cent. -/
example : angepasst 30 1667 = 40 := by decide

/-- Bei 3,3 % ergeben sich aus den Beträgen 2025 (36,40, 13,70, 24,00 und 14,70 Euro) rechnerisch 37,60, 14,20, 24,80 und
15,20 Euro, die Beträge 2026. Der Indexwert ist nicht geprüft. -/
example : angepasst 3640 330 = 3760 ∧ angepasst 1370 330 = 1420 ∧ angepasst 2400 330 = 2480 ∧ angepasst 1470 330 = 1520 := by
  decide

/-- Das Gesetz gilt seit dem 1. Jänner 2008. -/
def gesetzGilt (stichtag : Datum) : Bool := Datum.le ⟨2008, 1, 1⟩ stichtag

/-- Letzter Tag für die Zahlung (§ 4 Abs 1): ein Monat nach der Zustellung des Bescheides, nach § 108 Abs 3 BAO verschoben. -/
def zahlungsFristEnde (zustellung : Datum) : Datum :=
  fristendeBao108 (Datum.plusMonate zustellung 1)

/-- Zahlung rechtzeitig nach § 4 Abs 1. Für Zustellungen vor dem 1. Oktober 2022 gilt die frühere Fassung: `offen`. -/
def zahlungRechtzeitig (zustellung zahlung : Datum) : Wertung :=
  if Datum.lt zustellung ⟨2022, 10, 1⟩ then .offen
  else if Datum.le zahlung (zahlungsFristEnde zustellung) then .ja
  else .nein

/-- Darf die Behörde einen Vorschuss vorschreiben (§ 5a Abs 1 und 2 Z 1)? `verdacht`: begründeter Verdacht, dass die Zahlung
gefährdet ist; `offeneVorschreibungen`: monatliche Gebührenvorschreibungen im Zahlungsverzug. Ein `ja` heißt „darf“, nicht „muss“. -/
def darfVorschussVorschreiben (stichtag : Datum) (betrieb64 : Bool) (verdacht : Wertung) (offeneVorschreibungen : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then .offen
  else if betrieb64 = false then .nein
  else if 2 ≤ offeneVorschreibungen then .ja
  else verdacht

/-- Am 1. Jänner 2026: ohne Betrieb nach § 64 Abs 4 LMSVG kein Vorschuss, auch bei Verdacht und Verzug. -/
theorem vorschuss_nur_grossbetrieb (v : Wertung) (n : Nat) :
    darfVorschussVorschreiben ⟨2026, 1, 1⟩ false v n = .nein := by
  simp [darfVorschussVorschreiben, Datum.lt]

example : darfVorschussVorschreiben ⟨2026, 1, 1⟩ false .ja 5 = .nein := vorschuss_nur_grossbetrieb _ _

/-- Der letzte Tag vor `tag`, der nicht nach `frei` ausscheidet (höchstens zehn Schritte). -/
def zurueck (frei : Datum → Bool) : Nat → Datum → Datum
  | 0, tag => Datum.ofTag (tag.toTag - 1)
  | n + 1, tag =>
      let v := Datum.ofTag (tag.toTag - 1)
      if frei v then zurueck frei n v else v

/-- Ist der Nachweis über den Vorschuss rechtzeitig erbracht, spätestens am letzten Werktag vor der Schlachtung (§ 5a Abs 1
Satz 2)? Ob der Samstag ein Werktag ist, bleibt offen: `ja` bis zum letzten Tag, der weder Samstag, Sonntag noch Feiertag ist,
`nein` nach dem letzten, der weder Sonntag noch Feiertag ist, dazwischen `offen`. Ohne Nachweis wird nicht untersucht. -/
def nachweisRechtzeitig (schlachtung nachweis : Datum) : Wertung :=
  let sonnFeier : Datum → Bool := fun d => decide (Datum.wochentag d = 6) || ARG.Feiertage.istFeiertag d
  let samstagSonnFeier : Datum → Bool := fun d => decide (Datum.wochentag d = 5) || sonnFeier d
  if Datum.lt schlachtung ⟨2014, 1, 1⟩ then .offen
  else if Datum.le nachweis (zurueck samstagSonnFeier 10 schlachtung) then .ja
  else if Datum.lt (zurueck sonnFeier 10 schlachtung) nachweis then .nein
  else .offen

/-- Ergebnis des § 10. -/
inductive Strafe where
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | hoechstens (cent : Nat)
  /-- Nicht dieser Tatbestand. -/
  | nichtDieserTatbestand
  /-- Vor 2008: anderes Gesetz. -/
  | frueheresRecht
  deriving DecidableEq, Repr

/-- Strafrahmen für ein Aufsichtsorgan, das seine Verpflichtungen nach § 5 Abs 1 (Protokoll) oder Abs 2 verletzt (§ 10). § 5
Abs 2 (Unterfertigung und Übergabe des Protokolls bis zum 10. des Folgemonats) ist seit 1. Oktober 2022 entfallen; für spätere
Taten zählt nur Abs 1. Lesart: „§ 5 Abs. 1 und 2“ erfasst die Verletzung jedes der beiden Absätze. -/
def strafrahmen (tat : Datum) (abs1Verletzt abs2Verletzt : Bool) : Strafe :=
  if gesetzGilt tat = false then .frueheresRecht
  else if abs1Verletzt || (abs2Verletzt && Datum.lt tat ⟨2022, 10, 1⟩) then .hoechstens 730000
  else .nichtDieserTatbestand

/-- Abgabeverfahren über eine vor 2008 entstandene Gebührenpflicht laufen nach der früheren Rechtslage (§ 12 Abs 2). -/
def altesRecht (gebuehrenpflichtEntstanden : Datum) : Bool :=
  Datum.lt gebuehrenpflichtEntstanden ⟨2008, 1, 1⟩

/-! ### Beispiele -/

/-- Bescheid zugestellt am 10. März 2026: bis 10. April rechtzeitig, am 11. April nicht. -/
example : zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja ∧ zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein := by
  decide +kernel

/-- Für eine Zustellung vor dem 1. Oktober 2022 gibt die Funktion keine Antwort. -/
example : zahlungRechtzeitig ⟨2022, 9, 30⟩ ⟨2022, 10, 1⟩ = .offen
    ∧ zahlungRechtzeitig ⟨2022, 10, 1⟩ ⟨2022, 11, 2⟩ = .ja := by decide +kernel

/-- Zwei offene Vorschreibungen: die Behörde darf; eine ohne Verdacht: nicht; bei offenem Verdacht: offen. -/
example : darfVorschussVorschreiben ⟨2026, 1, 1⟩ true .nein 2 = .ja
    ∧ darfVorschussVorschreiben ⟨2026, 1, 1⟩ true .nein 1 = .nein
    ∧ darfVorschussVorschreiben ⟨2026, 1, 1⟩ true .offen 0 = .offen
    ∧ darfVorschussVorschreiben ⟨2013, 12, 31⟩ true .ja 2 = .offen := by decide

/-- Schlachtung am Montag, 9. März 2026: Freitag, 6. März, reicht; Samstag ist offen; Sonntag und Montag sind zu spät. -/
example : nachweisRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 6⟩ = .ja ∧ nachweisRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 7⟩ = .offen
    ∧ nachweisRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 8⟩ = .nein ∧ nachweisRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ = .nein := by
  decide +kernel

/-- Protokollpflicht verletzt: bis 7.300 Euro. Abs 2 allein nur für Taten vor dem 1. Oktober 2022. -/
example : strafrahmen ⟨2026, 1, 1⟩ true false = .hoechstens 730000
    ∧ strafrahmen ⟨2026, 1, 1⟩ false false = .nichtDieserTatbestand
    ∧ strafrahmen ⟨2026, 1, 1⟩ false true = .nichtDieserTatbestand
    ∧ strafrahmen ⟨2022, 9, 30⟩ false true = .hoechstens 730000
    ∧ strafrahmen ⟨2022, 10, 1⟩ false true = .nichtDieserTatbestand
    ∧ strafrahmen ⟨2007, 12, 31⟩ true true = .frueheresRecht := by decide

example : altesRecht ⟨2007, 12, 31⟩ = true ∧ altesRecht ⟨2008, 1, 1⟩ = false := by decide

end AustrianLawLean.StmkFleischUGG.Gesetz

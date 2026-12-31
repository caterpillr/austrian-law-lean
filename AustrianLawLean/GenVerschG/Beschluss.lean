import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Genossenschaftsverschmelzung: Zulässigkeit, Beschluss und Schlussbilanz (§§ 1, 2, 4 Abs 3 GenVG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Genossenschaftsverschmelzungsgesetz (Gesetzesnummer `10002491`), geltende Fassung am 30. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 1 (`NOR40263717`, seit 1. Jänner 2025), § 2 (`NOR12032178`), § 4 (`NOR12036752`, seit 1. Juli 1993).
Vergleichsfassungen: § 1 Abs 1 bis 31. Dezember 2024 (`NOR12032177`), § 4 Abs 3 vom 1. Jänner 1991 bis 30. Juni 1993 (`NOR12035611`).

## Geltungsbeginn

* § 1 Abs 1 gilt in dieser Fassung seit 1. Jänner 2025 (§ 18a, BGBl. I Nr. 133/2024). Davor musste die Haftungsart gleich sein.
* § 2 ist seit 1980 unverändert.
* § 4 Abs 3: Lesart: die neun Monate werden vom Tag der Anmeldung zurückgerechnet. Läse man sie vom Stichtag vorwärts, rückte ein Ende am freien Tag auf den nächsten Werktag; wo nur das die Antwort ändert, ist sie `offen`.
* § 4 Abs 3 gilt in dieser Fassung seit 1. Juli 1993. Für einen Stichtag davor gibt das Modell kein Ergebnis (`none`).
* Frühjahr 2020: Ob die Zeit vom 22. März bis 30. April 2020 (§ 2 1. COVID-19-JuBG, `NOR40221458`) bei den neun Monaten nicht mitzählt, ist
  ungeklärt, weil die Frist als Höchstalter der Bilanz formuliert ist. Bis zum so verlängerten Ende ist das Ergebnis `offen` (wie bei der
  gleichlautenden Frist in `GmbHG/Verschmelzung96`).

## Befunde

* **Die Haftungsart war bis Ende 2024 eine Schranke** (`paragraf1Erlaubt`): Verschmelzen Genossenschaften mit verschiedener Haftungsart vor dem 1. Jänner 2025, ist § 1 Abs 1 ein `nein`. Seither steht dieser Paragraph nicht mehr entgegen. Andere Vorschriften (etwa des Genossenschaftsgesetzes) sind damit nicht geprüft.
* **Die Mehrheit ist eine Zahl, kein Prozent** (`zweiDrittel`): Bei 60 Ja-Stimmen von 90 abgegebenen sind es genau zwei Drittel, und das reicht.
* **Spricht sich der Revisor dagegen aus, braucht es zwei Versammlungen** (`vetoBeschluss`): zwei aufeinanderfolgende mit mindestens einem Monat Abstand; ein zu kurzer Abstand ist ein `nein`, weil die Bedingung fehlt. Offen ist nur das Fenster um das Monatsende.

## Rechtsprechung

Abfrage nach „GenVG“ (30. Dezember 2026): Justiz 6, VwGH 4 Treffer, gelesen als Rechtssätze. Zu §§ 2 und 4 Abs 3 ist darunter keiner. Zu § 1:

* **OGH RS0049487** (6 Ob 1/86, 23. Jänner 1986): Verschmelzung ist nur in den vom Gesetz geregelten Fällen zulässig. Bestätigt den Wortlaut.
* **OGH RS0059294** (6 Ob 1/86): Verschmelzungen von Genossenschaften mit anderen Rechtsformen sind dem Privatrecht fremd.
* **OGH RS0059268** (6 Ob 1/86, 1 Ob 567/93): Die Einbringung des Unternehmens in eine Aktiengesellschaft nach dem StruktVG ist keine
  Gesamtrechtsnachfolge; betrifft nicht die Verschmelzung nach diesem Gesetz.
* **OGH RS0134059** (5 Ob 215/21k, ECLI:AT:OGH0002:2022:RS0134059, 23. Juni 2022): Bei der Verschmelzung durch Aufnahme nach § 1 Abs 1 Z 1 geht ein
  Vorkaufsrecht der übertragenden Genossenschaft im Weg der Gesamtrechtsnachfolge auf die übernehmende über. Betrifft die Wirkung (§ 5).
* VwGH 83/08/0179 (21. März 1985) und VwGH Ro 2025/07/0002 (22. April 2026) sind ebenfalls zu § 1 verzeichnet; sie handeln von der Wirkung der
  Verschmelzung (siehe „Nicht modelliert“ in `GenVerschG/Austritt`).

## Nicht modelliert

* Die Auflösung der übertragenden Genossenschaft (§§ 36 ff GenG) gehört zu einem anderen Modul; `aufgeloesteVerschmelzbar` nimmt nur den Umstand „Verteilung begonnen“ als Eingabe.
* @nicht-modelliert p2/abs1/satz1: Ob die Generalversammlung jeder der beteiligten Genossenschaften beschließt (Satz 1), ist eine Eingabe; das Modell rechnet nur eine Versammlung.
* @nicht-modelliert p2/abs2/satz1-2: Die Verpflichtung, einen Revisor zu hören, und das Verlesen seines Gutachtens sind Tatsachen der Eingabe; die Güte des Gutachtens prüft das Modell nicht.
* @nicht-modelliert p2/abs2/satz3: Das Recht des Revisors, beratend teilzunehmen, hat keine Zahl und keine genannte Folge.
* @nicht-modelliert p3: Schriftform des Verschmelzungsvertrags: Eine Formfrage, die das Modell nicht prüft.
* @nicht-modelliert p5/abs1: Mit der Eintragung geht das Vermögen einschließlich der Schulden über und die übertragende Genossenschaft erlischt; das ist eine Rechtsfolge ohne Zahl (OGH RS0035032 bestätigt den Wortlaut).
* @nicht-modelliert p6: Gläubigerschutz sinngemäß nach § 226 AktG 1965; das Modell nimmt die Veröffentlichung als Eingabe (siehe `GenVerschG/Austritt`).
* @nicht-modelliert p4/abs1: Anmeldung durch den Vorstand, Zuständigkeit des Firmenbuchs.
* @nicht-modelliert p4/abs2: Die Unterlagen der Anmeldung (Vertrag, Gutachten, Niederschriften, Genehmigung) sind Tatsachen.
* @nicht-modelliert p4/abs3/satz2: Die Schlussbilanz braucht nicht bekanntgemacht zu werden; keine Frist.
* @nicht-modelliert p15: Übergangsregel für beim Inkrafttreten anhängige Verfahren; das Gesetz gilt seit 11. Juni 1980 (`NOR12032177`), solche Altverfahren rechnet das Modell nicht.
* @nicht-modelliert p16: Schlussbilanz nach dem Strukturverbesserungsgesetz, für dessen Geltung es keine Daten im Modell gibt.
* @nicht-modelliert p13: Verschmelzung durch Neubildung (§§ 2 bis 4, § 5 Abs 2 und §§ 6 bis 12 gelten dort sinngemäß): Die Verweise auf das Gesetz von 1873 und die Eintragung der neuen Genossenschaft vor der Verschmelzung sind nicht geprüft.
* @nicht-modelliert p18: Außerkrafttreten einer deutschen Verordnung von 1939.

## Mutationstest (Nacharbeit)

`tools/mutiere.py` über `schlussbilanzRechtzeitig` und `gehemmtSpaet`: drei Überlebende, alle gleichwertig. Die Kalenderangabe in beiden
wirkt in den Jahren 2019 bis 2028 an keinem Tag (nachgerechnet); im Klemmzweig ist bei Anmeldetag gleich Monatslänge das offene Ende gleich dem
einfachen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 1, 1 Abs 2, 2 Abs 1 und 2, 4 Abs 3 Genossenschaftsverschmelzungsgesetz (Haftungsart, Mehrheit, Revisor-Veto, Schlussbilanz) | `paragraf1_grenze_2025`, `zweiDrittel_grenze`, `veto_abstand`, `schlussbilanz_neun_monate`

namespace AustrianLawLean.GenVerschG.Beschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender Fristfunktion)

/-- Haftungsart einer Genossenschaft (Eingabe). -/
inductive Haftung where
  /-- Die Haftung ist auf den Haftungsbetrag beschränkt. -/
  | beschraenkt
  /-- Die Mitglieder haften unbeschränkt. -/
  | unbeschraenkt
  deriving DecidableEq, Repr

/-- Tag, ab dem § 1 Abs 1 in der heutigen Fassung gilt (§ 18a). -/
def neueFassungAb : Datum := ⟨2025, 1, 1⟩

/-- **§ 1 Abs 1 (Fassung seit 1. Jänner 2025):** Steht dieser Paragraph der Verschmelzung zweier Genossenschaften am Tag `tag` entgegen?
    Bis 31. Dezember 2024 nur dann nicht, wenn beide dieselbe Haftungsart haben: verschiedene Haftungsart ist dort `nein`.
    Seit 1. Jänner 2025 gilt die Einschränkung nicht mehr, und § 1 steht nicht entgegen (`ja`).
    * @key p1/abs1 -/
def paragraf1Erlaubt (tag : Datum) (uebertragend uebernehmend : Haftung) : Wertung :=
  if Datum.lt tag neueFassungAb then Wertung.ofBool (decide (uebertragend = uebernehmend))
  else .ja

/-- **§ 1 Abs 2:** Ist die Verschmelzung zulässig, wenn die übertragende Genossenschaft schon aufgelöst ist? Ja, solange die Verteilung des Vermögens noch nicht begonnen hat.
    Hat sie begonnen, sagt das Gesetz nichts: `offen`, nicht `nein`.
    * @key p1/abs2 -/
def aufgeloesteVerschmelzbar (verteilungBegonnen : Bool) : Wertung :=
  if verteilungBegonnen then .offen else .ja

/-- **§ 2 Abs 1:** Hat der Beschluss einer Generalversammlung zwei Drittel der abgegebenen Stimmen, also `2 · abgegeben ≤ 3 · ja`?
    Ohne abgegebene Stimmen und bei mehr Ja-Stimmen als abgegebenen gibt es kein Ergebnis (`none`).
    Ob Enthaltungen zu den abgegebenen Stimmen zählen, regelt das Gesetz nicht: Die Eingabe `abgegeben` ist die Zahl, die man ansetzt.
    * @key p2/abs1/satz2 -/
def zweiDrittel (ja abgegeben : Nat) : Option Wertung :=
  if abgegeben = 0 ∨ abgegeben < ja then none
  else some (Wertung.ofBool (decide (2 * abgegeben ≤ 3 * ja)))

/-- Die Grenzen ‚ein beziehungsweise `n` Monate nach `beginn`‘ als Paar (früher, später). Liegt der Anfangstag über den Tagen des Zielmonats, klemmt
    die Rechnung (Lesart): dann liegt das Ende zwischen dem letzten Tag des Zielmonats und dem Tag, der sich ohne Klemme ergäbe. Sonst sind beide gleich. -/
def monatsGrenze (beginn : Datum) (n : Nat) : Datum × Datum :=
  let gm := beginn.monat - 1 + n
  let j := beginn.jahr + gm / 12
  let m := gm % 12 + 1
  let l := Datum.tageImMonat j m
  if beginn.tag ≤ l then (⟨j, m, beginn.tag⟩, ⟨j, m, beginn.tag⟩)
  else ((⟨j, m, l⟩ : Datum), (⟨j, m, l⟩ : Datum).plusTage (beginn.tag - l))

/-- **§ 2 Abs 2 Satz 4 (Revisor spricht sich gegen die Verschmelzung aus):** Der Beschluss braucht zwei Drittel in zwei Generalversammlungen,
    zwischen denen mindestens ein Monat liegt. Lesart: zwei Drittel in jeder der beiden. Vorausgesetzt ist, dass die beiden Versammlungen aufeinanderfolgen. Der zweite Tag ist mindestens der Tag ein Monat nach dem ersten
    (`monatsGrenze`). Ein zu kurzer Abstand ist `nein`, denn die Bedingung fehlt. Liegt der zweite Tag im Klemmfenster (erster Tag am 29. bis 31.),
    ist es `offen`.
    * @key p2/abs2/satz4 -/
def vetoBeschluss (erste zweite : Datum) (ja1 abg1 ja2 abg2 : Nat) : Option Wertung :=
  let (f, s) := monatsGrenze erste 1
  if Datum.lt zweite f then some .nein
  else if Datum.lt zweite s then some .offen
  else match zweiDrittel ja1 abg1, zweiDrittel ja2 abg2 with
    | some a, some b => some (Wertung.und a b)
    | _, _ => none

/-- Das Datum „neun Monate vor `a`“ mit demselben Tag (nur dann ein wirkliches Datum, wenn der Monat den Tag hat; sonst `offen`). -/
def neunMonateZurueck (a : Datum) : Datum :=
  if 9 < a.monat then ⟨a.jahr, a.monat - 9, a.tag⟩ else ⟨a.jahr - 1, a.monat + 3, a.tag⟩

/-- Ergebnis einer zurückgerechneten Grenze am Tag `tag` (Lesart der Rückwärtsfrist, siehe `Fristfunktion.rueckwaerts`):
    auf oder nach dem späteren Ende gewahrt, vor dem früheren verletzt, dazwischen `offen`. -/
def rueckwaertsRechtzeitig (e : Ende) (tag : Nat) : Wertung :=
  match e with
  | .am t => Wertung.ofBool (decide (t ≤ tag))
  | .offen f s => if s ≤ tag then .ja else if tag < f then .nein else .offen

/-- Das Ende der vorwärts gelesenen neun Monate seit dem Stichtag, spätester Tag (Gegenlesart, siehe `schlussbilanzRechtzeitig`). -/
def vorwaertsSpaet (stichtag : Datum) : Nat :=
  (Regel.zivilrecht.ende (argKalender .offen) (monatsGrenze stichtag 9).2.toTag).spaet

/-- Das Ende der neun Monate seit dem Stichtag, wenn die Tage vom 22. März bis 30. April 2020 nicht mitzählen (Gegenlesart, spätester Tag). -/
def gehemmtSpaet (stichtag : Datum) : Nat :=
  (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .art5 (argKalender .offen) stichtag (fun d => Datum.plusMonate d 9)).spaet

/-- **§ 4 Abs 3 Satz 1 (Schlussbilanz):** Ist die Schlussbilanz für einen höchstens neun Monate vor der Anmeldung liegenden Zeitpunkt aufgestellt?
    Die Grenze ist zurückgerechnet (`Fristfunktion.rueckwaerts`). Fällt sie auf einen freien Tag, ist das Ergebnis dazwischen `offen`, weil der
    Wortlaut keine Verschiebung anordnet. Hat der Monat neun Monate vorher den Tag der Anmeldung nicht, liegt die Grenze zwischen seinem letzten Tag
    und dem Tag ohne Klemme (dazwischen `offen`). Wäre die Anmeldung nur nach der vorwärts gelesenen Frist rechtzeitig, ist es `offen`. Ein
    Stichtag nach der Anmeldung ist `nein`. Liegt die Anmeldung nur dann innerhalb der Frist, wenn die Tage vom 22. März bis 30. April 2020 nicht
    mitzählen (§ 2 1. COVID-19-JuBG), ist es `offen`. Für Stichtage vor dem 1. Juli 1993 gibt es kein Ergebnis (`none`); vor 2000 rechnet der
    Kalenderbaustein nicht (`offen`).
    * @key p4/abs3/satz1 -/
def schlussbilanzRechtzeitig (stichtag anmeldung : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨1993, 7, 1⟩ then none
  else if Datum.lt anmeldung stichtag then some .nein
  else if stichtag.jahr < 2000 then some .offen
  else
    let g := neunMonateZurueck anmeldung
    let l := Datum.tageImMonat g.jahr g.monat
    let ende (d : Datum) := Fristfunktion.rueckwaerts.ende (argKalender .offen) d.toTag
    let e : Ende :=
      if anmeldung.tag ≤ l then ende g
      else
        let letzter : Datum := ⟨g.jahr, g.monat, l⟩
        Ende.offen (ende letzter).frueh (ende (letzter.plusTage (anmeldung.tag - l))).spaet
    match rueckwaertsRechtzeitig e stichtag.toTag with
    | .nein => some (if anmeldung.toTag ≤ vorwaertsSpaet stichtag || decide (anmeldung.toTag ≤ gehemmtSpaet stichtag) then .offen else .nein)
    | w => some w

/-! ## Beispiele und Sätze -/

/-- Ein Beispiel für `paragraf1Erlaubt` an beiden Seiten des 1. Jänners 2025. -/
theorem paragraf1_grenze_2025 :
    paragraf1Erlaubt ⟨2024, 12, 31⟩ .beschraenkt .unbeschraenkt = .nein ∧
    paragraf1Erlaubt ⟨2025, 1, 1⟩ .beschraenkt .unbeschraenkt = .ja ∧
    paragraf1Erlaubt ⟨2024, 12, 31⟩ .beschraenkt .beschraenkt = .ja := by
  decide

/-- Ein Beispiel für `aufgeloesteVerschmelzbar`: Vor Beginn der Verteilung ja, danach offen. -/
theorem aufgeloest_beispiel :
    aufgeloesteVerschmelzbar false = .ja ∧ aufgeloesteVerschmelzbar true = .offen := by
  decide

/-- Beispiele für die Zwei-Drittel-Mehrheit: genau zwei Drittel reichen, eins von zwei nicht, und ohne Stimmen gibt es kein Ergebnis. -/
theorem zweiDrittel_grenze :
    zweiDrittel 2 3 = some .ja ∧ zweiDrittel 60 90 = some .ja ∧ zweiDrittel 59 90 = some .nein ∧
    zweiDrittel 1 2 = some .nein ∧ zweiDrittel 0 0 = none ∧ zweiDrittel 3 2 = none := by
  decide

/-- Stichtag 30. Juni 2019: Die neun Monate wären am 31. März 2020 abgelaufen. Ob die Tage vom 22. März bis 30. April 2020 mitzählen, ist offen: bis
    zum 11. Mai 2020 `offen`, am 12. Mai `nein`; am 30. März noch `ja`. -/
theorem schlussbilanz_fruehjahr_2020 :
    schlussbilanzRechtzeitig ⟨2019, 6, 30⟩ ⟨2020, 3, 30⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2019, 6, 30⟩ ⟨2020, 4, 30⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨2019, 6, 30⟩ ⟨2020, 5, 11⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨2019, 6, 30⟩ ⟨2020, 5, 12⟩ = some .nein := by
  decide +kernel

/-- Beispiele für das Revisor-Veto: ein Monat genau reicht, einen Tag weniger nicht, und ein Tag im Monatsende ist offen. -/
theorem veto_abstand :
    vetoBeschluss ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 2 3 2 3 = some .ja ∧
    vetoBeschluss ⟨2026, 3, 10⟩ ⟨2026, 4, 9⟩ 2 3 2 3 = some .nein ∧
    vetoBeschluss ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 2 3 1 2 = some .nein ∧
    vetoBeschluss ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ 2 3 2 3 = some .offen ∧
    vetoBeschluss ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ 2 3 2 3 = some .nein ∧
    vetoBeschluss ⟨2026, 1, 31⟩ ⟨2026, 3, 3⟩ 2 3 2 3 = some .ja := by
  decide

/-- Beispiele für die Schlussbilanz: innerhalb der neun Monate, klar darüber, die offenen Fälle (freier Tag, kurzer Monat), ein Stichtag nach der
Anmeldung und die alte Fassung. -/
theorem schlussbilanz_neun_monate :
    schlussbilanzRechtzeitig ⟨2026, 3, 28⟩ ⟨2026, 12, 28⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 12, 28⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨2022, 12, 31⟩ ⟨2023, 10, 2⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨2026, 10, 31⟩ ⟨2026, 11, 30⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 11, 30⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨1993, 6, 30⟩ ⟨1993, 7, 1⟩ = none ∧
    schlussbilanzRechtzeitig ⟨1993, 7, 1⟩ ⟨1993, 8, 1⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 2, 1⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 11, 30⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 5, 31⟩ ⟨2027, 3, 3⟩ = some .offen ∧
    schlussbilanzRechtzeitig ⟨2026, 5, 31⟩ ⟨2027, 3, 4⟩ = some .nein := by
  decide

end AustrianLawLean.GenVerschG.Beschluss

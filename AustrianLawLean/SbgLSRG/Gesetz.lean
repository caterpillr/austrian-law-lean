import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Landessanitätsrats-Gesetz (Salzburg): Funktionsperiode, Sitzungsfrist und Beschlussfassung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Salzburg, Landessanitätsrats-Gesetz, Gesetzesnummer `10000911`, CC BY 4.0. Die Gesamtfassung ist am
2. Januar 2027 in Kraft (abgerufen am 1. Januar 2027); § 10 Abs 1 setzt das Gesetz mit 1. Juli 1995 in Kraft.
Fassung: Gesetzesnummer `10000911`, § 3 (`LSB12010235`), § 5 (`LSB12010237`), § 8 (`LSB12010240`), seit 1. Juli 1995.

Zitate (wörtlich, Auszüge):

* **§ 3:** „Die Bestellung der Mitglieder des Landessanitätsrates und der Ersatzmitglieder erfolgt - unbeschadet der Möglichkeit einer früheren
  Abberufung - jeweils für die Dauer von fünf Jahren.“
* **§ 5 Abs 2:** „Die Einberufung des Landessanitätsrates kann von mindestens zwei Mitgliedern beantragt werden.“ „Die beantragte Sitzung ist
  längstens innerhalb von zwei Monaten durchzuführen.“
* **§ 8 Abs 1:** „Der Landessanitätsrat ist beschlußfähig, wenn nach ordnungsgemäßer Einberufung an der Sitzung außer dem Vorsitzenden oder
  dessen Stellvertreter mindestens sieben Mitglieder teilnehmen.“
* **§ 8 Abs 3:** „Die Beschlußfassung erfolgt mit einfacher Stimmenmehrheit, wobei der Vorsitzende mitstimmt, seine Stimme jedoch zuletzt
  abgibt. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden.“

## Geltungsbeginn

Alle modellierten Bestimmungen gelten seit dem 1. Juli 1995 (§ 10 Abs 1; RIS-Fassung ohne spätere Änderung). Die Funktionen mit Datum
(`funktionsendeAm`, `sitzungFristgerechtAm`) geben für Daten vor dem 1. Juli 1995 keine Antwort (`none`, `offen`). Die übrigen Funktionen haben
kein Datum; sie sagen über frühere Zeiten nichts.

## Rechtsprechung

Suche mit dem Wort „Landessanitätsrat“ (1. Januar 2027) bei Vwgh, Vfgh, Lvwg und Justiz, in den Rechtssätzen und in den Entscheidungstexten:
jeweils 0 Treffer. Keine Entscheidung zu §§ 3, 5, 8 ist bekannt.

## Spannungen

Keine.

## Befunde

* Bei einer Bestellung am 15. März 2026 ist der 15. März 2031 nach der Zählweise der Annahmen der erste Tag ohne Funktion (`funktionsende`).
* Eine Sitzung, die nach der äußersten Verschiebung der Zwei-Monats-Frist stattfindet, ist verspätet und ergibt `nein`; zwischen dem
  rechnerischen Ende und dieser Grenze bleibt die Antwort `offen` (`sitzungFristgerecht`).
* Bei gleicher Zahl von Ja- und Nein-Stimmen entscheidet allein die Stimme des Vorsitzenden, auch wenn der Vorsitz gegen den Antrag stimmt
  (`gleichstand_entscheidet_vorsitz`).
* Die Beschlussfähigkeit verlangt sieben Teilnehmer außer dem Vorsitz; mehr Teilnehmer machen sie nie unwirksam (`beschlussfaehig_mehr`).

## Annahmen

* Zählweise der Funktionsperiode (§ 3): Die Funktion beginnt mit dem Bestellungstag; der Tag, der dem Bestellungstag fünf Jahre später
  entspricht, ist der erste Tag ohne Funktion (`Datum.plusJahre`, am Monatsende das letzte Datum des Monats). Das Gesetz nennt weder Beginn
  noch Zählweise; das ist eine Lesart.
* Keine Nachbestellung: Wer für einen ausgeschiedenen Vorgänger nachbestellt wird (§ 3 Satz 2), ist nur für den Rest von dessen Periode bestellt.
  `funktionsende` gilt deshalb für jede Bestellung oder Wiederbestellung für eine volle Periode, nicht für eine Nachbestellung.
* Zählweise der Zwei-Monats-Frist (§ 5 Abs 2): Der Antragstag ist der Beginn; gleicher Tag zwei Monate später, Monatsende gemäß
  `Datum.plusMonate`. Ob der Beginn das Einlangen des Antrags ist, sagt der Text nicht (Lesart).
* Verschiebung: Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, kann die Frist nach § 33 Abs 2 AVG bis zum nächsten
  Werktag laufen. Der Text sagt dazu nichts. Das Modell nimmt die Verschiebung nur als äußerste Grenze (`Fristende.fristendeAvg33`): bis zum
  rechnerischen Ende `ja`, nach der äußersten Grenze `nein`, dazwischen `offen`.
* Eine Sitzung vor dem Antragstag ist nicht die beantragte Sitzung: `offen`.
* Frühjahr 2020: Die Sitzungsfrist ist die Frist eines Beratungsorgans, nicht eine vor einer Behörde oder einem Gericht. Die Hemmung nach
  COVID-19-VwBG und 1. COVID-19-JuBG erfasst sie nach dieser Lesart nicht; nicht gerechnet.
* Beschlussfähigkeit (§ 8 Abs 1): Die Eingabe `einberufenOrdnungsgemaess` ist die Voraussetzung „nach ordnungsgemäßer Einberufung“. Die Zahl
  `ohneVorsitz` zählt die Teilnehmer ohne die Person, die den Vorsitz führt; diese Person muss anwesend sein. Mehr als elf Teilnehmer ohne Vorsitz
  gibt es nicht (zwölf Mitglieder, § 2 Abs 1): `none`.
* Beschluss (§ 8 Abs 3): Gezählt werden die abgegebenen Ja- und Nein-Stimmen; der Vorsitz stimmt mit. Eine Enthaltung ist nach § 8 Abs 3 Satz 3
  unzulässig, daher zählt die Eingabe nur Ja und Nein. `beschluss` prüft die Beschlussfähigkeit nicht; die Eingabe muss die Stimmen einer
  beschlussfähigen Sitzung sein. Befangene Mitglieder (§ 8 Abs 4) sind in den Zahlen nicht enthalten (Eingabe: Stimmen ohne Befangene); die
  Befangenheit des Vorsitzes ist nicht ausdrückbar.

## Nicht modelliert

* § 2 (Zusammensetzung: zwölf Mitglieder, Ersatzmitglieder, Fachgebiete und Herkunft der Mitglieder; Wahl des Vorsitzes und des
  Stellvertreters mit einfacher Stimmenmehrheit): Personenfragen und Wahlverfahren ohne Rechenwert.
* § 3 Satz 2 und 3 (Nachbestellung für die Restdauer des Vorgängers; Ende der Stellvertretung mit der Neuwahl): das Ende hängt am Vorgänger
  bzw. an einer Wahl, nicht an einem eingegebenen Datum.
* § 5 Abs 1 (Einberufung bei Bedarf, mindestens einmal jährlich), Abs 2 Satz 2 (Schriftform, Tagesordnung), Abs 3 (Einberufung auf
  Verlangen der Landesregierung) und Abs 4 (Tagesordnung): Verfahren ohne eigene Frist.
* § 6 (Referenten und Erhebungen vor Ort) und § 7 (nicht öffentliche Sitzungen, Experten mit beratender Stimme): Verfahren.
* § 8 Abs 2 (offene Abstimmung, geheim nur auf Beschluss oder Verlangen der Mehrheit der Mitglieder) und Abs 4 (Befangenheit): Siehe Annahmen.
* § 9 (Geschäftsordnung mit zwei Dritteln der abgegebenen Stimmen, Genehmigung durch die Landesregierung): noch nicht modelliert.
* @nicht-modelliert 10000911/p3/t1/satz2: Nachbestellung auf die Restdauer des Vorgängers (Ende hängt am Vorgänger).
* @nicht-modelliert 10000911/p3/t1/satz3: Ende der Stellvertretung mit der Neuwahl (Ende hängt an einer Wahl, kein Datum).
* @nicht-modelliert 10000911/p5/t1/satz1: Überschrift ‚Einberufung der Sitzungen‘ (kein Rechtssatz).
* @nicht-modelliert 10000911/p8/t1/satz1: Überschrift ‚Beschlußfassung‘ (kein Rechtssatz).
* @nicht-modelliert 10000911/p5/abs1: Einberufung bei Bedarf und mindestens einmal jährlich (Verfahrenspflicht, keine Rechtsfolge im Modell).
* @nicht-modelliert 10000911/p5/abs2/satz2: Schriftform und Angabe der Tagesordnungspunkte (Form).
* @nicht-modelliert 10000911/p5/abs3: Einberufung auf Verlangen der Landesregierung (keine Frist).
* @nicht-modelliert 10000911/p5/abs4: Tagesordnung mit allen Beschlussgegenständen (Verfahren).
* @nicht-modelliert 10000911/p8/abs2: Abstimmungsart; geheime Abstimmung auf Verlangen (Verfahren).
* @nicht-modelliert 10000911/p8/abs3/satz3: Stimmenthaltung unzulässig; die Eingabe hat nur Ja- und Nein-Stimmen, die Regel ist vorausgesetzt.
* @nicht-modelliert 10000911/p8/abs4: Befangenheit; ob befangene Mitglieder für die Beschlussfähigkeit zählen, ist nicht geregelt (Annahmen).
-/

-- Modultabelle: §§ 3, 5 Abs 2, 8 Landessanitätsrats-Gesetz Salzburg | `gleichstand_entscheidet_vorsitz`, `beschlussfaehig_mehr`

namespace AustrianLawLean.SbgLSRG.Gesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der modellierten Bestimmungen (§ 10 Abs 1): 1. Juli 1995. -/
def geltungsbeginnSbg : Datum := ⟨1995, 7, 1⟩

/-- Ende der Funktionsperiode nach § 3 Satz 1: fünf Jahre ab der Bestellung (Zählweise siehe Annahmen: erster Tag ohne Funktion).
@key 10000911/p3/t1/satz1 -/
def funktionsende (bestellt : Datum) : Datum := bestellt.plusJahre 5

/-- Ende der Funktionsperiode für Bestellungen ab dem Geltungsbeginn; davor `none`. Nicht für eine Nachbestellung (Annahmen). -/
def funktionsendeAm (bestellt : Datum) : Option Datum :=
  if bestellt.lt geltungsbeginnSbg then none else some (funktionsende bestellt)

/-- Beispiele: Bestellung am 15. März 2026 endet am 15. März 2031; am 29. Februar 2028 bestellt, endet die Funktion am 28. Februar 2033
(Monatsende in einem Nicht-Schaltjahr). Am 30. Juni 1995 gibt es keine Antwort, am 1. Juli 1995 eine. -/
example : funktionsende ⟨2026, 3, 15⟩ = ⟨2031, 3, 15⟩ ∧ funktionsende ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ ∧
    funktionsendeAm ⟨1994, 12, 31⟩ = none ∧ funktionsendeAm ⟨1995, 6, 30⟩ = none ∧
    funktionsendeAm ⟨1995, 7, 1⟩ = some ⟨2000, 7, 1⟩ := by decide +kernel

/-- Antragsrecht nach § 5 Abs 2 Satz 1: mindestens zwei Mitglieder können die Einberufung beantragen.
@key 10000911/p5/abs2/satz1 -/
def antragsberechtigt (verlangende : Nat) : Bool := decide (2 ≤ verlangende)

/-- Beispiel: ein Mitglied allein kann nicht beantragen, zwei und drei können. -/
example : antragsberechtigt 1 = false ∧ antragsberechtigt 2 = true ∧ antragsberechtigt 3 = true := by decide

/-- Sitzung nach § 5 Abs 2 Satz 3: „längstens innerhalb von zwei Monaten“, Beginn am Antragstag (Annahmen). Bis zum rechnerischen Ende
(Antragstag plus zwei Monate) ist die Sitzung `ja`; nach der äußersten Verschiebung nach § 33 Abs 2 AVG (`fristendeAvg33`) ist sie `nein`;
dazwischen `offen`. Eine Sitzung vor dem Antragstag ist `offen`.
@key 10000911/p5/abs2/satz3 -/
def sitzungFristgerecht (antrag sitzung : Datum) : Wertung :=
  if sitzung.lt antrag then .offen
  else if sitzung.le (antrag.plusMonate 2) then .ja
  else if (Fristende.fristendeAvg33 (antrag.plusMonate 2)).lt sitzung then .nein
  else .offen

/-- Sitzungsfrist ab dem Geltungsbeginn: vor dem 1. Juli 1995 gibt es keine Antwort (`offen`). -/
def sitzungFristgerechtAm (antrag sitzung : Datum) : Wertung :=
  if antrag.lt geltungsbeginnSbg then .offen else sitzungFristgerecht antrag sitzung

/-- Beispiele: Antrag am 31. Jänner 2026, rechnerisches Ende am 31. März 2026. Antrag am 30. November 2026: das rechnerische Ende ist der
Samstag, 30. Januar 2027; die Verschiebung nach AVG § 33 reicht bis Montag, 1. Februar 2027. Also ist der 1. Februar `offen`, der 2. Februar `nein`. -/
example : sitzungFristgerecht ⟨2026, 1, 31⟩ ⟨2026, 3, 31⟩ = .ja ∧ sitzungFristgerecht ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ = .nein ∧
    sitzungFristgerecht ⟨2026, 11, 30⟩ ⟨2027, 1, 30⟩ = .ja ∧ sitzungFristgerecht ⟨2026, 11, 30⟩ ⟨2027, 1, 31⟩ = .offen ∧
    sitzungFristgerecht ⟨2026, 11, 30⟩ ⟨2027, 2, 1⟩ = .offen ∧ sitzungFristgerecht ⟨2026, 11, 30⟩ ⟨2027, 2, 2⟩ = .nein ∧
    sitzungFristgerechtAm ⟨1995, 6, 30⟩ ⟨1995, 7, 1⟩ = .offen ∧ sitzungFristgerecht ⟨2026, 1, 31⟩ ⟨2026, 1, 30⟩ = .offen ∧
    sitzungFristgerechtAm ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ = .nein := by
  decide +kernel

/-- Beschlussfähigkeit nach § 8 Abs 1 (Kern): außer dem Vorsitzenden oder dessen Stellvertreter mindestens sieben Teilnehmer, bei
ordnungsgemäßer Einberufung und anwesender vorsitzender Person. Boolescher Kern von `beschlussfaehig`. -/
def beschlussfaehigBool (vorsitzAnwesend einberufenOrdnungsgemaess : Bool) (ohneVorsitz : Nat) : Bool :=
  vorsitzAnwesend && einberufenOrdnungsgemaess && decide (7 ≤ ohneVorsitz)

/-- Beschlussfähigkeit nach § 8 Abs 1 mit Prüfung der Eingabe: ohne Vorsitz höchstens elf Teilnehmer (zwölf Mitglieder, § 2 Abs 1), sonst
`none`.
@key 10000911/p8/abs1 -/
def beschlussfaehig (vorsitzAnwesend einberufenOrdnungsgemaess : Bool) (ohneVorsitz : Nat) : Option Bool :=
  if 11 < ohneVorsitz then none else some (beschlussfaehigBool vorsitzAnwesend einberufenOrdnungsgemaess ohneVorsitz)

/-- Beispiele: sieben Teilnehmer außer dem Vorsitz genügen, sechs nicht; ohne ordnungsgemäße Einberufung oder ohne den Vorsitz nicht;
mehr als elf Teilnehmer ohne Vorsitz sind unmöglich. -/
example : beschlussfaehig true true 7 = some true ∧ beschlussfaehig true true 6 = some false ∧
    beschlussfaehig true false 11 = some false ∧ beschlussfaehig false true 11 = some false ∧
    beschlussfaehig true true 12 = none := by decide

/-- Mehr Teilnehmer machen die Beschlussfähigkeit nie unwirksam (`beschlussfaehig_mehr`): die Zahl steht nur nach unten fest. -/
theorem beschlussfaehig_mehr (v e : Bool) (n m : Nat) (h : beschlussfaehigBool v e n = true) (hnm : n ≤ m) :
    beschlussfaehigBool v e m = true := by
  unfold beschlussfaehigBool at h ⊢
  obtain ⟨h12, h2⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨h1, h3⟩ := Bool.and_eq_true_iff.mp h12
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨h1, h3⟩, decide_eq_true (by have := of_decide_eq_true h2; omega)⟩

/-- Ergebnis nach § 8 Abs 3: einfache Stimmenmehrheit der abgegebenen Ja- und Nein-Stimmen, der Vorsitz stimmt mit. Bei Stimmengleichheit
entscheidet seine Stimme (`vorsitzJa`). Die Eingabe ist widersprüchlich, wenn der Vorsitz mit Ja stimmt, aber kein Ja gezählt ist, oder
wenn er mit Nein stimmt, aber kein Nein gezählt ist; ebenso, wenn nicht abgestimmt wurde: dann `none`. Die Beschlussfähigkeit prüft diese
Funktion nicht (Annahmen).
@key 10000911/p8/abs3/satz1 @key 10000911/p8/abs3/satz2 -/
def beschluss (ja nein : Nat) (vorsitzJa : Bool) : Option Bool :=
  if ja + nein = 0 then none
  else if vorsitzJa && ja = 0 then none
  else if !vorsitzJa && nein = 0 then none
  else if nein < ja then some true
  else if ja < nein then some false
  else some vorsitzJa

/-- Beispiele: vier Ja gegen drei Nein ist angenommen, drei gegen vier abgelehnt; bei drei gegen drei entscheidet die Stimme des Vorsitzes
(Ja oder Nein); ohne Stimmen gibt es kein Ergebnis; ein Nein des Vorsitzes ohne ein Nein gezählt ist widersprüchlich; ein Ja des Vorsitzes
allein ist ein Beschluss. -/
example : beschluss 4 3 false = some true ∧ beschluss 3 4 true = some false ∧ beschluss 3 3 true = some true ∧
    beschluss 3 3 false = some false ∧ beschluss 0 0 false = none ∧ beschluss 0 2 true = none ∧
    beschluss 2 0 false = none ∧ beschluss 1 0 true = some true := by decide

/-- Bei Stimmengleichheit entscheidet der Vorsitz (`gleichstand_entscheidet_vorsitz`): mit `n ≥ 1` Ja- und `n` Nein-Stimmen ist das
Ergebnis genau die Stimme des Vorsitzes, gleichgültig, wie viele Stimmen es sind. -/
theorem gleichstand_entscheidet_vorsitz (n : Nat) (hn : 1 ≤ n) (v : Bool) : beschluss n n v = some v := by
  have h1 : ¬ (n + n = 0) := by omega
  have h2 : n ≠ 0 := by omega
  cases v <;> simp [beschluss, h2]

end AustrianLawLean.SbgLSRG.Gesetz

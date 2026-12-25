import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Hauptmietzinserhoehung

/-!
# Gemeinschaftsanlagen im Mietrecht (§ 24 MRG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Mietrechtsgesetz (MRG, Gesetzesnummer `10002531`): § 24 (`NOR12040719`).

Zitate:
* **§ 24 Abs 1 MRG:** „Ist der Hauptmieter eines Mietgegenstandes auf Grund des Mietvertrags oder einer anderen Vereinbarung berechtigt, eine der gemeinsamen Benützung der Bewohner dienende Anlage des Hauses, wie einen Personenaufzug, eine gemeinsame Wärmeversorgungsanlage oder eine zentrale Waschküche zu benützen, so bestimmt sich sein Anteil an den Gesamtkosten des Betriebes dieser Anlage – soweit nicht das Heizkostenabrechnungsgesetz anzuwenden ist – nach den Grundsätzen des § 17.“
* **§ 24 Abs 2 MRG:** „Zu den besonderen Aufwendungen im Sinn des Abs. 1 zählen auch die Kosten für die Betreuung von Grünanlagen sowie für den Betrieb von sonstigen Gemeinschaftsanlagen, die allen Mietern zur Verfügung stehen.“
* **§ 24 Abs 3 MRG:** „Im übrigen gilt § 21 Abs. 3 bis 5 sinngemäß.“
* **§ 21 Abs 3 MRG** (`NOR40008322`): „Der Vermieter darf zur Deckung der im Lauf eines Kalenderjahres fällig werdenden Betriebskosten und öffentlichen Abgaben zu jedem Zinstermin einen gleichbleibenden Teilbetrag zur Anrechnung bringen (Jahrespauschalverrechnung), der vom Gesamtbetrag der Betriebskosten und der öffentlichen Abgaben des vorausgegangenen Kalenderjahres zu errechnen ist und im Fall einer zwischenzeitlichen Erhöhung von Betriebskosten oder den öffentlichen Abgaben um höchstens 10 vH überschritten werden darf.“ „Der Vermieter hat die im Lauf des Kalenderjahres fällig gewordenen Betriebskosten und öffentlichen Abgaben spätestens zum 30. Juni des folgenden Kalenderjahres abzurechnen“
* **§ 24 Abs 2a MRG:** „Können bei Gemeinschaftsanlagen die Energiekosten den Benützern zugeordnet werden, so dürfen diese Energiekosten in pauschalierter Form (zum Beispiel durch Münzautomaten) von den Benützern eingehoben werden. Diese Entgelte sind in der Abrechnung als Einnahmen auszuweisen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu anderen Modulen

§ 24 steht im II. Hauptstück und gilt nur in der Vollanwendung (§ 1 Abs 4 und 5 MRG nennen ihn nicht); den Bereich liefert `MRG.Anwendungsbereich.gilt`. Bei gemeinnützigen Bauvereinigungen (§ 1 Abs 3) entscheidet § 20 WGG, hier nicht gerechnet. Ob das HeizKG die Heiz- und Warmwasserkosten regelt, rechnet `HeizKG.Verhaeltnis`; dann gibt § 24 Abs 1 keinen Anteil. Der Anteil nach Nutzflächen ist der des § 17 Abs 1 (`MRG.Hauptmietzinserhoehung.kostenanteil`).

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "MRG § 24"`, 40 Treffer, die ersten 20 gelistet. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **OGH RS0069987:** Kriterium einer Gemeinschaftsanlage sei, dass es jedem Mieter rechtlich freisteht, sie gegen Beteiligung an den Betriebskosten zu benützen.
* **OGH RS0070297** (Anlagen, die schon nach ihrer Art der gemeinsamen Benützung dienen; keine Gemeinschaftsanlage, wenn einzelne Mieter ein darüber hinausgehendes Entgelt verlangen oder andere ausschließen dürfen).
* **OGH RS0070271** (bei Abs 2 kommt es auf eine Benützungsvereinbarung nicht an, wenn alle Mieter die Einrichtung in Anspruch nehmen können).
* **OGH RS0143705** (2026: Die Gesamtnutzfläche umfasst die Mietgegenstände mit objektiver Nutzungsmöglichkeit, auch vom Vermieter benützte oder leerstehende).

## Spannungen

Der Wortlaut des Abs 1 verweist nur auf die Grundsätze des § 17, dessen Abs 1 alle vermieteten, vom Vermieter benützten oder trotz Vermietbarkeit nicht vermieteten Gegenstände zählt. RS0143705 beschränkt die Gesamtfläche auf die Gegenstände mit objektiver Nutzungsmöglichkeit. Das Modell verlangt die Gesamtfläche als Eingabe; sie ist nach RS0143705 zu bilden.

## Befunde

* **§ 24 gilt nur, wenn das MRG voll anwendbar ist; sonst gibt das Modell keinen Anteil an (`ausserhalb_vollanwendung_kein_anteil`).**
* **§ 24 Abs 1: Der Mieter trägt seinen Anteil nach Nutzfläche nur, wenn er die Anlage benützen darf; unter dem HeizKG gibt § 24 keinen Anteil (`ohne_berechtigung_kein_anteil`, `heizkg_ohne_anteil`, `aufzug_beispiel`).**
* **§ 24 Abs 3: Die Jahrespauschale darf die Kosten des Vorjahres nur bei einer zwischenzeitlichen Erhöhung und höchstens um 10 vH übersteigen; abzurechnen ist bis 30. Juni des Folgejahres (`pauschale_hoechstens_zehn_prozent`, `anlagen_abrechnung_grenzen`).**
* **§ 24 Abs 2: Grünanlagen und Anlagen, die allen Mietern zur Verfügung stehen, gehören auch ohne eigene Vereinbarung dazu (`fuer_alle_ohne_vereinbarung`).**
* **§ 24 Abs 2a: Zuordenbare Energiekosten dürfen pauschal eingehoben werden (`muenzautomat_zulaessig`).**

**Annahmen:** (1) Ob die Anlage der gemeinsamen Benützung dient und jedem Mieter rechtlich freisteht, sind Eingaben. (2) Die Gesamtfläche wird als Eingabe vorgegeben. (3) Der Anteil wird auf den Cent abgerundet. (4) Die Jahrespauschale ist die Summe der gleichbleibenden Teilbeträge eines Kalenderjahres. (5) Der 30. Juni ist das Ende einer Frist, in der eine Handlung vorzunehmen ist; ein freier Tag rückt es nach der Regel `r` (Lesart wie bei `KlGG.Pachtzins`).

## Nicht modelliert

* Aus § 21 Abs 3 bis 5, auf die § 24 Abs 3 verweist: die Zahlung der Teilbeträge zu jedem Zinstermin, Einsicht in Abrechnung und Belege, die Jahresfrist zur Geltendmachung, Rückerstattung und Nachzahlung, die Abrechnung ohne Pauschale (Abs 4) und die Folge nach Abs 5 (Verweis auf § 20 Abs 4). Offen als Folgepaket.
* Abweichende Verteilungsschlüssel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 MRG (Gemeinschaftsanlagen, Jahrespauschale), OGH RS0069987, RS0070271, RS0143705 | `ausserhalb_vollanwendung_kein_anteil`, `fuer_alle_ohne_vereinbarung`, `aufzug_beispiel`, `pauschale_hoechstens_zehn_prozent`

namespace AustrianLawLean.MRG.Gemeinschaftsanlagen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MRG.Hauptmietzinserhoehung (kostenanteil)
open AustrianLawLean.MRG.Anwendungsbereich (Bereich gilt)
open AustrianLawLean.Grundlagen

/-- § 24 Abs 1 und 2: Trägt der Mieter Kosten der Anlage? Nach Abs 1, wenn er vertraglich berechtigt ist; nach Abs 2 bei
    Grünanlagen und anderen Anlagen, die allen Mietern zur Verfügung stehen, auch ohne Vereinbarung (RS0070271). Eine
    Gemeinschaftsanlage in diesem Sinn steht jedem Mieter gegen Kostenbeteiligung rechtlich frei (RS0069987).
    * @key 10002531/p24/abs2 -/
def traegtKosten (vertraglichBerechtigt fuerAlleVerfuegbar : Bool) : Bool := vertraglichBerechtigt || fuerAlleVerfuegbar

/-- § 24 Abs 1: Anteil an den Betriebskosten der Anlage in Cent: kein Anteil ohne Beitragspflicht; außerhalb der
    Vollanwendung, bei unbekanntem Bereich, unter dem HeizKG und bei anderem Schlüssel `none`.
    * @key 10002531/p24/abs1 -/
def anteil (bereich : Bereich) (heizKG vertraglichBerechtigt fuerAlleVerfuegbar andererSchluessel : Bool)
    (nutzflaeche gesamtNutzflaeche gesamtkostenCent : Nat) : Option Nat :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then none
  else if heizKG then none
  else if traegtKosten vertraglichBerechtigt fuerAlleVerfuegbar then
    kostenanteil nutzflaeche gesamtNutzflaeche gesamtkostenCent andererSchluessel
  else some 0

/-- **Befund:** § 24 gibt nur in der Vollanwendung einen Anteil. -/
theorem ausserhalb_vollanwendung_kein_anteil (n g k : Nat) :
    anteil .teil false true false false n g k = none ∧ anteil .vollausnahme false true false false n g k = none ∧
    anteil .wirtschaftspark false true false false n g k = none ∧ anteil .gemeinnuetzig false true false false n g k = none ∧
    anteil .nichtImMRG false true false false n g k = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [anteil, gilt]

/-- **Befund:** Ohne Berechtigung und ohne Zugang für alle kein Anteil. -/
theorem ohne_berechtigung_kein_anteil (n g k : Nat) : anteil .voll false false false false n g k = some 0 := by
  simp [anteil, gilt, traegtKosten]

/-- **Befund:** Unter dem HeizKG gibt § 24 keinen Anteil. -/
theorem heizkg_ohne_anteil (v f a : Bool) (n g k : Nat) : anteil .voll true v f a n g k = none := by simp [anteil, gilt]

/-- **Befund (§ 24 Abs 2):** Für die Grünanlage, die allen offensteht, zahlt auch, wer nichts vereinbart hat. -/
theorem fuer_alle_ohne_vereinbarung : traegtKosten false true = true ∧ traegtKosten false false = false := by decide

/-- **Befund (Beispiel):** Aufzug, 3 000 Euro im Jahr, 60 m² von 600 m²: 300 Euro. -/
theorem aufzug_beispiel : anteil .voll false true false false 60 600 300000 = some 30000 := by decide

/-- § 24 Abs 2a Satz 1: Dürfen Energiekosten pauschal von den Benützern eingehoben werden? In der Vollanwendung, wenn sie
    ihnen zugeordnet werden können; sonst sagt der Satz nichts (`offen`).
    * @key 10002531/p24/abs2a/satz1
    * @nicht-modelliert 10002531/p24/abs2a/satz2: Ausweis in der Abrechnung. -/
def pauschaleEinhebbar (bereich : Bereich) (energiekostenZuordenbar : Bool) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 == some true && energiekostenZuordenbar then .ja else .offen

/-- **Befund:** Münzautomat bei zuordenbaren Kosten in der Vollanwendung. -/
theorem muenzautomat_zulaessig :
    pauschaleEinhebbar .voll true = .ja ∧ pauschaleEinhebbar .voll false = .offen ∧
    pauschaleEinhebbar .teil true = .offen := by decide

/-! ## Jahrespauschale und Abrechnung (§ 24 Abs 3 mit § 21 Abs 3) -/

/-- § 24 Abs 3 mit § 21 Abs 3 Satz 1: Darf die Summe der Teilbeträge eines Jahres (`pauschaleCent`) angerechnet werden?
    Nicht mehr als die Kosten des Vorjahres (`vorjahrCent`), bei einer zwischenzeitlichen Erhöhung höchstens 10 vH darüber.
    Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p24/abs3 -/
def jahrespauschaleZulaessig (bereich : Bereich) (vorjahrCent pauschaleCent : Nat) (zwischenzeitlicheErhoehung : Bool) :
    Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else .ofBool (decide (10 * pauschaleCent ≤ (if zwischenzeitlicheErhoehung then 11 else 10) * vorjahrCent))

/-- **Befund:** Vorjahr 1 000 Euro: ohne Erhöhung höchstens 1 000 Euro, mit Erhöhung höchstens 1 100 Euro. -/
theorem pauschale_hoechstens_zehn_prozent :
    jahrespauschaleZulaessig .voll 100000 100000 false = .ja ∧ jahrespauschaleZulaessig .voll 100000 100001 false = .nein ∧
    jahrespauschaleZulaessig .voll 100000 110000 true = .ja ∧ jahrespauschaleZulaessig .voll 100000 110001 true = .nein ∧
    jahrespauschaleZulaessig .teil 100000 1 false = .offen := by decide

/-- § 24 Abs 3 mit § 21 Abs 3 Satz 2: Ist die am `gelegtAm` gelegte Abrechnung für das Kalenderjahr `jahr` rechtzeitig
    (spätestens am 30. Juni des Folgejahres, an einem freien Tag nach der Regel `r`)? Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p24/abs3 -/
def anlagenAbrechnungRechtzeitig (bereich : Bereich) (jahr : Nat) (gelegtAm : Datum)
    (r : Fristende.Regel := .zivilrecht) (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else (r.ende k (Datum.toTag ⟨jahr + 1, 6, 30⟩)).rechtzeitig gelegtAm.toTag

/-- **Befund:** Abrechnung für 2028: Der 30. Juni 2029 ist ein Samstag, rechtzeitig ist noch Montag, der 2. Juli, der 3. nicht;
    ohne Verschiebung (`Regel.keine`) wäre schon der 1. Juli zu spät. -/
theorem anlagen_abrechnung_grenzen :
    anlagenAbrechnungRechtzeitig .voll 2028 ⟨2029, 7, 2⟩ = .ja ∧ anlagenAbrechnungRechtzeitig .voll 2028 ⟨2029, 7, 3⟩ = .nein ∧
    anlagenAbrechnungRechtzeitig .voll 2028 ⟨2029, 7, 1⟩ .keine = .nein ∧
    anlagenAbrechnungRechtzeitig .teil 2028 ⟨2029, 6, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.MRG.Gemeinschaftsanlagen

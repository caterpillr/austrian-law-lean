import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Überbrückungsgeld (§§ 13l, 13n Abs 1 bis 3a BUAG, BUAG-Überbrückungsgeldverordnung)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. BUAG (Gesetzesnummer 10008275), § 13l (`NOR40232187`), § 13n (`NOR40232189`); BUAG-Überbrückungsgeldverordnung (Gesetzesnummer 20009269), § 1 (`NOR40174706`), § 2 (`NOR40174707`).

Zitate:
* **§ 13l Abs 1 BUAG:** „Arbeitnehmer haben nach Vollendung des 58. Lebensjahres, sofern sie in keinem Arbeitsverhältnis mehr stehen“, mit „1. mindestens 520 Beschäftigungswochen nach Vollendung des 40. Lebensjahres“ und „2. mindestens 30 Beschäftigungswochen in einem solchen Arbeitsverhältnis nach Vollendung des 56. Lebensjahres.“
* **§ 13l Abs 2 BUAG:** „Die monatliche Höhe des Überbrückungsgeldes beträgt das 169,5-fache des kollektivvertraglichen Stundenlohns“
* **§ 13l Abs 3 BUAG:** „Das Überbrückungsgeld gebührt für einen Zeitraum von höchstens zwölf Monaten. Mit dem Tod des Arbeitnehmers endet der Anspruch auf Überbrückungsgeld.“
* **§ 1 BUAG-Überbrückungsgeldverordnung:** „Abweichend von § 13l Abs. 3 BUAG gebührt das Überbrückungsgeld für einen Zeitraum von höchstens 18 Monaten.“
* **§ 2 BUAG-Überbrückungsgeldverordnung:** „gilt für Arbeitnehmer, denen mit 1. Jänner 2016 oder einem späteren Zeitpunkt das Überbrückungsgeld zuerkannt wird.“
* **§ 13l Abs 4 BUAG:** „ist dem Arbeitnehmer monatlich im nachhinein am Ersten des Folgemonats“ auszuzahlen.
* **§ 13n Abs 1 BUAG:** „mindestens zwei Monate vor Beginn des Bezuges bei der Urlaubs- und Abfertigungskasse zu stellen.“
* **§ 13n Abs 3 BUAG:** „spätestens drei Arbeitstage vor dem vom Arbeitnehmer ursprünglich bekannt gegebenen Beginn des Überbrückungsgeldbezugs einzulangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 13l Abs 1, 2, 2a und 7 in der geltenden Fassung (BGBl. I Nr. 71/2021) gelten für Antragstellungen nach dem 31. März 2021 (§ 40 Abs 46 BUAG); für ältere Anträge gibt `anspruch` `none` (die Vorfassung `NOR40217508` rechnete mit 52 statt 260 Wochen Einstufung und kannte das Sonderruhegeld und den Ausschluss
bei Invaliditätspension nicht). Die Höchstdauer von 18 Monaten gilt für Zuerkennungen ab 1. Jänner 2016, Leistungen nach §§ 13l und 13m gebühren ab 1. Jänner 2015 (§ 40 Abs 25); davor `none`. § 13n Abs 3a gilt seit 1. April 2021.
Auch Monatsbetrag (`monatsbetrag`), Ruhen, Unterbrechung, Verlust, Auszahlungstag und die Fristen des § 13n antworten erst für Anträge (bei den Fristen: Eingänge) ab dem 1. April 2021; die Fassungen davor sind für diese Regeln nicht geprüft. Daten vor 2000 bekommen keine Antwort (`zaehlbar`).
`monatsbetragCent` und `monatsbetragTeilzeitCent` sind nur die Rechenformel.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BUAG §13l"` bei Justiz (auch `--entscheidungstexte`), VwGH und VfGH sowie `"BUAG §13n"` und `"BUAG §13q"` bei Justiz: kein Treffer.

## Annahmen (Lesart)

* **Alter:** „nach Vollendung des 58. Lebensjahres“ meint den Beginn des Bezugs am 58. Geburtstag oder danach (`vollendetAmAnfang`, § 903 Satz 1 ABGB).
* **Rundung:** Der Monatsbetrag wird kaufmännisch auf ganze Cent gerundet.
* **Verordnung:** Die Verordnung stützt sich auf die Ermächtigung in § 13l Abs 5 (früher Abs 1, 3 und 6); das Modell wendet ihre 18 Monate an.
* **Auszahlungstag (Abs 4):** Fällt der Erste auf Samstag, Sonntag oder einen Feiertag nach § 7 Abs 2 ARG, muss das Geld am nächsten früheren Tag, der keiner dieser Tage ist, zur Verfügung stehen.
* **Antragsfrist (§ 13n Abs 1):** Zwei Monate rückwärts nach dem Kalender (`monateZurueck`, fehlt der Tag, dessen letzter Tag); fällt das Ende auf einen freien Tag, ist offen, ob der frühere Werktag oder der Tag selbst gilt (§ 903 Satz 3 ABGB spiegelbildlich ist offen, OGH 10 ObS 90/20p).
* **Arbeitstag (§ 13n Abs 3, 3a):** Montag bis Freitag ohne Feiertage nach § 7 Abs 2 ARG; das Gesetz definiert den Begriff nicht.

## Befunde

* **18 statt 12 Monate:** Der Wortlaut des § 13l Abs 3 sagt zwölf Monate, die Verordnung hebt das für Zuerkennungen ab 2016 auf 18 Monate (`dauer_nach_verordnung`).
* Der Monatsbetrag ist das 169,5-fache des Stundenlohns ohne den Zuschlag von 20%, den die Winterfeiertage kennen (`beispiel_betrag`: 18 Euro geben 3 051 Euro).

## Nicht modelliert

* § 13l Abs 5 (Verordnung: Höhe, Dauer bis 24 Monate, Anzahl der Monatsentgelte), Abs 8 (Gleichstellung mit Entgelt, Sozialversicherung und Steuer), Abs 2 Satz 2 bis 4 (Lohnerhöhungen, vereinbarter Stundenlohn: Eingabe).
* § 43 Abs 4 (Spenglerbetriebe: welche Wochen beim selben Arbeitgeber für § 13l Abs 1 zählen; `wochenNach40` und `wochenNach56` sind Eingaben).
* § 13n Abs 2 (Verständigung des Arbeitgebers), § 13q (die Kündigungsfiktion steht in `BUAG.UeberbrueckungsAbgeltung`), die Verwaltung im Sachbereich (§ 13p).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13l, 13n BUAG, BUAG-Überbrückungsgeldverordnung (Anspruch, Höhe, Dauer, Ruhen, Auszahlung, Antragsfrist) | `dauer_nach_verordnung`, `monatsbetrag_monoton_lohn`, `teilzeit_hoechstens_vollzeit`

namespace AustrianLawLean.BUAG.Ueberbrueckungsgeld

open AustrianLawLean.AVG.Fristen (Datum Tag tagNr wtNr)
open AustrianLawLean.Grundlagen (Datum.le Datum.lt Datum.vollendetAmAnfang)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-! ## § 13l Abs 1: Anspruch -/

/-- Sachverhalt des § 13l Abs 1. -/
structure Antrag where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Antragstellung (§ 13n Abs 1). -/
  antragstellung : Datum
  /-- Beantragter Beginn des Bezugs. -/
  beginn : Datum
  /-- Der Arbeitnehmer steht beim Beginn in keinem Arbeitsverhältnis. -/
  keinArbeitsverhaeltnis : Bool
  /-- Im Anschluss besteht Anspruch auf Alters-, Korridor- oder Schwerarbeitspension oder Sonderruhegeld nach Art. X NSchG. -/
  anschlussAnspruch : Bool
  /-- Beschäftigungswochen nach Vollendung des 40. Lebensjahres in einem BUAG- und ASVG-pflichtigen Arbeitsverhältnis. -/
  wochenNach40 : Nat
  /-- Solche Wochen nach Vollendung des 56. Lebensjahres. -/
  wochenNach56 : Nat
  /-- Bis zum Anfallsalter wird eine Invaliditätspension nach § 254 ASVG bezogen (Satz 3). -/
  invaliditaetspensionBisAnfallsalter : Bool
  /-- Überbrückungsgeld wurde schon einmal bezogen (Abs 1: „einmaligen Anspruch“). -/
  schonBezogen : Bool
  deriving Repr

/-- Der erste Tag, für den § 13l in der geltenden Fassung gilt (Antragstellung). -/
def giltAb : Datum := ⟨2021, 4, 1⟩

/-- Liegt der Tag ab 2000? Nur dort zählt `Datum.toTag` richtig. -/
def zaehlbar (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- Gilt die modellierte Fassung am Tag `stichtag` (Antragstellung)? -/
def erfasst (stichtag : Datum) : Bool := !Datum.lt stichtag giltAb

/-- § 13l Abs 1: Besteht der Anspruch? `none` für Anträge vor dem 1. April 2021 (andere Fassung). -/
def anspruch (a : Antrag) : Option Bool :=
  if Datum.lt a.antragstellung giltAb then none
  else some (Datum.vollendetAmAnfang a.geburt a.beginn 58 && a.keinArbeitsverhaeltnis && a.anschlussAnspruch &&
    decide (520 ≤ a.wochenNach40) && decide (30 ≤ a.wochenNach56) && !a.invaliditaetspensionBisAnfallsalter && !a.schonBezogen)

/-- Ein Maurer, geboren am 10. Juni 1968, stellt am 2. März 2026 den Antrag für den Bezug ab 10. Juni 2026 (58. Geburtstag). -/
def beispielAntrag : Antrag :=
  { geburt := ⟨1968, 6, 10⟩, antragstellung := ⟨2026, 3, 2⟩, beginn := ⟨2026, 6, 10⟩, keinArbeitsverhaeltnis := true,
    anschlussAnspruch := true, wochenNach40 := 520, wochenNach56 := 30, invaliditaetspensionBisAnfallsalter := false, schonBezogen := false }

/-- Beispiele (Grenzen auf beiden Seiten): am 58. Geburtstag Anspruch, am Vortag nicht; 519 oder 29 Wochen genügen nicht; jeder der übrigen Gründe schließt aus; ein Antrag am 31. März 2021 ist nicht beantwortet, am 1. April 2021 schon. -/
theorem beispiel_anspruch_buag :
    anspruch beispielAntrag = some true ∧
    anspruch { beispielAntrag with beginn := ⟨2026, 6, 9⟩ } = some false ∧
    anspruch { beispielAntrag with wochenNach40 := 519 } = some false ∧
    anspruch { beispielAntrag with wochenNach56 := 29 } = some false ∧
    anspruch { beispielAntrag with keinArbeitsverhaeltnis := false } = some false ∧
    anspruch { beispielAntrag with anschlussAnspruch := false } = some false ∧
    anspruch { beispielAntrag with invaliditaetspensionBisAnfallsalter := true } = some false ∧
    anspruch { beispielAntrag with schonBezogen := true } = some false ∧
    anspruch { beispielAntrag with antragstellung := ⟨2021, 3, 31⟩ } = none ∧
    anspruch { beispielAntrag with antragstellung := ⟨2021, 4, 1⟩ } = some true := by
  decide

/-! ## § 13l Abs 2 und 2a: Höhe -/

/-- § 13l Abs 2: Der Monatsbetrag in Cent: 169,5 mal der kollektivvertragliche Stundenlohn (339/2), kaufmännisch gerundet. -/
def monatsbetragCent (stundenlohnCent : Nat) : Nat := (339 * stundenlohnCent + 1) / 2

/-- § 13l Abs 2a: Teilzeit: 169,5-facher Stundenlohn mal vereinbarte Wochenstunden durch die regelmäßigen Wochenstunden der übrigen Arbeitnehmer (beide in derselben Einheit), kaufmännisch gerundet. `none` ohne Stunden der übrigen Arbeitnehmer. -/
def monatsbetragTeilzeitCent (stundenlohnCent eigene uebrige : Nat) : Option Nat :=
  if uebrige = 0 then none else some ((339 * stundenlohnCent * eigene + uebrige) / (2 * uebrige))

/-- § 13l Abs 2: Höherer Lohn, nie weniger Geld. -/
theorem monatsbetrag_monoton_lohn {s s' : Nat} (h : s ≤ s') : monatsbetragCent s ≤ monatsbetragCent s' := by
  unfold monatsbetragCent
  omega

/-- § 13l Abs 2a: Wer höchstens die Stunden der übrigen arbeitet, bekommt höchstens den Vollzeitbetrag. -/
theorem teilzeit_hoechstens_vollzeit (s eigene uebrige b : Nat) (h : eigene ≤ uebrige)
    (hb : monatsbetragTeilzeitCent s eigene uebrige = some b) : b ≤ monatsbetragCent s := by
  unfold monatsbetragTeilzeitCent at hb
  unfold monatsbetragCent
  split at hb
  · cases hb
  next hu =>
    cases hb
    have h1 : 339 * s * eigene ≤ 339 * s * uebrige := Nat.mul_le_mul_left _ h
    have h2 : (339 * s * eigene + uebrige) / (2 * uebrige) ≤ (339 * s * uebrige + uebrige) / (2 * uebrige) :=
      Nat.div_le_div_right (Nat.add_le_add_right h1 _)
    have h3 : (339 * s * uebrige + uebrige) / (2 * uebrige) = (339 * s + 1) / 2 := by
      have e : 339 * s * uebrige + uebrige = (339 * s + 1) * uebrige := by rw [Nat.add_mul, Nat.one_mul]
      rw [e, Nat.mul_div_mul_right _ _ (Nat.pos_of_ne_zero hu)]
    omega

/-- § 13l Abs 2 und 2a: Der Monatsbetrag zum Antrag vom Tag `stichtag`; `none` vor dem 1. April 2021 und ohne Stunden der
    übrigen Arbeitnehmer (`uebrige = 0`). Vollzeit: `eigene = uebrige`. -/
def monatsbetrag (stichtag : Datum) (stundenlohnCent eigene uebrige : Nat) : Option Nat :=
  if !erfasst stichtag || uebrige == 0 then none
  else if eigene = uebrige then some (monatsbetragCent stundenlohnCent)
  else monatsbetragTeilzeitCent stundenlohnCent eigene uebrige

/-- § 13l Abs 2a Satz 2: Die durchschnittliche Stundenzahl bei wechselnden Zeiten, gewichtet nach den Wochen: Summe (Wochen mal Stunden) und Summe der Wochen. Bei mehr als 520 Wochen nennt der Aufrufer nur die 520 Wochen mit den höchsten Stunden (Satz 3). -/
def durchschnittStunden (zeiten : List (Nat × Nat)) : Nat × Nat :=
  (zeiten.foldl (fun a z => a + z.1 * z.2) 0, zeiten.foldl (fun a z => a + z.1) 0)

/-- Beispiele (Nicht-Leerheit): 18 Euro geben 3 051,00 Euro; 20 von 39 Stunden geben 1 564,62 Euro; 260 Wochen mit 39 und 260 Wochen mit 19 Stunden ergeben im Schnitt 29 Stunden (15 080 durch 520). -/
theorem beispiel_betrag :
    monatsbetragCent 1800 = 305100 ∧ monatsbetragTeilzeitCent 1800 20 39 = some 156462 ∧
    monatsbetragTeilzeitCent 1800 39 39 = some 305100 ∧ monatsbetragTeilzeitCent 1800 20 0 = none ∧
    monatsbetrag ⟨2026, 3, 2⟩ 1800 0 0 = none ∧
    monatsbetrag ⟨2021, 3, 31⟩ 1800 39 39 = none ∧ monatsbetrag ⟨2021, 4, 1⟩ 1800 39 39 = some 305100 ∧ monatsbetrag ⟨2026, 3, 2⟩ 1800 20 39 = some 156462 ∧ durchschnittStunden [(260, 39), (260, 19)] = (15080, 520) := by
  decide

/-! ## § 13l Abs 3 und Verordnung: Höchstdauer -/

/-- § 13l Abs 3 mit § 1 und § 2 der Verordnung: Höchstzahl der Bezugsmonate nach dem Tag der Zuerkennung; `none` vor 2015 (noch keine Leistungen). -/
def hoechstMonate (zuerkennung : Datum) : Option Nat :=
  if Datum.lt zuerkennung ⟨2015, 1, 1⟩ then none
  else if Datum.lt zuerkennung ⟨2016, 1, 1⟩ then some 12 else some 18

/-- Befund (Verordnung § 1, § 2): Ab der Zuerkennung 2016 sind es 18 Monate, im Jahr 2015 zwölf, davor keine Antwort. -/
theorem dauer_nach_verordnung :
    hoechstMonate ⟨2014, 12, 31⟩ = none ∧ hoechstMonate ⟨2015, 1, 1⟩ = some 12 ∧ hoechstMonate ⟨2015, 12, 31⟩ = some 12 ∧ hoechstMonate ⟨2016, 1, 1⟩ = some 18 ∧ hoechstMonate ⟨2026, 3, 2⟩ = some 18 := by
  decide

/-! ## § 13l Abs 6, 7 und 9: Unterbrechung, Ruhen, Verlust -/

/-- Umstände eines Kalendermonats mit Bezug. -/
structure Monat where
  /-- Arbeitsverhältnis zu einem BUAG-Betrieb (Abs 7 Z 1). -/
  buagArbeitsverhaeltnis : Bool
  /-- Es ist die Wiederaufnahme beim letzten Arbeitgeber nach Abs 6 (dann ist es eine Unterbrechung, kein Ruhen). -/
  unterbrechungNachAbs6 : Bool
  /-- Einkommen aus anderer Erwerbstätigkeit in Cent im Monat. -/
  andereEinkuenfteCent : Nat
  /-- Die Geringfügigkeitsgrenze nach § 5 Abs 2 ASVG in Cent (ändert sich jährlich: Eingabe). -/
  grenzeCent : Nat
  /-- Urlaubsersatzleistung oder Urlaubsabfindung wird für diesen Zeitraum bezogen (Z 3). -/
  urlaubsersatzOderAbfindung : Bool
  /-- Befristete Invaliditätspension, Rehabilitations-, Umschulungs- oder Übergangsgeld wird bezogen (Z 4). -/
  krankheitsbezogeneLeistung : Bool
  deriving Repr

/-- § 13l Abs 7: Ruht der Bezug in diesem Monat? `stichtag` ist der Tag der Antragstellung, `none` vor dem 1. April 2021. Z 1 gilt nicht für die Wiederaufnahme nach Abs 6 (dort ruht nichts, sondern der Bezug ist unterbrochen); Z 2 erst über der Grenze. -/
def ruht (stichtag : Datum) (m : Monat) : Option Bool :=
  if !erfasst stichtag then none
  else some <| (m.buagArbeitsverhaeltnis && !m.unterbrechungNachAbs6) || decide (m.grenzeCent < m.andereEinkuenfteCent) || m.urlaubsersatzOderAbfindung || m.krankheitsbezogeneLeistung

/-- § 13l Abs 6: Die Unterbrechung ist einmal möglich, für ganze Kalendermonate, mit Wiederaufnahme beim letzten Arbeitgeber im vereinbarten Ausmaß. -/
def unterbrechungZulaessig (stichtag : Datum) (schonUnterbrochen letzterArbeitgeber vereinbartesAusmass : Bool) (monate : Nat) : Option Bool :=
  if !erfasst stichtag then none
  else some <| !schonUnterbrochen && letzterArbeitgeber && vereinbartesAusmass && decide (1 ≤ monate)

/-- § 13l Abs 9: Der Anspruch geht verloren, wenn Einkommen aus Erwerbstätigkeit bezogen wird und der Bezieher weiß oder wissen musste, dass keine Anmeldung zur Sozialversicherung erfolgt ist. -/
def anspruchVerloren (stichtag : Datum) (erwerbseinkommen anmeldungErfolgt : Bool) (wusste : Wertung) : Option Wertung :=
  if !erfasst stichtag then none
  else some <| if erwerbseinkommen && !anmeldungErfolgt then wusste else .nein

/-- Ein gewöhnlicher Bezugsmonat ohne Ruhensgrund. -/
def beispielMonat : Monat :=
  { buagArbeitsverhaeltnis := false, unterbrechungNachAbs6 := false, andereEinkuenfteCent := 50000, grenzeCent := 55110, urlaubsersatzOderAbfindung := false, krankheitsbezogeneLeistung := false }

/-- Beispiele (Grenzen auf beiden Seiten): Einkommen genau in Höhe der Grenze ruht nicht, ein Cent darüber ruht; jeder der anderen Gründe lässt den Bezug ruhen; die Wiederaufnahme nach Abs 6 ist kein Ruhen. Die Unterbrechung geht nur einmal. -/
theorem beispiel_ruhen :
    ruht ⟨2026, 3, 2⟩ beispielMonat = some false ∧ ruht ⟨2026, 3, 2⟩ { beispielMonat with andereEinkuenfteCent := 55110 } = some false ∧ ruht ⟨2026, 3, 2⟩ { beispielMonat with andereEinkuenfteCent := 55111 } = some true ∧
    ruht ⟨2026, 3, 2⟩ { beispielMonat with buagArbeitsverhaeltnis := true } = some true ∧ ruht ⟨2026, 3, 2⟩ { beispielMonat with buagArbeitsverhaeltnis := true, unterbrechungNachAbs6 := true } = some false ∧
    ruht ⟨2026, 3, 2⟩ { beispielMonat with urlaubsersatzOderAbfindung := true } = some true ∧ ruht ⟨2026, 3, 2⟩ { beispielMonat with krankheitsbezogeneLeistung := true } = some true ∧
    unterbrechungZulaessig ⟨2026, 3, 2⟩ false true true 1 = some true ∧ unterbrechungZulaessig ⟨2026, 3, 2⟩ true true true 1 = some false ∧ unterbrechungZulaessig ⟨2026, 3, 2⟩ false true true 0 = some false ∧ unterbrechungZulaessig ⟨2026, 3, 2⟩ false false true 1 = some false ∧
    anspruchVerloren ⟨2026, 3, 2⟩ true false .ja = some .ja ∧ anspruchVerloren ⟨2026, 3, 2⟩ true false .nein = some .nein ∧ anspruchVerloren ⟨2026, 3, 2⟩ true true .ja = some .nein ∧ anspruchVerloren ⟨2026, 3, 2⟩ false false .ja = some .nein  ∧
    ruht ⟨2021, 3, 31⟩ beispielMonat = none ∧ unterbrechungZulaessig ⟨2021, 3, 31⟩ false true true 1 = none ∧ anspruchVerloren ⟨2021, 3, 31⟩ true false .ja = none := by
  decide

/-! ## § 13l Abs 4: Auszahlungstag -/

/-- § 13l Abs 4: Samstag, Sonntag oder gesetzlicher Feiertag (§ 7 Abs 2 ARG). -/
def freierTag (t : Tag) : Bool :=
  decide (5 ≤ wtNr t) || AustrianLawLean.ARG.Feiertage.istFeiertag (AustrianLawLean.Grundlagen.Datum.ofTag t)

/-- Der letzte Tag bis `t`, der nicht frei ist (höchstens `n` Schritte zurück). -/
def zurueck : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if freierTag t then zurueck n (t - 1) else t

/-- § 13l Abs 4: Der Tag, an dem das Geld für den Monat vor dem Ersten `erster` spätestens zur Verfügung stehen muss; `stichtag` ist der Tag der Antragstellung. `none` vor dem 1. April 2021 und wenn `erster` kein Monatserster ist. -/
def auszahlungstag (stichtag erster : Datum) : Option Tag :=
  if !erfasst stichtag || !zaehlbar erster || erster.tag != 1 then none else some (zurueck 10 erster.toTag)

/-- Beispiele: Der 1. Juli 2026 (Mittwoch) bleibt; der 1. August 2026 (Samstag) rückt auf Freitag, 31. Juli; der 1. November 2026 (Sonntag, Allerheiligen) auf Freitag, 30. Oktober; der 1. Jänner 2027 (Feiertag) auf Donnerstag, 31. Dezember 2026. -/
theorem beispiel_auszahlung_buag :
    auszahlungstag ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩ = some (tagNr 2026 7 1) ∧ auszahlungstag ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ = some (tagNr 2026 7 31) ∧ auszahlungstag ⟨2026, 3, 2⟩ ⟨2026, 11, 1⟩ = some (tagNr 2026 10 30) ∧ auszahlungstag ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ = some (tagNr 2026 12 31) ∧
      auszahlungstag ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = none ∧
      auszahlungstag ⟨2021, 3, 31⟩ ⟨2026, 7, 1⟩ = none ∧ auszahlungstag ⟨2026, 3, 2⟩ ⟨1999, 7, 1⟩ = none := by
  decide +kernel

/-! ## § 13n Abs 1, 3 und 3a: Fristen -/

/-- § 13n Abs 1: Ist der Antrag am Tag `eingang` rechtzeitig (mindestens zwei Monate vor Beginn, gerechnet mit `monateZurueck`)? Fällt der letzte Tag auf einen Sonn- oder Feiertag, ist zwischen dem vorangehenden Werktag (§ 903 Satz 3 ABGB spiegelbildlich, `Grundlagen.Fristende.vorangehenderWerktag`; der Samstag ist Werktag) und dem rechnerischen Tag offen (Lesart). `none` für Anträge vor dem 1. April 2021. -/
def antragRechtzeitig (beginn eingang : Datum) : Option Wertung :=
  if !erfasst eingang || !zaehlbar beginn then none
  else
    let letzter := (monateZurueck beginn 2).toTag
    some <| if eingang.toTag ≤ AustrianLawLean.Grundlagen.Fristende.vorangehenderWerktag AustrianLawLean.Grundlagen.Fristende.argKalender letzter then .ja
      else if eingang.toTag ≤ letzter then .offen
      else .nein

/-- § 13n Abs 3 und 3a: Der Tag, `n` Arbeitstage vor `t` (höchstens `fuel` Schritte). -/
def arbeitstageVor : Nat → Nat → Tag → Tag
  | 0, _, t => t
  | _, 0, t => t
  | fuel + 1, n + 1, t => if freierTag (t - 1) then arbeitstageVor fuel (n + 1) (t - 1) else arbeitstageVor fuel n (t - 1)

/-- § 13n Abs 3: Langt die Nachricht über die Verschiebung des Beginns spätestens drei Arbeitstage vor dem ursprünglich bekannt gegebenen Beginn ein? -/
def verschiebungsMeldungRechtzeitig (urspruenglich eingang : Datum) : Option Bool :=
  if !erfasst eingang || !zaehlbar urspruenglich then none else some (decide (eingang.toTag ≤ arbeitstageVor 20 3 urspruenglich.toTag))

/-- § 13n Abs 3a: Ist die Bekanntgabe der Unterbrechung mindestens drei Arbeitstage vor der Wiederaufnahme des Arbeitsverhältnisses erfolgt? -/
def unterbrechungsMeldungRechtzeitig (wiederaufnahme eingang : Datum) : Option Bool :=
  if !erfasst eingang || !zaehlbar wiederaufnahme then none else some (decide (eingang.toTag ≤ arbeitstageVor 20 3 wiederaufnahme.toTag))

/-- § 13n Abs 3a: Ist der neuerliche Bezug zwei Wochen vor dem Ende der Unterbrechung bekannt gegeben? -/
def neuerlicherBezugRechtzeitig (ende eingang : Datum) : Option Bool :=
  if !erfasst eingang || !zaehlbar ende then none else some (decide (eingang.toTag + 14 ≤ ende.toTag))

/-- Beispiele (§ 13n Abs 3a): Wiederaufnahme am Montag, 6. Juli 2026: bis Mittwoch, 1. Juli; Ende der Unterbrechung am 31. August: neuerlicher Bezug bis 17. August bekannt zu geben. -/
theorem beispiel_unterbrechung :
    unterbrechungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 1⟩ = some true ∧ unterbrechungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 2⟩ = some false ∧
    neuerlicherBezugRechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 8, 17⟩ = some true ∧ neuerlicherBezugRechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 8, 18⟩ = some false := by
  decide +kernel

/-- Beispiele: Beginn 1. Juli 2026: zwei Monate davor ist der 1. Mai (Feiertag, Freitag): bis 30. April rechtzeitig, am 1. Mai offen, am 2. Mai zu spät. Beginn 10. Juni 2026: bis 10. April rechtzeitig (Freitag). Beginn 4. Juni 2026: der 4. April ist ein Samstag, ein Werktag: rechtzeitig, am 5. April zu spät. Die Nachricht über die Verschiebung eines Beginns am Montag, 6. Juli 2026,
    muss bis Mittwoch, 1. Juli, einlangen. -/
theorem beispiel_fristen_buag :
    antragRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 4, 30⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 5, 1⟩ = some .offen ∧ antragRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 5, 2⟩ = some .nein ∧
    antragRechtzeitig ⟨2026, 6, 4⟩ ⟨2026, 4, 4⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 6, 4⟩ ⟨2026, 4, 5⟩ = some .nein ∧
    antragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 4, 11⟩ = some .nein ∧
    verschiebungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 1⟩ = some true ∧ verschiebungsMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 2⟩ = some false ∧
    monateZurueck ⟨2026, 4, 30⟩ 2 = ⟨2026, 2, 28⟩ ∧ monateZurueck ⟨2027, 2, 15⟩ 2 = ⟨2026, 12, 15⟩ ∧
    antragRechtzeitig ⟨2021, 6, 1⟩ ⟨2021, 3, 31⟩ = none ∧ verschiebungsMeldungRechtzeitig ⟨1999, 7, 6⟩ ⟨2026, 7, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.BUAG.Ueberbrueckungsgeld

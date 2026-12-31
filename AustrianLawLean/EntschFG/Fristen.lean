import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Entschädigungsfondsgesetz: Fristen (§ 8 Antragsfrist, § 13a Verjährung, § 29 Antragsfrist Schiedsinstanz, § 38 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: § 8 (`NOR40016494`), § 13a (`NOR40144642`), § 29 (`NOR40087246`), § 38 (`NOR40144640`); Gesetzesnummer `20001181`,
geltende Fassung am 30. Dezember 2026 (RIS). Seit dem 28. Mai 2001 gilt § 8, seit dem 26. April 2007 § 29, seit dem 1. Jänner 2013
§ 13a und § 38. Vorfassungen: Der Index führt für § 13a keine frühere Fassung. Für § 29 gilt die Vorfassung bis zum 25. April 2007
und für § 38 die bis zum 31. Dezember 2012; beide sind nicht gelesen, darum antworten die Funktionen für Daten vor diesen Tagen mit `offen`.

Das Inkrafttreten des Gesetzes nennt der Gesamttext nicht (§ 45 regelt nur die Novellen). Für § 8 ist es darum eine Eingabe
(`inKraft`); im Beispiel steht der 28. Mai 2001, der Tag, ab dem die RIS-Fassung seit 2001 gilt (Lesart, nicht aus der Stammfassung).

**Was gerechnet wird.** (a) § 8: Frist von 24 Monaten nach dem Inkrafttreten. (b) § 29: Frist für Anträge an die Schiedsinstanz
bis 31. Dezember 2007 (abgelaufen; die Funktion dient der Prüfung alter Daten). (c) § 13a: Verjährung von Ansprüchen nach Teil 1 fünf
Jahre nach dem Tag der Zustellung der Entscheidung des Antragskomitees, frühestens mit dem Ablauf des 31. Dezember 2017.
(d) § 38 Abs 1 und 2: Ein Land oder eine Gemeinde kann die Schiedsinstanz bis 31. Dezember 2013 vorsehen; die Antragsfrist endet
mit dem Ablauf des 24. Kalendermonats nach dem Gebrauch.

**Was nicht gerechnet wird.** § 2 Abs 1 (Zurverfügungstellung der Mittel binnen 30 Tagen nach Abweisung der US-Klagen): Pflicht
des Bundes, kein Recht der Antragsteller, und der Tag der Abweisung steht nicht im Gesetz. § 4 Abs 3 und § 23 Abs 4 (60 Tage zur
Einigung über den Vorsitz): Ordnungsfrist, ohne Rechtsfolge im Text. § 33 (sechs Monate für Empfehlungen der Schiedsinstanz):
Ordnungsfrist ohne Rechtsfolge. § 38 Abs 1 Satz 1 mit der Kostentragung: keine Frist.

**Zählweise (Annahmen).**
(1) „24 Monate nach …“ (§ 8) sind vollendete Monate: `Datum.plusMonate`, der Tag bleibt, fehlt er, gilt der letzte Tag des
Zielmonats (Klemmregel, § 902 Abs 2 ABGB). Der 28. Mai 2001 führt zum 28. Mai 2003.
(2) „Ablauf des 24. Kalendermonats nach dem Zeitpunkt“ (§ 38 Abs 2) zählt Kalendermonate: Der Monat des Gebrauchs ist der nullte,
das Fristende ist der letzte Tag des 24. Monats danach (`monatsEnde`). Ein Gebrauch am 15. März 2013 endet am 31. März 2015 und nicht
am 15. März 2015.
(3) Die Verjährung (§ 13a) läuft fünf Jahre ab dem Folgetag der Zustellung („nach Ablauf des Tages der Zustellung“: der Tag der
Zustellung zählt nicht). Der Lauf endet mit dem Tag vor dem Jahrestag des Folgetages, das ist der Jahrestag der Zustellung selbst
(`plusJahre 5`). Ob für die Verjährung die Verschiebung nach § 903 ABGB oder § 33 Abs 2 AVG gilt, sagt der Text nicht.
(4) Fällt ein Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist offen, ob es nach § 33 Abs 2 AVG auf den nächsten
Werktag rückt (`rechtzeitigMitOderOhneVerschiebung`). Der Text ordnet für diese Fristen keine Verschiebung an; ob sie gilt, bleibt
eine offene Lesart. Die Verschiebung nach § 33 Abs 2 AVG ist für einen Fonds nicht gesichert, darum keine feste Antwort am
Tag danach.

**Frühjahr 2020 (COVID-19).** Die Antragsfristen liefen 2020 nicht mehr: § 8 endete 2003, § 29 2007, § 38 Abs 2 spätestens 2015
(Länder, Gebrauch bis 31. Dezember 2013). Die Verjährung (§ 13a) ist materielles Recht. Ob die COVID-19-Hemmung (§§ 1, 2 COVID-19-VwBG,
1. COVID-19-JuBG) auch sie erfasst, ist nicht geprüft. Die Hemmung verlängert eine Frist um höchstens 40 Tage
(`Grundlagen.HemmungFruehjahr2020`). Darum gibt `nochNichtVerjaehrt` für eine Verjährung, deren Lauf die Zeit vom 22. März bis 30. April
2020 berührt, nach dem Ende `offen` bis 40 Tage nach dem Ende (samt möglicher Verschiebung) und danach `nein`.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: nach der Norm §§ 8, 13a und 38 bei Justiz, VwGH und VfGH und § 29 bei der Justiz (kein Treffer; die
Normsuche findet auch sonst zu diesem Gesetz nichts). Die Wortsuche ‚Entschädigungsfondsgesetz‘ ergab Treffer bei der Justiz (9,
bis auf den Rechtssatz RS0042656 geöffnet), beim VwGH (2009/08/0016 und 2003/08/0227, beide zu § 502 Abs 6 ASVG) und beim VfGH
(G 98/05 zu § 28 und B 783/04 zu § 34), keine beim BVwG und beim LVwG. Keine der geöffneten Entscheidungen legt §§ 8, 13a, 29 oder 38 aus.

* OGH 30. September 2002, 1 Ob 149/02x (RS0117209): »Sie bringt zum Ausdruck, dass es jedenfalls unangemessen wäre, Entschädigungsansprüchen von Opfern politischer Verfolgung den auf eine verspätete Antragstellung von allenfalls wenigen Wochen gestützten Einwand der Verjährung mit Aussicht auf Erfolg entgegensetzen zu können.« Der Rechtssatz nennt keinen Paragraphen (Norm ‚allg‘) und spricht allgemein von Entschädigungsansprüchen; eine Übertragung auf § 8 oder § 13a wäre Analogie. Der Entscheidungstext (ECLI:AT:OGH0002:2002:0010OB00149.02X.0930.000, gelesen am 30. Dezember 2026) betrifft einen Anspruch gegen den Bund aus Art 24 Z 2 StV 1955 und dessen Verjährung; das Entschädigungsfondsgesetz (§§ 1 und 7) dient dort nur als Wertmaßstab, zu den Antragsfristen der §§ 8, 13a, 29 und 38 sagt die Entscheidung nichts.

## Spannungen

Keine.

## Geltungsbeginn

§ 8 gilt in der Fassung seit 28. Mai 2001, § 29 seit 26. April 2007 (Vorfassung bis dahin nicht gelesen: `schiedsinstanzFrist` gibt
für Anträge vor diesem Tag `offen`), § 13a und § 38 seit 1. Jänner 2013 (Vorfassung von § 38 bis 2012 nicht gelesen: `laenderGebrauch`
und `laenderAntrag` geben vor diesem Tag `offen`). Die Fristen laufen am Tag der Eingabe.

## Befunde

* **Die Frist des § 8 ist seit 2003 abgelaufen.** Wer nach dem Inkrafttreten nicht fristgerecht beim Fonds beantragt hat, kann sich
  auf § 8 nicht berufen. Die Funktion `antragsfrist8` gibt darum für jeden Tag nach dem Ende `nein`, außer in der Zone einer
  möglichen Verschiebung (`offen`).
* **Die Verjährung endet nie vor dem 31. Dezember 2017.** Bei einer Zustellung bis zum 31. Dezember 2012 gilt der Ablauf dieses Tages,
  nicht die Fünfjahresfrist (`verjaehrungsEnde`, Beispiel; Allsatz `verjaehrungsEnde_nicht_vor_2017`).
* **Die Frist der Länder hängt am Kalendermonat, nicht am Tag.** Ein Gebrauch am 15. März 2013 endet am 31. März 2015, nach dem
  Vollmonatsweg wäre es der 15. März 2015 (`monatsEnde_nicht_plusMonate`).

## Annahmen

* Die Verjährung (§ 13a) ist weder gehemmt noch unterbrochen (§§ 1494 bis 1497 ABGB sind nicht geprüft).
* Das Inkrafttreten (§ 8) und der Tag der Zustellung (§ 13a) und des Gebrauchs (§ 38) sind Eingaben. Die Funktionen rechnen nicht
  mit einem Datum, das der Text nicht nennt.
* Alle Ergebnisse sind Auskünfte über die Fristen selbst. Ob ein Anspruch besteht (§ 7: ‚Auf diese Leistungen besteht kein
  Rechtsanspruch‘; § 13a gilt nur für Ansprüche nach Teil 1), ist nicht Gegenstand dieses Moduls.

## Nicht modelliert

* § 2 Abs 1 (Mittel binnen 30 Tagen nach Abweisung der US-Klagen): Pflicht des Bundes, Tag der Abweisung nicht im Gesetz.
* § 4 Abs 3, § 23 Abs 4 (60 Tage für den Vorsitz) und § 33 (sechs Monate für die Schiedsinstanz): Ordnungsfristen ohne Rechtsfolge.
* § 13a: Hemmung der Verjährung durch Verfahren ist im Text nicht geregelt und hier nicht angenommen; die COVID-19-Hemmung nur als
  Offen-Ausgang (Kopf).
* § 38 Abs 1: Kostentragung der Länder und Gemeinden; Vorfassungen der §§ 29 und 38.
* § 16 (Forderungsbetrag und Zuerkennungsbetrag je Antrag), §§ 5, 18, 19 bis 22 (Quoten, Kategorien, Versicherungspolizzen), §§ 23 bis 37 (Schiedsinstanz,
  Empfehlungen): Beträge und Verfahren, eigenes Vorhaben.
* § 39 (Frist von zwei Monaten) und die Berichtstermine der §§ 4 Abs 6 und 23 Abs 6.
* Anlage 1 (Begriff ‚österreichische Unternehmen‘): Definition, keine Frist.

## Stellen ohne eigene Rechnung

@nicht-modelliert p38/abs1/satz2: wer die Kosten trägt, hängt allein daran, dass das Land oder die Gemeinde die Schiedsinstanz vorsieht
@nicht-modelliert p38/abs2/satz2: Bekanntmachungspflicht des Fonds ohne Rechtsfolge für Antragsteller

-/

-- Modultabelle: §§ 8, 13a, 29, 38 Abs 1 und 2 Entschädigungsfondsgesetz (Antragsfrist, Verjährung, Schiedsinstanz, Länder) | `beispiel_antragsfrist8`, `beispiel_verjaehrung_fruehestens`, `monatsEnde_nicht_plusMonate`

namespace AustrianLawLean.EntschFG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 8: Das Ende der Antragsfrist sind 24 vollendete Monate nach dem Inkrafttreten (`inKraft`, Eingabe; Zählweise (1) im Kopf). -/
def antragsfristEnde (inKraft : Datum) : Datum := inKraft.plusMonate 24

/-- § 8 Satz 1: „Anträge auf Leistungen sind bis spätestens 24 Monate nach In-Kraft-Treten … einzubringen.“ Ob der Antrag am Tag
`tag` rechtzeitig ist: `ja` bis zum Ende, `nein` nach dem Ende, `offen` in der Zone einer möglichen Verschiebung (Lesart, Kopf (4)).
Stelle: § 8.

@key p8/t1 -/
def antragsfrist8 (inKraft tag : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (antragsfristEnde inKraft) tag

/-- § 29: „Anträge an die Schiedsinstanz sind bis spätestens 31. Dezember 2007 … einzubringen.“ Der 31. Dezember 2007 ist ein
Montag, darum verschiebt sich das Ende nicht; die Funktion liefert `ja` bis zu diesem Tag und `nein` danach. Vor dem 26. April 2007
(Vorfassung, nicht gelesen) `offen`. Stelle: § 29.

@key p29/t1 -/
def schiedsinstanzFrist (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2007, 4, 26⟩ then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨2007, 12, 31⟩ tag

/-- § 13a: „verjähren in fünf Jahren nach Ablauf des Tages der Zustellung der Entscheidung …, frühestens jedoch mit Ablauf des
31. Dezember 2017.“ Das Ende ist der spätere von zwei Tagen: der Jahrestag der Zustellung (Zählweise (3)) und der 31. Dezember 2017.
Stelle: § 13a. -/
def verjaehrungsEnde (zustellung : Datum) : Datum :=
  let fuenfJahre := zustellung.plusJahre 5
  if Datum.lt fuenfJahre ⟨2017, 12, 31⟩ then ⟨2017, 12, 31⟩ else fuenfJahre

/-- § 13a: Der Anspruch ist am Tag `tag` noch nicht verjährt: `ja` bis zum Ende, `nein` nach dem Ende, `offen` in der Zone einer
möglichen Verschiebung (Kopf (4)). Überlappt der Lauf der Frist die Frühjahrsperiode 2020 (22. März bis 30. April), ist nach dem Ende
`offen` bis 40 Tage nach dem Ende und danach `nein` (Kopf, COVID-19). Stelle: § 13a.

@key p13a/t1 -/
def nochNichtVerjaehrt (zustellung tag : Datum) : Wertung :=
  let ende := verjaehrungsEnde zustellung
  if Datum.le (zustellung.plusTage 1) ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende then
    (if Datum.le tag ende then .ja
     else if Fristende.rechtzeitigMitOderOhneVerschiebung (ende.plusTage 40) tag = .nein then .nein
     else .offen)
  else Fristende.rechtzeitigMitOderOhneVerschiebung ende tag

/-- § 38 Abs 1: Das Land oder die Gemeinde kann die Schiedsinstanz „bis 31. Dezember 2013“ vorsehen. Der Gebrauch (`gebrauch`) liegt
in der Fassung seit 1. Jänner 2013 (§ 45 Abs 2) bis zu diesem Tag: `ja`, danach `nein`. Vor dem 1. Jänner 2013 gilt eine
Vorfassung, die nicht gelesen ist: `offen`. Stelle: § 38 Abs 1.

@key p38/abs1/satz1 -/
def laenderGebrauch (gebrauch : Datum) : Wertung :=
  if Datum.lt gebrauch ⟨2013, 1, 1⟩ then .offen
  else if Datum.le gebrauch ⟨2013, 12, 31⟩ then .ja
  else .nein

/-- Der letzte Tag des `n`-ten Kalendermonats nach dem Monat von `d` (der Monat von `d` ist der nullte). Zählweise (2) im Kopf. -/
def monatsEnde (d : Datum) (n : Nat) : Datum :=
  let gm := d.monat - 1 + n
  let j := d.jahr + gm / 12
  let m := gm % 12 + 1
  ⟨j, m, Datum.tageImMonat j m⟩

/-- § 38 Abs 2: „Abweichend von § 29 endet die Antragsfrist mit Ablauf des 24. Kalendermonats nach dem Zeitpunkt, zu dem das Land
oder die Gemeinde von der Möglichkeit des Abs. 1 Gebrauch gemacht hat.“ Ist der Gebrauch nach § 38 Abs 1 nicht rechtzeitig
(`nein`), gibt es keine Antragsfrist nach Abs 2 (`nein`); bei einem offenen Gebrauch ist die Antwort `offen`. Sonst gilt die Zone der
möglichen Verschiebung (Kopf (4)). Stelle: § 38 Abs 2.

@key p38/abs2/satz1 -/
def laenderAntrag (gebrauch tag : Datum) : Wertung :=
  match laenderGebrauch gebrauch with
  | .nein => .nein
  | .offen => .offen
  | .ja => Fristende.rechtzeitigMitOderOhneVerschiebung (monatsEnde gebrauch 24) tag

/-! ## Beispiele und Sätze -/

/-- Beispiel: Die Antragsfrist des § 8 für ein Inkrafttreten am 28. Mai 2001 endet am 28. Mai 2003 (ein Mittwoch). Am 28. Mai 2003
ist der Antrag rechtzeitig, am 29. Mai 2003 nicht mehr. -/
theorem beispiel_antragsfrist8 :
    antragsfrist8 ⟨2001, 5, 28⟩ ⟨2003, 5, 28⟩ = .ja ∧
      antragsfrist8 ⟨2001, 5, 28⟩ ⟨2003, 5, 29⟩ = .nein := by
  decide +kernel

/-- Beispiel: Eine Zustellung am 15. Juni 2010 führt nicht zu einer Verjährung am 15. Juni 2015: das Ende ist der 31. Dezember 2017
(§ 13a, „frühestens jedoch“). Am 30. Dezember 2017 ist der Anspruch noch nicht verjährt (`ja`). Der 31. Dezember 2017 ist ein
Sonntag; das Ende kann darum nach § 33 Abs 2 AVG auf den 2. Jänner 2018 rücken (Lesart). Am 31. Dezember 2017 ist es `ja`, am
1. Jänner 2018 (Feiertag) `offen`, am 2. Jänner 2018 (verschobenes Ende) `offen`, am 3. Jänner 2018 `nein`. -/
theorem beispiel_verjaehrung_fruehestens :
    verjaehrungsEnde ⟨2010, 6, 15⟩ = ⟨2017, 12, 31⟩ ∧
      nochNichtVerjaehrt ⟨2010, 6, 15⟩ ⟨2017, 12, 30⟩ = .ja ∧
      nochNichtVerjaehrt ⟨2010, 6, 15⟩ ⟨2017, 12, 31⟩ = .ja ∧
      nochNichtVerjaehrt ⟨2010, 6, 15⟩ ⟨2018, 1, 1⟩ = .offen ∧
      nochNichtVerjaehrt ⟨2010, 6, 15⟩ ⟨2018, 1, 2⟩ = .offen ∧
      nochNichtVerjaehrt ⟨2010, 6, 15⟩ ⟨2018, 1, 3⟩ = .nein := by
  decide +kernel

/-- Der Tag eines um Jahre verschobenen Datums ist höchstens der 31. (Klemmregel, `tageImMonat`). -/
theorem plusJahre_tag_le31 (z : Datum) (n : Nat) : (z.plusJahre n).tag ≤ 31 := by
  unfold Datum.plusJahre Datum.plusMonate
  dsimp only
  exact Nat.le_trans (Nat.min_le_right _ _) (by unfold Datum.tageImMonat; split <;> (try split) <;> omega)

/-- Allsatz zu § 13a: Das Ende der Verjährung liegt nie vor dem 31. Dezember 2017, für jede Zustellung. -/
theorem verjaehrungsEnde_nicht_vor_2017 (z : Datum) :
    Datum.le ⟨2017, 12, 31⟩ (verjaehrungsEnde z) = true := by
  unfold verjaehrungsEnde
  have hx := plusJahre_tag_le31 z 5
  by_cases h : Datum.lt (z.plusJahre 5) ⟨2017, 12, 31⟩ = true
  · simp [h, Datum.le]
  · have h' : Datum.lt (z.plusJahre 5) ⟨2017, 12, 31⟩ = false := by simpa using h
    simp only [h', Bool.false_eq_true, ↓reduceIte]
    generalize z.plusJahre 5 = X at hx h' ⊢
    obtain ⟨j, m, t⟩ := X
    simp [Datum.lt, Datum.le] at h' hx ⊢
    omega

/-- Frühjahr 2020: Endet die Verjährung am 1. April 2020 (Zustellung am 1. April 2015), ist nach dem Ende zunächst `offen`, nach mehr als
40 Tagen `nein`; ebenso bei einem Ende am 1. Jänner 2021, dessen Lauf durch die Frühjahrsperiode ging. -/
example : nochNichtVerjaehrt ⟨2015, 4, 1⟩ ⟨2020, 4, 1⟩ = .ja ∧ nochNichtVerjaehrt ⟨2015, 4, 1⟩ ⟨2020, 4, 2⟩ = .offen ∧
    nochNichtVerjaehrt ⟨2015, 4, 1⟩ ⟨2020, 5, 12⟩ = .nein ∧
    nochNichtVerjaehrt ⟨2016, 1, 1⟩ ⟨2021, 1, 2⟩ = .offen ∧ nochNichtVerjaehrt ⟨2016, 1, 1⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- § 29: am 31. Dezember 2007 rechtzeitig, am 1. Jänner 2008 nicht. -/
example : schiedsinstanzFrist ⟨2007, 12, 31⟩ = .ja ∧ schiedsinstanzFrist ⟨2008, 1, 1⟩ = .nein := by decide +kernel

/-- Die Zählweise der Länderfrist: Ein Gebrauch am 15. März 2013 endet am 31. März 2015 (letzter Tag des 24. Kalendermonats), nicht
am 15. März 2015 wie bei vollendeten Monaten. -/
theorem monatsEnde_nicht_plusMonate :
    monatsEnde ⟨2013, 3, 15⟩ 24 = ⟨2015, 3, 31⟩ ∧
      (⟨2013, 3, 15⟩ : Datum).plusMonate 24 = ⟨2015, 3, 15⟩ := by
  decide +kernel

/-- Beispiel: Ein Gebrauch am 31. Dezember 2013 ist noch rechtzeitig (`ja`), am 1. Jänner 2014 nicht (`nein`) und vor dem 1. Jänner
2013 offen. -/
example : laenderGebrauch ⟨2013, 12, 31⟩ = .ja ∧ laenderGebrauch ⟨2014, 1, 1⟩ = .nein ∧ laenderGebrauch ⟨2012, 6, 1⟩ = .offen := by
  decide +kernel

/-- Beispiel: Die Länderantragsfrist für einen Gebrauch am 15. März 2013 läuft bis zum 31. März 2015 (`ja`) und endet danach (`nein`
ab 1. April 2015). Ein Gebrauch nach dem 31. Dezember 2013 ist `nein` für jeden Antrag, auch vor 2015. -/
example : laenderAntrag ⟨2013, 3, 15⟩ ⟨2015, 3, 31⟩ = .ja ∧ laenderAntrag ⟨2013, 3, 15⟩ ⟨2015, 4, 1⟩ = .nein ∧
    laenderAntrag ⟨2014, 6, 1⟩ ⟨2016, 1, 1⟩ = .nein := by
  decide +kernel

/-- Beispiel: Ein Antrag an die Schiedsinstanz am 1. Jänner 2007 liegt in der Vorfassung von § 29 (nicht gelesen): `offen`. -/
example : schiedsinstanzFrist ⟨2007, 1, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.EntschFG.Fristen

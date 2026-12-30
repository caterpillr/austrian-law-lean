import AustrianLawLean.Grundlagen.Fristende

/-!
# Oberösterreich: Ruhen, Bescheid, Entscheidungsfrist und Einstellung (§§ 17, 23 bis 27 Oö. SOHAG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Oö. Sozialhilfe-Ausführungsgesetz (Oö.
SOHAG, Gesetzesnummer `20001049`) § 17 (`LOO40020519`), § 23 (`LOO40020525`), § 24 (`LOO40026614`, in Kraft seit
1. Februar 2026; davor `LOO40020526`), § 25 (`LOO40020527`), § 27 (`LOO40020529`).

Zitate:
* **§ 17 Z 1 Satz 2 Oö. SOHAG:** „Das Ruhen gilt jedoch nicht für den Eintritts- und Austrittsmonat;“
* **§ 17 Z 2 Oö. SOHAG:** „für die Dauer des Aufenthalts außerhalb von Oberösterreich, es sei denn, dass der
  Aufenthalt im Interesse der Gesundheit, zur Erlangung einer Erwerbstätigkeit oder aus sonstigen
  berücksichtigungswürdigen Gründen nachweislich notwendig ist und pro Jahr zwei Wochen nicht übersteigt;“
* **§ 24 Abs 1 Oö. SOHAG** (Sätze 2 und 4): „Bescheide über die Leistung der Sozialhilfe sind mit längstens zwölf
  Monaten zu befristen, es sei denn, die bezugsberechtigte Person ist dauerhaft erwerbsunfähig.“ und
  „Die Leistung darf frühestens ab dem Zeitpunkt der Antragstellung gewährt werden.“
* **§ 24 Abs 5 Oö. SOHAG:** „so hat die bezugsberechtigte Person das Recht, binnen 14 Tagen nach Empfang der
  Leistung der Sozialhilfe einen Feststellungsbescheid über die Höhe der zu erbringenden Leistung zu
  beantragen.“
* **§ 25 Abs 1 Oö. SOHAG:** „Die Behörde ist verpflichtet, ohne unnötigen Aufschub, spätestens aber drei Monate
  nach der Einbringung des Antrags gemäß § 21 Abs. 1, einen Bescheid zu erlassen.“
* **§ 27 Abs 2 Oö. SOHAG:** „Wird eine Leistung von einer bezugsberechtigten Person von sich aus mehr als drei
  Monate nicht in Anspruch genommen, gilt sie“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Seit 1. Januar 2020 (§ 45 Abs 1); der Satz zum frühesten Beginn der Leistung seit 1. Februar 2026
(LGBl. Nr. 98/2025). Überschneidet eine Frist den Zeitraum vom 22. März bis 30. April 2020 (Fristenhemmung nach
dem COVID-19-Verwaltungsrechtlichen Begleitgesetz), ist das Ergebnis `offen`: Die Verlängerung wird nicht
gerechnet.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (`ris.py judikatur "SHG AusführungsG OÖ 2020 §17|23|24|25|27" --gericht Vwgh`).
* **VwGH 26. 8. 2024, Ra 2023/10/0004** (`ECLI:AT:VWGH:2024:RA2023100004.L01`): Auch für dauerhaft
  Erwerbsunfähige gibt es keine unbefristeten Bescheide, nur längere Befristungen.
* **VwGH 29. 2. 2024, Ra 2022/10/0115** (`ECLI:AT:VWGH:2024:RA2022100115.L02`, zur Fassung vor 2026): Eine
  Weitergewährung ist nicht auf die Zeit ab dem Weitergewährungsantrag beschränkt.
* **VwGH 13. 6. 2024, Ra 2023/10/0352** (`ECLI:AT:VWGH:2024:RA2023100352.L01`): Die Zurückweisung nach § 23
  Abs 2 setzt kein Verschulden voraus.
* **VwGH 18. 11. 2024, Ra 2023/10/0358** (`ECLI:AT:VWGH:2024:RA2023100358.L01`): Die Verletzung der
  Mitwirkungspflicht wirkt nur in dem Verfahren, in dem sie geschah.

## Befunde

* **Befristet auch bei dauerhafter Erwerbsunfähigkeit:** Ein unbefristeter Bescheid ist nach dem VwGH nicht
  zulässig (`befristungZulaessig`; `nie_unbefristet` entfaltet nur die Definition).
* **Rückwirkung bei der Weitergewährung endet 2026 (`weitergewaehrung_rueckwirkung_2026`):** Vor Februar 2026
  durfte eine Weitergewährung nach dem VwGH vor den Antrag zurückreichen; seither nennt das Gesetz den
  Antragstag als frühesten Beginn.

## Spannungen

### Kein unbefristeter Bescheid trotz des Ausnahmesatzes für dauerhaft Erwerbsunfähige
**Art:** Einschränkung

**Wortlaut:** § 24 Abs 1 Satz 2 „Bescheide über die Leistung der Sozialhilfe sind mit längstens zwölf
Monaten zu befristen, es sei denn, die bezugsberechtigte Person ist dauerhaft erwerbsunfähig.“ (`LOO40026614`)

**Rechtsprechung:** VwGH Ra 2023/10/0004, 26. 8. 2024 (zur Fassung vor Februar 2026): »Mit Blick auf diese Klarstellung sind dem Oö. SOHAG unbefristete Bescheide (über die Leistung von Sozialhilfe) fremd.«

**Modell:** folgt dem VwGH: `befristungZulaessig none` ist `.nein`, eine längere Befristung bei dauerhafter Erwerbsunfähigkeit zulässig.

**Annahmen:** (1) Der Ablauf der 14-Tage-Frist rückt nach § 33 Abs 2 AVG (§ 20). (2) Ob die Entscheidungsfrist an
einem freien Tag rückt, bleibt offen (beide Enden). (3) Aliquotierung: der erste Bezugstag zählt mit; ein nicht
aufgehender Betrag ist `none`. (4) Beim Antrag auf Weitergewährung zählt das Datum dieses Antrags.

Vor 2020 wird bei den Ruhensregeln nicht unterschieden: Sie setzen eine Leistung nach diesem Gesetz voraus.

## Nicht modelliert

* § 17 Z 3 bei Ausschluss nach § 5 Abs 5 Z 4; § 23 Abs 1, 3, 4 und 6; § 24 Abs 2 bis 4 außer der
  Aliquotierung; § 25 Abs 2 und 3 (Säumnisbeschwerde, Übergang der Zuständigkeit); § 26; § 27 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 23 bis 25, 27 Oö. SOHAG (Ruhen, Bescheid, Fristen, Einstellung) | `weitergewaehrung_rueckwirkung_2026`, `mehr_als_zwei_wochen_nie_sicher_frei`

namespace AustrianLawLean.SOHAG.Verfahren

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Grundlagen.Fristende

/-- Artikel III Abs 1 LGBl. Nr. 98/2025. -/
def novelle2026 : Datum := ⟨2026, 2, 1⟩

/-- Ob der Zeitraum von `a` bis `b` die COVID-19-Fristenhemmung 2020 berührt. -/
def beruehrtFruehjahr2020 (a b : Datum) : Bool :=
  Datum.le a ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ b

/-! ## Ruhen (§ 17) -/

/-- Laufende Nummer eines Kalendermonats. -/
def monatsNr (d : Datum) : Nat := d.jahr * 12 + d.monat

/-- § 17 Z 1: Ruhen während eines stationären Aufenthalts, dessen Kosten ein Sozialversicherungsträger, der Bund,
    ein Land, eine Gemeinde oder ein Sozialhilfeträger trägt; nicht im Eintritts- und im Austrittsmonat.
    `monat` ist ein beliebiger Tag des Monats, `austritt = none` heißt, der Aufenthalt dauert an.
    Trägt keine dieser Stellen die Kosten, ist das Ergebnis `offen`: **Lesart** offen, ob sich „für dessen
    Kosten … aufkommt“ auch auf Krankenanstalt und Oö. Einrichtung oder nur auf Rehabilitation und
    Gesundheitsvorsorge bezieht. `leistungNachAbs7`: Die Person erhält die Leistung als Pauschale nach § 7 Abs 7
    (Unterbringung in einer Einrichtung nach § 63 Oö. SHG 1998 oder § 12 Abs 2 Z 2 Oö. ChG); ob auch diese ruht,
    ist `offen`.
    @key p17/z1/satz1
    @key p17/z1/satz2
    @key p17/z1/satz3
    @key p17/z1/satz4
    @nicht-modelliert p17/t1: Eingangssatz; die Ausnahme der Einstellung nach § 27 prüft der Aufrufer. -/
def ruhtStationaer (eintritt : Datum) (austritt : Option Datum) (monat : Datum)
    (kostenGetragen leistungNachAbs7 : Bool) : Wertung :=
  if !(decide (monatsNr eintritt < monatsNr monat) &&
    (match austritt with
     | some a => decide (monatsNr monat < monatsNr a)
     | none => true)) then .nein
  else if !kostenGetragen || leistungNachAbs7 then .offen
  else .ja

/-- § 17 Z 2: Ruhen beim Aufenthalt außerhalb Oberösterreichs, außer er ist nachweislich notwendig und
    übersteigt pro Jahr zwei Wochen (14 Tage) nicht. `tageImJahr` sind alle Tage des Jahres auswärts. Über 14 Tage
    bei notwendigem Aufenthalt ist `offen`, ob nur die weiteren Tage oder die ganze Dauer ruht.
    @key p17/z2 -/
def ruhtAuswaerts (tageImJahr : Nat) (notwendig : Wertung := .offen) : Wertung :=
  if tageImJahr ≤ 14 then nicht notwendig
  else if notwendig = .nein then .ja else .offen

/-- § 17 Z 3: Ruhen während einer Freiheitsstrafe (nicht im elektronisch überwachten Hausarrest) oder einer
    freiheitsentziehenden vorbeugenden Maßnahme. @key p17/z3 -/
def ruhtHaft (freiheitsstrafe hausarrest vorbeugendeMassnahme : Bool) : Bool :=
  (freiheitsstrafe && !hausarrest) || vorbeugendeMassnahme

/-! ## Bescheid (§ 24) -/

/-- § 24 Abs 1 Satz 2: ob eine Befristung von `monate` Monaten (`none`: unbefristet) der Vorschrift nicht
    widerspricht. Unbefristet nie (VwGH Ra 2023/10/0004); über zwölf Monate nur bei dauerhafter
    Erwerbsunfähigkeit. @key p24/abs1/satz2
    @nicht-modelliert p24/abs2: Inhalt des Spruchs.
    @nicht-modelliert p24/abs3: Berechnungsblatt als Teil der Begründung. -/
def befristungZulaessig (monate : Option Nat) (dauerhaftErwerbsunfaehig : Wertung := .offen) : Wertung :=
  match monate with
  | none => .nein
  | some m => if m ≤ 12 then .ja else dauerhaftErwerbsunfaehig

/-- § 24 Abs 1 Satz 4 mit § 4: ob diese Vorschriften dem Beginn der Leistung am Tag `beginn` nicht
    entgegenstehen. `erstantrag` ist die erstmalige Antragstellung (§ 4), `antrag` der Antrag, über den
    entschieden wird. Vor Februar 2026 keine Schranke ab diesem Antrag (VwGH Ra 2022/10/0115); Anträge vor der
    Novelle, über die später entschieden wird, sind `offen`. @key p24/abs1/satz4 -/
def beginnNichtGesperrt (erstantrag antrag beginn entscheidung : Datum) : Wertung :=
  if Datum.lt beginn erstantrag then .nein
  else if Datum.le antrag beginn then .ja
  else if Datum.lt entscheidung novelle2026 then .ja
  else if Datum.lt antrag novelle2026 then .offen
  else .nein

/-- § 24 Abs 1 Satz 3: ob eine neuerliche Zuerkennung befristeter Leistungen zulässig ist: Antrag auf Weitergewährung und
    weiterhin vorliegende Anspruchsvoraussetzungen (`voraussetzungen`). Ohne einen solchen Antrag sagt der Satz nichts
    (`offen`). @key p24/abs1/satz3
    @nicht-modelliert p24/abs1/satz1: Formvorschrift (schriftlicher Bescheid) ohne eigene Rechtsfolge.
    @nicht-modelliert p24/abs1/satz5-6: Anmerkung des RIS zur Novelle (LGBl. Nr. 98/2025), kein Norminhalt.
    @nicht-modelliert p24/abs4/satz1: Grundsatz („grundsätzlich situationsbezogen“) ohne Rechenregel; die Beträge je Monat gibt der Aufrufer ein. -/
def weitergewaehrungZulaessig (antrag : Bool) (voraussetzungen : Wertung) : Wertung :=
  if antrag then voraussetzungen else .offen

/-- § 24 Abs 4 Satz 2: tageweise Aliquotierung im ersten und letzten Monat; `tage` Bezugstage von `tageImMonat`
    Tagen; in Cent nur, wenn der Betrag aufgeht. @key p24/abs4/satz2 -/
def aliquot (monatsCent tage tageImMonat : Nat) : Option Nat :=
  if tageImMonat = 0 ∨ tageImMonat < tage then none
  else if monatsCent * tage % tageImMonat = 0 then some (monatsCent * tage / tageImMonat) else none

/-- § 24 Abs 5 und § 27 Abs 4 Satz 3: letzter Tag des Antrags auf Feststellungs- oder Neubemessungsbescheid:
    14 Tage nach Empfang der Leistung, § 33 Abs 2 AVG. -/
def bescheidantragEnde (empfang : Datum) : Datum :=
  fristendeAvg33 (empfang.plusTage 14)

/-- § 24 Abs 5 und § 27 Abs 4 Satz 3: Ob der Antrag am Tag `antrag` noch in der Frist ist. Vor dem Empfang und
    über die COVID-19-Hemmung `offen`. @key p24/abs5 @key p27/abs4/satz3 -/
def bescheidantragRechtzeitig (empfang antrag : Datum) : Wertung :=
  if Datum.lt antrag empfang then .offen
  else if Datum.le antrag (bescheidantragEnde empfang) then .ja
  else if beruehrtFruehjahr2020 empfang (bescheidantragEnde empfang) then .offen
  else .nein

/-! ## Entscheidungsfrist (§ 25) -/

/-- § 25 Abs 1: ob die Behörde am Tag `tag` die Höchstfrist von drei Monaten ab dem Antrag überschritten hat
    (die Pflicht, ohne unnötigen Aufschub zu entscheiden, kann schon früher verletzt sein).
    @key p25/abs1
    @nicht-modelliert p25/abs2: Säumnisbeschwerde mit eigenen Fristen des Verwaltungsgerichts.
    @nicht-modelliert p25/abs3: Übergang der Zuständigkeit. -/
def hoechstfristUeberschritten (antrag tag : Datum) : Wertung :=
  let rechnerisch := antrag.plusMonate 3
  if beruehrtFruehjahr2020 antrag rechnerisch && !Datum.le tag rechnerisch then .offen
  else nicht (rechtzeitigMitOderOhneVerschiebung rechnerisch tag)

/-- § 25 Abs 4: ob der regionale Träger der Sozialhilfe die erforderliche Soforthilfe als Vorleistung zur Verfügung
    stellen muss: wenn eine unmittelbare Gefährdung des Lebensunterhalts oder des Wohnbedarfs glaubhaft gemacht
    werden kann (unabhängig von der Entscheidungsfrist des Abs 1). „wenn und insoweit“: nur im Umfang der Gefährdung.
    @key p25/abs4 -/
def soforthilfePflicht (lebensunterhaltGefaehrdet wohnbedarfGefaehrdet : Wertung) : Wertung :=
  oder lebensunterhaltGefaehrdet wohnbedarfGefaehrdet

/-! ## Mitwirkung (§ 23) und Einstellung (§ 27) -/

/-- § 23 Abs 5 Satz 1: Die Frist zur Mitwirkung muss mindestens eine Woche betragen (notwendige Bedingung der
    Angemessenheit). @key p23/abs5/satz1
    @nicht-modelliert p23/abs1: Mitwirkungspflicht dem Grunde nach.
    @nicht-modelliert p23/abs5/satz2: Formvorschrift für das Ersuchen ohne eigene Rechtsfolge.
    @nicht-modelliert p23/abs3: Auskunftspflicht der Arbeitgeber.
    @nicht-modelliert p23/abs4: Auskunftspflicht Dritter.
    @nicht-modelliert p23/abs6: Sachverständige.
    @nicht-modelliert p27/abs1: Einstellung bei Wegfall einer Voraussetzung; die Voraussetzungen (§§ 5, 6) sind hier nicht gerechnet. -/
def mitwirkungsfristMindestensEingehalten (tage : Nat) : Bool := decide (7 ≤ tage)

/-- § 23 Abs 2: ob die Behörde bei fehlender Mitwirkung den Antrag zurückweisen darf: Mitwirkung nicht
    innerhalb angemessener Frist, nachweislicher Hinweis auf die Folgen und keine ausreichende
    Entscheidungsgrundlage. Ein Verschulden ist nicht nötig (VwGH Ra 2023/10/0352). `fristTage` ist die gesetzte Frist
    in Tagen: unter einer Woche ist sie nicht angemessen (§ 23 Abs 5); ob eine längere angemessen ist, ist eine
    Wertung. `mitgewirkt` heißt Mitwirkung innerhalb dieser Frist.
    @key p23/abs2 -/
def zurueckweisungZulaessig (mitgewirkt nachweislichHingewiesen : Bool) (fristTage : Nat)
    (grundlageReicht angemessen : Wertung := .offen) : Wertung :=
  und (ofBool (!mitgewirkt && nachweislichHingewiesen && mitwirkungsfristMindestensEingehalten fristTage))
    (und angemessen (nicht grundlageReicht))

/-- § 27 Abs 2: ob die Leistung von Gesetzes wegen als eingestellt gilt, weil sie seit `seit` von der Person von
    sich aus nicht in Anspruch genommen wird und keine Entscheidung nach Abs 1 ergeht. Genau drei Monate sind
    nicht „mehr“; der Tag nach drei Monaten ist `offen`, danach `ja`. @key p27/abs2 -/
def giltAlsEingestellt (seit tag : Datum) (vonSichAus entscheidungNachAbs1 : Bool) : Wertung :=
  if !vonSichAus || entscheidungNachAbs1 then .nein
  else if Datum.le tag (seit.plusMonate 3) then .nein
  else if tag = (seit.plusMonate 3).plusTage 1 then .offen
  else .ja

/-- § 27 Abs 3 Satz 2: ob ein berechtigtes Interesse an einer Sachentscheidung nach dem Tod noch innerhalb von
    drei Monaten geltend gemacht wird. @key p27/abs3/satz2 -/
def interesseRechtzeitig (tod geltendmachung : Datum) : Wertung :=
  let rechnerisch := tod.plusMonate 3
  if beruehrtFruehjahr2020 tod rechnerisch && !Datum.le geltendmachung rechnerisch then .offen
  else rechtzeitigMitOderOhneVerschiebung rechnerisch geltendmachung

/-- Wer nach einem Todesfall gemeint ist. -/
inductive NachTod where
  | verstorbene
  /-- Haushaltsangehörige, die Leistungen beziehen. -/
  | haushaltsangehoerige
  deriving DecidableEq, Repr

/-- § 27 Abs 3 Satz 1: ob die Leistung mit dem Tod als eingestellt gilt. Für die verstorbene Person ab dem Todestag; die
    Ansprüche der haushaltsangehörigen Leistungsbeziehenden bleiben unberührt. @key p27/abs3/satz1 -/
def durchTodEingestellt (wer : NachTod) (tod tag : Datum) : Bool :=
  decide (wer = .verstorbene) && Datum.le tod tag

/-- Was sich geändert hat (§ 27 Abs 4). -/
inductive Aenderung where
  | keine
  /-- Nur die Höhe der Leistungen Dritter und eigenen Mittel nach § 6 Abs 5 Z 1 wechselt. -/
  | nurHoeheDritterMittel
  /-- Eine andere für das Ausmaß maßgebende Voraussetzung ändert sich. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 27 Abs 4 Satz 1 und 2: ob mit Bescheid neu zu bemessen ist. `mehrmalsOderErheblich`: der Richtsatz wird
    voraussichtlich mehrmals oder erheblich überschritten. Ohne Änderung sagt der Absatz nichts (`offen`).
    @key p27/abs4/satz1 @key p27/abs4/satz2 -/
def neubemessungsbescheid (a : Aenderung) (mehrmalsOderErheblich : Wertung := .offen) : Wertung :=
  match a with
  | .keine => .offen
  | .nurHoeheDritterMittel => mehrmalsOderErheblich
  | .sonstige => .ja

/-! ## Sätze -/

/-- **Satz:** Im Eintrittsmonat ruht der Anspruch nicht, gleich wie lange der Aufenthalt dauert. -/
theorem eintrittsmonat_ruht_nicht (e : Datum) (a : Option Datum) (k p : Bool) :
    ruhtStationaer e a e k p = .nein := by
  simp [ruhtStationaer]

/-- **Satz:** Bei mehr als 14 Tagen auswärts im Jahr steht nie fest, dass der Anspruch nicht ruht. -/
theorem mehr_als_zwei_wochen_nie_sicher_frei (t : Nat) (w : Wertung) (h : 14 < t) : ruhtAuswaerts t w ≠ .nein := by
  have : ¬ t ≤ 14 := by omega
  cases w <;> simp [ruhtAuswaerts, this]

/-- **Ausgewiesen (entfaltet nur die Definition):** Ein unbefristeter Bescheid ist auch bei dauerhafter Erwerbsunfähigkeit nicht zulässig. -/
theorem nie_unbefristet (w : Wertung) : befristungZulaessig none w = .nein := rfl

/-- **Satz:** Bis zu zwölf Monaten hängt die Befristung nicht von der Erwerbsfähigkeit ab. -/
theorem bis_zwoelf_monate (m : Nat) (h : m ≤ 12) (w : Wertung) : befristungZulaessig (some m) w = .ja := by
  simp [befristungZulaessig, h]

/-- **Satz (Novelle):** Liegt der Beginn vor dem Antrag (aber nicht vor der ersten Antragstellung), so steht dem
    vor Februar 2026 nichts entgegen; für Anträge und Entscheidungen ab Februar 2026 steht § 24 Abs 1 Satz 4
    entgegen. -/
theorem weitergewaehrung_rueckwirkung_2026 (e a b d : Datum) (hb : Datum.lt b e = false) (hab : Datum.le a b = false) :
    (Datum.lt d novelle2026 = true → beginnNichtGesperrt e a b d = .ja) ∧
    (Datum.lt d novelle2026 = false → Datum.lt a novelle2026 = false → beginnNichtGesperrt e a b d = .nein) := by
  constructor
  · intro h; simp [beginnNichtGesperrt, hb, hab, h]
  · intro h h'; simp [beginnNichtGesperrt, hb, hab, h, h']

/-! ## Beispiele -/

example : weitergewaehrungZulaessig true .ja = .ja ∧ weitergewaehrungZulaessig true .nein = .nein ∧
    weitergewaehrungZulaessig false .ja = .offen ∧
    soforthilfePflicht .ja .nein = .ja ∧ soforthilfePflicht .nein .ja = .ja ∧ soforthilfePflicht .nein .nein = .nein ∧
    soforthilfePflicht .offen .nein = .offen ∧
    durchTodEingestellt .verstorbene ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = true ∧
    durchTodEingestellt .verstorbene ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false ∧
    durchTodEingestellt .haushaltsangehoerige ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = false ∧
    neubemessungsbescheid .sonstige = .ja ∧ neubemessungsbescheid .nurHoeheDritterMittel .ja = .ja ∧
    neubemessungsbescheid .nurHoeheDritterMittel .nein = .nein ∧ neubemessungsbescheid .nurHoeheDritterMittel = .offen ∧
    neubemessungsbescheid .keine = .offen := by decide

/-- Spital vom 20. März bis 10. Juni 2026: ruht im April und Mai, nicht im März und Juni. -/
example : ruhtStationaer ⟨2026, 3, 20⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 3, 25⟩ true false = .nein ∧
    ruhtStationaer ⟨2026, 3, 20⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 4, 1⟩ true false = .ja ∧
    ruhtStationaer ⟨2026, 3, 20⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 5, 31⟩ true false = .ja ∧
    ruhtStationaer ⟨2026, 3, 20⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 6, 1⟩ true false = .nein ∧
    ruhtStationaer ⟨2025, 12, 1⟩ none ⟨2026, 1, 1⟩ true false = .ja ∧
    ruhtStationaer ⟨2026, 3, 20⟩ none ⟨2026, 4, 1⟩ false false = .offen ∧
    ruhtStationaer ⟨2025, 12, 1⟩ none ⟨2026, 1, 1⟩ true true = .offen := by decide

example : ruhtAuswaerts 14 .ja = .nein ∧ ruhtAuswaerts 15 .ja = .offen ∧ ruhtAuswaerts 15 .nein = .ja ∧ ruhtAuswaerts 3 .nein = .ja ∧
    ruhtAuswaerts 3 = .offen ∧ ruhtHaft true false false = true ∧ ruhtHaft true true false = false ∧
    ruhtHaft false false true = true := by decide

example : befristungZulaessig (some 12) = .ja ∧ befristungZulaessig (some 13) = .offen ∧
    befristungZulaessig (some 13) .nein = .nein ∧ befristungZulaessig (some 36) .ja = .ja ∧
    befristungZulaessig none .ja = .nein := by decide

/-- 900 Euro im Monat, 10 von 30 Tagen. -/
example : aliquot 90000 10 30 = some 30000 ∧ aliquot 90000 10 31 = none ∧ aliquot 90000 31 30 = none := by decide

/-- Beginn der Leistung: erster Antrag 1. März 2025, Weitergewährungsantrag 10. März 2026. -/
example : beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .nein ∧
    beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = .ja ∧
    beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2025, 9, 10⟩ ⟨2025, 9, 1⟩ ⟨2025, 10, 1⟩ = .ja ∧
    beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2026, 1, 20⟩ ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = .offen ∧
    beginnNichtGesperrt ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2025, 2, 28⟩ ⟨2025, 4, 1⟩ = .nein := by decide +kernel

/-- Empfang am Samstag, 7. März 2026: 14 Tage enden am Samstag, 21. März; der Antrag ist bis Montag, 23. März,
    rechtzeitig. -/
example : bescheidantragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = .ja ∧
    bescheidantragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 24⟩ = .nein ∧
    bescheidantragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 6⟩ = .offen ∧
    bescheidantragRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 4, 10⟩ = .offen := by decide +kernel

/-- Antrag am 10. Februar 2026: drei Monate enden am Sonntag, 10. Mai 2026; am Montag offen, am Dienstag
    überschritten. -/
example : hoechstfristUeberschritten ⟨2026, 2, 10⟩ ⟨2026, 5, 10⟩ = .nein ∧
    hoechstfristUeberschritten ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ = .offen ∧
    hoechstfristUeberschritten ⟨2026, 2, 10⟩ ⟨2026, 5, 12⟩ = .ja := by decide +kernel

example : mitwirkungsfristMindestensEingehalten 6 = false ∧ mitwirkungsfristMindestensEingehalten 7 = true ∧
    zurueckweisungZulaessig false true 7 .nein .ja = .ja ∧ zurueckweisungZulaessig false true 3 .nein .ja = .nein ∧
    zurueckweisungZulaessig false false 7 .nein .ja = .nein ∧ zurueckweisungZulaessig true true 7 .nein .ja = .nein ∧
    zurueckweisungZulaessig false true 7 .ja .ja = .nein ∧ zurueckweisungZulaessig false true 7 .nein .nein = .nein ∧
    zurueckweisungZulaessig false true 14 = .offen := by decide

/-- Nicht abgeholt seit 15. Januar 2026. -/
example : giltAlsEingestellt ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ true false = .nein ∧
    giltAlsEingestellt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ true false = .offen ∧
    giltAlsEingestellt ⟨2026, 1, 15⟩ ⟨2026, 4, 17⟩ true false = .ja ∧
    giltAlsEingestellt ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ false false = .nein ∧
    giltAlsEingestellt ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ true true = .nein ∧
    interesseRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧ interesseRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    interesseRechtzeitig ⟨2020, 1, 10⟩ ⟨2020, 4, 20⟩ = .offen := by
  decide +kernel

end AustrianLawLean.SOHAG.Verfahren

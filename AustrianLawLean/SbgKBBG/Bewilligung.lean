import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-! # Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Genehmigung, Anzeigen und Fristen institutioneller Einrichtungen
(§§ 6, 7, 9, 10, 10a, 10b, 10c, 11 und 14a S. KBBG)

Keine Rechtsauskunft. Siehe README.

**Fassung:** Stand 28. 12. 2026. Dokumentnummern: § 6 LSB40030185, § 7 LSB40030186, § 9 LSB40030188, § 10 LSB40030189, § 10a LSB40030190,
§ 10b LSB40030191, § 10c LSB40030192, § 11 LSB40030193, § 14a LSB40030198 (je in Kraft seit 1. 1. 2026, LGBl. Nr. 130/2025),
§ 80 LSB40030595.

Wortlaut aus dem RIS, Gesetzesnummer 20001217, CC BY 4.0. Diese Datei bildet ab, wer eine institutionelle Einrichtung betreiben darf,
bis wann Anträge und Anzeigen einzubringen sind, wie lange die Behörde Zeit hat und wann eine Genehmigung trotz Pause weiter gilt.

**§ 6 Abs 1:** „Der Betrieb von Gruppen jeweils einer Organisationsform bedarf der Genehmigung durch die Landesregierung.“

**§ 7 Abs 3:** „Die erforderliche Zuverlässigkeit ist nicht gegeben, wenn“ eine der sechs Ziffern zutrifft.

**§ 9 Abs 1:** „Der Rechtsträger hat bei der Landesregierung spätestens fünf Monate vor der Aufnahme des Betriebs einer oder mehrerer Gruppen
einer bestimmten Organisationsform einen Antrag auf Genehmigung deren Betriebs zu stellen.“ **Abs 6:** „Über den Antrag ist innerhalb von
4 Monaten ab dessen vollständigem Einlangen zu entscheiden.“

**§ 11 Abs 2:** „Wird der Betrieb einer institutionellen Einrichtung, einer Organisationsform oder einer Gruppe für einen zusammenhängenden
Zeitraum von mehr als 5 Jahren, gerechnet ab dem Zeitpunkt der Einstellung, eingestellt, gilt diese als aufgelassen.“

**§ 14a Abs 1:** „Zum Schutz der betreuten Kinder vor Gewalt ist für jede institutionelle Einrichtung innerhalb von zwei Jahren ab der
Betriebsaufnahme ein die geltenden fachlichen Standards berücksichtigendes Kinderschutzkonzept zu erstellen und anzuwenden.“

## Lesarten

* **Zurückgerechnete Fristen** („spätestens fünf Monate vor“): Sicher rechtzeitig ist ein Anbringen bis zum Tag, der fünf Monate vor dem
  Beginn liegt, bzw. bis zum vorangehenden Tag, der nach § 33 Abs 2 AVG nicht frei ist. Sicher verspätet ist es, wenn auch fünf Monate ab dem
  Tag des Einbringens nach dem Beginn enden. Dazwischen `offen`. Der zweite Fall trifft Monatsenden: Beginnt der Betrieb am 30. April, ist
  fünf Monate davor der 30. November; beginnt er am 28. Februar 2027, ist es der 28. oder der 30. September.
* **Entscheidungsfristen der Behörde** und Untersagungsfristen: Ob ein Ende am freien Tag nach § 33 Abs 2 AVG weiterrückt, bleibt `offen`.
* **§ 7 Abs 3 Z 2** nennt anders als Z 1 die Tilgung nicht. Ob eine getilgte Verurteilung noch schadet (Tilgungsgesetz 1972), entscheidet das
  Modell nicht (`offen`).
* **§ 9 Abs 2, § 10a Abs 1, § 10c Abs 1:** Von der Frist „kann“ abgesehen werden. Ob die Behörde das tut, ist eine Wertung.
* **§ 11 Abs 1 bei Genehmigungen von vor 2026:** § 80 Abs 3 Z 4 lässt sie „Abweichend von § 11“ nach Maßgabe der mitgeteilten Einstellung
  erlöschen. Wann das ist, sagt die Bestimmung nicht; das Modell antwortet dort `offen`.
* **Ein Tag der Frist des § 11** auf einem freien Tag: Die Wiederaufnahme ist eine Handlung, das Ende bleibt zwischen dem rechnerischen und dem
  nach § 33 Abs 2 AVG verschobenen Tag `offen`.

## Rechtsprechung

Abfragen vom 28. 12. 2026 (über die RIS-Webseite): VwGH nach ‚S.KBBG‘ (Rechtssätze und Entscheidungstexte) ein Treffer, Ra 2021/11/0103, der die
Tageseltern betrifft (siehe `SbgKBBG/Tageseltern`); LVwG Salzburg nach ‚S.KBBG‘ und nach dem Gesetzesnamen keine Entscheidung zum Salzburger
Gesetz. In den Rechtssätzen von OGH und VfGH zur Norm ‚S.KBBG‘ keiner. Vorgängergesetze nicht geprüft.
Keine Entscheidung zu den hier gerechneten Bestimmungen gefunden.

## Befunde

* Die Frist von fünf Monaten für den Antrag auf Genehmigung eines Wechsels des Rechtsträgers (§ 10 Abs 1) hat keine Nachsicht wie § 9 Abs 2.
* Die Nachsicht bei den Unterlagen privater Rechtsträger (§ 9 Abs 4 letzter Satz) erfasst die Z 1 bis 3, nie das Finanzkonzept der Z 4.
* Verurteilung der Z 1, gerichtliche Aufsicht und Tätigkeitsverbot (§ 7 Abs 3) wirken auch, wenn eine Prognose oder Wertung offen ist (`zuverlaessigkeit_feststehend_schlaegt_offen`).

## Geltungsbeginn

Die Funktionen mit `stichtag` rechnen die Fassung ab 1. Jänner 2026 (§ 80 Abs 1 Z 1 S. KBBG, LGBl Nr 130/2025) und geben davor `none`.

Funktionen ohne `stichtag` beschreiben den am 28. Dezember 2026 geltenden Text.

## Nicht modelliert

§ 8 (Betriebskonzept: Inhalt), § 9 Abs 3, 11 und 13, § 10 Abs 4, § 12 (Pilotprojekte), § 14a Abs 1 Z 1 und 2 und Abs 2 (Inhalt des Konzepts,
Ansprechperson), die inhaltlichen Anforderungen an Ausweichräumlichkeiten (§ 10c Abs 2), die Anzeige eines Wechsels vertretungsbefugter Personen und der
Betriebsleitung (§ 10 Abs 2 erster Satz und Abs 3), die Anzeige von Einstellung und Wiederaufnahme (§ 11 Abs 3), die Frist von sechs
Monaten für ein Betriebskonzept bei Altgenehmigungen (§ 80 Abs 3 Z 1), Auflagen im Rahmen der Aufsicht (§§ 58 ff), die
Ausnahmen des § 9 Abs 9 als Ermessen der Behörde über die Wertung hinaus, § 9 Abs 6 zweiter Satz (die Prüfung nach § 7 kann entfallen)
und § 10 Abs 2 zweiter Satz (Untersagung nach der Anzeige).
-/

-- Modultabelle: §§ 6, 7, 9, 10, 10a, 10b, 10c, 11 und 14a S. KBBG 2019 (Salzburg): Genehmigung, Zuverlässigkeit, Antrags- und Entscheidungsfristen, Ruhen | `frueher_nie_schlechter`, `zuverlaessigkeit_feststehend_schlaegt_offen`

namespace AustrianLawLean.SbgKBBG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender vorangehenderTagAvg rechtzeitigMitOderOhneVerschiebung Ende)

/-- Die hier gerechnete Fassung gilt ab 1. Jänner 2026 (§ 80 Abs 1 Z 1). -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ stichtag

/-! ## Fristen -/

/-- Der letzte Tag, von dem aus `n` Monate vorwärts noch nicht nach `beginn` enden: an einem Monatsletzten der Letzte des Zielmonats. -/
def monateVorherSpaet (beginn : Datum) (n : Nat) : Datum :=
  let r := monateZurueck beginn n
  if beginn.tag == Datum.tageImMonat beginn.jahr beginn.monat then ⟨r.jahr, r.monat, Datum.tageImMonat r.jahr r.monat⟩ else r

/-- **‚spätestens n Monate vor‘** (§ 9 Abs 1 und 10, § 10 Abs 1, § 10a Abs 1, § 10c Abs 1): `ja` bis zum frühen Ende, `nein` nach dem
    späten, sonst `offen` (Kopf, Lesarten). -/
def vorherRechtzeitig (beginn : Datum) (n : Nat) (tag : Datum) : Wertung :=
  (Ende.aus (vorangehenderTagAvg (argKalender .offen) (monateZurueck beginn n).toTag) (monateVorherSpaet beginn n).toTag).rechtzeitig tag.toTag

/-- **‚innerhalb von n Monaten ab‘** für Entscheidungen und Untersagungen (§ 9 Abs 6, § 10 Abs 1 und 2, § 10c Abs 3). -/
def binnenMonaten (ab : Datum) (n : Nat) (tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (ab.plusMonate n) tag

/-- Ein Beginn am Monatsletzten: fünf Monate davor ist der 28. September 2026 oder der 30. September 2026. -/
example : monateZurueck ⟨2027, 2, 28⟩ 5 = ⟨2026, 9, 28⟩ ∧ monateVorherSpaet ⟨2027, 2, 28⟩ 5 = ⟨2026, 9, 30⟩ ∧
    vorherRechtzeitig ⟨2027, 2, 28⟩ 5 ⟨2026, 9, 28⟩ = .ja ∧ vorherRechtzeitig ⟨2027, 2, 28⟩ 5 ⟨2026, 9, 30⟩ = .offen ∧
    vorherRechtzeitig ⟨2027, 2, 28⟩ 5 ⟨2026, 10, 1⟩ = .nein := by decide

/-- Betriebsbeginn Mittwoch, 1. September 2027: fünf Monate davor ist Donnerstag, 1. April 2027. -/
example : vorherRechtzeitig ⟨2027, 9, 1⟩ 5 ⟨2027, 4, 1⟩ = .ja ∧ vorherRechtzeitig ⟨2027, 9, 1⟩ 5 ⟨2027, 4, 2⟩ = .nein := by decide

/-- Betriebsbeginn 3. September 2027: fünf Monate davor ist Samstag, 3. April 2027; der Freitag davor ist sicher rechtzeitig, der Samstag
    `offen`, der Sonntag sicher verspätet. -/
example : vorherRechtzeitig ⟨2027, 9, 3⟩ 5 ⟨2027, 4, 2⟩ = .ja ∧ vorherRechtzeitig ⟨2027, 9, 3⟩ 5 ⟨2027, 4, 3⟩ = .offen ∧
    vorherRechtzeitig ⟨2027, 9, 3⟩ 5 ⟨2027, 4, 4⟩ = .nein := by decide

/-- Entscheidung binnen 4 Monaten: vollständig am 4. Jänner 2027 (Montag), Ende Dienstag, 4. Mai 2027. -/
example : binnenMonaten ⟨2027, 1, 4⟩ 4 ⟨2027, 5, 4⟩ = .ja ∧ binnenMonaten ⟨2027, 1, 4⟩ 4 ⟨2027, 5, 5⟩ = .nein := by decide

/-- **Antrag auf Genehmigung oder Verlängerung, mit Nachsicht** (§ 9 Abs 1 und 2 sowie Abs 10): rechtzeitig, oder die Behörde sieht von der
    Frist ab. Das kann sie nur, wenn der Grund vorliegt (`grund`: dringender Bedarf bzw. geänderte Umstände); `nachgesehen` ist ihre
    Entscheidung. -/
def antragFristgerecht (beginn tag : Datum) (grund nachgesehen : Wertung) : Wertung :=
  (vorherRechtzeitig beginn 5 tag).oder (grund.und nachgesehen)

/-- § 9 Abs 1, ab 2026. -/
def antragGenehmigung (stichtag beginn tag : Datum) (dringenderBedarf nachgesehen : Wertung) : Option Wertung :=
  if ab2026 stichtag then some (antragFristgerecht beginn tag dringenderBedarf nachgesehen) else none

/-- § 10 Abs 1 (Wechsel des Rechtsträgers): „spätestens fünf Monate vor dem geplanten Wechsel vom neuen Rechtsträger“; eine Nachsicht nennt
    die Bestimmung nicht. -/
def antragTraegerwechsel (stichtag wechsel tag : Datum) : Option Wertung :=
  if ab2026 stichtag then some (vorherRechtzeitig wechsel 5 tag) else none

example : antragGenehmigung ⟨2025, 12, 31⟩ ⟨2027, 9, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = none ∧
    antragGenehmigung ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = some .ja ∧
    antragGenehmigung ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ .nein .offen = some .nein ∧
    antragGenehmigung ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ .ja .offen = some .offen ∧
    antragGenehmigung ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ .ja .ja = some .ja ∧
    antragTraegerwechsel ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ = some .nein ∧
    antragTraegerwechsel ⟨2025, 6, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ = none ∧
    antragTraegerwechsel ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 1, 4⟩ = some .ja := by decide

/-- **Wer früher einbringt, steht nie schlechter:** Ist ein späterer Tag sicher rechtzeitig, ist es jeder frühere auch. -/
theorem frueher_nie_schlechter (beginn : Datum) (n : Nat) (frueh spaet : Datum) (h : frueh.toTag ≤ spaet.toTag)
    (hs : vorherRechtzeitig beginn n spaet = .ja) : vorherRechtzeitig beginn n frueh = .ja := by
  unfold vorherRechtzeitig at hs ⊢
  generalize Ende.aus (vorangehenderTagAvg (argKalender .offen) (monateZurueck beginn n).toTag) (monateVorherSpaet beginn n).toTag = e at hs ⊢
  cases e with
  | am t =>
    simp only [Ende.rechtzeitig] at hs ⊢
    have : spaet.toTag ≤ t := by
      by_cases hc : spaet.toTag ≤ t
      · exact hc
      · simp [hc, Wertung.ofBool] at hs
    simp [Nat.le_trans h this, Wertung.ofBool]
  | offen f s =>
    simp only [Ende.rechtzeitig] at hs ⊢
    have : spaet.toTag ≤ f := by
      by_cases hc : spaet.toTag ≤ f
      · exact hc
      · simp only [hc, ite_false] at hs
        split at hs <;> cases hs
    simp [Nat.le_trans h this]

example : vorherRechtzeitig ⟨2027, 9, 1⟩ 5 ⟨2027, 1, 4⟩ = .ja :=
  frueher_nie_schlechter ⟨2027, 9, 1⟩ 5 ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ (by decide) (by decide)

/-- Stichtag und Fristlänge am Rand: die Fassung ab 1. 1. 2026; 1. April ja, 2. April nein. -/
example : antragGenehmigung ⟨2026, 1, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 1⟩ .nein .nein = some .ja ∧
    antragGenehmigung ⟨2027, 4, 2⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 2⟩ .nein .nein = some .nein ∧
    antragTraegerwechsel ⟨2026, 1, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    antragTraegerwechsel ⟨2027, 4, 2⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 2⟩ = some .nein := by decide

/-! ## § 7: die persönlichen Voraussetzungen -/

/-- Die Angaben zu einer Person für § 7 Abs 3 (Abs 4: auch Sachverhalte im Ausland zählen). -/
structure Person where
  /-- Z 1: verhängte Freiheitsstrafe eines ordentlichen Gerichts, volle Monate (0: keine). -/
  freiheitsstrafeMonate : Nat
  /-- Z 1: Tage über die vollen Monate hinaus. -/
  freiheitsstrafeTage : Nat
  /-- Z 1: verhängte Geldstrafe in Tagessätzen (0: keine). -/
  tagessaetze : Nat
  /-- Z 1: Die Verurteilung ist getilgt oder unterliegt der Auskunftsbeschränkung des § 6 TilgG. -/
  getilgtOderBeschraenkt : Bool
  /-- Z 2: je wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung verurteilt. -/
  sexualdelikt : Bool
  /-- Z 2: diese Verurteilung ist getilgt. -/
  sexualdeliktGetilgt : Bool
  /-- Z 3: gerichtliche Aufsicht nach § 52a StGB angeordnet. -/
  gerichtlicheAufsicht : Bool
  /-- Z 4: Tätigkeitsverbot nach § 220b StGB oder vergleichbarer ausländischer Bestimmung. -/
  taetigkeitsverbot : Bool
  /-- Z 5: Zahl der Bestrafungen einer inländischen Behörde wegen Übertretungen dieses Gesetzes. -/
  bestrafungenKBBG : Nat
  /-- Z 5: Begleitumstände oder Art lassen eine gesetzeskonforme Betreuung nicht gewährleistet erscheinen. -/
  prognoseSchlecht : Wertung
  /-- Z 6: bestimmte Tatsachen lassen eine einwandfreie Bildung und Betreuung nicht erwarten. -/
  tatsachenSprechenDagegen : Wertung

/-- § 7 Abs 3 Z 1: mehr als drei Monate Freiheitsstrafe oder mehr als 180 Tagessätze, weder getilgt noch auskunftsbeschränkt. -/
def z1 (p : Person) : Bool :=
  (decide (3 < p.freiheitsstrafeMonate) || (p.freiheitsstrafeMonate == 3 && decide (0 < p.freiheitsstrafeTage)) || decide (180 < p.tagessaetze))
    && !p.getilgtOderBeschraenkt

/-- § 7 Abs 3 Z 2: die Tilgung nennt die Ziffer nicht (Kopf, Lesarten). -/
def z2 (p : Person) : Wertung :=
  if p.sexualdelikt then (if p.sexualdeliktGetilgt then .offen else .ja) else .nein

/-- § 7 Abs 3 Z 5: „mehr als einmal“ und die Prognose. -/
def z5 (p : Person) : Wertung := if 2 ≤ p.bestrafungenKBBG then p.prognoseSchlecht else .nein

/-- **§ 7 Abs 3: Die Zuverlässigkeit fehlt**, wenn eine der sechs Ziffern zutrifft. -/
def unzuverlaessig (p : Person) : Wertung :=
  (Wertung.ofBool (z1 p || p.gerichtlicheAufsicht || p.taetigkeitsverbot)).oder ((z2 p).oder ((z5 p).oder p.tatsachenSprechenDagegen))

/-- § 7 Abs 3 als Bejahung. -/
def zuverlaessig (p : Person) : Wertung := (unzuverlaessig p).nicht

/-- Eine Person ohne jeden Ausschlussgrund. -/
def musterPerson : Person := ⟨0, 0, 0, false, false, false, false, false, 0, .nein, .nein⟩

example : zuverlaessig musterPerson = .ja ∧
    zuverlaessig { musterPerson with freiheitsstrafeMonate := 3 } = .ja ∧
    zuverlaessig { musterPerson with freiheitsstrafeMonate := 3, freiheitsstrafeTage := 1 } = .nein ∧
    zuverlaessig { musterPerson with freiheitsstrafeMonate := 4 } = .nein ∧
    zuverlaessig { musterPerson with freiheitsstrafeMonate := 4, getilgtOderBeschraenkt := true } = .ja ∧
    zuverlaessig { musterPerson with tagessaetze := 180 } = .ja ∧
    zuverlaessig { musterPerson with tagessaetze := 181 } = .nein ∧
    zuverlaessig { musterPerson with sexualdelikt := true } = .nein ∧
    zuverlaessig { musterPerson with sexualdelikt := true, sexualdeliktGetilgt := true } = .offen ∧
    zuverlaessig { musterPerson with gerichtlicheAufsicht := true } = .nein ∧
    zuverlaessig { musterPerson with taetigkeitsverbot := true } = .nein ∧
    zuverlaessig { musterPerson with bestrafungenKBBG := 1, prognoseSchlecht := .ja } = .ja ∧
    zuverlaessig { musterPerson with bestrafungenKBBG := 2, prognoseSchlecht := .ja } = .nein ∧
    zuverlaessig { musterPerson with bestrafungenKBBG := 2 } = .ja ∧
    zuverlaessig { musterPerson with tatsachenSprechenDagegen := .offen } = .offen := by decide

/-- **Feststehend schlägt offen:** Mit Aufsicht, Tätigkeitsverbot oder einer Verurteilung der Z 1 fehlt die Zuverlässigkeit, gleich wie die
    Wertungen der Z 5 und 6 ausgehen. -/
theorem zuverlaessigkeit_feststehend_schlaegt_offen (p : Person) (h : (z1 p || p.gerichtlicheAufsicht || p.taetigkeitsverbot) = true) :
    zuverlaessig p = .nein := by
  unfold zuverlaessig unzuverlaessig
  rw [h]
  cases z2 p <;> cases z5 p <;> cases p.tatsachenSprechenDagegen <;> rfl

example : zuverlaessig { musterPerson with taetigkeitsverbot := true, tatsachenSprechenDagegen := .offen } = .nein :=
  zuverlaessigkeit_feststehend_schlaegt_offen _ (by decide)

/-- Die Staatsangehörigkeit nach § 7 Abs 1 Z 2. -/
inductive Staatsangehoerigkeit where
  | oesterreich
  /-- Staat, dem Österreich im Rahmen der Europäischen Integration Berufszugang, Niederlassungs- oder Dienstleistungsfreiheit gewähren muss. -/
  | gleichgestellt
  /-- Sonstiger Staat; die beiden Berechtigungen sind Voraussetzung. -/
  | sonst (unbefristetNiedergelassen selbstaendigBerechtigt : Bool)
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 2. -/
def staatsangehoerigkeitErfuellt : Staatsangehoerigkeit → Bool
  | .oesterreich => true
  | .gleichgestellt => true
  | .sonst n s => n && s

/-- **§ 7 Abs 1:** natürliche Person: volljährig (Vollendung des 18. Lebensjahres, § 21 Abs 2 ABGB), handlungsfähig, Staatsangehörigkeit,
    zuverlässig. -/
def natuerlichGeeignet (volljaehrig : Bool) (handlungsfaehig : Wertung) (staat : Staatsangehoerigkeit) (p : Person) : Wertung :=
  (Wertung.ofBool (volljaehrig && staatsangehoerigkeitErfuellt staat)).und (handlungsfaehig.und (zuverlaessig p))

example : natuerlichGeeignet true .ja .oesterreich musterPerson = .ja ∧ natuerlichGeeignet false .ja .oesterreich musterPerson = .nein ∧
    natuerlichGeeignet true .offen .gleichgestellt musterPerson = .offen ∧
    natuerlichGeeignet true .ja (.sonst true true) musterPerson = .ja ∧ natuerlichGeeignet true .ja (.sonst true false) musterPerson = .nein ∧
    natuerlichGeeignet true .ja (.sonst false true) musterPerson = .nein := by decide

/-- Der Betriebsleiter nach § 7 Abs 2 Z 2b. -/
structure Betriebsleiter where
  person : Person
  /-- bb: verpflichtet und in der Lage, sich ausreichend zu betätigen, mit Anordnungsbefugnis und Durchgriffsrechten. -/
  wirksam : Wertung

/-- Alle zur Vertretung nach außen befugten Personen sind zuverlässig; ohne eine solche Person ist nichts erfüllt. -/
def alleZuverlaessig : List Person → Wertung
  | [] => .nein
  | [p] => zuverlaessig p
  | p :: q :: rest => (zuverlaessig p).und (alleZuverlaessig (q :: rest))

/-- Bei mehreren Vertretern genügt eine unzuverlässige Person an erster Stelle. -/
example : alleZuverlaessig [{ musterPerson with tagessaetze := 181 }, musterPerson] = .nein := by decide

/-- **§ 7 Abs 2:** juristische Person oder Personengesellschaft: Sitz im genannten Gebiet und entweder alle Vertreter zuverlässig (2a) oder
    ein zuverlässiger, wirksam bestellter Betriebsleiter (2b). -/
def juristischGeeignet (sitzImGebiet : Bool) (vertreter : List Person) (leiter : Option Betriebsleiter) : Wertung :=
  (Wertung.ofBool sitzImGebiet).und ((alleZuverlaessig vertreter).oder
    (match leiter with
     | none => .nein
     | some l => (zuverlaessig l.person).und l.wirksam))

example : juristischGeeignet true [musterPerson] none = .ja ∧ juristischGeeignet false [musterPerson] none = .nein ∧
    juristischGeeignet true [musterPerson, { musterPerson with gerichtlicheAufsicht := true }] none = .nein ∧
    juristischGeeignet true [{ musterPerson with gerichtlicheAufsicht := true }] (some ⟨musterPerson, .ja⟩) = .ja ∧
    juristischGeeignet true [{ musterPerson with gerichtlicheAufsicht := true }] (some ⟨musterPerson, .offen⟩) = .offen ∧
    juristischGeeignet true [] none = .nein ∧
    juristischGeeignet true [{ musterPerson with gerichtlicheAufsicht := true }, musterPerson] none = .nein := by decide

/-! ## § 6 Abs 2 und § 9 Abs 6 bis 9: die Entscheidung -/

/-- Der Rechtsträger und die Voraussetzungen, die § 6 Abs 2 für ihn nennt. -/
inductive Traeger where
  | oeffentlich
  /-- persönlich (§ 7) und wirtschaftlich. -/
  | privat (persoenlich wirtschaftlich : Wertung)
  deriving DecidableEq, Repr

/-- **§ 6 Abs 2:** Das Betriebskonzept lässt den gesetzmäßigen Betrieb erwarten und es sind keine sonstigen Umstände bekannt; bei privaten
    Trägern dazu die persönlichen und wirtschaftlichen Voraussetzungen. -/
def voraussetzungen (t : Traeger) (konzept keineSonstigen : Wertung) : Wertung :=
  match t with
  | .oeffentlich => konzept.und keineSonstigen
  | .privat p w => p.und (w.und (konzept.und keineSonstigen))

/-- Ein öffentlicher Rechtsträger braucht § 7 und die wirtschaftlichen Voraussetzungen nicht (ausgewiesen: entfaltet die Definition). -/
theorem oeffentlich_ohne_paragraph7 (k s : Wertung) : voraussetzungen .oeffentlich k s = k.und s := rfl

/-- Der Ausgang nach § 9 Abs 7 bis 9. -/
inductive Entscheidung where
  /-- Abs 7 erster Satz. -/
  | genehmigen
  /-- Abs 7 zweiter Satz: befristet. -/
  | genehmigenBefristet
  /-- Abs 8: untersagen, nur einzelne Gruppen genehmigen oder mit Bedingungen und Auflagen genehmigen. -/
  | nachAbs8
  /-- Abs 9: Die Behörde kann eine Ausnahme zulassen; ob sie es tut, ist offen. -/
  | ausnahmeMoeglich
  /-- Die Voraussetzungen stehen nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 7 bis 9. `ausnahmeGrund`: ein ordnungsgemäßer Betrieb ist trotz fehlender Voraussetzung möglich (Abs 9). `befristetAbsehbar`: Die
    Voraussetzungen sind absehbar nur für eine bestimmte Zeit erfüllt. -/
def entscheidung (erfuellt ausnahmeGrund : Wertung) (befristetAbsehbar : Bool) : Entscheidung :=
  match erfuellt, ausnahmeGrund with
  | .ja, _ => if befristetAbsehbar then .genehmigenBefristet else .genehmigen
  | .nein, .nein => .nachAbs8
  | .nein, .ja => .ausnahmeMoeglich
  | .nein, .offen => .offen
  | .offen, _ => .offen

example : entscheidung (voraussetzungen .oeffentlich .ja .ja) .nein false = .genehmigen ∧
    entscheidung (voraussetzungen (.privat .ja .ja) .ja .ja) .nein true = .genehmigenBefristet ∧
    entscheidung (voraussetzungen (.privat .nein .offen) .offen .offen) .nein false = .nachAbs8 ∧
    entscheidung (voraussetzungen (.privat .ja .nein) .ja .ja) .ja false = .ausnahmeMoeglich ∧
    entscheidung (voraussetzungen .oeffentlich .offen .ja) .ja false = .offen ∧
    voraussetzungen (.privat .ja .ja) .ja .nein = .nein ∧ entscheidung .nein .offen false = .offen := by decide

/-- **§ 9 Abs 12:** Nach der Betriebsaufnahme hat die Behörde Auflagen vorzuschreiben oder zu widerrufen, wenn das Kindeswohl nicht gewahrt
    ist, die Aufgaben nicht erfüllt werden oder die Sicherheit oder Gesundheit gefährdet erscheint. Jeder der drei Gründe genügt. -/
def mussEingreifen (kindeswohlNichtGewahrt aufgabenNichtErfuellt gefaehrdet : Wertung) : Wertung :=
  kindeswohlNichtGewahrt.oder (aufgabenNichtErfuellt.oder gefaehrdet)

example : mussEingreifen .nein .nein .nein = .nein ∧ mussEingreifen .ja .offen .offen = .ja ∧ mussEingreifen .nein .nein .offen = .offen := by
  decide

/-! ## § 9 Abs 4 und 5: die Beilagen privater Rechtsträger -/

/-- § 9 Abs 4 Z 2: Die Strafregisterbescheinigung darf „zum Zeitpunkt der Vorlage nicht älter als drei Monate sein“. An einem Monatsletzten
    als Ausstellungstag ist der Spielraum bis zum Letzten des dritten Monats `offen`. -/
def nachweisAktuell (ausgestellt vorlage : Datum) : Wertung :=
  let f := ausgestellt.plusMonate 3
  let s : Datum :=
    if ausgestellt.tag == Datum.tageImMonat ausgestellt.jahr ausgestellt.monat then ⟨f.jahr, f.monat, Datum.tageImMonat f.jahr f.monat⟩ else f
  if Datum.lt vorlage ausgestellt then .nein else (Ende.aus f.toTag s.toTag).rechtzeitig vorlage.toTag

example : nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .ja ∧ nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .nein ∧
    nachweisAktuell ⟨2027, 2, 28⟩ ⟨2027, 5, 28⟩ = .ja ∧ nachweisAktuell ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ = .offen ∧
    nachweisAktuell ⟨2027, 2, 28⟩ ⟨2027, 6, 1⟩ = .nein ∧
    nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = .ja ∧ nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = .nein := by decide

/-- § 9 Abs 5: Ein vergleichbarer ausländischer Nachweis ist anzuschließen, wenn die Person Staatsangehörige eines anderen Staates ist und sich
    noch nicht mindestens fünf Jahre ununterbrochen und rechtmäßig in Österreich aufhält. -/
def auslandsnachweisNoetig (oesterreicher : Bool) (aufenthaltSeit vorlage : Datum) : Bool :=
  !oesterreicher && Datum.lt vorlage (aufenthaltSeit.plusJahre 5)

example : auslandsnachweisNoetig false ⟨2022, 3, 1⟩ ⟨2027, 2, 28⟩ = true ∧ auslandsnachweisNoetig false ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧
    auslandsnachweisNoetig true ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = false := by decide

/-- Die vier Beilagen des § 9 Abs 4. -/
inductive Beilage where
  | identitaet
  | strafregister
  | registerauszug
  | finanzkonzept
  deriving DecidableEq, Repr

/-- § 9 Abs 4 letzter Satz: Von den Z 1 bis 3 „kann“ abgesehen werden, wenn für eine andere Organisationsform schon eine Genehmigung erteilt
    wurde und mindestens eine davon nicht als aufgelassen gilt. `nein`: Die Beilage darf nicht erlassen werden; `offen`: die Behörde kann. -/
def beilageErlassbar (b : Beilage) (schonGenehmigtUndNichtAufgelassen : Bool) : Wertung :=
  match b with
  | .finanzkonzept => .nein
  | _ => if schonGenehmigtUndNichtAufgelassen then .offen else .nein

/-- Das Finanzkonzept ist nie erlassbar (ausgewiesen: entfaltet die Definition). -/
theorem finanzkonzept_immer (s : Bool) : beilageErlassbar .finanzkonzept s = .nein := rfl

example : beilageErlassbar .finanzkonzept true = .nein ∧ beilageErlassbar .identitaet true = .offen ∧
    beilageErlassbar .strafregister false = .nein ∧ beilageErlassbar .registerauszug true = .offen := by decide

/-! ## § 10 Abs 2 und 3: Wechsel der Vertretung oder des Betriebsleiters -/

/-- § 10 Abs 2: „Die dem Rechtsträger erteilte(n) Genehmigung(en) können bis zur Entscheidung der Landesregierung, längstens jedoch für fünf
    Monate, gerechnet ab dem vollständigen Einlangen der Unterlagen, im bisherigen Umfang weiter ausgeübt werden.“ `none` nach der
    Entscheidung: Dann gilt, was sie sagt. -/
def weiterAusuebbar (vollstaendig tag : Datum) (entschieden : Bool) : Option Wertung :=
  if entschieden then none else some (binnenMonaten vollstaendig 5 tag)

example : weiterAusuebbar ⟨2027, 1, 5⟩ ⟨2027, 6, 4⟩ false = some .ja ∧ weiterAusuebbar ⟨2027, 1, 5⟩ ⟨2027, 6, 7⟩ false = some .offen ∧
    weiterAusuebbar ⟨2027, 1, 5⟩ ⟨2027, 6, 8⟩ false = some .nein ∧ weiterAusuebbar ⟨2027, 1, 4⟩ ⟨2027, 6, 5⟩ false = some .nein ∧
    weiterAusuebbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true = none := by decide

/-! ## §§ 10a bis 10c: Änderungen -/

/-- Was für eine Änderung nötig ist. -/
inductive Erfordernis where
  | genehmigung
  | anzeige
  /-- Schon Teil einer Genehmigung nach § 9 Abs 6 bis 8. -/
  | schonGenehmigt
  deriving DecidableEq, Repr

/-- § 10a: Änderungen des Organisationskonzepts nach § 8 Abs 2 Z 3 bis 5 bedürfen der Genehmigung, sofern sie nicht schon Gegenstand einer
    Genehmigung sind; jede andere ist „unverzüglich anzuzeigen“. -/
def organisationsaenderung (betrifftZ3bis5 bereitsGenehmigt : Bool) : Erfordernis :=
  if betrifftZ3bis5 then (if bereitsGenehmigt then .schonGenehmigt else .genehmigung) else .anzeige

example : organisationsaenderung true false = .genehmigung ∧ organisationsaenderung true true = .schonGenehmigt ∧
    organisationsaenderung false false = .anzeige := by decide

/-- Eine Änderung des Raumkonzepts, die nicht mit einer Änderung nach § 10a Abs 1 einhergeht. -/
inductive Raumaenderung where
  /-- Verringerung der funktionalen Fläche, Gesamtfläche oder Freifläche. -/
  | verringerung (nurGruppenraeumeAufgelassenerGruppen restEntspricht : Bool)
  | verlegung
  | erweiterung
  /-- Jede andere Maßnahme. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 10b: Verringerung oder Verlegung bedarf der Genehmigung, außer die Verringerung betrifft nur Gruppenräume aufgelassener Gruppen und der
    Rest entspricht den Vorschriften; alles andere ist anzuzeigen. -/
def raumaenderung : Raumaenderung → Erfordernis
  | .verringerung nur rest => if nur && rest then .anzeige else .genehmigung
  | .verlegung => .genehmigung
  | .erweiterung => .anzeige
  | .sonstige => .anzeige

example : raumaenderung (.verringerung true true) = .anzeige ∧ raumaenderung (.verringerung true false) = .genehmigung ∧
    raumaenderung (.verringerung false true) = .genehmigung ∧ raumaenderung .verlegung = .genehmigung ∧
    raumaenderung .erweiterung = .anzeige ∧ raumaenderung .sonstige = .anzeige := by decide

/-- § 10c Abs 1: Ausweichräume während einer baulichen Erweiterung oder Sanierung für bis zu sechs Monate sind „spätestens vier Monate im
    Vorhinein anzuzeigen“; die Behörde „kann im Fall von unvorhergesehenen Ereignissen“ von der Frist absehen. `none` bei längerer Nutzung: Die
    Bestimmung gilt dann nicht. -/
def ausweichraeumeAnzeige (stichtag : Datum) (dauerMonate : Nat) (ueberschuss : Bool) (beginn anzeige : Datum)
    (unvorhergesehen nachgesehen : Wertung) : Option Wertung :=
  if ab2026 stichtag && (decide (dauerMonate < 6) || (dauerMonate == 6 && !ueberschuss)) then
    some ((vorherRechtzeitig beginn 4 anzeige).oder (unvorhergesehen.und nachgesehen))
  else none

example : ausweichraeumeAnzeige ⟨2027, 1, 4⟩ 6 false ⟨2027, 9, 1⟩ ⟨2027, 5, 3⟩ .nein .nein = some .nein ∧
    ausweichraeumeAnzeige ⟨2027, 1, 4⟩ 6 false ⟨2027, 9, 1⟩ ⟨2027, 4, 30⟩ .nein .nein = some .ja ∧
    ausweichraeumeAnzeige ⟨2027, 1, 4⟩ 6 true ⟨2027, 9, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = none ∧
    ausweichraeumeAnzeige ⟨2025, 12, 1⟩ 3 false ⟨2027, 9, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = none ∧
    ausweichraeumeAnzeige ⟨2027, 6, 1⟩ 3 false ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ .ja .ja = some .ja ∧
    ausweichraeumeAnzeige ⟨2027, 6, 1⟩ 5 false ⟨2027, 9, 1⟩ ⟨2027, 6, 1⟩ .ja .nein = some .nein := by decide

/-- § 10c Abs 3: Untersagung „innerhalb von zwei Monaten ab der Anzeige“, wenn Umstände eine Genehmigung der Gruppe wegen Gefährdung des
    Kindeswohls ausschließen würden. -/
def darfAusweichraeumeUntersagen (anzeige tag : Datum) (gefaehrdung : Wertung) : Wertung :=
  gefaehrdung.und (binnenMonaten anzeige 2 tag)

example : darfAusweichraeumeUntersagen ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ .ja = .offen ∧ darfAusweichraeumeUntersagen ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ .ja = .ja ∧
    darfAusweichraeumeUntersagen ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ .ja = .nein ∧ darfAusweichraeumeUntersagen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ .nein = .nein := by
  decide

/-! ## § 11: Einstellung und Wiederaufnahme -/

/-- Die Angaben zu einer eingestellten Einrichtung, Organisationsform oder Gruppe. -/
structure Einstellung where
  /-- Tag der Einstellung. -/
  eingestellt : Datum
  /-- Der Betrieb wurde ausdrücklich aufgelassen. -/
  ausdruecklichAufgelassen : Bool
  /-- Die Gruppe wurde in eine Gruppe einer anderen Organisationsform umgewandelt (§ 11 Abs 4). -/
  umgewandelt : Bool
  /-- Die Genehmigung wurde nach der Fassung vor LGBl Nr 130/2025 erteilt (§ 80 Abs 3 Z 4). -/
  genehmigungVor2026 : Bool

/-- **§ 11 Abs 1, 2 und 4:** Braucht die Wiederaufnahme keinen neuen Antrag? `imGenehmigtenUmfang`: im zum Zeitpunkt der Einstellung genehmigten
    Umfang einschließlich der genehmigten Räume. -/
def wiederaufnahmeOhneAntrag (stichtag : Datum) (e : Einstellung) (wieder : Datum) (imGenehmigtenUmfang : Bool) : Option Wertung :=
  if ab2026 stichtag then
    some (if e.ausdruecklichAufgelassen || e.umgewandelt || !imGenehmigtenUmfang then .nein
          else if e.genehmigungVor2026 then .offen
          else rechtzeitigMitOderOhneVerschiebung (e.eingestellt.plusJahre 5) wieder)
  else none

/-- Eine Pause seit 15. März 2027, Genehmigung nach neuem Recht. -/
def musterEinstellung : Einstellung := ⟨⟨2027, 3, 15⟩, false, false, false⟩

example : wiederaufnahmeOhneAntrag ⟨2032, 3, 15⟩ musterEinstellung ⟨2032, 3, 15⟩ true = some .ja ∧
    wiederaufnahmeOhneAntrag ⟨2032, 3, 16⟩ musterEinstellung ⟨2032, 3, 16⟩ true = some .nein ∧
    wiederaufnahmeOhneAntrag ⟨2028, 1, 10⟩ musterEinstellung ⟨2028, 1, 10⟩ false = some .nein ∧
    wiederaufnahmeOhneAntrag ⟨2028, 1, 10⟩ { musterEinstellung with ausdruecklichAufgelassen := true } ⟨2028, 1, 10⟩ true = some .nein ∧
    wiederaufnahmeOhneAntrag ⟨2028, 1, 10⟩ { musterEinstellung with umgewandelt := true } ⟨2028, 1, 10⟩ true = some .nein ∧
    wiederaufnahmeOhneAntrag ⟨2028, 1, 10⟩ { musterEinstellung with genehmigungVor2026 := true } ⟨2028, 1, 10⟩ true = some .offen ∧
    wiederaufnahmeOhneAntrag ⟨2025, 12, 1⟩ musterEinstellung ⟨2028, 1, 10⟩ true = none := by decide

/-! ## § 14a: Kinderschutzkonzept -/

/-- § 14a Abs 1 und § 80 Abs 4: Bis wann das Konzept zu erstellen ist. Für Einrichtungen, die beim Inkrafttreten schon genehmigt waren, „bis zum
    Ablauf des 31. Dezember 2027“, sonst binnen zwei Jahren ab der Betriebsaufnahme. -/
def kinderschutzkonzeptBis (betriebsaufnahme : Datum) (vor2026Genehmigt : Bool) : Datum :=
  if vor2026Genehmigt then ⟨2027, 12, 31⟩ else betriebsaufnahme.plusJahre 2

/-- § 14a Abs 3: Spätestens wann nach der letzten Evaluierung die nächste fällig ist („längstens jedoch in Abständen von fünf Jahren“). -/
def naechsteEvaluierungBis (letzte : Datum) : Datum := letzte.plusJahre 5

example : kinderschutzkonzeptBis ⟨2027, 9, 1⟩ false = ⟨2029, 9, 1⟩ ∧ kinderschutzkonzeptBis ⟨2015, 9, 1⟩ true = ⟨2027, 12, 31⟩ ∧
    kinderschutzkonzeptBis ⟨2028, 2, 29⟩ false = ⟨2030, 2, 28⟩ ∧ naechsteEvaluierungBis ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ := by decide

end AustrianLawLean.SbgKBBG.Bewilligung

/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz (K-KBBG): Besuchsverpflichtung und Kosten (§§ 21, 23)

Wortlaut aus dem RIS, Fassung vom 14. Dezember 2026 (Gesetzesnummer 20000229), CC BY 4.0. Zitiert mit gekürzten
Stellen „[…]“:

§ 21 Abs 1, Dokumentnummer LKT40017880:

„Die Erziehungsberechtigten sind verpflichtet dafür Sorge zu tragen, dass ihre Kinder, die ihren Hauptwohnsitz in
Kärnten haben, während des Kindergartenjahres, das vor Beginn ihrer Schulpflicht (§ 2 Schulpflichtgesetz 1985) liegt,
einen Kindergarten besuchen.“

§ 21 Abs 2, Dokumentnummer LKT40017880 (Auszug): „Ausgenommen von der Verpflichtung zum Besuch eines Kindergartens
sind: a) Kinder, die die Volksschule nach § 7 Schulpflichtgesetz 1985 vorzeitig besuchen; […]“

§ 21 Abs 5, Dokumentnummer LKT40017880:

„Für den Besuch eines Kindergartens im Rahmen des verpflichtenden Kindergartenjahres bis zu einem Ausmaß von 20
Stunden pro Woche ist von den Erziehungsberechtigten kein Elternbeitrag durch den Kindergarten einzuheben.“

§ 23 Abs 1, Dokumentnummer LKT40015033:

„Die zum Kindergartenbesuch verpflichteten Kinder (§ 21) haben den Kindergarten an mindestens vier Tagen der Woche
für insgesamt 20 Stunden zu besuchen.“

## Rechtsprechung

Abgefragt am 16.12.2026 (Reader): Landesverwaltungsgericht Kärnten und VwGH zu K-KBBG mit Suchworten ohne Treffer. Keine Rechtssätze zu §§ 21, 23. Die Suche nach Norm je Paragraph steht aus.

## Lesart

* **Umfang als Mindestmaß.** § 23 Abs 1 sagt „für insgesamt 20 Stunden“. Das Modell liest es wie bei Tirol und
  Vorarlberg als Mindestmaß (`umfangErfuellt`): 20 Stunden an mindestens vier Tagen. Das ist eine Lesart.
* **Kein Elternbeitrag nur im Pflichtjahr.** § 21 Abs 5 gilt für den Besuch „im Rahmen des verpflichtenden
  Kindergartenjahres“. Die Beitragsfreiheit (`beitragsfreieStunden`) ist deshalb an den Pflichtjahr-Tatbestand
  gebunden; außerhalb davon sagt § 21 Abs 5 nichts, die Höhe eines Beitrags ist dort nicht geregelt.
* **20 Stunden als Umfang der Freiheit, nicht als Bedingung.** „bis zu einem Ausmaß von 20 Stunden pro Woche“ liest das
  Modell als Obergrenze der beitragsfreien Stunden: Besucht ein Kind im Pflichtjahr mehr als 20 Stunden, bleiben 20
  Stunden beitragsfrei; nur für die Stunden darüber schließt Abs 5 einen Beitrag nicht aus. Die Gegenlesart (wer mehr als
  20 Stunden besucht, verliert die Freiheit ganz) folgt nicht; eine Entscheidung dazu ist nicht gefunden (Abfrage oben).
  Das ist eine Lesart.
* **Tatsachen.** Hauptwohnsitz in Kärnten, das Kindergartenjahr vor Schulpflicht und eine Ausnahme nach § 21 Abs 2
  sind Tatsachen. Die Ausnahmen des § 21 Abs 2 gelten kraft Gesetzes, auf Antrag stellt sie die Landesregierung nach Abs 3 durch Bescheid fest; das Modell übernimmt die
  Feststellung als Tatsache und prüft den Bescheid nicht.

## Befunde

* **Drei Tatsachen, ein Pflichtjahr.** § 21 Abs 1 knüpft die Pflicht an das Kindergartenjahr vor der Schulpflicht, nicht
  an ein Lebensalter; das Modell hat deshalb kein Altersfeld, sondern die drei Tatsachen Hauptwohnsitz, Pflichtjahr und
  Ausnahme (`pflichtig`). Fehlt eine Voraussetzung oder liegt eine Ausnahme vor, ist das Kind nicht pflichtig; bewiesen
  ist das für jedes Kind bewiesen (`pflicht_nur_ohne_ausnahme`).
* **Wer die Pflicht erfüllt, hat 20 beitragsfreie Stunden.** Die Pflicht verlangt mindestens 20 Stunden (Lesart
  Mindestmaß, siehe oben), beitragsfrei sind im Pflichtjahr höchstens 20; für jedes Kind, das den Umfang erfüllt, sind
  es genau 20 (`pflichtumfang_beitragsfrei`). Beide Grenzen sind an der Schwelle geprüft (`umfang_grenze`,
  `beitrag_grenze`), die Obergrenze für jede Stundenzahl (`beitragsfrei_hoechstens_zwanzig`).

## Nicht modelliert

* § 21 Abs 1 Satz 2, Abs 2 bis 4, § 23 Abs 2 und 3, § 24 (häusliche Erziehung und andere Einrichtungen), § 20a, § 3a und
  die Strafen nach § 57: in `KKBBG.Besuchsausnahmen`.
* § 21 Abs 5 Satz 2: Die Beitragsfreiheit schließt Entgelte für Mahlzeiten, Spezialangebote, Ferienbetreuung und Materialien
  nicht aus. Modelliert ist nur der Elternbeitrag.
* § 23 Abs 1 Satz 2: Festsetzung der Zeiten in der Kindergartenordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 23 K-KBBG (Kärnten): Besuchspflicht im Jahr vor der Schulpflicht, Umfang, 20 beitragsfreie Stunden im Pflichtjahr | `pflichtig`, `beitrag_grenze`, `pflichtumfang_beitragsfrei`

namespace AustrianLawLean.KKBBG.Besuchspflicht

/-- Die Tatsachen, aus denen § 21 Abs 1 die Besuchsverpflichtung ableitet. Jedes Feld ist Pflicht; es gibt bewusst
keine Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz in Kärnten (§ 21 Abs 1). -/
  hauptwohnsitzKaernten : Bool
  /-- Das Kindergartenjahr liegt vor Beginn der Schulpflicht (§ 21 Abs 1). -/
  kindergartenjahrVorSchulpflicht : Bool
  /-- Eine Ausnahme nach § 21 Abs 2 liegt vor (kraft Gesetzes; auf Antrag stellt sie die Landesregierung nach § 21 Abs 3 durch Bescheid fest). -/
  ausnahmeNachAbs2 : Bool

/-- § 21 Abs 1: Besteht die Besuchsverpflichtung? Hauptwohnsitz in Kärnten und das Kindergartenjahr vor der Schulpflicht,
ohne Ausnahme nach Abs 2. -/
def pflichtig (k : Kind) : Bool :=
  k.hauptwohnsitzKaernten && k.kindergartenjahrVorSchulpflicht && !k.ausnahmeNachAbs2

/-- § 23 Abs 1: Umfang, als Mindestmaß gelesen (Lesart, siehe Kopf): mindestens 20 Stunden in der Woche an mindestens
vier Tagen. -/
def umfangErfuellt (stundenProWoche tage : Nat) : Bool :=
  decide (20 ≤ stundenProWoche ∧ 4 ≤ tage)

/-- § 21 Abs 5 Satz 1: Zahl der Wochenstunden, für die kein Elternbeitrag eingehoben werden darf. Im verpflichtenden
Kindergartenjahr sind es die besuchten Stunden, höchstens aber 20 („bis zu einem Ausmaß von 20 Stunden pro Woche“;
Lesart, siehe Kopf). Außerhalb des Pflichtjahres gilt Abs 5 nicht: `0` heißt nur, dass keine Stunde nach dieser
Bestimmung beitragsfrei ist, nicht, dass ein Beitrag zulässig ist. -/
def beitragsfreieStunden (imPflichtjahr : Bool) (stundenProWoche : Nat) : Nat :=
  if imPflichtjahr then min stundenProWoche 20 else 0

/-! ## Grenzen (beidseitig) -/

/-- § 23 Abs 1: Umfang an der Grenze. 20 Stunden an vier Tagen erfüllen den Umfang, 19 Stunden oder drei Tage nicht. -/
theorem umfang_grenze :
    umfangErfuellt 20 4 = true ∧ umfangErfuellt 19 4 = false ∧ umfangErfuellt 20 3 = false := by
  decide

/-- § 21 Abs 5: Grenze 20 im Pflichtjahr. 20 besuchte Stunden sind ganz beitragsfrei; bei 21 Stunden sind es 20, die
21. Stunde nicht nach dieser Bestimmung. Außerhalb des Pflichtjahres gilt Abs 5 nicht (ob dort ein Beitrag erhoben
werden darf, regelt er nicht). -/
theorem beitrag_grenze :
    beitragsfreieStunden true 20 = 20 ∧ beitragsfreieStunden true 21 = 20 ∧
      beitragsfreieStunden false 10 = 0 := by
  decide

/-- § 21 Abs 5: Für jede Stundenzahl sind im Pflichtjahr höchstens 20 Stunden beitragsfrei, und bis 20 Stunden ist jede
besuchte Stunde beitragsfrei. -/
theorem beitragsfrei_hoechstens_zwanzig (s : Nat) :
    beitragsfreieStunden true s ≤ 20 ∧ (s ≤ 20 → beitragsfreieStunden true s = s) := by
  unfold beitragsfreieStunden
  simp only [ite_true]
  omega

/-- §§ 21 Abs 5 und 23 Abs 1 zusammen (Lesart Mindestmaß, siehe Kopf): Für jedes Kind im Pflichtjahr, dessen Besuch den
Umfang des § 23 Abs 1 erfüllt, sind genau 20 Wochenstunden beitragsfrei, gleich wie viele Stunden es darüber hinaus
besucht. Beispiel: 25 Stunden an fünf Tagen. -/
theorem pflichtumfang_beitragsfrei (s t : Nat) (h : umfangErfuellt s t = true) :
    beitragsfreieStunden true s = 20 := by
  unfold umfangErfuellt at h
  unfold beitragsfreieStunden
  simp only [decide_eq_true_eq] at h
  simp only [ite_true]
  omega

example : umfangErfuellt 25 5 = true ∧ beitragsfreieStunden true 25 = 20 := by decide

/-! ## Besuchsverpflichtung nach § 21 Abs 1 -/

/-- Beispiel: Kind mit Hauptwohnsitz in Kärnten, im Kindergartenjahr vor der Schulpflicht, ohne Ausnahme: pflichtig. -/
example : pflichtig ⟨true, true, false⟩ = true := by decide

/-- § 21 Abs 1 und Abs 2: Für jedes Kind besteht die Pflicht genau dann, wenn der Hauptwohnsitz in Kärnten liegt, das
Kindergartenjahr vor der Schulpflicht liegt und keine Ausnahme nach Abs 2 vorliegt. Fehlt eine Tatsache oder liegt eine
Ausnahme vor, besteht keine Pflicht nach dieser Bestimmung. -/
theorem pflicht_nur_ohne_ausnahme (k : Kind) :
    pflichtig k = true ↔
      (k.hauptwohnsitzKaernten = true ∧ k.kindergartenjahrVorSchulpflicht = true ∧ k.ausnahmeNachAbs2 = false) := by
  unfold pflichtig
  cases k.hauptwohnsitzKaernten <;> cases k.kindergartenjahrVorSchulpflicht <;> cases k.ausnahmeNachAbs2 <;> decide

/-- Beispiel zum Satz: Fehlt je eine Tatsache oder liegt eine Ausnahme vor, besteht keine Pflicht. -/
example :
    pflichtig ⟨false, true, false⟩ = false ∧ pflichtig ⟨true, false, false⟩ = false ∧
      pflichtig ⟨true, true, true⟩ = false := by
  decide

end AustrianLawLean.KKBBG.Besuchspflicht

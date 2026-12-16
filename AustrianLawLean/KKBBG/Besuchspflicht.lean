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
  Kindergartenjahres“ und nur bis 20 Stunden. Die Beitragsfreiheit (`elternbeitragFrei`) ist deshalb an den Pflichtjahr-
  Tatbestand gebunden; die Höhe eines Beitrags außerhalb davon ist nicht geregelt.
* **Tatsachen.** Hauptwohnsitz in Kärnten, das Kindergartenjahr vor Schulpflicht und eine Ausnahme nach § 21 Abs 2
  sind Tatsachen. Eine Ausnahme wird nach § 21 Abs 3 durch Bescheid festgestellt; das Modell übernimmt die
  Feststellung als Tatsache und prüft den Bescheid nicht.

## Befunde

* **Zwei Tatbestände, ein Pflichtjahr.** Die Pflicht hängt am Kindergartenjahr vor der Schulpflicht, nicht an einem
  Lebensalter (`pflichtig`). Ein Kind mit Hauptwohnsitz in Kärnten im falschen Jahr ist nicht pflichtig, auch wenn es
  alt genug wäre.
* **Beitragsfreiheit und Pflicht sind nicht dasselbe.** Die Beitragsfreiheit reicht nur bis 20 Stunden, die Pflicht verlangt 20 Stunden (Lesart Mindestmaß, siehe oben); beide Grenzen sind an der Schwelle geprüft (`umfang_grenze`, `beitrag_grenze`).

## Nicht modelliert

* § 21 Abs 5 Satz 2: Die Beitragsfreiheit schließt Entgelte für Mahlzeiten, Spezialangebote, Ferienbetreuung und Materialien nicht aus. Modelliert ist nur der Elternbeitrag.
* § 21 Abs 1 Satz 2 und § 21 Abs 4: Beginn der Pflicht am zweiten Montag im September, Ende mit den Hauptferien; Wahl
  des Kindergartens und Platzzuweisung nach § 19a.
* § 21 Abs 2 lit b bis d: Ausnahmen wegen Behinderung, medizinischer Gründe und Entfernung (nur als Tatsache
  „Ausnahme vorliegend“).
* § 23 Abs 2 und 3: Schulfreie Tage, Fernbleiben und gerechtfertigte Verhinderung.
* § 23 Abs 1 Satz 2: Festsetzung der Zeiten in der Kindergartenordnung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KKBBG.Besuchspflicht

/-- Die Tatsachen, aus denen § 21 Abs 1 die Besuchsverpflichtung ableitet. Jedes Feld ist Pflicht; es gibt bewusst
keine Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz in Kärnten (§ 21 Abs 1). -/
  hauptwohnsitzKaernten : Bool
  /-- Das Kindergartenjahr liegt vor Beginn der Schulpflicht (§ 21 Abs 1). -/
  kindergartenjahrVorSchulpflicht : Bool
  /-- Eine Ausnahme nach § 21 Abs 2 liegt vor (festgestellt nach § 21 Abs 3). -/
  ausnahmeNachAbs2 : Bool

/-- § 21 Abs 1: Besteht die Besuchsverpflichtung? Hauptwohnsitz in Kärnten und das Kindergartenjahr vor der Schulpflicht,
ohne Ausnahme nach Abs 2. -/
def pflichtig (k : Kind) : Bool :=
  k.hauptwohnsitzKaernten && k.kindergartenjahrVorSchulpflicht && !k.ausnahmeNachAbs2

/-- § 23 Abs 1: Umfang, als Mindestmaß gelesen (Lesart, siehe Kopf): mindestens 20 Stunden in der Woche an mindestens
vier Tagen. -/
def umfangErfuellt (stundenProWoche tage : Nat) : Bool :=
  decide (20 ≤ stundenProWoche ∧ 4 ≤ tage)

/-- § 21 Abs 5: kein Elternbeitrag, wenn der Besuch im Pflichtjahr liegt und höchstens 20 Stunden pro Woche umfasst. -/
def elternbeitragFrei (imPflichtjahr : Bool) (stundenProWoche : Nat) : Bool :=
  imPflichtjahr && decide (stundenProWoche ≤ 20)

/-! ## Grenzen (beidseitig) -/

/-- § 23 Abs 1: Umfang an der Grenze. 20 Stunden an vier Tagen erfüllen den Umfang, 19 Stunden oder drei Tage nicht. -/
theorem umfang_grenze :
    umfangErfuellt 20 4 = true ∧ umfangErfuellt 19 4 = false ∧ umfangErfuellt 20 3 = false := by
  decide

/-- § 21 Abs 5: Beitragsfreiheit bis 20 Stunden im Pflichtjahr. Bei 21 Stunden oder außerhalb des Pflichtjahres gilt die Beitragsfreiheit nicht; ob dort ein Beitrag erhoben werden darf, ist nicht geregelt. -/
theorem beitrag_grenze :
    elternbeitragFrei true 20 = true ∧ elternbeitragFrei true 21 = false ∧
      elternbeitragFrei false 10 = false := by
  decide

/-! ## Besuchsverpflichtung nach § 21 Abs 1 -/

/-- Beispiel: Kind mit Hauptwohnsitz in Kärnten, im Kindergartenjahr vor der Schulpflicht, ohne Ausnahme: pflichtig. -/
example : pflichtig ⟨true, true, false⟩ = true := by decide

/-- § 21 Abs 1 und Abs 2: Fehlt eine der Tatsachen, oder liegt eine Ausnahme vor, besteht keine Pflicht. -/
theorem pflicht_nur_ohne_ausnahme :
    pflichtig ⟨false, true, false⟩ = false ∧ pflichtig ⟨true, false, false⟩ = false ∧
      pflichtig ⟨true, true, true⟩ = false := by
  decide

end AustrianLawLean.KKBBG.Besuchspflicht

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Besuchspflicht und Entgeltfreiheit (§§ 26, 40)

Wortlaut aus dem RIS, Fassung vom 14. Dezember 2026 (Gesetzesnummer 20000439), CC BY 4.0.

§ 26 Abs 1, Dokumentnummer LTI40051531:

„Die Eltern haben dafür Sorge zu tragen, dass ihre Kinder mit Hauptwohnsitz in Tirol, die vor dem 1. September
des jeweiligen Jahres das fünfte Lebensjahr vollendet haben und im Folgejahr schulpflichtig werden, im Ausmaß des
Abs. 2 eine Kindergartengruppe besuchen.“

§ 26 Abs 2, Dokumentnummer LTI40051531:

„Die Besuchspflicht besteht im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche.“

§ 40 Abs 1, Dokumentnummer LTI40047749:

„Der Besuch einer Kindergartengruppe ist für Kinder, die am 31. August vor dem Beginn des Kindergartenjahres ihr
viertes Lebensjahr vollendet haben, im Ausmaß der Besuchspflicht (§ 26 Abs. 2) entgeltfrei.“

## Rechtsprechung

Keine. Abgefragt wurde noch nichts; eine Abfrage beim Landesverwaltungsgericht Tirol und beim VwGH steht aus.

## Lesart

* **Umfang als Mindestmaß.** § 26 Abs 2 nennt „im Ausmaß von 20 Stunden“. Das Modell liest den Wert als
  Mindestumfang (`umfangErfuellt`): 20 Stunden an mindestens vier Werktagen. Ob das Gesetz einen genau gleich
  großen Umfang meint, ist eine Lesart.
* **Tatsachen statt Berechnung.** Ob das Kind den Hauptwohnsitz in Tirol hat, ob es vor dem 1. September das fünfte
  Lebensjahr vollendet hat und ob es im Folgejahr schulpflichtig wird, sind Tatsachen. Sie sind Pflichtfelder der
  Struktur `Kind` und haben keine Voreinstellung.

## Befunde

* **Zwei Schwellen, die nicht zusammenfallen.** Die Entgeltfreiheit beginnt mit vier vollendeten Lebensjahren am
  31. August (`entgeltfrei`), die Besuchspflicht mit fünf vollendeten Lebensjahren vor dem 1. September
  (`besuchspflichtig`). Beide Schwellen sind je einzeln an der Grenze geprüft (`entgeltfrei_grenze`,
  `umfang_grenze`).
* **Pflicht nur bei allen drei Tatsachen.** `besuchspflichtig` verlangt alle drei Tatsachen zugleich
  (`besuchspflicht_nur_mit_allen_tatsachen`); fehlt eine, besteht keine Pflicht nach § 26 Abs 1.

## Nicht modelliert

* § 26 Abs 4 bis 7: Ausnahmen von der Besuchspflicht auf Anzeige (medizinische Gründe, vorzeitige Schule,
  Praxiskindergarten, sonstige Betreuung, häusliche Erziehung), Fristen und Genehmigungsfiktion.
* § 26 Abs 7: Fernbleiben bei gerechtfertigter Verhinderung.
* § 40 Abs 1 Satz 2: Entgelte für Betreuung außerhalb der besuchspflichtigen Zeiten und außerhalb des Kindergartenjahres
  sind zulässig; die Höhe der Entgelte ist nicht geregelt.
* § 40 Abs 2: Pauschalersatz des Landes an den Erhalter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TKBG.Besuchspflicht

/-- Die Tatsachen, aus denen § 26 Abs 1 die Besuchspflicht ableitet. Jedes Feld ist Pflicht: es gibt bewusst
keine Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz in Tirol (§ 26 Abs 1). -/
  hauptwohnsitzTirol : Bool
  /-- Vor dem 1. September des jeweiligen Jahres das fünfte Lebensjahr vollendet (§ 26 Abs 1). -/
  fuenfJahreVor1September : Bool
  /-- Im Folgejahr schulpflichtig (§ 26 Abs 1). -/
  schulpflichtImFolgejahr : Bool

/-- § 26 Abs 1: Besteht die Besuchspflicht nach den drei Tatsachen? Ausnahmen nach § 26 Abs 4 sind nicht
berücksichtigt. -/
def besuchspflichtig (k : Kind) : Bool :=
  k.hauptwohnsitzTirol && k.fuenfJahreVor1September && k.schulpflichtImFolgejahr

/-- § 26 Abs 2: Umfang der Besuchspflicht, als Mindestmaß gelesen (Lesart, siehe Kopf):
mindestens 20 Stunden in der Woche, verteilt auf mindestens vier Werktage. -/
def umfangErfuellt (stundenProWoche werktage : Nat) : Bool :=
  decide (20 ≤ stundenProWoche ∧ 4 ≤ werktage)

/-- § 40 Abs 1: entgeltfrei, wenn am 31. August vor dem Beginn des Kindergartenjahres das vierte Lebensjahr
vollendet ist. `alterAm31August` ist die Zahl der vollendeten Lebensjahre an diesem Tag. -/
def entgeltfrei (alterAm31August : Nat) : Bool :=
  decide (4 ≤ alterAm31August)

/-! ## Grenzen (beidseitig) -/

/-- § 40 Abs 1: Die Grenze liegt bei vier vollendeten Jahren. Mit drei Jahren ist der Besuch noch entgeltpflichtig,
mit vier Jahren nicht mehr. -/
theorem entgeltfrei_grenze : entgeltfrei 3 = false ∧ entgeltfrei 4 = true := by
  decide

/-- § 26 Abs 2: Umfang an der Grenze. 20 Stunden an vier Werktagen erfüllen die Pflicht, 19 Stunden oder drei Werktage
nicht. -/
theorem umfang_grenze :
    umfangErfuellt 20 4 = true ∧ umfangErfuellt 19 4 = false ∧ umfangErfuellt 20 3 = false := by
  decide

/-! ## Besuchspflicht nach § 26 Abs 1 -/

/-- Beispiel: Ein Kind mit Hauptwohnsitz in Tirol, das vor dem 1. September das fünfte Lebensjahr vollendet hat und im
Folgejahr schulpflichtig wird, ist besuchspflichtig. -/
example : besuchspflichtig ⟨true, true, true⟩ = true := by decide

/-- § 26 Abs 1: Fehlt eine der drei Tatsachen, besteht keine Besuchspflicht. Jede der drei Tatsachen für sich ist
hinreichend für ein „nein“, wenn die anderen zutreffen. -/
theorem besuchspflicht_nur_mit_allen_tatsachen :
    besuchspflichtig ⟨false, true, true⟩ = false ∧ besuchspflichtig ⟨true, false, true⟩ = false ∧
      besuchspflichtig ⟨true, true, false⟩ = false := by
  decide

/-- Nicht-Leerheit der Umfangsregel: Der Umfang 20 an vier Werktagen wird von einem Umfang an vier Werktagen erreicht,
der über 20 Stunden liegt, ebenfalls. Beispiel: 25 Stunden an fünf Werktagen. -/
example : umfangErfuellt 25 5 = true := by decide

/-- § 40 Abs 1 und § 26 Abs 1 sind getrennte Schwellen: Ein Kind mit vier vollendeten Jahren am 31. August ist
entgeltfrei, aber nicht nach § 26 Abs 1 besuchspflichtig, wenn es das fünfte Lebensjahr noch nicht vor dem
1. September vollendet hat. Beispiel: 4 vollendete Jahre am 31. August, die Tatsache fünf Jahre vor dem 1. September
ist falsch. -/
theorem entgelt_vor_pflicht :
    entgeltfrei 4 = true ∧ besuchspflichtig ⟨true, false, false⟩ = false := by
  decide

end AustrianLawLean.TKBG.Besuchspflicht

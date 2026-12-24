import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Bienenzuchtgesetz (OoeBZG): Abstände der Heimbienenstände, Wanderbienenstände und zu Nachbargrenzen (§ 3, § 8, § 9)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 24. Dezember 2026, CC BY 4.0. Oö. Bienenzuchtgesetz (Gesetzesnummer
`10000194`, LGBl.Nr. 45/1983, zuletzt geändert durch LGBl.Nr. 90/2013). Dokumentnummern der zitierten Bestimmungen (Fassung
vom 24. Dezember 2026): § 3 `LOO12002425`, § 8 `LOO12002430`, § 9 `LOO12002431`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 3 Abs 1:** „Bei der Aufstellung (Neuaufstellung, Wiederaufstellung, Erweiterung) von Heimbienenständen ist von den Flugöffnungen bis zu den der Flugfront gegenüberliegenden Nachbargrundgrenzen ein Mindestabstand von zehn Metern einzuhalten.“
* **§ 3 Abs 2:** „Ein geringerer Abstand als zehn Meter ist zulässig, wenn a) ein solcher mit den Eigentümern der betroffenen Nachbargrundstücke vereinbart wird, oder b) zwischen den Nachbargrundgrenzen und den Flugöffnungen in einer Entfernung von mindestens vier Metern von diesen ein die Flugöffnungen wenigstens zwei Meter überragendes zweckentsprechendes Flughindernis … besteht, … oder c) die Flugöffnungen gegenüber unbebauten Nachbargrundstücken mindestens drei Meter höher liegen.“
* **§ 3 Abs 3:** „Der bewilligte geringere Abstand hat jedoch mindestens drei Meter zu betragen.“
* **§ 3 Abs 4:** „Zu Grundstücken, auf denen sich Krankenanstalten, Kuranstalten, Altenheime, Schulen, Kindergärten, Spiel- und Liegewiesen, Sport- und Spielflächen, Freibäder, Campingplätze und ähnlichen Zwecken dienende Einrichtungen befinden, ist von den Flugöffnungen des Bienenstandes aus gerechnet ein Abstand von mindestens 50 Metern einzuhalten.“
* **§ 8 Abs 2:** „Hat ein aufzustellender Wanderbienenstand mehr als 30 Bienenvölker, so hat der Abstand von diesem Bienenstand zu besiedelten Heimbienenständen und zu rechtmäßig aufgestellten Wanderbienenständen mindestens 1000 Meter zu betragen. Ansonsten ist zu den genannten Bienenständen ein Mindestabstand von 500 Metern einzuhalten.“
* **§ 9:** „Bei der Aufstellung von Wanderbienenständen ist von den Flugöffnungen bis zu den der Flugfront gegenüberliegenden Nachbargrundgrenzen ein Mindestabstand von zehn Metern, soweit Grundstücke im Sinne des § 3 Abs. 4 berührt werden, von 50 Metern einzuhalten, sofern nicht mit den Eigentümern der Nachbargrundstücke ein geringerer Abstand vereinbart wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS: ‚Bienenzuchtgesetz‘ bei Vwgh, Lvwg und Justiz (Rechtssätze und Entscheidungstexte): keine Treffer. Vfgh nicht abgefragt. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Zehn Meter zur Grenze gegenüber der Flugfront (`ooe_heim_zehn`):** Die Regel knüpft an die Nachbargrundgrenzen gegenüber der Flugfront (§ 3 Abs 1); neun Meter genügen nicht.
* **Der Abstand unter zehn Metern nennt nach Vereinbarung oder Hindernis keine Zahl, nach Bescheid eine Untergrenze von drei Metern (`ooe_unter_zehn`):** Der Bürgermeister kann auf Antrag einen geringeren Abstand bewilligen, nur wenn die Nachbarn geschützt sind und keine öffentlichen Interessen entgegenstehen (§ 3 Abs 3); die bewilligte Untergrenze 3 m ist eine Schranke, kein fester Wert. Das Modell sagt deshalb `none`, mit `ooe_bescheid_untergrenze` als Schranke.
* **Sensible Nachbarn verlangen 50 m (`ooe_sensibel_fuenfzig`):** Nach Abs 4 gilt von den Flugöffnungen aus 50 m; nur die Vereinbarung und der Bescheid (als Schranke) lassen weniger zu.
* **Wanderstände 1000 m bei mehr als 30 Völkern, sonst 500 m (`ooe_wander_1000_500`):** Abstand zu Heimbienenständen und zu anderen rechtmäßig aufgestellten Wanderbienenständen; eine Vereinbarung nach § 8 Abs 3 macht die Zahl offen.
* **Wanderstände zur Nachbargrenze: 10 m, bei Berührung der Grundstücke nach § 3 Abs 4 aber 50 m (`ooe_wander_grenze_50`).**

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Die Stufen nach § 8 Abs 2 zählen die Völker des neuen Wanderbienenstandes. (3) Eine Vereinbarung nach § 3 Abs 2 lit a oder § 8 Abs 3 ist eine Eingabe; die Zahl bleibt dann offen, nicht die Vereinbarung als solche. (4) Bei § 3 Abs 4 gilt die Verweisung ‚lit a und Abs 3 sinngemäß‘ so, dass nur die Vereinbarung und die Bescheid-Untergrenze übertragen werden; das ist eine Lesart und ist im Docstring als Lesart genannt.

## Geltungsbeginn

Die Abstände gelten in der Fassung vom 24. Dezember 2026. Das Gesetz trat am 1. September 1983 in Kraft (§ 20). Die Änderungen durch LGBl.Nr. 90/2001 und 63/2012 sind nicht gegen den Wortlaut verglichen; was dort stand, wird nicht gerechnet. Bestehende Heimbienenstände vor 1983 sind nicht als Bestandsschutz geregelt und nicht modelliert.

## Nicht modelliert

§ 1 (Zweck, Anwendungsbereich), § 2 (Begriffe), § 4 (Tierfang, § 384 ABGB), § 5 (Raubbienen), § 6 (Beförderung), § 7 (Freiheit der Wanderung), § 10 und § 11 (Anzeige und Untersagung der Zuwanderung, Wanderbescheinigung, Untersagung innerhalb von acht Tagen, 3-km-Seuchenregel), § 12 bis § 14 (Belegstellen, Schutzgebiet von 4 km, Widerruf), § 15 und § 16 (Verfahren der Landwirtschaftskammer, Sachverständige), § 17 (Verwaltungsübertretungen), § 18 (Herstellung des gesetzmäßigen Zustandes), § 19 (Gemeinde). Die Wertung der Vereinbarung, die Bürgermeister-Bescheide nach § 3 Abs 3 und § 8 Abs 3 sind nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeBZG.Bienenstand

/-! ## Heimbienenstand: Abstand zur Nachbargrenze (§ 3) -/

/-- § 3 Abs 1 bis 4: Mindestabstand des Heimbienenstandes von der Nachbargrenze in Metern, `none`, wo das Gesetz keine feste
Zahl nennt. `sensibel`: Abs 4 (50 m von den Flugöffnungen aus). `vereinbart`: Vereinbarung nach Abs 2 lit a. `hindernis`: Flughindernis
nach Abs 2 lit b. `hoeher`: Flugöffnungen 3 m höher nach Abs 2 lit c. `bescheid`: Bescheid des Bürgermeisters nach Abs 3; die Zahl
ist dann die bewilligte (Untergrenze 3 m, siehe `oeBescheidUntergrenze`), das Modell sagt `none`. -/
def heimMindestabstand (sensibel vereinbart hindernis hoeher bescheid : Bool) : Option Nat :=
  if sensibel then (if vereinbart || bescheid then none else some 50)
  else if vereinbart || hindernis || hoeher || bescheid then none
  else some 10

/-- § 3 Abs 3 Satz 2: Die bewilligte Untergrenze ist 3 m. -/
def oeBescheidUntergrenze : Nat := 3

/-- § 3 Abs 1: Mit Flugöffnungen zur Nachbargrenze sind 9 m zu wenig; 10 m genügen. -/
theorem ooe_heim_zehn :
    heimMindestabstand false false false false false = some 10 ∧
    (decide (9 < 10)) = true := by
  decide

/-- § 3 Abs 2 und 3: Mit Vereinbarung, Hindernis, Höhe oder Bescheid gibt das Modell keine feste Zahl aus (`none`); die Untergrenze
des Bescheids ist 3 m, nicht 0. -/
theorem ooe_unter_zehn :
    heimMindestabstand false true false false false = none ∧
    heimMindestabstand false false true false false = none ∧
    heimMindestabstand false false false true false = none ∧
    heimMindestabstand false false false false true = none ∧
    oeBescheidUntergrenze = 3 := by
  decide

/-- § 3 Abs 4: Zu sensiblen Grundstücken sind 50 m von den Flugöffnungen nötig; die Vereinbarung nimmt die Zahl weg. -/
theorem ooe_sensibel_fuenfzig :
    heimMindestabstand true false false false false = some 50 ∧
    heimMindestabstand true true false false false = none := by
  decide

/-- § 3 Abs 3 Satz 2: Die Bescheid-Untergrenze von 3 m ist keine feste Zahl des Modells; das Modell gibt `none` aus, nicht 3. -/
theorem ooe_bescheid_untergrenze : heimMindestabstand false false false false true = none ∧ oeBescheidUntergrenze = 3 := by
  decide

/-- Nicht-Leerheit: je ein Beispiel für 50, 10 und `none`. -/
example : heimMindestabstand true false false false false = some 50 ∧
    heimMindestabstand false false false false false = some 10 ∧
    heimMindestabstand false false true false false = none := by
  decide

/-! ## Wanderbienenstände (§ 8 Abs 2, § 9) -/

/-- § 8 Abs 2: Mindestabstand eines Wanderbienenstandes zu besiedelten Heimbienenständen und zu rechtmäßig aufgestellten
Wanderbienenständen in Metern; `voelker` ist die Zahl der Völker des neuen Standes. Eine Vereinbarung nach § 8 Abs 3 macht die Zahl
offen (`none`). -/
def wanderAbstandStand (voelker : Nat) (vereinbart : Bool) : Option Nat :=
  if vereinbart then none
  else if 30 < voelker then some 1000
  else some 500

/-- § 9: Mindestabstand eines Wanderbienenstandes zur Nachbargrundgrenze in Metern; 50 m, wenn Grundstücke nach § 3 Abs 4 berührt
werden, sonst 10 m. Die Vereinbarung mit den Nachbarn macht die Zahl offen. -/
def wanderAbstandGrenze (sensibel vereinbart : Bool) : Option Nat :=
  if vereinbart then none
  else if sensibel then some 50
  else some 10

/-- § 8 Abs 2: 30 Völker ergeben 500 m, 31 Völker ergeben 1000 m. -/
theorem ooe_wander_1000_500 :
    wanderAbstandStand 30 false = some 500 ∧ wanderAbstandStand 31 false = some 1000 := by
  decide

/-- § 9: Zur Nachbargrenze 10 m, zu sensiblen Grundstücken 50 m. -/
theorem ooe_wander_grenze_50 :
    wanderAbstandGrenze false false = some 10 ∧ wanderAbstandGrenze true false = some 50 := by
  decide

/-- § 8 Abs 3 und § 9: Mit Vereinbarung gibt das Modell `none` aus. -/
theorem ooe_vereinbarung_offen :
    wanderAbstandStand 40 true = none ∧ wanderAbstandGrenze true true = none := by
  decide

/-- Nicht-Leerheit: ein Stand mit 40 Völkern braucht 1000 m zu Heimbienenständen. -/
example : wanderAbstandStand 40 false = some 1000 := by decide

/-! ## Stichtag: Fassung nach Datum (§ 3, § 8, § 9 seit 1. September 1983) -/

/-- Beginn der Fassung von § 3, § 8 und § 9 (RIS: ab 1983-09-01). -/
def fassungAb : Grundlagen.Datum := ⟨1983, 9, 1⟩

/-- § 3 am Stichtag: Vor dem 1. September 1983 gilt das Gesetz nicht; das Modell sagt `none`. -/
def heimMindestabstandAm (stichtag : Grundlagen.Datum) (sensibel vereinbart hindernis hoeher bescheid : Bool) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungAb then none
  else heimMindestabstand sensibel vereinbart hindernis hoeher bescheid

/-- Grenztage: 31. August 1983 vor dem Inkrafttreten (`none`), 1. September 1983 gilt § 3 (10 m). -/
theorem ooe_stichtag_inkrafttreten :
    heimMindestabstandAm ⟨1983, 8, 31⟩ false false false false false = none ∧
    heimMindestabstandAm ⟨1983, 9, 1⟩ false false false false false = some 10 := by
  decide

end AustrianLawLean.OoeBZG.Bienenstand

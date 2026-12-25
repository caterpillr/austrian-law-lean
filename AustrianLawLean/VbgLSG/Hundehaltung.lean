import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
/-!
# Vorarlberg: Spielplätze und Kampfhunde (Landes-Sicherheitsgesetz und Kampfhunde-Verordnung)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Vorarlberg, Gesetzesnummer `20000251` für das
Landes-Sicherheitsgesetz, 20000252 für die Kampfhunde-Verordnung). § 3 (`LVB40003452`), § 6 (`LVB40003455`), Verordnung § 1
(`LVB40003466`) und § 2 (`LVB40003467`).

Zitate:
* **§ 3:** „Tiere sind so zu beaufsichtigen oder zu verwahren, dass durch sie Personen weder gefährdet noch
  in unzumutbarer Weise belästigt werden.“
* **§ 6:** „Hunde sind von öffentlichen Kinderspielplätzen fernzuhalten, außer sie sind mit einem geeigneten
  Maulkorb versehen und werden an der Leine geführt.“
* **Verordnung § 1:** „Das Halten von Kampfhunden unterliegt der Bewilligungspflicht. Dies gilt nicht für das
  Halten von Welpen im Alter bis zu zwölf Wochen durch den Halter des Muttertieres.“
* **Verordnung § 2 lit a** (Auszug): „Hunde der Rassen Bullterrier, Staffordshire Bullterrier, American
  Staffordshire Terrier, Mastino Napoletano, Mastin Espanol, Fila Brasileiro, Argentinischer Mastiff, Mastiff,
  Bullmastiff, Tosa Inu, Bordeaux Dogge, Dogo Argentino und Ridgeback sowie der Kreuzungen Bandog und
  Pitbullterrier“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "LSG Vlbg §6"` bei LVwG und VwGH je 0 Treffer. Keine
Rechtssätze zitiert.

## Befunde

* **Nur Kinderspielplätze (`vbg_nur_spielplaetze`):** Das Landesgesetz verlangt Leine und Maulkorb nur dort;
  an anderen Orten kann der Bürgermeister nach § 5 Maßnahmen anordnen.
* Die Kampfhunde-Verordnung von 1992 stützt sich laut Präambel auf § 2 Abs 2 des Gesetzes LGBl. Nr. 1/1987, den
  Vorläufer des Landes-Sicherheitsgesetzes; heute ermächtigt § 4 Abs 2 zu solchen Verordnungen.

**Annahmen:** Die allgemeine Aufsichtspflicht (§ 3) ist eine Wertung und nicht gerechnet. Vor dem 11. Dezember 2013 gibt die Funktion nichts aus.

## Nicht modelliert

* Allgemeine Beaufsichtigungspflicht (§ 3), Anordnungen (§§ 4, 5), Bewilligungsvoraussetzungen für
  Kampfhunde, Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Vorarlberger Landes-Sicherheitsgesetz, Kampfhunde-Verordnung | `vbg_nur_spielplaetze`

namespace AustrianLawLean.VbgLSG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten der gelesenen Fassung des § 6 (11. Dezember 2013). -/
def inkraft : Datum := ⟨2013, 12, 11⟩

/-- § 6: Ist die Spielplatz-Pflicht erfüllt? (`some true` sagt nichts über Aufsichtspflicht, Anordnungen und
    Bewilligungen.) Nur auf Kinderspielplätzen verlangt das Gesetz etwas.

@key 20000251/p6 -/
def spielplatzPflichtErfuellt (d : Datum) (spielplatz maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none else some (if spielplatz then maulkorb && leine else true)

/-- Verordnung § 2 lit a: Rassen und Kreuzungen der Kampfhunde (lit b: auch Kreuzungen untereinander).

@key 20000252/p2
@key 20000252/p1 -/
def kampfhunde : List String :=
  ["Bullterrier", "Staffordshire Bullterrier", "American Staffordshire Terrier", "Mastino Napoletano",
   "Mastin Espanol", "Fila Brasileiro", "Argentinischer Mastiff", "Mastiff", "Bullmastiff", "Tosa Inu",
   "Bordeaux Dogge", "Dogo Argentino", "Ridgeback", "Bandog", "Pitbullterrier"]

/-- Verordnung § 1: Das Halten eines Kampfhundes braucht eine Bewilligung. -/
def kampfhundBewilligungNoetig : Bool := true

/-- Sachkunde: im Landesgesetz nicht geregelt. -/
def sachkunde : Geregelt Nat := .schweigt "keine Sachkunde im Landes-Sicherheitsgesetz und der Verordnung"

/-- Haftpflicht: im Landesgesetz nicht geregelt. -/
def haftpflicht : Geregelt Nat := .schweigt "keine Haftpflichtversicherung im Landes-Sicherheitsgesetz"

/-- Meldung: im Landesgesetz nicht geregelt. -/
def meldefrist : Geregelt Nat := .schweigt "keine Meldepflicht im Landes-Sicherheitsgesetz"

/-- Höchstzahl: in den gelesenen Gesetzen keine. -/
def hoechstzahl : Geregelt Nat := .schweigt "keine Höchstzahl in den gelesenen Gesetzen"

/-- Mindestalter: in den gelesenen Gesetzen keines. -/
def mindestalter : Geregelt Nat := .schweigt "kein Mindestalter in den gelesenen Gesetzen"

/-- Befund: Ohne Spielplatz verlangt das Gesetz weder Leine noch Maulkorb. -/
theorem vbg_nur_spielplaetze :
    spielplatzPflichtErfuellt ⟨2026, 12, 25⟩ false false false = some true ∧
    spielplatzPflichtErfuellt ⟨2026, 12, 25⟩ true false true = some false ∧
    spielplatzPflichtErfuellt ⟨2026, 12, 25⟩ true true true = some true ∧
    spielplatzPflichtErfuellt ⟨2013, 12, 10⟩ false true true = none := by decide

/-- Beispiel: 15 Rassen und Kreuzungen. -/
example : kampfhunde.length = 15 := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    spielplatzPflichtErfuellt ⟨2013, 12, 11⟩ false false false = some true := by decide

/-- Beispiel zu § 1 der Verordnung: Bewilligungspflicht. -/
example : kampfhundBewilligungNoetig = true := rfl

end AustrianLawLean.VbgLSG.Hundehaltung

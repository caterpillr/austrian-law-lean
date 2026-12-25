import AustrianLawLean.Grundlagen.Datum
/-!
# Vorarlberg: Spielplätze und Kampfhunde (Landes-Sicherheitsgesetz und Kampfhunde-Verordnung)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Vorarlberg, Gesetzesnummer `20000251` für das
Landes-Sicherheitsgesetz, 20000252 für die Kampfhunde-Verordnung). § 6 (`LVB40003455`), Verordnung § 1
(`LVB40003466`) und § 2 (`LVB40003467`).

Zitate:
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
* Die Verordnung von 1992 wurde zu einem früheren Gesetz erlassen; das RIS führt sie als geltend.

**Annahmen:** Vor dem 11. Dezember 2013 gibt die Funktion nichts aus.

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

/-- § 6: Ist der Hund mit dieser Ausstattung erlaubt? Nur auf Kinderspielplätzen verlangt das Gesetz etwas.

@key 20000251/p6 -/
def erlaubt (d : Datum) (spielplatz maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none else some (if spielplatz then maulkorb && leine else true)

/-- Verordnung § 2 lit a: Rassen und Kreuzungen der Kampfhunde (lit b: auch Kreuzungen untereinander).

@key 20000252/p2
@key 20000252/p1 -/
def kampfhunde : List String :=
  ["Bullterrier", "Staffordshire Bullterrier", "American Staffordshire Terrier", "Mastino Napoletano",
   "Mastin Espanol", "Fila Brasileiro", "Argentinischer Mastiff", "Mastiff", "Bullmastiff", "Tosa Inu",
   "Bordeaux Dogge", "Dogo Argentino", "Ridgeback", "Bandog", "Pitbullterrier"]

/-- Befund: Ohne Spielplatz verlangt das Gesetz weder Leine noch Maulkorb. -/
theorem vbg_nur_spielplaetze :
    erlaubt ⟨2026, 12, 25⟩ false false false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ true false true = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true true true = some true ∧
    erlaubt ⟨2013, 12, 10⟩ false true true = none := by decide

/-- Beispiel: 15 Rassen und Kreuzungen. -/
example : kampfhunde.length = 15 := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    erlaubt ⟨2013, 12, 11⟩ false false false = some true := by decide

end AustrianLawLean.VbgLSG.Hundehaltung

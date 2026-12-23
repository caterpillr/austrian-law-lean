/-!
# Tiroler Campinggesetz 2001 (TirCampG): Flächengrenzen für Kurzzeitstandplätze und Mobilheime, Anteil der wechselnden Gäste und Strafrahmen (§ 6 Abs 1 lit a bis c, § 16 Abs 1)

Fassung: RIS, Landesrecht Tirol, Fassung vom 23. Dezember 2026, CC BY 4.0. Campinggesetz 2001, Tiroler (Gesetzesnummer `20000099`, LGBl. Nr. 37/2001, zuletzt geändert durch LGBl. Nr. 76/2024). Dokumentnummern (Fassung heute, gültig seit 16. 11. 2024): § 6 `LTI40051521`, § 16 `LTI40051522`; § 2 steht in `Begriff.lean` (`LTI40051519`).

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 6 Abs 1 lit a TirCampG:** „die Fläche eines Kurzzeitstandplatzes 10 v. H. der Fläche der übrigen Standplätze des Campingplatzes nicht überschreitet; ein Kurzzeitstandplatz muss weiters von den übrigen Standplätzen durch geeignete Vorkehrungen gut sichtbar abgegrenzt werden;“
* **§ 6 Abs 1 lit b TirCampG:** „ein Kurzzeitstandplatz und mindestens die Hälfte der Standplätze für wechselnde Gäste freigehalten wird und“
* **§ 6 Abs 1 lit c Z 4 TirCampG:** „Mobilheime auf höchstens 20 v. H. der Gesamtfläche der Standplätze.“
* **§ 6 Abs 1, Schlusssatz TirCampG:** „Die von der mobilen Unterkunft allein überdeckte Fläche darf 45 m², die unter Hinzurechnung aller Einrichtungen im Sinn der lit. c Z 2 und 3 insgesamt überdeckte Fläche 60 m² nicht übersteigen.“
* **§ 16 Abs 1 TirCampG (Schluss):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde in den Fällen nach lit. a und b mit einer Geldstrafe bis zu 600,- Euro und in allen übrigen Fällen mit einer Geldstrafe bis zu 7.300,– Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 6 Abs 1 wurde keine Entscheidung zu den Flächengrenzen gefunden. VwGH 95/06/0091 vom 30. Mai 1996 betrifft das damalige Tiroler Campingplatzgesetz (§ 5 Abs 4 der Fassung von 1996) und ist für § 6 nicht einschlägig; das Modell nimmt sie nicht auf. Zu § 16 keine Entscheidung gefunden.

## Befunde

* **Kurzzeitstandplätze bleiben klein (`kurzzeit_grenze`):** Bei 100 m² übrigen Standplatzflächen darf der Kurzzeitstandplatz höchstens 10 m² groß sein; 11 m² sind zu viel. Die Grenze ist eine Kreuzmultiplikation (10 · K ≤ U), damit keine Rundung entsteht (`kurzzeit_monoton`).
* **Mobilheime sind auf einem Fünftel der Standplatzfläche begrenzt (`mobilheim_grenze`):** Bei 100 m² Gesamtfläche sind 20 m² zulässig, 21 m² nicht. Bestanden beim Inkrafttreten der Novelle LGBl. Nr. 48/2021 schon auf mehr als 20 v. H. Mobilheime rechtmäßig, so dürfen sie nach § 17 Abs 4 zwanzig Jahre lang verbleiben, weitere aber nicht errichtet werden (`mobilheim_altbestand`).
* **Die Hälfte für wechselnde Gäste ist exakt (`halb_grenze`):** Bei elf Standplätzen reichen fünf nicht, sechs schon. Das Gesetz sagt „mindestens die Hälfte“; die ungerade Zahl wird aufgerundet, weil „mindestens die Hälfte“ bei ungerader Zahl erst mit der nächsten ganzen Zahl erreicht ist.
* **Die Größen sind zwei getrennte Grenzen (`groesse_grenze`):** 45 m² allein und 60 m² mit den Einrichtungen. Der Schlusssatz gilt nach dem Wortlaut für jede mobile Unterkunft, nicht nur für Mobilheime. Die 60 m²-Grenze wirkt auch dann, wenn die 45 m²-Grenze eingehalten wird (`groesse_zusammen`).
* **Der Strafrahmen hängt an den Fällen des § 16 Abs 1 lit a und b (`strafe_grenze`):** Kampieren außerhalb von Campingplätzen (lit a) und die Nichteinhaltung von Vorschreibungen aus Verordnungen nach § 3 Abs 6 (lit b) sind bis 600 Euro strafbar, alle übrigen Fälle des § 16 bis 7 300 Euro. Das ist eine Höchststrafe; eine Untergrenze gibt der Text nicht. Die Flächenverstöße des § 6 sind in § 16 Abs 1 lit f genannt und fallen unter den höheren Rahmen.

**Annahmen (Lesarten):** (1) „Gesamtfläche der Standplätze“ (lit c Z 4) wird als Summe aller Standplatzflächen gelesen, ohne den Kurzzeitstandplatz auszunehmen; das ist nicht entschieden. (2) „mindestens die Hälfte“ wird als 2 · F ≥ S gelesen (aufgerundet). (3) Die Flächen sind Quadratmeter in ganzen Zahlen; Bruchteile von m² rundet das Modell nicht.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Beispiel

`beispiel_platz`: Ein Campingplatz mit 200 m² übrigen Standplätzen, 20 m² Kurzzeitstandplatz, 200 m² Gesamtfläche der Standplätze, 40 m² Mobilheimfläche und zehn Standplätzen, davon fünf für wechselnde Gäste, erfüllt alle vier Grenzen genau an der Kante. Ein Campingplatz mit einem Kurzzeitstandplatz von 21 m² bei 200 m² übrigen Standplätzen nicht.

## Geltungsbeginn

Das Modell rechnet die Fassung vom 23. Dezember 2026 (zuletzt geändert durch LGBl. Nr. 76/2024). Das Gesetz ist am 1. Juni 2001 in Kraft getreten (§ 18 Abs 1). Die Übergangsregel des § 17 Abs 4 (Novelle LGBl. Nr. 48/2021) ist nur für den Zeitraum der 20 Jahre gerechnet; für Sachverhalte vor der Novelle sagt das Modell nichts.

## Nicht modelliert

Die Freihaltung des Kurzzeitstandplatzes selbst (lit b, erster Teil) und die sichtbare Abgrenzung (lit a, Satz 2) sind nicht gerechnet; `halbFreigehalten` prüft nur die Hälfte. Die Anzeige nach § 4 (Vorhaben, Unterlagen, vier Monate Frist, Zustimmung, Untersagung, Ersatzhandlungen), die allgemeinen Erfordernisse des § 5 Abs 2 (Stand der Technik, Hygiene, Gefahr für Leben und Gesundheit), die Pflichten nach § 6 Abs 2 (Anzeige des Betriebes, Campingplatzordnung), die Behebung von Mängeln (§ 8), die Untersagung und Schließung (§ 9), die Dinglichkeit (§ 11), die Datenverarbeitung (§ 13) und das Verbot des Kampierens außerhalb (§ 3) sind nicht modelliert. Das Ende der 20-jährigen Bestandsfrist und die Entfernungspflicht danach (§ 17 Abs 4 Sätze 3 bis 5) sind nicht gerechnet; `mobilheimFlaecheOk` rechnet nur den Stand vor Ablauf der 20 Jahre. Nach § 17 Abs 2 bleiben Bewilligungen nach dem früheren Tiroler Campingplatzgesetz unberührt, und rechtmäßig bestehende Plätze gelten im Umfang ihres Bestandes als zur Kenntnis genommen; ob ein alter Bestand die Größen- oder Flächengrenzen einhalten muss, rechnet das Modell nicht. Das gilt auch für die 45 m² und 60 m² bei Mobilheimen, die vor der Novelle LGBl. Nr. 48/2021 rechtmäßig errichtet wurden: § 17 Abs 5 wendet den Schlusssatz des § 6 Abs 1 ausdrücklich auf damals anhängige Verfahren an, über schon bestehende Mobilheime sagt er nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 1 lit a bis c, § 16 Abs 1 TirCampG | `kurzzeit_grenze`, `mobilheim_grenze`, `mobilheim_altbestand`, `halb_grenze`, `groesse_grenze`, `strafe_grenze`, `beispiel_platz`

namespace AustrianLawLean.TirCampG.Bewilligung

/-! ## Kurzzeitstandplatz (§ 6 Abs 1 lit a) -/

/-- § 6 Abs 1 lit a: die Fläche des Kurzzeitstandplatzes (K) überschreitet 10 v. H. der Fläche der übrigen Standplätze (U) nicht, also K ≤ U / 10, als Kreuzmultiplikation 10 · K ≤ U. Quadratmeter. -/
def kurzzeitFlaecheOk (kurzzeit uebrige : Nat) : Bool :=
  decide (10 * kurzzeit ≤ uebrige)

theorem kurzzeit_grenze :
    kurzzeitFlaecheOk 10 100 = true ∧ kurzzeitFlaecheOk 11 100 = false := by
  decide

theorem kurzzeit_monoton (k k' u : Nat) (h : k' ≤ k) (ok : kurzzeitFlaecheOk k u = true) :
    kurzzeitFlaecheOk k' u = true := by
  unfold kurzzeitFlaecheOk at *
  simp at *
  omega

/-! ## Mobilheime auf höchstens 20 v. H. (§ 6 Abs 1 lit c Z 4) -/

/-- § 6 Abs 1 lit c Z 4: die Mobilheime (M) bedecken höchstens 20 v. H. der Gesamtfläche der Standplätze (G), als Kreuzmultiplikation 5 · M ≤ G. Quadratmeter. Lesart: die Fläche der Mobilheime ist die Fläche der Standplätze, die sie belegen. `altbestandUeberGrenze` ist die Tatsache, dass beim Inkrafttreten der Novelle LGBl. Nr. 48/2021 schon auf mehr als 20 v. H. Mobilheime rechtmäßig bestanden: Dann dürfen nach § 17 Abs 4 die bestehenden 20 Jahre lang verbleiben, weitere aber nicht errichtet werden (`neuErrichtet`: seither ist ein weiteres Mobilheim errichtet worden; der bloße Austausch ist nicht geregelt). Ohne Altbestand gilt die Grenze. Stand 2026: die 20 Jahre laufen frühestens 2041 ab; für die Zeit danach ist die Funktion nicht gedacht. -/
def mobilheimFlaecheOk (altbestandUeberGrenze neuErrichtet : Bool) (mobil gesamt : Nat) : Bool :=
  if altbestandUeberGrenze then !neuErrichtet else decide (5 * mobil ≤ gesamt)

theorem mobilheim_grenze :
    mobilheimFlaecheOk false false 20 100 = true ∧ mobilheimFlaecheOk false false 21 100 = false := by
  decide

/-- § 17 Abs 4: Ein Altbestand über der Grenze darf bleiben, ein weiteres Mobilheim darf dort nicht errichtet werden. -/
theorem mobilheim_altbestand :
    mobilheimFlaecheOk true false 30 100 = true ∧ mobilheimFlaecheOk true true 30 100 = false := by
  decide

theorem mobilheim_monoton (m m' g : Nat) (h : m' ≤ m) (ok : mobilheimFlaecheOk false false m g = true) :
    mobilheimFlaecheOk false false m' g = true := by
  unfold mobilheimFlaecheOk at *
  simp at *
  omega

/-! ## Standplätze für wechselnde Gäste (§ 6 Abs 1 lit b) -/

/-- § 6 Abs 1 lit b: mindestens die Hälfte der Standplätze (S) ist für wechselnde Gäste freigehalten (F), als 2 · F ≥ S. Lesart: die Hälfte wird aufgerundet, weil das Gesetz nicht abrundet. -/
def halbFreigehalten (frei standplaetze : Nat) : Bool :=
  decide (standplaetze ≤ 2 * frei)

theorem halb_grenze :
    halbFreigehalten 5 10 = true ∧ halbFreigehalten 4 10 = false ∧
      halbFreigehalten 5 11 = false ∧ halbFreigehalten 6 11 = true := by
  decide

/-! ## Mobilheimgröße (§ 6 Abs 1, Schlusssatz) -/

/-- § 6 Abs 1, Schlusssatz: die von der mobilen Unterkunft (auch einem Mobilheim) allein überdeckte Fläche (`allein`) höchstens 45 m², die mit allen Einrichtungen nach lit. c Z 2 und 3 insgesamt überdeckte Fläche (`insgesamt`) höchstens 60 m². Für Mobilheime aus der Zeit vor der Novelle LGBl. Nr. 48/2021 nicht geprüft (siehe ‚Nicht modelliert‘). -/
def mobilheimGroesseOk (allein insgesamt : Nat) : Bool :=
  decide (allein ≤ 45 ∧ insgesamt ≤ 60)

theorem groesse_grenze :
    mobilheimGroesseOk 45 60 = true ∧ mobilheimGroesseOk 46 60 = false ∧
      mobilheimGroesseOk 45 61 = false := by
  decide

/-- Die zweite Grenze wirkt für sich: Ein Mobilheim, das allein 45 m² hat, darf mit seinen Einrichtungen nicht über 60 m² kommen. -/
theorem groesse_zusammen (allein insgesamt : Nat) (h : mobilheimGroesseOk allein insgesamt = true) :
    insgesamt ≤ 60 := by
  unfold mobilheimGroesseOk at h
  simp at h
  omega

/-! ## Strafrahmen (§ 16 Abs 1) -/

/-- § 16 Abs 1: Höchststrafe in Euro. `ausLitAB` ist wahr, wenn die Tat unter § 16 Abs 1 lit a oder lit b fällt. -/
def hoechststrafeEuro (ausLitAB : Bool) : Nat :=
  if ausLitAB then 600 else 7300

theorem strafe_grenze : hoechststrafeEuro true = 600 ∧ hoechststrafeEuro false = 7300 := by
  decide

/-! ## Beispiel: ein Platz an allen Kanten -/

/-- Beispiel für alle vier Flächengrenzen zugleich: 20 von 200 m² Kurzzeitstandplatz (Kante), 40 von 200 m² Mobilheime (Kante), fünf von zehn Standplätzen für wechselnde Gäste (Kante). -/
theorem beispiel_platz :
    kurzzeitFlaecheOk 20 200 = true ∧ mobilheimFlaecheOk false false 40 200 = true ∧
      halbFreigehalten 5 10 = true ∧ mobilheimGroesseOk 45 60 = true ∧ kurzzeitFlaecheOk 21 200 = false := by
  decide

/-- Der allgemeine Satz (`kurzzeit_monoton`) angewendet auf ein Beispiel: Ist ein Kurzzeitstandplatz von 20 m² bei 200 m² übrigen Standplätzen zulässig, ist es auch einer von 15 m². -/
example : kurzzeitFlaecheOk 15 200 = true :=
  kurzzeit_monoton 20 15 200 (by decide) (by decide)

end AustrianLawLean.TirCampG.Bewilligung

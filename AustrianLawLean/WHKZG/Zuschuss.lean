/-!
# Wohn- und Heizkostenzuschuss 2023: Zweckzuschuss des Bundes an die Länder (§§ 1 bis 4a WHKZG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Wohn- und Heizkostenzuschussgesetz
(WHKZG, Gesetzesnummer 20012185; BGBl. I Nr. 14/2023, zuletzt geändert durch BGBl. I Nr. 127/2024)
§ 1 (`NOR40257941`), § 2 (`NOR40251228`), § 4a (`NOR40252023`), § 4 (`NOR40251231`), § 3 (`NOR40257942`).

Zitate:
* **§ 1 Abs 1 WHKZG:** „Der Bund gewährt den Ländern im Jahr 2023 einen einmaligen Zweckzuschuss in Höhe von
  450 Millionen Euro.“
* **§ 1 Abs 2 WHKZG** (Auszug): „Der Zweckzuschuss ist von den Ländern zusätzlich zu bereits für diesen Zweck
  vorgesehenen Landesmitteln in den Jahren 2023 und 2024 für Beihilfen an natürliche Personen zur Bestreitung
  gestiegener Wohn- und Heizkosten (Wohn- und Heizkostenzuschüsse) zu verwenden.“
* **§ 1 Abs 3 WHKZG:** „Der Zweckzuschuss gemäß Abs. 1 wird den Ländern unter der Voraussetzung gewährt, dass
  a.) Sozial- bzw. Mindestsicherungsbezieher und –bezieherinnen von den daraus finanzierten Wohn- und
  Heizkostenzuschüssen nicht ausgeschlossen sind und b.) diese Zuschüsse vom Land bei der Bemessung von Leistungen
  der Sozialhilfe nicht als Einkommen berücksichtigt werden.“
* **§ 1 Abs 4 WHKZG** (Auszug): „Die Länder können höchstens 5 % ihres jeweiligen Zuschusses für Förderungen von
  Betreibern und Inhabern von Heimen und Wohngemeinschaften […] verwenden […].“
* **§ 2 WHKZG:** „Der Zweckzuschuss wird wie folgt aufgeteilt: Burgenland 3,318% Kärnten 6,294% Niederösterreich
  18,949% Oberösterreich 16,776% Salzburg 6,264% Steiermark 13,958% Tirol 8,504% Vorarlberg 4,473% Wien 21,464%“
* **§ 4a Abs 1 WHKZG:** „Der Bund gewährt den Ländern im Jahr 2023 einen weiteren einmaligen Zweckzuschuss in
  Höhe von 225 Millionen Euro.“ Abs 2 nennt Wohnkostenzuschüsse „ab April 2023“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Einheit: Euro (ganzzahlig) und Tausendstel-Prozent (100 Prozent sind 100 000). Ein Land erhält
`Betrag × Anteil / 100 000` Euro; für 450 und 225 Millionen Euro ist das stets ganzzahlig, ohne Rundung.

Lesarten:
* **„jeweiligen Zuschusses“ (§ 1 Abs 4):** Der Text nennt die Bezugsgröße nicht. Das Modell nimmt in den
  Beispielen den Zuschuss des Landes nach § 1 Abs 1 allein; dafür spricht, dass § 4a Abs 4 § 1 Abs 3, aber
  nicht § 1 Abs 4 für anwendbar erklärt. Die Gegenlesart rechnet den Zuschuss nach § 4a mit
  (`kappung_lesarten`). Die Funktion nimmt den Betrag als Eingabe.
* **Voraussetzungen des § 1 Abs 3:** Die beiden Buchstaben sind Bedingungen der Gewährung. Ob die Länder sie
  erfüllen, ist eine Tatsache der Länder, nicht im Gesetz festgestellt: Eingabe, ohne Voreinstellung.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: Entscheidungstexte mit den Suchworten ‚Heizkostenzuschussgesetz‘ (VfGH, ein
Treffer), ‚Wohnkostenzuschussgesetz‘ (BVwG, keiner) und ‚Heizkostenzuschussgesetz‘ bei den Landesverwaltungsgerichten
(ein Treffer).

* VfGH 25. 6. 2024, G55/2024 (ECLI:AT:VFGH:2024:G55.2024): betrifft § 4 Abs 4 (nicht modelliert), wonach
  Wohnkostenzuschüsse aus diesem Zweckzuschuss sinngemäß als Leistung nach § 7 Abs 5a
  Sozialhilfe-Grundsatzgesetz gelten. Weil das Tiroler Mindestsicherungsgesetz solche Leistungen nicht von der
  Anrechnung ausnahm, wurden Teile davon aufgehoben.
* LVwG Tirol 9. 10. 2024, LVwG-2023/19/1843-14 (ECLI:AT:LVWGTI:2024:LVwG.2023.19.1843.14): Ein aus dem Zweckzuschuss
  finanzierter Wohnkostenzuschuss (wie auch ein Klimabonus) ist im Anschluss an G 55/2024 bei der Mindestsicherung nicht
  anzurechnen (§ 4 Abs 4, nicht modelliert).

## Befunde

* **Die Länderanteile ergeben genau 100 Prozent (`anteile_summe_100`)** und verteilen die 450 Millionen Euro
  ohne Rest (`zuschuss_summe_450`).
* **Wien erhält aus § 1 Abs 1 96 588 000 Euro (`wien_2023`), Burgenland 14 931 000 Euro
  (`burgenland_2023`).**
* **Mit § 4a kommen 225 Millionen Euro hinzu, zusammen 675 Millionen (`zusammen_675`).**
* **Die Kappung von 5 Prozent hängt an der Bezugsgröße (`kappung_lesarten`).**

**Annahmen:** (1) Die Beträge gelten für das Jahr 2023; die Verwendung bis 2024 und die Berichte nach § 3 Abs 2
sind nicht Teil der Rechnung. (2) Die Länder erhalten die Zuschüsse nach § 3 Abs 1
spätestens 14 Tage nach Inkrafttreten; das gilt nach dem Wortlaut nur für den Zuschuss nach § 1 (§ 4a Abs 3 nennt Juni 2023). Das Modell prüft die Überweisung nicht.

## Nicht modelliert

* Die Beihilfen der Länder an natürliche Personen (Höhe, Antrag, Einkommensgrenzen): Landesrecht.
* § 3 Abs 2 und 3 (Berichte, Überprüfung und Rückforderung), § 3a (Datenabfragen).
* § 4: Befreiung von Einkommensteuer und Abgaben außer Umsatzsteuer (Abs 1), keine Berücksichtigung als
  Einkommen bei bundesrechtlichen Ansprüchen (Abs 2), Pfändungsverbot (Abs 3), Einordnung der
  Wohnkostenzuschüsse nach § 7 Abs 5a Sozialhilfe-Grundsatzgesetz (Abs 4).
* §§ 4b (nicht verbrauchte Mittel), 4c (Verweisungen), 5 (Vollziehung), 6 (Inkrafttreten; die Änderungen durch
  BGBl. I Nr. 32/2023, 168/2023 und 127/2024 traten jeweils mit Ablauf des Kundmachungstags in Kraft).
* Frühere Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 4a WHKZG (Zweckzuschuss 2023 und Länderanteile) | `anteile_summe_100`, `kappung_lesarten`

namespace AustrianLawLean.WHKZG.Zuschuss

/-- Die neun Länder in der Reihenfolge des § 2. -/
inductive Land
  | burgenland | kaernten | niederoesterreich | oberoesterreich | salzburg
  | steiermark | tirol | vorarlberg | wien
  deriving DecidableEq, Repr

/-- Alle Länder (§ 2). -/
def alle : List Land :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg,
   .steiermark, .tirol, .vorarlberg, .wien]

/-- Anteil des Landes am Zweckzuschuss in Tausendstel-Prozent (§ 2): 3,318 Prozent sind 3318; 100
Prozent sind 100 000. -/
def anteil : Land → Nat
  | .burgenland => 3318
  | .kaernten => 6294
  | .niederoesterreich => 18949
  | .oberoesterreich => 16776
  | .salzburg => 6264
  | .steiermark => 13958
  | .tirol => 8504
  | .vorarlberg => 4473
  | .wien => 21464

/-- Anteil eines Landes am Zweckzuschuss `betrag` (Euro) in ganzen Euro: `betrag × anteil / 100 000`. -/
def zuschuss (betrag : Nat) (l : Land) : Nat :=
  betrag * anteil l / 100000

/-- § 1 Abs 3: Voraussetzungen der Gewährung an das Land. Beide Tatsachen ohne Voreinstellung. -/
structure LandVoraussetzung where
  /-- § 1 Abs 3 lit a: Mindestsicherungsbezieher sind nicht ausgeschlossen. -/
  mindestsicherungNichtAusgeschlossen : Bool
  /-- § 1 Abs 3 lit b: Die Zuschüsse werden bei der Sozialhilfe nicht als Einkommen berücksichtigt. -/
  nichtAlsEinkommen : Bool

/-- § 1 Abs 3: Der Zweckzuschuss wird nur unter beiden Voraussetzungen gewährt. -/
def zweckzuschussZulaessig (v : LandVoraussetzung) : Bool :=
  v.mindestsicherungNichtAusgeschlossen && v.nichtAlsEinkommen

/-- § 1 Abs 4: Förderungen aus dem Zuschuss höchstens 5 Prozent des Zuschusses (Euro, ganzzahlig:
`ausgaben × 100 ≤ zuschuss × 5`). Lesart zur Bezugsgröße, siehe Kopf. -/
def kappungEingehalten (ausgaben zuschussBetrag : Nat) : Bool :=
  decide (ausgaben * 100 ≤ zuschussBetrag * 5)

/-- Summe über alle Länder. -/
def summe (f : Land → Nat) : Nat :=
  alle.foldl (fun acc l => acc + f l) 0

/-! ## Sätze und Beispiele -/

/-- § 2: Die neun Anteile ergeben genau 100 Prozent. -/
theorem anteile_summe_100 : summe anteil = 100000 := by decide

/-- § 1 Abs 1: Burgenland erhält 14 931 000 Euro von 450 Millionen Euro. -/
theorem burgenland_2023 : zuschuss 450000000 .burgenland = 14931000 := by decide

/-- § 1 Abs 1: Wien erhält 96 588 000 Euro von 450 Millionen Euro. -/
theorem wien_2023 : zuschuss 450000000 .wien = 96588000 := by decide

/-- § 1 Abs 1 und § 2: Die Länder erhalten zusammen genau 450 Millionen Euro, nichts bleibt übrig und nichts
wird gerundet. -/
theorem zuschuss_summe_450 : summe (zuschuss 450000000) = 450000000 := by decide

/-- § 4a Abs 1 und § 2: Die weiteren 225 Millionen Euro werden genauso verteilt; Wien erhält 48 294 000 Euro. -/
theorem zuschuss_4a_wien : zuschuss 225000000 .wien = 48294000 := by decide

/-- Befund: Die beiden Zuschüsse des Jahres 2023 zusammen (450 und 225 Millionen Euro) ergeben 675 Millionen. -/
theorem zusammen_675 :
    summe (fun l => zuschuss 450000000 l + zuschuss 225000000 l) = 675000000 := by decide

/-- § 1 Abs 4, Grenze beidseitig für Wien: 4 829 400 Euro sind 5 Prozent von 96 588 000, 4 829 401 nicht mehr. -/
theorem kappung_grenze_wien :
    kappungEingehalten 4829400 96588000 = true ∧ kappungEingehalten 4829401 96588000 = false := by decide

/-- Ausgewiesen (entfaltet die Definition): § 1 Abs 3 verlangt beide Voraussetzungen. -/
theorem zulaessig_beide_noetig :
    zweckzuschussZulaessig ⟨true, true⟩ = true ∧
    zweckzuschussZulaessig ⟨true, false⟩ = false ∧
    zweckzuschussZulaessig ⟨false, true⟩ = false ∧
    zweckzuschussZulaessig ⟨false, false⟩ = false := by decide

/-- Die Lesarten zur Bezugsgröße der Kappung (§ 1 Abs 4) an Wien: 4 829 401 Euro sind nach dem Zuschuss nach
§ 1 allein zu viel, unter Einrechnung des Zuschusses nach § 4a nicht. -/
theorem kappung_lesarten :
    kappungEingehalten 4829401 (zuschuss 450000000 .wien) = false ∧
    kappungEingehalten 4829401 (zuschuss 450000000 .wien + zuschuss 225000000 .wien) = true := by decide

end AustrianLawLean.WHKZG.Zuschuss

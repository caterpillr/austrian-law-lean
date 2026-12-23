import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz (BgldCampG): Erlöschen der Bewilligung, Abstand und Größe der Mobilheime, Strafrahmen (§ 8 Abs 3, § 23 Abs 2, § 24 Abs 1 und 3, § 29 Abs 1 und 2)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026, CC BY 4.0 (gilt nach dem Text bis 31. Dezember 2026). Camping- und Mobilheimplatzgesetz (Gesetzesnummer `10000156`, LGBl. Nr. 44/1982, zuletzt geändert durch LGBl. Nr. 83/2020). Dokumentnummern: § 8 bis 31. 12. 2026 `LBG40015415`, ab 1. 1. 2027 `LBG40029887`; § 23 `LBG40019962` (seit 17. 7. 2018; in der Fassung 2027 nicht gelesen); § 24 `LBG40019963` (seit 17. 7. 2018); § 29 bis 31. 12. 2026 `LBG40019966`, ab 1. 1. 2027 `LBG40029901`. Die Fassung ab 1. Jänner 2027 (LGBl. Nr. 91/2026) hat die Kernsätze dieser Stellen (Erlöschensfrist, Abstand, Höhe, Dachfläche, Strafhöhen) nach dem Abgleich der Gesamttexte mit demselben Wortlaut; das ist ein Abgleich der Kernsätze, nicht der ganzen Paragraphen (siehe „Nicht modelliert“).

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 8 Abs 3:** „Die Errichtungs- oder die Änderungsbewilligung nach Abs. 1 erlöschen, wenn das Vorhaben nicht innerhalb von 5 Jahren nach Rechtskraft der jeweiligen Bewilligung fertiggestellt ist.“
* **§ 23 Abs 2:** „Sofern im Aufstellplan nicht größere Abstände vorgesehen sind, muss der Abstand des Mobilheimes einschließlich des Zubehörs, gemessen von den äußersten Anlagenteilen entweder zur Grenze der benachbarten Pachtparzelle mindestens einen Meter oder bis zum nächsten Mobilheim mindestens zwei Meter betragen, wobei untergeordnete Bauteile (zB Dachvorsprünge, Dachrinnen, Fensterbänke) bis zu einer Tiefe von höchstens 15 cm nicht zu berücksichtigen sind.“
* **§ 24 Abs 1:** „Gemessen vom verglichenen Niveau des jeweiligen Aufstellplatzes darf die Höhe des Mobilheimes insgesamt vier Meter nicht überschreiten, wobei die Fußbodenoberkante nicht höher als 70 cm über dem verglichenen Niveau liegen darf.“
* **§ 24 Abs 3:** „Die vom Mobilheim samt Zubehör (Türvorbauten, Schutzdächer, Veranden, Gerätehütten und dgl.) überdachte Fläche darf insgesamt höchstens 60 m² betragen, wobei Dachvorsprünge bis zu einer Tiefe von 70 cm je Seitenlänge nicht einzurechnen sind. Dachvorsprünge mit größerer Tiefe sind voll einzurechnen. Gerätehütten dürfen nicht größer als 6 m² sein.“
* **§ 29 Abs 1:** „Eine Verwaltungsübertretung, die von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2.200 Euro, im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu zwei Wochen zu bestrafen ist, begeht,“
* **§ 29 Abs 2:** „… mit einer Geldstrafe bis zu 730 Euro, im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu zwei Wochen zu bestrafen ist, begeht, wer als Benützer eines Mobilheimplatzes den Bestimmungen der §§ 18 Abs. 3, 23 Abs. 2, 24 Abs. 1 bis 6, 25 Abs. 2 oder 26 Abs. 2 oder 4 zuwiderhandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 8 Abs 3, § 23 Abs 2, § 24 und § 29 wurde keine Entscheidung gefunden. Die VwGH-Suchen „Camping“ und „Mobilheimplatz“ mit „erlöschen“ (Textsuche, Runde 2) ergaben keine Treffer; die Suche „Mobilheim“ liefert Burgenland-Entscheidungen von 1994: 92/06/0180 ist gelesen und betrifft die Auftragsadressatin (siehe `BgldCampG.Begriff`), 92/06/0188 ist nicht gelesen.

## Befunde

* **Die Bewilligung erlischt nach fünf Jahren, wenn das Vorhaben nicht fertig ist (`erloeschen_grenze`):** Fertigstellung am Tag fünf Jahre nach Rechtskraft ist noch rechtzeitig, einen Tag später nicht.
* **Der Abstand ist nach dem Wortlaut eine Alternative (`abstand_wortlaut`, `abstand_beide`):** „entweder … oder“ lässt es genügen, dass ein Mobilheim eine der beiden Entfernungen einhält. Bei 50 cm zur Grenze und 300 cm zum nächsten Mobilheim ist das nach dem Wortlaut zulässig, nach der Gegenlesart (‚beide‘) nicht. Das Modell gibt beide Lesarten an, eine wird nicht gewählt; die Frage ist offen.
* **Die Höhe hat zwei Grenzen (`hoehe_grenze`):** Vier Meter über dem verglichenen Niveau und 70 cm für die Fußbodenoberkante. Beide Messungen in Zentimetern.
* **Die überdachte Fläche (`ueberdacht_grenze`):** Höchstens 60 m², Gerätehütten höchstens 6 m². Die Dachvorsprünge bis 70 cm Tiefe sind herausgerechnet, tiefere voll (Eingabe).
* **Die Strafe für Benützer ist niedriger (`strafe_grenze`):** Höchstens 2 200 Euro nach Abs 1, höchstens 730 Euro nach Abs 2 für den Benützer eines Mobilheimplatzes, der die dort genannten Vorschriften verletzt, darunter der Abstand des § 23 Abs 2.

**Annahmen (Lesarten):** (1) Welche Lesart des § 23 Abs 2 gilt, ist offen; die Funktion nimmt die Lesart als Eingabe (`AbstandLesart`) ohne Vorgabe. (2) Die Fünf-Jahres-Frist des § 8 Abs 3 ist `Datum.plusJahre` (Klemmregel); eine Verschiebung nach § 903 ABGB ist nicht gerechnet (Lesart offen). (3) Die Höhe wird ab dem verglichenen Niveau gemessen, das die Eingabe ist. (4) Die Zuordnung der Verstöße zu § 29 Abs 1 (Inhaber, Verantwortlicher) und Abs 2 (Benützer) ist nicht vollständig gerechnet; die Strafhöhen sind Konstanten.

## Beispiel

`beispiel_mobilheim_bgld`: Ein Mobilheim, 280 cm hoch, mit 60 cm Fußbodenoberkante, 60 m² überdachter Fläche und einer Gerätehütte von 6 m² erfüllt die Höhen- und Flächengrenzen an der Kante. Ein Abstand von 100 cm zur Grenze (Wortlaut) ist zulässig, nach der Gegenlesart ebenso, wenn der nächste Mobilheim mindestens 200 cm entfernt ist.

## Geltungsbeginn

Das Modell rechnet die Fassung bis 31. Dezember 2026 und die Kernsätze der Fassung ab 1. Januar 2027. Die Übergangsregel des § 31 Abs 2 (bereits aufgestellte Mobilheime, Brandschutz) ist nicht gerechnet; für Sachverhalte davor sagt das Modell nichts.

## Nicht modelliert

Die Bewilligungspflicht (§ 5), das Ansuchen (§ 6), die mündliche Verhandlung (§ 7), die Erteilung und die Auflagen (§ 8 Abs 1 und 2), die nachträglichen Vorschreibungen (§ 10), die Zuverlässigkeit des Inhabers (§ 11), die Aufstellrichtlinien (§ 24 Abs 7), das Energiekennzeichen von höchstens 180 kWh/m² (§ 24 Abs 4), die übrigen Vorschriften des Gesetzes (nicht gelesen) und die Neuerungen der Fassung ab 1. Jänner 2027 (Wohnmobilstellplätze, Mikrocampingplätze, Anzeigepflichten nach §§ 3 und 4 neu) sind nicht gerechnet. Die Übergangsregeln zu §§ 23 und 24 (§ 31 Abs 2 und Abs 3, Fassung LGBl. 38/2018) sind nicht gerechnet: Nach § 31 Abs 2 gilt § 23 Abs 2 nicht für bereits aufgestellte Mobilheime, wenn technische Maßnahmen zur Früherkennung eines Brandes und ein Gutachten hinreichenden Brandschutz zeigen, bis zum Wechsel der Innehabung oder dem Austausch. Dort liefern `abstandOk`, `hoeheOk` und `ueberdachtOk` ein `false`, das kein Verstoß sein muss. Die Übergangsregeln der Fassung 2027 (§ 31 Abs 4, § 32 Abs 5) sind nicht gelesen. Die Strafzuordnung des § 29 Abs 1 im Einzelnen ist nicht gelesen; die Ziffern 1a bis 1c der Fassung ab 2027 (Mikrocampingplatz, Wohnmobilstellplatz) sind nicht gerechnet, die Höchstbeträge sind dort gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 3, § 23 Abs 2, § 24 Abs 1 und 3, § 29 Abs 1 und 2 BgldCampG | `erloeschen_grenze`, `abstand_wortlaut`, `abstand_beide`, `hoehe_grenze`, `ueberdacht_grenze`, `strafe_grenze`, `beispiel_mobilheim_bgld`

namespace AustrianLawLean.BgldCampG.Bewilligung

/-! ## Erlöschen der Bewilligung (§ 8 Abs 3) -/

/-- § 8 Abs 3: die Bewilligung erlischt, wenn das Vorhaben nicht innerhalb von fünf Jahren nach Rechtskraft fertiggestellt ist. Frist: der gleiche Tag fünf Jahre später (`Datum.plusJahre`, Klemmregel für den Monatsletzten). Eine Verschiebung nach § 903 ABGB ist nicht gerechnet (Lesart offen). -/
def erloeschtNicht (rechtskraft fertigstellung : AustrianLawLean.Grundlagen.Datum) : Bool :=
  AustrianLawLean.Grundlagen.Datum.le fertigstellung
    (AustrianLawLean.Grundlagen.Datum.plusJahre rechtskraft 5)

theorem erloeschen_grenze :
    erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ = false := by
  decide

/-! ## Abstand zwischen Mobilheimen (§ 23 Abs 2) -/

/-- Die zwei Lesarten des § 23 Abs 2: `wortlaut` („entweder … oder“: eine der beiden Entfernungen genügt), `beide` (beide Entfernungen gelten zugleich). Die Lesart ist eine Eingabe; das Modell wählt nicht. -/
inductive AbstandLesart where
  | wortlaut
  | beide
  deriving DecidableEq

/-- § 23 Abs 2: Abstand des Mobilheims zur Grenze der Pachtparzelle (`grenzeCm`, mindestens 100 cm) und zum nächsten Mobilheim (`mobilCm`, mindestens 200 cm), nach der gewählten Lesart. Vorbedingung, nicht geprüft: der Aufstellplan sieht keine größeren Abstände vor; die Gerätehütten-Regel an der Straßenfluchtlinie ist nicht gerechnet. -/
def abstandOk (lesart : AbstandLesart) (grenzeCm mobilCm : Nat) : Bool :=
  match lesart with
  | .wortlaut => decide (100 ≤ grenzeCm) || decide (200 ≤ mobilCm)
  | .beide => decide (100 ≤ grenzeCm) && decide (200 ≤ mobilCm)

/-- Wortlaut: an der Grenze genau 100 cm reicht, 99 cm nicht; zum Nachbarn genau 200 cm reicht, 199 cm nicht. -/
theorem abstand_wortlaut :
    abstandOk .wortlaut 100 0 = true ∧ abstandOk .wortlaut 99 0 = false ∧
      abstandOk .wortlaut 0 200 = true ∧ abstandOk .wortlaut 0 199 = false := by
  decide

/-- Gegenlesart: beide Entfernungen müssen gelten. -/
theorem abstand_beide :
    abstandOk .beide 100 200 = true ∧ abstandOk .beide 100 199 = false ∧
      abstandOk .beide 99 200 = false := by
  decide

/-- Die beiden Lesarten gehen an einem Fall auseinander: 50 cm zur Grenze, 300 cm zum nächsten Mobilheim. Der Wortlaut lässt es zu, die Gegenlesart nicht. -/
theorem lesarten_verschieden :
    abstandOk .wortlaut 50 300 = true ∧ abstandOk .beide 50 300 = false := by
  decide

/-! ## Höhe und Fußboden (§ 24 Abs 1) -/

/-- § 24 Abs 1: Höhe insgesamt höchstens 400 cm über dem verglichenen Niveau, Fußbodenoberkante höchstens 70 cm darüber. Eingaben in Zentimetern. -/
def hoeheOk (hoeheCm fussbodenCm : Nat) : Bool :=
  decide (hoeheCm ≤ 400) && decide (fussbodenCm ≤ 70)

theorem hoehe_grenze :
    hoeheOk 400 70 = true ∧ hoeheOk 401 70 = false ∧ hoeheOk 400 71 = false := by
  decide

/-! ## Überdachte Fläche (§ 24 Abs 3) -/

/-- § 24 Abs 3: die überdachte Fläche (Mobilheim, Zubehör) höchstens 60 m² (Eingabe: die einzurechnende Fläche, ohne Dachvorsprünge bis 70 cm); eine Gerätehütte höchstens 6 m². -/
def ueberdachtOk (flaecheM2 geraetehuetteM2 : Nat) : Bool :=
  decide (flaecheM2 ≤ 60) && decide (geraetehuetteM2 ≤ 6)

theorem ueberdacht_grenze :
    ueberdachtOk 60 6 = true ∧ ueberdachtOk 61 6 = false ∧ ueberdachtOk 60 7 = false := by
  decide

/-! ## Strafrahmen (§ 29 Abs 1 und 2) -/

/-- § 29 Abs 1: Höchststrafe in Euro für die Fälle des Abs 1. -/
def strafeAbs1 : Nat := 2200

/-- § 29 Abs 2: Höchststrafe in Euro für den Benützer eines Mobilheimplatzes bei Verstößen gegen die dort genannten Vorschriften. -/
def strafeAbs2Benuetzer : Nat := 730

theorem strafe_grenze : strafeAbs1 = 2200 ∧ strafeAbs2Benuetzer = 730 ∧ strafeAbs2Benuetzer < strafeAbs1 := by
  decide

/-! ## Beispiel -/

/-- Ein Mobilheim von 280 cm Höhe mit 60 cm Fußbodenoberkante, 60 m² überdachter Fläche und einer Gerätehütte von 6 m² erfüllt die Höhen- und Flächengrenzen (die Fläche und die Gerätehütte an der Kante). Zu einem Nachbarn in 100 cm an der Grenze und 200 cm zum nächsten Mobilheim ist der Abstand nach beiden Lesarten zulässig. -/
theorem beispiel_mobilheim_bgld :
    hoeheOk 280 60 = true ∧ ueberdachtOk 60 6 = true ∧
      abstandOk .wortlaut 100 200 = true ∧ abstandOk .beide 100 200 = true := by
  decide

end AustrianLawLean.BgldCampG.Bewilligung

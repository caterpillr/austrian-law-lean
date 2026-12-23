import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz (BgldCampG): Erlöschen der Bewilligung, Abstand und Größe der Mobilheime auf Mobilheimplätzen, Strafrahmen (§ 8 Abs 3, § 20 Abs 1, § 23 Abs 2, § 24 Abs 1 und 3, § 29 Abs 1 und 2)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026, CC BY 4.0 (gilt nach dem Text bis 31. Dezember 2026). Camping- und Mobilheimplatzgesetz (Gesetzesnummer `10000156`, LGBl. Nr. 44/1982, zuletzt geändert durch LGBl. Nr. 83/2020). Dokumentnummern: § 8 bis 31. 12. 2026 `LBG40015415`, ab 1. 1. 2027 `LBG40029887`; § 23 `LBG40019962` (seit 17. 7. 2018; Abs 2 lautet in der Fassung 2027 gleich); § 24 `LBG40019963` (seit 17. 7. 2018); § 29 bis 31. 12. 2026 `LBG40019966`, ab 1. 1. 2027 `LBG40029901`. Die Fassung ab 1. Jänner 2027 (LGBl. Nr. 91/2026) hat die Kernsätze dieser Stellen (Erlöschensfrist, Abstand, Höhe, Dachfläche, Strafhöhen) nach dem Abgleich der Gesamttexte mit demselben Wortlaut; das ist ein Abgleich der Kernsätze, nicht der ganzen Paragraphen (siehe ‚Nicht modelliert‘).

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 8 Abs 3:** „Die Errichtungs- oder die Änderungsbewilligung nach Abs. 1 erlöschen, wenn das Vorhaben nicht innerhalb von 5 Jahren nach Rechtskraft der jeweiligen Bewilligung fertiggestellt ist.“
* **§ 20 Abs 1:** „Unter einem Mobilheimplatz ist eine Fläche zu verstehen, die dem Aufstellen von mehr als fünf Mobilheimen vorbehalten ist.“
* **§ 23 Abs 2:** „Sofern im Aufstellplan nicht größere Abstände vorgesehen sind, muss der Abstand des Mobilheimes einschließlich des Zubehörs, gemessen von den äußersten Anlagenteilen entweder zur Grenze der benachbarten Pachtparzelle mindestens einen Meter oder bis zum nächsten Mobilheim mindestens zwei Meter betragen, wobei untergeordnete Bauteile (zB Dachvorsprünge, Dachrinnen, Fensterbänke) bis zu einer Tiefe von höchstens 15 cm nicht zu berücksichtigen sind.“
* **§ 24 Abs 1:** „Gemessen vom verglichenen Niveau des jeweiligen Aufstellplatzes darf die Höhe des Mobilheimes insgesamt vier Meter nicht überschreiten, wobei die Fußbodenoberkante nicht höher als 70 cm über dem verglichenen Niveau liegen darf.“
* **§ 24 Abs 3:** „Die vom Mobilheim samt Zubehör (Türvorbauten, Schutzdächer, Veranden, Gerätehütten und dgl.) überdachte Fläche darf insgesamt höchstens 60 m² betragen, wobei Dachvorsprünge bis zu einer Tiefe von 70 cm je Seitenlänge nicht einzurechnen sind. Dachvorsprünge mit größerer Tiefe sind voll einzurechnen. Gerätehütten dürfen nicht größer als 6 m² sein.“
* **§ 29 Abs 1:** „Eine Verwaltungsübertretung, die von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2.200 Euro, im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu zwei Wochen zu bestrafen ist, begeht,“
* **§ 29 Abs 2:** „… mit einer Geldstrafe bis zu 730 Euro, im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu zwei Wochen zu bestrafen ist, begeht, wer als Benützer eines Mobilheimplatzes den Bestimmungen der §§ 18 Abs. 3, 23 Abs. 2, 24 Abs. 1 bis 6, 25 Abs. 2 oder 26 Abs. 2 oder 4 zuwiderhandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 8 Abs 3, § 23 Abs 2, § 24 und § 29 wurde keine Entscheidung gefunden. Die VwGH-Suchen „Camping“ und „Mobilheimplatz“ mit „erlöschen“ (Textsuche, Runde 2) ergaben keine Treffer; die Suche „Mobilheim“ liefert Burgenland-Entscheidungen von 1994: 92/06/0180 ist gelesen und betrifft die Auftragsadressatin (siehe `BgldCampG.Begriff`), 92/06/0188 ist nicht gelesen.

## Befunde

* **§§ 23 und 24 gelten auf Mobilheimplätzen (`mobilheimplatz_grenze`):** Ein Mobilheimplatz ist erst eine Fläche für mehr als fünf Mobilheime (§ 20 Abs 1). `abstandOk`, `hoeheOk` und `ueberdachtOk` prüfen die Zahl nicht; bis 31. Dezember 2026 sind sie nur auf Mobilheimplätzen anzuwenden. Ab 1. Jänner 2027 gelten die §§ 23 bis 26 nach § 1 Abs 2 auch für Mobilheime, die der Inhaber auf einem Campingplatz für ständig wechselnde Gäste aufstellt.
* **Alte Mobilheime sind ausgenommen oder offen (`altes_mobilheim_offen`):** Nach § 31 Abs 2 und Abs 3 gelten § 23 Abs 2 bzw. §§ 23 Abs 2 und 24 für bestimmte schon aufgestellte Mobilheime nicht, abhängig vom Brandschutz. Verletzt ein solches Mobilheim eine Grenze, gibt das Modell `none`.
* **Die Bewilligung erlischt nach fünf Jahren, wenn das Vorhaben nicht fertig ist (`erloeschen_grenze`):** Fertigstellung am Tag fünf Jahre nach Rechtskraft ist noch rechtzeitig, nach dem (allenfalls auf den nächsten Werktag verschobenen) Ende nicht.
* **Der Abstand ist eine Alternative (`abstand_grenze`):** „entweder … oder“ lässt es genügen, eine der beiden Entfernungen einzuhalten: 50 cm zur Grenze und 300 cm zum nächsten Mobilheim sind zulässig.
* **Die Höhe hat zwei Grenzen (`hoehe_grenze`):** Vier Meter über dem verglichenen Niveau und 70 cm für die Fußbodenoberkante. Beide Messungen in Zentimetern.
* **Die überdachte Fläche (`ueberdacht_grenze`):** Höchstens 60 m², Gerätehütten höchstens 6 m². Die Dachvorsprünge bis 70 cm Tiefe sind herausgerechnet, tiefere voll (Eingabe).
* **Die Strafe für Benützer ist niedriger (`strafe_grenze`):** Höchstens 2 200 Euro nach Abs 1, höchstens 730 Euro nach Abs 2 für den Benützer eines Mobilheimplatzes, der die dort genannten Vorschriften verletzt, darunter der Abstand des § 23 Abs 2.

**Annahmen (Lesarten):** (1) § 23 Abs 2 wird nach dem Wortlaut als Alternative gerechnet. (2) Die Fünf-Jahres-Frist des § 8 Abs 3 ist `Datum.plusJahre` (Klemmregel); ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen (`offen` zwischen beiden Enden). (3) Die Höhe wird ab dem verglichenen Niveau gemessen, das die Eingabe ist. (4) Die Zuordnung der Verstöße zu § 29 Abs 1 (Inhaber, Verantwortlicher) und Abs 2 (Benützer) ist nicht vollständig gerechnet; die Strafhöhen sind Konstanten.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Beispiel

`beispiel_mobilheim_bgld`: Ein Mobilheim, 280 cm hoch, mit 60 cm Fußbodenoberkante, 60 m² überdachter Fläche und einer Gerätehütte von 6 m² erfüllt die Höhen- und Flächengrenzen an der Kante. Ein Abstand von 100 cm zur Grenze reicht.

## Geltungsbeginn

Das Modell rechnet die Fassung bis 31. Dezember 2026 und die Kernsätze der Fassung ab 1. Januar 2027. § 23 Abs 2 und § 24 in der Fassung LGBl. Nr. 38/2018 gelten seit dem auf die Kundmachung folgenden Tag (§ 32 Abs 2). Für ältere Mobilheime (§ 31 Abs 2 und 3) rechnet das Modell nur, dass eine Grenzverletzung offen ist.

## Nicht modelliert

Die Bewilligungspflicht (§ 5), das Ansuchen (§ 6), die mündliche Verhandlung (§ 7), die Erteilung und die Auflagen (§ 8 Abs 1 und 2), die nachträglichen Vorschreibungen (§ 10), die Zuverlässigkeit des Inhabers (§ 11), die Aufstellrichtlinien (§ 24 Abs 7), das Energiekennzeichen von höchstens 180 kWh/m² (§ 24 Abs 4), die übrigen Vorschriften des Gesetzes und die Neuerungen der Fassung ab 1. Jänner 2027 (Wohnmobilstellplätze, Mikrocampingplätze, Anzeigepflichten nach §§ 3 und 4 neu) sind nicht gerechnet. Die Voraussetzungen der Übergangsregeln des § 31 Abs 2 und Abs 3 (Brandschutz durch Früherkennung und Gutachten, Wechsel der Innehabung, Austausch, Änderungen nach § 24 Abs 7) werden nicht geprüft; die Eingabe `altesMobilheim` macht eine Grenzverletzung offen. Ebenso nicht: § 24 Abs 2 (Unterkellerung, Geschoße, Terrassen, Fundamente), die Ausnahme des § 27 Abs 7 (in der Prüfbescheinigung gemeldete und fristgerecht behobene Mängel sind keine Übertretung) und die sinngemäße Anwendung des 1. Abschnitts nach § 28 Abs 1. Die Übergangsregel des § 31 Abs 4 in der Fassung 2027 ist nicht gerechnet: Bestehende Mikrocamping- und Wohnmobilstellplätze sind anzuzeigen; Objekte nach § 1 Abs 2 und § 20 Abs 4, die beim Inkrafttreten rechtmäßig bestehen, gelten als bewilligt. Welche Tat unter welche Ziffer des § 29 Abs 1 fällt, ist nicht gerechnet; ebenso nicht die in der Fassung ab 2027 neuen Tatbestände (Abs 1 Z 1a bis 1c, 2a und 6a, Abs 2 Z 2 und 3), die Höchstbeträge sind dort gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 3, § 20 Abs 1, § 23 Abs 2, § 24 Abs 1 und 3, § 29 Abs 1 und 2 BgldCampG | `erloeschen_grenze`, `mobilheimplatz_grenze`, `altes_mobilheim_offen`, `abstand_grenze`, `hoehe_grenze`, `ueberdacht_grenze`, `strafe_grenze`, `beispiel_mobilheim_bgld`

namespace AustrianLawLean.BgldCampG.Bewilligung

/-! ## Erlöschen der Bewilligung (§ 8 Abs 3) -/

/-- § 8 Abs 3: die Bewilligung erlischt, wenn das Vorhaben nicht innerhalb von fünf Jahren nach Rechtskraft fertiggestellt ist. `.ja`: die Bewilligung erlischt nicht. Ende: der gleiche Tag fünf Jahre später (`Datum.plusJahre`, Klemmregel); ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen. -/
def erloeschtNicht (rechtskraft fertigstellung : AustrianLawLean.Grundlagen.Datum) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung
    (AustrianLawLean.Grundlagen.Datum.plusJahre rechtskraft 5) fertigstellung

theorem erloeschen_grenze :
    erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-! ## Abstand zwischen Mobilheimen (§ 23 Abs 2) -/

/-- § 23 Abs 2 Satz 1 (Mobilheimplatz): „entweder“ zur Grenze der Pachtparzelle mindestens ein Meter (`grenzeCm`) „oder“ bis zum nächsten Mobilheim mindestens zwei Meter (`mobilCm`); eine der beiden Entfernungen genügt. Gemessen wird ohne untergeordnete Bauteile bis 15 cm Tiefe (Eingabe). `altesMobilheim` ist die Tatsache, dass das Mobilheim unter die Übergangsregeln des § 31 Abs 2 oder Abs 3 fallen kann (bereits aufgestellt bzw. vor LGBl. Nr. 38/2018 nach den früheren Vorschriften aufgestellt); unterschreitet es dann den Abstand, hängt das Ergebnis an Brandschutz und Innehabung und bleibt `none`. Vorbedingung, nicht geprüft: der Aufstellplan sieht keine größeren Abstände vor; die Gerätehütten-Regel und das Verbot, über die Pachtparzelle zu ragen (§ 23 Abs 2 Sätze 2 und 3), sind nicht gerechnet. -/
def abstandOk (altesMobilheim : Bool) (grenzeCm mobilCm : Nat) : Option Bool :=
  if 100 ≤ grenzeCm ∨ 200 ≤ mobilCm then some true else if altesMobilheim then none else some false

/-- An der Grenze genau 100 cm reicht, 99 cm nicht; zum Nachbarn genau 200 cm reicht, 199 cm nicht; eine der beiden genügt. -/
theorem abstand_grenze :
    abstandOk false 100 0 = some true ∧ abstandOk false 99 0 = some false ∧
      abstandOk false 0 200 = some true ∧ abstandOk false 0 199 = some false ∧
      abstandOk false 50 300 = some true := by
  decide

/-! ## Höhe und Fußboden (§ 24 Abs 1) -/

/-- § 24 Abs 1 (Mobilheimplatz): Höhe insgesamt höchstens 400 cm über dem verglichenen Niveau, Fußbodenoberkante höchstens 70 cm darüber. Eingaben in Zentimetern. `altesMobilheim`: vor LGBl. Nr. 38/2018 nach den früheren Vorschriften aufgestellt (§ 31 Abs 3 letzter Satz); dann bleibt eine Überschreitung `none`, weil Brandschutzgründe entscheiden. -/
def hoeheOk (altesMobilheim : Bool) (hoeheCm fussbodenCm : Nat) : Option Bool :=
  if hoeheCm ≤ 400 ∧ fussbodenCm ≤ 70 then some true else if altesMobilheim then none else some false

theorem hoehe_grenze :
    hoeheOk false 400 70 = some true ∧ hoeheOk false 401 70 = some false ∧ hoeheOk false 400 71 = some false := by
  decide

/-! ## Überdachte Fläche (§ 24 Abs 3) -/

/-- § 24 Abs 3 (Mobilheimplatz): die überdachte Fläche (Mobilheim, Zubehör) höchstens 60 m² (Eingabe: die einzurechnende Fläche, ohne Dachvorsprünge bis 70 cm); eine Gerätehütte höchstens 6 m². `altesMobilheim` wie bei `hoeheOk`. -/
def ueberdachtOk (altesMobilheim : Bool) (flaecheM2 geraetehuetteM2 : Nat) : Option Bool :=
  if flaecheM2 ≤ 60 ∧ geraetehuetteM2 ≤ 6 then some true else if altesMobilheim then none else some false

theorem ueberdacht_grenze :
    ueberdachtOk false 60 6 = some true ∧ ueberdachtOk false 61 6 = some false ∧
      ueberdachtOk false 60 7 = some false := by
  decide

/-- Ein altes Mobilheim, das die Grenzen verletzt, wird nicht als unzulässig ausgegeben. -/
theorem altes_mobilheim_offen :
    abstandOk true 50 100 = none ∧ hoeheOk true 450 70 = none ∧ ueberdachtOk true 70 6 = none := by
  decide

/-! ## Mobilheimplatz (§ 20 Abs 1) -/

/-- § 20 Abs 1: „Unter einem Mobilheimplatz ist eine Fläche zu verstehen, die dem Aufstellen von mehr als fünf Mobilheimen vorbehalten ist.“ §§ 23 und 24 gelten auf Mobilheimplätzen (ab 2027 nach § 1 Abs 2 auch für Mobilheime des Inhabers auf Campingplätzen). Ein nicht nur vorübergehend aufgestellter Wohnwagen zählt als Mobilheim (§ 20 Abs 3). -/
def mobilheimplatz (vorbehalteneMobilheime : Nat) : Bool :=
  decide (5 < vorbehalteneMobilheime)

theorem mobilheimplatz_grenze : mobilheimplatz 5 = false ∧ mobilheimplatz 6 = true := by
  decide

/-! ## Strafrahmen (§ 29 Abs 1 und 2) -/

/-- § 29 Abs 1: Höchststrafe in Euro für die Fälle des Abs 1. -/
def strafeAbs1 : Nat := 2200

/-- § 29 Abs 2: Höchststrafe in Euro für den Benützer eines Mobilheimplatzes bei Verstößen gegen die dort genannten Vorschriften. -/
def strafeAbs2Benuetzer : Nat := 730

theorem strafe_grenze : strafeAbs1 = 2200 ∧ strafeAbs2Benuetzer = 730 ∧ strafeAbs2Benuetzer < strafeAbs1 := by
  decide

/-! ## Beispiel -/

/-- Ein Mobilheim von 280 cm Höhe mit 60 cm Fußbodenoberkante, 60 m² überdachter Fläche und einer Gerätehütte von 6 m² erfüllt die Höhen- und Flächengrenzen (Fläche und Gerätehütte an der Kante); 100 cm zur Grenze der Pachtparzelle genügen. -/
theorem beispiel_mobilheim_bgld :
    mobilheimplatz 6 = true ∧ hoeheOk false 280 60 = some true ∧ ueberdachtOk false 60 6 = some true ∧
      abstandOk false 100 0 = some true := by
  decide

end AustrianLawLean.BgldCampG.Bewilligung

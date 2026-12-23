import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz (BgldCampG): Erlöschen der Bewilligung, Abstand und Größe der Mobilheime auf Mobilheimplätzen, Strafrahmen (§ 8 Abs 3, § 20 Abs 1, § 23 Abs 2, § 24 Abs 1 und 3, § 29 Abs 1 und 2)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026, CC BY 4.0 (gilt nach dem Text bis 31. Dezember 2026). Camping- und Mobilheimplatzgesetz (Gesetzesnummer `10000156`, LGBl. Nr. 44/1982, zuletzt geändert durch LGBl. Nr. 83/2020). Dokumentnummern: § 8 bis 31. 12. 2026 `LBG40015415`, ab 1. 1. 2027 `LBG40029887`; § 23 `LBG40019962` (seit 17. 7. 2018; Abs 2 lautet in der Fassung 2027 gleich); § 24 `LBG40019963` (seit 17. 7. 2018); § 29 bis 31. 12. 2026 `LBG40019966`, ab 1. 1. 2027 `LBG40029901`. Die Fassung ab 1. Jänner 2027 (LGBl. Nr. 91/2026) hat die Kernsätze dieser Stellen (Erlöschensfrist, Abstand, Höhe, Dachfläche, Strafhöhen) nach dem Abgleich der Gesamttexte mit demselben Wortlaut; das ist ein Abgleich der Kernsätze, nicht der ganzen Paragraphen (siehe ‚Nicht modelliert‘).

Frühere Fassungen, die für die Stichtage gelesen sind: § 8 `LBG40003958` (2004), § 29 `LBG40009481` (2002).

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 8 Abs 3:** „Die Errichtungs- oder die Änderungsbewilligung nach Abs. 1 erlöschen, wenn das Vorhaben nicht innerhalb von 5 Jahren nach Rechtskraft der jeweiligen Bewilligung fertiggestellt ist.“
* **§ 20 Abs 1:** „Unter einem Mobilheimplatz ist eine Fläche zu verstehen, die dem Aufstellen von mehr als fünf Mobilheimen vorbehalten ist.“
* **§ 23 Abs 2:** „Sofern im Aufstellplan nicht größere Abstände vorgesehen sind, muss der Abstand des Mobilheimes einschließlich des Zubehörs, gemessen von den äußersten Anlagenteilen entweder zur Grenze der benachbarten Pachtparzelle mindestens einen Meter oder bis zum nächsten Mobilheim mindestens zwei Meter betragen, wobei untergeordnete Bauteile (zB Dachvorsprünge, Dachrinnen, Fensterbänke) bis zu einer Tiefe von höchstens 15 cm nicht zu berücksichtigen sind.“
* **§ 24 Abs 1:** „Gemessen vom verglichenen Niveau des jeweiligen Aufstellplatzes darf die Höhe des Mobilheimes insgesamt vier Meter nicht überschreiten, wobei die Fußbodenoberkante nicht höher als 70 cm über dem verglichenen Niveau liegen darf.“
* **§ 24 Abs 3:** „Die vom Mobilheim samt Zubehör (Türvorbauten, Schutzdächer, Veranden, Gerätehütten und dgl.) überdachte Fläche darf insgesamt höchstens 60 m² betragen, wobei Dachvorsprünge bis zu einer Tiefe von 70 cm je Seitenlänge nicht einzurechnen sind. Dachvorsprünge mit größerer Tiefe sind voll einzurechnen. Gerätehütten dürfen nicht größer als 6 m² sein.“
* **§ 29 Abs 1:** „Eine Verwaltungsübertretung, die von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2.200 Euro, im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu zwei Wochen zu bestrafen ist, begeht,“
* **§ 29 Abs 2:** „… mit einer Geldstrafe bis zu 730 Euro, im Falle der Uneinbringlichkeit mit einer Freiheitsstrafe bis zu zwei Wochen zu bestrafen ist, begeht, wer als Benützer eines Mobilheimplatzes den Bestimmungen der §§ 18 Abs. 3, 23 Abs. 2, 24 Abs. 1 bis 6, 25 Abs. 2 oder 26 Abs. 2 oder 4 zuwiderhandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

* **Erlöschen (`erloeschtNicht`):** die Rechtskraft der Bewilligung. § 8 Abs 3 lautet seit 29. Jänner 2004 (LGBl. Nr. 14/2004) gleich; bei Rechtskraft davor `offen` (1983 galt für das Ansuchen um die Betriebsbewilligung eine Zweijahresfrist).
* **Abstand, Höhe, Dachfläche (`abstandOk`, `hoeheOk`, `ueberdachtOk`):** der Tag, an dem das Mobilheim aufgestellt wurde. §§ 23 Abs 2 und 24 gelten in dieser Fassung seit 17. Juli 2018 (§ 32 Abs 2); für früher aufgestellte gibt das Modell `none`: § 31 Abs 2 und 3 nimmt sie je nach Brandschutz aus, und davor galten andere Maße (2 m zum nächsten Mobilheim; Höhen 3 bis 4 m).
* **Strafen:** der Tag der Tat (§ 1 Abs 2 VStG). 2 200 und 730 Euro seit 1. Jänner 2002; davor Schilling (`none`).

## Rechtsprechung

Zu § 8 Abs 3, § 23 Abs 2, § 24 und § 29 wurde keine Entscheidung gefunden (LVwG, Suchworte ‚Campingplatzgesetz‘, ‚Campingplatz‘, ‚Mobilheim‘, ‚Mobilheimplatz‘, abgefragt am 23. Dezember 2026: keine Entscheidung eines LVwG Burgenland zum Gesetz). Die VwGH-Suchen „Camping“ und „Mobilheimplatz“ mit „erlöschen“ (Textsuche, Runde 2) ergaben keine Treffer; die Suche „Mobilheim“ liefert Burgenland-Entscheidungen von 1994: 92/06/0180 ist gelesen und betrifft die Auftragsadressatin (siehe `BgldCampG.Begriff`), 92/06/0188 ist nicht gelesen.

## Befunde

* **§§ 23 und 24 gelten auf Mobilheimplätzen (`mobilheimplatz_grenze`):** Ein Mobilheimplatz ist erst eine Fläche für mehr als fünf Mobilheime (§ 20 Abs 1). `abstandOk`, `hoeheOk` und `ueberdachtOk` prüfen die Zahl nicht; bis 31. Dezember 2026 sind sie nur auf Mobilheimplätzen anzuwenden. Ab 1. Jänner 2027 gelten die §§ 23 bis 26 nach § 1 Abs 2 auch für Mobilheime, die der Inhaber auf einem Campingplatz für ständig wechselnde Gäste aufstellt.
* **Alte Mobilheime bleiben ohne Antwort (`altes_mobilheim_offen`):** Für vor dem 17. Juli 2018 aufgestellte gelten §§ 23 Abs 2 und 24 nach § 31 Abs 2 und 3 nur unter Voraussetzungen zum Brandschutz; das Modell gibt `none`.
* **Die Bewilligung erlischt nach fünf Jahren, wenn das Vorhaben nicht fertig ist (`erloeschen_grenze`):** Fertigstellung am Tag fünf Jahre nach Rechtskraft ist noch rechtzeitig. Fällt das Ende auf einen freien Tag, ist ohne Verschiebungsrahmen offen, ob der nächste Werktag noch zählt (`erloeschen_feiertag`).
* **Der Abstand ist eine Alternative (`abstand_grenze`):** „entweder … oder“ lässt es genügen, eine der beiden Entfernungen einzuhalten: 50 cm zur Grenze und 300 cm zum nächsten Mobilheim sind zulässig.
* **Die Höhe hat zwei Grenzen (`hoehe_grenze`):** Vier Meter über dem verglichenen Niveau und 70 cm für die Fußbodenoberkante. Beide Messungen in Zentimetern.
* **Die überdachte Fläche (`ueberdacht_grenze`):** Höchstens 60 m², Gerätehütten höchstens 6 m². Die Dachvorsprünge bis 70 cm Tiefe sind herausgerechnet, tiefere voll (Eingabe).
* **Die Strafe für Benützer ist niedriger (`bgld_strafe_grenze`):** Höchstens 2 200 Euro nach Abs 1, höchstens 730 Euro nach Abs 2 für den Benützer eines Mobilheimplatzes, der die dort genannten Vorschriften verletzt, darunter der Abstand des § 23 Abs 2.

**Annahmen (Lesarten):** (1) § 23 Abs 2 wird nach dem Wortlaut als Alternative gerechnet. (2) Die Fünf-Jahres-Frist des § 8 Abs 3 ist `Datum.plusJahre` (Klemmregel); der Rahmen für ein Ende an einem freien Tag ist Parameter, ohne ihn offen (`offen` zwischen beiden Enden). (3) Die Höhe wird ab dem verglichenen Niveau gemessen, das die Eingabe ist. (4) Die Zuordnung der Verstöße zu § 29 Abs 1 (Inhaber, Verantwortlicher) und Abs 2 (Benützer) ist nicht vollständig gerechnet; die Strafhöhen sind Konstanten.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Beispiel

`beispiel_mobilheim_bgld`: Ein Mobilheim, 280 cm hoch, mit 60 cm Fußbodenoberkante, 60 m² überdachter Fläche und einer Gerätehütte von 6 m² erfüllt die Höhen- und Flächengrenzen an der Kante. Ein Abstand von 100 cm zur Grenze reicht.

## Geltungsbeginn

Das Modell rechnet die Fassung bis 31. Dezember 2026; die Fassung ab 1. Jänner 2027 (LGBl. Nr. 91/2026) lautet in den Kernsätzen gleich. Die Stichtage stehen oben.

## Nicht modelliert

Die Bewilligungspflicht (§ 5), das Ansuchen (§ 6), die mündliche Verhandlung (§ 7), die Erteilung und die Auflagen (§ 8 Abs 1 und 2), die nachträglichen Vorschreibungen (§ 10), die Zuverlässigkeit des Inhabers (§ 11), die Aufstellrichtlinien (§ 24 Abs 7), das Energiekennzeichen von höchstens 180 kWh/m² (§ 24 Abs 4), die übrigen Vorschriften des Gesetzes und die Neuerungen der Fassung ab 1. Jänner 2027 (Wohnmobilstellplätze, Mikrocampingplätze, Anzeigepflichten nach §§ 3 und 4 neu) sind nicht gerechnet. Die Voraussetzungen der Übergangsregeln des § 31 Abs 2 und Abs 3 (Brandschutz durch Früherkennung und Gutachten, Wechsel der Innehabung, Austausch, Änderungen nach § 24 Abs 7) werden nicht geprüft; für sie gibt es keine Antwort. Ebenso nicht: § 24 Abs 2 (Unterkellerung, Geschoße, Terrassen, Fundamente), die Ausnahme des § 27 Abs 7 (in der Prüfbescheinigung gemeldete und fristgerecht behobene Mängel sind keine Übertretung) und die sinngemäße Anwendung des 1. Abschnitts nach § 28 Abs 1. Die Übergangsregel des § 31 Abs 4 in der Fassung 2027 ist nicht gerechnet: Bestehende Mikrocamping- und Wohnmobilstellplätze sind anzuzeigen; Objekte nach § 1 Abs 2 und § 20 Abs 4, die beim Inkrafttreten rechtmäßig bestehen, gelten als bewilligt. Welche Tat unter welche Ziffer des § 29 Abs 1 fällt, ist nicht gerechnet; ebenso nicht die in der Fassung ab 2027 neuen Tatbestände (Abs 1 Z 1a bis 1c, 2a und 6a, Abs 2 Z 2 und 3), die Höchstbeträge sind dort gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 3, § 20 Abs 1, § 23 Abs 2, § 24 Abs 1 und 3, § 29 Abs 1 und 2 BgldCampG | `erloeschen_grenze`, `erloeschen_feiertag`, `mobilheimplatz_grenze`, `altes_mobilheim_offen`, `abstand_grenze`, `hoehe_grenze`, `ueberdacht_grenze`, `bgld_strafe_grenze`, `beispiel_mobilheim_bgld`

namespace AustrianLawLean.BgldCampG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)

/-! ## Erlöschen der Bewilligung (§ 8 Abs 3) -/

/-- § 8 Abs 3: die Bewilligung erlischt, wenn das Vorhaben nicht innerhalb von fünf Jahren nach Rechtskraft fertiggestellt ist. `.ja`: die Bewilligung erlischt nicht. Ende: der gleiche Tag fünf Jahre später (`Datum.plusJahre`, Klemmregel). `rahmen`: die Regel für ein Ende an einem freien Tag; `none` = ungeklärt, dann `offen` bis zum spätesten Ende nach § 33 Abs 2 AVG oder Art 5 EuFrÜb. Rechtskraft vor 29. Jänner 2004: `offen`. -/
def erloeschtNicht (rechtskraft fertigstellung : Datum) (rahmen : Option Regel) (k : Fristkalender) : Wertung :=
  if Datum.lt rechtskraft ⟨2004, 1, 29⟩ then .offen
  else if Datum.le fertigstellung (Datum.plusJahre rechtskraft 5) then .ja
  else match rahmen with
    | none => (Ende.aus (Datum.plusJahre rechtskraft 5).toTag
        (Nat.max (Regel.ende .avg33 k (Datum.plusJahre rechtskraft 5).toTag).spaet
          (Regel.ende .art5 k (Datum.plusJahre rechtskraft 5).toTag).spaet)).rechtzeitig fertigstellung.toTag
    | some r => (r.ende k (Datum.plusJahre rechtskraft 5).toTag).rechtzeitig fertigstellung.toTag

theorem erloeschen_grenze :
    erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ none argKalender = .ja ∧
      erloeschtNicht ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ none argKalender = .nein ∧
      erloeschtNicht ⟨2004, 1, 28⟩ ⟨2005, 1, 1⟩ none argKalender = .offen ∧
      erloeschtNicht ⟨2004, 1, 29⟩ ⟨2005, 1, 1⟩ none argKalender = .ja := by
  decide +kernel

/-- Rechtskraft 26. Oktober 2021: das Ende fällt auf den Nationalfeiertag 2026. Am 27. Oktober ist es ohne Rahmen offen, mit § 33 Abs 2 AVG rechtzeitig, ohne Verschiebung zu spät. -/
theorem erloeschen_feiertag :
    erloeschtNicht ⟨2021, 10, 26⟩ ⟨2026, 10, 27⟩ none argKalender = .offen ∧
      erloeschtNicht ⟨2021, 10, 26⟩ ⟨2026, 10, 27⟩ (some .avg33) argKalender = .ja ∧
      erloeschtNicht ⟨2021, 10, 26⟩ ⟨2026, 10, 27⟩ (some .keine) argKalender = .nein ∧
      erloeschtNicht ⟨2021, 10, 26⟩ ⟨2026, 10, 28⟩ none argKalender = .nein ∧
      erloeschtNicht ⟨2021, 12, 24⟩ ⟨2026, 12, 25⟩ none argKalender = .offen := by
  decide +kernel

/-! ## Abstand zwischen Mobilheimen (§ 23 Abs 2) -/

/-- §§ 23 Abs 2 und 24 in der Fassung LGBl. Nr. 38/2018 gelten seit 17. Juli 2018. -/
def seit2018 : Datum := ⟨2018, 7, 17⟩

/-- § 23 Abs 2 Satz 1 (Mobilheimplatz): „entweder“ zur Grenze der Pachtparzelle mindestens ein Meter (`grenzeCm`) „oder“ bis zum nächsten Mobilheim mindestens zwei Meter (`mobilCm`); eine der beiden Entfernungen genügt. Gemessen wird ohne untergeordnete Bauteile bis 15 cm Tiefe (Eingabe). `aufgestellt`: Tag der Aufstellung; vor 17. Juli 2018 `none` (§ 31). Vorbedingung, nicht geprüft: der Aufstellplan sieht keine größeren Abstände vor; die Gerätehütten-Regel und das Verbot, über die Pachtparzelle zu ragen (§ 23 Abs 2 Sätze 2 und 3), sind nicht gerechnet. -/
def abstandOk (aufgestellt : Datum) (grenzeCm mobilCm : Nat) : Option Bool :=
  if Datum.lt aufgestellt seit2018 then none else some (decide (100 ≤ grenzeCm ∨ 200 ≤ mobilCm))

/-- An der Grenze genau 100 cm reicht, 99 cm nicht; zum Nachbarn genau 200 cm reicht, 199 cm nicht; eine der beiden genügt. -/
theorem abstand_grenze :
    abstandOk seit2018 100 0 = some true ∧ abstandOk seit2018 99 0 = some false ∧
      abstandOk seit2018 0 200 = some true ∧ abstandOk seit2018 0 199 = some false ∧
      abstandOk seit2018 50 300 = some true := by
  decide

/-! ## Höhe und Fußboden (§ 24 Abs 1) -/

/-- § 24 Abs 1 (Mobilheimplatz): Höhe insgesamt höchstens 400 cm über dem verglichenen Niveau, Fußbodenoberkante höchstens 70 cm darüber. Eingaben in Zentimetern. Aufstellung vor 17. Juli 2018: `none`. -/
def hoeheOk (aufgestellt : Datum) (hoeheCm fussbodenCm : Nat) : Option Bool :=
  if Datum.lt aufgestellt seit2018 then none else some (decide (hoeheCm ≤ 400 ∧ fussbodenCm ≤ 70))

theorem hoehe_grenze :
    hoeheOk seit2018 400 70 = some true ∧ hoeheOk seit2018 401 70 = some false ∧
      hoeheOk seit2018 400 71 = some false := by
  decide

/-! ## Überdachte Fläche (§ 24 Abs 3) -/

/-- § 24 Abs 3 (Mobilheimplatz): die überdachte Fläche (Mobilheim, Zubehör) höchstens 60 m² (Eingabe: die einzurechnende Fläche, ohne Dachvorsprünge bis 70 cm); eine Gerätehütte höchstens 6 m². Aufstellung vor 17. Juli 2018: `none`. -/
def ueberdachtOk (aufgestellt : Datum) (flaecheM2 geraetehuetteM2 : Nat) : Option Bool :=
  if Datum.lt aufgestellt seit2018 then none else some (decide (flaecheM2 ≤ 60 ∧ geraetehuetteM2 ≤ 6))

theorem ueberdacht_grenze :
    ueberdachtOk seit2018 60 6 = some true ∧ ueberdachtOk seit2018 61 6 = some false ∧
      ueberdachtOk seit2018 60 7 = some false := by
  decide

/-- Vor dem 17. Juli 2018 aufgestellte Mobilheime bekommen keine Antwort, weder ja noch nein. -/
theorem altes_mobilheim_offen :
    abstandOk ⟨2018, 7, 16⟩ 50 100 = none ∧ hoeheOk ⟨2018, 7, 16⟩ 350 60 = none ∧
      ueberdachtOk ⟨2018, 7, 16⟩ 70 6 = none ∧
      abstandOk ⟨2018, 7, 17⟩ 100 0 = some true := by
  decide

/-! ## Mobilheimplatz (§ 20 Abs 1) -/

/-- § 20 Abs 1: „Unter einem Mobilheimplatz ist eine Fläche zu verstehen, die dem Aufstellen von mehr als fünf Mobilheimen vorbehalten ist.“ §§ 23 und 24 gelten auf Mobilheimplätzen (ab 2027 nach § 1 Abs 2 auch für Mobilheime des Inhabers auf Campingplätzen). Ein nicht nur vorübergehend aufgestellter Wohnwagen zählt als Mobilheim (§ 20 Abs 3). -/
def mobilheimplatz (vorbehalteneMobilheime : Nat) : Bool :=
  decide (5 < vorbehalteneMobilheime)

theorem mobilheimplatz_grenze : mobilheimplatz 5 = false ∧ mobilheimplatz 6 = true := by
  decide

/-! ## Strafrahmen (§ 29 Abs 1 und 2) -/

/-- § 29 Abs 1: Höchststrafe in Euro für die Fälle des Abs 1; Tat vor 1. Jänner 2002: `none`. -/
def strafeAbs1 (tatzeit : Datum) : Option Nat :=
  if Datum.lt tatzeit ⟨2002, 1, 1⟩ then none else some 2200

/-- § 29 Abs 2: Höchststrafe in Euro für den Benützer eines Mobilheimplatzes bei Verstößen gegen die dort genannten Vorschriften; Tat vor 1. Jänner 2002: `none`. -/
def strafeAbs2Benuetzer (tatzeit : Datum) : Option Nat :=
  if Datum.lt tatzeit ⟨2002, 1, 1⟩ then none else some 730

theorem bgld_strafe_grenze :
    strafeAbs1 ⟨2026, 12, 23⟩ = some 2200 ∧ strafeAbs2Benuetzer ⟨2026, 12, 23⟩ = some 730 ∧
      strafeAbs1 ⟨2002, 1, 1⟩ = some 2200 ∧ strafeAbs1 ⟨2001, 12, 31⟩ = none ∧
      strafeAbs2Benuetzer ⟨2001, 12, 31⟩ = none ∧ strafeAbs2Benuetzer ⟨2002, 1, 1⟩ = some 730 := by
  decide

/-! ## Beispiel -/

/-- Ein 2020 aufgestelltes Mobilheim von 280 cm Höhe mit 60 cm Fußbodenoberkante, 60 m² überdachter Fläche und einer Gerätehütte von 6 m² erfüllt die Höhen- und Flächengrenzen (Fläche und Gerätehütte an der Kante); 100 cm zur Grenze der Pachtparzelle genügen. -/
theorem beispiel_mobilheim_bgld :
    mobilheimplatz 6 = true ∧ hoeheOk ⟨2020, 5, 1⟩ 280 60 = some true ∧
      ueberdachtOk ⟨2020, 5, 1⟩ 60 6 = some true ∧ abstandOk ⟨2020, 5, 1⟩ 100 0 = some true := by
  decide

end AustrianLawLean.BgldCampG.Bewilligung

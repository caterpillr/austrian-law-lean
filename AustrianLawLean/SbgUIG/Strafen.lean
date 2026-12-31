import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger UUIG: Verwaltungsstrafen zu IPPC-Anlagen (§ 15) und Umweltschäden (§ 45)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Umweltschutz- und Umweltinformationsgesetz (Gesetzesnummer 20000403), geltende Fassung am
31. Dezember 2026. § 15 (`LSB40024894`) gilt in der Fassung LGBl. Nr. 33/2021; die Fassung seit 1. Juni 2014 (`LSB40016181`) hat dieselben
Strafrahmen und Tatbestände (in Z 7 fehlt der Verweis ‚gemäß § 12 Abs 9‘, und es heißt ‚Störfälle‘ statt ‚Vorfälle‘). § 45: `LSB40011640`, seit 1. Juli 2010.

## Zitate (wörtlich, RIS)

* **§ 15 Abs 2:** „mit einer Geldstrafe bis zu 20.000 Euro, im Wiederholungsfall mit einer Geldstrafe bis zu 35.000 Euro“
* **§ 15 Abs 4:** „mit einer Geldstrafe bis zu 10.000 Euro und für den Fall ihrer Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei
  Wochen, im Wiederholungsfall mit einer Geldstrafe bis zu 15.000 Euro“
* **§ 45 Abs 1 Z 1:** „entgegen seiner Verpflichtung gemäß § 37 Abs. 1 Z 2 oder § 38 Abs. 1 Z 2“
* **§ 45 Abs 1 Z 2:** „entgegen § 37 Abs. 1 Z 2 nicht unverzüglich alle erforderlichen Vermeidungsmaßnahmen ergreift“
* **§ 45 Abs 4:** „Eine Verwaltungsübertretung gemäß Abs. 1 ist nicht zu bestrafen, wenn sie den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden strafbaren Handlung erfüllt.“

## Mutmaßliche Verweisfehler (§ 15 Abs 1 Z 4, § 45 Abs 1 Z 1 und 2)

In § 37 Abs 1 ist die Z 1 die Pflicht zu Vermeidungsmaßnahmen, die Z 2 die Information der Behörde; in § 38 Abs 1 ist die Z 1 die
Information und die Z 2 die Eindämmung.

* Z 1 nennt für die Information beim eingetretenen Schaden „§ 38 Abs. 1 Z 2“; die Informationspflicht steht in Z 1.
* Z 2 nennt für die Vermeidungsmaßnahmen „§ 37 Abs. 1 Z 2“; diese Pflicht steht in Z 1.

* § 15 Abs 1 Z 4 bestraft die Anpassung „gemäß § 10 Abs 2“; dort steht seit 2021 die Überprüfung durch die Behörde, die
  Anpassungspflicht des Inhabers steht in Abs 2b (bis 2021 in Abs 2). Ab 7. April 2021 antwortet `strafe15` dafür `offen`.

Was bestraft werden soll, ist beschrieben, die zitierte Bestimmung passt nicht dazu. Ob das für eine Bestrafung reicht (Bestimmtheit,
§ 1 VStG), ist nicht entschieden. Das Modell antwortet in diesen Fällen `offen` (`strafe15`, `strafe45`); was die Beschreibung allein ergäbe,
steht in `rahmen45Beschreibung`.

## Geltungsbeginn

§ 15: 1. Juni 2014 (§ 52 Abs 8); § 45: 1. Juli 2010 (§ 52 Abs 3). Für frühere Tattage: `vorFassung`.

## Rechtsprechung

VwGH, VfGH und OGH über den Kurztitel ‚UUIG Slbg‘ ohne Treffer, LVwG über die Norm ‚UUIG‘ zwei Entscheidungen, beide nicht zu § 15 oder § 45
(abgefragt am 30. Dezember 2026). Am 31. Dezember 2026 zusätzlich: VwGH und LVwG über die Norm ‚UUIG Slbg 2005‘ ohne Treffer; VwGH über die
Wörter des Gesetzestitels nur Ro 2018/10/0010 (Forstrecht, entscheidet keine Bestimmung dieses Gesetzes); LVwG Salzburg über dieselben
Wörter (ab 2014) acht Erkenntnisse, die nur die Umweltinformation (§§ 24 bis 31) oder das Umweltinformationsgesetz des Bundes betreffen.

## Befunde

* Wer die Mitteilung nach § 10 Abs 1 nicht vorlegt oder den Antrag nicht stellt, fällt unter den höheren Rahmen (§ 15 Abs 1 Z 4); wer nur
  die Anzeige versäumt, unter den niedrigeren (§ 15 Abs 3 Z 2).

## Nicht modelliert

Versuch (§§ 15 Abs 5, 45 Abs 3: derselbe Rahmen, § 8 VStG), Strafbemessung (§ 19 VStG), außerordentliche Milderung und Absehen (§§ 20,
45 Abs 1 VStG), Verjährung (§ 31 VStG).
-/
-- Modultabelle: §§ 15 und 45 Salzburger UUIG: Strafrahmen | `SbgUIG.Strafen.strafe45_verweisfehler`

namespace AustrianLawLean.SbgUIG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ergebnis der Strafrahmenfrage. -/
inductive Strafe where
  /-- Höchstgeldstrafe in Euro und Höchstdauer der Ersatzfreiheitsstrafe in Wochen, wenn der Tatbestand erfüllt ist. -/
  | rahmen (euro wochen : Nat)
  /-- Die Tat ist gerichtlich strafbar: keine Verwaltungsstrafe. -/
  | keineGerichtsvorbehalt
  /-- Tat vor Geltung der Bestimmung. -/
  | vorFassung
  | offen
  deriving DecidableEq, Repr

/-- Tatbestände des § 15 Abs 1 (IPPC, höherer Rahmen) und Abs 3 (niedrigerer Rahmen). -/
inductive Tat15 where
  /-- Abs 1 Z 1: ohne Genehmigung errichten, betreiben, wesentlich ändern; Auflagen nicht einhalten. -/
  | ohneGenehmigung
  /-- Abs 1 Z 2: Maßnahmen abweichend von Genehmigungen. -/
  | abweichung
  /-- Abs 1 Z 3: Anordnungen in Bescheiden nicht befolgen. -/
  | anordnung
  /-- Abs 1 Z 4: Mitteilung, Antrag oder Vorlage nach § 10 nicht oder nicht fristgerecht. -/
  | mitteilungAntrag
  /-- Abs 1 Z 4: Anpassung nicht oder nicht fristgerecht vornehmen (zitiert § 10 Abs 2). -/
  | anpassung
  /-- Abs 1 Z 5: keine Maßnahmen bei Auflassung oder Schließung. -/
  | auflassungsmassnahmen
  /-- Abs 1 Z 6: Überprüfung nicht dulden, unrichtige oder unvollständige Angaben. -/
  | ueberpruefung
  /-- Abs 1 Z 7: Berichtspflicht, EG-PRTR-VO, Meldung von Vorfällen und Unfällen. -/
  | bericht
  /-- Abs 3 Z 1: Änderung nicht oder nicht rechtzeitig anzeigen. -/
  | aenderungsanzeige
  /-- Abs 3 Z 2: Anzeigepflicht nach § 10 Abs 1 oder 5. -/
  | anzeigeAnpassung
  /-- Abs 3 Z 3: Informationen nach § 10 Abs 6. -/
  | informationen
  /-- Abs 3 Z 4: Beginn der Auflassung nicht vorausgehend anzeigen, Unterlagen nicht anschließen. -/
  | auflassungsanzeige
  /-- Abs 3 Z 5: Emissionsergebnisse nach § 12 Abs 3. -/
  | emissionsergebnisse
  deriving DecidableEq, Repr

/-- Gehört der Tatbestand zu Abs 1 (Strafrahmen nach Abs 2)? -/
def Tat15.schwer : Tat15 → Bool
  | .ohneGenehmigung | .abweichung | .anordnung | .mitteilungAntrag | .anpassung | .auflassungsmassnahmen | .ueberpruefung | .bericht => true
  | _ => false

/-- § 15 Abs 2 und 4: der Rahmen nach Schwere und Wiederholungsfall. -/
def rahmen15 (schwer : Bool) (wiederholung : Bool) : Strafe :=
  match schwer, wiederholung with
  | true, false => .rahmen 20000 6
  | true, true => .rahmen 35000 6
  | false, false => .rahmen 10000 2
  | false, true => .rahmen 15000 3

/-- Erster Tag der modellierten Fassung des § 15. -/
def inkrafttreten15 : Datum := ⟨2014, 6, 1⟩

/-- Erster Tag der modellierten Fassung des § 45. -/
def inkrafttreten45 : Datum := ⟨2010, 7, 1⟩

/-- Seit der Novelle LGBl. Nr. 33/2021 steht die Anpassungspflicht in § 10 Abs 2b; § 15 Abs 1 Z 4 nennt weiter Abs 2. -/
def verweisfehler15 (tattag : Datum) : Tat15 → Bool
  | .anpassung => !Datum.lt tattag ⟨2021, 4, 7⟩
  | _ => false

/-- § 15: Strafrahmen am Tattag, beim Verweisfehler der Anpassung `offen`. `gerichtlich`: erfüllt die Tat den Tatbestand einer gerichtlich strafbaren Handlung?
    `wiederholung`: liegt ein Wiederholungsfall vor? Ob eine frühere Strafe noch zählt (Tilgung, § 55 VStG), gehört in diese Wertung.
    @key 20000403/p15/abs1
    @key 20000403/p15/abs2
    @key 20000403/p15/abs3
    @key 20000403/p15/abs4 -/
def strafe15 (tattag : Datum) (t : Tat15) (gerichtlich wiederholung : Wertung) : Strafe :=
  if Datum.lt tattag inkrafttreten15 then .vorFassung
  else match gerichtlich, wiederholung with
    | .ja, _ => .keineGerichtsvorbehalt
    | .nein, .ja => if verweisfehler15 tattag t then .offen else rahmen15 t.schwer true
    | .nein, .nein => if verweisfehler15 tattag t then .offen else rahmen15 t.schwer false
    | _, _ => .offen

/-- Tatbestände des § 45 Abs 1 (Umweltschäden). -/
inductive Tat45 where
  /-- Z 1: die Behörde bei bloßer Gefahr nicht informieren (§ 37 Abs 1 Z 2). -/
  | informationGefahr
  /-- Z 1: die Behörde beim eingetretenen Schaden nicht informieren (zitiert § 38 Abs 1 Z 2). -/
  | informationSchaden
  /-- Z 2: Vermeidungsmaßnahmen nicht unverzüglich ergreifen (zitiert § 37 Abs 1 Z 2). -/
  | vermeidung
  /-- Z 3: Mitwirkung nach § 37 Abs 2 oder § 38 Abs 2. -/
  | mitwirkung
  /-- Z 4: Vorkehrungen nach § 38 Abs 1 Z 2. -/
  | vorkehrungen
  /-- Z 5: Sanierungsmaßnahmen ermitteln, anzeigen, durchführen. -/
  | sanierung
  /-- Z 6: Duldung nach § 39. -/
  | duldung
  deriving DecidableEq, Repr

/-- § 45 Abs 2 nach der Beschreibung des Tatbestands, ohne Rücksicht auf den zitierten Paragraphen. -/
def rahmen45Beschreibung : Tat45 → Strafe
  | .informationGefahr | .informationSchaden => .rahmen 5000 1
  | .mitwirkung | .duldung => .rahmen 15000 3
  | .vermeidung | .vorkehrungen | .sanierung => .rahmen 25000 5

/-- Passt der in § 45 Abs 1 zitierte Paragraph nicht zur beschriebenen Pflicht? -/
def verweisfehler : Tat45 → Bool
  | .informationSchaden | .vermeidung => true
  | _ => false

/-- § 45: Strafrahmen am Tattag, bei den zwei Verweisfehlern `offen`.
    @key 20000403/p45/abs1
    @key 20000403/p45/abs2
    @key 20000403/p45/abs4  Vorausgesetzt ist, dass der Abschnitt auf den Schaden anzuwenden ist (§ 52 Abs 4: Altschäden fallen nicht darunter; `abschnitt4`). -/
def strafe45 (tattag : Datum) (t : Tat45) (gerichtlich : Wertung) : Strafe :=
  if Datum.lt tattag inkrafttreten45 then .vorFassung
  else match gerichtlich with
    | .ja => .keineGerichtsvorbehalt
    | .offen => .offen
    | .nein => if verweisfehler t then .offen else rahmen45Beschreibung t

/-! ## Sätze -/

/-- Die Gerichtszuständigkeit schließt jede Verwaltungsstrafe nach § 15 aus. -/
theorem strafe15_gericht (tattag : Datum) (t : Tat15) (w : Wertung) (h : Datum.lt tattag inkrafttreten15 = false) :
    strafe15 tattag t .ja w = .keineGerichtsvorbehalt := by
  simp [strafe15, h]

/-- Im Wiederholungsfall ist der Höchstbetrag nie kleiner. -/
theorem sbg_uuig_wiederholung_hoeher (s : Bool) :
    ∃ a b c d, rahmen15 s false = .rahmen a b ∧ rahmen15 s true = .rahmen c d ∧ a < c := by
  cases s
  · exact ⟨10000, 2, 15000, 3, rfl, rfl, by decide⟩
  · exact ⟨20000, 6, 35000, 6, rfl, rfl, by decide⟩

/-- Die zwei Verweisfehler ändern die Antwort: die Beschreibung ergäbe einen Rahmen, das Modell antwortet `offen`. -/
theorem strafe45_verweisfehler :
    strafe45 ⟨2026, 1, 1⟩ .informationSchaden .nein = .offen ∧ rahmen45Beschreibung .informationSchaden = .rahmen 5000 1 ∧
      strafe45 ⟨2026, 1, 1⟩ .vermeidung .nein = .offen ∧ rahmen45Beschreibung .vermeidung = .rahmen 25000 5 := by
  decide +kernel

/-! ## Beispiele -/

example : strafe15 ⟨2026, 1, 1⟩ .ohneGenehmigung .nein .nein = .rahmen 20000 6 := by decide +kernel
example : strafe15 ⟨2026, 1, 1⟩ .mitteilungAntrag .nein .ja = .rahmen 35000 6 := by decide +kernel
example : strafe15 ⟨2026, 1, 1⟩ .anpassung .nein .nein = .offen ∧ strafe15 ⟨2020, 1, 1⟩ .anpassung .nein .nein = .rahmen 20000 6 := by
  decide +kernel
example : strafe15 ⟨2026, 1, 1⟩ .anzeigeAnpassung .nein .nein = .rahmen 10000 2 := by decide +kernel
example : strafe15 ⟨2026, 1, 1⟩ .emissionsergebnisse .nein .ja = .rahmen 15000 3 := by decide +kernel
example : strafe15 ⟨2026, 1, 1⟩ .bericht .offen .nein = .offen ∧ strafe15 ⟨2026, 1, 1⟩ .bericht .nein .offen = .offen := by
  decide +kernel
example : strafe15 ⟨2014, 5, 31⟩ .ohneGenehmigung .nein .nein = .vorFassung ∧
    strafe15 ⟨2014, 6, 1⟩ .ohneGenehmigung .nein .nein = .rahmen 20000 6 := by decide +kernel
example : strafe45 ⟨2026, 1, 1⟩ .informationGefahr .nein = .rahmen 5000 1 := by decide +kernel
example : strafe45 ⟨2026, 1, 1⟩ .duldung .nein = .rahmen 15000 3 ∧ strafe45 ⟨2026, 1, 1⟩ .sanierung .nein = .rahmen 25000 5 := by
  decide +kernel
example : strafe45 ⟨2026, 1, 1⟩ .sanierung .ja = .keineGerichtsvorbehalt := by decide +kernel
example : strafe45 ⟨2010, 6, 30⟩ .sanierung .nein = .vorFassung ∧ strafe45 ⟨2010, 7, 1⟩ .sanierung .nein = .rahmen 25000 5 := by
  decide +kernel

/-! ## Nicht modellierte Stellen

@nicht-modelliert 20000403/p15/abs5: Auch der Versuch ist strafbar; einen eigenen Rahmen nennt der Text nicht.
@nicht-modelliert 20000403/p45/abs3: Auch der Versuch ist strafbar; einen eigenen Rahmen nennt der Text nicht.
-/

end AustrianLawLean.SbgUIG.Strafen

import AustrianLawLean.BgldRPG.Widmungsverfahren

/-!
# Bgld. RPG 2019: Bebauungsplan (§§ 48 bis 49) und Nichtigerklärung von Bescheiden (§§ 45 Abs 6, 51 Abs 2)

Fassung: § 48 (`LBG40029838`, seit 22. Dezember 2026; davor `LBG40029746` seit 29. Oktober 2026 und `LBG40027586` seit 7. Jänner
2025), § 48a (`LBG40027596`, seit 7. Jänner 2025), § 49 (`LBG40027587`, seit 7. Jänner 2025). Gesetzesnummer 20001224,
abgefragt am 31. Dezember 2026. CC BY 4.0. Die §§ 45 und 51 sind nach dem Gesamttext desselben Tages zitiert (§ 45 `LBG40029744`, § 51 `LBG40021160`). Vor dem 29. Oktober 2026 gab es keine Frist für Sachverständige (Abs 2a) und keine
neue Auflage nach Änderungen (Abs 5 erlaubte Änderungen auf Grund von Stellungnahmen ohne wesentliche Beeinträchtigungen).

Zitate (wörtlich, Auszüge):
* **§ 48 Abs 1 (LBG40029838):** „gleichzeitig die Aufforderung ergehen zu lassen, geplante Grundteilungen und Bauvorhaben binnen
  Monatsfrist bekannt zu geben, damit diese nach Möglichkeit bei der Planerstellung berücksichtigt werden können.“
* **§ 48 Abs 2:** „Der Entwurf des Bebauungsplanes (Teilbebauungsplanes) ist vor Beschlussfassung durch vier Wochen im
  Gemeindeamt (Magistrat) zur allgemeinen Einsicht aufzulegen.“
* **§ 48 Abs 2a:** „Die im Rahmen des Verfahrens befassten Sachverständigen haben ihre Stellungnahmen oder Gutachten binnen vier
  Wochen abzugeben.“
* **§ 48 Abs 5:** „Die neuerliche Auflage kann bei Tippfehlern und geringfügigen, punktuellen Planänderungen entfallen.“
* **§ 49 Abs 5 (LBG40027587):** „Eine ersatzlose Aufhebung ist im Hinblick auf die Bestimmung des § 46 in Verbindung mit § 50
  Abs. 1 nicht zulässig.“
* **§ 45 Abs 6:** „Eine Nichtigerklärung ist nur innerhalb von zwei Jahren nach Rechtskraft der Baubewilligung möglich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 45 nennt die Norm-Suche beim LVwG Burgenland vier Entscheidungen (E 029/15/2025.017/005 vom 20. Jänner 2026,
E 029/15/2026.001/002 und E 010/15/2026.001/002 vom 14. Jänner 2026, B06/10/2023.001/002 vom 12. April 2023). Sie geben § 45
Abs 6 im Gesetzeswortlaut wieder, entscheiden aber nichts zur Frist. VwGH und VfGH ohne Treffer. Zu §§ 48 bis 49 und 51 wurde
keine Norm-Suche gemacht.

## Geltungsbeginn

§§ 48 bis 49 in der hier gelesenen Fassung seit 7. Jänner 2025 (frühere Fassungen nicht gelesen); die Regeln des Abs 2a und des neuen Abs 5 seit 29. Oktober 2026. Für Verfahren über
Bebauungspläne, die vor dem Inkrafttreten der Novelle LGBl. Nr. 34/2023 anhängig wurden, gilt für § 47 die alte Fassung (§ 56
Abs 15); § 47 ist nicht modelliert.

## Befunde

* **Ein Bebauungsplan kann nicht einfach aufgehoben werden:** Ohne Ersatz (Richtlinien oder neuer Plan) ist die Aufhebung
  unzulässig (`ersatzlos_nie`).
* **Zwei Jahre für die Nichtigerklärung:** Eine plan-widrige Baubewilligung kann nur innerhalb dieser Frist für nichtig erklärt werden;
  ein Antragsrecht ist damit nicht gesagt.

**Frühjahr 2020:** Berührt die Zweijahresfrist die Zeit vom 22. März bis 30. April 2020, ist bis zum verlängerten Ende offen, ob
die Hemmung des COVID-19-VwBG sie erfasst (`GrundverkehrFrist.behoerdenfrist`).

**Annahmen:** Die Monatsfrist des Abs 1 läuft ab dem Tag der Kundmachung (Lesart). Enden Fristen an einem freien Tag, ist der
nächste Werktag offen.

## Nicht modelliert

* § 46 und § 47 (Inhalt des Bebauungsplans), § 47a, § 50 (Bebauungsrichtlinien; Auflage ist dort nicht erforderlich),
  § 51 Abs 1 (Wirkung), § 48 Abs 4 (Beschluss: siehe `Entwicklungskonzept.beschlussFruehestensAb`), Abs 6, § 48a Abs 6 und 8,
  § 49 Abs 3 und 4. § 50 Abs 4 und 5 wenden § 48a Abs 1 bis 3 und 6 bis 8 (auch die Zwölf-Wochen-Fiktion) und § 49 Abs 5 auf
  Bebauungsrichtlinien an.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48 Abs 1, 2, 2a und 5, 48a Abs 2 und 3, 49 Abs 1, 2 und 5, 45 Abs 6, 51 Abs 2 Bgld. RPG 2019 (Bebauungsplan, Nichtigerklärung) | `ersatzlos_nie`, `ohne_neue_tatsachen_keine_aenderung`

namespace AustrianLawLean.BgldRPG.Bebauungsplan

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist
open AustrianLawLean.BgldRPG.Entwicklungskonzept
open AustrianLawLean.BgldRPG.Widmungsverfahren

/-- Seit diesem Tag gelten § 48 Abs 2a und der neue Abs 5 (§ 59 Abs 18). -/
def ab2026 : Datum := ⟨2026, 10, 29⟩

/-- Vorgeschriebene Auflage in Wochen (§ 48 Abs 2). -/
def auflageWochen : Nat := 4

example : auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 3, 29⟩ = some true
    ∧ auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 3, 28⟩ = some false := by decide +kernel

/-- § 48 Abs 2a: Frist der Sachverständigen in Wochen; vor dem 29. Oktober 2026 sagt das Gesetz nichts. -/
def gutachtenFrist (tag : Datum) : Option GutachtenFrist :=
  if Datum.lt tag ab2025 then none
  else if Datum.lt tag ab2026 then none else some (.wochen 4)

example : gutachtenFrist ⟨2026, 10, 29⟩ = some (.wochen 4) ∧ gutachtenFrist ⟨2026, 10, 28⟩ = none := by decide +kernel

/-- § 48 Abs 1: Sind geplante Grundteilungen und Bauvorhaben am `tag` innerhalb der Monatsfrist bekannt gegeben? Eine Rechtsfolge
    für spätere Meldungen nennt das Gesetz nicht. -/
def meldungRechtzeitig (kundmachung tag : Datum) : Option Wertung :=
  if zaehlbarAb ab2025 kundmachung then some ((endeMitOderOhne (kundmachung.plusMonate 1)).rechtzeitig tag.toTag) else none

example : meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja
    ∧ meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein
    ∧ meldungRechtzeitig ⟨2024, 3, 2⟩ ⟨2024, 4, 2⟩ = none := by decide +kernel

/-- § 48 Abs 5 (Fassung seit 29. Oktober 2026): neuerliche Auflage; bei Tippfehlern und geringfügigen Änderungen (`geringfuegig`)
    kann nur die Auflage nach Satz 1 entfallen. Vor diesem Tag kennt § 48 keine neue Auflage. -/
def neueAuflage (tag : Datum) (geaendert aufGrundEingaben : Bool) (geringfuegig wesentlich : Wertung) : Option NeueAuflage :=
  if Datum.lt tag ab2025 then none
  else if Datum.lt tag ab2026 then some (if geaendert then .nichtGeregelt else .keine)
  else some <|
    if geaendert = false then .keine
    else match Entwicklungskonzept.neueAuflage tag geaendert aufGrundEingaben wesentlich with
    | some .zweiWochen =>
      (match geringfuegig with
       | .ja => .kannEntfallen
       | .nein => .zweiWochen
       | .offen => .offen)
    | some n => n
    | none => .nichtGeregelt

example : neueAuflage ⟨2026, 11, 2⟩ true true .nein .nein = some .zweiWochen
    ∧ neueAuflage ⟨2026, 11, 2⟩ true true .ja .nein = some .kannEntfallen
    ∧ neueAuflage ⟨2026, 11, 2⟩ true true .offen .nein = some .offen
    ∧ neueAuflage ⟨2026, 11, 2⟩ true true .ja .ja = some .nichtGeregelt
    ∧ neueAuflage ⟨2026, 11, 2⟩ true false .ja .nein = some .nichtGeregelt
    ∧ neueAuflage ⟨2026, 10, 28⟩ true true .nein .nein = some .nichtGeregelt
    ∧ neueAuflage ⟨2026, 11, 2⟩ false true .nein .nein = some .keine
    ∧ neueAuflage ⟨2025, 1, 6⟩ true true .nein .nein = none := by decide +kernel

/-- § 48a Abs 3: die drei Versagungsgründe. Anders als beim Flächenwidmungsplan gibt es keinen Haushaltsgrund. -/
structure Gruende where
  rechtswidrig : Wertung := .offen
  ueberoertlich : Wertung := .offen
  entwicklung : Wertung := .offen

/-- § 48a Abs 3: Ist die Genehmigung zu versagen? -/
def versagen (tag : Datum) (g : Gruende) : Option Wertung :=
  seit2025 tag <| g.rechtswidrig.oder (g.ueberoertlich.oder g.entwicklung)

example : versagen ab2025 ⟨.nein, .nein, .nein⟩ = some .nein ∧ versagen ab2025 ⟨.nein, .nein, .ja⟩ = some .ja
    ∧ versagen ⟨2025, 1, 6⟩ ⟨.ja, .nein, .nein⟩ = none := by decide +kernel

/-! ## § 49: Änderung und Aufhebung -/

/-- § 49 Abs 1 und 2: Muss, darf oder darf nicht geändert werden? -/
def aenderung (tag : Datum) (folgtAusWidmung wesentlichNeu : Wertung) : Option Aenderung :=
  seit2025 tag <|
  match folgtAusWidmung with
  | .ja => .muss
  | .offen => .offen
  | .nein =>
    match wesentlichNeu with
    | .ja => .darf
    | .nein => .darfNicht
    | .offen => .offen

/-- Ohne Anlass aus der Widmung und ohne wesentlich neue Grundlagen darf nicht geändert werden. -/
theorem ohne_neue_tatsachen_keine_aenderung (tag : Datum) (ht : Datum.lt tag ab2025 = false) :
    aenderung tag .nein .nein = some .darfNicht := by
  unfold aenderung seit2025; rw [ht]; rfl

example : aenderung ab2025 .nein .nein = some .darfNicht ∧ aenderung ab2025 .ja .nein = some .muss
    ∧ aenderung ab2025 .nein .ja = some .darf ∧ aenderung ab2025 .offen .nein = some .offen
    ∧ aenderung ⟨2025, 1, 6⟩ .nein .nein = none := by decide +kernel

/-- § 49 Abs 5: Ist die Aufhebung mit Verordnung zulässig? Begründete Fälle, nie ohne Ersatz. -/
def aufhebungZulaessig (tag : Datum) (begruendet : Wertung) (mitErsatz : Bool) : Option Wertung :=
  seit2025 tag (if mitErsatz then begruendet else .nein)

/-- Eine ersatzlose Aufhebung ist nie zulässig, so gut sie auch begründet ist. -/
theorem ersatzlos_nie (tag : Datum) (b : Wertung) : aufhebungZulaessig tag b false ≠ some .ja := by
  unfold aufhebungZulaessig seit2025; split <;> simp

example : aufhebungZulaessig ab2025 .ja true = some .ja ∧ aufhebungZulaessig ab2025 .nein true = some .nein
    ∧ aufhebungZulaessig ab2025 .ja false = some .nein ∧ aufhebungZulaessig ⟨2025, 1, 6⟩ .ja false = none := by
  decide +kernel

/-! ## §§ 45 Abs 6 und 51 Abs 2: Nichtigerklärung -/

/-- Ist die Nichtigerklärung eines gegen den Plan verstoßenden Bescheids am `tag` noch möglich (Frist: zwei Jahre nach
    Rechtskraft der Baubewilligung)? Vor der Rechtskraft offen; `none` für Rechtskraft vor dem 1. August 2019 (§ 59 Abs 1). -/
def nichtigerklaerungInFrist (rechtskraft tag : Datum) : Option Wertung :=
  if !zaehlbarAb ⟨2019, 8, 1⟩ rechtskraft then none else some <|
  if Datum.lt tag rechtskraft then .offen else behoerdenfrist rechtskraft (rechtskraft.plusJahre 2) tag

example : nichtigerklaerungInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja
    ∧ nichtigerklaerungInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein
    ∧ nichtigerklaerungInFrist ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = some .offen
    ∧ nichtigerklaerungInFrist ⟨2024, 2, 29⟩ ⟨2026, 3, 2⟩ = some .offen
    ∧ nichtigerklaerungInFrist ⟨2024, 3, 4⟩ ⟨2024, 3, 1⟩ = some .offen
    ∧ nichtigerklaerungInFrist ⟨2019, 7, 31⟩ ⟨2020, 1, 1⟩ = none
    ∧ nichtigerklaerungInFrist ⟨2019, 9, 2⟩ ⟨2021, 9, 3⟩ = some .offen := by decide +kernel

end AustrianLawLean.BgldRPG.Bebauungsplan

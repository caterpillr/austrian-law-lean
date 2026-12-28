import AustrianLawLean.StmkJagdG.Abschuss
import AustrianLawLean.VStG.Strafverfahren

/-!
# Steiermärkisches Jagdgesetz 1986: Strafen und Folgen (§§ 77, 77a, 78 und 81)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000850, Abruf 28. Dezember 2026. Dokumentnummern: § 77 (`LST40012153`),
§ 77a (`LST40016375`), § 78 (`LST40012155`), § 81 (`LST40012158`), § 84 (`LST40036289`).

Zitate (wörtlich):
* **§ 77:** „mit einer Geldstrafe bis EUR 2.200,– bestraft. Der Versuch ist strafbar.“
* **§ 77a Abs 2:** „Eine Verpflichtung nach Abs. 1 kann nicht mehr ausgesprochen werden, wenn seit der Beendigung der
  rechtswidrigen Handlung mehr als fünf Jahre verstrichen sind.“
* **§ 78 Abs 1:** „Bei Übertretungen der die Schonzeit regelnden Bestimmungen sowie bei Verstößen gegen den Abschußplan ist neben
  der Verhängung einer Geldstrafe gleichzeitig auf den Verfall der Trophäe des erlegten Wildes zu erkennen.“
* **§ 78 Abs 2:** „Verbotene Waffen und Fangeinrichtungen sind bei Übertretungen des § 58 für verfallen zu erklären.“
* **§ 81:** „Mit dem Straferkenntnis ist, insofern es sich nicht um den Ersatz von Jagd- und Wildschäden handelt, auch der Ersatz des
  durch die Übertretung verursachten Schadens aufzuerlegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 77 gilt in der gelesenen Fassung seit 1. Jänner 2002 (§ 84 Abs 7). § 77a wurde mit 5. Juni 2012 eingefügt (§ 84 Abs 14); Abs 1
in der Fassung seit 1. Jänner 2014 (Abs 15). Die Funktionen mit einem Tag als Eingabe (`geldstrafeImRahmen`, `wiederherstellungNichtVerfristet`) geben davor `none`; die übrigen
haben keinen Stichtag (§§ 78 und 81 gelten seit 1986). Ob § 77a Veränderungen erfasst, die vor dem
5. Juni 2012 beendet waren, sagt der Text nicht; auch dafür `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (VwGH): § 77 neun Rechtssätze (alle gelesen: Verschulden, Auflagen als besondere Anordnung,
Anzeigepflicht; keiner zum Strafrahmen oder Verfall), §§ 77a, 78 und 81 keine.

## Lesarten

* **§ 17 Abs 1 VStG.** Verfallen dürfen Gegenstände nur, wenn sie dem Täter oder Mitschuldigen gehören oder ihnen trotz erkennbarer
  Verwendung überlassen wurden, sofern die Verwaltungsvorschrift nichts anderes bestimmt. **Lesart:** Der § 78 sagt zum Eigentum nichts;
  es gilt § 17 Abs 1 VStG (`VStG.Strafverfahren.verfallGegenstandZulaessig`). Pfand- und Zurückbehaltungsrechte (Abs 2) sind nicht geprüft.
* **§ 78 Abs 1 und § 35 Abs 2.** Wurde die Trophäe abgenommen und trifft den Jagdausübungsberechtigten kein Verschulden, ordnet § 35 Abs 2 die
  Ausfolgung an und § 78 Abs 1 den Verfall; ein Vorrang steht nicht da: `offen`.

## Befunde

* **Die Behörde hat für die Wiederherstellung fünf Jahre (`wiederherstellung_grenze`)**, gerechnet ab dem Ende der rechtswidrigen
  Handlung, unabhängig von der Strafe.
* **Der Verfall nach § 78 Abs 1 hängt an Schonzeit und Abschussplan und an einer Geldstrafe (`verfall_faelle_stmk_jagd`).** Daneben ordnet
  § 35 Abs 2 bei abgenommenen Trophäen und Verschulden des Berechtigten den Verfall „gemäß § 78“ an; ob dafür Schonzeit oder
  Abschussplan verletzt sein müssen, lässt das Modell offen (`Jagdschutz.abgenommeneTrophaee`).

## Nicht modelliert

* Verhältnis zum Gerichtsdelikt (§ 22 Abs 1 VStG): Soweit die Verwaltungsvorschriften nichts anderes bestimmen, ist eine Tat nur dann als
  Verwaltungsübertretung strafbar, wenn sie nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet (etwa Eingriff in fremdes
  Jagdrecht, § 137 StGB). Keine Funktion prüft das; ‚im Rahmen‘ heißt nur, dass der Höchstbetrag nicht überschritten ist.
* Das Verwaltungsstrafverfahren: Verjährung (§ 31 VStG: ein Jahr Verfolgungsverjährung), Zusammentreffen mehrerer Taten (§ 22 Abs 2 VStG),
  Strafbemessung, Verschulden, der allgemeine Mindestbetrag des § 13 VStG.
* §§ 79 und 80 (Verwertung verfallener Gegenstände, Widmung der Gelder).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77, 77a, 78, 81 Stmk JagdG | `wiederherstellung_grenze`, `verfall_faelle_stmk_jagd`

namespace AustrianLawLean.StmkJagdG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung des § 77 (§ 84 Abs 7). -/
def strafeGiltAb : Datum := ⟨2002, 1, 1⟩

/-- Beginn des § 77a (§ 84 Abs 14). -/
def wiederherstellungGiltAb : Datum := ⟨2012, 6, 5⟩

/-- § 77: Ist eine Geldstrafe von `betrag` Euro im Rahmen? Für vollendete Tat und Versuch gilt derselbe Höchstbetrag; der
    Text nennt keinen Mindestbetrag; `true` heißt nur, dass der Höchstbetrag nicht überschritten ist (§ 13 VStG ist nicht
    geprüft). `none` für Taten vor dem 1. Jänner 2002.
    @key 20000850/p77 -/
def geldstrafeImRahmen (betrag : Nat) (tat : Datum) : Option Bool :=
  if Datum.lt tat strafeGiltAb then none else some (decide (betrag ≤ Abschuss.hoechststrafeEuro))

/-- § 77a Abs 2: Steht die Fünfjahresfrist einem Auftrag am Tag `bescheid` nicht entgegen? Die Voraussetzungen des Abs 1 sind
    nicht geprüft. `ende` ist die Beendigung der
    rechtswidrigen Handlung (bei einer noch andauernden `none`: dann läuft die Frist nicht). **Lesart:** „mehr als fünf Jahre
    verstrichen“ ist erst nach dem fünften Jahrestag erfüllt; keine Verschiebung an freien Tagen. `none` für Handlungen, die vor
    dem 5. Juni 2012 beendet waren.
    @key 20000850/p77a/abs2 -/
def wiederherstellungNichtVerfristet (ende : Option Datum) (bescheid : Datum) : Option Bool :=
  if Datum.lt bescheid wiederherstellungGiltAb then none
  else match ende with
    | none => some true
    | some e => if Datum.lt e wiederherstellungGiltAb then none else some (Datum.le bescheid (Datum.plusJahre e 5))

/-- § 77a Abs 1: Was kann aufgetragen werden? Der frühere oder bescheidgemäße Zustand, wenn er sich herstellen lässt, sonst eine
    Abänderung in der von der Behörde als sachgemäß bezeichneten Weise. -/
inductive Auftrag where
  | wiederherstellen
  | abaendern
  deriving DecidableEq, Repr

/-- § 77a Abs 1. `herstellbar`: die Wiederherstellung ist möglich.
    @key 20000850/p77a/abs1 -/
def auftrag (herstellbar : Bool) : Auftrag := if herstellbar then .wiederherstellen else .abaendern

/-- Art der Übertretung, soweit § 78 sie unterscheidet. -/
inductive Uebertretung where
  | schonzeit
  | abschussplan
  /-- Verstoß gegen die sachlichen Verbote des § 58. -/
  | sachlichesVerbot
  | sonstige
  deriving DecidableEq, Repr

/-- § 17 Abs 1 VStG (keine abweichende Regel im Jagdgesetz, Lesart im Kopf): Dürfen die Gegenstände für verfallen erklärt werden? -/
def nachParagraph17 (eigentumTaeterOderMitschuldiger : Bool) (ueberlassenTrotzErkennbarkeit : Wertung) : Wertung :=
  (VStG.Strafverfahren.verfallGegenstandZulaessig false eigentumTaeterOderMitschuldiger ueberlassenTrotzErkennbarkeit).getD .offen

/-- § 78 Abs 1: Ist neben der Verhängung einer Geldstrafe auf den Verfall der Trophäe zu erkennen? Nur bei Schonzeit und
    Abschussplan, nur neben einer Geldstrafe und nur, wenn Wild erlegt wurde, und nur im Rahmen des § 17 Abs 1 VStG.
    `abgenommenOhneVerschulden`: Die Trophäe wurde nach § 35 Abs 2 abgenommen und den Jagdausübungsberechtigten trifft kein
    Verschulden; dann steht die Ausfolgung nach § 35 Abs 2 daneben, das Ergebnis ist `offen` (wie `Jagdschutz.abgenommeneTrophaee`).
    @key 20000850/p78/abs1 -/
def trophaeVerfaellt (u : Uebertretung) (geldstrafeVerhaengt wildErlegt eigentumTaeterOderMitschuldiger : Bool)
    (ueberlassenTrotzErkennbarkeit : Wertung) (abgenommenOhneVerschulden : Bool) : Wertung :=
  if geldstrafeVerhaengt && wildErlegt && (u == .schonzeit || u == .abschussplan) then
    (nachParagraph17 eigentumTaeterOderMitschuldiger ueberlassenTrotzErkennbarkeit).und
      (if abgenommenOhneVerschulden then .offen else .ja)
  else .nein

/-- § 78 Abs 2: Sind Waffen oder Fangeinrichtungen für verfallen zu erklären? Nur verbotene und nur bei Übertretungen des § 58.
    Gerechnet samt § 17 Abs 1 VStG.
    @key 20000850/p78/abs2 -/
def geraetVerfaellt (u : Uebertretung) (verboten eigentumTaeterOderMitschuldiger : Bool) (ueberlassenTrotzErkennbarkeit : Wertung) : Wertung :=
  if verboten && u == .sachlichesVerbot then nachParagraph17 eigentumTaeterOderMitschuldiger ueberlassenTrotzErkennbarkeit else .nein

/-- § 81: Ist mit dem Straferkenntnis Schadenersatz aufzuerlegen? Nicht für Jagd- und Wildschäden (diese folgen den §§ 64 ff).
    @key 20000850/p81 -/
def ersatzImStraferkenntnis (schadenDurchUebertretung jagdOderWildschaden : Bool) : Bool :=
  schadenDurchUebertretung && !jagdOderWildschaden

/-! ## Sätze -/

/-- 2 200 Euro sind noch im Rahmen, 2 201 nicht; vor 2002 sagt das Modell nichts. -/
theorem geldstrafe_grenze_stmk_jagd :
    geldstrafeImRahmen 2200 ⟨2026, 5, 1⟩ = some true ∧ geldstrafeImRahmen 2201 ⟨2026, 5, 1⟩ = some false ∧
    geldstrafeImRahmen 2200 ⟨2001, 12, 31⟩ = none := by decide +kernel

/-- Am fünften Jahrestag noch zulässig, am Tag danach nicht; solange die Handlung andauert, läuft keine Frist. -/
theorem wiederherstellung_grenze :
    wiederherstellungNichtVerfristet (some ⟨2020, 3, 15⟩) ⟨2025, 3, 15⟩ = some true ∧
    wiederherstellungNichtVerfristet (some ⟨2020, 3, 15⟩) ⟨2025, 3, 16⟩ = some false ∧
    wiederherstellungNichtVerfristet none ⟨2030, 1, 1⟩ = some true ∧
    wiederherstellungNichtVerfristet (some ⟨2012, 6, 4⟩) ⟨2013, 1, 1⟩ = none := by decide +kernel

/-- Trophäe: nur bei Schonzeit und Abschussplan; Geräte: nur verbotene bei § 58. -/
theorem verfall_faelle_stmk_jagd :
    trophaeVerfaellt .schonzeit true true true .nein false = .ja ∧ trophaeVerfaellt .abschussplan true true true .nein false = .ja ∧
    trophaeVerfaellt .sachlichesVerbot true true true .nein false = .nein ∧ trophaeVerfaellt .sonstige true true true .nein false = .nein ∧
    trophaeVerfaellt .schonzeit true false true .nein false = .nein ∧ trophaeVerfaellt .schonzeit false true true .nein false = .nein ∧
    geraetVerfaellt .sachlichesVerbot true true .nein = .ja ∧ geraetVerfaellt .sachlichesVerbot false true .nein = .nein ∧
    geraetVerfaellt .schonzeit true true .nein = .nein := by decide

/-- Fremde Sachen verfallen nur, wenn sie trotz erkennbarer Verwendung überlassen wurden; bei abgenommener Trophäe ohne Verschulden des
    Berechtigten ist es offen. -/
theorem verfall_eigentum_stmk_jagd :
    trophaeVerfaellt .schonzeit true true false .nein false = .nein ∧ trophaeVerfaellt .schonzeit true true false .ja false = .ja ∧
    trophaeVerfaellt .schonzeit true true false .offen false = .offen ∧ geraetVerfaellt .sachlichesVerbot true false .nein = .nein ∧
    trophaeVerfaellt .schonzeit true true true .nein true = .offen ∧ trophaeVerfaellt .schonzeit true true false .nein true = .nein ∧
    trophaeVerfaellt .sonstige true true true .nein true = .nein := by decide

/-- Wild- und Jagdschäden werden nie mit dem Straferkenntnis zugesprochen. -/
theorem wildschaden_nie (schaden : Bool) : ersatzImStraferkenntnis schaden true = false := by
  simp [ersatzImStraferkenntnis]

example : ersatzImStraferkenntnis true false = true := by decide
example : ersatzImStraferkenntnis false false = false := by decide
example : auftrag true = .wiederherstellen ∧ auftrag false = .abaendern := by decide

end AustrianLawLean.StmkJagdG.Strafen

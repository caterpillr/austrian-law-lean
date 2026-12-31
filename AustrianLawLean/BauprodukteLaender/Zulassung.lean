import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Bauprodukte in den Ländern: Verwendung, Bereitstellung, Registrierung und Bautechnische Zulassung

Keine Rechtsauskunft. Siehe README.

Die Bauproduktegesetze von Burgenland, Niederösterreich, Steiermark, Vorarlberg und Wien setzen dieselbe Vereinbarung
gemäß Art. 15a B-VG um. Dieses Modul enthält die gemeinsame Logik; welche Regel in welchem Land und ab welchem Tag gilt,
steht in den Modulen der Länder (`BgldBauprodG.Zulassung`, `NOeBauprodG.Zulassung`, `StmkBauprodG.Zulassung`,
`VbgBauprodG.Zulassung`, `WrBauprodG.Zulassung`).

Das Ergebnis `erfuellt` heißt nur: Die Voraussetzungen der genannten Bestimmung sind erfüllt. Es heißt nicht, dass ein
Produkt insgesamt verwendet oder verkauft werden darf; andere Vorschriften (Bauordnung, Unionsrecht) bleiben daneben.

## Geltungsbeginn

Dieses Modul hat keinen eigenen Geltungsbeginn. Die Module der Länder geben jeder Bestimmung den Beginn der gelesenen
Fassung und sagen für frühere Tage `nichtGeregelt` bzw. `none` (`seit`).

## Lesarten

* **Einbauzeichen als Schlusssatz oder nur beim letzten Fall** (`Zeichenregel.beimRegelwerkUnklar`): Wo der Text „und sie das
  Einbauzeichen tragen“ unmittelbar an den Fall der Bautechnischen Zulassung anfügt (Burgenland § 6, Niederösterreich
  § 4 Abs 1), ist offen, ob das Zeichen auch ein Produkt braucht, das der Baustoffliste entspricht. Ohne Zeichen ist dieser
  Fall `offen`; weicht das Produkt wesentlich ab, ist die Voraussetzung in beiden Lesarten nicht erfüllt.
* **Zulassung und Europäische Bauprodukte** (`bereitstellungHarmonisiert`): Sagt ein Gesetz, dass Produkte mit Bautechnischer
  Zulassung „jedenfalls“ bereitgestellt werden dürfen, und verlangt es zugleich für harmonisierte Produkte die
  CE-Kennzeichnung, ist ein zugelassenes Produkt ohne CE-Kennzeichnung `offen`.
* **Fünf Jahre:** Eine Zulassung, die am 1. März 2026 beginnt, darf am 1. März 2031 enden (Zählung von Tag zu Tag, Lesart).
* **Ablauf der Zulassung** ist ein Zeitablauf und rückt an einem freien Tag nicht. Der Verlängerungsantrag ist eine
  Handlung: An einem freien letzten Tag rückt ihr Ende auf den nächsten Werktag (§ 33 Abs 2 AVG; offen nur, wo AVG und
  Art 5 EuFrÜb verschieden rechnen). Berührt die Laufzeit das Frühjahr 2020, ist ein sonst verspäteter Antrag bis zum
  verlängerten Ende `offen` (§ 2 COVID-19-VwBG, angewandt als verfahrenseinleitender Antrag, Lesart).
* **Sitz im EWR:** Der Text nennt ihn bei „oder deren Vertretung mit einem Geschäftssitz“; ob ihn auch der Hersteller selbst
  braucht, ist `offen`.
-/

namespace AustrianLawLean.BauprodukteLaender.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Ergebnis einer Bestimmung. -/
inductive Pruefung where
  /-- Die Voraussetzungen dieser Bestimmung sind erfüllt. -/
  | erfuellt
  /-- Eine Voraussetzung fehlt. -/
  | nichtErfuellt
  /-- Eine Wertung oder Lesart ist offen. -/
  | offen
  /-- Die Bestimmung sagt zu diesem Fall nichts, oder der Tag liegt vor der modellierten Fassung. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

instance : Verfeinerbar Pruefung := Verfeinerbar.flach .offen

/-- Eine Wertung als Ergebnis. -/
def ausWertung : Wertung → Pruefung
  | .ja => .erfuellt
  | .nein => .nichtErfuellt
  | .offen => .offen

/-- Vor dem Tag `ab`, seit dem die modellierte Fassung gilt, sagt das Modell nichts. -/
def seit (ab stichtag : Datum) (e : Pruefung) : Pruefung :=
  if Datum.lt stichtag ab then .nichtGeregelt else e

/-- Wie ein Land das Einbauzeichen ÜA an die Voraussetzungen knüpft. -/
inductive Zeichenregel where
  /-- Das Zeichen gehört zu beiden Fällen (Schlusssatz nach der Aufzählung). -/
  | stets
  /-- Der Text fügt das Zeichen an den Fall der Zulassung an; für den Fall der Baustoffliste ist es offen (Lesart). -/
  | beimRegelwerkUnklar
  /-- Die Bestimmung verlangt kein Zeichen. -/
  | keines
  deriving DecidableEq, Repr

/-- Ein Bauprodukt der Baustoffliste ÖA. -/
structure Produkt where
  /-- Wird in Serie oder serienähnlich hergestellt. -/
  serie : Bool
  /-- Entspricht dem Regelwerk der Baustoffliste ÖA oder weicht nur unwesentlich davon ab. -/
  entspricht : Wertung
  /-- Für das Produkt liegt eine Bautechnische Zulassung (irgendeines Landes) vor, und sie gilt noch. -/
  zulassung : Bool
  /-- Trägt das Einbauzeichen ÜA. -/
  zeichen : Bool
  deriving DecidableEq, Repr

/-- „entspricht … oder … Bautechnische Zulassung“: eine der beiden Grundlagen. -/
def grundlage (p : Produkt) : Wertung := Wertung.oder p.entspricht (Wertung.ofBool p.zulassung)

/-- Die Voraussetzungen für ein Produkt der Baustoffliste ÖA unter der Zeichenregel `r`. -/
def oeA (r : Zeichenregel) (p : Produkt) : Pruefung :=
  match r with
  | .keines => ausWertung (grundlage p)
  | .stets => if p.zeichen then ausWertung (grundlage p) else .nichtErfuellt
  | .beimRegelwerkUnklar =>
    if p.zeichen then ausWertung (grundlage p)
    else if p.entspricht = .nein then .nichtErfuellt else .offen

/-- Ein Bauprodukt, für das eine harmonisierte Norm oder Europäische technische Bewertung nach der Baustoffliste ÖE vorliegt. -/
structure Harmonisiert where
  /-- Trägt die CE-Kennzeichnung. -/
  ce : Bool
  /-- Die erklärten Leistungen genügen der Baustoffliste ÖE im Sinn der jeweiligen Bestimmung: je nach Land und Regel
      „nicht widersprechen“ (Bereitstellung) oder „entsprechen“ (Verwendung; Wien auch Bereitstellung). -/
  leistung : Wertung
  /-- Für das Produkt liegt eine Bautechnische Zulassung vor. -/
  zulassung : Bool
  deriving DecidableEq, Repr

/-- CE-Kennzeichnung und Anforderungen der Baustoffliste ÖE. -/
def harmonisiertKern (p : Harmonisiert) : Pruefung :=
  if p.ce then ausWertung p.leistung else .nichtErfuellt

/-- Bereitstellung harmonisierter Produkte. `jedenfallsMitZulassung`: Das Gesetz sagt von allen Produkten mit
    Bautechnischer Zulassung, dass sie „jedenfalls“ bereitgestellt werden dürfen; dann ist ein zugelassenes Produkt, das
    die erste Regel nicht erfüllt, `offen` (Lesart im Kopf). -/
def bereitstellungHarmonisiert (jedenfallsMitZulassung : Bool) (p : Harmonisiert) : Pruefung :=
  if jedenfallsMitZulassung && p.zulassung && (harmonisiertKern p != .erfuellt) then .offen
  else harmonisiertKern p

/-- Sonstige Bauprodukte: weder in einer Baustoffliste noch zugelassen; maßgeblich ist das Baurecht des Landes (Wertung).
    Steht das Produkt in einer Liste oder ist es zugelassen, sagt diese Bestimmung nichts. -/
def sonstige (inListe zulassung : Bool) (baurecht : Wertung) : Pruefung :=
  if inListe || zulassung then .nichtGeregelt else ausWertung baurecht

/-- Registrierung: nur, wenn sie in der Baustoffliste ÖA vorgesehen ist, und dann bei Übereinstimmung, unwesentlicher
    Abweichung oder Bautechnischer Zulassung. -/
def registrierung (vorgesehen : Bool) (p : Produkt) : Pruefung :=
  if vorgesehen then ausWertung (grundlage p) else .nichtErfuellt

/-- Einbauzeichen anbringen: berechtigt nur mit Registrierung. `verbot`: Das Gesetz verbietet ausdrücklich das Anbringen,
    wenn das Produkt den Anforderungen nicht oder nicht mehr entspricht; ohne diesen Satz ist der Fall `offen`. -/
def anbringen (verbot registriert : Bool) (entsprichtGesetz : Wertung) : Pruefung :=
  if registriert then
    match entsprichtGesetz with
    | .ja => .erfuellt
    | .nein => if verbot then .nichtErfuellt else .offen
    | .offen => .offen
  else .nichtErfuellt

/-- Wer eine Bautechnische Zulassung beantragen kann: der Hersteller oder seine Vertretung mit Sitz im EWR. Die
    antragstellende Person ist eines von beiden (Annahme); `istHersteller = false` heißt: Vertretung. -/
def antragsberechtigt (istHersteller sitzEwr : Bool) : Pruefung :=
  if sitzEwr then .erfuellt else if istHersteller then .offen else .nichtErfuellt

/-- Ein Antrag auf Zulassung: einer der fünf Fälle des Gesetzes liegt vor, und kein Zurückweisungsgrund (keine Auswirkung
    auf die Grundanforderungen an Bauwerke oder keine Notwendigkeit nach dem Stand der Wissenschaften). -/
def zulassungsantrag (einFall keineAuswirkung keineNotwendigkeit : Wertung) : Pruefung :=
  ausWertung (Wertung.und einFall (Wertung.nicht (Wertung.oder keineAuswirkung keineNotwendigkeit)))

/-- Unterlagen zum Antrag, wo das Gesetz die Zurückweisung anordnet (Burgenland, Vorarlberg, Wien): zurückzuweisen ist,
    wenn unvollständige oder mangelhafte Unterlagen nicht binnen einer angemessenen Frist ergänzt werden.
    `erfuellt`: kein Zurückweisungsgrund aus diesem Satz. -/
def unterlagen (mangelhaft : Bool) (nichtErgaenzt fristAngemessen : Wertung) : Pruefung :=
  if mangelhaft then ausWertung (Wertung.nicht (Wertung.und nichtErgaenzt fristAngemessen)) else .erfuellt

/-- Höchstens fünf Jahre: für die erste Befristung ab der Erteilung, für eine Verlängerung ab dem bisherigen Ablauf.
    `none`, wenn das neue Ende vor dem Beginn liegt. -/
def befristung (beginn ende : Datum) : Option Bool :=
  if Datum.lt ende beginn then none else some (Datum.le ende (Datum.plusJahre beginn 5))

/-- Bereitstellung eines Produkts der Baustoffliste ÖA, wo die Marktregel kein Einbauzeichen nennt, eine
    Strafbestimmung aber die Bereitstellung ohne Zeichen erfasst (`strafbar`): Ohne Zeichen ist ein sonst erfülltes Ergebnis
    `offen`. -/
def marktOhneZeichen (strafbar : Bool) (p : Produkt) : Pruefung :=
  if strafbar && !p.zeichen && (oeA .keines p == .erfuellt) then .offen else oeA .keines p

/-- Der Verlängerungsantrag muss vor Ablauf bei der Behörde sein; der letzte Tag genügt, ein freier letzter Tag rückt auf
    den nächsten Werktag. Bei Berührung des Frühjahrs 2020 ist eine sonst verspätete Einbringung `offen`. `tag` ist der Tag
    des Einlangens, `postAufgabe` der Tag der Übergabe an die Post: Ob die Tage des Postlaufs nicht zählen (§ 33 Abs 3 AVG),
    hängt davon ab, ob die Frist verfahrensrechtlich ist; war die Aufgabe rechtzeitig, ist ein spätes Einlangen `offen`. -/
def antragRechtzeitig (erteilt ablauf tag : Datum) (postAufgabe : Option Datum) : Wertung :=
  match AustrianLawLean.Grundlagen.GrundverkehrFrist.antragsfrist erteilt ablauf tag, postAufgabe with
  | .nein, some auf =>
    if AustrianLawLean.Grundlagen.GrundverkehrFrist.antragsfrist erteilt ablauf auf = .nein then .nein else .offen
  | w, _ => w

/-! ## Sätze -/

/-- Feststehend schlägt offen: Wo das Zeichen zu beiden Fällen gehört, fehlt ohne Zeichen die Voraussetzung, gleich wie
    die Wertungen ausgehen. -/
theorem bp_ohne_zeichen_nicht_erfuellt (p : Produkt) (h : p.zeichen = false) : oeA .stets p = .nichtErfuellt := by
  simp [oeA, h]

/-- Mit Einbauzeichen ergeben alle drei Zeichenregeln dasselbe: Der Unterschied zwischen den Ländern besteht nur bei
    Produkten ohne Zeichen. -/
theorem bp_mit_zeichen_alle_gleich (r : Zeichenregel) (p : Produkt) (h : p.zeichen = true) :
    oeA r p = ausWertung (grundlage p) := by
  cases r <;> simp [oeA, h]

/-- Die unklare Fassung ist nie strenger als der Schlusssatz und nie großzügiger als die Regel ohne Zeichen: Erfüllt
    der Schlusssatz, erfüllt auch sie; erfüllt sie, ist auch ohne Zeichenerfordernis erfüllt. -/
theorem bp_unklar_zwischen (p : Produkt) :
    (oeA .stets p = .erfuellt → oeA .beimRegelwerkUnklar p = .erfuellt) ∧
    (oeA .beimRegelwerkUnklar p = .erfuellt → oeA .keines p = .erfuellt) := by
  obtain ⟨s, e, z, k⟩ := p
  cases e <;> cases z <;> cases k <;> simp [oeA, grundlage, ausWertung, Wertung.oder, Wertung.ofBool]

/-- Entscheidet man eine offene Übereinstimmung, ändert sich kein schon entschiedenes Ergebnis. -/
theorem bp_oeA_monoton (r : Zeichenregel) (serie zulassung zeichen : Bool) :
    Monoton (fun w : Wertung => oeA r ⟨serie, w, zulassung, zeichen⟩) := by
  intro w w' h
  change w = .offen ∨ w = w' at h
  rcases h with rfl | rfl
  · cases r <;> cases zulassung <;> cases zeichen <;> cases w' <;>
      first
        | exact Or.inl rfl
        | exact Or.inr rfl
  · exact Or.inr rfl

/-- Eine Verlängerung oder erste Befristung genau auf fünf Jahre hält die Grenze ein, ein Tag mehr nicht
    (Beispiel Erteilung am 1. 3. 2026). -/
theorem bp_fuenf_jahre_grenze :
    befristung ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧ befristung ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false ∧
    befristung ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none := by
  decide

/-- Erteilung am 29. Februar 2028: fünf Jahre enden am 28. Februar 2033 (Klemmregel). -/
theorem bp_schalttag :
    befristung ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = some true ∧ befristung ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = some false := by
  decide

/-- Verlängerungsantrag zu einer Zulassung mit Ablauf Freitag, 27. Februar 2026: an diesem Tag rechtzeitig, am Samstag
    nicht. Läuft sie am Sonntag, 1. März 2026, ab, reicht der Montag, der Dienstag ist zu spät. -/
theorem bp_antrag_grenze :
    antragRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 27⟩ none = .ja ∧
    antragRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = .nein ∧
    antragRechtzeitig ⟨2022, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ none = .ja ∧
    antragRechtzeitig ⟨2022, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ none = .nein := by
  decide +kernel

/-- Beispiele zu den übrigen Bausteinen: jedes Ergebnis kommt vor. -/
example :
    registrierung true ⟨true, .ja, false, false⟩ = .erfuellt ∧
    registrierung false ⟨true, .ja, true, false⟩ = .nichtErfuellt ∧
    registrierung true ⟨true, .offen, false, false⟩ = .offen ∧
    anbringen true true .nein = .nichtErfuellt ∧ anbringen false true .nein = .offen ∧
    anbringen true false .ja = .nichtErfuellt ∧ anbringen false true .ja = .erfuellt ∧
    antragsberechtigt true false = .offen ∧ antragsberechtigt false false = .nichtErfuellt ∧
    antragsberechtigt false true = .erfuellt ∧
    zulassungsantrag .ja .nein .nein = .erfuellt ∧ zulassungsantrag .ja .ja .nein = .nichtErfuellt ∧
    zulassungsantrag .ja .offen .nein = .offen ∧
    unterlagen false .ja .ja = .erfuellt ∧ unterlagen true .ja .ja = .nichtErfuellt ∧
    unterlagen true .nein .offen = .erfuellt ∧ unterlagen true .ja .offen = .offen ∧
    sonstige false false .ja = .erfuellt ∧ sonstige true false .ja = .nichtGeregelt ∧
    bereitstellungHarmonisiert true ⟨false, .ja, true⟩ = .offen ∧
    bereitstellungHarmonisiert false ⟨false, .ja, true⟩ = .nichtErfuellt ∧
    bereitstellungHarmonisiert true ⟨true, .ja, true⟩ = .erfuellt := by
  decide

/-- Die allgemeinen Sätze an einem Produkt ohne und mit Einbauzeichen und an einer offenen Übereinstimmung. -/
example : oeA .stets ⟨true, .ja, true, false⟩ = .nichtErfuellt := bp_ohne_zeichen_nicht_erfuellt _ rfl

example : oeA .stets ⟨true, .ja, false, true⟩ = ausWertung (grundlage ⟨true, .ja, false, true⟩) :=
  bp_mit_zeichen_alle_gleich _ _ rfl

example : oeA .keines ⟨true, .ja, false, true⟩ = .erfuellt :=
  (bp_unklar_zwischen _).2 ((bp_unklar_zwischen _).1 (by decide))

example : Monoton (fun w : Wertung => oeA .stets ⟨true, w, false, true⟩) := bp_oeA_monoton _ _ _ _

example : marktOhneZeichen true ⟨true, .ja, false, false⟩ = .offen ∧ marktOhneZeichen false ⟨true, .ja, false, false⟩ = .erfuellt ∧
    marktOhneZeichen true ⟨true, .nein, false, false⟩ = .nichtErfuellt ∧
    antragRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 3, 3⟩ (some ⟨2026, 2, 27⟩) = .offen := by
  decide +kernel

end AustrianLawLean.BauprodukteLaender.Zulassung

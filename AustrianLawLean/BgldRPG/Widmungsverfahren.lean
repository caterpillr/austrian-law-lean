import AustrianLawLean.BgldRPG.Entwicklungskonzept

/-!
# Bgld. RPG 2019: Flächenwidmungsplan, Genehmigungsverfahren und Änderung (§§ 42, 42a, 43 und 56 Abs 16)

Fassung: § 42 (`LBG40029741`) und § 42a (`LBG40029742`), beide seit 29. Oktober 2026 (davor `LBG40027582` und `LBG40027593` seit
7. Jänner 2025; geändert nur der Wortlaut von § 42 Abs 7 und § 42a Abs 1), § 43 (`LBG40027583`, seit 7. Jänner 2025).
Gesetzesnummer 20001224, abgefragt am 31. Dezember 2026. CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 42 Abs 2 (LBG40029741):** „Der Entwurf des Flächenwidmungsplanes ist vor Beschlussfassung zur allgemeinen Einsicht im
  Gemeindeamt sechs Wochen öffentlich aufzulegen.“
* **§ 42 Abs 4:** „Innerhalb der Auflagefrist ist jedermann berechtigt, begründete schriftliche Erinnerungen vorzubringen.“
* **§ 42a Abs 2 (LBG40029742):** „Wenn die Erstellung des Flächenwidmungsplanes nicht innerhalb von zwölf Wochen nach
  vollständiger Vorlage der ausreichenden Unterlagen von der Landesregierung mit Bescheid versagt wird, gilt die Genehmigung der
  Landesregierung mit Ablauf dieser Frist als erteilt.“
* **§ 42a Abs 3, Schlussteil:** „Ein Versagungsgrund im Sinne der Z 2 liegt nicht vor, wenn der Erhalt der betroffenen Tierarten,
  Pflanzenarten oder Lebensräume auf Basis der bestehenden Rechtslage oder durch bereits bestehende Widmungen und Ausweisungen
  nicht gewährleistet ist.“
* **§ 42a Abs 5:** „sind diese bei der Versagung gemäß Abs. 3 dennoch zu berücksichtigen, wenn ihnen eine Gefährdung von Leib,
  Leben und Gesundheit zu entnehmen ist.“
* **§ 43 Abs 2 (LBG40027583):** „Der Flächenwidmungsplan darf im Übrigen nur abgeändert werden, wenn sich die Planungsgrundlagen
  infolge Auftretens neuer Tatsachen oder Planungsabsichten in der Gemeinde wesentlich geändert haben.“
* **§ 56 Abs 16 (LBG40027590):** „Die Fristen der § 42a Abs. 2, § 44 Abs. 8, § 44a Abs. 8 und § 48a Abs. 2 beginnen mit dem Zeitpunkt des
  Inkrafttretens der Novelle“ (des Bgld. RPG 2019, LGBl. Nr. 108/2024).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Norm-Suche beim VwGH, VfGH und LVwG zu § 42a und VwGH-Wortsuche ‚Genehmigungsfiktion Flächenwidmungsplan Burgenland‘ ohne Treffer
(31. Dezember 2026); Entscheidungen zum Gesetz von 1969 wurden dabei nicht zur Fiktion gefunden. Das beim VfGH anhängige
Massenverfahren E 3647/2026 betrifft nur §§ 24a und 24b (Kundmachung LGBl. Nr. 86/2026).

## Geltungsbeginn

Die Fristen und die Fiktion gelten seit 7. Jänner 2025 (§ 59 Abs 14 Z 1 lit b); für an diesem Tag anhängige Verfahren beginnen
die Fristen an diesem Tag (§ 56 Abs 16). Für einen früheren Betrachtungstag liefert `genehmigung` `none`.

## Befunde

* **Zwölf Wochen Schweigen genehmigen den Flächenwidmungsplan** (`fiktion_nach_zwoelf_wochen_beispiel`), beim Entwicklungskonzept
  nie (`oek_nie_durch_fristablauf`).
* **Für alte Vorlagen zählt der 7. Jänner 2025:** Die zwölf Wochen beginnen frühestens an diesem Tag (`altfall_beginnt_2025`).
* **Ein Artenschutz-Ausschluss:** Ist Z 2 nur auf den Artenschutz gestützt, entfällt der Grund nach dem Wortlaut gerade dort, wo
  der Erhalt der betroffenen Arten ohnehin nicht gewährleistet ist (`z2_entfaellt_ohne_schutz`).

**Annahmen:** ‚Versagt‘ ist der Tag, an dem der Bescheid die Gemeinde erreicht (Lesart). Endet die Frist an einem Samstag,
Sonntag oder Feiertag, ist auch der nächste Werktag offen. Ein Bescheid nach Fristablauf ändert die Fiktion nicht sicher (offen).
‚Vollständig‘ ist der Tag, an dem die ausreichenden Unterlagen vorliegen (Eingabe). Ein Verfahren mit früher vollständiger
Vorlage war am 7. Jänner 2025 noch anhängig, und es ist kein Genehmigungsbescheid ergangen: Ein erteilter Bescheid ist keine
Eingabe.

## Weitere Annahme

`genehmigung` setzt voraus, dass noch kein Genehmigungsbescheid ergangen ist, bei Altverfahren wie bei neuen Vorlagen.

## Nicht modelliert

* § 42 Abs 1 (Kundmachung der Absicht für mindestens einen Monat), Abs 7 (Vorlage); § 42a Abs 6, 7, 9, 10 (Beirat, Landesamtsblatt,
  Einsicht, Aufhebung nach § 89 Bgld. GemO); Abs 8 nur die Kundmachungsfrist von zwei Wochen.
* § 43 Abs 3 bis 5 (Bedachtnahme, Verfahrensverweise, Verordnung aus dem Datensatz des Landes, Kostenvereinbarung), § 44b.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 Abs 2 bis 6, 42a Abs 1 bis 5 und 8, 43 Abs 1 und 2, 56 Abs 16 Bgld. RPG 2019 (Flächenwidmungsplan, Genehmigungsfiktion) | `oek_nie_durch_fristablauf`, `altfall_beginnt_2025`

namespace AustrianLawLean.BgldRPG.Widmungsverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist
open AustrianLawLean.BgldRPG.Entwicklungskonzept

/-- Vorgeschriebene Auflage des Flächenwidmungsplans in Wochen (§ 42 Abs 2). -/
def auflageWochen : Nat := 6

/-- Grundfrist der Sachverständigen in Wochen (§ 42 Abs 3). -/
def gutachtenWochen : Nat := 6

example : auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 4, 12⟩ = some true
    ∧ auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = some false
    ∧ gutachtenFrist gutachtenWochen ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ .ja = some (.wochen 6) := by decide +kernel

/-- § 42a Abs 1: Meldung fehlender Unterlagen binnen zwei Wochen nach der Vorlage (ebenso § 48a Abs 1). -/
def maengelmeldungRechtzeitig (vorlage tag : Datum) : Option Wertung :=
  if zaehlbarAb ab2025 vorlage && !Datum.lt tag vorlage then some ((endeMitOderOhne (vorlage.plusTage 14)).rechtzeitig tag.toTag) else none

example : maengelmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja
    ∧ maengelmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel

/-- § 42a Abs 8 (ebenso § 48a Abs 7): Kundmachung binnen zwei Wochen nach der Genehmigung. -/
def kundmachungRechtzeitig (genehmigt tag : Datum) : Option Wertung :=
  if zaehlbarAb ab2025 genehmigt && !Datum.lt tag genehmigt then some ((endeMitOderOhne (genehmigt.plusTage 14)).rechtzeitig tag.toTag) else none

example : kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja
    ∧ kundmachungRechtzeitig ⟨2025, 1, 2⟩ ⟨2025, 1, 10⟩ = none := by decide +kernel

/-! ## Genehmigung durch Bescheid oder durch Schweigen -/

/-- Die Pläne und Verfahren, deren Genehmigungsfrist das Gesetz unterscheidet. -/
inductive Planart where
  /-- Örtliches Entwicklungskonzept (§ 29 Abs 11: nur mit Bescheid). -/
  | oek
  /-- Flächenwidmungsplan im ordentlichen Verfahren (§ 42a Abs 2). -/
  | widmungsplan
  /-- Flächenwidmungsplan im vereinfachten Verfahren (§§ 44 Abs 8, 44a Abs 8). -/
  | vereinfacht
  /-- Bebauungsplan oder Teilbebauungsplan (§ 48a Abs 2). -/
  | bebauungsplan
  deriving DecidableEq, Repr

/-- Frist in Wochen, nach der Schweigen als Genehmigung gilt; `none`: keine Fiktion. -/
def fiktionsWochen : Planart → Option Nat
  | .oek => none
  | .widmungsplan => some 12
  | .vereinfacht => some 6
  | .bebauungsplan => some 12

/-- § 56 Abs 16: Bei früher vollständiger Vorlage beginnt die Frist erst am 7. Jänner 2025. -/
def fristbeginn (vollstaendig : Datum) : Datum := spaeter vollstaendig ab2025

theorem altfall_beginnt_2025 : fristbeginn ⟨2024, 6, 3⟩ = ab2025 ∧ fristbeginn ⟨2025, 3, 3⟩ = ⟨2025, 3, 3⟩ := by
  decide +kernel

/-- Stand der Genehmigung an einem Tag. -/
inductive Stand where
  /-- Die Unterlagen sind noch nicht vollständig: die Frist läuft nicht. -/
  | fristNichtBegonnen
  /-- Die Frist läuft, ein Bescheid ist noch nicht ergangen. -/
  | laeuft
  | versagt
  /-- Gilt mit Ablauf der Frist als erteilt. -/
  | genehmigtDurchFristablauf
  /-- Ein Bescheid ist erforderlich (Entwicklungskonzept). -/
  | bescheidNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 42a Abs 2 (ebenso §§ 44 Abs 8, 44a Abs 8, 48a Abs 2) und § 29 Abs 11: Stand am `heute`. `vollstaendig` ist der Tag der
    vollständigen Vorlage, `versagtAm` der Tag eines Versagungsbescheids. `none` für Stichtage vor dem 7. Jänner 2025 und wenn der
    Bescheid erst nach `heute` ergangen sein soll. -/
def genehmigung (art : Planart) (vollstaendig versagtAm : Option Datum) (heute : Datum) : Option Stand :=
  if !zaehlbarAb ab2025 heute || versagtAm.any (Datum.lt heute) then none else
  some <| match vollstaendig with
  | none => if versagtAm.isSome then .versagt else .fristNichtBegonnen
  | some v =>
    if Datum.lt heute v then .fristNichtBegonnen else
    match fiktionsWochen art with
    | none => if versagtAm.isSome then .versagt else .bescheidNoetig
    | some w =>
      let ende := endeMitOderOhne ((fristbeginn v).plusTage (7 * w))
      match versagtAm with
      | some d =>
        match ende.rechtzeitig d.toTag with
        | .ja => .versagt
        | _ => .offen
      | none =>
        match ende.rechtzeitig heute.toTag with
        | .ja => .laeuft
        | .nein => .genehmigtDurchFristablauf
        | .offen => .offen

/-- § 29 Abs 11: Beim Entwicklungskonzept entsteht durch Fristablauf nie eine Genehmigung. -/
theorem oek_nie_durch_fristablauf (v a : Option Datum) (heute : Datum) :
    genehmigung .oek v a heute ≠ some .genehmigtDurchFristablauf := by
  unfold genehmigung
  split
  · simp
  · cases v with
    | none => cases a <;> simp
    | some v =>
      cases h : Datum.lt heute v <;> cases a <;> simp [fiktionsWochen, h]

example : genehmigung .oek (some ⟨2025, 3, 3⟩) none ⟨2027, 3, 3⟩ = some .bescheidNoetig := by decide +kernel

/-- Vollständig am Montag, 3. März 2025: Die zwölf Wochen enden am Montag, 26. Mai; an diesem Tag läuft die Frist noch, ab
    dem 27. gilt die Genehmigung als erteilt. -/
theorem fiktion_nach_zwoelf_wochen_beispiel :
    genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) none ⟨2025, 5, 26⟩ = some .laeuft
    ∧ genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) none ⟨2025, 5, 27⟩ = some .genehmigtDurchFristablauf
    ∧ genehmigung .vereinfacht (some ⟨2025, 3, 3⟩) none ⟨2025, 4, 14⟩ = some .laeuft
    ∧ genehmigung .vereinfacht (some ⟨2025, 3, 3⟩) none ⟨2025, 4, 15⟩ = some .genehmigtDurchFristablauf
    ∧ genehmigung .bebauungsplan (some ⟨2025, 3, 3⟩) none ⟨2025, 5, 27⟩ = some .genehmigtDurchFristablauf := by
  decide +kernel

/-- Versagung am letzten Tag wirkt; danach ist offen, ob sie die Fiktion noch aufhebt. Ein am Sonntag endendes Fristende
    lässt den Montag offen. -/
example : genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) (some ⟨2025, 5, 26⟩) ⟨2025, 6, 2⟩ = some .versagt
    ∧ genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) (some ⟨2025, 5, 27⟩) ⟨2025, 6, 2⟩ = some .offen
    ∧ genehmigung .widmungsplan (some ⟨2025, 3, 2⟩) none ⟨2025, 5, 26⟩ = some .offen
    ∧ genehmigung .widmungsplan none none ⟨2026, 1, 5⟩ = some .fristNichtBegonnen
    ∧ genehmigung .widmungsplan (some ⟨2024, 6, 3⟩) none ⟨2025, 4, 1⟩ = some .laeuft
    ∧ genehmigung .widmungsplan (some ⟨2024, 6, 3⟩) none ⟨2025, 4, 2⟩ = some .genehmigtDurchFristablauf
    ∧ genehmigung .widmungsplan (some ⟨2024, 6, 3⟩) none ⟨2025, 1, 6⟩ = none
    ∧ genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) (some ⟨2025, 6, 3⟩) ⟨2025, 6, 2⟩ = none
    ∧ genehmigung .widmungsplan (some ⟨2025, 3, 3⟩) none ⟨2025, 3, 2⟩ = some .fristNichtBegonnen := by
  decide +kernel

/-! ## Versagungsgründe (§ 42a Abs 3) und Stellungnahmen (Abs 4 und 5) -/

/-- § 42a Abs 3: die fünf Gründe und der Schlussteil. -/
structure Gruende where
  /-- Z 1: rechtswidrig, Widerspruch zu Landesraumordnungsplan, Entwicklungsprogramm oder Entwicklungskonzept. -/
  rechtswidrig : Wertung := .offen
  /-- Z 2: verletzt überörtliche Interessen. -/
  ueberoertlich : Wertung := .offen
  /-- Schlussteil: Der Erhalt der betroffenen Arten oder Lebensräume ist schon bisher nicht gewährleistet. -/
  erhaltNichtGewaehrleistet : Wertung := .offen
  /-- Stützt sich Z 2 nur auf den Schutz von Arten und Lebensräumen (nicht etwa auf das Landschaftsbild)? -/
  nurArtenschutz : Wertung := .offen
  /-- Z 3. -/
  entwicklung : Wertung := .offen
  /-- Z 4: Haushalt oder Aufgaben der Gemeinde gefährdet. -/
  finanzen : Wertung := .offen
  /-- Z 5: ausschließlich zur nachträglichen Grundlage für nicht konsensgemäß Errichtetes. -/
  nurNachtraeglich : Wertung := .offen

/-- Z 2 mit dem Schlussteil. Dem Wortlaut nach entfällt die ganze Z 2; ob das auch gilt, wenn sie auf anderes als den
    Artenschutz gestützt ist (Landschaftsbild), ist offen (Lesart). -/
def z2 (g : Gruende) : Wertung :=
  g.ueberoertlich.und (g.erhaltNichtGewaehrleistet.und (match g.nurArtenschutz with | .ja => .ja | _ => .offen)).nicht

/-- § 42a Abs 3: Ist die Genehmigung zu versagen? -/
def versagen (tag : Datum) (g : Gruende) : Option Wertung :=
  seit2025 tag <| g.rechtswidrig.oder ((z2 g).oder (g.entwicklung.oder (g.finanzen.oder g.nurNachtraeglich)))

/-- Stützt sich Z 2 nur auf den Artenschutz und ist der Schutz schon bisher nicht gewährleistet, trägt sie nicht. -/
theorem z2_entfaellt_ohne_schutz (g : Gruende) (h : g.erhaltNichtGewaehrleistet = .ja) (ha : g.nurArtenschutz = .ja) :
    z2 g = .nein := by
  unfold z2; rw [h, ha]; cases g.ueberoertlich <;> rfl

example : versagen ab2025 ⟨.nein, .ja, .ja, .ja, .nein, .nein, .nein⟩ = some .nein
    ∧ versagen ab2025 ⟨.nein, .ja, .ja, .nein, .nein, .nein, .nein⟩ = some .offen
    ∧ versagen ab2025 ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = some .ja
    ∧ versagen ab2025 ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩ = some .ja
    ∧ versagen ab2025 ⟨.nein, .ja, .offen, .ja, .nein, .nein, .nein⟩ = some .offen
    ∧ versagen ⟨2025, 1, 6⟩ ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ = none := by decide +kernel

/-- § 42a Abs 4 und 5 (ebenso § 48a Abs 4 und 5): Ist eine Stellungnahme bei der Versagung zu berücksichtigen? Entweder ist sie
    fristgerecht eingelangt oder ihr ist eine Gefährdung von Leib, Leben und Gesundheit zu entnehmen. Abs 4 nennt daneben die
    Unterlagen, die dem Gemeinderat beim Beschluss vorlagen; ob das eine verspätete Stellungnahme erfasst, ist `offen` (Lesart). -/
def stellungnahmeBeruecksichtigt (tag : Datum) (fristgerecht gefahrLeibLeben demGemeinderatVorgelegen : Wertung) : Option Wertung :=
  seit2025 tag ((fristgerecht.oder gefahrLeibLeben).oder (demGemeinderatVorgelegen.und .offen))

example : stellungnahmeBeruecksichtigt ab2025 .nein .ja .nein = some .ja ∧ stellungnahmeBeruecksichtigt ab2025 .nein .nein .nein = some .nein
    ∧ stellungnahmeBeruecksichtigt ab2025 .nein .nein .ja = some .offen
    ∧ stellungnahmeBeruecksichtigt ab2025 .ja .nein .nein = some .ja := by decide +kernel

/-! ## § 43: Wann darf, wann muss der Flächenwidmungsplan geändert werden? -/

/-- Ergebnis der Änderungsprüfung. -/
inductive Aenderung where
  /-- § 43 Abs 1: ist abzuändern. -/
  | muss
  /-- § 43 Abs 2: darf abgeändert werden. -/
  | darf
  /-- § 43 Abs 2: darf nicht abgeändert werden. -/
  | darfNicht
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 2 ohne die Sperre. Ist offen, ob ein Anlass des Abs 1 besteht, bleibt das Ergebnis offen. -/
def aenderungNach43 (notwendig wesentlichNeu oekRechtskraeftig oekUmsetzung : Wertung) : Aenderung :=
  match notwendig with
  | .ja => .muss
  | .offen => .offen
  | .nein =>
    match wesentlichNeu.oder (oekRechtskraeftig.und oekUmsetzung) with
    | .ja => .darf
    | .nein => .darfNicht
    | .offen => .offen

/-- § 43 Abs 1 und 2 samt der Sperre des § 30 Abs 7 (`gesperrt`, siehe `Entwicklungskonzept.fwpGesperrt`). Treffen Pflicht zur
    Änderung und Sperre zusammen, ist das Ergebnis offen. -/
def aenderung (tag : Datum) (gesperrt notwendig wesentlichNeu oekRechtskraeftig oekUmsetzung : Wertung) : Option Aenderung :=
  seit2025 tag <|
  let a := aenderungNach43 notwendig wesentlichNeu oekRechtskraeftig oekUmsetzung
  match gesperrt, a with
  | .nein, a => a
  | _, .darfNicht => .darfNicht
  | .ja, .darf => .darfNicht
  | _, _ => .offen

/-- Ohne Anlass des Abs 1, ohne wesentliche neue Grundlagen und ohne Umsetzung eines Konzepts ist die Änderung verboten. -/
theorem widmungsaenderung_ohne_grund_verboten (o u : Wertung) (h : o.und u = .nein) :
    aenderungNach43 .nein .nein o u = .darfNicht := by
  simp only [aenderungNach43, h]; rfl

/-- Bei feststehender Sperre wird aus einem bloßen Dürfen ein Verbot. -/
example : aenderung ab2025 .ja .nein .ja .nein .nein = some .darfNicht ∧ aenderung ab2025 .nein .nein .ja .nein .nein = some .darf
    ∧ aenderung ab2025 .ja .ja .nein .nein .nein = some .offen ∧ aenderung ab2025 .offen .nein .ja .nein .nein = some .offen
    ∧ aenderung ab2025 .nein .nein .nein .nein .ja = some .darfNicht ∧ aenderung ab2025 .nein .nein .nein .ja .ja = some .darf
    ∧ aenderung ab2025 .nein .ja .nein .nein .nein = some .muss ∧ aenderung ab2025 .nein .offen .ja .nein .nein = some .offen
    ∧ aenderung ab2025 .nein .nein .offen .nein .nein = some .offen
    ∧ aenderung ⟨2025, 1, 6⟩ .nein .ja .nein .nein .nein = none := by decide +kernel

set_option maxRecDepth 100000 in
/-- Ränder: der Tag der Vorlage und der Genehmigung zählt, davor keine Antwort; zwei Wochen. -/
theorem widmungsverfahren_fristraender :
    maengelmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    maengelmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    maengelmeldungRechtzeitig ⟨2024, 12, 2⟩ ⟨2025, 1, 10⟩ = none ∧
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.BgldRPG.Widmungsverfahren

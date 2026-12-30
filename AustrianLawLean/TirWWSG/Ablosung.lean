import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol, Wald- und Weideservitutengesetz: Ablösung in Geld, Wert und Gegenleistung (§§ 18, 26, 27, 29)

Wald- und Weideservitutengesetz (Tirol), Wortlaut aus dem RIS, Fassung vom 30. Dezember 2026 (Gesetzesnummer 20000116),
CC BY 4.0.

§ 18 Abs 2: „Sie ist unzulässig, wenn hiedurch allgemeine Interessen der Landeskultur oder volkswirtschaftliche Interessen
verletzt oder der ordentliche Wirtschaftsbetrieb des berechtigten Gutes oder der Hauptwirtschaftsbetrieb des verpflichteten
Grundstückes gefährdet werden oder wenn sie übereinstimmend von Berechtigten und Verpflichteten abgelehnt wird.“ Abs 3: „Sie
ist insbesondere unzulässig, wenn a) dadurch die wirtschaftliche Abrundung des verpflichteten Grundstückes zerstört wird;
b) die Wertausgleichungen, z. B. bei Holzbeständen, sich derart hoch stellen, daß sie wirtschaftlich nicht tragbar wären.“

§ 26 Abs 1: „Die Ablösung von Nutzungsrechten ist in Geld nur dann und insoweit zulässig, als entweder“ a) das belastete
Grundstück dauernd außerstande ist, die Bezüge zu decken, und die Heranziehung eines bisher nicht belasteten Ersatzgrundstückes
unzulässig ist oder dem Berechtigten eine wesentliche Wirtschaftserschwerung bereiten würde; b) die Rechte für das berechtigte Gut
dauernd entbehrlich sind; oder c) das berechtigte Gut einen dauernden Ersatz gefunden hat.

§ 26 Abs 2: Ist die Unfähigkeit des belasteten Grundes, die Servitutsansprüche zu decken, ausschließlich auf Ursachen zurückzuführen,
die der Verpflichtete nicht verschuldet hat, z. B. auf Elementarereignisse, „so kann die Ablösung nicht begehrt werden.“

§ 27 Abs 2 Satz 1: „Als Wert gilt der Jahreswert der gebührenden Nutzungen unter Zugrundelegung der im Verkehr zwischen Ortsansässigen
üblichen Preise und Ansätze abzüglich des zur Ausübung erforderlichen Aufwandes, kapitalisiert nach einem Zinsfuß, der den herrschenden
allgemeinen wirtschaftlichen Verhältnissen entspricht.“

§ 29: Die Gegenleistungen der Berechtigten sind im Fall einer Ablösung „immer in Geld abzulösen“, wobei der Jahresbeitrag bzw. der
Jahreswert der Naturalleistungen „nach dem im § 27 Abs. 2 angeführten Zinsfuß zu kapitalisieren“ ist.

Fassung: § 18 (`LTI40020915`); § 26 (`LTI40020923`); § 27 (`LTI40020924`); § 29 (`LTI40020925`); Gesetzesnummer `20000116`.

## Geltungsbeginn

`zulaessigAm` antwortet ab dem 5. September 2007 (`none` davor), dem Beginn der modellierten Fassung von § 27 (`LTI40020924`). Die
übrigen Funktionen (`sperre18`, `zulaessig`, `wert`, `gegenleistungKapital`) haben kein Datum und gelten für die geltende Fassung. Die frühere
Fassung von § 27 (2001 bis 2007) enthält Abs 2 Satz 2 (abweichende wertbestimmende Kriterien) noch nicht und ist nicht modelliert.

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 nach ‚Wald- und Weideservitutengesetz‘ (Justiz, VwGH, VfGH, LVwG ab 2014), zu §§ 27 und 29 eigens
nur Justiz und VwGH, zu § 26 nicht eigens. Die Trefferlisten sind nicht vollständig ausgewertet; gelesen sind nur die folgenden
Entscheidungen.

* VwGH Ro 2022/07/0012 (21. Dezember 2023), Entscheidungstext: Die drei Fälle des § 26 Abs 1 sind Alternativen; lit a und lit b dürfen
  nicht vermengt werden, weil sie verschiedene Folgen haben, und § 26 Abs 2 ist beim Fall der lit a zu beachten. Die Nichtausübung
  lässt die Rechte nicht erlöschen (§ 2 Abs 2). Die Aufhebung erging, weil das Verwaltungsgericht die dauernde Entbehrlichkeit (lit b)
  aus der Veränderung des belasteten Grundes abgeleitet hatte, statt sie an der Regulierungsurkunde, ihrer Zweckbestimmung und den
  seither eingetretenen Änderungen zu messen. Kein Rechtssatz.
* VwGH Ra 2026/07/0127 (21. September 2026): Revision zurückgewiesen; es ging um das Erlöschen nach § 4 Abs 4, nicht um die Ablösung.
  Dass § 27 Abs 2 nicht auf den Verkehrswert des belasteten Grundes abstellt, steht in der wiedergegebenen Begründung des
  Verwaltungsgerichts, nicht in eigenen Erwägungen des VwGH.
* OGH 5 Ob 81/25k (5. August 2025), Entscheidungstext: Grundbuchssache über die Löschung von Weidedienstbarkeiten; die modellierten
  Paragraphen sind nicht betroffen.
* OGH 4 Ob 528/78 (Ersitzung eines Holzbringungsrechts) und 4 Ob 609/75: nicht die Ablösung.

Die dauernde Entbehrlichkeit (lit b) und die Zweckbestimmung der Urkunde sind deshalb Eingaben, nicht berechnet (siehe Annahmen).

## Annahmen

* Der Zinsfuß ist keine Zahl des Gesetzes: er ist eine Eingabe in Hundertstelprozent (400 entspricht 4 Prozent). Das Modell
  rechnet nicht mit einem bestimmten Satz.
* § 29 wird als gleiche Kapitalisierung wie § 27 Abs 2 gelesen (Lesart: der Verweis „im § 27 Abs. 2 angeführten Zinsfuß“).
* Rundung ist im Gesetz nicht geregelt: geht die Division nicht auf, ist das Ergebnis `none`.
* Die dauernde Entbehrlichkeit (§ 26 Abs 1 lit b) wird nach VwGH Ro 2022/07/0012 an der Urkunde und an späteren Veränderungen
  gemessen; das Modell nimmt sie als Eingabe ohne diese Prüfung.

## Befunde

* **Ausschließlich unverschuldete Ursachen nehmen nur lit a weg** (`ausschluss_26_2`): Stehen lit b oder c im Raum, bleibt die
  Ablösung offen (`ohne_ausschluss_bei_b`). Eine feststehende Sperre schlägt alles (`sperre_schlaegt_durch`).
* **Ohne einen der Fälle des § 26 Abs 1 ist die Antwort `nein`** (`ohne_fall_nein`); `ja` antwortet das Modell nie
  (`tirwwsg_zulaessig_nie_ja`).
* **Bei 4 Prozent ist der Wert das 25-fache des Reinertrags** (`wert_beispiel`); übersteigt der Aufwand den Jahreswert, gibt es keinen
  Wert (`wert_none_bei_aufwand`).

## Nicht modelliert

* § 26 Abs 1 lit a, zweiter Teil: Ersatzgrundstück und Wirtschaftserschwerung (Sachverhaltswertung, im Modell nicht eigens
  eingegeben; lit a ist insgesamt eine Wertung).
* § 18 Abs 1 (Formen der Ablösung) und Abs 4: Liegt kein Hindernis vor, „können“ die Nutzungsrechte auch nur teilweise abgelöst
  und die Reste reguliert werden (Ermessen); das Modell gilt nur für die vollständige Ablösung. Ob die Hindernisse des § 18
  vorliegen, sind Wertungen; `sperre18` verknüpft sie nur.
* § 29 (Geldentwertung seit 1914): der Jahresbeitrag ist eine Eingabe, die Aufwertung ist nicht gerechnet (siehe `gegenleistungKapital`).
* § 27 Abs 1 (Ablösungsbetrag nach dem Wert, wenn keine Einigung zustande kommt) und die Gutachtenfrage (§ 27 Abs 2 Satz 2:
  abweichende wertbestimmende Kriterien).
* § 26 Abs 2 schließt nur das Begehren aus; eine Ablösung von Amts wegen ist nicht modelliert.
* § 30 (Gewerbeholz, freies Ermessen; das Modell gilt nicht für Gewerbeholz) und die übrigen Bestimmungen der Ablösung und Neuregulierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 Abs 2 und 3, 26, 27 Abs 2 und 29 Wald- und Weideservitutengesetz (Tirol): Ablösung in Geld, Wert und Gegenleistung | `ohne_fall_nein`, `sperre_schlaegt_durch`

namespace AustrianLawLean.TirWWSG.Ablosung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-- Die Hindernisse des § 18 Abs 2 und 3, jeweils eine Wertung. -/
structure Sperrgruende where
  /-- Abs 2: allgemeine Interessen der Landeskultur werden verletzt. -/
  landeskultur : Wertung
  /-- Abs 2: volkswirtschaftliche Interessen werden verletzt. -/
  volkswirtschaft : Wertung
  /-- Abs 2: der ordentliche Wirtschaftsbetrieb des berechtigten Gutes wird gefährdet. -/
  berechtigtesGut : Wertung
  /-- Abs 2: der Hauptwirtschaftsbetrieb des verpflichteten Grundstückes wird gefährdet. -/
  verpflichtetesGrundstueck : Wertung
  /-- Abs 2: Berechtigte und Verpflichtete lehnen die Ablösung übereinstimmend ab. -/
  uebereinstimmendAbgelehnt : Wertung
  /-- Abs 3 lit a: die wirtschaftliche Abrundung des verpflichteten Grundstückes wird zerstört. -/
  abrundung : Wertung
  /-- Abs 3 lit b: die Wertausgleichungen wären wirtschaftlich nicht tragbar. -/
  wertausgleichung : Wertung

/-- § 18 Abs 2 und 3: Die Ablösung ist unzulässig, sobald ein Hindernis vorliegt. Abs 3 nennt mit „insbesondere“ nur Beispiele,
deshalb folgt aus lauter `nein` keine Zulässigkeit (die Funktion sagt nur: keine der genannten Sperren). @key p18/abs2
@key p18/abs3 -/
def sperre18 (g : Sperrgruende) : Wertung :=
  oder g.landeskultur (oder g.volkswirtschaft (oder g.berechtigtesGut (oder g.verpflichtetesGrundstueck
    (oder g.uebereinstimmendAbgelehnt (oder g.abrundung g.wertausgleichung)))))


/-- Ab diesem Tag antwortet das Modell (Fassung von § 27 seit 5. September 2007).
@nicht-modelliert p18/abs1: Formen der Ablösung (Grund, Anteilsrechte, Kapital); Gegenstand hier ist nur die Ablösung in Geld.
@nicht-modelliert p18/abs4: Teilablösung mit Regulierung der Reste; Ermessen („können“).
@nicht-modelliert p27/abs1: Ablösungsbetrag nach dem Wert, wenn keine Einigung zustande kommt; Gutachten, keine Zahl im Gesetz. -/
def modellBeginn : Datum := ⟨2007, 9, 5⟩

/-- Die drei Fälle des § 26 Abs 1 (a, b, c), jeweils eine Wertung. -/
structure Fall where
  /-- lit a: das belastete Grundstück ist dauernd außerstande, die Bezüge zu decken, und ein Ersatzgrundstück kommt nicht in Betracht. -/
  a : Wertung
  /-- lit b: die Rechte sind für das berechtigte Gut dauernd entbehrlich. -/
  b : Wertung
  /-- lit c: das berechtigte Gut hat einen dauernden Ersatz gefunden, so daß es die Rechte nicht mehr benötigt. -/
  c : Wertung

/-- § 26 Abs 1: Die Ablösung in Geld ist nur zulässig, „als entweder“ einer der Fälle a bis c zutrifft. „Nur dann“ nennt eine notwendige
Bedingung: Das Ergebnis ist `nein`, wenn alle drei `nein` sind, sonst `offen`; ein Ja allein macht nichts sicher. @key p26/abs1 -/
def notwendig (f : Fall) : Wertung :=
  if oder f.a (oder f.b f.c) = .nein then .nein else .offen

/-- § 26 Abs 1: Die Voraussetzungen sind nur notwendig, deshalb wird nie `ja` daraus. @key p26/abs1 -/
theorem notwendig_nie_ja_26 (f : Fall) : notwendig f ≠ .ja := by
  unfold notwendig; split <;> decide

/-- Verknüpfung nach Kleene: Ist `und x y` ja, dann ist auch `y` ja. -/
theorem und_ja_rechts_26 (x y : Wertung) (h : und x y = .ja) : y = .ja := by
  revert h; cases x <;> cases y <;> decide

/-- § 18 Abs 2 und 3 und § 26 Abs 2 als Eingaben. `sperre`: eine Sperre des § 18 Abs 2 oder 3 (Landeskultur, volkswirtschaftliche
Interessen, Gefährdung des Betriebes, übereinstimmende Ablehnung, Abrundung, untragbare Wertausgleichung) liegt vor (`sperre18`). `s`: § 26 Abs 2, die
Unfähigkeit des Grundes ist ausschließlich unverschuldet verursacht. § 26 Abs 2 nimmt nur den Fall der lit a (`f.a`) weg; die Fälle b
und c bleiben (Lesart nach VwGH Ro 2022/07/0012: Alternativen). @key p26/abs2 -/
def zulaessig (sperre s : Wertung) (f : Fall) : Wertung :=
  und (nicht sperre) (notwendig { f with a := und f.a (nicht s) })

/-- § 26 Abs 2: Trifft nur lit a zu und ist die Unfähigkeit feststehend ausschließlich unverschuldet, ist die Ablösung nicht begehrbar.
@key p26/abs2 -/
theorem ausschluss_26_2 : zulaessig .nein .ja ⟨.ja, .nein, .nein⟩ = .nein := rfl

/-- § 26 Abs 2 gilt nicht für die Fälle b und c: Mit lit b bleibt die Ablösung offen, auch wenn daneben lit a gegeben ist.
@key p26/abs2 -/
theorem ohne_ausschluss_bei_b :
    zulaessig .nein .ja ⟨.nein, .ja, .nein⟩ = .offen ∧ zulaessig .nein .ja ⟨.ja, .ja, .nein⟩ = .offen := ⟨rfl, rfl⟩

/-- § 18 Abs 2: Eine feststehende Sperre ist `nein`, gleich was sonst gilt. -/
theorem sperre_schlaegt_durch (s : Wertung) (f : Fall) : zulaessig .ja s f = .nein := by
  unfold zulaessig
  generalize notwendig { f with a := und f.a (nicht s) } = y
  cases y <;> rfl

/-- § 18 Abs 2 und 3: Jedes Hindernis einzeln sperrt; liegt keines vor, sperrt § 18 nicht; offen bleibt offen. @key p18/abs3 -/
theorem tir_sperre18_je_hindernis :
    sperre18 ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .ja ∧ sperre18 ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .ja ∧
    sperre18 ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧ sperre18 ⟨.nein, .nein, .nein, .ja, .nein, .nein, .nein⟩ = .ja ∧
    sperre18 ⟨.nein, .nein, .nein, .nein, .ja, .nein, .nein⟩ = .ja ∧ sperre18 ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩ = .ja ∧
    sperre18 ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩ = .ja ∧ sperre18 ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
    sperre18 ⟨.nein, .nein, .nein, .nein, .nein, .nein, .offen⟩ = .offen := by
  decide

/-- § 18 Abs 3 lit a mit § 26 Abs 1: Die zerstörte Abrundung schlägt auch einen zutreffenden Fall des § 26 Abs 1. -/
example : zulaessig (sperre18 ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩) .nein ⟨.ja, .nein, .nein⟩ = .nein := by
  decide

/-- § 26 Abs 1: Trifft keiner der drei Fälle zu, ist die Antwort `nein`. @key p26/abs1 -/
theorem ohne_fall_nein (sp s : Wertung) : zulaessig sp s ⟨.nein, .nein, .nein⟩ = .nein := by
  cases sp <;> cases s <;> rfl

/-- Das Modell antwortet nie `ja`: § 26 Abs 1 nennt nur notwendige Voraussetzungen. @key p26/abs1 -/
theorem tirwwsg_zulaessig_nie_ja (sp s : Wertung) (f : Fall) : zulaessig sp s f ≠ .ja := by
  intro h
  exact notwendig_nie_ja_26 _ (und_ja_rechts_26 _ _ h)

/-- § 27 Abs 2: Der Wert in Cent ist der Jahreswert `j` abzüglich des Aufwandes `a`, kapitalisiert nach dem Zinsfuß `z` in
Hundertstelprozent (400 für 4 Prozent): `(j - a) · 10000 / z`. Das Ergebnis ist `none`, wenn der Aufwand den Jahreswert übersteigt
oder wenn die Division nicht aufgeht (Rundung ist im Gesetz nicht geregelt) oder der Zinsfuß null ist. @key p27/abs2 -/
def wert (j a z : Nat) : Option Nat :=
  if z = 0 ∨ a > j then none
  else if ((j - a) * 10000) % z = 0 then some ((j - a) * 10000 / z) else none

/-- Beispiel: Ein Jahreswert von 1 000 Euro (100 000 Cent) abzüglich 200 Euro Aufwand ergibt 800 Euro; bei vier Prozent sind das 20 000 Euro. -/
example : wert 100000 20000 400 = some 2000000 := by decide

/-- Beispiel: Aufwand über dem Jahreswert ergibt keinen Wert, und ein Zinsfuß von null ergibt keinen. -/
example : wert 100 200 400 = none ∧ wert 100000 0 0 = none := by decide

/-- § 29: Die Gegenleistung wird mit demselben Zinsfuß kapitalisiert (Lesart, siehe Annahmen). Ohne Aufwand. Der Jahresbeitrag ist der
aufgewertete Betrag (Eingabe): die Aufwertung „unter Berücksichtigung der Geldentwertung seit 1914“ ist nicht gerechnet, der Nennbetrag
allein ergibt also nicht die Gegenleistung. @key p29 -/
def gegenleistungKapital (jahresbeitrag z : Nat) : Option Nat := wert jahresbeitrag 0 z

/-- § 27 Abs 2: Übersteigt der Aufwand den Jahreswert, gibt das Modell keinen Wert an (ausgewiesen: folgt aus der Definition). -/
theorem wert_none_bei_aufwand (j a z : Nat) (h : j < a) : wert j a z = none := by
  simp [wert, h]

/-- Bei vier Prozent ist das Kapital das 25-fache des Nettojahreswerts, ohne Rest. -/
theorem wert_beispiel (j a : Nat) (h : a ≤ j) : wert j a 400 = some ((j - a) * 25) := by
  unfold wert
  have hz : ¬ (400 = 0 ∨ a > j) := by omega
  simp only [hz, ite_false]
  have hm : ((j - a) * 10000) % 400 = 0 := by omega
  simp only [hm, ite_true]
  congr 1
  omega

/-- Vor dem 5. September 2007 antwortet das Modell nicht (`none`). -/
def zulaessigAm (stichtag : Datum) (sp s : Wertung) (f : Fall) : Option Wertung :=
  if Datum.lt stichtag modellBeginn then none else some (zulaessig sp s f)

example : zulaessigAm ⟨2007, 9, 4⟩ .nein .nein ⟨.ja, .nein, .nein⟩ = none ∧
    zulaessigAm ⟨2007, 9, 5⟩ .nein .nein ⟨.ja, .nein, .nein⟩ = some .offen := by decide

end AustrianLawLean.TirWWSG.Ablosung

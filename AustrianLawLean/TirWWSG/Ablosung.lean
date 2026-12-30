import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol, Wald- und Weideservitutengesetz: Ablösung in Geld, Wert und Gegenleistung (§§ 26, 27, 29)

Wald- und Weideservitutengesetz (Tirol), Wortlaut aus dem RIS, Fassung vom 30. Dezember 2026 (Gesetzesnummer 20000116),
CC BY 4.0.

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

Fassung: § 26 (`LTI40020923`); § 27 (`LTI40020924`); § 29 (`LTI40020925`); Gesetzesnummer `20000116`.

## Geltungsbeginn

Das Modell antwortet ab dem 5. September 2007 (`none` davor), der Fassung von § 27 (`LTI40020924`, seit 5. September 2007). Die
Fassung von 2001 bis 2007 ist nicht verglichen und nicht modelliert. § 26 und § 29 gelten seit 1952 in der
Fassung dieses Volltexts; für sie ist das Datum des Modells ebenfalls der 5. September 2007.

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 (Justiz, VwGH, VfGH und LVwG nach ‚Wald- und Weideservitutengesetz‘ mit den Paragraphen 26, 27 und 29;
die Trefferliste ist nicht vollständig ausgewertet, nur die folgenden Entscheidungen sind gelesen).

* VwGH Ro 2022/07/0012 (21. Dezember 2023), Entscheidungstext: Aufhebung, weil das Verwaltungsgericht die dauernde Entbehrlichkeit nach
  § 26 Abs 1 lit b nicht an der Regulierungsurkunde, ihrer Zweckbestimmung und den seither eingetretenen Veränderungen geprüft hatte.
  Der Sachverhalt gibt die Auffassung der Behörde wieder, bei erfülltem lit b scheide § 26 Abs 2 aus; der VwGH verwirft das nicht
  ausdrücklich. Kein Rechtssatz, Entscheidungstext.
* VwGH Ra 2026/07/0127 (21. September 2026): Revision zurückgewiesen. Nach der Begründung ist der Wert des Nutzungsrechts nach § 27 Abs 2
  der Jahreswert, nicht der Verkehrswert des belasteten Grundes; abweichende Kriterien heben den Wert nicht durch eine Umwidmung. Kein
  Rechtssatz, Bestätigung des Wortlauts.
* OGH 5 Ob 81/25k (5. August 2025), Entscheidungstext: Abgrenzung der Nutzungsrechte nach § 1 WWSG und Zuständigkeit der Agrarbehörde nach
  § 38 Abs 2 WWSG; die modellierten Paragraphen sind nicht betroffen.
* OGH 4 Ob 528/78 und 4 Ob 609/75: Ersitzung von Waldgrund unter dem WWSG; nicht die Ablösung.

Die dauernde Entbehrlichkeit (lit b) und die Zweckbestimmung der Urkunde sind deshalb Eingaben, nicht berechnet (siehe Annahmen).

## Annahmen

* Der Zinsfuß ist keine Zahl des Gesetzes: er ist eine Eingabe in Hundertstelprozent (400 entspricht 4 Prozent). Das Modell
  rechnet nicht mit einem bestimmten Satz.
* § 29 wird als gleiche Kapitalisierung wie § 27 Abs 2 gelesen (Lesart: der Verweis „im § 27 Abs. 2 angeführten Zinsfuß“).
* Rundung ist im Gesetz nicht geregelt: geht die Division nicht auf, ist das Ergebnis `none`.
* Die dauernde Entbehrlichkeit (§ 26 Abs 1 lit b) wird nach VwGH Ro 2022/07/0012 an der Urkunde und an späteren Veränderungen
  gemessen; das Modell nimmt sie als Eingabe ohne diese Prüfung.

## Befunde

* **Ausschließlich unverschuldete Ursachen sperren die Ablösung nur bei lit a, und nur, wenn sie feststehen** (`ausschluss_26_2`,
  `ohne_ausschluss_bei_b`). Eine feststehende Sperre des § 18 Abs 2 schlägt alles (`sperre_schlaegt_durch`).
* **Die Ablösung in Geld ist nie ohne die Voraussetzungen des § 26 Abs 1 ‚ja‘** (`tirwwsg_zulaessig_nie_ja`): die drei Fälle sind notwendig.
* **Der Wert ist der kapitalisierte Reinertrag** (`wert_beispiel`): Aufwand über dem Jahreswert ergibt keinen Wert (`none`).

## Nicht modelliert

* § 26 Abs 1 lit a, zweiter Teil: Ersatzgrundstück und Wirtschaftserschwerung (Sachverhaltswertung, im Modell nicht eigens
  eingegeben; lit a ist insgesamt eine Wertung).
* § 18 Abs 2 und 3 nur als Eingabe `sperre` (Landeskultur, volkswirtschaftliche Interessen, Gefährdung, übereinstimmende Ablehnung,
  Abrundung, untragbare Wertausgleichung); die Einzelfälle sind nicht gerechnet. § 18 Abs 4 (teilweise Ablösung und Neuregulierung
  der Reste) ist nicht modelliert, daher gilt das Modell nur für die vollständige Ablösung.
* § 29 (Geldentwertung seit 1914): der Jahresbeitrag ist eine Eingabe, die Aufwertung ist nicht gerechnet (siehe `gegenleistungKapital`).
* § 27 Abs 1 (Ablösungsbetrag nach dem Wert, wenn keine Einigung zustande kommt) und die Gutachtenfrage (§ 27 Abs 2 Satz 2:
  abweichende wertbestimmende Kriterien).
* § 30 (Gewerbeholz, freies Ermessen) und die übrigen Bestimmungen der Ablösung und Neuregulierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 27 Abs 2 und 29 Wald- und Weideservitutengesetz (Tirol): Ablösung in Geld, Wert und Gegenleistung | `wert_beispiel`, `ausschluss_26_2`

namespace AustrianLawLean.TirWWSG.Ablosung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-- Ab diesem Tag antwortet das Modell (Fassung von § 27 seit 5. September 2007).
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
Interessen, Gefährdung des Betriebes, übereinstimmende Ablehnung, Abrundung, untragbare Wertausgleichung) liegt vor. `s`: § 26 Abs 2, die
Unfähigkeit des Grundes ist ausschließlich unverschuldet verursacht. Die Ausschlussregel des § 26 Abs 2 greift nur bei lit a, der
Unfähigkeit des Grundes zur Deckung (`f.a`). Ergebnis `nein` nur, wenn eine Sperre oder der Ausschluss feststeht; sonst bleibt es offen
oder folgt aus § 26 Abs 1. @key p26/abs2 -/
def zulaessig (sperre s : Wertung) (f : Fall) : Wertung :=
  und (nicht (und s f.a)) (und (nicht sperre) (notwendig f))

/-- § 26 Abs 2: Feststehend ausschließlich unverschuldete Unfähigkeit bei lit a: die Ablösung ist nicht begehrbar (`nein`), gleich
welche Fälle b und c stehen. @key p26/abs2 -/
theorem ausschluss_26_2 (b c : Wertung) : zulaessig .nein .ja ⟨.ja, b, c⟩ = .nein := rfl

/-- § 26 Abs 2 gilt nicht für die Fälle b und c: Ist nur lit b gegeben, bleibt die Ablösung offen. @key p26/abs2 -/
theorem ohne_ausschluss_bei_b : zulaessig .nein .ja ⟨.nein, .ja, .nein⟩ = .offen := rfl

/-- § 18 Abs 2: Feststehende Sperre ist `nein`, auch wenn alle übrigen Voraussetzungen erfüllt sind. -/
theorem sperre_schlaegt_durch : zulaessig .ja .nein ⟨.ja, .ja, .ja⟩ = .nein := rfl

/-- § 26 Abs 1 und 2: Die Ablösung ist nie ohne Prüfung ‚ja‘. @key p26/abs1 -/
theorem tirwwsg_zulaessig_nie_ja (sp s : Wertung) (f : Fall) : zulaessig sp s f ≠ .ja := by
  intro h
  exact notwendig_nie_ja_26 f (und_ja_rechts_26 _ _ (und_ja_rechts_26 _ _ h))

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

/-- Der Wert ist der kapitalisierte Reinertrag; bei vier Prozent ist das Kapital das 25-fache des Nettojahreswerts, ohne Rest. -/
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

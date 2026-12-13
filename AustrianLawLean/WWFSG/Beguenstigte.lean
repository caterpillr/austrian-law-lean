import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Geförderte Wiener Wohnung: Wer ist begünstigt? (§ 11 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 11 (`LWI40017123`, in Kraft seit 1. Jänner 2025) und
§ 2 Z 14 (`LWI40017738`, Begriff Einkommen, nicht modelliert).

Zitate:
* **§ 11 Abs 1 WWFSG:** „Geförderte Wohnungen dürfen nur von begünstigten Personen in Benützung genommen werden.
  Begünstigt ist eine Person, 1. welche die erweisliche oder aus den Umständen hervorgehende Absicht hat,
  ausschließlich die geförderte Wohnung zur Befriedigung ihres dringenden Wohnbedürfnisses regelmäßig zu verwenden und
  2. deren jährliches Einkommen (Haushaltseinkommen) das höchstzulässige Jahreseinkommen nicht übersteigt. Natürliche
  Personen haben anlässlich des Erwerbs des Verfügungsrechtes an der Wohnung, spätestens aber zum Zeitpunkt des
  tatsächlichen Bezuges zum Kreis der begünstigten Personen zu gehören.“
* **§ 11 Abs 2 WWFSG:** „Das höchstzulässige Jahreseinkommen im Sinne des Abs. 1 Z 2 beträgt grundsätzlich bei einer
  Haushaltsgröße von 1 Person 25 500 Euro 2 Personen 38 000 Euro 3 Personen 43 000 Euro 4 Personen 48 000 Euro für jede
  weitere Person erhöht sich das höchstzulässige Jahreseinkommen um jeweils 2 800 Euro Diese Beträge vermindern oder
  erhöhen sich erstmals ab dem 1.1.2006 in dem Maß, das sich aus dem Verhältnis des vom Österreichischen Statistischen
  Zentralamt verlautbarten Verbraucherpreisindex 1996 oder des an seine Stelle tretenden Index für Juni des laufenden
  Jahres, beginnend mit 2005, zum Indexwert für Juni 2004 ergibt. Bei der Neuberechnung ist kaufmännisch auf durch zehn
  teilbare Eurobeträge zu runden. Die so veränderten Beträge gelten ab 1. Jänner des folgenden Jahres.“
* **§ 11 Abs 3 WWFSG:** „Das jährliche Haushaltseinkommen darf bei geförderten Mietwohnungen 140 vH des gemäß Abs. 2
  höchstzulässigen Jahreseinkommens betragen, bei geförderten Eigentumswohnungen, Eigenheimen und Kleingartenwohnhäusern
  160 vH.“
* **§ 11 Abs 5 WWFSG:** „Die im Abs. 2 und 3 genannten Einkommensgrenzen gelten nicht für eine von der Stadt Wien
  zugewiesene Wohnung, die eine geringere Anzahl an Wohnräumen und eine geringere Wohnnutzfläche aufweist als die
  bisherige Wohnung oder die bezogen auf die Kostenbelastung pro Quadratmeter Nutzfläche teurer ist als die bisherige
  Wohnung. Die Vergabe der bisherigen Wohnung erfolgt durch die Stadt Wien.“
* **§ 11 Abs 6 WWFSG:** „Die Bestimmungen über begünstigte Personen gelten nicht für Geschäftsräume.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Abs 4 ist durch LGBl. Nr. 42/2024
entfallen (kein Gegenstand dieses Moduls).

## Was modelliert ist

* **Höchstzulässiges Jahreseinkommen** nach Haushaltsgröße (`grenzeAbs2`): die Grundbeträge des Abs 2 Satz 1, bei mehr als
  vier Personen 2 800 Euro je weitere Person.
* **Aufwertung nach dem Verbraucherpreisindex** (`aufgewertet`, `indexJahr`): Verhältnis des Indexwerts Juni des
  Bezugsjahres zum Indexwert Juni 2004, kaufmännisch gerundet auf durch zehn teilbare Eurobeträge, erstmals ab
  1. Jänner 2006 (Bezugsjahr 2005).
* **Grenze je Wohnform** (`hoechstzulaessig`, `Wohnform`): 140 vH bei Mietwohnungen, 160 vH bei Eigentumswohnungen,
  Eigenheimen und Kleingartenwohnhäusern (Abs 3); für Geschäftsräume gibt es keine Grenze (Abs 6).
* **Ausnahme für zugewiesene Wohnungen** (`Zuweisung.ausnahme`, Abs 5).
* **Prüfung** (`pruefen`): Ergebnis mit eigenem Ausgang für die offene Wertung der Absicht, die Wohnung zur
  Befriedigung des dringenden Wohnbedürfnisses zu verwenden (Abs 1 Z 1), Sicht `Ergebnis.beguenstigtW` als `Wertung`.

## Rechtsprechung

Abgefragt (RIS, Justiz, VwGH, Landesverwaltungsgerichte): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989 §11`
beim VwGH 3 Rechtssätze, bei der Justiz keine; Suchwort „WWFSG“ bei der Justiz nur Treffer ohne Bezug zum Gesetz. Die
Rechtssätze des VwGH 2006/05/0120 (ECLI:AT:VWGH:2008:2006050120.X01) und 2008/05/0054
(ECLI:AT:VWGH:2010:2008050054.X01, X02) betreffen den Mindesteinkommens-Test des früheren Abs 4 und den Begriff
„Einkommen“ nach § 2 Z 14; Abs 4 ist entfallen. Zu Abs 2, 3 und 5 in der geltenden Fassung hat die Abfrage keinen
Rechtssatz ergeben. Der Begriff des Einkommens (§ 2 Z 14; nach VwGH 2006/05/0120 etwa zählen Sozialhilfeleistungen nicht
dazu) ist hier ein Eingabewert in Cent und nicht modelliert.

## Befunde

* **Mehr Preisauftrieb, nie eine niedrigere Grenze** (`aufwerten_mono`, `grenze_mono_index`): Bei gleichem Indexwert
  Juni 2004 und höherem Indexwert Juni des Bezugsjahres sinkt kein Betrag des Abs 2 und damit keine Einkommensgrenze.
* **Die Aufwertung ist neutral, wenn der Index gleich bleibt** (`aufwerten_neutral`): Mit gleichem Zähler und Nenner
  bleiben die Grundbeträge des Abs 2 unverändert.
* **Einzelrundung oder Summenrundung** (`lesart_summe_unterscheidet_sich`): Rundet man jeden Betrag einzeln (Lesart des
  Moduls) oder erst die Summe, kommt bei bestimmten Indexwerten bei fünf Personen eine andere Grenze heraus; das Gesetz sagt
  nur „Diese Beträge“ und „bei der Neuberechnung“ (siehe Lesarten).
* **Die Grenzen sind ganze Zehn-Euro-Beträge** (`grenzeAbs2_zehn_euro`, `hoechstzulaessig_ohne_rest`): Auch nach dem
  Aufschlag von 40 oder 60 vH ist die Grenze kein gebrochener Betrag (140 vH und 160 vH eines Vielfachen von zehn Euro sind
  glatt).
* **Genau an der Grenze begünstigt** (`grenze_beidseitig`): Ein Haushaltseinkommen genau in Höhe der Grenze erfüllt
  Abs 1 Z 2 („nicht übersteigt“), ein Cent mehr nicht.
* **Feststehend schlägt offen** (`ueber_grenze_schlaegt_offen`): Liegt das Einkommen über der Grenze, ist das Ergebnis
  `einkommenUeberGrenze`, auch wenn die Absicht (Abs 1 Z 1) offen ist.
* **Offen ist wirklich offen** (`pruefen_monoton`, `pruefen_exakt`): Eine Entscheidung der Wertung ändert das Ergebnis nur
  von „offen“ zu „begünstigt“ oder „kein Wohnbedürfnis“; und das offene Ergebnis hängt tatsächlich an dieser Wertung.

**Lesarten und Annahmen:** (1) *Lesart:* „Diese Beträge“ (Abs 2 Satz 2) sind die fünf Beträge des Satzes 1 (die vier
Grundbeträge und der Zuschlag je weitere Person); jeder wird einzeln mit dem Verhältnis multipliziert und kaufmännisch auf
zehn Euro gerundet. Die Alternative, die Summe zu runden, ergibt bei manchen Indexwerten eine andere Grenze
(`lesart_summe_unterscheidet_sich`). (2) *Lesart:* Abs 3 knüpft an das nach Abs 2 aufgewertete und gerundete Jahreseinkommen
an („gemäß Abs. 2 höchstzulässigen“); der Aufschlag wird nicht nochmals gerundet, weil er bei Vielfachen von zehn Euro ohnehin
glatt ist (`hoechstzulaessig_ohne_rest`). (3) *Lesart:* In Abs 5 bezieht sich „und“ nur auf die zwei Merkmale der ersten
Alternative (weniger Wohnräume und weniger Nutzfläche), „oder“ trennt die zweite Alternative (teurer pro Quadratmeter). (4) Der
Indexwert Juni des Bezugsjahres und der Indexwert Juni 2004 sind Parameter; ein nach Abs 2 kundgemachter Wert wurde im RIS
nicht gefunden (die Beträge werden in der Praxis veröffentlicht, aber nicht in einer Norm des RIS, die hier abgefragt wurde). (5)
Das Haushaltseinkommen ist ein Betrag in Cent je Jahr.

## Nicht modelliert

* Begriff und Berechnung des Einkommens (§ 2 Z 14), Haushaltsgröße (Wer gehört zum Haushalt: § 2), Zeitpunkt der Prüfung
  (Abs 1 letzter Satz: Erwerb des Verfügungsrechts, spätestens Bezug), Jungfamilien und Sonderregeln anderer Hauptstücke.
* Die Wertung „dringendes Wohnbedürfnis“ und „erweisliche oder aus den Umständen hervorgehende Absicht“ (Abs 1 Z 1) ist ein
  Parameter vom Typ `Wertung`; ihr Inhalt ist nicht modelliert.
* § 11 Abs 5 Satz 2 („Die Vergabe der bisherigen Wohnung erfolgt durch die Stadt Wien.“): Wer die bisherige Wohnung vergibt, ist keine Rechenregel
  und nicht modelliert; `Zuweisung` bildet nur Satz 1 ab.
* Die Rechtsfolgen einer Benützung durch nicht begünstigte Personen (§ 13 Abs 2 Z 1 und 3 WWFSG: Kündigung des
  Förderungsdarlehens) und die Förderung selbst.
* Die Grenzen der Hauptstücke II und III (Sanierung, Wohnbeihilfe) und die Neubauverordnung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WWFSG.Beguenstigte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Die Beträge des Abs 2 -/

/-- § 11 Abs 2 Satz 1 WWFSG: Grundbetrag des höchstzulässigen Jahreseinkommens in Cent bei einer Haushaltsgröße von `n`
    Personen: 25 500, 38 000, 43 000, 48 000 Euro für 1 bis 4 Personen, für jede weitere Person 2 800 Euro mehr. Eine
    Haushaltsgröße 0 kommt im Gesetz nicht vor; sie wird wie eine Person behandelt. -/
def grundbetrag (n : Nat) : Nat :=
  if n ≤ 1 then 2550000 else if n = 2 then 3800000 else if n = 3 then 4300000 else 4800000 + 280000 * (n - 4)

/-- Rundung auf durch zehn Euro teilbare Beträge, kaufmännisch (ab fünf Euro auf, sonst ab), für `betrag` Cent aufgewertet mit dem
    Verhältnis `zaehler / nenner`: `⌊(betrag · zaehler / nenner + 500) / 1 000⌋ · 1 000`, geschrieben ohne Bruch als
    `⌊(2 · betrag · zaehler + 1 000 · nenner) / (2 000 · nenner)⌋ · 1 000`.
    § 11 Abs 2 Satz 3 WWFSG („kaufmännisch auf durch zehn teilbare Eurobeträge zu runden“). Bei `nenner = 0` ergibt
    sich 0; das Gesetz kennt keinen Indexwert 0. -/
def rundeZehnEuro (betrag zaehler nenner : Nat) : Nat :=
  (2 * betrag * zaehler + 1000 * nenner) / (2000 * nenner) * 1000

/-- Der Index: Indexwert Juni des Bezugsjahres (`juni`) und Indexwert Juni 2004 (`juni2004`), beide im selben Maßstab
    (Verbraucherpreisindex 1996 oder der an seine Stelle tretende Index), § 11 Abs 2 Satz 2 WWFSG. -/
structure Index where
  /-- Indexwert für Juni des Bezugsjahres. -/
  juni : Nat
  /-- Indexwert für Juni 2004. -/
  juni2004 : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2 und 3 WWFSG: Ein Betrag in Cent, aufgewertet mit dem Verhältnis `juni / juni2004` und kaufmännisch auf
    zehn Euro gerundet. -/
def aufgewertet (i : Index) (betrag : Nat) : Nat := rundeZehnEuro betrag i.juni i.juni2004

/-- § 11 Abs 2 Satz 2 und 4 WWFSG: Bezugsjahr des Index, der in einem Kalenderjahr gilt. Die Beträge ändern sich erstmals
    ab 1. Jänner 2006 (Index Juni 2005), und „gelten ab 1. Jänner des folgenden Jahres“, also gilt im Jahr `j` der Index des
    Junis `j - 1`. Vor 2006 gelten die Grundbeträge (`none`). -/
def indexJahr (j : Nat) : Option Nat := if 2006 ≤ j then some (j - 1) else none

/-- § 11 Abs 2 WWFSG, Lesart (1): Höchstzulässiges Jahreseinkommen in Cent bei `n` Personen, wenn jeder der fünf Beträge des
    Satzes 1 mit `f` aufgewertet wird (`f = id` ohne Aufwertung). -/
def grenzeMit (f : Nat → Nat) (n : Nat) : Nat :=
  if n ≤ 1 then f 2550000 else if n = 2 then f 3800000 else if n = 3 then f 4300000
  else f 4800000 + (n - 4) * f 280000

/-- Die Aufwertung eines Betrags: ohne Index unverändert, sonst `aufgewertet`. -/
def aufwertungVon (idx : Option Index) : Nat → Nat :=
  match idx with
  | none => id
  | some i => aufgewertet i

/-- § 11 Abs 2 WWFSG: Höchstzulässiges Jahreseinkommen in Cent bei `n` Personen: ohne Index (`none`) die Grundbeträge, sonst die
    aufgewerteten Beträge (Lesart (1): jeder Betrag einzeln). -/
def grenzeAbs2 (idx : Option Index) (n : Nat) : Nat := grenzeMit (aufwertungVon idx) n

/-- Ausgewiesen: Ohne Index sind es die Grundbeträge des Abs 2 Satz 1. -/
theorem grenzeAbs2_none (n : Nat) : grenzeAbs2 none n = grundbetrag n := by
  simp [grenzeAbs2, aufwertungVon, grenzeMit, grundbetrag, Nat.mul_comm]

/-- **Satz (Grundbeträge):** Die Grundbeträge des Abs 2 Satz 1 sind genau die im Gesetz genannten, 25 500 bis 48 000 Euro, und
    jede weitere Person bringt 2 800 Euro. -/
theorem grundbetraege :
    grundbetrag 1 = 2550000 ∧ grundbetrag 2 = 3800000 ∧ grundbetrag 3 = 4300000 ∧ grundbetrag 4 = 4800000 ∧
    grundbetrag 5 = 4800000 + 280000 ∧ grundbetrag 7 = 4800000 + 3 * 280000 := by decide

/-- **Satz (Aufwertung neutral):** Ist der Indexwert im Bezugsjahr gleich dem Indexwert Juni 2004 (und nicht 0), bleibt ein
    Betrag, der durch zehn Euro teilbar ist, unverändert. -/
theorem aufwerten_neutral (b n : Nat) (hn : 0 < n) (hb : b % 1000 = 0) : rundeZehnEuro b n n = b := by
  unfold rundeZehnEuro
  have h : 2 * b * n + 1000 * n = (2 * b + 1000) * n := by
    rw [Nat.add_mul]
  rw [h, Nat.mul_div_mul_right _ _ hn]
  omega

/-- **Satz (Aufwertung wächst mit dem Index):** Bei gleichem Betrag und gleichem Nenner ist der aufgewertete Betrag bei höherem
    Zähler nicht kleiner. Ein steigender Index senkt keinen Betrag des Abs 2. -/
theorem aufwerten_mono (b z z' n : Nat) (h : z ≤ z') : rundeZehnEuro b z n ≤ rundeZehnEuro b z' n := by
  unfold rundeZehnEuro
  apply Nat.mul_le_mul_right
  apply Nat.div_le_div_right
  have : 2 * b * z ≤ 2 * b * z' := Nat.mul_le_mul_left _ h
  omega

/-- Hilfssatz: Wächst jeder Betrag von `f` nach `g`, wächst die Grenze. -/
theorem grenzeMit_mono {f g : Nat → Nat} (h : ∀ b, f b ≤ g b) (n : Nat) : grenzeMit f n ≤ grenzeMit g n := by
  unfold grenzeMit
  split
  · exact h _
  · split
    · exact h _
    · split
      · exact h _
      · exact Nat.add_le_add (h _) (Nat.mul_le_mul_left _ (h _))

/-- Hilfssatz: Liefert `f` für Vielfache von zehn Euro Vielfache von zehn Euro, ist es auch die Grenze. -/
theorem grenzeMit_zehn_euro {f : Nat → Nat} (h : ∀ b, b % 1000 = 0 → f b % 1000 = 0) (n : Nat) :
    grenzeMit f n % 1000 = 0 := by
  unfold grenzeMit
  split
  · exact h _ (by decide)
  · split
    · exact h _ (by decide)
    · split
      · exact h _ (by decide)
      · have a := h 4800000 (by decide)
        have c := h 280000 (by decide)
        have : (n - 4) * f 280000 % 1000 = 0 := by rw [Nat.mul_mod, c]; simp
        omega

/-- **Satz (Grenze wächst mit dem Index):** Mit demselben Indexwert Juni 2004 und einem höheren Indexwert des Bezugsjahres
    ist die Grenze bei jeder Haushaltsgröße nicht niedriger. -/
theorem grenze_mono_index (j j' d n : Nat) (h : j ≤ j') :
    grenzeAbs2 (some ⟨j, d⟩) n ≤ grenzeAbs2 (some ⟨j', d⟩) n :=
  grenzeMit_mono (fun b => aufwerten_mono b j j' d h) n

/-- **Satz (Vielfaches von zehn Euro):** Jede Grenze des Abs 2, mit oder ohne Aufwertung, ist ein Vielfaches von zehn Euro
    (1 000 Cent). -/
theorem grenzeAbs2_zehn_euro (idx : Option Index) (n : Nat) : grenzeAbs2 idx n % 1000 = 0 := by
  apply grenzeMit_zehn_euro
  cases idx with
  | none => intro b hb; exact hb
  | some i => intro b _; exact Nat.mul_mod_left _ _

/-! ## Die Grenze je Wohnform (Abs 3 und 6) -/

/-- Art der geförderten Räumlichkeit (§ 11 Abs 3 und 6 WWFSG). -/
inductive Wohnform where
  /-- Geförderte Mietwohnung. -/
  | mietwohnung
  /-- Geförderte Eigentumswohnung. -/
  | eigentumswohnung
  /-- Eigenheim. -/
  | eigenheim
  /-- Kleingartenwohnhaus. -/
  | kleingartenwohnhaus
  /-- Geschäftsraum (Abs 6: die Bestimmungen über begünstigte Personen gelten nicht). -/
  | geschaeftsraum
  deriving DecidableEq, Repr

/-- § 11 Abs 3 WWFSG: Prozentsatz des höchstzulässigen Jahreseinkommens: 140 vH bei Mietwohnungen, 160 vH bei
    Eigentumswohnungen, Eigenheimen und Kleingartenwohnhäusern. `none` bei Geschäftsräumen (Abs 6). -/
def prozent : Wohnform → Option Nat
  | .mietwohnung => some 140
  | .eigentumswohnung => some 160
  | .eigenheim => some 160
  | .kleingartenwohnhaus => some 160
  | .geschaeftsraum => none

/-- § 11 Abs 2 und 3 WWFSG: Das Haushaltseinkommen darf höchstens so viel betragen (Cent je Jahr). `none` bei
    Geschäftsräumen: dort gibt es keine Grenze, weil die Bestimmungen über begünstigte Personen nicht gelten (Abs 6). -/
def hoechstzulaessig (idx : Option Index) (n : Nat) (w : Wohnform) : Option Nat :=
  (prozent w).map (fun p => grenzeAbs2 idx n * p / 100)

/-- **Satz (kein Rest):** Der Aufschlag von 40 oder 60 vH auf die Grenze des Abs 2 ergibt einen ganzen Betrag: Das Ergebnis mal
    100 ist die Grenze mal der Prozentsatz. -/
theorem hoechstzulaessig_ohne_rest (idx : Option Index) (n p : Nat) (w : Wohnform) (h : prozent w = some p)
    (v : Nat) (hv : hoechstzulaessig idx n w = some v) : v * 100 = grenzeAbs2 idx n * p := by
  have hm := grenzeAbs2_zehn_euro idx n
  have hp : p = 140 ∨ p = 160 := by cases w <;> simp_all [prozent]
  unfold hoechstzulaessig at hv
  rw [h] at hv
  simp only [Option.map_some, Option.some.injEq] at hv
  rw [← hv]
  rcases hp with rfl | rfl <;> omega

/-! ## Die Ausnahme des Abs 5 -/

/-- § 11 Abs 5 WWFSG: Eine von der Stadt Wien zugewiesene Wohnung im Vergleich zur bisherigen Wohnung. Die Kostenbelastung
    pro Quadratmeter Nutzfläche in Cent. -/
structure Zuweisung where
  /-- Anzahl der Wohnräume der zugewiesenen Wohnung. -/
  raeumeNeu : Nat
  /-- Anzahl der Wohnräume der bisherigen Wohnung. -/
  raeumeAlt : Nat
  /-- Wohnnutzfläche der zugewiesenen Wohnung in Quadratmetern. -/
  flaecheNeu : Nat
  /-- Wohnnutzfläche der bisherigen Wohnung in Quadratmetern. -/
  flaecheAlt : Nat
  /-- Kostenbelastung pro Quadratmeter Nutzfläche der zugewiesenen Wohnung in Cent. -/
  kostenQmNeu : Nat
  /-- Kostenbelastung pro Quadratmeter Nutzfläche der bisherigen Wohnung in Cent. -/
  kostenQmAlt : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 5 Satz 1 WWFSG: Die Einkommensgrenzen gelten nicht, wenn die zugewiesene Wohnung eine geringere Anzahl an
    Wohnräumen **und** eine geringere Wohnnutzfläche aufweist **oder** bezogen auf die Kostenbelastung pro Quadratmeter
    teurer ist als die bisherige (Lesart (3)). -/
def Zuweisung.ausnahme (z : Zuweisung) : Bool :=
  (decide (z.raeumeNeu < z.raeumeAlt) && decide (z.flaecheNeu < z.flaecheAlt)) || decide (z.kostenQmAlt < z.kostenQmNeu)

/-! ## Prüfung -/

/-- Der Antrag auf Prüfung (§ 11 Abs 1 WWFSG). -/
structure Antrag where
  /-- Zahl der Personen des Haushalts (§ 11 Abs 2). -/
  haushalt : Nat
  /-- Jährliches Haushaltseinkommen in Cent (§ 11 Abs 1 Z 2; Begriff nach § 2 Z 14, hier Eingabe). -/
  einkommen : Nat
  /-- Art der geförderten Räumlichkeit (Abs 3, 6). -/
  wohnform : Wohnform
  /-- § 11 Abs 1 Z 1: Absicht, ausschließlich die geförderte Wohnung zur Befriedigung des dringenden Wohnbedürfnisses
      regelmäßig zu verwenden (Wertung, keine Voreinstellung). -/
  absicht : Wertung
  /-- § 11 Abs 5: Von der Stadt Wien zugewiesen? Dann der Vergleich mit der bisherigen Wohnung, sonst `none`. -/
  zuweisung : Option Zuweisung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 11 Abs 1 WWFSG. -/
inductive Ergebnis where
  /-- Abs 6: Geschäftsraum, die Bestimmungen über begünstigte Personen gelten nicht (weder begünstigt noch nicht begünstigt im
      Sinn der Einkommensprüfung). -/
  | nichtAnwendbar
  /-- Abs 1 Z 2 verfehlt: Das Haushaltseinkommen übersteigt die Grenze und Abs 5 greift nicht. Das steht fest, auch wenn die
      Absicht (Z 1) offen ist. -/
  | einkommenUeberGrenze
  /-- Abs 1 Z 1 verneint (die Einkommensgrenze ist eingehalten oder gilt nicht). -/
  | keinWohnbeduerfnis
  /-- Abs 1 Z 2 erfüllt (oder nach Abs 5 nicht anzuwenden), die Absicht nach Z 1 ist nicht entschieden. -/
  | wohnbeduerfnisOffen
  /-- Beide Voraussetzungen des Abs 1 erfüllt. -/
  | beguenstigt
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 2, Abs 2, 3 und 5 WWFSG: Ist die Einkommensgrenze eingehalten oder nach Abs 5 nicht anzuwenden? `none` bei
    Geschäftsräumen (Abs 6: keine Prüfung). -/
def einkommenOk (idx : Option Index) (a : Antrag) : Option Bool :=
  (hoechstzulaessig idx a.haushalt a.wohnform).map fun g =>
    decide (a.einkommen ≤ g) || (a.zuweisung.map Zuweisung.ausnahme).getD false

/-- § 11 Abs 1 WWFSG: Ergebnis aus dem Stand der Einkommensprüfung `o` (`none`: Geschäftsraum; `some false`: Grenze
    überschritten; `some true`: eingehalten oder nach Abs 5 nicht anzuwenden) und der Wertung der Absicht `w`. Feststehende
    Ausschlüsse (Geschäftsraum, Einkommen über der Grenze) gehen der offenen Wertung der Absicht voraus. -/
def ergebnisVon (o : Option Bool) (w : Wertung) : Ergebnis :=
  match o with
  | none => .nichtAnwendbar
  | some false => .einkommenUeberGrenze
  | some true =>
    match w with
    | .ja => .beguenstigt
    | .nein => .keinWohnbeduerfnis
    | .offen => .wohnbeduerfnisOffen

/-- § 11 Abs 1 WWFSG: Prüfung, ob die Person begünstigt ist (Z 1: Wertung der Absicht, Z 2: Einkommensgrenze nach Abs 2, 3
    und 5). -/
def pruefen (idx : Option Index) (a : Antrag) : Ergebnis := ergebnisVon (einkommenOk idx a) a.absicht

/-- Sicht als `Wertung`: Ist die Person begünstigte Person im Sinn des § 11 Abs 1? Geschäftsräume und eine überschrittene
    Grenze ergeben `nein` (der Status besteht nicht), eine offene Absicht `offen`. Im Geschäftsraum ist das „nein“ nur der Status,
    nicht eine Einkommensprüfung (`Ergebnis.nichtAnwendbar`). -/
def Ergebnis.beguenstigtW : Ergebnis → Wertung
  | .beguenstigt => .ja
  | .wohnbeduerfnisOffen => .offen
  | _ => .nein

/-- Der Ergebnistyp ist flach: Offen ist `wohnbeduerfnisOffen`. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.wohnbeduerfnisOffen

/-- **Satz (Monotonie):** Entscheidet man die Wertung der Absicht, verfeinert sich das Ergebnis der Prüfung: Eine
    Entscheidung ändert nie ein bereits entschiedenes Ergebnis. -/
theorem pruefen_monoton (idx : Option Index) (a : Antrag) :
    Monoton (fun w : Wertung => pruefen idx { a with absicht := w }) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change ergebnisVon (einkommenOk idx a) w = Ergebnis.wohnbeduerfnisOffen ∨
    ergebnisVon (einkommenOk idx a) w = ergebnisVon (einkommenOk idx a) w'
  rcases h' with rfl | rfl
  · cases einkommenOk idx a with
    | none => right; rfl
    | some b => cases b <;> simp [ergebnisVon]
  · right; rfl

/-- **Satz (Exaktheit):** Ist das Ergebnis offen, gibt es zwei Entscheidungen der Wertung mit entschiedenen, verschiedenen
    Ergebnissen (`begünstigt` bei `ja`, `kein Wohnbedürfnis` bei `nein`). Das offene Ergebnis hängt also wirklich an der
    Wertung. -/
theorem pruefen_exakt (idx : Option Index) (a : Antrag) :
    Exakt (fun w : Wertung => pruefen idx { a with absicht := w }) := by
  intro w hne
  have hne' : ergebnisVon (einkommenOk idx a) w = Ergebnis.wohnbeduerfnisOffen := by
    exact Classical.byContradiction fun hc => hne hc
  cases hk : einkommenOk idx a with
  | none => rw [hk] at hne'; simp [ergebnisVon] at hne'
  | some b =>
    rw [hk] at hne'
    cases b with
    | false => simp [ergebnisVon] at hne'
    | true =>
      refine ⟨Wertung.ja, Wertung.nein, ?_, ?_, ?_, ?_, ?_⟩
      · cases w <;> simp_all [ergebnisVon, Verfeinerbar.Verfeinert, Wertung.Verfeinert]
      · cases w <;> simp_all [ergebnisVon, Verfeinerbar.Verfeinert, Wertung.Verfeinert]
      · show ergebnisVon (einkommenOk idx a) Wertung.ja ≠ Ergebnis.wohnbeduerfnisOffen
        rw [hk]; decide
      · show ergebnisVon (einkommenOk idx a) Wertung.nein ≠ Ergebnis.wohnbeduerfnisOffen
        rw [hk]; decide
      · show ¬ (ergebnisVon (einkommenOk idx a) Wertung.ja = Ergebnis.wohnbeduerfnisOffen ∨
          ergebnisVon (einkommenOk idx a) Wertung.ja = ergebnisVon (einkommenOk idx a) Wertung.nein)
        rw [hk]; decide

/-! ## Beispiele -/

/-- Beispiel für einen Index (erfunden, kein kundgemachter Wert): Indexwert Juni des Bezugsjahres 134,2, Juni 2004 100,0,
    beide mit einer Dezimalstelle als 1342 und 1000 geschrieben. -/
def beispielIndex : Index := ⟨1342, 1000⟩

/-- Ein Haushalt mit zwei Personen in einer Mietwohnung, mit Einkommen `e` Cent und der Absicht `w`, nicht von der
    Stadt Wien zugewiesen. -/
def beispielMiete (e : Nat) (w : Wertung) : Antrag :=
  { haushalt := 2, einkommen := e, wohnform := .mietwohnung, absicht := w, zuweisung := none }

/-- § 11 Abs 2 Satz 2 und 4: Die Beträge ändern sich erstmals ab 1. Jänner 2006 (Index Juni 2005), danach gilt im Jahr `j` der
    Index des Junis `j - 1`; davor die Grundbeträge. -/
theorem indexJahr_beispiele :
    indexJahr 2005 = none ∧ indexJahr 2006 = some 2005 ∧ indexJahr 2027 = some 2026 := by decide

/-- § 11 Abs 2: Grenzen ohne Index (2 Personen 38 000 Euro, 5 Personen 50 800 Euro) und mit dem Beispielindex (1 Person:
    25 500 Euro mal 1,342 gerundet 34 220 Euro). -/
theorem grenze_beispiele :
    grenzeAbs2 none 2 = 3800000 ∧ grenzeAbs2 none 5 = 5080000 ∧ grenzeAbs2 (some beispielIndex) 1 = 3422000 := by decide

/-- **Satz (Lesart (1), Befund):** Jeden Betrag einzeln zu runden (Lesart des Moduls) und die Summe zu runden ergibt bei fünf
    Personen und dem Beispielindex verschiedene Grenzen, 68 180 gegen 68 170 Euro. Das Gesetz sagt nur „Diese Beträge“ und „bei der
    Neuberechnung“. -/
theorem lesart_summe_unterscheidet_sich :
    grenzeAbs2 (some beispielIndex) 5 = 6818000 ∧ rundeZehnEuro (grundbetrag 5) 1342 1000 = 6817000 := by decide

/-- § 11 Abs 3 und 6: 140 vH und 160 vH des Betrags nach Abs 2 bei zwei Personen (38 000 Euro): 53 200 Euro bei einer
    Mietwohnung, 60 800 Euro bei einer Eigentumswohnung, einem Eigenheim und einem Kleingartenwohnhaus; bei einem Geschäftsraum
    keine Grenze. -/
theorem hoechstzulaessig_beispiele :
    hoechstzulaessig none 2 .mietwohnung = some 5320000 ∧ hoechstzulaessig none 2 .eigentumswohnung = some 6080000 ∧
    hoechstzulaessig none 2 .eigenheim = some 6080000 ∧ hoechstzulaessig none 2 .kleingartenwohnhaus = some 6080000 ∧
    hoechstzulaessig none 2 .geschaeftsraum = none := by decide

/-- **Satz (Rundung kaufmännisch, beidseitig):** Auf zehn Euro gerundet wird bei fünf Euro (500 Cent Rest) auf, bei einem Cent weniger
    ab; auch mit einem Bruch als Verhältnis (2 999 Cent halbiert: 1 499,5 Cent, ab; 3 000 halbiert: 1 500, auf). -/
theorem runde_zehn_euro_grenze :
    rundeZehnEuro 1499 1 1 = 1000 ∧ rundeZehnEuro 1500 1 1 = 2000 ∧
    rundeZehnEuro 2999 1 2 = 1000 ∧ rundeZehnEuro 3000 1 2 = 2000 := by decide

/-- **Satz (Grenze, beidseitig, Mietwohnung):** Bei zwei Personen darf das Haushaltseinkommen einer begünstigten Person in einer
    Mietwohnung genau 53 200 Euro betragen (begünstigt bei entschiedener Absicht `ja`); ein Cent mehr überschreitet die Grenze.
    Annahme: Die Absicht nach Abs 1 Z 1 ist entschieden (`ja`). -/
theorem grenze_beidseitig :
    pruefen none (beispielMiete 5320000 .ja) = .beguenstigt ∧
    pruefen none (beispielMiete 5320001 .ja) = .einkommenUeberGrenze := by decide

/-- **Satz (Grenze, beidseitig, Eigentumswohnung):** Bei zwei Personen genau 60 800 Euro: begünstigt; ein Cent mehr nicht. -/
theorem grenze_beidseitig_eigentum :
    pruefen none { beispielMiete 6080000 .ja with wohnform := .eigentumswohnung } = .beguenstigt ∧
    pruefen none { beispielMiete 6080001 .ja with wohnform := .eigentumswohnung } = .einkommenUeberGrenze := by decide

/-- **Satz (feststehend schlägt offen):** Liegt das Einkommen über der Grenze, ist das Ergebnis `einkommenUeberGrenze`, auch wenn
    die Absicht offen ist; liegt es darunter und die Absicht ist offen, ist das Ergebnis offen. Mit entschiedener Absicht ändert
    sich nichts an der Überschreitung. -/
theorem ueber_grenze_schlaegt_offen :
    pruefen none (beispielMiete 5320001 .offen) = .einkommenUeberGrenze ∧
    pruefen none (beispielMiete 5320000 .offen) = .wohnbeduerfnisOffen ∧
    pruefen none (beispielMiete 5320000 .nein) = .keinWohnbeduerfnis ∧
    (pruefen none (beispielMiete 5320000 .offen)).beguenstigtW = .offen ∧
    (pruefen none (beispielMiete 5320001 .offen)).beguenstigtW = .nein := by decide

/-- Eine zugewiesene Wohnung mit gleicher Raum- und Flächenzahl und gleichen Kosten pro Quadratmeter wie die bisherige. -/
def beispielZuweisung : Zuweisung :=
  { raeumeNeu := 3, raeumeAlt := 3, flaecheNeu := 70, flaecheAlt := 70, kostenQmNeu := 900, kostenQmAlt := 900 }

/-- **Satz (Abs 5, alle Fälle):** Weniger Räume **und** weniger Fläche genügt, nur eines davon nicht; teurer pro Quadratmeter
    genügt für sich; eine gleichwertige Wohnung gibt keine Ausnahme. -/
theorem zuweisung_ausnahme_faelle :
    { beispielZuweisung with raeumeNeu := 2, flaecheNeu := 60 }.ausnahme = true ∧
    { beispielZuweisung with raeumeNeu := 2 }.ausnahme = false ∧
    { beispielZuweisung with flaecheNeu := 60 }.ausnahme = false ∧
    { beispielZuweisung with kostenQmNeu := 901 }.ausnahme = true ∧
    beispielZuweisung.ausnahme = false := by decide

/-- **Satz (Abs 5 wirkt auf die Grenze):** Ein Haushalt über der Grenze von 53 200 Euro (bei einer Mietwohnung für zwei
    Personen) ist bei einer von der Stadt Wien zugewiesenen, teureren Wohnung nicht an die Grenze gebunden; ohne die Ausnahme
    (gleichwertige Zuweisung) bleibt es bei der Überschreitung. Die Absicht ist `ja`. -/
theorem zuweisung_hebt_grenze_auf :
    pruefen none { beispielMiete 9000000 .ja with zuweisung := some { beispielZuweisung with kostenQmNeu := 901 } } =
      .beguenstigt ∧
    pruefen none { beispielMiete 9000000 .ja with zuweisung := some beispielZuweisung } = .einkommenUeberGrenze := by decide

/-- **Satz (Abs 6):** Bei einem Geschäftsraum gelten die Bestimmungen über begünstigte Personen nicht, unabhängig vom Einkommen
    und von der Absicht. -/
theorem geschaeftsraum_nicht_anwendbar (e : Nat) (w : Wertung) :
    pruefen none { beispielMiete e w with wohnform := .geschaeftsraum } = .nichtAnwendbar := by
  cases w <;> rfl

end AustrianLawLean.WWFSG.Beguenstigte

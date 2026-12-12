import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Baurechtsgesetz: Bestellung des Baurechts (Dauer, Bauzins, Bestandsgarantie, Antragsunterlagen)

Quelle: RIS, Baurechtsgesetz (BauRG), RGBl. Nr. 86/1912, Gesetzesnummer 10001732, Fassung vom 13. Dezember 2026,
CC BY 4.0. Die zitierten Bestimmungen gelten in dieser Form seit 1. Juli 1990 (§§ 1, 3, 4, 5), § 13 seit 1. Mai 2012.

**§ 1 BauRG** (NOR12035382), Abs 1 und 3: „(1) Ein Grundstück kann mit dem dinglichen, veräußerlichen und vererblichen
Rechte, auf oder unter der Bodenfläche ein Bauwerk zu haben, belastet werden (Baurecht).“ „(3) Die Beschränkung des
Baurechtes auf einen Teil eines Gebäudes, insbesondere ein Stockwerk, ist unzulässig.“

**§ 3 BauRG** (NOR12035380): „(1) Das Baurecht kann nicht auf weniger als zehn und nicht mehr als hundert Jahre bestellt
werden. (2) Besteht das Entgelt für die Bestellung des Baurechtes in wiederkehrenden Leistungen (Bauzins), so muß deren
Ausmaß und Fälligkeit bestimmt sein; Wertsicherungsvereinbarungen sind zulässig, sofern das Ausmaß des Bauzinses nicht
durch die Bezugnahme auf den Wert von Grund und Boden bestimmt wird.“

**§ 4 BauRG** (NOR12035383): „(1) Das Baurecht kann nicht durch eine auflösende Bedingung beschränkt werden. (2) Das
Erlöschen des Baurechtes wegen Verzuges in der Berichtigung des Bauzinses kann nur für den Fall vereinbart werden, daß der
Bauzins für wenigstens zwei aufeindanderfolgende Jahre rückständig bleibt.“

**§ 5 BauRG** (NOR12035384), Abs 2 Satz 1: „Ein Baurecht kann nicht an einem Teile eines Grundbuchskörpers begründet
werden.“

**§ 13 BauRG** (NOR40138422): „Dem Ansuchen um Eintragung des Baurechtes sind Bescheinigungen der zur Vorschreibung und
Eintreibung der von der Liegenschaft zu entrichtenden Steuern und sonstigen öffentlichen Abgaben berufenen Stellen darüber
anzuschließen, dass keine Ansprüche bestehen, die ein Vorzugsrecht vor den im Grundbuch eingetragenen Pfandrechten
genießen. Diese Bescheinigungen dürfen im Zeitpunkt der Antragstellung nicht älter als drei Monate sein.“

## Rechtsprechung

Abfragen im RIS (Justiz) am 13. 12. 2026: „BauRG“ (39 Treffer), „BauRG §4“ (9), „BauRG §3“ (7), „BauRG §9“ (1). Gelesen sind die
Rechtssätze zu § 4 und § 3:

* **RS0052489** (OGH, 5 Ob 50/93; ECLI:AT:OGH0002:1993:RS0052489): „Das Erlöschen des Baurechts kann kraft ausdrücklicher
  gesetzlicher Anordnung in § 4 Abs 2 BauRG überhaupt nur für den Fall vereinbart werden, daß der Bauzins für wenigstens zwei
  aufeinanderfolgende Jahre rückständig bleibt. Daher ist dies auch der einzige Grund, der für die Vereinbarung einer
  (außerordentlichen) Kündigungsmöglichkeit im Baurechtsvertrag in Frage kommt.“ Das geht über den Wortlaut hinaus
  (Kündigungsmöglichkeit): Es trägt `Bestellung.weitererBeendigungsgrund`.
* **RS0118459** (OGH, 5 Ob 152/03v; ECLI:AT:OGH0002:2003:RS0118459): „Eine im Baurechtsvertrag vereinbarte auflösende
  Bedingung, eine dieser gleichzuhaltende Vereinbarung eines unbestimmten Endtermins, vereinbarte Kündigungsmöglichkeiten
  oder vertragliche Veräußerungsbeschränkungen, die ein Zuwiderhandeln gegen das Veräußerungsverbot mit dem Erlöschen des
  Baurechts sanktionieren, laufen der zwingenden Bestimmung des § 4 BauRG zuwider.“
* **RS0118460** (OGH, 5 Ob 152/03v; ECLI:AT:OGH0002:2003:RS0118460): „Jede in einem Baurechtsvertrag vereinbarte, über den
  Tatbestand des § 4 Abs 2 BauRG hinausgehende Kündigungsmöglichkeit ist zunächst einmal als unzulässig zu betrachten und
  verhindert damit die Verbücherung des Baurechts. Damit ist aber nicht gesagt, dass nicht wichtige Auflösungsgründe die
  Bestandsgarantie des § 4 BauRG beseitigen können. Ob vereinbarte Kündigungsgründe das Gewicht des in § 4 Abs 2 BauRG
  normierten Erlöschungsgrundes erreichen, kann jedoch nur vom Streitrichter beurteilt werden.“ Deshalb ist das Gewicht
  eines weiteren Grundes eine `Wertung`, nie ein `Bool`.
* **RS0052476** (OGH, 3 Ob 167/37; ECLI:AT:OGH0002:1937:RS0052476): „Die Vertragsbestimmung, kraft welcher sich der
  Bauberechtigte bei Eintritt bestimmter Umstände (Nichtvollendung des Bauwerkes) die Rückübertragung an sich vorbehält,
  ist keine nach § 4 unzulässige auflösende Bedingung.“ Eine Grenze der Wertung `aufloesendeBedingung`: Nicht jede
  Klausel mit Bedingungscharakter ist eine auflösende Bedingung im Sinn des § 4 Abs 1.
* **RS0052450** (OGH, 5 Ob 6/94; ECLI:AT:OGH0002:1994:RS0052450): „Mit dem in § 14 Abs 1 Z 4 WGG erwähnten Entgeltbestandteil
  "Bauzins" ist der gesetzlich zulässige Bauzins gemeint; eine Vereinbarung, die sich zum Nachteil der Nutzungsberechtigten
  über § 3 Abs 2 BauRG hinwegsetzt, ist gemäß § 21 Abs 1 Z 1 WGG rechtsunwirksam […]“ (nur als Quelle: das Modell
  prüft das WGG nicht).
* **RS0103290** (OGH, 5 Ob 135/95; ECLI:AT:OGH0002:1996:RS0103290) lässt eine Verlängerung während des Bestehens zu,
  solange die gesetzliche Höchstdauer nicht überschritten wird; das Modell rechnet sie nicht (Nicht modelliert).

* **RS0118461** (OGH, 5 Ob 152/03v; ECLI:AT:OGH0002:2003:RS0118461): „Auch die Zulässigkeit vorzeitiger Kündigungsvereinbarungen
  oder Auflösungsvereinbarungen zugunsten des Baurechtsnehmers sind mit dem Baurecht nur so weit vereinbar, als die
  vereinbarten Gründe an Gewicht den in § 4 Abs 2 BauRG normierten Erlöschungsgrund erreichen.“ Dieselbe Gewichtsschranke
  gilt danach auch für Vereinbarungen zugunsten des Baurechtsnehmers; `weitererBeendigungsgrund` meint beide.
* **RS0134681** (OGH, 3 Ob 220/23h, 31. 1. 2024; ECLI:AT:OGH0002:2024:RS0134681), zu § 1 Abs 3: Gegenstand eines zulässigen
  Baurechts muss ein selbständiges Gebäude sein; die Abgrenzung zum Gebäudeteil hängt von bautechnischen, nicht von
  wirtschaftlichen Umständen ab (sinngemäß wiedergegeben, nicht im Volltext gelesen). `nurTeilEinesGebaeudes` ist das Ergebnis dieser
  Abgrenzung als Eingabe.

## Spannungen

### Wortlaut „nur“ in § 4 Abs 2 gegenüber der Gewichtsschranke der Rechtsprechung
**Art:** Höchstgericht

**Wortlaut:** § 4 Abs 2 „kann nur für den Fall vereinbart werden, daß der Bauzins für wenigstens zwei aufeindanderfolgende Jahre rückständig bleibt“ (NOR12035383)

**Rechtsprechung:** RS0052489 (5 Ob 50/93): „Daher ist dies auch der einzige Grund, der für die Vereinbarung einer (außerordentlichen) Kündigungsmöglichkeit im Baurechtsvertrag in Frage kommt.“ Dagegen RS0118460 (5 Ob 152/03v, zuletzt 5 Ob 174/25m): „Damit ist aber nicht gesagt, dass nicht wichtige Auflösungsgründe die Bestandsgarantie des § 4 BauRG beseitigen können.“

**Modell:** Das Feld `weitererBeendigungsgrund` folgt RS0118460 und RS0118461 (Gewicht entscheidet der Streitrichter, daher `Wertung`); Satz 1 von RS0118460 („zunächst einmal als unzulässig“) wird als Vermutung gelesen, nicht als feststehender Mangel (*Lesart*; eine Aufspaltung in Tatsache „Kündigung vereinbart“ und Wertung „Gewicht“ ist nicht gemacht).

## Befunde

* **Dauer, beide Grenzen (`dauer_grenzen`):** Ein Baurecht ab 1. 3. 2027 ist bis zum 1. 3. 2037 (zehn Jahre) und von dort bis
  zum 1. 3. 2127 (hundert Jahre) zulässig; ein Tag weniger oder mehr ist es nicht. Das Modell rechnet die Grenzen mit
  `Datum.plusJahre` (*Lesart*: das Ende der Dauer ist der Tag, an dem das Baurecht erlischt; das Gesetz sagt nur „Jahre“).
* **Zwei Jahre Rückstand (`verfall_grenze`):** Eine Verfallsklausel ist nur ab zwei vollen Jahren Bauzinsrückstand zulässig
  (*Lesart*: „wenigstens zwei aufeindanderfolgende Jahre“ als zwei aufeinanderfolgende volle Jahre); `verfall_mono` zeigt für alle Jahreszahlen, dass
  ein längerer Rückstand nie wieder unzulässig macht.
* **Feststehende Mängel schlagen offene Wertungen (`mangel_schlaegt_offen`, `zulaessig_monoton`):** Steht ein Mangel aus den
  Tatsachen fest (zum Beispiel neun Jahre Dauer), ist die Bestellung unzulässig, auch wenn die Frage der auflösenden Bedingung
  oder des Gewichts eines Kündigungsgrundes noch offen ist. Entscheidet man eine offene Wertung, ändert sich ein
  entschiedenes Ergebnis nie (Monotonie in beiden Wertungen).
* **Wertsicherung (`bauzins_wertsicherung`):** Eine Wertsicherung über einen allgemeinen Index ist zulässig, die Bindung des
  Ausmaßes an den Wert von Grund und Boden nicht; fehlen Ausmaß oder Fälligkeit, ist der Bauzins unzulässig.
* **Bescheinigung (`bescheinigung_grenze`, `bescheinigung_spaeter_antrag`):** Die Bescheinigung nach § 13 ist am Tag drei
  Monate nach ihrem Datum noch jung genug, am Tag danach nicht mehr; für jedes spätere Antragsdatum gilt: Ist die Bescheinigung
  beim späteren Antrag noch aktuell, war sie es auch bei jedem früheren Antrag, an dem sie schon existierte.

## Nicht modelliert

* § 1 Abs 1 und 2, § 2 (im RIS nicht als eigene Bestimmung geführt), § 5 Abs 1 (Entstehung durch bücherliche Eintragung) und
  Abs 2 Sätze 2 bis 5 (Rang von Pfandrechten, eigene Grundbuchseinlage), §§ 6, 6a (Baurechtswohnungseigentum), 8, 10 bis 12.
* Verlängerung des Baurechts während des Bestehens (RS0103290) und Eigentümer-Baurecht (RS0108048).
* Ob ein Vertragswortlaut eine auflösende Bedingung, einen unbestimmten Endtermin oder ein Kündigungsrecht enthält: Das
  ist Auslegung; das Modell nimmt die Wertungen als Eingabe.
* Die Aufspaltung der Kündigungsvereinbarung in Tatsache und Gewicht (siehe Spannungen) und Verfallsklauseln, die nicht auf
  aufeinanderfolgende Jahre abstellen: `verfallNachJahren` zählt aufeinanderfolgende volle Jahre; ob die Klausel das verlangt,
  ist Eingabe. Ob ein Rückstand von zwei nicht aufeinanderfolgenden Jahren genügt, ist nicht modelliert.
* Der Tag, an dem das Baurecht erlischt (mit Beginn oder Ablauf des Tages `ende`): `dauer_grenzen` ist mit beiden Zählweisen vereinbar.
* Die Zählung von Tagen im Fristbeginn (ABGB § 902) für die Dauer; die Dauer wird von Datum zu Datum gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BauRG.Bestellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Eingabe -/

/-- Art der Wertsicherung des Bauzinses (§ 3 Abs 2 zweiter Halbsatz). `wertGrundstueck`: das Ausmaß des Bauzinses wird
    durch die Bezugnahme auf den Wert von Grund und Boden bestimmt; `sonstige`: jede andere Bindung (etwa an einen
    Verbraucherpreisindex). -/
inductive Wertsicherung where
  | keine
  | sonstige
  | wertGrundstueck
  deriving DecidableEq, Repr

/-- Der Bauzins als Entgelt für die Bestellung (§ 3 Abs 2): Ausmaß und Fälligkeit müssen bestimmt sein. Alle Felder sind
    Tatsachen des Vertrags. -/
structure Bauzins where
  ausmassBestimmt : Bool
  faelligkeitBestimmt : Bool
  wertsicherung : Wertsicherung
  deriving DecidableEq, Repr

/-- Ein Baurechtsvertrag, soweit die §§ 1, 3, 4 und 5 Abs 2 ihn bestimmen. Keine Voreinstellungen: Tatsachen sind
    Pflichtfelder, die Auslegungsfragen sind `Wertung`en. -/
structure Bestellung where
  /-- Tag des Beginns der Dauer. -/
  beginn : Datum
  /-- Tag, an dem das Baurecht nach dem Vertrag erlischt (Ende der Dauer). -/
  ende : Datum
  /-- § 3 Abs 2: der Bauzins, falls das Entgelt in wiederkehrenden Leistungen besteht (`none`: kein Bauzins). -/
  bauzins : Option Bauzins
  /-- § 4 Abs 2: der Vertrag lässt das Erlöschen wegen Verzugs eintreten, wenn der Bauzins für mindestens so viele
      aufeinanderfolgende volle Jahre rückständig ist (`none`: keine Verfallsklausel; `some 0`: schon beim kleinsten Rückstand). -/
  verfallNachJahren : Option Nat
  /-- § 1 Abs 3: Das Baurecht ist auf einen Teil eines Gebäudes (Stockwerk) beschränkt. -/
  nurTeilEinesGebaeudes : Bool
  /-- § 5 Abs 2 Satz 1: Das Baurecht soll an einem Teil eines Grundbuchskörpers begründet werden. -/
  nurTeilEinesGrundbuchskoerpers : Bool
  /-- § 4 Abs 1 mit RS0118459 und RS0052476: Enthält der Vertrag eine auflösende Bedingung (oder einen unbestimmten
      Endtermin) im Sinn des § 4 Abs 1? Auslegung, daher `Wertung`. -/
  aufloesendeBedingung : Wertung
  /-- RS0052489, RS0118459, RS0118460: Enthält der Vertrag eine Kündigungs- oder Verwirkungsmöglichkeit über § 4 Abs 2
      hinaus, die das Gewicht des § 4 Abs 2 nicht erreicht? Nur der Streitrichter beurteilt das (RS0118460); `ja`:
      Möglichkeit ohne dieses Gewicht vereinbart, `nein`: keine solche Möglichkeit, `offen`: unentschieden. -/
  weitererBeendigungsgrund : Wertung
  deriving Repr

/-! ## Die einzelnen Voraussetzungen -/

/-- § 3 Abs 1: Die Dauer ist nicht kürzer als zehn und nicht länger als hundert Jahre. *Lesart:* Das Ende liegt nicht vor
    dem Tag zehn Jahre nach dem Beginn und nicht nach dem Tag hundert Jahre nach dem Beginn (`Datum.plusJahre`, mit
    Klemmregel); beide Daten müssen gültige Kalendertage sein. -/
def dauerZulaessig (beginn ende : Datum) : Bool :=
  beginn.gueltig && ende.gueltig && Datum.le (Datum.plusJahre beginn 10) ende && Datum.le ende (Datum.plusJahre beginn 100)

/-- § 3 Abs 2: Ausmaß und Fälligkeit bestimmt, und das Ausmaß nicht durch die Bezugnahme auf den Wert von Grund und Boden
    bestimmt (Wertsicherungsvereinbarung nach dem Wert des Grundstücks). Ohne Bauzins gibt es nichts zu prüfen. -/
def bauzinsZulaessig : Option Bauzins → Bool
  | none => true
  | some b => b.ausmassBestimmt && b.faelligkeitBestimmt && b.wertsicherung != .wertGrundstueck

/-- § 4 Abs 2: Eine Verfallsklausel wegen Bauzinsverzugs ist nur zulässig, wenn sie einen Rückstand von wenigstens zwei
    aufeinanderfolgenden Jahren verlangt (*Lesart:* in vollen Jahren; das RIS schreibt „aufeindanderfolgende“). Keine Klausel: nichts zu beanstanden. -/
def verfallZulaessig : Option Nat → Bool
  | none => true
  | some n => decide (2 ≤ n)

/-- § 13 Satz 2: Die Bescheinigung ist im Zeitpunkt der Antragstellung nicht älter als drei Monate. *Lesart:* Sie ist es
    bis einschließlich zum Tag drei Monate nach ihrem Datum (`Datum.plusMonate`, mit Klemmregel); eine Bescheinigung,
    die jünger als der Antrag ist (Datum nach dem Antrag), gibt es dem Antrag nicht bei. -/
def bescheinigungAktuell (bescheinigung antrag : Datum) : Bool :=
  Datum.le bescheinigung antrag && Datum.le antrag (Datum.plusMonate bescheinigung 3)

/-! ## Die Prüfung der Bestellung -/

/-- Die aus den Tatsachen feststehenden Mängel einer Bestellung (ohne die Auslegungsfragen). -/
inductive Mangel where
  /-- § 3 Abs 1. -/
  | dauer
  /-- § 3 Abs 2. -/
  | bauzins
  /-- § 4 Abs 2. -/
  | verfallsklausel
  /-- § 1 Abs 3. -/
  | gebaeudeteil
  /-- § 5 Abs 2 Satz 1. -/
  | grundbuchskoerperteil
  deriving DecidableEq, Repr

/-- Alle feststehenden Mängel, in der Reihenfolge der Paragraphen. -/
def maengel (b : Bestellung) : List Mangel :=
  (if dauerZulaessig b.beginn b.ende then [] else [Mangel.dauer]) ++
  (if bauzinsZulaessig b.bauzins then [] else [Mangel.bauzins]) ++
  (if verfallZulaessig b.verfallNachJahren then [] else [Mangel.verfallsklausel]) ++
  (if b.nurTeilEinesGebaeudes then [Mangel.gebaeudeteil] else []) ++
  (if b.nurTeilEinesGrundbuchskoerpers then [Mangel.grundbuchskoerperteil] else [])

/-- Die Tatsachen allein lassen keinen Mangel erkennen (`maengel_leer_gdw`). Kein Satz, dass die Bestellung zulässig ist:
    dafür gehören die Wertungen dazu (`zulaessig`). -/
def tatsachenOk (b : Bestellung) : Bool :=
  dauerZulaessig b.beginn b.ende && bauzinsZulaessig b.bauzins && verfallZulaessig b.verfallNachJahren &&
    !b.nurTeilEinesGebaeudes && !b.nurTeilEinesGrundbuchskoerpers

/-- **Ergebnis der Prüfung:** `ja` nur, wenn kein Mangel feststeht und beide Auslegungsfragen verneint sind; `nein`, sobald
    ein Mangel feststeht oder eine Wertung bejaht ist (auch wenn die andere offen ist); sonst `offen`. Die Sätze 1 und 2 in
    § 4 hängen an der Auslegung (RS0118459, RS0118460), daher keine `Bool`-Antwort. -/
def zulaessig (b : Bestellung) : Wertung :=
  Wertung.und (Wertung.ofBool (tatsachenOk b))
    (Wertung.und (Wertung.nicht b.aufloesendeBedingung) (Wertung.nicht b.weitererBeendigungsgrund))

/-! ## Sätze -/

theorem maengel_leer_gdw (b : Bestellung) : maengel b = [] ↔ tatsachenOk b = true := by
  unfold maengel tatsachenOk
  by_cases h1 : dauerZulaessig b.beginn b.ende = true <;> by_cases h2 : bauzinsZulaessig b.bauzins = true <;>
    by_cases h3 : verfallZulaessig b.verfallNachJahren = true <;> by_cases h4 : b.nurTeilEinesGebaeudes = true <;>
    by_cases h5 : b.nurTeilEinesGrundbuchskoerpers = true <;> simp_all

/-- **Satz (feststehender Mangel schlägt offene Wertungen):** Steht ein Mangel aus den Tatsachen fest, ist das Ergebnis `nein`,
    wie auch immer die beiden Wertungen stehen, auch `offen`. -/
theorem mangel_schlaegt_offen (b : Bestellung) (h : tatsachenOk b = false) : zulaessig b = Wertung.nein := by
  unfold zulaessig
  rw [h]
  rfl

/-- **Satz (`ja` genau bei sauberen Tatsachen und zwei verneinten Wertungen):** `zulaessig b = ja` gilt genau dann, wenn
    `tatsachenOk b` gilt und beide Wertungen `nein` sind. -/
theorem zulaessig_ja_gdw (b : Bestellung) :
    zulaessig b = Wertung.ja ↔
      (tatsachenOk b = true ∧ b.aufloesendeBedingung = Wertung.nein ∧ b.weitererBeendigungsgrund = Wertung.nein) := by
  unfold zulaessig
  cases h : tatsachenOk b <;> cases h1 : b.aufloesendeBedingung <;> cases h2 : b.weitererBeendigungsgrund <;>
    simp [Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (Monotonie):** Entscheidet man die offenen Wertungen (verfeinert man sie), verfeinert sich das Ergebnis; ein
    entschiedenes Ergebnis ändert sich nicht mehr. Die Tatsachen bleiben gleich. -/
theorem zulaessig_monoton (b : Bestellung) (a1 a2 : Wertung)
    (h1 : Wertung.Verfeinert b.aufloesendeBedingung a1) (h2 : Wertung.Verfeinert b.weitererBeendigungsgrund a2)
    :
    Wertung.Verfeinert (zulaessig b) (zulaessig { b with aufloesendeBedingung := a1, weitererBeendigungsgrund := a2 }) := by
  unfold zulaessig
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono (Wertung.nicht_mono h1) (Wertung.nicht_mono h2))

/-- **Satz (Verfallsklausel, alle Jahre):** Ist eine Verfallsklausel bei `n` vollen Jahren Rückstand zulässig, dann auch bei
    jedem größeren. -/
theorem verfall_mono (n m : Nat) (h : verfallZulaessig (some n) = true) (hnm : n ≤ m) :
    verfallZulaessig (some m) = true := by
  simp only [verfallZulaessig, decide_eq_true_eq] at h ⊢
  omega

/-- **Satz (Bescheinigung, spätere Anträge):** Ist die Bescheinigung beim Antrag `a'` aktuell und liegt der Antrag `a` nicht
    nach `a'`, aber nicht vor der Bescheinigung, dann war sie auch bei `a` aktuell (für gültige Kalendertage). -/
theorem bescheinigung_spaeter_antrag (b a a' : Datum) (hb : b.gueltig = true) (ha : a.gueltig = true)
    (ha' : a'.gueltig = true) (h' : bescheinigungAktuell b a' = true) (hba : Datum.le b a = true)
    (haa' : Datum.le a a' = true) : bescheinigungAktuell b a = true := by
  unfold bescheinigungAktuell at h' ⊢
  simp only [Bool.and_eq_true] at h' ⊢
  refine ⟨hba, ?_⟩
  have hp : (Datum.plusMonate b 3).gueltig = true := by
    have := Datum.plusMonate_klemmt b 3 hb
    exact this.1
  have e1 := (Datum.le_iff_schluessel a a' ha ha').1 haa'
  have e2 := (Datum.le_iff_schluessel a' _ ha' hp).1 h'.2
  exact (Datum.le_iff_schluessel a _ ha hp).2 (Nat.le_trans e1 e2)

/-! ## Beispiele -/

/-- Beispiel: Baurecht auf 99 Jahre ab 1. 3. 2027 mit Bauzins nach einem Verbraucherpreisindex, Verfallsklausel nach zwei
    Jahren Rückstand, ohne auflösende Bedingung und ohne weitere Kündigungsmöglichkeit: zulässig. -/
def muster : Bestellung where
  beginn := ⟨2027, 3, 1⟩
  ende := ⟨2126, 3, 1⟩
  bauzins := some ⟨true, true, .sonstige⟩
  verfallNachJahren := some 2
  nurTeilEinesGebaeudes := false
  nurTeilEinesGrundbuchskoerpers := false
  aufloesendeBedingung := .nein
  weitererBeendigungsgrund := .nein

/-- Nicht-Leerheit von `zulaessig_ja_gdw` und `mangel_schlaegt_offen`: Das Muster ist zulässig; mit offener Wertung ohne
    Mangel `offen`; mit einem Mangel (Dauer neun Jahre) `nein`, auch bei offener Wertung. -/
theorem ausgaenge :
    zulaessig muster = .ja ∧
    zulaessig { muster with aufloesendeBedingung := .offen } = .offen ∧
    zulaessig { muster with aufloesendeBedingung := .ja } = .nein ∧
    zulaessig { muster with ende := ⟨2036, 3, 1⟩, weitererBeendigungsgrund := .offen } = .nein := by decide

/-- Beispiel zu `maengel_leer_gdw`: Das Muster hat keinen Mangel; mit zwei Mängeln die erwartete Liste. -/
theorem maengel_beispiele :
    maengel muster = [] ∧
    maengel { muster with ende := ⟨2036, 3, 1⟩, verfallNachJahren := some 1 } = [.dauer, .verfallsklausel] ∧
    maengel { muster with nurTeilEinesGebaeudes := true, nurTeilEinesGrundbuchskoerpers := true } =
      [.gebaeudeteil, .grundbuchskoerperteil] ∧
    maengel { muster with bauzins := some ⟨true, true, .wertGrundstueck⟩ } = [.bauzins] := by decide

/-- **§ 3 Abs 1, beide Seiten jeder Grenze:** zehn Jahre sind noch zulässig, ein Tag weniger nicht; hundert Jahre sind noch
    zulässig, ein Tag mehr nicht. Beginn 1. 3. 2027. -/
theorem dauer_grenzen :
    dauerZulaessig ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ = true ∧ dauerZulaessig ⟨2027, 3, 1⟩ ⟨2037, 2, 28⟩ = false ∧
    dauerZulaessig ⟨2027, 3, 1⟩ ⟨2127, 3, 1⟩ = true ∧ dauerZulaessig ⟨2027, 3, 1⟩ ⟨2127, 3, 2⟩ = false := by decide

/-- **§ 4 Abs 2, beide Seiten:** zwei Jahre Rückstand genügen, eines nicht; ohne Klausel ist nichts zu beanstanden. -/
theorem verfall_grenze :
    verfallZulaessig (some 2) = true ∧ verfallZulaessig (some 1) = false ∧ verfallZulaessig (some 0) = false ∧
    verfallZulaessig none = true := by decide

/-- **§ 3 Abs 2, beide Seiten:** Index ja, Bindung an den Grundwert nein, fehlende Fälligkeit oder fehlendes Ausmaß nein,
    kein Bauzins ja. -/
theorem bauzins_wertsicherung :
    bauzinsZulaessig (some ⟨true, true, .keine⟩) = true ∧ bauzinsZulaessig (some ⟨true, true, .sonstige⟩) = true ∧
    bauzinsZulaessig (some ⟨true, true, .wertGrundstueck⟩) = false ∧
    bauzinsZulaessig (some ⟨false, true, .keine⟩) = false ∧ bauzinsZulaessig (some ⟨true, false, .keine⟩) = false ∧
    bauzinsZulaessig none = true := by decide

/-- **§ 13 Satz 2, beide Seiten:** Bescheinigung vom 31. 12. 2026: am 31. 3. 2027 (drei Monate danach) aktuell, am 1. 4. 2027
    nicht mehr; Bescheinigung vom 30. 11. 2026: Klemmregel, Ende 28. 2. 2027; sie ist nach dem Antrag datiert: nicht gültig. -/
theorem bescheinigung_grenze :
    bescheinigungAktuell ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = true ∧ bescheinigungAktuell ⟨2026, 12, 31⟩ ⟨2027, 4, 1⟩ = false ∧
    bescheinigungAktuell ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧ bescheinigungAktuell ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false ∧
    bescheinigungAktuell ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ = false := by decide

end AustrianLawLean.BauRG.Bestellung

import AustrianLawLean.ABGB.Verjaehrung

/-!
# Verjährung des Schadenersatzanspruchs: Kenntnis, Erkundigung, dreißig Jahre, Minderjährige (§§ 1489, 1494 Abs 2 und 3, 1503 Abs 14 ABGB)

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. ABGB § 1489 (`NOR12019236`), § 1494
(`NOR40217803`, geltend seit 1. Jänner 2020 durch BGBl I Nr 105/2019), § 1503 (`NOR40279769`). Eine
Abfrage von § 1489 und § 1494 mit `--datum 2029-01-01` liefert dieselben Dokumentnummern; eine
angekündigte Änderung gibt es im RIS nicht. Fristrechnung und Anerkenntnis stehen in `ABGB.Verjaehrung`;
dieses Modul baut darauf auf (gleiche Datumsrechnung nach § 902 Abs 2).

Zitate:
* **§ 1489 ABGB:** „Jede Entschädigungsklage ist in drei Jahren von der Zeit an verjährt, zu welcher der
  Schade und die Person des Beschädigers dem Beschädigten bekannt wurde, der Schade mag durch
  Übertretung einer Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein. Ist
  dem Beschädigten der Schade oder die Person des Beschädigers nicht bekannt geworden oder ist der Schade
  aus einer oder mehreren gerichtlich strafbaren Handlungen, die nur vorsätzlich begangen werden können
  und mit mehr als einjähriger Freiheitsstrafe bedroht sind, entstanden, so erlischt das Klagerecht nur
  nach dreißig Jahren.“
* **§ 1494 Abs 2 ABGB:** „Gegen eine minderjährige Person beginnt die Ersitzungs- und Verjährungszeit so
  lange nicht zu laufen, als sie keinen gesetzlichen Vertreter hat oder ihr gesetzlicher Vertreter an der
  Wahrnehmung ihrer Rechte gehindert ist. Unabhängig davon beginnt die Frist nach § 1489 Satz 2 zweiter
  Fall vor Vollendung des achtzehnten Lebensjahres des Geschädigten nicht zu laufen.“
* **§ 1494 Abs 3 ABGB:** „Die einmal angefangene Ersitzungs- oder Verjährungszeit läuft zwar fort; sie
  kann aber nie früher als zwei Jahre nach Wegfall der Hindernisse enden.“
* **§ 1503 Abs 14 ABGB (Übergangsrecht):** „§ 1494 Abs. 2 in der Fassung dieses Bundesgesetzes tritt mit
  01.01.2020 in Kraft und ist auf alle Schadenersatzansprüche anzuwenden, die zu diesem Zeitpunkt noch nicht
  verjährt sind.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §1489"` und `"ABGB §1494"` beim OGH (Justiz); die Entscheidungstexte
wurden im RIS selbst gelesen.
* **RS0034951** (Norm § 1489 II B, D): „Die Verjährungsfrist des § 1489 ABGB beginnt mit dem Zeitpunkte zu
  laufen, in dem dem Geschädigten sowohl der Schaden und die Person des Schädigers als auch die
  Schadensursache bekannt geworden ist.“ Das präzisiert die „Kenntnis“ des Wortlauts (der Sachverhalt, der
  den Anspruch begründet, gehört dazu: RS0034524 unten, Kausalzusammenhang RS0034366); es ist die enge Lesart
  (nur Schaden und Schädiger), die dahinter zurückbleibt. Keine Spannung; die fiktive Kenntnis bei Erkundigung
  steht unter `## Spannungen`.
* **RS0034524**: „Die Kenntnis des Sachverhaltes, der den Grund des Entschädigungsanspruches darstellt,
  beginnt erst, wenn dem Beschädigten der Sachverhalt soweit bekannt wurde, dass er eine Klage mit
  Aussicht auf Erfolg anstellen hätte können.“
* **RS0034327** (Erkundigungsobliegenheit): „Wenn der Geschädigte die für die erfolgversprechende
  Anspruchsverfolgung notwendigen Voraussetzungen ohne nennenswerte Mühe in Erfahrung bringen kann, gilt
  die Kenntnisnahme schon als in dem Zeitpunkt erlangt, in welchem sie ihm bei angemessener Erkundigung
  zuteil geworden wäre. Dabei ist auf die Umstände des konkreten Falles abzustellen. Die
  Erkundigungspflicht des Geschädigten darf nicht überspannt werden.“ Entscheidungstext **OGH 1 Ob 535/90,
  4. April 1990**: „Nur wenn der Geschädigte diese für die erfolgversprechende Anspruchsverfolgung
  notwendige Voraussetzungen ohne nennenswerte Mühe in Erfahrung bringen könnte, gilt die Kenntnisnahme
  schon als in dem Zeitpunkt erlangt, in welchem sie den Berechtigten bei angemessener Erkundigung
  zuteil geworden wäre“. Ob die Erkundigung „ohne nennenswerte Mühe“ möglich war, ist Wertung: im Modell
  der Parameter `Wissen.beiErkundigung`. **RS0113916**: „Bei der Frage des Ausmaßes der Erkundungspflicht des
  Geschädigten über den die Verjährungsfrist auslösenden Sachverhalt kommt es immer auf die Umstände des
  Einzelfalles an“.
* **RS0083144** (Verstärkter Senat **OGH 1 Ob 621/95, 19. Dezember 1995**): „Die kurze Verjährung von
  Ersatzansprüchen (§ 1489 erster Satz ABGB) beginnt nicht vor dem tatsächlichen Eintritt des Schadens zu
  laufen.“ Im Modell: Kenntnis nie vor `schadenseintritt`.
* **RS0034502**: „Der Beginn des Ablaufs der dreißigjährigen Verjährungsfrist ist unabhängig davon, wann der
  Schaden selbst eingetreten ist sowie ob und wann der Geschädigte davon Kenntnis erlangt hat.“ Dazu
  **RS0133416** (Entscheidungstext **OGH 4 Ob 178/20k, 26. November 2020**, Verstärkung der ständigen
  Rechtsprechung): „Auf den Zeitpunkt des Schadenseintritts kommt es nicht an. Mit Ablauf dieser langen,
  objektiven Verjährungsfrist ist der späteste Zeitpunkt für die Geltendmachung des Ersatzanspruchs
  verstrichen.“ Aus dem Entscheidungstext (Randzahl 16): „Daraus, dass diese Bestimmung die
  Schadensverursachung als Anknüpfungspunkt wählt, folgt gleichzeitig, dass die 30-jährige
  Verjährungsfrist mit der schadensverursachenden Handlung zu laufen beginnt.“ Das stützt sich nach dem
  Gericht schon auf den Wortlaut; deshalb keine Spannung.
* **RS0034432**: „Verjährung von Ansprüchen aus einer oder mehreren gerichtlichen strafbaren Handlungen,
  die nur vorsätzlich begangen werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind,
  erst in dreißig Jahren, ohne daß hiezu eine strafgerichtliche Verurteilung erforderlich wäre.“
* **RS0034456**: „Für den Beginn der Verjährungsfrist ist der Beklagte beweispflichtig.“ **RS0034647**:
  „Wer sich auf eine Hemmung der Verjährung beruft, muss auch nachweisen, dass zufolge eines konkreten
  Sachverhaltes eine solche Hemmung eingetreten ist.“ (Beweislast, im Modell nicht abgebildet.)
* **RS0126098** (Norm § 1494): „Im Fall der Ablaufhemmung kann ein Recht unabhängig von bereits
  verstrichenen Fristen nicht vor Ablauf eines bestimmten Zeitraums nach Wegfall des Hindernisses
  verjähren.“ **RS0122386** beschreibt § 1494 noch nach der Fassung vor 1. Juli 2018 („Satz 1“ und „Satz 2“);
  die Unterscheidung zwischen Beginnhemmung und Ablaufhemmung gilt auch in Abs 2 und 3 der heutigen Fassung.

## Spannungen

### Die fiktive Kenntnis bei zumutbarer Erkundigung steht nicht im Wortlaut des § 1489
**Art:** Ergänzung

**Wortlaut:** § 1489 Satz 1 ABGB „[…] von der Zeit an verjährt, zu welcher der Schade und die Person des Beschädigers dem Beschädigten bekannt wurde […]“ (`NOR12019236`)

**Rechtsprechung:** OGH RS0034327: „Wenn der Geschädigte die für die erfolgversprechende Anspruchsverfolgung notwendigen Voraussetzungen ohne nennenswerte Mühe in Erfahrung bringen kann, gilt die Kenntnisnahme schon als in dem Zeitpunkt erlangt, in welchem sie ihm bei angemessener Erkundigung zuteil geworden wäre.“ Dagegen RS0034686 (zur Person des Ersatzpflichtigen): „Die bloße Möglichkeit der Kenntnis genügt nicht“; die Rechtsprechung sieht keinen Widerspruch, weil die Fiktion nur bei Erkundigung „ohne nennenswerte Mühe“ eingreift.

**Modell:** Das Modell folgt RS0034327 (`kenntnis`, `Wissen.beiErkundigung`, `Wissen.zeitpunkt`). Die Kenntnis der Ursache (RS0034951) ist nur Präzisierung der Kenntnis des Sachverhalts, keine Spannung; `wortlaut_strenger_als_rechtsprechung` zeigt, was die enge Lesart (nur Schaden und Schädiger, `kenntnisWortlaut`) ergäbe: Frist bis 15. September 2026 statt 6. Dezember 2026.

## Befunde

* **Dreißig Jahre sind eine Höchstgrenze (`ende_hoechstens_dreissig_jahre`):** Ohne Hemmung endet die
  Klagefrist nie später als 30 Jahre nach der schädigenden Handlung, auch wenn die Kenntnis erst spät
  eintritt (`hoechstfrist_beispiel`: Kenntnis 2045, Handlung 2005, Ende 2035).
* **Keine kurze Frist bei Vorsatzstraftat (`vorsatzstraftat_ohne_kurze_frist`):** Bei Schaden aus einer nur
  vorsätzlich begehbaren Straftat mit mehr als einjähriger Strafdrohung gibt es nur die 30 Jahre.
* **Neu seit 2020, auch für Altfälle (`satz2_beginn_nicht_vor_18`, `satz2_altfall`):** Für diese Taten beginnt
  die 30-Jahres-Frist nicht vor dem 18. Geburtstag des Geschädigten (§ 1494 Abs 2 Satz 2); das gilt nach
  § 1503 Abs 14 auch für Ansprüche, die am 1. Jänner 2020 noch nicht verjährt waren.
* **Kenntnis nie vor dem Schaden (`kenntnis_nicht_vor_schadenseintritt`) und Erkundigung nie später
  (`erkundigung_nie_spaeter`):** Die Frist beginnt nicht vor dem Eintritt des Schadens (RS0083144); die
  Erkundigungsobliegenheit zieht den Zeitpunkt nur vor, nie nach hinten.

**Annahmen:** (1) Die Daten liegen ab dem Jahr 2000 (Tageszählung `Grundlagen.Datum`). (2) Ob die
Erkundigung „ohne nennenswerte Mühe“ möglich war, gibt der Aufrufer vor (`beiErkundigung`). (3) Nach
Anerkenntnis, Klage und § 903 Satz 3 siehe `ABGB.Verjaehrung` und `ABGB.VerjaehrungHemmung`. (4) Die
Ablaufhemmung nach Abs 3 und die Beginnhemmung nach Abs 2 Satz 1 und Abs 1 gibt der Aufrufer als
`hindernisWegfall` vor, wie in `ABGB.Verjaehrung`.

## Nicht modelliert

* Beweislast (RS0034456, RS0034647), Ausmaß der Erkundigung im Einzelnen, Teilschäden und Folgeschäden
  (neuer Lauf für Spätschäden, nur Feststellungsinteresse), Dauerschäden, Verjährung bei Mehrheit von
  Schädigern, Rückgriff (§ 896), Kenntnis des Rechtsnachfolgers oder Vertreters, Amtshaftung (`AHG.Haftung`).
* Ob eine Tat eine gerichtlich strafbare Handlung dieser Art ist (Parameter `vorsatzstraftat`; eine
  Verurteilung ist nach RS0034432 nicht nötig).
* Anerkenntnis der 30-Jahres-Frist (RS0032394 nennt nur die dreijährige).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.VerjaehrungSchadenersatz

open AustrianLawLean.AVG.Fristen

/-! ## Kenntnis -/

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if a.toTag ≤ b.toTag then b else a

/-- Wissen des Geschädigten um einen der drei Umstände (Schaden, Schädiger, Ursache): `tatsaechlich` ist der
    Tag der wirklichen Kenntnis (§ 1489 Satz 1), `beiErkundigung` der Tag, an dem er sie bei angemessener
    Erkundigung ohne nennenswerte Mühe erlangt hätte (RS0034327). Die Wertung „ohne nennenswerte Mühe“ trifft
    der Aufrufer, indem er das Feld füllt oder leer lässt. -/
structure Wissen where
  /-- Tag der tatsächlichen Kenntnis, `none`: nie bekannt geworden. -/
  tatsaechlich : Option Datum := none
  /-- Tag, an dem die Kenntnis bei angemessener Erkundigung zuteil geworden wäre. -/
  beiErkundigung : Option Datum := none
  deriving DecidableEq, Repr

/-- Maßgeblicher Tag der Kenntnis: der frühere von tatsächlicher und fiktiver Kenntnis (RS0034327). -/
def Wissen.zeitpunkt (w : Wissen) : Option Datum :=
  match w.tatsaechlich, w.beiErkundigung with
  | some a, some b => some (if b.toTag < a.toTag then b else a)
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- Sachverhalt einer Schadenersatzforderung für die Verjährung. -/
structure Fall where
  /-- Tag der schadensverursachenden Handlung (Beginn der 30 Jahre, RS0034502). -/
  handlung : Datum
  /-- Tag des tatsächlichen Eintritts des Schadens (RS0083144). -/
  schadenseintritt : Datum
  /-- Wissen um den Schaden. -/
  schaden : Wissen := {}
  /-- Wissen um die Person des Schädigers (§ 1489 Satz 1). -/
  schaediger : Wissen := {}
  /-- Wissen um die Schadensursache (RS0034951). -/
  ursache : Wissen := {}
  /-- § 1489 Satz 2 zweiter Fall: Schaden aus einer nur vorsätzlich begehbaren Straftat mit mehr als
      einjähriger Freiheitsstrafe. -/
  vorsatzstraftat : Bool := false
  /-- Geburtstag des Geschädigten (für § 1494 Abs 2 Satz 2), falls bekannt. -/
  geburt : Option Datum := none
  /-- Wegfall eines Hindernisses nach § 1494 (Ablaufhemmung, Abs 3), falls ein solches bestand. -/
  hindernisWegfall : Option Datum := none
  deriving DecidableEq, Repr

/-- Beginn der kurzen Frist nach der engen Lesart des § 1489 Satz 1: der spätere Tag der Kenntnis von Schaden
    und Schädiger, nie vor dem Eintritt des Schadens. Ohne Ursache und ohne Erkundigung; nur für den
    Vergleich mit der Rechtsprechung. -/
def kenntnisWortlaut (f : Fall) : Option Datum :=
  match f.schaden.tatsaechlich, f.schaediger.tatsaechlich with
  | some a, some b => some (spaeter (spaeter a b) f.schadenseintritt)
  | _, _ => none

/-- Beginn der kurzen Frist nach der Rechtsprechung: Schaden, Schädiger und Ursache bekannt (RS0034951), je mit
    Erkundigung (RS0034327), nie vor dem Eintritt des Schadens (RS0083144); `none`: noch nicht bekannt. -/
def kenntnis (f : Fall) : Option Datum :=
  match f.schaden.zeitpunkt, f.schaediger.zeitpunkt, f.ursache.zeitpunkt with
  | some a, some b, some c => some (spaeter (spaeter (spaeter a b) c) f.schadenseintritt)
  | _, _, _ => none

/-! ## Die Fristen -/

/-- Ende der kurzen Frist (§ 1489 Satz 1: drei Jahre ab Kenntnis, Fristende nach § 902 Abs 2, mit
    Ablaufhemmung nach § 1494 Abs 3). `none`: Die kurze Frist läuft nicht, weil Schaden, Schädiger oder
    Ursache nicht bekannt sind oder weil Satz 2 zweiter Fall gilt. -/
def kurzEnde (f : Fall) : Option Tag :=
  if f.vorsatzstraftat then none
  else (kenntnis f).map fun k =>
    Verjaehrung.ende { frist := .schadenersatz, beginn := k, hindernisWegfall := f.hindernisWegfall }

/-- Übergangsrecht § 1503 Abs 14: § 1494 Abs 2 Satz 2 gilt für Schadenersatzansprüche, die am 1. Jänner
    2020 noch nicht verjährt waren, gerechnet nach der alten Frist (30 Jahre ab der Handlung). -/
def satz2Anwendbar (f : Fall) : Bool :=
  decide (tagNr 2020 1 1 ≤ Verjaehrung.endeNach 30 f.handlung)

/-- Beginn der 30 Jahre: die Handlung (RS0034502); bei Vorsatzstraftat eines Minderjährigen nicht vor dem 18.
    Geburtstag (§ 1494 Abs 2 Satz 2, mit Übergangsrecht § 1503 Abs 14). -/
def langBeginn (f : Fall) : Datum :=
  match f.vorsatzstraftat, f.geburt with
  | true, some g => if satz2Anwendbar f then spaeter f.handlung (plusJahre g 18) else f.handlung
  | _, _ => f.handlung

/-- Ende der langen Frist (§ 1489 Satz 2: dreißig Jahre), mit Ablaufhemmung nach § 1494 Abs 3. -/
def langEnde (f : Fall) : Tag :=
  Verjaehrung.ende { frist := .dreissig, beginn := langBeginn f, hindernisWegfall := f.hindernisWegfall }

/-- Letzter Tag der Klagefrist: das frühere von kurzem und langem Ende, die kurze Frist nur, wenn sie läuft. -/
def ende (f : Fall) : Tag :=
  match kurzEnde f with
  | some k => min k (langEnde f)
  | none => langEnde f

/-- Ob die Klage am Tag `klage` noch rechtzeitig ist (Rechtsfolgen erst mit Ablauf des letzten Tages,
    § 903 Satz 2). Die Verschiebung nach § 903 Satz 3 steht in `ABGB.VerjaehrungHemmung`. -/
def rechtzeitig (f : Fall) (klage : Tag) : Bool := decide (klage ≤ ende f)

/-! ## Sätze -/

theorem spaeter_ge_links (a b : Datum) : a.toTag ≤ (spaeter a b).toTag := by
  by_cases h : a.toTag ≤ b.toTag
  · simp [spaeter, h]
  · simp [spaeter, h]

theorem spaeter_ge_rechts (a b : Datum) : b.toTag ≤ (spaeter a b).toTag := by
  by_cases h : a.toTag ≤ b.toTag
  · simp [spaeter, h]
  · have := Nat.le_of_lt (Nat.lt_of_not_le h)
    simp [spaeter, h, this]

/-- Befund (RS0083144): Die Kenntnis, die die Frist in Lauf setzt, liegt nie vor dem Eintritt des Schadens. -/
theorem kenntnis_nicht_vor_schadenseintritt (f : Fall) (k : Datum) (h : kenntnis f = some k) :
    f.schadenseintritt.toTag ≤ k.toTag := by
  unfold kenntnis at h
  split at h
  · cases h; exact spaeter_ge_rechts _ _
  · cases h

/-- Befund (RS0034327): Die Erkundigung zieht die Kenntnis nur vor. Ist die tatsächliche Kenntnis am Tag `a`,
    liegt der maßgebliche Tag nie nach `a`, auch wenn eine fiktive Kenntnis angegeben ist. -/
theorem erkundigung_nie_spaeter (a : Datum) (b : Option Datum) :
    ∃ z, ({ tatsaechlich := some a, beiErkundigung := b } : Wissen).zeitpunkt = some z ∧
      z.toTag ≤ a.toTag := by
  cases b with
  | none => exact ⟨a, rfl, Nat.le_refl _⟩
  | some b =>
    unfold Wissen.zeitpunkt
    by_cases h : b.toTag < a.toTag
    · exact ⟨b, by simp [h], Nat.le_of_lt h⟩
    · exact ⟨a, by simp [h], Nat.le_refl _⟩

/-- Befund (§ 1489 Satz 2 zweiter Fall): Bei Schaden aus einer Vorsatzstraftat läuft keine kurze Frist. -/
theorem vorsatzstraftat_ohne_kurze_frist (f : Fall) (h : f.vorsatzstraftat = true) : kurzEnde f = none := by
  simp [kurzEnde, h]

/-- Befund (§ 1489 Satz 2, absolute Höchstfrist): Ohne Hemmung und ohne Vorsatzstraftat endet die Frist
    spätestens 30 Jahre nach der Handlung, egal wann Schaden eintritt oder bekannt wird. -/
theorem ende_hoechstens_dreissig_jahre (f : Fall) (hw : f.hindernisWegfall = none)
    (hv : f.vorsatzstraftat = false) :
    ende f ≤ Verjaehrung.endeNach 30 f.handlung := by
  have hl : langEnde f = Verjaehrung.endeNach 30 f.handlung := by
    simp [langEnde, langBeginn, hw, hv, Verjaehrung.ende, Verjaehrung.endeNachAnerkenntnis,
      Verjaehrung.Frist.jahre]
  unfold ende
  split
  · rw [← hl]; exact Nat.min_le_right _ _
  · rw [hl]; exact Nat.le_refl _

/-- Befund (§ 1494 Abs 2 Satz 2): Bei Vorsatzstraftat und bekanntem Geburtstag beginnt die 30-Jahres-Frist
    nicht vor dem 18. Geburtstag, sofern das neue Recht anwendbar ist (§ 1503 Abs 14). -/
theorem satz2_beginn_nicht_vor_18 (f : Fall) (g : Datum) (hv : f.vorsatzstraftat = true)
    (hg : f.geburt = some g) (hs : satz2Anwendbar f = true) :
    (plusJahre g 18).toTag ≤ (langBeginn f).toTag := by
  simp only [langBeginn, hv, hg, hs, ite_true]
  exact spaeter_ge_rechts _ _

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Schaden und Schädiger am 15. September 2023 bekannt, die Ursache erst durch ein Gutachten am 6. Dezember 2023
    (der Schaden trat am 1. September 2023 ein, die Handlung war im Juni 2022). -/
def wasserschaden : Fall :=
  { handlung := ⟨2022, 6, 1⟩, schadenseintritt := ⟨2023, 9, 1⟩,
    schaden := { tatsaechlich := some ⟨2023, 9, 15⟩ },
    schaediger := { tatsaechlich := some ⟨2023, 9, 15⟩ },
    ursache := { tatsaechlich := some ⟨2023, 12, 6⟩ } }

/-- Nach der engen Lesart (nur Schaden und Schädiger) endete die Frist am 15. September 2026, nach der
    Rechtsprechung (Ursache, RS0034951) am 6. Dezember 2026. -/
theorem wortlaut_strenger_als_rechtsprechung :
    (kenntnisWortlaut wasserschaden).map (fun k => Verjaehrung.endeNach 3 k) = some (tagNr 2026 9 15) ∧
    kurzEnde wasserschaden = some (tagNr 2026 12 6) := by
  decide

/-- Beispiele zu Kenntnis und Erkundigung: Ohne Ursache läuft nichts; wäre die Ursache bei angemessener
    Erkundigung schon am 1. Oktober 2023 zu erfahren gewesen, beginnt die Frist am 1. Oktober 2023; die Kenntnis
    liegt nie vor dem Schadenseintritt (Erkundigung schon im August 2023 ändert nichts). -/
theorem kenntnis_beispiele :
    kenntnis { wasserschaden with ursache := {} } = none ∧
    kenntnis { wasserschaden with ursache := { tatsaechlich := some ⟨2023, 12, 6⟩,
                                                beiErkundigung := some ⟨2023, 10, 1⟩ } }
      = some ⟨2023, 10, 1⟩ ∧
    kenntnis { wasserschaden with ursache := { tatsaechlich := some ⟨2023, 12, 6⟩,
                                                beiErkundigung := some ⟨2023, 8, 1⟩ } }
      = some ⟨2023, 9, 15⟩ ∧
    kurzEnde { wasserschaden with ursache := {} } = none := by
  decide

/-- Beispiel zur Höchstgrenze: Handlung 2005, Schaden und Kenntnis erst 2045. Die kurze Frist reichte bis 2048;
    die 30 Jahre enden 2035. -/
theorem hoechstfrist_beispiel :
    let f : Fall := { handlung := ⟨2005, 3, 1⟩, schadenseintritt := ⟨2045, 1, 10⟩,
                      schaden := { tatsaechlich := some ⟨2045, 1, 10⟩ },
                      schaediger := { tatsaechlich := some ⟨2045, 1, 10⟩ },
                      ursache := { tatsaechlich := some ⟨2045, 1, 10⟩ } }
    kurzEnde f = some (tagNr 2048 1 10) ∧ ende f = tagNr 2035 3 1 ∧
    rechtzeitig f (tagNr 2035 3 1) = true ∧ rechtzeitig f (tagNr 2035 3 2) = false := by
  decide

/-- Beispiel zu § 1494 Abs 2 Satz 2 und § 1503 Abs 14: Ein Kind (geboren am 1. Mai 2001) wird am 10. März 2003
    durch eine Vorsatzstraftat geschädigt. Die 30 Jahre beginnen am 18. Geburtstag (1. Mai 2019) und enden am
    1. Mai 2049, nach altem Recht am 10. März 2033; ohne Vorsatzstraftat bleibt es bei der Handlung als
    Beginn. -/
theorem satz2_altfall :
    let f : Fall := { handlung := ⟨2003, 3, 10⟩, schadenseintritt := ⟨2003, 3, 10⟩, vorsatzstraftat := true,
                      geburt := some ⟨2001, 5, 1⟩ }
    satz2Anwendbar f = true ∧ langEnde f = tagNr 2049 5 1 ∧
    kurzEnde f = none ∧ ende f = tagNr 2049 5 1 ∧
    langEnde { f with vorsatzstraftat := false } = tagNr 2033 3 10 := by
  decide

end AustrianLawLean.ABGB.VerjaehrungSchadenersatz

import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Strafvollzug: Strafzeit, Strafantritt, gemeinnützige Leistungen und Entlassungstag (§§ 3, 3a, 148, 156a StVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), BGBl. Nr. 144/1969: § 3
(`NOR40281182`), § 3a (`NOR40114277`), § 148 (`NOR40269742`), § 156a (`NOR12037158`); Strafgesetzbuch (StGB) § 38
(`NOR12029580`). Eine Abfrage mit `--datum 2030-01-01` liefert für alle diese Paragraphen dieselben Dokumentnummern; eine
kundgemachte künftige Fassung gibt es nicht. Die Fassung der meisten Paragraphen des StVG gilt seit 1. November 2026;
das Modell rechnet nur mit der Fassung vom 9. Dezember 2026.

Dieses Modul ist die Grundlage der anderen Module von AP 154 (`StVG.BedingteEntlassung`, `StVG.Vollzugsformen`,
`StVG.Ausgang`, `StVG.Hausarrest`, `StVG.Arbeitsverguetung`): Es legt fest, wie die Strafzeit gezählt wird.

Zitate:
* **§ 3 Abs 1 Satz 3 StVG:** „Der Vollzug einer Ersatzfreiheitsstrafe hat jedoch zu unterbleiben, soweit der Verurteilte die
  ausständige Geldstrafe erlegt, durch eine öffentliche Urkunde nachweist, dass sie gezahlt ist, oder gemeinnützige Leistungen
  (§ 3a) erbringt.“
* **§ 3 Abs 2 Satz 1 StVG:** „Tritt ein Verurteilter, der sich auf freiem Fuße befindet, die Strafe nicht sofort an, so ist er
  schriftlich aufzufordern, die Strafe binnen einem Monat nach der Zustellung anzutreten.“
* **§ 3a Abs 1 StVG:** „Vier Stunden gemeinnütziger Leistungen entsprechen einem Tag der Freiheitsstrafe.“ und „Der Zeitraum für
  die Erbringung der gemeinnützigen Leistungen darf nicht länger bemessen werden, als der Verurteilte bei wöchentlich zehn
  Arbeitsstunden benötigen würde.“ und „Die Erbringung gemeinnütziger Leistungen bei Freiheitsstrafen, die neun Monate oder
  länger dauern, ist nicht zulässig.“
* **§ 3a Abs 2 StVG:** „Danach muss der Verurteilte innerhalb eines Monats ein Einvernehmen mit einer geeigneten Einrichtung
  erreichen und dies dem Gericht mitteilen.“
* **§ 148 Abs 1 StVG:** „Hat ein Strafgefangener die Strafzeit abzüglich des davon etwa unbedingt oder bedingt nachgesehenen oder
  nachgelassenen Teiles in Strafhaft zugebracht, so ist er zu entlassen.“
* **§ 148 Abs 2 StVG:** „Die Strafgefangenen sind jeweils innerhalb der ersten beiden Amtsstunden des Entlassungstages zu
  entlassen. Endet die Strafzeit (Abs. 1) jedoch vor dem Beginn der Amtsstunden oder an einem Tag, an dem keine Amtsstunden
  abgehalten werden, so ist so vorzugehen, als ob die Strafzeit an dem letzten vorangehenden Tag endete, an dem Amtsstunden
  abgehalten werden. Dies gilt auch, wenn die Strafzeit am Karfreitag, am 2. November, sofern dieser Tag auf einen Freitag fällt,
  am 24. Dezember oder am 31. Dezember endet.“
* **§ 156a StVG:** „Wird die Strafhaft in unmittelbarem Anschluß an die Untersuchungshaft vollzogen, so ist für die Berechnung der
  Fristen nach den §§ 154 Abs. 2 und 156 die gemäß den §§ 38 und 66 des Strafgesetzbuches anzurechnende Zeit der Vorhaft der
  Strafzeit hinzuzurechnen.“
* **§ 38 Abs 1 StGB:** „Die verwaltungsbehördliche und die gerichtliche Verwahrungshaft und die Untersuchungshaft sind auf
  Freiheitsstrafen und Geldstrafen anzurechnen, wenn der Täter die Haft 1. in einem Verfahren wegen der Tat, für die er bestraft
  wird, oder 2. sonst nach der Begehung dieser Tat wegen des Verdachtes einer mit Strafe bedrohten Handlung erlitten hat, und zwar
  in beiden Fällen nur soweit die Haft nicht bereits auf eine andere Strafe angerechnet oder der Verhaftete dafür entschädigt
  worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StVG §148"` (ein Treffer), `"StVG §3a"` (keine Treffer), `"StVG §3"`, `"StGB §38"` und `"StGB §46"` (Justiz). Zur Berechnung von Fristen im Strafvollzug enthält das StVG keine eigene Regel;
§ 17 Abs 1 Z 3 StVG ordnet nur für das Verfahren des Vollzugsgerichts die sinngemäße Geltung der Strafprozessordnung an, und § 84 StPO betrifft die in der StPO selbst „normierten Fristen“. Gefunden und für
das Modell von Belang:
* **RS0087340 (OGH 9Os110/76, 22.9.1976, zu § 1 Z 5 StVG, noch zur früheren Fassung des § 46 StGB):** »Die gemäß § 1 Z 5 StVG kürzeste zu messende Strafzeit ist eine Stunde; daher sind Minuten jeweils zu
  Gunsten des Verurteilten abzurunden oder aufzurunden (bei der Berechnung des Strafdrittels oder der Strafhälfte auf die volle Stunde aufzurunden, bei der Berechnung der Probezeit darauf abzurunden).« Das Modell
  rechnet in ganzen Tagen. Die Hälfte und zwei Drittel einer in ganzen Tagen gemessenen Strafe sind immer ganze Stunden (24 ist durch 2 und 3 teilbar), eine Rundung nach diesem Rechtssatz ist daher bei
  tagesgenauer Rechnung nie nötig; ob die Strafzeit nach Stunden zu messen ist (etwa bei Strafantritt zu einer bestimmten Uhrzeit), bildet das Modell nicht ab.
* **RS0058930 (OGH 10Os199/82, 31.1.1983, zu § 148 ff StVG):** »Mit Beendigung der Strafzeit ist der Strafgefangene zu entlassen; hiezu sind die in §§ 149 f StVG vorgesehenen Maßnahmen unverzüglich zu veranlassen.«
  Das entspricht `Vollzug.endeTag` als dem Tag, an dem nicht mehr in Strafhaft anzuhalten ist.
* **RS0087254 (OGH 10Os99/70 u. a., 17.9.2020, zu § 1 Z 4 StVG):** »Aus dem § 1 Z 4 StVG ergibt sich nicht, dass auf Grund mehrerer Urteile nacheinander zu vollziehende gleichartige Freiheitsstrafen eine
  einheitliche Strafzeit darstellen.« Das Modell rechnet eine einzige Freiheitsstrafe; das Zusammentreffen mehrerer Strafen ist nicht modelliert (siehe `StVG.BedingteEntlassung`, Nicht modelliert).

## Befunde

* **Strafende (`endeTag_erreicht`):** Am Tag `endeTag` ist die Strafzeit unter Einrechnung der Vorhaft verbüßt; ein Tag früher noch
  nicht (`endeTag_erster_tag`), solange die Strafzeit länger ist als die Vorhaft.
* **Der Entlassungstag rückt nie nach hinten (`entlassungstag_nie_nach_dem_ende`):** Fällt das Ende der Strafzeit auf einen Tag
  ohne Amtsstunden (Samstag, Sonntag, Feiertag, Karfreitag, 24. oder 31. Dezember), wird am letzten vorangehenden Tag mit
  Amtsstunden entlassen; das Modell rechnet das über höchstens vierzehn Tage (`rueckwaerts_amtstag`).
* **Gemeinnützige Leistungen (`gemeinnuetzig_vier_stunden_je_tag`):** Je Tag Ersatzfreiheitsstrafe vier Stunden; bei 30 Tagen 120
  Stunden und höchstens zwölf Wochen Frist; bei Freiheitsstrafen von neun Monaten oder länger nie (`gemeinnuetzig_ab_neun_monaten_nie`).

## Annahmen (Lesart)

* **Zählung:** Der Strafantritt ist der erste Tag der Strafzeit; Monate zählen mit der Klemmregel des Repositories
  (`AVG.Fristen.plusMonate`: fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats). `endeTag` ist der erste Tag, an dem die
  Strafzeit voll verbüßt ist; der letzte Tag der Strafzeit ist der Vortag. Das StVG sagt zur Berechnung nichts; die Zählung ist eine
  Lesart ohne Rechtsprechungsfund und keine Anordnung des Gesetzes (§ 902 ABGB, § 32 AVG, §§ 125, 126 ZPO sind hier nicht angeordnet).
* **Fristen des § 3 Abs 2 und § 3a Abs 2:** „binnen einem Monat nach der Zustellung“ endet nach `plusMonate`; ein Hinausschieben bei
  Samstag, Sonntag oder Feiertag ist nicht angeordnet und wird nicht gerechnet.
* **Wochenzahl in § 3a Abs 1:** „bei wöchentlich zehn Arbeitsstunden benötigen würde“: Das Modell rundet auf ganze Wochen auf
  (Lesart; das Gesetz sagt nichts zur Rundung).
* **Kalender:** Feiertage liefert § 7 Abs 2 ARG (`ARG.Feiertage.istFeiertag`) für jedes Jahr, der Katalog von heute gilt auch für andere Jahre.
  Ob an einem gesetzlichen Feiertag „Amtsstunden abgehalten werden“, entscheidet die Anstalt; das Modell nimmt an: nein.
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `mehr_vorhaft_nie_spaeter`, `rueckwaerts_amtstag` und die Beispiele.
* **Vorhaft:** `vorhaft` ist die nach § 38 StGB anzurechnende Zeit in Tagen und gilt als verbüßt; Unterbrechungen und nicht
  eingerechnete Zeiten stehen in `nichtEingerechnet` (§ 99 Abs 4 StVG).

## Nicht modelliert

* Die Anrechnung nach § 66 StGB (Auslieferungs- und andere Haft im Ausland) und die Frage, ob die Vorhaft schon anderweitig
  angerechnet ist; die Zusammenrechnung mehrerer Freiheitsstrafen (§ 46 Abs 5 StGB).
* Die Entlassung auf richterliche Anordnung (§ 148 Abs 3), Uhrzeiten. Die Abweichungen für Strafzeiten bis zwei Wochen und
  bis zu einem Monat (§ 156 Abs 1 und 2) stehen in `StVG.Entlassung`.
* Die Anordnung des Vollzugs durch das Gericht (§ 3 Abs 1 Satz 1), Vorführung und
  Fahndung (§ 3 Abs 2 bis 3), Verfahren und Widerruf des Aufschubs bei gemeinnützigen Leistungen (§ 3a Abs 3 bis 5). Der Aufschub nach §§ 5 bis 7 steht in `StVG.Aufschub`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 3a, 148, 156a StVG, § 38 StGB (Strafzeit, Strafende, Anrechnung der Vorhaft, Entlassungstag, Antritts- und Einvernehmensfristen, gemeinnützige Leistungen), OGH RS0087340, RS0058930, RS0087254 | `endeTag_erreicht`, `mehr_vorhaft_nie_spaeter`, `entlassungstag_nie_nach_dem_ende`, `gemeinnuetzig_ab_neun_monaten_nie`, `hoechstWochen_mono`

namespace AustrianLawLean.StVG.Strafzeit

open AustrianLawLean.AVG.Fristen

/-- Die Dauer einer zeitlichen Freiheitsstrafe: ganze Monate und Tage (so wird sie ausgesprochen). Das Modell nimmt `tage ≤ 30` an (Lesart): Mehr Tage gehören in die Monate; `uebersteigt`
    und `gemeinnuetzigZulaessig` vergleichen nur die Monate und prüfen `tage` bloß gegen 0. -/
structure Strafzeit where
  /-- Ganze Monate. -/
  monate : Nat
  /-- Zusätzliche Tage. -/
  tage : Nat := 0
  deriving DecidableEq, Repr

/-- Eine Freiheitsstrafe im Vollzug: Antritt, Dauer und die Zeiten, die nach dem Gesetz hinzu- oder abgerechnet werden. -/
structure Vollzug where
  /-- Erster Tag der Strafzeit (Strafantritt, bei Vorhaft der Tag der Rechtskraft oder des Strafantritts; Lesart). -/
  antritt : Datum
  /-- Verhängte Strafzeit. -/
  strafzeit : Strafzeit
  /-- Nach § 38 StGB anzurechnende Vorhaft in Tagen (§ 156a StVG): sie gilt als verbüßt. -/
  vorhaft : Nat := 0
  /-- Zeit in Tagen, die nach § 99 Abs 4 StVG nicht in die Strafzeit eingerechnet wird (außerhalb der Strafhaft verbracht). -/
  nichtEingerechnet : Nat := 0
  /-- Bedingt oder unbedingt nachgesehener oder nachgelassener Teil der Strafzeit in Tagen (§ 148 Abs 1 StVG), etwa der bedingt nachgesehene Teil einer teilbedingten Strafe (§ 43a StGB). Die Hälfte
      und die zwei Drittel nach § 46 Abs 1 StGB und § 152 StVG und die voraussichtlich noch zu verbüßende Strafzeit (§ 99, § 99a) rechnen vom Rest (`zuVerbuessen`), nicht von der verhängten Strafzeit (Lesart). -/
  nachgesehen : Nat := 0
  deriving DecidableEq, Repr

/-- Der erste Tag nach der Strafzeit, gerechnet vom Antritt: Monate mit Klemmregel, dann Tage (Lesart). -/
def Strafzeit.ende (s : Strafzeit) (antritt : Datum) : Tag :=
  Datum.toTag (plusMonate antritt s.monate) + s.tage

/-- Die Strafzeit in Tagen, gerechnet vom Antritt. -/
def Strafzeit.gesamtTage (s : Strafzeit) (antritt : Datum) : Nat :=
  s.ende antritt - Datum.toTag antritt

/-- Die Strafzeit übersteigt `m` Monate (§ 156 Abs 3, § 156c Abs 1 Z 1, § 154 StVG): mehr als `m` Monate, also `m` Monate und mindestens ein Tag oder mehr Monate. -/
def Strafzeit.uebersteigt (s : Strafzeit) (m : Nat) : Bool := decide (m < s.monate ∨ (m = s.monate ∧ 0 < s.tage))

/-- Die Strafzeit des Vollzugs in Tagen. -/
def Vollzug.gesamtTage (v : Vollzug) : Nat := v.strafzeit.gesamtTage v.antritt

/-- Wie viele Tage der Strafzeit bis zum Beginn des Tages `t` verbüßt sind: die Tage seit dem Antritt ohne nicht eingerechnete Zeit,
    zuzüglich der Vorhaft (§ 156a StVG, § 38 StGB). Vor dem Antritt zählt nur die Vorhaft. -/
def Vollzug.verbuesst (v : Vollzug) (t : Tag) : Nat :=
  (t - Datum.toTag v.antritt) - v.nichtEingerechnet + v.vorhaft

/-- § 148 Abs 1 StVG: Die zu verbüßende Strafzeit in Tagen abzüglich des nachgesehenen oder nachgelassenen Teils. -/
def Vollzug.zuVerbuessen (v : Vollzug) : Nat := v.gesamtTage - v.nachgesehen

/-- Die noch zu verbüßende Zeit in Tagen zu Beginn des Tages `t` (bis auf null): die zu verbüßende Strafzeit abzüglich der verbüßten Tage. -/
def Vollzug.rest (v : Vollzug) (t : Tag) : Nat := v.zuVerbuessen - v.verbuesst t

/-- § 148 Abs 1 StVG: Der erste Tag, an dem die zu verbüßende Strafzeit (abzüglich des nachgesehenen Teils) unter Einrechnung der
    Vorhaft verbüßt ist. -/
def Vollzug.endeTag (v : Vollzug) : Tag :=
  Datum.toTag v.antritt + v.nichtEingerechnet + (v.zuVerbuessen - v.vorhaft)

/-- Tage ohne Amtsstunden im Sinn des § 148 Abs 2 StVG: Samstag, Sonntag, Feiertag (§ 7 Abs 2 ARG, für jedes Jahr), Karfreitag, 24. und
    31. Dezember (Satz 3, ohne Stichtag) sowie der 2. November, wenn er auf einen Freitag fällt. -/
def keineAmtsstunden (t : Tag) : Bool :=
  decide (5 ≤ wtNr t) || ARG.Feiertage.istFeiertag (Datum.ofTag t) || Grundlagen.Fristende.istKarfreitag t
    || Grundlagen.Fristende.istHeiligerAbend t
    || (Datum.ofTag t).monat == 12 && (Datum.ofTag t).tag == 31
    || (Datum.ofTag t).monat == 11 && (Datum.ofTag t).tag == 2 && wtNr t == 4

/-- Rückwärts zum letzten Tag mit Amtsstunden, höchstens `n` Tage (Hilfsfunktion). -/
def rueckwaerts : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if keineAmtsstunden t then rueckwaerts n (t - 1) else t

/-- § 148 Abs 2 StVG: Der Entlassungstag bei einer Strafzeit, die am Tag `letzterTag` endet: dieser Tag, wenn an ihm Amtsstunden abgehalten
    werden, sonst der letzte vorangehende Tag mit Amtsstunden (höchstens vierzehn Tage zurück).
    Gilt so für Strafzeiten über einem Monat; für kürzere siehe `StVG.Entlassung.entlassungVorverlegen` (§ 156 Abs 1 und 2). -/
def entlassungstag (letzterTag : Tag) : Tag := rueckwaerts 14 letzterTag

/-- Der Entlassungstag eines Vollzugs: der letzte Tag der Strafzeit ist der Vortag von `endeTag`. -/
def Vollzug.entlassungstag (v : Vollzug) : Tag := StVG.Strafzeit.entlassungstag (v.endeTag - 1)

/-- § 3 Abs 2 Satz 1 StVG: Letzter Tag der Frist zum Strafantritt („binnen einem Monat nach der Zustellung“), Lesart: ein Monat mit Klemmregel
    ab dem Tag der Zustellung, ohne Hinausschieben bei Samstag, Sonntag oder Feiertag. -/
def antrittsfristEnde (zustellung : Datum) : Tag := Datum.toTag (plusMonate zustellung 1)

/-- § 3a Abs 1 Satz 2 StVG: Die Stunden gemeinnütziger Leistungen für `tage` Tage der Freiheitsstrafe (vier Stunden je Tag). -/
def gemeinnuetzigeStunden (tage : Nat) : Nat := 4 * tage

/-- § 3a Abs 1 Satz 5 und 6 StVG: Höchstens so viele Wochen darf der Zeitraum für `stunden` Stunden bemessen werden (zehn Stunden je Woche,
    aufgerundet; Lesart). -/
def hoechstWochen (stunden : Nat) : Nat := (stunden + 9) / 10

/-- § 3a Abs 1 Satz 7 StVG: Gemeinnützige Leistungen sind bei Freiheitsstrafen, die neun Monate oder länger dauern, nicht zulässig. -/
def gemeinnuetzigZulaessig (s : Strafzeit) : Bool := decide (s.monate < 9)

/-- § 3a Abs 2 Satz 2 StVG: Letzter Tag für das Einvernehmen mit einer Einrichtung (ein Monat ab der Mitteilung der Bereitschaft, Lesart). -/
def einvernehmenFristEnde (mitteilung : Datum) : Tag := Datum.toTag (plusMonate mitteilung 1)

/-- Am Tag `endeTag` ist die zu verbüßende Strafzeit verbüßt (§ 148 Abs 1 StVG), sofern die Vorhaft nicht größer ist als sie. (ausgewiesen: entfaltet die Definition) -/
theorem endeTag_erreicht (v : Vollzug) (h : v.vorhaft ≤ v.zuVerbuessen) :
    v.zuVerbuessen ≤ v.verbuesst v.endeTag := by
  unfold Vollzug.verbuesst Vollzug.endeTag
  omega

/-- Einen Tag vorher ist sie noch nicht verbüßt, solange die Vorhaft kleiner ist als die zu verbüßende Zeit. (ausgewiesen: entfaltet die Definition) -/
theorem endeTag_erster_tag (v : Vollzug) (h : v.vorhaft < v.zuVerbuessen) :
    v.verbuesst (v.endeTag - 1) < v.zuVerbuessen := by
  unfold Vollzug.verbuesst Vollzug.endeTag at *
  omega

/-- Mehr Vorhaft verkürzt die Strafzeit: Der Tag, an dem die Strafzeit verbüßt ist, liegt nie später (§ 156a StVG). -/
theorem mehr_vorhaft_nie_spaeter (v : Vollzug) (a : Nat) (h : v.vorhaft ≤ a) :
    { v with vorhaft := a }.endeTag ≤ v.endeTag := by
  unfold Vollzug.endeTag
  have h1 : ({ v with vorhaft := a } : Vollzug).zuVerbuessen = v.zuVerbuessen := rfl
  have h2 : ({ v with vorhaft := a } : Vollzug).nichtEingerechnet = v.nichtEingerechnet := rfl
  have h3 : ({ v with vorhaft := a } : Vollzug).antritt = v.antritt := rfl
  have h4 : ({ v with vorhaft := a } : Vollzug).vorhaft = a := rfl
  rw [h1, h2, h3, h4]
  clear h1 h2 h3 h4
  exact Nat.add_le_add_left (by omega) _

/-- Das Rückwärtsgehen landet nie nach dem Ausgangstag (Hilfssatz). -/
theorem rueckwaerts_le (n t : Nat) : rueckwaerts n t ≤ t := by
  induction n generalizing t with
  | zero => simp [rueckwaerts]
  | succ n ih =>
    unfold rueckwaerts
    split
    · exact Nat.le_trans (ih _) (Nat.sub_le _ _)
    · exact Nat.le_refl _

/-- § 148 Abs 2 StVG: Der Entlassungstag liegt nie nach dem Ende der Strafzeit. (ausgewiesen: entfaltet die Definition) -/
theorem entlassungstag_nie_nach_dem_ende (t : Tag) : entlassungstag t ≤ t := rueckwaerts_le 14 t

/-- Der Rückwärtsschritt endet bei einem Tag mit Amtsstunden oder nach vierzehn Tagen: Hilfssatz zu `rueckwaerts_amtstag`. -/
theorem rueckwaerts_amtstag (n t : Nat) (h : ∃ s, s ≤ n ∧ keineAmtsstunden (t - s) = false ∧ ∀ r, r < s → keineAmtsstunden (t - r) = true) :
    keineAmtsstunden (rueckwaerts n t) = false := by
  induction n generalizing t with
  | zero =>
    obtain ⟨s, hs, h1, h2⟩ := h
    have : s = 0 := by omega
    subst this
    simpa [rueckwaerts] using h1
  | succ n ih =>
    unfold rueckwaerts
    split
    · rename_i hk
      apply ih
      obtain ⟨s, hs, h1, h2⟩ := h
      cases s with
      | zero => simp at h1; rw [h1] at hk; contradiction
      | succ s =>
        refine ⟨s, by omega, ?_, ?_⟩
        · have : t - 1 - s = t - (s + 1) := by omega
          rw [this]; exact h1
        · intro r hr
          have : t - 1 - r = t - (r + 1) := by omega
          rw [this]; exact h2 (r + 1) (by omega)
    · rename_i hk
      simpa using hk

/-- Beispiele (2026 und 2027): Endet die Strafzeit am Samstag, 2. Jänner 2027, wird nicht am Freitag, 1. Jänner (Feiertag) entlassen und auch nicht am
    31. Dezember (nach § 148 Abs 2 Satz 3 ein Tag ohne Entlassung), sondern am Mittwoch, 30. Dezember 2026. Endet sie am Mittwoch, 3. Februar 2027, wird am
    selben Tag entlassen. Endet sie am Karfreitag, 26. März 2027, wird am Donnerstag, 25. März 2027, entlassen. -/
theorem entlassungstag_beispiele :
    entlassungstag (tagNr 2027 1 2) = tagNr 2026 12 30 ∧
    entlassungstag (tagNr 2027 2 3) = tagNr 2027 2 3 ∧
    entlassungstag (tagNr 2027 3 26) = tagNr 2027 3 25 ∧
    entlassungstag (tagNr 2026 12 31) = tagNr 2026 12 30 := by
  decide

/-- **Befund (2. November):** Amtsfrei ist er nur, wenn er ein Freitag ist (2029); am Dienstag 2027 nicht, ein anderer Freitag
    im November auch nicht. -/
theorem keineAmtsstunden_zweiter_november :
    keineAmtsstunden (AustrianLawLean.AVG.Fristen.tagNr 2029 11 2) = true ∧
    keineAmtsstunden (AustrianLawLean.AVG.Fristen.tagNr 2027 11 2) = false ∧
    keineAmtsstunden (AustrianLawLean.AVG.Fristen.tagNr 2029 11 9) = false := by decide +kernel

/-- Auch außerhalb von 2026 und 2027 zählen die Feiertage: Der 1. Mai 2028 (Montag) hat keine Amtsstunden, der 2. Mai wieder; ebenso der
    Karfreitag, 14. April 2028. Endet die Strafzeit am 1. Mai 2028, wird am Freitag, 28. April, entlassen. -/
theorem keineAmtsstunden_ausserhalb_der_liste :
    keineAmtsstunden (tagNr 2028 5 1) = true ∧ keineAmtsstunden (tagNr 2028 5 2) = false ∧
    keineAmtsstunden (tagNr 2028 4 14) = true ∧ keineAmtsstunden (tagNr 2012 12 24) = true ∧
    entlassungstag (tagNr 2028 5 1) = tagNr 2028 4 28 := by
  decide +kernel

/-- Beispiel: Strafe von sechs Monaten, Antritt am 4. Jänner 2027, 20 Tage Untersuchungshaft: Die Strafzeit hat 181 Tage (4. Jänner bis 3. Juli 2027),
    verbüßt ist sie am 14. Juni 2027 (181 − 20 = 161 Tage nach dem Antritt am 4. Jänner). -/
theorem vollzug_beispiel :
    ({ antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 6 }, vorhaft := 20 } : Vollzug).gesamtTage = 181 ∧
    ({ antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 6 }, vorhaft := 20 } : Vollzug).endeTag = tagNr 2027 6 14 := by
  decide

/-- Nicht-Leerheit der Voraussetzung von `endeTag_erreicht`: Das Beispiel erfüllt sie, am Endtag sind 181 Tage verbüßt. -/
theorem endeTag_erreicht_beispiel :
    ({ antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 6 }, vorhaft := 20 } : Vollzug).zuVerbuessen
      ≤ ({ antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 6 }, vorhaft := 20 } : Vollzug).verbuesst
        ({ antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 6 }, vorhaft := 20 } : Vollzug).endeTag :=
  endeTag_erreicht _ (by decide)

/-- Gemeinnützige Leistungen (§ 3a StVG): vier Stunden je Tag der Ersatzfreiheitsstrafe. (ausgewiesen: entfaltet die Definition) -/
theorem gemeinnuetzig_vier_stunden_je_tag (tage : Nat) : gemeinnuetzigeStunden tage = 4 * tage := rfl

/-- Bei Freiheitsstrafen von neun Monaten oder länger sind gemeinnützige Leistungen nie zulässig (§ 3a Abs 1 Satz 7). (ausgewiesen: entfaltet die Definition) -/
theorem gemeinnuetzig_ab_neun_monaten_nie (s : Strafzeit) (h : 9 ≤ s.monate) : gemeinnuetzigZulaessig s = false := by
  unfold gemeinnuetzigZulaessig
  simp
  omega

/-- Beispiele: 30 Tage Ersatzfreiheitsstrafe sind 120 Stunden, die in höchstens zwölf Wochen zu erbringen sind; acht Monate und 29 Tage sind
    zulässig, neun Monate nicht. Die Antrittsfrist bei Zustellung am 29. Jänner 2027 endet am 28. Februar 2027 (Klemmregel, Sonntag). -/
theorem gemeinnuetzig_beispiele :
    gemeinnuetzigeStunden 30 = 120 ∧ hoechstWochen 120 = 12 ∧ hoechstWochen 121 = 13 ∧
    gemeinnuetzigZulaessig { monate := 8, tage := 29 } = true ∧ gemeinnuetzigZulaessig { monate := 9 } = false ∧
    antrittsfristEnde ⟨2027, 1, 29⟩ = tagNr 2027 2 28 := by
  decide

/-- Die Wochenzahl wächst nie mit weniger Stunden: Mehr Stunden brauchen nie weniger Wochen. (ausgewiesen: entfaltet die Definition) -/
theorem hoechstWochen_mono {a b : Nat} (h : a ≤ b) : hoechstWochen a ≤ hoechstWochen b := by
  unfold hoechstWochen
  omega

end AustrianLawLean.StVG.Strafzeit

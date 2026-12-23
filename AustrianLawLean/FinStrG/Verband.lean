import AustrianLawLean.VbVG.Verantwortlichkeit
import AustrianLawLean.FinStrG.Strafrahmen

/-!
# Verbandsverantwortlichkeit bei Finanzvergehen (§§ 28a, 38a Abs 2, 39 Abs 3, 40 Abs 2 FinStrG, §§ 1 bis 3 VbVG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. FinStrG § 28a (`NOR40123215`), § 39
(`NOR40216016`), § 38a (`NOR40143682`), § 40 (`NOR40216026`), § 53 (`NOR40273562`). Die Voraussetzungen der Verantwortlichkeit liegen im Modul
`VbVG/Verantwortlichkeit.lean` (VbVG §§ 1 bis 3), dessen Ergebnis `finanzvergehenNachFinStrG` hierher verweist.

Zitate:
* **§ 28a Abs 1 FinStrG:** „Für vom Gericht zu ahndende Finanzvergehen von Verbänden (§ 1 Abs. 2) gelten die
  Bestimmungen des 1. und 2. Abschnittes des Verbandsverantwortlichkeitsgesetzes; die Verbandsgeldbuße ist,
  sofern in den Tatbeständen nicht anderes bestimmt wird, jedoch nach der für die Finanzvergehen, für die der
  Verband verantwortlich ist, angedrohten Geldstrafe, unter den Voraussetzungen des § 15 Abs. 2 jedoch nach dem
  1,5-fachen dieser angedrohten Geldstrafe, zu bemessen. Im Übrigen gelten die Bestimmungen dieses Abschnittes,
  soweit sie nicht ausschließlich auf natürliche Personen anwendbar sind.“
* **§ 28a Abs 2 FinStrG:** „Für von der Finanzstrafbehörde zu ahndende Finanzvergehen von Verbänden sind die §§
  2, 3, 4 Abs. 1, 5, 10, 11 und 12 Abs. 2 des Verbandsverantwortlichkeitsgesetzes sinngemäß anzuwenden. Die
  Verbandsgeldbuße ist nach der für das Finanzvergehen, für das der Verband verantwortlich ist, angedrohten
  Geldstrafe zu bemessen. Im Übrigen gelten die Bestimmungen dieses Abschnittes, soweit sie nicht
  ausschließlich auf natürliche Personen anwendbar sind.“
* **§ 39 Abs 3 FinStrG** (Verbände): „Verbände sind mit einer Verbandsgeldbuße bis zu fünf Millionen Euro zu
  bestrafen.“ (lit a) und „Verbände sind mit einer Verbandsgeldbuße bis zu acht Millionen Euro zu bestrafen.“
  (lit b, Wertbetrag über 500 000 Euro).
* **§ 38a Abs 2 lit a FinStrG:** „Verbände sind mit einer Verbandsgeldbuße bis zum Dreifachen des strafbestimmenden Wertbetrages zu bestrafen“.
* **§ 40 Abs 2 FinStrG:** „Verbände sind mit einer Verbandsgeldbuße bis zu acht Millionen Euro zu bestrafen.“
* **§ 53 Abs 4a FinStrG:** „Die Zuständigkeit des Gerichts nach den Abs. 1, 1a, 2 oder 3 zur Ahndung von
  Finanzvergehen des Täters begründet auch dessen Zuständigkeit zur Ahndung der Verantwortlichkeit von
  Verbänden für diese Finanzvergehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "FinStrG §28a" --gericht Justiz` (7 Treffer, alle gesichtet) und `--gericht Vwgh` (3
Treffer, die ersten zwei gesichtet).
* **OGH RS0134460:** »Hieraus folgt in Verbindung mit den Bestimmungen über die Sanktionierung von
  Finanzvergehen, dass bei der Bildung des Geldbußrahmens in Ansehung des belangten Verbandes nicht die Summe der
  strafbestimmenden Wertbeträge aller strafbaren Beteiligten, sondern nur der einfache Verkürzungsbetrag
  zugrunde zu legen ist.« (`verbandsgeldbusseHoechst` nimmt den einfachen Verkürzungsbetrag)
* **OGH RS0134213:** »Ob ‚Finanzvergehen von Verbänden‘ vom Gericht zu ahnden (§ 28a Abs 1 FinStrG) sind, bestimmt
  sich nach § 53 FinStrG« (die Fundstelle nennt § 53 Abs 4 und beschreibt das frühere Recht, sie stammt von 2022; im RIS
  enthalten die Fassungen von § 53 bis 31. 12. 2025 keinen Abs 4a, er gilt erst seit der Fassung ab
  1. 1. 2026 und regelt die Zuständigkeit des Gerichts für Verbände ausdrücklich).
* **OGH RS0142724:** »Demzufolge sind bei Ausspruch der Verantwortlichkeit für Finanzvergehen und für strafbare
  Handlungen anderer Art gesonderte Geldbußen zu verhängen.« (nicht modelliert)
* **VwGH Ra 2024/13/0008** (ECLI:AT:VWGH:2024:RA2024130008.L05): § 28a regelt die finanzstrafrechtliche Verantwortlichkeit von Verbänden »in weitgehender Übereinstimmung mit dem Verbandsverantwortlichkeitsgesetz«.

## Befunde

* **Gleiche Voraussetzungen vor Gericht und vor der Behörde (`verantwortlichkeit_gleich`):** Die Verantwortlichkeit
  folgt in beiden Fällen den §§ 2 und 3 VbVG; das Modell wendet `VbVG.Verantwortlichkeit.ergebnis` mit
  `finanzvergehen := false` an. Die Unterschiede liegen in der Geldbuße.
* **Die Geldbuße ist an die Geldstrafe gebunden (`behoerde_nie_ueber_geldstrafe`):** Vor der Finanzstrafbehörde
  ist die Verbandsgeldbuße höchstens so hoch wie die angedrohte Geldstrafe; vor dem Gericht höchstens das
  1,5-fache (`gericht_hoechstens_anderthalbfach`), und zwar nur, wenn eine Freiheitsstrafe nach § 15 Abs 2
  geboten wäre (`anderthalbfach_nie_milder`).
* **Hinterziehung, 100 000 Euro (`hinterziehung_beispiel`):** Höchstmaß der Geldstrafe 200 000 Euro; Verband beim
  Gericht bis 300 000 Euro (bei Bedarf einer Freiheitsstrafe), sonst 200 000 Euro.
* **Abgabenbetrug (`abgabenbetrug_verband`):** Eigene Höchstbeträge: fünf Millionen Euro, bei einem Wertbetrag über
  500 000 Euro acht Millionen Euro (§ 39 Abs 3), unabhängig vom Verkürzungsbetrag.
* **Mitarbeitertat ohne Organisationsmangel (`mitarbeitertat_ohne_mangel`):** Der Verband ist nicht
  verantwortlich; es gibt keine Verbandsgeldbuße (`folge`).

* **Sicht ohne Grund `verantwortlichW` (Paket F2, `verantwortlichW_ja_gdw`, `folge_geldbusse_gdw`, `verantwortlichW_monoton_exakt`,
  `verantwortlichW_beispiele`):** Die praktische Frage »gibt es eine Verbandsgeldbuße?« beantwortet die Sicht `VbVG.Verantwortlichkeit.verantwortlichW`
  (mit `finanzvergehen := false`), als `Wertung`: `folge` ist genau dann eine `geldbusse`, wenn sie `ja` ist, und `verantwortlichkeitOffen`
  überall, wo sie `offen` ist. `folge` selbst bleibt unverändert: Bei einem Mitarbeiter ohne Organisationsmangel und offener Anknüpfungstat sagt
  `folge` `verantwortlichkeitOffen`, die Sicht aber `nein`; `folge` schaltet dort nicht auf `nichtVerantwortlich` um, weil sich der Grund
  unterscheidet (`organisationsmangelFehlt` gegen `anknuepfungstatFehlt`) und sich sonst ein bestehendes Ergebnis änderte. `folge` überbewertet
  also nicht selbst (es benutzt `verantwortlichFestgestellt` und `verantwortlichkeit`), es gibt hier nichts zu ersetzen; die Sicht steht daneben
  und bringt dort dieselben Zahlen wie `VbVG.Verantwortlichkeit.verantwortlichW`: Im Gitter des Pakets (acht Stellungen, fünf Tatsachen
  ohne `finanzvergehen`, das hier nichts ändert, drei Wertungen je dreiwertig: 6 912 Eingaben) ist `folge` in 1 296 Fällen
  `verantwortlichkeitOffen`, davon die Sicht in 324 `nein` und in 972 `offen` (nachgerechnet, Review F2).
  Regel dazu: AGENTS.md 3.2.

**Annahmen:** Die Voraussetzung „unter den Voraussetzungen des § 15 Abs 2“ ist ein Parameter (Freiheitsstrafe nach
den Zwecken der Strafe geboten). Das 1,5-fache wird auf ganze Cent abgerundet. Wertbetrag ist der einfache
Verkürzungsbetrag (OGH RS0134460).

## Nicht modelliert

* Die Geldbuße im Einzelnen nach VbVG (Tagessätze, §§ 4 ff, siehe `VbVG/Geldbusse.lean`; § 28a Abs 1 ersetzt dort nur
  den Rahmen), bedingte Nachsicht (OGH RS0129907), gesonderte Geldbußen (RS0142724), Rücktritt von der Verfolgung
  (VbVG § 18 und `VbVG/Ruecktritt.lean`), Verjährung (VbVG § 4 Abs 5), das Verhältnis zur Selbstanzeige (§ 29 Abs 5:
  wirkt nur für die Genannten), Rechtsnachfolge, Verbände im Ausland.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28a, 38a Abs 2, 39 Abs 3, 40 Abs 2 FinStrG, §§ 2, 3 VbVG, OGH RS0134460, RS0134213, VwGH Ra 2024/13/0008 | `uebergabe_an_finstrg`, `behoerde_nie_ueber_geldstrafe`, `gericht_hoechstens_anderthalbfach`, `anderthalbfach_nie_milder`, `verantwortlichW` (Sicht ohne Grund), `folge_geldbusse_gdw`

namespace AustrianLawLean.FinStrG.Verband

open Strafrahmen (Delikt geldstrafeHoechstCent)
open Zustaendigkeit (Organ)

/-- § 28a Abs 1 und 2 FinStrG mit §§ 1 bis 3 VbVG: Ergebnis der Prüfung der Verantwortlichkeit des Verbandes
    für das Finanzvergehen. Das Modell setzt `finanzvergehen := false`, weil die Verweisung des § 1 Abs 1 VbVG
    auf das FinStrG hier erledigt wird (§ 28a), und prüft dann §§ 2 und 3 VbVG. Vor der Finanzstrafbehörde
    gelten die §§ 2 und 3 VbVG sinngemäß (Abs 2), also dasselbe. -/
def verantwortlichkeit (t : VbVG.Verantwortlichkeit.Tat) : VbVG.Verantwortlichkeit.Ergebnis :=
  VbVG.Verantwortlichkeit.ergebnis { t with finanzvergehen := false }

/-- Steht fest, dass der Verband für das Finanzvergehen verantwortlich ist (durch Entscheidungsträger oder Mitarbeiter)? `false` heißt
    **nicht** „nicht verantwortlich“: Bei offener Anknüpfungstat (Rechtswidrigkeit, Schuld oder Sorgfaltswidrigkeit nicht entschieden) ist es auch `false`
    (`verantwortlichkeit` sagt dann `anknuepfungstatOffen`, `folge` sagt `verantwortlichkeitOffen`). -/
def verantwortlichFestgestellt (t : VbVG.Verantwortlichkeit.Tat) : Bool :=
  VbVG.Verantwortlichkeit.verantwortlichFestgestellt { t with finanzvergehen := false }

/-- Befund: Gehört ein Finanzvergehen zur Anknüpfungstat, verweist das VbVG an das FinStrG: Das Ergebnis des
    VbVG-Moduls lautet `finanzvergehenNachFinStrG` (wenn das Gebilde ein Verband ist). -/
theorem uebergabe_an_finstrg (t : VbVG.Verantwortlichkeit.Tat)
    (hv : VbVG.Verantwortlichkeit.istVerband t.gebilde = true) (hf : t.finanzvergehen = true) :
    VbVG.Verantwortlichkeit.ergebnis t = .finanzvergehenNachFinStrG := by
  simp [VbVG.Verantwortlichkeit.ergebnis, hv, hf]

/-- Befund: Ob das Finanzvergehen gerichtlich oder von der Finanzstrafbehörde zu ahnden ist, ändert an den
    Voraussetzungen der Verantwortlichkeit nichts (§ 28a Abs 1 und Abs 2: §§ 2 und 3 VbVG gelten beide Male;
    Abs 2 verweist auf § 3 VbVG). Das Ergebnis hängt nicht davon ab, ob `finanzvergehen` im Eingabewert gesetzt
    war. -/
theorem verantwortlichkeit_gleich (t : VbVG.Verantwortlichkeit.Tat) :
    verantwortlichkeit { t with finanzvergehen := true } = verantwortlichkeit { t with finanzvergehen := false } := by
  rfl

/-- § 28a Abs 1 („sofern in den Tatbeständen nicht anderes bestimmt wird“): Bestimmt der Tatbestand die Verbandsgeldbuße selbst? So § 38a Abs 2 lit a, § 39 Abs 3 und § 40 Abs 2. -/
def eigeneVerbandsgeldbusse : Delikt → Bool
  | .abgabenbetrug _ | .bandeOderGewalt true | .umsatzsteuerbetrug => true
  | _ => false

/-- § 28a Abs 1 und 2, §§ 38a Abs 2 lit a, 39 Abs 3, 40 Abs 2: Höchstmaß der Verbandsgeldbuße in Cent bei einfachem Verkürzungsbetrag `w`
    (OGH RS0134460). Abgabenbetrug: 5 bzw. 8 Millionen Euro (§ 39 Abs 3 lit a und b, „sofern in den
    Tatbeständen nicht anderes bestimmt wird“). Bande oder Gewalt vor Gericht: das Dreifache des Wertbetrags; Umsatzsteuerbetrug: 8 Millionen Euro. Sonst die angedrohte Geldstrafe; beim Gericht und wenn die
    Voraussetzungen des § 15 Abs 2 vorliegen (`freiheitsstrafeGeboten`) das 1,5-fache. -/
def verbandsgeldbusseHoechst (d : Delikt) (w : Nat) (o : Organ) (freiheitsstrafeGeboten : Bool) : Nat :=
  match d with
  | .abgabenbetrug false => 500000000
  | .abgabenbetrug true => 800000000
  | .bandeOderGewalt true => 3 * w
  | .umsatzsteuerbetrug => 800000000
  | _ =>
    if decide (o = .gericht) && freiheitsstrafeGeboten then geldstrafeHoechstCent d w * 3 / 2
    else geldstrafeHoechstCent d w

/-- Ergebnis für den Verband: verantwortlich mit Höchstmaß der Geldbuße oder nicht verantwortlich (mit dem
    Ergebnis des VbVG-Moduls als Grund). -/
inductive Folge where
  /-- Verantwortlich: Höchstmaß der Verbandsgeldbuße in Cent. -/
  | geldbusse (hoechstCent : Nat)
  /-- Nicht verantwortlich, mit Grund (kein „straflos“-Urteil über die Tat). -/
  | nichtVerantwortlich (grund : VbVG.Verantwortlichkeit.Ergebnis)
  /-- Die Verantwortlichkeit hängt an der nicht entschiedenen Anknüpfungstat (Rechtswidrigkeit, Schuld oder Sorgfaltswidrigkeit,
      `VbVG.Verantwortlichkeit.Ergebnis.anknuepfungstatOffen`, AP 177, AP 209c): weder eine Geldbuße noch „nicht verantwortlich“. Gröber als die
      Frage „Geldbuße ja oder nein“: Bei einem Mitarbeiter ohne Organisationsmangel gibt es in jeder Verfeinerung keine Geldbuße, nur der Grund
      unterscheidet sich (die Sicht `verantwortlichW` sagt dort `nein`). -/
  | verantwortlichkeitOffen
  deriving DecidableEq, Repr

/-- Folge für den Verband: nur wenn er nach §§ 2, 3 VbVG verantwortlich ist, gibt es eine Verbandsgeldbuße. -/
def folge (t : VbVG.Verantwortlichkeit.Tat) (d : Delikt) (w : Nat) (o : Organ) (g : Bool) : Folge :=
  if verantwortlichFestgestellt t then .geldbusse (verbandsgeldbusseHoechst d w o g)
  else if verantwortlichkeit t = .anknuepfungstatOffen then .verantwortlichkeitOffen
  else .nichtVerantwortlich (verantwortlichkeit t)

/-- Befund: Es gibt nur dann eine Verbandsgeldbuße, wenn feststeht, dass der Verband verantwortlich ist; sonst ist die Folge
    „nicht verantwortlich“ oder „offen“, nie eine Geldbuße. -/
theorem geldbusse_nur_wenn_verantwortlich (t : VbVG.Verantwortlichkeit.Tat) (d : Delikt) (w : Nat) (o : Organ)
    (g : Bool) (h : verantwortlichFestgestellt t = false) :
    (∃ e, folge t d w o g = .nichtVerantwortlich e) ∨ folge t d w o g = .verantwortlichkeitOffen := by
  unfold folge
  simp only [h]
  by_cases hs : verantwortlichkeit t = .anknuepfungstatOffen
  · right; simp [hs]
  · left; exact ⟨verantwortlichkeit t, by simp [hs]⟩

/-- Befund (§ 28a Abs 2): Vor der Finanzstrafbehörde ist die Verbandsgeldbuße höchstens so hoch wie die
    angedrohte Geldstrafe (ohne Abgabenbetrug, der nur vor Gericht verhandelt wird). -/
theorem behoerde_nie_ueber_geldstrafe (d : Delikt) (w : Nat) (o : Organ) (g : Bool)
    (hd : eigeneVerbandsgeldbusse d = false) (ho : o ≠ .gericht) :
    verbandsgeldbusseHoechst d w o g ≤ geldstrafeHoechstCent d w := by
  cases d with
  | abgabenbetrug b => simp [eigeneVerbandsgeldbusse] at hd
  | umsatzsteuerbetrug => simp [eigeneVerbandsgeldbusse] at hd
  | bandeOderGewalt b => cases b <;> simp_all [verbandsgeldbusseHoechst, eigeneVerbandsgeldbusse]
  | _ => simp [verbandsgeldbusseHoechst, ho]

/-- Befund (§ 28a Abs 1): Auch vor dem Gericht ist die Verbandsgeldbuße höchstens das 1,5-fache der
    angedrohten Geldstrafe. -/
theorem gericht_hoechstens_anderthalbfach (d : Delikt) (w : Nat) (g : Bool)
    (hd : eigeneVerbandsgeldbusse d = false) :
    verbandsgeldbusseHoechst d w .gericht g ≤ geldstrafeHoechstCent d w * 3 / 2 := by
  cases d with
  | abgabenbetrug b => simp [eigeneVerbandsgeldbusse] at hd
  | umsatzsteuerbetrug => simp [eigeneVerbandsgeldbusse] at hd
  | bandeOderGewalt b =>
    cases b
    · cases g <;> simp [verbandsgeldbusseHoechst] <;> omega
    · simp [eigeneVerbandsgeldbusse] at hd
  | _ =>
    cases g <;> simp [verbandsgeldbusseHoechst] <;> omega

/-- Befund (§ 28a Abs 1): Das 1,5-fache gilt nur bei den Voraussetzungen des § 15 Abs 2: Die Geldbuße
    ist dann nie niedriger als ohne sie. -/
theorem anderthalbfach_nie_milder (d : Delikt) (w : Nat) (o : Organ) :
    verbandsgeldbusseHoechst d w o false ≤ verbandsgeldbusseHoechst d w o true := by
  cases d with
  | abgabenbetrug b => cases b <;> simp [verbandsgeldbusseHoechst]
  | umsatzsteuerbetrug => simp [verbandsgeldbusseHoechst]
  | bandeOderGewalt b =>
    cases b
    · by_cases ho : o = .gericht <;> simp [verbandsgeldbusseHoechst, ho] <;> omega
    · simp [verbandsgeldbusseHoechst]
  | _ => by_cases ho : o = .gericht <;> simp [verbandsgeldbusseHoechst, ho] <;> omega

/-- Befund: Hinterziehung von 100 000 Euro (Höchstmaß 200 000 Euro): Verband beim Gericht bis 300 000
    Euro, wenn die Freiheitsstrafe geboten wäre, sonst 200 000 Euro; vor der Finanzstrafbehörde immer
    200 000 Euro. -/
theorem hinterziehung_beispiel :
    verbandsgeldbusseHoechst .hinterziehung 10000000 .gericht true = 30000000 ∧
    verbandsgeldbusseHoechst .hinterziehung 10000000 .gericht false = 20000000 ∧
    verbandsgeldbusseHoechst .hinterziehung 10000000 .spruchsenatWertbetrag true = 20000000 ∧
    verbandsgeldbusseHoechst .hinterziehung 10000000 .finanzstrafbehoerde false = 20000000 := by
  decide

/-- Befund (§ 39 Abs 3): Beim Abgabenbetrug gelten fünf bzw. acht Millionen Euro, gleich welcher Betrag der
    Verkürzung. -/
theorem abgabenbetrug_verband :
    verbandsgeldbusseHoechst (.abgabenbetrug false) 0 .gericht false = 500000000 ∧
    verbandsgeldbusseHoechst (.abgabenbetrug false) 99999999999 .gericht true = 500000000 ∧
    verbandsgeldbusseHoechst (.abgabenbetrug true) 0 .gericht false = 800000000 := by
  decide

/-- §§ 38a Abs 2 und 40 Abs 2: Bei Bande oder Gewalt vor Gericht das Dreifache des Wertbetrags, ohne Anhebung auf das 1,5-fache; bei der Finanzstrafbehörde gilt die allgemeine Regel. Umsatzsteuerbetrug: acht Millionen Euro. -/
theorem verband_bande_und_umsatzsteuerbetrug :
    verbandsgeldbusseHoechst (.bandeOderGewalt true) 20000000 .gericht true = 60000000 ∧ verbandsgeldbusseHoechst (.bandeOderGewalt false) 1000000 .finanzstrafbehoerde false = 3000000 ∧
    verbandsgeldbusseHoechst .umsatzsteuerbetrug 0 .gericht true = 800000000 ∧ eigeneVerbandsgeldbusse (.abgabenbetrug false) = true ∧ eigeneVerbandsgeldbusse (.bandeOderGewalt false) = false := by
  decide

/-- Befund (§ 3 Abs 3 VbVG): Mitarbeitertat ohne Organisationsmangel: Der Verband ist nicht verantwortlich;
    mit Organisationsmangel ist er es, vor Gericht mit dem Höchstmaß 1,5-fach (Bedarf der Freiheitsstrafe
    angenommen), ebenso eine Tat eines Entscheidungsträgers zu Gunsten des Verbandes. Angenommen (Wertungen, mit `ja` entschieden): die
    Taten waren rechtswidrig und der Entscheidungsträger (`gf`) handelte schuldhaft; bliebe die Schuld (oder die Rechtswidrigkeit)
    `offen`, wäre die Folge `verantwortlichkeitOffen`, keine Geldbuße. -/
theorem mitarbeitertat_ohne_mangel :
    let ohne : VbVG.Verantwortlichkeit.Tat :=
      { taeter := .arbeitsverhaeltnis, zuGunsten := true, finanzvergehen := true, vorsatzdelikt := true,
        mitarbeiterVorsatz := true, rechtswidrig := .ja }
    let mit : VbVG.Verantwortlichkeit.Tat := { ohne with organisationsmangel := true }
    let gf : VbVG.Verantwortlichkeit.Tat :=
      { taeter := .vertretungsbefugt, zuGunsten := true, finanzvergehen := true, vorsatzdelikt := true,
        rechtswidrig := .ja, schuldhaft := .ja }
    folge ohne .hinterziehung 10000000 .gericht true
      = .nichtVerantwortlich .organisationsmangelFehlt ∧
    folge mit .hinterziehung 10000000 .gericht true = .geldbusse 30000000 ∧
    folge gf .hinterziehung 10000000 .finanzstrafbehoerde false = .geldbusse 20000000 ∧
    folge { gf with gebilde := .einzelunternehmer } .hinterziehung 10000000 .gericht true
      = .nichtVerantwortlich .keinVerband ∧
    folge { gf with zuGunsten := false } .hinterziehung 10000000 .gericht true
      = .nichtVerantwortlich .keinBezugZumVerband ∧
    folge { gf with schuldhaft := .offen } .hinterziehung 10000000 .gericht true = .verantwortlichkeitOffen := by
  decide

/-! ## Sicht ohne Grund `verantwortlichW` (Paket F2) -/

/-- **Sicht ohne Grund (Paket F2):** Ist der Verband für das Finanzvergehen verantwortlich, als `Wertung`: `ja` genau dann, wenn
    `verantwortlichFestgestellt` gilt (`folge` ist dann eine Geldbuße), `nein` auch dort, wo `folge` `verantwortlichkeitOffen` sagt, aber in
    keiner Verfeinerung verantwortlich ist (Mitarbeiter ohne Organisationsmangel), `offen` nur, wenn die Antwort an einer der drei
    Wertungen hängt. Das ist `VbVG.Verantwortlichkeit.verantwortlichW` mit `finanzvergehen := false` (§ 28a). Ändert kein bestehendes
    Ergebnis. -/
def verantwortlichW (t : VbVG.Verantwortlichkeit.Tat) : Grundlagen.Wertung.Wertung :=
  VbVG.Verantwortlichkeit.verantwortlichW { t with finanzvergehen := false }

/-- **Satz (Sicht und Feststellung):** `verantwortlichW` ist `ja` genau dann, wenn `verantwortlichFestgestellt` gilt. -/
theorem verantwortlichW_ja_gdw (t : VbVG.Verantwortlichkeit.Tat) :
    verantwortlichW t = .ja ↔ verantwortlichFestgestellt t = true :=
  VbVG.Verantwortlichkeit.verantwortlichW_ja_gdw _

/-- **Satz (Sicht und Folge):** Die Folge ist genau dann die Verbandsgeldbuße (mit dem Höchstmaß), wenn die Sicht `ja` ist. -/
theorem folge_geldbusse_gdw (t : VbVG.Verantwortlichkeit.Tat) (d : Delikt) (w : Nat) (o : Organ) (g : Bool) :
    folge t d w o g = .geldbusse (verbandsgeldbusseHoechst d w o g) ↔ verantwortlichW t = .ja := by
  rw [verantwortlichW_ja_gdw]
  unfold folge
  by_cases h : verantwortlichFestgestellt t = true
  · simp [h]
  · have hf : verantwortlichFestgestellt t = false := by simpa using h
    simp only [hf, Bool.false_eq_true, ↓reduceIte]
    split <;> simp

/-- **Satz (die Sicht ist nie gröber als die Folge):** Ist `verantwortlichW` offen, ist `folge` `verantwortlichkeitOffen`. Wo die Folge
    entschieden ist (Geldbuße oder nicht verantwortlich), ist auch die Sicht entschieden. -/
theorem verantwortlichW_offen_dann_folge_offen (t : VbVG.Verantwortlichkeit.Tat) (d : Delikt) (w : Nat) (o : Organ) (g : Bool)
    (h : verantwortlichW t = .offen) : folge t d w o g = .verantwortlichkeitOffen := by
  have hE : verantwortlichkeit t = .anknuepfungstatOffen :=
    VbVG.Verantwortlichkeit.verantwortlichW_offen_dann_anknuepfungstatOffen _ h
  have hF : verantwortlichFestgestellt t = false := by
    cases hf : verantwortlichFestgestellt t
    · rfl
    · have := (verantwortlichW_ja_gdw t).2 hf
      rw [h] at this
      exact absurd this (by decide)
  unfold folge
  simp [hF, hE]

/-- Hilfssatz: `finanzvergehen := false` setzen vertauscht mit dem Verfeinern der Tat. -/
private theorem verfeinert_ohneFinanzvergehen {t t' : VbVG.Verantwortlichkeit.Tat}
    (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert t t') :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert { t with finanzvergehen := false }
      { t' with finanzvergehen := false } := by
  obtain ⟨r, s, m, rfl, hr, hs, hm⟩ := h
  exact ⟨r, s, m, rfl, hr, hs, hm⟩

/-- **Satz (Monotonie und Exaktheit, `verantwortlichW`, Schnittstelle):** Aus `VbVG.Verantwortlichkeit.verantwortlichW_monoton_exakt`:
    Das Setzen von `finanzvergehen := false` ändert nur eine Tatsache, nie eine der drei Wertungen. -/
theorem verantwortlichW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton verantwortlichW ∧ Grundlagen.WertungSchnittstelle.Exakt verantwortlichW := by
  obtain ⟨hm, he⟩ := VbVG.Verantwortlichkeit.verantwortlichW_monoton_exakt
  refine ⟨fun t t' h => hm _ _ (verfeinert_ohneFinanzvergehen h), fun t ho => ?_⟩
  obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := he { t with finanzvergehen := false } ho
  obtain ⟨r1, s1, m1, rfl, hr1, hs1, hm1⟩ := h1
  obtain ⟨r2, s2, m2, rfl, hr2, hs2, hm2⟩ := h2
  exact ⟨{ t with rechtswidrig := r1, schuldhaft := s1, mitarbeiterSorgfaltswidrig := m1 },
    { t with rechtswidrig := r2, schuldhaft := s2, mitarbeiterSorgfaltswidrig := m2 },
    ⟨r1, s1, m1, rfl, hr1, hs1, hm1⟩, ⟨r2, s2, m2, rfl, hr2, hs2, hm2⟩, e1, e2, hn⟩

/-- **Satz (Monotonie, `verantwortlichW`):** Aus `verantwortlichW_monoton_exakt`. -/
theorem verantwortlichW_monoton : Grundlagen.WertungSchnittstelle.Monoton verantwortlichW := verantwortlichW_monoton_exakt.1

/-- **Satz (Exaktheit, `verantwortlichW`):** Aus `verantwortlichW_monoton_exakt`. -/
theorem verantwortlichW_exakt : Grundlagen.WertungSchnittstelle.Exakt verantwortlichW := verantwortlichW_monoton_exakt.2

/-- **Beispiel (Sicht `verantwortlichW`, jeder Ausgang):** Ein Entscheidungsträger mit Rechtswidrigkeit und Schuld `ja`: `ja` (Geldbuße).
    Mit Schuld `nein`: `nein`. Mit offener Schuld: `offen` (`verantwortlichkeitOffen`). Ein Mitarbeiter ohne Organisationsmangel bei
    offener Rechtswidrigkeit: `folge` sagt `verantwortlichkeitOffen`, die Sicht aber `nein` (Ergebnis offen, Sicht `nein`). -/
theorem verantwortlichW_beispiele :
    let gf : VbVG.Verantwortlichkeit.Tat :=
      { taeter := .vertretungsbefugt, zuGunsten := true, finanzvergehen := true, vorsatzdelikt := true,
        rechtswidrig := .ja, schuldhaft := .ja }
    let ohne : VbVG.Verantwortlichkeit.Tat :=
      { taeter := .arbeitsverhaeltnis, zuGunsten := true, finanzvergehen := true, vorsatzdelikt := true,
        mitarbeiterVorsatz := true }
    verantwortlichW gf = .ja ∧
    verantwortlichW { gf with schuldhaft := .nein } = .nein ∧
    verantwortlichW { gf with schuldhaft := .offen } = .offen ∧
    folge { gf with schuldhaft := .offen } .hinterziehung 10000000 .gericht true = .verantwortlichkeitOffen ∧
    folge ohne .hinterziehung 10000000 .gericht true = .verantwortlichkeitOffen ∧
    verantwortlichW ohne = .nein := by
  decide

end AustrianLawLean.FinStrG.Verband

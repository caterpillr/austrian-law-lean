import AustrianLawLean.ABGB.KindEinwilligung
import AustrianLawLean.UbG.Behandlung
import AustrianLawLean.UbG.Beschraenkung
import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Rechte

/-!
# Medizinische Behandlung Minderjähriger und krankenhaustypische Beschränkungen (§§ 40d, 40e UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 40d (`NOR40254152`), § 40e (`NOR40245898`); vor dem 14. Juli 2023: § 40d (`NOR40245897`).

Zitate:
* **§ 40d UbG:** Abs 1: „Soweit der Minderjährige entscheidungsfähig ist, darf er nur mit seiner Einwilligung behandelt werden; im Zweifel wird das Vorliegen dieser Entscheidungsfähigkeit bei mündigen Minderjährigen vermutet. Eine besondere Heilbehandlung darf nur mit seiner schriftlichen Einwilligung durchgeführt werden; zusätzlich ist die schriftliche Zustimmung des Erziehungsberechtigten erforderlich.“ Abs 2: „Soweit der Minderjährige nicht entscheidungsfähig ist, darf er nur mit Zustimmung seines Erziehungsberechtigten behandelt werden; eine besondere Heilbehandlung darf nur mit schriftlicher Zustimmung des Erziehungsberechtigten durchgeführt werden.“ Abs 3: „Wenn der Minderjährige dies nach entsprechender Belehrung verlangt sowie auf Verlangen seines Vertreters oder des Abteilungsleiters hat das Gericht vor der Behandlung über deren Zulässigkeit zu entscheiden.“ (Fassung vor dem 14. Juli 2023: „Auf Verlangen des Minderjährigen, seines Vertreters oder des Abteilungsleiters hat das Gericht unverzüglich vor der Behandlung über deren Zulässigkeit zu entscheiden.“) Abs 4: „Das Gericht hat außerdem vor der Behandlung über deren Zulässigkeit zu entscheiden, wenn der Erziehungsberechtigte der Behandlung des nicht entscheidungsfähigen Minderjährigen nicht zustimmt und dadurch dessen Wohl gefährdet.“
* **§ 40e UbG:** Abs 1: „Maßnahmen, denen Minderjährige aufgrund ihres Alters in Krankenanstalten typischerweise unterworfen werden und die nicht in Beschränkungen der Bewegungsfreiheit auf einen Raum oder innerhalb eines Raumes bestehen, gelten nicht als Beschränkungen im Sinn der §§ 33 bis 34a.“ Abs 2: „Beschränkungen im Sinn des Abs. 1 sind in der Krankengeschichte unter Angabe des Grundes zu dokumentieren und binnen 72 Stunden ab Durchführung der Beschränkung dem Erziehungsberechtigten des Minderjährigen mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 40d: während der Unterbringung ‚lex specialis zu § 173 ABGB‘; die §§ 35, 37 und 37a gelten entsprechend; § 36 wird durch § 40d Abs 1 und 2, § 36a Abs 1 durch
§ 40d Abs 3 verdrängt; § 36a Abs 2 wird nicht derogiert. Zu § 40e: Beispiele sind Einschränkungen beim Telefonieren oder Besuchszeiten; das Einsperren in einen Raum ist keine solche Maßnahme.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm und im Volltext „§ 40d UbG“ und „§ 40e UbG“ (je 0 Treffer); VwGH, VfGH, LVwG nach den Normen §§ 40d, 40e ohne Treffer.

* **OGH 7 Ob 124/26z** (17. September 2026): § 40e Abs 1 kommt nicht in Betracht, wenn die Beschränkung auf einen Raum erfolgt (Zuhalten der Tür eines Ruheraums); alterstypische Bewegungsbeschränkungen, die durch Pflege und Erziehung gedeckt sind, stellen auch in psychiatrischen Abteilungen keine Unterbringung dar.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 36a Abs 1 Z 1 und 2.** § 40d sagt nicht „nur“. Gelesen wird nach den ErläutRV: Sie gelten für Minderjährige nicht. Die Gegenlesart ließe über § 40 bei nicht entscheidungsfähigen Minderjährigen und besonderer
  Heilbehandlung auch ohne Verlangen das Gericht entscheiden (`ubgMj_weniger_gericht`).
* **Entscheidungsfähiger Minderjähriger, Erziehungsberechtigter verweigert.** § 40d Abs 4 erfasst nur nicht entscheidungsfähige Minderjährige. Für die besondere Heilbehandlung eines entscheidungsfähigen
  Minderjährigen, der der Erziehungsberechtigte nicht zustimmt, sieht § 40d keinen Antrag von Amts wegen und keine Ersetzung vor.
* **Aufschiebende Wirkung nach § 38 Abs 3.** Sie hat nur der Rekurs gegen einen Beschluss „nach § 36a“; bei Minderjährigen ist § 36a Abs 1 nach den ErläutRV durch § 40d Abs 3 verdrängt. Ob ein Rekurs
  gegen die Entscheidung nach § 40d Abs 3 oder 4 aufschiebt, sagt der Wortlaut nicht.
* **Raumbeschränkung und Pflege und Erziehung.** § 40e Abs 1 nimmt Beschränkungen auf einen Raum nicht aus; nach 7 Ob 124/26z kann eine alterstypische, durch Pflege und Erziehung gedeckte Beschränkung gleichwohl
  keine Unterbringung sein. Der OGH hat die Raumbeschränkung im Fall als über Pflege und Erziehung hinausgehend beurteilt.
* **„mit dessen Einwilligung“ und Schriftform.** § 40d Abs 1 Satz 2 verlangt beide Erklärungen schriftlich; § 173 ABGB kennt für Minderjährige keine Schriftform.

## Befunde

* **Wer zustimmen muss, stimmt mit § 173 ABGB überein** (`ubgMj_wie_abgb173`); § 40d verlangt bei besonderer Heilbehandlung zusätzlich die Schriftform.
* **Ein Kind darf im Notfall auch allein wegen starker Schmerzen ohne die Erklärungen behandelt werden** (§ 37 UbG, `zustimmung40d` mit Gefahr im Verzug, `ubgMj_zustimmung_tabelle`); § 173 Abs 3 ABGB nennt Schmerzen nicht.
* **Das Gericht entscheidet seltener als bei Erwachsenen** (`ubgMj_weniger_gericht`).
* **Eine Beschränkung auf einen Raum ist nie krankenhaustypisch** (`ubgMj_raum_nie_typisch`); ist sie alterstypisch und durch Pflege und Erziehung gedeckt, ist sie nach dem OGH dennoch keine Unterbringung (`ubgMj_pflege_und_erziehung`).

**Annahmen:**

* „Vertreter“ in § 40d Abs 3 ist jeder Vertreter im Sinn des § 2 Abs 3 Z 12 (auch der Patientenanwalt); der Erziehungsberechtigte ist gesetzlicher Vertreter.
* § 40d Abs 1 bis 3 knüpfen an den Beginn der Behandlung an (§ 42 Abs 5 Z 2), Abs 4 an das Anhängigwerden des Verfahrens (Z 3).
* § 37 gilt nach den ErläutRV auch hier; die Gefahr ist Eingabe (`UbG.GefahrImVerzug.gefahrImVerzug`).

## Nicht modelliert

* Was eine besondere Heilbehandlung ist (§ 2 Abs 3 Z 15), wann eine Beschränkung durch Pflege und Erziehung gedeckt ist (7 Ob 124/26z, Einzelfall), die Entscheidung in der Sache, § 173 ABGB außerhalb der Unterbringung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40d, 40e UbG (Behandlung Minderjähriger, Gericht, alterstypische Beschränkungen) | `ubgMj_zustimmung_tabelle`, `ubgMj_wie_abgb173`, `ubgMj_anschluss_behandlung`, `ubgMj_gericht_abs3`, `ubgMj_gericht_abs4`, `ubgMj_weniger_gericht`, `ubgMj_raum_nie_typisch`, `ubgMj_pflege_und_erziehung`, `ubgMj_beschraenkung_beispiele`, `ubgMj_pflichten40e`

namespace AustrianLawLean.UbG.MinderjaehrigeBehandlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.Geschaeftsfaehigkeit (minderjaehrig)
open AustrianLawLean.ABGB.KindEinwilligung (entscheidungsfaehigkeit erfordernis)
open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden inKraft2023)
open AustrianLawLean.UbG.Beschraenkung (Beschraenkung Pruefung pruefe abs3Gilt)
open AustrianLawLean.UbG.Rechte (Kontakt Grund Zulaessigkeit)

/-! ## Behandlung (§ 40d Abs 1 und 2) -/

/-- Die Form einer Erklärung. -/
inductive Form where
  /-- Nicht an die Schriftform gebunden. -/
  | formfrei
  /-- Schriftlich. -/
  | schriftlich
  deriving DecidableEq, Repr

/-- Welche Erklärungen es braucht; `none`: nicht nötig. -/
structure Anforderung where
  /-- Einwilligung des Minderjährigen. -/
  einwilligung : Option Form
  /-- Zustimmung des Erziehungsberechtigten. -/
  zustimmungErziehungsberechtigter : Option Form
  deriving DecidableEq, Repr

/-- Wovon die Behandlung abhängt. -/
inductive BehandlungMj where
  /-- § 37: keine Einwilligung und Zustimmung. -/
  | paragraf37
  /-- Die genannten Erklärungen. -/
  | braucht (a : Anforderung)
  /-- Mit den bekannten Tatsachen offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 40d Abs 1 und 2: Welche Erklärungen die Behandlung eines Minderjährigen braucht; `none` heißt: die Person ist volljährig, § 40d gilt nicht. `gefahr` ist die
    Gefahr im Verzug nach § 37, `ef` die Entscheidungsfähigkeit (bei Mündigen im Zweifel vermutet).

    @key 10002936/p40d/abs1/satz1
    @key 10002936/p40d/abs1/satz2
    @key 10002936/p40d/abs2 -/
def zustimmung40d (l : Lage) (alter : Nat) (ef besondere gefahr : Wertung) : Zeitlich (Option BehandlungMj) :=
  anwenden .ereignis l (if minderjaehrig alter = false then none else some (match gefahr with
    | .ja => .paragraf37
    | .offen => .offen
    | .nein => match entscheidungsfaehigkeit alter ef, besondere with
      | .ja, .ja => .braucht ⟨some .schriftlich, some .schriftlich⟩
      | .ja, .nein => .braucht ⟨some .formfrei, none⟩
      | .nein, .ja => .braucht ⟨none, some .schriftlich⟩
      | .nein, .nein => .braucht ⟨none, some .formfrei⟩
      | _, _ => .offen))

/-! ## Gericht (§ 40d Abs 3 und 4) -/

/-- § 40d Abs 3: Ob das Gericht vor der Behandlung zu entscheiden hat, weil es verlangt wird; `none`: volljährig. `tag` ist der Tag des Verlangens: ab dem 14. Juli 2023
    zählt das Verlangen des Minderjährigen erst nach Belehrung. Bei Gefahr im Verzug nach § 37 keine vorherige Entscheidung.

    @key 10002936/p40d/abs3 -/
def gerichtAbs3 (l : Lage) (tag : Datum) (alter : Nat) (minderjaehrigerVerlangt belehrt vertreterVerlangt abteilungsleiterVerlangt : Bool) (gefahr : Wertung) :
    Zeitlich (Option Wertung) :=
  let kind := minderjaehrigerVerlangt && (belehrt || !inKraft2023 tag)
  anwenden .ereignis l (if minderjaehrig alter = false then none
    else some (Wertung.und (Wertung.ofBool (kind || vertreterVerlangt || abteilungsleiterVerlangt)) gefahr.nicht))

/-- § 40d Abs 4: Ob das Gericht vor der Behandlung von Amts wegen zu entscheiden hat: nicht entscheidungsfähiger Minderjähriger, der Erziehungsberechtigte stimmt nicht zu
    und gefährdet dadurch das Wohl; `none`: volljährig.

    @key 10002936/p40d/abs4 -/
def gerichtAbs4 (l : Lage) (alter : Nat) (ef erziehungsberechtigterStimmtNichtZu wohlGefaehrdet gefahr : Wertung) : Zeitlich (Option Wertung) :=
  anwenden .verfahren l (if minderjaehrig alter = false then none
    else some (Wertung.und (Wertung.und (entscheidungsfaehigkeit alter ef).nicht (Wertung.und erziehungsberechtigterStimmtNichtZu wohlGefaehrdet)) gefahr.nicht))

/-- § 40d Abs 4 iVm § 36a Abs 2 (Lesart nach ErläutRV): Erklärt das Gericht in einem Fall des Abs 4 die Behandlung für zulässig, ersetzt das die fehlende Zustimmung. -/
def ersetzt (l : Lage) (zulaessigErklaert fallDesAbs4 : Bool) : Zeitlich Bool :=
  anwenden .verfahren l (zulaessigErklaert && fallDesAbs4)

/-! ## Krankenhaustypische Beschränkungen (§ 40e) -/

/-- Die Folge des § 40e für eine Maßnahme. -/
inductive MjErgebnis (α : Type) where
  /-- Die Person ist volljährig; die Regeln für Erwachsene gelten ohne § 40e. -/
  | volljaehrig
  /-- § 40e Abs 1: keine Beschränkung im Sinn der §§ 33 bis 34a. -/
  | keineBeschraenkung
  /-- Alterstypische Bewegungsbeschränkung, durch Pflege und Erziehung gedeckt: keine Unterbringung (teleologische Reduktion, OGH 7 Ob 124/26z). -/
  | keineUnterbringung
  /-- Ob die Maßnahme alterstypisch ist, ist offen. -/
  | offen
  /-- Die §§ 33 bis 34a gelten über § 40; Ergebnis der Prüfung für Erwachsene. -/
  | wieErwachsene (x : α)
  deriving DecidableEq, Repr

/-- § 40e Abs 1: Alterstypische Maßnahmen in Krankenanstalten, die nicht auf einen Raum oder innerhalb eines Raumes beschränken, sind keine Beschränkungen;
    sonst gelten über § 40 die Regeln für Erwachsene (Ergebnis `x`).

    @key 10002936/p40e/abs1 -/
def nach40e {α : Type} (l : Lage) (alter : Nat) (alterstypisch : Wertung) (aufEinenRaum : Bool) (x : α) : Zeitlich (MjErgebnis α) :=
  anwenden .ereignis l (if minderjaehrig alter = false then .volljaehrig else if aufEinenRaum = true then .wieErwachsene x else match alterstypisch with
    | .ja => .keineBeschraenkung
    | .nein => .wieErwachsene x
    | .offen => .offen)

/-- Die Bewegungsbeschränkung eines Minderjährigen: § 40e; sonst keine Unterbringung, wenn sie alterstypisch und durch Pflege und Erziehung gedeckt ist
    (`gedecktPflegeErziehung`, OGH 7 Ob 124/26z, auch bei Beschränkung auf einen Raum); sonst `UbG.Beschraenkung.pruefe` wie bei Erwachsenen (die Eingabe
    `volljaehrig` des Falls wird dafür gesetzt). -/
def bewegungsbeschraenkung (l : Lage) (alter : Nat) (alterstypisch gedecktPflegeErziehung : Wertung) (b : Beschraenkung) : Zeitlich (MjErgebnis Pruefung) :=
  match nach40e l alter alterstypisch (abs3Gilt b.umfang) (pruefe { b with volljaehrig := true }) with
  | .geprueft .volljaehrig => .geprueft .volljaehrig
  | .geprueft .keineBeschraenkung => .geprueft .keineBeschraenkung
  | .geprueft r => .geprueft (match Wertung.und alterstypisch gedecktPflegeErziehung with
    | .ja => .keineUnterbringung
    | .nein => r
    | .offen => .offen)
  | .nichtNeueFassung => .nichtNeueFassung
  | .uebergangOffen => .uebergangOffen
  | .paragraf40ff => .paragraf40ff

/-- Die Antwort der Regeln für Erwachsene (§ 34, § 34a) durch § 40e gefiltert. -/
def mitErwachsenenRegeln (l : Lage) (alter : Nat) (alterstypisch : Wertung) : Zeitlich Zulaessigkeit → Zeitlich (MjErgebnis Zulaessigkeit)
  | .geprueft z => nach40e l alter alterstypisch false z
  | .nichtNeueFassung => .nichtNeueFassung
  | .uebergangOffen => .uebergangOffen
  | .paragraf40ff => .paragraf40ff

/-- Die Einschränkung der Kontakte eines Minderjährigen: § 40e, sonst `UbG.Rechte.kontaktArt` wie bei Erwachsenen. -/
def kontakteMj (l : Lage) (alter : Nat) (alterstypisch : Wertung) (k : Kontakt) (g : Grund) : Zeitlich (MjErgebnis Zulaessigkeit) :=
  mitErwachsenenRegeln l alter alterstypisch (UbG.Rechte.kontaktArt l true k g)

/-- Die Beschränkung eines sonstigen Rechts eines Minderjährigen: § 40e, sonst `UbG.Rechte.sonstigesRecht` wie bei Erwachsenen. -/
def sonstigesRechtMj (l : Lage) (alter : Nat) (alterstypisch : Wertung) (besondereVorschriftBesteht : Bool) (g : Grund) : Zeitlich (MjErgebnis Zulaessigkeit) :=
  mitErwachsenenRegeln l alter alterstypisch (UbG.Rechte.sonstigesRecht l true besondereVorschriftBesteht g)

/-- Die Pflichten nach § 40e Abs 2 bei einer Beschränkung im Sinn des Abs 1. -/
structure Pflichten40e where
  /-- In der Krankengeschichte zu dokumentieren. -/
  dokumentieren : Bool
  /-- Mit Angabe des Grundes. -/
  grundAngeben : Bool
  /-- Bis zu dieser Stunde (ab der Stunde der Durchführung gezählt) dem Erziehungsberechtigten mitzuteilen. -/
  mitteilungBisStunde : Nat
  deriving DecidableEq, Repr

/-- § 40e Abs 2: Dokumentation in der Krankengeschichte unter Angabe des Grundes und Mitteilung binnen 72 Stunden.

    @key 10002936/p40e/abs2 -/
def pflichten40e (l : Lage) (durchfuehrungStunde : Nat) : Zeitlich Pflichten40e :=
  anwenden .ereignis l ⟨true, true, durchfuehrungStunde + 72⟩

/-! ## Sätze und Beispiele -/

/-- § 40d Abs 1 und 2: die Tabelle. Mündige im Zweifel entscheidungsfähig, Unmündige nicht vermutet. -/
theorem ubgMj_zustimmung_tabelle :
    zustimmung40d Geltung.neu 15 .offen .nein .nein = .geprueft (some (.braucht ⟨some .formfrei, none⟩)) ∧
    zustimmung40d Geltung.neu 15 .ja .ja .nein = .geprueft (some (.braucht ⟨some .schriftlich, some .schriftlich⟩)) ∧
    zustimmung40d Geltung.neu 15 .nein .nein .nein = .geprueft (some (.braucht ⟨none, some .formfrei⟩)) ∧
    zustimmung40d Geltung.neu 10 .nein .ja .nein = .geprueft (some (.braucht ⟨none, some .schriftlich⟩)) ∧
    zustimmung40d Geltung.neu 10 .offen .nein .nein = .geprueft (some .offen) ∧
    zustimmung40d Geltung.neu 15 .ja .offen .nein = .geprueft (some .offen) ∧
    zustimmung40d Geltung.neu 15 .ja .ja .ja = .geprueft (some .paragraf37) ∧
    zustimmung40d Geltung.neu 15 .ja .ja .offen = .geprueft (some .offen) ∧
    zustimmung40d Geltung.neu 18 .ja .ja .nein = .geprueft none ∧
    zustimmung40d ⟨some ⟨2023, 6, 30⟩, none⟩ 15 .ja .ja .nein = .nichtNeueFassung := by
  decide

/-- Welche Personen § 40d verlangt, sind dieselben wie nach § 173 ABGB, wenn „besondere“ Heilbehandlung dort als schwere gelesen wird und keine Gefahr besteht. -/
theorem ubgMj_wie_abgb173 (alter : Nat) (h : alter < 18) :
    (erfordernis alter .ja .ja .nein = some .kindUndVertreter ∧
      zustimmung40d Geltung.neu alter .ja .ja .nein = .geprueft (some (.braucht ⟨some .schriftlich, some .schriftlich⟩))) ∧
    (erfordernis alter .ja .nein .nein = some .nurKind ∧
      zustimmung40d Geltung.neu alter .ja .nein .nein = .geprueft (some (.braucht ⟨some .formfrei, none⟩))) ∧
    (erfordernis alter .nein .ja .nein = some .nurVertreter ∧
      zustimmung40d Geltung.neu alter .nein .ja .nein = .geprueft (some (.braucht ⟨none, some .schriftlich⟩))) := by
  have hm : minderjaehrig alter = true := by simp [minderjaehrig, h]
  have hr : Geltung.regime .ereignis Geltung.neu = .ja := by decide
  simp [erfordernis, zustimmung40d, entscheidungsfaehigkeit, anwenden, hr, hm]

/-- `UbG.Behandlung` gibt bei Minderjährigen ohne Eilfall `.paragraf40ff` und damit genau hier weiter. -/
theorem ubgMj_anschluss_behandlung (f : UbG.Behandlung.Behandlungsfall) (hv : f.volljaehrig = false) (he : f.eilfall = false) :
    UbG.Behandlung.zustimmung Geltung.neu f = .paragraf40ff := by
  have hr : Geltung.regime .ereignis Geltung.neu = .ja := by decide
  simp [UbG.Behandlung.zustimmung, Geltung.anwendenVolljaehrig, hr, hv, he]

/-- § 40d Abs 3: Verlangen nach Belehrung (vor dem 14. Juli 2023 ohne Belehrung), Verlangen von Vertreter oder Abteilungsleiter; bei Gefahr im Verzug keine vorherige Entscheidung. -/
theorem ubgMj_gericht_abs3 :
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 true true false false .nein = .geprueft (some .ja) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 true false false false .nein = .geprueft (some .nein) ∧
    gerichtAbs3 Geltung.neu ⟨2023, 7, 13⟩ 15 true false false false .nein = .geprueft (some .ja) ∧
    gerichtAbs3 Geltung.neu ⟨2023, 7, 14⟩ 15 true false false false .nein = .geprueft (some .nein) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 false false true false .nein = .geprueft (some .ja) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 false false false true .nein = .geprueft (some .ja) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 false false false false .nein = .geprueft (some .nein) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 false false true false .ja = .geprueft (some .nein) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 false false true false .offen = .geprueft (some .offen) ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 18 true true true true .nein = .geprueft none := by
  decide

/-- § 40d Abs 4: nur bei nicht entscheidungsfähigen Minderjährigen mit Wohlgefährdung; der Übergang knüpft an das Verfahren an. -/
theorem ubgMj_gericht_abs4 :
    gerichtAbs4 Geltung.neu 10 .nein .ja .ja .nein = .geprueft (some .ja) ∧
    gerichtAbs4 Geltung.neu 10 .nein .ja .nein .nein = .geprueft (some .nein) ∧
    gerichtAbs4 Geltung.neu 10 .nein .nein .ja .nein = .geprueft (some .nein) ∧
    gerichtAbs4 Geltung.neu 15 .offen .ja .ja .nein = .geprueft (some .nein) ∧
    gerichtAbs4 Geltung.neu 10 .nein .ja .ja .ja = .geprueft (some .nein) ∧
    gerichtAbs4 Geltung.neu 18 .nein .ja .ja .nein = .geprueft none ∧
    gerichtAbs4 ⟨some ⟨2024, 1, 1⟩, some ⟨2023, 6, 30⟩⟩ 10 .nein .ja .ja .nein = .nichtNeueFassung ∧
    ersetzt Geltung.neu true true = .geprueft true ∧ ersetzt Geltung.neu true false = .geprueft false ∧ ersetzt Geltung.neu false true = .geprueft false := by
  decide

/-- Bei Volljährigen entscheidet das Gericht bei besonderer Heilbehandlung eines nicht Entscheidungsfähigen auch ohne Verlangen; bei Minderjährigen mit Zustimmung
    des Erziehungsberechtigten nach § 40d (Lesart nach ErläutRV) nicht. -/
theorem ubgMj_weniger_gericht :
    UbG.Behandlung.gericht Geltung.neu (UbG.Behandlung.fall .nein .ja true) ⟨false, .nein, false, false⟩ = .geprueft .ja ∧
    gerichtAbs3 Geltung.neu ⟨2024, 1, 8⟩ 15 false false false false .nein = .geprueft (some .nein) ∧
    gerichtAbs4 Geltung.neu 15 .nein .nein .ja .nein = .geprueft (some .nein) := by
  decide

/-- § 40e Abs 1: Auf einen Raum beschränkende Maßnahmen sind nie ausgenommen, auch wenn sie alterstypisch wären. -/
theorem ubgMj_raum_nie_typisch {α : Type} (alter : Nat) (h : alter < 18) (t : Wertung) (x : α) :
    nach40e Geltung.neu alter t true x = .geprueft (.wieErwachsene x) := by
  have hm : minderjaehrig alter = true := by simp [minderjaehrig, h]
  have hr : Geltung.regime .ereignis Geltung.neu = .ja := by decide
  simp [nach40e, anwenden, hr, hm]

/-- § 40e Abs 1 und 7 Ob 124/26z: Eine alterstypische, durch Pflege und Erziehung gedeckte Beschränkung ist keine Unterbringung, auch auf einen Raum; ohne
    Deckung gelten die Regeln für Erwachsene, bei offener Deckung ist nichts entschieden. -/
theorem ubgMj_pflege_und_erziehung :
    bewegungsbeschraenkung Geltung.neu 10 .ja .ja ⟨.einRaum, true, true, true, true, false, false⟩ = .geprueft .keineUnterbringung ∧
    bewegungsbeschraenkung Geltung.neu 10 .ja .nein ⟨.einRaum, true, true, true, true, false, false⟩ = .geprueft (.wieErwachsene (.pflichtNichtErfuellt .mitteilung)) ∧
    bewegungsbeschraenkung Geltung.neu 10 .ja .offen ⟨.einRaum, true, true, true, true, false, false⟩ = .geprueft .offen ∧
    bewegungsbeschraenkung Geltung.neu 10 .nein .ja ⟨.einRaum, true, true, true, true, false, false⟩ = .geprueft (.wieErwachsene (.pflichtNichtErfuellt .mitteilung)) ∧
    bewegungsbeschraenkung Geltung.neu 10 .offen .ja ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .geprueft .offen ∧
    bewegungsbeschraenkung Geltung.neu 10 .offen .nein ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .geprueft .offen ∧
    bewegungsbeschraenkung Geltung.neu 10 .nein .ja ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .geprueft (.wieErwachsene .zulaessig) ∧
    bewegungsbeschraenkung ⟨some ⟨2023, 6, 30⟩, none⟩ 10 .ja .ja ⟨.einRaum, true, true, true, true, false, false⟩ = .nichtNeueFassung := by
  decide

/-- § 40e Abs 1: die Ausgänge, an Bewegung und Kontakten. -/
theorem ubgMj_beschraenkung_beispiele :
    bewegungsbeschraenkung Geltung.neu 12 .ja .offen ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .geprueft .keineBeschraenkung ∧
    bewegungsbeschraenkung Geltung.neu 12 .nein .nein ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .geprueft (.wieErwachsene .zulaessig) ∧
    bewegungsbeschraenkung Geltung.neu 12 .offen .nein ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .geprueft .offen ∧
    bewegungsbeschraenkung Geltung.neu 18 .ja .ja ⟨.mehrereRaeume, true, true, true, true, true, true⟩ = .geprueft .volljaehrig ∧
    kontakteMj Geltung.neu 12 .ja .sonstigerKontakt ⟨.nein, .nein, .nein⟩ = .geprueft .keineBeschraenkung ∧
    kontakteMj Geltung.neu 12 .nein .brief ⟨.ja, .ja, .ja⟩ = .geprueft (.wieErwachsene .nichtZulaessig) ∧
    kontakteMj Geltung.neu 12 .nein .vertreter ⟨.ja, .ja, .ja⟩ = .geprueft (.wieErwachsene .nichtZulaessig) ∧
    sonstigesRechtMj Geltung.neu 12 .ja false ⟨.ja, .nein, .ja⟩ = .geprueft .keineBeschraenkung ∧
    sonstigesRechtMj Geltung.neu 12 .nein true ⟨.ja, .nein, .ja⟩ = .geprueft (.wieErwachsene .besondereVorschrift) := by
  decide

/-- § 40e Abs 2: Dokumentation mit Grund und 72 Stunden ab Durchführung. -/
theorem ubgMj_pflichten40e : pflichten40e Geltung.neu 10 = .geprueft ⟨true, true, 82⟩ := by
  decide

end AustrianLawLean.UbG.MinderjaehrigeBehandlung

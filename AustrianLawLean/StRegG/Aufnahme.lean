import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafregistergesetz 1968: Was ins Strafregister kommt (§§ 1a, 2) und wer vom Tod erfährt (§ 6)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10002116. Dokumentnummern: § 1a `NOR40270711`,
§ 2 `NOR40270695`, § 6 `NOR40154810`.

Zitate:
* **§ 1a Z 1:** „„Verurteilung“ jedes Erkenntnis, mit dem wegen einer nach österreichischem Recht von den ordentlichen
  Gerichten nach der Strafprozessordnung 1975 (StPO), BGBl. Nr. 631/1975, abzuurteilenden Handlung in einem den
  Grundsätzen des Artikels 6 der Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958,
  entsprechenden Verfahren über eine Person eine Strafe oder eine vorbeugende Maßnahme verhängt wird oder doch ein
  Schuldspruch ergeht“.
* **§ 2 Abs 1 Z 1 und 2:** „alle rechtskräftigen Verurteilungen durch inländische Strafgerichte […]“ sowie „alle
  rechtskräftigen Verurteilungen österreichischer Staatsbürger und solcher Personen, die in Österreich ihren Wohnsitz
  oder gewöhnlichen Aufenthalt haben, durch ausländische Strafgerichte […]“. Beide Ziffern nennen auch Entscheidungen im
  Zusammenhang mit einer Übernahme der Überwachung oder Vollstreckung (nicht modelliert).
* **§ 2 Abs 1 Z 3:** „alle rechtskräftigen Verurteilungen durch ausländische Strafgerichte, zu deren gegenseitiger
  Mitteilung sich die vertragschließenden Staaten“ in den drei genannten Abkommen verpflichtet haben.
* **§ 2 Abs 1 Z 8:** „rechtskräftige Tätigkeitsverbote gemäß § 220b StGB sowie gemäß vergleichbarer Bestimmungen anderer
  Mitgliedstaaten der Europäischen Union oder des Vereinigten Königreichs ausgesprochene Tätigkeitsverbote“.
* **§ 2 Abs 1 Z 9:** „ausschließlich zum Zwecke der Übermittlung eines Anhangs zu einer Strafregisterauskunft (§ 9b)
  alle rechtskräftigen Verurteilungen österreichischer Staatsbürger durch Strafgerichte anderer Mitgliedstaaten der
  Europäischen Union, oder des Vereinigten Königreichs und zwar unabhängig davon, ob das zugrunde liegende Verhalten
  nach österreichischem Recht gerichtlich strafbar ist“.
* **§ 2 Abs 1a Satz 1:** „Verurteilungen wegen einer strafbaren Handlung gegen die sexuelle Integrität und
  Selbstbestimmung, die nach Z 1 bis 3 in das Strafregister aufgenommen wurden, sind für Zwecke der Beauskunftung nach
  § 9a gesondert zu kennzeichnen.“
* **§ 2 Abs 2:** „Mit dem Inkrafttreten dieses Bundesgesetzes gelten folgende Verurteilungen als getilgt und sind in das
  Strafregister nicht aufzunehmen“: „a) alle vor dem 27. April 1945 erfolgten Verurteilungen durch inländische oder
  ausländische Strafgerichte, sofern sie nicht auf Todesstrafe oder lebenslange Freiheitsstrafe lauten“; „b) alle vor dem
  26. Oktober 1955 erfolgten Verurteilungen österreichischer Staatsbürger durch ausländische Strafgerichte zu nicht mehr
  als fünf Jahren Freiheitsstrafe“; „c) alle vor dem 26. Oktober 1955 erfolgten Verurteilungen österreichischer
  Staatsbürger durch ausländische Militärgerichte.“
* **§ 6:** „Die Landespolizeidirektion Wien hat von dem ihr von einer Behörde oder Dienststelle mitgeteilten Ableben eines
  Verurteilten zu benachrichtigen“: „im Falle einer bedingten Verurteilung oder einer Verurteilung unter bedingter
  Strafnachsicht oder bedingter Nachsicht der mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme das zur
  Mitteilung der betreffenden Verurteilung zuständige ordentliche Gericht“ (Z 1); „wenn der Verurteilte aus einer
  Freiheitsstrafe oder aus einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme bedingt entlassen worden war,
  das ordentliche Gericht, das die bedingte Entlassung ausgesprochen hat“ (Z 2).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 1a und § 2 gelten in der gelesenen Fassung seit dem 1. November 2025 (BGBl. I Nr. 65/2025, § 14 Abs 17; Z 3 ist
seither kürzer, und das Vereinigte Königreich kam hinzu), § 6 seit dem 1. Jänner 2014. `aufnahme` gibt vor dem
1. November 2025 `none`: Frühere Fassungen von § 2 Abs 1 sind nicht modelliert. **Lesart:** Die Fassung knüpft an den Tag
an, für den nach der Aufnahme gefragt wird. § 2 Abs 2 knüpft selbst an feste Tage an (Rechtskraft oder Erkenntnis vor dem
27. April 1945 bzw. 26. Oktober 1955) und gilt seit 1. Oktober 1968.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

* **OGH 1Ob8/90 (RS0087208, 12. 9. 1990):** »Verurteilungen durch ausländische Strafgerichte, die von ausländischen Staaten,
  die die Europäische Menschenrechtskonvention unterzeichnet haben, mitgeteilt werden, haben die Vermutung für sich, daß
  sie in einem den Grundsätzen des Art 6 MRK entsprechenden Verfahren ergangen sind und sind daher grundsätzlich ohne
  weitere Prüfung ins Strafregister aufzunehmen.« Der Rechtssatz erging zur Vorgängerbestimmung (§ 2 Abs 3 StRegG, heute
  § 1a Z 1). Eine Vermutung ist widerlegbar; das Modell führt Art 6 deshalb als Wertung und leitet sie nicht ab.
* **VwGH 85/01/0166 (11. 12. 1985, ECLI:AT:VWGH:1985:1985010166.X01):** Die Annahme, der im Ausland Verurteilte hätte durch
  die Presse die Möglichkeit gehabt, seine Rechte wahrzunehmen, reicht nicht, um ein Verfahren nach Art 6 EMRK festzustellen.
* **VwGH 2011/01/0186 (19. 4. 2012, ECLI:AT:VWGH:2012:2011010186.X02):** Eine Auskunftsbeschränkung im Urteilsstaat macht die
  Aufnahme der ausländischen Verurteilung nicht unrichtig; siehe den Rechtssatz im RIS.
* **OGH 9Os52/75 (RS0087204):** »Die gemäß § 2 Abs 2 lit a und c StRegG 1968, BGBl 1968/277, als getilgt geltenden
  Verurteilungen finden im Feststellungsverfahren gemäß Art V Z 1 StVAG keine Berücksichtigung.«

* **VfGH B145/79, B173/79 (25. 10. 1980, ECLI:AT:VFGH:1980:B145.1979):** Keine Bedenken gegen § 2 Abs 1 Z 2 und Abs 3
  StRegG (Fassung BGBl 1968/277, Novellen 1972 und 1974; die Begriffsbestimmung steht heute in § 1a Z 1) im Hinblick auf
  Art 6 MRK. Der VfGH hält in derselben Entscheidung die Annahme der Behörde für falsch: »Die belangte Behörde ist zwar im
  Unrecht, wenn sie meint, daß bei Verurteilungen in Staaten, die die MRK ratifiziert und die Individualbeschwerde an die
  Europäische Kommission und den Europäischen Gerichtshof ausdrücklich zugelassen haben, ohne weitere Prüfung bis zum
  Beweis des Gegenteils davon ausgegangen werden könne, daß das Verfahren den Grundsätzen des Art6 MRK entsprochen
  habe.« Das steht in Spannung zur Vermutung des OGH oben; das Modell führt Art 6 als Wertung und wählt keine Seite.

Abfragen (25. 12. 2026): `ris.py judikatur "StRegG §2"` und `"StRegG §6"` bei Vwgh, Justiz, Vfgh, dazu
`"StrafregisterG 1968 §2"`. Zu § 2 12 Treffer (Vwgh), 4 (Justiz); beim Vfgh findet ‚StRegG §2‘ nichts, die Bezeichnung
‚StrafregisterG 1968 §2‘ dagegen zwei Entscheidungen (B145/79 und B742/06 zur Löschung, § 8). Zu § 6 keine.

## Ohne Stichtag

`kennzeichnung1a`, `kennzeichnung1b`, `imAnhang`, `istVerurteilung`, `giltAlsGetilgt` und `benachrichtigungen` haben keinen
Stichtag und beschreiben nur die gelesene Fassung.

## Nicht modelliert

* § 2 Abs 1 Z 1 und 2, jeweils zweiter Teil: ‚die auf Grund solcher Verurteilungen im Zusammenhang mit einer Übernahme der
  Überwachung oder der Vollstreckung getroffenen Entscheidungen‘ ausländischer (Z 1) bzw. inländischer (Z 2) Strafgerichte.
* § 2 Abs 1 Z 4 bis 7a (nachträgliche Entscheidungen, Vollzugsmitteilungen, Aufsicht und Weisungen als eigene Einträge);
  die Ziffer 4 ist in `StRegG.Mitteilungen` mit ihren Buchstaben geführt.
* Ob eine Handlung „von den ordentlichen Gerichten“ abzuurteilen wäre und ob das Verfahren Art 6 entsprach: Eingaben.
* Die Tilgung nach dem Tilgungsgesetz 1972 (`TilgG.Tilgungsfrist`), §§ 3 bis 5 (Strafkarten, sonstige Mitteilungen).
* Die Kennzeichnung der Einträge nach § 2 Abs 1 Z 9 (Abs 1a Satz 2).
* § 6 gilt in seiner Fassung seit 1. Jänner 2014; davor (Bundespolizeidirektion, „Gericht“) nicht modelliert.
-/

-- Modultabelle: §§ 1a, 2, 6 StRegG, RS0087208 | `ausland_ohne_bezug_nicht_aufgenommen`, `vor_1945_nur_lebenslang_oder_tod`

namespace AustrianLawLean.StRegG.Aufnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Die Verurteilung (§ 1a Z 1) -/

/-- § 1a Z 1: Erkenntnis über eine Handlung, die nach österreichischem Recht vor die ordentlichen Gerichte gehört
    (`vorOrdentlichesGericht`), in einem Art-6-gemäßen Verfahren (`art6`, Wertung), mit Strafe, vorbeugender Maßnahme oder
    Schuldspruch (`strafeMassnahmeOderSchuldspruch`). Feststehende Mängel gehen der offenen Wertung vor. -/
def istVerurteilung (vorOrdentlichesGericht : Bool) (art6 : Wertung) (strafeMassnahmeOderSchuldspruch : Bool) : Wertung :=
  if !vorOrdentlichesGericht || !strafeMassnahmeOderSchuldspruch then .nein else art6

/-! ## Aufnahme (§ 2 Abs 1 Z 1 bis 3 und 9) -/

/-- Wer hat verurteilt? -/
inductive Gericht where
  /-- Inländisches Strafgericht. -/
  | inland
  /-- Gericht eines anderen EU-Mitgliedstaats oder des Vereinigten Königreichs (§ 2 Abs 1 Z 9). -/
  | euOderVk
  /-- Gericht eines sonstigen Staates. -/
  | sonstigesAusland
  deriving DecidableEq, Repr

/-- Die für die Aufnahme maßgeblichen Tatsachen. -/
structure Fall where
  rechtskraeftig : Bool
  gericht : Gericht
  oesterreicher : Bool
  /-- Wohnsitz oder gewöhnlicher Aufenthalt in Österreich (§ 2 Abs 1 Z 2). -/
  wohnsitzOderAufenthalt : Bool
  /-- Die Verurteilung ist nach einem der drei Abkommen gegenseitig mitzuteilen (§ 2 Abs 1 Z 3). -/
  abkommensTat : Bool
  /-- § 2 Abs 2: gilt als getilgt und ist nicht aufzunehmen (`giltAlsGetilgt`). -/
  altGetilgt : Bool
  /-- § 1a Z 1: Verurteilung im Sinn des Gesetzes (`istVerurteilung`). -/
  istVerurteilung : Wertung

/-- Als was eine Verurteilung in das Strafregister kommt. -/
inductive Eintrag where
  /-- § 2 Abs 1 Z 1 bis 3: gewöhnlicher Eintrag. -/
  | ordentlich
  /-- § 2 Abs 1 Z 9: nur für den Anhang zu einer Strafregisterauskunft (§ 9b). -/
  | nurAnhang
  /-- Nicht aufzunehmen (keine Ziffer trifft zu). -/
  | keiner
  /-- Die Wertung zu § 1a Z 1 ist offen und entscheidet. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 1 bis 3: Trifft eine dieser Ziffern ohne die Frage nach § 1a zu? -/
def ziffer1bis3 (f : Fall) : Bool :=
  !f.altGetilgt && f.rechtskraeftig &&
    (f.gericht == .inland || f.oesterreicher || f.wohnsitzOderAufenthalt || f.abkommensTat)

/-- § 2 Abs 1 Z 9: Verurteilung eines Österreichers durch ein Gericht der EU oder des Vereinigten Königreichs, unabhängig
    von der Strafbarkeit in Österreich; die Frage nach § 1a Z 1 stellt sich dafür nicht (Wortlaut: „unabhängig davon“;
    **Lesart**, dass auch die übrigen Merkmale der Z 1 nicht verlangt werden). -/
def ziffer9 (f : Fall) : Bool :=
  !f.altGetilgt && f.rechtskraeftig && f.gericht == .euOderVk && f.oesterreicher

/-- § 2 Abs 1 Z 9: Gehört die Verurteilung (auch) in den Anhang zu einer Auskunft nach § 9b? Das gilt neben dem
    gewöhnlichen Eintrag nach Z 2, weil Z 9 „alle“ solchen Verurteilungen nennt (Abs 1a Satz 2 kennzeichnet sie dafür). -/
def imAnhang (f : Fall) : Bool := ziffer9 f

/-- Die Aufnahme nach dem Wortlaut der geltenden Fassung. Feststehendes geht offenem vor: Trifft Z 9 zu und ist die
    Verurteilung nach § 1a Z 1 keine, bleibt der Anhang. -/
def aufnahmeNachWortlaut (f : Fall) : Eintrag :=
  if !ziffer1bis3 f then .keiner
  else match f.istVerurteilung with
    | .ja => .ordentlich
    | .nein => if ziffer9 f then .nurAnhang else .keiner
    | .offen => .offen

/-- Mit Stichtag: vor dem 1. November 2025 `none` (§ 14 Abs 17 StRegG, BGBl. I Nr. 65/2025). Nur die Verurteilung selbst; die
    Übernahme-Entscheidungen nach Z 1 und 2 zweiter Teil sind nicht modelliert. -/
def aufnahme (stichtag : Datum) (f : Fall) : Option Eintrag :=
  if Datum.lt stichtag ⟨2025, 11, 1⟩ then none else some (aufnahmeNachWortlaut f)

/-- Muster: Österreicher, inländisches Urteil, rechtskräftig. -/
def musterFall : Fall :=
  { rechtskraeftig := true, gericht := .inland, oesterreicher := true, wohnsitzOderAufenthalt := true,
    abkommensTat := false, altGetilgt := false, istVerurteilung := .ja }

/-! ## Kennzeichnung (§ 2 Abs 1a und 1b) -/

/-- Art der Tat für die Kennzeichnung. Eine Verurteilung kann beides zugleich sein. -/
structure Tat where
  /-- Strafbare Handlung gegen die sexuelle Integrität und Selbstbestimmung (Abs 1a). -/
  sexualdelikt : Bool
  /-- Terroristische oder staatsfeindliche Strafsachen, Völkermord, Verbrechen gegen die Menschlichkeit, Kriegsverbrechen
      (Abs 1b mit Abs 1 Z 7a). -/
  terrorOderVoelkerstrafrecht : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1a Satz 1: Kennzeichnung für § 9a, nur für gewöhnliche Einträge; `none`, solange der Eintrag offen ist. -/
def kennzeichnung1a (e : Eintrag) (t : Tat) : Option Bool :=
  if !t.sexualdelikt then some false
  else match e with
    | .ordentlich => some true
    | .offen => none
    | _ => some false

/-- § 2 Abs 1b: Kennzeichnung für § 9d, nur für gewöhnliche Einträge; `none`, solange der Eintrag offen ist. -/
def kennzeichnung1b (e : Eintrag) (t : Tat) : Option Bool :=
  if !t.terrorOderVoelkerstrafrecht then some false
  else match e with
    | .ordentlich => some true
    | .offen => none
    | _ => some false

/-! ## Tätigkeitsverbote (§ 2 Abs 1 Z 8) -/

/-- Wo das Tätigkeitsverbot ausgesprochen wurde. -/
inductive Verbotsstaat where
  | oesterreich
  | euMitgliedstaat
  | vereinigtesKoenigreich
  | drittstaat
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 8: Ein rechtskräftiges Tätigkeitsverbot nach § 220b StGB oder ein vergleichbares eines EU-Staats oder des
    Vereinigten Königreichs wird aufgenommen, ohne dass ein Bezug zu Österreich verlangt ist. Ob ein ausländisches Verbot
    „vergleichbar“ ist, gibt der Aufrufer an (`vergleichbar`). Vor dem 1. November 2025 `none`. -/
def verbotAufnahme (stichtag : Datum) (rechtskraeftig : Bool) (staat : Verbotsstaat) (vergleichbar : Wertung := .offen) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2025, 11, 1⟩ then none
  else some (if !rechtskraeftig then .nein else match staat with
    | .oesterreich => .ja
    | .euMitgliedstaat | .vereinigtesKoenigreich => vergleichbar
    | .drittstaat => .nein)

/-! ## Als getilgt geltende Altverurteilungen (§ 2 Abs 2) -/

/-- Strafmaß für § 2 Abs 2: Todesstrafe, lebenslang oder eine Freiheitsstrafe in Monaten (0 bei Geldstrafe). -/
inductive Strafmass where
  | todOderLebenslang
  | zeitlich (monate : Nat)
  deriving DecidableEq, Repr

/-- Eine alte Verurteilung. `ausland`: durch ein ausländisches Gericht; `militaer`: ausländisches Militärgericht. -/
structure Altfall where
  tag : Datum
  ausland : Bool
  militaer : Bool
  oesterreicher : Bool
  strafe : Strafmass

/-- § 2 Abs 2 lit a: vor dem 27. April 1945, in- oder ausländisch, nicht auf Tod oder lebenslang. -/
def litA (f : Altfall) : Bool := Datum.lt f.tag ⟨1945, 4, 27⟩ && f.strafe != .todOderLebenslang

/-- § 2 Abs 2 lit b: vor dem 26. Oktober 1955, Österreicher, ausländisches Gericht, höchstens fünf Jahre (60 Monate).
    **Lesart:** Auch eine Geldstrafe (0 Monate) ist „zu nicht mehr als fünf Jahren Freiheitsstrafe“. -/
def litB (f : Altfall) : Bool :=
  Datum.lt f.tag ⟨1955, 10, 26⟩ && f.ausland && f.oesterreicher &&
    (match f.strafe with
     | .zeitlich m => m ≤ 60
     | .todOderLebenslang => false)

/-- § 2 Abs 2 lit c: vor dem 26. Oktober 1955, Österreicher, ausländisches Militärgericht, ohne Grenze der Strafe. -/
def litC (f : Altfall) : Bool :=
  Datum.lt f.tag ⟨1955, 10, 26⟩ && f.ausland && f.militaer && f.oesterreicher

/-- § 2 Abs 2: Die Verurteilung gilt als getilgt und ist nicht aufzunehmen. -/
def giltAlsGetilgt (f : Altfall) : Bool := litA f || litB f || litC f

/-! ## Mitteilung über den Tod (§ 6) -/

/-- Welches Gericht benachrichtigt wird. -/
inductive Adressat where
  /-- § 6 Z 1: das zur Mitteilung der Verurteilung zuständige Gericht. -/
  | mitteilendesGericht
  /-- § 6 Z 2: das Gericht, das die bedingte Entlassung ausgesprochen hat. -/
  | entlassendesGericht
  deriving DecidableEq, Repr

/-- § 6 Z 1 und 2: Benachrichtigungen der Landespolizeidirektion Wien nach dem mitgeteilten Tod; die Ziffern stehen
    nebeneinander, beide können zutreffen. -/
def benachrichtigungen (bedingtVerurteiltOderNachgesehen bedingtEntlassen : Bool) : List Adressat :=
  (if bedingtVerurteiltOderNachgesehen then [.mitteilendesGericht] else []) ++
    (if bedingtEntlassen then [.entlassendesGericht] else [])

/-! ## Beispiele und Sätze -/

-- § 1a Z 1: fehlt die Strafe oder gehört die Handlung nicht vor die ordentlichen Gerichte, ist es keine Verurteilung,
-- auch wenn Art 6 offen ist.
example : istVerurteilung false .offen true = .nein ∧ istVerurteilung true .offen false = .nein ∧
    istVerurteilung true .offen true = .offen ∧ istVerurteilung true .ja true = .ja := by decide

/-- Eine ausländische Verurteilung einer Person ohne österreichische Staatsbürgerschaft, ohne Wohnsitz und gewöhnlichen
    Aufenthalt in Österreich und ohne Abkommenstat wird nicht aufgenommen, wie auch immer § 1a ausgeht. -/
theorem ausland_ohne_bezug_nicht_aufgenommen (f : Fall) (h : f.gericht ≠ .inland) (ho : f.oesterreicher = false)
    (hw : f.wohnsitzOderAufenthalt = false) (ha : f.abkommensTat = false) :
    aufnahmeNachWortlaut f = .keiner := by
  have : (f.gericht == .inland) = false := by simpa using h
  simp [aufnahmeNachWortlaut, ziffer1bis3, this, ho, hw, ha]

example : aufnahmeNachWortlaut
    { musterFall with
      gericht := .sonstigesAusland,
      oesterreicher := false,
      wohnsitzOderAufenthalt := false
      } = .keiner :=
  ausland_ohne_bezug_nicht_aufgenommen _ (by decide) rfl rfl rfl

/-- Ohne Rechtskraft kommt nichts ins Strafregister (ausgewiesen). -/
theorem ohne_rechtskraft_nichts (f : Fall) (h : f.rechtskraeftig = false) : aufnahmeNachWortlaut f = .keiner := by
  simp [aufnahmeNachWortlaut, ziffer1bis3, h]

example : aufnahmeNachWortlaut { musterFall with rechtskraeftig := false } = .keiner :=
  ohne_rechtskraft_nichts _ rfl

/-- Im Modell wird jede rechtskräftige inländische Verurteilung nach § 1a Z 1, die nicht nach § 2 Abs 2 als getilgt gilt, aufgenommen,
    auch bei Ausländern. -/
theorem aufnahme_inland_immer (f : Fall) (hr : f.rechtskraeftig = true) (hg : f.gericht = .inland)
    (hv : f.istVerurteilung = .ja) (ha : f.altGetilgt = false) : aufnahmeNachWortlaut f = .ordentlich := by
  simp [aufnahmeNachWortlaut, ziffer1bis3, hr, hg, hv, ha]

example : aufnahmeNachWortlaut { musterFall with oesterreicher := false, wohnsitzOderAufenthalt := false } =
    .ordentlich := aufnahme_inland_immer _ rfl rfl rfl rfl

-- Z 9: Österreicher, EU-Urteil, Handlung in Österreich nicht gerichtlich strafbar (§ 1a: nein): nur für den Anhang.
example : aufnahmeNachWortlaut { musterFall with gericht := .euOderVk, istVerurteilung := .nein } = .nurAnhang := by
  decide
-- Dieselbe Lage bei einem Urteil eines Drittstaats: nichts.
example : aufnahmeNachWortlaut { musterFall with gericht := .sonstigesAusland, istVerurteilung := .nein } = .keiner := by
  decide
-- Eine Abkommenstat (Z 3) genügt auch ohne Bezug zu Österreich.
example : aufnahmeNachWortlaut
    { musterFall with
      gericht := .sonstigesAusland,
      oesterreicher := false,
      wohnsitzOderAufenthalt := false,
      abkommensTat := true
      } = .ordentlich := by decide
-- Ein Drittstaatsurteil über einen in Österreich Wohnenden (Z 2) wird aufgenommen; offenes Art 6 bleibt offen.
example : aufnahmeNachWortlaut
    { musterFall with
      gericht := .sonstigesAusland,
      oesterreicher := false,
      istVerurteilung := .offen
      } = .offen := by decide

-- Grenztage: am 31. Oktober 2025 keine Antwort, ab dem 1. November 2025 die Regel.
example : aufnahme ⟨2025, 10, 31⟩ musterFall = none := by decide
example : aufnahme ⟨2025, 11, 1⟩ musterFall = some .ordentlich := by decide

/-- Was nach § 2 Abs 2 als getilgt gilt, kommt weder als Eintrag noch in den Anhang. -/
theorem alt_getilgt_nie (f : Fall) (h : f.altGetilgt = true) : aufnahmeNachWortlaut f = .keiner ∧ imAnhang f = false := by
  simp [aufnahmeNachWortlaut, imAnhang, ziffer1bis3, ziffer9, h]

example : aufnahmeNachWortlaut { musterFall with altGetilgt := true } = .keiner := (alt_getilgt_nie _ rfl).1

-- Ein EU-Urteil über einen Österreicher steht als gewöhnlicher Eintrag (Z 2) und zugleich im Anhang (Z 9).
example : aufnahmeNachWortlaut { musterFall with gericht := .euOderVk } = .ordentlich ∧
    imAnhang { musterFall with gericht := .euOderVk } = true ∧ imAnhang musterFall = false := by decide

/-- Nur ein gewöhnlicher Eintrag wird gekennzeichnet: Ein Eintrag nur für den Anhang (Z 9) weder nach Abs 1a noch nach
    Abs 1b, weil Abs 1a und 1b „nach Z 1 bis 3“ aufgenommene Verurteilungen nennen. -/
theorem anhang_nie_gekennzeichnet (t : Tat) :
    kennzeichnung1a .nurAnhang t = some false ∧ kennzeichnung1b .nurAnhang t = some false := by
  rcases t with ⟨a, b⟩; cases a <;> cases b <;> decide

example : kennzeichnung1a .ordentlich ⟨true, false⟩ = some true ∧ kennzeichnung1a .ordentlich ⟨false, false⟩ = some false ∧
    kennzeichnung1a .offen ⟨true, false⟩ = none ∧ kennzeichnung1a .offen ⟨false, false⟩ = some false ∧
    kennzeichnung1b .ordentlich ⟨false, true⟩ = some true ∧ kennzeichnung1b .offen ⟨false, true⟩ = none ∧
    kennzeichnung1b .ordentlich ⟨true, false⟩ = some false ∧ kennzeichnung1a .ordentlich ⟨true, true⟩ = some true ∧
    kennzeichnung1b .ordentlich ⟨true, true⟩ = some true := by decide

example : verbotAufnahme ⟨2026, 12, 25⟩ true .euMitgliedstaat .ja = some .ja ∧
    verbotAufnahme ⟨2026, 12, 25⟩ true .euMitgliedstaat = some .offen ∧
    verbotAufnahme ⟨2026, 12, 25⟩ true .vereinigtesKoenigreich .ja = some .ja ∧
    verbotAufnahme ⟨2026, 12, 25⟩ true .oesterreich = some .ja ∧
    verbotAufnahme ⟨2026, 12, 25⟩ true .drittstaat .ja = some .nein ∧
    verbotAufnahme ⟨2026, 12, 25⟩ false .oesterreich = some .nein ∧
    verbotAufnahme ⟨2025, 10, 31⟩ true .oesterreich = none := by decide

/-- Vor dem 27. April 1945 bleibt eine Verurteilung nur dann nicht getilgt, wenn sie auf Todesstrafe oder lebenslang
    lautet und weder lit b noch lit c greift. Für eine zeitliche Strafe ist sie immer getilgt (bewiesen ist nur dieser zweite Satz). -/
theorem vor_1945_nur_lebenslang_oder_tod (f : Altfall) (h : Datum.lt f.tag ⟨1945, 4, 27⟩ = true) (m : Nat)
    (hs : f.strafe = .zeitlich m) : giltAlsGetilgt f = true := by
  simp [giltAlsGetilgt, litA, h, hs]

/-- Muster: inländisches Urteil vom 26. April 1945 über einen Österreicher. -/
def musterAltfall : Altfall :=
  { tag := ⟨1945, 4, 26⟩, ausland := false, militaer := false, oesterreicher := true, strafe := .zeitlich 120 }

example : giltAlsGetilgt musterAltfall = true := vor_1945_nur_lebenslang_oder_tod _ (by decide) 120 rfl

-- Grenztage zu lit a: am 26. April 1945 getilgt, am 27. April 1945 nicht mehr (inländisch).
example : giltAlsGetilgt musterAltfall = true := by decide
example : giltAlsGetilgt { musterAltfall with tag := ⟨1945, 4, 27⟩ } = false := by decide
-- Lebenslang bleibt auch vor 1945 eingetragen.
example : giltAlsGetilgt { musterAltfall with strafe := .todOderLebenslang } = false := by decide
-- lit b: ausländisch, Österreicher, 60 Monate getilgt, 61 nicht; am 26. Oktober 1955 nicht mehr.
example : giltAlsGetilgt { musterAltfall with tag := ⟨1955, 10, 25⟩, ausland := true, strafe := .zeitlich 60 } = true := by
  decide
example : giltAlsGetilgt { musterAltfall with tag := ⟨1955, 10, 25⟩, ausland := true, strafe := .zeitlich 61 } = false := by
  decide
example : giltAlsGetilgt { musterAltfall with tag := ⟨1955, 10, 26⟩, ausland := true, strafe := .zeitlich 60 } = false := by
  decide
-- lit c: Militärgericht auch bei lebenslang; lit b gilt nur für Österreicher.
example : giltAlsGetilgt
    { musterAltfall with
      tag := ⟨1950, 1, 1⟩,
      ausland := true,
      militaer := true,
      strafe := .todOderLebenslang
      } = true := by decide
example : giltAlsGetilgt
    { musterAltfall with
      tag := ⟨1950, 1, 1⟩,
      ausland := true,
      oesterreicher := false,
      strafe := .zeitlich 1
      } = false := by decide

/-- Eine zivile Verurteilung ab dem 26. Oktober 1955 gilt nie nach § 2 Abs 2 als getilgt, weder im In- noch im Ausland. -/
theorem ab_1955_nie (f : Altfall) (h : Datum.lt f.tag ⟨1945, 4, 27⟩ = false)
    (h' : Datum.lt f.tag ⟨1955, 10, 26⟩ = false) : giltAlsGetilgt f = false := by
  simp [giltAlsGetilgt, litA, litB, litC, h, h']

example : giltAlsGetilgt { musterAltfall with tag := ⟨2000, 1, 1⟩ } = false := ab_1955_nie _ (by decide) (by decide)

/-- § 6: Niemand wird benachrichtigt, genau dann wenn keine der beiden Ziffern zutrifft. -/
theorem benachrichtigungen_leer_gdw (a b : Bool) : benachrichtigungen a b = [] ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> decide

example : benachrichtigungen true true = [.mitteilendesGericht, .entlassendesGericht] ∧
    benachrichtigungen false true = [.entlassendesGericht] ∧ benachrichtigungen false false = [] := by decide

end AustrianLawLean.StRegG.Aufnahme

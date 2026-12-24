import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StEG.Hoehe

/-!
# Entschädigung nach einem Finanzstrafverfahren (§§ 188 bis 194 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 188 `NOR40123260`, § 189 `NOR12043219`, § 190 `NOR12050402`, § 191 `NOR12043221`, § 192 `NOR12052228`, § 193 `NOR12043223`, § 194 `NOR12043224`.

* **§ 188 Abs 1:** Der Bund leistet für Schäden durch „ein verwaltungsbehördliches Finanzstrafverfahren“ „auf dessen Verlangen“ Entschädigung in Geld; beim Entzug der Freiheit „auch eine angemessene Entschädigung für die durch die Festnahme oder die Anhaltung erlittene Beeinträchtigung“.
* **§ 188 Abs 2:** Der Anspruch besteht a) bei gesetzwidriger vorläufiger Verwahrung oder Untersuchungshaft; b) wenn „in der Folge das Strafverfahren eingestellt wurde“; c) wenn eine Strafe vollzogen wurde und nach Aufhebung „das Verfahren eingestellt oder über den Geschädigten eine kürzere Freiheitsstrafe (Ersatzfreiheitsstrafe) als die bereits verbüßte verhängt wurde“; d) wenn „nicht mehr auf Verfall erkannt wurde und eine Rückgabe des Verfallsgegenstandes nicht mehr möglich ist, in Höhe des dadurch entstandenen vermögensrechtlichen Nachteils“.
* **§ 188 Abs 3:** Ausgeschlossen, a) wenn der Geschädigte den Verdacht „vorsätzlich herbeigeführt hat“; b) bei lit a und b, „soweit eine Anrechnung der Vorhaft (§ 23 Abs. 4) auf eine Strafe erfolgt ist“; c) bei lit b und c, wenn die Verfolgung „lediglich deshalb“ wegen Zurechnungsunfähigkeit ausschied; d) bei lit c und d, wenn die günstigere Entscheidung „lediglich deshalb“ auf einer Gesetzesänderung beruht.
* **§ 188 Abs 4:** Einschränkung oder Ausschluss „wegen eines Mitverschuldens“, „wenn die geschädigte Person an ihrer Festnahme oder Anhaltung ein Verschulden trifft“.
* **§ 188 Abs 5:** Bei lit b und c Minderung oder Ausschluss, „soweit ein Ersatz unter Bedachtnahme auf die Verdachtslage“, „auf die Haftgründe und auf die Gründe, die zur Einstellung des Verfahrens geführt haben, unangemessen wäre“. Wird „gemäß § 136 im Erkenntnis die Einstellung des Strafverfahrens ausgesprochen, so kann dabei die Verdachtslage nicht berücksichtigt werden“.
* **§ 188 Abs 6:** Bei lit a „weder ausgeschlossen noch gemindert“, wenn Art 5 EMRK oder das Bundesverfassungsgesetz über den Schutz der persönlichen Freiheit verletzt wurde.
* **§ 190:** Zuerst ist der Bund „schriftlich aufzufordern“, zu Handen der Finanzprokuratur. Kommt die Erklärung „nicht binnen sechs Monaten“ oder „wird innerhalb dieser Frist die Entschädigung zur Gänze oder zum Teil verweigert“, ist die Klage möglich.
* **§ 191:** „Der Entschädigungsanspruch verjährt in drei Jahren. Die Verjährungsfrist beginnt nach Ablauf des Jahres, in dem sämtliche den Entschädigungsanspruch begründenden Voraussetzungen (§ 188 Abs. 2) vorlagen.“
* **§ 194:** Wird das Strafverfahren zum Nachteil wiederaufgenommen, ruhen Erklärung, Zahlung und Klage bis zur Rechtskraft. Danach sind Beträge „zurückzufordern, es sei denn, daß der Geschädigte diese Beträge gutgläubig verbraucht hat“.

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): §§ 188 bis 194 je 0/0/0. Zur Entschädigung nach gerichtlicher Haft siehe `StEG`. Das Bundesfinanzgericht ist nicht durchsucht.

**Materialien** (Auslegungshilfe): ErläutRV 874 BlgNR XXIV. GP, Zu Z 51 und 52: Die Fassung 2011 folgt dem StEG 2005 und Art 5 Abs 5 EMRK und umfasst nun auch ‚immaterieller Schäden‘; das Ausmaß ‚soll analog zu § 5 Abs. 2 StEG geregelt werden‘. Nach einer Einstellung im Erkenntnis dürfen die Haftgründe und die Gründe der Einstellung weiter gewertet werden. Abs 6 soll ‚die Nichtanwendung der Ausschluss- und Minderungsgründe der Abs. 3, 4 und 5‘ regeln; andererseits soll der Ausschluss nach Abs 3 lit a ‚unverändert bestehen‘ bleiben.

## Befunde

* **Anders als im StEG gibt es keinen festen Betrag je Tag:** § 5 Abs 2 StEG nennt 20 bis 50 Euro (`StEG.Hoehe`), § 188 Abs 1 nur eine „angemessene“ Entschädigung. Welcher Betrag angemessen ist, sagt das Gesetz nicht.
* **§ 191 regelt keine Hemmung durch die Aufforderung,** anders als § 8 Abs 2 StEG. Die Aufforderung ist aber Voraussetzung der Klage, und der Bund hat sechs Monate Zeit. Wer erst im letzten halben Jahr auffordert und bis zum Jahresende keine Antwort hat, kann nach dem Wortlaut erst nach dem Ende der Verjährungsfrist klagen; ob der Anspruch dann verjährt ist, ist offen (`aufforderung_im_letzten_halbjahr`). Verweigert der Bund früher, ist die Klage sofort möglich.
* **Der Verweis in § 188 Abs 3 lit b zeigt auf den falschen Absatz:** Die Anrechnung der Vorhaft steht seit 5. Juni 2004 in § 23 Abs 5 (`Bemessung.haftAnrechenbar`); Abs 4 regelt seither die Mindesthöhe der Geldstrafe.
* **Bei einer Verletzung des Grundrechts auf persönliche Freiheit mindert ein Mitverschulden den Anspruch nicht** (`grundrechtsverletzung_ungekuerzt`). Strittig ist nur der Fall, dass der Geschädigte den Verdacht vorsätzlich herbeigeführt hat.

## Auslegung

* **Vorsätzlich herbeigeführter Verdacht und Abs 6:** Lesart 1: Abs 6 sperrt jeden Ausschluss, auch den nach Abs 3 lit a (so der Satz der Materialien zu Abs 6). Lesart 2: Nach Abs 3 „ist“ der Anspruch schon ausgeschlossen; Abs 6 („kann“ „weder ausgeschlossen noch gemindert werden“) nimmt nur das Ermessen nach Abs 4 und 5 (so der Satz der Materialien zu Abs 3 lit a). `offen`.
* **Tage nach einer kürzeren neuen Strafe (lit c):** Entschädigt werden nur die Tage über die neue Strafe hinaus, weil der Anspruch an die „kürzere Freiheitsstrafe“ „als die bereits verbüßte“ anknüpft. Gegenlesart: Das Gesetz ordnet keinen Abzug an; die ganze Haft ist zu entschädigen und die neue Strafe nur bei der Angemessenheit zu berücksichtigen.
* **Anrechnung der Vorhaft und Abs 6:** Lesart 1 (Materialien): Bei einer Grundrechtsverletzung gilt auch Abs 3 lit b nicht; alle Tage sind zu entschädigen. Lesart 2: Die angerechneten Tage sind schon ausgeglichen; eine Haftung „ausgeschlossen“ wird dadurch nicht. Das Modell nennt beide Zahlen (`zuEntschaedigendeTage`).
* **Hemmung der Verjährung:** Lesart 1: Die drei Jahre laufen auch während des Aufforderungsverfahrens und eines wiederaufgenommenen Strafverfahrens, weil § 191 nichts anderes sagt. Lesart 2: Solange die Klage nach § 190 oder § 194 nicht möglich ist, läuft die Frist nicht ab (wie § 8 Abs 2 StEG und § 6 Abs 1 AHG). `offen`.
* **Anerkannt, aber nicht bezahlt:** § 190 Abs 2 regelt die Klage nur bei Schweigen und Verweigerung: `offen` ab dem Tag des Anerkenntnisses. Kam es erst nach den sechs Monaten, ist die Klage möglich.
* **Fristende an einem freien Tag:** Ob sich die sechs Monate des Bundes und die Verjährungsfrist bis zum nächsten Werktag verlängern, regelt das FinStrG nicht (vergleiche § 903 ABGB); dazwischen ist das Ergebnis `offen`.
* **Verdachtslage nach Aufhebung einer Strafe (lit c):** Abs 5 Satz 2 gilt auch hier, wenn die Einstellung im Erkenntnis ausgesprochen wurde.

## Zeitlicher Bereich

* § 188 in dieser Fassung seit 1. Jänner 2011; davor `none`: Ersetzt wurden nur Vermögensnachteile, und bei lit b musste der Verdacht „entkräftet“ sein (`NOR12043218`). Eine Übergangsregel gibt es für § 188 nicht. Ob bei Fällen um den 1. Jänner 2011 der Tag der Haft, der Einstellung oder der Entscheidung zählt, sagt das Gesetz nicht; `pruefe` bekommt den Tag, dessen Recht gelten soll.
* §§ 189, 191, 193 und 194 seit 1. Jänner 1976, § 190 seit 1. Oktober 1989, § 192 seit 1. März 1993.

## Nicht modelliert

* Wer Exekution gegen den Anspruch führen darf (§ 189): Der Text entspricht § 6 StEG, es gilt `StEG.Hoehe.exekutionZulaessig`.
* Der Rechtsanwalt für das Aufforderungsverfahren nach den Regeln der Verfahrenshilfe (§ 190 Abs 1 Satz 3), das zuständige Landesgericht und die Besetzung mit einem Senat (§ 192), Abgaben- und Gebührenfreiheit und das Verhältnis zur Amtshaftung (§ 193), die Unterbrechung eines anhängigen Rechtsstreits (§ 194 Abs 1 Satz 4).
* Höhe des Schadens und der angemessenen Entschädigung (§ 188 Abs 1 Satz 3 nennt nur die Dauer der Anhaltung und die persönlichen Verhältnisse als Maßstab); ob ein Mitverschulden oder eine Rechtsverletzung vorliegt (Eingaben).
* Entschädigung nach einem gerichtlichen Finanzstrafverfahren: Dafür gilt das StEG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 188, 190, 191, 194 FinStrG (Entschädigung für Haft, Strafvollzug und Verfall, Ausschluss und Minderung, Aufforderung, Klage, Verjährung, Rückforderung) | `grundrechtsverletzung_ungekuerzt`, `aufforderung_im_letzten_halbjahr`, `entschaedigung_faelle`

namespace AustrianLawLean.FinStrG.Entschaedigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open Geltung (seit)

/-! ## Anspruch (§ 188) -/

/-- Die vier Fälle des Abs 2. -/
inductive Fall where
  /-- lit a. `grundrecht`: Die Festnahme oder Anhaltung verletzte Art 5 EMRK oder das Bundesverfassungsgesetz über den Schutz der persönlichen Freiheit (Abs 6). -/
  | gesetzwidrigeHaft (grundrecht : Wertung)
  /-- lit b. `imErkenntnis`: Die Einstellung wurde nach § 136 im Erkenntnis ausgesprochen (Abs 5 Satz 2). -/
  | haftUndEinstellung (imErkenntnis : Bool)
  /-- lit c: verbüßte Strafe, danach Einstellung oder kürzere Strafe. -/
  | strafeVerbuesst (imErkenntnis : Bool)
  /-- lit d: Verfall aufgehoben, Rückgabe nicht mehr möglich. -/
  | verfall
  deriving DecidableEq, Repr

/-- Umstände, die den Anspruch ausschließen oder mindern können. -/
structure Umstaende where
  /-- Alle Merkmale des Falls nach Abs 2 liegen vor. -/
  fallLiegtVor : Wertung
  /-- Er hat den Verdacht vorsätzlich herbeigeführt (Abs 3 lit a). -/
  verdachtVorsaetzlich : Wertung
  /-- Er wurde nur deshalb nicht verfolgt, weil er zurechnungsunfähig war (Abs 3 lit c). -/
  nurZurechnungsunfaehig : Wertung
  /-- Die günstigere Entscheidung beruht nur auf einer Gesetzesänderung (Abs 3 lit d). -/
  nurGesetzesaenderung : Wertung
  /-- Ihn trifft ein Verschulden an der Festnahme oder Anhaltung (Abs 4). -/
  mitverschulden : Wertung
  /-- Voller Ersatz wäre schon nach den Haftgründen und den Gründen der Einstellung unangemessen (Abs 5). -/
  unangemessenOhneVerdacht : Wertung
  /-- Er wäre es, wenn man auch die Verdachtslage berücksichtigt. -/
  unangemessenMitVerdacht : Wertung
  deriving DecidableEq, Repr

/-- Abs 6: Gilt für den Anspruch, dass er „weder ausgeschlossen noch gemindert werden“ kann? -/
def geschuetzt : Fall → Wertung
  | .gesetzwidrigeHaft g => g
  | _ => .nein

/-- § 188 Abs 3 lit a, c und d: Ist der Anspruch zur Gänze ausgeschlossen? Lit b wirkt nur tageweise (`zuEntschaedigendeTage`). Bei einer Grundrechtsverletzung ist strittig, ob Abs 6 auch den Ausschluss nach lit a sperrt: `offen`. -/
def ausgeschlossen (f : Fall) (u : Umstaende) : Wertung :=
  let grund := match f with
    | .gesetzwidrigeHaft _ => u.verdachtVorsaetzlich
    | .haftUndEinstellung _ => Wertung.oder u.verdachtVorsaetzlich u.nurZurechnungsunfaehig
    | .strafeVerbuesst _ => Wertung.oder u.verdachtVorsaetzlich (Wertung.oder u.nurZurechnungsunfaehig u.nurGesetzesaenderung)
    | .verfall => Wertung.oder u.verdachtVorsaetzlich u.nurGesetzesaenderung
  match geschuetzt f, grund with
    | .nein, g => g
    | _, .nein => .nein
    | _, _ => .offen

/-- § 188 Abs 4 und 5: Kann der Anspruch gemindert oder ausgeschlossen werden? -/
def minderbar (f : Fall) (u : Umstaende) : Wertung :=
  match f with
  | .gesetzwidrigeHaft g => Wertung.und (Wertung.nicht g) u.mitverschulden
  | .haftUndEinstellung e | .strafeVerbuesst e => Wertung.oder u.mitverschulden (if e then u.unangemessenOhneVerdacht else u.unangemessenMitVerdacht)
  | .verfall => .nein

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | keinAnspruch
  /-- Abs 3. -/
  | ausgeschlossen
  /-- Das Gericht kann den Anspruch mindern oder ausschließen (Abs 4, 5). -/
  | minderbar
  | ungekuerzt
  | offen
  deriving DecidableEq, Repr

/-- § 188 Abs 2 bis 6. `tag`: Tag, dessen Recht gilt; `none`: vor 2011. -/
def pruefe (tag : Datum) (f : Fall) (u : Umstaende) : Option Ergebnis :=
  if !seit .novelle2011 tag then none
  else some (match u.fallLiegtVor with
    | .nein => .keinAnspruch
    | .offen => .offen
    | .ja => match ausgeschlossen f u, minderbar f u with
      | .ja, _ => .ausgeschlossen
      | .offen, _ => .offen
      | .nein, .ja => .minderbar
      | .nein, .nein => .ungekuerzt
      | .nein, .offen => .offen)

/-- Musterfall: Der Fall liegt vor, nichts spricht dagegen. -/
def musterUmstaende : Umstaende := ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- Beispiele: jeder Umstand bei jedem Fall. -/
theorem entschaedigung_faelle :
    let t : Datum := ⟨2026, 12, 24⟩
    let u := musterUmstaende
    let faelle : List Fall := [.gesetzwidrigeHaft .nein, .haftUndEinstellung false, .strafeVerbuesst false, .verfall]
    let p := fun x => faelle.map (pruefe t · x)
    p u = List.replicate 4 (some .ungekuerzt) ∧ p { u with fallLiegtVor := .nein } = List.replicate 4 (some .keinAnspruch) ∧ p { u with fallLiegtVor := .offen } = List.replicate 4 (some .offen) ∧ p { u with verdachtVorsaetzlich := .ja } = List.replicate 4 (some .ausgeschlossen) ∧ p { u with verdachtVorsaetzlich := .offen } = List.replicate 4 (some .offen) ∧
    p { u with nurZurechnungsunfaehig := .ja } = [some .ungekuerzt, some .ausgeschlossen, some .ausgeschlossen, some .ungekuerzt] ∧ p { u with nurGesetzesaenderung := .ja } = [some .ungekuerzt, some .ungekuerzt, some .ausgeschlossen, some .ausgeschlossen] ∧
    p { u with mitverschulden := .ja } = [some .minderbar, some .minderbar, some .minderbar, some .ungekuerzt] ∧ p { u with mitverschulden := .offen } = [some .offen, some .offen, some .offen, some .ungekuerzt] ∧ p { u with unangemessenMitVerdacht := .ja } = [some .ungekuerzt, some .minderbar, some .minderbar, some .ungekuerzt] ∧ p { u with unangemessenOhneVerdacht := .ja } = List.replicate 4 (some .ungekuerzt) ∧
    [Fall.haftUndEinstellung true, .strafeVerbuesst true].map (pruefe t · { u with unangemessenMitVerdacht := .ja }) = List.replicate 2 (some .ungekuerzt) ∧ [Fall.haftUndEinstellung true, .strafeVerbuesst true].map (pruefe t · { u with unangemessenOhneVerdacht := .ja }) = List.replicate 2 (some .minderbar) ∧
    pruefe t (.gesetzwidrigeHaft .ja) { u with verdachtVorsaetzlich := .ja } = some .offen ∧ pruefe t (.gesetzwidrigeHaft .ja) { u with mitverschulden := .ja } = some .ungekuerzt ∧ pruefe t (.gesetzwidrigeHaft .offen) { u with verdachtVorsaetzlich := .ja } = some .offen ∧ pruefe t (.gesetzwidrigeHaft .offen) { u with mitverschulden := .ja } = some .offen ∧ pruefe ⟨2011, 1, 1⟩ .verfall u = some .ungekuerzt ∧ pruefe ⟨2010, 12, 31⟩ .verfall u = none := by
  decide +kernel

/-- **Befund (Abs 6):** Verletzte die gesetzwidrige Haft das Grundrecht auf persönliche Freiheit und hat der Geschädigte den Verdacht nicht vorsätzlich herbeigeführt, wird der Anspruch durch nichts ausgeschlossen oder gemindert. -/
theorem grundrechtsverletzung_ungekuerzt (tag : Datum) (u : Umstaende) (h : seit .novelle2011 tag = true) (hu : u.fallLiegtVor = .ja) (hv : u.verdachtVorsaetzlich = .nein) : pruefe tag (.gesetzwidrigeHaft .ja) u = some .ungekuerzt := by
  simp [pruefe, h, hu, hv, ausgeschlossen, minderbar, geschuetzt, Wertung.nicht, Wertung.und]

/-- Tage, für die Entschädigung gebührt, als kleinste und größte Zahl nach den beiden Lesarten. `haft`: Tage der Haft oder der verbüßten Strafe; `gedeckt`: bei lit a und b die auf eine Strafe angerechneten Tage (Abs 3 lit b), bei lit c die Dauer der neuen Strafe. -/
def zuEntschaedigendeTage (f : Fall) (haft gedeckt : Nat) : Nat × Nat :=
  match f with
  | .gesetzwidrigeHaft .nein | .haftUndEinstellung _ | .strafeVerbuesst _ => (haft - gedeckt, haft - gedeckt)
  | .gesetzwidrigeHaft _ => (haft - gedeckt, haft)
  | .verfall => (0, 0)

/-- Beispiele zu jedem Fall. -/
theorem entschaedigungstage_beispiele :
    zuEntschaedigendeTage (.gesetzwidrigeHaft .nein) 20 5 = (15, 15) ∧ zuEntschaedigendeTage (.gesetzwidrigeHaft .ja) 20 5 = (15, 20) ∧ zuEntschaedigendeTage (.gesetzwidrigeHaft .offen) 20 5 = (15, 20) ∧ zuEntschaedigendeTage (.haftUndEinstellung true) 20 0 = (20, 20) ∧
    zuEntschaedigendeTage (.haftUndEinstellung false) 20 5 = (15, 15) ∧ zuEntschaedigendeTage (.strafeVerbuesst false) 30 10 = (20, 20) ∧ zuEntschaedigendeTage .verfall 20 0 = (0, 0) := by
  decide

/-! ## Aufforderung und Klage (§§ 190, 194 Abs 1) -/

/-- Antwort der Finanzprokuratur. -/
inductive Antwort where
  /-- Ganz oder teilweise verweigert. -/
  | verweigert (tag : Datum)
  /-- Zur Gänze anerkannt. -/
  | anerkannt (tag : Datum)
  deriving DecidableEq, Repr

/-- Stand des Aufforderungsverfahrens. -/
structure Aufforderung where
  /-- Tag, an dem die Finanzprokuratur die schriftliche Aufforderung erhielt; `none`: keine. -/
  erhalten : Option Datum
  antwort : Option Antwort
  /-- Das Strafverfahren ist zum Nachteil des Geschädigten wiederaufgenommen und noch nicht rechtskräftig beendet. -/
  wiederaufgenommen : Bool
  deriving DecidableEq, Repr

/-- § 190 Abs 2, § 194 Abs 1 Satz 3: Ist die Klage am Tag `heute` möglich? Nach einem Anerkenntnis innerhalb der sechs Monate ist es `offen`; ein späteres ändert nichts mehr daran, dass die Klage möglich ist. -/
def klageMoeglich (a : Aufforderung) (heute : Datum) : Wertung :=
  if a.wiederaufgenommen then .nein
  else match a.erhalten, a.antwort with
    | none, _ => .nein
    | some e, some (.verweigert d) => if Datum.le d heute then .ja else Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate e 6) heute)
    | some e, some (.anerkannt d) =>
      let rechtzeitig := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate e 6)
      if Datum.le d heute && decide (rechtzeitig d ≠ .nein) then .offen else Wertung.nicht (rechtzeitig heute)
    | some e, none => Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate e 6) heute)

/-- Beispiele: Die sechs Monate nach dem 26. Juni 2026 enden am Samstag, 26. Dezember 2026. -/
theorem finstrg_klage_beispiele :
    let a : Aufforderung := ⟨some ⟨2026, 6, 26⟩, none, false⟩
    klageMoeglich a ⟨2026, 12, 23⟩ = .nein ∧ klageMoeglich a ⟨2026, 12, 26⟩ = .nein ∧ klageMoeglich a ⟨2026, 12, 28⟩ = .offen ∧ klageMoeglich a ⟨2026, 12, 29⟩ = .ja ∧ klageMoeglich { a with erhalten := none } ⟨2026, 12, 29⟩ = .nein ∧ klageMoeglich { a with wiederaufgenommen := true } ⟨2026, 12, 29⟩ = .nein ∧
    klageMoeglich { a with antwort := some (.verweigert ⟨2026, 9, 1⟩) } ⟨2026, 9, 1⟩ = .ja ∧ klageMoeglich { a with antwort := some (.verweigert ⟨2026, 9, 1⟩) } ⟨2026, 8, 31⟩ = .nein ∧ klageMoeglich { a with antwort := some (.verweigert ⟨2027, 2, 1⟩) } ⟨2026, 12, 1⟩ = .nein ∧ klageMoeglich { a with antwort := some (.verweigert ⟨2027, 2, 1⟩) } ⟨2026, 12, 29⟩ = .ja ∧ klageMoeglich { a with antwort := some (.anerkannt ⟨2026, 9, 1⟩) } ⟨2026, 12, 29⟩ = .offen ∧
    klageMoeglich { a with antwort := some (.anerkannt ⟨2026, 9, 1⟩) } ⟨2026, 9, 1⟩ = .offen ∧ klageMoeglich { a with antwort := some (.anerkannt ⟨2026, 9, 1⟩) } ⟨2026, 8, 31⟩ = .nein ∧ klageMoeglich { a with antwort := some (.anerkannt ⟨2026, 12, 29⟩) } ⟨2026, 12, 29⟩ = .ja ∧
    klageMoeglich { a with antwort := some (.anerkannt ⟨2026, 12, 28⟩) } ⟨2026, 12, 30⟩ = .offen := by
  decide +kernel

/-! ## Verjährung (§ 191) und Rückforderung (§ 194 Abs 2) -/

/-- § 191: letzter Tag der Verjährungsfrist. `vollstaendig`: Tag, an dem alle Voraussetzungen des § 188 Abs 2 vorlagen. -/
def verjaehrungsende (vollstaendig : Datum) : Datum := ⟨vollstaendig.jahr + 3, 12, 31⟩

/-- Ist der Anspruch bei einer Klage am Tag `klage` verjährt? `gehindert`: Vor dem Ende der Frist lief ein Aufforderungsverfahren oder ein wiederaufgenommenes Strafverfahren; ob das die Verjährung hemmt, ist nicht geregelt. -/
def verjaehrt (vollstaendig klage : Datum) (gehindert : Bool) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung (verjaehrungsende vollstaendig) klage with
  | .ja => .nein
  | .offen => .offen
  | .nein => if gehindert then .offen else .ja

/-- **Befund:** Eingestellt am 10. März 2023, aufgefordert am 1. August 2026: Die Frist endet am 31. Dezember 2026, klagen darf man ohne Antwort erst danach. Ob der Anspruch dann verjährt ist, ist `offen`. Letzte Zeile: Der 31. Dezember 2022 war ein Samstag. -/
theorem aufforderung_im_letzten_halbjahr :
    let v : Datum := ⟨2023, 3, 10⟩
    let a : Aufforderung := ⟨some ⟨2026, 8, 1⟩, none, false⟩
    verjaehrungsende v = ⟨2026, 12, 31⟩ ∧ verjaehrungsende ⟨2023, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧ klageMoeglich a ⟨2026, 12, 31⟩ = .nein ∧ klageMoeglich a ⟨2027, 2, 2⟩ = .ja ∧ verjaehrt v ⟨2026, 12, 31⟩ true = .nein ∧ verjaehrt v ⟨2027, 1, 1⟩ true = .offen ∧ verjaehrt v ⟨2027, 1, 1⟩ false = .ja ∧
    verjaehrt ⟨2019, 5, 2⟩ ⟨2022, 12, 31⟩ false = .nein ∧ verjaehrt ⟨2019, 5, 2⟩ ⟨2023, 1, 2⟩ false = .offen ∧ verjaehrt ⟨2019, 5, 2⟩ ⟨2023, 1, 3⟩ false = .ja := by
  decide +kernel

/-- § 194 Abs 2: Ist nach der Rechtskraft im wiederaufgenommenen Verfahren ein schon gezahlter Betrag zurückzufordern? `anspruchWeggefallen`: Nach der neuen Entscheidung besteht der Anspruch nicht mehr. -/
def rueckforderung (anspruchWeggefallen gutglaeubigVerbraucht : Wertung) : Wertung := Wertung.und anspruchWeggefallen (Wertung.nicht gutglaeubigVerbraucht)

/-- Beispiele. -/
theorem finstrg_rueckforderung_beispiele :
    rueckforderung .ja .nein = .ja ∧ rueckforderung .ja .ja = .nein ∧ rueckforderung .nein .nein = .nein ∧ rueckforderung .ja .offen = .offen := by
  decide

end AustrianLawLean.FinStrG.Entschaedigung

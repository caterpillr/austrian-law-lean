import AustrianLawLean.FinStrG.Beschlagnahme
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.StPO.Sicherstellung

/-!
# Beschlagnahme von Datenträgern und Daten (§§ 92a bis 92h, § 265 Abs 10 lit b FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 92a `NOR40273583`, § 92b `NOR40273584`, § 92c `NOR40273585`, § 92d `NOR40273586`, § 92e `NOR40273587`, § 92f `NOR40273588`, § 92g `NOR40273589`, § 92h `NOR40273590`, § 265 `NOR40279952`. Alle §§ 92a bis 92h stehen seit 1. Jänner 2026 im Gesetz (BGBl. I Nr. 98/2025).

* **§ 92a Abs 1:** Für „punktuelle Daten oder Daten, die mittels Bild- und Tonaufzeichnungsgeräten an öffentlichen oder öffentlich zugänglichen Orten aufgenommen wurden“ und überall, wo nichts Besonderes steht, gelten §§ 89 bis 92.
* **§ 92b Abs 1:** Zulässig, wenn die Beschlagnahme „aus Beweisgründen erforderlich scheint und aufgrund bestimmter Tatsachen anzunehmen ist, dass dadurch Informationen ermittelt werden können, die für die Aufklärung eines Finanzvergehens wesentlich sind“.
* **§ 92b Abs 3:** Sie „bedarf einer schriftlichen Anordnung des Vorsitzenden eines Spruchsenates (§ 65 Abs. 1)“, bei Gefahr im Verzug vorerst mündlich.
* **§ 92b Abs 4:** Die Anordnung muss unter anderem „die Umschreibung der Datenkategorien und Dateninhalte, die zu beschlagnahmen sind, und in Bezug auf welchen Zeitraum dies zu erfolgen hat“, enthalten.
* **§ 92b Abs 5:** Ohne Anordnung nur, „wenn andernfalls der Verlust des Datenträgers und der darauf oder an anderen Speicherorten (Abs. 1 Z 2) gespeicherten Daten zu befürchten wäre“; „In diesem Fall“ auch vorläufiger Zugriff und Einsicht. Bericht an den Vorsitzenden „längstens jedoch binnen 14 Tagen“; dieser ordnet nachträglich an oder hebt auf, wenn die Voraussetzungen „nicht vorgelegen oder weggefallen sind“.
* **§ 92b Abs 7, 9 und 10:** Aufhebung, wenn Kopien genügen; Beschwerde an das Bundesfinanzgericht; Vernichtung aller Ergebnisse, wenn einer Beschwerde Folge gegeben wird, „weil festgestellt wird, dass kein Verdacht vorgelegen ist“.
* **§ 92d Abs 3:** Löschung „nach rechtskräftiger Beendigung des Verfahrens“, aber nicht vor dem Ende der Verfahren beim Verfassungsgerichtshof und beim Verwaltungsgerichtshof.
* **§ 92e:** Rechte bei der Auswertung. **§ 92f Abs 1:** Beweismittel nur, „wenn die Ermittlungsmaßnahme rechtmäßig angeordnet (§ 92b Abs. 3 und Abs. 5) wurde“.
* **§ 92g:** Auf Originalsicherung und Arbeitskopie darf „außer im Fall des § 92b Abs. 5 nicht zugegriffen werden“. **§ 92h:** Kontrolle durch den Rechtsschutzbeauftragten.
* **§ 265 Abs 10 lit b:** Anzuwenden „in Finanzstrafverfahren“, „die ab dem Inkrafttreten anhängig werden, sowie für alle Beschlagnahmen von Datenträgern und Daten (§ 92b), die ab dem Inkrafttreten angeordnet werden. In allen anderen Fällen gelten § 92e, § 92g und § 92h sinngemäß.“

## Rechtsprechung

Abfragen am 23. Dezember 2026: nach Norm §§ 92a bis 92h (VwGH und Justiz je 0), Volltext »FinStrG UND „§ 92b“« (VwGH 0, VfGH 0). Zu den gleich gebauten §§ 115f bis 115l StPO siehe `StPO.Sicherstellung`. Das Bundesfinanzgericht ist nicht durchsucht.

**Materialien** (Auslegungshilfe, keine Rechtsprechung): ErläutRV 310 BlgNR XXVIII. GP, Zu Z 30 und 35 (§§ 92a bis 92h, § 265 Abs. 10 lit. b): Vorbild ist die StPO. § 89 Abs 3 bis 5 (Verschwiegenheit, Verteidigung) soll ‚auch auf die Beschlagnahme von Datenträgern und Daten Anwendung finden‘. ‚Ein Mobiltelefon als Ganzes‘ und Nachrichten ‚gelten nie als punktuelle Daten‘. Zu § 92e: Im Zweifel ist ‚von der Bedeutsamkeit von Daten auszugehen‘. Zu § 265: Anhängig wird ein Verfahren mit der ersten Verfolgungshandlung (§ 14 Abs 3).

## Befunde

* **Seit 2026 braucht das Handy die Anordnung des Vorsitzenden eines Spruchsenates** (`datentraeger_regeln_beispiele`); davor genügte der Bescheid der Finanzstrafbehörde. In laufenden Verfahren gilt das für jede Beschlagnahme, die ab 1. Jänner 2026 angeordnet wird (`datentraeger_grenztage`).
* **Droht der Verlust, darf die Finanzstrafbehörde auch ohne Anordnung hineinschauen,** die Kriminalpolizei im selben Fall nach der Lesart in `StPO.Sicherstellung` nicht (`einsicht_weiter_als_stpo`).
* **Den ganzen aufbereiteten Bestand sieht nur der Beschuldigte, dem das Gerät abgenommen wurde** (`finstrg_auswertung_rechte`), sonst nur noch der Rechtsschutzbeauftragte.
* **Das Beweisverbot des § 92f hängt nur an der Anordnung,** nicht an Fehlern bei der Durchführung (`alsBeweisVerwertbar` hat dafür keine Eingabe).

## Spannungen

* **Verweise in den neuen Paragraphen, die nicht passen:** § 92g nimmt vom Zugriffsverbot nur den Fall des § 92b Abs 5 aus (Gefahr im Verzug), den neuerlichen Zugriff auf die Sicherung regelt aber § 92b Abs 6. Das Vorbild § 115k StPO nimmt den Fall des § 115f Abs 5 StPO aus, und das ist dort die neuerliche Anordnung. `zugriffErlaubt` liest Abs 6 mit; `zugriffErlaubtWortlaut` nimmt den Text beim Wort (`datentraeger_zugriff_lesarten`).
* Ähnlich ohne Folge für das Ergebnis: § 92a Abs 2 Z 1 verweist für die Anordnung auf § 92b Abs 2 statt Abs 3, § 92b Abs 5 für die anderen Speicherorte auf „Abs. 1 Z 2“ statt Abs 2 Z 2, § 92d Abs 1 für das Ergebnis auf „§ 92 Abs 2 Z 4“ statt § 92a.

## Auslegung

* **Beweis nach einer Beschlagnahme ohne Anordnung:** Hebt der Vorsitzende auf, weil die Voraussetzungen erst nachträglich weggefallen sind, sagt § 92f nicht, ob das bis dahin Gefundene verwertbar ist. Lesart 1: Ja, die Maßnahme war rechtmäßig. Lesart 2: Nein, weil nie eine Anordnung nach § 92b Abs 3 ergangen ist. `alsBeweisVerwertbar` bleibt `offen`.
* **24 Stunden für die Kopie:** gerechnet ab der Beschlagnahme. Gegenlesart: ab der mündlichen Anordnung; dann endet die Frist früher.
* **„Anhängig“** ist im Gesetz nicht erklärt; den Tag gibt der Aufrufer ein.

## Zeitlicher Bereich

* Alle Funktionen gelten nur für Beschlagnahmen, für die `geltungsumfang` die neuen Regeln anwendet, also frühestens seit 1. Jänner 2026.

## Nicht modelliert

* Die Pflicht jeder Person, Zugang zu gewähren (§ 92c), und ihr Verhältnis zum Schweigerecht des Beschuldigten (`Einleitung.mittelZulaessig`).
* Wie Originalsicherung, Arbeitskopie und Bericht herzustellen sind (§ 92d Abs 1; Begriffe wie in `StPO.ErmittlungsmassnahmenDefinitionen`), der gesonderte Akt bei Zufallsfunden (§ 92f Abs 2), die Aufbewahrung, weitere Rechte des Rechtsschutzbeauftragten (§ 92h Abs 2, 3 und 6), die Übermittlung an den Spruchsenat (§ 92d Abs 2), das Bankgeheimnis bei Daten einer Bank (`Beschlagnahme.bankgeheimnisLaesstZu`).
* Die Rechte nach §§ 92e, 92g und 92h bei älteren Beschlagnahmen („sinngemäß“): nur als `Geltungsumfang.nurBegleitregeln` genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 92a bis 92h, 265 Abs 10 lit b FinStrG (Handy und Computer im Finanzstrafverfahren: Anordnung, Gefahr im Verzug, Auswertung, Löschung, Beweisverbot, Rechtsschutzbeauftragter) | `datentraeger_grenztage`, `ohne_anordnung_nur_bei_verlust`, `finstrg_datenbeschlagnahme_beispiele`, `einsicht_weiter_als_stpo`, `finstrg_auswertung_rechte`, `datentraeger_zugriff_lesarten`

namespace AustrianLawLean.FinStrG.Datentraeger

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)

/-! ## Welche Regeln gelten (§ 92a Abs 1, § 265 Abs 10 lit b) -/

/-- Welche der §§ 92a bis 92h auf eine Beschlagnahme anzuwenden sind. -/
inductive Geltungsumfang where
  /-- Alle §§ 92a bis 92h. -/
  | alle
  /-- Nur §§ 92e, 92g und 92h, und diese sinngemäß (Auswertung, Verwahrung, Rechtsschutzbeauftragter). -/
  | nurBegleitregeln
  /-- Vor dem 1. Jänner 2026: keine. -/
  | keine
  deriving DecidableEq, Repr

/-- § 265 Abs 10 lit b: Was gilt am Tag `heute` für eine Beschlagnahme, die am Tag `angeordnet` angeordnet wurde, in einem Verfahren, das seit `anhaengig` anhängig ist? Alles gilt, wenn das Verfahren oder die Anordnung aus der Zeit ab 1. Jänner 2026 stammt. -/
def geltungsumfang (anhaengig angeordnet heute : Datum) : Geltungsumfang :=
  if !seit .zuschlag2026 heute then .keine
  else if seit .zuschlag2026 anhaengig || seit .zuschlag2026 angeordnet then .alle else .nurBegleitregeln

/-- Grenztage 31. Dezember 2025 und 1. Jänner 2026. -/
theorem datentraeger_grenztage :
    geltungsumfang ⟨2025, 6, 2⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 2⟩ = .nurBegleitregeln ∧ geltungsumfang ⟨2025, 6, 2⟩ ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ = .alle ∧ geltungsumfang ⟨2026, 1, 1⟩ ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ = .alle ∧
    geltungsumfang ⟨2025, 6, 2⟩ ⟨2025, 7, 1⟩ ⟨2025, 12, 31⟩ = .keine := by
  decide +kernel

/-- Was beschlagnahmt werden soll. -/
inductive Datenart where
  /-- Ein Datenträger samt seinen Daten, etwa ein Mobiltelefon oder ein Computer (§ 92b Abs 2 Z 1). -/
  | datentraeger
  /-- Daten an anderen Speicherorten, auf die der Datenträger zugreifen kann, etwa in einer Cloud (Z 2). -/
  | andererSpeicherort
  /-- Daten auf einem schon nach § 89 beschlagnahmten Datenträger, die ausgewertet werden sollen (Z 3). -/
  | schonBeschlagnahmt
  /-- Punktuelle Daten, etwa ein einzelner Beleg (§ 92a Abs 1). -/
  | punktuell
  /-- Aufnahmen von Kameras an öffentlichen oder öffentlich zugänglichen Orten (§ 92a Abs 1). -/
  | oeffentlicheAufnahme
  deriving DecidableEq, Repr

/-- Nach welchen Regeln sich die Beschlagnahme richtet. -/
inductive Regeln where
  /-- § 92b: Anordnung des Vorsitzenden eines Spruchsenates. -/
  | paragraph92b
  /-- §§ 89 bis 92: wie bei anderen Gegenständen, mit Bescheid der Finanzstrafbehörde. -/
  | paragraph89
  deriving DecidableEq, Repr

/-- § 92a Abs 1: Welche Regeln gelten für diese Daten? -/
def regeln (g : Geltungsumfang) (a : Datenart) : Regeln :=
  match g, a with
  | .alle, .datentraeger | .alle, .andererSpeicherort | .alle, .schonBeschlagnahmt => .paragraph92b
  | _, _ => .paragraph89

/-- **Befund:** Seit 2026 genügt für ein Handy der Bescheid der Finanzstrafbehörde nicht mehr; für einen einzelnen Beleg und für Aufnahmen öffentlicher Kameras genügt er weiter. -/
theorem datentraeger_regeln_beispiele :
    regeln .alle .datentraeger = .paragraph92b ∧ regeln .alle .andererSpeicherort = .paragraph92b ∧ regeln .alle .schonBeschlagnahmt = .paragraph92b ∧ regeln .alle .punktuell = .paragraph89 ∧ regeln .alle .oeffentlicheAufnahme = .paragraph89 ∧
    regeln .nurBegleitregeln .datentraeger = .paragraph89 ∧ regeln .keine .datentraeger = .paragraph89 := by
  decide

/-! ## Anordnung und Zulässigkeit (§ 92b) -/

/-- Worauf sich die Organe stützen. -/
inductive Anordnung where
  /-- Schriftliche Anordnung des Vorsitzenden eines Spruchsenates (Abs 3). -/
  | schriftlich
  /-- Vorerst mündliche Anordnung. `gefahr`: Die Übermittlung der schriftlichen Ausfertigung kann wegen Gefahr im Verzug nicht abgewartet werden (Abs 3). -/
  | muendlich (gefahr : Wertung)
  /-- Keine Anordnung (Abs 5). `nichtEinholbar`: Wegen Gefahr im Verzug ist weder eine schriftliche noch eine mündliche Anordnung zu erlangen; `verlustDroht`: Sonst wäre der Verlust des Datenträgers und der Daten zu befürchten. -/
  | keine (nichtEinholbar verlustDroht : Wertung)
  deriving DecidableEq, Repr

/-- § 92b Abs 3 und 5: Trägt die Anordnung (oder ihr Fehlen) die Beschlagnahme? -/
def anordnungGedeckt : Anordnung → Wertung
  | .schriftlich => .ja
  | .muendlich gefahr => gefahr
  | .keine n v => Wertung.und n v

/-- Alles, was über die Beschlagnahme eines Datenträgers entscheidet. -/
structure Datenfall where
  /-- Sie scheint aus Beweisgründen erforderlich (Abs 1). -/
  erforderlich : Wertung
  /-- Bestimmte Tatsachen lassen Informationen erwarten, die für die Aufklärung eines Finanzvergehens wesentlich sind (Abs 1). -/
  bestimmteTatsachen : Wertung
  /-- Sie ist verhältnismäßig (Abs 4: Die Anordnung muss auch das begründen). -/
  verhaeltnismaessig : Wertung
  anordnung : Anordnung
  /-- Aufnahmen oder Kopien erfüllen den Beweiszweck auch (Abs 7). -/
  kopieGenuegt : Wertung
  /-- Verschwiegenheit und Verteidigung (§ 89 Abs 3 und 4 mit § 92a Abs 1). -/
  schutz : Beschlagnahme.Schutzlage
  deriving DecidableEq, Repr

/-- § 92b Abs 1, 3, 4 und 5, § 89 Abs 3 und 4: Ist die Beschlagnahme rechtmäßig, ohne die spätere Aufhebung nach Abs 7? Gilt, wenn `regeln` auf § 92b führt. -/
def beschlagnahmeRechtmaessig (tag : Datum) (f : Datenfall) : Wertung :=
  Wertung.und f.erforderlich <| Wertung.und f.bestimmteTatsachen <| Wertung.und f.verhaeltnismaessig <| Wertung.und (anordnungGedeckt f.anordnung) (Beschlagnahme.schutzLaesstZu tag f.schutz)

/-- Dazu § 92b Abs 7: Darf die Behörde den Datenträger beschlagnahmen und behalten? Nicht mehr, soweit Aufnahmen oder Kopien den Beweiszweck erfüllen. -/
def datenbeschlagnahme (tag : Datum) (f : Datenfall) : Wertung := Wertung.und (beschlagnahmeRechtmaessig tag f) (Wertung.nicht f.kopieGenuegt)

/-- Musterfall: das Mobiltelefon eines Beschuldigten, mit schriftlicher Anordnung. -/
def musterHandy : Datenfall := ⟨.ja, .ja, .ja, .schriftlich, .nein, Beschlagnahme.musterFrei⟩

/-- **Satz:** Ohne Anordnung ist die Beschlagnahme nur zulässig, wenn auch keine mündliche Anordnung zu erlangen ist und die Daten sonst verloren gingen. -/
theorem ohne_anordnung_nur_bei_verlust (tag : Datum) (f : Datenfall) (n v : Wertung) (h : f.anordnung = .keine n v) (hz : datenbeschlagnahme tag f = .ja) : n = .ja ∧ v = .ja := by
  simp only [datenbeschlagnahme, beschlagnahmeRechtmaessig, h, anordnungGedeckt] at hz
  revert hz
  cases f.erforderlich <;> cases f.bestimmteTatsachen <;> cases f.verhaeltnismaessig <;> cases n <;> cases v <;> cases f.kopieGenuegt <;> cases Beschlagnahme.schutzLaesstZu tag f.schutz <;> decide

/-- Beispiele zu jeder Voraussetzung. -/
theorem finstrg_datenbeschlagnahme_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    datenbeschlagnahme t musterHandy = .ja ∧ datenbeschlagnahme t { musterHandy with erforderlich := .nein } = .nein ∧ datenbeschlagnahme t { musterHandy with bestimmteTatsachen := .nein } = .nein ∧ datenbeschlagnahme t { musterHandy with verhaeltnismaessig := .nein } = .nein ∧ datenbeschlagnahme t { musterHandy with kopieGenuegt := .ja } = .nein ∧ beschlagnahmeRechtmaessig t { musterHandy with kopieGenuegt := .ja } = .ja ∧
    datenbeschlagnahme t { musterHandy with anordnung := .muendlich .ja } = .ja ∧ datenbeschlagnahme t { musterHandy with anordnung := .muendlich .nein } = .nein ∧ datenbeschlagnahme t { musterHandy with anordnung := .keine .ja .ja } = .ja ∧
    datenbeschlagnahme t { musterHandy with anordnung := .keine .ja .nein } = .nein ∧ datenbeschlagnahme t { musterHandy with anordnung := .keine .nein .ja } = .nein ∧ datenbeschlagnahme t { musterHandy with anordnung := .keine .ja .offen } = .offen ∧
    datenbeschlagnahme t { musterHandy with schutz := Beschlagnahme.musterKanzlei } = .nein := by
  decide +kernel

/-- § 92b Abs 5 Satz 2 und Abs 8: Dürfen die Organe sofort auf die Daten zugreifen und sie einsehen? Mit Anordnung, um in deren Rahmen die Daten zu sichern (Abs 8); ohne Anordnung vorläufig „In diesem Fall“, also immer, wenn sie ohne Anordnung beschlagnahmen dürfen (Abs 5). Beides fällt mit
    `anordnungGedeckt` zusammen. -/
def sofortigeEinsicht (f : Datenfall) : Wertung := anordnungGedeckt f.anordnung

/-- **Befund:** Droht der Verlust der Daten, darf die Finanzstrafbehörde ohne Anordnung auch hineinschauen. Die Kriminalpolizei darf im selben Fall (§ 115f Abs 4 Z 1 StPO) nach der Lesart in `StPO.Sicherstellung` nur sicherstellen. -/
theorem einsicht_weiter_als_stpo :
    sofortigeEinsicht { musterHandy with anordnung := .keine .ja .ja } = .ja ∧ sofortigeEinsicht { musterHandy with anordnung := .keine .ja .nein } = .nein ∧ sofortigeEinsicht musterHandy = .ja ∧ StPO.Sicherstellung.einsichtVorlaeufig (some .verlustZuBefuerchten) = false := by
  decide

/-- Was in der Anordnung stehen muss (§ 92b Abs 4 Satz 1). -/
structure Anordnungsinhalt where
  bezeichnungDesVerfahrens : Bool
  nameDesBeschuldigten : Bool
  finanzvergehen : Bool
  /-- Tatsachen, aus denen folgt, dass die Anordnung voraussichtlich erforderlich und verhältnismäßig ist. -/
  tatsachen : Bool
  rechteDesBetroffenen : Bool
  datenkategorienUndInhalte : Bool
  zeitraum : Bool
  deriving DecidableEq, Repr

/-- § 92b Abs 4 Satz 1: Enthält die Anordnung alles, was sie enthalten muss? -/
def anordnungVollstaendig (i : Anordnungsinhalt) : Bool :=
  i.bezeichnungDesVerfahrens && i.nameDesBeschuldigten && i.finanzvergehen && i.tatsachen && i.rechteDesBetroffenen && i.datenkategorienUndInhalte && i.zeitraum

/-- Musterfall: vollständige Anordnung. -/
def musterAnordnung : Anordnungsinhalt := ⟨true, true, true, true, true, true, true⟩

/-- Beispiele: Fehlt ein Bestandteil, ist sie nicht vollständig. -/
theorem finstrg_anordnungsinhalt_beispiele :
    anordnungVollstaendig musterAnordnung = true ∧ anordnungVollstaendig { musterAnordnung with bezeichnungDesVerfahrens := false } = false ∧ anordnungVollstaendig { musterAnordnung with nameDesBeschuldigten := false } = false ∧ anordnungVollstaendig { musterAnordnung with finanzvergehen := false } = false ∧
    anordnungVollstaendig { musterAnordnung with tatsachen := false } = false ∧ anordnungVollstaendig { musterAnordnung with rechteDesBetroffenen := false } = false ∧ anordnungVollstaendig { musterAnordnung with datenkategorienUndInhalte := false } = false ∧ anordnungVollstaendig { musterAnordnung with zeitraum := false } = false := by
  decide

/-! ## Fristen und Folgen (§ 92b Abs 3, 5 und 10) -/

/-- § 92b Abs 3: Nach einer mündlichen Anordnung ist die Kopie „innerhalb der nächsten 24 Stunden zuzustellen“, gerechnet ab der Beschlagnahme. -/
def kopieRechtzeitig (beschlagnahme zustellung : Zeitpunkt) : Bool := StGG.Hausrecht.zustellfrist.haelt beschlagnahme zustellung

/-- § 92b Abs 5: letzter Tag für den Bericht an den Vorsitzenden nach einer Beschlagnahme ohne Anordnung: „längstens jedoch binnen 14 Tagen“, nach § 108 BAO (§ 56 Abs 2; ein freier Tag am Ende verschiebt). Zu berichten ist „ohne unnötigen Aufschub“, also meist früher. -/
def berichtSpaetestens (k : AVG.Fristen.Kalender) (beschlagnahme : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.tage 14) beschlagnahme)

/-- Beispiele: Beschlagnahme am Montag, 2. März 2026, um 10 Uhr: Kopie bis Dienstag 10 Uhr, Bericht bis Montag, 16. März. Bei Beschlagnahme am 7. März endet die Frist am Samstag, 21. März, also am Montag, 23. März. -/
theorem finstrg_datenfristen_beispiele :
    kopieRechtzeitig (.um ⟨2026, 3, 2⟩ 10 0) (.um ⟨2026, 3, 3⟩ 10 0) = true ∧ kopieRechtzeitig (.um ⟨2026, 3, 2⟩ 10 0) (.um ⟨2026, 3, 3⟩ 10 1) = false ∧
    berichtSpaetestens AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 16⟩ ∧ berichtSpaetestens AVG.Fristen.kalender2026 ⟨2026, 3, 7⟩ = ⟨2026, 3, 23⟩ := by
  decide +kernel

/-- Was der Vorsitzende nach dem Bericht zu tun hat (§ 92b Abs 5). -/
inductive NachBericht where
  | nachtraeglicheAnordnung
  | aufhebung
  | offen
  deriving DecidableEq, Repr

/-- § 92b Abs 5: Der Vorsitzende ordnet nachträglich an, wenn die Voraussetzungen vorlagen und noch vorliegen, sonst hebt er auf. -/
def nachBericht (lagenVor bestehenNoch : Wertung) : NachBericht :=
  match Wertung.und lagenVor bestehenNoch with
  | .ja => .nachtraeglicheAnordnung
  | .nein => .aufhebung
  | .offen => .offen

/-- Beispiele zum Bericht. -/
theorem finstrg_nach_bericht_beispiele :
    nachBericht .ja .ja = .nachtraeglicheAnordnung ∧ nachBericht .nein .ja = .aufhebung ∧ nachBericht .ja .nein = .aufhebung ∧ nachBericht .ja .offen = .offen := by
  decide

/-- § 92b Abs 10 Satz 2: Sind alle Ergebnisse für das Finanzstrafverfahren zu vernichten? Nur wenn einer Beschwerde Folge gegeben wird, weil kein Verdacht vorgelegen ist. -/
def ergebnisseZuVernichten (beschwerdeErfolgreich keinVerdachtFestgestellt : Bool) : Bool := beschwerdeErfolgreich && keinVerdachtFestgestellt

/-- Umstände der Löschung nach dem Ende des Verfahrens (§ 92d Abs 3). -/
structure Loeschlage where
  /-- Das Verfahren ist rechtskräftig beendet. -/
  rechtskraeftigBeendet : Bool
  /-- Die Daten finden in einem anderen, bereits anhängigen Strafverfahren Verwendung. -/
  inAnderemVerfahren : Bool
  /-- Die Frist für Beschwerde an den Verfassungsgerichtshof oder Revision an den Verwaltungsgerichtshof läuft noch, im Finanzstrafverfahren oder im Abgaben- oder Monopolverfahren dazu. -/
  hoechstgerichtsfristLaeuft : Bool
  /-- Eine solche Beschwerde oder Revision ist noch nicht erledigt. -/
  hoechstgerichtAnhaengig : Bool
  deriving DecidableEq, Repr

/-- § 92d Abs 3: Muss die Finanzstrafbehörde Originalsicherung, Arbeitskopie und Ergebnis jetzt löschen? -/
def jetztZuLoeschen (l : Loeschlage) : Bool := l.rechtskraeftigBeendet && !l.inAnderemVerfahren && !l.hoechstgerichtsfristLaeuft && !l.hoechstgerichtAnhaengig

/-- Musterfall: Das Verfahren und alle Fristen sind vorbei. -/
def musterLoeschung : Loeschlage := ⟨true, false, false, false⟩

/-- Beispiele zu Vernichtung und Löschung. -/
theorem finstrg_loeschung_beispiele :
    ergebnisseZuVernichten true true = true ∧ ergebnisseZuVernichten true false = false ∧ ergebnisseZuVernichten false true = false ∧ jetztZuLoeschen musterLoeschung = true ∧ jetztZuLoeschen { musterLoeschung with rechtskraeftigBeendet := false } = false ∧
    jetztZuLoeschen { musterLoeschung with inAnderemVerfahren := true } = false ∧ jetztZuLoeschen { musterLoeschung with hoechstgerichtsfristLaeuft := true } = false ∧ jetztZuLoeschen { musterLoeschung with hoechstgerichtAnhaengig := true } = false := by
  decide

/-! ## Auswertung (§§ 92e, 92f) -/

/-- Wer ein Recht zur Auswertung geltend macht. -/
inductive Person where
  /-- Beschuldigter, dessen Datenträger beschlagnahmt wurde. -/
  | beschuldigterMitDatentraeger
  /-- Beschuldigter, wenn der Datenträger einem anderen gehört. -/
  | andererBeschuldigter
  /-- Wer von der Auswertung betroffen ist, etwa ein Gesprächspartner. -/
  | betroffener
  /-- Der Rechtsschutzbeauftragte. -/
  | rechtsschutzbeauftragter
  /-- Jeder andere. -/
  | dritter
  deriving DecidableEq, Repr

/-- Rechte bei der Auswertung. -/
inductive Recht where
  /-- Weitere Suchbegriffe beantragen (§ 92e Abs 2). -/
  | weitereSuchparameter
  /-- Den ganzen aufbereiteten Datenbestand einsehen (§ 92e Abs 2, § 92h Abs 6). -/
  | aufbereitungEinsehen
  /-- Weitere Ergebnisse zu den Akten nehmen lassen (§ 92e Abs 3). -/
  | weitereErgebnisseZumAkt
  /-- Das Ergebnis der Auswertung einsehen, soweit es die eigenen Daten betrifft (§ 92e Abs 4). -/
  | eigeneDatenEinsehen
  /-- Die Vernichtung bedeutungsloser oder unverwertbarer Daten beantragen (§ 92e Abs 5, § 92h Abs 5). -/
  | vernichtungBeantragen
  /-- Beschwerde an das Bundesfinanzgericht gegen Anordnung und Durchführung (§ 92b Abs 9, § 92h Abs 4). -/
  | beschwerde
  deriving DecidableEq, Repr

/-- §§ 92b Abs 9, 92e, 92h: Nennt das Gesetz dieses Recht für diese Person? `true` heißt: Es ist ihr hier eingeräumt. `false` heißt: hier nicht; die Akteneinsicht nach § 79 bleibt davon unberührt. Beim Betroffenen ist angenommen, dass der Datenträger nicht ihm abgenommen wurde. -/
def hatRecht : Person → Recht → Bool
  | .beschuldigterMitDatentraeger, _ => true
  | .andererBeschuldigter, .aufbereitungEinsehen => false
  | .andererBeschuldigter, _ => true
  | .betroffener, .eigeneDatenEinsehen | .betroffener, .vernichtungBeantragen => true
  | .betroffener, _ => false
  | .rechtsschutzbeauftragter, .aufbereitungEinsehen | .rechtsschutzbeauftragter, .vernichtungBeantragen | .rechtsschutzbeauftragter, .beschwerde => true
  | .rechtsschutzbeauftragter, _ => false
  | .dritter, _ => false

/-- **Befund:** Den ganzen aufbereiteten Datenbestand sieht außer dem Rechtsschutzbeauftragten nur der Beschuldigte, dem das Gerät abgenommen wurde; ein Mitbeschuldigter kann aber Suchbegriffe und die Vernichtung verlangen. Der Betroffene sieht nur, was ihn betrifft. -/
theorem finstrg_auswertung_rechte :
    hatRecht .beschuldigterMitDatentraeger .aufbereitungEinsehen = true ∧ hatRecht .beschuldigterMitDatentraeger .weitereSuchparameter = true ∧ hatRecht .andererBeschuldigter .aufbereitungEinsehen = false ∧ hatRecht .andererBeschuldigter .weitereSuchparameter = true ∧
    hatRecht .andererBeschuldigter .weitereErgebnisseZumAkt = true ∧ hatRecht .andererBeschuldigter .beschwerde = true ∧ hatRecht .betroffener .eigeneDatenEinsehen = true ∧ hatRecht .betroffener .vernichtungBeantragen = true ∧ hatRecht .betroffener .aufbereitungEinsehen = false ∧ hatRecht .betroffener .weitereSuchparameter = false ∧
    hatRecht .betroffener .beschwerde = false ∧ hatRecht .rechtsschutzbeauftragter .beschwerde = true ∧ hatRecht .rechtsschutzbeauftragter .vernichtungBeantragen = true ∧ hatRecht .rechtsschutzbeauftragter .aufbereitungEinsehen = true ∧ hatRecht .rechtsschutzbeauftragter .weitereSuchparameter = false ∧
    hatRecht .dritter .aufbereitungEinsehen = false := by
  decide

/-- § 92e Abs 4: Muss die Behörde den Betroffenen über seine Rechte informieren? Ja, wenn seine Identität bekannt oder ohne besonderen Aufwand feststellbar ist. Ausgenommen ist, wer nur in Büchern steht, die nach Abgaben- oder Monopolrecht zu führen sind, wenn die Verständigung besonderen Aufwand verlangt. -/
def zuInformieren (bekannt : Bool) (ohneAufwandFeststellbar : Wertung) (nurAusPflichtbuechern : Bool) (verstaendigungAufwendig : Wertung) : Wertung :=
  Wertung.und (Wertung.oder (Wertung.ofBool bekannt) ohneAufwandFeststellbar) (Wertung.nicht (Wertung.und (Wertung.ofBool nurAusPflichtbuechern) verstaendigungAufwendig))

/-- Beispiele zur Information. -/
theorem finstrg_information_beispiele :
    zuInformieren true .nein false .ja = .ja ∧ zuInformieren false .ja false .nein = .ja ∧ zuInformieren false .nein false .nein = .nein ∧ zuInformieren true .nein true .ja = .nein ∧ zuInformieren true .nein true .nein = .ja ∧ zuInformieren false .offen false .nein = .offen := by
  decide

/-- § 92f Abs 1: Dürfen die Ergebnisse der Auswertung als Beweis dienen? Nur, wenn die Maßnahme „rechtmäßig angeordnet“ wurde. Bei einer Beschlagnahme ohne Anordnung gehört die nachträgliche dazu; hat der Vorsitzende aufgehoben, obwohl die Voraussetzungen anfangs vorlagen, ist es `offen`.
    `anderesVerbot`: Ein Verwertungsverbot nach § 98 Abs 4 steht entgegen. -/
def alsBeweisVerwertbar (tag : Datum) (f : Datenfall) (nachher : NachBericht) (anderesVerbot : Wertung) : Wertung :=
  let nachtrag : Wertung := match f.anordnung, nachher with
    | .keine _ _, .aufhebung | .keine _ _, .offen => .offen
    | _, _ => .ja
  Wertung.und (beschlagnahmeRechtmaessig tag f) (Wertung.und nachtrag (Wertung.nicht anderesVerbot))

/-- Beispiele zur Verwertung: Dass das Gerät zurückzugeben ist, sobald eine Kopie genügt, nimmt den Daten nichts von ihrem Beweiswert. Das Handy, das ohne Anordnung und ohne drohenden Verlust weggenommen wurde, liefert keinen Beweis. -/
theorem finstrg_datenbeweis_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    alsBeweisVerwertbar t musterHandy .offen .nein = .ja ∧ alsBeweisVerwertbar t { musterHandy with anordnung := .keine .ja .nein } .nachtraeglicheAnordnung .nein = .nein ∧ alsBeweisVerwertbar t { musterHandy with anordnung := .keine .ja .ja } .nachtraeglicheAnordnung .nein = .ja ∧
    alsBeweisVerwertbar t { musterHandy with anordnung := .keine .ja .ja } .aufhebung .nein = .offen ∧ alsBeweisVerwertbar t { musterHandy with anordnung := .keine .ja .ja } .offen .nein = .offen ∧ alsBeweisVerwertbar t musterHandy .offen .ja = .nein ∧ alsBeweisVerwertbar t { musterHandy with kopieGenuegt := .ja } .offen .nein = .ja := by
  decide +kernel

/-! ## Zugriff auf die Sicherung und Kontrolle (§§ 92b Abs 6, 92g, 92h) -/

/-- Warum jemand auf Originalsicherung oder Arbeitskopie zugreifen will. -/
inductive Zugriffsgrund where
  /-- Gefahr im Verzug ohne Anordnung (§ 92b Abs 5). -/
  | gefahrImVerzug
  /-- Neuerliche Anordnung des Vorsitzenden, weil ein weiterer Zugriff erforderlich ist (§ 92b Abs 6). -/
  | neuerlicheAnordnung
  /-- Etwas anderes. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 92g mit § 92b Abs 6: Ist der Zugriff auf Originalsicherung oder Arbeitskopie nach der Aufbereitung erlaubt? § 92g nennt nur den Fall des § 92b Abs 5; das Modell liest die neuerliche Anordnung nach Abs 6 mit, weil sie gerade diesen Zugriff regelt. -/
def zugriffErlaubt : Zugriffsgrund → Bool
  | .gefahrImVerzug | .neuerlicheAnordnung => true
  | .sonst => false

/-- Gegenlesart: § 92g beim Wort genommen. Dann liefe § 92b Abs 6 leer. -/
def zugriffErlaubtWortlaut : Zugriffsgrund → Bool
  | .gefahrImVerzug => true
  | .neuerlicheAnordnung | .sonst => false

/-- Wo sich die Lesarten trennen. -/
theorem datentraeger_zugriff_lesarten :
    zugriffErlaubt .neuerlicheAnordnung = true ∧ zugriffErlaubtWortlaut .neuerlicheAnordnung = false ∧ zugriffErlaubt .gefahrImVerzug = zugriffErlaubtWortlaut .gefahrImVerzug ∧ zugriffErlaubt .sonst = zugriffErlaubtWortlaut .sonst := by
  decide

/-- Was der Rechtsschutzbeauftragte nach einer Anordnung bekommt (§ 92h Abs 1). -/
inductive Meldung where
  /-- Die Anordnung. -/
  | anordnung
  /-- Die Anordnung und zugleich Kopien aller Aktenstücke zu den Gründen. -/
  | anordnungUndAkten
  deriving DecidableEq, Repr

/-- § 92h Abs 1: Was ist dem Rechtsschutzbeauftragten zu übermitteln? Die Akten dazu, wenn der Betroffene nach § 103 lit b nicht als Zeuge vernommen werden darf oder nach § 104 Abs 1 lit d oder Abs 2 die Aussage verweigern kann (vor allem Berufsgeheimnisträger). -/
def meldungAnRechtsschutzbeauftragten (vernehmungsverbot aussageverweigerungsrecht : Bool) : Meldung := if vernehmungsverbot || aussageverweigerungsrecht then .anordnungUndAkten else .anordnung

/-- Beispiele zur Meldung. -/
theorem finstrg_rsb_meldung_beispiele :
    meldungAnRechtsschutzbeauftragten false false = .anordnung ∧ meldungAnRechtsschutzbeauftragten true false = .anordnungUndAkten ∧ meldungAnRechtsschutzbeauftragten false true = .anordnungUndAkten := by
  decide

end AustrianLawLean.FinStrG.Datentraeger

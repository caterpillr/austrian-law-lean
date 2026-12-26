import AustrianLawLean.SpaltG.Spaltungsplan
import AustrianLawLean.UmwG.Ablauf
import AustrianLawLean.JN.Firmenbuchgericht
import AustrianLawLean.GmbHG.Stammeinlagen61

/-!
# Spaltung: Anmeldung und Eintragung (§§ 12 bis 14 und 16 SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 12 (`NOR40195759`), § 13 (`NOR40130171`), § 14 (`NOR40070280`), § 16 (`NOR12038585`).

* **Anmelden** müssen alle Vorstandsmitglieder, auch die der neuen Gesellschaften. Bei der GmbH ist das die Geschäftsführung.
* **Erst mit der Eintragung** geht das Vermögen über, und zwar von selbst und so, wie es der Plan verteilt. Miete, Verträge und Prozesse wandern mit.
* **Danach gibt es kein Zurück.** Auch wer eine Klage gegen den Beschluss gewinnt, macht die Spaltung nicht rückgängig. Er kann Schadenersatz verlangen.
* **Sie wissen nicht, wer jetzt zuständig ist?** Dann können Sie an jede der Gesellschaften zahlen oder ihr kündigen, und jede muss Ihnen Auskunft geben.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0112576** (2 Ob 237/99p, zuletzt 7 Ob 199/25b): Das Vermögen geht von selbst über. Der Vermieter muss nicht zustimmen.
* **OGH RS0053149** (3 Ob 35/95, zuletzt 17 Ob 15/25t): Auch in einen laufenden Prozess tritt die neue Gesellschaft ein. Wer klagt, kann das Verfahren auch gegen beide führen.
* **OGH RS0033039** (5 Ob 2/95, zum Gesetz von 1993): Die Spaltung löst kein Vorkaufsrecht aus. Es bleibt bestehen.
* **OGH RS0119152** (4 Ob 85/04k): Eine Spaltung ist auch nach einer erfolgreichen Anfechtung »unumkehrbar«.
* **OGH RS0127725** (6 Ob 246/11m): Der Spaltungsplan allein zeigt Außenstehenden oft nicht, wem was gehört. Deshalb gibt es das Recht auf Auskunft.

* **OGH RS0119155** (4 Ob 85/04k, zuletzt 6 Ob 197/18s): Wer durch die Spaltung seine Beteiligung an der abspaltenden AG verliert, kann eine frühere Klage gegen andere Beschlüsse dieser AG nicht weiterführen, wenn die Beschlüsse seine Stellung nicht verschlechtern. `umstellen` betrifft nur Klagen gegen den Spaltungsbeschluss selbst.
* **OGH RS0129550** (2 Ob 233/13y): Die Vollmacht eines Rechtsanwalts, die zum übertragenen Vermögen gehört, geht auf die neue Gesellschaft über. Sie erlischt nicht.
* **VwGH Ro 2025/07/0002** (22. April 2026): Auch behördliche Bewilligungen und Pflichten gehen mit über, hier ein persönliches Recht zur Wassernutzung. Anders ist es, wenn das Gesetz über die Bewilligung etwas anderes sagt oder sie untrennbar an der Person hängt.
* **VwGH 2011/07/0221** (22. März 2012): Auch die Pflicht, eine Anlage instand zu halten, geht über. Es ist gleich, ob die alte Gesellschaft weiter besteht.
* **VwGH 2004/16/0164** (30. September 2004) und **98/16/0121** (1. September 1999): Bescheide sind ab der Eintragung an die Gesellschaft zu richten, der die Sache zugeordnet ist.

## Befunde

* **Auch der Formfehler verschwindet** (`spaltg_wirkungen`): War der Beschluss nicht notariell beurkundet, heilt ihn die Eintragung.
* **Bei einer Aufspaltung ist die alte Gesellschaft weg** (`spaltg_beklagte`): Wer noch anfechten will, muss die neuen Gesellschaften klagen.

## Auslegung

* **§ 12 Abs 2:** Die Erklärung gibt wie bei der Umwandlung der Vorstand oder die Geschäftsführung ab. Der Monat rechnet sich gleich (`UmwG.Ablauf.klagefreiErklaerung`).
* **§ 12 Abs 3:** Ob die Wirkungen einem Ende der Börsenotierung vergleichbar sind, ist eine Wertung.
* **§ 13 Z 3:** Bericht und Prüfungsbericht sind nur beizulegen, wenn sie zu erstellen waren (`SpaltG.Vorbereitung`).
* **§ 14 Abs 3 Satz 2:** Der Satz sagt nur, wer nach der Eintragung zu klagen ist. Für die Zeit davor ist das Ergebnis `nichtGeregelt`.
* **§ 14 Abs 4 und 5:** Ob jemand die Zuordnung schon kennt, ist eine Wertung. An die richtige Gesellschaft kann man immer zahlen.

## Zeitlicher Bereich

`klagefrei` rechnet für Beschlüsse ab 1. August 2009, `anmeldbarBoerse` für Anmeldungen ab 3. Jänner 2018, `eintragungsgericht` ab 1. April 2009; davor kein Ergebnis oder `offen`. Die Klagefrist rechnet im Frühjahr 2020 mit der Hemmung des § 2 1. COVID-19-JuBG. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p16/abs2/satz3: Eid darüber, dass die Auskunft richtig und vollständig ist.
* Welche Urkunden das Gründungsrecht noch verlangt; das Angebot nach dem Übernahmegesetz; das Vorgehen des Gerichts nach § 19 FBG; wie hoch ein Schaden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 bis 14, 16 SpaltG, OGH RS0112576, RS0053149, RS0119152, RS0127725 (Anmeldung durch alle Vorstände, Klagemonat, Angebot bei Ende der Börsenotierung, Beilagen, Wirkungen der Eintragung, Klagen nach der Eintragung, Zahlung an jede Gesellschaft, Auskunft) | `spaltg_anmeldung`, `spaltg_klagefrei`, `spaltg_boerse`, `spaltg_beilagen`, `spaltg_gerichtsakte`, `spaltg_wirkungen`, `spaltg_beklagte`, `spaltg_schadenersatz`, `spaltg_zahlen_an_jede`, `spaltg_umtausch`, `spaltg_auskunft`

namespace AustrianLawLean.SpaltG.Eintragung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.VerschmelzungEintragung223 (Klagestand225 Angebot225 Umtauschregel225a)
open AustrianLawLean.SpaltG.Spaltungsplan (Art)

/-! ## Anmeldung (§ 12) -/

/-- **§ 12 Abs 1:** Ist die Anmeldung vollständig? Alle Vorstandsmitglieder aller Gesellschaften melden an, mit einer Ausfertigung für jede neue Gesellschaft (mindestens eine).
    * @key p12/abs1/satz1
    * @key p12/abs1/satz2 -/
def anmeldungVollstaendig (alleDerUebertragenden alleDerNeuen : Bool) (neueGesellschaften ausfertigungen : Nat) : Bool :=
  alleDerUebertragenden && alleDerNeuen && decide (1 ≤ neueGesellschaften) && decide (neueGesellschaften ≤ ausfertigungen)

/-- **§ 12 Abs 2 Satz 1:** Kann der Vorstand am Tag `tag` erklären, dass keine Klage gegen den Beschluss offen ist? Beschluss vor August 2009: kein Ergebnis.
    * @key p12/abs2/satz1 -/
def klagefrei (k : Fristkalender) (beschluss tag : KalenderTag) (klage : Klagestand225) (alleVerzichtenNotariell : Bool) : Option Wertung :=
  UmwG.Ablauf.klagefreiErklaerung k beschluss tag klage alleVerzichtenNotariell

/-- **§ 12 Abs 2 Satz 2:** Muss das Gericht nach § 19 FBG vorgehen, also etwa das Verfahren unterbrechen? Ja, wenn die Erklärung fehlt.
    * @key p12/abs2/satz2 -/
def vorgehen19 (erklaerungVorlegbar : Wertung) : Ausgang := UmwG.Ablauf.vorgehen19 erklaerungVorlegbar

/-- **§ 12 Abs 3:** Darf die Spaltung einer im Inland börsenotierten Gesellschaft angemeldet werden? `endet`: Die Notierung endet oder die Folgen sind vergleichbar. Nur bei der Spaltung zur Aufnahme (`zurAufnahme`) genügt statt des Angebots ein gleichwertiger Handel der neuen Anteile im EWR. `ausgeschlossen`: noch nicht. `nichtGeregelt`: Diese Regel steht der Anmeldung nicht entgegen. Anmeldung vor dem 3. Jänner 2018: kein Ergebnis.
    * @key p12/abs3/satz1
    * @key p12/abs3/satz2 -/
def anmeldbarBoerse (anmeldung : KalenderTag) (boersenotiert : Bool) (endet : Wertung) (angebot : Option Angebot225) (zurAufnahme : Bool) (gewaehrleisteterHandel : Wertung) : Option Ausgang :=
  let handel := if zurAufnahme then gewaehrleisteterHandel else .nein
  let mitAngebot := AktG.VerschmelzungEintragung223.anmeldbar225Abs2a anmeldung boersenotiert angebot handel
  mitAngebot.map fun a => match endet with
    | .ja => a
    | .nein => .nichtGeregelt
    | .offen => if a = .ausgeschlossen then .offen else a

/-! ## Beilagen (§ 13) -/

/-- Beilagen der Anmeldung (§ 13 Z 1 bis 8). -/
inductive Beilage where
  /-- Z 1. -/
  | niederschriftMitPlan
  /-- Z 2: Zustimmungen einzelner Gesellschafter. -/
  | zustimmungen
  /-- Z 3. -/
  | spaltungsbericht
  /-- Z 3. -/
  | pruefungsbericht
  /-- Z 4. -/
  | gruendungsurkunden
  /-- Z 5: Genehmigung einer Behörde. -/
  | genehmigung
  /-- Z 6. -/
  | nachweisVeroeffentlichung
  /-- Z 7: beglaubigte Erklärung eines Dritten, der eine Zuzahlung oder eine Barabfindung anbietet. -/
  | erklaerungDritter
  /-- Z 8: Sicherheit für die Barabfindung. -/
  | nachweisSicherheit
  deriving DecidableEq, Repr

/-- Was in diesem Fall gebraucht wird. -/
structure Bedarf where
  zustimmungen : Bool
  bericht : Bool
  pruefung : Bool
  genehmigung : Bool
  /-- Ein Dritter bietet eine Zuzahlung oder eine Barabfindung an (§ 2 Abs 3). -/
  dritterZahltOderFindetAb : Bool
  barabfindung : Bool
  deriving DecidableEq, Repr

/-- **§ 13:** Welche Beilagen braucht die Anmeldung? Alle in Urschrift, Ausfertigung oder beglaubigter Abschrift.
    * @key p13/t1/satz1
    * @key p13/z1
    * @key p13/z2
    * @key p13/z3
    * @key p13/z4
    * @key p13/z5
    * @key p13/z6
    * @key p13/z7
    * @key p13/z8 -/
def beilagen (b : Bedarf) : List Beilage :=
  [Beilage.niederschriftMitPlan, .zustimmungen, .spaltungsbericht, .pruefungsbericht, .gruendungsurkunden, .genehmigung, .nachweisVeroeffentlichung, .erklaerungDritter, .nachweisSicherheit].filter fun
    | .zustimmungen => b.zustimmungen
    | .spaltungsbericht => b.bericht
    | .pruefungsbericht => b.pruefung
    | .genehmigung => b.genehmigung
    | .erklaerungDritter => b.dritterZahltOderFindetAb
    | .nachweisSicherheit => b.barabfindung
    | .niederschriftMitPlan | .gruendungsurkunden | .nachweisVeroeffentlichung => true

/-! ## Eintragung (§ 14 Abs 1) -/

/-- **§ 14 Abs 1 mit § 120 Abs 6 JN:** Welches Gericht trägt die neuen Gesellschaften ein? Das am Sitz der übertragenden Gesellschaft (Sprengelnummer). -/
def eintragungsgericht (am : Datum) (uebertragende : Nat) : JN.Firmenbuchgericht.Ort120 :=
  JN.Firmenbuchgericht.eintragungsgericht am .neueGesellschaftDurchSpaltung ⟨none, [], none, some uebertragende, none⟩

/-- Was zur Eintragung gehört. -/
inductive Gerichtsakt where
  /-- Passt die Firma der neuen Gesellschaft an ihren Ort (§ 30 UGB)? -/
  | firmaPruefen
  /-- Spaltung und neue Gesellschaften gleichzeitig eintragen. -/
  | gleichzeitigEintragen
  /-- Vermerk, dass die neue Gesellschaft aus einer Spaltung stammt. -/
  | herkunftVermerken
  /-- Hinweis auf Erlöschen oder geänderte Satzung (Abs 2 Z 2 Satz 2). -/
  | folgeVermerken
  /-- Eintragung dem Gericht am Sitz der neuen Gesellschaft mitteilen, mit Akt und Urkunden. -/
  | mitteilungMitAkt
  /-- Dieses andere Gericht trägt ein, dass die Zuständigkeit für die erste Eintragung beendet ist. -/
  | zustaendigkeitBeendet
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1 und Abs 2 Z 2 Satz 2:** Was ist zu tun? `andererSprengel`: Die neue Gesellschaft hat ihren Sitz bei einem anderen Gericht.
    * @key p14/abs1/satz1
    * @key p14/abs1/satz2
    * @key p14/abs1/satz3
    * @key p14/abs1/satz4
    * @key p14/abs1/satz5
    * @key p14/abs1/satz6
    * @key p14/abs2/z2/satz2 -/
def gerichtsakte (andererSprengel : Bool) : List Gerichtsakt :=
  [.firmaPruefen, .gleichzeitigEintragen, .herkunftVermerken, .folgeVermerken] ++ (if andererSprengel then [.mitteilungMitAkt, .zustaendigkeitBeendet] else [])

/-! ## Wirkungen (§ 14 Abs 2 und 3) -/

/-- Was mit der Eintragung eintreten kann. -/
inductive Wirkung where
  /-- Z 1: Das Vermögen geht über, wie der Plan es verteilt. -/
  | vermoegenGehtUeber
  /-- Z 2: Die alte Gesellschaft erlischt. -/
  | alteErlischt
  /-- Z 2: Ihre geänderte Satzung gilt. -/
  | satzungGeaendert
  /-- Z 3: Die Gesellschafter bekommen die neuen Anteile. -/
  | anteileErworben
  /-- Z 3: Pfandrechte und andere Rechte Dritter bestehen an den neuen Anteilen weiter. -/
  | rechteDritterWandern
  /-- Z 4: Die fehlende notarielle Beurkundung des Beschlusses schadet nicht mehr. -/
  | formfehlerGeheilt
  deriving DecidableEq, Repr

/-- **§ 14 Abs 2:** Ist die Wirkung am Tag `tag` eingetreten? Nie vor der Eintragung; die alte Gesellschaft erlischt nur bei der Aufspaltung.
    * @key p14/abs2/satz1
    * @key p14/abs2/z1
    * @key p14/abs2/z2/satz1
    * @key p14/abs2/z3/satz1
    * @key p14/abs2/z3/satz2
    * @key p14/abs2/z4 -/
def eingetreten (art : Art) (eintragung : Option KalenderTag) (tag : KalenderTag) (w : Wirkung) : Bool :=
  eintragung.any (fun e => Datum.le e.1 tag.1) && (match w with
    | .alteErlischt => art == .aufspaltung
    | .satzungGeaendert => art == .abspaltung
    | _ => true)

/-- **§ 14 Abs 3 Satz 1, OGH RS0119152:** Kann die Spaltung wegen eines Mangels rückgängig gemacht werden? Nach der Eintragung nicht mehr. Für die Zeit davor sagt diese Stelle nichts.
    * @key p14/abs3/satz1 -/
def rueckgaengig (eingetragen : Bool) : Ausgang := if eingetragen then .ausgeschlossen else .nichtGeregelt

/-- Wer geklagt werden soll. -/
inductive Beklagte where
  | uebertragende
  | neue
  deriving DecidableEq, Repr

/-- **§ 14 Abs 3 Satz 2:** Muss sich die Anfechtungsklage nach der Eintragung gegen diese Gesellschaft richten?
    * @key p14/abs3/satz2 -/
def zuKlagen (art : Art) (eingetragen : Bool) (b : Beklagte) : Ausgang :=
  if !eingetragen then .nichtGeregelt
  else match b, art with
    | .neue, _ => .besteht
    | .uebertragende, .abspaltung => .besteht
    | .uebertragende, .aufspaltung => .ausgeschlossen

/-- **§ 14 Abs 3 Satz 3:** Kann die klagende Person ihre Klage gegen den Beschluss auf Schadenersatz oder auf die Prozesskosten umstellen, ohne dass die Regeln für eine Klagsänderung (§ 235 ZPO) erfüllt sind?
    * @key p14/abs3/satz3 -/
def umstellen (klageGegenBeschluss eingetragen : Bool) : Ausgang := if klageGegenBeschluss && eingetragen then .besteht else .nichtGeregelt

/-! ## Wer nicht weiß, wer zuständig ist (§ 14 Abs 4 und 5, § 16) -/

/-- **§ 14 Abs 4 und 5:** Zählt die Zahlung oder Erklärung, etwa eine Kündigung, gegenüber dieser beteiligten Gesellschaft? `richtige`: Ihr ist die Schuld oder Forderung zugeordnet. `bekannt`: Man wusste schon, welche die richtige ist.
    * @key p14/abs4
    * @key p14/abs5 -/
def wirksamGegenueber (richtige : Bool) (bekannt : Wertung) : Ausgang :=
  if richtige then .besteht else GmbHG.Stammeinlagen61.ausWertung61 (Wertung.nicht bekannt)

/-- **§ 14 Abs 6:** Welche Regeln gelten für den Umtausch der Aktien? Wie bei der Verschmelzung. Das Gericht muss nichts genehmigen.
    * @key p14/abs6 -/
def umtausch (tag : Datum) (zusammenlegung : Bool) (r : Umtauschregel225a) : Option Ausgang := AktG.VerschmelzungEintragung223.umtausch225a tag zusammenlegung r

/-- **§ 16 Abs 1 und Abs 2 Satz 1:** Muss diese Gesellschaft sagen, wem welcher Teil des Vermögens zugeordnet ist? Es genügt, ein rechtliches Interesse glaubhaft zu machen.
    * @key p16/abs1
    * @key p16/abs2/satz1 -/
def auskunft (beteiligt : Bool) (interesseGlaubhaft : Wertung) : Ausgang := if beteiligt then GmbHG.Stammeinlagen61.ausWertung61 interesseGlaubhaft else .nichtGeregelt

/-- Wer in die Bücher schauen soll. -/
inductive Einsicht where
  | partei
  /-- `verschwiegen`: Die sachverständige Person ist beruflich zur Verschwiegenheit verpflichtet. -/
  | sachverstaendig (verschwiegen : Bool)
  deriving DecidableEq, Repr

/-- **§ 16 Abs 2 Satz 2:** Kann das Gericht diese Einsicht in die Bücher anordnen?
    * @key p16/abs2/satz2 -/
def einsichtAnordnen : Einsicht → Ausgang
  | .partei => .besteht
  | .sachverstaendig v => if v then .besteht else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- **§ 12 Abs 1:** Entstehen zwei neue Gesellschaften, braucht es zwei Ausfertigungen und jede Unterschrift. -/
theorem spaltg_anmeldung :
    anmeldungVollstaendig true true 2 2 = true ∧ anmeldungVollstaendig true true 2 1 = false ∧ anmeldungVollstaendig true false 2 2 = false ∧ anmeldungVollstaendig false true 2 2 = false ∧ anmeldungVollstaendig true true 0 0 = false ∧ anmeldungVollstaendig true true 1 1 = true := by
  decide

/-- **§ 12 Abs 2:** Beschluss am 2. März 2026: Ohne Klage kann der Vorstand die Erklärung ab 3. April 2026 sicher abgeben, bei Verzicht aller sofort. Fehlt sie, geht das Gericht nach § 19 FBG vor. -/
theorem spaltg_klagefrei :
    klagefrei (argKalender .offen) (kt 2026 3 2) (kt 2026 4 2) .keine false = some .nein ∧ klagefrei (argKalender .offen) (kt 2026 3 2) (kt 2026 4 3) .keine false = some .ja ∧
    klagefrei (argKalender .offen) (kt 2026 3 2) (kt 2026 3 2) .keine true = some .ja ∧ klagefrei (argKalender .offen) (kt 2026 3 2) (kt 2026 5 4) (.anhaengig (kt 2026 3 20)) false = some .nein ∧
    klagefrei (argKalender .offen) (kt 2026 3 2) (kt 2026 3 25) .zurueckgezogen false = some .nein ∧ klagefrei (argKalender .offen) (kt 2026 3 2) (kt 2026 4 3) .zurueckgezogen false = some .ja ∧ vorgehen19 .nein = .besteht ∧ vorgehen19 .ja = .nichtGeregelt := by
  decide +kernel

/-- **§ 12 Abs 3:** Endet die Notierung, braucht es ein Angebot. Ein gleichwertiger Handel im EWR hilft nur bei der Spaltung zur Aufnahme. -/
theorem spaltg_boerse :
    anmeldbarBoerse (kt 2026 6 1) true .ja none false .ja = some .ausgeschlossen ∧ anmeldbarBoerse (kt 2026 6 1) true .ja none true .ja = some .nichtGeregelt ∧
    anmeldbarBoerse (kt 2026 6 1) true .ja (some ⟨kt 2025 12 1, false⟩) false .nein = some .nichtGeregelt ∧ anmeldbarBoerse (kt 2026 6 1) true .ja (some ⟨kt 2025 11 30, false⟩) false .nein = some .ausgeschlossen ∧
    anmeldbarBoerse (kt 2026 6 1) true .ja (some ⟨kt 2025 11 30, true⟩) false .nein = some .nichtGeregelt ∧ anmeldbarBoerse (kt 2026 6 1) true .offen none false .nein = some .offen ∧
    anmeldbarBoerse (kt 2026 6 1) true .offen (some ⟨kt 2026 5 4, true⟩) false .nein = some .nichtGeregelt ∧ anmeldbarBoerse (kt 2026 6 1) true .nein none false .nein = some .nichtGeregelt ∧
    anmeldbarBoerse (kt 2026 6 1) false .ja none false .nein = some .nichtGeregelt ∧ anmeldbarBoerse (kt 2018 1 2) true .ja none false .nein = none ∧ anmeldbarBoerse (kt 2018 1 3) true .ja none false .nein = some .ausgeschlossen := by
  decide +kernel

/-- **§ 13:** Mindestens drei Beilagen braucht jede Anmeldung. Kommt alles zusammen, sind es neun. -/
theorem spaltg_beilagen :
    beilagen ⟨false, false, false, false, false, false⟩ = [.niederschriftMitPlan, .gruendungsurkunden, .nachweisVeroeffentlichung] ∧
    beilagen ⟨true, true, true, true, true, true⟩ = [.niederschriftMitPlan, .zustimmungen, .spaltungsbericht, .pruefungsbericht, .gruendungsurkunden, .genehmigung, .nachweisVeroeffentlichung, .erklaerungDritter, .nachweisSicherheit] ∧
    beilagen ⟨false, true, false, true, false, true⟩ = [.niederschriftMitPlan, .spaltungsbericht, .gruendungsurkunden, .genehmigung, .nachweisVeroeffentlichung, .nachweisSicherheit] ∧
    beilagen ⟨true, false, true, false, true, false⟩ = [.niederschriftMitPlan, .zustimmungen, .pruefungsbericht, .gruendungsurkunden, .nachweisVeroeffentlichung, .erklaerungDritter] := by
  decide

/-- **§ 14 Abs 1:** Das Gericht am Sitz der alten Gesellschaft trägt alles ein. Hat die neue ihren Sitz woanders, schickt es den Akt dorthin. -/
theorem spaltg_gerichtsakte :
    gerichtsakte false = [.firmaPruefen, .gleichzeitigEintragen, .herkunftVermerken, .folgeVermerken] ∧
    gerichtsakte true = [.firmaPruefen, .gleichzeitigEintragen, .herkunftVermerken, .folgeVermerken, .mitteilungMitAkt, .zustaendigkeitBeendet] ∧
    eintragungsgericht ⟨2026, 3, 2⟩ 7 = .sprengel 7 ∧ eintragungsgericht ⟨2009, 3, 31⟩ 7 = .offen := by
  decide

/-- **§ 14 Abs 2:** Am Tag der Eintragung, nicht früher, geht das Vermögen über. Nur bei der Aufspaltung ist die alte Gesellschaft dann erloschen. -/
theorem spaltg_wirkungen :
    eingetreten .abspaltung (some (kt 2026 3 2)) (kt 2026 3 1) .vermoegenGehtUeber = false ∧ eingetreten .abspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .vermoegenGehtUeber = true ∧ eingetreten .abspaltung none (kt 2026 3 2) .vermoegenGehtUeber = false ∧
    eingetreten .aufspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .alteErlischt = true ∧ eingetreten .abspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .alteErlischt = false ∧
    eingetreten .abspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .satzungGeaendert = true ∧ eingetreten .aufspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .satzungGeaendert = false ∧
    eingetreten .abspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .formfehlerGeheilt = true ∧ eingetreten .aufspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .anteileErworben = true ∧ eingetreten .aufspaltung (some (kt 2026 3 2)) (kt 2026 3 2) .rechteDritterWandern = true := by
  decide

/-- **§ 14 Abs 3 Satz 2:** Nach einer Abspaltung sind alle Gesellschaften zu klagen, nach einer Aufspaltung nur die neuen, weil es die alte nicht mehr gibt. -/
theorem spaltg_beklagte :
    zuKlagen .abspaltung true .uebertragende = .besteht ∧ zuKlagen .abspaltung true .neue = .besteht ∧ zuKlagen .aufspaltung true .neue = .besteht ∧ zuKlagen .aufspaltung true .uebertragende = .ausgeschlossen ∧
    zuKlagen .aufspaltung false .uebertragende = .nichtGeregelt := by
  decide

/-- **§ 14 Abs 3 Satz 1 und 3:** Nach der Eintragung gibt es kein Zurück, aber die Klage kann auf Schadenersatz umgestellt werden. -/
theorem spaltg_schadenersatz :
    rueckgaengig true = .ausgeschlossen ∧ rueckgaengig false = .nichtGeregelt ∧ umstellen true true = .besteht ∧ umstellen true false = .nichtGeregelt ∧ umstellen false true = .nichtGeregelt := by
  decide

/-- **§ 14 Abs 4 und 5:** Wer die Aufteilung nicht kennt, kann an jede beteiligte Gesellschaft zahlen oder ihr kündigen. Wer sie kennt, muss sich an die richtige halten. -/
theorem spaltg_zahlen_an_jede (bekannt : Wertung) :
    wirksamGegenueber true bekannt = .besteht ∧ wirksamGegenueber false .nein = .besteht ∧ wirksamGegenueber false .ja = .ausgeschlossen ∧ wirksamGegenueber false .offen = .offen := by
  cases bekannt <;> decide

/-- **§ 14 Abs 6:** Für den Umtausch gilt § 67 AktG, bei Zusammenlegung auch § 179 AktG, und nie braucht es eine Genehmigung des Gerichts. -/
theorem spaltg_umtausch :
    umtausch ⟨2026, 3, 2⟩ false .p67 = some .besteht ∧ umtausch ⟨2026, 3, 2⟩ false .p179 = some .nichtGeregelt ∧ umtausch ⟨2026, 3, 2⟩ true .p179 = some .besteht ∧ umtausch ⟨2026, 3, 2⟩ true .gerichtsgenehmigung = some .ausgeschlossen := by
  decide

/-- **§ 16:** Jede beteiligte Gesellschaft muss Auskunft geben, wenn das Interesse glaubhaft ist. In die Bücher schauen darf auch eine sachverständige Person, die zur Verschwiegenheit verpflichtet ist. -/
theorem spaltg_auskunft :
    auskunft true .ja = .besteht ∧ auskunft true .nein = .ausgeschlossen ∧ auskunft true .offen = .offen ∧ auskunft false .ja = .nichtGeregelt ∧
    einsichtAnordnen .partei = .besteht ∧ einsichtAnordnen (.sachverstaendig true) = .besteht ∧ einsichtAnordnen (.sachverstaendig false) = .nichtGeregelt := by
  decide

end AustrianLawLean.SpaltG.Eintragung

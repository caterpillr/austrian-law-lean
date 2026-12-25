import AustrianLawLean.PSG.Privatstiftung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Die Stiftungserklärung ändern (§§ 33 und 39 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 33 (`NOR12037039`), § 39 (`NOR12037045`).

* **Vor der Eintragung** können die Stifter alles ändern, wenn alle mitmachen.
* **Danach** nur, wenn sie sich das in der Stiftungserklärung vorbehalten haben. Dann aber auch den Zweck und die Begünstigten.
* **Können die Stifter nicht (mehr) ändern,** darf der Vorstand einspringen: nur bei geänderten Verhältnissen, nur im Rahmen des Zwecks und nur mit Genehmigung des Gerichts.
* **Jede Änderung gilt erst mit der Eintragung im Firmenbuch.** Anmelden kann sie nur der Vorstand.
* **Form:** Der Stifter braucht einen Notariatsakt, der Vorstand eine Niederschrift vom Notar.

Den Widerruf rechnet `PSG.Privatstiftung.widerrufZulaessig`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 33 und 39 (Justiz), gelesen als Rechtssätze.

* **OGH RS0120753:** Bei einem umfassenden Vorbehalt ist »grundsätzlich jede Änderung der Stiftungsurkunde zulässig«, auch die des Zwecks und der Begünstigten.
* **OGH RS0127006:** Ein Recht zum Widerruf kann nach dem Entstehen nicht mehr dazukommen. Nach ‚herrschender Auffassung‘ sind dann auch Änderungen unzulässig, die einem Widerruf gleichkommen; das gibt 6 Ob 237/15v (Punkt 4.2) wieder, sah im
  entschiedenen Fall aber keine solche Änderung. Das Modell folgt dieser Auffassung (`Inhalt.kommtWiderrufGleich`).
* **OGH RS0129737:** Haben sich die Stifter nur bestimmte Änderungen vorbehalten, darf der Vorstand die übrigen vornehmen.
* **OGH RS0118724:** Allgemein geänderte Verhältnisse genügen nicht; sie müssen die Stiftung betreffen. Solange ein Widerruf des Stifters aufrecht ist, darf der Vorstand ihn nicht durch eine Änderung unterlaufen (6 Ob 261/09i).
* **OGH RS0119233:** Ein geschäftsunfähiger Stifter ist nicht »weggefallen«.
* **OGH RS0129738:** Der Vorstand darf nicht ändern, nur um Unklares klarzustellen.
* **OGH RS0130198:** Auch Änderungen der Zusatzurkunde gelten erst mit der Eintragung.
* **OGH RS0122153 und RS0129663:** Der Stifter kann nicht selbst anmelden. Der Vorstand muss es auch dann tun, wenn er Bedenken hat, und sie dem Gericht mitteilen.
* **OGH RS0134917:** Wer für den Stifter ändert, braucht eine Vollmacht für genau dieses Geschäft.
* **OGH RS0126529:** Wird die Stiftungsurkunde im Notariatsakt ganz neu gefasst, braucht es den eigenen vollständigen Wortlaut nicht.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 33 und 39.

## Befunde

* **Stirbt einer von zwei Stiftern, ist der andere blockiert** (`psg_aenderung_wegfall`), wenn die Urkunde nichts vorsieht. Dann kann der Vorstand ändern, aber nur bei geänderten Verhältnissen,
  im Rahmen des Zwecks und mit Genehmigung des Gerichts.
* **Demenz ist kein Wegfall** (`psg_aenderung_geschaeftsunfaehig`): Wegen der Demenz allein darf der Vorstand nicht einspringen; hat sich der Stifter Änderungen vorbehalten, handelt eine Vertretung.
  Was nicht vorbehalten ist, kann der Vorstand in den engen Grenzen des Gesetzes ändern, mit und ohne Demenz.
* **Streiten die Stifter, entscheidet am Ende der Vorstand** (`psg_aenderung_vorstand`), aber nur in den engen Grenzen des Gesetzes.
* **Der Zweck ist nur für die Stifter verhandelbar** (`psg_aenderung_zweck`): Der Vorstand darf ihn nie aufgeben.

## Spannungen

### Änderung vor dem Entstehen, wenn ein Stifter wegfällt

**Art:** Materialien

**Wortlaut:** Ist einer von mehreren Stiftern weggefallen, kann die Stiftungserklärung „nur unter Wahrung des Stiftungszwecks geändert werden“ (§ 33 Abs 1 Satz 1 PSG).

**Materialien:** Die Erläuterungen (ErläutRV 1132 BlgNR XVIII. GP) nehmen den Fall aus, dass die Änderung den verbleibenden Stiftern vorbehalten ist.

**Modell:** `stifterAendertVorher` folgt dem Wortlaut. Bei so einem Vorbehalt antwortet es mit `offen`, wenn der Zweck nicht gewahrt ist.

## Auslegung

* **§ 33 Abs 2 Satz 1:** Nach dem Wegfall eines Stifters können die übrigen nur ändern, wenn die Stiftungsurkunde es erlaubt. Dazu 6 Ob 136/09g (Punkt 3.1):
  »Schon der Wortlaut des § 3 Abs 2 PSG spricht dafür, dass das Widerrufs- bzw Änderungsrecht nur von allen Stiftern gemeinsam ausgeübt werden kann.« Entschieden wurde dort über einen Widerruf (RS0125390).
* **§ 33 Abs 1 Satz 2:** Es genügt ein Eintragungshindernis oder eine Änderung der Verhältnisse; beides zusammen ist nicht nötig.
* **§ 39 Abs 1:** Der Widerruf wirkt auf das Bestehen der Stiftung und braucht deshalb einen Notariatsakt.

## Zeitlicher Bereich

§§ 33 und 39 gelten unverändert seit 1. September 1993.

## Nicht modelliert

* Ob sich die Verhältnisse genug geändert haben und ob der Zweck gewahrt ist; das sind Wertungen.
* Ob sich eine Änderung durch den Vorstand ‚im Rahmen des Notwendigen‘ hält; das verlangen die Erläuterungen zu § 33 Abs 2, das Gesetz sagt es nicht.
* Wer für geschäftsunfähige Stifter handelt (Erwachsenenschutzrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 und 39 PSG, OGH RS0120753, RS0127006, RS0129737, RS0118724, RS0119233, RS0130198, RS0122153, RS0129663, RS0134917, RS0126529 (Änderung der Stiftungserklärung durch Stifter oder Vorstand, Genehmigung, Eintragung, Form) | `psg_aenderung_vorher`, `psg_aenderung_stifter`, `psg_aenderung_wegfall`, `psg_aenderung_vorstand`, `psg_aenderung_wirksam`, `psg_form`

namespace AustrianLawLean.PSG.Aenderung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Erlaubt, wenn die Voraussetzungen erfüllt sind, sonst ausgeschlossen. -/
def erlaubtWenn : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## Die Stifter -/

/-- Welche Stifter es noch gibt. Wer geschäftsunfähig ist, zählt als vorhanden (OGH RS0119233). -/
inductive Stifterlage where
  | alleVorhanden
  | einerVonMehrerenWeggefallen
  /-- Der einzige oder letzte Stifter ist weggefallen. -/
  | keinerMehr
  deriving DecidableEq, Repr

/-- Was mit einem Stifter geschehen ist. -/
inductive Ereignis where
  | gestorben
  /-- Eine juristische Person ist beendet. -/
  | erloschen
  | geschaeftsunfaehig
  deriving DecidableEq, Repr

/-- **OGH RS0119233:** Ist der Stifter damit weggefallen? -/
def Ereignis.istWegfall : Ereignis → Bool
  | .gestorben | .erloschen => true
  | .geschaeftsunfaehig => false

/-! ## Vor dem Entstehen (§ 33 Abs 1) -/

/-- **§ 33 Abs 1 Satz 1:** Können die Stifter die Stiftungserklärung vor der Eintragung ändern? `gemeinsam`: Sie handeln so, wie § 3 Abs 2 es verlangt.
    `denUebrigenVorbehalten`: Die Stiftungserklärung erlaubt den übrigen Stiftern Änderungen (nur nach einem Wegfall wichtig).
    * @key p33/abs1/satz1 -/
def stifterAendertVorher (s : Stifterlage) (gemeinsam denUebrigenVorbehalten : Bool) (zweckGewahrt : Wertung) : Ausgang :=
  match s with
  | .alleVorhanden => erlaubtWenn (ofBool gemeinsam)
  | .einerVonMehrerenWeggefallen =>
      erlaubtWenn (und (ofBool gemeinsam) (oder zweckGewahrt (if denUebrigenVorbehalten then .offen else .nein)))
  | .keinerMehr => .ausgeschlossen

/-- **§ 33 Abs 1 Satz 2:** Kann der Vorstand vor der Eintragung ändern? Nur wenn kein Stifter mehr da ist, bei einem Eintragungshindernis oder geänderten Verhältnissen, und unter
    Wahrung des Zwecks.
    * @key p33/abs1/satz2 -/
def vorstandAendertVorher (s : Stifterlage) (eintragungshindernis verhaeltnisseGeaendert zweckGewahrt : Wertung) : Ausgang :=
  erlaubtWenn (und (ofBool (s = .keinerMehr)) (und (oder eintragungshindernis verhaeltnisseGeaendert) zweckGewahrt))

/-! ## Nach dem Entstehen (§ 33 Abs 2) -/

/-- Was geändert werden soll. -/
inductive Inhalt where
  /-- Etwa Name, Vorstand, Begünstigte oder Zweck. -/
  | gewoehnlich
  /-- Ein Recht zum Widerruf soll neu dazukommen. -/
  | widerrufsrechtEinfuehren
  /-- Wirkt wie ein Widerruf, etwa weil das ganze Vermögen an den Stifter geht. -/
  | kommtWiderrufGleich
  deriving DecidableEq, Repr

/-- **§ 33 Abs 2 Satz 1:** Haben die Stifter, die noch da sind, das Recht zu dieser Änderung? Ob sie sich einig sind, ist hier noch nicht gefragt. `vorbehalten`: Der Vorbehalt
    in der Stiftungserklärung umfasst diese Änderung.
    * @key p33/abs2/satz1 -/
def aenderungsrechtDerStifter (s : Stifterlage) (uebrigeDuerfenAllein : Bool) (vorbehalten : Wertung) : Wertung :=
  match s with
  | .alleVorhanden => vorbehalten
  | .einerVonMehrerenWeggefallen => und (ofBool uebrigeDuerfenAllein) vorbehalten
  | .keinerMehr => .nein

/-- **§ 33 Abs 2 Satz 1 mit OGH RS0120753 und RS0127006:** Können die Stifter nach der Eintragung ändern? Zu `kommtWiderrufGleich` siehe den Modulkopf (6 Ob 237/15v).
    * @key p33/abs2/satz1 -/
def stifterAendertDanach (s : Stifterlage) (uebrigeDuerfenAllein gemeinsam : Bool) (vorbehalten : Wertung) (i : Inhalt) (widerrufVorbehalten : Bool) : Ausgang :=
  erlaubtWenn (und (und (aenderungsrechtDerStifter s uebrigeDuerfenAllein vorbehalten) (ofBool gemeinsam)) (match i with
    | .gewoehnlich => .ja
    | .widerrufsrechtEinfuehren => .nein
    | .kommtWiderrufGleich => ofBool widerrufVorbehalten))

/-- **§ 33 Abs 2 Satz 2 mit OGH RS0129737, RS0118724 und RS0129738:** Kann der Vorstand nach der Eintragung ändern? Nur wenn die Stifter es nicht können (weil ein Stifter fehlt, weil sie
    sich nicht einig sind oder weil diese Änderung nicht vorbehalten ist), sich die Verhältnisse für die Stiftung geändert haben und der Zweck gewahrt bleibt. Eine bloße
    Klarstellung ist keine Anpassung an geänderte Verhältnisse.
    * @key p33/abs2/satz2 -/
def vorstandAendertDanach (s : Stifterlage) (uebrigeDuerfenAllein stifterUneinig : Bool) (vorbehalten verhaeltnisseGeaendert zweckGewahrt : Wertung) : Ausgang :=
  erlaubtWenn (und (oder (ofBool stifterUneinig) (nicht (aenderungsrechtDerStifter s uebrigeDuerfenAllein vorbehalten))) (und verhaeltnisseGeaendert zweckGewahrt))

/-! ## Genehmigung und Eintragung (§ 33 Abs 2 Satz 3 und Abs 3) -/

/-- Wer geändert hat. -/
inductive Aendernder where
  | stifter
  | stiftungsvorstand
  deriving DecidableEq, Repr

/-- **§ 33 Abs 2 Satz 3, Abs 3 Satz 2, OGH RS0130198:** Gilt die Änderung einer eingetragenen Privatstiftung schon? `zulaessig`: Ergebnis von `stifterAendertDanach` oder
    `vorstandAendertDanach`. Eine Änderung durch den Vorstand braucht die Genehmigung des Gerichts, jede Änderung die Eintragung.
    * @key p33/abs2/satz3
    * @key p33/abs3/satz2 -/
def gilt (zulaessig : Ausgang) (a : Aendernder) (gerichtlichGenehmigt eingetragen : Bool) : Ausgang :=
  if !eingetragen || (a = .stiftungsvorstand && !gerichtlichGenehmigt) then .ausgeschlossen else zulaessig

/-- Wer die Änderung beim Firmenbuch anmelden will. -/
inductive Anmelder where
  | stiftungsvorstand
  | stifter
  | begunstigter
  deriving DecidableEq, Repr

/-- Was der Anmelder zu tun hat. -/
inductive Anmeldung where
  | anmelden
  | anmeldenUndBedenkenMitteilen
  | nichtBefugt
  deriving DecidableEq, Repr

/-- **§ 33 Abs 3 Satz 1, OGH RS0122153 und RS0129663:** Wer meldet an, und was gilt, wenn der Vorstand die Änderung für unzulässig hält?
    * @key p33/abs3/satz1 -/
def anmeldung (a : Anmelder) (bedenken : Bool) : Anmeldung :=
  match a with
  | .stiftungsvorstand => if bedenken then .anmeldenUndBedenkenMitteilen else .anmelden
  | .stifter | .begunstigter => .nichtBefugt

/-- Welche Urkunde geändert wurde. -/
inductive Urkunde where
  /-- `neuGefasst`: im Notariatsakt vollständig neu gefasst. -/
  | stiftungsurkunde (neuGefasst : Bool)
  | stiftungszusatzurkunde
  deriving DecidableEq, Repr

/-- Was dem Firmenbuch vorzulegen oder mitzuteilen ist. -/
inductive Beilage where
  | beglaubigterAenderungsbeschluss
  | wortlautMitBestaetigungDesNotars
  /-- Nur dass und wann geändert wurde, nicht der Inhalt. -/
  | tatsacheDerAenderung
  deriving DecidableEq, Repr

/-- **§ 33 Abs 3 Satz 1, § 39 Abs 3, OGH RS0126529:** Was mit der Anmeldung vorzulegen ist.
    * @key p33/abs3/satz1
    * @key p39/abs3 -/
def beilagen : Urkunde → List Beilage
  | .stiftungsurkunde neu => .beglaubigterAenderungsbeschluss :: (if neu then [] else [.wortlautMitBestaetigungDesNotars])
  | .stiftungszusatzurkunde => [.tatsacheDerAenderung]

/-! ## Form (§ 39) -/

/-- Eine Erklärung oder ein Beschluss. -/
inductive Akt where
  | stiftungserklaerung
  | letztwilligeStiftungserklaerung
  | aenderungDurchStifter
  | widerruf
  /-- Eine andere Erklärung des Stifters; `bestand`: Sie hat Einfluss auf das Bestehen der Stiftung. -/
  | andereErklaerungDesStifters (bestand : Bool)
  /-- Ein Beschluss eines Stiftungsorgans; `eintragung`: Er führt zu einer Eintragung im Firmenbuch. -/
  | organbeschluss (eintragung : Bool)
  deriving DecidableEq, Repr

/-- Eine Form. -/
inductive Form where
  | notariatsakt
  | formDerLetztwilligenAnordnung
  | niederschriftDesNotars
  deriving DecidableEq, Repr

/-- **§ 39 Abs 1 und 2:** Welche Form braucht es? Eine leere Liste: § 39 verlangt keine.
    * @key p39/abs1
    * @key p39/abs2 -/
def Akt.form : Akt → List Form
  | .stiftungserklaerung | .aenderungDurchStifter | .widerruf => [.notariatsakt]
  | .letztwilligeStiftungserklaerung => [.notariatsakt, .formDerLetztwilligenAnordnung]
  | .andereErklaerungDesStifters b => if b then [.notariatsakt] else []
  | .organbeschluss e => if e then [.niederschriftDesNotars] else []

/-- Die Vollmacht dessen, der für den Stifter handelt. -/
inductive Vollmacht where
  | allgemein
  | fuerDieseAenderung
  deriving DecidableEq, Repr

/-- **OGH RS0134917:** Genügt die Vollmacht, um die Stiftungserklärung zu ändern? -/
def Vollmacht.genuegt : Vollmacht → Bool
  | .allgemein => false
  | .fuerDieseAenderung => true

/-! ## Sätze und Beispiele -/

/-- **§ 33 Abs 1:** Vor der Eintragung können alle Stifter gemeinsam alles ändern. Fehlt einer, bleibt der Zweck tabu. Fehlen alle, kann der Vorstand Hindernisse beseitigen. -/
theorem psg_aenderung_vorher :
    stifterAendertVorher .alleVorhanden true false .nein = .besteht ∧ stifterAendertVorher .alleVorhanden false false .ja = .ausgeschlossen ∧
    stifterAendertVorher .einerVonMehrerenWeggefallen true false .ja = .besteht ∧ stifterAendertVorher .einerVonMehrerenWeggefallen true false .nein = .ausgeschlossen ∧
    stifterAendertVorher .einerVonMehrerenWeggefallen true true .nein = .offen ∧ stifterAendertVorher .einerVonMehrerenWeggefallen false true .ja = .ausgeschlossen ∧
    stifterAendertVorher .keinerMehr true true .ja = .ausgeschlossen ∧
    vorstandAendertVorher .keinerMehr .ja .nein .ja = .besteht ∧ vorstandAendertVorher .keinerMehr .nein .ja .ja = .besteht ∧
    vorstandAendertVorher .keinerMehr .nein .nein .ja = .ausgeschlossen ∧ vorstandAendertVorher .keinerMehr .ja .ja .nein = .ausgeschlossen ∧
    vorstandAendertVorher .alleVorhanden .ja .ja .ja = .ausgeschlossen ∧ vorstandAendertVorher .einerVonMehrerenWeggefallen .ja .ja .ja = .ausgeschlossen := by
  decide

/-- **§ 33 Abs 2 Satz 1, OGH RS0120753 und RS0127006:** Mit Vorbehalt geht fast alles, ohne Vorbehalt nichts. Ein Recht zum Widerruf lässt sich nie nachholen. -/
theorem psg_aenderung_stifter :
    stifterAendertDanach .alleVorhanden false true .ja .gewoehnlich false = .besteht ∧ stifterAendertDanach .alleVorhanden false true .nein .gewoehnlich false = .ausgeschlossen ∧
    stifterAendertDanach .alleVorhanden false true .offen .gewoehnlich false = .offen ∧ stifterAendertDanach .alleVorhanden false false .ja .gewoehnlich false = .ausgeschlossen ∧
    (∀ w, stifterAendertDanach .alleVorhanden false true .ja .widerrufsrechtEinfuehren w = .ausgeschlossen) ∧
    stifterAendertDanach .alleVorhanden false true .ja .kommtWiderrufGleich false = .ausgeschlossen ∧
    stifterAendertDanach .alleVorhanden false true .ja .kommtWiderrufGleich true = .besteht := by
  decide

/-- **§ 33 Abs 2:** Stirbt einer von mehreren Stiftern, können die übrigen nur ändern, wenn die Urkunde es erlaubt. Sonst kann es der Vorstand. -/
theorem psg_aenderung_wegfall :
    stifterAendertDanach .einerVonMehrerenWeggefallen false true .ja .gewoehnlich false = .ausgeschlossen ∧
    stifterAendertDanach .einerVonMehrerenWeggefallen true true .ja .gewoehnlich false = .besteht ∧
    stifterAendertDanach .keinerMehr true true .ja .gewoehnlich true = .ausgeschlossen ∧
    vorstandAendertDanach .einerVonMehrerenWeggefallen false false .ja .ja .ja = .besteht ∧
    vorstandAendertDanach .einerVonMehrerenWeggefallen true false .ja .ja .ja = .ausgeschlossen ∧ vorstandAendertDanach .keinerMehr true false .ja .ja .ja = .besteht := by
  decide

/-- **OGH RS0119233:** Wird der einzige Stifter geschäftsunfähig, ist er nicht weggefallen. Hat er sich die Änderung vorbehalten, kann der Vorstand nicht statt ihm ändern; ohne
    Vorbehalt kann er es bei geänderten Verhältnissen, im Rahmen des Zwecks und mit Genehmigung. -/
theorem psg_aenderung_geschaeftsunfaehig :
    Ereignis.geschaeftsunfaehig.istWegfall = false ∧ Ereignis.gestorben.istWegfall = true ∧ Ereignis.erloschen.istWegfall = true ∧
    vorstandAendertDanach .alleVorhanden false false .ja .ja .ja = .ausgeschlossen ∧ vorstandAendertDanach .alleVorhanden false false .nein .ja .ja = .besteht ∧
    vorstandAendertDanach .alleVorhanden false false .nein .nein .ja = .ausgeschlossen := by
  decide

/-- **§ 33 Abs 2 Satz 2:** Der Vorstand darf ändern, wenn die Stifter uneinig sind oder sich diese Änderung nicht vorbehalten haben, aber nur bei geänderten Verhältnissen. -/
theorem psg_aenderung_vorstand :
    vorstandAendertDanach .alleVorhanden false true .ja .ja .ja = .besteht ∧ vorstandAendertDanach .alleVorhanden false false .nein .ja .ja = .besteht ∧
    vorstandAendertDanach .alleVorhanden false false .nein .nein .ja = .ausgeschlossen ∧ vorstandAendertDanach .alleVorhanden false false .nein .offen .ja = .offen ∧
    vorstandAendertDanach .alleVorhanden false false .offen .ja .ja = .offen := by
  decide

/-- **§ 33 Abs 1 Satz 2 und Abs 2 Satz 2:** Gegen den Stiftungszweck kann der Vorstand nie ändern. -/
theorem psg_aenderung_zweck (s : Stifterlage) (u e : Bool) (v g h : Wertung) :
    vorstandAendertVorher s h g .nein = .ausgeschlossen ∧ vorstandAendertDanach s u e v g .nein = .ausgeschlossen := by
  revert s u e v g h
  have hv : ∀ s h g, vorstandAendertVorher s h g .nein = .ausgeschlossen := by
    intro s h g; cases s <;> cases h <;> cases g <;> rfl
  have hd : ∀ s u e v g, vorstandAendertDanach s u e v g .nein = .ausgeschlossen := by
    intro s u e v g; cases s <;> cases u <;> cases e <;> cases v <;> cases g <;> rfl
  exact fun s u e v g h => ⟨hv s h g, hd s u e v g⟩

/-- **§ 33 Abs 2 Satz 3 und Abs 3:** Vor der Eintragung gilt nichts. Hat der Vorstand geändert, muss auch das Gericht zugestimmt haben. Der Stifter kann nicht selbst anmelden. -/
theorem psg_aenderung_wirksam :
    gilt .besteht .stifter false true = .besteht ∧ gilt .besteht .stifter true false = .ausgeschlossen ∧ gilt .besteht .stiftungsvorstand false true = .ausgeschlossen ∧
    gilt .besteht .stiftungsvorstand true true = .besteht ∧ gilt .offen .stifter false true = .offen ∧
    anmeldung .stiftungsvorstand false = .anmelden ∧ anmeldung .stiftungsvorstand true = .anmeldenUndBedenkenMitteilen ∧ anmeldung .stifter false = .nichtBefugt ∧
    anmeldung .begunstigter false = .nichtBefugt ∧ beilagen (.stiftungsurkunde false) = [.beglaubigterAenderungsbeschluss, .wortlautMitBestaetigungDesNotars] ∧
    beilagen (.stiftungsurkunde true) = [.beglaubigterAenderungsbeschluss] ∧ beilagen .stiftungszusatzurkunde = [.tatsacheDerAenderung] := by
  decide

/-- **§ 39:** Der Stifter braucht für Änderung und Widerruf einen Notariatsakt, für die Stiftung im Testament dazu die Form des Testaments. Eine allgemeine Vollmacht genügt nicht. -/
theorem psg_form :
    Akt.stiftungserklaerung.form = [.notariatsakt] ∧ Akt.aenderungDurchStifter.form = [.notariatsakt] ∧ Akt.widerruf.form = [.notariatsakt] ∧
    Akt.letztwilligeStiftungserklaerung.form = [.notariatsakt, .formDerLetztwilligenAnordnung] ∧ (Akt.andereErklaerungDesStifters true).form = [.notariatsakt] ∧
    (Akt.andereErklaerungDesStifters false).form = [] ∧ (Akt.organbeschluss true).form = [.niederschriftDesNotars] ∧ (Akt.organbeschluss false).form = [] ∧
    Vollmacht.allgemein.genuegt = false ∧ Vollmacht.fuerDieseAenderung.genuegt = true := by
  decide

end AustrianLawLean.PSG.Aenderung

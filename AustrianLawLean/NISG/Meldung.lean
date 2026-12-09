import AustrianLawLean.Grundlagen.Datum

/-!
# NISG 2026: Meldung erheblicher Cybersicherheitsvorfälle, Frühwarnung, Meldung und Abschlussbericht (§§ 34, 35 NISG 2026)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Netz- und Informationssystemsicherheitsgesetz 2026 (NISG 2026, BGBl. I Nr. 94/2025,
Gesetzesnummer 20013065): § 34 (`NOR40273895`), § 35 (`NOR40273896`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten 2. Jänner 2027 und
1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 34 Abs 1 NISG 2026:** „Wesentliche und wichtige Einrichtungen haben dem für sie zuständigen sektorspezifischen CSIRT oder den für sie zuständigen sektorspezifischen
  CSIRTs, in Ermangelung eines solchen dem nationalen CSIRT, unverzüglich jeden erheblichen Cybersicherheitsvorfall (§ 35) zu melden.“
* **§ 34 Abs 2 NISG 2026 (Z 1, 2, 4, 5 und Satz 2):** „Für die Zwecke der Meldung gemäß Abs. 1 haben die betroffenen Einrichtungen dem CSIRT Folgendes zu übermitteln:
  1. unverzüglich, in jedem Fall aber innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen Cybersicherheitsvorfalls, eine Frühwarnung, in der gegebenenfalls
  angegeben wird, ob der Verdacht besteht, dass der erhebliche Cybersicherheitsvorfall auf rechtswidrige und schuldhafte Handlungen zurückzuführen ist oder
  grenzüberschreitende Auswirkungen haben könnte; 2. unverzüglich, in jedem Fall aber innerhalb von 72 Stunden nach Kenntnisnahme des erheblichen
  Cybersicherheitsvorfalls, eine Meldung über den Cybersicherheitsvorfall, in der gegebenenfalls die unter Z 1 genannten Informationen aktualisiert werden und eine erste
  Bewertung des erheblichen Cybersicherheitsvorfalls, einschließlich seines Schweregrads und seiner Auswirkungen, sowie gegebenenfalls die Kompromittierungsindikatoren
  angegeben werden; […] 4. spätestens einen Monat nach Übermittlung der Meldung des Cybersicherheitsvorfalls gemäß Z 2 einen Abschlussbericht, der Folgendes enthält: […]
  5. soweit der Cybersicherheitsvorfall zum Zeitpunkt der Fälligkeit der Vorlage des Abschlussberichts gemäß Z 4 noch andauert, haben die betreffenden Einrichtungen bis
  zu diesem Zeitpunkt einen Fortschrittsbericht zu übermitteln, wobei der Abschlussbericht bis spätestens einen Monat nach Beendigung der Vorfallsbehandlung übermittelt
  werden muss. Abweichend von Z 2 unterrichtet ein Vertrauensdiensteanbieter das CSIRT in Bezug auf erhebliche Cybersicherheitsvorfälle, die sich auf die Erbringung seiner
  Vertrauensdienste auswirken, unverzüglich, in jedem Fall aber innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen Cybersicherheitsvorfalls.“
* **§ 34 Abs 4 Satz 1 NISG 2026:** „Das CSIRT hat der meldenden Einrichtung spätestens 24 Stunden nach Eingang der Frühwarnung gemäß Abs. 2 Z 1 eine Antwort zu
  übermitteln, einschließlich einer ersten Rückmeldung zu dem erheblichen Cybersicherheitsvorfall und, auf Ersuchen der Einrichtung, Orientierungshilfen oder operative
  Beratung für die Durchführung möglicher Abhilfemaßnahmen.“
* **§ 35 Abs 1 NISG 2026:** „Ein Cybersicherheitsvorfall gilt als erheblich, wenn er 1. schwerwiegende Betriebsstörungen der erbrachten Dienste der Einrichtung oder
  schwerwiegende finanzielle Verluste für die betreffende Einrichtung verursacht hat oder verursachen kann; 2. andere natürliche oder juristische Personen durch erhebliche
  materielle oder immaterielle Schäden beeinträchtigt hat oder beeinträchtigen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NISG §34" --gericht Vwgh` und `"NISG 2026 §34"` (je 0 Treffer), `"NISG" --gericht Vfgh` (0 Treffer); das Gesetz gilt erst seit 1. Oktober 2026. Keine Rechtsprechung.

## Befunde

* **Die Fristen laufen alle ab der Kenntnisnahme, nicht ab der Frühwarnung (`fristEnde`):** Frühwarnung innerhalb von 24 Stunden, Meldung innerhalb von 72 Stunden nach
  Kenntnisnahme des erheblichen Vorfalls. Genau 24 beziehungsweise 72 Stunden sind noch rechtzeitig, eine Minute später nicht (`fruehwarnung_genau_24_stunden`, `meldung_72_stunden`).
* **Vertrauensdiensteanbieter melden in 24 statt 72 Stunden (`vertrauensdienst_meldung_24_stunden`):** Bei einem Vorfall, der sich auf die Erbringung ihrer Vertrauensdienste auswirkt, ist
  die Meldung nach Z 2 schon nach 24 Stunden fällig; die Frühwarnung bleibt bei 24 Stunden. Die Meldung ist nie vor der Frühwarnung fällig (`meldung_nie_vor_fruehwarnung`).
* **Der Abschlussbericht ist einen Monat nach der Meldung fällig, bei einem noch andauernden Vorfall verschiebt er sich (`abschluss_ein_monat_nach_meldung`, `abschluss_laufender_vorfall`):**
  Dauert der Vorfall zum Fälligkeitstag noch an, ist dann ein Fortschrittsbericht fällig, und der Abschlussbericht spätestens einen Monat nach Beendigung der Vorfallsbehandlung; solange
  die Behandlung nicht beendet ist, steht dieser Termin nicht fest (`none`, nicht „kein Termin“).
* **Erheblich ist auch, was erheblichen Schaden verursachen kann (`erheblich_kann_genuegt`):** Das Gesetz sagt „verursacht hat oder verursachen kann“; ein Vorfall, der noch keinen
  Schaden angerichtet hat, kann schon meldepflichtig sein.

**Annahmen und Lesarten (Issue-Kandidaten, keine Rechtsprechung):**
* Zeitpunkte sind Datum und Minute des Tages; 24 Stunden sind 1 440 Minuten, 72 Stunden 4 320 Minuten ab dem Zeitpunkt der Kenntnisnahme (keine Zeitumstellung, kein Zeitzonenwechsel). „Innerhalb von
  24 Stunden“ heißt: bis einschließlich 24 Stunden nach der Kenntnisnahme.
* „Kenntnisnahme“ ist ein Parameter des Aufrufers (Zeitpunkt); wann eine Einrichtung „Kenntnis genommen“ hat (Verdacht, Bestätigung), sagt das Gesetz nicht und ist nicht modelliert.
* Das Gesetz verlangt Meldung und Frühwarnung auch „unverzüglich“; das Modell prüft nur die äußerste Grenze der Frist (die Einhaltung der Frist heißt nicht, dass die Meldung unverzüglich war).
* Die Frist „spätestens einen Monat nach Übermittlung der Meldung“ endet nach `Grundlagen.Datum.plusMonate` mit Ablauf des Tages, der dem Tag der Meldung nach seiner Zahl entspricht, ohne Verschiebung auf einen
  Werktag (das NISG ordnet weder § 902 ABGB noch § 32 AVG an; Lesart wie in `NISG.Registrierung`).
* Ein Vorfall, der am Fälligkeitstag oder früher beendet ist, gilt als nicht mehr andauernd (Abs 2 Z 5: „zum Zeitpunkt der Fälligkeit … noch andauert“).
* Die Zwischenberichte auf Ersuchen (Z 3) und die Unterrichtung der Empfänger der Dienste (Abs 3) sind nicht modelliert.

## Nicht modelliert

* Die Erheblichkeit im Einzelnen (§ 35 Abs 2: sechs Kriterien; Abs 3: weitere Kriterien durch Verordnung); die Wertung steht in den beiden Parametern von `erheblich`.
* Die Inhalte von Frühwarnung, Meldung, Zwischen- und Abschlussbericht, der Weg über das CSIRT und die Weiterleitung (§ 34 Abs 1 Satz 2, Abs 5 bis 10), die freiwillige Meldung (§ 37).
* Die Meldepflicht nach dem GTelG 2012 und sektorspezifische Meldepflichten (§ 27: Ausnahme bei gleichwertigen unionsrechtlichen Pflichten), die Strafe für eine Säumnis (`NISG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NISG.Meldung

open AustrianLawLean.Grundlagen

/-- Ein Zeitpunkt: Kalendertag und Minute des Tages (0 bis 1 439 Minuten seit Mitternacht). -/
structure Zeitpunkt where
  /-- Kalendertag (ab dem Jahr 2000, siehe `Grundlagen.Datum.toTag`). -/
  datum : Datum
  /-- Minute des Tages, 0 bis 1 439. -/
  minute : Nat
  deriving DecidableEq, Repr

/-- Minuten seit Mitternacht des 1. Jänner 2000, die Rechengröße für die Fristen in Stunden. -/
def Zeitpunkt.minuten (z : Zeitpunkt) : Nat := z.datum.toTag * 1440 + z.minute

/-- Der Zeitpunkt um `h` Uhr und `m` Minuten am Tag `d`. -/
def Zeitpunkt.um (d : Datum) (h m : Nat) : Zeitpunkt := ⟨d, h * 60 + m⟩

/-- Der Zeitpunkt `h` Stunden nach `z`. -/
def Zeitpunkt.plusStunden (z : Zeitpunkt) (h : Nat) : Zeitpunkt :=
  let t := z.minuten + h * 60
  ⟨Datum.ofTag (t / 1440), t % 1440⟩

/-! ## Erheblicher Vorfall (§ 35 Abs 1) -/

/-- § 35 Abs 1: Ein Cybersicherheitsvorfall gilt als erheblich, wenn er schwerwiegende Betriebsstörungen oder schwerwiegende finanzielle Verluste für die Einrichtung (Z 1) oder
    erhebliche Schäden für andere Personen (Z 2) „verursacht hat oder verursachen kann“. Die beiden Wahrheitswerte sind die Wertung des Aufrufers („hat oder kann“), nach den
    Kriterien des Abs 2, die das Modell nicht prüft. -/
def erheblich (schwerwiegendeBetriebsstoerungOderVerlust andereErheblichBeeintraechtigt : Bool) : Bool :=
  schwerwiegendeBetriebsstoerungOderVerlust || andereErheblichBeeintraechtigt

/-- Beispiel (Abs 1): Eine schwerwiegende Betriebsstörung genügt, ein Schaden für andere genügt, nichts von beidem ist nicht erheblich (ausgewiesen: entfaltet nur die Definition). -/
theorem erheblich_kann_genuegt :
    erheblich true false = true ∧ erheblich false true = true ∧ erheblich false false = false := by
  decide

/-! ## Fristen nach Kenntnisnahme (§ 34 Abs 2 Z 1 und 2) -/

/-- Ein erheblicher Cybersicherheitsvorfall, auf den § 34 Abs 2 die Meldefristen anwendet. -/
structure Vorfall where
  /-- Zeitpunkt der Kenntnisnahme des erheblichen Vorfalls. -/
  kenntnis : Zeitpunkt
  /-- Die Einrichtung ist Vertrauensdiensteanbieter, und der Vorfall wirkt sich auf die Erbringung seiner Vertrauensdienste aus (Abs 2 Satz 2). -/
  vertrauensdienstBetroffen : Bool
  deriving DecidableEq, Repr

/-- Die Schritte der Meldekette mit Stundenfrist. -/
inductive Schritt where
  /-- Frühwarnung (Z 1). -/
  | fruehwarnung
  /-- Meldung über den Vorfall (Z 2). -/
  | meldung
  deriving DecidableEq, Repr

/-- Stunden bis zur Frist: Frühwarnung 24 Stunden (Z 1); Meldung 72 Stunden (Z 2), bei einem Vertrauensdiensteanbieter mit Auswirkung auf seine Vertrauensdienste 24 Stunden
    (Abs 2 Satz 2: „Abweichend von Z 2“). -/
def fristStunden (v : Vorfall) : Schritt → Nat
  | .fruehwarnung => 24
  | .meldung => if v.vertrauensdienstBetroffen then 24 else 72

/-- Der späteste Zeitpunkt des Schritts: Kenntnisnahme plus Frist. -/
def fristEnde (v : Vorfall) (s : Schritt) : Zeitpunkt := v.kenntnis.plusStunden (fristStunden v s)

/-- Ergebnis der Prüfung einer Stundenfrist: rechtzeitig, oder um so viele Minuten verspätet. Keine Aussage über Verschulden, Unverzüglichkeit oder Strafe. -/
inductive Termin where
  /-- Zum spätesten Zeitpunkt oder früher. -/
  | rechtzeitig
  /-- Um die angegebene Zahl von Minuten nach dem spätesten Zeitpunkt. -/
  | verspaetet (minuten : Nat)
  deriving DecidableEq, Repr

/-- Prüft, ob der Schritt `s` zum Zeitpunkt `vorgenommen` die Frist des § 34 Abs 2 einhält. -/
def pruefeSchritt (v : Vorfall) (s : Schritt) (vorgenommen : Zeitpunkt) : Termin :=
  if vorgenommen.minuten ≤ v.kenntnis.minuten + fristStunden v s * 60 then .rechtzeitig
  else .verspaetet (vorgenommen.minuten - (v.kenntnis.minuten + fristStunden v s * 60))

/-- Beispiel: Kenntnisnahme am Montag, 1. März 2027, um 10:00 Uhr. -/
def beispielVorfall : Vorfall := ⟨Zeitpunkt.um ⟨2027, 3, 1⟩ 10 0, false⟩

/-- Beispiel (Z 1): Die Frühwarnung am Dienstag, 2. März 2027, um 10:00 Uhr (genau 24 Stunden) ist rechtzeitig, um 10:01 Uhr um eine Minute verspätet. -/
theorem fruehwarnung_genau_24_stunden :
    pruefeSchritt beispielVorfall .fruehwarnung (Zeitpunkt.um ⟨2027, 3, 2⟩ 10 0) = .rechtzeitig
      ∧ pruefeSchritt beispielVorfall .fruehwarnung (Zeitpunkt.um ⟨2027, 3, 2⟩ 10 1) = .verspaetet 1 := by
  decide +kernel

/-- Beispiel (Z 2): Die Meldung am Donnerstag, 4. März 2027, um 10:00 Uhr (genau 72 Stunden nach der Kenntnisnahme, nicht nach der Frühwarnung) ist rechtzeitig, um 10:30 Uhr 30 Minuten verspätet. -/
theorem meldung_72_stunden :
    pruefeSchritt beispielVorfall .meldung (Zeitpunkt.um ⟨2027, 3, 4⟩ 10 0) = .rechtzeitig
      ∧ pruefeSchritt beispielVorfall .meldung (Zeitpunkt.um ⟨2027, 3, 4⟩ 10 30) = .verspaetet 30 := by
  decide +kernel

/-- Beispiel (Abs 2 Satz 2): Ein Vertrauensdiensteanbieter, dessen Vertrauensdienste betroffen sind, muss die Meldung schon am Dienstag, 2. März 2027, um 10:00 Uhr abgegeben haben; um 12:00 Uhr
    desselben Tages wäre sie 120 Minuten verspätet. -/
theorem vertrauensdienst_meldung_24_stunden :
    let v : Vorfall := { beispielVorfall with vertrauensdienstBetroffen := true }
    pruefeSchritt v .meldung (Zeitpunkt.um ⟨2027, 3, 2⟩ 10 0) = .rechtzeitig
      ∧ pruefeSchritt v .meldung (Zeitpunkt.um ⟨2027, 3, 2⟩ 12 0) = .verspaetet 120 := by
  decide +kernel

/-- Die Meldung ist nie vor der Frühwarnung fällig (bei Vertrauensdiensteanbietern gleichzeitig): Für jeden Vorfall ist die Frist der Meldung mindestens so lang wie die der Frühwarnung (ausgewiesen: entfaltet nur die Definition). -/
theorem meldung_nie_vor_fruehwarnung (v : Vorfall) : fristStunden v .fruehwarnung ≤ fristStunden v .meldung := by
  by_cases h : v.vertrauensdienstBetroffen = true <;> simp [fristStunden, h]

/-- Ein Vertrauensdiensteanbieter hat nie mehr Zeit als jede andere Einrichtung: Die Meldefrist mit Auswirkung auf Vertrauensdienste ist höchstens die allgemeine Frist (24 gegen 72 Stunden) (ausgewiesen: entfaltet nur die Definition). -/
theorem vertrauensdienst_nie_laenger (v : Vorfall) :
    fristStunden { v with vertrauensdienstBetroffen := true } .meldung ≤ fristStunden { v with vertrauensdienstBetroffen := false } .meldung := by
  simp [fristStunden]

/-- Die Frist ist genau dann eingehalten, wenn der Zeitpunkt nicht nach dem spätesten Zeitpunkt liegt (Hilfssatz) (ausgewiesen: entfaltet nur die Definition). -/
theorem rechtzeitig_iff (v : Vorfall) (s : Schritt) (z : Zeitpunkt) :
    pruefeSchritt v s z = .rechtzeitig ↔ z.minuten ≤ v.kenntnis.minuten + fristStunden v s * 60 := by
  unfold pruefeSchritt
  split <;> simp_all

/-- Wer später handelt, ist nie weniger verspätet: Die Verspätung in Minuten wächst nie mit einem früheren Zeitpunkt. -/
theorem verspaetung_monoton (v : Vorfall) (s : Schritt) (z1 z2 : Zeitpunkt) (h : z1.minuten ≤ z2.minuten) (m1 m2 : Nat)
    (h1 : pruefeSchritt v s z1 = .verspaetet m1) (h2 : pruefeSchritt v s z2 = .verspaetet m2) : m1 ≤ m2 := by
  unfold pruefeSchritt at h1 h2
  split at h1 <;> split at h2 <;> simp_all <;> omega

/-- Die Antwort des CSIRT ist spätestens 24 Stunden nach Eingang der Frühwarnung fällig (§ 34 Abs 4 Satz 1). Die Pflicht trifft das CSIRT, nicht die Einrichtung. -/
def csirtAntwortBis (eingangFruehwarnung : Zeitpunkt) : Zeitpunkt := eingangFruehwarnung.plusStunden 24

/-- Beispiel (Abs 4): Geht die Frühwarnung am 2. März 2027 um 9:30 Uhr ein, antwortet das CSIRT spätestens am 3. März 2027 um 9:30 Uhr. -/
theorem csirt_antwort_beispiel :
    csirtAntwortBis (Zeitpunkt.um ⟨2027, 3, 2⟩ 9 30) = Zeitpunkt.um ⟨2027, 3, 3⟩ 9 30 := by
  decide +kernel

/-! ## Fortschritts- und Abschlussbericht (§ 34 Abs 2 Z 4 und 5) -/

/-- Fälligkeiten von Fortschritts- und Abschlussbericht. `none` heißt: Der Termin steht (noch) nicht fest oder entfällt; bei `fortschrittsbericht` entfällt er, wenn der Vorfall zum Fälligkeitstag
    beendet ist, bei `abschlussbericht` steht er nicht fest, solange das Ende der Vorfallsbehandlung unbekannt ist. -/
structure Berichtsfristen where
  /-- Letzter Tag des Fortschrittsberichts (Z 5), falls einer zu übermitteln ist. -/
  fortschrittsbericht : Option Datum
  /-- Letzter Tag des Abschlussberichts (Z 4 oder Z 5). -/
  abschlussbericht : Option Datum
  deriving DecidableEq, Repr

/-- § 34 Abs 2 Z 4 und 5: Der Abschlussbericht ist spätestens einen Monat nach Übermittlung der Meldung (Z 2) fällig (`meldung`). Dauert der Vorfall zu diesem Tag noch an (`ende` nach dem Fälligkeitstag oder
    unbekannt), ist bis dahin ein Fortschrittsbericht zu übermitteln, und der Abschlussbericht spätestens einen Monat nach Beendigung der Vorfallsbehandlung. -/
def berichtsfristen (meldung : Datum) (ende : Option Datum) : Berichtsfristen :=
  let faellig := Datum.plusMonate meldung 1
  match ende with
  | some e => if Datum.le e faellig then ⟨none, some faellig⟩ else ⟨some faellig, some (Datum.plusMonate e 1)⟩
  | none => ⟨some faellig, none⟩

/-- Beispiel (Z 4): Meldung am 4. März 2027, Vorfall am 20. März 2027 beendet: Abschlussbericht bis 4. April 2027, kein Fortschrittsbericht. -/
theorem abschluss_ein_monat_nach_meldung :
    berichtsfristen ⟨2027, 3, 4⟩ (some ⟨2027, 3, 20⟩) = ⟨none, some ⟨2027, 4, 4⟩⟩ := by
  decide

/-- Beispiel (Z 5): Meldung am 4. März 2027, der Vorfall dauert am 4. April 2027 an und ist am 15. April 2027 beendet: Fortschrittsbericht bis 4. April 2027, Abschlussbericht bis 15. Mai 2027. Ist
    das Ende nicht bekannt, steht nur der Fortschrittsbericht fest. -/
theorem abschluss_laufender_vorfall :
    berichtsfristen ⟨2027, 3, 4⟩ (some ⟨2027, 4, 15⟩) = ⟨some ⟨2027, 4, 4⟩, some ⟨2027, 5, 15⟩⟩
      ∧ berichtsfristen ⟨2027, 3, 4⟩ none = ⟨some ⟨2027, 4, 4⟩, none⟩ := by
  decide

/-- Beispiel (Klemmregel): Meldung am 31. Jänner 2027: Abschlussbericht bis 28. Februar 2027. -/
theorem abschluss_klemmregel :
    (berichtsfristen ⟨2027, 1, 31⟩ (some ⟨2027, 2, 10⟩)).abschlussbericht = some ⟨2027, 2, 28⟩ := by
  decide

/-- Ein Fortschrittsbericht ist nie nötig, wenn der Vorfall zum Fälligkeitstag beendet ist (Hilfssatz zu Z 5; ausgewiesen: entfaltet die Definition). -/
theorem kein_fortschrittsbericht_wenn_beendet (meldung ende : Datum) (h : Datum.le ende (Datum.plusMonate meldung 1) = true) :
    (berichtsfristen meldung (some ende)).fortschrittsbericht = none := by
  simp [berichtsfristen, h]

end AustrianLawLean.NISG.Meldung

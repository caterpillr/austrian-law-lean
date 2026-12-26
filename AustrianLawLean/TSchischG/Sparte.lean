import AustrianLawLean.TSchischG.Bewilligung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Tiroler Schischulgesetz 1995: Spartenschischulen, Name, Unterlagen und Zuständigkeit (§ 5 Abs 6a bis 6c, 9 und 10, § 56d)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 25. Dezember 2026 (Gesetzesnummer 10000183).
Dokumentnummern: § 5 `LTI40049729` (ab 18. November 2023), § 56d `LTI40034883` (ab 1. Jänner 2014).

* **§ 5 Abs 6a TSchischG:** „Die fachliche Befähigung für den Betrieb einer Spartenschischule ist, soweit im Abs. 6b oder in einer Verordnung nach
  Abs. 6c nichts anderes bestimmt ist, durch das Zeugnis über die erfolgreiche Ablegung der Diplomschilehrerprüfung (§ 22), der
  Schiführerprüfung (§ 24), und der Unternehmerprüfung (§ 33) sowie durch eine Bestätigung des Tiroler Schilehrerverbandes über eine
  mindestens fünfundzwanzigwöchige, dem jeweiligen Berechtigungsumfang entsprechende Tätigkeit an einer inländischen Schischule oder einer
  Sportanstalt des Bundes nachzuweisen. Die Diplomschilehrerprüfung und die Schiführerprüfung sind entsprechend dem jeweiligen
  Berechtigungsumfang gegebenenfalls im Bereich Snowboard abzulegen. Abs. 6 zweiter und dritter Satz gilt sinngemäß.“
* **§ 5 Abs 6b TSchischG:** „Die fachliche Befähigung für den Betrieb einer Spartenschischule mit dem Berechtigungsumfang Langlauf ist, soweit in
  einer Verordnung nach Abs. 6c nichts anderes bestimmt ist, durch das Zeugnis über die erfolgreiche Ablegung der
  Diplomlanglauflehrerprüfung (§ 32b) und der Unternehmerprüfung (§ 33) sowie durch eine Bestätigung des Tiroler Schilehrerverbandes über eine
  mindestens fünfundzwanzigwöchige Tätigkeit als Diplomlanglauflehrer an einer inländischen Schischule oder einer Sportanstalt des Bundes
  nachzuweisen. Abs. 6 zweiter und dritter Satz gilt sinngemäß.“
* **§ 5 Abs 6 Satz 2 TSchischG:** „Wurde die Diplomschilehrerprüfung, die Schiführerprüfung, die Snowboardlehrerprüfung oder die
  Langlauflehrerprüfung mehr als fünf Jahre vor der Einbringung des Antrages abgelegt, so ist überdies die Bestätigung über die Teilnahme an
  einer entsprechenden Fortbildungsveranstaltung nach § 40 vorzulegen.“
* **§ 5 Abs 9 TSchischG:** „Der Name der Schischule hat die Worte „Tiroler Schischule“ oder „Tiroler Skischule“, außer im Fall des § 5 Abs. 3a in
  Verbindung mit einer auf das Schischulgebiet Bezug nehmenden Ortsbezeichnung, und den Familiennamen und den Vornamen des Inhabers der
  Schischulbewilligung zu enthalten.“ „Bei Spartenschischulen dürfen die Worte „Tiroler Schischule“ bzw. „Tiroler Skischule“ nur in Verbindung
  mit einem Hinweis auf den jeweiligen Berechtigungsumfang verwendet werden.“
* **§ 5 Abs 10 letzter Satz TSchischG:** „Die dem Antrag nach den Abs. 4, 5 und 8 anzuschließenden Unterlagen dürfen im Zeitpunkt der
  Einbringung des Antrages nicht älter als drei Monate sein.“
* **§ 56d Abs 1 und 2 TSchischG:** „Für die Erteilung und den Entzug der Schischulbewilligung ist außer im Fall des § 5 Abs. 3a jene
  Bezirksverwaltungsbehörde örtlich zuständig, in deren Sprengel das Schischulbüro der Schischule vorgesehen bzw. gelegen ist.“ „Im Fall des
  § 5 Abs. 3a ist für die Erteilung und den Entzug der Schischulbewilligung jene Bezirksverwaltungsbehörde örtlich zuständig, in deren Sprengel
  der Antragsteller seinen Hauptwohnsitz hat. Besteht ein Hauptwohnsitz in Tirol nicht, so richtet sich die örtliche Zuständigkeit nach dem
  Aufenthalt des Antragstellers im Zeitpunkt der Einbringung des Antrages auf Erteilung der Schischulbewilligung. Besteht ein entsprechender
  Aufenthalt in Tirol nicht oder ist dieser zweifelhaft, so ist die Bezirkshauptmannschaft Innsbruck örtlich zuständig.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`befaehigtAm` rechnet ab dem 18. November 2023 (angewandte Fassung des § 5, Tag der Einbringung) und sagt davor `none`; frühere Fassungen sind
nicht modelliert.

## Rechtsprechung

Volltextsuche wie im Modul `TSchischG/Pflichten.lean` und ‚Spartenschischule‘ bei den Landesverwaltungsgerichten (25. 12. 2026). LVwG Tirol
LVwG-2014/18/0002-1, 20. 5. 2014 (`ECLI:AT:LVWGTI:2014:LVwG.2014.18.0002.1`), gibt § 5 Abs 6b wieder und nennt unter den Mängeln eines Antrags den
fehlenden Namen im Sinn des § 5 Abs 9; zur Auslegung der hier gerechneten Regeln sagt das Modul daraus nichts. Keine Entscheidung zu § 56d
gefunden.

## Befunde

* **Die Sparte Langlauf braucht weder Schiführer noch Diplomschilehrer (`langlauf_ohne_schifuehrer`):** Abs 6b ersetzt die Prüfungen des Abs 6a.
* **Eine Verordnung nach Abs 6c kann alles verschieben (`verordnung_offen`):** Besteht für die Sparte eine Verordnung, ist das Ergebnis ab 25 Wochen `offen`
  (sie kann Prüfungen entfallen lassen oder zusätzliche verlangen); das Modell kennt sie nicht.

## Nicht modelliert

* Verordnungen nach Abs 6c; ein Umfang, der alpinen Schilauf und Snowboard zugleich umfasst; die Anerkennung nach dem EU-Berufsangelegenheiten-Gesetz (Abs 6 Satz 3, sinngemäß); die Gleichwertigkeit ausländischer
  Tätigkeit (Abs 7); ob eine Ortsbezeichnung ‚auf das Schischulgebiet Bezug nimmt‘, und die Verwechslungsgefahr des Namens (Wertungen);
  § 56d Abs 3 (übrige Verfahren) und der Wechsel der Zuständigkeit nach Abs 2 letzter Satz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 6a bis 6c, 9 und 10, § 56d Abs 1 und 2 Tiroler Schischulgesetz 1995 | `langlauf_ohne_schifuehrer`, `verordnung_offen`, `unterlagen_grenze`, `bezirk_ohne_wohnsitz`

namespace AustrianLawLean.TSchischG.Sparte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Die angewandte Fassung des § 5 (ab 18. November 2023). -/
def fassungAb : Datum := ⟨2023, 11, 18⟩

/-! ## Fachliche Befähigung (§ 5 Abs 6a und 6b) -/

/-- Der Berechtigungsumfang der Spartenschischule, soweit er für die Prüfungen zählt. -/
inductive Umfang where
  /-- Alpiner Schilauf (etwa nur Kinder, nur eine Art). -/
  | alpin
  /-- Snowboard. -/
  | snowboard
  /-- Langlauf (Abs 6b). -/
  | langlauf
  deriving DecidableEq, Repr

/-- Die Nachweise. Daten sind die Tage der erfolgreichen Ablegung. -/
structure Nachweise where
  diplomschilehrer : Option Datum
  /-- Liegt die Diplomschilehrerprüfung im Bereich Snowboard? -/
  diplomschilehrerImSnowboard : Bool
  schifuehrer : Option Datum
  schifuehrerImSnowboard : Bool
  diplomlanglauflehrer : Option Datum
  unternehmer : Bool
  /-- Bestätigte Wochen der dem Umfang entsprechenden Tätigkeit (bei Langlauf: als Diplomlanglauflehrer). -/
  wochen : Nat
  fortbildungBestaetigt : Bool
  /-- Besteht für diese Sparte eine Verordnung nach Abs 6c? -/
  verordnung : Bool
  deriving DecidableEq, Repr

/-- Zwei Zählweisen zu einer Antwort: stimmen sie überein, steht sie fest, sonst ist sie offen. -/
def beideZaehlweisen (vorwaerts rueckwaerts : Bool) : Wertung :=
  if vorwaerts == rueckwaerts then Wertung.ofBool vorwaerts else .offen

/-- § 5 Abs 6 Satz 2 sinngemäß: Ist eine der vorgelegten Prüfungen mehr als fünf Jahre vor der Einbringung abgelegt? **Lesart:** „sinngemäß“
    erfasst bei Langlauf die Diplomlanglauflehrerprüfung. Gezählt wird vorwärts ab der Prüfung und rückwärts ab der Einbringung; wo die beiden
    Zählweisen auseinandergehen (Monatsende im Februar), ist die Antwort offen. -/
def fortbildungNoetig (u : Umfang) (n : Nachweise) (stichtag : Datum) : Wertung :=
  let pruefungen := match u with
    | .langlauf => [n.diplomlanglauflehrer]
    | _ => [n.diplomschilehrer, n.schifuehrer]
  pruefungen.foldl (fun w o => match o with
    | none => w
    | some d => Wertung.oder w (beideZaehlweisen (Datum.lt (Datum.plusJahre d 5) stichtag) (Datum.lt d (monateZurueck stichtag 60)))) .nein

/-- § 5 Abs 6a und 6b: die Prüfungen, die der Umfang verlangt, liegen (im richtigen Bereich) vor. -/
def pruefungenVorhanden (u : Umfang) (n : Nachweise) : Bool :=
  n.unternehmer && match u with
    | .alpin => n.diplomschilehrer.isSome && !n.diplomschilehrerImSnowboard && n.schifuehrer.isSome && !n.schifuehrerImSnowboard
    | .snowboard => n.diplomschilehrer.isSome && n.diplomschilehrerImSnowboard && n.schifuehrer.isSome && n.schifuehrerImSnowboard
    | .langlauf => n.diplomlanglauflehrer.isSome

/-- § 5 Abs 6a bis 6c: Ist die fachliche Befähigung bei Einbringung am `stichtag` nachgewiesen? Annahme: ohne anerkannte EU-Befähigung (nach Abs 6 Satz 3 entfiele sonst das Tätigkeitserfordernis). Unter 25 Wochen nein (Abs 6c ändert nur Prüfungen
    und Fortbildungen); sonst mit einer Verordnung nach Abs 6c offen; sonst Prüfungen und, wo nötig, die Fortbildung. -/
def befaehigt (u : Umfang) (n : Nachweise) (stichtag : Datum) : Wertung :=
  if n.wochen < 25 then .nein
  else if n.verordnung then .offen
  else Wertung.und (Wertung.ofBool (pruefungenVorhanden u n))
    (Wertung.oder (Wertung.nicht (fortbildungNoetig u n stichtag)) (Wertung.ofBool n.fortbildungBestaetigt))

/-- § 5 mit dem Tag der Einbringung: vor der angewandten Fassung `none`. -/
def befaehigtAm (u : Umfang) (n : Nachweise) (stichtag : Datum) : Option Wertung :=
  if Datum.le fassungAb stichtag then some (befaehigt u n stichtag) else none

/-- **Musterfall:** Diplomlanglauflehrer mit Unternehmerprüfung und 25 Wochen. -/
def musterLanglauf : Nachweise :=
  { diplomschilehrer := none, diplomschilehrerImSnowboard := false, schifuehrer := none, schifuehrerImSnowboard := false,
    diplomlanglauflehrer := some ⟨2025, 3, 1⟩, unternehmer := true, wochen := 25, fortbildungBestaetigt := false, verordnung := false }

/-- **Satz (§ 5 Abs 6b):** Für Langlauf genügen Diplomlanglauf- und Unternehmerprüfung und 25 Wochen; Schiführer und Diplomschilehrer sind nicht
    nötig. Für die alpine Sparte genügen sie nicht. -/
theorem langlauf_ohne_schifuehrer :
    befaehigtAm .langlauf musterLanglauf ⟨2026, 12, 1⟩ = some .ja ∧ befaehigtAm .alpin musterLanglauf ⟨2026, 12, 1⟩ = some .nein := by decide

/-- **Satz (§ 5 Abs 6c):** Mit einer Verordnung und mindestens 25 Wochen ist das Ergebnis offen. -/
theorem verordnung_offen (u : Umfang) (n : Nachweise) (stichtag : Datum) (h : n.verordnung = true) (hw : 25 ≤ n.wochen) :
    befaehigt u n stichtag = .offen := by
  have : ¬ n.wochen < 25 := by omega
  simp [befaehigt, h, this]

example : befaehigt .alpin { musterLanglauf with verordnung := true } ⟨2026, 12, 1⟩ = .offen := verordnung_offen _ _ _ rfl (by decide)

/-- **Satz (§ 5 Abs 6a, 6b, Grenze beidseitig):** 24 Wochen genügen nicht. -/
theorem wochen_grenze_tirol_pflichten :
    befaehigt .langlauf { musterLanglauf with wochen := 24 } ⟨2026, 12, 1⟩ = .nein ∧
    befaehigt .langlauf musterLanglauf ⟨2026, 12, 1⟩ = .ja := by decide

/-- **Satz (§ 5 Abs 6 Satz 2 sinngemäß, Grenze beidseitig, Lesart):** Prüfung am 1. März 2025: Antrag am 1. März 2030 ohne, am 2. März 2030 nur
    mit Fortbildung. -/
theorem fortbildung_grenze_tirol_pflichten :
    befaehigt .langlauf musterLanglauf ⟨2030, 3, 1⟩ = .ja ∧ befaehigt .langlauf musterLanglauf ⟨2030, 3, 2⟩ = .nein ∧
    befaehigt .langlauf { musterLanglauf with fortbildungBestaetigt := true } ⟨2030, 3, 2⟩ = .ja := by decide

/-- **Satz (§ 5 Abs 6a Satz 2):** Für die Sparte Snowboard müssen beide Prüfungen im Bereich Snowboard liegen. -/
theorem snowboard_braucht_snowboardpruefungen (n : Nachweise) (h : n.diplomschilehrerImSnowboard = false) :
    pruefungenVorhanden .snowboard n = false := by
  simp [pruefungenVorhanden, h]

example : pruefungenVorhanden .snowboard { musterLanglauf with diplomschilehrer := some ⟨2025, 1, 1⟩ } = false :=
  snowboard_braucht_snowboardpruefungen _ rfl

/-! ## Der Name (§ 5 Abs 9) -/

/-- Was der gewählte Name enthält. -/
structure Name where
  /-- Die Worte ‚Tiroler Schischule‘ oder ‚Tiroler Skischule‘. -/
  tirolerWorte : Bool
  /-- Eine auf das Schischulgebiet Bezug nehmende Ortsbezeichnung. -/
  ort : Bool
  familienname : Bool
  vorname : Bool
  /-- Ein Hinweis auf den Berechtigungsumfang. -/
  hinweisUmfang : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 9 Satz 1 und 3: Entspricht der Name in seinen Bestandteilen (die Verwechslungsgefahr nach Abs 9 Satz 2 prüft die Funktion nicht; `fall3a`: nur der Inhaber unterrichtet; `sparte`: Spartenschischule)? **Lesart:** Die
    Ausnahme des § 5 Abs 3a betrifft die Ortsbezeichnung, nicht die Worte ‚Tiroler Schischule‘; für einen Namen im Fall des § 5 Abs 3a ohne
    diese Worte ist das Ergebnis `offen`, weil auch die Gegenlesart vertretbar ist. -/
def nameEntspricht (n : Name) (fall3a sparte : Bool) : Wertung :=
  if !n.familienname || !n.vorname then .nein
  else if sparte && n.tirolerWorte && !n.hinweisUmfang then .nein
  else if !n.tirolerWorte then (if fall3a then .offen else .nein)
  else if !fall3a && !n.ort then .nein
  else .ja

/-- Ein vollständiger Name. -/
def musterName : Name := { tirolerWorte := true, ort := true, familienname := true, vorname := true, hinweisUmfang := false }

/-- **Satz (§ 5 Abs 9):** Ohne Vornamen entspricht kein Name, gleich in welchem Fall. -/
theorem ohne_vorname_nie (n : Name) (f s : Bool) (h : n.vorname = false) : nameEntspricht n f s = .nein := by
  simp [nameEntspricht, h]

example : nameEntspricht { musterName with vorname := false } true true = .nein := ohne_vorname_nie _ _ _ rfl

/-- **Satz (§ 5 Abs 9 Satz 3):** Die Spartenschischule darf die Worte nur mit dem Hinweis auf den Umfang führen. -/
theorem sparte_braucht_hinweis :
    nameEntspricht musterName false true = .nein ∧ nameEntspricht { musterName with hinweisUmfang := true } false true = .ja ∧
    nameEntspricht musterName false false = .ja := by decide

/-- **Satz (§ 5 Abs 9 Satz 1, Lesart):** Ohne Ortsbezeichnung entspricht der Name nur im Fall des Abs 3a. -/
theorem ort_nur_ohne_3a :
    nameEntspricht { musterName with ort := false } false false = .nein ∧
    nameEntspricht { musterName with ort := false } true false = .ja ∧
    nameEntspricht { musterName with tirolerWorte := false } true false = .offen := by decide

/-! ## Alter der Unterlagen (§ 5 Abs 10 letzter Satz) -/

/-- § 5 Abs 10: Ist eine Unterlage (nach Abs 4, 5 oder 8), ausgestellt am `ausgestellt`, bei Einbringung am `stichtag` nicht älter als drei
    Monate? Gezählt wird vorwärts ab der Ausstellung (`Datum.plusMonate`) und rückwärts ab der Einbringung (`monateZurueck`); wo die Zählweisen
    am Monatsende auseinandergehen, ist die Antwort offen (**Lesart**). Eine nach der Einbringung ausgestellte Unterlage lag nicht bei. -/
def unterlageFrischGenug (ausgestellt stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ausgestellt then .nein
  else beideZaehlweisen (Datum.le stichtag (Datum.plusMonate ausgestellt 3)) (Datum.le (monateZurueck stichtag 3) ausgestellt)

/-- **Satz (§ 5 Abs 10, Grenze beidseitig):** Ausgestellt am 1. September 2026: Einbringung am 1. Dezember 2026 noch, am 2. Dezember nicht
    mehr. -/
theorem unterlagen_grenze :
    unterlageFrischGenug ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧ unterlageFrischGenug ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = .nein := by decide

/-- **Satz (§ 5 Abs 10, Monatsende):** Ausgestellt am 28. Februar 2027, Einbringung am 29. Mai 2027: Vorwärts gezählt älter als drei Monate,
    rückwärts nicht; offen. -/
theorem unterlagen_monatsende_offen : unterlageFrischGenug ⟨2027, 2, 28⟩ ⟨2027, 5, 29⟩ = .offen := by decide

/-! ## Zuständige Behörde (§ 56d Abs 1 und 2) -/

/-- Eine Bezirksverwaltungsbehörde Tirols, nach ihrem Sprengel benannt; `innsbruckLand` ist die Bezirkshauptmannschaft Innsbruck. -/
inductive Bezirk where
  | innsbruckLand
  | anderer (nummer : Nat)
  deriving DecidableEq, Repr

/-- § 56d Abs 1 und 2: die für die Erteilung (im Regelfall auch für den Entzug) zuständige Behörde; im Fall des § 5 Abs 3a entzieht die Behörde,
    die erteilt hat (Abs 2 letzter Satz, nicht gerechnet). `buero`: Sprengel des Schischulbüros; `wohnsitz`: Hauptwohnsitz in Tirol;
    `aufenthalt`: Aufenthalt in Tirol bei Einbringung, `none` auch, wenn er zweifelhaft ist. Ohne Büro im Regelfall sagt das Modell nichts. -/
def zustaendig (fall3a : Bool) (buero wohnsitz aufenthalt : Option Bezirk) : Option Bezirk :=
  if !fall3a then buero
  else match wohnsitz, aufenthalt with
    | some w, _ => some w
    | none, some a => some a
    | none, none => some .innsbruckLand

/-- **Satz (§ 56d Abs 2):** Ohne Hauptwohnsitz und (unzweifelhaften) Aufenthalt in Tirol ist im Fall des Abs 3a die Bezirkshauptmannschaft
    Innsbruck zuständig. -/
theorem bezirk_ohne_wohnsitz (buero : Option Bezirk) : zustaendig true buero none none = some .innsbruckLand := rfl

/-- **Satz (§ 56d Abs 1 und 2):** Im Regelfall zählt nur das Büro, im Fall des Abs 3a nur Wohnsitz und Aufenthalt. -/
theorem bezirk_regel_und_ausnahme (b w a x y : Option Bezirk) :
    zustaendig false b w a = zustaendig false b x y ∧ zustaendig true w a b = zustaendig true x a b := ⟨rfl, rfl⟩

example : zustaendig true (some (.anderer 1)) (some (.anderer 2)) (some (.anderer 3)) = some (.anderer 2) := rfl

end AustrianLawLean.TSchischG.Sparte

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bergführergesetz: Wanderführer (§§ 22, 23, 26, 47 Abs 4)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 26. Dezember 2026). Dokumentnummern: § 22 `LVB40011841` und
§ 26 `LVB40011845` (ab 13. Mai 2016), § 23 `LVB40039724` (ab 1. März 2020), § 47 `LVB40011865` (ab 13. Mai 2016). Die frühere
Regel zur Schneelage (§ 28 Abs 3 vor der Novelle LGBl.Nr. 59/2016) ist `LVB40006146`.

## Geltungsbeginn

Jede Funktion mit Stichtag antwortet vor dem Beginn der verwendeten Fassung mit `none` (§§ 22 und 26: 13. Mai 2016; § 23: 1. März
2020).

## Wortlaut

* **§ 22 Abs 2:** „Der Wanderführer darf keine Bergwanderungen durchführen, a) die sich auf den Gletscherbereich erstrecken, b) bei
  denen ein alpiner Schwierigkeitsgrad zu überwinden ist, c) bei denen nicht bergerfahrene Wanderer wegen des steilen,
  absturzgefährlichen Geländes, gefährlicher Schneefelder, bekannt großer Steinschlaggefahr oder anderer vorhersehbarer Gegebenheiten
  auf Anwendung von Sicherungsausrüstung oder persönliche Hilfe angewiesen sind oder d) bei denen Schier verwendet werden.“
* **§ 22 Abs 3:** „Bei Schneelage darf der Wanderführer Bergwanderungen nur durchführen a) auf markierten und geöffneten
  Winterwanderwegen oder b) sonst, sofern sich der Wanderführer überzeugt hat, dass weder die Wetter- noch die Schneelage gefährlich
  sind.“
* **§ 28 Abs 3 in der Fassung vor 59/2016 (Auszug):** „Der Wanderführer darf bei Schneelage markierte und gebahnte Wege nicht
  verlassen.“
* **§ 23 Abs 1 Satz 2:** „Die Tätigkeit darf erst aufgenommen werden, wenn sie beim Bergführerverband angezeigt wurde.“
* **§ 23 Abs 4 Satz 2:** „Falls der Beruf oder die Ausbildung des Wanderführers in diesem Staat nicht reglementiert ist, muss die
  Tätigkeit mindestens ein Jahr während der vorhergehenden zehn Jahre dort ausgeübt worden sein.“
* **§ 23 Abs 5 Satz 3:** „Die Meldung ist alle zwei Jahre zu erneuern, wenn beabsichtigt wird, die Tätigkeit nicht nur innerhalb von
  zwei Jahren ab Einlangen der vollständigen Meldung auszuüben.“
* **§ 26 Abs 2:** „Der Bergführerverband hat einer Person die Tätigkeit als Wanderführer zu untersagen, wenn a) eine der im § 23
  Abs. 1 genannten Voraussetzungen weggefallen ist oder b) der Wanderführer wiederholt grob gegen dieses Gesetz verstoßen hat.“
* **§ 47 Abs 4:** „Personen, denen vor dem Inkrafttreten des Gesetzes über eine Änderung des Bergführergesetzes, LGBl.Nr. 59/2016, eine
  Berechtigung als Wanderführer ohne Winterwanderführerausbildung zukam, dürfen ihre Berechtigung nur entsprechend dem § 28 Abs. 3 in
  der Fassung vor LGBl.Nr. 59/2016 weiterhin ausüben.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. Dezember 2026 (Volltext, VwGH und LVwG): Zum Vorarlberger Bergführergesetz finden sich LVwG Vorarlberg
27. 1. 2025, LVwG-1-1062/2024-R22 (Ausgeben als Sportkletterlehrer oder Bergführer, § 46 Abs 1 lit a und c mit § 3) und VwGH
20. 12. 2024, Ra 2024/08/0138 (Sozialversicherung einer Schluchtenführerin, §§ 13 und 14). Keine der beiden betrifft die hier
modellierten Paragraphen (Einordnung nach Normenangaben und Spruch). Justiz-Rechtssätze zu ‚Wanderführer‘ und ‚Bergsteigerschule‘:
kein Treffer.

## Befunde

* **Alte Berechtigung, engere Schneeregel (`altberechtigung_enger`):** Wer vor der Novelle 2016 ohne Winterausbildung berechtigt war,
  darf bei Schneelage markierte und gebahnte Wege auch dann nicht verlassen, wenn Wetter und Schnee ungefährlich sind.
* **Wiederholt **und** grob (`untersagung_braucht_beides`):** Anders als in Kärnten (`KtnBSFG.Befugnis.entzug`) reicht in Vorarlberg ein
  nur wiederholter, nicht grober Verstoß für die Untersagung nicht.
* **Keine Fortbildungspflicht nach § 17 für Wanderführer:** § 17 nennt Bergführer, Canyoning-Führer und Sportkletterlehrer, § 25
  verweist für Wanderführer nicht darauf. Im Modell gibt es daher keine Funktion dazu (Hinweis, kein Satz).

## Nicht modelliert

* § 22 Abs 1 (Umfang der Berechtigung) und die Aufnahme in andere Berufe; § 23 Abs 1 Satz 1 (Staatsbürgerschaft, Alter, Verlässlichkeit,
  Eignung, Befähigung) außer dem Alter und der Anzeige; die Nachweise nach § 4 Abs 3 bis 7.
* § 23 Abs 2 und 3 (Bescheinigung, Untersagung bei fehlenden Voraussetzungen), Abs 6 (Ausweisen), Abs 8 (Europäischer Berufsausweis),
  Abs 9 (Grenzwanderungen) und § 24 (Ausbildung; das Wahlrecht des Abs 5 steht in `VbgBergfG.Anerkennung`); § 23 Abs 7 ist nur im Feld `gemeldet` erfasst.
* § 25 steht in `VbgBergfG.Fuehrerpflichten`; § 26 Abs 1 und 3 (Zurücklegung, Rückstellung) ist nicht modelliert.
* Sonstige Übergangsregeln des § 47 (`VbgBergfG.Befugnis`).
* Die Anerkennung für den partiellen Berufszugang (§ 35).
* Die Ausnahmen vom Geltungsbereich des § 1 Abs 2 (etwa Führen ohne Entgelt im Familien- und Freundeskreis oder auf leicht begehbaren
  Spazier- und Wanderwegen): Die Funktionen setzen voraus, dass das Gesetz gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23, 26, 47 Abs 4 des Vorarlberger Bergführergesetzes (Wanderführer) | `altberechtigung_enger`, `untersagung_braucht_beides`

namespace AustrianLawLean.VbgBergfG.Wanderfuehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- `some antwort` ab dem Beginn der Fassung, sonst `none`. -/
def ab {α : Type} (beginn tag : Datum) (antwort : α) : Option α :=
  if Datum.le beginn tag then some antwort else none

/-- Beginn der Fassung der Novelle LGBl.Nr. 59/2016. -/
def geltungsbeginn2016 : Datum := ⟨2016, 5, 13⟩
/-- Beginn der Fassung der Novelle LGBl.Nr. 5/2020. -/
def geltungsbeginn2020 : Datum := ⟨2020, 3, 1⟩

/-! ## Berechtigungsumfang (§ 22) -/

/-- § 22 Abs 2 lit a bis d: die ausschließenden Merkmale einer Wanderung. -/
structure Tour where
  /-- lit a: erstreckt sich auf den Gletscherbereich. -/
  gletscher : Bool
  /-- lit b: ein alpiner Schwierigkeitsgrad ist zu überwinden. -/
  alpinerSchwierigkeitsgrad : Bool
  /-- lit c: nicht bergerfahrene Wanderer sind auf Sicherungsausrüstung oder persönliche Hilfe angewiesen. -/
  sicherungNoetig : Wertung
  /-- lit d: Schier werden verwendet. -/
  schier : Bool

/-- § 22 Abs 2: Darf der Wanderführer die Wanderung nach dieser Liste **nicht** durchführen (`ja`)? Ein Merkmal genügt („oder“). -/
def verbotenAbs2 (tag : Datum) (t : Tour) : Option Wertung :=
  ab geltungsbeginn2016 tag <|
    Wertung.oder (Wertung.ofBool (t.gletscher || t.alpinerSchwierigkeitsgrad || t.schier)) t.sicherungNoetig

/-- Die Schneelage auf einer Tour. -/
structure Schneelage where
  /-- Die Tour bleibt auf markierten und geöffneten Winterwanderwegen (lit a). -/
  winterwanderweg : Bool
  /-- Der Wanderführer hat sich überzeugt, dass weder Wetter- noch Schneelage gefährlich sind (lit b). -/
  ungefaehrlich : Bool
  /-- Die Tour verlässt markierte und gebahnte Wege. -/
  verlaesstWege : Bool
  /-- § 47 Abs 4: vor der Novelle 2016 ohne Winterwanderführerausbildung berechtigt. Annahme: Die Ausbildung wurde auch seither nicht
  nachgeholt (für diesen Fall, vgl. § 28 Abs 3 Satz 2 alt, sagt das Modell nichts). -/
  altOhneWinterausbildung : Bool

/-- Bei Schneelage (§ 22 Abs 3; bei alter Berechtigung zusätzlich § 47 Abs 4 mit § 28 Abs 3 alt): Ist die Durchführung zulässig?
Für die alte Berechtigung gilt **Lesart**: § 47 Abs 4 schränkt sie auf die alte Regel ein, die Ausübung bleibt zusätzlich an § 22
Abs 3 gebunden. `false` heißt „darf nicht“, `true` nur ‚nach dieser Regel nicht ausgeschlossen‘. `none` auch bei der unmöglichen Angabe,
die Tour bleibe auf Winterwanderwegen und verlasse zugleich die gebahnten Wege. -/
def schneeZulaessig (tag : Datum) (s : Schneelage) : Option Bool :=
  if s.winterwanderweg && s.verlaesstWege then none
  else ab geltungsbeginn2016 tag <|
    (s.winterwanderweg || s.ungefaehrlich) && !(s.altOhneWinterausbildung && s.verlaesstWege)

/-- Eine Tour abseits der Wege bei ungefährlicher Lage. -/
def musterAbseits : Schneelage :=
  { winterwanderweg := false, ungefaehrlich := true, verlaesstWege := true, altOhneWinterausbildung := false }

/-- Die Fälle des § 22 Abs 2 und 3 an beiden Seiten. -/
theorem tour_beispiele :
    verbotenAbs2 ⟨2026, 1, 1⟩ ⟨false, false, .nein, false⟩ = some .nein ∧
    verbotenAbs2 ⟨2026, 1, 1⟩ ⟨true, false, .nein, false⟩ = some .ja ∧
    verbotenAbs2 ⟨2026, 1, 1⟩ ⟨false, false, .ja, false⟩ = some .ja ∧
    verbotenAbs2 ⟨2026, 1, 1⟩ ⟨false, false, .offen, false⟩ = some .offen ∧
    verbotenAbs2 ⟨2016, 5, 12⟩ ⟨true, false, .nein, false⟩ = none ∧
    schneeZulaessig ⟨2026, 1, 1⟩ musterAbseits = some true ∧
    schneeZulaessig ⟨2026, 1, 1⟩ { musterAbseits with ungefaehrlich := false } = some false ∧
    schneeZulaessig ⟨2026, 1, 1⟩ ⟨true, false, false, false⟩ = some true ∧
    schneeZulaessig ⟨2026, 1, 1⟩ { musterAbseits with altOhneWinterausbildung := true } = some false ∧
    schneeZulaessig ⟨2026, 1, 1⟩ ⟨true, false, true, false⟩ = none := by decide

/-- Mit alter Berechtigung ist nie mehr zulässig als ohne, und auf gebahnten Wegen gleich viel. -/
theorem altberechtigung_enger (tag : Datum) (s : Schneelage) :
    (schneeZulaessig tag { s with altOhneWinterausbildung := true } = some true →
      schneeZulaessig tag { s with altOhneWinterausbildung := false } = some true) ∧
    (s.verlaesstWege = false →
      schneeZulaessig tag { s with altOhneWinterausbildung := true } =
        schneeZulaessig tag { s with altOhneWinterausbildung := false }) := by
  cases s with
  | mk w u v a =>
    cases w <;> cases u <;> cases v <;> cases h : Datum.le geltungsbeginn2016 tag <;> simp [schneeZulaessig, ab, h]

example : schneeZulaessig ⟨2026, 1, 1⟩ { musterAbseits with verlaesstWege := false, altOhneWinterausbildung := true } =
    schneeZulaessig ⟨2026, 1, 1⟩ { musterAbseits with verlaesstWege := false, altOhneWinterausbildung := false } :=
  (altberechtigung_enger _ { musterAbseits with verlaesstWege := false }).2 rfl

/-- Die andere Lesart des § 47 Abs 4: Für die alte Berechtigung gälte bei Schneelage **nur** die alte Regel (auf den Wegen bleiben),
nicht zusätzlich § 22 Abs 3. -/
def lesartNurAlteRegel (s : Schneelage) : Bool := !s.verlaesstWege

/-- Die Lesarten gehen auf einem gebahnten Weg auseinander, der kein Winterwanderweg ist und nicht geprüft wurde. -/
theorem vbgbf_lesarten_unterschied :
    schneeZulaessig ⟨2026, 1, 1⟩ ⟨false, false, false, true⟩ = some false ∧
    lesartNurAlteRegel ⟨false, false, false, true⟩ = true := by decide

/-! ## Aufnahme und gelegentliche Ausflüge (§ 23) -/

/-- § 23 Abs 1 Satz 1 lit b und Satz 2: 18. Lebensjahr vollendet und die Anzeige ist vor Aufnahme erfolgt. `aufnahme` ist der Tag
der Aufnahme. Nur diese beiden Voraussetzungen. -/
def alterUndAnzeige (geburt aufnahme : Datum) (anzeige : Option Datum) : Option Bool :=
  ab geltungsbeginn2020 aufnahme <|
    Datum.le (geburt.plusJahre 18) aufnahme &&
      match anzeige with
      | some a => Datum.le a aufnahme
      | none => false

/-- Achtzehnter Geburtstag, Anzeige am selben Tag und danach, keine Anzeige. -/
theorem vbgbf_aufnahme_grenzen :
    alterUndAnzeige ⟨2008, 6, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 1⟩) = some true ∧
    alterUndAnzeige ⟨2008, 6, 2⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 1⟩) = some false ∧
    alterUndAnzeige ⟨2008, 1, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 2⟩) = some false ∧
    alterUndAnzeige ⟨2008, 1, 1⟩ ⟨2026, 6, 1⟩ none = some false := by decide

/-- § 23 Abs 4: die Umstände eines Wanderführers aus einem anderen Staat. -/
structure Ausflug where
  /-- In einem EU- oder gleichgestellten Staat rechtmäßig als Wanderführer niedergelassen. -/
  niedergelassen : Bool
  /-- Beruf oder Ausbildung dort reglementiert. -/
  reglementiert : Bool
  /-- Monate der Ausübung dort in den vorhergehenden zehn Jahren. -/
  monateInZehnJahren : Nat
  /-- § 23 Abs 5 und 7: Eine aktuelle Meldung liegt vor (erstmalig vor der Aufnahme, danach erneuert, siehe
  `meldungErneuernNoetig`), oder die Meldungen eines anderen Bundeslandes sind vorgelegt. -/
  gemeldet : Bool
  /-- Die Tätigkeit ist vorübergehend im Rahmen gelegentlicher Ausflüge (Wertung). -/
  gelegentlich : Wertung

/-- § 23 Abs 4: Darf er vorübergehend in Vorarlberg tätig sein? Für Wanderführer aus anderen Bundesländern nennt Abs 4 dieselbe
Bedingung des Niedergelassenseins „in einem Mitgliedstaat“; Österreich ist ein solcher. Der einjährige Nachweis zählt nur ohne
Reglementierung. `none` bei mehr als 120 Monaten in zehn Jahren. -/
def ausflugZulaessig (tag : Datum) (a : Ausflug) : Option Wertung :=
  if 120 < a.monateInZehnJahren then none
  else ab geltungsbeginn2020 tag <|
    if !a.niedergelassen then .nein
    else if !a.reglementiert && decide (a.monateInZehnJahren < 12) then .nein
    else if !a.gemeldet then .nein
    else a.gelegentlich

/-- Elf gegen zwölf Monate, reglementiert ohne Zeitnachweis, nicht niedergelassen. -/
theorem ausflug_grenzen :
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, false, 12, true, .ja⟩ = some .ja ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, false, 11, true, .ja⟩ = some .nein ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, true, 0, true, .ja⟩ = some .ja ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨false, true, 60, true, .ja⟩ = some .nein ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, true, 0, true, .offen⟩ = some .offen ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, true, 0, false, .ja⟩ = some .nein ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, false, 120, true, .ja⟩ = some .ja ∧
    ausflugZulaessig ⟨2026, 6, 1⟩ ⟨true, false, 121, true, .ja⟩ = none := by decide

/-- § 23 Abs 5 Satz 3: Ist am Tag `tag` eine neue Meldung nötig, um weiter tätig zu sein? Gezählt ab dem Einlangen der vollständigen
Meldung: ab dem Tag nach dem zweiten Jahrestag (**Lesart**: der Jahrestag selbst liegt noch „innerhalb von zwei Jahren“). -/
def meldungErneuernNoetig (einlangen tag : Datum) : Option Bool :=
  if Datum.lt tag einlangen then none
  else ab geltungsbeginn2020 einlangen (Datum.lt (einlangen.plusJahre 2) tag)

/-- Zweiter Jahrestag und Folgetag. -/
theorem meldung_grenzen :
    meldungErneuernNoetig ⟨2024, 5, 10⟩ ⟨2026, 5, 10⟩ = some false ∧
    meldungErneuernNoetig ⟨2024, 5, 10⟩ ⟨2026, 5, 11⟩ = some true ∧
    meldungErneuernNoetig ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = some false ∧
    meldungErneuernNoetig ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = some true ∧
    meldungErneuernNoetig ⟨2019, 1, 1⟩ ⟨2026, 1, 1⟩ = none ∧
    meldungErneuernNoetig ⟨2024, 5, 10⟩ ⟨2024, 5, 9⟩ = none := by decide

/-! ## Untersagung (§ 26 Abs 2) -/

/-- Die Gründe einer Untersagung. -/
structure Untersagungslage where
  /-- Eine Voraussetzung des § 23 Abs 1 ist weggefallen (lit a; Wertung, etwa bei Verlässlichkeit). -/
  voraussetzungWeg : Wertung
  /-- Wiederholte Verstöße (lit b). -/
  wiederholt : Bool
  /-- Die Verstöße sind grob (lit b; Wertung). -/
  grob : Wertung

/-- § 26 Abs 2: Ist die Tätigkeit zu untersagen? -/
def untersagen (tag : Datum) (l : Untersagungslage) : Option Wertung :=
  ab geltungsbeginn2016 tag <|
    Wertung.oder l.voraussetzungWeg (Wertung.und (Wertung.ofBool l.wiederholt) l.grob)

/-- Beide Gründe und je das Fehlen eines Teils von lit b. -/
theorem vbgbf_untersagung_beispiele :
    untersagen ⟨2026, 6, 1⟩ ⟨.ja, false, .nein⟩ = some .ja ∧
    untersagen ⟨2026, 6, 1⟩ ⟨.nein, true, .ja⟩ = some .ja ∧
    untersagen ⟨2026, 6, 1⟩ ⟨.nein, true, .nein⟩ = some .nein ∧
    untersagen ⟨2026, 6, 1⟩ ⟨.nein, false, .ja⟩ = some .nein ∧
    untersagen ⟨2026, 6, 1⟩ ⟨.offen, false, .nein⟩ = some .offen := by decide

/-- Ohne weggefallene Voraussetzung braucht die Untersagung Wiederholung und Grobheit zugleich. -/
theorem untersagung_braucht_beides (tag : Datum) (h : Datum.le geltungsbeginn2016 tag = true) (l : Untersagungslage)
    (hv : l.voraussetzungWeg = .nein) (hj : untersagen tag l = some .ja) : l.wiederholt = true ∧ l.grob = .ja := by
  cases l with
  | mk v w g =>
    cases w <;> cases g <;> simp_all [untersagen, ab, Wertung.oder, Wertung.und, Wertung.ofBool]

example : (⟨.nein, true, .ja⟩ : Untersagungslage).wiederholt = true ∧ (⟨.nein, true, .ja⟩ : Untersagungslage).grob = .ja :=
  untersagung_braucht_beides ⟨2026, 6, 1⟩ (by decide) _ rfl (by decide)

end AustrianLawLean.VbgBergfG.Wanderfuehrer

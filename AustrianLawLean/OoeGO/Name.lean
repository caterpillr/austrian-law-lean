import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Oö. Gemeindeordnung 1990: Markt und Stadt, Gemeindewappen, Siegel und Ehrungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Gemeindeordnung 1990, Gesetzesnummer `10000288`, abgerufen am 28. Dezember 2026:
§ 3 (`LOO40027105`, seit 1. September 2026), § 4a (`LOO40014345`, seit 1. Jänner 2014), § 5 (`LOO40014346`, seit
1. Jänner 2014), § 16 (`LOO40019322`, seit 1. Jänner 2019); gelesen auch § 3 (`LOO40019316`, 1. Jänner 2019 bis 31. August 2026).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 3 Abs 1:** „Die Landesregierung kann Gemeinden mit mehr als 2.000 Einwohner auf Antrag des Gemeinderates zum Markt erheben“
* **§ 3 Abs 2:** „Die Landesregierung kann Gemeinden mit mehr als 4.500 Einwohner auf Antrag des Gemeinderates zur Stadt erheben“
* **§ 3 Abs 3:** „Ein Antrag gemäß Abs. 1 und 2 bedarf eines Beschlusses des Gemeinderates, der mit einer Mehrheit von zwei Dritteln
  zu fassen ist.“
* **§ 3 Abs 4:** „Sofern jedoch mindestens eine der Gemeinden vor der Vereinigung die Bezeichnung „Stadtgemeinde“ geführt hat,
  führt die neue Gemeinde diese Bezeichnung.“
* **§ 4a Abs 2:** „Wer beabsichtigt, das Gemeindewappen zu verwenden, hat dies der Gemeinde unter Angabe des Verwendungszwecks
  anzuzeigen.“ „sofern die Verwendung nicht innerhalb von vier Wochen ab dem Einlangen der Anzeige beim Gemeindeamt vom
  Gemeindevorstand untersagt wird.“
* **§ 4a Abs 4:** „Wer ein Gemeindewappen trotz Untersagung weiterverwendet, ist von der Bezirksverwaltungsbehörde mit einer
  Geldstrafe bis zu 1.000 Euro zu bestrafen.“
* **§ 5 Abs 3:** „Wer ein Gemeindesiegel unbefugt führt, ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 220 Euro
  zu bestrafen.“
* **§ 16 Abs 1 und 4:** „Eine Ehrung bedarf eines Beschlusses des Gemeinderats, der mit Drei-Viertel-Mehrheit zu fassen ist.“
  „Die Aberkennung der Auszeichnung bedarf eines Beschlusses des Gemeinderats, der mit Drei-Viertel-Mehrheit zu fassen ist.“
* **§ 16 Abs 5:** „ist mit einer Geldstrafe bis zu 220 Euro zu bestrafen“

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag und gibt vor dem Beginn der gelesenen Fassung `none`. § 3 hat für die Zeit ab 2019 zwei
Fassungen: Bis 31. August 2026 (`LOO40019316`) verlangte er einen „begründeten“ Antrag und nannte keine Mehrheit von zwei
Dritteln; ab 1. September 2026 verlangt er die Mehrheit und keine Begründung (`erhebung`). Ältere Fassungen sind nicht gelesen.
`ehrungsbeschluss` endet mit dem 31. Dezember 2026 (§ 16 in der Fassung LGBl. Nr. 121/2026 steht in `OoeGO.Novelle2027`).

## Lesarten

* **Stichtag bei § 3.** Der Stichtag ist der Tag, an dem der Gemeinderat den Antrag beschließt.
* **Mehrheit.** Die Mehrheit von zwei Dritteln und die Drei-Viertel-Mehrheit rechnet das Modell von den anwesenden
  Stimmberechtigten; Enthaltung wirkt wie Nein (§ 51 Abs 1 und 2). Die Beschlussfähigkeit (§ 50) ist vorausgesetzt. Bis
  31. August 2026 nennt § 3 keine Mehrheit; dann gilt § 51 Abs 1 (mehr als die Hälfte).
* **Einwohnerzahl.** Sie bestimmt sich nach der Volkszählung vor der Beschlussfassung der Landesregierung; sie ist Eingabe.
* **„kann“.** Die Erhebung ist Ermessen: Sind die Voraussetzungen erfüllt, ist sie nur „möglich“, nie geschuldet.
* **Frist von vier Wochen.** Sie läuft ab dem Einlangen beim Gemeindeamt (28 Tage, `GemeindeOrdnung.Sitzungsfristen.binnenTagen`,
  Ende an Samstag, Sonntag oder Feiertag: `offen`).
* **Wappen ohne Anzeige.** § 4a Abs 2 und Abs 3 Z 2 lesen sich so, dass die Verwendung erst nach Anzeige und Ablauf der Frist
  gestattet ist; vorher ist sie nicht gestattet, auch wenn sie später nicht untersagt wird.

## Rechtsprechung

Suche im RIS (`Oö. GemO 1990 §3`, `§4a`, Vfgh und Vwgh, 28. Dezember 2026): kein Treffer.

## Befunde

* **Seit September 2026 genügt die einfache Mehrheit für die Erhebung nicht mehr (`ooe_erhebung_neue_mehrheit`).** Ein Antrag mit
  13 von 25 Stimmen trägt vor dem 1. September 2026, danach nicht.

## Nicht modelliert

* Ob vor dem 1. September 2026 beschlossene, noch nicht erledigte Anträge auf Erhebung nach altem oder neuem Recht zu
  behandeln sind: Übergangsbestimmungen der Novelle zu § 3 sind nicht gelesen.
* Befristete Sonderregeln wegen der COVID-19-Pandemie (2020) zu Fristen: nicht geprüft und nicht gerechnet.
* Die Verjährung der Verwaltungsübertretungen (§§ 31 VStG) und die Strafbemessung.
* §§ 1, 2 und 4 (Begriff, Namensänderung, Verleihung des Wappens): Organisation und Ermessen ohne Zahl; § 2 Abs 1 verlangt nur,
  dass öffentliche Rücksichten die Versagung tragen.
* § 4a Abs 3 Z 1 und 3 (Missbrauch, Herabsetzung des Ansehens): Wertungen; § 4a Abs 1 (Verwendung unter Wahrung des Ansehens).
* § 16 Abs 2, 3 und 6 (Trageberechtigung, Eigentum, Aberkennungsgrund): Wertungen.
-/

-- Modultabelle: §§ 3, 4a, 5, 16 Oö. GemO | `ooe_erhebung_neue_mehrheit`, `ooe_wappen_vor_fristablauf`

namespace AustrianLawLean.OoeGO.Name

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der alten Fassung des § 3 (`LOO40019316`). -/
def beginn3alt : Datum := ⟨2019, 1, 1⟩

/-- Beginn der geltenden Fassung des § 3 (`LOO40027105`). -/
def beginn3 : Datum := ⟨2026, 9, 1⟩

/-- Beginn der Fassungen der §§ 4a und 5. -/
def beginn4a : Datum := ⟨2014, 1, 1⟩

/-- Beginn der Fassung des § 16. -/
def beginn16 : Datum := ⟨2019, 1, 1⟩

/-- Drei-Viertel-Mehrheit der anwesenden Stimmberechtigten: `3 * anwesend ≤ 4 * ja`. -/
def dreiViertel (ja anwesend : Nat) : Wertung :=
  pruefeZahl ja anwesend (decide (3 * anwesend ≤ 4 * ja))

/-- Mindestens zwei Drittel der anwesenden Stimmberechtigten stimmen zu: `2 * anwesend ≤ 3 * ja`. -/
def zweiDrittel (ja anwesend : Nat) : Wertung :=
  pruefeZahl ja anwesend (mindestensZweiDrittel ja anwesend)

/-! ## § 3: Stadt und Markt -/

/-- Worum die Gemeinde ansucht. -/
inductive Titel where
  | markt
  | stadt
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: „mehr als“ 2.000 bzw. 4.500 Einwohner. -/
def Titel.schwelle : Titel → Nat
  | .markt => 2000
  | .stadt => 4500

/-- § 3 Abs 1 bis 3: Darf die Landesregierung die Gemeinde erheben? `.ja` heißt: die Voraussetzungen liegen vor, die Erhebung bleibt
Ermessen. `antragGestellt` ist der Antrag des Gemeinderates, `begruendet` seine Begründung, `ja` und `anwesend` sein Beschluss. -/
def erhebung (stichtag : Datum) (t : Titel) (einwohner : Nat) (antragGestellt begruendet : Bool) (ja anwesend : Nat) :
    Option Wertung :=
  if Datum.le beginn3 stichtag then
    some (Wertung.und (Wertung.ofBool (antragGestellt && decide (t.schwelle < einwohner))) (zweiDrittel ja anwesend))
  else if Datum.le beginn3alt stichtag then
    some (Wertung.und (Wertung.ofBool (antragGestellt && begruendet && decide (t.schwelle < einwohner)))
      (pruefeZahl ja anwesend (mehrAlsHaelfte ja anwesend)))
  else none

/-- Bezeichnung einer Gemeinde nach § 3. -/
inductive Bezeichnung where
  | gemeinde
  | marktgemeinde
  | stadtgemeinde
  deriving DecidableEq, Repr

/-- § 3 Abs 4: Bezeichnung nach einer Vereinigung. `none`, wenn keine der früheren Gemeinden Markt oder Stadt war (§ 3 Abs 4
sagt dazu nichts) oder der Stichtag vor 2019 liegt. -/
def nachVereinigung (stichtag : Datum) (vorher : List Bezeichnung) : Option Bezeichnung :=
  if Datum.lt stichtag beginn3alt then none
  else if vorher.contains .stadtgemeinde then some .stadtgemeinde
  else if vorher.contains .marktgemeinde then some .marktgemeinde
  else none

/-! ## § 4a: Verwendung des Gemeindewappens -/

/-- Lage der Verwendung des Wappens. -/
inductive Wappenlage where
  /-- Keine Anzeige: § 4a Abs 2 und Abs 3 Z 2, die Verwendung ist nicht gestattet. -/
  | ohneAnzeige
  /-- Die vier Wochen laufen noch. -/
  | fristLaeuft
  /-- Untersagt: nicht gestattet. -/
  | untersagt
  /-- Gestattet (§ 4a Abs 2 Satz 2), unbeschadet des § 4a Abs 1. -/
  | gestattet
  /-- Fristende an einem Samstag, Sonntag oder Feiertag. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4a Abs 2: Lage am Tag `verwendung`, wenn die Anzeige am Tag `anzeige` beim Gemeindeamt eingelangt ist und der
Gemeindevorstand die Untersagung am Tag `untersagung` erlassen (zugestellt) hat. Vor dem Einlangen der Anzeige und bis zum Ablauf der
vier Wochen ist die Verwendung nicht gestattet. Eine nach Ablauf der Frist erlassene
Untersagung bleibt `offen`: § 4a Abs 3 Z 3 erlaubt sie später, wenn die Art der Verwendung das Ansehen herabsetzt. -/
def wappen (stichtag verwendung : Datum) (anzeige untersagung : Option Datum) : Option Wappenlage :=
  seit beginn4a stichtag
    (match anzeige with
     | none => .ohneAnzeige
     | some a =>
       if Datum.lt verwendung a then .ohneAnzeige
       else match untersagung with
         | some u =>
           match binnenTagen a u 28 with
           | .ja => .untersagt
           | .nein => .offen
           | .offen => .offen
         | none =>
           match binnenTagen a verwendung 28 with
           | .ja => .fristLaeuft
           | .nein => .gestattet
           | .offen => .offen)

/-- § 4a Abs 4: Höchststrafe in Euro für die Weiterverwendung trotz Untersagung; sonst nennt die Stelle keine Strafe (`none`). -/
def wappenstrafe (stichtag : Datum) (weiterverwendetTrotzUntersagung : Bool) : Option (Option Nat) :=
  seit beginn4a stichtag (if weiterverwendetTrotzUntersagung then some 1000 else none)

/-- § 5 Abs 3: Höchststrafe in Euro für das unbefugte Führen eines Gemeindesiegels. -/
def siegelstrafe (stichtag : Datum) (unbefugtGefuehrt : Bool) : Option (Option Nat) :=
  seit beginn4a stichtag (if unbefugtGefuehrt then some 220 else none)

/-! ## § 16: Ehrungen -/

/-- § 16 Abs 1 und 4: Beschluss über Ehrung oder Aberkennung mit Drei-Viertel-Mehrheit. Nicht für die Ehrungen nach § 16
Abs 6, bei denen keine Drei-Viertel-Mehrheit genannt ist. Gilt nur bis 31. Dezember 2026: Ab 1. Jänner 2027 (LGBl.
Nr. 121/2026) genügen für die Verleihung zwei Drittel (`OoeGO.Novelle2027.ehrungsbeschluss`), daher hier `none`. -/
def ehrungsbeschluss (stichtag : Datum) (ja anwesend : Nat) : Option Wertung :=
  if Datum.le ⟨2027, 1, 1⟩ stichtag then none else seit beginn16 stichtag (dreiViertel ja anwesend)

/-- § 16 Abs 5: Höchststrafe in Euro für unbefugtes Tragen, unbefugte Bezeichnung oder Überlassen an Unbefugte. -/
def ehrenzeichenstrafe (stichtag : Datum) (unbefugt : Bool) : Option (Option Nat) :=
  seit beginn16 stichtag (if unbefugt then some 220 else none)

/-! ## Sätze und Beispiele -/

/-- § 3 Abs 1 bis 3: Seit dem 1. September 2026 reicht kein Antrag, der nicht mit zwei Dritteln beschlossen ist: die Erhebung
steht dann nie fest. -/
theorem ooe_erhebung_braucht_zwei_drittel (stichtag : Datum) (t : Titel) (einwohner : Nat) (a b : Bool) (ja anwesend : Nat)
    (hs : Datum.le beginn3 stichtag = true) (h : 3 * ja < 2 * anwesend) :
    erhebung stichtag t einwohner a b ja anwesend ≠ some .ja := by
  have hz : zweiDrittel ja anwesend ≠ .ja := by
    unfold zweiDrittel
    rw [Ne, pruefeZahl_ja]
    simp only [mindestensZweiDrittel, decide_eq_true_eq]
    omega
  unfold erhebung
  rw [ite_eq_left hs]
  cases hA : Wertung.ofBool (a && decide (t.schwelle < einwohner)) <;> cases hZ : zweiDrittel ja anwesend <;>
    simp_all [Wertung.und]

/-- Ein Antrag mit 13 von 25 Stimmen trägt nach der alten Fassung, nach der neuen nicht. -/
theorem ooe_erhebung_neue_mehrheit :
    erhebung ⟨2026, 8, 31⟩ .markt 3000 true true 13 25 = some .ja ∧
    erhebung ⟨2026, 9, 1⟩ .markt 3000 true true 13 25 = some .nein ∧
    erhebung ⟨2026, 9, 1⟩ .markt 3000 true false 17 25 = some .ja ∧
    erhebung ⟨2026, 8, 31⟩ .markt 3000 true false 17 25 = some .nein := by decide +kernel

/-- Die Schwellen sind „mehr als“: genau 2.000 bzw. 4.500 Einwohner genügen nicht. -/
example : erhebung ⟨2026, 9, 2⟩ .markt 2000 true true 25 25 = some .nein ∧
    erhebung ⟨2026, 9, 2⟩ .markt 2001 true true 25 25 = some .ja ∧
    erhebung ⟨2026, 9, 2⟩ .stadt 4500 true true 25 25 = some .nein ∧
    erhebung ⟨2026, 9, 2⟩ .stadt 4501 true true 25 25 = some .ja ∧
    erhebung ⟨2026, 9, 2⟩ .stadt 9000 false true 25 25 = some .nein ∧
    erhebung ⟨2018, 12, 31⟩ .stadt 9000 true true 25 25 = none := by decide +kernel

/-- Zwei Drittel und drei Viertel an der Grenze. -/
example : zweiDrittel 20 30 = .ja ∧ zweiDrittel 19 30 = .nein ∧ dreiViertel 24 32 = .ja ∧ dreiViertel 23 32 = .nein ∧
    dreiViertel 0 0 = .offen ∧ zweiDrittel 31 30 = .offen := by decide

/-- § 3 Abs 4: Stadt vor Markt; ohne Markt oder Stadt sagt die Stelle nichts. -/
example : nachVereinigung ⟨2026, 1, 1⟩ [.gemeinde, .marktgemeinde] = some .marktgemeinde ∧
    nachVereinigung ⟨2026, 1, 1⟩ [.marktgemeinde, .stadtgemeinde] = some .stadtgemeinde ∧
    nachVereinigung ⟨2026, 1, 1⟩ [.gemeinde, .gemeinde] = none ∧
    nachVereinigung ⟨2018, 12, 31⟩ [.stadtgemeinde] = none := by decide +kernel

/-- § 4a Abs 2: Anzeige am Montag, 4. Jänner 2027; die vier Wochen enden am Montag, 1. Februar. Bis dahin läuft die Frist,
am Dienstag, 2. Februar, ist die Verwendung gestattet; eine Untersagung in der Frist sperrt sie; ohne Anzeige nie. -/
theorem ooe_wappen_vor_fristablauf :
    wappen ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 1, 4⟩) none = some .fristLaeuft ∧
    wappen ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 1, 4⟩) none = some .gestattet ∧
    wappen ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 1⟩) = some .untersagt ∧
    wappen ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 2⟩) = some .offen ∧
    wappen ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ (some ⟨2027, 1, 4⟩) none = some .ohneAnzeige ∧
    wappen ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ none none = some .ohneAnzeige ∧
    wappen ⟨2013, 12, 31⟩ ⟨2013, 12, 31⟩ none none = none := by decide +kernel

/-- Die Höchststrafen. -/
example : wappenstrafe ⟨2026, 12, 1⟩ true = some (some 1000) ∧ wappenstrafe ⟨2026, 12, 1⟩ false = some none ∧
    siegelstrafe ⟨2026, 12, 1⟩ true = some (some 220) ∧ siegelstrafe ⟨2026, 12, 1⟩ false = some none ∧
    ehrenzeichenstrafe ⟨2026, 12, 1⟩ true = some (some 220) ∧ ehrenzeichenstrafe ⟨2018, 12, 31⟩ true = none := by decide +kernel

/-- § 16: 24 von 32 Stimmen tragen die Ehrung, 23 nicht. -/
example : ehrungsbeschluss ⟨2026, 12, 1⟩ 24 32 = some .ja ∧ ehrungsbeschluss ⟨2026, 12, 1⟩ 23 32 = some .nein ∧
    ehrungsbeschluss ⟨2027, 1, 1⟩ 24 32 = none := by
  decide +kernel

end AustrianLawLean.OoeGO.Name

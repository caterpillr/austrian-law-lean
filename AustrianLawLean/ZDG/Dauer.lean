import AustrianLawLean.ZDG.Zivildiensterklaerung
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Dauer und Altersgrenze des ordentlichen Zivildienstes (§ 1 Abs 5, § 7 ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, mit BGBl. I Nr. 126/2026. ZDG § 1 (`NOR40282446`), § 7
(`NOR40282451`), § 21 (`NOR40282457`, Abs 3 Altersgrenze). Zum Inkrafttreten (‚XX. XXXX. 202X‘, Lesart 29. Dezember 2026) siehe
`ZDG.Verlaengerung`. Die Zahlen für einen Antritt vor dem 29. Dezember 2026 stammen aus der früheren Lektüre.

Zitate:
* **§ 1 Abs 5 Z 1 bis 3 ZDG** (so im RIS an Abs 5 angefügt): „1. Für Zivildienstpflichtige, die nach dem
  31. Dezember 2005 ihren Zivildienst antreten, dauert der ordentliche Zivildienst, sofern keine
  Präsenzdienstzeit anzurechnen ist, neun Monate“ (es folgt die Verlängerung durch Verordnung, siehe `ZDG.Verlaengerung`);
  „2. für Zivildienstpflichtige, die vor dem 1. Jänner
  2006 ihren Zivildienst angetreten haben, dauert der ordentliche Zivildienst, sofern keine
  Präsenzdienstzeit anzurechnen ist, zwölf Monate; 3. Zivildienstpflichtige, deren Zivildienstpflicht
  durch die Zivildienstkommission oder Zivildienstoberkommission verfügt wurde, haben unbeschadet der
  Anrechnungsbestimmungen des § 7 Abs. 2 eine Dienstzeit von acht Monaten zu leisten.“
* **§ 7 Abs 1 ZDG:** „Zum ordentlichen Zivildienst sind alle Zivildienstpflichtigen verpflichtet, die das
  35. Lebensjahr noch nicht vollendet haben. Zivildienstflichtige, bei denen sich die Dauer des
  ordentlichen Zivildienstes vom Tag der Zuweisung an über die Vollendung des 35. Lebensjahres hinaus
  erstreckt, sind verpflichtet, diesen Zivildienst noch zur Gänze zu leisten.“
* **§ 7 Abs 2 ZDG:** „Zeiten des geleisteten Präsenzdienstes sind in den ordentlichen Zivildienst
  einzurechnen. Von Zivildienstpflichtigen, die bereits Präsenzdienst geleistet haben, ist jedoch ein
  ordentlicher Zivildienst in der Dauer von mindestens sechs Monaten zu leisten, von
  Zivildienstpflichtigen, die den Grundwehrdienst bereits vollständig geleistet haben, ist ein
  ordentlicher Zivildienst zu leisten, der vier Monate länger dauert, als sie noch Truppen- oder
  Kaderübungen zu leisten hätten; in diesen Fällen ist ordentlicher Zivildienst auch nach Vollendung
  des 35. Lebensjahres zu leisten.“ Bis zum 28. Dezember 2026 stand dort „vier Monaten“ und „zwei Monate“.

* **§ 21 Abs 3 ZDG:** „Die Pflicht, außerordentlichen Zivildienst zu leisten, erlischt mit der Vollendung des 50. Lebensjahres.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ZDG 1986 §7"` und `"… §7 Abs1"` beim VwGH (16 und 7 Treffer).
* **VwGH Ra 2024/11/0124** (Rechtssatz, `ECLI:AT:VWGH:2024:RA2024110124.L03`): Aus dem ZDG könne nicht abgeleitet werden, »eine Zuweisung zur Ableistung des ordentlichen Zivildienstes sei ausschließlich innerhalb von fünf Jahren ab Einbringung einer mängelfreien Zivildiensterklärung und danach nicht mehr zulässig«; vielmehr erlösche die Verpflichtung zum ordentlichen Zivildienst »mangels dafür
  erfolgter Zuweisung – erst mit Vollendung des 35. Lebensjahres« (umgesetzt in
  `ordentlicherZivildienstPflicht`).

## Befunde

* **Bis 50 bei Katastrophen (`ausserordentlich_bis_50`):** Zum außerordentlichen Zivildienst kann man noch bis zum 50. Geburtstag
  herangezogen werden, auch wenn der ordentliche mit 35 nicht mehr verlangt wird.
* **Neun Monate, mit Präsenzdienst nie länger (`neun_monate_ohne_praesenzdienst`,
  `praesenzdienst_nie_laenger`).** Geleisteter Präsenzdienst kürzt den ordentlichen Zivildienst, aber
  nicht unter vier Monate (`mindestens_vier_monate`); bei Antritt ab dem 29. Dezember 2026
  nicht unter sechs (`mindestens_sechs_monate_neu`).
* **Nach vollständigem Grundwehrdienst zwei Monate mehr als die Restübungen
  (`nach_gwd_restuebungen_plus_zwei`), bei Antritt ab dem 29. Dezember 2026 vier Monate mehr
  (`nach_gwd_restuebungen_plus_vier_neu`).** Das Modell nimmt dabei das Minimum des vorangehenden Halbsatzes mit
  (Annahme, siehe unten).
* **Grenze von 35 Jahren (`ab_35_nur_nach_praesenzdienst`, Annahme 3):** Wer am Tag der Zuweisung das 35. Lebensjahr
  vollendet hat, ist nur dann noch zum ordentlichen Zivildienst verpflichtet, wenn er schon Präsenzdienst
  geleistet hat (ganz oder teilweise; **Lesart** aus Wortlaut, Plural „in diesen Fällen“ und Vorfassung, keine
  Rechtsprechung dazu). Ohne Zuweisung erlischt die Pflicht mit 35 (VwGH Ra 2024/11/0124).

**Annahmen:** (1) Dauer in ganzen Monaten, Anrechnung in ganzen Monaten. (2) Wer den Grundwehrdienst
vollständig geleistet hat, hat mindestens so lange zu leisten wie nach dem ersten Halbsatz
(`max 4 (Restübungen + 2)`, ab dem 29. Dezember 2026 `max 6 (Restübungen + 4)`): das
Gesetz nennt beide Halbsätze nebeneinander und sagt nichts über ihr Verhältnis. (3) Die Altersgrenze
nach 35 Jahren gilt bei jedem bereits geleisteten Präsenzdienst („in diesen Fällen“), also auch bei nur
teilweise geleistetem. Grund: Die Vorfassung des § 7 Abs 2 (Fassung vom 1. 1. 1996, `NOR12064605`)
lautete: „Vom Zivildienstpflichtigen, der bereits Präsenzdienst geleistet hat, ist jedoch ein ordentlicher
Zivildienst in der Dauer von mindestens vier Monaten zu leisten; in diesem Fall ist Abs. 1 erster Satz nicht
anzuwenden.“ Dort entfiel die Altersgrenze (Abs 1 Satz 1) also bei jedem bereits geleisteten Präsenzdienst.
Seit der ZDG-Novelle 1996 (Fassung vom 1. 1. 1997, `NOR12065686`) steht derselbe erste Fall mit dem
zweiten (vollständig geleisteter Grundwehrdienst) in einem Satz, und „in diesen Fällen“ (Plural) bezieht sich
auf beide. Die Erläuterungen (Regierungsvorlage 458 BlgNR XX. GP, Art I Z 10,
`https://www.parlament.gv.at/dokument/XX/I/458/fnameorig_139340.html`, zu Art I Z 10 und 11 Abs 2, § 7)
nennen nur die Dauer von zwölf Monaten und den Zuschlag von zwei Monaten und äußern sich zur Altersgrenze nicht;
eine Einschränkung auf den vollständigen Grundwehrdienst ist dort nicht erwähnt. Das ist ein Schluss aus Wortlaut
und Fassungsvergleich; eine Entscheidung des VwGH oder eine Verwaltungsauskunft dazu fanden wir nicht (VwGH zu § 7 ZDG,
16 Treffer, Rechtssätze und Texte zu Abs 1 und 2 gesichtet; Ra 2024/11/0124 betrifft die Zuweisung nach Abs 1).
(4) Maßgeblicher Tag für das Alter ist der Tag der Zuweisung (Satz 2).

Abgefragt (Issue #43, Stand 9. 12. 2026), ohne Treffer zur Frage: OGD-API VwGH mit „Zivildienst“ und „Vollendung des 35. Lebensjahres“
(3 Treffer: Ra 2024/11/0124, 2006/11/0266, 2004/11/0252; alle zu Abs 1, Erlöschen ohne Zuweisung, nicht zu teilweisem
Präsenzdienst) und weitere Suchwortkombinationen („Altersgrenze“, „Präsenzdienst geleistet“, „Truppenübungen“, „Kaderübungen“;
VwGH, VfGH, BVwG); 14 BVwG-Entscheidungstexte 2014 bis 2026 zu Zivildienst und 35. Lebensjahr bzw. Altersgrenze gelesen (Stichwörter
„bereits Präsenzdienst“, „teilweise geleistet“, „§ 7 Abs 2“): keine behandelt die Altersgrenze nach teilweise geleistetem
Präsenzdienst. Fassungen von § 7 ZDG: die vom 1. 1. 1997 bis 31. 12. 2005 (NOR12065686) und die vom 1. 11. 2010 bis
18. 7. 2024 (NOR40122076) haben in Abs 2 denselben Satz „in diesen Fällen ist ordentlicher Zivildienst auch nach
Vollendung des 35. Lebensjahres zu leisten“ wie heute. Materialien zu späteren Novellen nicht gesondert gesucht.

**Wem die neuen Mindestzeiten gelten (Lesart):** Die Novelle hat keine eigene Übergangsregel zu § 7 Abs 2. Das Modell
richtet sich nach dem Tag des Antritts (`antritt`): ab dem 29. Dezember 2026 sechs und vier, davor vier und zwei. Ob ein
schon zuvor zugewiesener, erst danach angetretener Dienst nach neuem Recht zu verlängern ist, ist damit nicht entschieden.
Die Verlängerung um zwei Monate durch Verordnung (§ 1 Abs 5 Z 1 Halbsatz 2) rechnet `dauerMonateMitVerlaengerung`;
`dauerMonate` rechnet ohne sie, solange keine Verordnung erlassen ist.

## Nicht modelliert

* Unterbrechungen (§ 7 Abs 4), Dauer des außerordentlichen Zivildienstes und Einberufung dazu (§ 21; modelliert ist nur die Altersgrenze
  des Abs 3). Teilung (§ 7 Abs 3), Befreiung und
  Aufschub siehe `ZDG.Aufschub`, Verlängerung nach § 16 siehe `ZDG.Dienstfreistellung`.
* Wie die Zivildienstkommission entscheidet (§ 1 Abs 5 Z 3 verlangt nur die Dauer von acht Monaten),
  Zuweisung und Einrichtungen (§§ 4, 8; die Zuweisung selbst teilweise in `ZDG.Zuweisung`).
* Die Anrechnung nur teilweise geleisteter Monate und der Zeitpunkt der Zuweisung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 5, § 7 ZDG, VwGH Ra 2024/11/0124 | `praesenzdienst_nie_laenger`, `mindestens_sechs_monate_neu`, `ab_35_nur_nach_praesenzdienst`

namespace AustrianLawLean.ZDG.Dauer

open Grundlagen
open Grundlagen.Datum

/-- Was die Dauer des ordentlichen Zivildienstes bestimmt. -/
structure Dienst where
  /-- Tag des Antritts des Zivildienstes (§ 1 Abs 5 Z 1 und 2). -/
  antritt : Datum
  /-- § 1 Abs 5 Z 3: Die Zivildienstpflicht wurde durch die Zivildienstkommission oder
      Zivildienstoberkommission verfügt. -/
  verfuegtDurchKommission : Bool := false
  /-- § 7 Abs 2 Satz 1: geleisteter Präsenzdienst in ganzen Monaten. -/
  praesenzMonate : Nat := 0
  /-- § 7 Abs 2 Satz 2: Der Grundwehrdienst wurde bereits vollständig geleistet. -/
  gwdVollstaendig : Bool := false
  /-- § 7 Abs 2 Satz 2: Monate an Truppen- oder Kaderübungen, die noch zu leisten wären. -/
  restuebungenMonate : Nat := 0
  deriving DecidableEq, Repr

/-- § 1 Abs 5 Z 1 bis 3: Dauer des ordentlichen Zivildienstes ohne Anrechnung von Präsenzdienst:
    acht Monate bei Verfügung durch die Kommission, sonst neun Monate bei Antritt nach dem
    31. Dezember 2005, zwölf davor. -/
def grunddauer (d : Dienst) : Nat :=
  if d.verfuegtDurchKommission then 8
  else if 2006 ≤ d.antritt.jahr then 9 else 12

/-- § 7 Abs 2 Satz 2, Halbsatz 1: Mindestdauer mit Präsenzdienst, sechs Monate bei Antritt ab dem 29. Dezember 2026, davor vier. -/
def mindestdauer (d : Dienst) : Nat := if Datum.lt d.antritt Verlaengerung.abNovelle2026 then 4 else 6

/-- § 7 Abs 2 Satz 2, Halbsatz 2: Zuschlag auf die Restübungen nach vollständigem Grundwehrdienst, vier Monate bei Antritt ab dem
    29. Dezember 2026, davor zwei. -/
def zuschlagNachGwd (d : Dienst) : Nat := if Datum.lt d.antritt Verlaengerung.abNovelle2026 then 2 else 4

/-- § 7 Abs 2: Dauer des ordentlichen Zivildienstes in Monaten (ohne Verlängerung nach § 1 Abs 5 Z 1). Ohne Präsenzdienst die
    Grunddauer. Mit teilweise geleistetem Präsenzdienst die Grunddauer abzüglich des Präsenzdienstes, mindestens `mindestdauer`.
    Nach vollständigem Grundwehrdienst `zuschlagNachGwd` Monate mehr als die Restübungen, mindestens `mindestdauer`. -/
def dauerMonate (d : Dienst) : Nat :=
  if d.gwdVollstaendig then max (mindestdauer d) (d.restuebungenMonate + zuschlagNachGwd d)
  else if d.praesenzMonate = 0 then grunddauer d
  else max (mindestdauer d) (grunddauer d - d.praesenzMonate)

/-- § 1 Abs 5 Z 1 Halbsatz 2: Dauer mit einer durch Verordnung festgestellten Verlängerung um zwei Monate ab `verlaengerungAb`.
    Sie steht in Z 1 (ohne anzurechnenden Präsenzdienst, nicht bei Verfügung durch die Kommission). Ist sie in Kraft und zugleich
    Präsenzdienst anzurechnen, ist offen, ob die Anrechnung vom verlängerten Maß geschieht: `none`. -/
def dauerMonateMitVerlaengerung (verlaengerungAb : Option Datum) (d : Dienst) : Option Nat :=
  if !Verlaengerung.verlaengert verlaengerungAb d.antritt || d.verfuegtDurchKommission || d.antritt.jahr < 2006 then
    some (dauerMonate d)
  else if d.praesenzMonate = 0 && !d.gwdVollstaendig then some (dauerMonate d + 2)
  else none

/-- § 7 Abs 1 und 2 letzter Halbsatz: Ist der Zivildienstpflichtige am Tag der Zuweisung noch zum
    ordentlicher Zivildienst verpflichtet? Unter 35 Jahren ja, danach nur, wenn schon Präsenzdienst geleistet
    wurde (ganz oder teilweise; Annahme 3 zu „in diesen Fällen“, Fassungsvergleich). -/
def ordentlicherZivildienstPflicht (geburt zuweisung : Datum) (praesenzdienstGeleistet : Bool) : Bool :=
  praesenzdienstGeleistet || !vollendetAmAnfang geburt zuweisung 35

/-- § 21 Abs 3: Außerordentlicher Zivildienst (Katastrophen) kann nur bis zur Vollendung des 50. Lebensjahres verlangt werden
(Annahme: Vollendung ab Beginn des Geburtstags). -/
def ausserordentlicheZivildienstPflicht (geburt stichtag : Datum) : Bool :=
  !vollendetAmAnfang geburt stichtag 50

/-- Am Tag vor dem 50. Geburtstag besteht die Pflicht noch, am Geburtstag nicht mehr. -/
theorem ausserordentlich_bis_50 :
    ausserordentlicheZivildienstPflicht ⟨1980, 5, 10⟩ ⟨2030, 5, 9⟩ = true ∧
    ausserordentlicheZivildienstPflicht ⟨1980, 5, 10⟩ ⟨2030, 5, 10⟩ = false := by decide

/-- Beispiele: neun Monate heute, zwölf vor 2006, acht bei Verfügung der Kommission; mit drei Monaten
    Präsenzdienst noch sechs; mit vollständigem Grundwehrdienst und zwei Monaten Restübungen sechs. -/
example :
    dauerMonate { antritt := ⟨2027, 1, 1⟩ } = 9 ∧
    dauerMonate { antritt := ⟨2005, 6, 1⟩ } = 12 ∧
    dauerMonate { antritt := ⟨2027, 1, 1⟩, verfuegtDurchKommission := true } = 8 ∧
    dauerMonate { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 3 } = 6 ∧
    dauerMonate { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 8 } = 6 ∧
    dauerMonate { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 6, gwdVollstaendig := true,
                  restuebungenMonate := 2 } = 6 ∧
    dauerMonate { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 6, gwdVollstaendig := true,
                  restuebungenMonate := 5 } = 9 := by
  decide

/-- Stichtag beidseitig (Lesart): am 28. Dezember 2026 gelten vier und zwei Monate, am 29. sechs und vier. -/
example :
    dauerMonate { antritt := ⟨2026, 12, 28⟩, praesenzMonate := 8 } = 4 ∧
    dauerMonate { antritt := ⟨2026, 12, 29⟩, praesenzMonate := 8 } = 6 ∧
    dauerMonate { antritt := ⟨2026, 12, 28⟩, gwdVollstaendig := true, restuebungenMonate := 5 } = 7 ∧
    dauerMonate { antritt := ⟨2026, 12, 29⟩, gwdVollstaendig := true, restuebungenMonate := 5 } = 9 ∧
    mindestdauer { antritt := ⟨2026, 12, 28⟩ } = 4 ∧ zuschlagNachGwd { antritt := ⟨2026, 12, 29⟩ } = 4 := by
  decide

/-- Verlängerung nach Verordnung: ohne Verordnung neun Monate, mit ihr elf ab dem Termin (beidseitig); mit Präsenzdienst offen. -/
example :
    dauerMonateMitVerlaengerung none { antritt := ⟨2029, 1, 1⟩ } = some 9 ∧
    dauerMonateMitVerlaengerung (some ⟨2029, 1, 1⟩) { antritt := ⟨2028, 12, 31⟩ } = some 9 ∧
    dauerMonateMitVerlaengerung (some ⟨2029, 1, 1⟩) { antritt := ⟨2029, 1, 1⟩ } = some 11 ∧
    dauerMonateMitVerlaengerung (some ⟨2029, 1, 1⟩) { antritt := ⟨2029, 1, 1⟩, praesenzMonate := 3 } = none ∧
    dauerMonateMitVerlaengerung (some ⟨2029, 1, 1⟩) { antritt := ⟨2029, 1, 1⟩, gwdVollstaendig := true } = none ∧
    dauerMonateMitVerlaengerung (some ⟨2029, 1, 1⟩) { antritt := ⟨2029, 1, 1⟩, verfuegtDurchKommission := true } = some 8 := by
  decide

/-- Befund: Ohne Präsenzdienst dauert der ordentliche Zivildienst bei Antritt nach dem 31. Dezember
    2005 neun Monate (ohne Verfügung der Kommission). -/
theorem neun_monate_ohne_praesenzdienst (d : Dienst) (h1 : d.verfuegtDurchKommission = false)
    (h2 : 2006 ≤ d.antritt.jahr) (h3 : d.praesenzMonate = 0) (h4 : d.gwdVollstaendig = false) :
    dauerMonate d = 9 := by
  simp [dauerMonate, grunddauer, h1, h2, h3, h4]

/-- Befund: Teilweise geleisteter Präsenzdienst macht den ordentlichen Zivildienst nie länger als ohne
    ihn. -/
theorem praesenzdienst_nie_laenger (d : Dienst) (h : d.gwdVollstaendig = false) :
    dauerMonate d ≤ dauerMonate { d with praesenzMonate := 0 } := by
  have hb : 8 ≤ grunddauer d := by
    unfold grunddauer
    split
    · omega
    · split <;> omega
  have hm : mindestdauer d ≤ 6 := by unfold mindestdauer; split <;> omega
  have h0 : dauerMonate { d with praesenzMonate := 0 } = grunddauer d := by
    simp only [dauerMonate, h, Bool.false_eq_true, ite_false, ite_true]
    rfl
  rw [h0]
  simp only [dauerMonate, h, Bool.false_eq_true, ite_false]
  split
  · exact Nat.le_refl _
  · omega

/-- Befund: Wer schon Präsenzdienst geleistet hat, leistet mindestens vier Monate Zivildienst. -/
theorem mindestens_vier_monate (d : Dienst) (h : 0 < d.praesenzMonate ∨ d.gwdVollstaendig = true) :
    4 ≤ dauerMonate d := by
  have hm : 4 ≤ mindestdauer d := by unfold mindestdauer; split <;> omega
  unfold dauerMonate
  split
  · omega
  · rename_i hg
    split
    · rename_i h0
      rcases h with h | h
      · omega
      · exact absurd h hg
    · omega

/-- Befund: Bei Antritt ab dem 29. Dezember 2026 sind es mindestens sechs Monate. -/
theorem mindestens_sechs_monate_neu (d : Dienst) (h : 0 < d.praesenzMonate ∨ d.gwdVollstaendig = true)
    (ht : Datum.lt d.antritt Verlaengerung.abNovelle2026 = false) : 6 ≤ dauerMonate d := by
  have hm : mindestdauer d = 6 := by simp [mindestdauer, ht]
  unfold dauerMonate
  split
  · omega
  · rename_i hg
    split
    · rename_i h0
      rcases h with h | h
      · omega
      · exact absurd h hg
    · omega

/-- Befund: Nach vollständigem Grundwehrdienst dauert der Zivildienst mindestens zwei Monate mehr als
    die Restübungen. -/
theorem nach_gwd_restuebungen_plus_zwei (d : Dienst) (h : d.gwdVollstaendig = true) :
    d.restuebungenMonate + 2 ≤ dauerMonate d := by
  have hm : 2 ≤ zuschlagNachGwd d := by unfold zuschlagNachGwd; split <;> omega
  simp only [dauerMonate, h, ite_true]
  omega

/-- Befund: Bei Antritt ab dem 29. Dezember 2026 mindestens vier Monate mehr. -/
theorem nach_gwd_restuebungen_plus_vier_neu (d : Dienst) (h : d.gwdVollstaendig = true)
    (ht : Datum.lt d.antritt Verlaengerung.abNovelle2026 = false) : d.restuebungenMonate + 4 ≤ dauerMonate d := by
  have hm : zuschlagNachGwd d = 4 := by simp [zuschlagNachGwd, ht]
  simp only [dauerMonate, h, ite_true]
  omega

/-- Befund: Ab dem 35. Lebensjahr besteht die Pflicht zum ordentlichen Zivildienst nur noch, wenn schon
    Präsenzdienst geleistet wurde (Annahme 3). -/
theorem ab_35_nur_nach_praesenzdienst (geburt zuweisung : Datum) (g : Bool)
    (h : vollendetAmAnfang geburt zuweisung 35 = true) :
    ordentlicherZivildienstPflicht geburt zuweisung g = g := by
  simp [ordentlicherZivildienstPflicht, h]

/-- Beispiele: Mit 34 Jahren und 11 Monaten zugewiesen: Pflicht; am 35. Geburtstag nicht mehr, außer
    nach bereits geleistetem Präsenzdienst (auch nur teilweise geleistetem). -/
example :
    ordentlicherZivildienstPflicht ⟨1992, 5, 10⟩ ⟨2027, 5, 9⟩ false = true ∧
    ordentlicherZivildienstPflicht ⟨1992, 5, 10⟩ ⟨2027, 5, 10⟩ false = false ∧
    ordentlicherZivildienstPflicht ⟨1992, 5, 10⟩ ⟨2027, 5, 10⟩ true = true := by
  decide

/-- Beispiel zu Annahme 3 (Issue #43), beide Lesarten nebeneinander: Wer mit 36 Jahren nach drei Monaten
    Präsenzdienst (Grundwehrdienst nicht vollständig) zugewiesen wird, ist nach der weiten Lesart (jeder
    geleistete Präsenzdienst) noch zu sechs Monaten verpflichtet; nach einer engen Lesart (nur nach vollständigem
    Grundwehrdienst, Parameter `gwdVollstaendig`) wäre er es nicht. Das Modell folgt der weiten Lesart. -/
example :
    let d : Dienst := { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 3 }
    dauerMonate d = 6 ∧
    ordentlicherZivildienstPflicht ⟨1990, 5, 10⟩ ⟨2027, 1, 1⟩ (decide (0 < d.praesenzMonate)) = true ∧
    ordentlicherZivildienstPflicht ⟨1990, 5, 10⟩ ⟨2027, 1, 1⟩ d.gwdVollstaendig = false := by
  decide

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : dauerMonate { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 1 } = 8 ∧
    dauerMonateMitVerlaengerung (some ⟨2005, 1, 1⟩) { antritt := ⟨2005, 6, 1⟩ } = some 12 ∧
    dauerMonateMitVerlaengerung (some ⟨2005, 1, 1⟩) { antritt := ⟨2006, 1, 1⟩ } = some 11 ∧
    dauerMonateMitVerlaengerung none { antritt := ⟨2027, 1, 1⟩, praesenzMonate := 1 } = some 8 := by decide

end AustrianLawLean.ZDG.Dauer

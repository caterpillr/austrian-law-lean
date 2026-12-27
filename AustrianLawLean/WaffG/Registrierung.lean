import AustrianLawLean.WaffG.Kategorien

/-!
# Registrierung, Munition, Wartefrist und große Waffenlager (§§ 15, 16, 31, 33, 41f WaffG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. WaffG 1996 (Gesetzesnummer 10006016):
§ 15 (`NOR40271903`), § 16 (`NOR40271904`), § 31 (`NOR40271916`), § 33 (`NOR40271914`), § 41f
(`NOR40271929`). Eine schon kundgemachte künftige Fassung gibt es nach RIS-Abfrage
(`--datum 2028-01-01`) nicht. Im PLAN stand „§ 16b Verwahren“; § 16b gibt es nicht, die Verwahrung
steht in § 15 und § 16.

Zitate:
* **§ 15 Satz 1 WaffG:** „Schusswaffen und Munition sind sicher zu verwahren.“
* **§ 16 Abs 1 WaffG:** „Wer – aus welchem Grunde immer – 20 oder mehr Schusswaffen in einem
  räumlichen Naheverhältnis zueinander oder Munition in großem Umfang verwahrt, hat darüber die für
  den Verwahrungsort zuständige Behörde in Kenntnis zu setzen und ihr mitzuteilen, durch welche
  Maßnahmen für eine sichere Verwahrung und für Schutz vor unberechtigtem Zugriff Sorge getragen ist.
  Eine weitere derartige Meldung ist erforderlich, wenn sich die Anzahl der verwahrten Waffen seit
  der letzten Mitteilung an die Behörde verdoppelt hat.“
* **§ 31 Abs 1 WaffG:** „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, darf Munition für
  Schusswaffen der Kategorie C nur Inhabern eines entsprechenden Waffenpasses oder einer
  entsprechenden Waffenbesitzkarte (§ 34 Abs. 1) sowie Inhabern einer gültigen Jagdkarte überlassen
  und nur von diesen erworben und besessen werden.“
* **§ 31 Abs 2 WaffG:** „Munition gemäß Abs. 1 darf auch Inhabern einer Waffenbesitzkarte oder eines
  Waffenpasses für Schusswaffen der Kategorie A oder B (§ 17 Abs. 3 oder § 20 Abs. 1), Inhabern einer
  Bewilligung gemäß § 18 Abs. 2 sowie Inhabern einer Registrierungsbestätigung für eine Schusswaffe
  der Kategorie C überlassen und von diesen erworben und besessen werden, wenn die Munition für die
  entsprechende Schusswaffe geeignet ist.“
* **§ 33 Abs 1 WaffG:** „Schusswaffen der Kategorie C sind beim Erwerb unverzüglich vom Erwerber
  (Registrierungspflichtigen) bei einem im Bundesgebiet niedergelassenen, dazu ermächtigten
  Gewerbetreibenden, der zum Handel mit nichtmilitärischen Schusswaffen berechtigt ist, registrieren
  zu lassen. […] Die Registrierungspflicht ist erfüllt, sobald der Registrierungspflichtige die
  Bestätigung in Händen hat.“
* **§ 33 Abs 3 Satz 1 WaffG:** „Im Zuge der Registrierung hat der Gewerbetreibende im Wege des
  Datenfernverkehrs eine Anfrage an die Sicherheitsbehörden zu richten, ob gegen den Betroffenen ein
  Waffenverbot vorliegt.“
* **§ 33 Abs 5 WaffG:** „Die Registrierung ist vom Gewerbetreibenden zu unterlassen, wenn 1. der
  Betroffene die Informationen gemäß Abs. 2 nicht zur Verfügung stellt oder 2. der Betroffene über
  keine entsprechende Bewilligung zum Besitz verfügt oder 3. gegen den Betroffenen ein Waffenverbot
  besteht. Der Gewerbetreibende hat das Unterlassen der Registrierung dem Betroffenen mitzuteilen und
  ihn an seine zuständige Waffenbehörde zu verweisen. Bei Bestehen eines Waffenverbots ist die
  zuständige Waffenbehörde zu verständigen.“
* **§ 33 Abs 7 WaffG:** „Wenn die Überlassung bis zu drei Werktage andauert, ist abweichend von Abs. 1
  keine Registrierung vorzunehmen und haben der Überlasser und Erwerber die Daten gemäß Abs. 2
  mindestens sechs Monate aufzubewahren und auf Verlangen der Behörde zum Zwecke der
  Nachverfolgbarkeit von Schusswaffen zur Verfügung zu stellen.“
* **§ 33 Abs 8 WaffG:** „Ist der Besitz an einer Schusswaffe im Ausland entstanden, so entsteht die
  Registrierungspflicht mit dem Verbringen oder der Einfuhr dieser Waffe ins Bundesgebiet.“
* **§ 41f Abs 1 und 2 WaffG:** „Beim erstmaligen Erwerb einer Schusswaffe darf diese erst nach Ablauf
  von vier Wochen nach Abschluss des maßgeblichen Rechtsgeschäftes an den Erwerber überlassen werden,
  es sei denn, es handelt sich um einen Inhaber eines Waffenpasses oder der Erwerber kann die
  unverzügliche Ausfuhr dieser Waffe oder die unverzügliche Verbringung dieser Waffe in seinen
  Wohnsitzstaat, insbesondere durch einen Erlaubnisschein gemäß § 37, glaubhaft machen. (2) Als
  erstmaliger Erwerb gilt jeder mit einer Eigentumsübertragung verbundene Erwerb, sofern für den
  Erwerber aktuell keine Schusswaffe dieser Kategorie in der Zentralen Informationssammlung
  eingetragen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "WaffG §33" --gericht Vwgh --text` (zwei Treffer) und
`ris.py judikatur "WaffG §41f" --gericht Vwgh` (keine Treffer).
* **VwGH Ra 2016/03/0099** (ECLI:AT:VWGH:2017:RA2016030099.L01), zu § 58 Abs 2 WaffG (Nachregistrierung): Die Nachregistrierungspflicht treffe »ausdrücklich nur ‚Menschen‘, nicht aber juristische Personen«; das Gesetz unterscheide in § 33 Abs 1 »ausdrücklich zwei Fälle […], nämlich
  der Erwerb durch Menschen einerseits und der Erwerb durch eine juristische Person andererseits«. Das
  Modell betrifft nur den Erwerb durch einen Menschen; die juristische Person (Registrierung auf einen
  waffenrechtlichen Verantwortlichen, § 33 Abs 1 Satz 2) ist nicht modelliert.
* Zu § 31 (AP 209c, Gruppe 6): `ris.py judikatur "WaffG §31" --gericht Vwgh --text` (drei Treffer, alle zu § 31 WaffG 1967 und 1986,
  Ausnahmen für Gewerbetreibende und Sachverständige; keiner zur Eignung der Munition).
* **VfGH G 152/2025** vom 28. September 2026 (Dokumentnummer `JFR_20260928_25G00152_01`), zu § 41 Abs 1 WaffG in der Fassung bis 27. April 2026: Die Wortfolge
  „oder Munition in großem Umfang“ war verfassungswidrig, weil dem Gesetz »keine Gesichtspunkte zu entnehmen« sind, die große von kleinen Mengen abgrenzen.
  § 16 Abs 1 verwendet heute dieselben Worte; über ihn hat der Gerichtshof nicht entschieden. Das Merkmal „in einem räumlichen Naheverhältnis zueinander“ ist bestimmt genug, gemeint sein
  können je nach Umständen »Wohnungen, Gebäude oder Liegenschaften«. Zu melden ist auch, wenn die Grenze nur vorübergehend überschritten ist.

## Befunde

* **Waffenverbot oder fehlende Berechtigung verhindern die Registrierung
  (`verbot_verhindert_registrierung`):** Besteht gegen den Erwerber ein Waffenverbot, wird die
  Schusswaffe der Kategorie C nie registriert (§ 33 Abs 5 Z 3); dasselbe gilt für fehlende
  Angaben oder fehlende Besitzberechtigung.
* **Drei Werktage ohne Registrierung (`kurzueberlassung_keine_registrierung`):** Dauert die Überlassung
  bis zu drei Werktage, entfällt die Registrierung; dafür gilt die Aufbewahrungspflicht von sechs
  Monaten (nicht als Frist modelliert, nur als Ergebnis `Vorgang.kurzUeberlassung`).
* **Munition der Kategorie C (`munition_c_ohne_urkunde`):** Ohne eine der in § 31 genannten Urkunden
  (oder Registrierungsbestätigung bei geeigneter Munition) darf niemand Munition für Kategorie C
  erwerben.
* **Wartefrist (`wartefrist_beispiele`):** Der erstmalige Erwerb einer Schusswaffe durch einen
  Erwerber ohne Waffenpass und ohne Ausfuhr erlaubt die Überlassung erst nach Ablauf von 28 Tagen.
* **20 Waffen (`meldepflicht_monoton`):** Ab 20 Waffen am selben Ort ist die Behörde zu informieren; eine
  neue Meldung braucht die Verdopplung gegenüber der letzten.

**Annahmen:** (1) Die Wartefrist von vier Wochen wird in Tagen gezählt (28), der Tag des Abschlusses
zählt nicht mit; „nach Ablauf“ heißt, dass die Überlassung ab dem Tag nach dem 28. Tag zulässig ist.
Ob die Fristregeln des AVG hier gelten, ist nicht entschieden. (2) „Verdoppelt“ in § 16 Abs 1 Satz 2
heißt: mindestens das Doppelte der zuletzt gemeldeten Anzahl. (3) Ob eine „entsprechende Bewilligung
zum Besitz“ (§ 33 Abs 5 Z 2) vorliegt, ist ein Parameter; welches Papier für Kategorie C seit
28. April 2026 genügt (§ 34 Abs 1), rechnet `WaffG.GewehreKategorieC`. (4) „Geeignet“ in § 31 Abs 2 (Munition für die
entsprechende Schusswaffe) wird als technische Passung gelesen (Tatsache, `munitionGeeignet : Bool`), nicht als Wertung; eine
einschlägige Rechtsprechung des VwGH dazu gibt es nach der Abfrage oben nicht. Alle vier Felder von `MunitionErwerber` sind
Pflichtfelder ohne Voreinstellung (Paket H1, Entscheidung 13. 12. 2026, #848), damit »nicht angegeben« nicht wie »nicht geeignet«
aussieht. Wer „geeignet“ als Wertung lesen will, stellt das Feld wie die Felder der Gruppe 6 in `WaffG.Dokumente` auf `Wertung` um.

## Nicht modelliert

* Die sichere Verwahrung selbst (§ 15; Verordnung des Bundesministers für Inneres, 2. WaffV): im Modul
  `WaffG.Verlaesslichkeit` nur als Prognoseparameter und Entziehungsregel; Munition „in großem Umfang“
  (§ 16 Abs 1; das Gesetz nennt keine Menge, siehe VfGH G 152/2025), Vorschreibung ergänzender Sicherungsmaßnahmen und Untersagung (§ 16 Abs 2, 3).
* Die Pflichten des Gewerbetreibenden im Einzelnen (§ 33 Abs 2, 3, 4, 6), die Registrierung für
  juristische Personen, Wohnsitz in anderen Mitgliedstaaten, Verbringen aus dem Ausland (Abs 8) nur
  als Text, Nachregistrierung (§ 58).
* Ein Ausgang »Eignung der Munition nicht festgestellt« (§ 31 Abs 2): `munitionGeeignet` ist eine Tatsache, die der Aufrufer angibt.
* Die Lagerung während der Wartefrist (§ 41f Abs 3) und die Überlassung durch Gewerbetreibende (§ 18
  Abs 3c).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 31, 33, 41f WaffG | `verbot_verhindert_registrierung`, `munition_c_ohne_urkunde`, `munition_eignung_nur_bei_anderer_urkunde`, `munition_beispiele`, `meldepflicht_monoton` (alle vier Felder von `MunitionErwerber` sind Pflichtfelder)

namespace AustrianLawLean.WaffG.Registrierung

open Kategorien

/-! ### Registrierung der Kategorie C (§ 33) -/

/-- Der Erwerb einer Schusswaffe aus der Sicht des Gewerbetreibenden. -/
structure Erwerb where
  kategorie : Kategorie
  /-- Dauer der Überlassung in Werktagen (§ 33 Abs 7). -/
  ueberlassungWerktage : Nat := 100
  /-- Der Erwerber stellt die Informationen nach § 33 Abs 2 zur Verfügung (Ausweis, Berechtigung,
      Waffendaten, Überlasser, Wohnsitzstaat). -/
  informationenVollstaendig : Bool := true
  /-- Der Erwerber hat eine entsprechende Bewilligung zum Besitz (§ 33 Abs 5 Z 2). -/
  besitzBerechtigt : Bool := true
  /-- Gegen den Erwerber besteht ein Waffenverbot (§ 33 Abs 3, Abs 5 Z 3). -/
  waffenverbot : Bool := false
  deriving DecidableEq, Repr

/-- Grund, aus dem die Registrierung zu unterlassen ist (§ 33 Abs 5 Z 1 bis 3). -/
inductive Unterlassung where
  | informationenFehlen
  | keineBewilligung
  | waffenverbot
  deriving DecidableEq, Repr

/-- Ausgang des Registrierungsverfahrens. -/
inductive Vorgang where
  /-- Die Schusswaffe der Kategorie C ist zu registrieren und die Bestätigung auszustellen
      (§ 33 Abs 1 und 6). -/
  | registriert
  /-- Überlassung bis zu drei Werktage: keine Registrierung, Daten sechs Monate aufbewahren
      (§ 33 Abs 7). -/
  | kurzUeberlassung
  /-- Die Registrierung ist zu unterlassen (§ 33 Abs 5). -/
  | unterlassen (grund : Unterlassung)
  /-- Keine Registrierungspflicht nach § 33 (Kategorie A und B haben Bewilligungen). Das heißt nicht,
      dass der Erwerb erlaubt ist. -/
  | keinePflichtNach33
  deriving DecidableEq, Repr

/-- § 33 Abs 1, 5, 7: Registrierung beim Erwerb einer Schusswaffe. -/
def registrierung (e : Erwerb) : Vorgang :=
  if e.kategorie != .c then .keinePflichtNach33
  else if e.ueberlassungWerktage ≤ 3 then .kurzUeberlassung
  else if !e.informationenVollstaendig then .unterlassen .informationenFehlen
  else if !e.besitzBerechtigt then .unterlassen .keineBewilligung
  else if e.waffenverbot then .unterlassen .waffenverbot
  else .registriert

/-- Bei einer Überlassung von mehr als drei Werktagen und einem Waffenverbot gegen den Erwerber wird
    die Schusswaffe der Kategorie C nie registriert (§ 33 Abs 5 Z 3). -/
theorem verbot_verhindert_registrierung (e : Erwerb) (hk : e.kategorie = .c)
    (hw : 3 < e.ueberlassungWerktage) (hv : e.waffenverbot = true) :
    registrierung e ≠ .registriert := by
  have : ¬ e.ueberlassungWerktage ≤ 3 := by omega
  unfold registrierung
  simp [hk, this, hv]
  repeat' split
  all_goals simp

/-- Bis zu drei Werktage: keine Registrierung, auch bei Waffenverbot (das dann nach den anderen
    Vorschriften zu behandeln ist). -/
theorem kurzueberlassung_keine_registrierung (e : Erwerb) (hk : e.kategorie = .c)
    (h : e.ueberlassungWerktage ≤ 3) : registrierung e = .kurzUeberlassung := by
  simp [registrierung, hk, h]

/-- Alle Ausgänge von `registrierung`. -/
theorem registrierung_beispiele :
    registrierung { kategorie := .c } = .registriert ∧
    registrierung { kategorie := .b } = .keinePflichtNach33 ∧
    registrierung { kategorie := .c, ueberlassungWerktage := 3 } = .kurzUeberlassung ∧
    registrierung { kategorie := .c, informationenVollstaendig := false }
      = .unterlassen .informationenFehlen ∧
    registrierung { kategorie := .c, besitzBerechtigt := false } = .unterlassen .keineBewilligung ∧
    registrierung { kategorie := .c, waffenverbot := true } = .unterlassen .waffenverbot ∧
    registrierung { kategorie := .c, ueberlassungWerktage := 4 } = .registriert := by
  decide

/-! ### Munition für Kategorie C (§ 31) -/

/-- Berechtigungen eines Menschen, der Munition für Kategorie C erwerben will. Alle vier Felder sind Tatsachen und Pflichtfelder
    (keine Voreinstellung): Wer ein Feld nicht angibt, bekommt einen Fehler, nicht still »nein« (Paket H1, #848). -/
structure MunitionErwerber where
  /-- Entsprechender Waffenpass oder entsprechende Waffenbesitzkarte (§ 31 Abs 1). -/
  passOderWbk : Bool
  /-- Gültige Jagdkarte (§ 31 Abs 1). -/
  jagdkarte : Bool
  /-- Waffenbesitzkarte oder Waffenpass für Kategorie A oder B, Bewilligung nach § 18 Abs 2 oder
      Registrierungsbestätigung für eine Schusswaffe der Kategorie C (§ 31 Abs 2). -/
  andereUrkunde : Bool
  /-- Die Munition ist für die entsprechende Schusswaffe geeignet (§ 31 Abs 2). Eine technische Tatsache (Kaliber und Bauart passen),
      keine Wertung: Es gibt weder Ermessen noch Prognose noch Abwägung, die Passung ist am Gegenstand festzustellen. Darum bleibt das Feld
      ein `Bool` (AP 209c, Gruppe 6, geprüft; Entscheidung 13. 12. 2026, Paket H1). Es hat keine Voreinstellung: der Aufrufer sagt die Eignung ausdrücklich;
      `false` heißt »nicht geeignet«. Einen Ausgang »Eignung nicht festgestellt« gibt es nicht (unter „Nicht modelliert“); ohne Eignung ist
      `munitionCErlaubt` für den Weg über `andereUrkunde` `false`. -/
  munitionGeeignet : Bool
  deriving DecidableEq, Repr

/-- Muster der Beispiele (Annahme des Beispiels): keine der Berechtigungen und keine geeignete Munition. Die Beispiele und Sätze
    überschreiben, was sie brauchen. -/
def ohneBerechtigung : MunitionErwerber :=
  { passOderWbk := false, jagdkarte := false, andereUrkunde := false, munitionGeeignet := false }

/-- § 31 Abs 1 und 2: Munition für Kategorie C darf überlassen und erworben werden, wenn ein
    Waffenpass, eine Waffenbesitzkarte oder eine Jagdkarte vorliegt, oder eine andere Urkunde nach
    Abs 2 und die Munition geeignet ist. -/
def munitionCErlaubt (e : MunitionErwerber) : Bool :=
  e.passOderWbk || e.jagdkarte || (e.andereUrkunde && e.munitionGeeignet)

/-- Ohne Pass, Waffenbesitzkarte, Jagdkarte oder andere Urkunde gibt es nie Munition für C. -/
theorem munition_c_ohne_urkunde (e : MunitionErwerber) (h1 : e.passOderWbk = false)
    (h2 : e.jagdkarte = false) (h3 : e.andereUrkunde = false) : munitionCErlaubt e = false := by
  simp [munitionCErlaubt, h1, h2, h3]

/-- Mit einer anderen Urkunde (§ 31 Abs 2) hängt die Erlaubnis an der Eignung der Munition; Pass, Waffenbesitzkarte und Jagdkarte
    (§ 31 Abs 1) verlangen sie nicht. -/
theorem munition_eignung_nur_bei_anderer_urkunde (e : MunitionErwerber)
    (h : e.passOderWbk = true ∨ e.jagdkarte = true) : munitionCErlaubt e = true := by
  rcases h with h | h <;> simp [munitionCErlaubt, h]

/-- Beispiele für beide Ausgänge, jedes mit allen vier Feldern (jedes Feld kommt mit beiden Werten vor, wo es das Ergebnis bestimmt):
    Pass oder Waffenbesitzkarte, Jagdkarte, andere Urkunde mit geeigneter und mit ungeeigneter Munition, keine Berechtigung. -/
theorem munition_beispiele :
    munitionCErlaubt { passOderWbk := true, jagdkarte := false, andereUrkunde := false, munitionGeeignet := false } = true ∧
    munitionCErlaubt { passOderWbk := false, jagdkarte := true, andereUrkunde := false, munitionGeeignet := false } = true ∧
    munitionCErlaubt { passOderWbk := false, jagdkarte := false, andereUrkunde := true, munitionGeeignet := true } = true ∧
    munitionCErlaubt { passOderWbk := false, jagdkarte := false, andereUrkunde := true, munitionGeeignet := false } = false ∧
    munitionCErlaubt { passOderWbk := false, jagdkarte := false, andereUrkunde := false, munitionGeeignet := true } = false ∧
    munitionCErlaubt ohneBerechtigung = false := by
  decide

/-! ### Wartefrist (§ 41f) -/

/-- § 41f Abs 1 und 2: Die Wartefrist von vier Wochen (28 Tage) gilt beim erstmaligen Erwerb, also
    wenn für den Erwerber keine Schusswaffe dieser Kategorie in der Zentralen Informationssammlung
    eingetragen ist, außer für Inhaber eines Waffenpasses oder bei glaubhafter unverzüglicher
    Ausfuhr oder Verbringung. -/
def wartefristGilt (erstmalig waffenpass ausfuhr : Bool) : Bool :=
  erstmalig && !waffenpass && !ausfuhr

/-- Die Schusswaffe darf an dem Tag `heute` überlassen werden, wenn die Wartefrist nicht gilt oder
    der 28. Tag nach dem Abschluss des Rechtsgeschäfts (Tageszahl `abschluss`) abgelaufen ist
    (Annahme 1). -/
def ueberlassungErlaubt (abschluss heute : Nat) (erstmalig waffenpass ausfuhr : Bool) : Bool :=
  !wartefristGilt erstmalig waffenpass ausfuhr || abschluss + 28 < heute

/-- Wer einen Waffenpass hat, kann immer sofort übernehmen. -/
theorem waffenpass_ohne_wartefrist (abschluss heute : Nat) (e a : Bool) :
    ueberlassungErlaubt abschluss heute e true a = true := by
  simp [ueberlassungErlaubt, wartefristGilt]

/-- Beispiele für beide Ausgänge. -/
theorem wartefrist_beispiele :
    ueberlassungErlaubt 100 110 true false false = false ∧
    ueberlassungErlaubt 100 128 true false false = false ∧
    ueberlassungErlaubt 100 129 true false false = true ∧
    ueberlassungErlaubt 100 100 false false false = true ∧
    ueberlassungErlaubt 100 100 true false true = true := by
  decide

/-! ### Große Waffenlager (§ 16 Abs 1) -/

/-- § 16 Abs 1: Wer 20 oder mehr Schusswaffen in räumlichem Naheverhältnis verwahrt, hat die
    Behörde zu informieren; eine weitere Meldung ist nötig, wenn sich die Zahl seit der letzten
    Mitteilung verdoppelt hat (Annahme 2). Munition in großem Umfang ist nicht modelliert. -/
def meldepflichtig (anzahl : Nat) (letzteMeldung : Option Nat) : Bool :=
  20 ≤ anzahl &&
    (match letzteMeldung with
     | none => true
     | some m => 2 * m ≤ anzahl)

/-- Die Meldepflicht wächst mit der Zahl der Waffen: Wer bei `a` Waffen melden muss, muss es auch
    bei mehr. -/
theorem meldepflicht_monoton (a a' : Nat) (m : Option Nat) (h : a ≤ a')
    (hm : meldepflichtig a m = true) : meldepflichtig a' m = true := by
  unfold meldepflichtig at *
  cases m <;> simp at * <;> omega

/-- Unter 20 Waffen gibt es nie eine Meldepflicht. -/
theorem unter_zwanzig_keine_meldung (a : Nat) (h : a < 20) (m : Option Nat) :
    meldepflichtig a m = false := by
  have : ¬ 20 ≤ a := by omega
  simp [meldepflichtig, this]

/-- Beispiele für beide Ausgänge. -/
theorem meldepflicht_beispiele :
    meldepflichtig 19 none = false ∧ meldepflichtig 20 none = true ∧
    meldepflichtig 39 (some 20) = false ∧ meldepflichtig 40 (some 20) = true := by
  decide

end AustrianLawLean.WaffG.Registrierung

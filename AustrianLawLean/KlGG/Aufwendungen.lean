import AustrianLawLean.KlGG.Hemmung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kleingartengesetz: Ersatz der Aufwendungen und Ablöse (§§ 9, 11 Abs 5, 15 Abs 2, 16)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, CC BY 4.0.
Keine Rechtsauskunft. Siehe README.

**§ 9 KlGG** (NOR12146554): Abs 1: „Bei Beendigung des Generalpachtverhältnisses kann der Generalpächter vom Grundeigentümer den
Ersatz für die von ihm oder von den Unterpächtern gemachten Aufwendungen beanspruchen, die zur kleingärtnerischen Nutzung
notwendig oder nützlich sind, insbesondere für Obstbäume, Sträucher und sonstige Kulturen; für Baulichkeiten jedoch nur,
wenn sie den Bauvorschriften entsprechend errichtet worden sind. Der Ersatz gebührt nach dem gegenwärtigen Werte, insofern
er den wirklich gemachten Aufwand nicht übersteigt.“ Abs 2: „Endet das Generalpachtverhältnis infolge Zeitablaufes und soll
das Grundstück einer anderen Verwendung als der kleingärtnerischen Nutzung zugeführt werden, so entfällt der
Ersatzanspruch nach Abs. 1, wenn der Grundeigentümer dem Generalpächter erklärt, gegen die Entfernung der Aufwendungen
keinen Einspruch zu erheben. Eine Entfernung der Aufwendungen gegen den Willen des Grundeigentümers ist nur insoweit
zulässig, als sie nicht für den Grundeigentümer notwendig oder nützlich sind.“ Abs 3: „Bei Grundstücken, die im Zeitpunkt
des Abschlusses des Generalpachtvertrages bereits für eine im öffentlichen Interesse gelegene Verwendung bestimmt waren und
nur bis zu ihrer bestimmungsgemäßen Verwendung einstweilen für eine kleingärtnerische Nutzung überlassen werden, kann über
den Ersatz von Aufwendungen im Generalpachtvertrag eine andere Regelung getroffen werden.“

**§ 16 KlGG** (NOR12146561): Abs 1: „Bei Beendigung des Unterpachtverhältnisses kann der Unterpächter vom Generalpächter den
Ersatz für die von ihm gemachten Aufwendungen beanspruchen, die zur kleingärtnerischen Nutzung notwendig oder nützlich
sind, insbesondere für Obstbäume, Sträucher und sonstige Kulturen; für Baulichkeiten jedoch nur, wenn sie den Bauvorschriften
entsprechend errichtet worden sind. Der Ersatz gebührt nach dem gegenwärtigen Werte, insofern er den wirklich gemachten
Aufwand nicht übersteigt.“ Abs 2 Satz 2: „Eine Entfernung der Aufwendungen gegen den Willen des Generalpächters ist im Falle
der Beendigung des Unterpachtverhältnisses infolge Beendigung des Generalpachtverhältnisses (§ 9 Abs. 1) nur insoweit
zulässig, als sie nicht für den Grundeigentümer, in den übrigen Fällen als sie nicht für den Generalpächter notwendig oder
nützlich sind.“

**§ 15 Abs 2 KlGG** (NOR12159417): „Die in den Unterpachtvertrag gemäß Abs. 1 eintretende Person wird mit dem Wert der
Aufwendungen, für die im Falle der Auflösung des Unterpachtverhältnisses im Zeitpunkte des Todes des Unterpächters ein
Entschädigungsanspruch gemäß § 16 Abs. 1 erster Satz gegeben wäre, Schuldner der Verlassenschaft.“

§ 11 Abs 5 steht im Kopf von `KlGG/Pachtzins.lean`.

**§ 1097 ABGB** (NOR12018826; letzter Satz, auf den RS0063741 verweist): „er muß aber den Ersatz längstens binnen sechs Monaten nach
Zurückstellung des Bestandstückes gerichtlich fordern, sonst ist die Klage erloschen“.

## Geltungsbeginn

Die Sechsmonatsfrist: Für Fristen, die zwischen dem 22. März und dem 30. April 2020 liefen, antwortet `klageRechtzeitig` nach
dem rechnerischen Ende `offen` statt `nein`.

§§ 9 und 16 sind, soweit die gelesenen Fassungen reichen, seit 10. Jänner 1959 unverändert; § 15 Abs 2 gilt in der Fassung seit
1. September 1999. Die Geldbeträge haben keinen Stichtag; § 11 Abs 5 stand bis 21. März 1990 inhaltsgleich als Abs 6.

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG §9‘ 4 Treffer, ‚KlGG §16‘ 6, ‚KlGG §11‘ 3; 24. 12. 2026), Wortlaut gelesen:

* **RS0063741** (4 Ob 511/83 u. a.): »Die im KlGG geregelten Ersatzansprüche des Generalpächters oder Unterpächters müssen
  innerhalb der sechsmonatigen Präklusivfrist des § 1097 ABGB gerichtlich geltend gemacht werden.« Modelliert in
  `klageRechtzeitig` und `gerichtlich`.
* **RS0036961** (4 Ob 511/83 u. a., ECLI:AT:OGH0002:1984:RS0036961): Die Frist soll »nach der Beendigung des Bestandverhältnisses
  und der Rückstellung des Bestandgegenstandes möglichst rasch Klarheit über die gegenseitigen Ansprüche der Vertragspartner«
  schaffen.
* **RS0038466** (1 Ob 536/91): »Der Aufwandersatzanspruch des Unterpächters nach § 16 KlGG ist von der Zurückstellung des
  untergepachteten Kleingartens abhängig.« Eine Klage vor der Zurückstellung ergibt darum `offen`, nicht `ja`.
* **RS0063743** (1 Ob 172/63 u. a., zu § 9 Abs 1): »Den Bauvorschriften widersprechende Bauführungen bleiben entschädigungslos,
  hindern jedoch nicht die Entschädigung jener Bauteile, die den Vorschriften entsprechen.« Im Modell ist jeder Bauteil eine
  eigene Aufwendung.
* **RS0126227** (9 Ob 95/09z): § 16 Abs 1 gilt auch für den Unterpächter, der den Garten gekauft hat.
* **RS0063733** (6 Ob 319/68): keine verfassungsrechtlichen Bedenken gegen §§ 7 Abs 4 und 9 Abs 1.

## Befunde

0. Der Ersatz erlischt, wenn er nicht binnen sechs Monaten nach Zurückstellung des Gartens gerichtlich gefordert wird
   (RS0063741 mit § 1097 ABGB); das steht nicht im Kleingartengesetz (`frist_versaeumt`).
1. Ersatz gibt es höchstens in Höhe des gegenwärtigen Werts und höchstens in Höhe des wirklichen Aufwands
   (`ersatz_nie_ueber_wert_und_aufwand`); eine Wertsteigerung über den Aufwand hinaus bringt nichts (`ersatz_wertsteigerung`).
2. Eine nicht bauvorschriftsgemäß errichtete Baulichkeit wird nie ersetzt, auch wenn offen ist, ob sie nützlich ist
   (`bauwidrig_nie_ersetzt`).
3. Endet das Pachtverhältnis nicht durch Zeitablauf, ändert die Erklärung, gegen die Entfernung keinen Einspruch zu erheben,
   am Anspruch nichts (`erklaerung_ohne_zeitablauf_wirkungslos`).
4. **Lesart zu § 15 Abs 2:** Der Verweis nennt nur § 16 Abs 1 erster Satz; die Deckelung mit dem wirklichen Aufwand steht im
   zweiten Satz. Ob die eintretende Person den vollen gegenwärtigen Wert oder höchstens den Aufwand schuldet, lässt der Text
   offen: Das Modell gibt `offen`, sobald sich die beiden Rechnungen unterscheiden (`nachlass_lesarten`).

## Nicht modelliert

* Die Zurechnung mehrerer Aufwendungen, die Fälligkeit des Ersatzanspruchs und eine Hemmung oder Unterbrechung der Frist (außer der COVID-Frage); die
  ziffernmäßige Festsetzung der Entschädigung schon im Kündigungsurteil (§ 7 Abs 4 über § 12 Abs 5 und § 18), bei der die
  Sechsmonatsfrist keine eigene Klage verlangen dürfte (nicht geprüft; `gerichtlich` setzt eine eigene Forderung voraus); dass nach § 9 Abs 1 auch
  Aufwendungen der Unterpächter zählen, ist Sache der Eingabe.
* Wie der gegenwärtige Wert ermittelt wird, und was „notwendig oder nützlich“ ist (Wertung).
* § 16 Abs 3 (abweichende Regelung im Unterpachtvertrag) ist wie § 9 Abs 3 in `abweichendeRegelung` erfasst.
-/

-- Modultabelle: §§ 9, 11 Abs 5, 15 Abs 2, 16 KlGG: Ersatz der Aufwendungen, Entfall, Entfernung, Ablöse | `ersatz_nie_ueber_wert_und_aufwand`, `nachlass_lesarten`

namespace AustrianLawLean.KlGG.Aufwendungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## § 9 Abs 1 und § 16 Abs 1: Höhe des Ersatzes -/

/-- Eine Aufwendung, deren Ersatz geprüft wird. Die Beträge sind Eingaben in Cent. -/
structure Aufwand where
  /-- Wirklich gemachter Aufwand in Cent (§ 9 Abs 1 Satz 2, § 16 Abs 1 Satz 2). -/
  aufwandCent : Nat
  /-- Gegenwärtiger Wert in Cent. -/
  wertCent : Nat
  /-- „zur kleingärtnerischen Nutzung notwendig oder nützlich“ (Wertung). -/
  notwendigOderNuetzlich : Wertung
  /-- Die Aufwendung ist eine Baulichkeit. -/
  baulichkeit : Bool
  /-- Nur bei Baulichkeiten gelesen: den Bauvorschriften entsprechend errichtet. -/
  bauvorschriftsgemaess : Bool
  deriving DecidableEq, Repr

/-- Ergebnis eines Geldanspruchs: keiner, ein Betrag in Cent oder offen. -/
inductive Ersatz where
  | keiner
  | betrag (cent : Nat)
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ersatz := Verfeinerbar.flach .offen

/-- Ein Betrag von 0 Cent ist kein Anspruch. -/
def Ersatz.vonCent (c : Nat) : Ersatz := if c = 0 then .keiner else .betrag c

/-- Baulichkeit, die nicht den Bauvorschriften entsprechend errichtet ist: vom Ersatz ausgeschlossen. -/
def bauwidrig (a : Aufwand) : Bool := a.baulichkeit && !a.bauvorschriftsgemaess

/-- § 9 Abs 1 und § 16 Abs 1: Ersatz nach dem gegenwärtigen Wert, höchstens in Höhe des wirklichen Aufwands. **Vorausgesetzt:**
    Die Aufwendung hat der Anspruchsteller gemacht (§ 16: „von ihm“; § 9: der Generalpächter oder die Unterpächter). Feststehende
    Ausschlüsse (bauwidrige Baulichkeit, nicht notwendig oder nützlich, kein Wert oder Aufwand) gehen der offenen Wertung vor.
    @key 10011324/p9/abs1/satz1, 10011324/p9/abs1/satz2
    @key 10011324/p16/abs1/satz1, 10011324/p16/abs1/satz2 -/
def zuErsetzen (a : Aufwand) : Ersatz :=
  if bauwidrig a then .keiner
  else match a.notwendigOderNuetzlich with
    | .nein => .keiner
    | .ja => .vonCent (min a.wertCent a.aufwandCent)
    | .offen => if min a.wertCent a.aufwandCent = 0 then .keiner else .offen

/-- Ein Musteraufwand: Obstbäume um 500 Euro, heute 400 Euro wert, nützlich. -/
def musterAufwand : Aufwand :=
  { aufwandCent := 50000, wertCent := 40000, notwendigOderNuetzlich := .ja, baulichkeit := false,
    bauvorschriftsgemaess := false }

/-- § 9 Abs 1 Satz 2: Ein Betrag ist nie höher als der gegenwärtige Wert und nie höher als der Aufwand. -/
theorem ersatz_nie_ueber_wert_und_aufwand (a : Aufwand) (c : Nat) (h : zuErsetzen a = .betrag c) :
    c ≤ a.wertCent ∧ c ≤ a.aufwandCent := by
  unfold zuErsetzen Ersatz.vonCent at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · injection h with h; omega
    · split at h <;> simp at h

/-- Eine Wertsteigerung über den Aufwand hinaus bringt nichts: Es bleibt beim Aufwand. -/
theorem ersatz_wertsteigerung (a : Aufwand) (h : a.notwendigOderNuetzlich = .ja) (hb : bauwidrig a = false)
    (hw : a.aufwandCent ≤ a.wertCent) (hp : 0 < a.aufwandCent) : zuErsetzen a = .betrag a.aufwandCent := by
  have hm : min a.wertCent a.aufwandCent = a.aufwandCent := by omega
  simp [zuErsetzen, hb, h, hm, Ersatz.vonCent, Nat.ne_of_gt hp]

/-- § 9 Abs 1 Satz 1: Eine bauwidrige Baulichkeit wird nie ersetzt, gleich wie die Wertung zur Nützlichkeit ausgeht. -/
theorem bauwidrig_nie_ersetzt (a : Aufwand) (h1 : a.baulichkeit = true) (h2 : a.bauvorschriftsgemaess = false) :
    zuErsetzen a = .keiner := by
  simp [zuErsetzen, bauwidrig, h1, h2]

/-- Bei Nicht-Baulichkeiten spielt die Bauvorschrift keine Rolle. -/
theorem kultur_ohne_bauvorschrift (a : Aufwand) (h : a.baulichkeit = false) :
    zuErsetzen { a with bauvorschriftsgemaess := true } = zuErsetzen { a with bauvorschriftsgemaess := false } := by
  simp [zuErsetzen, bauwidrig, h]

/-- Ein entschiedenes Ergebnis hängt nicht davon ab, wie man die offene Wertung zur Nützlichkeit entscheidet. -/
theorem zuErsetzen_monoton (a : Aufwand) :
    Monoton (fun w : Wertung => zuErsetzen { a with notwendigOderNuetzlich := w }) := by
  intro w w' h
  rcases h with rfl | rfl
  · show Verfeinerbar.Verfeinert _ _
    by_cases hb : bauwidrig { a with notwendigOderNuetzlich := Wertung.offen } = true
    · have hb' : bauwidrig { a with notwendigOderNuetzlich := w' } = true := hb
      simp only [zuErsetzen, ite_eq_left hb, ite_eq_left hb']
      exact Or.inr rfl
    · have hb' : ¬ bauwidrig { a with notwendigOderNuetzlich := w' } = true := hb
      by_cases hm : min a.wertCent a.aufwandCent = 0
      · simp only [zuErsetzen, ite_eq_right hb, ite_eq_right hb', ite_eq_left hm]
        cases w' <;> simp [Ersatz.vonCent, hm] <;> exact Or.inr rfl
      · simp only [zuErsetzen, ite_eq_right hb, ite_eq_right hb', ite_eq_right hm]
        exact Or.inl rfl
  · exact Or.inr rfl

/-- Beispiele: Obstbäume: 400 Euro; bauwidrige Hütte: nichts; nützlich offen: offen; wertlos: nichts, auch wenn offen. -/
theorem zuErsetzen_beispiele :
    zuErsetzen musterAufwand = .betrag 40000 ∧
    zuErsetzen { musterAufwand with baulichkeit := true } = .keiner ∧
    zuErsetzen { musterAufwand with baulichkeit := true, bauvorschriftsgemaess := true } = .betrag 40000 ∧
    zuErsetzen { musterAufwand with notwendigOderNuetzlich := .offen } = .offen ∧
    zuErsetzen { musterAufwand with notwendigOderNuetzlich := .offen, wertCent := 0 } = .keiner ∧
    zuErsetzen { musterAufwand with notwendigOderNuetzlich := .nein } = .keiner := by
  decide

/-! ## § 9 Abs 2 und § 16 Abs 2: Entfall und Entfernung -/

/-- § 9 Abs 2 Satz 1, § 16 Abs 2 Satz 1: Der Anspruch entfällt nur, wenn alle drei Voraussetzungen zusammentreffen:
    Ende durch Zeitablauf, künftig andere als kleingärtnerische Verwendung, Erklärung, gegen die Entfernung keinen Einspruch zu
    erheben.
    @key 10011324/p9/abs2/satz1, 10011324/p16/abs2/satz1 -/
def anspruchEntfaellt (endetDurchZeitablauf andereVerwendung erklaerungKeinEinspruch : Bool) : Bool :=
  endetDurchZeitablauf && andereVerwendung && erklaerungKeinEinspruch

/-- Der Ersatz nach Beendigung des Pachtverhältnisses (Abs 1 mit dem Entfall nach Abs 2 Satz 1). -/
def nachBeendigung (a : Aufwand) (endetDurchZeitablauf andereVerwendung erklaerung : Bool) : Ersatz :=
  if anspruchEntfaellt endetDurchZeitablauf andereVerwendung erklaerung then .keiner else zuErsetzen a

/-- Ohne Zeitablauf (etwa bei Kündigung) ändert die Erklärung nichts am Anspruch. -/
theorem erklaerung_ohne_zeitablauf_wirkungslos (a : Aufwand) (v e e' : Bool) :
    nachBeendigung a false v e = nachBeendigung a false v e' := by
  simp [nachBeendigung, anspruchEntfaellt]

/-- Bleibt die kleingärtnerische Nutzung, entfällt der Anspruch auch bei Zeitablauf und Erklärung nicht. -/
theorem weiternutzung_kein_entfall (a : Aufwand) (z e : Bool) : nachBeendigung a z false e = zuErsetzen a := by
  simp [nachBeendigung, anspruchEntfaellt]

/-- Ohne Erklärung bleibt der Anspruch. -/
theorem ohne_erklaerung_kein_entfall (a : Aufwand) (z v : Bool) : nachBeendigung a z v false = zuErsetzen a := by
  simp [nachBeendigung, anspruchEntfaellt]

/-- Alle drei zusammen: kein Anspruch. -/
theorem klgg_entfall_beispiele :
    nachBeendigung musterAufwand true true true = .keiner ∧
    nachBeendigung musterAufwand true true false = .betrag 40000 ∧
    nachBeendigung musterAufwand true false true = .betrag 40000 ∧
    nachBeendigung musterAufwand false true true = .betrag 40000 := by
  decide

/-- Wessen Nutzen die Entfernung gegen den Willen sperrt. -/
inductive Seite where
  | grundeigentuemer
  | generalpaechter
  deriving DecidableEq, Repr

/-- § 9 Abs 2 Satz 2 (Generalpacht) und § 16 Abs 2 Satz 2 (Unterpacht): maßgeblich ist bei der Generalpacht der
    Grundeigentümer, bei der Unterpacht ebenfalls, wenn sie mit der Generalpacht endet, sonst der Generalpächter.
    @key 10011324/p9/abs2/satz2, 10011324/p16/abs2/satz2 -/
def massgeblicheSeite (unterpacht wegenEndeDerGeneralpacht : Bool) : Seite :=
  if unterpacht && !wegenEndeDerGeneralpacht then .generalpaechter else .grundeigentuemer

/-- Ergebnis zur Entfernung gegen den Willen. Der Text sagt „nur insoweit zulässig, als“: eine notwendige Bedingung; ist sie
    erfüllt, sagt er nicht, dass die Entfernung darf (`schrankeGreiftNicht`). -/
inductive Entfernung where
  | ausgeschlossen
  | schrankeGreiftNicht
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2 Satz 2, § 16 Abs 2 Satz 2: Die Entfernung gegen den Willen ist ausgeschlossen, soweit die Aufwendung für die
    maßgebliche Seite notwendig oder nützlich ist. -/
def entfernungGegenWillen (nuetzlichEigentuemer nuetzlichGeneralpaechter : Wertung) (unterpacht wegenEnde : Bool) :
    Entfernung :=
  match (match massgeblicheSeite unterpacht wegenEnde with
    | .grundeigentuemer => nuetzlichEigentuemer
    | .generalpaechter => nuetzlichGeneralpaechter) with
  | .ja => .ausgeschlossen
  | .nein => .schrankeGreiftNicht
  | .offen => .offen

/-- Bei der Generalpacht zählt der Nutzen für den Generalpächter nicht. -/
theorem generalpacht_nur_eigentuemer (e g g' : Wertung) (w : Bool) :
    entfernungGegenWillen e g false w = entfernungGegenWillen e g' false w := by
  simp [entfernungGegenWillen, massgeblicheSeite]

/-- Endet die Unterpacht mit der Generalpacht, zählt nur der Grundeigentümer. -/
theorem unterpacht_mit_generalpacht (e g g' : Wertung) :
    entfernungGegenWillen e g true true = entfernungGegenWillen e g' true true := by
  simp [entfernungGegenWillen, massgeblicheSeite]

/-- Endet die Unterpacht aus anderem Grund, zählt nur der Generalpächter. -/
theorem unterpacht_sonst_generalpaechter (e e' g : Wertung) :
    entfernungGegenWillen e g true false = entfernungGegenWillen e' g true false := by
  simp [entfernungGegenWillen, massgeblicheSeite]

/-- Jeder Ausgang kommt vor. -/
theorem klgg_entfernung_beispiele :
    entfernungGegenWillen .ja .nein false false = .ausgeschlossen ∧
    entfernungGegenWillen .ja .nein true false = .schrankeGreiftNicht ∧
    entfernungGegenWillen .nein .ja true false = .ausgeschlossen ∧
    entfernungGegenWillen .nein .ja true true = .schrankeGreiftNicht ∧
    entfernungGegenWillen .offen .ja false false = .offen := by
  decide

/-! ## § 9 Abs 3 und § 16 Abs 3: abweichende Regelung -/

/-- § 9 Abs 3, § 16 Abs 3: Eine andere Regelung über den Ersatz ist möglich, wenn das Grundstück beim Abschluss des
    Generalpachtvertrags schon für eine Verwendung im öffentlichen Interesse bestimmt war **und** nur einstweilen
    kleingärtnerisch genutzt wird. Für andere Grundstücke sagt Abs 3 nichts (`none`).
    @key 10011324/p9/abs3, 10011324/p16/abs3 -/
def abweichendeRegelung (beiAbschlussBestimmt nurEinstweilen : Bool) : Option Bool :=
  if beiAbschlussBestimmt && nurEinstweilen then some true else none

/-- Nur beides zusammen öffnet die Abweichung; `some false` kommt nie heraus. -/
theorem klgg_abweichung_beispiele :
    abweichendeRegelung true true = some true ∧ abweichendeRegelung true false = none ∧
    abweichendeRegelung false true = none ∧ ∀ a b, abweichendeRegelung a b ≠ some false := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  intro a b
  cases a <;> cases b <;> decide

/-! ## Die Sechsmonatsfrist (RS0063741, § 1097 ABGB) -/

/-- Ist die gerichtliche Forderung am Tag `klage` rechtzeitig: längstens sechs Monate nach der Zurückstellung? Das Ende auf
    einem freien Tag rückt nach der Regel `r` (im Zivilrecht `Regel.zivilrecht`). Eine Klage vor der Zurückstellung ist
    `offen` (RS0038466: Der Anspruch hängt von der Zurückstellung ab). Ein `nein` wird im Zeitraum `Hemmung.imCovidZeitraum` zu
    `offen`, aber nur, solange auch 40 zusätzliche Tage noch reichen könnten. Für eine Zurückstellung vor 2000 rechnet das
    Modell nicht (`offen`): Die Tageszählung beginnt 2000. -/
def klageRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (zurueckstellung klage : Datum) : Wertung :=
  if zurueckstellung.jahr < 2000 || Datum.lt klage zurueckstellung then .offen
  else
    let ende := r.ende k (Datum.plusMonate zurueckstellung 6).toTag
    match ende.rechtzeitig klage.toTag with
    | .nein =>
      if Hemmung.imCovidZeitraum zurueckstellung ende.spaet && klage.toTag ≤ (r.ende k (ende.spaet + 40)).spaet then .offen else .nein
    | w => w

/-- Was aus einem Anspruch `e` wird, wenn er am Tag `klage` gerichtlich gefordert wird (§ 1097 ABGB, RS0063741). -/
def gerichtlich (r : Fristende.Regel) (k : Fristende.Fristkalender) (zurueckstellung klage : Datum) (e : Ersatz) : Ersatz :=
  match klageRechtzeitig r k zurueckstellung klage with
  | .ja => e
  | .nein => .keiner
  | .offen => if e = .keiner then .keiner else .offen

/-- Nach Fristablauf gibt es nichts mehr, gleich wie hoch der Anspruch war. -/
theorem frist_versaeumt (r : Fristende.Regel) (k : Fristende.Fristkalender) (z s : Datum) (e : Ersatz)
    (h : klageRechtzeitig r k z s = .nein) : gerichtlich r k z s e = .keiner := by
  simp [gerichtlich, h]

/-- Die Frist gibt nie mehr, als der Anspruch war: Das Ergebnis ist der Anspruch, keiner oder offen. -/
theorem gerichtlich_nie_mehr (r : Fristende.Regel) (k : Fristende.Fristkalender) (z s : Datum) (e : Ersatz) :
    gerichtlich r k z s e = e ∨ gerichtlich r k z s e = .keiner ∨ gerichtlich r k z s e = .offen := by
  unfold gerichtlich
  split
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · split
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)

/-- Grenzfälle: Zurückstellung am 15. Mai 2027, Klage bis Montag, 15. November. Zurückstellung am 1. Mai 2027: Die sechs Monate
    enden rechnerisch am 1. November (Allerheiligen, ein Montag) und rücken auf den 2. November. Zurückstellung am
    31. August 2027: Ende am 29. Februar 2028 (Schalttag). Vor der Zurückstellung: offen. -/
theorem klgg_klagefrist_grenzen :
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 15⟩ ⟨2027, 11, 15⟩ = .ja ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 15⟩ ⟨2027, 11, 16⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 1⟩ ⟨2027, 11, 2⟩ = .ja ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 1⟩ ⟨2027, 11, 3⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = .ja ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 15⟩ ⟨2027, 5, 14⟩ = .offen ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2019, 9, 20⟩ ⟨2020, 4, 1⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2019, 9, 21⟩ ⟨2020, 4, 1⟩ = .offen ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2019, 9, 21⟩ ⟨2021, 1, 1⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2020, 3, 1⟩ ⟨2020, 10, 1⟩ = .offen ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2020, 3, 1⟩ ⟨2021, 1, 1⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2020, 4, 30⟩ ⟨2020, 11, 15⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2020, 4, 29⟩ ⟨2020, 11, 15⟩ = .offen ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2020, 5, 1⟩ ⟨2020, 11, 15⟩ = .nein ∧
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨1999, 12, 31⟩ ⟨2027, 1, 4⟩ = .offen := by
  decide +kernel

/-! ## § 15 Abs 2: Schuld der eintretenden Person gegenüber der Verlassenschaft -/

/-- § 15 Abs 2: Wert der Aufwendungen, für die ein Anspruch nach § 16 Abs 1 erster Satz bestünde. Die Deckelung mit dem
    Aufwand steht in Satz 2, den der Verweis nicht nennt. **Lesart offen:** Wert ohne Deckel oder wie § 16 Abs 1 Satz 2;
    stimmen beide überein, steht der Betrag, sonst `offen`.
    @key 10011324/p15/abs2 -/
def nachlassSchuld (a : Aufwand) : Ersatz :=
  if bauwidrig a then .keiner
  else if a.wertCent = 0 then .keiner
  else match a.notwendigOderNuetzlich with
    | .nein => .keiner
    | .ja => if a.wertCent ≤ a.aufwandCent then .betrag a.wertCent else .offen
    | .offen => .offen

/-- Ist der Wert höchstens der Aufwand, stimmen beide Lesarten mit dem Ersatz nach § 16 Abs 1 überein. -/
theorem nachlass_wie_ersatz (a : Aufwand) (h : a.wertCent ≤ a.aufwandCent)
    (hn : a.notwendigOderNuetzlich = .ja) : nachlassSchuld a = zuErsetzen a := by
  have hm : min a.wertCent a.aufwandCent = a.wertCent := by omega
  unfold nachlassSchuld zuErsetzen Ersatz.vonCent
  by_cases hb : bauwidrig a = true
  · simp [hb]
  · by_cases h0 : a.wertCent = 0
    · simp [hb, hn, h0]
    · simp [hb, hn, hm, h, h0]

/-- Die beiden Lesarten fallen auseinander: Bäume um 300 Euro, heute 450 Euro wert. -/
theorem nachlass_lesarten :
    nachlassSchuld { musterAufwand with aufwandCent := 30000, wertCent := 45000 } = .offen ∧
    zuErsetzen { musterAufwand with aufwandCent := 30000, wertCent := 45000 } = .betrag 30000 ∧
    nachlassSchuld musterAufwand = .betrag 40000 ∧
    nachlassSchuld { musterAufwand with baulichkeit := true } = .keiner := by
  decide

/-! ## § 11 Abs 5: Ablöse -/

/-- § 11 Abs 5 Satz 1 und 2: Der Teil der Ablöse, der die dem bisherigen Unterpächter nach § 16 Abs 1 geleistete
    Entschädigung übersteigt (mehr als diese darf der Generalpächter nach Satz 1 nicht verlangen; Satz 2 regelt den Überschuss).
    @key 10011324/p11/abs5/satz1
    @key 10011324/p11/abs5/satz2 -/
def ueberschussCent (abloeseCent entschaedigungCent : Nat) : Nat := abloeseCent - entschaedigungCent

/-- § 11 Abs 5 Satz 2: Zurückzufordern ist der Überschuss, innerhalb eines Jahres ab der Leistung
    (`KlGG.Pachtzins.abloeseRueckforderbar`; Verschiebung nach der Regel `r`). Für Leistungen vor 2000 rechnet das Modell die
    Frist nicht (`offen`); reichte die Frist in die COVID-Zeit, wird aus `nein` ein `offen` (`Hemmung.covidOffen`).
    @key 10011324/p11/abs5/satz2 -/
def abloeseRueckforderung (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (abloeseCent entschaedigungCent : Nat) : Ersatz :=
  if ueberschussCent abloeseCent entschaedigungCent = 0 then .keiner
  else if leistung.jahr < 2000 then .offen
  else match Hemmung.covidOffen r k leistung (r.ende k (Datum.plusJahre leistung 1).toTag).spaet stichtag
      (Pachtzins.abloeseRueckforderbar r k leistung stichtag) with
    | .ja => .betrag (ueberschussCent abloeseCent entschaedigungCent)
    | .nein => .keiner
    | .offen => .offen

/-- Eine Ablöse bis zur Höhe der Entschädigung ist nie zurückzufordern, zu keinem Zeitpunkt und nach keiner Regel. -/
theorem abloese_bis_entschaedigung (r : Fristende.Regel) (k : Fristende.Fristkalender) (l s : Datum) (a e : Nat)
    (h : a ≤ e) : abloeseRueckforderung r k l s a e = .keiner := by
  have : ueberschussCent a e = 0 := by unfold ueberschussCent; omega
  simp [abloeseRueckforderung, this]

/-- Nie wird mehr als die Ablöse zurückgefordert, und nie mehr als ihr Überschuss. -/
theorem rueckforderung_hoechstens_ueberschuss (r : Fristende.Regel) (k : Fristende.Fristkalender) (l s : Datum)
    (a e c : Nat) (h : abloeseRueckforderung r k l s a e = .betrag c) : c = a - e ∧ e < a := by
  unfold abloeseRueckforderung ueberschussCent at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h <;> simp at h
      omega

/-- Entschädigung 1 000 Euro, Ablöse 1 500 Euro, gezahlt am 10. Mai 2027: am 10. Mai 2028 500 Euro zurückzufordern, am
    11. Mai nicht mehr. -/
theorem abloese_beispiel :
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ 150000 100000
      = .betrag 50000 ∧
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ 150000 100000 = .keiner ∧
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ 100000 100000 = .keiner := by
  decide +kernel

/-- Sperre vor 2000 und COVID-Zeit: Ablöse vom 31. Dezember 1999 ist nicht gerechnet, vom 1. Jänner 2000 schon; das Jahr ab
    dem 10. Mai 2019 lief im Frühjahr 2020. -/
example :
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨1999, 12, 31⟩ ⟨2027, 1, 4⟩ 150000 100000 = .offen ∧
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2000, 1, 1⟩ ⟨2027, 1, 4⟩ 150000 100000 = .keiner ∧
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2019, 5, 10⟩ ⟨2020, 6, 1⟩ 150000 100000 = .offen ∧
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2019, 5, 10⟩ ⟨2021, 1, 1⟩ 150000 100000 = .keiner := by
  decide +kernel

end AustrianLawLean.KlGG.Aufwendungen

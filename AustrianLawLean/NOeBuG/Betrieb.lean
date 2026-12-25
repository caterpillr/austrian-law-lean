import AustrianLawLean.NOeBuG.Ausschank
import AustrianLawLean.Buschenschank.Fristen

/-!
# NÖ Buschenschankgesetz: Zukauf, Herkunft, Standort, Speisen, Aushang und Strafen (§§ 3, 4, 5, 10, 11, 13 NÖ BuG)

Quelle: RIS, Landesrecht konsolidiert Niederösterreich, Fassung vom 25. Dezember 2026, Gesetzesnummer 20000917:
§ 3 (`LNO40009125`), § 4 (`LNO40009126`), § 5 (`LNO40009127`), § 10 (`LNO40009132`), § 11 (`LNO40009133`),
§ 13 (`LNO40009135`), alle im RIS seit 1. 1. 2015.

§ 3 Abs 2: „… auf Zukauf von höchstens 1500 l Wein oder 2000 kg Trauben pro Hektar bewirtschafteter Betriebsfläche
(Weinbau) und Kalenderjahr wird durch dieses Gesetz nicht berührt.“
§ 3 Abs 4: „Der Zukauf von nicht haltbar gemachtem Traubensaft, Most, Preßobst, Obstsaft oder Obstwein (Obstmost) ist
nicht zulässig.“
§ 4 Abs 2: „… spätestens seit dem Jahre 1965 von einer in Niederösterreich gelegenen landwirtschaftlichen
Hauptbetriebsstätte (§ 5 Abs. 5) aus bewirtschaftet wird und von der Grenze der Gemeinde der landwirtschaftlichen
Hauptbetriebsstätte nicht mehr als zehn Kilometer (Luftlinie) entfernt ist.“
§ 5 Abs 3: „Unbeschadet der Abs. 1 und 2 darf der Buschenschank zu gleicher Zeit nur in einem Standort ausgeübt werden.“
§ 11: „… von höchstens zwei Sorten eines alkoholfreien, kohlesäurehältigen Erfrischungsgetränkes zulässig.“,
„… die Verabreichung von kalten Speisen mit Ausnahme von Süßwaren gestattet.“
§ 13 Abs 1: „… mit Geldstrafe bis zu € 730,– zu bestrafen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH nach der Norm „BuschenschankG NÖ“: 7 Treffer. VwGH 30. 9. 1997, 96/01/0060
(ECLI:AT:VWGH:1997:1996010060.X01): Nachbarn haben keinen Anspruch, an einem Verfahren zur Genehmigung des
Buschenschankes teilzunehmen oder eines zur Einschränkung zu beantragen. VwGH 12. 4. 1989, 86/01/0286
(ECLI:AT:VWGH:1989:1986010286.X01): Die Anforderungen des § 6 Abs 1 stellen nicht auf Bewilligungen ab, die Behörde
muss ihr Vorliegen prüfen. VwGH 7. 6. 2000, 2000/01/0150 (ECLI:AT:VWGH:2000:2000010150.X01): Die Untersagung nach § 9
ist keine Aufgabe des eigenen Wirkungsbereichs. Diese Entscheidungen betreffen Verfahrensfragen, keine der hier
gerechneten Grenzen.
VfGH 4. 10. 2003, G9/02 (ECLI:AT:VFGH:2003:G9.2002), Leitsatz zu § 11 in der damaligen Fassung: Der Ausschluss warmer
Speisen ist kompetenzrechtlich geboten, und die Auswahl der gestatteten Mehlspeisen liegt im Gestaltungsspielraum des
Landesgesetzgebers; kein Verstoß gegen Gleichheitssatz und Erwerbsausübungsfreiheit.
VfGH nach der Norm ‚BuschenschankG NÖ‘ abgefragt: 1 Treffer (dieser).

## Lesarten

* **Wein oder Trauben (§ 3 Abs 2).** Wer beides zukauft, bekommt `offen`: Der Wortlaut sagt nicht, ob die beiden Mengen
  nebeneinander gelten oder anzurechnen sind.
* **Mehlspeisen (§ 11).** Die Aufzählung wird als abschließend gelesen („An Mehlspeisen dürfen jedoch …“); so auch der Rechtssatz
  zu VfGH G9/02. Warm sind auch die genannten Mehlspeisen nicht gestattet (kalte Speisen).
* **„aus eigener Erzeugung“ (§ 11)** wird nur auf die Obstkuchen bezogen; ob es für alle genannten Mehlspeisen gilt,
  prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem 1. 1. 2015 (ab dem das RIS diese Fassung führt) `none`. § 14 Abs 2
ließ den zweiten Satz des § 7 Abs 2 mit Ablauf des 31. Dezember 2021 außer Kraft treten; § 7 rechnet `NOeBuG.Ausschank`.

## Befunde

* **Standort.** In der Gemeinde der Erzeugungsstätte hängt die Zulässigkeit im Modell weder von Entfernung noch von
  Nachbarschaft ab, nur davon, dass nicht gleichzeitig an einem anderen Standort ausgeschenkt wird (`standort_erzeugung`).

## Nicht modelliert

* § 6 Abs 1 und 2 (Anforderungen an Räume, Zulassung anderer Räume durch die Gemeinde), § 12 (eigener Wirkungsbereich).
* § 10 Abs 1 zweiter und dritter Satz (Führungsrecht, keine Täuschung), Abs 3 (Anschlag des Gesetzes) und die Verordnung nach § 7 Abs 3 samt ihrer Strafbarkeit.
* § 14 (Inkrafttreten) außer dem Außerkrafttreten.
* Die Zukaufregeln der Gewerbeordnung selbst und das Verhältnis der Buschenschank zur Gewerbeordnung 1994 (§ 111 Abs 2 Z 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 10, 11, 13 NÖ BuG | `zukauf_haltbar_grenze`, `standort_erzeugung`

namespace AustrianLawLean.NOeBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Buschenschank

/-- Inkrafttreten der angewendeten Fassung laut RIS. -/
def fassungAb : Datum := ⟨2015, 1, 1⟩

/-! ## Zukauf (§ 3 Abs 2 bis 4) -/

/-- § 3 Abs 2: Bleibt der Zukauf im Rahmen des Rechts nach der Gewerbeordnung, das das Gesetz nicht berührt?
    Höchstens 1 500 l Wein oder 2 000 kg Trauben je Hektar und Kalenderjahr, also 15 l oder 20 kg je Ar.
    Bei Zukauf von beidem `offen`, wenn jede Menge für sich im Rahmen bleibt. -/
def zukaufImGewRahmen (stichtag : Datum) (weinLiter traubenKg flaecheAr : Nat) : Option Wertung :=
  abFassung fassungAb stichtag
    (if 15 * flaecheAr < weinLiter ∨ 20 * flaecheAr < traubenKg then .nein
     else if weinLiter = 0 ∨ traubenKg = 0 then .ja else .offen)

/-- § 3 Abs 3: Zukauf haltbar gemachten heimischen Traubensafts ist zulässig, soweit er die Menge an Trauben nicht
    übersteigt, die aus eigener Fechsung nicht für Wein, Alkoholhältiges, Most oder Sturm verwendet wird. Mengen in
    Kilogramm Trauben. Über Saft, der nicht heimisch ist, sagt der Absatz nichts (`none`). Mehr verwendet als gefechst (`verwendetKg >
    fechsungKg`) ist keine mögliche Eingabe: ebenfalls `none`. -/
def haltbarerSaftZulaessig (stichtag : Datum) (heimisch : Bool) (zukaufKg fechsungKg verwendetKg : Nat) : Option Bool :=
  if heimisch && decide (verwendetKg ≤ fechsungKg) then abFassung fassungAb stichtag (decide (zukaufKg ≤ fechsungKg - verwendetKg)) else none

/-- Zugekaufte Waren des § 3 Abs 3 und 4. -/
inductive Zukaufware where
  | haltbarerTraubensaft
  | nichtHaltbarerTraubensaft
  | most
  | pressobst
  | obstsaft
  | obstwein
  deriving Repr, DecidableEq

/-- § 3 Abs 4: Diese Waren dürfen nicht zugekauft werden. Den haltbar gemachten Traubensaft nennt der Absatz nicht
    (`none`; siehe `haltbarerSaftZulaessig`). **Lesart:** ‚nicht haltbar gemachtem‘ bezieht sich nur auf den Traubensaft;
    Most, Preßobst, Obstsaft und Obstwein sind danach verboten, ob haltbar gemacht oder nicht. -/
def zukaufVerboten (stichtag : Datum) (w : Zukaufware) : Option Bool :=
  if w = .haltbarerTraubensaft then none else abFassung fassungAb stichtag true

/-! ## Herkunft des Rohprodukts (§ 4) -/

/-- § 4 Abs 2: Lage einer Fläche außerhalb Niederösterreichs. `seitJahr` ist das Jahr, seit dem sie von der Hauptbetriebsstätte
    aus bewirtschaftet wird; `entfernungMeter` zur Grenze der Gemeinde der Hauptbetriebsstätte. -/
structure Herkunft where
  inNoe : Bool
  vonNoeHauptbetrieb : Bool
  seitJahr : Nat
  entfernungMeter : Nat
  deriving Repr, DecidableEq

/-- § 4 Abs 1 und 2: Darf Wein, Obstwein, Most oder Saft aus diesem Rohprodukt ausgeschenkt werden? „Spätestens seit
    dem Jahre 1965“ umfasst 1965 selbst. Über selbstgebrannte Getränke sagt § 4 nichts. -/
def herkunftZulaessig (stichtag : Datum) (h : Herkunft) : Option Bool :=
  abFassung fassungAb stichtag
    (h.inNoe || (h.vonNoeHauptbetrieb && decide (h.seitJahr ≤ 1965) && decide (h.entfernungMeter ≤ 10000)))

/-! ## Standort (§ 5) -/

/-- Lage des Ausschankortes. -/
structure Ausschankort where
  /-- Gemeinde der Erzeugungsstätte. -/
  gemeindeErzeugung : Bool
  /-- Gemeinde der Haupt- oder Nebenbetriebsstätte. -/
  gemeindeBetrieb : Bool
  /-- Die beiden Gemeinden grenzen aneinander. -/
  angrenzend : Bool
  /-- Luftlinie zwischen Betriebsstätte und Erzeugungsstätte in Metern. -/
  entfernungMeter : Nat
  /-- Schon an einem anderen Standort wird zur gleichen Zeit ausgeschenkt. -/
  andererStandortOffen : Bool
  deriving Repr, DecidableEq

/-- § 5 Abs 1 bis 3: Darf der Buschenschank an diesem Ort zu dieser Zeit ausgeübt werden? -/
def standortZulaessig (stichtag : Datum) (o : Ausschankort) : Option Bool :=
  abFassung fassungAb stichtag
    ((o.gemeindeErzeugung || (o.gemeindeBetrieb && (o.angrenzend || decide (o.entfernungMeter ≤ 10000)))) &&
      !o.andererStandortOffen)

/-! ## Getränke, Speisen, Aushang und Unterhaltung (§§ 10, 11) -/

/-- § 11 erster Satz: Von alkoholfreien kohlesäurehältigen Erfrischungsgetränken sind höchstens zwei Sorten zulässig. -/
def erfrischungsSortenZulaessig (stichtag : Datum) (sorten : Nat) : Option Bool :=
  abFassung fassungAb stichtag (decide (sorten ≤ 2))

/-- Speisen nach § 11. -/
inductive Speise where
  | kalteSpeise
  | suesswaren
  | grammelOderSchmergebaeck
  | bauernOderSchmerkrapfen
  | pruegelkrapfen
  | pofesen
  /-- Obstkuchen nach typisch bäuerlichem Rezept aus eigener Erzeugung. -/
  | eigenerObstkuchen
  | andereMehlspeise
  deriving Repr, DecidableEq

/-- § 11 zweiter und dritter Satz. -/
def speiseZulaessig (stichtag : Datum) (s : Speise) (warm : Bool) : Option Bool :=
  abFassung fassungAb stichtag
    (!warm && match s with
     | .suesswaren | .andereMehlspeise => false
     | _ => true)

/-- § 10 Abs 1 erster Satz: Zeichen und Tafel mit Vor- und Familiennamen während des Ausschankes. -/
def aushangErfuellt (stichtag : Datum) (zeichen tafelMitName : Bool) : Option Bool :=
  abFassung fassungAb stichtag (zeichen && tafelMitName)

/-- Veranstaltungen im Buschenschank; `anderes` steht für alles, was § 10 Abs 4 nicht nennt. -/
inductive Angebot where
  | spiel
  | tanz
  | anderes
  deriving Repr, DecidableEq

/-- § 10 Abs 4: Spiele und Tanzveranstaltungen sind in den Ausschankräumen oder allfälligen sonstigen Betriebsflächen
    verboten (der Ort ist vorausgesetzt); zu anderem sagt der Absatz nichts (`none`). -/
def spielUndTanzVerboten (stichtag : Datum) (a : Angebot) : Option Bool :=
  if a = .anderes then none else abFassung fassungAb stichtag true

/-! ## Strafen (§ 13) -/

/-- Höchststrafe in Cent. -/
def hoechststrafeCent : Nat := 73000

/-- § 13 Abs 1 nennt die §§ 2, 3, 4, 5 Abs 1 bis 3, 6 Abs 1, 7 Abs 1 und 2, 8, 10, 11 und die Verordnungen; § 9 und
    § 12 nicht. Die Argumente sind Paragraph und Absatz; `absatz` ist nur bei den §§ 5, 6 und 7 bedeutsam. § 7 Abs 3 ist
    eine Verordnungsermächtigung; Verstöße gegen die Verordnung sind strafbar, hier aber nicht erfasst (`none`). -/
def strafbar (stichtag : Datum) (paragraph absatz : Nat) : Option Bool :=
  if paragraph = 7 ∧ absatz = 3 then none else abFassung fassungAb stichtag
    (decide (paragraph ∈ [2, 3, 4, 8, 10, 11]) || decide (paragraph = 5 ∧ absatz ∈ [1, 2, 3]) ||
      decide (paragraph = 6 ∧ absatz = 1) || decide (paragraph = 7 ∧ absatz ∈ [1, 2]))

/-- Zulässige Höhe der Geldstrafe. -/
def geldstrafeZulaessig (tattag : Datum) (cent : Nat) : Option Bool :=
  abFassung fassungAb tattag (decide (cent ≤ hoechststrafeCent))

/-- § 13 Abs 2: Die Untersagung ist geboten, wenn bestraft wurde (nach Abs 1 oder wegen unbefugten Gast- und
    Schankgewerbes) und Wiederholungsgefahr erkennbar ist. -/
def untersagungNachStrafeGeboten (stichtag : Datum) (bestraft : Bool) (wiederholungsgefahr : Wertung := .offen) :
    Option Wertung :=
  abFassung fassungAb stichtag (Wertung.und (Wertung.ofBool bestraft) wiederholungsgefahr)

/-! ## Sätze und Beispiele -/

/-- § 3 Abs 2: 1 500 l Wein oder 2 000 kg Trauben je Hektar (100 Ar), nicht mehr; beides zusammen offen. -/
theorem zukauf_gew_grenze : zukaufImGewRahmen ⟨2026, 9, 1⟩ 1500 0 100 = some .ja ∧
    zukaufImGewRahmen ⟨2026, 9, 1⟩ 1501 0 100 = some .nein ∧
    zukaufImGewRahmen ⟨2026, 9, 1⟩ 0 2000 100 = some .ja ∧
    zukaufImGewRahmen ⟨2026, 9, 1⟩ 0 2001 100 = some .nein ∧
    zukaufImGewRahmen ⟨2026, 9, 1⟩ 100 100 100 = some .offen ∧
    zukaufImGewRahmen ⟨2014, 12, 31⟩ 1 0 100 = none := by decide

/-- § 3 Abs 3 und 4: Haltbarer Saft bis zur unverbrauchten eigenen Menge; alles andere Genannte nie. -/
theorem zukauf_haltbar_grenze : haltbarerSaftZulaessig ⟨2026, 9, 1⟩ true 300 1000 700 = some true ∧
    haltbarerSaftZulaessig ⟨2026, 9, 1⟩ true 301 1000 700 = some false ∧
    haltbarerSaftZulaessig ⟨2026, 9, 1⟩ true 1 100 100 = some false ∧
    haltbarerSaftZulaessig ⟨2026, 9, 1⟩ true 0 100 101 = none ∧
    zukaufVerboten ⟨2026, 9, 1⟩ .haltbarerTraubensaft = none ∧
    haltbarerSaftZulaessig ⟨2026, 9, 1⟩ false 1 100 0 = none ∧
    zukaufVerboten ⟨2026, 9, 1⟩ .nichtHaltbarerTraubensaft = some true ∧
    zukaufVerboten ⟨2026, 9, 1⟩ .most = some true ∧ zukaufVerboten ⟨2026, 9, 1⟩ .pressobst = some true ∧
    zukaufVerboten ⟨2026, 9, 1⟩ .obstsaft = some true ∧ zukaufVerboten ⟨2026, 9, 1⟩ .obstwein = some true := by decide

/-- § 4 Abs 2: Fläche außerhalb des Landes: seit 1965 ja, seit 1966 nein; 10 000 m ja, 10 001 m nein. -/
theorem herkunft_grenze_noe : herkunftZulaessig ⟨2026, 9, 1⟩ ⟨false, true, 1965, 10000⟩ = some true ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ ⟨false, true, 1966, 10000⟩ = some false ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ ⟨false, true, 1965, 10001⟩ = some false ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ ⟨false, false, 1900, 0⟩ = some false ∧
    herkunftZulaessig ⟨2026, 9, 1⟩ ⟨true, false, 2020, 99999⟩ = some true := by decide

/-- § 5 Abs 1: In der Gemeinde der Erzeugungsstätte ist der Ort zulässig, solange nicht gleichzeitig anderswo offen ist,
    unabhängig von Entfernung und Nachbarschaft. -/
theorem standort_erzeugung (b a : Bool) (m : Nat) :
    standortZulaessig ⟨2026, 9, 1⟩ ⟨true, b, a, m, false⟩ = some true := by
  unfold standortZulaessig abFassung
  have h : Datum.le fassungAb ⟨2026, 9, 1⟩ = true := by decide
  simp [h]

/-- § 5 Abs 2 und 3: In der anderen Gemeinde genügt Nachbarschaft oder 10 000 m; ein zweiter offener Standort sperrt. -/
theorem standort_grenze :
    standortZulaessig ⟨2026, 9, 1⟩ ⟨false, true, false, 10000, false⟩ = some true ∧
    standortZulaessig ⟨2026, 9, 1⟩ ⟨false, true, false, 10001, false⟩ = some false ∧
    standortZulaessig ⟨2026, 9, 1⟩ ⟨false, true, true, 25000, false⟩ = some true ∧
    standortZulaessig ⟨2026, 9, 1⟩ ⟨false, false, true, 0, false⟩ = some false ∧
    standortZulaessig ⟨2026, 9, 1⟩ ⟨true, false, false, 0, true⟩ = some false := by decide

/-- §§ 10 und 11: zwei Sorten ja, drei nein; Süßwaren, andere Mehlspeisen und warme Speisen nein. -/
theorem angebot_grenzen : erfrischungsSortenZulaessig ⟨2026, 9, 1⟩ 2 = some true ∧
    erfrischungsSortenZulaessig ⟨2026, 9, 1⟩ 3 = some false ∧
    speiseZulaessig ⟨2026, 9, 1⟩ .kalteSpeise false = some true ∧ speiseZulaessig ⟨2026, 9, 1⟩ .pofesen false = some true ∧
    speiseZulaessig ⟨2026, 9, 1⟩ .eigenerObstkuchen false = some true ∧
    speiseZulaessig ⟨2026, 9, 1⟩ .suesswaren false = some false ∧
    speiseZulaessig ⟨2026, 9, 1⟩ .andereMehlspeise false = some false ∧ speiseZulaessig ⟨2026, 9, 1⟩ .pofesen true = some false ∧
    aushangErfuellt ⟨2026, 9, 1⟩ true true = some true ∧ aushangErfuellt ⟨2026, 9, 1⟩ true false = some false ∧
    spielUndTanzVerboten ⟨2026, 9, 1⟩ .spiel = some true ∧
    spielUndTanzVerboten ⟨2026, 9, 1⟩ .tanz = some true ∧ spielUndTanzVerboten ⟨2026, 9, 1⟩ .anderes = none := by decide

/-- § 13: § 5 Abs 3 und § 7 Abs 2 sind strafbar, § 9 nicht, § 7 Abs 3 nicht beantwortet; 730 Euro zulässig, 730,01 nicht. -/
theorem strafe_grenze_noe : strafbar ⟨2026, 9, 1⟩ 5 3 = some true ∧ strafbar ⟨2026, 9, 1⟩ 7 2 = some true ∧
    strafbar ⟨2026, 9, 1⟩ 7 3 = none ∧ strafbar ⟨2026, 9, 1⟩ 9 1 = some false ∧
    strafbar ⟨2026, 9, 1⟩ 6 2 = some false ∧ strafbar ⟨2026, 9, 1⟩ 11 1 = some true ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ 73000 = some true ∧ geldstrafeZulaessig ⟨2026, 9, 1⟩ 73001 = some false ∧
    untersagungNachStrafeGeboten ⟨2026, 9, 1⟩ true .ja = some .ja ∧
    untersagungNachStrafeGeboten ⟨2026, 9, 1⟩ false .ja = some .nein ∧
    untersagungNachStrafeGeboten ⟨2026, 9, 1⟩ true .offen = some .offen ∧
    untersagungNachStrafeGeboten ⟨2014, 12, 31⟩ true .ja = none := by decide

end AustrianLawLean.NOeBuG

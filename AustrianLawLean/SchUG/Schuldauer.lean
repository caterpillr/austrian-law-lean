import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wie lange man in eine Schule gehen darf und wann der Schulbesuch endet (§§ 31e, 32, 33, 82a SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 31e (`NOR40212101`), § 32 (`NOR40212102`), § 33 (`NOR40247615`), § 82a (`NOR40185164`).

Ab 1. September 2027 gelten § 32 (`NOR40275514`) und § 33 (`NOR40275515`) neu. Aufbaugymnasium und Aufbaurealgymnasium entfallen; gerechnet ist das beim Wechsel nach Überschreiten der Höchstdauer.

* **Höchstdauer:** Für eine Schule mit vier bis neun Stufen hat man zwei Jahre mehr als Stufen, mit höchstens drei Stufen ein Jahr mehr. Krankheit oder freiwilliges Wiederholen können ein weiteres Jahr bringen.
* **Erste Stufe:** Für die erste Stufe des Gymnasiums und einer berufsbildenden mittleren oder höheren Schule hat man höchstens zwei Jahre.
* **Vier Fünfer:** Wer die erste Stufe einer berufsbildenden mittleren oder höheren Schule mit vier oder mehr „Nicht genügend“ abschließt, muss die Schule verlassen. Ausnahme (§ 82a): Können an dieser Schule alle Bewerber für die erste Stufe aufgenommen werden, darf er wiederholen.
* **Freiwilliges zehntes oder elftes Jahr ohne Abschluss:** nur unter 18, mit Zustimmung des Schulerhalters und Bewilligung der Behörde.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). § 31e: keiner. § 32: beim VwGH je ein Treffer, beim VfGH einer, beim BVwG 21. § 33: beim VwGH 3 und 2, beim VfGH einer, beim BVwG 17. § 82a: keiner. Gelesen sind die Rechtssätze und fünf Entscheidungen des BVwG.

* **BVwG W227 2239730-1, 11. 3. 2021** (`ECLI:AT:BVWG:2021:W227.2239730.1.00`): Ein Schüler besuchte »die Schule im sechsten Schulbesuchsjahr auf der vierten der insgesamt fünf Schulstufen«. Er hätte drei Jahre länger gebraucht als vorgesehen und war deshalb kein Schüler mehr. Das rechnet `sechstes_jahr_vierte_stufe`.
* **VfGH G 259/2023, 13. 3. 2024** (`ECLI:AT:VFGH:2024:G259.2023`): Bei Kindern mit sonderpädagogischem Förderbedarf darf die Zustimmung zum 11. und 12. Schuljahr nur »versagt werden, wenn im Einzelfall nachgewiesen ist«, dass der Schulerhalter seine Pflichten sonst nicht erfüllen kann. »Ein bloßer Hinweis« auf Platzmangel genügt nicht. Verweigert er die Zustimmung, kann das Verwaltungsgericht den Schulbesuch »auch ohne Zustimmung des Schulerhalters« bewilligen.
* **BVwG W128 2309314-1, 17. 4. 2025** (`ECLI:AT:BVWG:2025:W128.2309314.1.00`): Dem § 32 Abs 2 ist »nicht zu entnehmen, dass ein entsprechender Antrag für jedes nächstfolgende Schuljahr einzeln zu stellen wäre«.
* **BVwG W227 2208296-1, 28. 11. 2018** (`ECLI:AT:BVWG:2018:W227.2208296.1.00`): Dass ein Schüler die Schule verlassen müsste, ändert nichts an der Beurteilung seiner Leistung.

## Zweifel

* **Fehlende Zustimmung beim freiwilligen elften Jahr (§ 32 Abs 2a):** Die Entscheidung G 259/2023 betrifft den Förderbedarf (Abs 2). Ob das Gericht auch hier ohne Zustimmung bewilligen kann, ist `offen`.
* **Betreuungsbeitrag nicht bezahlt (§ 33 Abs 7a):** Der Text sagt „trotz Mahnung durch drei Monate nicht bezahlt“. Ob die drei Monate ab der Fälligkeit oder ab der Mahnung zählen, ist offen.

* **Platz für alle Bewerber (§ 82a):** Ob alle aufgenommen werden können, weiß man am Ende des Schuljahres oft noch nicht. Wann das feststehen muss, sagt das Gesetz nicht. Die Eingabe kann deshalb `offen` sein.

## Nicht modelliert

* @nicht-modelliert 10009600/p32/abs2a/satz2: Weiteres Jahr nach einem neunten Schuljahr als außerordentlicher Schüler.
* @nicht-modelliert 10009600/p32/abs3: Die Berufsschule dauert höchstens bis zum Ende des Unterrichtsjahres, in dem die Lehre endet.
* @nicht-modelliert 10009600/p32/abs3a: Berufsschule nach dem Ende der Lehre, mit Zustimmung und Bewilligung.
* @nicht-modelliert 10009600/p32/abs7: Welche früheren Schuljahre mitzählen; sie sind Eingabe.
* @nicht-modelliert 10009600/p33/abs1: Ende mit dem Abschluss der letzten Schulstufe.
* @nicht-modelliert 10009600/p33/abs2/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p33/abs2/lita: Ende mit der schriftlichen Abmeldung.
* @nicht-modelliert 10009600/p33/abs2/litb: Ende der Berufsschule mit der Lehre.
* @nicht-modelliert 10009600/p33/abs2/litc: Unentschuldigtes Fernbleiben; das rechnet `SchUG.Fernbleiben`.
* @nicht-modelliert 10009600/p33/abs2/lite: Ausschluss und Widerruf der vorzeitigen Aufnahme.
* @nicht-modelliert 10009600/p33/abs2/litg: Ausgleichsprüfungen aus der Zeit vor der Novelle 2021.
* @nicht-modelliert 10009600/p33/abs2/lith: Pflichtpraktikum in der Pflegeausbildung; das rechnet `SchUG.AufsteigenSonderfaelle`.
* @nicht-modelliert 10009600/p33/abs3: Vermerk im Zeugnis.
* @nicht-modelliert 10009600/p33/abs6: Externistenprüfungen bleiben möglich.
* @nicht-modelliert 10009600/p33/abs7: Meldung an die Bildungsdirektion bei schulpflichtigen Kindern.
* @nicht-modelliert 10009600/p33/abs8: Privatschulen können bei der Aufnahme weitere Gründe vereinbaren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 31e, 32, 33, 82a SchUG: Mindestdauer und Höchstdauer des Schulbesuchs, vier Fünfer, freiwilliges 10. und 11. Schuljahr, Ende des Schulbesuchs | `hoechstdauer_je_schule`, `sechstes_jahr_vierte_stufe`, `vier_fuenfer_im_ersten_jahr`, `freiwilliges_jahr_unter_achtzehn`

namespace AustrianLawLean.SchUG.Schuldauer

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-! ### Mindestdauer (§ 31e) -/

/-- Schulen, wie § 31e sie unterscheidet. -/
inductive Schule where
  /-- Grundschule, Mittelschule, Unterstufe oder Oberstufe der allgemeinbildenden höheren Schule. -/
  | vierstufigAllgemein
  /-- Drei- oder vierjährige berufsbildende mittlere Schule, berufsbildende höhere Schule. -/
  | berufsbildendAbDreiJahren (stufen : Nat)
  | andere (stufen : Nat)
  deriving DecidableEq, Repr

/-- § 31e: So viele Schuljahre muss man mindestens in die Schule gehen, um sie abzuschließen.
    * @key 10009600/p31e/abs1
    * @key 10009600/p31e/abs2
    * @key 10009600/p31e/abs3 -/
def Schule.mindestdauer : Schule → Nat
  | .vierstufigAllgemein => 3
  | .berufsbildendAbDreiJahren stufen => if 3 ≤ stufen then stufen - 1 else stufen
  | .andere stufen => stufen

/-! ### Höchstdauer (§ 32) -/

/-- § 32 Abs 5, 6 und 8: So viele Schuljahre darf man für den Abschluss einer mittleren oder höheren Schule höchstens brauchen. `verlaengert`: Der Schulleiter hat ein weiteres Jahr bewilligt; das geht nur bei mindestens drei Stufen. `none`: Schulen mit so vielen Stufen kennt § 32 nicht.
    * @key 10009600/p32/abs5
    * @key 10009600/p32/abs6
    * @key 10009600/p32/abs8 -/
def hoechstdauer (stufen : Nat) (verlaengert : Bool) : Option Nat :=
  let mehr := if verlaengert && decide (3 ≤ stufen) then 1 else 0
  if 1 ≤ stufen ∧ stufen ≤ 3 then some (stufen + 1 + mehr)
  else if 4 ≤ stufen ∧ stufen ≤ 9 then some (stufen + 2 + mehr)
  else none

/-- § 32 Abs 8: Kann der Schulleiter ein weiteres Jahr bewilligen? Der Grund ist Krankheit, freiwilliges Wiederholen oder etwas Gleichwertiges.
    * @key 10009600/p32/abs8 -/
def verlaengerungMoeglich (stufen : Nat) (ansuchen : Bool) (grund : Wertung) : Wertung :=
  und (ofBool (ansuchen && decide (3 ≤ stufen))) grund

/-- § 32 Abs 5 und 6, § 33 Abs 2 lit d: Reicht die Höchstdauer, um weiter in die Schule zu gehen? Ob der Schüler aufsteigen oder wiederholen darf, ist nicht geprüft. `jahre`: Schuljahre seit der ersten Stufe, das laufende eingerechnet. `naechsteStufe`: die Stufe, die er als Nächstes besuchen würde. Sie reicht nicht, wenn er den Abschluss auch ohne weiteres Wiederholen nicht mehr in der Höchstdauer schafft. Die eigene Grenze für die erste Stufe rechnet `ersteStufeNochmals`.
    * @key 10009600/p33/abs2/litd -/
def hoechstdauerReicht (stufen : Nat) (verlaengert : Bool) (jahre naechsteStufe : Nat) : Option Bool :=
  (hoechstdauer stufen verlaengert).map fun h => decide (jahre + (stufen + 1 - naechsteStufe) ≤ h)

/-- § 32 Abs 4: Darf der Schüler die erste Stufe (noch einmal) besuchen? `begrenzt`: Unterstufe des Gymnasiums oder berufsbildende mittlere oder höhere Schule; dort sind höchstens zwei Schuljahre erlaubt.
    * @key 10009600/p32/abs4 -/
def ersteStufeNochmals (begrenzt : Bool) (jahreInErsterStufe : Nat) : Bool := !begrenzt || decide (jahreInErsterStufe < 2)

/-- Welche Schule der Schüler ohne Erfolg abgeschlossen hat. -/
inductive OhneAbschluss where
  /-- 4. Klasse Mittelschule oder Polytechnische Schule. -/
  | mittelschuleOderPoly
  /-- Im neunten Schuljahr: Gymnasium oder berufsbildende mittlere oder höhere Schule. -/
  | hoehereSchuleImNeunten
  deriving DecidableEq, Repr

/-- § 32 Abs 2a Satz 1 und Abs 2b: Liegen alle Voraussetzungen vor, um in einem freiwilligen Schuljahr (`jahr` 10 oder 11) weiter in die Mittelschule oder die Polytechnische Schule zu gehen? Zu Beginn des Schuljahres muss er unter 18 sein. Nach dem Gymnasium oder einer berufsbildenden Schule gibt es nur das zehnte Jahr an der Polytechnischen Schule.
    * @key 10009600/p32/abs2a/satz1
    * @key 10009600/p32/abs2b -/
def freiwilligesJahr (o : OhneAbschluss) (inDiePoly : Bool) (jahr : Nat) (geburt beginn : Datum) (zustimmung bewilligung : Bool) : Bool :=
  let jahrPasst := match o with
    | .mittelschuleOderPoly => jahr == 10 || jahr == 11
    | .hoehereSchuleImNeunten => jahr == 10 && inDiePoly
  jahrPasst && Datum.lt beginn (geburt.plusJahre 18) && zustimmung && bewilligung

/-- Worauf sich ein Schüler beruft, der nach dem zehnten Schuljahr noch in die Pflichtschule gehen will. -/
inductive Weiterbesuch where
  | keinGrund
  /-- Abs 2: sonderpädagogischer Förderbedarf. `bewilligung`: der Behörde oder, nach einer Beschwerde, des Gerichts. -/
  | foerderbedarf (zustimmung bewilligung : Bool)
  /-- Abs 2a und 2b: Eingaben wie bei `freiwilligesJahr`. -/
  | ohneAbschluss (o : OhneAbschluss) (inDiePoly : Bool) (geburt beginn : Datum) (zustimmung bewilligung : Bool)
  deriving DecidableEq, Repr

/-- § 32 Abs 1, 2, 2a und 2b: Erlaubt die Höchstdauer, eine allgemeinbildende Pflichtschule in diesem Schuljahr zu besuchen, gezählt ab dem Beginn der Schulpflicht? Die Schulpflicht dauert neun Jahre, ein zehntes ist immer in der Höchstdauer. Mit Förderbedarf sind zwei weitere möglich, ohne Abschluss ein elftes. Verweigert der Schulerhalter die Zustimmung, kann das Gericht den Besuch bei Förderbedarf trotzdem bewilligen (VfGH G 259/2023); ohne diese Bewilligung ist es offen. Was ein freiwilliges zehntes Jahr sonst voraussetzt, rechnet `freiwilligesJahr`.
    * @key 10009600/p32/abs1
    * @key 10009600/p32/abs2 -/
def pflichtschuleInHoechstdauer (jahr : Nat) (w : Weiterbesuch) : Wertung :=
  if jahr ≤ 9 + 1 then .ja
  else match w with
    | .keinGrund => .nein
    | .foerderbedarf zustimmung bewilligung =>
      if 9 + 1 + 2 < jahr then .nein
      else if bewilligung then .ja
      else if zustimmung then .nein else .offen
    | .ohneAbschluss o inDiePoly geburt beginn zustimmung bewilligung =>
      if freiwilligesJahr o inDiePoly jahr geburt beginn zustimmung bewilligung then .ja
      else if !zustimmung && freiwilligesJahr o inDiePoly jahr geburt beginn true true then .offen
      else .nein

/-! ### Ende des Schulbesuchs (§ 33) -/

/-- § 33 Abs 2 lit f und § 82a: Endet der Schulbesuch, weil der Schüler die erste Stufe einer berufsbildenden mittleren oder höheren Schule mit so vielen „Nicht genügend“ in Pflichtgegenständen abgeschlossen hat? `alleBewerberAufnehmbar`: An dieser Schule können alle Bewerber für die erste Stufe aufgenommen werden. Dann darf er sie wiederholen.
    * @key 10009600/p33/abs2/litf
    * @key 10009600/p82a -/
def endetNachErsterStufe (berufsbildendMittlereOderHoehere ersteStufe : Bool) (fuenfer : Nat) (alleBewerberAufnehmbar : Wertung) : Wertung :=
  und (ofBool (berufsbildendMittlereOderHoehere && ersteStufe && decide (4 ≤ fuenfer))) (nicht alleBewerberAufnehmbar)

/-- Warum der Schulbesuch geendet hat, soweit es für die Aufnahme an einer anderen Schule zählt. -/
inductive Endegrund where
  | hoechstdauer
  | vierFuenferInDerErsten
  | anderer
  deriving DecidableEq, Repr

/-- Wohin der Schüler wechseln will. -/
inductive Wechselziel where
  /-- Vom Gymnasium in ein anderes. `aufbauform`: Aufbaugymnasium oder Aufbaurealgymnasium. -/
  | gymnasium (bisherAufbauform aufbauform : Bool)
  /-- Von einer berufsbildenden mittleren oder höheren Schule in eine andere. -/
  | berufsbildend (gleicheFachrichtung : Bool)
  deriving DecidableEq, Repr

/-- § 33 Abs 4 und 5: Darf ihn eine andere Schule dieser Art noch aufnehmen? Nach dem Überschreiten der Höchstdauer am Gymnasium nimmt ihn kein anderes mehr, bis 31. August 2027 ausgenommen eine Aufbauform. Nach einer berufsbildenden Schule ist nur dieselbe Fachrichtung gesperrt.
    * @key 10009600/p33/abs4
    * @key 10009600/p33/abs5 -/
def aufnahmeAnderswo (tag : Datum) (g : Endegrund) : Wechselziel → Bool
  | .gymnasium bisherAufbauform aufbauform =>
    g != .hoechstdauer || (Datum.lt tag ⟨2027, 9, 1⟩ && aufbauform && !bisherAufbauform)
  | .berufsbildend gleicheFachrichtung => g == .anderer || !gleicheFachrichtung

/-- Wie Unterricht und Betreuung an der Ganztagsschule verteilt sind. -/
inductive Ganztagsform where
  /-- Unterricht und Betreuung wechseln sich ab. -/
  | verschraenkt
  /-- Betreuung erst nach dem Unterricht. -/
  | getrennt
  deriving DecidableEq, Repr

/-- § 33 Abs 7a Satz 1: Endet die Betreuung, weil der Beitrag trotz Mahnung drei Monate nicht bezahlt ist? Sicher drei Monate nach der Mahnung, sicher nicht vor drei Monaten ab der Fälligkeit, dazwischen offen.
    * @key 10009600/p33/abs7a/satz1 -/
def betreuungEndet (faellig : Datum) (mahnung : Option Datum) (tag : Datum) : Wertung :=
  match mahnung with
  | none => .nein
  | some m =>
    if Datum.lt tag m || Datum.le tag (faellig.plusMonate 3) then .nein
    else if Datum.lt (m.plusMonate 3) tag then .ja
    else .offen

/-- § 33 Abs 7a Satz 2 und 3: Bleibt das Kind Schüler im Unterricht, wenn die Betreuung endet? Nur an Schulen, an denen Unterricht und Betreuung getrennt sind.
    * @key 10009600/p33/abs7a/satz2
    * @key 10009600/p33/abs7a/satz3 -/
def bleibtImUnterricht (f : Ganztagsform) (betreuungBeendet : Wertung) : Wertung :=
  match f with
  | .verschraenkt => nicht betreuungBeendet
  | .getrennt => .ja

/-! ### Sätze -/

/-- **Höchstdauer:** Gymnasium mit acht Stufen zehn Jahre, höhere technische Lehranstalt mit fünf Stufen sieben, Fachschule mit drei Stufen vier. Mit bewilligter Verlängerung je ein Jahr mehr, an einer zweistufigen Schule nicht. -/
theorem hoechstdauer_je_schule :
    hoechstdauer 8 false = some 10 ∧ hoechstdauer 5 false = some 7 ∧ hoechstdauer 4 false = some 6 ∧ hoechstdauer 3 false = some 4 ∧
    hoechstdauer 1 false = some 2 ∧ hoechstdauer 9 false = some 11 ∧ hoechstdauer 5 true = some 8 ∧ hoechstdauer 3 true = some 5 ∧
    hoechstdauer 2 true = some 3 ∧ hoechstdauer 0 false = none ∧ hoechstdauer 10 false = none := by decide

/-- **Der Fall des Bundesverwaltungsgerichts:** Im sechsten Jahr die vierte von fünf Stufen nicht geschafft: Der Schüler darf nicht weiter. Hätte er sie geschafft, dürfte er. Mit einem bewilligten Jahr dürfte er die vierte Stufe wiederholen. -/
theorem sechstes_jahr_vierte_stufe :
    hoechstdauerReicht 5 false 6 4 = some false ∧ hoechstdauerReicht 5 false 6 5 = some true ∧ hoechstdauerReicht 5 true 6 4 = some true ∧ hoechstdauerReicht 5 false 5 4 = some true := by decide

/-- **Wer einmal wiederholt, kann es immer noch schaffen.** Bei vier bis neun Stufen darf man zweimal wiederholen: Nach `s` Stufen und einem Jahr Verlust ist ein weiterer Versuch in derselben Stufe erlaubt, nach zwei Jahren Verlust nicht. Für die erste Stufe gilt das nicht, dort sind höchstens zwei Jahre erlaubt. -/
theorem zweimal_wiederholen (n s : Nat) (hn : 4 ≤ n ∧ n ≤ 9) (hs : 2 ≤ s ∧ s ≤ n) :
    hoechstdauerReicht n false (s + 1) s = some true ∧ hoechstdauerReicht n false (s + 2) s = some false := by
  have h1 : ¬ (1 ≤ n ∧ n ≤ 3) := by omega
  simp only [hoechstdauerReicht, hoechstdauer, h1, hn, Bool.false_and, ite_false, Option.map]
  constructor <;> simp <;> omega

example : verlaengerungMoeglich 5 true .ja = .ja ∧ verlaengerungMoeglich 3 true .ja = .ja ∧ verlaengerungMoeglich 2 true .ja = .nein ∧
    verlaengerungMoeglich 5 false .ja = .nein ∧ verlaengerungMoeglich 5 true .nein = .nein := by decide

/-- **Erste Stufe:** In der ersten Klasse Gymnasium oder einer berufsbildenden Schule sind höchstens zwei Jahre erlaubt. -/
theorem erste_stufe_zwei_jahre :
    ersteStufeNochmals true 1 = true ∧ ersteStufeNochmals true 2 = false ∧ ersteStufeNochmals false 2 = true := by decide

/-- **Freiwilliges Schuljahr:** Wer am 6. September 2027 noch 17 ist, darf, wer an diesem Tag 18 wird, nicht mehr. Nach dem Gymnasium geht es nur im zehnten Jahr und nur in die Polytechnische Schule. -/
theorem freiwilliges_jahr_unter_achtzehn :
    freiwilligesJahr .mittelschuleOderPoly true 11 ⟨2009, 9, 7⟩ ⟨2027, 9, 6⟩ true true = true ∧
    freiwilligesJahr .mittelschuleOderPoly true 11 ⟨2009, 9, 6⟩ ⟨2027, 9, 6⟩ true true = false ∧
    freiwilligesJahr .mittelschuleOderPoly false 10 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true true = true ∧
    freiwilligesJahr .mittelschuleOderPoly false 12 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true true = false ∧
    freiwilligesJahr .mittelschuleOderPoly false 9 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true true = false ∧
    freiwilligesJahr .mittelschuleOderPoly false 10 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ false true = false ∧
    freiwilligesJahr .mittelschuleOderPoly false 10 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true false = false ∧
    freiwilligesJahr .hoehereSchuleImNeunten true 10 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true true = true ∧
    freiwilligesJahr .hoehereSchuleImNeunten false 10 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true true = false ∧
    freiwilligesJahr .hoehereSchuleImNeunten true 11 ⟨2011, 9, 7⟩ ⟨2027, 9, 6⟩ true true = false := by decide +kernel

/-- **Pflichtschule nach dem zehnten Jahr:** Ohne besonderen Grund ist danach Schluss. Mit Förderbedarf gibt es zwei weitere Jahre, ohne Abschluss der Mittelschule ein elftes, wenn der Schüler noch keine 18 ist. Fehlt nur die Zustimmung des Schulerhalters, ist es offen. -/
theorem pflichtschule_nach_dem_zehnten_jahr :
    pflichtschuleInHoechstdauer 10 .keinGrund = .ja ∧ pflichtschuleInHoechstdauer 11 .keinGrund = .nein ∧
    [11, 12, 13].map (pflichtschuleInHoechstdauer · (.foerderbedarf true true)) = [.ja, .ja, .nein] ∧
    pflichtschuleInHoechstdauer 11 (.foerderbedarf false true) = .ja ∧ pflichtschuleInHoechstdauer 11 (.foerderbedarf false false) = .offen ∧
    pflichtschuleInHoechstdauer 11 (.foerderbedarf true false) = .nein ∧
    [11, 12].map (pflichtschuleInHoechstdauer · (.ohneAbschluss .mittelschuleOderPoly false ⟨2009, 9, 7⟩ ⟨2027, 9, 6⟩ true true)) = [.ja, .nein] ∧
    pflichtschuleInHoechstdauer 11 (.ohneAbschluss .mittelschuleOderPoly false ⟨2009, 9, 6⟩ ⟨2027, 9, 6⟩ true true) = .nein ∧
    pflichtschuleInHoechstdauer 11 (.ohneAbschluss .mittelschuleOderPoly false ⟨2009, 9, 7⟩ ⟨2027, 9, 6⟩ false false) = .offen ∧
    pflichtschuleInHoechstdauer 11 (.ohneAbschluss .mittelschuleOderPoly false ⟨2009, 9, 6⟩ ⟨2027, 9, 6⟩ false false) = .nein ∧
    pflichtschuleInHoechstdauer 11 (.ohneAbschluss .mittelschuleOderPoly false ⟨2009, 9, 7⟩ ⟨2027, 9, 6⟩ true false) = .nein ∧
    pflichtschuleInHoechstdauer 11 (.ohneAbschluss .hoehereSchuleImNeunten true ⟨2010, 9, 7⟩ ⟨2027, 9, 6⟩ true true) = .nein := by decide +kernel

/-- **Vier Fünfer im ersten Jahr einer berufsbildenden Schule:** Der Schulbesuch endet, außer an dieser Schule können alle Bewerber aufgenommen werden. Mit drei Fünfern endet er nicht, am Gymnasium und in höheren Stufen auch nicht. -/
theorem vier_fuenfer_im_ersten_jahr :
    endetNachErsterStufe true true 4 .nein = .ja ∧ endetNachErsterStufe true true 4 .ja = .nein ∧ endetNachErsterStufe true true 4 .offen = .offen ∧
    endetNachErsterStufe true true 3 .nein = .nein ∧ endetNachErsterStufe true false 5 .nein = .nein ∧ endetNachErsterStufe false true 5 .nein = .nein := by decide

/-- **Danach an eine andere Schule:** Nach vier Fünfern ist nur dieselbe Fachrichtung gesperrt. Wer am Gymnasium die Höchstdauer überschreitet, kommt an kein anderes Gymnasium. Die Ausnahme für Aufbauformen endet am 31. August 2027. -/
theorem wechsel_nach_dem_ende :
    aufnahmeAnderswo ⟨2027, 7, 5⟩ .vierFuenferInDerErsten (.berufsbildend true) = false ∧
    aufnahmeAnderswo ⟨2027, 7, 5⟩ .vierFuenferInDerErsten (.berufsbildend false) = true ∧
    aufnahmeAnderswo ⟨2027, 7, 5⟩ .hoechstdauer (.berufsbildend true) = false ∧ aufnahmeAnderswo ⟨2027, 7, 5⟩ .anderer (.berufsbildend true) = true ∧
    aufnahmeAnderswo ⟨2027, 7, 5⟩ .hoechstdauer (.gymnasium false false) = false ∧ aufnahmeAnderswo ⟨2027, 8, 31⟩ .hoechstdauer (.gymnasium false true) = true ∧
    aufnahmeAnderswo ⟨2027, 9, 1⟩ .hoechstdauer (.gymnasium false true) = false ∧ aufnahmeAnderswo ⟨2027, 7, 5⟩ .hoechstdauer (.gymnasium true true) = false ∧
    aufnahmeAnderswo ⟨2027, 7, 5⟩ .anderer (.gymnasium false false) = true := by decide

example : Schule.mindestdauer .vierstufigAllgemein = 3 ∧ Schule.mindestdauer (.berufsbildendAbDreiJahren 5) = 4 ∧ Schule.mindestdauer (.andere 2) = 2 ∧
    Schule.mindestdauer (.berufsbildendAbDreiJahren 3) = 2 ∧ Schule.mindestdauer (.berufsbildendAbDreiJahren 2) = 2 := by decide

/-- **Betreuungsbeitrag:** fällig am 1. Oktober 2027, gemahnt am 2. November. Bis 1. Jänner 2028 passiert nichts, ab 3. Februar endet die Betreuung sicher, dazwischen ist es offen. Ohne Mahnung endet sie nicht. -/
theorem betreuungsbeitrag_nicht_bezahlt :
    [⟨2028, 1, 1⟩, ⟨2028, 1, 2⟩, ⟨2028, 2, 2⟩, ⟨2028, 2, 3⟩].map (betreuungEndet ⟨2027, 10, 1⟩ (some ⟨2027, 11, 2⟩)) = [.nein, .offen, .offen, .ja] ∧
    betreuungEndet ⟨2027, 10, 1⟩ none ⟨2028, 6, 1⟩ = .nein ∧ betreuungEndet ⟨2027, 10, 1⟩ (some ⟨2028, 3, 1⟩) ⟨2028, 2, 28⟩ = .nein ∧
    bleibtImUnterricht .verschraenkt .ja = .nein ∧ bleibtImUnterricht .getrennt .ja = .ja ∧ bleibtImUnterricht .verschraenkt .nein = .ja := by decide +kernel

example : betreuungEndet ⟨2027, 10, 1⟩ (some ⟨2028, 3, 1⟩) ⟨2028, 3, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.SchUG.Schuldauer

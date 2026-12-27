import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Jagdgesetz: Schonzeit, Abschussplan, Zwangsabschuss, Abschussliste, Strafen und Verfall (§§ 69, 71, 72, 74 bis 77, 79, 129, 130)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 27. Dezember 2026. Wiener Jagdgesetz, Gesetzesnummer 20000437.
Dokumentnummern: § 69 (`LWI40008252`), § 71 (`LWI40008254`), § 72 (`LWI40008255`), § 74 (`LWI40008259`), § 75 (`LWI40008260`), § 76 (`LWI40008262`), § 77 (`LWI40008263`), § 79 (`LWI40008265`), § 129 (`LWI40013740`), § 130 (`LWI40008316`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 69 Abs 1:** „Während seiner Schonzeit darf das Wild weder verfolgt, noch gefangen, noch erlegt werden. Der Anfangs- und
  Schlußtag wird in die Schonzeit eingerechnet.“
* **§ 71 Abs 1 (Auszug):** „Zwei Wochen nach eingetretener Schonzeit und während der übrigen Dauer dieser Zeit darf in Schonung befindliches
  Wild“
* **§ 71 Abs 2 (Auszug):** „das während der Schußzeit oder innerhalb zwei Wochen nachher in unter behördlicher Aufsicht stehende
  Kühlanlagen gebracht worden ist“
* **§ 75 (Auszug):** „bis spätestens 31. März eines jeden Jahres dem Magistrat einen Plan“
* **§ 75 Abs 4 (Auszug):** „Vor Genehmigung des Abschußplanes ist ein Abschuß untersagt. Der Jagdausübende ist verpflichtet, den
  Abschußplan einzuhalten oder die Nichteinhaltung zu begründen.“
* **§ 129 (Auszug):** „mit einer Geldstrafe bis zu 3 000 Euro zu bestrafen. […] Bei Vorliegen erschwerender Umstände, insbesondere wenn der
  Täter schon mehrfach wegen Übertretungen nach diesem Gesetz bestraft worden ist, ist der Täter mit einer Geldstrafe bis zu 6 000 Euro“
* **§ 79 (Auszug):** „Die Abschußliste ist in dreifacher Form zu führen und jeweils bis 31. Jänner des Folgejahres dem Magistrat vorzulegen.“
* **§ 130 Abs 1 (Auszug):** „hat der Magistrat auf den Verfall des widerrechtlich gefangenen, vertilgten, erlegten, versendeten oder zum
  Verkauf angebotenen Wildes (Wildpret) […] zu erkennen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 69, 71, 72, 74, 75, 76, 77, 79 und 130 gelten in der gelesenen Fassung ab 1. Jänner 2014, § 129 ab 14. Dezember 2019. Davor geben die Funktionen mit
Tag `none`. § 134 enthält nur das Inkrafttreten von 1948 und Übergangsregeln dazu.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (VwGH, Rechtssätze, Norm „JagdG Wr §75“: 0 Treffer). Auch §§ 89 und 90 (Modul `Verbote`): 0 Treffer.

## Befunde

* **Abweichen mit Begründung (`abweichung_mit_begruendung`):** Anders als ein Pflichtabschuss erlaubt § 75 Abs 4 die Nichteinhaltung des
  genehmigten Plans, wenn sie begründet wird; der Verstoß ist erst die unbegründete Abweichung.
* **Kein Abschuss vor Genehmigung (`ohne_genehmigung_nie`).**
* **Verkaufsverbot (`verkauf_grenze`):** Ab der dritten Woche der Schonzeit; genau am Ende der zweiten Woche lässt das Modell es offen.

## Nicht modelliert

* Die Festsetzung der Schonzeiten (Verordnung), § 70 (Verlängerung, Ausnahmen), § 76 Abs 2 bis 6
  (Vollstreckung, Sperren).
* Die nähere Verordnung zum Abschussplan (§ 75 Abs 5).
* Welche Pflichten und Verbote nach § 129 Abs 1 strafbar sind (nur die Strafrahmen).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000437/p69/abs2: Ausnahmebewilligung für Eier des Federwildes (Ermessen).
* @nicht-modelliert 20000437/p69/abs3: Ausnahme für Wild in Tiergärten, Frage der Jagdbarkeit.
* @nicht-modelliert 20000437/p75/abs2: Inhalt des Abschussplans.
* @nicht-modelliert 20000437/p75/abs3: Genehmigung oder Änderung durch den Magistrat (Ermessen).
* @nicht-modelliert 20000437/p76/abs2: Ersatzvornahme durch den Magistrat.
* @nicht-modelliert 20000437/p76/abs3: Sinngemäße Anwendung auf Grundstücke mit ruhender Jagd.
* @nicht-modelliert 20000437/p76/abs4: Verfügung einer Sperre (Ermessen).
* @nicht-modelliert 20000437/p76/abs5: Wirkung einer verfügten Sperre.
* @nicht-modelliert 20000437/p76/abs6: Kennzeichnung der gesperrten Fläche.
* @nicht-modelliert 20000437/p129/abs4: Strafbarkeit des Versuchs; Versuchsbegriff des VStG nicht modelliert.
* @nicht-modelliert 20000437/p129/abs5: Mitteilung an den Landesjagdverband.
* @nicht-modelliert 20000437/p129/abs6: Ausschluss von § 33a VStG (Beraten statt Strafen); dieses Verfahren ist nicht modelliert.
* @nicht-modelliert 20000437/p79/t1/satz1: Eintragungspflicht ohne Frist.
* @nicht-modelliert 20000437/p79/t1/satz3: Verordnungsermächtigung für Führung und Vordrucke.
* @nicht-modelliert 20000437/p130/abs4: Verfall auch unabhängig von einem Strafverfahren (Verfahrensregel).
* @nicht-modelliert 20000437/p74/abs2: Übergabepflicht ‚in jagdlich gutem Zustand‘ ohne Maßstab und ohne eigene Rechtsfolge.
-/

-- Modultabelle: §§ 69, 71, 72, 74 bis 77, 79, 129 und 130 Wiener Jagdgesetz: Schonzeit, Verkaufsverbot, Abschussplan bis 31. März, Zwangsabschuss, Abschussliste, Strafrahmen, Verfall | `abweichung_mit_begruendung`, `verkauf_grenze`

namespace AustrianLawLean.WrJagdG.Abschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

def giltAb (von d : Datum) : Bool := Datum.le von d

/-! ## Schonzeit und Verkauf (§§ 69, 71) -/

/-- § 69 Abs 1: Liegt der Tag in der Schonzeit von `beginn` bis `ende` (Anfangs- und Schlusstag eingerechnet)? Die Verordnung nennt
    die Tage. `none` vor dem 1. Jänner 2014.
    @key 20000437/p69/abs1 -/
def inSchonzeit (beginn ende tag : Datum) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ tag then none else some (Datum.le beginn tag && Datum.le tag ende)

/-- Wild, soweit § 71 Abs 2 es unterscheidet. -/
inductive Wildart where
  | haarwild | stockente | rebhuhn | fasan | ringeltaube | anderesFederwild
  deriving DecidableEq, Repr

/-- Wann das Wildbret in eine unter behördlicher Aufsicht stehende Kühlanlage gebracht wurde. -/
inductive Einbringung where
  /-- gar nicht. -/
  | keine
  | waehrendSchusszeit
  /-- `tage` Tage nach dem Beginn der Schonzeit (der Schusszeit folgend). -/
  | nachSchonbeginn (tage : Nat)

/-- § 71 Abs 2: Fällt das Wildbret unter die Kühlanlagen-Ausnahme? Eingebracht während der Schusszeit oder bis zwei Wochen nach ihrem
    Ende; genau am Ende der zweiten Woche offen. Eine Einlagerung in einer früheren Schonzeit ist damit nicht abbildbar. -/
def kuehlAusnahme (a : Wildart) : Einbringung → Wertung
  | e =>
    if a = .anderesFederwild then nein
    else match e with
      | .keine => nein
      | .waehrendSchusszeit => ja
      | .nachSchonbeginn t => if t < 14 then ja else if t = 14 then offen else nein

/-- § 71 Abs 1 und 2 sowie § 72: Darf in Schonung befindliches Wild am Tag `tag` nicht versendet oder zum Verkauf angeboten werden? Vor dem Ende
    der zweiten Woche der Schonzeit nein, danach ja, am Tag zwei Wochen nach Beginn offen. `bescheinigt`: Der Magistrat hat für dieses
    Wild nach § 72 eine Ausnahme bescheinigt (Erlegung nach §§ 70 oder 76, in Tiergärten, Erwerb nach § 131). Nach dem Ende der Schonzeit (`schonEnde`) ist das Wild nicht mehr „in Schonung befindlich“. `none` vor dem
    1. Jänner 2014.
    @key 20000437/p71/abs1
    @key 20000437/p71/abs2
    @key 20000437/p72/t1 -/
def verkaufVerboten (a : Wildart) (schonBeginn schonEnde tag : Datum) (eingelagert : Einbringung) (bescheinigt : Bool) : Option Wertung :=
  if ¬ giltAb ⟨2014, 1, 1⟩ tag then none
  else some <|
    if bescheinigt || Datum.lt schonEnde tag then nein
    else
      let frist : Wertung :=
        if Datum.lt tag (Datum.plusTage schonBeginn 14) then nein
        else if tag = Datum.plusTage schonBeginn 14 then offen
        else ja
      frist.und (kuehlAusnahme a eingelagert).nicht

/-! ## Abschussplan (§ 75) -/

/-- Wildarten, die § 75 Abs 1 nennt. -/
inductive PlanWild where
  | hochwild | damwild | rehwild | muffelwild | auerhahn | birkhahn | trapphahn | anderes
  deriving DecidableEq, Repr

/-- § 75 Abs 1 und 5: Unterliegt das Wild dem Abschussplan? Die Verordnung kann ihn auf anderes Wild erstrecken. `none` vor 2014.
    @key 20000437/p75/abs1
    @key 20000437/p75/abs5 -/
def planpflichtig (d : Datum) (w : PlanWild) (durchVerordnung : Bool) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none
  else some (w != .anderes || durchVerordnung)

/-- § 75 Abs 1: Der Plan ist bis spätestens 31. März des Jahres beim Magistrat vorzulegen; ob das Ende an einem freien Tag rückt, ist
    offen. `none` vor 2014.
    @key 20000437/p75/abs1 -/
def vorlageRechtzeitig (jahr : Nat) (vorgelegt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2014, 1, 1⟩ vorgelegt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 31⟩ vorgelegt)

/-- § 75 Abs 4 Satz 1: Ist ein Abschuss planpflichtigen Wildes schon deshalb untersagt, weil der Plan nicht genehmigt ist? `false`
    heißt nicht, dass der Abschuss sonst erlaubt ist. `none` vor 2014.
    @key 20000437/p75/abs4 -/
def vorGenehmigungVerboten (d : Datum) (genehmigt : Bool) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none else some (!genehmigt)

/-- § 75 Abs 4 Satz 2: Verstoß gegen die Einhaltungspflicht? Nur die Abweichung ohne Begründung. `none` vor 2014.
    @key 20000437/p75/abs4 -/
def planVerstoss (d : Datum) (abgewichen begruendet : Bool) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none else some (abgewichen && !begruendet)

/-! ## Abschussgrenzen (§§ 74, 77) -/

/-- § 74 Satz 1: Überschreitet der Pächter einer Gemeindejagd in einem der letzten zwei Jagdjahre der Jagdperiode den Durchschnitt der
    vorangegangenen Jagdjahre (`summeVorher` in `jahreVorher` Jahren)? Hat der Magistrat einen erhöhten Abschuss bewilligt oder angeordnet
    (`bewilligt`: die bewilligte Stückzahl), liegt erst ein Abschuss über dieser Zahl darüber. `none` vor 2014 und ohne ein
    vorangegangenes Jagdjahr.
    @key 20000437/p74/abs1 -/
def pachtAbschussUeberschritten (d : Datum) (letzteZweiJahre : Bool) (bewilligt : Option Nat) (summeVorher jahreVorher abschuss : Nat) :
    Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d ∨ jahreVorher = 0 then none
  else
    let ueberBewilligung : Bool := match bewilligt with | some h => decide (h < abschuss) | none => true
    some (letzteZweiJahre && ueberBewilligung && decide (summeVorher < abschuss * jahreVorher))

/-- § 77: Ist ein vom Magistrat festgesetzter Höchstabschuss überschritten? Ohne Festsetzung (`none`) gibt es keine Grenze nach § 77.
    `none` vor 2014.
    @key 20000437/p77 -/
def hoechstabschussUeberschritten (d : Datum) (festgesetzt : Option Nat) (ist : Nat) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none
  else some (match festgesetzt with | some h => decide (h < ist) | none => false)

theorem abschuss_grenzen :
    pachtAbschussUeberschritten ⟨2026, 1, 1⟩ true none 30 3 10 = some false ∧
    pachtAbschussUeberschritten ⟨2026, 1, 1⟩ true none 30 3 11 = some true ∧
    pachtAbschussUeberschritten ⟨2026, 1, 1⟩ true (some 12) 30 3 12 = some false ∧
    pachtAbschussUeberschritten ⟨2026, 1, 1⟩ true (some 12) 30 3 13 = some true ∧
    pachtAbschussUeberschritten ⟨2026, 1, 1⟩ false none 30 3 11 = some false ∧
    hoechstabschussUeberschritten ⟨2026, 1, 1⟩ (some 5) 5 = some false ∧
    hoechstabschussUeberschritten ⟨2026, 1, 1⟩ (some 5) 6 = some true ∧
    hoechstabschussUeberschritten ⟨2026, 1, 1⟩ none 6 = some false ∧
    pachtAbschussUeberschritten ⟨2026, 1, 1⟩ true none 30 0 11 = none := by decide

/-! ## Zwangsabschuss (§ 76) -/

/-- § 76 Abs 1 und 1a: Darf eine angeordnete oder gestattete Verminderung in der Schonzeit durchgeführt werden? Bei anderem als
    Federwild nach Abs 1 Satz 2 ja. Bei Federwild (Abs 1a) setzt die Anordnung voraus, dass es keine andere zufriedenstellende Lösung
    gibt (`keineAlternative`); ob sie auch in der Schonzeit durchzuführen ist, sagt Abs 1a nicht, daher höchstens `offen`.
    `none` vor 2014.
    @key 20000437/p76/abs1
    @key 20000437/p76/abs1a -/
def zwangsabschussSchonzeit (d : Datum) (angeordnet federwild : Bool) (keineAlternative : Wertung) : Option Wertung :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none
  else some <|
    if !angeordnet then nein
    else if federwild then keineAlternative.und offen
    else ja

/-! ## Abschussliste (§ 79) -/

/-- § 79 Satz 2: Wurde die Abschussliste des Jagdjahres `jahr` (Kalenderjahr) bis 31. Jänner des Folgejahres dem Magistrat vorgelegt? Ob das
    Ende an einem freien Tag rückt, ist offen. `none` vor 2014.
    @key 20000437/p79/t1/satz2 -/
def listeRechtzeitig (jahr : Nat) (vorgelegt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2014, 1, 1⟩ vorgelegt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 1, 31⟩ vorgelegt)

/-! ## Verfall (§ 130) -/

/-- Übertretene Bestimmung, soweit § 130 den Verfall daran knüpft. -/
inductive VerfallTat where
  | schonzeit69
  | verkauf71
  | p73
  | pacht74
  | plan75abs4
  | p83
  | p86
  | treibjagd87abs2
  /-- § 88 Abs 2. -/
  | geschoss88abs2
  /-- anderer Verstoß gegen § 88. -/
  | waffe88
  | nacht89
  /-- § 90 Abs 1 bis 5; `ziffer7oder11`: Abs 1 Z 7 oder 11. -/
  | methode90 (ziffer7oder11 : Bool)
  deriving DecidableEq, Repr

structure Verfall where
  /-- Abs 1: Wild, Teile und Trophäen (bei Federwild auch Eier), zwingend. -/
  wildMuss : Bool
  /-- Abs 2: die verbotenen Gegenstände (Tiere), zwingend, ohne Rücksicht auf das Eigentum. -/
  gegenstaendeMuss : Bool
  /-- Abs 3: widerrechtlich verwendete Schusswaffen samt Munition, bei Bestrafung möglich. -/
  waffenKann : Bool
  deriving DecidableEq, Repr

/-- § 130 Abs 1 bis 3: Welcher Verfall ist nach der Übertretung auszusprechen? Die Übertretung wird als feststehend vorausgesetzt. `none`
    vor 2014.
    @key 20000437/p130/abs1
    @key 20000437/p130/abs2
    @key 20000437/p130/abs3 -/
def verfall (d : Datum) : VerfallTat → Option Verfall
  | t =>
    if ¬ giltAb ⟨2014, 1, 1⟩ d then none
    else some
      { wildMuss := match t with | .p83 | .waffe88 => false | _ => true
        gegenstaendeMuss := match t with | .p83 | .nacht89 | .methode90 _ => true | _ => false
        waffenKann := match t with | .geschoss88abs2 | .waffe88 | .methode90 true => true | _ => false }

/-! ## Strafen (§ 129) -/

/-- § 129 Abs 1 und 2: Höchste Geldstrafe in Euro: 3 000, bei erschwerenden Umständen 6 000. `none` vor dem 14. Dezember 2019.
    @key 20000437/p129/abs1
    @key 20000437/p129/abs2 -/
def hoechststrafeEuro (d : Datum) (erschwerend : Bool) : Option Nat :=
  if ¬ giltAb ⟨2019, 12, 14⟩ d then none else some (if erschwerend then 6000 else 3000)

/-- § 129 Abs 3: Höchstdauer des Verlusts der Fähigkeit zum Besitz einer Jagdkarte in Jahren, nur nach rechtskräftiger
    Vorstrafe. `none` vor dem 14. Dezember 2019 oder ohne Vorstrafe.
    @key 20000437/p129/abs3 -/
def kartenverlustJahre (d : Datum) (vorbestraft : Bool) : Option Nat :=
  if ¬ giltAb ⟨2019, 12, 14⟩ d ∨ ¬ vorbestraft then none else some 3

/-! ## Sätze -/

theorem abweichung_mit_begruendung (d : Datum) (h : giltAb ⟨2014, 1, 1⟩ d = true) :
    planVerstoss d true true = some false ∧ planVerstoss d true false = some true ∧ planVerstoss d false false = some false := by
  simp [planVerstoss, h]

theorem ohne_genehmigung_nie (d : Datum) : vorGenehmigungVerboten d false ≠ some false := by
  unfold vorGenehmigungVerboten; split <;> simp

/-- Schonzeit ab 1. März: bis 14. März verkäuflich, am 15. März offen, ab 16. März verboten; die Ausnahme erfasst Stockente bei
    Einlagerung bis 14. März (am 15. offen), aber kein anderes Federwild. -/
theorem verkauf_grenze :
    verkaufVerboten .haarwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 3, 14⟩ .keine false = some nein ∧
    verkaufVerboten .haarwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 3, 15⟩ .keine false = some offen ∧
    verkaufVerboten .haarwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 3, 16⟩ .keine false = some ja ∧
    verkaufVerboten .stockente ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 1⟩ (.nachSchonbeginn 13) false = some nein ∧
    verkaufVerboten .stockente ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 1⟩ (.nachSchonbeginn 14) false = some offen ∧
    verkaufVerboten .stockente ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 1⟩ (.nachSchonbeginn 15) false = some ja ∧
    verkaufVerboten .stockente ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 1⟩ .waehrendSchusszeit false = some nein ∧
    verkaufVerboten .anderesFederwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 1⟩ .waehrendSchusszeit false = some ja ∧
    verkaufVerboten .haarwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 3, 16⟩ .keine true = some nein ∧
    verkaufVerboten .haarwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 16⟩ .keine false = some nein ∧
    verkaufVerboten .haarwild ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 15⟩ .keine false = some ja := by decide +kernel

theorem schonzeit_grenzen_wien :
    inSchonzeit ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 3, 1⟩ = some true ∧ inSchonzeit ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 15⟩ = some true ∧
    inSchonzeit ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 8, 16⟩ = some false ∧ inSchonzeit ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ ⟨2026, 2, 28⟩ = some false ∧
    inSchonzeit ⟨2013, 3, 1⟩ ⟨2013, 8, 15⟩ ⟨2013, 5, 1⟩ = none := by decide

theorem plan_beispiele_wien :
    planpflichtig ⟨2026, 1, 1⟩ .rehwild false = some true ∧ planpflichtig ⟨2026, 1, 1⟩ .anderes false = some false ∧
    planpflichtig ⟨2026, 1, 1⟩ .anderes true = some true ∧ vorGenehmigungVerboten ⟨2026, 1, 1⟩ true = some false ∧
    vorlageRechtzeitig 2026 ⟨2026, 3, 31⟩ = some ja ∧ vorlageRechtzeitig 2026 ⟨2026, 4, 2⟩ = some nein := by decide +kernel

/-- Der 31. März 2029 ist ein Samstag; der Montag danach ist der Ostermontag, der nächste Werktag der 3. April. -/
theorem vorlage_ostern :
    vorlageRechtzeitig 2029 ⟨2029, 4, 3⟩ = some offen ∧ vorlageRechtzeitig 2029 ⟨2029, 3, 31⟩ = some ja := by decide +kernel

theorem zwang_beispiele_wien :
    zwangsabschussSchonzeit ⟨2026, 1, 1⟩ true false nein = some ja ∧ zwangsabschussSchonzeit ⟨2026, 1, 1⟩ false false ja = some nein ∧
    zwangsabschussSchonzeit ⟨2026, 1, 1⟩ true true nein = some nein ∧ zwangsabschussSchonzeit ⟨2026, 1, 1⟩ true true ja = some offen := by
  decide

theorem strafe_beispiele_wien :
    hoechststrafeEuro ⟨2026, 1, 1⟩ false = some 3000 ∧ hoechststrafeEuro ⟨2026, 1, 1⟩ true = some 6000 ∧
    hoechststrafeEuro ⟨2019, 12, 13⟩ false = none ∧ kartenverlustJahre ⟨2026, 1, 1⟩ true = some 3 ∧
    kartenverlustJahre ⟨2026, 1, 1⟩ false = none := by decide

theorem liste_beispiele_wien :
    listeRechtzeitig 2026 ⟨2027, 1, 29⟩ = some ja ∧ listeRechtzeitig 2026 ⟨2027, 1, 31⟩ = some ja ∧
    listeRechtzeitig 2026 ⟨2027, 2, 1⟩ = some offen ∧ listeRechtzeitig 2026 ⟨2027, 2, 2⟩ = some nein := by decide +kernel

theorem verfall_beispiele_wien :
    verfall ⟨2026, 9, 1⟩ .schonzeit69 = some ⟨true, false, false⟩ ∧ verfall ⟨2026, 9, 1⟩ .nacht89 = some ⟨true, true, false⟩ ∧
    verfall ⟨2026, 9, 1⟩ (.methode90 true) = some ⟨true, true, true⟩ ∧ verfall ⟨2026, 9, 1⟩ .waffe88 = some ⟨false, false, true⟩ ∧
    verfall ⟨2013, 12, 31⟩ .schonzeit69 = none ∧
    verfall ⟨2026, 9, 1⟩ .p83 = some ⟨false, true, false⟩ ∧
    verfall ⟨2026, 9, 1⟩ .p86 = some ⟨true, false, false⟩ := by decide

end AustrianLawLean.WrJagdG.Abschuss

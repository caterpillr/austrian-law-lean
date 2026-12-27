import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Probefahrten und blaue Probekennzeichen (§ 45 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 45 (`NOR40213179`).

* **Probekennzeichen** gibt es nur mit einer Bewilligung, und die bekommen nur bestimmte Betriebe und Sachverständige, keine Privatpersonen.
* **Erlaubte Zwecke:** das Fahrzeug erproben oder vorführen, es im Geschäftsbetrieb überführen, es als Käufer abholen, zur Begutachtung fahren.
* **Überlassen an Kaufinteressenten:** höchstens 72 Stunden und nur bis 3 500 kg. Der Händler muss eine Bescheinigung mit Beginn und Ende mitgeben.
* **Fahrtenbuch:** Der Betrieb trägt jede Fahrt vorher ein und hebt den Nachweis drei Jahre auf.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `KFG 1967 §45` beim VwGH 47 Treffer, beim OGH 4, beim VfGH 1; nur Rechtssätze, beim VwGH alle gelesen). Tragend:

* **VwGH 81/03/0085, 30. 9. 1981** (`ECLI:AT:VWGH:1981:1981030085.X01`): Wird der Zusammenhang mit dem Zweck unterbrochen und das Fahrzeug weiter auf der Straße verwendet, liegt »keine Probefahrt mehr vor«. Eine Pause für »sich täglich einstellenden Lebensbedürfnissen« schadet nicht, wenn sie angemessen kurz ist.
* **VwGH Ra 2022/02/0104, 14. 6. 2022** (`ECLI:AT:VWGH:2022:RA2022020104.L03`): »Eine Probefahrt kann auch mit einem Nebenzweck verbunden werden.« Geht der zeitliche und örtliche Zusammenhang verloren, ist es keine mehr. Das hängt vom Einzelfall ab.
* **VwGH 88/03/0158, 27. 9. 1989** (`ECLI:AT:VWGH:1989:1988030158.X02`): Nötig ist auch »eine Fahrt im Rahmen des gewerblichen Betriebes des Besitzers der Bewilligung«.
* **VwGH 2799/78, 11. 9. 1979** (`ECLI:AT:VWGH:1979:1978002799.X04`): Einen Bekannten aus Gefälligkeit heimzubringen ist keine Probefahrt.
* **VwGH 1160/75, 19. 1. 1976** (`ECLI:AT:VWGH:1976:1975001160.X02`): »Die mißbräuchliche Verwendung von Probefahrtkennzeichen ist nach § 45 Abs 4 zweiter Satz jedermann verboten.« Nicht nur der Betrieb kann also bestraft werden.
* **VwGH 2013/02/0143, 4. 5. 2015** (`ECLI:AT:VWGH:2015:2013020143.X01`): Die Bescheinigung muss nur beim Überlassen an Kaufinteressenten im geparkten Fahrzeug liegen.
* **VwGH 2004/11/0183, 27. 9. 2007** (`ECLI:AT:VWGH:2007:2004110183.X01`): Die Liste der Betriebe ist abschließend. Wer Fahrzeuge nur auf eigener Achse überstellt, »befördert« sie nicht.
* **VwGH Ra 2016/11/0144, 8. 11. 2016** (`ECLI:AT:VWGH:2016:RA2016110144.L03`): Ob die Behörde die Bewilligung wegen Verstößen aufhebt, ist »eine Ermessensentscheidung«.

* **VwGH 2001/11/0048, 30. 5. 2001** (`ECLI:AT:VWGH:2001:2001110048.X02`): Die Aufhebung der Bewilligung kann sich nicht auf die Gründe des § 44 Abs 2 stützen. Sie sind für die Zulassung gedacht.
* **OGH 7 Ob 81/15k, 2. 7. 2015** (RS0065904, `ECLI:AT:OGH0002:1984:RS0065904`): Die Fahrt »zum Mittagessen nach Hause« ist »auch dann unzulässig, wenn mit dieser Fahrt ein geschäftlicher Zweck« verbunden ist. Der VwGH lässt 2022 einen Nebenzweck zu, aber bei einer echten Probefahrt. Im Modell entscheidet beides der Zusammenhang, den man angeben muss.
* **OGH 7 Ob 34/26i, 15. 4. 2026** (RS0065654, `ECLI:AT:OGH0002:1972:RS0065654`): Wer Probekennzeichen für andere Fahrten benützt, riskiert den Versicherungsschutz: »Die Versicherung ist daher dann leistungsfrei.« Der Rechtssatz stammt aus 1972 und dem KFG 1955. Ob das im Einzelfall so ist, richtet sich nach dem Versicherungsvertrag und ist hier nicht gerechnet.

## Zweifel

* **Schwerere Fahrzeuge für Kaufinteressenten:** Über 3 500 kg gilt die Regel über das Überlassen nicht. Eine einzelne Fahrt zum Erproben kann trotzdem eine Probefahrt sein. Ergebnis `offen`.
* **Überstellungsfirmen für Nutzfahrzeuge:** Solche Fahrten nennt das Gesetz heute ausdrücklich als Probefahrten (Abs 1 Z 1). Ob die Firma selbst eine Bewilligung bekommt, obwohl Abs 3 sie nicht nennt, ist nach der Entscheidung aus 2007 nicht mehr geklärt. Ergebnis `offen`.
* **Verlässlichkeit:** Sie „kann angenommen werden“, wenn keine Aufhebung in den letzten sechs Monaten und keine steuerlichen Bedenken vorliegen. Auch dann entscheidet die Behörde. Das Modell sagt daher nur für die sechs Monate nach einer Aufhebung sicher `nein`, sonst `offen`.

## Nicht modelliert

* @nicht-modelliert 10011384/p45/abs4/satz1: Die Behörde legt mit der Bewilligung die Kennzeichen fest.
* @nicht-modelliert 10011384/p45/abs4/satz3: Der Betrieb bekommt einen Probefahrtschein.
* @nicht-modelliert 10011384/p45/abs5/satz1: Übergroße oder zu schwere Fahrzeuge brauchen eine Bewilligung des Landeshauptmanns.
* @nicht-modelliert 10011384/p45/abs5/satz2: Sie gilt nur für bestimmte Strecken.
* @nicht-modelliert 10011384/p45/abs5/satz3: Anhörung der Straßenverwaltungen.
* @nicht-modelliert 10011384/p45/abs5/satz4: Verfahren wie bei der eingeschränkten Zulassung.
* @nicht-modelliert 10011384/p45/abs6/satz1: Inhalt des Fahrtenbuchs (Lenker, Tag, Marke, Type, Fahrgestellnummer oder Kennzeichen), einzutragen vor jeder Fahrt.
* @nicht-modelliert 10011384/p45/abs6a/satz4: Verweis auf die Regeln über Abmeldung und Aufhebung.
* @nicht-modelliert 10011384/p45/abs6a/satz5: Nach der Aufhebung sind Tafeln und Schein abzuliefern.
* @nicht-modelliert 10011384/p45/abs6a/satz6: Keine Entschädigung dafür.
* @nicht-modelliert 10011384/p45/abs7/satz1: Dasselbe, wenn die Berechtigung erlischt.
* @nicht-modelliert 10011384/p45/abs7/satz2: Auch dann keine Entschädigung.
* @nicht-modelliert 10011384/p45/abs8/satz1: Heeresfahrzeuge.
* @nicht-modelliert 10011384/p45/abs8/satz2: Heeresfahrzeuge.
* Strafen: `KFG.Strafrahmen`. Fahrten auf Privatgrund ohne öffentlichen Verkehr fallen nicht unter § 45.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 45 KFG: Probefahrten, Probekennzeichen, Überlassen an Kaufinteressenten, Bescheinigung, Bewilligung für Betriebe, Fahrtenbuch | `ueberlassen_72_stunden`, `private_bekommen_keine`, `probekennzeichen_braucht_betrieb`, `kundenauto_ohne_probekennzeichen`

namespace AustrianLawLean.KFG.Probefahrten

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Was eine Probefahrt ist (§ 45 Abs 1) -/

/-- Wozu gefahren wird. -/
inductive Zweck where
  /-- Prüfen, ob das Fahrzeug oder ein Teil funktioniert oder was es leistet. -/
  | erproben
  /-- Das Fahrzeug jemandem vorführen. -/
  | vorfuehren
  /-- Im Rahmen des Geschäftsbetriebs an einen anderen Ort bringen. -/
  | ueberfuehrenImBetrieb
  /-- Leerer Bus oder Lkw (Klassen M2, M3, N2, N3), gewerbsmäßig im Auftrag des Herstellers oder Händlers überführt. -/
  | nutzfahrzeugImAuftrag
  /-- Der Käufer holt das Fahrzeug beim Verkäufer ab. -/
  | abholungDurchKaeufer
  /-- Fahrt zur Begutachtung oder Überprüfung. -/
  | zurBegutachtung
  /-- Einem Kaufinteressenten überlassen: höchstes zulässiges Gesamtgewicht in kg und Dauer in Stunden. -/
  | kaufinteressent (gewichtKg stunden : Nat)
  /-- Jeder andere Zweck, etwa Einkauf, Urlaub oder ein Bekannter, der heim will. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 45 Abs 1: Gehört der Zweck zu den Probefahrten?
    * @key 10011384/p45/abs1/satz2
    * @key 10011384/p45/abs1/satz3
    * @key 10011384/p45/abs1/z1
    * @key 10011384/p45/abs1/z2
    * @key 10011384/p45/abs1/z3
    * @key 10011384/p45/abs1/z4 -/
def zweckErlaubt : Zweck → Wertung
  | .kaufinteressent kg std => if 72 < std then .nein else if kg ≤ 3500 then .ja else .offen
  | .anderer => .nein
  | _ => .ja

/-- Ist die Fahrt eine Probefahrt? `zusammenhang`: Steht das, was der Lenker gerade tut, noch in Zusammenhang mit dem Zweck (VwGH 81/03/0085)? -/
def istProbefahrt (z : Zweck) (zusammenhang : Wertung) : Wertung := (zweckErlaubt z).und zusammenhang

/-- § 45 Abs 1 Satz 1, Abs 4 Satz 2: Darf ein nicht zugelassenes Fahrzeug mit Probekennzeichen auf die öffentliche Straße? `bewilligung`: Das Kennzeichen gehört zu einer aufrechten Bewilligung. `imBetrieb`: Die Fahrt gehört zum Betrieb ihres Besitzers (VwGH 88/03/0158).
    * @key 10011384/p45/abs1/satz1
    * @key 10011384/p45/abs4/satz2 -/
def probekennzeichenErlaubt (bewilligung imBetrieb : Bool) (z : Zweck) (zusammenhang : Wertung) : Wertung :=
  if bewilligung && imBetrieb then istProbefahrt z zusammenhang else .nein

/-- § 45 Abs 2: Der Besitzer der Bewilligung macht mit einem zugelassenen Kundenauto eine Probefahrt. Es genügt das Probekennzeichen, die Teilnahme des Zulassungsbesitzers oder seines Bevollmächtigten oder dessen schriftlicher Auftrag. Für Werkstätten ohne Bewilligung und für andere Fahrten sagt Abs 2 nichts (`offen`).
    * @key 10011384/p45/abs2 -/
def kundenautoErlaubt (bewilligung probefahrt probekennzeichen besitzerFaehrtMit schriftlicherAuftrag : Bool) : Wertung :=
  if !(bewilligung && probefahrt) then .offen else if probekennzeichen || besitzerFaehrtMit || schriftlicherAuftrag then .ja else .nein

/-! ### Bescheinigung für den Lenker (§ 45 Abs 1a und 6) -/

/-- Was in der Bescheinigung stehen muss. -/
inductive Inhalt where
  | zielUndZweck
  | beginnUndEnde
  deriving DecidableEq, Repr

/-- § 45 Abs 6 Satz 3 bis 5: Was der Betrieb dem Lenker bescheinigen muss. `freiland`: Freilandstraße. `betriebImOrt`: Der Betrieb liegt im Ortsgebiet. `kaufinteressent`: Das Fahrzeug ist einem Kaufinteressenten überlassen.
    * @key 10011384/p45/abs6/satz3
    * @key 10011384/p45/abs6/satz4
    * @key 10011384/p45/abs6/satz5 -/
def bescheinigung (freiland sonnOderFeiertag betriebImOrt kaufinteressent : Bool) : List Inhalt :=
  (if sonnOderFeiertag || (freiland && betriebImOrt) then [.zielUndZweck] else []) ++ (if kaufinteressent then [.beginnUndEnde] else [])

/-- Wo die Bescheinigung beim Parken liegen muss. -/
inductive Hinterlegung where
  | hinterWindschutzscheibe
  | gutSichtbarAmFahrzeug
  deriving DecidableEq, Repr

/-- § 45 Abs 1a: Muss die Bescheinigung im geparkten Fahrzeug liegen? Nur beim Überlassen an Kaufinteressenten und nur auf öffentlichen Straßen (VwGH 2013/02/0143).
    * @key 10011384/p45/abs1a/satz1
    * @key 10011384/p45/abs1a/satz2 -/
def beimParken (kaufinteressent oeffentlicheStrasse mehrspurig : Bool) : Option Hinterlegung :=
  if kaufinteressent && oeffentlicheStrasse then some (if mehrspurig then .hinterWindschutzscheibe else .gutSichtbarAmFahrzeug) else none

/-! ### Bewilligung für den Betrieb (§ 45 Abs 3 und 6a) -/

/-- Was der Antragsteller tut. -/
inductive Taetigkeit where
  /-- Kraftfahrzeuge oder Anhänger erzeugen oder instand setzen, gewerblich oder für einen größeren eigenen Fuhrpark. -/
  | erzeugungInstandsetzung
  | handel
  /-- Fahrzeuge gewerbsmäßig transportieren, nicht nur auf eigener Achse überstellen. -/
  | transport
  /-- Anstalt oder Betrieb, der im öffentlichen Interesse Fahrzeuge instand setzt oder prüft. -/
  | pruefanstalt
  /-- Servicestation oder Reinigungsbetrieb, der Kundenautos abholt und zurückbringt. -/
  | serviceMitAbholung
  /-- Gerichtlich zertifizierter Sachverständiger für eines der im Gesetz genannten Fachgebiete. -/
  | sachverstaendiger
  /-- Überstellt leere Busse oder Lkw auf eigener Achse für Hersteller oder Händler. -/
  | nutzfahrzeugUeberstellung
  /-- Alles andere, auch Privatpersonen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 45 Abs 3 Z 1: Kann jemand mit dieser Tätigkeit die Bewilligung bekommen?
    * @key 10011384/p45/abs3/z1
    * @key 10011384/p45/abs3/s1 -/
def taetigkeitGenuegt : Taetigkeit → Wertung
  | .nutzfahrzeugUeberstellung => .offen
  | .andere => .nein
  | _ => .ja

/-- § 45 Abs 3 Z 4, Abs 6a Satz 2: Ist der Antragsteller verlässlich? `aufgehoben`: Tag, an dem eine frühere Bewilligung wegen Missbrauchs oder wiederholter Verstöße gegen die Eintragungspflicht aufgehoben wurde. In den sechs Monaten danach gibt es keine neue. Sonst „kann“ die Verlässlichkeit angenommen werden, wenn auch keine steuerlichen Bedenken bestehen; fest steht sie damit nicht (`offen`).
    * @key 10011384/p45/abs3/z4
    * @key 10011384/p45/abs6a/satz2 -/
def verlaesslich (aufgehoben : Option Datum) (heute : Datum) : Wertung :=
  match aufgehoben with
  | some d => if Datum.le heute (d.plusMonate 6) then .nein else .offen
  | none => .offen

/-- § 45 Abs 3: Muss die Behörde die Bewilligung erteilen? `notwendig`: Der Antragsteller macht glaubhaft, dass er solche Fahrten braucht. `versichert`: Für jedes beantragte Kennzeichen liegt eine Versicherungsbestätigung vor.
    * @key 10011384/p45/abs3/satz1
    * @key 10011384/p45/abs3/z2
    * @key 10011384/p45/abs3/z3 -/
def bewilligung (t : Taetigkeit) (notwendig versichert : Bool) (verlaesslich : Wertung) : Wertung :=
  if notwendig && versichert then (taetigkeitGenuegt t).und verlaesslich else .nein

/-- § 45 Abs 6a: Muss die Behörde die Bewilligung aufheben? `ja`: Sie muss. `offen`: Sie kann, nach Ermessen. `missbrauch`: Zahl der Fälle von Missbrauch. `verstoesse`: Zahl der Verstöße gegen die Eintragungs- und Bescheinigungspflicht. Eines von beiden muss sich wiederholt haben.
    * @key 10011384/p45/abs6a/satz1
    * @key 10011384/p45/abs6a/satz3 -/
def aufheben (voraussetzungenNochDa : Bool) (missbrauch verstoesse : Nat) : Wertung :=
  if !voraussetzungenNochDa then .ja else if 2 ≤ missbrauch ∨ 2 ≤ verstoesse then .offen else .nein

/-- § 45 Abs 6 Satz 2: Bis zu diesem Tag ist das Fahrtenbuch aufzuheben, drei Jahre ab der letzten Eintragung.
    * @key 10011384/p45/abs6/satz2 -/
def fahrtenbuchBis (letzteEintragung : Datum) : Datum := letzteEintragung.plusJahre 3

/-! ### Sätze -/

/-- **72 Stunden:** Ein Pkw darf einem Kaufinteressenten 72 Stunden überlassen werden, nicht länger. Über 3 500 kg ist es offen. -/
theorem ueberlassen_72_stunden (kg std : Nat) : zweckErlaubt (.kaufinteressent kg std) = .ja ↔ kg ≤ 3500 ∧ std ≤ 72 := by
  show (if 72 < std then Wertung.nein else if kg ≤ 3500 then .ja else .offen) = .ja ↔ _
  by_cases h1 : 72 < std <;> by_cases h2 : kg ≤ 3500 <;> simp [h1, h2] <;> omega

/-- Grenzfälle dazu. -/
theorem kaufinteressent_grenzen :
    zweckErlaubt (.kaufinteressent 3500 72) = .ja ∧ zweckErlaubt (.kaufinteressent 3501 72) = .offen ∧ zweckErlaubt (.kaufinteressent 3500 73) = .nein ∧ zweckErlaubt (.kaufinteressent 7500 73) = .nein := by decide

/-- **Ohne Bewilligung oder außerhalb des Betriebs** ist das Probekennzeichen nie erlaubt, egal wozu gefahren wird. -/
theorem probekennzeichen_braucht_betrieb (z : Zweck) (w : Wertung) (b : Bool) : probekennzeichenErlaubt false b z w = .nein ∧ probekennzeichenErlaubt b false z w = .nein := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- **Private Fahrt:** Ein anderer Zweck ist nie eine Probefahrt. Beim Vorführen kommt es auf den Zusammenhang an. -/
theorem privatfahrt_nie (w : Wertung) : istProbefahrt .anderer w = .nein ∧ istProbefahrt .vorfuehren w = w := by cases w <;> decide

/-- **Beispiele:** Abholung durch den Käufer, Fahrt zur Begutachtung, Überführung, abgerissener Zusammenhang. -/
theorem probefahrt_beispiele :
    probekennzeichenErlaubt true true .abholungDurchKaeufer .ja = .ja ∧ probekennzeichenErlaubt true true .zurBegutachtung .ja = .ja ∧ probekennzeichenErlaubt true true .ueberfuehrenImBetrieb .ja = .ja ∧
    probekennzeichenErlaubt true true .nutzfahrzeugImAuftrag .ja = .ja ∧ probekennzeichenErlaubt true true .erproben .ja = .ja ∧ probekennzeichenErlaubt true true .erproben .nein = .nein := by decide

/-- **Kundenauto:** Ohne Probekennzeichen, ohne den Kunden und ohne schriftlichen Auftrag darf die Werkstatt keine Probefahrt machen. Jedes davon genügt. Hat sie keine Bewilligung oder ist es keine Probefahrt, lässt § 45 Abs 2 die Frage offen. -/
theorem kundenauto_ohne_probekennzeichen (p m s : Bool) :
    (kundenautoErlaubt true true p m s = .nein ↔ p = false ∧ m = false ∧ s = false) ∧ kundenautoErlaubt true true true false false = .ja ∧ kundenautoErlaubt true true false true false = .ja ∧ kundenautoErlaubt true true false false true = .ja ∧
    kundenautoErlaubt false true p m s = .offen ∧ kundenautoErlaubt true false p m s = .offen := by cases p <;> cases m <;> cases s <;> decide

/-- **Bescheinigung:** Im Ort an einem Werktag keine. Auf der Freilandstraße nur, wenn der Betrieb im Ortsgebiet liegt; am Sonntag immer. Ein Kaufinteressent braucht zusätzlich Beginn und Ende. -/
theorem probefahrt_bescheinigung :
    bescheinigung false false true false = [] ∧ bescheinigung true false true false = [.zielUndZweck] ∧ bescheinigung true false false false = [] ∧ bescheinigung false true false false = [.zielUndZweck] ∧
    bescheinigung false false true true = [.beginnUndEnde] ∧ bescheinigung true false true true = [.zielUndZweck, .beginnUndEnde] := by decide

/-- **Parken:** Nur beim Überlassen an Kaufinteressenten muss die Bescheinigung sichtbar im Auto liegen. -/
theorem parken_nur_bei_kaufinteressenten (s m : Bool) :
    beimParken false s m = none ∧ beimParken true false m = none ∧ beimParken true true true = some .hinterWindschutzscheibe ∧ beimParken true true false = some .gutSichtbarAmFahrzeug := by
  cases s <;> cases m <;> decide

/-- **Privatpersonen** bekommen keine Bewilligung, auch wenn alles andere passt. -/
theorem private_bekommen_keine (n v : Bool) (w : Wertung) : bewilligung .andere n v w = .nein := by cases n <;> cases v <;> cases w <;> decide

/-- **Wer sie bekommt:** Händler, Werkstätten und die anderen genannten Betriebe, wenn sie verlässlich und versichert sind und die Fahrten brauchen. -/
theorem probefahrt_bewilligung :
    bewilligung .handel true true .ja = .ja ∧ bewilligung .erzeugungInstandsetzung true true .ja = .ja ∧ bewilligung .transport true true .ja = .ja ∧ bewilligung .pruefanstalt true true .ja = .ja ∧
    bewilligung .serviceMitAbholung true true .ja = .ja ∧ bewilligung .sachverstaendiger true true .ja = .ja ∧ bewilligung .nutzfahrzeugUeberstellung true true .ja = .offen ∧
    bewilligung .handel true false .ja = .nein ∧ bewilligung .handel false true .ja = .nein ∧ bewilligung .handel true true .nein = .nein := by decide

/-- **Sperre:** Nach einer Aufhebung am 10. März 2027 gibt es bis 10. September 2027 keine neue Bewilligung. Danach entscheidet die Behörde. -/
theorem sperre_sechs_monate :
    verlaesslich (some ⟨2027, 3, 10⟩) ⟨2027, 9, 10⟩ = .nein ∧ verlaesslich (some ⟨2027, 3, 10⟩) ⟨2027, 9, 11⟩ = .offen ∧ verlaesslich none ⟨2027, 9, 10⟩ = .offen := by decide +kernel

/-- **Aufhebung:** Ein einzelner Verstoß genügt nicht, auch nicht zusammen mit einem einzelnen Missbrauch. Ab dem zweiten gleicher Art kann die Behörde aufheben, ohne die Voraussetzungen muss sie. -/
theorem probefahrt_aufhebung : aufheben true 1 1 = .nein ∧ aufheben true 2 0 = .offen ∧ aufheben true 0 2 = .offen ∧ aufheben false 0 0 = .ja := by decide

/-- **Fahrtenbuch:** letzte Eintragung am 14. Mai 2027, aufzuheben bis 14. Mai 2030. -/
theorem fahrtenbuch_drei_jahre : fahrtenbuchBis ⟨2027, 5, 14⟩ = ⟨2030, 5, 14⟩ := by decide +kernel

end AustrianLawLean.KFG.Probefahrten

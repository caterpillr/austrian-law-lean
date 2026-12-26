/-!
# Vorrang (§ 19 StVO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. StVO 1960 § 19: `NOR40245672`.

Zitate (§ 19 StVO, Auszug):
* **Abs 1:** „Fahrzeuge, die von rechts kommen, haben, sofern die folgenden Absätze nichts anderes
  bestimmen, den Vorrang; Schienenfahrzeuge jedoch auch dann, wenn sie von links kommen.“
* **Abs 2:** „Einsatzfahrzeuge (§ 2 Abs. 1 Z 25) haben immer den Vorrang.“
* **Abs 3:** „Fahrzeuge, die auf einer Vorrangstraße fahren, haben den Vorrang gegenüber Fahrzeugen
  auf kreuzenden oder einmündenden Straßen.“
* **Abs 4 Satz 1:** „Ist vor einer Kreuzung das Vorschriftszeichen „Vorrang geben“ oder „Halt“
  angebracht, so haben sowohl die von rechts als auch die von links kommenden Fahrzeuge den
  Vorrang.“
* **Abs 5:** „Fahrzeuge, die ihre Fahrtrichtung beibehalten oder nach rechts einbiegen, haben,
  sofern sich aus Abs. 4 nichts anderes ergibt, den Vorrang gegenüber entgegenkommenden, nach links
  einbiegenden Fahrzeugen; […]“
* **Abs 6:** „Fahrzeuge im fließenden Verkehr haben den Vorrang gegenüber Fahrzeugen, die von
  Nebenfahrbahnen, von Fußgängerzonen, von Wohnstraßen, von Haus- oder Grundstücksausfahrten, von
  Garagen, von Parkplätzen, von Tankstellen, von Feldwegen oder dgl. kommen.“
* **Abs 7:** „Wer keinen Vorrang hat (der Wartepflichtige), darf durch Kreuzen, Einbiegen oder
  Einordnen die Lenker von Fahrzeugen mit Vorrang (die Vorrangberechtigten) weder zu unvermitteltem
  Bremsen noch zum Ablenken ihrer Fahrzeuge nötigen.“
* **Abs 8 Satz 1 und 2:** „Der Lenker eines Fahrzeuges darf auf seinen Vorrang verzichten, wobei ein
  solcher Verzicht dem Wartepflichtigen deutlich erkennbar zu machen ist. Das
  Zum-Stillstand-Bringen eines Fahrzeuges, ausgenommen eines Schienenfahrzeuges in Haltestellen, aus
  welchem Grund immer, insbesondere auch in Befolgung eines gesetzlichen Gebotes, gilt als Verzicht
  auf den Vorrang.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0074916** (`2Ob95/63; …; 2Ob183/17a`, `ECLI:AT:OGH0002:1963:RS0074916`, Norm: `StVO 1960 §19 Abs8`): »Das Anhalten des Fahrzeuges gilt als Verzicht auf den Vorrang auch dann,
  wenn der im Vorrang Befindliche lediglich in Erfüllung seiner eigenen Wartepflicht anhält […].«
  Das bestätigt den Wortlaut des Abs 8 („aus welchem Grund immer“) und steht deshalb nur als Quelle
  hier; es ist der Ausweg aus dem Zirkel der Rechtsregel (`rechtsregel_zirkel`).
* **OGH RS0073424** (`2Ob102/62; …; 2Ob154/16k`, `ECLI:AT:OGH0002:1962:RS0073424`, Normen: `StVO 1960 §3; §19`): »Der Lenker eines Vorrang genießenden Fahrzeuges darf auf Kreuzungen den
  Querverkehr nicht gänzlich unbeachtet lassen.« Das Modell sagt nur, **wer** Vorrang hat; ob der
  Vorrangberechtigte trotzdem (mit) haftet, sagt es nicht (siehe „Nicht modelliert“).

## Befunde

* **Widerspruchsfrei (`vorrang_vertauscht`):** Vertauscht man die beiden Fahrzeuge (und damit
  rechts und links), vertauscht sich das Ergebnis. Die modellierten Regeln geben also nie beiden
  Fahrzeugen zugleich den Vorrang.
* **Einsatzfahrzeug (`einsatzfahrzeug_immer_vorrang`):** gegenüber jedem anderen Fahrzeug, das nicht
  selbst ein Einsatzfahrzeug ist, gleich wie die übrigen Umstände sind (Abs 2). Treffen zwei
  Einsatzfahrzeuge aufeinander, ist der Fall im Modell `nichtGeregelt`.
* **Zirkel der Rechtsregel (`rechtsregel_zirkel`):** Kommen an einer Kreuzung ohne Zeichen vier
  gleichartige Fahrzeuge aus allen vier Richtungen, hat jedes ein Fahrzeug von rechts und muss
  warten. § 19 Abs 1 allein löst das nicht; erst der Verzicht nach Abs 8 (Stillstand gilt als
  Verzicht, OGH RS0074916) löst es.
* **Zeichen schlägt Rechtsregel (`zeichen_schlaegt_rechtsregel`):** Wer „Vorrang geben“ hat, wartet
  auch auf das Fahrzeug von links (Abs 4); wer aus einer Ausfahrt kommt, wartet auch auf
  Linksabbieger im fließenden Verkehr (Abs 6).

**Annahmen zur Reihenfolge:** Das Modell prüft die Absätze in der Reihenfolge Abs 2, Abs 6,
Abs 3 und 4, Abs 5, Abs 1. Der Wortlaut ordnet ausdrücklich nur an, dass Abs 1 nachrangig ist
(„sofern die folgenden Absätze nichts anderes bestimmen“) und Abs 4 dem Abs 5 vorgeht („sofern
sich aus Abs. 4 nichts anderes ergibt“); die übrige Reihenfolge ist eine Modellannahme.

## Nicht modelliert

* In `StVO.Vorrangverzicht` steht: Abs 4 Satz 2 (Zusatztafel mit abknickender Vorrangstraße), Abs 6a
  und 6b (Radwege, Nebenfahrbahnen), Abs 7 (Wartepflicht) und Abs 8 (Verzicht). `vorrang` rechnet ohne sie.
* Abs 5 zweiter Halbsatz (gleiche Richtung, nach rechts einbiegend), Regelung durch
  Lichtzeichen und Organe (§§ 36 bis 38 StVO), Fahrstreifenende (§ 11 StVO, OGH RS0058743),
  Fußgänger und Schutzwege.
* Was ein Einsatzfahrzeug ist (§ 2 Abs 1 Z 25 StVO), was Vorrangstraßen sind (Zeichen nach § 52 StVO):
  Parameter.
* Der Vertrauensgrundsatz (§ 3 StVO) sowie Haftung und
  Verschuldensteilung (EKHG, ABGB): Das Modell sagt nur, wer Vorrang hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 StVO, OGH RS0074916, RS0073424 | `vorrang_vertauscht`, `nie_beide`, `einsatzfahrzeug_immer_vorrang`, `rechtsregel_zirkel`, `zeichen_schlaegt_rechtsregel`

namespace AustrianLawLean.StVO.Vorrang

/-- Was der Lenker an der Kreuzung vorhat. -/
inductive Absicht where
  /-- Fahrtrichtung beibehalten. -/
  | geradeaus
  | rechtsEinbiegen
  | linksEinbiegen
  deriving DecidableEq, Repr

/-- Woher das Fahrzeug kommt (Abs 6). -/
inductive Herkunft where
  | fliessenderVerkehr
  /-- Aus Nebenfahrbahn, Fußgängerzone, Wohnstraße, Haus- oder Grundstücksausfahrt, Garage,
      Parkplatz, Tankstelle, Feldweg oder dergleichen. -/
  | ausfahrtOderDergleichen
  deriving DecidableEq, Repr

/-- Ein Fahrzeug, das sich der Kreuzung nähert. -/
structure Fahrzeug where
  /-- Abs 2: Einsatzfahrzeug nach § 2 Abs 1 Z 25 StVO (Parameter). -/
  einsatzfahrzeug : Bool := false
  /-- Abs 1: Schienenfahrzeug. -/
  schienenfahrzeug : Bool := false
  /-- Abs 6. -/
  herkunft : Herkunft := .fliessenderVerkehr
  /-- Abs 3 und 4: Das Fahrzeug kommt auf einer Straße, die eine Vorrangstraße kreuzt, oder vor ihm
      steht „Vorrang geben“ oder „Halt“. -/
  wartepflichtDurchZeichen : Bool := false
  absicht : Absicht := .geradeaus
  deriving DecidableEq, Repr

/-- Woher das zweite Fahrzeug aus Sicht des ersten kommt. -/
inductive Lage where
  | vonRechts
  | vonLinks
  | entgegen
  deriving DecidableEq, Repr

/-- Dieselbe Lage aus Sicht des anderen Fahrzeugs. -/
def Lage.umgekehrt : Lage → Lage
  | .vonRechts => .vonLinks
  | .vonLinks => .vonRechts
  | .entgegen => .entgegen

/-- Wer Vorrang hat. -/
inductive Ergebnis where
  | erstes
  | zweites
  /-- § 19 entscheidet die Konstellation nicht (etwa zwei Einsatzfahrzeuge, oder zwei entgegenkommende
      Fahrzeuge ohne Linksabbieger). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Dasselbe Ergebnis aus Sicht des anderen Fahrzeugs. -/
def Ergebnis.tausch : Ergebnis → Ergebnis
  | .erstes => .zweites
  | .zweites => .erstes
  | .nichtGeregelt => .nichtGeregelt

/-- Abs 2: Einsatzfahrzeuge haben immer den Vorrang.
    * @key 10011336/p19/abs2 -/
def regelAbs2 (a b : Fahrzeug) : Option Ergebnis :=
  match a.einsatzfahrzeug, b.einsatzfahrzeug with
  | true, false => some .erstes
  | false, true => some .zweites
  | true, true => some .nichtGeregelt
  | false, false => none

/-- Abs 6: fließender Verkehr vor Fahrzeugen aus Ausfahrten und dergleichen.
    * @key 10011336/p19/abs6 -/
def regelAbs6 (a b : Fahrzeug) : Option Ergebnis :=
  match a.herkunft, b.herkunft with
  | .fliessenderVerkehr, .ausfahrtOderDergleichen => some .erstes
  | .ausfahrtOderDergleichen, .fliessenderVerkehr => some .zweites
  | _, _ => none

/-- Abs 3 und 4: Wer durch Vorrangstraße oder Zeichen wartepflichtig ist, wartet.
    * @key 10011336/p19/abs3
    * @key 10011336/p19/abs4/satz1 -/
def regelAbs3und4 (a b : Fahrzeug) : Option Ergebnis :=
  match a.wartepflichtDurchZeichen, b.wartepflichtDurchZeichen with
  | false, true => some .erstes
  | true, false => some .zweites
  | _, _ => none

/-- Abs 5: Beim Entgegenkommen wartet der Linksabbieger.
    * @key 10011336/p19/abs5 -/
def regelAbs5 (a b : Fahrzeug) (l : Lage) : Option Ergebnis :=
  match l with
  | .entgegen =>
    match a.absicht == .linksEinbiegen, b.absicht == .linksEinbiegen with
    | false, true => some .erstes
    | true, false => some .zweites
    | _, _ => none
  | _ => none

/-- Abs 1: Rechtsregel; Schienenfahrzeuge haben den Vorrang auch von links.
    * @key 10011336/p19/abs1 -/
def regelAbs1 (a b : Fahrzeug) (l : Lage) : Ergebnis :=
  match l with
  | .entgegen => .nichtGeregelt
  | .vonRechts =>
    if a.schienenfahrzeug && !b.schienenfahrzeug then .erstes else .zweites
  | .vonLinks =>
    if b.schienenfahrzeug && !a.schienenfahrzeug then .zweites else .erstes

/-- Wer hat Vorrang, das erste Fahrzeug `a` oder das zweite `b`, das aus Sicht von `a` aus der
    Lage `l` kommt? Reihenfolge der Absätze: siehe Annahmen im Dateikopf. -/
def vorrang (a b : Fahrzeug) (l : Lage) : Ergebnis :=
  ((regelAbs2 a b <|> regelAbs6 a b) <|> (regelAbs3und4 a b <|> regelAbs5 a b l)).getD
    (regelAbs1 a b l)

private theorem orElse_map (f : Ergebnis → Ergebnis) (x y : Option Ergebnis) :
    (x <|> y).map f = (x.map f <|> y.map f) := by
  cases x <;> rfl

private theorem getD_map (f : Ergebnis → Ergebnis) (x : Option Ergebnis) (d : Ergebnis) :
    (x.map f).getD (f d) = f (x.getD d) := by
  cases x <;> rfl

private theorem regelAbs2_tausch (a b : Fahrzeug) :
    regelAbs2 b a = (regelAbs2 a b).map Ergebnis.tausch := by
  unfold regelAbs2
  cases a.einsatzfahrzeug <;> cases b.einsatzfahrzeug <;> rfl

private theorem regelAbs6_tausch (a b : Fahrzeug) :
    regelAbs6 b a = (regelAbs6 a b).map Ergebnis.tausch := by
  unfold regelAbs6
  cases a.herkunft <;> cases b.herkunft <;> rfl

private theorem regelAbs3und4_tausch (a b : Fahrzeug) :
    regelAbs3und4 b a = (regelAbs3und4 a b).map Ergebnis.tausch := by
  unfold regelAbs3und4
  cases a.wartepflichtDurchZeichen <;> cases b.wartepflichtDurchZeichen <;> rfl

private theorem regelAbs5_tausch (a b : Fahrzeug) (l : Lage) :
    regelAbs5 b a l.umgekehrt = (regelAbs5 a b l).map Ergebnis.tausch := by
  cases l <;> simp only [regelAbs5, Lage.umgekehrt, Option.map_none] <;>
  cases a.absicht == .linksEinbiegen <;> cases b.absicht == .linksEinbiegen <;> rfl

private theorem regelAbs1_tausch (a b : Fahrzeug) (l : Lage) :
    regelAbs1 b a l.umgekehrt = (regelAbs1 a b l).tausch := by
  cases l <;> simp only [regelAbs1, Lage.umgekehrt] <;>
  cases a.schienenfahrzeug <;> cases b.schienenfahrzeug <;> rfl

/-- Befund (Widerspruchsfreiheit): Aus Sicht des anderen Fahrzeugs ergibt sich genau das vertauschte
    Ergebnis. Es haben also nie beide Fahrzeuge gegeneinander den Vorrang. -/
theorem vorrang_vertauscht (a b : Fahrzeug) (l : Lage) :
    vorrang b a l.umgekehrt = (vorrang a b l).tausch := by
  unfold vorrang
  rw [regelAbs2_tausch, regelAbs6_tausch, regelAbs3und4_tausch, regelAbs5_tausch,
    regelAbs1_tausch, ← orElse_map, ← orElse_map, ← orElse_map, getD_map]

/-- Folgerung: Hat das erste Fahrzeug Vorrang, so hat das zweite aus seiner Sicht keinen. -/
theorem nie_beide (a b : Fahrzeug) (l : Lage) (h : vorrang a b l = .erstes) :
    vorrang b a l.umgekehrt = .zweites := by
  rw [vorrang_vertauscht, h]
  rfl

/-- Befund (Abs 2): Ein Einsatzfahrzeug hat gegenüber jedem anderen Fahrzeug Vorrang, das nicht
    selbst ein Einsatzfahrzeug ist (zwei Einsatzfahrzeuge: `nichtGeregelt`). -/
theorem einsatzfahrzeug_immer_vorrang (a b : Fahrzeug) (l : Lage) (ha : a.einsatzfahrzeug = true)
    (hb : b.einsatzfahrzeug = false) : vorrang a b l = .erstes := by
  simp [vorrang, regelAbs2, ha, hb]

/-- Ein gewöhnliches Auto im fließenden Verkehr ohne Zeichen. -/
def auto : Fahrzeug := {}

/-- Befund (Zirkel der Rechtsregel): Vier gewöhnliche Autos aus allen vier Richtungen an einer
    Kreuzung ohne Zeichen, alle geradeaus. Jedes hat ein Auto von rechts und muss ihm den Vorrang
    lassen; keines hat Vorrang vor allen anderen. Gegenüber dem Auto von links und dem
    entgegenkommenden ergibt sich keine Wartepflicht, aber das hilft nicht. -/
theorem rechtsregel_zirkel :
    vorrang auto auto .vonRechts = .zweites ∧
    vorrang auto auto .vonLinks = .erstes ∧
    vorrang auto auto .entgegen = .nichtGeregelt := by
  decide

/-- Befund: „Vorrang geben“ schlägt die Rechtsregel (Abs 4): Das Fahrzeug mit Zeichen wartet auch
    auf das Fahrzeug von links. Wer aus einer Ausfahrt kommt, wartet auch auf den Linksabbieger im
    fließenden Verkehr (Abs 6). Der Linksabbieger wartet auf den Gegenverkehr (Abs 5), die
    Straßenbahn hat auch von links Vorrang (Abs 1). -/
theorem zeichen_schlaegt_rechtsregel :
    vorrang { wartepflichtDurchZeichen := true } auto .vonLinks = .zweites ∧
    vorrang { herkunft := .ausfahrtOderDergleichen } { absicht := .linksEinbiegen } .vonLinks
      = .zweites ∧
    vorrang { absicht := .linksEinbiegen } auto .entgegen = .zweites ∧
    vorrang auto { schienenfahrzeug := true } .vonLinks = .zweites := by
  decide

end AustrianLawLean.StVO.Vorrang

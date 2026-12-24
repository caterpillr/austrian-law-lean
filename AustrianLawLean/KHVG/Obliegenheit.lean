import AustrianLawLean.KHVG.Versicherungssumme
import AustrianLawLean.VersVG.Obliegenheit
import AustrianLawLean.StVO.Alkohol

/-!
# Obliegenheiten, Leistungsfreiheit und Regress (§§ 5, 6, 7, 11 KHVG 1994)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. KHVG 1994, Gesetzesnummer 10012323:
§ 5 (`NOR12154630`), § 6 (`NOR12154631`), § 7 (`NOR40030063`), § 11 (`NOR12154636`).

Zitate:
* **§ 5 Abs 1 KHVG:** „Als Obliegenheit vor Eintritt des Versicherungsfalls darf nur vorgesehen werden,
  1. mit dem Fahrzeug nicht eine größere Anzahl als die vereinbarte Höchstanzahl von Personen zu
  befördern, 2. Vereinbarungen über die Verwendung des Fahrzeuges einzuhalten, 3. im Fall der
  Zuweisung eines Wechselkennzeichens nur das Fahrzeug zu verwenden, an dem die Kennzeichentafeln
  angebracht sind, 4. daß der Lenker zum Lenken des Fahrzeugs kraftfahrrechtlich berechtigt ist, 5.
  daß der Lenker sich nicht in einem durch Alkohol oder Suchtgift beeinträchtigten Zustand im Sinn der
  Straßenverkehrsvorschriften befindet, 6. mit dem Kraftfahrzeug nicht eine größere Anzahl von
  Personen zu befördern, als nach den kraftfahrrechtlichen Vorschriften zulässig ist.“
* **§ 5 Abs 2 KHVG:** „Bei Verletzung der Obliegenheit gemäß Abs. 1 Z 1 oder 6 umfaßt die
  Leistungsfreiheit höchstens den Teil der Entschädigung, der dem Verhältnis der Anzahl der zu Unrecht
  beförderten Personen zur Anzahl der insgesamt beförderten Personen entspricht.“
* **§ 5 Abs 3 KHVG:** „Die Leistungspflicht bleibt jedenfalls in den Fällen des Abs. 1 Z 4 und 5
  gegenüber anderen versicherten haftpflichtigen Personen als dem Lenker bestehen, sofern für diese
  die Obliegenheitsverletzung ohne Verschulden nicht erkennbar war.“
* **§ 5 Abs 4 KHVG:** „Eine Verletzung der Obliegenheit gemäß Abs. 1 Z 5 liegt nur vor, wenn im Spruch
  oder in der Begründung einer rechtskräftigen verwaltungsbehördlichen oder gerichtlichen
  Entscheidung festgestellt wird, daß das Fahrzeug in einem durch Alkohol oder Suchtgift
  beeinträchtigten Zustand gelenkt wurde.“
* **§ 5 Abs 5 KHVG:** „Auf nicht in Abs. 1 angeführte Obliegenheiten vor Eintritt des
  Versicherungsfalls kann sich der Versicherer nicht berufen. § 2 Abs. 3 ist jedoch anzuwenden.“
* **§ 6 Abs 1 KHVG:** „Nach Eintritt eines Versicherungsfalls besteht für den Versicherungsnehmer die
  Obliegenheit, dem Versicherer längstens innerhalb einer Woche ab Kenntnis anzuzeigen 1. den
  Versicherungsfall unter möglichst genauer Angabe des Sachverhalts, 2. die Anspruchserhebung durch
  den geschädigten Dritten, 3. die Einleitung eines gerichtlichen oder behördlichen Verfahrens.“
* **§ 7 Abs 1 KHVG:** „Die Leistungsfreiheit wegen Verletzung einer Obliegenheit oder einer Erhöhung
  der Gefahr beträgt höchstens je 11 000 Euro, für jeden Versicherungsfall insgesamt höchstens 22 000
  Euro.“
* **§ 7 Abs 2 KHVG:** „Die Beschränkung der Leistungsfreiheit gemäß Abs. 1 kann, wenn die Obliegenheit
  in der Absicht verletzt wurde, sich oder einem Dritten rechtswidrig einen Vermögensvorteil zu
  verschaffen, im Umfang dieses Vermögensvorteils entfallen. Wenn der Versicherungsnehmer einen
  Entschädigungsanspruch ganz oder teilweise anerkannt oder die Führung eines Rechtsstreits nicht dem
  Versicherer überlassen hat, kann die Leistungsfreiheit jedenfalls bis zur Höhe des dem Versicherer
  dadurch entstandenen Vermögensnachteils ausgedehnt werden.“
* **§ 11 Abs 3 KHVG:** „Der Versicherer kann eine gemäß § 24 Abs. 4 auf ihn übergegangene Forderung des
  geschädigten Dritten nur gegen einen Versicherten geltend machen, der durch sein Verhalten die
  Freiheit des Versicherers von der Verpflichtung zur Leistung herbeigeführt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KHVG §7" --gericht Justiz` (OGH, 5 Treffer).
* **OGH RS0119238:** »Ein Versicherungsnehmer kann gemäß § 11 Abs 3 KHVG nur dann im Rahmen des § 7 KHVG
  regresspflichtig werden, wenn er durch Verletzung einer der in § 5 Abs1 KHVG erschöpfend
  aufgezählten Obliegenheiten die Leistungsfreiheit des Versicherers herbeigeführt hat.«
* **OGH RS0121823** (Auszug): »Ein Haftpflichtversicherer, der sich lediglich auf eine Bestrafung nach
  § 37a FSG beruft, kann schon deshalb keinen Regress nehmen, weil er die zwingenden Vorgaben nach § 5
  Abs 1 Z 5 KHVG [...] nämlich durch Alkohol beeinträchtigter Zustand im Sinn der
  Straßenverkehrsvorschriften, nicht erfüllt.« Der Rechtssatz knüpft am 0,8-‰-Maßstab des § 5 Abs 1
  StVO an: ab 0,8 ‰ „jedenfalls“ beeinträchtigt, darunter nur mit besonderen Umständen.
* **OGH RS0114799** (Auszug): »Die Betragsgrenzen [...] (§7 Abs 1 KHVG 1994) sind absolute Obergrenzen
  der Leistungsfreiheit. Eine Reduktion der vereinbarten Höchstversicherungssumme bzw der
  Mindestversicherungssumme ist nicht möglich.« Dazu **RS0114800** (Auszug): »Für die Relevanz einer
  Obliegenheitsverletzung ist die Leistungsfreiheit nach der Aliquotierungsregel des § 5 Abs 2 KHVG
  bezogen auf die konkrete Entschädigung zu berechnen, sodass diese Leistungsfreiheit entsprechend § 7
  Abs 1 KHVG keinesfalls die S 150.000« (im Original `150.000,--`) »bzw bei mehreren Obliegenheitsverletzungen die S 300.000« (im Original `300.000,--`)
  »übersteigen kann.« (Die Schillingbeträge sind die Vorgänger der Eurobeträge im Gesetz.)

## Befunde

* **Erschöpfender Katalog (`sonstige_obliegenheit_nie_leistungsfrei`):** Eine Obliegenheit außerhalb des
  § 5 Abs 1 führt nie zur Leistungsfreiheit (§ 5 Abs 5), auch nicht bei Vorsatz.
* **Alkohol nur bei Feststellung und mindestens § 99 StVO (`alkohol_braucht_feststellung`,
  `fsg14_abs8_genuegt_nicht`):** Ohne rechtskräftige Feststellung (Abs 4) liegt keine
  Alkohol-Obliegenheitsverletzung vor. Und eine Übertretung nur nach § 14 Abs 8 FSG (0,5 bis unter
  0,8 ‰, § 37a FSG) ist im Modell keine Beeinträchtigung im Sinn der Straßenverkehrsvorschriften
  (RS0121823); erst `Alkohol.Stufe.stvo99Abs1b` und höher (ab 0,8 ‰ oder sonst beeinträchtigt) genügt.
* **Der Regress ist gedeckelt (`regress_hoechstens_22000`, `ein_verstoss_hoechstens_11000`):** Die
  Leistungsfreiheit wegen Obliegenheitsverletzung beträgt je Verletzung höchstens 11 000 Euro und je
  Versicherungsfall höchstens 22 000 Euro; bei einer Entschädigung von einer Million Euro bleibt der
  Regress gegen den Verursacher dabei (ohne § 7 Abs 2, siehe Annahmen).
* **Nach § 6 VersVG, dann gedeckelt (`unverschuldet_kein_regress`, `kein_regress_ohne_kuendigung`):** Das
  Modell prüft die Verletzung zuerst nach `VersVG.Obliegenheit.folge` (§ 6 VersVG) und wendet dann den
  Deckel des § 7 KHVG an. Eine unverschuldete Verletzung hat nie Leistungsfreiheit zur Folge.
* **Aliquotierung (`aliquot_nie_mehr_als_entschaedigung`, `ueberladung_aliquot`):** Bei Überladung des
  Fahrzeugs (§ 5 Abs 1 Z 1 oder 6) ist die Leistungsfreiheit höchstens der Teil der Entschädigung, der
  dem Anteil der zu Unrecht beförderten Personen entspricht, und danach wie jede Leistungsfreiheit nach
  § 7 gedeckelt (OGH RS0114800: zuerst aliquotieren, dann deckeln). `pruefe` wendet das an, wenn der
  Aufrufer die Zahlen zur Überladung angibt; das Ergebnis ist bei Z 1 und 6 stets `teilweiseBis`.
* **Mitversicherte (`beifahrer_alkohol_bleibt_gedeckt`):** Gegenüber anderen Versicherten als dem Lenker
  bleibt die Leistungspflicht bei Alkohol und fehlender Berechtigung bestehen, wenn die Verletzung für
  sie ohne Verschulden nicht erkennbar war.

**Annahmen:** (1) Beträge in ganzen Cent. (2) Ob Leistungsfreiheit nach § 6 VersVG eintritt, ob
Fahrlässigkeit grob war, ob die Verletzung Einfluss hatte, ist Parameter des Aufrufers
(`VersVG.Obliegenheit.Verletzung`); der Alkoholzustand wird aus `StVO.Alkohol.stufe` abgeleitet.
(3) **Lesart zu § 7 Abs 2:** Die Beschränkung kann im Umfang des Vermögensvorteils entfallen; das wird als
Erhöhung des Rahmens um den Vermögensvorteil gelesen, die Ausdehnung bis zur Höhe des Vermögensnachteils
als Rahmen mindestens in dieser Höhe (`rahmen`); in den abgefragten Rechtssätzen zu § 7
nicht behandelt, daher offen. (4) Bei mehreren Verletzungen wird jede auf 11 000 Euro begrenzt und die
Summe auf 22 000 Euro (§ 7 Abs 1: „je“ und „insgesamt“). (5) Die Aliquotierung rundet nach unten.
(6) Die Wochenfrist der Anzeige (§ 6 Abs 1) rückt von einem Samstag, Sonntag oder Feiertag auf den nächsten
Werktag (Anwendung der allgemeinen Regel, keine Entscheidung zum KHVG; keine abweichende Vereinbarung).

## Nicht modelliert

* Suchtgift (§ 5 Abs 1 Z 5 zweiter Teil): `alkoholVerletzt` prüft nur Alkohol nach der StVO; ein
  Suchtgiftzustand ist hier nicht abgebildet (bei `Art.alkoholSuchtgift` entscheidet nur
  `alkoholFestgestellt`, das der Aufrufer für Alkohol oder Suchtgift setzt).
* Der Alkoholregress nach einem Verkehrsunfall mit Todesfolge und die Verbindung zu den §§ 80, 81 StGB stehen
  in `StGB/Verkehrsunfall.lean` (`regress_hoechstens_11000`).
* Die Gefahrerhöhung (§ 7 Abs 1 nennt sie neben den Obliegenheiten; ihre Voraussetzungen stehen im
  VersVG, nicht modelliert), vertragliche Obliegenheiten nach § 2 Abs 3 und Abs 5 Satz 2 (Hinweis
  vor Vertragsabschluss).
* Wann „ohne Verschulden nicht erkennbar“ ist (§ 5 Abs 3, Wertung, Parameter); Wer Lenker ist; die
  Wirkung der Leistungsfreiheit gegenüber dem Geschädigten (siehe `KHVG/Direktanspruch.lean`).
* Die Frage nach Obliegenheitsverletzungen nach Eintritt des Versicherungsfalls außer der Frist des
  § 6 Abs 1 KHVG (Folgen: § 6 Abs 3 VersVG, aber § 5 Abs 5 gilt nur für Obliegenheiten vor dem
  Versicherungsfall), die Zuordnung des Betrags auf mehrere Mitversicherte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 7, 11 KHVG, VersVG § 6, OGH RS0119238, RS0121823, RS0114799, RS0114800 | `regress_hoechstens_22000`, `ein_verstoss_hoechstens_11000`, `sonstige_obliegenheit_nie_leistungsfrei`, `fsg14_abs8_genuegt_nicht`, `unverschuldet_kein_regress`, `pruefe_gedeckelt`

namespace AustrianLawLean.KHVG.Obliegenheit

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (Fristkalender Regel argKalender)

/-! ## Katalog der zulässigen Obliegenheiten (§ 5 Abs 1 und 5) -/

/-- Die Obliegenheiten vor dem Versicherungsfall, auf die sich der Versicherer berufen darf
    (§ 5 Abs 1 Z 1 bis 6), und `sonstige` für alles andere. -/
inductive Art where
  /-- Z 1: nicht mehr als die vereinbarte Höchstanzahl von Personen befördern. -/
  | hoechstanzahl
  /-- Z 2: Vereinbarungen über die Verwendung des Fahrzeuges einhalten. -/
  | verwendung
  /-- Z 3: bei Wechselkennzeichen nur das Fahrzeug mit den angebrachten Kennzeichentafeln verwenden. -/
  | wechselkennzeichen
  /-- Z 4: Der Lenker ist zum Lenken kraftfahrrechtlich berechtigt (etwa: hat die Lenkberechtigung). -/
  | lenkerBerechtigt
  /-- Z 5: Der Lenker ist nicht durch Alkohol oder Suchtgift beeinträchtigt. -/
  | alkoholSuchtgift
  /-- Z 6: nicht mehr Personen befördern, als kraftfahrrechtlich zulässig. -/
  | zulaessigePersonenzahl
  /-- Jede andere vereinbarte Obliegenheit vor dem Versicherungsfall (§ 5 Abs 5). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 5 Abs 5: Auf Obliegenheiten außerhalb des Abs 1 kann sich der Versicherer nicht berufen. -/
def beruftSich : Art → Bool
  | .sonstige => false
  | _ => true

/-! ## Alkohol (§ 5 Abs 1 Z 5, Abs 4) -/

/-- § 5 Abs 1 Z 5 und Abs 4: Der Lenker war im Sinn der Straßenverkehrsvorschriften durch Alkohol
    beeinträchtigt, wenn die Prüfung nach `StVO.Alkohol.stufe` mindestens § 99 Abs 1b StVO ergibt
    (ab 0,8 ‰ oder sonst beeinträchtigt; § 14 Abs 8 FSG allein genügt nicht, RS0121823), und dies in
    einer rechtskräftigen Entscheidung festgestellt wurde (`festgestellt`). -/
def alkoholVerletzt (l : StVO.Alkohol.Lenker) (m : StVO.Alkohol.Messung) (festgestellt : Bool) : Bool :=
  festgestellt && decide (3 ≤ (StVO.Alkohol.stufe l m).rang)

/-- Befund (§ 5 Abs 4): Ohne rechtskräftige Feststellung liegt keine Verletzung vor, wie hoch der
    Wert auch war. -/
theorem alkohol_braucht_feststellung (l : StVO.Alkohol.Lenker) (m : StVO.Alkohol.Messung) :
    alkoholVerletzt l m false = false := by
  simp [alkoholVerletzt]

/-- Befund (RS0121823): Eine Übertretung nur nach § 14 Abs 8 FSG oder bloß über der 0,1-‰-Grenze ist
    keine Verletzung der Obliegenheit der Z 5. -/
theorem fsg14_abs8_genuegt_nicht (l : StVO.Alkohol.Lenker) (m : StVO.Alkohol.Messung) (b : Bool)
    (h : StVO.Alkohol.stufe l m = .fsg14Abs8 ∨ StVO.Alkohol.stufe l m = .nullKommaEinsUeberschritten
      ∨ StVO.Alkohol.stufe l m = .keinVerstoss) :
    alkoholVerletzt l m b = false := by
  rcases h with h | h | h <;> simp [alkoholVerletzt, h, StVO.Alkohol.Stufe.rang]

/-! ## Höchstgrenzen der Leistungsfreiheit (§ 7) -/

/-- § 7 Abs 1: höchstens 11 000 Euro je Verletzung, in Cent. -/
def hoechstJeVerletzung : Nat := 1100000

/-- § 7 Abs 1: höchstens 22 000 Euro je Versicherungsfall insgesamt, in Cent. -/
def hoechstJeVersicherungsfall : Nat := 2200000

/-- § 7 Abs 1: Die Leistungsfreiheit aus den Verletzungen eines Versicherungsfalls; jeder Eintrag ist
    die Leistungsfreiheit (in Cent), die sich ohne Deckel für eine Verletzung ergäbe. Jede wird auf
    11 000 Euro begrenzt, die Summe auf 22 000 Euro. -/
def gedeckelt (einzeln : List Nat) : Nat :=
  min hoechstJeVersicherungsfall ((einzeln.map (min hoechstJeVerletzung)).foldl (· + ·) 0)

/-- § 7 Abs 2 (Lesart): Der Rahmen der Leistungsfreiheit, wenn der Versicherungsnehmer in der Absicht
    handelte, sich oder einem Dritten einen Vermögensvorteil zu verschaffen (`vorteil`), und wenn er
    anerkannt oder den Rechtsstreit nicht dem Versicherer überlassen hat (`nachteil`). -/
def rahmen (grundrahmen : Nat) (vorteil nachteil : Option Nat) : Nat :=
  max (grundrahmen + vorteil.getD 0) (nachteil.getD 0)

/-- Befund (§ 7 Abs 1): Die Leistungsfreiheit je Versicherungsfall beträgt nie mehr als 22 000 Euro. -/
theorem regress_hoechstens_22000 (einzeln : List Nat) : gedeckelt einzeln ≤ 2200000 := by
  unfold gedeckelt hoechstJeVersicherungsfall
  exact Nat.min_le_left _ _

/-- Befund (§ 7 Abs 1): Eine einzige Verletzung führt zu höchstens 11 000 Euro Leistungsfreiheit,
    wie hoch der Betrag ohne Deckel wäre. -/
theorem ein_verstoss_hoechstens_11000 (n : Nat) : gedeckelt [n] ≤ 1100000 := by
  unfold gedeckelt hoechstJeVersicherungsfall hoechstJeVerletzung
  simp only [List.map, List.foldl]
  omega

/-- Der Deckel ist monoton: Ein weiterer Verstoß macht die Leistungsfreiheit nie kleiner. -/
theorem gedeckelt_monoton (n : Nat) (einzeln : List Nat) :
    gedeckelt einzeln ≤ gedeckelt (n :: einzeln) := by
  unfold gedeckelt
  simp only [List.map, List.foldl_cons, Nat.zero_add]
  have key : ∀ (l : List Nat) (a : Nat), a ≤ List.foldl (· + ·) a l := by
    intro l; induction l with
    | nil => intro a; exact Nat.le_refl _
    | cons x xs ih => intro a; exact Nat.le_trans (Nat.le_add_right a x) (ih (a + x))
  have fold : ∀ (l : List Nat) (a : Nat), List.foldl (· + ·) a l = a + List.foldl (· + ·) 0 l := by
    intro l; induction l with
    | nil => intro a; simp
    | cons x xs ih => intro a; simp only [List.foldl_cons, Nat.zero_add]; rw [ih (a + x), ih x]; omega
  rw [fold _ (min hoechstJeVerletzung n)]
  omega

/-! ## Aliquotierung bei Überladung (§ 5 Abs 2) -/

/-- § 5 Abs 2: Bei Überladung ist die Leistungsfreiheit höchstens der Teil der Entschädigung, der dem
    Verhältnis der zu Unrecht beförderten zu den insgesamt beförderten Personen entspricht (Rundung
    nach unten; bei null beförderten Personen null). -/
def aliquot (entschaedigung zuUnrecht gesamt : Nat) : Nat :=
  if gesamt = 0 then 0 else min entschaedigung (entschaedigung * zuUnrecht / gesamt)

/-- Befund (§ 5 Abs 2): Die aliquote Leistungsfreiheit übersteigt die Entschädigung nie. -/
theorem aliquot_nie_mehr_als_entschaedigung (e z g : Nat) : aliquot e z g ≤ e := by
  unfold aliquot
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-! ## Prüfung einer Verletzung -/

/-- Ergebnis der Prüfung für das Verhältnis zwischen Versicherer und Verursacher. „Keine Leistungsfreiheit“ heißt: der Versicherer trägt den Schaden, kein Regress. -/
inductive Ergebnis where
  /-- Keine Leistungsfreiheit (und damit kein Regress). -/
  | keineLeistungsfreiheit
  /-- Leistungsfreiheit bis zu dem Betrag (Cent). -/
  | leistungsfreiBis (betrag : Nat)
  /-- Leistungsfreiheit nur teilweise (anteilig, soweit ursächlich nach § 6 VersVG oder aliquot nach
      § 5 Abs 2), höchstens bis zu dem Betrag (Cent); den Umfang bestimmt der Aufrufer. -/
  | teilweiseBis (hoechstens : Nat)
  /-- Ob der Versicherer rechtzeitig gekündigt hat, ist offen (`VersVG.Obliegenheit.Folge.offen`). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Überladungs-Obliegenheiten, bei denen die Leistungsfreiheit nach § 5 Abs 2 aliquot begrenzt ist
    (Z 1 und Z 6). -/
def istUeberladung : Art → Bool
  | .hoechstanzahl => true
  | .zulaessigePersonenzahl => true
  | _ => false

/-- Die Obergrenze der Leistungsfreiheit für eine Verletzung in Cent: höchstens die Entschädigung und
    11 000 Euro (§ 7 Abs 1); bei Überladung (Z 1 und 6) zuerst die Aliquotierung nach § 5 Abs 2 auf die
    konkrete Entschädigung (`ueberladung = some (zuUnrecht, gesamt)`) und dann der Deckel
    (OGH RS0114800). Ohne Zahlen zur Überladung bleibt es bei der Obergrenze. -/
def grenzeJeVerletzung (art : Art) (entschaedigung : Nat) (ueberladung : Option (Nat × Nat)) : Nat :=
  let deckel := min entschaedigung hoechstJeVerletzung
  if istUeberladung art then
    match ueberladung with
    | some (z, g) => min deckel (aliquot entschaedigung z g)
    | none => deckel
  else deckel

/-- Die Grenze liegt nie über 11 000 Euro und nie über der Entschädigung. -/
theorem grenze_gedeckelt (art : Art) (e : Nat) (u : Option (Nat × Nat)) :
    grenzeJeVerletzung art e u ≤ 1100000 ∧ grenzeJeVerletzung art e u ≤ e := by
  unfold grenzeJeVerletzung hoechstJeVerletzung
  cases hu : istUeberladung art <;> simp <;> try (cases u <;> simp)
  all_goals omega

/-- § 5 Abs 1 und 5 mit § 6 VersVG, § 5 Abs 2 und § 7 Abs 1 KHVG, für eine einzige Verletzung: Steht die
    Art nicht im Katalog oder liegt bei Alkohol keine Verletzung vor, keine Leistungsfreiheit. Sonst gilt
    die Folge nach `VersVG.Obliegenheit.folge`, begrenzt durch `grenzeJeVerletzung` (11 000 Euro, die
    Entschädigung und bei Überladung die Aliquotierung). Bei Überladung (Z 1 und 6) umfasst die
    Leistungsfreiheit „höchstens“ den aliquoten Teil (§ 5 Abs 2); das Ergebnis ist dort stets
    `teilweiseBis`. -/
def pruefe (art : Art) (alkoholFestgestellt : Bool) (v : VersVG.Obliegenheit.Verletzung)
    (entschaedigung : Nat) (ueberladung : Option (Nat × Nat) := none) (k : Fristkalender := argKalender) : Ergebnis :=
  if !beruftSich art || (decide (art = .alkoholSuchtgift) && !alkoholFestgestellt) then
    .keineLeistungsfreiheit
  else
    match VersVG.Obliegenheit.folge v k with
    | .keineLeistungsfreiheit => .keineLeistungsfreiheit
    | .leistungsfrei =>
      if istUeberladung art then .teilweiseBis (grenzeJeVerletzung art entschaedigung ueberladung)
      else .leistungsfreiBis (grenzeJeVerletzung art entschaedigung ueberladung)
    | .anteilig => .teilweiseBis (grenzeJeVerletzung art entschaedigung ueberladung)
    | .soweitKausal => .teilweiseBis (grenzeJeVerletzung art entschaedigung ueberladung)
    | .offen => .offen

/-- Befund (§ 5 Abs 5): Eine Obliegenheit außerhalb des Katalogs führt nie zur Leistungsfreiheit. -/
theorem sonstige_obliegenheit_nie_leistungsfrei (b : Bool) (v : VersVG.Obliegenheit.Verletzung)
    (e : Nat) : pruefe .sonstige b v e = .keineLeistungsfreiheit := by
  simp [pruefe, beruftSich]

/-- Befund (§ 5 Abs 4): Ohne rechtskräftige Feststellung führt die Alkoholfahrt nie zur
    Leistungsfreiheit. -/
theorem alkohol_ohne_feststellung_nie_leistungsfrei (v : VersVG.Obliegenheit.Verletzung) (e : Nat) :
    pruefe .alkoholSuchtgift false v e = .keineLeistungsfreiheit := by
  simp [pruefe, beruftSich]

/-- Befund (§ 6 Abs 1 VersVG, § 7 KHVG): Eine unverschuldete Verletzung vor dem Versicherungsfall hat nie
    Leistungsfreiheit zur Folge. -/
theorem unverschuldet_kein_regress (a : Art) (b : Bool) (v : VersVG.Obliegenheit.Verletzung)
    (hz : v.zeitpunkt = .vorVersicherungsfall) (hv : v.verschulden = .unverschuldet) (e : Nat) :
    pruefe a b v e = .keineLeistungsfreiheit := by
  have h : VersVG.Obliegenheit.folge v = .keineLeistungsfreiheit :=
    VersVG.Obliegenheit.unverschuldet_nie_leistungsfrei v hz hv
  unfold pruefe
  split
  · rfl
  · rw [h]

/-- Befund (§ 6 Abs 1 Satz 3 VersVG): Hat der Versicherer überhaupt nicht gekündigt, gibt es vor dem
    Versicherungsfall keine Leistungsfreiheit, es sei denn, der Versicherer erfuhr erst nach dem
    Versicherungsfall davon (RS0080523, `kenntnisErstNachFall`, siehe `VersVG/Obliegenheit`). -/
theorem kein_regress_ohne_kuendigung (a : Art) (b : Bool) (v : VersVG.Obliegenheit.Verletzung)
    (hz : v.zeitpunkt = .vorVersicherungsfall) (hk : v.kuendigung = none)
    (hn : v.kenntnisErstNachFall = false) (e : Nat) :
    pruefe a b v e = .keineLeistungsfreiheit := by
  have h : VersVG.Obliegenheit.folge v = .keineLeistungsfreiheit :=
    VersVG.Obliegenheit.ohne_kuendigung_keine_leistungsfreiheit v hz hk hn
  unfold pruefe
  split
  · rfl
  · rw [h]

/-- Befund (§ 7 Abs 1): Die Leistungsfreiheit nach `pruefe` übersteigt nie 11 000 Euro und nie die
    Entschädigung. -/
theorem pruefe_gedeckelt (a : Art) (b : Bool) (v : VersVG.Obliegenheit.Verletzung) (e : Nat)
    (u : Option (Nat × Nat)) (n : Nat)
    (h : pruefe a b v e u = .leistungsfreiBis n ∨ pruefe a b v e u = .teilweiseBis n) :
    n ≤ 1100000 ∧ n ≤ e := by
  have hg := grenze_gedeckelt a e u
  unfold pruefe at h
  generalize grenzeJeVerletzung a e u = x at hg h
  split at h
  · rcases h with h | h <;> cases h
  · revert h
    cases VersVG.Obliegenheit.folge v <;> cases istUeberladung a <;> simp <;> omega

/-- Befund (§ 5 Abs 2, OGH RS0114800): Bei Überladung (Z 1 und 6) ist die Leistungsfreiheit nie höher
    als der aliquote Teil der Entschädigung und nie höher als 11 000 Euro. -/
theorem ueberladung_aliquot (a : Art) (ha : istUeberladung a = true) (b : Bool)
    (v : VersVG.Obliegenheit.Verletzung) (e z g n : Nat)
    (h : pruefe a b v e (some (z, g)) = .leistungsfreiBis n ∨ pruefe a b v e (some (z, g)) = .teilweiseBis n) :
    n ≤ aliquot e z g ∧ n ≤ 1100000 := by
  have hg : grenzeJeVerletzung a e (some (z, g)) ≤ aliquot e z g := by
    unfold grenzeJeVerletzung
    simp only [ha, ite_true]
    omega
  have hg2 := (grenze_gedeckelt a e (some (z, g))).1
  unfold pruefe at h
  generalize grenzeJeVerletzung a e (some (z, g)) = x at hg hg2 h
  split at h
  · rcases h with h | h <;> cases h
  · revert h
    cases VersVG.Obliegenheit.folge v <;> simp <;> omega

/-! ## Wer bleibt gedeckt (§ 5 Abs 3, § 11 Abs 3) -/

/-- § 5 Abs 3: Bei Z 4 und 5 bleibt die Leistungspflicht gegenüber anderen Versicherten als dem
    Lenker bestehen, wenn für diese die Verletzung ohne Verschulden nicht erkennbar war. -/
def bleibtGedeckt (art : Art) (istLenker erkennbar : Bool) : Bool :=
  (decide (art = .lenkerBerechtigt) || decide (art = .alkoholSuchtgift)) && !istLenker && !erkennbar

/-- § 11 Abs 3: Regress nur gegen einen Versicherten, der durch sein Verhalten die Leistungsfreiheit
    herbeigeführt hat. -/
def regressGegen (herbeigefuehrt : Bool) : Bool := herbeigefuehrt

/-- Befund (§ 5 Abs 3): Der Mitversicherte, der den Alkoholzustand des Lenkers nicht erkennen konnte,
    bleibt gedeckt, der Lenker nicht. -/
theorem beifahrer_alkohol_bleibt_gedeckt :
    bleibtGedeckt .alkoholSuchtgift false false = true ∧
    bleibtGedeckt .alkoholSuchtgift true false = false ∧
    bleibtGedeckt .alkoholSuchtgift false true = false ∧
    bleibtGedeckt .verwendung false false = false := by
  decide

/-! ## Anzeige nach dem Versicherungsfall (§ 6) -/

/-- § 6 Abs 1: Die Anzeige erfolgt „längstens innerhalb einer Woche ab Kenntnis“ (Tage, Tag der
    Kenntnis zählt nicht mit). `anzeige` ist der Tag, an dem die Anzeige dem Versicherer zugeht (Lesart nach RS0122645). Die Anzeige ist eine Handlung vor
    Ablauf der Frist: Endet die Woche an einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb,
    `Regel.zivilrecht`; Anwendung der allgemeinen Regel, keine Entscheidung zum KHVG; keine abweichende Vereinbarung angenommen); `offen` nur beim Karfreitag. -/
def anzeigeRechtzeitig (kenntnis anzeige : Tag) (k : Fristkalender := argKalender) : Wertung :=
  (Regel.zivilrecht.ende k (kenntnis + 7)).rechtzeitig anzeige

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang von `pruefe` und der Hilfsfunktionen kommt vor) -/

/-- Verletzung (grob fahrlässig, vor dem Versicherungsfall), Versicherer hat binnen eines Monats
    gekündigt: Leistungsfreiheit nach VersVG; Deckel 11 000 Euro bei Entschädigung 50 000 Euro. -/
def verletzungGekuendigt : VersVG.Obliegenheit.Verletzung :=
  { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
    kenntnis := ⟨2026, 12, 10⟩, kuendigung := some ⟨2026, 12, 20⟩ }

/-- Dieselbe Verletzung ohne Kündigung. -/
def verletzungOhneKuendigung : VersVG.Obliegenheit.Verletzung :=
  { verletzungGekuendigt with kuendigung := none }

/-- Dieselbe Verletzung mit Zweck Gefahrminderung und ohne Einfluss: kein Einfluss, keine
    Leistungsfreiheit; mit Äquivalenzzweck anteilig; mit Gefahrminderung und Einfluss soweit kausal. -/
example :
    pruefe .lenkerBerechtigt false verletzungGekuendigt 5000000 = .leistungsfreiBis 1100000 ∧
    pruefe .lenkerBerechtigt false verletzungOhneKuendigung 5000000 = .keineLeistungsfreiheit ∧
    pruefe .lenkerBerechtigt false verletzungGekuendigt 500000 = .leistungsfreiBis 500000 ∧
    pruefe .sonstige false verletzungGekuendigt 5000000 = .keineLeistungsfreiheit ∧
    pruefe .alkoholSuchtgift false verletzungGekuendigt 5000000 = .keineLeistungsfreiheit ∧
    pruefe .alkoholSuchtgift true verletzungGekuendigt 5000000 = .leistungsfreiBis 1100000 ∧
    pruefe .verwendung false { verletzungGekuendigt with zweck := { aequivalenz := true } } 5000000
      = .teilweiseBis 1100000 ∧
    pruefe .verwendung false { verletzungGekuendigt with zweck := { gefahrminderung := true } } 5000000
      = .teilweiseBis 1100000 ∧
    pruefe .verwendung false
      { verletzungGekuendigt with zweck := { gefahrminderung := true }, einfluss := false } 5000000
      = .keineLeistungsfreiheit := by
  decide

/-- Alkohol: Messung 1,1 ‰ ist § 99 Abs 1b StVO und genügt bei Feststellung; 0,6 ‰ ist nur
    § 14 Abs 8 FSG und genügt nie; 0,6 ‰ mit sonstiger Beeinträchtigung genügt. -/
example :
    alkoholVerletzt {} (.blut 110) true = true ∧
    alkoholVerletzt {} (.blut 110) false = false ∧
    alkoholVerletzt {} (.blut 60) true = false ∧
    alkoholVerletzt { sonstBeeintraechtigt := true } (.blut 60) true = true := by
  decide

/-- Deckel: zwei Verletzungen mit je 15 000 Euro ergeben 22 000 Euro; eine mit 5000 Euro nur 5000
    Euro; zwei mit 5000 und 4000 Euro 9000 Euro. -/
example : gedeckelt [1500000, 1500000] = 2200000 ∧ gedeckelt [500000] = 500000 ∧
    gedeckelt [500000, 400000] = 900000 := by decide

/-- § 7 Abs 2: Mit Vermögensvorteil von 3000 Euro steigt der Rahmen von 11 000 auf 14 000 Euro; ein
    Anerkenntnis mit 20 000 Euro Nachteil dehnt ihn auf 20 000 Euro aus. -/
example : rahmen 1100000 (some 300000) none = 1400000 ∧
    rahmen 1100000 none (some 2000000) = 2000000 ∧ rahmen 1100000 none none = 1100000 := by decide

/-- Überladung: fünf von sechs Insassen zu viel, Entschädigung 30 000 Euro: höchstens 25 000 Euro. -/
example : aliquot 3000000 5 6 = 2500000 ∧ aliquot 3000000 0 6 = 0 ∧ aliquot 3000000 1 0 = 0 := by
  decide

/-- Überladung in `pruefe`: Ein Fahrgast von sechs zu viel, Entschädigung 30 000 Euro: höchstens 5 000 Euro
    (aliquot, nicht 11 000); fünf von sechs zu viel: der Deckel von 11 000 Euro (aliquot wären 25 000);
    ohne Angaben zur Zahl der Personen: höchstens der Deckel; ohne Kündigung keine Leistungsfreiheit. -/
example :
    pruefe .hoechstanzahl false verletzungGekuendigt 3000000 (some (1, 6)) = .teilweiseBis 500000 ∧
    pruefe .hoechstanzahl false verletzungGekuendigt 3000000 (some (5, 6)) = .teilweiseBis 1100000 ∧
    pruefe .zulaessigePersonenzahl false verletzungGekuendigt 3000000 = .teilweiseBis 1100000 ∧
    pruefe .hoechstanzahl false verletzungOhneKuendigung 3000000 (some (1, 6)) = .keineLeistungsfreiheit := by
  decide

/-- Karfreitag 2027: Kenntnis am 26. Februar, der Monat der Kündigung endet am 26. März; geht die Kündigung am Ostermontag
    zu, ist auch der Regress offen (`VersVG.Obliegenheit.Folge.offen`). -/
example :
    pruefe .hoechstanzahl false
      { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz, kenntnis := ⟨2027, 2, 26⟩,
        kuendigung := some ⟨2027, 3, 29⟩ } 3000000 = .offen := by
  decide +kernel

/-- Anzeige: Kenntnis am Freitag, 4. Dezember 2026: am 11. Dezember (Freitag) rechtzeitig, am 14. nicht mehr. Kenntnis am Samstag, 5. Dezember: die Woche endet
    am Samstag, 12., darum genügt Montag, 14.; am 15. nicht. Kenntnis am Freitag, 19. März 2027: die Woche endet am Karfreitag, 26. März, der 29. ist offen. -/
theorem anzeige_wochenende :
    anzeigeRechtzeitig (tagNr 2026 12 4) (tagNr 2026 12 11) = .ja ∧ anzeigeRechtzeitig (tagNr 2026 12 4) (tagNr 2026 12 14) = .nein ∧
    anzeigeRechtzeitig (tagNr 2026 12 5) (tagNr 2026 12 14) = .ja ∧ anzeigeRechtzeitig (tagNr 2026 12 5) (tagNr 2026 12 15) = .nein ∧
    anzeigeRechtzeitig (tagNr 2027 3 19) (tagNr 2027 3 29) = .offen := by
  decide +kernel

/-! ## Schnittstelle für den offenen Ausgang (Notifikation des Karfreitags) -/

/-- Ein offenes Ergebnis wird durch jedes Ergebnis verfeinert. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- **Monotonie:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich das Ergebnis. -/
theorem pruefe_monoton (art : Art) (b : Bool) (v : VersVG.Obliegenheit.Verletzung) (e : Nat) (u : Option (Nat × Nat)) (k : Fristkalender) :
    Monoton (fun w : Wertung => pruefe art b v e u { k with karfreitagNotifiziert := w }) := by
  intro x y h
  have hf := VersVG.Obliegenheit.folge_monoton v k x y h
  dsimp only at hf ⊢
  unfold pruefe
  split
  · exact Or.inr rfl
  rcases hf with hf | hf
  · rw [hf]; exact Or.inl rfl
  · rw [hf]; exact Or.inr rfl

/-- **Exaktheit:** Ist das Ergebnis offen, ergeben zwei Entscheidungen der Notifikation verschiedene Ergebnisse. -/
theorem pruefe_exakt (art : Art) (b : Bool) (v : VersVG.Obliegenheit.Verletzung) (e : Nat) (u : Option (Nat × Nat)) (k : Fristkalender) :
    Exakt (fun w : Wertung => pruefe art b v e u { k with karfreitagNotifiziert := w }) := by
  intro w hnot
  have hoff : pruefe art b v e u { k with karfreitagNotifiziert := w } = .offen := Classical.byContradiction hnot
  have hg : ¬ (!beruftSich art || (decide (art = .alkoholSuchtgift) && !b)) = true := by
    intro h
    unfold pruefe at hoff
    rw [ite_eq_left h] at hoff
    cases hoff
  have hf : VersVG.Obliegenheit.folge v { k with karfreitagNotifiziert := w } = .offen := by
    unfold pruefe at hoff
    rw [ite_eq_right hg] at hoff
    revert hoff
    cases VersVG.Obliegenheit.folge v { k with karfreitagNotifiziert := w } <;> simp <;> split <;> simp
  obtain ⟨a1, a2, h1, h2, f1, f2, hn⟩ := VersVG.Obliegenheit.folge_offen_zwei v k w hf
  have hfo := VersVG.Obliegenheit.folgeNachKuendigung_ne_offen v
  have p2 : pruefe art b v e u { k with karfreitagNotifiziert := a2 } = .keineLeistungsfreiheit := by
    unfold pruefe
    rw [ite_eq_right hg, f2]
  have p1 : pruefe art b v e u { k with karfreitagNotifiziert := a1 } ≠ .offen ∧
      pruefe art b v e u { k with karfreitagNotifiziert := a1 } ≠ .keineLeistungsfreiheit := by
    unfold pruefe
    rw [ite_eq_right hg, f1]
    revert hn hfo
    cases VersVG.Obliegenheit.folgeNachKuendigung v <;> intro hfo hn <;> simp_all <;> split <;> simp
  refine ⟨a1, a2, h1, h2, p1.1, ?_, ?_⟩
  · show pruefe art b v e u { k with karfreitagNotifiziert := a2 } ≠ .offen
    rw [p2]; simp
  · rintro (h | h)
    · exact p1.1 h
    · have h' : pruefe art b v e u { k with karfreitagNotifiziert := a1 } = pruefe art b v e u { k with karfreitagNotifiziert := a2 } := h
      rw [p2] at h'
      exact p1.2 h'

end AustrianLawLean.KHVG.Obliegenheit

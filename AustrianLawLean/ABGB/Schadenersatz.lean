/-!
# Schadenersatz: Verschulden, Beweislast, Mitverschulden, Körperverletzung, Verjährung
(ABGB §§ 1293, 1294, 1295, 1296, 1297, 1298, 1304, 1325, 1489)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB § 1293 (`NOR12019035`),
§ 1294 (`NOR12019036`), § 1295 (`NOR12019037`), § 1296 (`NOR12019038`), § 1297 (`NOR12019039`),
§ 1298 (`NOR12039264`), § 1304 (`NOR12019045`), § 1325 (`NOR12019069`), § 1489 (`NOR12019236`).

Zitate:
* **§ 1293 ABGB:** „Schade heißt jeder Nachtheil, welcher jemanden an Vermögen, Rechten oder seiner
  Person zugefüget worden ist. Davon unterscheidet sich der Entgang des Gewinnes, den jemand nach dem
  gewöhnlichen Laufe der Dinge zu erwarten hat.“
* **§ 1294 ABGB** (Auszug): „Der Schade entspringt entweder aus einer widerrechtlichen Handlung, oder
  Unterlassung eines Anderen; oder aus einem Zufalle. […] Die willkührliche Beschädigung aber gründet
  sich theils in einer bösen Absicht, wenn der Schade mit Wissen und Willen; theils in einem
  Versehen, wenn er aus schuldbarer Unwissenheit, oder aus Mangel der gehörigen Aufmerksamkeit, oder
  des gehörigen Fleißes verursachet worden ist. Beydes wird ein Verschulden genannt.“
* **§ 1295 Abs 1 ABGB:** „Jedermann ist berechtigt, von dem Beschädiger den Ersatz des Schadens,
  welchen dieser ihm aus Verschulden zugefügt hat, zu fordern; der Schaden mag durch Übertretung einer
  Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein.“
* **§ 1296 ABGB:** „Im Zweifel gilt die Vermuthung, daß ein Schade ohne Verschulden eines Anderen
  entstanden sey.“
* **§ 1297 ABGB:** „Es wird aber auch vermuthet, daß jeder welcher den Verstandesgebrauch besitzt,
  eines solchen Grades des Fleißes und der Aufmerksamkeit fähig sey, welcher bey gewöhnlichen
  Fähigkeiten angewendet werden kann. Wer bey Handlungen, woraus eine Verkürzung der Rechte eines
  Anderen entsteht, diesen Grad des Fleißes oder der Aufmerksamkeit unterläßt, macht sich eines
  Versehens schuldig.“
* **§ 1298 ABGB:** „Wer vorgibt, daß er an der Erfüllung seiner vertragsmäßigen oder gesetzlichen
  Verbindlichkeit ohne sein Verschulden verhindert worden sey, dem liegt der Beweis ob. Soweit er auf
  Grund vertraglicher Vereinbarung nur für grobe Fahrlässigkeit haftet, muß er auch beweisen, daß es
  an dieser Voraussetzung fehlt.“
* **§ 1304 ABGB:** „Wenn bey einer Beschädigung zugleich ein Verschulden von Seite des Beschädigten
  eintritt; so trägt er mit dem Beschädiger den Schaden verhältnißmäßig; und, wenn sich das Verhältniß
  nicht bestimmen läßt, zu gleichen Theilen.“
* **§ 1325 ABGB:** „Wer jemanden an seinem Körper verletzet, bestreitet die Heilungskosten des
  Verletzten; ersetzet ihm den entgangenen, oder wenn der Beschädigte zum Erwerb unfähig wird, auch den
  künftig entgehenden Verdienst und bezahlt ihm auf Verlangen überdieß ein den erhobenen Umständen
  angemessenes Schmerzengeld.“
* **§ 1489 ABGB:** „Jede Entschädigungsklage ist in drei Jahren von der Zeit an verjährt, zu welcher
  der Schade und die Person des Beschädigers dem Beschädigten bekannt wurde, der Schade mag durch
  Übertretung einer Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein. Ist
  dem Beschädigten der Schade oder die Person des Beschädigers nicht bekannt geworden oder ist der
  Schade aus einer oder mehreren gerichtlich strafbaren Handlungen, die nur vorsätzlich begangen
  werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind, entstanden, so erlischt das
  Klagerecht nur nach dreißig Jahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` beim OGH (Justiz) zu ABGB § 1304 und § 1489 (zu § 1295 und § 1325 gibt
es zahllose Rechtssätze, hier nicht ausgewertet; zu § 1325 siehe auch `Faelle/Prothese.lean`).
* **OGH RS0027129** (Norm § 1304): „Der beklagte Schädiger hat zu behaupten und zu beweisen, dass der
  Geschädigte den eingetretenen Schaden hätte mindern können.“ (Mitverschulden und
  Schadensminderung: der Schädiger trägt die Beweislast.)
* **OGH RS0027073** (Norm § 1304 und § 9 EKHG): „Gegenüber dem krassen Verschulden einer Radfahrerin,
  die bei Rotlicht in die Kreuzung einfuhr, tritt ein geringfügiges Fehlverhalten […] des
  Personenkraftwagenlenkers so zurück, dass es bei der Schadensteilung zu vernachlässigen ist.“
* **OGH RS0034951** (Norm § 1489): „Die Verjährungsfrist des § 1489 ABGB beginnt mit dem Zeitpunkte zu
  laufen, in dem dem Geschädigten sowohl der Schaden und die Person des Schädigers als auch die
  Schadensursache bekannt geworden ist.“ Das Modell fasst „Kenntnis“ in einem Parameter zusammen.
* **OGH RS0083144** (Norm § 1489): „Die kurze Verjährung von Ersatzansprüchen (§ 1489 erster Satz
  ABGB) beginnt nicht vor dem tatsächlichen Eintritt des Schadens zu laufen.“
* **Anwendung (keine Rechtsprechung):** Dass das Mitverschulden auch das Schmerzengeld kürzt, ist
  Lehre und Praxis; das Modell kürzt die Gesamtsumme.

## Befunde

* **Im Zweifel kein Verschulden, außer bei Vertragspflichten (`zweifel_ausserhalb_vertrag`,
  `zweifel_bei_vertrag`):** Bleibt offen, ob jemand schuldhaft gehandelt hat, so gilt außerhalb eines
  Schuldverhältnisses der Schade als ohne Verschulden entstanden (§ 1296); bei Nichterfüllung einer
  Verbindlichkeit liegt der Entlastungsbeweis beim Schuldner (§ 1298). Dieselbe Beweislage ergibt also
  bei Vertrag Haftung, sonst keine.
* **Mitverschulden zerlegt den Schaden exakt (`mitverschulden_summe`, `ersatz_monoton_im_anteil`):**
  Ersatz und eigener Anteil ergeben immer den ganzen Schaden; je größer der Anteil des Geschädigten
  (bei gleichem Nenner), desto kleiner oder gleich der Ersatz (schwache Monotonie, wegen der
  Abrundung ganzer Cent kann der Ersatz bei zwei Anteilen gleich bleiben). Lässt sich das Verhältnis nicht bestimmen, ist es
  genau halb (`unbestimmt_ist_halbe_halbe`).
* **Schmerzengeld nur auf Verlangen (`schmerzengeld_nur_auf_verlangen`):** Ohne Verlangen setzt sich
  der Ersatz bei Körperverletzung nur aus Heilungskosten und Verdienst zusammen; künftig entgehender
  Verdienst zählt nur bei Erwerbsunfähigkeit (`kuenftiger_verdienst_nur_bei_erwerbsunfaehigkeit`).
* **Dreißig statt drei Jahre (`dreissig_jahre_bei_unbekanntem_schaeden`):** Bei unbekanntem Schaden
  oder Schädiger oder bei vorsätzlicher Straftat mit mehr als einjähriger Strafdrohung erlischt das
  Klagerecht erst nach 30 Jahren; je später die Kenntnis, desto später
  die Verjährung der kurzen Frist (`spaetere_kenntnis_nie_frueher_verjaehrt`, ohne Vorsatzstraftat).
  **Offen:** Das Modell deckelt die kurze Frist bei später Kenntnis nicht auf 30 Jahre ab Schadenseintritt
  (Kenntnis in Monat 340 ergibt `klagefrist ⟨0, some 340, false⟩ = 376`, ohne Kenntnis wäre schon nach 360
  Schluss). Ob § 1489 Satz 2 eine absolute Höchstfrist auch bei später Kenntnis ist, ist ungeklärt
  (GitHub-Issue-Entwurf, `paket/tmp-review-ap26-ap27/issues.md`).

**Annahmen:** (1) Beträge in ganzen Cent; beim Mitverschulden trägt der Geschädigte den Rest der
ganzzahligen Division mit (der Ersatz wird abgerundet). (2) Zeitpunkte sind ganze Monate; „drei Jahre“
sind 36 Monate, „dreißig Jahre“ 360 Monate, und die Klage ist rechtzeitig, wenn sie spätestens im
letzten Monat der Frist erhoben wird. Der Beginn der 30-Jahres-Frist ist im Gesetz nicht genannt; das
Modell rechnet ab Schadenseintritt (Annahme, **Lehre**, ohne Fundstelle, **offen**: ebenso ob die
30 Jahre auch bei später Kenntnis als Höchstfrist gelten). (3) Ob jemand untüchtig, rechtswidrig,
schuldhaft handelte, ist ein Parameter des Aufrufers, ebenso der Verschuldensgrad, die Höhe von
Schmerzengeld und die Verschuldensteilung (Ermessen des Gerichts).

## Nicht modelliert

* Rechtswidrigkeit und Adäquanz im Einzelnen, Kausalität (nur als Parameter), Schutzzweck der Norm,
  Reihenfolge der Schäden.
* § 1295 Abs 2 (sittenwidrige Schädigung), die Berechnung von Schmerzengeld (Tagessätze, Globalbemessung),
  § 1327 (Tötung), § 1323 (Naturalrestitution), Vorteilsausgleich und Schadensminderungspflicht.
* Unterbrechung und Hemmung der Verjährung (§§ 1494 ff), Verjährung anderer Ansprüche,
  Deliktsfähigkeit (§ 1308), mehrere Schädiger (§ 1302) und der Rückgriff.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Schadenersatz

/-! ## Verschulden (§§ 1294, 1297) -/

/-- Grad des Verschuldens (§ 1294: böse Absicht oder Versehen; § 1298 Satz 2 und § 1319a Abs 1
    unterscheiden zusätzlich grobe Fahrlässigkeit). Die Einordnung eines Falls in einen Grad ist
    unbestimmt und daher Parameter des Aufrufers. -/
inductive Verschuldensgrad where
  /-- Kein Verschulden. -/
  | keines
  /-- Versehen im Sinn des § 1294, nicht grob (leichte Fahrlässigkeit). -/
  | leicht
  /-- Grobe Fahrlässigkeit (§ 1298 Satz 2, § 1319a Abs 1). -/
  | grob
  /-- Böse Absicht: Schade mit Wissen und Willen (§ 1294). -/
  | vorsatz
  deriving DecidableEq, Repr

/-- Rang eines Verschuldensgrads, zum Vergleichen. -/
def Verschuldensgrad.rang : Verschuldensgrad → Nat
  | .keines => 0
  | .leicht => 1
  | .grob => 2
  | .vorsatz => 3

/-- Ob ein Verschulden im Sinn des § 1294 vorliegt (Versehen oder böse Absicht: „Beydes wird ein
    Verschulden genannt“). -/
def Verschuldensgrad.istVerschulden (g : Verschuldensgrad) : Bool :=
  g != .keines

/-- Mindestens grobe Fahrlässigkeit (für § 1298 Satz 2, § 1319a Abs 1). -/
def Verschuldensgrad.mindestensGrob (g : Verschuldensgrad) : Bool :=
  decide (2 ≤ g.rang)

/-- § 1297: Wer den Verstandesgebrauch besitzt, ist des Grades an Fleiß und Aufmerksamkeit fähig,
    der bei gewöhnlichen Fähigkeiten angewendet werden kann (Vermutung); wer diesen Grad unterlässt,
    macht sich eines Versehens schuldig. Der Grad (`gewoehnlich`) und der tatsächlich aufgewendete
    Grad (`aufgewendet`) sind Parameter (unbestimmter Begriff, auf einer beliebigen Skala). -/
def versehen (verstandesgebrauch : Bool) (gewoehnlich aufgewendet : Nat) : Bool :=
  verstandesgebrauch && decide (aufgewendet < gewoehnlich)

/-! ## Der Anspruch aus Verschulden (§ 1295 Abs 1) -/

/-- Die Tatbestandsmerkmale des Schadenersatzanspruchs aus Verschulden. Jedes Merkmal ist
    ein Parameter des Aufrufers (Tatsachenfeststellung bzw. rechtliche Wertung). -/
structure Sachverhalt where
  /-- § 1293: ein Nachteil an Vermögen, Rechten oder Person ist eingetreten. -/
  schadenEingetreten : Bool
  /-- Der Schaden stammt aus dem Verhalten des in Anspruch Genommenen (Kausalität; Adäquanz). -/
  verursacht : Bool
  /-- § 1294: widerrechtliche Handlung oder Unterlassung. -/
  rechtswidrig : Bool
  /-- § 1294, § 1297: Grad des Verschuldens. -/
  grad : Verschuldensgrad
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 1295 Abs 1. Fehlt ein Merkmal, sagt das Ergebnis welches; „kein
    Anspruch aus § 1295“ heißt nicht „erlaubt“ (andere Anspruchsgrundlagen, etwa Gefährdungshaftung,
    bleiben offen). -/
inductive Ergebnis where
  /-- Ersatzpflicht aus Verschulden. -/
  | ersatzpflichtig
  /-- Kein Schaden im Sinn des § 1293. -/
  | keinSchaden
  /-- Der Schaden stammt nicht von diesem Beschädiger. -/
  | nichtVerursacht
  /-- Das Verhalten war nicht widerrechtlich (§ 1294). -/
  | nichtRechtswidrig
  /-- Kein Verschulden (§ 1294); der Schade ist, wenn nichts anderes gilt, ein „Zufall“. -/
  | keinVerschulden
  deriving DecidableEq, Repr

/-- § 1295 Abs 1 mit §§ 1293 und 1294: Ersatzpflicht aus Verschulden, wenn Schaden, Verursachung,
    Widerrechtlichkeit und Verschulden zusammentreffen; geprüft in dieser Reihenfolge. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if !s.schadenEingetreten then .keinSchaden
  else if !s.verursacht then .nichtVerursacht
  else if !s.rechtswidrig then .nichtRechtswidrig
  else if !s.grad.istVerschulden then .keinVerschulden
  else .ersatzpflichtig

/-- Ersatzpflicht heißt: alle vier Merkmale liegen vor. -/
theorem ersatzpflichtig_gdw (s : Sachverhalt) :
    pruefe s = .ersatzpflichtig ↔
      (s.schadenEingetreten = true ∧ s.verursacht = true ∧ s.rechtswidrig = true ∧
        s.grad.istVerschulden = true) := by
  unfold pruefe
  cases h1 : s.schadenEingetreten <;> cases h2 : s.verursacht <;>
    cases h3 : s.rechtswidrig <;> cases h4 : s.grad.istVerschulden <;> simp

/-- Beispiele: jeder Ausgang der Prüfung ist erreichbar. -/
example :
    pruefe ⟨true, true, true, .leicht⟩ = .ersatzpflichtig ∧
    pruefe ⟨false, true, true, .leicht⟩ = .keinSchaden ∧
    pruefe ⟨true, false, true, .leicht⟩ = .nichtVerursacht ∧
    pruefe ⟨true, true, false, .leicht⟩ = .nichtRechtswidrig ∧
    pruefe ⟨true, true, true, .keines⟩ = .keinVerschulden := by
  decide

/-! ## Beweislast (§§ 1296, 1298) -/

/-- Wer was beweist: der Geschädigte das Verschulden (`verschuldenBewiesen`), der Schuldner, dass er
    ohne sein Verschulden verhindert war (`entlastungBewiesen`). Keiner kann beides bewiesen haben;
    „im Zweifel“ ist, wenn der Beweis, der einer Seite obliegt, misslingt. -/
def verschuldenGilt (verbindlichkeitVerletzt : Bool) (verschuldenBewiesen entlastungBewiesen : Bool) :
    Bool :=
  if verbindlichkeitVerletzt then !entlastungBewiesen   -- § 1298 Satz 1
  else verschuldenBewiesen                                -- § 1296

/-- § 1298 Satz 2: Haftet der Schuldner vertraglich nur für grobe Fahrlässigkeit, muss er auch
    beweisen, dass es an dieser Voraussetzung fehlt: Verschulden gilt, wenn keiner der beiden Beweise
    gelungen ist (weder die Entlastung vom Verschulden überhaupt noch der Beweis, dass keine grobe
    Fahrlässigkeit vorliegt). Gelingt einer, gilt es nicht: Wer beweist, dass ihn gar kein Verschulden
    trifft, hat auch grobe Fahrlässigkeit ausgeschlossen. -/
def verschuldenGiltNurGrob (entlastungBewiesen keineGrobeFahrlaessigkeitBewiesen : Bool) : Bool :=
  !(entlastungBewiesen || keineGrobeFahrlaessigkeitBewiesen)

/-- Befund (§ 1296): Außerhalb eines Schuldverhältnisses gilt im Zweifel (nichts bewiesen) der Schade
    als ohne Verschulden entstanden. -/
theorem zweifel_ausserhalb_vertrag :
    verschuldenGilt false false false = false := by decide

/-- Befund (§ 1298): Wer eine vertragsmäßige oder gesetzliche Verbindlichkeit nicht erfüllt, haftet im
    Zweifel (nichts bewiesen); nur der gelungene Entlastungsbeweis befreit. -/
theorem zweifel_bei_vertrag :
    verschuldenGilt true false false = true ∧ verschuldenGilt true false true = false := by
  decide

/-- Beispiel zu § 1298 Satz 2: Bei vertraglich auf grobe Fahrlässigkeit beschränkter Haftung bleibt
    der Schuldner haftbar, solange er nicht beweist, dass es an grober Fahrlässigkeit fehlt. -/
example :
    verschuldenGiltNurGrob false false = true ∧ verschuldenGiltNurGrob false true = false := by
  decide

/-! ## Mitverschulden (§ 1304) -/

/-- Anteil des Geschädigten am Schaden als Bruch `zaehler / nenner`. Die Verschuldensteilung ist
    Ermessen des Gerichts (Parameter); `none` heißt „das Verhältnis lässt sich nicht bestimmen“. -/
abbrev Anteil := Option (Nat × Nat)

/-- Ersatz, den der Geschädigte trotz Mitverschuldens vom Beschädiger verlangen kann (§ 1304):
    der Schaden verhältnismäßig geteilt; bei unbestimmbarem Verhältnis zu gleichen Theilen. Der Ersatz
    wird abgerundet; ein Nenner 0 gilt als unbestimmbar. -/
def ersatz (schaden : Nat) : Anteil → Nat
  | some (z, n) => if n = 0 then schaden / 2 else schaden * (n - z) / n
  | none => schaden / 2

/-- Der vom Geschädigten selbst zu tragende Teil. -/
def eigenanteil (schaden : Nat) (a : Anteil) : Nat :=
  schaden - ersatz schaden a

/-- Befund (§ 1304): Das Verhältnis lässt sich nicht bestimmen, so teilen sich beide zu gleichen
    Theilen; das ist genau der Anteil 1 zu 2. -/
theorem unbestimmt_ist_halbe_halbe (schaden : Nat) :
    ersatz schaden none = ersatz schaden (some (1, 2)) := by
  simp [ersatz]

/-- Befund (§ 1304): Ersatz und eigener Anteil ergeben immer den ganzen Schaden; der Ersatz ist nie
    größer als der Schaden. -/
theorem mitverschulden_summe (schaden : Nat) (a : Anteil) :
    ersatz schaden a + eigenanteil schaden a = schaden ∧ ersatz schaden a ≤ schaden := by
  have h : ersatz schaden a ≤ schaden := by
    unfold ersatz
    cases a with
    | none => exact Nat.div_le_self _ _
    | some p =>
      obtain ⟨z, n⟩ := p
      by_cases hn : n = 0
      · simp [hn]; exact Nat.div_le_self _ _
      · simp only [hn, ite_false]
        apply Nat.div_le_of_le_mul
        have := Nat.mul_le_mul_left schaden (Nat.sub_le n z)
        rw [Nat.mul_comm n schaden]
        exact this
  refine ⟨?_, h⟩
  unfold eigenanteil
  omega

/-- Befund (§ 1304): Bei gleichem Nenner ist der Ersatz bei größerem Anteil des Geschädigten nie größer
    (schwache Monotonie `≤`: mehr Mitverschulden, nicht mehr Ersatz; wegen der Abrundung kann er
    gleich bleiben). -/
theorem ersatz_monoton_im_anteil (schaden z z' n : Nat) (hn : 0 < n) (hz : z ≤ z') :
    ersatz schaden (some (z', n)) ≤ ersatz schaden (some (z, n)) := by
  simp only [ersatz, Nat.ne_of_gt hn, ite_false]
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ (by omega)

/-- Beispiel: 10 000 Euro Schaden, der Geschädigte trägt ein Viertel: Ersatz 7 500 Euro; bei
    unbestimmbarem Verhältnis die Hälfte; ohne Mitverschulden (Anteil 0) der ganze Schaden. -/
example :
    ersatz 1000000 (some (1, 4)) = 750000 ∧ ersatz 1000000 none = 500000 ∧
    eigenanteil 1000000 (some (1, 4)) = 250000 ∧ ersatz 1000000 (some (0, 4)) = 1000000 := by
  decide

/-! ## Körperverletzung (§ 1325) -/

/-- Die Schadensposten nach § 1325, jeweils in Cent. Die Höhe des Schmerzengelds („den erhobenen
    Umständen angemessen“) ist Parameter des Gerichts. -/
structure Koerperverletzung where
  /-- „bestreitet die Heilungskosten“. -/
  heilungskosten : Nat
  /-- „ersetzet ihm den entgangenen […] Verdienst“. -/
  entgangenerVerdienst : Nat
  /-- „wenn der Beschädigte zum Erwerb unfähig wird, auch den künftig entgehenden Verdienst“. -/
  kuenftigerVerdienst : Nat
  /-- „wird zum Erwerb unfähig“. -/
  erwerbsunfaehig : Bool
  /-- „ein den erhobenen Umständen angemessenes Schmerzengeld“ (Ermessen). -/
  schmerzengeld : Nat
  /-- „auf Verlangen“: der Verletzte verlangt Schmerzengeld. -/
  schmerzengeldVerlangt : Bool
  deriving DecidableEq, Repr

/-- Gesamtersatz nach § 1325: Heilungskosten, bisheriger Verdienst, künftiger Verdienst nur bei
    Erwerbsunfähigkeit, Schmerzengeld nur auf Verlangen. -/
def Koerperverletzung.summe (k : Koerperverletzung) : Nat :=
  k.heilungskosten + k.entgangenerVerdienst
    + (if k.erwerbsunfaehig then k.kuenftigerVerdienst else 0)
    + (if k.schmerzengeldVerlangt then k.schmerzengeld else 0)

/-- Befund (§ 1325): Ohne Verlangen kein Schmerzengeld, sonst bleibt der Ersatz derselbe. -/
theorem schmerzengeld_nur_auf_verlangen (k : Koerperverletzung) (h : k.schmerzengeldVerlangt = false) :
    ({ k with schmerzengeld := 0 } : Koerperverletzung).summe = k.summe := by
  simp [Koerperverletzung.summe, h]

/-- Befund (§ 1325): Der künftig entgehende Verdienst zählt nur, wenn der Beschädigte zum Erwerb
    unfähig wird. -/
theorem kuenftiger_verdienst_nur_bei_erwerbsunfaehigkeit (k : Koerperverletzung)
    (h : k.erwerbsunfaehig = false) :
    ({ k with kuenftigerVerdienst := 0 } : Koerperverletzung).summe = k.summe := by
  simp [Koerperverletzung.summe, h]

/-- Anwendung (Lehre): Der Ersatz bei Körperverletzung unter Berücksichtigung des Mitverschuldens
    nach § 1304 (die Summe des § 1325 wird als Ganzes geteilt). -/
def ersatzMitMitverschulden (k : Koerperverletzung) (a : Anteil) : Nat :=
  ersatz k.summe a

/-- Beispiel: 8 000 Euro Heilungskosten, 3 000 Euro entgangener Verdienst, kein künftiger Verdienst
    (nicht erwerbsunfähig), 6 000 Euro Schmerzengeld auf Verlangen: Summe 17 000 Euro; bei einem Viertel
    Mitverschulden 12 750 Euro; ohne Verlangen nur 11 000 Euro. -/
example :
    let k : Koerperverletzung := ⟨800000, 300000, 5000000, false, 600000, true⟩
    k.summe = 1700000 ∧ ersatzMitMitverschulden k (some (1, 4)) = 1275000 ∧
    ({ k with schmerzengeldVerlangt := false } : Koerperverletzung).summe = 1100000 ∧
    ({ k with erwerbsunfaehig := true } : Koerperverletzung).summe = 6700000 := by
  decide

/-! ## Verjährung (§ 1489) -/

/-- Sachverhalt der Verjährung, Zeitpunkte in ganzen Monaten seit einem Bezugspunkt. -/
structure Verjaehrungsfall where
  /-- Monat, in dem der Schaden eingetreten ist (RS0083144: nicht davor). -/
  schadenMonat : Nat
  /-- Monat, in dem dem Geschädigten Schaden und Person des Beschädigers (und die Ursache,
      RS0034951) bekannt wurden; `none`: bisher nicht bekannt. -/
  kenntnisMonat : Option Nat
  /-- § 1489 Satz 2: Schaden aus gerichtlich strafbaren Handlungen, die nur vorsätzlich begangen
      werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind. -/
  vorsatzStraftat : Bool
  deriving DecidableEq, Repr

/-- Letzter Monat, in dem die Klage noch rechtzeitig erhoben werden kann: 36 Monate nach der Kenntnis
    (Satz 1), bei unbekanntem Schaden oder Schädiger oder bei Vorsatzstraftat 360 Monate nach dem
    Schadenseintritt (Satz 2; der Beginn der 30 Jahre ist im Gesetz nicht genannt, Annahme: Schaden).
    **Offen:** Bei Kenntnis (`some k`, keine Vorsatzstraftat) gibt es keine Obergrenze `schadenMonat + 360`;
    ob die 30 Jahre auch dann eine Höchstfrist sind, ist ungeklärt. -/
def klagefrist (f : Verjaehrungsfall) : Nat :=
  match f.kenntnisMonat with
  | some k => if f.vorsatzStraftat then f.schadenMonat + 360 else k + 36
  | none => f.schadenMonat + 360

/-- Ob die Klage im Monat `klage` bereits verjährt bzw. erloschen ist. -/
def verjaehrt (f : Verjaehrungsfall) (klage : Nat) : Bool :=
  decide (klagefrist f < klage)

/-- Befund (§ 1489 Satz 2): Ist der Schaden oder der Schädiger nicht bekannt, erlischt das Klagerecht
    erst nach dreißig Jahren; auch eine Klage nach vier Jahren ist rechtzeitig. -/
theorem dreissig_jahre_bei_unbekanntem_schaeden (m : Nat) :
    verjaehrt ⟨m, none, false⟩ (m + 48) = false ∧ verjaehrt ⟨m, none, false⟩ (m + 361) = true := by
  simp [verjaehrt, klagefrist]

/-- Befund (§ 1489 Satz 1): Ohne Vorsatzstraftat verjährt die Klage bei späterer Kenntnis nie früher:
    Ist sie bei Kenntnis im Monat `k'` verjährt und war `k ≤ k'`, so auch bei Kenntnis im Monat `k`. -/
theorem spaetere_kenntnis_nie_frueher_verjaehrt (m k k' klage : Nat) (h : k ≤ k') :
    verjaehrt ⟨m, some k', false⟩ klage = true → verjaehrt ⟨m, some k, false⟩ klage = true := by
  intro hv
  simp only [verjaehrt, klagefrist, decide_eq_true_eq] at hv ⊢
  simp only [Bool.false_eq_true, ite_false] at hv ⊢
  omega

/-- Beispiele: Kenntnis im Monat 5, Schaden Monat 0: Klage im Monat 41 (36 Monate nach der Kenntnis)
    ist noch rechtzeitig, im Monat 42 verjährt; bei Vorsatzstraftat erst nach 360 Monaten. -/
example :
    verjaehrt ⟨0, some 5, false⟩ 41 = false ∧ verjaehrt ⟨0, some 5, false⟩ 42 = true ∧
    verjaehrt ⟨0, some 5, true⟩ 42 = false ∧ verjaehrt ⟨0, some 5, true⟩ 361 = true := by
  decide

end AustrianLawLean.ABGB.Schadenersatz

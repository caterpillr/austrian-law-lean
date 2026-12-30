import AustrianLawLean.Grundlagen.Datum

/-!
# Rechnungslegungspflicht und Größenklassen (§§ 189, 221 UGB)

Fassung: RIS, abgerufen am 30. Dezember 2026, CC BY 4.0. UGB § 189 (`NOR40283046`, Fassung ab
1. Jänner 2027, BGBl. I Nr. 130/2026; davor `NOR40275554`), § 221 (`NOR40275559`), § 906
(`NOR40283047`, Abs 58); UGB-Schwellenwerte-Verordnung, BGBl. II Nr. 318/2024, § 1 (`NOR40266328`);
Bundesabgabenordnung § 124 (`NOR40173915`), § 125 (`NOR40225602`).

Zitate:
* **§ 189 Abs 1 UGB:** „Soweit in der Folge nichts anderes bestimmt wird, ist das Dritte Buch
  anzuwenden auf: 1. Kapitalgesellschaften; 2. eingetragene Personengesellschaften, bei denen a. alle
  unmittelbaren oder mittelbaren Gesellschafter mit ansonsten unbeschränkter Haftung tatsächlich nur
  beschränkt haftbar sind, […] oder b. kein unbeschränkt haftender Gesellschafter eine natürliche
  Person oder eine Personengesellschaft mit einer natürlichen Person als unbeschränkt haftendem
  Gesellschafter ist […], und die unternehmerisch tätig sind; 3. alle anderen mit Ausnahme der in
  Abs. 4 genannten Unternehmer, die hinsichtlich der einzelnen einheitlichen Betriebe jeweils mehr
  als eine Million Euro Umsatzerlöse im Geschäftsjahr erzielen.“ (bis Geschäftsjahre, die vor dem
  1. Jänner 2027 beginnen: ‚mehr als 700 000 Euro‘)
* **§ 189 Abs 2 UGB:** „Die Rechtsfolgen des Schwellenwertes ( Abs. 1 Z 3 ) treten ein: 1. ab dem
  zweitfolgenden Geschäftsjahr, wenn der Schwellenwert in zwei aufeinanderfolgenden Geschäftsjahren
  überschritten wird; sie entfallen ab dem folgenden Geschäftsjahr, wenn er in zwei aufeinanderfolgenden
  Geschäftsjahren nicht mehr überschritten wird; 2. jedoch schon ab dem folgenden Geschäftsjahr, wenn
  der Schwellenwert um mindestens 500 000 Euro überschritten wird […]“ (früher ‚um mindestens
  300 000 Euro‘)
* **§ 906 Abs 58 UGB:** „§ 189 Abs. 1 Z 3 und Abs. 2 Z 2 in der Fassung des
  Buchführungsgrenzen-Anpassungsgesetzes – BuAnpG, BGBl. I Nr. 130/2026, tritt mit 1. Jänner 2027
  in Kraft und ist auf Geschäftsjahre anzuwenden, die am oder nach dem 1. Jänner 2027 beginnen. Für
  den Eintritt und den Entfall der Rechtsfolgen des § 189 Abs. 1 Z 3 sind die geänderten Werte auch
  für Beobachtungszeiträume nach § 189 Abs. 2 anzuwenden, die vor diesem Zeitpunkt liegen.“
* **§ 189 Abs 4 UGB:** „Das Dritte Buch ist nicht anzuwenden auf Angehörige der freien Berufe,
  Land- und Forstwirte sowie Unternehmer, deren Einkünfte im Sinne des § 2 Abs. 4 Z 2 EStG 1988 im
  Überschuss der Einnahmen über die Werbungskosten liegen, auch wenn ihre Tätigkeit im Rahmen einer
  eingetragenen Personengesellschaft ausgeübt wird, es sei denn, dass es sich um eine
  Personengesellschaft im Sinn des Abs. 1 Z 2 handelt.“
* **§ 221 Abs 1 UGB:** „Kleine Kapitalgesellschaften sind solche, die mindestens zwei der drei
  nachstehenden Merkmale nicht überschreiten: 1. 5 Millionen (Anm. 1) Euro Bilanzsumme; 2. 10 Millionen
  (Anm. 2) Euro Umsatzerlöse in den zwölf Monaten vor dem Abschlussstichtag; 3. im Jahresdurchschnitt
  50 Arbeitnehmer.“ Anmerkung 1 und 2: „gemäß BGBl. II Nr. 318/2024 ab 2024: 6,25 Millionen Euro“ und
  „12,5 Millionen Euro“.
* **§ 221 Abs 1a UGB:** „Kleinstkapitalgesellschaften sind kleine Kapitalgesellschaften, die keine
  Investmentunternehmen oder Beteiligungsgesellschaften sind und mindestens zwei der drei
  nachstehenden Merkmale nicht überschreiten: 1. 350.000 Euro (Anm. 3) Bilanzsumme; 2. 700.000 Euro
  (Anm. 4) Umsatzerlöse in den zwölf Monaten vor dem Abschlussstichtag; 3. im Jahresdurchschnitt 10
  Arbeitnehmer.“ Anmerkung 3 und 4: „ab 2024: 450.000 Euro“ und „900.000 Euro“.
* **§ 221 Abs 2 UGB:** „Mittelgroße Kapitalgesellschaften sind solche, die mindestens zwei der drei
  in Abs. 1 bezeichneten Merkmale überschreiten und mindestens zwei der drei nachstehenden Merkmale
  nicht überschreiten: 1. 20 Millionen Euro (Anm. 5) Bilanzsumme; 2. 40 Millionen Euro (Anm. 6)
  Umsatzerlöse in den zwölf Monaten vor dem Abschlussstichtag; 3. im Jahresdurchschnitt 250
  Arbeitnehmer.“ Anmerkung 5 und 6: „ab 2024: 25 Millionen Euro“ und „50 Millionen Euro“.
* **§ 221 Abs 3 UGB:** „Große Kapitalgesellschaften sind solche, die mindestens zwei der drei in
  Abs. 2 bezeichneten Merkmale überschreiten. Ein Unternehmen von öffentlichem Interesse (§ 189a Z 1)
  gilt stets als große Kapitalgesellschaft, soweit gesetzlich nichts anderes bestimmt ist..“
* **§ 221 Abs 4 Satz 1 UGB:** „Die Rechtsfolgen der Größenmerkmale (Abs. 1 bis Abs. 3 erster Satz)
  treten ab dem folgenden Geschäftsjahr ein, wenn diese Merkmale an den Abschlussstichtagen von zwei
  aufeinanderfolgenden Geschäftsjahren überschritten beziehungsweise nicht mehr überschritten werden.“
* **§ 124 BAO:** „Wer nach dem Unternehmensgesetzbuch oder anderen gesetzlichen Vorschriften zur
  Führung und Aufbewahrung von Büchern oder Aufzeichnungen verpflichtet ist, hat diese Verpflichtungen
  auch im Interesse der Abgabenerhebung zu erfüllen.“
* **§ 125 Abs 1 Satz 1 BAO** (steuerliche Buchführungspflicht für land- und forstwirtschaftliche
  Betriebe und wirtschaftliche Geschäftsbetriebe; nur als Hinweis): Umsatz „in zwei aufeinander
  folgenden Kalenderjahren jeweils 700 000 Euro“ überstiegen. Ab 1. Jänner 2027 ‚eine Million‘
  (BGBl. I Nr. 129/2026, § 323 Abs 93 BAO; `BAO.Pflichten120.grenzeCent`); das BuAnpG ändert nur
  das UGB.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UGB §189" --gericht Justiz` (3 Treffer: RS0127683, RS0127682, RI0100219).
Diese betreffen § 189 Abs 1 Z 1 und Z 2 UGB (Kapitalgesellschaften, Personengesellschaften ohne
natürliche Person als Vollhafter), nicht die Umsatzschwelle der Z 3; das Modell setzt dazu nur den
Wortlaut um.

Materialien gelesen: Bericht und Antrag des Finanzausschusses, 745 BlgNR XXVIII. GP, Begründung des
Antrags: ‚Hat etwa ein Unternehmer den Schwellenwert von einer Million Euro in den
Geschäftsjahren 2025 und 2026 nicht überschritten, dann entfällt eine allenfalls bestehende
Buchführungspflicht, bereits ab dem Geschäftsjahr 2027.‘

## Befunde

* **Ab 2027 kann die Pflicht wegfallen (`entfall_2027_zwischen_den_grenzen`,
  `zwei_jahre_darunter_entfaellt`):** Wer 2025 und 2026 nur zwischen 700 000 und einer Million Euro
  Umsatz hatte, war nach den alten Werten pflichtig und ist es für Geschäftsjahre ab 1. Jänner 2027
  nicht mehr. Allgemein endet die Pflicht, sobald zwei Jahre hintereinander die Grenze des
  betrachteten Geschäftsjahres nicht überschritten wurde.
* **Ein starkes Jahr macht einen Einzelunternehmer nicht rechnungslegungspflichtig
  (`ein_jahr_ueber_schwelle_kein_pflicht`):** 800 000 Euro Umsatz in nur einem Geschäftsjahr lösen
  die Pflicht nach § 189 Abs 1 Z 3 und Abs 2 Z 1 nicht aus (Werte für Geschäftsjahre vor 2027); zwei Jahre in Folge schon, aber erst „ab dem zweitfolgenden Geschäftsjahr“: Bei Überschreitung in den
  Jahren 1 und 2 ist Jahr 3 ein Pufferjahr ohne Pflicht, die Pflicht beginnt im Jahr 4
  (`zwei_jahre_pflicht_im_vierten`, Dauer und Entfall: `pflicht_dauer_und_entfall`). Ein einziges
  Jahr mit mindestens 1 000 000 Euro löst sie schon im folgenden Jahr aus
  (`eine_million_pflicht_im_folgejahr`).
* **Der Übergang ist dreiwertig (`uebergang_2027_sicher`, `lesarten_2027_gehen_auseinander`,
  `uebergang_2028_offen`):** Mindestens 1 500 000 Euro 2025 oder 2026: Pflicht 2027; höchstens eine
  Million in beiden: keine. Liegt nur eines der Jahre dazwischen, entscheiden die Jahre davor, sonst
  ist die Antwort offen.
* **Ab 2027 gelten höhere Werte (`ab_2027_grenzen`):** mehr als eine Million Euro in zwei Jahren
  in Folge, oder in einem Jahr mindestens 1 500 000 Euro.
* **Wer nie über die Grenze kommt, ist nie pflichtig (`unter_schwelle_nie_pflicht`):** 700 000 Euro
  für Geschäftsjahre vor 2027, eine Million ab 2027. Das gilt nur für Z 3 (also nicht für
  Kapitalgesellschaften).
* **Größenklassen sind monoton (`klasse_monoton`):** Wächst bei gleichen Merkmalen Bilanzsumme,
  Umsatz oder Arbeitnehmerzahl, wird die Klasse nie kleiner.
* **Kleinstkapitalgesellschaft ab 2024 (`beispiel_klein_statt_kleinst`, `kleinst_umsatz_grenze_900000`):**
  Die Umsatzschwelle liegt bei 900 000 Euro, die der Bilanzsumme bei 450 000 Euro. Eine
  Gesellschaft mit 800 000 Euro Umsatz bleibt unter der Umsatzgrenze; sie ist nur dann keine
  Kleinstkapitalgesellschaft mehr, wenn zwei andere Merkmale überschritten sind (im Beispiel
  Bilanzsumme über 450 000 Euro und mehr als 10 Arbeitnehmer).

## Annahmen

* Eingabe ist der Beginn des beurteilten Geschäftsjahres: Vor dem 1. Jänner 2027 begonnene
  Geschäftsjahre rechnen die alten Werte. Für Geschäftsjahre vor 2007 antwortet das Modell nicht
  richtig (andere Werte, § 907 UGB).
* Ab 2027 werden alle Beobachtungsjahre, auch die vor 2027, an den neuen Werten gemessen (§ 906 Abs
  58 Satz 2). Die Materialien nennen den Fall, dass 2025 und 2026 nicht überschritten wurden. Offen
  ist, ob eine nach altem Recht eingetretene Pflicht sonst fortgeschrieben wird: `pflicht` rechnet
  beides und antwortet `none`, wo die Ergebnisse auseinandergehen.
* Die Zahl der neuen Geschäftsjahre ist `gjBeginn.jahr - 2026`, also zwölfmonatige Geschäftsjahre
  ab 2027 (kein Rumpfjahr).

## Mutationstest

`tools/mutiere.py` (30. Dezember 2026, nach der Nacharbeit): 184 Mutanten, 182 gültig, 140 getötet, 42 überlebt, 2 ungültig. Die Überlebenden liegen in unveränderten Teilen (Größenklassen), in Eingabedaten von Beispielen und sind in `pflichtFortgeschrieben` und `pflicht` gleichwertig: Datumsverschiebungen innerhalb desselben Zeitraums und `n ≤ j` statt `n < j` (bei `n = j` rechnen beide Wege dasselbe).

## Nicht modelliert

* Rechtsnachfolge, Teilbetriebsaufgabe und Neugründung (§ 189 Abs 2 Z 2, § 221 Abs 4 Satz 2).
* „hinsichtlich der einzelnen einheitlichen Betriebe“: der Umsatz je Betrieb ist ein Parameter.
* Die Abgrenzung der Umsatzerlöse (§ 189a, § 277 Abs 1) und der Arbeitnehmeranzahl (§ 221 Abs 6).
* Unternehmen von öffentlichem Interesse als Parameter, Konsolidierung (§ 221 Abs 4a), die
  Rechnungslegungsvorschriften je Größenklasse (§§ 222 ff) und die Personengesellschaften des
  § 221 Abs 5; die Schwellen gelten für Geschäftsjahre ab 1. Jänner 2024 (§ 3 der Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 189, 221, 906 Abs 58 UGB, UGB-Schwellenwerte-Verordnung, §§ 124, 125 BAO | `unter_schwelle_nie_pflicht`, `zwei_jahre_pflicht_im_vierten`, `entfall_2027_zwischen_den_grenzen`, `klasse_monoton`

namespace AustrianLawLean.UGB.Rechnungslegung

open AustrianLawLean.Grundlagen

/-! ## Rechnungslegungspflicht (§ 189 UGB) -/

/-- § 906 Abs 58 Satz 1: Die Werte des BuAnpG gelten für Geschäftsjahre, die am oder nach dem
    1. Jänner 2027 beginnen. -/
def neueWerte (gjBeginn : Datum) : Bool := Datum.le ⟨2027, 1, 1⟩ gjBeginn

/-- § 189 Abs 1 Z 3: Schwellenwert in Cent für das Geschäftsjahr, das am `gjBeginn` beginnt:
    eine Million Euro, davor 700 000 Euro. -/
def schwelleCent (gjBeginn : Datum) : Nat := if neueWerte gjBeginn then 100000000 else 70000000

/-- § 189 Abs 2 Z 2: Überschreitung „um mindestens 500 000 Euro“, davor 300 000 Euro, in Cent. -/
def ueberschreitungCent (gjBeginn : Datum) : Nat := if neueWerte gjBeginn then 50000000 else 30000000

/-- Art des Unternehmers für § 189. -/
inductive Art where
  /-- § 189 Abs 1 Z 1: Kapitalgesellschaft. -/
  | kapitalgesellschaft
  /-- § 189 Abs 1 Z 2: Personengesellschaft ohne natürliche Person als Vollhafter. -/
  | personengesellschaftOhneVollhafterPerson
  /-- § 189 Abs 1 Z 3: alle anderen Unternehmer (Einzelunternehmer, OG und KG mit natürlicher
      Person als Vollhafter), vorbehaltlich Abs 4. -/
  | sonstigerUnternehmer
  /-- § 189 Abs 4: freier Beruf, Land- und Forstwirt oder Überschusseinkünfte nach § 2 Abs 4 Z 2
      EStG 1988, außer in einer Personengesellschaft nach Abs 1 Z 2 (dann
      `personengesellschaftOhneVollhafterPerson`). -/
  | ausgenommenNachAbs4
  deriving DecidableEq, Repr

/-- Ein Schritt nach § 189 Abs 2: die Pflicht im Geschäftsjahr `n + 1` aus den Umsatzerlösen `u` je
    Geschäftsjahr in Cent und der Pflicht `vorher` im Jahr `n`, mit dem Schwellenwert `s` und der
    Überschreitung `d`. -/
def schritt (s d : Nat) (u : Nat → Nat) (n : Nat) (vorher : Bool) : Bool :=
  let trigger1 := decide (2 ≤ n) && decide (s < u (n - 1)) && decide (s < u (n - 2))
  let trigger2 := decide (s + d ≤ u n)
  let entfall := decide (1 ≤ n) && decide (u n ≤ s) && decide (u (n - 1) ≤ s)
  trigger1 || trigger2 || (vorher && !entfall)

/-- Die Pflicht mit festem Schwellenwert über alle Jahre (Geschäftsjahr 0 ist das erste). -/
def pflichtMit (s d : Nat) (u : Nat → Nat) : Nat → Bool
  | 0 => false
  | n + 1 => schritt s d u n (pflichtMit s d u n)

/-- Gegenlesart zu § 906 Abs 58 Satz 2: Die nach altem Recht bis zum Jahr `n` eingetretene Pflicht
    wird fortgeschrieben, erst die neuen Geschäftsjahre rechnen mit den neuen Werten. Das Ergebnis ist
    die Pflicht im Jahr `n + j`; `j` zählt die neuen Geschäftsjahre. -/
def pflichtFortgeschrieben (u : Nat → Nat) (n : Nat) : Nat → Bool
  | 0 => pflichtMit (schwelleCent ⟨2026, 1, 1⟩) (ueberschreitungCent ⟨2026, 1, 1⟩) u n
  | j + 1 => schritt (schwelleCent ⟨2027, 1, 1⟩) (ueberschreitungCent ⟨2027, 1, 1⟩) u (n + j)
      (pflichtFortgeschrieben u n j)

/-- § 189 Abs 2 Z 1 und 2 für Z 3: Pflicht im Geschäftsjahr `n`, das am `gjBeginn` beginnt, bei
    Umsatzerlösen `u` je Geschäftsjahr in Cent. Die Pflicht beginnt, wenn
    * der Schwellenwert in zwei aufeinanderfolgenden Jahren überschritten wurde (Z 1: „ab dem
      zweitfolgenden Geschäftsjahr“; das Jahr dazwischen ist das Pufferjahr, in dem die Pflicht noch
      nicht gilt), oder
    * er im Vorjahr um mindestens die Überschreitung des Abs 2 Z 2 überschritten wurde (schon ab dem
      folgenden Geschäftsjahr);
    sie dauert, bis er in zwei aufeinanderfolgenden Jahren nicht mehr überschritten wird (Z 1,
    zweiter Halbsatz: Entfall ab dem folgenden Geschäftsjahr).
    Ab 2027 werden auch die Jahre davor an den neuen Werten gemessen (§ 906 Abs 58 Satz 2). Offen
    (`none`) bleibt die Antwort, wenn eine nach altem Recht fortgeschriebene Pflicht
    (`pflichtFortgeschrieben`) etwas anderes ergäbe als diese Neuberechnung. -/
def pflicht (gjBeginn : Datum) (u : Nat → Nat) (n : Nat) : Option Bool :=
  let neu := pflichtMit (schwelleCent gjBeginn) (ueberschreitungCent gjBeginn) u n
  if neueWerte gjBeginn then
    let j := gjBeginn.jahr - 2026
    if n < j then some neu
    else if neu == pflichtFortgeschrieben u (n - j) j then some neu else none
  else some neu

/-- § 189 Abs 1 und 4: ob ein Unternehmer rechnungslegungspflichtig ist. Für Z 3 ist `pflichtZ3`
    das Ergebnis von `pflicht` im betrachteten Geschäftsjahr. -/
def rechnungslegungspflichtig (art : Art) (pflichtZ3 : Bool) : Bool :=
  match art with
  | .kapitalgesellschaft => true
  | .personengesellschaftOhneVollhafterPerson => true
  | .sonstigerUnternehmer => pflichtZ3
  | .ausgenommenNachAbs4 => false

theorem pflichtMit_unter (s d : Nat) (hd : 0 < d) (u : Nat → Nat) (h : ∀ k, u k ≤ s) (n : Nat) :
    pflichtMit s d u n = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h1 := h n
    have h2 : ¬ s + d ≤ u n := by omega
    have h3 : ¬ s < u (n - 1) := by have := h (n - 1); omega
    simp [pflichtMit, schritt, ih, h2, h3]

theorem schritt_unter (s d : Nat) (hd : 0 < d) (u : Nat → Nat) (i : Nat) (v : Bool) (h1 : u i ≤ s)
    (h2 : u (i - 1) ≤ s) (hv : i = 0 → v = false) : schritt s d u i v = false := by
  have h3 : ¬ s + d ≤ u i := by omega
  have h4 : ¬ s < u (i - 1) := by omega
  by_cases hi : i = 0
  · subst hi
    simp [schritt, h3, hv rfl]
  · have h5 : 1 ≤ i := by omega
    simp [schritt, h1, h2, h3, h4, h5]

/-- Haben Neuberechnung und fortgeschriebene Pflicht im letzten Schritt die zwei Jahre davor nicht
    über der Schwelle, ist die Antwort sicher nein. -/
theorem pflicht_nein (gj : Datum) (u : Nat → Nat) (n : Nat)
    (hneu : pflichtMit (schwelleCent gj) (ueberschreitungCent gj) u n = false)
    (hn : 1 ≤ n) (h1 : u (n - 1) ≤ schwelleCent gj) (h2 : u (n - 1 - 1) ≤ schwelleCent gj) :
    pflicht gj u n = some false := by
  have hd : 0 < ueberschreitungCent gj := by unfold ueberschreitungCent; split <;> omega
  unfold pflicht
  simp only [hneu]
  split
  · next hw =>
    split
    · rfl
    · next hj =>
      have hjahr : 2027 ≤ gj.jahr := by
        unfold neueWerte Datum.le at hw
        simp at hw
        omega
      have hs : schwelleCent ⟨2027, 1, 1⟩ = schwelleCent gj := by
        unfold schwelleCent; rw [hw]; decide
      have hu : ueberschreitungCent ⟨2027, 1, 1⟩ = ueberschreitungCent gj := by
        unfold ueberschreitungCent; rw [hw]; decide
      obtain ⟨k, hk⟩ : ∃ k, gj.jahr - 2026 = k + 1 := ⟨gj.jahr - 2027, by omega⟩
      have hfort : pflichtFortgeschrieben u (n - (k + 1)) (k + 1) = false := by
        have hi : n - (k + 1) + k = n - 1 := by omega
        rw [pflichtFortgeschrieben, hs, hu, hi]
        apply schritt_unter _ _ hd u _ _ h1 h2
        intro h0
        have hm : n - (k + 1) = 0 := by omega
        have hk0 : k = 0 := by omega
        subst hk0
        rw [hm]
        rfl
      rw [hk, hfort]
      rfl
  · rfl

/-- Nur Z 3 (Einzelunternehmer und Ähnliche): bleibt der Umsatz immer höchstens beim Schwellenwert,
    besteht nie die Pflicht. -/
theorem unter_schwelle_nie_pflicht (gj : Datum) (u : Nat → Nat) (h : ∀ k, u k ≤ schwelleCent gj) (n : Nat) :
    pflicht gj u n = some false := by
  have hd : 0 < ueberschreitungCent gj := by unfold ueberschreitungCent; split <;> omega
  have hneu := pflichtMit_unter _ _ hd u h n
  cases n with
  | zero =>
    unfold pflicht
    simp only [hneu]
    split
    · next hw =>
      have hjahr : 2027 ≤ gj.jahr := by
        unfold neueWerte Datum.le at hw
        simp at hw
        omega
      have h0 : 0 < gj.jahr - 2026 := by omega
      simp [h0]
    · rfl
  | succ n => exact pflicht_nein gj u (n + 1) hneu (by omega) (h _) (h _)

/-- § 189 Abs 2 Z 1 zweiter Halbsatz: Wurde der Schwellenwert des beurteilten Geschäftsjahres in den
    zwei Jahren davor nicht überschritten, besteht keine Pflicht, was auch immer vorher war. -/
theorem zwei_jahre_darunter_entfaellt (gj : Datum) (u : Nat → Nat) (n : Nat) (hn : 1 ≤ n)
    (h1 : u n ≤ schwelleCent gj) (h2 : u (n - 1) ≤ schwelleCent gj) : pflicht gj u (n + 1) = some false := by
  have hd : 0 < ueberschreitungCent gj := by unfold ueberschreitungCent; split <;> omega
  have h3 : ¬ schwelleCent gj + ueberschreitungCent gj ≤ u n := by omega
  have h4 : ¬ schwelleCent gj < u (n - 1) := by omega
  apply pflicht_nein gj u (n + 1) _ (by omega) (by simpa using h1) (by simpa using h2)
  simp [pflichtMit, schritt, hn, h1, h2, h3, h4]

/-- Umsatzerlöse 800 000 Euro im Geschäftsjahr 1 und sonst 100 000 Euro. -/
def einJahr : Nat → Nat := fun k => if k = 1 then 80000000 else 10000000

/-- Nur ein Jahr über der Schwelle: keine Pflicht im Jahr 2, 3 oder 4. -/
theorem ein_jahr_ueber_schwelle_kein_pflicht :
    pflicht ⟨2026, 1, 1⟩ einJahr 2 = some false ∧ pflicht ⟨2026, 1, 1⟩ einJahr 3 = some false ∧
    pflicht ⟨2026, 1, 1⟩ einJahr 4 = some false := by decide

/-- Umsatzerlöse 800 000 Euro in den Geschäftsjahren 1 und 2. -/
def zweiJahre : Nat → Nat := fun k => if k = 1 ∨ k = 2 then 80000000 else 10000000

/-- Zwei Jahre über der Schwelle (1 und 2): Die Pflicht beginnt „ab dem zweitfolgenden
    Geschäftsjahr“, also im Jahr 4. Jahr 3 ist das Pufferjahr: noch keine Pflicht. Sie endet, wenn
    zwei Jahre in Folge nicht mehr überschritten werden (Jahre 3 und 4 unter der Schwelle: keine
    Pflicht mehr im Jahr 5). -/
theorem zwei_jahre_pflicht_im_vierten :
    pflicht ⟨2026, 1, 1⟩ zweiJahre 2 = some false ∧ pflicht ⟨2026, 1, 1⟩ zweiJahre 3 = some false ∧
    pflicht ⟨2026, 1, 1⟩ zweiJahre 4 = some true ∧ pflicht ⟨2026, 1, 1⟩ zweiJahre 5 = some false := by decide

/-- Umsatzerlöse 800 000 Euro in den Geschäftsjahren 1 bis 4 und danach 100 000 Euro. -/
def langUeber : Nat → Nat := fun k => if 1 ≤ k ∧ k ≤ 4 then 80000000 else 10000000

/-- Bleibt der Umsatz über der Schwelle, gilt die Pflicht ab dem Jahr 4 durchgehend. Mit Jahr 5
    und 6 unter der Schwelle entfällt sie ab dem folgenden Jahr 7, nicht schon im Jahr 6. -/
theorem pflicht_dauer_und_entfall :
    pflicht ⟨2026, 1, 1⟩ langUeber 3 = some false ∧ pflicht ⟨2026, 1, 1⟩ langUeber 4 = some true ∧
    pflicht ⟨2026, 1, 1⟩ langUeber 5 = some true ∧ pflicht ⟨2026, 1, 1⟩ langUeber 6 = some true ∧
    pflicht ⟨2026, 1, 1⟩ langUeber 7 = some false := by decide

/-- Umsatzerlöse 1 000 000 Euro im Geschäftsjahr 1 und sonst 100 000 Euro. -/
def eineMillion : Nat → Nat := fun k => if k = 1 then 100000000 else 10000000

/-- Umsatzerlöse 999 999 Euro im Geschäftsjahr 1 und sonst 100 000 Euro. -/
def beispielKnappUnterEineMillion : Nat → Nat := fun k => if k = 1 then 99999900 else 10000000

/-- Ein Jahr mit mindestens 1 000 000 Euro (700 000 plus 300 000): die Pflicht gilt schon im
    folgenden Jahr 2 (§ 189 Abs 2 Z 2); 999 999 Euro reichen dafür nicht (auch 800 000 Euro in
    einem Jahr nicht). -/
theorem eine_million_pflicht_im_folgejahr :
    pflicht ⟨2026, 1, 1⟩ eineMillion 2 = some true ∧ pflicht ⟨2026, 1, 1⟩ beispielKnappUnterEineMillion 2 = some false ∧
    pflicht ⟨2026, 1, 1⟩ einJahr 2 = some false := by decide

/-- § 906 Abs 58 Satz 1: Die neuen Werte gelten ab Geschäftsjahren, die am 1. Jänner 2027 beginnen;
    ein am 31. Dezember 2026 begonnenes rechnet noch alt. -/
theorem neue_werte_ab_1_1_2027 :
    schwelleCent ⟨2026, 12, 31⟩ = 70000000 ∧ schwelleCent ⟨2027, 1, 1⟩ = 100000000 ∧
    ueberschreitungCent ⟨2026, 12, 31⟩ = 30000000 ∧ ueberschreitungCent ⟨2027, 1, 1⟩ = 50000000 := by decide

/-- Ab 2027: genau eine Million Euro in den zwei Jahren reicht nicht, ein Cent mehr schon (Pflicht im
    Jahr 4); ein einzelnes Jahr braucht mindestens 1 500 000 Euro. -/
theorem ab_2027_grenzen :
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 1 ∨ k = 2 then 100000000 else 10000000) 4 = some false ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 1 ∨ k = 2 then 100000001 else 10000000) 4 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 1 then 150000000 else 10000000) 2 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 1 then 149999999 else 10000000) 2 = some false := by decide

/-- **Entfall (§ 906 Abs 58 Satz 2):** Umsatz jedes Jahr 800 000 Euro: nach den alten Werten im
    Geschäftsjahr 2026 pflichtig, ab dem 1. Jänner 2027 nicht mehr. Wer 1 100 000 Euro erzielt, bleibt
    pflichtig. Jahr 0 ist 2023, Jahr 3 das Geschäftsjahr 2026, Jahr 4 das Geschäftsjahr 2027. -/
theorem entfall_2027_zwischen_den_grenzen :
    pflicht ⟨2026, 1, 1⟩ (fun _ => 80000000) 3 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 80000000) 4 = some false ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 110000000) 4 = some true := by decide

/-- Umsatzerlöse 800 000 Euro in den Jahren 2023, 2024 und 2026 und 1 100 000 Euro im Jahr 2025. -/
def beispielGemischt : Nat → Nat := fun k => if k = 2 then 110000000 else 80000000

/-- **Befund:** Die beiden Lesarten zum Übergang gehen auseinander, wenn nur 2025 über einer Million liegt
    (hier 1,1 Millionen): neu gemessen keine Pflicht 2027, fortgeschrieben Pflicht. Die Antwort ist offen. -/
theorem lesarten_2027_gehen_auseinander :
    pflichtMit 100000000 50000000 beispielGemischt 4 = false ∧ pflichtFortgeschrieben beispielGemischt 3 1 = true ∧
    pflicht ⟨2027, 1, 1⟩ beispielGemischt 4 = none := by decide

/-- **Übergang, sichere Fälle** (Jahr 0 ist 2023, Jahr 4 das Geschäftsjahr 2027): Ab 1 500 000 Euro in
    2026 oder in 2025 ist die Pflicht 2027 sicher, ein Cent darunter allein in 2025 offen; zwei Jahre
    über einer Million in 2024 und 2025 entscheiden den Fall mit 800 000 Euro in 2026 ebenfalls. -/
theorem uebergang_2027_sicher :
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 3 then 150000000 else 80000000) 4 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 2 then 150000000 else 80000000) 4 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 2 then 149999999 else 80000000) 4 = none ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 1 ∨ k = 2 then 110000000 else 80000000) 4 = some true := by decide

/-- **Befund:** Die Ungewissheit kann über 2027 hinaus fortbestehen: 1,1 Millionen nur 2025 und 2027
    lassen auch 2028 offen. Wer erst 2028 an einer Stelle steht, an der alle Jahre neu sind, fragt die
    Neuberechnung. -/
theorem uebergang_2028_offen :
    pflicht ⟨2028, 1, 1⟩ (fun k => if k = 2 ∨ k = 4 then 110000000 else 80000000) 5 = none ∧
    pflicht ⟨2028, 1, 1⟩ (fun _ => 80000000) 1 = some false := by decide

/-- **Befund:** Der einzelne Schritt an seinen Rändern (die ersten Jahre, genau am Schwellenwert) und die
    fortschreibende Gegenlesart mit den neuen Werten. -/
theorem schritt_raender :
    schritt 100000000 50000000 (fun _ => 100000001) 1 false = false ∧
    schritt 100000000 50000000 (fun k => if k = 0 then 100000000 else 100000001) 2 false = false ∧
    schritt 100000000 50000000 (fun _ => 0) 0 true = true ∧
    pflichtFortgeschrieben (fun _ => 80000000) 3 0 = true ∧
    pflichtFortgeschrieben (fun _ => 80000000) 3 1 = false ∧
    pflichtFortgeschrieben (fun k => if k = 3 then 140000000 else 0) 3 1 = false ∧
    pflichtFortgeschrieben (fun k => if k = 3 then 160000000 else 0) 3 1 = true := by decide

/-- **Befund:** Der fortgeschriebene Stand beruht auf den alten Werten: mehr als 700 000 Euro in zwei Jahren
    (Pflicht im übernächsten Jahr), oder in einem Jahr mindestens 1 000 000 Euro. -/
theorem fortschreibung_alte_werte :
    pflichtFortgeschrieben (fun k => if k = 1 ∨ k = 2 then 70000000 else 0) 4 0 = false ∧
    pflichtFortgeschrieben (fun k => if k = 1 ∨ k = 2 then 70000001 else 0) 4 0 = true ∧
    pflichtFortgeschrieben (fun k => if k = 2 then 100000000 else 0) 3 0 = true ∧
    pflichtFortgeschrieben (fun k => if k = 2 then 99999999 else 0) 3 0 = false := by decide

/-- Alle vier Arten: Kapitalgesellschaft immer, Einzelunternehmer nach Schwelle, ausgenommene nie. -/
theorem arten :
    rechnungslegungspflichtig .kapitalgesellschaft false = true ∧
    rechnungslegungspflichtig .sonstigerUnternehmer false = false ∧
    rechnungslegungspflichtig .sonstigerUnternehmer true = true ∧
    rechnungslegungspflichtig .ausgenommenNachAbs4 true = false ∧
    rechnungslegungspflichtig .personengesellschaftOhneVollhafterPerson false = true := by decide

/-! ## Größenklassen (§ 221 UGB) -/

/-- Größenklasse einer Kapitalgesellschaft. -/
inductive Klasse where
  | kleinst | klein | mittel | gross
  deriving DecidableEq, Repr

/-- Rang, zum Vergleichen. -/
def Klasse.rang : Klasse → Nat
  | .kleinst => 0 | .klein => 1 | .mittel => 2 | .gross => 3

/-- Die Merkmale an einem Abschlussstichtag. Bilanzsumme und Umsatzerlöse in Euro. -/
structure Merkmale where
  bilanzsumme : Nat
  umsatz : Nat
  arbeitnehmer : Nat
  /-- § 221 Abs 1a: Investmentunternehmen oder Beteiligungsgesellschaft. -/
  investmentOderBeteiligung : Bool := false
  /-- § 221 Abs 3 Satz 2: Unternehmen von öffentlichem Interesse (§ 189a Z 1). -/
  oeffentlichesInteresse : Bool := false
  deriving DecidableEq, Repr

/-- Anzahl der überschrittenen Merkmale bei den Schwellen `b`, `u`, `a`. -/
def ueberschritten (m : Merkmale) (b u a : Nat) : Nat :=
  (if b < m.bilanzsumme then 1 else 0) + (if u < m.umsatz then 1 else 0) +
  (if a < m.arbeitnehmer then 1 else 0)

/-- Überschrittene Merkmale gegenüber den Kleinstgrenzen (§ 221 Abs 1a, ab 2024): 450 000 Euro,
    900 000 Euro, 10 Arbeitnehmer. -/
def zaehlKleinst (m : Merkmale) : Nat := ueberschritten m 450000 900000 10

/-- Gegenüber den Grenzen kleiner Gesellschaften (§ 221 Abs 1, ab 2024): 6 250 000 Euro,
    12 500 000 Euro, 50 Arbeitnehmer. -/
def zaehlKlein (m : Merkmale) : Nat := ueberschritten m 6250000 12500000 50

/-- Gegenüber den Grenzen mittelgroßer Gesellschaften (§ 221 Abs 2, ab 2024): 25 Millionen Euro,
    50 Millionen Euro, 250 Arbeitnehmer. -/
def zaehlMittel (m : Merkmale) : Nat := ueberschritten m 25000000 50000000 250

/-- Die Entscheidung aus den Zählern: öffentliches Interesse (`o`), Investment oder Beteiligung
    (`i`) und die Zahl der überschrittenen Merkmale je Stufe. -/
def klasseAus (o i : Bool) (c0 c1 c2 : Nat) : Klasse :=
  if o = true then .gross
  else if i = false ∧ c0 ≤ 1 then .kleinst
  else if c1 ≤ 1 then .klein
  else if c2 ≤ 1 then .mittel
  else .gross

/-- § 221 Abs 1 bis 3: Größenklasse an einem Stichtag. „Mindestens zwei der drei Merkmale nicht
    überschreiten“ heißt: höchstens eines überschritten. -/
def klasse (m : Merkmale) : Klasse :=
  klasseAus m.oeffentlichesInteresse m.investmentOderBeteiligung (zaehlKleinst m) (zaehlKlein m)
    (zaehlMittel m)

theorem klasseAus_mono (o i : Bool) {a0 a1 a2 b0 b1 b2 : Nat} (k0 : a0 ≤ b0) (k1 : a1 ≤ b1)
    (k2 : a2 ≤ b2) : (klasseAus o i a0 a1 a2).rang ≤ (klasseAus o i b0 b1 b2).rang := by
  unfold klasseAus
  by_cases ho : o = true <;> by_cases hi : i = false <;> by_cases c0 : a0 ≤ 1 <;>
    by_cases d0 : b0 ≤ 1 <;> by_cases c1 : a1 ≤ 1 <;> by_cases d1 : b1 ≤ 1 <;>
    by_cases c2 : a2 ≤ 1 <;> by_cases d2 : b2 ≤ 1 <;> simp [ho, hi, c0, d0, c1, d1, c2, d2, Klasse.rang] <;> omega

theorem ueberschritten_mono {m n : Merkmale} (h1 : m.bilanzsumme ≤ n.bilanzsumme)
    (h2 : m.umsatz ≤ n.umsatz) (h3 : m.arbeitnehmer ≤ n.arbeitnehmer) (b u a : Nat) :
    ueberschritten m b u a ≤ ueberschritten n b u a := by
  unfold ueberschritten; split <;> split <;> split <;> split <;> split <;> split <;> omega

/-- Größenklassen sind monoton: Bei gleichen Kennzeichen (Investment, öffentliches Interesse) wird
    die Klasse nie kleiner, wenn Bilanzsumme, Umsatz und Arbeitnehmerzahl nicht sinken. -/
theorem klasse_monoton {m n : Merkmale} (h1 : m.bilanzsumme ≤ n.bilanzsumme)
    (h2 : m.umsatz ≤ n.umsatz) (h3 : m.arbeitnehmer ≤ n.arbeitnehmer)
    (hi : m.investmentOderBeteiligung = n.investmentOderBeteiligung)
    (ho : m.oeffentlichesInteresse = n.oeffentlichesInteresse) :
    (klasse m).rang ≤ (klasse n).rang := by
  have k0 := ueberschritten_mono h1 h2 h3 450000 900000 10
  have k1 := ueberschritten_mono h1 h2 h3 6250000 12500000 50
  have k2 := ueberschritten_mono h1 h2 h3 25000000 50000000 250
  unfold klasse zaehlKleinst zaehlKlein zaehlMittel
  rw [hi, ho]
  generalize ueberschritten m 450000 900000 10 = a0 at *
  generalize ueberschritten m 6250000 12500000 50 = a1 at *
  generalize ueberschritten m 25000000 50000000 250 = a2 at *
  generalize ueberschritten n 450000 900000 10 = b0 at *
  generalize ueberschritten n 6250000 12500000 50 = b1 at *
  generalize ueberschritten n 25000000 50000000 250 = b2 at *
  exact klasseAus_mono _ _ k0 k1 k2

/-- Kleine GmbH: 2 Millionen Euro Bilanzsumme, 3 Millionen Euro Umsatz, 20 Arbeitnehmer. -/
theorem beispiel_klein :
    klasse { bilanzsumme := 2000000, umsatz := 3000000, arbeitnehmer := 20 } = .klein := by decide

/-- Klein statt kleinst: Umsatz 800 000 Euro (unter 900 000), aber Bilanzsumme 500 000 Euro und 12
    Arbeitnehmer überschreiten zwei Merkmale der Kleinstgrenzen. -/
theorem beispiel_klein_statt_kleinst :
    klasse { bilanzsumme := 500000, umsatz := 800000, arbeitnehmer := 12 } = .klein := by decide

/-- Seit 2024 liegt die Umsatzgrenze der Kleinstkapitalgesellschaft bei 900 000 Euro: 800 000 Euro
    Umsatz mit Bilanzsumme und Arbeitnehmerzahl unter den Grenzen bleibt kleinst, 900 001 Euro
    Umsatz überschreitet nur ein Merkmal und genügt daher noch, mit zwei überschrittenen Merkmalen
    ist die Gesellschaft klein. -/
theorem kleinst_umsatz_grenze_900000 :
    klasse { bilanzsumme := 300000, umsatz := 800000, arbeitnehmer := 5 } = .kleinst ∧
    klasse { bilanzsumme := 300000, umsatz := 900001, arbeitnehmer := 5 } = .kleinst ∧
    klasse { bilanzsumme := 300000, umsatz := 900001, arbeitnehmer := 11 } = .klein := by decide

/-- Kleinstkapitalgesellschaft: unter allen drei Grenzen; mit Beteiligungsgesellschaft nur klein. -/
theorem beispiel_kleinst :
    klasse { bilanzsumme := 300000, umsatz := 500000, arbeitnehmer := 5 } = .kleinst ∧
    klasse { bilanzsumme := 300000, umsatz := 500000, arbeitnehmer := 5,
             investmentOderBeteiligung := true } = .klein := by decide

/-- Mittelgroß und groß; Unternehmen von öffentlichem Interesse sind stets groß. -/
theorem beispiel_mittel_gross :
    klasse { bilanzsumme := 10000000, umsatz := 20000000, arbeitnehmer := 100 } = .mittel ∧
    klasse { bilanzsumme := 30000000, umsatz := 60000000, arbeitnehmer := 300 } = .gross ∧
    klasse { bilanzsumme := 1, umsatz := 1, arbeitnehmer := 1, oeffentlichesInteresse := true } = .gross := by
  decide

/-- § 221 Abs 4 Satz 1: Die wirksame Klasse ändert sich nur, wenn die Klassen an zwei
    aufeinanderfolgenden Stichtagen beide über (oder beide unter) der bisherigen liegen; dann gilt
    die niedrigere der beiden höheren (bzw. die höhere der beiden niedrigeren). -/
def wirksam (bisher k1 k2 : Klasse) : Klasse :=
  if bisher.rang < k1.rang ∧ bisher.rang < k2.rang then
    (if k1.rang ≤ k2.rang then k1 else k2)
  else if k1.rang < bisher.rang ∧ k2.rang < bisher.rang then
    (if k1.rang ≤ k2.rang then k2 else k1)
  else bisher

/-- Ein einzelnes Ausreißerjahr ändert die wirksame Klasse nicht. -/
theorem ausreisser_aendert_nichts (bisher k : Klasse) : wirksam bisher bisher k = bisher := by
  unfold wirksam; split <;> simp_all <;> split <;> simp_all <;> omega

/-- Zwei Jahre mittelgroß bei bisher klein: wirksam mittelgroß; ein Jahr nicht. -/
theorem zwei_jahre_wechsel :
    wirksam .klein .mittel .mittel = .mittel ∧ wirksam .klein .mittel .klein = .klein ∧
    wirksam .mittel .klein .klein = .klein ∧ wirksam .klein .mittel .gross = .mittel := by decide

end AustrianLawLean.UGB.Rechnungslegung

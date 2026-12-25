import AustrianLawLean.FLAG.Kalender
import AustrianLawLean.FLAG.Studienzeit

/-!
# Familienbeihilfe über 24 hinaus und bei Erwerbsunfähigkeit (§ 2 Abs 1 lit c, g, i, j und k FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. FLAG 1967 § 2 (`NOR40280887`, Gesetzesnummer 10008220).

Zitate:
* **§ 2 Abs 1 lit c:** „für volljährige Kinder, die wegen einer vor Vollendung des 21. Lebensjahres oder während einer späteren
  Berufsausbildung, jedoch spätestens vor Vollendung des 25. Lebensjahres, eingetretenen körperlichen oder geistigen Behinderung
  voraussichtlich dauernd außerstande sind, sich selbst den Unterhalt zu verschaffen“
* **§ 2 Abs 1 lit g:** „für volljährige Kinder, die in dem Monat, in dem sie das 24. Lebensjahr vollenden, den Präsenz- oder
  Ausbildungsdienst oder Zivildienst leisten oder davor geleistet haben, bis längstens zur Vollendung des 25. Lebensjahres, sofern sie
  nach Ableistung des Präsenz- oder Ausbildungsdienstes oder Zivildienstes für einen Beruf ausgebildet oder in einem erlernten Beruf in
  einer Fachschule fortgebildet werden, wenn ihnen durch den Schulbesuch die Ausübung ihres Berufes nicht möglich ist“
* **§ 2 Abs 1 lit g letzter Satz:** „Diese Regelung findet in Bezug auf jene Kinder keine Anwendung, für die vor Vollendung des
  24. Lebensjahres Familienbeihilfe nach lit. l gewährt wurde und die nach § 12c des Zivildienstgesetzes nicht zum Antritt des
  ordentlichen Zivildienstes herangezogen werden“
* **§ 2 Abs 1 lit i:** „für volljährige Kinder, die sich in dem Monat, in dem sie das 24. Lebensjahr vollenden, in Berufsausbildung
  befinden und die vor Vollendung des 24. Lebensjahres ein Kind geboren haben oder an dem Tag, an dem sie das 24. Lebensjahr
  vollenden, schwanger sind, bis längstens zur Vollendung des 25. Lebensjahres“
* **§ 2 Abs 1 lit j:** „für volljährige Kinder, die das 24. Lebensjahr vollendet haben bis zur Vollendung des 25. Lebensjahres, bis
  längstens zum erstmöglichen Abschluss eines Studiums, wenn sie aa) bis zu dem Kalenderjahr, in dem sie das 19. Lebensjahr vollendet
  haben, dieses Studium begonnen haben, und bb) die gesetzliche Studiendauer dieses Studiums bis zum erstmöglichen Studienabschluss
  zehn oder mehr Semester beträgt, und cc) die gesetzliche Studiendauer dieses Studiums nicht überschritten wird“
* **§ 2 Abs 1 lit k:** „für volljährige Kinder, die das 24. Lebensjahr vollendet haben bis zur Vollendung des 25. Lebensjahres, und
  die sich in Berufsausbildung befinden, wenn sie vor Vollendung des 24. Lebensjahres einmalig in der Dauer von acht bis zwölf Monaten
  eine freiwillige praktische Hilfstätigkeit bei einer von einem gemeinnützigen Träger der freien Wohlfahrtspflege zugewiesenen
  Einsatzstelle im Inland ausgeübt haben“
* **§ 2 Abs 1 lit g, i und k, Studierende:** „jedoch nur im Rahmen der in § 2 Abs. 1 lit. b vorgesehenen Studiendauer“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Alle Funktionen geben vor dem 1. Juni 2022 `none`. Die Buchstaben g, i, j und k galten in ihrer heutigen Altersstufe ab dem 1. Juli
2011 (§ 55 Abs 17 lit g), lit g bekam den letzten Satz erst später (in der Fassung am 1. September 2012 fehlt er, `NOR40136851`);
das Modell setzt für alle Module dieses Pakets einheitlich den 1. Juni 2022 (§ 55 Abs 52, Fassung der lit d), ab dem es die
Buchstaben unverändert gelesen hat. Die Verlängerung wegen COVID-19 (§ 2 Abs 9) rechnet das Modell nicht: Kommt sie in Betracht und
ist die Altersgrenze überschritten, ist das Ergebnis bei lit g, i und j bis zwölf Monate danach `offen` (§ 2 Abs 9 verlängert um
höchstens sechs Monate oder um ein Semester bzw. Ausbildungsjahr), später `nein`; bei lit j ebenso `offen`, wenn die Studiendauer
überschritten ist (§ 2 Abs 9 lit b). Lit c und k nennt § 2 Abs 9 nicht.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FamLAG 1967 §2 Abs1 litg" --gericht Vwgh` (15 Treffer), `… liti` (4), `… litj` (6),
`… litc` (25, je 10 gezeigt), `… litk` (4).
* **VwGH Ra 2022/16/0044, 18. 10. 2022** (`ECLI:AT:VWGH:2022:RA2022160044.L01`): Nach dem Rechtssatz kann lit g »die Voraussetzung,
  wonach sich das Kind bei Vollendung des 24. Lebensjahres in Berufsausbildung befinden müsse, nicht entnommen werden.«
* **VwGH Ra 2021/16/0052, 18. 10. 2022** (`ECLI:AT:VWGH:2022:RA2021160052.L02`): Während des Dienstes besteht kein Anspruch.
* **VwGH Ro 2023/16/0020, 1. 2. 2024** (`ECLI:AT:VWGH:2024:RO2023160020.J03`): Ein Masterstudium ist gegenüber dem Bachelorstudium
  ein eigenständiges Studium; die zehn Semester der lit j zählen für dieses Studium.
* **VwGH Ra 2023/16/0077, 28. 8. 2025** (`ECLI:AT:VWGH:2025:RA2023160077.L02`): Bei lit c ist der Zeitpunkt maßgeblich, zu dem die
  Behinderung eintritt, die die Erwerbsunfähigkeit bewirkt, nicht der Beginn der Krankheit. Nach dem Rechtssatz L01 (Stammrechtssatz
  zu § 6 Abs 2 lit d) sind Behörde und Bundesfinanzgericht an die Gutachten gebunden »und dürfen diese nur insoweit prüfen, ob sie
  schlüssig und vollständig sind und im Falle mehrerer Gutachten nicht einander widersprechen«.

* **VwGH Ra 2018/16/0105, 30. 1. 2020** (`ECLI:AT:VWGH:2020:RA2018160105.L01`): Die »gesetzliche Studiendauer« der lit j meint nach
  dem Rechtssatz »nicht die in § 2 Abs. 1 lit. b FLAG 1967 vorgesehene Studiendauer (einschließlich der dort normierten Toleranz- und
  Verlängerungssemester)«. Bei lit k (wie bei g und i) zählt dagegen die Studiendauer der lit b.

## Lesarten

* „Vollendung“ eines Lebensjahres: Parameter `r` (`FLAG.Kalender.Vollendung`). „vor Vollendung“ heißt: vor dem Vollendungstag.
* Die Verlängerungen wirken, wie die Altersgrenzen, bis zum Ablauf des Monats der Vollendung des 25. Lebensjahres (§ 10 Abs 2).
* Ob die Buchstaben g, i und k auch den Leistungsnachweis der lit b verlangen, sagt ihr Wortlaut nicht; er steht in der Eingabe
  `berufsausbildung`, die der Aufrufer entscheidet.

* Lit i sagt nicht, ob die Berufsausbildung nach dem Monat der Vollendung des 24. Lebensjahres andauern muss: Ist sie im
  abgefragten Monat beendet, ist das Ergebnis `offen`.
* Lit i: Ein am Vollendungstag geborenes Kind zählt (die Mutter war an diesem Tag schwanger).

## Befunde

* **Kein Ausbildungserfordernis bei 24 nach Zivildienst (`litG_ohne_ausbildung_bei_24`):** lit i verlangt Berufsausbildung im Monat
  der Vollendung des 24. Lebensjahres, lit g nicht.
* **Ein Studium mit weniger als zehn Semestern verlängert nach lit j nie (`litJ_kurzes_studium`).**

## Nicht modelliert

* Die Verlängerung wegen COVID-19 (§ 2 Abs 9), Verfahren und Bescheinigung (§ 8 Abs 6, `FLAG/Ausschluss.lean` prüft die
  erhebliche Behinderung), die Anspruchsberechtigung des Elternteils (§ 2 Abs 2, `FLAG/Familienbeihilfe.lean`).
* § 6 (Vollwaisen): § 6 Abs 2 regelt die Ansprüche volljähriger Vollwaisen mit eigenen Buchstaben.
* Lit d und e (`FLAG/Ueberbrueckung.lean`), lit b und h (`FLAG/Familienbeihilfe.lean`, `FLAG/Studienzeit.lean`), lit l
  (`FLAG/Freiwilligendienst.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 lit c, g, i, j, k FLAG 1967: Verlängerung bis 25 (Dienst, Kind, langes Studium, Hilfstätigkeit), Erwerbsunfähigkeit | `litG_ohne_ausbildung_bei_24`, `toleranzsemester_hilft_nicht_bei_litJ`, `litJ_kurzes_studium`, `mitAltersgrenze_nie_ja`

namespace AustrianLawLean.FLAG.Verlaengerung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FLAG.Kalender

/-- Beginn der in diesem Paket modellierten Fassung (1. Juni 2022, siehe Geltungsbeginn). -/
def abFassung : Datum := ⟨2022, 6, 1⟩

/-- Gemeinsame Angaben: Lesart der Vollendung, Geburtsdatum, abgefragter Tag (sein Kalendermonat zählt) und ob eine
    COVID-19-Verlängerung (§ 2 Abs 9) in Betracht kommt. -/
structure Lage where
  r : Vollendung
  geb : Datum
  stichtag : Datum
  covidMoeglich : Bool

/-- Der abgefragte Kalendermonat. -/
def Lage.monat (l : Lage) : Nat := monatVon l.stichtag

/-- § 10 Abs 2: Ist das Kind im abgefragten Monat noch nicht über die Vollendung des `n`-ten Lebensjahres hinaus? -/
def Lage.bis (l : Lage) (n : Nat) : Bool := altersgrenzeImMonat l.r l.geb n l.monat

/-- Hat das Kind das `n`-te Lebensjahr spätestens im abgefragten Monat vollendet? -/
def Lage.ab (l : Lage) (n : Nat) : Bool := decide (vollendungsmonat l.r l.geb n ≤ l.monat)

/-- Ergebnis eines Verlängerungstatbestands mit Altersdeckel `grenze`: `none` vor dem 1. Juni 2022; nach Vollendung dieses Lebensjahres
    `nein`, außer § 2 Abs 9 kommt in Betracht und seit der Vollendung sind höchstens zwölf Monate vergangen (`offen`); sonst die Wertung
    der übrigen Voraussetzungen. -/
def mitAltersgrenze (l : Lage) (grenze : Nat) (w : Wertung) : Option Wertung :=
  if l.stichtag.lt abFassung then none
  else if l.bis grenze then some w
  else some (if l.covidMoeglich && l.bis (grenze + 1) && w != .nein then .offen else .nein)

/-- Die Voraussetzung der lit b für Studierende bei lit g, i und k; für andere Ausbildungen entfällt sie. -/
def studiendauer (studium : Bool) (inStudiendauer : Wertung) : Wertung := if studium then inStudiendauer else .ja

/-! ## lit g: Präsenz-, Ausbildungs- oder Zivildienst -/

/-- Angaben zu lit g. `dienstBeginn = none`: nie ein solcher Dienst. -/
structure Dienstfall where
  dienstBeginn : Option Datum
  imDienst : Bool
  /-- Die Person wird im abgefragten Monat nach dem Dienst für einen Beruf ausgebildet; eine abgebrochene Ausbildung zählt nicht. -/
  inAusbildungImMonatNachDienst : Wertung
  studium : Bool
  inStudiendauer : Wertung
  litLBezogenVor24 : Bool
  nichtZumZivildienstNach12c : Bool

/-- § 2 Abs 1 lit g FLAG: Dienst im Monat der Vollendung des 24. Lebensjahres oder davor, im abgefragten Monat nicht im Dienst,
    Berufsausbildung nach dem Dienst, bei Studierenden in der Studiendauer; nicht für Kinder mit lit-l-Bezug vor 24, die nach § 12c ZDG
    nicht zum Zivildienst herangezogen werden. Vor Vollendung des 24. Lebensjahres sagt lit g nichts, dann gilt lit b.
    `nein` heißt nur ‚aus diesem Buchstaben nicht‘. -/
def litG (l : Lage) (f : Dienstfall) : Option Wertung :=
  let vorher := match f.dienstBeginn with
    | none => false
    | some d => decide (monatVon d ≤ vollendungsmonat l.r l.geb 24)
  if !vorher || f.imDienst || !l.ab 24 || (f.litLBezogenVor24 && f.nichtZumZivildienstNach12c) then
    mitAltersgrenze l 25 .nein
  else mitAltersgrenze l 25 (f.inAusbildungImMonatNachDienst.und (studiendauer f.studium f.inStudiendauer))

/-! ## lit i: Kind oder Schwangerschaft -/

structure Elternfall where
  inBerufsausbildungIm24Monat : Wertung
  /-- Geburt eines Kindes, das die Person selbst geboren hat („ein Kind geboren haben“); eine Vaterschaft zählt nicht. -/
  selbstGeborenAm : Option Datum
  schwangerAm24Geburtstag : Bool
  /-- Ist die Berufsausbildung im abgefragten Monat noch im Gang? Sagt lit i nichts dazu: `false` gibt `offen`. -/
  inAusbildungImMonat : Bool
  studium : Bool
  inStudiendauer : Wertung

/-- § 2 Abs 1 lit i FLAG: Berufsausbildung im Monat der Vollendung des 24. Lebensjahres, Kind bis zum Vollendungstag geboren oder an
    diesem Tag schwanger; bei Studierenden in der Studiendauer. `nein` heißt nur ‚aus diesem Buchstaben nicht‘. -/
def litI (l : Lage) (f : Elternfall) : Option Wertung :=
  let kind := f.schwangerAm24Geburtstag || (match f.selbstGeborenAm with
    | none => false
    | some d => d.le (vollendungstag l.r l.geb 24))
  if !kind || !l.ab 24 then mitAltersgrenze l 25 .nein
  else
    let w := f.inBerufsausbildungIm24Monat.und (studiendauer f.studium f.inStudiendauer)
    mitAltersgrenze l 25 (if f.inAusbildungImMonat then w else w.und .offen)

/-! ## lit j: Studium mit zehn oder mehr Semestern -/

structure Langstudium where
  beginnJahr : Nat
  gesetzlicheSemester : Nat
  dauerUeberschritten : Bool
  erstmoeglicherAbschluss : Datum
  /-- Wird dieses Studium im abgefragten Monat betrieben? -/
  studiertImMonat : Wertung

/-- § 2 Abs 1 lit j sublit aa bis cc FLAG: nach Vollendung des 24. Lebensjahres bis zur Vollendung des 25., längstens bis zum Monat
    des erstmöglichen Abschlusses; Studienbeginn spätestens in dem Kalenderjahr, in dem das 19. Lebensjahr vollendet wurde. Ist die
    Studiendauer überschritten und kommt § 2 Abs 9 lit b in Betracht (ein weiteres Semester), ist das Ergebnis `offen`.
    `nein` heißt nur ‚aus diesem Buchstaben nicht‘. -/
def litJ (l : Lage) (f : Langstudium) : Option Wertung :=
  let inDerDauer := if !f.dauerUeberschritten && decide (l.monat ≤ monatVon f.erstmoeglicherAbschluss) then Wertung.ja
    else if l.covidMoeglich then .offen else .nein
  mitAltersgrenze l 25 ((Wertung.ofBool (l.ab 24 && decide (f.beginnJahr ≤ (vollendungstag l.r l.geb 19).jahr) &&
    decide (10 ≤ f.gesetzlicheSemester))).und (inDerDauer.und f.studiertImMonat))

/-! ## lit k: freiwillige praktische Hilfstätigkeit -/

structure Hilfsfall where
  dauerMonate : Nat
  ende : Datum
  einmalig : Bool
  gemeinnuetzigeEinsatzstelleImInland : Bool
  /-- Die Person wird im abgefragten Monat nach der Hilfstätigkeit für einen Beruf ausgebildet. -/
  inBerufsausbildung : Wertung
  studium : Bool
  inStudiendauer : Wertung

/-- § 2 Abs 1 lit k FLAG: einmalig acht bis zwölf Monate vor Vollendung des 24. Lebensjahres beendet, gemeinnützige Einsatzstelle im
    Inland, danach in Berufsausbildung; bei Studierenden in der Studiendauer. § 2 Abs 9 nennt lit k nicht.
    `nein` heißt nur ‚aus diesem Buchstaben nicht‘. -/
def litK (l : Lage) (f : Hilfsfall) : Option Wertung :=
  if !(f.einmalig && f.gemeinnuetzigeEinsatzstelleImInland && decide (8 ≤ f.dauerMonate) && decide (f.dauerMonate ≤ 12) &&
      f.ende.lt (vollendungstag l.r l.geb 24) && l.ab 24) then mitAltersgrenze { l with covidMoeglich := false } 25 .nein
  else mitAltersgrenze { l with covidMoeglich := false } 25
    (f.inBerufsausbildung.und (studiendauer f.studium f.inStudiendauer))

/-! ## lit c: dauernd außerstande, sich selbst den Unterhalt zu verschaffen -/

structure Erwerbsunfaehigkeit where
  /-- Eintritt der Behinderung, die die Erwerbsunfähigkeit bewirkt (VwGH Ra 2023/16/0077). -/
  eintritt : Datum
  waehrendBerufsausbildung : Bool
  dauerndAusserstande : Wertung

/-- § 2 Abs 1 lit c FLAG: Behinderung vor Vollendung des 21. Lebensjahres oder während einer späteren Berufsausbildung vor
    Vollendung des 25. eingetreten. -/
def rechtzeitig (r : Vollendung) (geb : Datum) (f : Erwerbsunfaehigkeit) : Bool :=
  f.eintritt.lt (vollendungstag r geb 21) ||
    (f.waehrendBerufsausbildung && f.eintritt.lt (vollendungstag r geb 25))

/-- § 2 Abs 1 lit c FLAG für volljährige Kinder (ab dem Monat der Vollendung des 18.). Keine obere Altersgrenze. -/
def litC (l : Lage) (f : Erwerbsunfaehigkeit) : Option Wertung :=
  if l.stichtag.lt abFassung then none
  else if l.ab 18 && rechtzeitig l.r l.geb f then some f.dauerndAusserstande
  else some .nein

/-! ## Sätze -/

/-- **Satz (gemeinsamer Deckel):** Nach Vollendung des Deckels gibt `mitAltersgrenze`, über das lit g, i, j und k rechnen, für keine
    Wertung der übrigen Voraussetzungen `ja`. -/
theorem mitAltersgrenze_nie_ja (l : Lage) (n : Nat) (w : Wertung) (h : l.bis n = false) :
    mitAltersgrenze l n w ≠ some .ja := by
  unfold mitAltersgrenze
  split
  · simp
  · rw [ite_eq_right (by simp [h])]
    split <;> simp

/-- **Befund:** lit g fragt nur nach der Ausbildung nach dem Dienst, nicht nach einer Ausbildung im Monat der Vollendung des
    24. Lebensjahres; lit i verlangt diese. Beispiel: geboren 15. März 2002, Zivildienst ab 1. Oktober 2024, Studium im November 2026;
    eine Tochter mit demselben Geburtstag, die im Jänner 2024 selbst ein Kind geboren hat, aber im Monat der
    Vollendung ihres 24. Lebensjahres nicht in Ausbildung war, hat aus lit i nichts. -/
theorem litG_ohne_ausbildung_bei_24 :
    litG ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 2⟩, false⟩
      ⟨some ⟨2024, 10, 1⟩, false, .ja, true, .ja, false, false⟩ = some .ja ∧
    litI ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 2⟩, false⟩ ⟨.nein, some ⟨2024, 1, 1⟩, false, true, true, .ja⟩ = some .nein := by
  decide

/-- **Satz:** Ein Studium mit weniger als zehn gesetzlichen Semestern verlängert nach lit j in keinem Monat, für jede Angabe zum
    Beginn und Abschluss (es ergibt sich nie `ja`). -/
theorem litJ_kurzes_studium (l : Lage) (f : Langstudium) (h : f.gesetzlicheSemester < 10) : litJ l f ≠ some .ja := by
  have h' : decide (10 ≤ f.gesetzlicheSemester) = false := by simp; omega
  have hu (w : Wertung) : Wertung.nein.und w = .nein := by cases w <;> rfl
  unfold litJ mitAltersgrenze
  simp only [h', Bool.and_false, Wertung.ofBool, hu]
  split
  · simp
  · split
    · simp
    · split <;> simp

open AustrianLawLean.FLAG.Studienzeit in
/-- **Rechtsprechungssatz (VwGH Ra 2018/16/0105):** Eine Studentin ein Semester über der Zeit ist nach lit b noch in der Studiendauer
    (lit k gibt `ja`), aber über der gesetzlichen Studiendauer der lit j (`nein`). -/
theorem toleranzsemester_hilft_nicht_bei_litJ :
    let l : Lage := ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩
    let lauf : Studienlauf := ⟨1, false, [], [], false, 0, 0⟩
    litK l ⟨10, ⟨2025, 6, 30⟩, true, true, .ja, true, studienzeit lauf⟩ = some .ja ∧
    litJ l ⟨2021, 12, decide (0 < lauf.ueberschreitung), ⟨2027, 1, 31⟩, .ja⟩ = some .nein := by
  decide

/-- Beispiele zu lit g und i an den Grenzen: Geboren am 15. März 2002 (24 im März 2026). Verlängerung im März 2027 noch, im April 2027
    nicht mehr; Dienstbeginn im April 2026 (nach dem Monat der Vollendung) zählt nicht; während des Dienstes nicht; lit l vor 24 und
    § 12c ZDG schließt aus; Kind am Vollendungstag geboren zählt (Lesart), am Tag danach nicht; schwanger am 24. Geburtstag zählt. -/
example :
    let l (s : Datum) : Lage := ⟨.amGeburtstag, ⟨2002, 3, 15⟩, s, false⟩
    let g : Dienstfall := ⟨some ⟨2025, 1, 1⟩, false, .ja, false, .nein, false, false⟩
    litG (l ⟨2027, 3, 31⟩) g = some .ja ∧ litG (l ⟨2027, 4, 1⟩) g = some .nein ∧
    litG (l ⟨2026, 12, 1⟩) { g with dienstBeginn := some ⟨2026, 4, 1⟩ } = some .nein ∧
    litG (l ⟨2026, 12, 1⟩) { g with dienstBeginn := some ⟨2026, 3, 31⟩ } = some .ja ∧
    litG (l ⟨2026, 12, 1⟩) { g with imDienst := true } = some .nein ∧
    litG (l ⟨2026, 12, 1⟩) { g with litLBezogenVor24 := true, nichtZumZivildienstNach12c := true } = some .nein ∧
    litG (l ⟨2026, 12, 1⟩) { g with litLBezogenVor24 := true } = some .ja ∧
    litG (l ⟨2026, 12, 1⟩) { g with studium := true, inStudiendauer := .nein } = some .nein ∧
    litG (l ⟨2026, 12, 1⟩) { g with studium := true, inStudiendauer := .offen } = some .offen ∧
    litI (l ⟨2026, 12, 1⟩) ⟨.ja, some ⟨2026, 3, 16⟩, false, true, false, .nein⟩ = some .nein ∧
    litI (l ⟨2026, 12, 1⟩) ⟨.ja, some ⟨2026, 3, 15⟩, false, true, false, .nein⟩ = some .ja ∧
    litI (l ⟨2026, 12, 1⟩) ⟨.ja, none, true, true, false, .nein⟩ = some .ja ∧
    litI (l ⟨2026, 12, 1⟩) ⟨.ja, none, true, false, false, .nein⟩ = some .offen ∧
    litI (l ⟨2027, 4, 1⟩) ⟨.ja, none, true, true, false, .nein⟩ = some .nein ∧
    litG (l ⟨2022, 5, 31⟩) g = none ∧
    litG { l ⟨2027, 4, 1⟩ with covidMoeglich := true } g = some .offen ∧
    litG { l ⟨2028, 3, 31⟩ with covidMoeglich := true } g = some .offen ∧
    litG { l ⟨2028, 4, 1⟩ with covidMoeglich := true } g = some .nein := by
  decide

/-- Beispiele zu lit j, k und c: Medizin (12 Semester) ab 2021, geboren 15. März 2002 (19 im Jahr 2021): Verlängerung; ab 2022 nicht;
    neun Semester nicht; nach dem Abschlussmonat nicht. Hilfstätigkeit acht und zwölf Monate zählt, sieben und dreizehn nicht.
    Behinderung mit 20 ohne Ausbildung zählt, mit 22 nur in einer Ausbildung, mit 25 nie. -/
example :
    let l : Lage := ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩
    let j : Langstudium := ⟨2021, 12, false, ⟨2027, 1, 31⟩, .ja⟩
    let k : Hilfsfall := ⟨8, ⟨2025, 6, 30⟩, true, true, .ja, false, .nein⟩
    litJ l j = some .ja ∧ litJ l { j with beginnJahr := 2022 } = some .nein ∧
    litJ l { j with gesetzlicheSemester := 10 } = some .ja ∧ litJ l { j with gesetzlicheSemester := 9 } = some .nein ∧
    litJ l { j with erstmoeglicherAbschluss := ⟨2026, 11, 30⟩ } = some .nein ∧
    litJ l { j with dauerUeberschritten := true } = some .nein ∧
    litJ { l with covidMoeglich := true } { j with dauerUeberschritten := true } = some .offen ∧
    litJ { l with covidMoeglich := true } j = some .ja ∧
    litK l k = some .ja ∧ litK l { k with dauerMonate := 12 } = some .ja ∧ litK l { k with dauerMonate := 7 } = some .nein ∧
    litK l { k with dauerMonate := 13 } = some .nein ∧ litK l { k with ende := ⟨2026, 3, 15⟩ } = some .nein ∧
    litK l { k with einmalig := false } = some .nein ∧
    litK ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2027, 4, 1⟩, true⟩ k = some .nein ∧
    litJ l { j with studiertImMonat := .nein } = some .nein ∧
    litC l ⟨⟨2022, 3, 14⟩, false, .ja⟩ = some .ja ∧ litC l ⟨⟨2023, 3, 15⟩, false, .ja⟩ = some .nein ∧
    litC l ⟨⟨2023, 3, 14⟩, false, .ja⟩ = some .ja ∧ litC l ⟨⟨2024, 1, 1⟩, false, .ja⟩ = some .nein ∧
    litC l ⟨⟨2024, 1, 1⟩, true, .ja⟩ = some .ja ∧ litC l ⟨⟨2027, 3, 15⟩, true, .ja⟩ = some .nein ∧
    litC l ⟨⟨2022, 3, 14⟩, false, .offen⟩ = some .offen := by
  decide

/-- Beispiel zur Geburt am Monatsersten und -zweiten (geboren 1. bzw. 2. März 2002, lit g im März 2027): Nach der Gegenlesart
    `mitAblaufVortag` ist das 25. Lebensjahr beim Ersten schon im Februar vollendet, beim Zweiten nicht. -/
example :
    let g : Dienstfall := ⟨some ⟨2025, 1, 1⟩, false, .ja, false, .nein, false, false⟩
    litG ⟨.amGeburtstag, ⟨2002, 3, 1⟩, ⟨2027, 3, 1⟩, false⟩ g = some .ja ∧
    litG ⟨.mitAblaufVortag, ⟨2002, 3, 1⟩, ⟨2027, 3, 1⟩, false⟩ g = some .nein ∧
    litG ⟨.mitAblaufVortag, ⟨2002, 3, 2⟩, ⟨2027, 3, 1⟩, false⟩ g = some .ja := by
  decide

end AustrianLawLean.FLAG.Verlaengerung

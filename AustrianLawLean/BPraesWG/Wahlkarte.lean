import AustrianLawLean.BPraesWG.Ergebnis
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bundespräsidentenwahl: Wahlkarte (§ 5a Abs 1, 2, 4, 7, 8, 10, 13 und 15 BPräsWG)

Fassung: RIS, § 5a (`NOR40250958`) des Bundespräsidentenwahlgesetzes 1971 (Gesetzesnummer 10000494), abgerufen
am 25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine
Rechtsauskunft. Siehe README.

§ 5a Abs 1: Wahlberechtigte, die voraussichtlich am Wahltag verhindert sein werden, ihre Stimme vor der
zuständigen Wahlbehörde abzugeben, „haben Anspruch auf Ausstellung einer Wahlkarte.“

§ 5a Abs 2: Anspruch haben ferner Personen, denen der Besuch des Wahllokals infolge einer Einschränkung der
Mobilität oder wegen ihrer Unterbringung unmöglich ist, die eine besondere Wahlbehörde in Anspruch nehmen wollen,
„sofern nicht die Ausübung des Wahlrechts gemäß den §§ 72 oder 74 NRWO in Betracht kommt“.

§ 5a Abs 4: „Die Ausstellung der Wahlkarte ist bei der Gemeinde, von der der Wahlberechtigte in das
Wählerverzeichnis eingetragen wurde, beginnend mit dem Tag der Wahlausschreibung schriftlich oder mündlich unter
Angabe des Grundes gemäß Abs. 1 durch den Wahlberechtigten zu beantragen. Eine telefonische Beantragung ist nicht
zulässig. Rechtshandlungen eines Vertreters für einen Wahlberechtigten, insbesondere eines
Erwachsenenvertreters, im Zusammenhang mit der Beantragung der Ausstellung einer Wahlkarte sind nicht zulässig.
Der Antrag muss spätestens am vierten Tag vor dem Wahltag bei der zuständigen Behörde einlangen. Mündlich kann der
Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, gestellt werden. Ebenfalls bis zum
letztgenannten Zeitpunkt kann ein Antrag schriftlich gestellt werden, wenn eine persönliche Übergabe der
Wahlkarte an eine vom Antragsteller bevollmächtigte Person möglich ist.“

§ 5a Abs 7: „Sofern die Bundeswahlbehörde die Namen von mehr als zwei Wahlwerbern veröffentlicht hat (§ 9) und der
Antrag von einem im Ausland lebenden Wahlberechtigten stammt oder ein entsprechendes Begehren enthält, ist darüber
hinaus eine Wahlkarte für den zweiten Wahlgang samt amtlichen Stimmzettel gemäß § 11 Abs. 3 und einem Wahlkuvert
(§ 10b Abs. 2) auszufolgen.“

§ 5a Abs 8 Z 2 und 4: Bei Personen mit Behandlungs- oder Pflegebedarf in den Einrichtungen des § 72 Abs 1 NRWO
ist die Wahlkarte bei postalischer Versendung „mittels eingeschriebener Briefsendung ausschließlich an den
Empfänger selbst zu richten“. Bei anderen ist sie eingeschrieben zu versenden, „es sei denn, die Wahlkarte wurde
mündlich beantragt oder der elektronisch eingebrachte Antrag war mit einer qualifizierten elektronischen Signatur
versehen oder die amtswegige Ausstellung der Wahlkarte erfolgte aufgrund eines Antrags gemäß § 3 Abs. 6 oder § 11
Abs. 4 WEviG.“

§ 5a Abs 10: „Duplikate für abhanden gekommene Wahlkarten dürfen von der Gemeinde nicht ausgefolgt werden.
Unbrauchbar gewordene Wahlkarten, die noch nicht zugeklebt und bei denen die eidesstattliche Erklärung noch nicht
unterschrieben wurde, können an die Gemeinde retourniert werden. In diesem Fall kann die Gemeinde nach Erhalt der
Wahlkarte ein Duplikat ausstellen.“

§ 5a Abs 13 Satz 2: „Bis zum neunundzwanzigsten Tag nach dem jeweiligen Wahltag“ erteilen die Gemeinden
Wahlberechtigten Auskunft, ob für sie eine Wahlkarte ausgestellt wurde. § 5a Abs 15: Die Vermerke sind zu
löschen, „wenn das Ergebnis der Wahl unanfechtbar feststeht, frühestens jedoch am dreißigsten Tag nach dem
Wahltag.“

Die Tage vor dem Wahltag werden rückwärts ohne Verschiebung gezählt: § 24 Abs 1 BPräsWG wendet § 123 NRWO an,
nach dessen Abs 1 Sonn- und Feiertage Beginn und Lauf einer Frist nicht behindern.

## Geltungsbeginn

§ 28 Abs 16 BPräsWG (`NOR40256589`): § 5a Abs 2, 4, 6 bis 8 und 13 in der Fassung BGBl. I Nr. 7/2023 treten mit
1. Jänner 2024 in Kraft. Für einen Wahltag davor geben die Funktionen (auch für die unveränderten Absätze) `none`; die frühere Fassung (`NOR40188305`,
RIS-Stand 1. Juni 2023) enthielt etwa den Satz über den Vertreter in Abs 4 nicht.

## Rechtsprechung

Abgefragt (25. 12. 2026) mit `ris.py judikatur "BundespräsidentenwahlG 1971 §5a" --gericht Vfgh`: ein Rechtssatz,
VfGH 1. 7. 2016, WI6/2016, ECLI:AT:VFGH:2016:WI6.2016. Er erging zur Rechtslage vor BGBl. I Nr. 7/2023 und
betrifft die Briefwahl und die Anfechtung, keine der hier modellierten Regeln zum Antrag.

## Befunde

* Mündlich bleibt mindestens so viel Zeit wie schriftlich: Jeder rechtzeitige schriftliche Antrag ohne
  Übergabe an Bevollmächtigte wäre auch mündlich rechtzeitig (`muendlich_weiter`).
* Die Auskunft über die Ausstellung endet, bevor die Vermerke gelöscht werden dürfen
  (`auskunft_vor_loeschung`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 5a Abs 10 erlaubt ein Duplikat bei einer unbrauchbaren Karte, die noch nicht zugeklebt und nicht
  unterschrieben ist; für eine unbrauchbare zugeklebte oder unterschriebene Karte sagt er nichts. Das Modell gibt
  `.nichtGeregelt`.
* § 5a Abs 4 letzter Satz nennt für die längere schriftliche Frist die Übergabe an eine bevollmächtigte Person;
  ob die Selbstabholung genügt, sagt er nicht. Das Modell gibt `.offen`.

## Nicht modelliert

* § 5a Abs 3 (Verzicht auf die besondere Wahlbehörde), Abs 5 (Verständigung der Auslandswähler), Abs 6 (Herstellung
  der Wahlkarten), Abs 8 Z 1, 3 und 5 bis 7 (Übernahmebestätigungen, Ausfolgung), Abs 9, 11, 12, 14 (Verfahren der
  Behörden). Abs 16 bis 18 stehen zum Teil in `BPraesWG/Briefwahl.lean`.
* Die Zuständigkeit (die Gemeinde des Wählerverzeichnisses) und die besonderen Erfordernisse der Fälle des Abs 2
  (Ersuchen um die besondere Wahlbehörde, Angabe der Räumlichkeiten, Bestätigung bei öffentlichem Gewahrsam):
  `antragZulaessig` setzt sie als erfüllt voraus.
* Die Glaubhaftmachung der Identität (Abs 4) und die Amtsstunden am letzten Tag.
* Die Teilnahme an der Wahl nach § 5 und der NRWO (Wählerverzeichnis).
-/

-- Modultabelle: § 5a BPräsWG (Wahlkarte: Anspruch, Antragsfristen, Versand, Duplikat, Auskunft und Löschung) | `muendlich_weiter`, `schriftlich_ohne_uebergabe_gdw`, `auskunft_vor_loeschung`

namespace AustrianLawLean.BPraesWG.Wahlkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool und oder nicht)

/-- Inkrafttreten der Fassung BGBl. I Nr. 7/2023 (§ 28 Abs 16): 1. Jänner 2024. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-! ## Anspruch (§ 5a Abs 1 und 2) -/

/-- Die Voraussetzungen. `verhindert`: voraussichtlich verhindert, vor der zuständigen Wahlbehörde zu wählen
    (Abs 1, etwa Ortsabwesenheit, Gesundheit, Ausland). `wahllokalUnmoeglich`: Mobilität oder Unterbringung (Abs 2).
    `willBesondereWahlbehoerde`: Abs 2. `ueber72oder74`: die §§ 72 oder 74 NRWO kommen in Betracht. -/
structure Lage where
  verhindert : Wertung
  wahllokalUnmoeglich : Wertung
  willBesondereWahlbehoerde : Bool
  ueber72oder74 : Wertung
  deriving DecidableEq, Repr

/-- § 5a Abs 1 und 2: Anspruch auf eine Wahlkarte. -/
def anspruch (wahltag : Nat) (l : Lage) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else some (l.verhindert.oder
    (l.wahllokalUnmoeglich.und ((ofBool l.willBesondereWahlbehoerde).und l.ueber72oder74.nicht)))

/-- Niemand ist verhindert, das Wahllokal ist erreichbar. -/
def musterLage : Lage :=
  { verhindert := .nein, wahllokalUnmoeglich := .nein, willBesondereWahlbehoerde := false, ueber72oder74 := .nein }

/-- **Satz (§ 5a Abs 1):** Wer voraussichtlich verhindert ist, hat Anspruch, gleich was sonst gilt. -/
theorem verhindert_genuegt (w : Nat) (hw : inkrafttreten ≤ w) (l : Lage) (h : l.verhindert = .ja) :
    anspruch w l = some .ja := by
  have : ¬ w < inkrafttreten := by omega
  simp [anspruch, this, h, oder]

/-- Ein Wahltag nach dem Inkrafttreten: 23. April 2028. -/
def beispielWahltag : Nat := AVG.Fristen.tagNr 2028 4 23

example : anspruch beispielWahltag musterLage = some .nein ∧
    anspruch beispielWahltag { musterLage with verhindert := .ja } = some .ja ∧
    anspruch beispielWahltag { musterLage with wahllokalUnmoeglich := .ja, willBesondereWahlbehoerde := true }
      = some .ja ∧
    anspruch beispielWahltag { musterLage with wahllokalUnmoeglich := .ja } = some .nein ∧
    anspruch beispielWahltag { musterLage with wahllokalUnmoeglich := .ja, willBesondereWahlbehoerde := true, ueber72oder74 := .ja }
      = some .nein ∧
    anspruch beispielWahltag { musterLage with verhindert := .offen } = some .offen ∧
    anspruch (AVG.Fristen.tagNr 2023 12 31) musterLage = none := by decide

example : anspruch beispielWahltag { musterLage with verhindert := .ja, ueber72oder74 := .ja } = some .ja :=
  verhindert_genuegt _ (by decide) _ rfl

/-! ## Antrag (§ 5a Abs 4) -/

/-- Wie der Antrag gestellt wird. Elektronische Anträge zählen als schriftlich. -/
inductive Form where
  | schriftlich
  | muendlich
  | telefonisch
  deriving DecidableEq, Repr

/-- Ein Antrag auf Ausstellung. `tag` ist der Tag, an dem er bei der Behörde einlangt oder mündlich gestellt wird
    (Tageszahl), `minute` die Uhrzeit in Minuten seit Mitternacht. -/
structure Antrag where
  form : Form
  tag : Nat
  minute : Nat
  /-- Abs 4 Satz 1: unter Angabe des Grundes. -/
  grundAngegeben : Bool
  /-- Abs 4 Satz 3: durch den Wahlberechtigten selbst, nicht durch einen Vertreter. -/
  selbst : Bool
  /-- Abs 4: eine persönliche Übergabe der Wahlkarte an eine bevollmächtigte Person ist möglich. -/
  uebergabeAnBevollmaechtigte : Bool
  /-- Die Person kann die Wahlkarte selbst abholen. -/
  selbstabholung : Bool
  deriving DecidableEq, Repr

/-- Bis zum zweiten Tag vor dem Wahltag, 12.00 Uhr (12.00 eingeschlossen, Lesart). -/
def bisZweiterTagMittag (wahltag tag minute : Nat) : Bool :=
  decide (tag + 2 < wahltag) || (decide (tag + 2 = wahltag) && decide (minute ≤ 12 * 60))

/-- § 5a Abs 4: rechtzeitig nach der Form. Die längere schriftliche Frist gilt nach dem Wortlaut, „wenn eine persönliche
    Übergabe der Wahlkarte an eine vom Antragsteller bevollmächtigte Person möglich ist“. Ob es genügt, dass die Person die
    Karte selbst abholen kann, sagt der Text nicht: dann `offen`. -/
def rechtzeitig (wahltag : Nat) (a : Antrag) : Wertung :=
  match a.form with
  | .schriftlich =>
      if a.tag + 4 ≤ wahltag then .ja
      else if bisZweiterTagMittag wahltag a.tag a.minute then
        (if a.uebergabeAnBevollmaechtigte then .ja else if a.selbstabholung then .offen else .nein)
      else .nein
  | .muendlich => ofBool (bisZweiterTagMittag wahltag a.tag a.minute)
  | .telefonisch => .nein

/-- § 5a Abs 4: Ist der Antrag zulässig und rechtzeitig? `ausschreibung` ist der Tag der Wahlausschreibung. `none`
    für einen Wahltag vor dem 1. Jänner 2024. -/
def antragZulaessig (wahltag ausschreibung : Nat) (a : Antrag) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else some (und (ofBool (a.grundAngegeben && a.selbst && decide (ausschreibung ≤ a.tag))) (rechtzeitig wahltag a))

/-- **Satz (§ 5a Abs 4 Satz 4):** Ein schriftlicher Antrag ohne mögliche Übergabe an Bevollmächtigte ist genau
    dann sicher zulässig, wenn der Grund angegeben ist, er von der Person selbst stammt und zwischen Ausschreibung und
    dem vierten Tag vor dem Wahltag einlangt. -/
theorem schriftlich_ohne_uebergabe_gdw (w au : Nat) (a : Antrag) (hw : inkrafttreten ≤ w)
    (hf : a.form = .schriftlich) (hu : a.uebergabeAnBevollmaechtigte = false) :
    antragZulaessig w au a = some .ja ↔
      a.grundAngegeben = true ∧ a.selbst = true ∧ au ≤ a.tag ∧ a.tag + 4 ≤ w := by
  have hn : ¬ w < inkrafttreten := by omega
  unfold antragZulaessig rechtzeitig
  simp only [hn, ite_false, hf, hu, Option.some.injEq]
  cases a.grundAngegeben <;> cases a.selbst <;> cases a.selbstabholung <;> by_cases h1 : au ≤ a.tag <;>
    by_cases h2 : a.tag + 4 ≤ w <;> cases bisZweiterTagMittag w a.tag a.minute <;> simp [h1, h2, und, ofBool]

/-- **Satz (§ 5a Abs 4 Sätze 4 und 5):** Was schriftlich bis zum vierten Tag vor dem Wahltag geht, geht auch
    mündlich. -/
theorem muendlich_weiter (w au : Nat) (a : Antrag) (hf : a.form = .schriftlich)
    (hu : a.uebergabeAnBevollmaechtigte = false) (h : antragZulaessig w au a = some .ja) :
    antragZulaessig w au { a with form := .muendlich } = some .ja := by
  have hn : ¬ w < inkrafttreten := by
    intro hc; simp [antragZulaessig, hc] at h
  obtain ⟨hg, hs, hau, ht⟩ := (schriftlich_ohne_uebergabe_gdw w au a (by omega) hf hu).1 h
  have : bisZweiterTagMittag w a.tag a.minute = true := by
    have : a.tag + 2 < w := by omega
    simp [bisZweiterTagMittag, this]
  simp [antragZulaessig, hn, rechtzeitig, this, hg, hs, hau, und, ofBool]

/-- **Satz (§ 5a Abs 4 Sätze 2 und 3):** Telefonisch oder durch einen Vertreter geht es nie. -/
theorem telefon_oder_vertreter_nie (w au : Nat) (a : Antrag) (h : a.form = .telefonisch ∨ a.selbst = false) :
    antragZulaessig w au a ≠ some .ja := by
  unfold antragZulaessig
  split
  · simp
  · rcases h with h | h
    · cases hb : a.grundAngegeben && a.selbst && decide (au ≤ a.tag) <;> simp [rechtzeitig, h, und, ofBool]
    · cases hr : rechtzeitig w a <;> simp [h, und, ofBool]

/-- Schriftlich, am Mittwoch vor dem Wahlsonntag 23. April 2028 (vierter Tag davor) eingelangt. -/
def beispielAntrag : Antrag :=
  { form := .schriftlich, tag := AVG.Fristen.tagNr 2028 4 19, minute := 15 * 60, grundAngegeben := true,
    selbst := true, uebergabeAnBevollmaechtigte := false, selbstabholung := false }

/-- Ausschreibung zum Beispiel: 14. Februar 2028. -/
def beispielAusschreibung : Nat := AVG.Fristen.tagNr 2028 2 14

example : antragZulaessig beispielWahltag beispielAusschreibung beispielAntrag = some .ja ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 4 20 } = some .nein ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 4 21, minute := 720, uebergabeAnBevollmaechtigte := true }
      = some .ja ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 4 21, minute := 720, selbstabholung := true }
      = some .offen ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with form := .muendlich, tag := AVG.Fristen.tagNr 2028 4 21, minute := 720 } = some .ja ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with form := .muendlich, tag := AVG.Fristen.tagNr 2028 4 21, minute := 721 } = some .nein ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with form := .muendlich, tag := AVG.Fristen.tagNr 2028 4 22, minute := 0 } = some .nein := by
  decide

example : antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 2 13 } = some .nein ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 2 14 } = some .ja ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with grundAngegeben := false } = some .nein ∧
    antragZulaessig beispielWahltag beispielAusschreibung { beispielAntrag with selbst := false } = some .nein ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with form := .telefonisch } = some .nein ∧
    antragZulaessig (AVG.Fristen.tagNr 2023 12 31) 0 beispielAntrag = none := by decide

example : antragZulaessig beispielWahltag beispielAusschreibung { beispielAntrag with form := .muendlich } =
    some .ja :=
  muendlich_weiter _ _ _ rfl rfl (by decide)

/-! ## Wahlkarte für den zweiten Wahlgang (§ 5a Abs 7) -/

/-- § 5a Abs 7: Wird dem Antrag stattgegeben, ist auch die Karte für den zweiten Wahlgang auszufolgen? `namen` ist
    die Zahl der veröffentlichten Wahlwerber. -/
def zweiteKarte (wahltag namen : Nat) (lebtImAusland begehrt : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none else some (decide (2 < namen) && (lebtImAusland || begehrt))

/-- **Satz (§ 5a Abs 7):** Bei höchstens zwei Wahlwerbern gibt es keine zweite Karte. -/
theorem keine_zweite_bei_zwei (w n : Nat) (hn : n ≤ 2) (a b : Bool) : zweiteKarte w n a b ≠ some true := by
  have : ¬ 2 < n := by omega
  unfold zweiteKarte
  split <;> simp [this]

example : zweiteKarte beispielWahltag 3 true false = some true ∧ zweiteKarte beispielWahltag 3 false true = some true ∧
    zweiteKarte beispielWahltag 3 false false = some false ∧ zweiteKarte beispielWahltag 2 true true = some false ∧
    zweiteKarte (AVG.Fristen.tagNr 2022 10 9) 7 true true = none := by decide

example : zweiteKarte beispielWahltag 2 true true ≠ some true := keine_zweite_bei_zwei _ _ (by decide) _ _

/-! ## Postalische Versendung (§ 5a Abs 8 Z 2 und 4) -/

/-- Wie eine Wahlkarte per Post zu versenden ist. -/
inductive Versand where
  /-- Eingeschrieben, ausschließlich an den Empfänger selbst (Z 2). -/
  | eingeschriebenEigenhaendig
  /-- Eingeschrieben (Z 4). -/
  | eingeschrieben
  /-- Z 4 verlangt das Einschreiben nicht. -/
  | nichtVorgeschrieben
  deriving DecidableEq, Repr

/-- § 5a Abs 8 Z 2 und 4. `pflegeEinrichtung`: Behandlungs- oder Pflegebedarf in einer Einrichtung des § 72 Abs 1
    NRWO. -/
def versand (wahltag : Nat) (pflegeEinrichtung muendlich qualifiziertSigniert amtswegigWEviG : Bool) :
    Option Versand :=
  if wahltag < inkrafttreten then none
  else some (if pflegeEinrichtung then .eingeschriebenEigenhaendig
    else if muendlich || qualifiziertSigniert || amtswegigWEviG then .nichtVorgeschrieben
    else .eingeschrieben)

/-- **Satz (§ 5a Abs 8 Z 2):** In der Pflegeeinrichtung bleibt es beim eigenhändigen Einschreiben, wie immer
    beantragt wurde. -/
theorem pflege_immer_eigenhaendig (w : Nat) (hw : inkrafttreten ≤ w) (m q a : Bool) :
    versand w true m q a = some .eingeschriebenEigenhaendig := by
  have : ¬ w < inkrafttreten := by omega
  simp [versand, this]

example : versand beispielWahltag false false false false = some .eingeschrieben ∧
    versand beispielWahltag false true false false = some .nichtVorgeschrieben ∧
    versand beispielWahltag false false true false = some .nichtVorgeschrieben ∧
    versand beispielWahltag false false false true = some .nichtVorgeschrieben ∧
    versand beispielWahltag true true true true = some .eingeschriebenEigenhaendig ∧
    versand (AVG.Fristen.tagNr 2023 12 31) true true true true = none := by decide

example : versand beispielWahltag true true false false = some .eingeschriebenEigenhaendig :=
  pflege_immer_eigenhaendig _ (by decide) _ _ _

/-! ## Duplikat (§ 5a Abs 10) -/

/-- Kann ein Duplikat ausgestellt werden? -/
inductive Duplikat where
  | ausgeschlossen
  | gemeindeKann
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5a Abs 10: abhanden gekommen nie; unbrauchbar, offen, nicht unterschrieben und retourniert: die Gemeinde
    kann. Vor der Retournierung ist noch nichts geregelt (`.nichtGeregelt`): Das Duplikat setzt sie voraus. -/
def duplikat (wahltag : Nat) (abhanden unbrauchbar zugeklebt unterschrieben retourniert : Bool) :
    Option Duplikat :=
  if wahltag < inkrafttreten then none
  else some (if abhanden then .ausgeschlossen
    else if unbrauchbar && !zugeklebt && !unterschrieben && retourniert then .gemeindeKann
    else .nichtGeregelt)

/-- **Satz (§ 5a Abs 10 Satz 1):** Für eine abhanden gekommene Karte gibt es kein Duplikat. -/
theorem abhanden_nie (w : Nat) (hw : inkrafttreten ≤ w) (u z s r : Bool) :
    duplikat w true u z s r = some .ausgeschlossen := by
  have : ¬ w < inkrafttreten := by omega
  simp [duplikat, this]

example : duplikat beispielWahltag false true false false true = some .gemeindeKann ∧
    duplikat beispielWahltag false true true false true = some .nichtGeregelt ∧
    duplikat beispielWahltag false true false true true = some .nichtGeregelt ∧
    duplikat beispielWahltag false true false false false = some .nichtGeregelt ∧
    duplikat beispielWahltag false false false false true = some .nichtGeregelt ∧
    duplikat beispielWahltag true true false false true = some .ausgeschlossen ∧
    duplikat (AVG.Fristen.tagNr 2023 12 31) true true false false true = none := by decide

example : duplikat beispielWahltag true false false false false = some .ausgeschlossen :=
  abhanden_nie _ (by decide) _ _ _ _

/-! ## Auskunft und Löschung (§ 5a Abs 13 und 15) -/

/-- § 5a Abs 13 Satz 2: Am Tag `tag` ist noch Auskunft zu erteilen (bis zum 29. Tag nach dem jeweiligen
    Wahltag). -/
def auskunftPflicht (wahltag tag : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none else some (decide (tag ≤ wahltag + 29))

/-- § 5a Abs 15: Die Vermerke sind zu löschen (Ergebnis unanfechtbar, frühestens am 30. Tag nach dem
    Wahltag). -/
def loeschungFaellig (wahltag tag : Nat) (unanfechtbar : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none else some (unanfechtbar && decide (wahltag + 30 ≤ tag))

/-- **Satz (§ 5a Abs 13 und 15):** Sobald gelöscht werden muss, läuft die Auskunftspflicht nicht mehr. -/
theorem auskunft_vor_loeschung (w t : Nat) (u : Bool) (h : loeschungFaellig w t u = some true) :
    auskunftPflicht w t = some false := by
  unfold loeschungFaellig at h
  unfold auskunftPflicht
  split at h
  · cases h
  · rename_i hn
    simp at h
    have : ¬ t ≤ w + 29 := by omega
    simp [hn, this]

example : auskunftPflicht beispielWahltag (AVG.Fristen.tagNr 2028 5 22) = some true ∧
    auskunftPflicht beispielWahltag (AVG.Fristen.tagNr 2028 5 23) = some false ∧
    loeschungFaellig beispielWahltag (AVG.Fristen.tagNr 2028 5 23) true = some true ∧
    loeschungFaellig beispielWahltag (AVG.Fristen.tagNr 2028 5 22) true = some false ∧
    loeschungFaellig beispielWahltag (AVG.Fristen.tagNr 2028 5 23) false = some false ∧
    auskunftPflicht (AVG.Fristen.tagNr 2022 10 9) 0 = none ∧ loeschungFaellig 0 0 true = none := by decide

example : auskunftPflicht beispielWahltag (AVG.Fristen.tagNr 2028 5 23) = some false :=
  auskunft_vor_loeschung _ _ true (by decide)

/-- Am Tag vor dem Wahltag ist der schriftliche Antrag auch bei Selbstabholung zu spät. -/
example : antragZulaessig beispielWahltag beispielAusschreibung
    { beispielAntrag with tag := AVG.Fristen.tagNr 2028 4 22, selbstabholung := true } = some .nein := by
  decide +kernel

end AustrianLawLean.BPraesWG.Wahlkarte

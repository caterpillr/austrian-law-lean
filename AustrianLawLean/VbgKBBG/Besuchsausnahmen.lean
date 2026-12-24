import AustrianLawLean.VbgKBBG.Besuchspflicht
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Kinderbildungs- und -betreuungsgesetz: Ausnahmen, Antrag, Fernbleiben, Entgeltfreiheit (§§ 26, 27)

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0. § 26 Dokumentnummer LVB40043028, § 27 Dokumentnummer LVB40043029.

§ 26 Abs 1, Satzende: „die Erziehungsberechtigten können binnen vierzehn Tagen ab Mitteilung der Gemeinde nach § 25 Abs. 3
schriftlich verlangen, dass die Landesregierung über das Vorliegen eines Sprachförderbedarfes und die Besuchspflicht mit
Bescheid entscheidet.“

§ 26 Abs 3: „Auf Antrag der Erziehungsberechtigten können Kinder von der Besuchspflicht nach Abs. 1 und 2 ganz oder teilweise
ausgenommen werden, wenn a) ihnen aufgrund einer Behinderung, aus medizinischen Gründen, aufgrund eines besonderen
sonderpädagogischen Förderbedarfes, aufgrund schwieriger Wegverhältnisse oder aufgrund der Entfernung zwischen ihrem Wohnort
und der nächstgelegenen Kinderbildungs- und -betreuungseinrichtung der Besuch nicht zugemutet werden kann; b) sie einen
öffentlichen Praxiskindergarten (§ 1 Abs. 2 lit. a) besuchen; c) sie häuslich erzogen oder durch eine Tagesmutter (einen
Tagesvater) betreut werden, sofern sichergestellt ist, dass die Bildungsaufgaben und Werteerziehung entsprechend dem
staatsvertraglich zwischen dem Bund und den Ländern vereinbarten Leitfaden für die häusliche Betreuung sowie die Betreuung
durch Tageseltern sowie dem Werte- und Orientierungsleitfaden wahrgenommen werden und kein Sprachförderbedarf besteht.“

§ 26 Abs 4: „Ein Antrag nach Abs. 3 ist näher zu begründen und muss bis Ende Mai vor Beginn des Betreuungsjahres schriftlich
beim pädagogischen Aufsichtsorgan (§ 39) eingebracht werden. […] Eine Ausnahme von der Besuchspflicht ist von der
Landesregierung mit Bescheid zu widerrufen, wenn die Voraussetzungen nachträglich weggefallen sind.“

§ 26 Abs 6: „Kinder, für die Besuchspflicht besteht, dürfen nur im Falle einer gerechtfertigten Verhinderung fernbleiben. Eine
solche liegt insbesondere bei Erkrankung des Kindes oder der Erziehungsberechtigten, bei Urlaub im Ausmaß von maximal fünf
Wochen pro Betreuungsjahr sowie bei außergewöhnlichen Ereignissen vor.“

§ 27 Abs 1 Satz 2: „Die betreffenden Rechtsträger haben die Erziehungsberechtigten der betroffenen Kinder über diesen Umstand im
Vorhinein – und zwar bis zum 1. April des jeweiligen Kalenderjahres – schriftlich zu informieren.“

§ 27 Abs 3: „Der Abs. 1 schließt einen allfälligen Beitrag zu den Kosten für Mahlzeiten oder für die Teilnahme an
Spezialangeboten nicht aus.“

§ 29 Abs 4 (LVB40043648): „Die Erziehungsberechtigten jener Kinder, für die eine Besuchspflicht besteht (§ 26 Abs. 1), haben dafür
Sorge zu tragen, dass ihre Kinder zum Besuch einer Kindergartengruppe angemeldet werden (§ 24 Abs. 2) und der Besuchspflicht
nachkommen. Eine Verhinderung nach § 26 Abs. 6 ist unverzüglich unter Angabe des Grundes der pädagogischen Fachkraft oder der
Leitung der Kinderbildungs- und -betreuungseinrichtung bekannt zu geben. Erziehungsberechtigte, die für ihre Kinder eine
Ausnahme nach § 26 Abs. 3 lit. b oder c in Anspruch genommen haben, haben dafür Sorge zu tragen, dass eine Betreuung entsprechend
dem geltend gemachten Ausnahmegrund erfolgt.“

§ 46 Abs 1 lit c und Abs 2 Satz 2 (LVB40043048): Übertretung ist der Verstoß gegen „§ 24 Abs. 2 zweiter Satz, § 29 Abs. 3, Abs. 4
erster und dritter Satz oder Abs. 5 erster Satz“, zu bestrafen „mit einer Geldstrafe bis zu 440 Euro“.

## Geltungsbeginn

Fassungen LVB40043028 und LVB40043029. Das Gesetz trat am 1. Jänner 2023 in Kraft (§ 47 Abs 1); die Funktionen mit `stichtag`
rechnen ab diesem Tag. §§ 26 und 27 lauten am 1. Jänner 2023 und am 2. September 2027 gleich. § 29 in der Fassung LVB40043648
(LGBl. Nr. 47/2023) unterscheidet sich von LVB40043031 nur in einem Satz zur Erkrankung des Kindes. § 46 erhält 2027 eine neue
Fassung (LVB40045914, LGBl. Nr. 52/2026); lit c und die 440 Euro bleiben, lit e zu Tageseltern kommt dazu.

## Lesart

* **Ende Mai** ist der 31. Mai. Fällt er auf einen freien Tag, ist offen, ob die Frist nach § 33 Abs 2 AVG verschoben wird.
* **Verspäteter Antrag.** Der Wortlaut nennt keine Folge; das Modell gibt für die Rechtzeitigkeit `nein` und sagt über den
  Antrag nichts weiter.
* **Vierzehn Tage** (Abs 1) ab dem Tag nach der Mitteilung (§ 32 Abs 1 AVG); freies Fristende offen wie oben.
* **Fünf Wochen** sind 35 Kalendertage. **„insbesondere“**: andere Gründe bleiben `offen`.
* **Informationsfrist** (§ 27 Abs 1 Satz 2): bis 1. April; fällt er auf einen freien Tag, ist der nächste Werktag `offen`.

## Rechtsprechung

Abgefragt am 24.12.2026 (LVwG, Suchworte ‚Kindergartenpflicht UND Vorarlberg‘): ohne Treffer. Keine Rechtssätze zu §§ 26, 27,
29 und 46 gefunden.

## Nicht modelliert

* § 26 Abs 3 ‚ganz oder teilweise‘: Das Modell kennt nur die ganze Ausnahme.
* § 30 Abs 1: Bewilligte Modellversuche dürfen von den Bestimmungen des 2. bis 4. Abschnitts abweichen, also auch von §§ 26
  und 27.
* § 26 Abs 4 Satz 2 bis 3 und letzter Satz (Information durch das Aufsichtsorgan, Bescheid auf Verlangen, Kenntnis der
  Gemeinde), § 26 Abs 5 (Auskunftspflichten).
* § 26 Abs 2 Halbsatz 2 (Näheres bestimmt der Rechtsträger) und § 27 Abs 2 (soziale Staffelung der Tarife: keine Höhe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 Abs 1 bis 6 und 27 Abs 1, 3 Vbg KBBG: Ausnahmegründe, Antrag bis Ende Mai, Bescheidverlangen binnen vierzehn Tagen, Widerruf, Fernbleiben, Zeiten der Besuchspflicht | `ausnahmegrund`, `antragRechtzeitig`, `ausnahmeAufrecht`, `fernbleibenGerechtfertigt`

namespace AustrianLawLean.VbgKBBG.Besuchsausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten des Gesetzes (§ 47 Abs 1). -/
def inKraft : Datum := ⟨2023, 1, 1⟩

/-! ## Abs 3: die Ausnahmegründe -/

/-- Tatsachen und Wertungen zu § 26 Abs 3. -/
structure Lage where
  /-- Lit a: Besuch wegen Behinderung, medizinischer Gründe, Förderbedarfs, Weg oder Entfernung nicht zumutbar. -/
  unzumutbar : Wertung := .offen
  /-- Lit b: Besuch eines öffentlichen Praxiskindergartens. -/
  oeffentlicherPraxiskindergarten : Bool
  /-- Lit c: häuslich erzogen oder von Tagesmutter oder Tagesvater betreut. -/
  haeuslichOderTageseltern : Bool
  /-- Lit c: Bildungsaufgaben und Werteerziehung nach den Leitfäden sind sichergestellt. -/
  leitfadenSichergestellt : Wertung := .offen
  /-- Lit c: Es besteht ein Sprachförderbedarf. -/
  sprachfoerderbedarf : Bool

/-- § 26 Abs 3: Liegt ein Ausnahmegrund vor? (Die Ausnahme selbst verlangt den Antrag.) -/
def ausnahmegrund (l : Lage) : Wertung :=
  l.unzumutbar.oder ((Wertung.ofBool l.oeffentlicherPraxiskindergarten).oder
    ((Wertung.ofBool (l.haeuslichOderTageseltern && !l.sprachfoerderbedarf)).und l.leitfadenSichergestellt))

/-! ## Abs 4: Antrag und Widerruf -/

/-- § 26 Abs 4: Ist der Antrag für das Betreuungsjahr, das im September `jahr` beginnt, rechtzeitig? Gerechnet wird mit dem Tag des Einlangens (Lesart); ob der Postlauf nach § 33 Abs 3 AVG nicht zählt, prüft das Modell
nicht. -/
def antragRechtzeitig (jahr : Nat) (eingebracht : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨jahr, 5, 31⟩ eingebracht

/-- § 26 Abs 4 letzter Satz: Eine erteilte Ausnahme ist zu widerrufen, wenn die Voraussetzungen nachträglich weggefallen sind (`voraussetzungen = nein`
heißt: nachträglich weggefallen; von Anfang an fehlende Voraussetzungen regelt der Satz nicht).
`widerrufen` ist der erlassene Widerrufsbescheid; ohne ihn wirkt die Ausnahme weiter. -/
def ausnahmeAufrecht (erteilt widerrufen : Bool) : Bool := erteilt && !widerrufen

/-- § 26 Abs 4 letzter Satz: Muss die Landesregierung widerrufen? -/
def widerrufGeboten (erteilt : Bool) (voraussetzungen : Wertung) : Wertung :=
  (Wertung.ofBool erteilt).und voraussetzungen.nicht

/-! ## Abs 1: Bescheid über den Sprachförderbedarf -/

/-- § 26 Abs 1 letzter Halbsatz: Ist das Verlangen nach einem Bescheid rechtzeitig (vierzehn Tage ab der Mitteilung)? -/
def bescheidverlangenRechtzeitig (mitteilung verlangt : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (mitteilung.plusTage 14) verlangt

/-! ## Abs 2: Zeiten der Pflicht -/

/-- § 26 Abs 2: Gilt die Besuchspflicht an diesem Tag? Nicht in den Hauptferien und an schulfreien Tagen. -/
def pflichtAmTag (stichtag : Datum) (hauptferien schulfrei : Bool) : Option Bool :=
  if Datum.lt stichtag inKraft then none else some (!hauptferien && !schulfrei)

/-! ## Abs 6: Fernbleiben -/

/-- Die Gründe des Fernbleibens. -/
inductive Grund where
  /-- Erkrankung des Kindes oder der Erziehungsberechtigten. -/
  | erkrankung
  /-- Urlaub; `tageImJahr` sind die Urlaubstage in Kalendertagen im Betreuungsjahr einschließlich dieses Urlaubs. -/
  | urlaub (tageImJahr : Nat)
  /-- Außergewöhnliches Ereignis. -/
  | aussergewoehnlich
  /-- Ein anderer Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 26 Abs 6: Ist das Fernbleiben gerechtfertigt? -/
def fernbleibenGerechtfertigt : Grund → Wertung
  | .erkrankung => .ja
  | .urlaub t => if t ≤ 35 then .ja else .offen
  | .aussergewoehnlich => .ja
  | .sonstiger => .offen

/-! ## § 27: Information und was nicht frei ist -/

/-- § 27 Abs 1 Satz 2: Information bis zum 1. April des Kalenderjahres; ist dieser Tag frei, ist der nächste Werktag `offen`. -/
def informationRechtzeitig (jahr : Nat) (informiert : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 1⟩ informiert

/-- Die Posten, nach denen § 27 fragt. -/
inductive Posten where
  | betreuungImPflichtumfang
  | mahlzeiten
  | spezialangebot
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 3: Ist der Posten von der Entgeltfreiheit erfasst? Mahlzeiten und Spezialangebote schließt Abs 3 nicht aus
(ein Beitrag ist möglich). -/
def vonEntgeltfreiheitErfasst (entgeltfrei : Bool) : Posten → Bool
  | .betreuungImPflichtumfang => entgeltfrei
  | .mahlzeiten => false
  | .spezialangebot => false

/-! ## Sätze -/

/-- Muster: keine Ausnahme. -/
def musterLage : Lage :=
  { unzumutbar := .nein, oeffentlicherPraxiskindergarten := false, haeuslichOderTageseltern := false,
    leitfadenSichergestellt := .nein, sprachfoerderbedarf := false }

/-- § 26 Abs 3: lit b und lit c beidseitig. -/
theorem gruende_beispiele :
    ausnahmegrund musterLage = .nein ∧
    ausnahmegrund { musterLage with oeffentlicherPraxiskindergarten := true } = .ja ∧
    ausnahmegrund { musterLage with haeuslichOderTageseltern := true, leitfadenSichergestellt := .ja } = .ja ∧
    ausnahmegrund { musterLage with haeuslichOderTageseltern := true, leitfadenSichergestellt := .ja, sprachfoerderbedarf := true } = .nein ∧
    ausnahmegrund { musterLage with haeuslichOderTageseltern := true } = .nein := by
  decide

/-- § 26 Abs 3 lit c: Bei Sprachförderbedarf trägt häusliche Erziehung keine Ausnahme, wenn kein anderer Grund vorliegt. -/
theorem sprachbedarf_sperrt_lit_c (l : Lage) (h : l.sprachfoerderbedarf = true) (h2 : l.unzumutbar = .nein)
    (h3 : l.oeffentlicherPraxiskindergarten = false) : ausnahmegrund l = .nein := by
  unfold ausnahmegrund
  cases hl : l.leitfadenSichergestellt <;> simp [h, h2, h3, Wertung.oder, Wertung.und, Wertung.ofBool]

example : ausnahmegrund { musterLage with haeuslichOderTageseltern := true, sprachfoerderbedarf := true } = .nein := by
  decide

/-- § 26 Abs 4: 2026 ist der 31. Mai ein Sonntag: an ihm rechtzeitig, am 1. Juni offen, am 2. Juni nicht. -/
theorem antrag_grenzen :
    antragRechtzeitig 2026 ⟨2026, 5, 31⟩ = .ja ∧ antragRechtzeitig 2026 ⟨2026, 6, 1⟩ = .offen ∧
    antragRechtzeitig 2026 ⟨2026, 6, 2⟩ = .nein := by
  decide +kernel

/-- § 26 Abs 4: Eine weggefallene Voraussetzung gebietet den Widerruf, die Ausnahme wirkt aber bis zum Bescheid weiter. -/
theorem widerruf_und_wirkung :
    widerrufGeboten true .nein = .ja ∧ widerrufGeboten true .ja = .nein ∧ widerrufGeboten false .nein = .nein ∧
    ausnahmeAufrecht true false = true ∧ ausnahmeAufrecht true true = false := by
  decide

/-- § 26 Abs 1: Mitteilung am 3. März 2027: Der 17. März (Mittwoch) ist rechtzeitig, der 18. März nicht. -/
theorem verlangen_grenzen :
    bescheidverlangenRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = .ja ∧
    bescheidverlangenRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 18⟩ = .nein := by
  decide +kernel

/-- § 26 Abs 2: an einem Tag außerhalb von Hauptferien und schulfreien Tagen; vor dem Inkrafttreten nicht geregelt. -/
theorem pflichtAmTag_faelle :
    pflichtAmTag ⟨2027, 1, 11⟩ false false = some true ∧ pflichtAmTag ⟨2027, 7, 20⟩ true false = some false ∧
    pflichtAmTag ⟨2027, 1, 6⟩ false true = some false ∧ pflichtAmTag ⟨2022, 12, 31⟩ false false = none := by
  decide

/-- § 26 Abs 6: bis 35 Urlaubstage gerechtfertigt, darüber offen. -/
theorem fernbleiben_grenzen :
    fernbleibenGerechtfertigt (.urlaub 35) = .ja ∧ fernbleibenGerechtfertigt (.urlaub 36) = .offen ∧
    fernbleibenGerechtfertigt .erkrankung = .ja ∧ fernbleibenGerechtfertigt .sonstiger = .offen := by
  decide

/-- § 27 Abs 1 Satz 2: 2027 am 1. April rechtzeitig, am 2. April nicht; 2028 ist der 1. April ein Samstag, der 3. April offen. -/
theorem information_grenzen :
    informationRechtzeitig 2027 ⟨2027, 4, 1⟩ = .ja ∧ informationRechtzeitig 2027 ⟨2027, 4, 2⟩ = .nein ∧
    informationRechtzeitig 2028 ⟨2028, 4, 3⟩ = .offen := by
  decide +kernel

/-- § 27 Abs 3: Auch bei Entgeltfreiheit sind Mahlzeiten und Spezialangebote nicht erfasst. -/
theorem mahlzeiten_nie_erfasst (e : Bool) :
    vonEntgeltfreiheitErfasst e .mahlzeiten = false ∧ vonEntgeltfreiheitErfasst e .spezialangebot = false ∧
    vonEntgeltfreiheitErfasst e .betreuungImPflichtumfang = e := ⟨rfl, rfl, rfl⟩

example : vonEntgeltfreiheitErfasst true .betreuungImPflichtumfang = true := rfl

/-! ## §§ 29, 46: Strafe -/

/-- Die Pflichten des § 29 Abs 4 nach Sätzen. -/
inductive Pflichtverstoss where
  /-- Satz 1: nicht angemeldet oder Besuchspflicht nicht erfüllt. -/
  | anmeldungOderBesuch
  /-- Satz 2: Verhinderung nicht bekannt gegeben. -/
  | verhinderungNichtBekanntGegeben
  /-- Satz 3: Betreuung nicht entsprechend dem Ausnahmegrund nach lit b oder c. -/
  | betreuungNichtWieAusnahme
  deriving DecidableEq, Repr

/-- § 46 Abs 1 lit c und Abs 2: Höchststrafe in Cent für eine Tat am `tattag`. Außen `none` vor dem 1. Jänner 2023
(nicht modelliert), innen `none`, wenn der Satz in lit c nicht genannt ist (Satz 2). -/
def hoechststrafe (tattag : Datum) (v : Pflichtverstoss) : Option (Option Nat) :=
  if Datum.lt tattag ⟨2023, 1, 1⟩ then none
  else some (match v with
    | .anmeldungOderBesuch => some 44000
    | .verhinderungNichtBekanntGegeben => none
    | .betreuungNichtWieAusnahme => some 44000)

/-- § 46 Abs 1 lit c nennt Abs 4 nur mit erstem und drittem Satz: Die unterlassene Meldung der Verhinderung ist nicht strafbar. -/
theorem meldung_nicht_strafbar :
    hoechststrafe ⟨2023, 1, 1⟩ .verhinderungNichtBekanntGegeben = some none ∧
    hoechststrafe ⟨2023, 1, 1⟩ .anmeldungOderBesuch = some (some 44000) ∧
    hoechststrafe ⟨2023, 1, 1⟩ .betreuungNichtWieAusnahme = some (some 44000) ∧
    hoechststrafe ⟨2022, 12, 31⟩ .anmeldungOderBesuch = none := by decide

end AustrianLawLean.VbgKBBG.Besuchsausnahmen

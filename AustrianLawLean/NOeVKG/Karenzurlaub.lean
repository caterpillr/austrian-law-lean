import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Vater-Karenzurlaubsgesetz 2000 (NÖ VKUG): Anspruch des Vaters, Beginn, Dauer, Teilung, Aufschub, Kündigungsschutz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Vater-Karenzurlaubsgesetz 2000, Gesetzesnummer 20000467, Abruf am
28. Dezember 2026, Fassung am 29. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Dokumentnummern der zitierten Bestimmungen: § 2 `LNO40057679` (seit 18. August 2021), § 3 `LNO40003187` (seit
1. Jänner 2015), § 4 `LNO40003188` (seit 1. Jänner 2015), § 5 `LNO40057682` (seit 18. August 2021), § 6 `LNO40003190`
(seit 1. Jänner 2015), § 7 `LNO40003191` (seit 1. Jänner 2015), § 9 `LNO40057686` (seit 18. August 2021), § 10 `LNO40057687` (seit 18. August 2021).

Zitate (Wortlaut der Fassung, Auslassungen mit „[…]“):
* **§ 2 Satz 1**: „Dieses Gesetz gilt für männliche Bedienstete, die in einem Dienstverhältnis zum Land Niederösterreich, zu einer
  NÖ Gemeinde oder einem NÖ Gemeindeverband stehen, soweit das Dienstverhältnis nicht gesetzlich vom Bund zu regeln ist.“
* **§ 3**: „Dem Bediensteten, der mit dem Kind im gemeinsamen Haushalt lebt […], ist auf sein Verlangen ein Urlaub gegen Entfall des
  Arbeitsentgeltes (Karenzurlaub) zu gewähren […]“
* **§ 4 Abs 2**: „Hat die Mutter keinen Anspruch auf Karenzurlaub im Sinne des Abs. 1, beginnt der Karenzurlaub des Vaters frühestens
  mit dem Ablauf von acht bzw. bei Früh-, Mehrlings- oder Kaiserschnittgeburten zwölf Wochen nach der Geburt.“
* **§ 4 Abs 1**: „Hat die Mutter einen Anspruch auf Karenzurlaub im Sinne des NÖ Mutterschutz-Landesgesetzes […] beginnt der
  Karenzurlaub des Vaters frühestens mit dem Ablauf eines gesetzlichen Beschäftigungsverbotes der Mutter nach der Geburt eines Kindes.“
* **§ 4 Abs 3**: „Der Karenzurlaub muss mindestens zwei Monate betragen.“
* **§ 4 Abs 4**: „Der Karenzurlaub gemäß § 3 endet - spätestens mit dem Ablauf des zweiten Lebensjahres des Kindes oder - sobald der
  Vater den gemeinsamen Haushalt mit dem Kind aufhebt.“
* **§ 5 Abs 1**: „[…] hat er seinem Dienstgeber spätestens acht Wochen nach der Geburt Beginn und Dauer des Karenzurlaubes bekannt zu
  geben.“ „Werden diese Fristen versäumt, kann ein Karenzurlaub nach § 3 gewährt werden, sofern nicht zwingende dienstliche Gründe
  entgegenstehen.“
* **§ 6 Abs 1**: „Der Karenzurlaub nach § 3 kann zweimal geteilt und abwechselnd mit der Mutter in Anspruch genommen werden. Diesfalls
  muss jeder Teil des Karenzurlaubes 1. mindestens zwei Monate betragen […]“
* **§ 7 Abs 1**: „Drei Monate des Karenzurlaubes nach den §§ 3 oder 6 können aufgeschoben und bis zum Ablauf des siebenten
  Lebensjahres des Kindes verbraucht werden.“ „[…] wenn der Karenzurlaubspätestens - mit Ablauf des 21. Lebensmonates des Kindes,
  wenn nur der Vater aufgeschobenen Karenzurlaub in Anspruch nimmt, - mit Ablauf des 18. Lebensmonates des Kindes, wenn auch die
  Mutter aufgeschobenen Karenzurlaub in Anspruch nimmt, beendet wird.“
* **§ 10 Abs 2**: „Der Kündigungs- und Entlassungsschutz beginnt mit der Bekanntgabe der Inanspruchnahme eines Karenzurlaubes, nicht
  jedoch vor der Geburt des Kindes.“
* **§ 10 Abs 3 Z 1**: „Der Kündigungs- und Entlassungsschutz endet vier Wochen 1. nach dem Ende eines Karenzurlaubs oder
  Karenzurlaubsteiles […]“

Meldefristen rückwärts (§ 5 Abs 1 Satz 2 und 4, § 6 Abs 3, § 7 Abs 4): Lesart: derselbe Tag so viele Monate früher, am Monatsletzten
auch der Letzte des Zielmonats; ein freier Tag rückt nicht nach vorn. Das Gesetz sagt dazu nichts.

Zählweise (Annahmen, nicht im Wortlaut): Frist in Wochen oder Tagen zählt ab dem Tag nach dem Ereignis, der Tag der Geburt zählt nicht
mit; „Ablauf“ einer Frist ist ihr letzter Tag. Monate sind Kalendermonate mit der Klemmregel aus `Grundlagen.Datum.plusMonate`
(fehlt der Tag im Zielmonat, gilt dessen letzter Tag). Der Lebensmonat n ist vollendet am Tag vor dem Tag, an dem das Kind n Monate
alt wird; der Ablauf des zweiten Lebensjahres ist der Tag vor dem zweiten Geburtstag (wie beim Lebensmonat). Fehlt dieser Tag
im Zielmonat, ist schon der letzte Tag des Monats der letzte Tag (`fristEnde`).

Rechtsprechung: Abfragen im RIS (Abruf 28. Dezember 2026) ohne Treffer: nach dem Titel bei Vfgh, Vwgh und Lvwg; nach „Karenzurlaub“
mit „Vater“ und „Bediensteter“ bei Vwgh und Lvwg, in den Rechtssätzen und in den Entscheidungstexten; nach „Kündigungsschutz“ und
„Karenzurlaub“ bei Vwgh (Rechtssätze); nach dem Titel auch bei Justiz (Rechtssätze). Nicht abgefragt: Abfragen zu einzelnen
Bestimmungen.

## Geltungsbeginn

§§ 2 und 5 gelten in der hier zitierten Fassung seit 18. August 2021; die Vorfassungen (RIS: `LNO40003186`, `LNO40003189`) sind
hier nicht verglichen. Fälle mit früherer Geburt sind nicht geprüft: `gilt_fuer_geburt` gibt dort `offen` aus, die übrigen
Funktionen rechnen ohne diesen Vorbehalt. Die Dokumentnummern von § 3, § 4, § 6 und § 7 sind seit 1. Jänner 2015 in Kraft (keine
ältere Fassung im RIS-Verzeichnis).

## Befunde

* **Frühgeburt verschiebt den frühesten Beginn (zum Beispiel um vier Wochen):** Ohne Anspruch der Mutter liegt der früheste Beginn bei einer
  Geburt am 1. März 2027 am 27. April 2027, bei einer Früh-, Mehrlings- oder Kaiserschnittgeburt am 25. Mai 2027
  (`frueheste_karenz_beispiele`).
* **Mindestdauer zwei Monate, Grenze beidseitig:** Ein Karenzurlaub vom 1. März 2027 bis 30. April 2027 erfüllt § 4 Abs 3, bis
  29. April 2027 nicht; ein Monat für denselben Beginn nicht (`dauer_grenze_zwei_monate`).
* **Der Karenzurlaub vor dem Aufschub muss früher enden, wenn die Mutter den Aufschub auch nimmt oder der gemeinsame Monat
  genommen wurde:** Die Frist (Ende des 21. bzw. 18. Lebensmonats, mit § 6 Abs 2 je einen Monat früher) liegt für ein Kind vom
  1. März 2027 am 30. November 2028 bzw. am 31. August 2028, mit gemeinsamem Monat am 31. Oktober bzw. 31. Juli 2028
  (`aufschub_frist_beispiele`).
* **Versäumte Meldung:** § 5 Abs 1 letzter Satz gibt nur ein ‚kann‘, keinen Anspruch.

## Nicht modelliert

* § 2 Satz 2 (weibliche Bedienstete, Elternteil nach § 144 ABGB): nur die Väter.
* § 6 Abs 2: Ob die Voraussetzungen des gemeinsamen Monats vorliegen, ist eine Eingabe; gerechnet ist die Vorverlegung der
  Enden um einen Monat.
* § 7 Abs 3 (weiterer Anspruch bei einem weiteren Kind): nicht geprüft.
* § 9 (Karenz bei Verhinderung des anderen Elternteils, „unvorhersehbares und unabwendbares Ereignis“): nicht modelliert, die
  Wertung ist nicht als Eingabe geführt.
* § 10 Abs 2 Satz 2 (Schutz für den aufgeschobenen Karenzurlaub mit der Bekanntgabe nach § 7 Abs 4): nicht modelliert.
* § 4 Abs 2 Satz 2 (Betriebshilfe nach GSVG/BSVG): Die Zahl der verkürzten Tage ist eine Eingabe; Lesart: Der Beginn verschiebt
  sich um diese Tage nach hinten.
* § 4 Abs 4 zweiter Fall (Aufhebung des gemeinsamen Haushalts als Ende) und § 5 Abs 2 (Pflicht zur frühen Rückkehr): Tag und Wirkung
  der Aufhebung sind nicht festgelegt.
* § 5 Abs 1 Satz 1: Das Ende der Achtwochenfrist verschiebt `meldefristEnde` mit dem Rahmen als Eingabe (Lesart: Welcher Rahmen gilt, sagt das
  Landesgesetz nicht).
* § 6 Abs 1 Ziffer 2 (Zeitpunkt jedes Teils) und der Wechsel mit der Mutter: Eingaben in `teilungZulaessig`.
* § 7 Abs 2 (Schuleintritt nach dem siebenten Lebensjahr): Ob seine Voraussetzungen vorliegen, ist Eingabe.
* Folgen einer versäumten Meldung: Das Gesetz sagt nur, dass der Karenzurlaub gewährt werden kann (§ 5 Abs 1, § 6 Abs 3, § 7 Abs 5);
  wie der Dienstgeber sein Ermessen übt, ist nicht modelliert.
* §§ 8 und 11 bis 13 stehen in `NOeVKG.Teilzeit`.
* § 10 Abs 3 Z 2 und 3 (Ende durch andere Karenzen oder Teilzeit): nicht gerechnet. § 10 Abs 4 (sinngemäße Anwendung des NÖ
  Mutterschutz-Landesgesetzes): nicht geprüft.
* § 14 (einmalige Bezüge und Urlaubsanspruch nach dem NÖ Mutterschutz-Landesgesetz): nicht modelliert.
* § 15 (eigener Wirkungsbereich der Gemeinden) und § 16 (umgesetzte Richtlinien): keine Rechtsfolge für die Rechnung.
* § 17 Abs 1 und 3 (Inkrafttreten, Außerkrafttreten des NÖ EKUG): ohne Rechnung; Abs 2 ist in `gilt_fuer_geburt`.
* Tatsächliche Dauer des Verbotes der Mutter: Eingabe, das Modell rechnet nicht aus dem NÖ Mutterschutz-Landesgesetz.
* Geburt oder Beginn am 29., 30. oder 31. eines Monats und 29. Februar: Die Klemmregel ist eine Lesart (§ 902 Abs 2 ABGB nicht am
  Gesetzestext nachgelesen).
* Geburten nach dem 17. August 2021 wurden geprüft; davor nur über `gilt_fuer_geburt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5 Abs 1, 6, 7, 10 NÖ VKUG (Vater-Karenzurlaub), keine Entscheidung | `frueheste_karenz_beispiele`, `dauer_grenze_zwei_monate`, `aufschub_frist_beispiele`

namespace AustrianLawLean.NOeVKG.Karenzurlaub

open AustrianLawLean.Grundlagen

/-! ## Geltungsbeginn -/

/-- Gilt das Gesetz in der hier gerechneten Fassung für ein Kind, das am `geburt` geboren wurde? Vor dem 1. Jänner 2000 geboren:
`nein` (§ 17 Abs 2: es gilt das NÖ Eltern-Karenzurlaubsgesetz). Bis 17. August 2021: `offen`, weil die Vorfassung der §§ 2 und 5
nicht verglichen ist. -/
def gilt_fuer_geburt (geburt : Datum) : Wertung.Wertung :=
  if Datum.lt geburt ⟨2000, 1, 1⟩ then .nein
  else if Datum.le ⟨2021, 8, 18⟩ geburt then .ja else .offen

example : gilt_fuer_geburt ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : gilt_fuer_geburt ⟨2020, 3, 1⟩ = .offen := by decide +kernel
example : gilt_fuer_geburt ⟨2000, 1, 1⟩ = .offen ∧ gilt_fuer_geburt ⟨1999, 12, 31⟩ = .nein := by decide +kernel

/-! ## Anwendungsbereich und Anspruch (§§ 2, 3) -/

/-- Tatsachen zu § 2 und § 3. Keine Voreinstellungen: jede Angabe ist Pflicht; `vomBundGeregelt` ist eine Rechtsfrage. -/
structure Vater where
  /-- § 2 Satz 1: Dienstverhältnis zum Land Niederösterreich, zu einer NÖ Gemeinde oder einem NÖ Gemeindeverband. -/
  dienstverhaeltnisNOe : Bool
  /-- § 3: lebt mit dem Kind im gemeinsamen Haushalt. -/
  imHaushaltMitKind : Bool
  /-- § 2 Satz 1, zweiter Teil („soweit … nicht gesetzlich vom Bund zu regeln ist“). -/
  vomBundGeregelt : Wertung.Wertung
  /-- § 3 zweiter Halbsatz: Die Mutter ist zur selben Zeit in Karenz. -/
  mutterGleichzeitigInKarenz : Bool
  /-- § 6 Abs 2: Es geht um den einen gemeinsamen Monat beim ersten Wechsel. -/
  einMonatNachParagraph6Abs2 : Bool
  deriving Repr

/-- Anspruch nach § 3, soweit § 2 und § 3 die Tatsachen geben. Ohne Dienstverhältnis zum Land, zu einer Gemeinde oder einem Gemeindeverband oder ohne gemeinsamen Haushalt
gibt § 3 keinen Anspruch (`nein`); ebenso, wenn die Mutter zugleich in Karenz ist und nicht der Fall des § 6 Abs 2 vorliegt; ist das Dienstverhältnis vom Bund zu regeln, auch nicht (`nein`); ist das offen, bleibt es offen.
Die Frist des § 4 steht in den Funktionen unten. -/
def anspruchNachParagraph3 (v : Vater) : Wertung.Wertung :=
  if v.dienstverhaeltnisNOe && v.imHaushaltMitKind
      && (!v.mutterGleichzeitigInKarenz || v.einMonatNachParagraph6Abs2) then
    match v.vomBundGeregelt with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen
  else .nein

example : anspruchNachParagraph3 ⟨true, true, .nein, false, false⟩ = .ja := by decide +kernel
example : anspruchNachParagraph3 ⟨true, false, .nein, false, false⟩ = .nein := by decide +kernel
example : anspruchNachParagraph3 ⟨true, true, .offen, false, false⟩ = .offen := by decide +kernel

example : anspruchNachParagraph3 ⟨true, true, .nein, true, false⟩ = .nein ∧
    anspruchNachParagraph3 ⟨true, true, .nein, true, true⟩ = .ja := by decide +kernel

/-- Ausgewiesen: entfaltet nur die Definition. § 2 Satz 1 (zweiter Teil): Ein Dienstverhältnis, das vom Bund zu regeln ist, gibt keinen Anspruch nach diesem Gesetz. -/
theorem anspruch_nie_bei_bundesrecht (v : Vater) (h : v.vomBundGeregelt = .ja) :
    anspruchNachParagraph3 v ≠ .ja := by
  unfold anspruchNachParagraph3
  rw [h]
  split <;> decide

/-! ## Beginn des Karenzurlaubes (§ 4 Abs 1 und 2) -/

/-- Tatsachen zur Geburt. Der Tag des Ablaufs des Beschäftigungsverbotes der Mutter ist Eingabe; er zählt nur, wenn `mutterAnspruch` gilt. -/
structure Geburt where
  /-- Tag der Geburt. -/
  datum : Datum
  /-- § 4 Abs 2 Satz 1: Früh-, Mehrlings- oder Kaiserschnittgeburt (zwölf statt acht Wochen). -/
  fruehMehrlingKaiserschnitt : Bool
  /-- § 4 Abs 1: die Mutter hat einen Anspruch auf Karenzurlaub nach dem NÖ Mutterschutz-Landesgesetz (oder gleichartigem Recht). -/
  mutterAnspruch : Bool
  /-- § 4 Abs 1: letzter Tag des gesetzlichen Beschäftigungsverbotes der Mutter (Tatsache aus dem Mutterschutzrecht). -/
  letzterTagVerbot : Datum
  /-- § 4 Abs 2 Satz 2: Tage, um die sich die Achtwochenfrist vor der Geburt bei einer Betriebshilfe nach GSVG oder BSVG verkürzt
  hat (sonst 0). Zählt nur, wenn die Mutter keinen Anspruch hat. -/
  verkuerzungTage : Nat

/-- Der früheste Beginn nach § 4 Abs 1 (Mutter mit Anspruch: am Tag nach dem letzten Tag ihres Verbotes) und Abs 2 (sonst acht Wochen
nach der Geburt, bei Früh-, Mehrlings- oder Kaiserschnittgeburt zwölf Wochen). Zählweise: der Ablauf der Wochen ist der letzte
Tag der Frist, der Beginn ist der Tag danach. -/
def fruehesterBeginn (g : Geburt) : Datum :=
  if g.mutterAnspruch then g.letzterTagVerbot.plusTage 1
  else if g.fruehMehrlingKaiserschnitt then g.datum.plusTage (12 * 7 + 1 + g.verkuerzungTage)
  else g.datum.plusTage (8 * 7 + 1 + g.verkuerzungTage)

/-- Beispielgeburt: 1. März 2027, Mutter ohne Anspruch, keine Frühgeburt. -/
def geburtBeispiel : Geburt := ⟨⟨2027, 3, 1⟩, false, false, ⟨2027, 1, 1⟩, 0⟩

/-- Dieselbe Geburt als Frühgeburt. -/
def fruehgeburtBeispiel : Geburt := ⟨⟨2027, 3, 1⟩, true, false, ⟨2027, 1, 1⟩, 0⟩

/-- Die Mutter hat Anspruch, ihr Verbot endet am 10. Mai 2027. -/
def mutterBeispiel : Geburt := ⟨⟨2027, 3, 1⟩, false, true, ⟨2027, 5, 10⟩, 0⟩

theorem frueheste_karenz_beispiele :
    fruehesterBeginn geburtBeispiel = ⟨2027, 4, 27⟩ ∧
    fruehesterBeginn fruehgeburtBeispiel = ⟨2027, 5, 25⟩ ∧
    fruehesterBeginn mutterBeispiel = ⟨2027, 5, 11⟩ := by decide +kernel

example : fruehesterBeginn { geburtBeispiel with verkuerzungTage := 3 } = ⟨2027, 4, 30⟩ := by decide +kernel

/-! ## Letzter Tag einer Monatsfrist -/

/-- Letzter Tag einer Frist von `n` Monaten ab `d`: der Tag vor dem gleichen Tag `n` Monate später; fehlt dieser Tag im Zielmonat,
der letzte Tag des Monats (Klemmregel, ohne einen weiteren Tag abzuziehen). -/
def fristEnde (d : Datum) (n : Nat) : Datum :=
  let z := d.plusMonate n
  if z.tag < d.tag then z else z.vortag

example : fristEnde ⟨2028, 2, 29⟩ 24 = ⟨2030, 2, 28⟩ := by decide +kernel
example : fristEnde ⟨2027, 5, 31⟩ 21 = ⟨2029, 2, 28⟩ := by decide +kernel
example : fristEnde ⟨2026, 12, 31⟩ 2 = ⟨2027, 2, 28⟩ := by decide +kernel

/-! ## Dauer (§ 4 Abs 3) -/

/-- § 4 Abs 3: mindestens zwei Monate. Lesart: der Karenzurlaub von `beginn` bis `ende` (einschließlich) reicht, wenn `ende` nicht vor
dem letzten Tag der Zweimonatsfrist liegt (`fristEnde`). -/
def dauerZweiMonateReicht (beginn ende : Datum) : Bool :=
  Datum.le (fristEnde beginn 2) ende

/-- Grenze auf beiden Seiten: der 30. April 2027 reicht für einen Beginn am 1. März 2027, der 29. April nicht; ein Monat für denselben Beginn nicht. -/
theorem dauer_grenze_zwei_monate :
    dauerZweiMonateReicht ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = true ∧
    dauerZweiMonateReicht ⟨2027, 3, 1⟩ ⟨2027, 4, 29⟩ = false ∧
    dauerZweiMonateReicht ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    dauerZweiMonateReicht ⟨2026, 12, 31⟩ ⟨2027, 2, 27⟩ = false ∧
    dauerZweiMonateReicht ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true := by decide +kernel

/-! ## Ende (§ 4 Abs 4 erster Fall) -/

/-- § 4 Abs 4 erster Fall: spätestens mit dem Ablauf des zweiten Lebensjahres des Kindes, nach § 6 Abs 2 einen Monat früher, wenn
der gemeinsame Monat genommen wurde. Der zweite Fall (Aufhebung des Haushalts) ist nicht modelliert. -/
def spaetestesEnde (geburt : Datum) (gemeinsamerMonat : Bool) : Datum :=
  fristEnde geburt (if gemeinsamerMonat then 23 else 24)

example : spaetestesEnde ⟨2027, 3, 1⟩ false = ⟨2029, 2, 28⟩ ∧ spaetestesEnde ⟨2027, 3, 1⟩ true = ⟨2029, 1, 31⟩ := by
  decide +kernel

/-! ## Teilung (§ 6 Abs 1 Satz 1 und Ziffer 1) -/

/-- § 6 Abs 1 Ziffer 1 und die Zahl der Teile. Lesart: höchstens drei Teile für beide Eltern zusammen, die sich abwechseln, also
höchstens zwei des Vaters; jeder Teil mindestens zwei Monate. Die Liste sind die Teile des Vaters in ganzen Monaten. -/
def teileZahlUndDauerPassen (teileVaterMonate : List Nat) : Bool :=
  !teileVaterMonate.isEmpty && teileVaterMonate.length ≤ 2 && teileVaterMonate.all (fun m => 2 ≤ m)

/-- § 6 Abs 1: Ist die Teilung zulässig? Neben Zahl und Länge der Teile verlangt das Gesetz, dass abwechselnd mit der Mutter geteilt
wird (`wechselMitMutter`) und dass jeder Teil zu einem Zeitpunkt nach § 4 Abs 1 oder 2 oder unmittelbar nach einem Karenzurlaub der
Mutter angetreten wird (Ziffer 2, `jederTeilRechtzeitigBegonnen`). Beides sind Eingaben; unbekannt gibt `offen`. -/
def teilungZulaessig (teileVaterMonate : List Nat) (wechselMitMutter jederTeilRechtzeitigBegonnen : Wertung.Wertung) : Wertung.Wertung :=
  if teileZahlUndDauerPassen teileVaterMonate then Wertung.Wertung.und wechselMitMutter jederTeilRechtzeitigBegonnen else .nein

theorem teilung_grenzen_noe_vater :
    teilungZulaessig [2, 2] .ja .ja = .ja ∧
    teilungZulaessig [2, 2] .ja .nein = .nein ∧
    teilungZulaessig [2, 2] .nein .ja = .nein ∧
    teilungZulaessig [2, 2] .ja .offen = .offen ∧
    teilungZulaessig [2, 2, 2] .ja .ja = .nein ∧
    teilungZulaessig [2, 1] .ja .ja = .nein ∧
    teilungZulaessig [2] .ja .ja = .ja ∧
    teilungZulaessig [] .ja .ja = .nein := by decide +kernel

/-! ## Aufgeschobener Karenzurlaub (§ 7 Abs 1) -/

/-- § 7 Abs 1 Satz 2: Aufgeschobener Karenzurlaub kann nur in Anspruch genommen werden, wenn der (vorangehende, nicht aufgeschobene)
Karenzurlaub spätestens mit dem Ablauf des 21. Lebensmonates des Kindes (nur der Vater) bzw. des 18. Lebensmonates (auch die Mutter)
beendet wird; nach § 6 Abs 2 einen Monat früher, wenn der gemeinsame Monat genommen wurde. -/
def aufschubFrist (geburt : Datum) (auchMutter gemeinsamerMonat : Bool) : Datum :=
  fristEnde geburt ((if auchMutter then 18 else 21) - (if gemeinsamerMonat then 1 else 0))

/-- Der nicht aufgeschobene Karenzurlaub, der vor dem aufgeschobenen Teil endet (`ende`), hält die Frist ein, wenn er nicht nach ihr endet.
Höchstmaß und Verbrauchsgrenze prüft `aufgeschobenerVerbrauchZulaessig`. -/
def aufschubFristEingehalten (geburt ende : Datum) (auchMutter gemeinsamerMonat : Bool) : Bool :=
  Datum.le ende (aufschubFrist geburt auchMutter gemeinsamerMonat)

theorem aufschub_frist_beispiele :
    aufschubFrist ⟨2027, 3, 1⟩ false false = ⟨2028, 11, 30⟩ ∧
    aufschubFrist ⟨2027, 3, 1⟩ true false = ⟨2028, 8, 31⟩ ∧
    aufschubFrist ⟨2027, 3, 1⟩ false true = ⟨2028, 10, 31⟩ ∧
    aufschubFrist ⟨2027, 3, 1⟩ true true = ⟨2028, 7, 31⟩ ∧
    aufschubFristEingehalten ⟨2027, 3, 1⟩ ⟨2028, 11, 30⟩ false false = true ∧
    aufschubFristEingehalten ⟨2027, 3, 1⟩ ⟨2028, 12, 1⟩ false false = false := by decide +kernel

/-! ## Kündigungs- und Entlassungsschutz (§ 10 Abs 1 bis 3 Z 1) -/

/-- § 10 Abs 2: der Schutz beginnt mit der Bekanntgabe, nicht vor der Geburt. Der spätere der beiden Tage zählt. -/
def schutzBeginn (geburt bekanntgabe : Datum) : Datum :=
  if Datum.le geburt bekanntgabe then bekanntgabe else geburt

/-- § 10 Abs 3 Z 1: der Schutz endet vier Wochen nach dem Ende des Karenzurlaubes. Lesart: der letzte Tag des Schutzes ist der 28. Tag
nach dem letzten Karenztag. -/
def schutzEnde (karenzEnde : Datum) : Datum := karenzEnde.plusTage (4 * 7)

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem schutz_nie_vor_geburt (geburt bekanntgabe : Datum) :
    Datum.le geburt (schutzBeginn geburt bekanntgabe) = true := by
  unfold schutzBeginn
  split
  · assumption
  · simp [Datum.le]

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem schutz_vor_geburt_bekanntgabe (geburt bekanntgabe : Datum) (h : Datum.le geburt bekanntgabe = false) :
    schutzBeginn geburt bekanntgabe = geburt := by
  unfold schutzBeginn
  simp [h]

example : schutzBeginn ⟨2027, 3, 1⟩ ⟨2026, 12, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel
example : schutzBeginn ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ := by decide +kernel
example : schutzEnde ⟨2027, 6, 30⟩ = ⟨2027, 7, 28⟩ := by decide +kernel

/-! ## Meldung an den Dienstgeber (§ 5 Abs 1) -/

/-- § 5 Abs 1 Satz 1: bei frühestem Beginn spätestens acht Wochen nach der Geburt, der 56. Tag nach der Geburt. Die Verschiebung auf
einen Werktag rechnet `meldefristEnde`. -/
def meldefristFruehesterBeginn (geburt : Datum) : Datum := geburt.plusTage (8 * 7)

example : meldefristFruehesterBeginn ⟨2027, 3, 1⟩ = ⟨2027, 4, 26⟩ := by decide +kernel

/-- Das Ende der Achtwochenfrist nach der Verschiebung; die Regel `r` (Rahmen) ist eine Eingabe. Vor 2000 `none` (die
Tageszählung beginnt 2000). -/
def meldefristEnde (r : Fristende.Regel) (k : Fristende.Fristkalender) (geburt : Datum) : Option Fristende.Ende :=
  if geburt.jahr < 2000 then none else some (r.ende k (meldefristFruehesterBeginn geburt).toTag)

/-- Geburt am 6. März 2027: Der 56. Tag ist Samstag, der 1. Mai; letzter Tag ist Montag, der 3. Mai. -/
example : meldefristEnde .art5 Fristende.kalender2026 ⟨2027, 3, 6⟩ = some (.am (Datum.toTag ⟨2027, 5, 3⟩)) := by
  decide +kernel

/-! ## Meldefristen mit Monaten vor einem Tag (§ 5 Abs 1, § 6 Abs 3, § 7 Abs 4) -/

/-- Der Tag `n` Monate vor `e`: gleicher Tag; fehlt er im Zielmonat, dessen letzter Tag. -/
def monateVor (n : Nat) (e : Datum) : Datum :=
  let gm := e.jahr * 12 + (e.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min e.tag (Datum.tageImMonat j m)⟩

/-- Die zweite Zählweise am Monatsletzten: der Letzte des Zielmonats; sonst wie `monateVor`. -/
def monateVorSpaet (n : Nat) (e : Datum) : Datum :=
  let z := monateVor n e
  if e.tag == Datum.tageImMonat e.jahr e.monat then ⟨z.jahr, z.monat, Datum.tageImMonat z.jahr z.monat⟩ else z

/-- Ist eine Bekanntgabe am Tag `tag` spätestens `n` Monate vor dem Tag `e` erfolgt? Zurückberechnet (`Fristfunktion.rueckwaerts`):
ein freier Tag rückt nie auf einen späteren; zwischen dem rechnerischen Tag und dem Werktag davor und zwischen den beiden
Zählweisen am Monatsletzten ist es `offen`. Vor 2000 `offen`. -/
def spaetestensMonateVor (n : Nat) (e tag : Datum) : Wertung.Wertung :=
  if e.jahr < 2001 || tag.jahr < 2000 then .offen
  else
    let k := Fristende.argKalender
    let frueh := (Fristende.Fristfunktion.rueckwaerts.ende k (monateVor n e).toTag).frueh
    let spaet := (Fristende.Fristfunktion.rueckwaerts.ende k (monateVorSpaet n e).toTag).spaet
    (Fristende.Ende.aus frueh spaet).rechtzeitig tag.toTag

/-- § 5 Abs 1 Satz 4: Bei späterem Antritt (die Mutter hat keinen Anspruch) spätestens drei Monate vor dem Antritt. -/
def meldungSpaetererAntritt (antritt tag : Datum) : Wertung.Wertung := spaetestensMonateVor 3 antritt tag

/-- § 5 Abs 1 Satz 2: Die Verlängerung spätestens drei Monate vor dem Ende des Karenzurlaubes, dauert er weniger als drei Monate
(Lesart: `ende` vor dem letzten Tag der Dreimonatsfrist ab `beginn`), spätestens zwei Monate davor. -/
def meldungVerlaengerung (beginn ende tag : Datum) : Wertung.Wertung :=
  spaetestensMonateVor (if Datum.le (fristEnde beginn 3) ende then 3 else 2) ende tag

/-- § 6 Abs 3 Satz 1 und 2: Im Anschluss an die Karenz der Mutter spätestens drei Monate vor deren Ende. Hat die Mutter ihre Karenz im
Anschluss an ein Beschäftigungsverbot angetreten und dauert sie weniger als drei Monate, spätestens am Ende des Verbotes
(`verbotEnde` ist dann sein letzter Tag, sonst `none`). Endet das Verbot an einem freien Tag, ist eine Meldung bis zum nächsten Werktag
`offen`, denn der Text sagt nicht, ob sich das Ende verschiebt. -/
def meldungNachMutter (mutterBeginn mutterEnde : Datum) (verbotEnde : Option Datum) (tag : Datum) : Wertung.Wertung :=
  match verbotEnde with
  | some v =>
    if Datum.le (fristEnde mutterBeginn 3) mutterEnde then spaetestensMonateVor 3 mutterEnde tag
    else if v.jahr < 2000 || tag.jahr < 2000 then .offen
    else if Datum.le tag v then .ja
    else if tag.toTag ≤ (Fristende.Regel.art5.ende Fristende.argKalender v.toTag).spaet then .offen
    else .nein
  | none => spaetestensMonateVor 3 mutterEnde tag

/-- § 7 Abs 4 Satz 1: Die Absicht, aufgeschobenen Karenzurlaub zu nehmen, spätestens zu einem Zeitpunkt nach § 5 Abs 1 oder § 6 Abs 3
(`andereFrist`: ob dieser gewahrt ist) oder drei Monate vor Ende des eigenen Karenzurlaubes. Welcher der beiden gilt, sagt das
Gesetz nicht: nur wenn beide gleich ausgehen, gibt es `ja` oder `nein`. -/
def meldungAufschubAbsicht (eigenesEnde tag : Datum) (andereFrist : Wertung.Wertung) : Wertung.Wertung :=
  let e := spaetestensMonateVor 3 eigenesEnde tag
  if e == andereFrist then e else .offen

/-- § 7 Abs 4 Satz 2: Den Beginn des aufgeschobenen Karenzurlaubes spätestens drei Monate vor dem gewünschten Zeitpunkt. -/
def meldungAufschubBeginn (gewuenschterBeginn tag : Datum) : Wertung.Wertung := spaetestensMonateVor 3 gewuenschterBeginn tag

/-- § 7 Abs 1 Satz 1 und Abs 2: Der aufgeschobene Teil darf höchstens drei Monate dauern und muss bis zum Ablauf des siebenten
Lebensjahres verbraucht sein; darüber hinaus nur, wenn die Voraussetzungen des Abs 2 (später Schuleintritt, Antritt spätestens am
Tag des Schuleintritts) erfüllt sind (Eingabe). -/
def aufgeschobenerVerbrauchZulaessig (geburt beginn ende : Datum) (abs2Erfuellt : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt (fristEnde beginn 3) ende then .nein
  else if Datum.le ende (fristEnde geburt 84) then .ja
  else abs2Erfuellt

/-- Die Meldung für den Antritt am 1. Juni 2027: drei Monate davor ist Montag, der 1. März 2027. -/
theorem meldung_spaeterer_antritt_grenze :
    meldungSpaetererAntritt ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ meldungSpaetererAntritt ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-- Am Monatsletzten bleiben beide Zählweisen offen: Ende 30. April, drei Monate davor 30. oder 31. Jänner 2027; der 31. ist ein
Sonntag, der 29. ein Freitag. -/
example : meldungSpaetererAntritt ⟨2027, 4, 30⟩ ⟨2027, 1, 29⟩ = .ja ∧ meldungSpaetererAntritt ⟨2027, 4, 30⟩ ⟨2027, 1, 31⟩ = .offen ∧
    meldungSpaetererAntritt ⟨2027, 4, 30⟩ ⟨2027, 2, 1⟩ = .nein := by decide +kernel

/-- Karenz von zwei Monaten (1. März bis 30. April 2027): zwei Monate davor; eine längere (bis 31. Juli 2027): drei Monate davor. -/
example : meldungVerlaengerung ⟨2027, 3, 1⟩ ⟨2027, 4, 29⟩ ⟨2027, 3, 1⟩ = .nein ∧
    meldungVerlaengerung ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ ⟨2027, 2, 26⟩ = .ja ∧
    meldungVerlaengerung ⟨2027, 3, 1⟩ ⟨2027, 7, 15⟩ ⟨2027, 4, 15⟩ = .ja ∧
    meldungVerlaengerung ⟨2027, 3, 1⟩ ⟨2027, 7, 15⟩ ⟨2027, 4, 16⟩ = .nein := by decide +kernel

/-- § 6 Abs 3 Satz 2: kurze Karenz der Mutter nach dem Verbot: bis zum letzten Tag des Verbotes. -/
example : meldungNachMutter ⟨2027, 5, 11⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 10⟩ = .ja ∧
    meldungNachMutter ⟨2027, 5, 11⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = .nein ∧
    meldungNachMutter ⟨2027, 5, 11⟩ ⟨2027, 11, 15⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 8, 13⟩ = .ja := by decide +kernel

/- Vor 2000 (Tageszählung) ist die Meldung bis zum Ende des Verbotes `offen`, ab dem 1. Jänner 2000 gerechnet. -/
example : meldungNachMutter ⟨2000, 1, 3⟩ ⟨2000, 2, 1⟩ (some ⟨1999, 12, 15⟩) ⟨2000, 1, 3⟩ = .offen ∧
    meldungNachMutter ⟨2000, 3, 2⟩ ⟨2000, 5, 1⟩ (some ⟨2000, 3, 1⟩) ⟨2000, 3, 1⟩ = .ja ∧
    meldungNachMutter ⟨2000, 3, 2⟩ ⟨2000, 5, 1⟩ (some ⟨2000, 3, 1⟩) ⟨1999, 12, 31⟩ = .offen := by decide +kernel

/- Endet das Verbot am Sonntag, dem 2. Mai 2027, ist die Meldung am Montag nicht sicher verspätet, am Dienstag schon. -/
example : meldungNachMutter ⟨2027, 5, 3⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 2⟩) ⟨2027, 5, 2⟩ = .ja ∧
    meldungNachMutter ⟨2027, 5, 3⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 2⟩) ⟨2027, 5, 3⟩ = .offen ∧
    meldungNachMutter ⟨2027, 5, 3⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 2⟩) ⟨2027, 5, 4⟩ = .nein := by decide +kernel

example : meldungAufschubAbsicht ⟨2027, 6, 15⟩ ⟨2027, 3, 1⟩ .ja = .ja ∧ meldungAufschubAbsicht ⟨2027, 6, 15⟩ ⟨2027, 3, 1⟩ .nein = .offen ∧
    meldungAufschubBeginn ⟨2030, 9, 2⟩ ⟨2030, 6, 3⟩ = .nein := by decide +kernel

/-- Aufschub: drei Monate ja, mehr nein; nach dem siebenten Lebensjahr nur mit Abs 2. -/
example : aufgeschobenerVerbrauchZulaessig ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2030, 3, 31⟩ .nein = .ja ∧
    aufgeschobenerVerbrauchZulaessig ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ .ja = .nein ∧
    aufgeschobenerVerbrauchZulaessig ⟨2027, 3, 1⟩ ⟨2034, 1, 1⟩ ⟨2034, 2, 28⟩ .nein = .ja ∧
    aufgeschobenerVerbrauchZulaessig ⟨2027, 3, 1⟩ ⟨2034, 1, 2⟩ ⟨2034, 3, 1⟩ .nein = .nein ∧
    aufgeschobenerVerbrauchZulaessig ⟨2027, 3, 1⟩ ⟨2034, 1, 2⟩ ⟨2034, 3, 1⟩ .offen = .offen := by decide +kernel

/-- § 5 Abs 1 letzter Satz: Bei versäumter Frist „kann“ der Karenzurlaub gewährt werden, „sofern nicht zwingende dienstliche Gründe
entgegenstehen“. Nur ein ‚kann‘, kein Anspruch. `ja` heißt: die Versäumnis hindert die Gewährung nicht (keine zwingenden Gründe), `nein`: sie hindert, `offen`: offen. Gilt ebenso für die Fristen des § 6 Abs 3 (Satz 3) und des § 7 Abs 4 (Abs 5). -/
def versaeumnisHindertNicht (zwingendeGruende : Wertung.Wertung) : Wertung.Wertung :=
  match zwingendeGruende with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem versaeumnis_offen_bleibt : versaeumnisHindertNicht .offen = .offen := by decide +kernel

/-- Ränder der Meldefristen: ohne Beschäftigungsverbot und bei genau drei Monaten Karenz zählt die Frist vor dem Ende; kürzer zählt das
    Ende des Verbotes bzw. die Zweimonatsfrist. Vor 2000 bzw. 2001 `offen`. -/
theorem meldefristen_raender :
    meldungNachMutter ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ none ⟨2027, 3, 1⟩ = .ja ∧
    meldungNachMutter ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ none ⟨2027, 3, 2⟩ = .nein ∧
    meldungNachMutter ⟨2027, 5, 11⟩ ⟨2027, 8, 10⟩ (some ⟨2027, 5, 20⟩) ⟨2027, 5, 10⟩ = .ja ∧
    meldungNachMutter ⟨2027, 5, 11⟩ ⟨2027, 8, 10⟩ (some ⟨2027, 5, 20⟩) ⟨2027, 5, 15⟩ = .nein ∧
    meldungNachMutter ⟨2027, 5, 11⟩ ⟨2027, 8, 9⟩ (some ⟨2027, 5, 20⟩) ⟨2027, 5, 15⟩ = .ja ∧
    meldungVerlaengerung ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 3, 30⟩ = .nein ∧
    meldungVerlaengerung ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩ ⟨2027, 3, 30⟩ = .ja ∧
    meldungAufschubAbsicht ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ .ja = .ja ∧ meldungAufschubAbsicht ⟨2027, 6, 15⟩ ⟨2027, 3, 16⟩ .nein = .nein ∧
    meldungAufschubBeginn ⟨2030, 9, 2⟩ ⟨2030, 5, 31⟩ = .ja ∧ meldungAufschubBeginn ⟨2030, 9, 2⟩ ⟨2030, 6, 3⟩ = .nein ∧
    meldungSpaetererAntritt ⟨2000, 12, 1⟩ ⟨2000, 1, 3⟩ = .offen ∧ meldungSpaetererAntritt ⟨2001, 6, 1⟩ ⟨1999, 12, 1⟩ = .offen ∧
    meldungSpaetererAntritt ⟨2001, 3, 1⟩ ⟨2000, 12, 1⟩ = .ja ∧ meldungSpaetererAntritt ⟨2001, 6, 1⟩ ⟨2000, 1, 3⟩ = .ja ∧
    gilt_fuer_geburt ⟨2021, 8, 17⟩ = .offen ∧ gilt_fuer_geburt ⟨2021, 8, 18⟩ = .ja ∧
    meldungSpaetererAntritt ⟨2027, 6, 30⟩ ⟨2027, 3, 31⟩ = .offen := by decide +kernel

end AustrianLawLean.NOeVKG.Karenzurlaub

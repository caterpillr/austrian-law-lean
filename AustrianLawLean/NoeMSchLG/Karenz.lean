import AustrianLawLean.NoeMSchLG.Mutterschutz
import AustrianLawLean.NOeVKG.Teilzeit

/-!
# NÖ Mutterschutz-Landesgesetz: Teilung, Aufschub, Adoption, Verhinderung und spätere Karenz (§§ 15a bis 15d, 15h)

Keine Rechtsauskunft. Siehe README.

Annahme (§ 1, nicht geprüft): Die Bedienstete steht in einem Dienstverhältnis zum Land, zu einer Gemeinde oder einem
Gemeindeverband in Niederösterreich und ist nicht in einem Betrieb tätig; keine Ausnahme des § 1 Abs 3 greift.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Mutterschutz-Landesgesetz, Gesetzesnummer 20000554, Abruf am 28. Dezember 2026,
Fassung am 29. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Dokumentnummern:
§ 15a (`LNO40003732`), § 15b (`LNO40003733`), § 15c (`LNO40057641`), § 15d (`LNO40057642`), § 15h (`LNO40057646`).
§§ 15a und 15b gelten seit 1. Jänner 2015, die übrigen seit 18. August 2021.

Zitate (Wortlaut der Fassung):
* **§ 15a Abs 2**: „wobei in diesem Fall der Anspruch auf Karenzurlaub ein Monat vor dem in § 15 Abs. 3 bzw. § 15b Abs. 1 genannten
  Zeitpunkt endet.“
* **§ 15b Abs 2**: „wenn der Schuleintritt des Kindes zu einem späteren Zeitpunkt als drei Monate vor dem Ablauf des siebenten
  Lebensjahres erfolgt und der aufgeschobene Karenzurlaub spätestens mit dem Tag des Schuleintritts angetreten wird.“
* **§ 15d Abs 2**: „Ein unvorhersehbares und unabwendbares Ereignis liegt nur vor bei:“

Die Meldefristen und das Ende der Lebensmonate folgen den Lesarten von `NOeVKG.Karenzurlaub` (dort im Kopf). Die
COVID-19-Gesetze des Frühjahrs 2020 betreffen Fristen vor Behörden und Gerichten, nicht die Meldungen an den Dienstgeber.

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach ‚NÖ Mutterschutz-Landesgesetz‘ (VwGH) und ‚MSchLG‘ (VwGH, LVwG, VfGH) sowie
‚Mutterschutz-Landesgesetz‘ (LVwG): Die Treffer betreffen den Geltungsbereich (§ 1) und eine Regelung über den Rückersatz von
Ausbildungskosten, keine der hier gerechneten Bestimmungen. Der VfGH wurde nach dem vollen Titel nicht abgefragt.

## Geltungsbeginn

§§ 15a und 15b stehen in der gerechneten Fassung seit 1. Jänner 2015, §§ 15c, 15d und 15h seit 18. August 2021; die
Vorfassungen von §§ 15c, 15d und 15h bis 17. August 2021 (`LNO40003734`, `LNO40003735`, `LNO40003739`) nennen den Vater statt
des anderen Elternteils, § 15c verlangte bei der Pflege die Absicht der Annahme an Kindes statt. Sie sind nicht gerechnet. `adoptivAnspruch` und `verhinderungsAnspruch` geben für eine Übernahme bzw. ein Ereignis davor
`none`; `spaetereKarenzMutterBis` übernimmt die Grenze von `NOeVKG.Teilzeit.spaetereKarenzBis`; die übrigen Funktionen dieses
Moduls prüfen den 18. August 2021 nicht.

## Befunde

* **Verhinderung des anderen Elternteils (§ 15d): die Liste der Ereignisse ist abschließend** (`verhinderung_nur_aufgezaehlt`).
* **Gemeinsamer Monat beim ersten Wechsel: Der Karenzurlaub endet dann einen Monat früher** (§ 15a Abs 2).

## Mutation

`verhinderungsAnspruch`: Der Überlebende vertauscht die Reihenfolge in `Wertung.und` und ist gleichwertig.

## Nicht modelliert

* § 15a Abs 1 Satz 3 (Zeitpunkt jedes Teils), § 15a Abs 3 letzter Satz (Ermessen bei versäumter Frist).
* § 15b Abs 3 (Geburt eines weiteren Kindes) und Abs 4 letzter Satz (Ermessen).
* § 15c Abs 2 (Beginn und unverzügliche Meldung), Abs 3 zweiter bis vierter Satz (Teilung und Aufschub) und Abs 4
  (Kündigungsschutz).
* § 15d Abs 4 und 5 (Anspruch trotz bereits genommener Karenz, Nachweis): keine Rechnung.
* § 15e (einmalige Bezüge, Dienstzeit, Urlaubsmaß) und die Beendigung der Karenz bei Wegfall des Haushalts (§ 15e Abs 4).
-/

-- Modultabelle: §§ 15a bis 15d, 15h NÖ MSchLG (Teilung, Aufschub, Adoption, Verhinderung), keine Entscheidung | `verhinderung_nur_aufgezaehlt`, `aufschub_schuleintritt_grenzen`

namespace AustrianLawLean.NoeMSchLG.Karenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Karenzurlaub
open AustrianLawLean.NOeVKG.Teilzeit

/-! ## Teilung mit dem Vater (§ 15a) -/

/-- § 15a Abs 1: Der Karenzurlaub kann zweimal mit dem Vater geteilt werden, jeder Teil der Mutter muss mindestens zwei Monate
dauern. Lesart wie bei den Vätern: höchstens zwei Teile der Mutter. Die Liste sind die Teile der Mutter in ganzen Monaten.

@key 20000554/p15a@LNO40003732/abs1 -/
def teileMutterPassen (teileMonate : List Nat) : Bool := teileZahlUndDauerPassen teileMonate

example : teileMutterPassen [2, 2] = true ∧ teileMutterPassen [2, 1] = false ∧ teileMutterPassen [2, 2, 2] = false := by
  decide +kernel

/-- § 15a Abs 2 und § 15 Abs 3: Der letzte Tag, an dem der Karenzurlaub der Mutter enden kann; mit gemeinsamem Monat ein Monat
früher. `none` vor dem 1. Jänner 2015.

@key 20000554/p15a@LNO40003732/abs2 -/
def karenzEndeMitMonat (geburt : Datum) (gemeinsamerMonat : Bool) : Option Datum :=
  if Datum.lt geburt ⟨2015, 1, 1⟩ then none else some (spaetestesEnde geburt gemeinsamerMonat)

example : karenzEndeMitMonat ⟨2027, 3, 1⟩ false = some ⟨2029, 2, 28⟩ ∧ karenzEndeMitMonat ⟨2027, 3, 1⟩ true = some ⟨2029, 1, 31⟩ := by
  decide +kernel

/-- § 15a Abs 3: Karenzurlaub im Anschluss an den des Vaters: spätestens drei Monate vor dessen Ende; hat der Vater seine Karenz
im Anschluss an das Beschäftigungsverbot angetreten und dauert sie weniger als drei Monate, spätestens am Ende des Verbotes
(`verbotEnde`, sonst `none`). Dieselbe Regel wie für den Vater in § 6 Abs 3 NÖ VKUG, daher dieselbe Rechnung
(`meldungNachMutter`), auch bei freiem letzten Tag.

@key 20000554/p15a@LNO40003732/abs3 -/
def meldungNachVater (vaterBeginn vaterEnde : Datum) (verbotEnde : Option Datum) (tag : Datum) : Wertung.Wertung :=
  meldungNachMutter vaterBeginn vaterEnde verbotEnde tag

/-- Endet das Verbot am Sonntag, dem 2. Mai 2027, ist die Meldung am Montag nicht sicher verspätet. -/
example : meldungNachVater ⟨2027, 5, 3⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 2⟩) ⟨2027, 5, 3⟩ = .offen ∧
    meldungNachVater ⟨2027, 5, 3⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 2⟩) ⟨2027, 5, 4⟩ = .nein := by decide +kernel

example : meldungNachVater ⟨2027, 5, 11⟩ ⟨2027, 11, 15⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 8, 13⟩ = .ja ∧
    meldungNachVater ⟨2027, 5, 11⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = .nein := by decide +kernel

/-- § 15a Abs 5 Z 1: Der Schutz endet vier Wochen nach dem Ende des jeweiligen Teiles, also auch nach dem des zweiten.

@key 20000554/p15a@LNO40003732/abs5 -/
def teilschutzEnde (teilEndeTag : Datum) : Datum := schutzEnde teilEndeTag

example : teilschutzEnde ⟨2027, 8, 31⟩ = ⟨2027, 9, 28⟩ ∧ teilschutzEnde ⟨2028, 8, 31⟩ = ⟨2028, 9, 28⟩ := by decide +kernel

/-- § 15a Abs 5 Z 2: Ist die Mutter an einem Tag zwischen den beiden Teilen geschützt? Bis vier Wochen nach dem ersten Teil ja (Z 1).
Danach ja, wenn der zweite Teil bis zum Ende der Frist des § 4 Abs 1 bekannt gegeben war (Lesart: Z 2 erstreckt den Schutz über die
Zwischenzeit, sonst hätte sie neben Z 1 keinen Inhalt); ohne diese Bekanntgabe `offen`, weil der Schutz für den zweiten Teil mit
dessen späterer Bekanntgabe beginnen kann (Abs 4).

@key 20000554/p15a@LNO40003732/abs5 -/
def schutzZwischenTeilen (ersterTeilEnde tag : Datum) (zweiterFristgerecht : Bool) : Wertung.Wertung :=
  if Datum.le tag (schutzEnde ersterTeilEnde) then .ja else if zweiterFristgerecht then .ja else .offen

example : schutzZwischenTeilen ⟨2027, 8, 31⟩ ⟨2027, 9, 28⟩ false = .ja ∧ schutzZwischenTeilen ⟨2027, 8, 31⟩ ⟨2027, 9, 29⟩ false = .offen ∧
    schutzZwischenTeilen ⟨2027, 8, 31⟩ ⟨2027, 9, 29⟩ true = .ja := by decide +kernel

/-! ## Aufschub (§ 15b Abs 1, 2 und 4)

Die Voraussetzung des § 15b Abs 1 (Ende des Karenzurlaubes mit dem 21. bzw. 18. Monat) rechnet `Mutterschutz.aufschubZeitlichMoeglich`.

@nicht-modelliert 20000554/p15b@LNO40003733/abs3: Die Geburt eines weiteren Kindes hindert den Verbrauch nicht; keine Funktion hier fragt
nach weiteren Geburten.
-/

/-- § 15b Abs 1 mit § 15a Abs 2: Haben Mutter und Vater den gemeinsamen Monat genommen, muss der Karenzurlaub einen Monat früher
geendet haben (20. statt 21., 17. statt 18. Monat). Lesart: Der „in § 15 Abs. 3 bzw. § 15b Abs. 1 genannten Zeitpunkt“ meint hier diese beiden Zeitpunkte, wie beim
Vater in `NOeVKG.Karenzurlaub.aufschubFrist`. Ohne gemeinsamen Monat wie `Mutterschutz.aufschubZeitlichMoeglich`. `ja` heißt nur,
dass diese zeitliche Voraussetzung nicht entgegensteht.

@key 20000554/p15a@LNO40003732/abs2 -/
def aufschubNachGemeinsamemMonat (geburt karenzEndeTag : Datum) (vaterAuchAufschub gemeinsamerMonat : Bool) : Wertung.Wertung :=
  if !gemeinsamerMonat then Mutterschutz.aufschubZeitlichMoeglich geburt karenzEndeTag vaterAuchAufschub
  else if Datum.lt geburt ⟨2015, 1, 1⟩ then .offen
  else Wertung.Wertung.ofBool (Datum.le karenzEndeTag (fristEnde geburt (if vaterAuchAufschub then 17 else 20)))

example : aufschubNachGemeinsamemMonat ⟨2027, 3, 1⟩ ⟨2028, 10, 31⟩ false true = .ja ∧
    aufschubNachGemeinsamemMonat ⟨2027, 3, 1⟩ ⟨2028, 11, 30⟩ false true = .nein ∧
    aufschubNachGemeinsamemMonat ⟨2027, 3, 1⟩ ⟨2028, 11, 30⟩ false false = .ja := by decide +kernel

/-- § 15b Abs 1 und 2: Der aufgeschobene Teil (höchstens drei Monate) muss bis zum Ablauf des siebenten Lebensjahres verbraucht
sein; darüber hinaus nur, wenn der Schuleintritt später als drei Monate vor diesem Ablauf erfolgt und der Teil spätestens am Tag
des Schuleintritts angetreten wird. Die Grenze ‚drei Monate vor dem Ablauf‘ kennt am Monatsletzten zwei Zählweisen; dazwischen
`offen`. `none` für Geburten vor dem 1. Jänner 2015. `ja` heißt nur, dass Dauer und Verbrauchsgrenze nicht entgegenstehen; die
Voraussetzung nach Abs 1 Satz 2 und die Meldungen nach Abs 4 sind eigene Funktionen.

@key 20000554/p15b@LNO40003733/abs1
@key 20000554/p15b@LNO40003733/abs2 -/
def aufgeschobenerTeilZulaessig (geburt beginn ende : Datum) (schuleintritt : Option Datum) : Option Wertung.Wertung :=
  if Datum.lt geburt ⟨2015, 1, 1⟩ then none
  else if Datum.lt (fristEnde beginn 3) ende then some .nein
  else if Datum.le ende (fristEnde geburt 84) then some .ja
  else match schuleintritt with
    | none => some .nein
    | some s =>
      if !Datum.le beginn s then some .nein
      else if Datum.lt (monateVorSpaet 3 (fristEnde geburt 84)) s then some .ja
      else if Datum.lt (monateVor 3 (fristEnde geburt 84)) s then some .offen
      else some .nein

theorem aufschub_schuleintritt_grenzen :
    aufgeschobenerTeilZulaessig ⟨2027, 3, 1⟩ ⟨2034, 1, 1⟩ ⟨2034, 2, 28⟩ none = some .ja ∧
    aufgeschobenerTeilZulaessig ⟨2027, 3, 1⟩ ⟨2034, 1, 2⟩ ⟨2034, 3, 1⟩ none = some .nein ∧
    aufgeschobenerTeilZulaessig ⟨2027, 3, 1⟩ ⟨2034, 9, 4⟩ ⟨2034, 11, 30⟩ (some ⟨2034, 9, 4⟩) = some .ja ∧
    aufgeschobenerTeilZulaessig ⟨2027, 3, 1⟩ ⟨2034, 9, 5⟩ ⟨2034, 11, 30⟩ (some ⟨2034, 9, 4⟩) = some .nein ∧
    aufgeschobenerTeilZulaessig ⟨2027, 3, 1⟩ ⟨2034, 1, 2⟩ ⟨2034, 3, 1⟩ (some ⟨2033, 9, 4⟩) = some .nein ∧
    aufgeschobenerTeilZulaessig ⟨2027, 3, 1⟩ ⟨2034, 9, 4⟩ ⟨2034, 12, 4⟩ (some ⟨2034, 9, 4⟩) = some .nein ∧
    aufgeschobenerTeilZulaessig ⟨2014, 12, 31⟩ ⟨2021, 1, 1⟩ ⟨2021, 2, 28⟩ none = none := by decide +kernel

/-- § 15b Abs 4 Z 1: Die Absicht spätestens mit Ablauf des 18. Lebensmonates. Ein freier letzter Tag kann nach dem Rahmen `r`
(Eingabe) verschoben sein. `none` vor dem Jahr 2000 (Tageszählung).

@key 20000554/p15b@LNO40003733/abs4 -/
def absichtFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (geburt : Datum) : Option Fristende.Ende :=
  if geburt.jahr < 2000 then none else some (r.ende k (fristEnde geburt 18).toTag)

example : absichtFrist .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ = some (.am (Datum.toTag ⟨2028, 8, 31⟩)) := by decide +kernel

/-- § 15b Abs 4 Z 2: Den Beginn spätestens drei Monate vor dem gewünschten Zeitpunkt.

@key 20000554/p15b@LNO40003733/abs4 -/
def beginnMeldung (gewuenschterBeginn tag : Datum) : Wertung.Wertung := spaetestensMonateVor 3 gewuenschterBeginn tag

example : beginnMeldung ⟨2030, 9, 2⟩ ⟨2030, 5, 31⟩ = .ja ∧ beginnMeldung ⟨2030, 9, 2⟩ ⟨2030, 6, 3⟩ = .nein := by decide +kernel

/-! ## Adoptiv- und Pflegemutter (§ 15c) -/

/-- § 15c Abs 1 und 3: Anspruch nur, wenn das Kind angenommen oder unentgeltlich in Pflege genommen ist und im selben Haushalt lebt;
die Stufe nach dem Alter ist dieselbe wie für den Vater (`adoptivstufe`). `none`: Übernahme vor dem 18. August 2021 oder vor der Geburt.

@key 20000554/p15c@LNO40057641/abs1
@key 20000554/p15c@LNO40057641/abs3 -/
def adoptivAnspruch (geburt uebernahme : Datum) (angenommenOderPflege imHaushalt : Bool) : Option Adoptivstufe :=
  if angenommenOderPflege && imHaushalt then adoptivstufe geburt uebernahme
  else if Datum.lt uebernahme geltungsbeginnElternteil then none else some .keiner

example : adoptivAnspruch ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ true true = some .wieBeiGeburt ∧
    adoptivAnspruch ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ true true = some .sechsMonate ∧
    adoptivAnspruch ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ true false = some .keiner := by decide +kernel

/-- § 15c Abs 2 Z 1: Der Karenzurlaub der Adoptiv- oder Pflegemutter beginnt mit der Annahme oder Übernahme oder im Anschluss an
den des anderen, also nicht früher als an diesem Tag.

@key 20000554/p15c@LNO40057641/abs2 -/
def adoptivmutterBeginnMoeglich (uebernahme beginn : Datum) : Bool := adoptivKarenzBeginnMoeglich uebernahme beginn

example : adoptivmutterBeginnMoeglich ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = false := by decide +kernel

/-! ## Verhinderung des anderen Elternteils (§ 15d)

@nicht-modelliert 20000554/p15a@LNO40003732/abs4: Der Schutz beginnt im Fall des Abs 3 mit der Bekanntgabe; es ist nichts zu rechnen.
@nicht-modelliert 20000554/p15c@LNO40057641/abs4: Verweis auf die §§ 9, 10, 11 und 13 mit geänderter Mitteilung; hier nicht geprüft.
@nicht-modelliert 20000554/p15d@LNO40057642/abs4: Der Anspruch besteht auch nach genommener oder angemeldeter Karenz oder Teilzeit; keine
Funktion fragt danach.
@nicht-modelliert 20000554/p15d@LNO40057642/abs5: ‚unverzüglich‘ ist eine Wertung, der Nachweis Tatsache.
@nicht-modelliert 20000554/p15h@LNO40057646/abs2: ‚unverzüglich‘ ist eine Wertung, der Nachweis Tatsache.
-/

/-- Die Ereignisse des § 15d Abs 2; `sonstiges` ist jedes andere. -/
inductive Ereignis where
  | tod
  | aufenthaltInAnstaltOderPflegeeinrichtung
  | haftOderBehoerdlicheAnhaltung
  | schwereErkrankung
  | wegfallDesHaushaltsOderDerBetreuung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 15d Abs 1 und 2: Karenzurlaub für die Dauer der Verhinderung, auf Verlangen der Bediensteten (`verlangt`), wenn ein
aufgezählter Fall vorliegt, der andere Elternteil dadurch verhindert ist, das Kind selbst zu betreuen (`verhindert`), und die
Verhinderung „nicht bloß verhältnismäßig kurz“ ist (beides Wertungen). Nach Abs 2 „liegt“ ein unvorhersehbares und unabwendbares
Ereignis „nur vor bei“ den aufgezählten Fällen: das ist eine notwendige Bedingung; ob der Fall auch unvorhersehbar und
unabwendbar ist, ist eine eigene Wertung. `none` für Ereignisse vor dem 18. August 2021.

@key 20000554/p15d@LNO40057642/abs1
@key 20000554/p15d@LNO40057642/abs2 -/
def verhinderungsAnspruch (tag : Datum) (e : Ereignis) (verlangt : Bool)
    (verhindert unvorhersehbarUnabwendbar nichtBlossKurz : Wertung.Wertung) : Option Wertung.Wertung :=
  if Datum.lt tag geltungsbeginnElternteil then none
  else if !verlangt then some .nein
  else match e with
    | .sonstiges => some .nein
    | _ => some (Wertung.Wertung.und verhindert (Wertung.Wertung.und unvorhersehbarUnabwendbar nichtBlossKurz))

/-- Ein anderes Ereignis als die fünf genannten gibt nie den Anspruch, gleich wie lang es dauert. -/
theorem verhinderung_nur_aufgezaehlt (tag : Datum) (k : Bool) (v u w : Wertung.Wertung)
    (h : Datum.lt tag geltungsbeginnElternteil = false) : verhinderungsAnspruch tag .sonstiges k v u w = some .nein := by
  unfold verhinderungsAnspruch
  cases k <;> simp [h]

example : verhinderungsAnspruch ⟨2027, 3, 1⟩ .sonstiges true .ja .ja .ja = some .nein ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .tod true .ja .ja .ja = some .ja ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .tod false .ja .ja .ja = some .nein ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .schwereErkrankung true .nein .ja .ja = some .nein ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .aufenthaltInAnstaltOderPflegeeinrichtung true .ja .nein .ja = some .nein ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .aufenthaltInAnstaltOderPflegeeinrichtung true .ja .ja .nein = some .nein ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .schwereErkrankung true .offen .ja .ja = some .offen ∧
    verhinderungsAnspruch ⟨2027, 3, 1⟩ .schwereErkrankung true .ja .ja .offen = some .offen ∧
    verhinderungsAnspruch ⟨2021, 8, 17⟩ .tod true .ja .ja .ja = none := by decide +kernel

/-- § 15d Abs 3: Ende spätestens mit dem zweiten Lebensjahr; steht dem verhinderten Vater danach noch ein Karenzurlaub zu
(`vaterAnspruchBis`), bis zum Ende dieses Anspruchs.

@key 20000554/p15d@LNO40057642/abs3 -/
def verhinderungsKarenzBis (geburt : Datum) (vaterAnspruchBis : Option Datum) : Datum :=
  match vaterAnspruchBis with
  | some v => if Datum.lt (fristEnde geburt 24) v then v else fristEnde geburt 24
  | none => fristEnde geburt 24

example : verhinderungsKarenzBis ⟨2027, 3, 1⟩ none = ⟨2029, 2, 28⟩ ∧
    verhinderungsKarenzBis ⟨2027, 3, 1⟩ (some ⟨2029, 6, 30⟩) = ⟨2029, 6, 30⟩ ∧
    verhinderungsKarenzBis ⟨2027, 3, 1⟩ (some ⟨2028, 6, 30⟩) = ⟨2029, 2, 28⟩ := by decide +kernel

/-- § 15d Abs 6: Besteht noch kein Kündigungsschutz, beginnt er mit der Meldung und endet vier Wochen nach dem Ende.

@key 20000554/p15d@LNO40057642/abs6 -/
def verhinderungsSchutz (meldung ende : Datum) : Datum × Datum := (meldung, schutzEnde ende)

example : verhinderungsSchutz ⟨2027, 6, 1⟩ ⟨2027, 8, 31⟩ = (⟨2027, 6, 1⟩, ⟨2027, 9, 28⟩) := by decide +kernel

/-! ## Spätere Geltendmachung (§ 15h Abs 1) -/

/-- § 15h Abs 1: Lehnt der Dienstgeber des anderen Elternteils eine Teilzeit ab und nimmt dieser für die Zeit keinen Karenzurlaub,
kann die Bedienstete Karenzurlaub längstens bis zum Ablauf des zweiten Lebensjahres nehmen (dieselbe Regel wie § 13 NÖ VKUG).

@key 20000554/p15h@LNO40057646/abs1 -/
def spaetereKarenzMutterBis (geburt : Datum) (abgelehnt andererKeineKarenz : Bool) : Option Datum :=
  spaetereKarenzBis geburt abgelehnt andererKeineKarenz

example : spaetereKarenzMutterBis ⟨2027, 3, 1⟩ true true = some ⟨2029, 2, 28⟩ ∧ spaetereKarenzMutterBis ⟨2027, 3, 1⟩ true false = none := by
  decide +kernel

end AustrianLawLean.NoeMSchLG.Karenz

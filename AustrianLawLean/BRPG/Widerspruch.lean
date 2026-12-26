import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BRPG.Pruefung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Berufsreifeprüfung: Widerspruch (§ 10 BRPG mit §§ 70, 71 SchUG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Berufsreifeprüfungsgesetz (BRPG), BGBl. I Nr. 68/1997
(Gesetzesnummer `10010064`): § 10 (`NOR40192075`, in Kraft seit 2. April 2017). Schulunterrichtsgesetz (Gesetzesnummer
`10009600`): § 70 (`NOR40264633`), § 71 (`NOR40256599`), § 74 (`NOR12124161`).

Zitate:
* **§ 10 BRPG:** „Auf das Verfahren betreffend die Zulassung zur Berufsreifeprüfung, die Anerkennung von Prüfungen und
  den Widerspruch gegen eine nicht bestandene Teilprüfung der Berufsreifeprüfung sind die §§ 70 und 71 des
  Schulunterrichtsgesetzes, BGBl. Nr. 472/1986, mit der Maßgabe anzuwenden, daß ein Widerspruch innerhalb von zwei
  Wochen mit einem begründeten Widerspruchsantrag beim Vorsitzenden der Prüfungskommission einzubringen ist.“
* **§ 71 Abs 1 Satz 2 SchUG:** „Der Widerspruch ist schriftlich (in jeder technisch möglichen Form, nicht jedoch mit
  E-Mail) innerhalb von fünf Tagen bei der Schule, im Falle der Externistenprüfungen bei der Prüfungskommission,
  einzubringen.“ (Die fünf Tage verdrängt die Maßgabe des § 10 BRPG: zwei Wochen.)
* **§ 71 Abs 3 SchUG:** „Die Frist für die Einbringung des Widerspruchs beginnt im Falle der mündlichen Verkündung der
  Entscheidung mit dieser, im Falle der schriftlichen Ausfertigung der Entscheidung jedoch mit der Zustellung.“
* **§ 71 Abs 4 SchUG:** „Die zuständige Schulbehörde hat in den Fällen des Abs. 2, insoweit sich der Widerspruch auf
  behauptete unrichtige Beurteilungen mit „Nicht genügend“ stützt, diese zu überprüfen. Wenn die Unterlagen nicht zur
  Feststellung, daß eine auf „Nicht genügend“ lautende Beurteilung unrichtig oder richtig war, ausreichen, ist das
  Verfahren zu unterbrechen und der Widerspruchswerber zu einer kommissionellen Prüfung (Abs. 5) zuzulassen. Die
  Überprüfung der Beurteilungen bzw. die Zulassung zur kommissionellen Prüfung hat auch dann zu erfolgen, wenn deren
  Ergebnis keine Grundlage für eine Änderung der angefochtenen Entscheidung gibt.“
* **§ 74 Abs 2 und 4 SchUG:** „Nach Wochen oder Monaten bestimmte Fristen enden mit dem Ablauf desjenigen Tages der
  letzten Woche oder des letzten Monats, der durch seine Benennung oder Zahl dem Tag entspricht, an dem die Frist
  begonnen hat.“ und „Fällt das Ende einer Frist auf einen Samstag, Sonn- oder Feiertag, so ist der nächste Werktag als
  letzter Tag der Frist anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 10 lautete vom 1. September 2000 bis 31. Dezember 2013 (`NOR40009439`) auf eine ‚Berufung‘ binnen zwei Wochen beim
Vorsitzenden; seit 1. Jänner 2014 (`NOR40150795`, dann `NOR40192075`) auf den Widerspruch. `rechtsbehelf` nimmt den Tag
der Entscheidung; vor dem 1. September 2000 gibt es nichts an. `zulaessigkeit` und `rechtzeitig` rechnen nur
Bekanntgaben ab 1. Jänner 2014 (`altesRecht`, `offen` davor). § 71 Abs 1 SchUG schloss E-Mail schon in der am
1. Jänner 2014 geltenden Fassung aus (`NOR40150926`).

## Frühjahr 2020

Ob das Verwaltungsrechtliche COVID-19-Begleitgesetz (§ 1 `NOR40222502`, § 2 Abs 1 Z 1 `NOR40222503`) die Widerspruchsfrist
erfasst, ist offen: § 1 Abs 1 betrifft Fristen in anhängigen Verfahren der Verwaltungsbehörden, für die die
Verwaltungsverfahrensgesetze gelten (für Organe, die keine Schulbehörden sind, schließt § 70 Abs 1 SchUG das AVG aus), § 2 Abs 1 Z 1
verfahrenseinleitende Anträge nach § 13 Abs 8 AVG. Endet die Frist sonst am 22. März 2020 oder später und beginnt sie spätestens
am 30. April, ist ein Widerspruch nach dem gewöhnlichen Ende bis zum ab 1. Mai 2020 neu gerechneten Ende `offen` statt verspätet.
§ 82m SchUG erlaubte Abweichungen von Fristen nur für das Schulunterrichtsgesetz, nicht für § 10 BRPG.

## Rechtsprechung

Verwaltungsgericht (kein Höchstgericht; Anwendungen). Abfrage am 26. Dezember 2026 beim Bundesverwaltungsgericht
(`ris.py judikatur "BRPG §10" --gericht Bvwg`); VwGH, VfGH und OGH zu § 10 BRPG: 0 Rechtssätze. Entscheidungstexte: Justiz
‚Berufsreifeprüfung‘ 17, VwGH ‚Berufsreifeprüfung Widerspruch‘ 5, BVwG ‚Berufsreifeprüfung Widerspruch Frist‘ 42, LVwG
‚Berufsreifeprüfung‘ 5 Treffer (davon LVwG-2025/13/0450-2 aus Tirol); gelesen sind nur die unten genannten.

* **BVwG W227 2221233-2** (6. 8. 2019, `ECLI:AT:BVWG:2019:W227.2221233.2.00`): Fristberechnung nach § 74 SchUG; die
  Kommission verkündete die Ergebnisse mündlich am 6. und 26. Juni 2018, die Frist endete am 20. Juni und am 10. Juli
  2018; der erst am 17. Mai 2019 bei der Kommission eingelangte Widerspruch war verspätet (`praxis_w227_2019`).
* **BVwG W128 2250201-1** (4. 4. 2022, `ECLI:AT:BVWG:2022:W128.2250201.1.00`): Zustellung der Entscheidung am
  28. Oktober 2021; eine E-Mail an die Schule vom 10. November lag noch in der Frist und blieb wirkungslos (Form). Die
  nach § 6 AVG weitergeleitete Eingabe langte am 19. November 2021 beim Vorsitzenden ein: verspätet (`praxis_w128_2022`).
* **BVwG W111 2294156-2** (17. 7. 2024, `ECLI:AT:BVWG:2024:W111.2294156.2.00`): Gegen die Abschlussprüfung an einem
  anerkannten Lehrgang (§ 8a) ist der Widerspruch nach § 10 nicht zulässig (`Gegenstand.lehrgangsAbschluss`).

## Annahmen

1. **Fristende nach § 74 SchUG.** § 10 BRPG verweist nur auf §§ 70 und 71; dass § 74 gilt, ist eine Annahme des
   Modells (für Abs 1 bis 4 so BVwG W227 2221233-2, für den Postlauf nach Abs 5 ohne Entscheidung): Samstag, Sonntag und gesetzliche Feiertage verschieben das
   Ende, der 24. Dezember nicht (anders als § 33 Abs 2 AVG, das nach § 70 Abs 1 SchUG für Schulorgane nicht gilt). Ob der
   **Karfreitag** nach Art 5 EuFrÜb (BGBl. Nr. 254/1983) wie ein Feiertag zählt, ist offen (wie in `Grundlagen.Fristende`):
   Endet die Frist dann, liegt das Ende zwischen zwei Tagen.
2. **Maßgeblicher Tag** ist der Tag, an dem der Widerspruch bei der Prüfungskommission einlangt, bei Aufgabe zur Post an
   die Kommission der Aufgabetag (§ 74 Abs 5 SchUG: der Postlauf zählt nicht). Geht er an eine andere Stelle, ist es der
   Tag, an dem er nach Weiterleitung bei der Kommission einlangt (so die beiden Entscheidungen oben).

## Befunde

* **Zwei Wochen, nicht fünf Tage** (§ 10 BRPG gegen § 71 Abs 1 SchUG). Am 24. Dezember läuft die Frist ohne Verschiebung
  ab; endet sie am Karfreitag, ist der Folge-Werktag `offen` (`karfreitag_und_heiligabend`).
* **E-Mail und mündlich reichen nie** (`email_und_muendlich_nie`), auch am ersten Tag der Frist.
* **Fehlt die Begründung** („mit einem begründeten Widerspruchsantrag“), nennt der Text keine Folge; § 13 Abs 3 AVG gilt
  für Schulorgane nicht: `offen`.
* **Mündlich ohne Rechtsmittelbelehrung:** Der Text knüpft den Beginn an die Verkündung, nennt die Belehrung nicht
  (§ 70 Abs 4 lit f verlangt sie nur für die schriftliche Ausfertigung). Ein Widerspruch nach Ablauf der zwei Wochen ist
  dann im Modell `offen`, nie `nein`. Im Fall BVwG W227 2237340-1 (17. 12. 2020,
  `ECLI:AT:BVWG:2020:W227.2237340.1.00`) wurde mündlich am 7. Juli 2020 ohne Belehrung verkündet, die Belehrung am
  14. September nachgeholt; die Darstellung des Verfahrensgangs nennt den Widerspruch vom 15. September ‚frist- und
  formgerecht‘, ohne das zu begründen.
* **Schriftliche Ausfertigung nach der Verkündung:** Nach § 71 Abs 3 zählt „jedoch mit der Zustellung“. Offen ist nur, was
  gilt, wenn die Ausfertigung erst nach Ablauf der ab der Verkündung gerechneten Frist zugestellt wird (ob sie nach § 70
  Abs 3 verlangt war, sagt das Modell nicht).

## Nicht modelliert

* Die kommissionelle Prüfung (§ 71 Abs 5 SchUG), die Fristen des Verfahrens vor der Schulbehörde und dem
  Verwaltungsgericht (§§ 14, 15 VwGVG), die Zustellung selbst (ZustG).
* Ob eine schriftliche Entscheidung nach § 70 Abs 3 SchUG binnen einer Woche verlangt wurde.
* Die übrigen Absätze des § 71 SchUG (siehe `SchUG.Widerspruch`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 BRPG mit §§ 70, 71, 74 SchUG (Widerspruch gegen die nicht bestandene Teilprüfung) | `email_und_muendlich_nie`, `karfreitag_und_heiligabend`, `fristende_frueh_nie`, `praxis_w128_2022`

namespace AustrianLawLean.BRPG.Widerspruch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Rechtsbehelf und Gegenstand -/

/-- Wie der Rechtsbehelf des § 10 heißt. -/
inductive Rechtsbehelf where
  /-- 1. September 2000 bis 31. Dezember 2013 -/
  | berufung
  /-- seit 1. Jänner 2014 -/
  | widerspruch
  deriving DecidableEq, Repr

/-- § 10: Rechtsbehelf nach dem Tag der Entscheidung; vor dem 1. September 2000 nicht angegeben (`none`). -/
def rechtsbehelf (stichtag : Datum) : Option Rechtsbehelf :=
  if Datum.lt stichtag ⟨2000, 9, 1⟩ then none
  else if Datum.lt stichtag ⟨2014, 1, 1⟩ then some .berufung
  else some .widerspruch

example : rechtsbehelf ⟨2000, 8, 31⟩ = none ∧ rechtsbehelf ⟨2000, 9, 1⟩ = some .berufung ∧
    rechtsbehelf ⟨2013, 12, 31⟩ = some .berufung ∧ rechtsbehelf ⟨2014, 1, 1⟩ = some .widerspruch := by decide

/-- Wogegen sich der Antrag richtet. -/
inductive Gegenstand where
  /-- Entscheidung über die Zulassung zur Berufsreifeprüfung -/
  | zulassung
  /-- Entscheidung über die Anerkennung von Prüfungen -/
  | anerkennung
  /-- eine nicht bestandene Teilprüfung vor der Prüfungskommission -/
  | teilpruefung
  /-- die Abschlussprüfung an einem anerkannten Lehrgang (§ 8a) -/
  | lehrgangsAbschluss
  /-- eine andere Entscheidung -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 10: Ist das Verfahren der §§ 70 und 71 SchUG anzuwenden? Ja für die drei genannten Gegenstände, nein für die
    Abschlussprüfung eines Lehrgangs (BVwG W111 2294156-2), sonst nennt § 10 nichts (`offen`). -/
def erfasst : Gegenstand → Wertung
  | .zulassung | .anerkennung | .teilpruefung => .ja
  | .lehrgangsAbschluss => .nein
  | .sonstiges => .offen

/-! ## Form -/

/-- Wie der Antrag eingebracht wird. -/
inductive Form where
  | brief
  | persoenlichUebergeben
  | telefax
  | onlineFormular
  | email
  | muendlich
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Satz 2 SchUG: „schriftlich (in jeder technisch möglichen Form, nicht jedoch mit E-Mail)“. -/
def formZulaessig : Form → Bool
  | .email | .muendlich => false
  | _ => true

/-! ## Frist -/

/-- Wie die Entscheidung bekanntgegeben wurde. -/
inductive Bekanntgabe where
  /-- nur mündlich verkündet; `belehrt`: mit Belehrung über die Widerspruchsmöglichkeit -/
  | muendlich (verkuendet : Datum) (belehrt : Bool)
  /-- nur schriftlich ausgefertigt und zugestellt -/
  | schriftlich (zugestellt : Datum)
  /-- mündlich verkündet und auch schriftlich zugestellt -/
  | beides (verkuendet zugestellt : Datum)
  deriving DecidableEq, Repr

/-- Das Ende der Zwei-Wochen-Frist (§ 74 Abs 2 und 4 SchUG): derselbe Wochentag zwei Wochen später, an einem Samstag,
    Sonntag oder gesetzlichen Feiertag der nächste Werktag; beim Karfreitag offen (Annahme 1). -/
def fristende (beginn : Datum) : Ende := Regel.art5.ende argKalender (Datum.toTag beginn + 14)

/-- Der (erste) Tag der Bekanntgabe. -/
def Bekanntgabe.tag : Bekanntgabe → Datum
  | .muendlich v _ => v
  | .schriftlich z => z
  | .beides v _ => v

/-- Frühjahr 2020 (Kopf): Wäre das Ergebnis ‚verspätet‘ und berührt die ab `beginn` laufende Frist die Zeit vom 22. März bis
    30. April 2020, ist bis zum Ende einer am 1. Mai 2020 neu begonnenen Zwei-Wochen-Frist `offen`. -/
def fruehjahr2020 (beginn tag : Datum) (w : Wertung) : Wertung :=
  if w = .nein ∧ Datum.le beginn GrundverkehrFrist.covidEnde ∧ GrundverkehrFrist.covidBeginn.toTag ≤ (fristende beginn).spaet ∧
      (fristende GrundverkehrFrist.covidNeubeginn).rechtzeitig (Datum.toTag tag) ≠ .nein
  then .offen else w

/-- Ist ein Antrag mit dem maßgeblichen Tag `tag` (Einlangen bei der Kommission bzw. Aufgabe zur Post an sie, Annahme 2)
    rechtzeitig? Für Bekanntgaben vor dem 1. Jänner 2014 (noch kein Widerspruch) macht das Modell keine Angabe. -/
def rechtzeitig (b : Bekanntgabe) (tag : Datum) : Wertung :=
  if Datum.lt b.tag ⟨2014, 1, 1⟩ then .offen else
  match b with
  | .muendlich v true => fruehjahr2020 v tag ((fristende v).rechtzeitig (Datum.toTag tag))
  | .muendlich v false => if (fristende v).rechtzeitig (Datum.toTag tag) = .ja then .ja else .offen
  | .schriftlich z => fruehjahr2020 z tag ((fristende z).rechtzeitig (Datum.toTag tag))
  | .beides v z =>
    fruehjahr2020 z tag
      (if (fristende v).spaet < Datum.toTag z then
        if (fristende v).rechtzeitig (Datum.toTag tag) = .ja then .ja
        else if (fristende z).rechtzeitig (Datum.toTag tag) = .nein then .nein else .offen
      else (fristende z).rechtzeitig (Datum.toTag tag))

/-- **Das Ende liegt nie früher als zwei Wochen nach dem Beginn** (die Verschiebung verlängert nur). -/
theorem fristende_frueh_nie (b : Datum) : Datum.toTag b + 14 ≤ (fristende b).frueh := by
  have h : ∀ k : Bool, Datum.toTag b + 14 ≤ Regel.art5.verschiebe argKalender k (Datum.toTag b + 14) :=
    fun _ => verschiebeP_nie_frueher _ _ _
  unfold fristende Regel.ende Ende.aus
  split
  · exact h true
  · exact h false
  · split <;> exact h false

example : Datum.toTag ⟨2027, 3, 12⟩ + 14 ≤ (fristende ⟨2027, 3, 12⟩).frueh := fristende_frueh_nie _

/-- Grenzfälle: Verkündung am Freitag, 12. März 2027: Der rechnerische letzte Tag ist Karfreitag, 26. März; offen bis
    Dienstag, 30. März (Ostermontag ist Feiertag). Verkündung am Freitag, 10. Dezember 2027: Der letzte Tag ist der
    24. Dezember; er zählt. Verkündung am Samstag, 9. Jänner 2027: Das Ende ist Montag, 25. Jänner. -/
theorem karfreitag_und_heiligabend :
    fristende ⟨2027, 3, 12⟩ = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) ∧
    fristende ⟨2027, 12, 10⟩ = .am (Datum.toTag ⟨2027, 12, 24⟩) ∧
    fristende ⟨2027, 1, 9⟩ = .am (Datum.toTag ⟨2027, 1, 25⟩) := by decide +kernel

/-! ## Zulässigkeit -/

/-- Ein Widerspruchsantrag. -/
structure Antrag where
  gegenstand : Gegenstand
  form : Form
  /-- Tag, an dem der Antrag bei der Kommission einlangt bzw. an sie zur Post gegeben wird (Annahme 2) -/
  eingang : Datum
  /-- ob der Antrag begründet ist -/
  begruendet : Bool

/-- Ausgang der Zulässigkeitsprüfung. -/
inductive Zulaessigkeit where
  | zulaessig
  /-- § 10 sieht für diesen Gegenstand keinen Widerspruch vor -/
  | keinWiderspruch
  /-- E-Mail oder mündlich -/
  | formUngueltig
  | verspaetet
  /-- Bekanntgabe vor dem 1. Jänner 2014: damals gab es die Berufung, nicht den Widerspruch; nicht modelliert -/
  | altesRecht
  /-- nicht sicher zu beantworten (Gegenstand, Fristbeginn oder fehlende Begründung) -/
  | offen
  deriving DecidableEq, Repr

/-- § 10 BRPG mit § 71 Abs 1 bis 3 SchUG. Feststehende Mängel gehen offenen Fragen vor. -/
def zulaessigkeit (b : Bekanntgabe) (a : Antrag) : Zulaessigkeit :=
  if Datum.lt b.tag ⟨2014, 1, 1⟩ then .altesRecht
  else if erfasst a.gegenstand = .nein then .keinWiderspruch
  else if formZulaessig a.form = false then .formUngueltig
  else if rechtzeitig b a.eingang = .nein then .verspaetet
  else if erfasst a.gegenstand = .offen ∨ rechtzeitig b a.eingang = .offen ∨ a.begruendet = false then .offen
  else .zulaessig

/-- **E-Mail und mündlich genügen nie**, gleich wann und wogegen. -/
theorem email_und_muendlich_nie (b : Bekanntgabe) (g : Gegenstand) (t : Datum) (r : Bool) :
    zulaessigkeit b ⟨g, .email, t, r⟩ ≠ .zulaessig ∧ zulaessigkeit b ⟨g, .muendlich, t, r⟩ ≠ .zulaessig := by
  constructor <;> (simp only [zulaessigkeit, formZulaessig]; split <;> (try split) <;> simp)

example : zulaessigkeit (.schriftlich ⟨2027, 3, 1⟩) ⟨.teilpruefung, .email, ⟨2027, 3, 2⟩, true⟩ = .formUngueltig := by
  decide +kernel

/-- **Ohne Belehrung ist ein mündlich verkündeter Ausgang nie sicher versäumt** (`offen` statt `nein`). -/
theorem ohne_belehrung_nie_verspaetet (v t : Datum) : rechtzeitig (.muendlich v false) t ≠ .nein := by
  simp only [rechtzeitig]; split <;> (try split) <;> simp

example : rechtzeitig (.muendlich ⟨2020, 7, 7⟩ false) ⟨2020, 9, 15⟩ = .offen := by decide +kernel

/-- **Frühjahr 2020, beide Ränder:** Verkündet (mit Belehrung) am Montag, 16. März 2020: gewöhnliches Ende Montag, 30. März; vom 31.
    März bis Freitag, 15. Mai offen, am 16. Mai verspätet. Verkündet am Freitag, 6. März 2020 endet die Frist am 20. März und bleibt
    unberührt; verkündet am 1. Mai 2020 ebenfalls. -/
theorem fruehjahr_2020_raender :
    rechtzeitig (.muendlich ⟨2020, 3, 16⟩ true) ⟨2020, 3, 30⟩ = .ja ∧
    rechtzeitig (.muendlich ⟨2020, 3, 16⟩ true) ⟨2020, 3, 31⟩ = .offen ∧
    rechtzeitig (.muendlich ⟨2020, 3, 16⟩ true) ⟨2020, 5, 15⟩ = .offen ∧
    rechtzeitig (.muendlich ⟨2020, 3, 16⟩ true) ⟨2020, 5, 16⟩ = .nein ∧
    rechtzeitig (.schriftlich ⟨2020, 3, 6⟩) ⟨2020, 3, 21⟩ = .nein ∧
    rechtzeitig (.schriftlich ⟨2020, 3, 8⟩) ⟨2020, 3, 24⟩ = .offen ∧
    rechtzeitig (.schriftlich ⟨2020, 4, 30⟩) ⟨2020, 5, 15⟩ = .offen ∧
    rechtzeitig (.schriftlich ⟨2020, 5, 1⟩) ⟨2020, 5, 18⟩ = .nein := by
  decide +kernel

/-- **Erst mündlich, dann schriftlich** (Bekanntgabe am 1. März 2027, Frist bis 15. März): Kommt die Ausfertigung erst nach Ablauf
    (1. April, Frist bis 15. April), ist innerhalb der ersten Frist `ja`, dazwischen `offen`, danach `nein`; kommt sie noch am letzten
    Tag der ersten Frist, zählt sie allein. Frühjahr 2020: Eine Ausfertigung vom 6. März 2020 bleibt unberührt. Vor 2014 keine
    Angabe. -/
theorem beides_raender :
    rechtzeitig (.beides ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩) ⟨2027, 3, 15⟩ = .ja ∧
    rechtzeitig (.beides ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩) ⟨2027, 3, 20⟩ = .offen ∧
    rechtzeitig (.beides ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩) ⟨2027, 4, 16⟩ = .nein ∧
    rechtzeitig (.beides ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩) ⟨2027, 3, 29⟩ = .ja ∧
    rechtzeitig (.beides ⟨2020, 3, 6⟩ ⟨2020, 3, 6⟩) ⟨2020, 3, 23⟩ = .nein ∧
    rechtzeitig (.schriftlich ⟨2013, 12, 31⟩) ⟨2014, 1, 2⟩ = .offen := by
  decide +kernel

/-- Jeder Ausgang der Prüfung wird erreicht. Verkündet am Montag, 1. März 2027: letzter Tag ist der 15. März. -/
theorem zulaessigkeit_ausgaenge :
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .brief, ⟨2027, 3, 15⟩, true⟩ = .zulaessig ∧
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.teilpruefung, .brief, ⟨2027, 3, 16⟩, true⟩ = .verspaetet ∧
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.lehrgangsAbschluss, .brief, ⟨2027, 3, 2⟩, true⟩ = .keinWiderspruch ∧
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.sonstiges, .brief, ⟨2027, 3, 2⟩, true⟩ = .offen ∧
    zulaessigkeit (.muendlich ⟨2027, 3, 1⟩ true) ⟨.anerkennung, .telefax, ⟨2027, 3, 2⟩, false⟩ = .offen ∧
    zulaessigkeit (.beides ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩) ⟨.zulassung, .onlineFormular, ⟨2027, 3, 22⟩, true⟩ = .zulaessig ∧
    zulaessigkeit (.beides ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩) ⟨.zulassung, .onlineFormular, ⟨2027, 3, 22⟩, true⟩ = .offen ∧
    zulaessigkeit (.beides ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩) ⟨.zulassung, .onlineFormular, ⟨2027, 3, 23⟩, true⟩ = .verspaetet ∧
    zulaessigkeit (.beides ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩) ⟨.zulassung, .persoenlichUebergeben, ⟨2027, 3, 15⟩, true⟩ = .zulaessig := by
  decide +kernel

/-- Vor 2014 gibt das Modell keine Antwort. -/
example : zulaessigkeit (.schriftlich ⟨2013, 12, 31⟩) ⟨.teilpruefung, .brief, ⟨2014, 1, 2⟩, true⟩ = .altesRecht ∧
    zulaessigkeit (.schriftlich ⟨2014, 1, 1⟩) ⟨.teilpruefung, .brief, ⟨2014, 1, 2⟩, true⟩ = .zulaessig := by
  decide +kernel

/-- **BVwG W227 2221233-2:** mündliche Verkündung am 6. und am 26. Juni 2018, Ende am 20. Juni und am 10. Juli; der am
    17. Mai 2019 eingelangte Antrag ist verspätet. -/
theorem praxis_w227_2019 :
    fristende ⟨2018, 6, 6⟩ = .am (Datum.toTag ⟨2018, 6, 20⟩) ∧ fristende ⟨2018, 6, 26⟩ = .am (Datum.toTag ⟨2018, 7, 10⟩) ∧
    zulaessigkeit (.muendlich ⟨2018, 6, 26⟩ true) ⟨.teilpruefung, .brief, ⟨2019, 5, 17⟩, true⟩ = .verspaetet := by
  decide +kernel

/-- **BVwG W128 2250201-1:** zugestellt am 28. Oktober 2021, Ende am 11. November; die E-Mail vom 10. November genügte
    der Form nicht, die weitergeleitete Eingabe langte am 19. November ein, verspätet auch als Brief. -/
theorem praxis_w128_2022 :
    fristende ⟨2021, 10, 28⟩ = .am (Datum.toTag ⟨2021, 11, 11⟩) ∧
    zulaessigkeit (.schriftlich ⟨2021, 10, 28⟩) ⟨.teilpruefung, .email, ⟨2021, 11, 10⟩, true⟩ = .formUngueltig ∧
    zulaessigkeit (.schriftlich ⟨2021, 10, 28⟩) ⟨.teilpruefung, .email, ⟨2021, 11, 19⟩, true⟩ = .formUngueltig ∧
    zulaessigkeit (.schriftlich ⟨2021, 10, 28⟩) ⟨.teilpruefung, .brief, ⟨2021, 11, 19⟩, true⟩ = .verspaetet := by
  decide +kernel

/-! ## Überprüfung der Beurteilung (§ 71 Abs 4 SchUG) -/

/-- Der nächste Schritt der Behörde, wenn der Widerspruch eine Beurteilung mit „Nicht genügend“ angreift. -/
inductive Schritt where
  /-- Überprüfung der Beurteilung anhand der Unterlagen -/
  | ueberpruefung
  /-- Verfahren unterbrechen, Zulassung zu einer kommissionellen Prüfung -/
  | kommissionellePruefung
  | offen
  deriving DecidableEq, Repr

/-- § 71 Abs 4 SchUG: Reichen die Unterlagen nicht aus, ist zur kommissionellen Prüfung zuzulassen. Satz 3: auch dann,
    wenn das Ergebnis an der Entscheidung nichts ändern kann (`wirktAufEntscheidung` wird nicht gelesen). -/
def schritt (unterlagenReichen : Wertung) (_wirktAufEntscheidung : Bool) : Schritt :=
  match unterlagenReichen with
  | .ja => .ueberpruefung
  | .nein => .kommissionellePruefung
  | .offen => .offen

/-- **Ob die neue Note die Entscheidung noch ändern könnte, ist unerheblich** (§ 71 Abs 4 Satz 3 SchUG). -/
theorem wirkung_unerheblich (u : Wertung) : schritt u true = schritt u false := rfl

example : schritt .nein false = .kommissionellePruefung ∧ schritt .ja true = .ueberpruefung ∧
    schritt .offen true = .offen := by decide

end AustrianLawLean.BRPG.Widerspruch

import AustrianLawLean.IO.SanierungsplanInhalt
import AustrianLawLean.IO.SanierungsplanTagsatzung
import AustrianLawLean.IO.SanierungsplanUeberwachung
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Der Schuldner übergibt sein Vermögen einem Treuhänder (§§ 157g bis 157m IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 157g (`NOR40117990`), § 157h (`NOR40118036`), § 157i (`NOR40118037`), § 157j (`NOR40118038`), § 157k (`NOR40118039`), § 157l (`NOR40118040`), § 157m (`NOR40118041`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Überwachung ohne Übergabe (§§ 157 bis 157f) in `IO.SanierungsplanUeberwachung`, Änderung in der Tagsatzung (§ 145a) in `IO.SanierungsplanTagsatzung`, Verzug (§ 156a) in `IO.SanierungsplanVerzug`, Sperre der Sicherungsrechte (§ 11 Abs 2) in `IO.Absonderung`, Regelentlohnung (§ 82 Abs 1) in `IO.Entlohnung`.

* **§ 157g:** Die Ermächtigung an den Treuhänder kann der Schuldner bis zum Ende „nicht widerrufen“. Verfügt er selbst über das übergebene Vermögen, ist das „Gläubigern gegenüber unwirksam“. Der Treuhänder legt jährlich Rechnung.
* **§ 157h:** Urteile aus Prozessen des Treuhänders „wirken auch gegenüber dem Schuldner“. Ein neues Insolvenzverfahren erfasst das übergebene Vermögen erst, „wenn die Überwachung eingestellt wird“.
* **§ 157i:** Übergibt der Schuldner Vermögen „zur Verwertung“, beträgt dafür die Zahlungsfrist „zwei Jahre vom Tag der Annahme des Sanierungsplans“; sie kann „höchstens insgesamt um drei Jahre“ erstreckt werden.
* **§ 157j:** Bietet er erst in der Tagsatzung sein „gesamtes Vermögen“ an, darf unter drei Bedingungen gleich abgestimmt werden.
* **§ 157k:** Die Entlohnung richtet sich nach § 82 Abs 1.
* **§§ 157l, 157m:** Die Überwachung wird nicht wegen Aussichtslosigkeit eingestellt, und Verzugsfolgen treten nicht ein, wenn „sein gesamtes Vermögen“ rechtzeitig übergeben ist.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm: IO §§ 157g bis 157m in Justiz, VwGH und VfGH je 0; KO § 157g 3 (andere Themen). Dazu Suche in den Entscheidungstexten. Im Volltext gelesen: 8 Ob 109/13g, 8 Ob 137/25t, 3 Ob 30/14d, 6 Ob 207/20i, OLG Linz 2 R 179/25v, OLG Wien 6 R 176/24g mit OGH 8 Ob 120/24s.

* **OLG Linz 2 R 179/25v** (2026): Der Treuhänder betreibt eine Forderung im Ausland; im Plan hatte der Schuldner zugestimmt, einer Erstreckung nicht entgegenzutreten. Das Gericht verlängert über die fünf Jahre hinaus; es folgt der »teleologischen Reduktion der Höchstzahlungsfrist«. Der Antrag kam drei Tage vor Ablauf, das genügt.
* **OLG Wien 6 R 176/24g** (2024): nennt im Vergleich mit dem Konkurs »eine gesetzliche Maximalfrist von fünf Jahren«; darüber zu entscheiden war nicht. Bei Übergabe des Vermögens haftet der Schuldner für die Mindestquote von 20 % und, wenn der Plan das nicht ausschließt, für die höhere zugesagte Quote. Der OGH bestätigte die Entscheidung (8 Ob 120/24s, 2024), ohne sich zu diesen Fragen zu äußern.
* **OGH 8 Ob 109/13g** (2013): Wie der Treuhänder nach § 157i verwertet, freihändig oder gerichtlich, regelt das Gesetz nicht; der OGH ließ es offen. In einer Versteigerung behält der Schuldner seine eigenen Verfahrensrechte.
* **OGH 8 Ob 137/25t** (2025): Das Rekursgericht wandte § 157l auch an, wenn nur einzelne Werte übergeben sind. Der OGH hat dazu nichts gesagt, weil er nicht mehr angerufen werden konnte.
* **OGH 3 Ob 30/14d** (2014): Verliert der Treuhänder einen Prozess, muss der Schuldner und nicht er die Kosten zahlen, wenn der Plan nicht vorsorgt (nebenbei gesagt). Laut der Entscheidung hält es die »ganz herrschende Lehre« für möglich, ihm nur Anfechtungsansprüche zu übertragen; entschieden hat der OGH nach der bindenden Bestellung.
* **OGH 6 Ob 207/20i** (2021): Eine Treuhänderin nach § 157g klagt Ansprüche ein, die ihr der Schuldner im Plan übergeben hat. Was dazugehört, ergab sich hier aus Wortlaut und Zusammenhang des Plans. Ob er sonst wie ein Vertrag oder wie eine Entscheidung auszulegen ist, blieb offen; für das Zweite spreche die herrschende Ansicht (nebenbei).
* **OGH RS0051564** (zur AO): Wer mit dem Schuldner abgeschlossen hat, kann sich auf die Unwirksamkeit gegenüber den Gläubigern nicht berufen.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP 27 f. Zu § 157g wird ‚nicht mehr auf den Dritten, sondern nur auf die Gläubiger abgestellt‘. Zu § 157j: ‚die Übergabe eines kleinen Teils davon reicht nicht aus‘.

## Befunde

* **Nach der Übergabe gibt es keine Rückkehr der alten Schuld** (`io_treuhand_verzug`): Erreicht der Treuhänder die Quote nicht, schuldet der Schuldner nur den Rest der Quote (`io_treuhand_rest`).
* **Ein neues Insolvenzverfahren lässt das übergebene Vermögen zuerst unberührt** (`io_treuhand_neue_masse`).
* **Ob nach fünf Jahren Schluss ist, ist umstritten** (`io_treuhand_erstreckung`).

## Auslegung

* **Erstes Rechnungsjahr** (§ 157g Abs 4): Nach dem Wortlaut endet es schon mit dem Kalendermonat, in dem die Treuhandschaft beginnt. § 83 Abs 1 EO, die ähnliche Regel für den Zwangsverwalter, meint den Monat ein Jahr später („im Vorjahr“). Das Modell rechnet beide Tage; dazwischen ist die Antwort `offen`.
* **Zeitpunkt der Rechnung nach dem Plan** (§ 157g Abs 4): Der Tag im Plan zählt wie ein Termin in einem Vertrag; fällt er auf einen Samstag, Sonntag oder Feiertag, gilt der nächste Werktag.
* **Zwei Jahre** (§ 157i Abs 2): eine Zahlungsfrist; endet sie an einem Samstag, Sonntag oder Feiertag, gilt der nächste Werktag. Dasselbe gilt für den letzten Tag des Antrags auf Erstreckung.
* **Sechs Monate** (§ 157h Abs 2 mit § 11 Abs 2): eine bloße Wartezeit, die an einem freien Tag nicht länger wird.
* **Wesentliches, nicht gesamtes Vermögen** (§ 157m): Nach der herrschenden Lehre, die OLG Wien 6 R 176/24g nennt, genügt es; der Wortlaut verlangt alles. Antwort `offen`.
* **Teilübergabe** (§ 157l): `offen`, siehe 8 Ob 137/25t.
* **Unwirksame Handlung** (§ 157g Abs 3): Nur Gläubiger können sie geltend machen. Der Rechtssatz dazu stammt aus der Ausgleichsordnung; die Materialien nennen deren § 8 Abs 3 als Vorbild.

## Spannungen

### Überwachung über fünf Jahre hinaus
**Art:** Einschränkung

**Wortlaut:** § 157i Abs 2 (`NOR40118037`): „Die Frist kann auch mehrmals, jedoch höchstens insgesamt um drei Jahre erstreckt werden.“

**Rechtsprechung:** OLG Linz 2 R 179/25v (2026) billigt die Erstreckung um weitere zwei Jahre nach Ablauf der fünf; das ändere nichts »an der von der herrschenden Meinung argumentierten teleologischen Reduktion der Höchstzahlungsfrist«. Der Schuldner hatte im Plan zugestimmt, einer Erstreckung nicht entgegenzutreten. Gegen den Beschluss über die Erstreckung ist der OGH nicht anrufbar (Satz 7); in einem anderen Verfahren, etwa einem Prozess des Treuhänders, könnte er sich dazu äußern.

**Modell:** `erstrecken` rechnet beide Lesarten (`io_treuhand_erstreckung`).

## Zeitlicher Bereich

* §§ 157g bis 157m gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Davor standen ähnliche Regeln in §§ 145, 156 und 157b bis 157g KO. Die Funktionen kennen diesen Stichtag nicht.

**Frühjahr 2020:** Die 14 Tage für die Rechnung rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Inhalt und Prüfung der Rechnung (§§ 121, 122), Eintragung der Hypothek, Bekanntmachung der Verlängerung, Prozesse des Treuhänders im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157g, 157h, 157i, 157j, 157k, 157l, 157m IO (Vermögensübergabe an den Treuhänder, Verwertung, Fristen, Verzug), OLG Linz 2 R 179/25v, OLG Wien 6 R 176/24g, OGH 8 Ob 109/13g | `io_treuhand_widerruf`, `io_treuhand_unwirksam`, `io_treuhand_rechnungsjahr`, `io_treuhand_rechnung`, `io_treuhand_urteil`, `io_treuhand_neue_masse`, `io_treuhand_sperre`, `io_treuhand_hypothek`, `io_treuhand_zahlungsfrist`, `io_treuhand_erstreckung`, `io_treuhand_frist_laeuft`, `io_treuhand_abstimmung`, `io_treuhand_lohn`, `io_treuhand_einstellung`, `io_treuhand_verzug`, `io_treuhand_rest`

namespace AustrianLawLean.IO.SanierungsplanVermoegen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Ende Fristfunktion)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.SanierungsplanInhalt (quoteCent)
open AustrianLawLean.IO.SanierungsplanUeberwachung (Einstellungsgrund einstellen)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Stellung des Treuhänders (§ 157g) -/

/-- § 157g Abs 1: Kann der Schuldner die Ermächtigung widerrufen? `beendet`: Die Tätigkeit des Treuhänders ist zu Ende; dafür sagt die Stelle nichts mehr.
    * @key p157g/abs1
    * @nicht-modelliert p157g/abs2: Der Treuhänder haftet nicht als Übernehmer des Vermögens (§ 1409 ABGB, § 38 UGB). -/
def widerrufen (beendet : Bool) : Ausgang := if beendet then .nichtGeregelt else .ausgeschlossen

/-- Solange der Treuhänder arbeitet, bleibt es dabei. -/
theorem io_treuhand_widerruf : widerrufen false = .ausgeschlossen ∧ widerrufen true = .nichtGeregelt := by
  decide

/-- Wer sich auf die Unwirksamkeit beruft. -/
inductive Berufender where
  /-- Ein Gläubiger, für den der Treuhänder das Vermögen hält. -/
  | glaeubiger
  /-- Der Schuldner oder sein Vertragspartner. -/
  | vertragsseite
  /-- Ein unbeteiligter Dritter. -/
  | dritter
  deriving DecidableEq, Repr

/-- § 157g Abs 3: Kann diese Person geltend machen, dass eine Handlung des Schuldners unwirksam ist? `betrifftVermoegen`: Sie betrifft das übergebene Vermögen. `ermaechtigt`: Der Treuhänder hat ihn dazu ermächtigt.
    * @key p157g/abs3 -/
def unwirksamFuer (betrifftVermoegen : Wertung) (ermaechtigt : Bool) : Berufender → Ausgang
  | .glaeubiger => folgeWenn (betrifftVermoegen.und (Wertung.ofBool !ermaechtigt))
  | .vertragsseite => .ausgeschlossen
  | .dritter => .nichtGeregelt

/-- Der Schuldner verkauft eine übergebene Maschine: Die Gläubiger können sich wehren, der Käufer kommt damit nicht vom Vertrag los. -/
theorem io_treuhand_unwirksam : unwirksamFuer .ja false .glaeubiger = .besteht ∧ unwirksamFuer .ja true .glaeubiger = .nichtGeregelt ∧ unwirksamFuer .nein false .glaeubiger = .nichtGeregelt ∧ unwirksamFuer .offen false .glaeubiger = .offen ∧ unwirksamFuer .ja false .vertragsseite = .ausgeschlossen ∧ unwirksamFuer .ja false .dritter = .nichtGeregelt := by
  decide

/-- § 157g Abs 4 Satz 3: Letzter Tag des Rechnungsjahrs mit der Nummer `n` (null für das erste), nach dem Wortlaut und nach der Lesart des § 83 Abs 1 EO, die ein Jahr später endet. Jedes weitere dauert zwölf Monate.
    * @key p157g/abs4/satz3 -/
def rechnungsjahrEnde (beginn : Datum) (n : Nat) : Datum × Datum :=
  let ende := fun jahre : Nat => ((⟨beginn.jahr, beginn.monat, 1⟩ : Datum).plusMonate (12 * jahre + 1)).vortag
  (ende n, ende (n + 1))

/-- Beginn am 10. Juni 2027: erstes Rechnungsjahr bis 30. Juni 2027 oder erst bis 30. Juni 2028. -/
theorem io_treuhand_rechnungsjahr : rechnungsjahrEnde ⟨2027, 6, 10⟩ 0 = (⟨2027, 6, 30⟩, ⟨2028, 6, 30⟩) ∧ rechnungsjahrEnde ⟨2027, 6, 10⟩ 1 = (⟨2028, 6, 30⟩, ⟨2029, 6, 30⟩) ∧ rechnungsjahrEnde ⟨2027, 12, 31⟩ 0 = (⟨2027, 12, 31⟩, ⟨2028, 12, 31⟩) ∧ rechnungsjahrEnde ⟨2028, 2, 1⟩ 0 = (⟨2028, 2, 29⟩, ⟨2029, 2, 28⟩) := by
  decide +kernel

/-- § 157g Abs 4 Satz 2: Kommt die Rechnung über das Rechnungsjahr `n` an diesem Tag rechtzeitig? `planZeitpunkt`: Tag, den der Plan dafür nennt; er geht vor. `none`: Der Plan nennt keinen, dann gelten 14 Tage.
    * @key p157g/abs4/satz2
    * @nicht-modelliert p157g/abs4/satz1: Anordnung des Gerichts, Schlussrechnung, Prüfung nach §§ 121 und 122. -/
def rechnungRechtzeitig (planZeitpunkt : Option Datum) (beginn : Datum) (n : Nat) (tag : Datum) : Wertung :=
  let letzter := fun d : Datum => tagesfristEnde (argKalender .offen) d.toTag 14
  match planZeitpunkt with
  | some d => (Fristfunktion.zivilrecht.ende (argKalender .offen) d.toTag).rechtzeitig tag.toTag
  | none => (Ende.aus (letzter (rechnungsjahrEnde beginn n).1) (letzter (rechnungsjahrEnde beginn n).2)).rechtzeitig tag.toTag

/-- Beginn am 10. Juni 2027: 14 Tage nach dem 30. Juni ist der 14. Juli; danach ist es offen, bis ein Jahr später auch die andere Lesart endet. Beginn im März 2027: Der 14. April zählt, der 15. ist offen; ein Jahr später endet die Frist am Karfreitag und damit am Dienstag nach Ostern, dem 18. April 2028. Nennt der Plan den 31. Juli 2027, einen Samstag, zählt noch Montag, der 2. August; nennt er den Karfreitag, ist es am Dienstag nach Ostern offen. -/
theorem io_treuhand_rechnung :
    let r := rechnungRechtzeitig none ⟨2027, 6, 10⟩
    r 0 ⟨2027, 7, 14⟩ = .ja ∧ r 0 ⟨2027, 7, 15⟩ = .offen ∧ r 0 ⟨2028, 7, 14⟩ = .offen ∧ r 0 ⟨2028, 7, 15⟩ = .nein ∧ r 1 ⟨2028, 7, 14⟩ = .ja ∧
    rechnungRechtzeitig none ⟨2027, 3, 1⟩ 0 ⟨2027, 4, 14⟩ = .ja ∧ rechnungRechtzeitig none ⟨2027, 3, 1⟩ 0 ⟨2027, 4, 15⟩ = .offen ∧ rechnungRechtzeitig none ⟨2027, 3, 1⟩ 0 ⟨2028, 4, 18⟩ = .offen ∧ rechnungRechtzeitig none ⟨2027, 3, 1⟩ 0 ⟨2028, 4, 19⟩ = .nein ∧
    rechnungRechtzeitig (some ⟨2027, 7, 31⟩) ⟨2027, 6, 10⟩ 0 ⟨2027, 7, 15⟩ = .ja ∧ rechnungRechtzeitig (some ⟨2027, 7, 31⟩) ⟨2027, 6, 10⟩ 0 ⟨2027, 8, 2⟩ = .ja ∧ rechnungRechtzeitig (some ⟨2027, 7, 31⟩) ⟨2027, 6, 10⟩ 0 ⟨2027, 8, 3⟩ = .nein ∧ rechnungRechtzeitig (some ⟨2027, 3, 26⟩) ⟨2026, 3, 1⟩ 0 ⟨2027, 3, 30⟩ = .offen := by
  decide +kernel

/-! ## Prozesse, neue Insolvenz, Hypothek (§ 157h) -/

/-- § 157h Abs 1: Wirkt ein Urteil aus einem Prozess des Treuhänders auch gegen den Schuldner?
    * @key p157h/abs1 -/
def bindetSchuldner (rechtskraeftig : Bool) (betrifftVermoegen : Wertung) : Ausgang := folgeWenn ((Wertung.ofBool rechtskraeftig).und betrifftVermoegen)

/-- Verliert der Treuhänder rechtskräftig, kann der Schuldner die Sache nicht neu aufrollen. -/
theorem io_treuhand_urteil : bindetSchuldner true .ja = .besteht ∧ bindetSchuldner false .ja = .nichtGeregelt ∧ bindetSchuldner true .nein = .nichtGeregelt ∧ bindetSchuldner true .offen = .offen := by
  decide

/-- § 157h Abs 2 Satz 1: Gehört Vermögen des Schuldners zur Masse eines Insolvenzverfahrens, das während der Überwachung eröffnet wird? `uebergeben`: Es wurde nach dem Plan dem Treuhänder übergeben. `eingestellt`: Die Überwachung wurde inzwischen eingestellt. Für anderes Vermögen gilt § 2.
    * @key p157h/abs2/satz1 -/
def inNeuerMasse (uebergeben eingestellt : Bool) : Ausgang := if !uebergeben then .nichtGeregelt else if eingestellt then .besteht else .ausgeschlossen

/-- Erst mit der Einstellung kommt es dazu. -/
theorem io_treuhand_neue_masse : inNeuerMasse true false = .ausgeschlossen ∧ inNeuerMasse true true = .besteht ∧ inNeuerMasse false false = .nichtGeregelt ∧ inNeuerMasse false true = .nichtGeregelt := by
  decide

/-- § 157h Abs 2 Satz 2 mit § 11 Abs 2: Muss ein Pfandgläubiger oder Eigentümer am Tag `tag` noch warten, weil mit der Rechtskraft der Bestätigung neue sechs Monate laufen? Die übrigen Eingaben wie in `IO.Absonderung.gesperrt`. `none` für Tage vor der Rechtskraft; dafür gilt § 11 selbst.
    * @key p157h/abs2/satz2 -/
def neuGesperrt (rechtskraft tag : Datum) (gefaehrdet unerlaesslich andereExekutionErfolglos : Wertung) : Option Wertung :=
  if Datum.lt tag rechtskraft then none
  else some (((Fristfunktion.zeitablauf.ende (argKalender .offen) (rechtskraft.plusMonate 6).toTag).rechtzeitig tag.toTag).und (gefaehrdet.und (unerlaesslich.und andereExekutionErfolglos).nicht))

/-- Rechtskraft am 13. April 2027: gesperrt bis 13. Oktober. Endet die Zeit an einem Sonntag (17. Oktober), wird sie nicht länger. -/
theorem io_treuhand_sperre :
    let g := neuGesperrt ⟨2027, 4, 13⟩
    g ⟨2027, 4, 12⟩ .ja .nein .nein = none ∧ g ⟨2027, 4, 13⟩ .ja .nein .nein = some .ja ∧ g ⟨2027, 10, 13⟩ .ja .nein .nein = some .ja ∧ g ⟨2027, 10, 14⟩ .ja .nein .nein = some .nein ∧ g ⟨2027, 5, 1⟩ .nein .nein .nein = some .nein ∧ g ⟨2027, 5, 1⟩ .ja .ja .ja = some .nein ∧ g ⟨2027, 5, 1⟩ .ja .ja .nein = some .ja ∧ g ⟨2027, 5, 1⟩ .ja .nein .ja = some .ja ∧
    neuGesperrt ⟨2027, 4, 17⟩ ⟨2027, 10, 18⟩ .ja .nein .nein = some .nein := by
  decide +kernel

/-- § 157h Abs 3 Satz 3: Muss das Insolvenzgericht die gerichtliche Verwertung der Liegenschaft bewilligen? `hypothekImPlan`: Der Plan sieht eine Hypothek zur Sicherung vor. `antrag`: Der Treuhänder beantragt es. `schuldnerVernommen`: Der Schuldner wurde dazu vernommen.
    * @key p157h/abs3/satz3
    * @nicht-modelliert p157h/abs3/satz1: Eintragung für die Gläubiger ohne Namen.
    * @nicht-modelliert p157h/abs3/satz2: Anmerkung, dass nur der Treuhänder verfügen kann. -/
def verwertungBewilligen (hypothekImPlan antrag schuldnerVernommen : Bool) : Ausgang := if !hypothekImPlan then .nichtGeregelt else befugnis (Wertung.ofBool (antrag && schuldnerVernommen))

/-- Ohne Anhörung des Schuldners geht es nicht. -/
theorem io_treuhand_hypothek : verwertungBewilligen true true true = .besteht ∧ verwertungBewilligen true true false = .ausgeschlossen ∧ verwertungBewilligen true false true = .ausgeschlossen ∧ verwertungBewilligen false true true = .nichtGeregelt := by
  decide

/-! ## Übergabe zur Verwertung (§§ 157i bis 157k) -/

/-- § 157i Abs 2 Satz 1: Ende der Zahlungsfrist für das übergebene Vermögen. `erstreckt`: Monate, um die sie schon erstreckt wurde.
    * @key p157i/abs2/satz1
    * @nicht-modelliert p157i/abs1/satz1: Vorschlag im Plan.
    * @nicht-modelliert p157i/abs1/satz2: Forderungen und Anfechtungsansprüche, die der Treuhänder geltend macht, müssen bestimmt bezeichnet sein. -/
def zahlungsfrist (annahme : Datum) (erstreckt : Nat) : Ende := Fristfunktion.zivilrecht.ende (argKalender .offen) (annahme.plusMonate (24 + erstreckt)).toTag

/-- Annahme am 1. Juni 2026: bis 1. Juni 2028. Annahme am 20. März 2027: Der 20. März 2029 ist ein Dienstag. Annahme am 5. Juni 2025: Der 5. Juni 2027 ist ein Samstag, es zählt noch Montag, der 7. -/
theorem io_treuhand_zahlungsfrist :
    let r := fun a (t : Datum) => (zahlungsfrist a 0).rechtzeitig t.toTag
    r ⟨2026, 6, 1⟩ ⟨2028, 6, 1⟩ = .ja ∧ r ⟨2026, 6, 1⟩ ⟨2028, 6, 2⟩ = .nein ∧ r ⟨2027, 3, 20⟩ ⟨2029, 3, 20⟩ = .ja ∧ r ⟨2027, 3, 20⟩ ⟨2029, 3, 21⟩ = .nein ∧ r ⟨2025, 6, 5⟩ ⟨2027, 6, 7⟩ = .ja ∧ r ⟨2025, 6, 5⟩ ⟨2027, 6, 8⟩ = .nein ∧ r ⟨2025, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    ((zahlungsfrist ⟨2026, 6, 1⟩ 36).rechtzeitig (⟨2031, 6, 3⟩ : Datum).toTag) = .ja ∧ ((zahlungsfrist ⟨2026, 6, 1⟩ 36).rechtzeitig (⟨2031, 6, 4⟩ : Datum).toTag) = .nein := by
  decide +kernel

/-- Zwei Lesarten der Höchstdauer in § 157i Abs 2 Satz 3. -/
inductive Lesart157i where
  /-- Zusammen nie mehr als drei Jahre dazu. -/
  | wortlaut
  /-- OLG Linz 2 R 179/25v: auch länger, wenn der Treuhänder ein laufendes Verfahren gehörig fortsetzt. -/
  | reduktion
  deriving DecidableEq, Repr

/-- § 157i Abs 2 Satz 2 bis 4: Ist die Frist um `neu` Monate zu erstrecken? `bisher`: Monate, um die sie schon erstreckt wurde. `antrag`: Tag, an dem der Treuhänder es beantragt, `none` ohne seinen Antrag. `interesse`: Es entspricht dem überwiegenden Interesse der Beteiligten. `gehoerig`: Er setzt ein Verfahren über das übergebene Vermögen gehörig fort.
    * @key p157i/abs2/satz2
    * @key p157i/abs2/satz3
    * @key p157i/abs2/satz4
    * @nicht-modelliert p157i/abs2/satz5: Vernehmung des Schuldners.
    * @nicht-modelliert p157i/abs2/satz6: Bekanntmachung.
    * @nicht-modelliert p157i/abs2/satz7: Kein weiteres Rechtsmittel; siehe `IO.SanierungsplanUeberwachung.rekursAnOgh`. -/
def erstrecken (l : Lesart157i) (annahme : Datum) (bisher neu : Nat) (antrag : Option Datum) (interesse gehoerig : Wertung) : Ausgang :=
  let innerhalb := Wertung.ofBool (decide (bisher + neu ≤ 36))
  let dauer : Wertung := match l with
    | .wortlaut => innerhalb
    | .reduktion => innerhalb.oder gehoerig
  match antrag with
  | none => .ausgeschlossen
  | some tag => befugnis (((zahlungsfrist annahme bisher).rechtzeitig tag.toTag).und (interesse.und dauer))

/-- Der Fall des OLG Linz: Frist bis 27. Oktober 2025, Antrag am 24., weitere zwei Jahre. Nach dem Wortlaut ist es zu lang, nach der Reduktion geht es. Ein Antrag nach Fristende kommt immer zu spät. -/
theorem io_treuhand_erstreckung :
    let e := fun l bisher neu antrag => erstrecken l ⟨2020, 10, 27⟩ bisher neu antrag .ja .ja
    e .wortlaut 36 24 (some ⟨2025, 10, 24⟩) = .ausgeschlossen ∧ e .reduktion 36 24 (some ⟨2025, 10, 24⟩) = .besteht ∧ e .reduktion 36 24 (some ⟨2025, 10, 27⟩) = .besteht ∧ e .reduktion 36 24 (some ⟨2025, 10, 28⟩) = .ausgeschlossen ∧ e .wortlaut 0 36 (some ⟨2022, 10, 1⟩) = .besteht ∧ e .wortlaut 0 37 (some ⟨2022, 10, 1⟩) = .ausgeschlossen ∧ e .wortlaut 12 24 (some ⟨2023, 10, 1⟩) = .besteht ∧ e .wortlaut 0 12 none = .ausgeschlossen ∧
    erstrecken .reduktion ⟨2020, 10, 27⟩ 36 24 (some ⟨2025, 10, 24⟩) .ja .nein = .ausgeschlossen ∧ erstrecken .reduktion ⟨2020, 10, 27⟩ 0 12 (some ⟨2022, 10, 1⟩) .ja .nein = .besteht ∧ erstrecken .wortlaut ⟨2020, 10, 27⟩ 0 12 (some ⟨2022, 10, 1⟩) .nein .ja = .ausgeschlossen ∧ erstrecken .wortlaut ⟨2020, 10, 27⟩ 0 12 (some ⟨2022, 10, 1⟩) .offen .ja = .offen := by
  decide +kernel

/-- § 157i Abs 2 Satz 4: Läuft die Frist am Tag `tag` noch? Nach einem rechtzeitigen Antrag endet sie nicht, bevor die Entscheidung darüber rechtskräftig ist. `rechtskraft`: dieser Tag, `none`, solange er aussteht.
    * @key p157i/abs2/satz4 -/
def laeuftNoch (annahme : Datum) (bisher : Nat) (antrag rechtskraft : Option Datum) (tag : Datum) : Wertung :=
  let ende := zahlungsfrist annahme bisher
  let rechtzeitig : Wertung := match antrag with | none => .nein | some a => ende.rechtzeitig a.toTag
  (ende.rechtzeitig tag.toTag).oder (rechtzeitig.und (Wertung.ofBool (rechtskraft.all fun r => Datum.le tag r)))

/-- Der Treuhänder muss nicht fürchten, dass die Frist während des Verfahrens abläuft. -/
theorem io_treuhand_frist_laeuft :
    let l := laeuftNoch ⟨2020, 10, 27⟩ 36
    l none none ⟨2025, 10, 27⟩ = .ja ∧ l none none ⟨2025, 10, 28⟩ = .nein ∧ l (some ⟨2025, 10, 24⟩) none ⟨2025, 12, 1⟩ = .ja ∧ l (some ⟨2025, 10, 24⟩) (some ⟨2026, 1, 28⟩) ⟨2026, 1, 28⟩ = .ja ∧ l (some ⟨2025, 10, 24⟩) (some ⟨2026, 1, 28⟩) ⟨2026, 1, 29⟩ = .nein ∧ l (some ⟨2025, 10, 28⟩) none ⟨2025, 12, 1⟩ = .nein := by
  decide +kernel

/-- § 157j: Darf in derselben Tagsatzung abgestimmt werden, wenn der Schuldner seinen Vorschlag dort ändert? Entweder nach § 145a, oder „auch dann“, wenn alle drei Bedingungen erfüllt sind. `gesamtesVermoegen`: Er übergibt innerhalb einer im Plan bestimmten Frist alles. `quoteZuErwarten`: Die zuletzt angebotene Quote wird insgesamt erreicht werden. `haftetFuerRest`: Erreicht der Treuhänder sie nicht, schuldet der Schuldner den fehlenden Betrag weiter.
    * @key p157j/t1/satz1
    * @key p157j/z1
    * @key p157j/z2
    * @key p157j/z3 -/
def gleichAbstimmen (alleAnwesend : Bool) (unguenstiger gesamtesVermoegen quoteZuErwarten : Wertung) (haftetFuerRest : Bool) : Ausgang :=
  if SanierungsplanTagsatzung.geaendert alleAnwesend unguenstiger = .besteht then .besteht
  else befugnis (unguenstiger.nicht.oder (gesamtesVermoegen.und (quoteZuErwarten.und (Wertung.ofBool haftetFuerRest))))

/-- Nicht alle Gläubiger sind da, der neue Vorschlag ist ungünstiger: Alle drei Bedingungen müssen erfüllt sein. -/
theorem io_treuhand_abstimmung :
    let g := gleichAbstimmen false .ja
    g .ja .ja true = .besteht ∧ g .nein .ja true = .ausgeschlossen ∧ g .ja .nein true = .ausgeschlossen ∧ g .ja .ja false = .ausgeschlossen ∧ g .ja .offen true = .offen ∧ gleichAbstimmen true .ja .nein .nein false = .besteht ∧ gleichAbstimmen false .nein .nein .nein false = .besteht ∧ gleichAbstimmen false .offen .nein .nein false = .offen ∧ gleichAbstimmen false .offen .ja .ja true = .besteht := by
  decide

/-- § 157k Abs 1 mit § 82 Abs 1: Die Regelentlohnung des Treuhänders rechnet `IO.Entlohnung.regelentlohnung`, ohne Umsatzsteuer, vom Erlös der Verwertung. 100.000 Euro Erlös: 3.000 Euro fest und 16.100 aus der Staffel. Wer nur überwacht, bekommt weit weniger (`io_plan_treuhaender_lohn`). Zuschläge und Abschläge sind hier nicht gerechnet.
    * @key p157k/abs1
    * @nicht-modelliert p157k/abs2: Abweichungen, auch danach, ob der Plan erfüllt wurde, und Verfahren (§§ 82b, 82c, 125). -/
theorem io_treuhand_lohn : Entlohnung.regelentlohnung ⟨2027, 6, 1⟩ 10000000 = 1910000 ∧ Entlohnung.regelentlohnung ⟨2027, 6, 1⟩ 0 = 300000 := by
  decide

/-! ## Einstellung und Verzug (§§ 157l, 157m) -/

/-- Was der Schuldner übergeben hat. -/
inductive Umfang where
  /-- Sein gesamtes Vermögen. -/
  | alles
  /-- Das Wesentliche, aber nicht alles. -/
  | wesentliches
  /-- Einzelne Werte. -/
  | teil
  deriving DecidableEq, Repr

/-- § 157l: Ist die Überwachung einzustellen, wenn der Schuldner Vermögen zur Verwertung übergeben hat? Aussichtslosigkeit (§ 157e Abs 2) ist kein Grund; die anderen Gründe bleiben.
    * @key p157l/t1 -/
def einstellenTrotzUebergabe (heute : Datum) (u : Umfang) : Einstellungsgrund → Wertung
  | .aussichtslos w => if u = .teil then w.und .offen else .nein
  | g => einstellen heute g

/-- Zeichnet sich ab, dass der Erlös nicht reicht, arbeitet der Treuhänder trotzdem weiter. -/
theorem io_treuhand_einstellung :
    let e := einstellenTrotzUebergabe ⟨2027, 7, 1⟩
    e .alles (.aussichtslos .ja) = .nein ∧ e .wesentliches (.aussichtslos .ja) = .nein ∧ e .teil (.aussichtslos .ja) = .offen ∧ e .teil (.aussichtslos .nein) = .nein ∧ e .alles (.verstoss .ja) = .ja ∧ e .alles (.keinErfolgreicherAntrag ⟨2027, 6, 1⟩ none false) = .ja := by
  decide +kernel

/-- § 157m: Treten die Verzugsfolgen des § 156a ein? `fristgerecht`: Die Übergabe geschah innerhalb der Frist des Plans. `verzug`: Die Voraussetzungen des § 156a liegen vor (`IO.SanierungsplanVerzug.verzug`).
    * @key p157m/t1 -/
def verzugsfolgen (u : Umfang) (fristgerecht : Bool) (verzug : Wertung) : Wertung :=
  if !fristgerecht then verzug else match u with
  | .alles => .nein
  | .wesentliches => verzug.und .offen
  | .teil => verzug

/-- Alles rechtzeitig übergeben: Die alte Schuld lebt nicht mehr auf, auch wenn die Quote nie ganz bezahlt wird. -/
theorem io_treuhand_verzug : verzugsfolgen .alles true .ja = .nein ∧ verzugsfolgen .alles false .ja = .ja ∧ verzugsfolgen .wesentliches true .ja = .offen ∧ verzugsfolgen .wesentliches true .nein = .nein ∧ verzugsfolgen .teil true .ja = .ja := by
  decide

/-- § 157m mit OLG Wien 6 R 176/24g: Was der Schuldner einem Gläubiger nach dem Ende der Treuhandschaft noch schuldet, in Cent. `promille`: zugesagte Quote. `erhalten`: was der Gläubiger schon bekommen hat. `nurMindestquote`: Der Plan schließt die Haftung für mehr als die Mindestquote von 20 % aus. -/
def restCent (forderung promille erhalten : Nat) (nurMindestquote : Bool) : Nat := quoteCent forderung (if nurMindestquote then min promille 200 else promille) - erhalten

/-- 10.000 Euro, zugesagt 30 %, der Treuhänder brachte 1.500 Euro: Es fehlen 1.500 Euro, bei beschränkter Haftung nur 500. -/
theorem io_treuhand_rest : restCent 1000000 300 150000 false = 150000 ∧ restCent 1000000 300 150000 true = 50000 ∧ restCent 1000000 300 300000 false = 0 ∧ restCent 1000000 200 0 true = 200000 := by
  decide

end AustrianLawLean.IO.SanierungsplanVermoegen

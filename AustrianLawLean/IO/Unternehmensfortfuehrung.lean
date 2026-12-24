import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.IO.WirkungEroeffnung
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Fortführung und Schließung des Unternehmens (§§ 114a, 114b, 114c, 115 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 114a (`NOR40117948`), § 114b (`NOR40117949`), § 114c (`NOR40117950`), § 115 (`NOR40117951`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 91a (`NOR40118478`), gerechnet in `IO.Glaeubigerversammlung`; § 168 (`NOR40118002`); Folgen für Arbeitsverhältnisse (§ 25) in `IO.BestandArbeitsvertrag`.

* **§ 114a Abs 1:** Der Verwalter hat das Unternehmen „bis zur Berichtstagsatzung fortzuführen, es sei denn, es ist offenkundig, daß eine Fortführung des Unternehmens zu einer Erhöhung des Ausfalls führen wird, den die Insolvenzgläubiger erleiden“. So lange kann es „nur als Ganzes und nur dann veräußert werden, wenn der Verkauf offenkundig dem gemeinsamen Interesse der Insolvenzgläubiger entspricht“.
* **§ 114a Abs 2:** Schließen und wiedereröffnen geht „nur nach Bewilligung durch das Insolvenzgericht“.
* **§ 114b Abs 2:** Sind die Voraussetzungen gegeben, spricht das Gericht die Fortführung aus. Für einen Sanierungsplan räumt es dem Schuldner auf Antrag eine Frist ein; sie „darf 14 Tage nicht übersteigen“. „Währenddessen darf das Unternehmen nicht verwertet werden.“
* **§ 114c Abs 1:** Danach ist das Unternehmen „erst zu verwerten, wenn der Sanierungsplanvorschlag nicht innerhalb von 90 Tagen angenommen wird oder wenn er nicht mehr dem gemeinsamen Interesse der Insolvenzgläubiger entspricht oder wenn die Voraussetzungen für eine Fortführung nicht mehr gegeben sind“.
* **§ 115 Abs 1 und 2:** Schließung nur, „wenn auf Grund der Erhebungen feststeht, daß anders eine Erhöhung des Ausfalls, den die Insolvenzgläubiger erleiden, nicht vermeidbar ist“. Vermeidbar ist sie „jedenfalls dann“, wenn jemand schriftlich in ausreichendem Umfang haftet.
* **§ 115 Abs 4:** Das Gericht hat die Schließung „jedenfalls ein Jahr nach Eröffnung des Insolvenzverfahrens anzuordnen oder zu bewilligen“, wenn bis dahin kein Sanierungsplanvorschlag angenommen wurde. Die Frist kann „auch mehrmals, jedoch höchstens insgesamt um zwei Jahre erstreckt werden“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 114a 0/3, § 115 2/26, zu §§ 114b und 114c kein Treffer; VwGH und VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 1 Ob 2050/96v, 8 ObA 36/06m, 8 Ob 110/02p, OLG Wien 6 R 13/26i, OLG Wien 6 R 94/26a.

* **OGH 1 Ob 2050/96v, RS0106331** (zur KO, 1996): Dass die Schließung nötig ist, muss »entgegen dem Wortlaut des § 115 Abs 1 KO nicht "feststehen", sondern es genügt bereits eine hohe Wahrscheinlichkeit«. **RS0106330:** Haftungserklärungen Dritter sind »keine conditio sine qua non«. **RS0106332:** Keine Schließung, solange eine Tilgung der neuen Masseverbindlichkeiten aus den Erlösen »überwiegend wahrscheinlich bleibt«.
* **OGH 8 Ob 110/02p, RS0116700** (zur KO, 2002): Die Vorschrift schützt auch den Schuldner. Der Verwalter haftet ihm, wenn er das Unternehmen pflichtwidrig schließt. **RS0116699:** und zwar »mit oder ohne konkursgerichtlicher Genehmigung«.
* **OGH 8 ObA 36/06m, RS0120899** (zur KO, 2006): Fasst das Gericht in der Berichtstagsatzung keinen Beschluss über die Fortführung, beginnt für die Arbeitnehmer die Monatsfrist des § 25 mit dem Abschluss dieser Tagsatzung.
* **OGH 8 Ob 17/97a, RS0107280** (zur KO, 1997): Über die Art der Verwertung (heute § 114a Abs 4) »ist eine Abstimmung des Gläubigerausschusses erforderlich«.
* **OLG Wien 6 R 13/26i und 6 R 94/26a** (2026): Vor der Schließung ist der Schuldner zu hören; eine schriftliche Äußerung mit Frist genügt. Fehlt die Anhörung, ist das ein Verfahrensmangel, aber keine Nichtigkeit. Geschlossen werden kann auch, wenn der Betrieb aus anderen Gründen nicht weitergehen kann, etwa ohne Gewerbeberechtigung oder ohne benutzbares Konto.

**Materialien** (Auslegungshilfe): ErläutRV 734 BlgNR XX. GP: ‚Nur dann, wenn es offenkundig ist, daß die Fortführung des Unternehmens zu einer Schädigung der Konkursgläubiger führen wird, ist das Unternehmen sofort zu schließen.‘ ErläutRV 612 BlgNR XXIV. GP: Die 90 Tage beginnen ‚mit der Vorlage des Vorschlags‘, im Sanierungsverfahren mit der Eröffnung; mit den Erstreckungen ist das Unternehmen ‚jedenfalls nach drei Jahren zu schließen‘.

## Befunde

* **Im Zweifel geht es weiter** (`io_fortfuehrung_bis_berichtstagsatzung`): Bis zur Berichtstagsatzung muss der Verwalter das Unternehmen fortführen, solange der Schaden nicht offenkundig ist.
* **Auch der Verwalter darf nicht eigenmächtig zusperren** (`io_schliessung_nur_mit_gericht`).
* **Wer für die Verluste haftet, kann die Schließung verhindern** (`io_schliessung_faelle`), muss dafür aber mindestens drei volle Monate abdecken (`io_haftungserklaerung`).
* **Nach spätestens drei Jahren ist Schluss** (`io_schliessung_hoechstdauer`), außer ein Sanierungsplan wurde rechtzeitig angenommen.

## Auslegung

* **Verkauf nur als Ganzes** (§ 114a Abs 1 Satz 2): gerechnet für die Zeit bis zur Berichtstagsatzung; die Materialien sprechen von der ‚Prüfphase‘. Danach kann das Unternehmen auch in Teilen verkauft werden.
* **Haftungserklärung unter dem Maß des § 115 Abs 2 Satz 2:** Sie kann nach Satz 1 trotzdem ausreichen; das Ergebnis ist `offen`.
* **Anteiliger Betrag** (§ 115 Abs 2 Satz 2): der Verlust der letzten zwölf Monate, nach Monaten auf den Zeitraum der Fortführung umgelegt. Wie angebrochene Monate zählen, sagt das Gesetz nicht; die Zahl der Monate ist Eingabe.
* **Tag der Eröffnung:** Die Wirkungen beginnen am Tag nach der Bekanntmachung (§ 2). Ob Fristen „ab Eröffnung“ von diesem oder vom Tag der Bekanntmachung laufen, ist nicht geklärt; wo es darauf ankommt, ist das Ergebnis `offen`. Alle Fristen hier laufen bloß ab, sie verschieben sich nicht wegen eines Wochenendes.
* **Ablehnende Beschlüsse** nach § 114b Abs 2: Das Rechtsmittel ist gegen „diese Beschlüsse“ ausgeschlossen, also gegen Fortführung und Fristeinräumung. Für die Ablehnung ist es `offen`.

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`); § 115 Abs 4 auch für Verfahren, die am 30. Juni 2010 anhängig waren (§ 273 Abs 8). Davor war nach § 115 Abs 4 (`NOR12039508`) nur ein weiteres Jahr möglich, und § 114b (`NOR40030182`) unterschied zwischen befristeter und unbefristeter Fortführung. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Bericht des Verwalters im Einzelnen, Haftung des Verwalters (in `IO.Verwalterpflichten`), Fortführung durch einen Schuldner mit Eigenverwaltung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 114a, 114b, 114c, 115 IO (Fortführung, Berichtstagsatzung, Sanierungsplanfrist, Verwertungssperre, Schließung des Unternehmens), OGH 1 Ob 2050/96v, 8 Ob 110/02p, 8 ObA 36/06m | `io_fortfuehrung_bis_berichtstagsatzung`, `io_schliessung_nur_mit_gericht`, `io_verwertungsart`, `io_fortfuehrungsbeschluss`, `io_verwertungssperre`, `io_haftungserklaerung`, `io_schliessung_faelle`, `io_schliessung_hoechstdauer`

namespace AustrianLawLean.IO.Unternehmensfortfuehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.IO.WirkungEroeffnung (wirkungsbeginn)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-- Prüft eine Bedingung für beide möglichen Tage der Eröffnung: den Tag der Bekanntmachung und den Tag danach. Gehen die Antworten auseinander, ist sie `offen`.
    * Keine Stelle des Gesetzes; Baustein für Fristen ab der Eröffnung. -/
def beideTage (bekanntmachung : Datum) (f : Datum → Bool) : Wertung :=
  if f bekanntmachung && f (wirkungsbeginn bekanntmachung) then .ja else if f bekanntmachung || f (wirkungsbeginn bekanntmachung) then .offen else .nein

/-! ## Bis zur Berichtstagsatzung (§ 114a) -/

/-- § 114a Abs 1 Satz 1: Muss der Verwalter das Unternehmen bis zur Berichtstagsatzung fortführen? `schadenOffenkundig`: Die Fortführung wird offenkundig den Ausfall der Gläubiger erhöhen.
    * @key p114a/abs1/satz1 -/
def fortzufuehren (schadenOffenkundig : Wertung) : Ausgang := folgeWenn schadenOffenkundig.nicht

/-- § 114a Abs 1 Satz 2: Kann er es bis dahin verkaufen? `alsGanzes`: Er verkauft das ganze Unternehmen. `interesseOffenkundig`: Der Verkauf entspricht offenkundig dem gemeinsamen Interesse der Gläubiger. Die Genehmigungen nach § 117 kommen dazu.
    * @key p114a/abs1/satz2 -/
def verkaufVorher (alsGanzes : Bool) (interesseOffenkundig : Wertung) : Ausgang := befugnis ((Wertung.ofBool alsGanzes).und interesseOffenkundig)

/-- Nur ein offenkundiger Schaden beendet die Pflicht; ein Verkauf in Teilen geht nicht. -/
theorem io_fortfuehrung_bis_berichtstagsatzung :
    fortzufuehren .nein = .besteht ∧ fortzufuehren .ja = .nichtGeregelt ∧ fortzufuehren .offen = .offen ∧ verkaufVorher true .ja = .besteht ∧ verkaufVorher true .nein = .ausgeschlossen ∧ verkaufVorher false .ja = .ausgeschlossen ∧ verkaufVorher true .offen = .offen := by
  decide

/-- Wer vor dem Beschluss über Schließung oder Wiedereröffnung zu hören ist. -/
inductive Anzuhoeren where
  /-- Der Gläubigerausschuss. -/
  | ausschuss
  /-- Der Schuldner und sonstige Auskunftspersonen. `rechtzeitigMoeglich`: Es ist rechtzeitig möglich. -/
  | schuldnerOderAuskunftsperson (rechtzeitigMoeglich : Wertung)
  deriving DecidableEq, Repr

/-- § 114a Abs 2 Satz 1: Darf der Verwalter das Unternehmen oder einen Bereich schließen oder wiedereröffnen? `bewilligt`: Das Insolvenzgericht hat es bewilligt.
    * @key p114a/abs2/satz1 -/
def schliessenOderOeffnen (bewilligt : Bool) : Ausgang := if bewilligt then .besteht else .ausgeschlossen

/-- § 114a Abs 2 Satz 2: Muss das Gericht diese Person vorher hören?
    * @key p114a/abs2/satz2 -/
def anzuhoeren : Anzuhoeren → Ausgang
  | .ausschuss => .besteht
  | .schuldnerOderAuskunftsperson w => folgeWenn w

/-- § 114a Abs 2 Satz 3: Muss das Gericht feststellen, dass das Unternehmen geschlossen bleibt? `schonGeschlossen`: Es war bei der Eröffnung zu. `arbeitsverhaeltnisse`: Es gibt noch aufrechte Arbeitsverhältnisse.
    * @key p114a/abs2/satz3 -/
def geschlossenFeststellen (schonGeschlossen arbeitsverhaeltnisse wiedereroeffnet : Bool) : Ausgang := if schonGeschlossen && arbeitsverhaeltnisse && !wiedereroeffnet then .besteht else .nichtGeregelt

/-- Wo ein Beschluss über Schließung, Wiedereröffnung oder die Feststellung steht. -/
inductive Ort where
  /-- Im Edikt über die Eröffnung. -/
  | edikt
  /-- In einer eigenen Bekanntmachung. -/
  | gesondert
  deriving DecidableEq, Repr

/-- § 114a Abs 3: Wo wird er bekannt gemacht?
    * @key p114a/abs3 -/
def bekanntmachungsort (zugleichMitEroeffnung : Bool) : Ort := if zugleichMitEroeffnung then .edikt else .gesondert

/-- Ohne Gericht keine Schließung. Die Feststellung braucht es nur, wenn noch Arbeitsverhältnisse bestehen. -/
theorem io_schliessung_nur_mit_gericht :
    schliessenOderOeffnen true = .besteht ∧ schliessenOderOeffnen false = .ausgeschlossen ∧ anzuhoeren .ausschuss = .besteht ∧ anzuhoeren (.schuldnerOderAuskunftsperson .ja) = .besteht ∧ anzuhoeren (.schuldnerOderAuskunftsperson .nein) = .nichtGeregelt ∧ anzuhoeren (.schuldnerOderAuskunftsperson .offen) = .offen ∧
    geschlossenFeststellen true true false = .besteht ∧ geschlossenFeststellen true false false = .nichtGeregelt ∧ geschlossenFeststellen true true true = .nichtGeregelt ∧ geschlossenFeststellen false true false = .nichtGeregelt ∧ bekanntmachungsort true = .edikt ∧ bekanntmachungsort false = .gesondert := by
  decide

/-- § 114a Abs 4 mit § 90: Steht die Art der Verwertung fest, wenn das Unternehmen nicht fortgeführt werden kann? `vorschlag`: Der Verwalter hat sie vorgeschlagen. `ausschuss`: Beschluss des Gläubigerausschusses, `none`, wenn keiner bestellt ist. `gericht`: Das Gericht hat genehmigt.
    * @key p114a/abs4 -/
def verwertungsartBestimmt (vorschlag : Bool) (ausschuss : Option Bool) (gericht : Bool) : Bool := vorschlag && gericht && ausschussOderGericht ausschuss gericht

/-- Vorschlag, Beschluss und Genehmigung; ohne Ausschuss entscheidet das Gericht allein über den Vorschlag. -/
theorem io_verwertungsart :
    verwertungsartBestimmt true (some true) true = true ∧ verwertungsartBestimmt true (some false) true = false ∧ verwertungsartBestimmt true (some true) false = false ∧ verwertungsartBestimmt true none true = true ∧ verwertungsartBestimmt false (some true) true = false := by
  decide

/-! ## In der Berichtstagsatzung (§ 114b) -/

/-- § 114b Abs 2 Satz 1 Halbsatz 1: Hat das Gericht die Fortführung auszusprechen? `voraussetzungen`: Die Voraussetzungen für eine Fortführung sind gegeben. Die Gläubiger sind vorher zu hören.
    * @key p114b/abs2/satz1
    * @nicht-modelliert p114b/abs1/satz1: Inhalt des Berichts.
    * @nicht-modelliert p114b/abs1/satz2: Begründung des Berichts mit Markt-, Unternehmens- und Finanzlage. -/
def fortfuehrungAussprechen (voraussetzungen : Wertung) : Ausgang := folgeWenn voraussetzungen

/-- § 114b Abs 2 Satz 1 Halbsatz 2 und Satz 3: Hat es dem Schuldner diese Frist für einen Sanierungsplanantrag einzuräumen? `erfuellbar`: Der Plan ist voraussichtlich erfüllbar, `imInteresse`: Er entspricht dem gemeinsamen Interesse der Gläubiger, `tage`: Länge der Frist.
    * @key p114b/abs2/satz1
    * @key p114b/abs2/satz3 -/
def planfrist (voraussetzungen erfuellbar imInteresse : Wertung) (antrag : Bool) (tage : Nat) : Ausgang :=
  if 14 < tage then .ausgeschlossen else folgeWenn ((voraussetzungen.und (erfuellbar.und imInteresse)).und (Wertung.ofBool antrag))

/-- Beschlüsse nach § 114b Abs 2. -/
inductive Beschluss where
  /-- Das Gericht spricht die Fortführung aus. -/
  | fortfuehrung
  /-- Es räumt die Frist für den Sanierungsplanantrag ein. -/
  | fristeinraeumung
  /-- Es lehnt das eine oder das andere ab. -/
  | ablehnung
  deriving DecidableEq, Repr

/-- § 114b Abs 2 Satz 2: Gibt es dagegen ein Rechtsmittel?
    * @key p114b/abs2/satz2
    * @nicht-modelliert p114b/abs2/satz5: Die Beschlüsse sind öffentlich bekannt zu machen. -/
def rechtsmittel : Beschluss → Ausgang
  | .fortfuehrung | .fristeinraeumung => .ausgeschlossen
  | .ablehnung => .offen

/-- Höchstens 14 Tage und nur auf Antrag; gegen Fortführung und Frist gibt es kein Rechtsmittel. -/
theorem io_fortfuehrungsbeschluss :
    fortfuehrungAussprechen .ja = .besteht ∧ fortfuehrungAussprechen .nein = .nichtGeregelt ∧ planfrist .ja .ja .ja true 14 = .besteht ∧ planfrist .ja .ja .ja true 15 = .ausgeschlossen ∧ planfrist .ja .ja .ja false 14 = .nichtGeregelt ∧ planfrist .nein .ja .ja true 14 = .nichtGeregelt ∧
    planfrist .ja .nein .ja true 14 = .nichtGeregelt ∧ planfrist .ja .ja .nein true 14 = .nichtGeregelt ∧ planfrist .ja .offen .ja true 7 = .offen ∧ rechtsmittel .fortfuehrung = .ausgeschlossen ∧ rechtsmittel .fristeinraeumung = .ausgeschlossen ∧ rechtsmittel .ablehnung = .offen := by
  decide

/-! ## Warten auf den Sanierungsplan (§ 114b Abs 2 Satz 4, § 114c) -/

/-- Wo das Verfahren steht. -/
inductive Planstand where
  /-- Die Frist für den Antrag läuft; ihr letzter Tag. -/
  | antragsfrist (ende : Datum)
  /-- Fristgerechter und zulässiger Antrag; Tag, an dem der Vorschlag vorgelegt wurde. -/
  | vorgelegt (am : Datum)
  /-- Sanierungsverfahren: Der Plan lag schon bei der Eröffnung vor; Tag der Bekanntmachung (§ 168 Abs 2). -/
  | sanierungsverfahren (bekanntmachung : Datum)
  deriving DecidableEq, Repr

/-- § 114b Abs 2 Satz 4, § 114c Abs 1 Satz 2: Ist die Verwertung des Unternehmens an diesem Tag gesperrt, solange der Vorschlag noch nicht angenommen ist? `imInteresse`: Er entspricht noch dem gemeinsamen Interesse der Gläubiger. `fortfuehrbar`: Die Voraussetzungen für die Fortführung sind noch gegeben. Während der Antragsfrist kommt es darauf nicht an.
    * @key p114b/abs2/satz4
    * @key p114c/abs1/satz2 -/
def verwertungGesperrt (s : Planstand) (tag : Datum) (imInteresse fortfuehrbar : Wertung) : Ausgang :=
  match s with
  | .antragsfrist ende => folgeWenn (Wertung.ofBool (Datum.le tag ende))
  | .vorgelegt am => folgeWenn ((Wertung.ofBool (Datum.le tag (am.plusTage 90))).und (imInteresse.und fortfuehrbar))
  | .sanierungsverfahren b => folgeWenn ((beideTage b fun d => Datum.le tag (d.plusTage 90)).und (imInteresse.und fortfuehrbar))

/-- § 114c Abs 1 Satz 1: Ist die Sanierungsplantagsatzung früh genug angesetzt? Höchstens sechs Wochen nach der Anordnung.
    * @key p114c/abs1/satz1 -/
def tagsatzungFruehGenug (anordnung tagsatzung : Datum) : Bool := Datum.le tagsatzung (anordnung.plusTage 42)

/-- § 114c Abs 2: Danach: Muss der Verwalter wegen eines Vorschlags noch einmal warten? `voraussetzungenAbs1`: Interesse der Gläubiger und Fortführung wie nach Abs 1. `tragbar`: Der Vorschlag widerspricht nicht den wirtschaftlichen Verhältnissen des Schuldners. `annahmeZuErwarten`: Nach dem bisherigen Verlauf werden ihn die Gläubiger annehmen.
    * @key p114c/abs2 -/
def nochmalsWarten (voraussetzungenAbs1 tragbar annahmeZuErwarten : Wertung) : Ausgang := befugnis (voraussetzungenAbs1.und (tragbar.und annahmeZuErwarten))

/-- Vorlage am 1. März 2027: Sperre bis 30. Mai. Im Sanierungsverfahren mit Bekanntmachung am 1. März ist der 31. Mai offen. -/
theorem io_verwertungssperre :
    let v := fun t => verwertungGesperrt (.vorgelegt ⟨2027, 3, 1⟩) t
    let s := fun t => verwertungGesperrt (.sanierungsverfahren ⟨2027, 3, 1⟩) t .ja .ja
    v ⟨2027, 5, 30⟩ .ja .ja = .besteht ∧ v ⟨2027, 5, 31⟩ .ja .ja = .nichtGeregelt ∧ v ⟨2027, 4, 1⟩ .nein .ja = .nichtGeregelt ∧ v ⟨2027, 4, 1⟩ .ja .nein = .nichtGeregelt ∧ v ⟨2027, 4, 1⟩ .ja .offen = .offen ∧ s ⟨2027, 5, 30⟩ = .besteht ∧ s ⟨2027, 5, 31⟩ = .offen ∧ s ⟨2027, 6, 1⟩ = .nichtGeregelt ∧ verwertungGesperrt (.sanierungsverfahren ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ .ja .nein = .nichtGeregelt ∧
    verwertungGesperrt (.antragsfrist ⟨2027, 3, 15⟩) ⟨2027, 3, 15⟩ .nein .nein = .besteht ∧ verwertungGesperrt (.antragsfrist ⟨2027, 3, 15⟩) ⟨2027, 3, 16⟩ .ja .ja = .nichtGeregelt ∧ tagsatzungFruehGenug ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = true ∧ tagsatzungFruehGenug ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = false ∧
    nochmalsWarten .ja .ja .ja = .besteht ∧ nochmalsWarten .ja .ja .nein = .ausgeschlossen ∧ nochmalsWarten .ja .nein .ja = .ausgeschlossen ∧ nochmalsWarten .nein .ja .ja = .ausgeschlossen ∧ nochmalsWarten .ja .ja .offen = .offen := by
  decide +kernel

/-! ## Schließung durch das Gericht (§ 115) -/

/-- Jemand verpflichtet sich gegenüber dem Gericht, für den Ausfall aus der Fortführung zu haften. Beträge in Cent. -/
structure Haftungserklaerung where
  /-- Schriftlich, ausdrücklich und gegenüber dem Gericht abgegeben. -/
  formRichtig : Bool
  /-- Letzter Tag des Zeitraums, für den sie gilt. -/
  bis : Datum
  /-- Länge dieses Zeitraums in Monaten. -/
  monate : Nat
  /-- Höchstbetrag der Haftung. -/
  betrag : Nat
  /-- Verlust aus dem ordentlichen Betrieb in den letzten zwölf Monaten vor der Eröffnung; bei Gewinn 0. -/
  jahresverlust : Nat
  /-- Es gibt Bedenken, ob die Verpflichtung eingehalten wird. -/
  bedenken : Wertung
  deriving DecidableEq, Repr

/-- Letzter Tag des dritten Monats, der auf den Monat des Tages folgt. -/
def endeDrittesFolgemonat (d : Datum) : Datum := Datum.ofTag ((Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 4).toTag - 1)

/-- § 115 Abs 2: Genügt die Erklärung, um die Schließung zu verhindern? Erreicht sie Mindestdauer und Mindestbetrag des Satzes 2, ja; bleibt sie darunter, ist es `offen`.
    * @key p115/abs2/satz1
    * @key p115/abs2/satz2 -/
def Haftungserklaerung.genuegt (bekanntmachung : Datum) (h : Haftungserklaerung) : Wertung :=
  if !h.formRichtig then .nein
  else h.bedenken.nicht.und (if beideTage bekanntmachung (fun d => Datum.le (endeDrittesFolgemonat d) h.bis) = .ja ∧ h.jahresverlust * h.monate ≤ h.betrag * 12 then .ja else .offen)

/-- Bekanntmachung am 10. März 2027, Jahresverlust 120.000 Euro: Haftung bis 30. Juni für vier Monate mit 40.000 Euro genügt. Ein Tag oder ein Cent weniger, und es ist offen. Am 31. März bekannt gemacht, ist offen, ob bis Juni oder Juli. -/
theorem io_haftungserklaerung :
    let h : Haftungserklaerung := ⟨true, ⟨2027, 6, 30⟩, 4, 4000000, 12000000, .nein⟩
    let g := Haftungserklaerung.genuegt ⟨2027, 3, 10⟩
    g h = .ja ∧ g { h with bis := ⟨2027, 6, 29⟩ } = .offen ∧ g { h with betrag := 3999999 } = .offen ∧ g { h with formRichtig := false } = .nein ∧ g { h with bedenken := .ja } = .nein ∧ g { h with bedenken := .offen } = .offen ∧ g { h with jahresverlust := 0, betrag := 0 } = .ja ∧
    h.genuegt ⟨2027, 3, 31⟩ = .offen ∧ { h with bis := ⟨2027, 7, 31⟩ }.genuegt ⟨2027, 3, 31⟩ = .ja ∧ endeDrittesFolgemonat ⟨2026, 11, 12⟩ = ⟨2027, 2, 28⟩ := by
  decide +kernel

/-- § 115 Abs 1 Satz 1 mit RS0106331: Darf das Gericht das Unternehmen schließen? `nurSoVermeidbar`: Es ist zumindest sehr wahrscheinlich, dass der Ausfall der Gläubiger nur durch die Schließung nicht größer wird. `hindernis`: Der Betrieb kann aus rechtlichen oder tatsächlichen Gründen gar nicht weitergehen (OLG Wien 6 R 94/26a). `haftung`: Es gibt eine genügende Haftungserklärung; ohne Erklärung `nein`.
    * @key p115/abs1/satz1
    * @key p115/abs2/satz1 -/
def schliessungErlaubt (nurSoVermeidbar haftung hindernis : Wertung) : Ausgang := befugnis ((nurSoVermeidbar.und haftung.nicht).oder hindernis)

/-- § 115 Abs 1 Satz 2: Muss das Gericht mit dem Beschluss noch warten? `glaubhaft`: Jemand hat bei der Vernehmung glaubhaft gemacht, dass der Nachteil abgewendet wird, etwa durch eine Haftungserklärung. `tage`: in wie vielen Tagen.
    * @key p115/abs1/satz2 -/
def beschlussAussetzen (glaubhaft : Wertung) (tage : Nat) : Ausgang := folgeWenn (glaubhaft.und (Wertung.ofBool (decide (tage ≤ 14))))

/-- § 115 Abs 3: Darf es die Wiedereröffnung bewilligen? `vermeidbar`: Ein größerer Ausfall ist voraussichtlich vermeidbar; eine genügende Haftungserklärung reicht dafür.
    * @key p115/abs3 -/
def wiedereroeffnungErlaubt (vermeidbar haftung : Wertung) : Ausgang := befugnis (vermeidbar.oder haftung)

/-- Eine genügende Haftung schließt die Schließung aus und erlaubt die Wiedereröffnung. -/
theorem io_schliessung_faelle :
    schliessungErlaubt .ja .nein .nein = .besteht ∧ schliessungErlaubt .ja .ja .nein = .ausgeschlossen ∧ schliessungErlaubt .ja .offen .nein = .offen ∧ schliessungErlaubt .nein .nein .nein = .ausgeschlossen ∧ schliessungErlaubt .offen .nein .nein = .offen ∧ schliessungErlaubt .nein .ja .ja = .besteht ∧ beschlussAussetzen .ja 14 = .besteht ∧ beschlussAussetzen .ja 15 = .nichtGeregelt ∧ beschlussAussetzen .nein 3 = .nichtGeregelt ∧ beschlussAussetzen .offen 3 = .offen ∧
    wiedereroeffnungErlaubt .ja .nein = .besteht ∧ wiedereroeffnungErlaubt .nein .ja = .besteht ∧ wiedereroeffnungErlaubt .nein .nein = .ausgeschlossen ∧ wiedereroeffnungErlaubt .offen .nein = .offen := by
  decide

/-- § 115 Abs 4 Satz 2 und 3: Kann das Gericht die Jahresfrist um so viele Monate erstrecken? `bisher`: Monate früherer Erstreckungen. `antrag`: Der Verwalter hat es beantragt. `grund`: Die Schließung widerspricht dem gemeinsamen Interesse der Gläubiger, oder es gibt andere gleich wichtige Gründe.
    * @key p115/abs4/satz2
    * @key p115/abs4/satz3 -/
def erstreckbar (bisher : List Nat) (neu : Nat) (antrag : Bool) (grund : Wertung) : Ausgang := befugnis ((Wertung.ofBool (antrag && decide (neu ≤ 12 ∧ bisher.sum + neu ≤ 24))).und grund)

/-- § 115 Abs 4 Satz 1: Muss das Gericht das Unternehmen an diesem Tag schließen, auch wenn es sich trägt? `erstreckt`: Monate aller Erstreckungen zusammen. `angenommen`: Tag, an dem ein Sanierungsplanvorschlag angenommen wurde. `none`: Mehr als 24 Monate Erstreckung gibt es nicht.
    * @key p115/abs4/satz1 -/
def zwingendSchliessen (bekanntmachung : Datum) (erstreckt : Nat) (angenommen : Option Datum) (tag : Datum) : Option Ausgang :=
  if 24 < erstreckt then none
  else some (folgeWenn (beideTage bekanntmachung fun d => let ende := d.plusMonate (12 + erstreckt); Datum.lt ende tag && !angenommen.any fun a => Datum.le a ende))

/-- Bekanntmachung am 10. März 2027: Nach dem 11. März 2028 muss geschlossen werden, mit voller Erstreckung nach dem 11. März 2030. Jede Erstreckung höchstens ein Jahr. -/
theorem io_schliessung_hoechstdauer :
    let z := zwingendSchliessen ⟨2027, 3, 10⟩
    z 0 none ⟨2028, 3, 10⟩ = some .nichtGeregelt ∧ z 0 none ⟨2028, 3, 11⟩ = some .offen ∧ z 0 none ⟨2028, 3, 12⟩ = some .besteht ∧ z 24 none ⟨2030, 3, 10⟩ = some .nichtGeregelt ∧ z 24 none ⟨2030, 3, 12⟩ = some .besteht ∧ z 25 none ⟨2030, 3, 12⟩ = none ∧
    z 0 (some ⟨2028, 3, 10⟩) ⟨2028, 4, 1⟩ = some .nichtGeregelt ∧ z 0 (some ⟨2028, 3, 12⟩) ⟨2028, 4, 1⟩ = some .besteht ∧ z 0 (some ⟨2028, 3, 11⟩) ⟨2028, 4, 1⟩ = some .offen ∧
    erstreckbar [] 12 true .ja = .besteht ∧ erstreckbar [] 13 true .ja = .ausgeschlossen ∧ erstreckbar [12, 6] 6 true .ja = .besteht ∧ erstreckbar [12, 6] 7 true .ja = .ausgeschlossen ∧ erstreckbar [] 12 false .ja = .ausgeschlossen ∧ erstreckbar [] 12 true .nein = .ausgeschlossen ∧ erstreckbar [] 12 true .offen = .offen := by
  decide +kernel

end AustrianLawLean.IO.Unternehmensfortfuehrung

import AustrianLawLean.Grundlagen.Datum

/-!
# Wasserrechtsgesetz 1959: Dauer, Wiederverleihung und Erlöschen der Bewilligung (§§ 12, 21, 27)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wasserrechtsgesetz 1959 (WRG 1959), BGBl. Nr. 215/1959: § 12 (`NOR40044082`), § 21 (`NOR40208951`), § 27
(`NOR12141094`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom 1. Jänner 2030 trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 12 Abs 2 WRG:** „Als bestehende Rechte im Sinne des Abs. 1 sind rechtmäßig geübte Wassernutzungen mit Ausnahme des Gemeingebrauches (§ 8), Nutzungsbefugnisse nach § 5 Abs. 2
  und das Grundeigentum anzusehen.“
* **§ 21 Abs 1 WRG:** „Die Bewilligung zur Benutzung eines Gewässers ist nach Abwägung des Bedarfes des Bewerbers und des wasserwirtschaftlichen Interesses sowie der
  wasserwirtschaftlichen und technischen Entwicklung gegebenenfalls unter Bedachtnahme auf eine abgestufte Projektsverwirklichung, auf die nach dem Ergebnis der Abwägung
  jeweils längste vertretbare Zeitdauer zu befristen. Die Frist darf bei Wasserentnahmen für Bewässerungszwecke 25 Jahre sonst 90 Jahre nicht überschreiten.“
* **§ 21 Abs 2 WRG:** „Wurde die Bestimmung der Bewilligungsdauer unterlassen, kann der Bescheid binnen drei Monaten ab Erlassung ergänzt werden. […] Erfolgt eine Ergänzung nicht,
  gilt die im Abs. 1 genannte Frist.“
* **§ 21 Abs 3 WRG:** „Ansuchen um Wiederverleihung eines bereits ausgeübten Wasserbenutzungsrechtes können frühestens fünf Jahre, spätestens sechs Monate vor Ablauf der
  Bewilligungsdauer gestellt werden. Wird das Ansuchen rechtzeitig gestellt, hat der bisher Berechtigte Anspruch auf Wiederverleihung des Rechtes, wenn öffentliche Interessen nicht
  im Wege stehen und die Wasserbenutzung unter Beachtung des Standes der Technik erfolgt. Der Ablauf der Bewilligungsdauer ist in diesem Fall bis zur rechtskräftigen Entscheidung über
  das Ansuchen um Wiederverleihung gehemmt; […]“
* **§ 27 Abs 1 lit c, lit g WRG:** „Wasserbenutzungsrechte erlöschen: […] c) durch Ablauf der Zeit bei befristeten und durch den Tod des Berechtigten bei höchstpersönlichen Rechten sowie
  durch dauernde Einschränkung oder Untersagung nach § 21a; […] g) durch den Wegfall oder die Zerstörung der zur Wasserbenutzung nötigen Vorrichtungen, wenn die Unterbrechung der
  Wasserbenutzung über drei Jahre gedauert hat, wobei der Wegfall oder die Zerstörung wesentlicher Teile der Anlage dem gänzlichen Wegfall oder der gänzlichen Zerstörung gleichzuhalten ist;“
* **§ 27 Abs 2 WRG:** „Die Wasserrechtsbehörde kann die im Abs. 1 lit. g bestimmte Frist bei Vorliegen außerordentlicher oder wirtschaftlicher Schwierigkeiten bis zu fünf Jahren verlängern.“
* **§ 27 Abs 3 Satz 1 WRG:** „War nach erfolgter Herstellung und Inbetriebsetzung einer genehmigten Anlage der ordnungsgemäße Betrieb während dreier aufeinanderfolgender Jahre eingestellt,
  ohne daß die Voraussetzungen des Erlöschens nach Abs. 1 lit. g vorliegen, so kann dem Berechtigten, falls nicht die Betriebseinstellung erweislich durch die Betriebsverhältnisse oder
  außerordentliche vom Willen des Berechtigten unabhängige Umstände bedingt war, von Amts wegen oder auf Antrag anderer Interessenten von der zur Genehmigung der Anlage berufenen Behörde eine
  angemessene, mindestens mit einem Jahre zu bemessende Frist zur Wiederaufnahme des ordnungsmäßigen Betriebes mit der Ankündigung bestimmt werden, daß nach fruchtlosem Ablaufe der Frist das
  Wasserbenutzungsrecht als erloschen erklärt würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WRG 1959 §27" --gericht Vwgh --text` (die ersten zehn Treffer gelesen) und `ris.py judikatur "WRG 1959 §27 Abs2" --gericht Vwgh --text` (sechs Treffer), zu § 21: nicht abgefragt (die Zahlen stehen im Wortlaut).
* **VwGH Ra 2024/07/0106 (9. 7. 2024), Rechtssatz L06 (Stammrechtssatz, GRS wie 2013/07/0092):** „Es bedarf keines aktiven Einschreitens der Behörde, um den in § 27 Abs. 1 lit. g WRG 1959
  dargestellten Sachverhalt zu verwirklichen. Das Wasserrecht erlischt vielmehr nach Eintritt der Tatbestandsvorrausetzungen bereits ex lege durch Fristablauf.“ Das Modell rechnet
  deshalb ohne Bescheid: `erloschenDurchUnterbrechung` gilt vom Eintritt der Voraussetzungen an (der Bescheid nach § 29 stellt es nur fest).
* **Ebenda, Rechtssatz L03 (GRS wie Ro 2016/07/0002):** „Für das Erlöschen eines Wasserbenutzungsrechtes im Grunde des § 27 Abs. 1 lit. g WRG 1959 ist allein der Umstand maßgebend, ob sich die zur Wasserbenützung erforderlichen Anlagen schon über
  drei Jahre in einem betriebsunfähigen Zustand befinden“. Der Maßstab ist also die Betriebsunfähigkeit der Anlage (Wegfall oder Zerstörung wesentlicher Teile), nicht jede Nichtbenutzung; bloße Nichtbenutzung einer betriebsfähigen Anlage fällt unter Abs 3.
* **Ebenda, Rechtssatz L04 (GRS wie 2003/07/0131):** „Von einer ununterbrochenen Wasserbenutzung im Sinne des § 27 Abs 1 lit g WRG 1959 kann nur solange gesprochen werden, als die Berechtigten
  bzw. ihre Rechtsnachfolger in der Lage sind, die Wasserbenutzung in der bewilligten Weise mit Hilfe der bewilligten Anlage auszuüben“, und **L05:** „[…] die Renovierung einer betriebsunfähig
  gewordenen Wasserbenutzungsanlage [kann] nicht als deren „Nutzung“ angesehen werden“. Daraus folgt für das Modell: Die Betriebsunfähigkeit der Anlage zählt als Unterbrechung; eine
  Renovierung unterbricht die Zeit nicht (`betriebsunfaehigkeit_beispiel`, Anwendung der Rechtssätze auf die Eingabe ‚Monate der Betriebsunfähigkeit‘).
* **VwGH Ro 2016/07/0013 (14. 12. 2017), Rechtssatz J01:** „Im WRG 1959 ist keine Bestimmung vorgesehen, nach der die gemäß § 27 Abs. 3 WRG 1959 gesetzte Frist zur Wiederaufnahme des ordnungsgemäßen Betriebs einer Anlage verlängert werden kann.
  § 27 Abs. 2 WRG 1959 bezieht sich ausdrücklich nur auf die Möglichkeit der Verlängerung der gesetzlich bestimmten dreijährigen Erlöschensfrist nach § 27 Abs. 1 lit. g WRG 1959“. Im Modell: `fristMonate` betrifft nur lit g; die Frist nach Abs 3 ist nicht verlängerbar
  (nicht modelliert). Der Satz nennt die Verlängerung der dreijährigen Frist, entscheidet aber nicht, ob „bis zu fünf Jahren“ die Gesamtdauer oder die Verlängerung meint.

## Modellannahmen

* **Dauer (§ 21 Abs 1):** Die Höchstdauer (25 oder 90 Jahre) ist im Wortlaut genannt; wie lang die Bewilligung im Einzelfall ist, ist das Ergebnis einer Abwägung der Behörde und Eingabe.
  Ein Bescheid, dessen Frist die Höchstdauer überschreitet, gilt im Modell als nicht zulässig; was mit ihm geschieht, regelt das Modell nicht.
* **Wiederverleihung (§ 21 Abs 3):** Die Fristen werden vom Antragstag aus vorwärts gerechnet (Antragstag plus fünf Jahre beziehungsweise plus sechs Monate, mit der Klemmregel am
  Monatsende); `ablauf` ist der Tag, an dem die Bewilligungsdauer abläuft. Rückwärts vom Ablauf gerechnet wäre das Ende am Monatsende um bis zu drei Tage anders; das Gesetz sagt es nicht.
  Eine Verschiebung des Fristendes auf einen Werktag (§ 33 Abs 2 AVG) ist nicht modelliert; eine Antragsfrist, die das Gesetz „spätestens sechs Monate vor Ablauf“ nennt, ist eine Frist
  des Gesetzes, ob die Verschiebung gilt, wurde nicht geprüft.
* **Ergänzung (§ 21 Abs 2):** „binnen drei Monaten ab Erlassung“ wird als Monatsfrist nach dem Muster des § 32 Abs 2 AVG gerechnet (Monat endet mit Ablauf des Tages gleicher Zahl, Klemmregel);
  ob das AVG auf diese Frist der Behörde anzuwenden ist, wurde nicht geprüft (Annahme).
* **Eingabe `monate` (§ 27 Abs 1 lit g):** die Monate, in denen die zur Wasserbenutzung nötigen Vorrichtungen weggefallen, zerstört oder (wesentliche Teile) betriebsunfähig sind (Rechtssatz L03); wer eine betriebsfähige Anlage bloß nicht benutzt, erfüllt
  lit g nicht (dafür § 27 Abs 3: Fristsetzung zur Wiederaufnahme, `wiederaufnahmefristZulaessig`).
* **Abs 2 des § 27:** „bis zu fünf Jahren verlängern“ kann die Gesamtdauer der Frist oder die Verlängerung meinen. Das Modell nimmt die geltende Frist als Eingabe (`fristMonate`, 36 ohne Verlängerung);
  zu dieser Frage wurde im RIS keine Rechtsprechung gefunden (Abfrage siehe oben), sie ist als offene Rechtsfrage vermerkt.

## Befunde

* **Bewässerung kürzer (`bewaesserung_kuerzer`):** Die höchste Dauer einer Bewilligung ist bei der Entnahme für Bewässerung 25, sonst 90 Jahre (§ 21 Abs 1); `befristung_bewaesserung_mono` zeigt, dass jede Frist, die für
  Bewässerung zulässig ist, auch sonst zulässig ist.
* **Das Fenster für die Wiederverleihung (`antragszeitpunkt_drei_ausgaenge`):** Der Antrag auf Wiederverleihung ist nur im Fenster von fünf Jahren bis sechs Monaten vor Ablauf rechtzeitig;
  `rechtzeitig_hemmt_ablauf` verbindet die Rechtzeitigkeit mit der Hemmung des Ablaufs: Nur der rechtzeitige Antrag hemmt, ein zu früher oder verspäteter nicht (Modell: Der Wortlaut des Satzes 3 knüpft die Hemmung an „in diesem Fall“);
  `verspaetet_hemmt_nicht` ist das Beispiel zum verspäteten Antrag.
* **Drei Jahre über (`erloschen_ueber_drei_jahre`):** Ist die Anlage (wesentliche Teile weggefallen, zerstört, betriebsunfähig) über drei Jahre nicht nutzbar, erlischt das Recht, also erst im 37. Monat (`nicht_erloschen_genau_drei_jahre`). Wer eine
  betriebsfähige Anlage nur nicht benutzt, erfüllt § 27 Abs 1 lit g nicht. Die Verlängerung der Frist verschiebt das Erlöschen (`verlaengerung_verschiebt`).

## Nicht modelliert

* Die Abwägung der Dauer, die Ergänzung nach Satz 2 durch das Verwaltungsgericht, Bescheide vor dem 1. Juli 1990 (§ 21 Abs 2 Satz 4), die Änderung des Zwecks (§ 21 Abs 4), die Neubestimmung der Frist bei Anpassung
  (§ 21 Abs 5), die Verlängerung bei Anrufung der Gerichtshöfe des öffentlichen Rechts (§ 21 Abs 3 Satz 4), das Mitbenutzungsrecht (§ 27 Abs 5), die anderen Erlöschensgründe des § 27 Abs 1 (lit a, b, d bis f, h),
  die Zurücknahme und die Entziehung (§ 27 Abs 3 Satz 2 und Abs 4), das teilweise Erlöschen (Abs 6), Grundeigentum und Nutzungsbefugnisse im Einzelnen (§ 12).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WRG.Bewilligung

open AustrianLawLean.Grundlagen

/-- Zweck der Wasserentnahme, soweit § 21 Abs 1 zwischen Höchstdauern unterscheidet. -/
inductive Zweck where
  /-- Wasserentnahme für Bewässerungszwecke (§ 21 Abs 1 Satz 2: höchstens 25 Jahre). -/
  | bewaesserung
  /-- Jeder andere Zweck (höchstens 90 Jahre). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Satz 2 WRG: Höchstdauer der Bewilligung in Jahren: 25 bei Entnahme für Bewässerungszwecke, sonst 90. -/
def hoechstdauerJahre : Zweck → Nat
  | .bewaesserung => 25
  | .sonstiger => 90

/-- § 21 Abs 1 Satz 2 WRG: Ist eine Befristung von `jahre` Jahren zulässig? Die Frist darf die Höchstdauer „nicht überschreiten“, also `≤`. -/
def befristungZulaessig (z : Zweck) (jahre : Nat) : Bool := decide (jahre ≤ hoechstdauerJahre z)

/-- § 21 Abs 2 Satz 3 WRG: Die geltende Dauer in Jahren: die bestimmte Frist, sonst „die im Abs. 1 genannte Frist“, also die Höchstdauer. -/
def geltendeDauerJahre (z : Zweck) (bestimmt : Option Nat) : Nat :=
  match bestimmt with
  | some j => j
  | none => hoechstdauerJahre z

/-- § 21 Abs 2 Satz 1 WRG: Ist die Ergänzung des Bescheids um die Bewilligungsdauer rechtzeitig, also binnen drei Monaten ab Erlassung? Monatsfrist nach dem Muster des § 32 Abs 2 AVG
    (Klemmregel), ohne Verschiebung (siehe Annahmen). -/
def ergaenzungRechtzeitig (erlassung ergaenzung : Datum) : Bool :=
  Datum.le ergaenzung (Datum.plusMonate erlassung 3)

/-- Der Zeitpunkt des Antrags auf Wiederverleihung im Verhältnis zum Fenster des § 21 Abs 3 Satz 1. -/
inductive Antragszeitpunkt where
  /-- Mehr als fünf Jahre vor Ablauf: zu früh. -/
  | zuFrueh
  /-- Im Fenster von fünf Jahren bis sechs Monaten vor Ablauf: rechtzeitig. -/
  | rechtzeitig
  /-- Weniger als sechs Monate vor Ablauf: verspätet. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 1 WRG: „frühestens fünf Jahre, spätestens sechs Monate vor Ablauf der Bewilligungsdauer“. Zu früh ist der Antrag, wenn der Antragstag plus fünf Jahre vor dem Ablauf liegt;
    verspätet, wenn der Ablauf vor dem Antragstag plus sechs Monaten liegt. -/
def antragszeitpunkt (antrag ablauf : Datum) : Antragszeitpunkt :=
  if Datum.lt (Datum.plusJahre antrag 5) ablauf then .zuFrueh
  else if Datum.lt ablauf (Datum.plusMonate antrag 6) then .verspaetet
  else .rechtzeitig

/-- § 21 Abs 3 Satz 3 WRG: Der Ablauf der Bewilligungsdauer ist gehemmt, wenn das Ansuchen rechtzeitig gestellt wurde („in diesem Fall“). -/
def ablaufGehemmt (antrag ablauf : Datum) : Bool :=
  decide (antragszeitpunkt antrag ablauf = .rechtzeitig)

/-- Der Anspruch auf Wiederverleihung nach § 21 Abs 3 Satz 2 WRG. -/
inductive Wiederverleihung where
  /-- Der bisher Berechtigte hat Anspruch auf Wiederverleihung. -/
  | anspruch
  /-- Kein Anspruch nach Satz 2 (verspäteter oder zu früher Antrag, entgegenstehendes öffentliches Interesse oder Wasserbenutzung nicht nach dem Stand der Technik). Das ist keine Aussage darüber,
      ob die Behörde die Bewilligung nach den allgemeinen Regeln erteilen kann. -/
  | keinAnspruchNachAbs3
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 2 WRG: Anspruch auf Wiederverleihung, wenn der Antrag rechtzeitig gestellt wurde, öffentliche Interessen nicht im Wege stehen und die Wasserbenutzung unter Beachtung des
    Standes der Technik erfolgt (die beiden letzten Voraussetzungen sind Eingaben). -/
def wiederverleihung (antrag ablauf : Datum) (oeffentlicheInteressenImWeg beachtetStandDerTechnik : Bool) : Wiederverleihung :=
  if antragszeitpunkt antrag ablauf = .rechtzeitig && !oeffentlicheInteressenImWeg && beachtetStandDerTechnik then .anspruch
  else .keinAnspruchNachAbs3

/-- § 27 Abs 1 lit g WRG: Das Wasserbenutzungsrecht erlischt, wenn die Unterbrechung der Wasserbenutzung wegen Wegfall oder Zerstörung der Vorrichtungen „über drei Jahre“ gedauert hat. `monate` zählt
    die Monate, in denen die Vorrichtungen weggefallen, zerstört oder betriebsunfähig sind (VwGH Ra 2024/07/0106, Rechtssatz L03: maßgebend ist der betriebsunfähige Zustand); die Nichtbenutzung einer betriebsfähigen Anlage zählt nicht
    (dafür Abs 3). `fristMonate` ist die geltende Frist (36, bei einer Verlängerung nach Abs 2 mehr, siehe Annahmen). Erlöschen mit Eintritt der Voraussetzungen, ohne Bescheid (VwGH Ra 2024/07/0106, Rechtssatz L06). -/
def erloschenDurchUnterbrechung (monate fristMonate : Nat) : Bool := decide (fristMonate < monate)

/-- § 27 Abs 3 Satz 1 WRG: Die Frist zur Wiederaufnahme des Betriebs ist angemessen und „mindestens mit einem Jahre zu bemessen“ (hier in Monaten): zulässig ab zwölf Monaten. -/
def wiederaufnahmefristZulaessig (monate : Nat) : Bool := decide (12 ≤ monate)

/-- § 12 Abs 2 WRG: Rechtspositionen, die „bestehende Rechte“ im Sinn des Abs 1 sind. -/
inductive Rechtsposition where
  /-- Rechtmäßig geübte Wassernutzung. -/
  | rechtmaessigeWassernutzung
  /-- Gemeingebrauch (§ 8): ausdrücklich ausgenommen. -/
  | gemeingebrauch
  /-- Nutzungsbefugnis nach § 5 Abs 2 (der Inhalt dieser Bestimmung ist nicht gelesen). -/
  | nutzungsbefugnisAbs5Abs2
  /-- Grundeigentum. -/
  | grundeigentum
  /-- Eine nicht rechtmäßig geübte Wassernutzung. -/
  | rechtswidrigeWassernutzung
  deriving DecidableEq, Repr

/-- § 12 Abs 2 WRG: Ist die Position ein bestehendes Recht? -/
def istBestehendesRecht : Rechtsposition → Bool
  | .rechtmaessigeWassernutzung => true
  | .gemeingebrauch => false
  | .nutzungsbefugnisAbs5Abs2 => true
  | .grundeigentum => true
  | .rechtswidrigeWassernutzung => false

/-- Die Höchstdauer bei Bewässerung ist kürzer als sonst (Zahlenvergleich 25 gegen 90, ausgewiesen). -/
theorem bewaesserung_kuerzer : hoechstdauerJahre .bewaesserung < hoechstdauerJahre .sonstiger := by decide

/-- Eine Frist, die für Bewässerung zulässig ist, ist auch für jeden anderen Zweck zulässig (§ 21 Abs 1: 25 gegen 90 Jahre; Zahlenvergleich, ausgewiesen). -/
theorem befristung_bewaesserung_mono (jahre : Nat) (h : befristungZulaessig .bewaesserung jahre = true) :
    befristungZulaessig .sonstiger jahre = true := by
  unfold befristungZulaessig hoechstdauerJahre at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Die Höchstdauer selbst ist zulässig, ein Jahr mehr nicht (§ 21 Abs 1: „nicht überschreiten“). Beide Ausgänge kommen vor. -/
theorem befristung_grenzen :
    befristungZulaessig .bewaesserung 25 = true ∧ befristungZulaessig .bewaesserung 26 = false ∧
    befristungZulaessig .sonstiger 90 = true ∧ befristungZulaessig .sonstiger 91 = false := by decide

/-- Ohne Bestimmung der Bewilligungsdauer gilt die Höchstdauer (§ 21 Abs 2 Satz 3; Definitionssatz, ausgewiesen: entfaltet `geltendeDauerJahre`). -/
theorem ohne_bestimmung_gilt_hoechstdauer (z : Zweck) : geltendeDauerJahre z none = hoechstdauerJahre z := rfl

/-- Beispiele zum Fenster des § 21 Abs 3: Bewilligung bis 31. 12. 2040. Antrag am 31. 12. 2035 (genau fünf Jahre vorher): rechtzeitig; am 30. 12. 2035: zu früh; am 30. 6. 2040 (sechs Monate vorher):
    rechtzeitig; am 1. 7. 2040: verspätet. Alle drei Ausgänge kommen vor. -/
theorem antragszeitpunkt_drei_ausgaenge :
    antragszeitpunkt ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ = .rechtzeitig ∧
    antragszeitpunkt ⟨2035, 12, 30⟩ ⟨2040, 12, 31⟩ = .zuFrueh ∧
    antragszeitpunkt ⟨2040, 6, 30⟩ ⟨2040, 12, 31⟩ = .rechtzeitig ∧
    antragszeitpunkt ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ = .verspaetet := by decide

/-- Nur ein rechtzeitiger Antrag hemmt den Ablauf (§ 21 Abs 3 Satz 3, „in diesem Fall“; Definitionssatz, ausgewiesen: entfaltet `ablaufGehemmt`). -/
theorem rechtzeitig_hemmt_ablauf (antrag ablauf : Datum) :
    ablaufGehemmt antrag ablauf = true ↔ antragszeitpunkt antrag ablauf = .rechtzeitig := by
  unfold ablaufGehemmt
  simp

/-- Ein verspäteter Antrag hemmt den Ablauf nicht (Beispiel: Antrag am 1. 7. 2040 bei Ablauf 31. 12. 2040). -/
theorem verspaetet_hemmt_nicht : ablaufGehemmt ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ = false := by decide

/-- Der Anspruch auf Wiederverleihung setzt den rechtzeitigen Antrag voraus (§ 21 Abs 3 Satz 2: „Wird das Ansuchen rechtzeitig gestellt“; Definitionssatz, ausgewiesen: entfaltet `wiederverleihung`). -/
theorem anspruch_nur_bei_rechtzeitigem_antrag (antrag ablauf : Datum) (i s : Bool)
    (h : wiederverleihung antrag ablauf i s = .anspruch) : antragszeitpunkt antrag ablauf = .rechtzeitig := by
  unfold wiederverleihung at h
  by_cases hr : antragszeitpunkt antrag ablauf = .rechtzeitig
  · exact hr
  · simp [hr] at h

/-- Beispiele zur Wiederverleihung: rechtzeitig, ohne entgegenstehendes Interesse und nach dem Stand der Technik: Anspruch; sonst keiner. Beide Ausgänge kommen vor. -/
theorem wiederverleihung_beispiele :
    wiederverleihung ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ false true = .anspruch ∧
    wiederverleihung ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ true true = .keinAnspruchNachAbs3 ∧
    wiederverleihung ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ false true = .keinAnspruchNachAbs3 := by decide

/-- Genau drei Jahre Unterbrechung (36 Monate) lassen das Recht noch bestehen („über drei Jahre“), 37 Monate nicht (§ 27 Abs 1 lit g). Beide Ausgänge kommen vor. -/
theorem erloschen_ueber_drei_jahre :
    erloschenDurchUnterbrechung 37 36 = true ∧ erloschenDurchUnterbrechung 36 36 = false := by decide

/-- Genau drei Jahre erlöschen das Recht nicht. -/
theorem nicht_erloschen_genau_drei_jahre : erloschenDurchUnterbrechung 36 36 = false := by decide

/-- Eine längere Frist verschiebt das Erlöschen: Was bei der längeren Frist erloschen ist, ist auch bei der kürzeren erloschen (§ 27 Abs 2). -/
theorem verlaengerung_verschiebt (monate f1 f2 : Nat) (h : f1 ≤ f2) (e : erloschenDurchUnterbrechung monate f2 = true) :
    erloschenDurchUnterbrechung monate f1 = true := by
  unfold erloschenDurchUnterbrechung at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Die Betriebsunfähigkeit zählt als Unterbrechung, eine Renovierung nicht als Nutzung (VwGH Ra 2024/07/0106, Rechtssätze L03 bis L05, Anwendung auf die Eingabe `monate`; Zahlenbeispiel, ausgewiesen): Ist die Anlage
    38 Monate betriebsunfähig (auch wenn sie renoviert wird), ist das Recht erloschen. -/
theorem betriebsunfaehigkeit_beispiel : erloschenDurchUnterbrechung 38 36 = true := by decide

/-- Die Frist zur Wiederaufnahme des Betriebs: zwölf Monate sind noch zulässig, elf nicht (§ 27 Abs 3 Satz 1). -/
theorem wiederaufnahmefrist_grenze : wiederaufnahmefristZulaessig 12 = true ∧ wiederaufnahmefristZulaessig 11 = false := by decide

/-- § 12 Abs 2 WRG: Gemeingebrauch und rechtswidrige Nutzung sind keine bestehenden Rechte, rechtmäßige Nutzung und Grundeigentum sind es. Beide Ausgänge kommen vor. -/
theorem bestehende_rechte_beispiele :
    istBestehendesRecht .rechtmaessigeWassernutzung = true ∧ istBestehendesRecht .grundeigentum = true ∧
    istBestehendesRecht .gemeingebrauch = false ∧ istBestehendesRecht .rechtswidrigeWassernutzung = false := by decide

end AustrianLawLean.WRG.Bewilligung

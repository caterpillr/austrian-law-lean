import AustrianLawLean.AMG.Pharmakovigilanz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wer Nebenwirkungen melden muss und darf, und bis wann (§§ 75g, 75h, 75j AMG; Übergang § 94h Abs 7 bis 10)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 75g (`NOR40256843`), § 75h (`NOR40143568`), § 75j (`NOR40143570`), § 94h (`NOR40153274`).

Früheres Recht (Fassung vom 1. Jänner 2012): §§ 75a und 75b.

* **§ 75g Abs 1:** Ärzte, Zahnärzte, Tierärzte, Dentisten, Hebammen und, soweit sie nicht § 75j unterliegen, Apotheker, befugte Gewerbetreibende und Drogisten melden vermutete Nebenwirkungen,
  Nebenwirkungen beim Menschen und das Ausbleiben der Wirksamkeit, „die im Inland aufgetreten sind und ihnen auf Grund ihrer beruflichen Tätigkeit bekannt geworden sind, … unverzüglich“.
* **§ 75h:** „Personen, die nicht der Meldepflicht … unterliegen, insbesondere Patienten, haben die Möglichkeit“ zu melden, über das Internetportal oder auf dem Postweg.
* **§ 75j Abs 3:** Der Zulassungsinhaber übermittelt schwerwiegende Nebenwirkungen (EWR und Drittländer) „innerhalb von 15 Tagen, nachdem er davon Kenntnis erlangt hat“, nicht schwerwiegende aus dem
  EWR binnen 90 Tagen an Eudravigilanz.
* **§ 94h Abs 10:** § 75j Abs 3 tritt „sechs Monate nach Bekanntgabe der Agentur“, dass Eudravigilanz funktioniert, in Kraft; bis dahin an das Bundesamt, und nicht schwerwiegende Nebenwirkungen
  immunologischer, aus Blut hergestellter und zusätzlich überwachter Arzneispezialitäten in Österreich binnen 90 Tagen.
* **§ 94h Abs 7 bis 9:** für Tierarzneispezialitäten, apothekeneigene und (Abs 9) Parallelimport altes Recht (§ 75a Abs 3 und 4, § 75b vor BGBl. I Nr. 110/2012); das Bundesamt informiert den
  Parallelimporteur „unverzüglich, spätestens aber 15 Tage nach Bekanntwerden“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 75g, 75h und 75j: kein einschlägiger Treffer.

## Spannungen

### Vermutete Nebenwirkungen zweimal

* **Art:** Wortlaut.
* **Wortlaut:** § 75g Abs 1 Z 1 nennt „vermutete Nebenwirkungen“, Z 2 „vermutete Nebenwirkungen beim Menschen“; Z 2 fügt Z 1 nichts hinzu (früher unterschied das Gesetz Tierarzneimittel).
* **Rechtsprechung:** keine gefunden.
* **Modell:** Jede Nebenwirkung ist meldepflichtig.

### Altes Recht in § 94h Abs 8

* **Art:** Wortlaut.
* **Wortlaut:** § 94h Abs 8 ordnet für registrierte apothekeneigene Arzneispezialitäten „die §§ 75a Abs. 3 und 4 und 75b in der Fassung vor der Novelle BGBl. I Nr. 110/2012“ an; § 75g nimmt diese
  Registrierungsinhaber nicht aus.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Für die apothekeneigene und die Parallelimport-Genehmigung gilt altes Recht (`meldeordnung`); die Fristen nach Verordnung sind `offen`.

## Annahmen

* **Vor Abs 10:** Ob die Maßgabe die 90-Tage-Pflicht nicht schwerwiegender Nebenwirkungen auf die drei Arzneimittelgruppen beschränkt oder nur ergänzt, ist offen.
* **Bekanntgabe der Agentur:** Der Verwaltungsrat der EMA bestätigte die Funktionen von Eudravigilanz am 22. Mai 2017 (Angabe der EMA, nicht im RIS). Danach gilt § 75j Abs 3 seit November 2017
  (`regime (some ⟨2017, 5, 22⟩)`).
* **Tag des Inkrafttretens:** Der Tag sechs Monate nach der Bekanntgabe ist `offen`.
* **Fristen:** 15 und 90 Tage ab Kenntnis; bei freiem Ende offen zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb.
* **Verordnung nach § 75a:** Welche Kategorien und Formen sie vorschreibt, ist nicht nachgesehen; die Meldepflicht des § 75g besteht „nach Maßgabe“ dieser Verordnung.

## Nicht modelliert

* @nicht-modelliert p94h/abs1: Übergangsregel außerhalb der Nebenwirkungs- und Berichtspflichten (Kennzeichnung, Information, Verlängerung).
* @nicht-modelliert p94h/abs2: Übergangsregel außerhalb der Nebenwirkungs- und Berichtspflichten (Kennzeichnung, Information, Verlängerung).
* @nicht-modelliert p94h/abs4: Übergangsregel außerhalb der Nebenwirkungs- und Berichtspflichten (Kennzeichnung, Information, Verlängerung).
* @nicht-modelliert p94h/abs5: Übergangsregel außerhalb der Nebenwirkungs- und Berichtspflichten (Kennzeichnung, Information, Verlängerung).
* @nicht-modelliert p94h/abs6: Übergangsregel außerhalb der Nebenwirkungs- und Berichtspflichten (Kennzeichnung, Information, Verlängerung).
* @nicht-modelliert p94h/abs3: aufgehoben.
* @nicht-modelliert p94h/abs12: Abgeschlossene Berichtspflicht der Behörde an die Kommission.
* @nicht-modelliert p94h/abs7: Altes Recht für Tierarzneispezialitäten; `meldeordnung` kennt sie nicht.
* @nicht-modelliert p94h/abs9/satz3: Die Information an den Parallelimporteur erfolgt anonymisiert.
* @nicht-modelliert p75j/abs1/satz1: Erfassungspflicht ohne Frist.
* @nicht-modelliert p75j/abs1/satz2: Erfassung von Übertragungen in Drittländern.
* @nicht-modelliert p75j/abs5/satz1: Verfahrenspflicht.
* @nicht-modelliert p75j/abs5/satz2: Nachverfolgung und Aktualisierung.
* @nicht-modelliert p75j/abs6: Zusammenarbeit gegen Doppelerfassungen.
* @nicht-modelliert p75j/abs7: Information über die Datenbank.
* @nicht-modelliert p75j/abs8: Zusätzliche Verpflichtungen durch die Behörde nur aus Pharmakovigilanz-Gründen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75g, 75h, 75j, 94h Abs 7–10 AMG: Meldepflicht je Person, Meldefristen des Zulassungsinhabers und altes Recht | `amg_patient_darf_melden`, `amg_fristen_nebenwirkung`

namespace AustrianLawLean.AMG.Nebenwirkungsmeldung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.AMG.Pharmakovigilanz (Inhaberart)

/-- Wer von einer Nebenwirkung erfährt. -/
inductive Person where
  | arzt
  | zahnarzt
  | tierarzt
  | dentist
  | hebamme
  /-- Apotheker, der nicht zugleich der Meldepflicht des § 75j unterliegt. -/
  | apotheker
  /-- Gewerbetreibender zur Herstellung oder zum Großhandel, nicht unter § 75j. -/
  | gewerbetreibender
  | drogist
  /-- Patientin, Patient, Angehörige oder sonst eine Person außerhalb der Aufzählung. -/
  | patientOderAndere
  /-- Zulassungsinhaber oder Inhaber der Registrierung einer traditionellen pflanzlichen Arzneispezialität (§ 75j mit § 75 Abs 2). -/
  | zulassungsinhaber
  deriving DecidableEq, Repr

/-- Ist die Person in § 75g Abs 1 genannt? -/
def gesundheitsberuf : Person → Bool
  | .arzt | .zahnarzt | .tierarzt | .dentist | .hebamme | .apotheker | .gewerbetreibender | .drogist => true
  | .patientOderAndere | .zulassungsinhaber => false

/-- Was bekannt wird. -/
inductive Ereignis where
  /-- Vermutete Nebenwirkung. -/
  | nebenwirkung
  /-- Ausbleiben der erwarteten Wirksamkeit. -/
  | ausbleibendeWirkung
  /-- Sonstige Beobachtung, die für die Arzneimittelsicherheit von Bedeutung sein kann. -/
  | sonstigeBeobachtung
  deriving DecidableEq, Repr

/-- Was die Person muss oder darf. -/
inductive Meldestellung where
  /-- Unverzüglich an das Bundesamt melden. -/
  | unverzueglich
  /-- Mitzuteilen (Abs 2); das Gesetz nennt dafür keine Frist. -/
  | mitzuteilen
  /-- Darf melden, Internetportal oder Post. -/
  | freiwillig
  /-- Nach § 75j (Zulassungsinhaber, siehe `fristZulassungsinhaber`). -/
  | nachP75j
  /-- Nicht geregelt oder offen. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 75g und 75h: Was muss oder darf die Person? `imInland`: Ereignis im Inland; `beruflich`: auf Grund der beruflichen Tätigkeit bekannt geworden.
    Wer im konkreten Fall nicht melden muss, darf eine vermutete Nebenwirkung melden (§ 75h), auch ein Arzt, der privat davon erfährt.
    * @key p75g/abs1/satz1
    * @key p75g/abs1/z1
    * @key p75g/abs1/z2
    * @key p75g/abs1/z3
    * @key p75g/abs1/s1
    * @key p75g/abs2
    * @key p75h/t1 -/
def meldepflicht (wer : Person) (e : Ereignis) (imInland beruflich : Bool) : Meldestellung :=
  match wer with
  | .zulassungsinhaber => .nachP75j
  | .patientOderAndere => if e = .nebenwirkung then .freiwillig else .offen
  | _ =>
      if e = .sonstigeBeobachtung then .mitzuteilen
      else if imInland && beruflich then .unverzueglich else if e = .nebenwirkung then .freiwillig else .offen

/-- Wann § 75j Abs 3 in Kraft ist (§ 94h Abs 10): sechs Monate nach der Bekanntgabe `b` der Agentur. -/
def sechsMonateNach (b : Datum) : Datum := b.plusMonate 6

/-- Welche Fassung gilt am Tag `heute`? -/
inductive Regime where
  | neu
  | uebergang
  | offen
  deriving DecidableEq, Repr

/-- § 94h Abs 10: `bekanntgabe`: Tag der Bekanntgabe der Agentur (`none`: nicht bekannt).
    * @key p75j/abs3/satz1
    * @key p94h/abs10/satz1
    * @key p94h/abs10/satz2 -/
def regime (bekanntgabe : Option Datum) (heute : Datum) : Regime :=
  match bekanntgabe with
  | none => .offen
  | some b => if Datum.lt heute (sechsMonateNach b) then .uebergang else if heute = sechsMonateNach b then .offen else .neu

/-- Woher die Nebenwirkung stammt. -/
inductive Herkunft where
  | oesterreich
  | uebrigerEwr
  | drittland
  deriving DecidableEq, Repr

/-- Wohin der Zulassungsinhaber meldet. -/
inductive Empfaenger where
  | eudravigilanz
  | bundesamt
  deriving DecidableEq, Repr

/-- Die Pflicht zu übermitteln. -/
inductive Frist where
  /-- Innerhalb dieser Tage ab Kenntnis. -/
  | tage (n : Nat) (an : Empfaenger)
  /-- § 75j Abs 4: Literaturfall aus der Liste der Agentur; keine Übermittlung an Eudravigilanz. -/
  | keine
  /-- Nicht geregelt oder offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Wie die Arzneispezialität einzuordnen ist (für die Übergangsregel). -/
structure Arznei where
  /-- Immunologisch, aus menschlichem Blut oder Plasma hergestellt oder auf der Liste nach Art 23 VO (EG) Nr. 726/2004. -/
  besondereGruppe : Bool
  /-- Literaturliste der Agentur (§ 75j Abs 4). -/
  inLiteraturliste : Bool

/-- § 75j Abs 3 und 4 mit § 94h Abs 10: Welche Frist trifft den Zulassungsinhaber? `schwerwiegend` und `herkunft` beschreiben die vermutete Nebenwirkung; `literaturfund`: Sie steht in der in der
    Liste angeführten Fachliteratur.
    * @key p75j/abs3/satz1
    * @key p75j/abs3/satz2
    * @key p75j/abs4 -/
def fristZulassungsinhaber (r : Regime) (a : Arznei) (schwerwiegend literaturfund : Bool) (herkunft : Herkunft) : Frist :=
  match r with
  | .offen => .offen
  | .neu =>
      if a.inLiteraturliste && literaturfund then .keine
      else if schwerwiegend then .tage 15 .eudravigilanz
      else if herkunft = .drittland then .offen else .tage 90 .eudravigilanz
  | .uebergang =>
      if a.inLiteraturliste && literaturfund then .offen
      else if schwerwiegend then .tage 15 .bundesamt
      else if herkunft = .oesterreich && a.besondereGruppe then .tage 90 .bundesamt else .offen

/-- War die Übermittlung am Tag `am` rechtzeitig? `kenntnis`: Tag, an dem der Inhaber davon Kenntnis erlangte; Fristen ohne Tageszahl ergeben `offen`. -/
def uebermittlungRechtzeitig (f : Frist) (kenntnis am : Datum) : Wertung :=
  match f with
  | .tage n _ => if Datum.lt am kenntnis then .offen else rechtzeitigAvgOderArt5 (Datum.ofTag (kenntnis.toTag + n)) am
  | .keine => .ja
  | .offen => .offen

/-- § 75j Abs 2 Satz 2: Darf der Inhaber die Annahme und Prüfung einer Meldung von Gesundheitsberufen oder Patienten verweigern?
    * @key p75j/abs2/satz2 -/
def annahmeVerweigern (vonGesundheitsberufOderPatient : Bool) : Wertung := if vonGesundheitsberufOderPatient then .nein else .offen

/-- § 75j Abs 2 Satz 1: Sind die Informationen an einer Stelle im EWR verfügbar? Das ist zu gewährleisten.
    * @key p75j/abs2/satz1 -/
def informationsstelleGenuegt (eineStelle imEwr : Bool) : Bool := eineStelle && imEwr

/-- Welches Recht nach § 94h Abs 7 bis 9 für die Meldungen gilt. -/
inductive Meldeordnung where
  /-- §§ 75i ff der geltenden Fassung. -/
  | geltend
  /-- § 75b in der Fassung vor BGBl. I Nr. 110/2012 ganz (sinngemäß, Abs 1 bis 7). -/
  | altesRechtVoll
  /-- Nur § 75b Abs 1 und 2 alt sinngemäß. -/
  | altesRechtAbs1Und2
  | offen
  deriving DecidableEq, Repr

/-- § 94h Abs 8 und 9: Welches Recht gilt für diese Art des Inhabers?
    * @key p94h/abs8
    * @key p94h/abs9/satz1 -/
def meldeordnung : Inhaberart → Meldeordnung
  | .zulassung | .registrierungPflanzlich => .geltend
  | .registrierungApothekeneigen => .altesRechtVoll
  | .parallelimport => .altesRechtAbs1Und2
  | .registrierungHomoeopathisch => .offen

/-- § 94h Abs 9 Satz 2 und 3: Wann informiert das Bundesamt den Parallelimporteur über eine Meldung nach § 75g? „unverzüglich, spätestens aber 15 Tage nach
    Bekanntwerden“: am selben Tag sicher, danach bis zum 15. Tag `offen` (ob es noch unverzüglich war), dann verspätet.
    * @key p94h/abs9/satz2 -/
def parallelimporteurInfoRechtzeitig (bekannt am : Datum) : Wertung :=
  if Datum.lt am bekannt then .offen else if am = bekannt then .ja
  else if rechtzeitigAvgOderArt5 (Datum.ofTag (bekannt.toTag + 15)) am = .nein then .nein else .offen

/-- Patientinnen und Patienten dürfen melden, Gesundheitsberufe müssen unverzüglich, wenn das Ereignis im Inland aus ihrer Berufstätigkeit bekannt wird. -/
theorem amg_patient_darf_melden :
    meldepflicht .patientOderAndere .nebenwirkung true false = .freiwillig ∧ meldepflicht .arzt .nebenwirkung true true = .unverzueglich ∧
    meldepflicht .zahnarzt .ausbleibendeWirkung true true = .unverzueglich ∧ meldepflicht .tierarzt .nebenwirkung true true = .unverzueglich ∧
    meldepflicht .dentist .nebenwirkung true true = .unverzueglich ∧ meldepflicht .hebamme .nebenwirkung true true = .unverzueglich ∧
    meldepflicht .apotheker .nebenwirkung true true = .unverzueglich ∧ meldepflicht .gewerbetreibender .nebenwirkung true true = .unverzueglich ∧
    meldepflicht .drogist .nebenwirkung true true = .unverzueglich ∧ meldepflicht .arzt .nebenwirkung false true = .freiwillig ∧ meldepflicht .arzt .ausbleibendeWirkung false true = .offen ∧
    meldepflicht .patientOderAndere .ausbleibendeWirkung true false = .offen ∧
    meldepflicht .arzt .nebenwirkung true false = .freiwillig ∧ meldepflicht .arzt .sonstigeBeobachtung false false = .mitzuteilen ∧
    meldepflicht .zulassungsinhaber .nebenwirkung true true = .nachP75j ∧ gesundheitsberuf .patientOderAndere = false ∧ gesundheitsberuf .apotheker = true ∧
    annahmeVerweigern true = .nein ∧ annahmeVerweigern false = .offen ∧ informationsstelleGenuegt true true = true ∧ informationsstelleGenuegt false true = false ∧
    informationsstelleGenuegt true false = false := by
  decide

/-- Die Fristen des Zulassungsinhabers, vor und nach dem Übergang, am letzten Tag und danach. -/
theorem amg_fristen_nebenwirkung :
    regime (some ⟨2017, 5, 22⟩) ⟨2017, 11, 21⟩ = .uebergang ∧ regime (some ⟨2017, 5, 22⟩) ⟨2017, 11, 22⟩ = .offen ∧ regime (some ⟨2017, 5, 22⟩) ⟨2017, 11, 23⟩ = .neu ∧
    regime (some ⟨2017, 8, 1⟩) ⟨2018, 1, 31⟩ = .uebergang ∧ regime (some ⟨2017, 8, 1⟩) ⟨2018, 2, 2⟩ = .neu ∧ regime none ⟨2027, 1, 1⟩ = .offen ∧
    fristZulassungsinhaber .neu ⟨false, false⟩ true false .drittland = .tage 15 .eudravigilanz ∧
    fristZulassungsinhaber .neu ⟨false, false⟩ false false .oesterreich = .tage 90 .eudravigilanz ∧
    fristZulassungsinhaber .neu ⟨false, false⟩ false false .uebrigerEwr = .tage 90 .eudravigilanz ∧
    fristZulassungsinhaber .neu ⟨false, false⟩ false false .drittland = .offen ∧
    fristZulassungsinhaber .neu ⟨false, true⟩ true true .uebrigerEwr = .keine ∧ fristZulassungsinhaber .neu ⟨false, true⟩ true false .uebrigerEwr = .tage 15 .eudravigilanz ∧
    fristZulassungsinhaber .neu ⟨false, false⟩ true true .uebrigerEwr = .tage 15 .eudravigilanz ∧
    fristZulassungsinhaber .uebergang ⟨false, false⟩ true false .drittland = .tage 15 .bundesamt ∧
    fristZulassungsinhaber .uebergang ⟨true, false⟩ false false .oesterreich = .tage 90 .bundesamt ∧
    fristZulassungsinhaber .uebergang ⟨false, false⟩ false false .oesterreich = .offen ∧ fristZulassungsinhaber .uebergang ⟨true, false⟩ false false .uebrigerEwr = .offen ∧
    fristZulassungsinhaber .uebergang ⟨false, true⟩ true true .oesterreich = .offen ∧ fristZulassungsinhaber .offen ⟨false, false⟩ true false .oesterreich = .offen ∧
    uebermittlungRechtzeitig (.tage 15 .eudravigilanz) ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .ja ∧ uebermittlungRechtzeitig (.tage 15 .eudravigilanz) ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ = .nein ∧
    uebermittlungRechtzeitig (.tage 90 .eudravigilanz) ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ = .ja ∧ uebermittlungRechtzeitig (.tage 90 .eudravigilanz) ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .nein ∧
    uebermittlungRechtzeitig (.tage 15 .bundesamt) ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ uebermittlungRechtzeitig .keine ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    uebermittlungRechtzeitig .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen := by
  decide +kernel

/-- Für apothekeneigene und Parallelimport-Genehmigungen gilt nach § 94h noch altes Recht. -/
theorem amg_altes_recht :
    meldeordnung .zulassung = .geltend ∧ meldeordnung .registrierungPflanzlich = .geltend ∧ meldeordnung .registrierungApothekeneigen = .altesRechtVoll ∧
    meldeordnung .parallelimport = .altesRechtAbs1Und2 ∧ meldeordnung .registrierungHomoeopathisch = .offen ∧
    parallelimporteurInfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .offen ∧ parallelimporteurInfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ = .nein ∧
    parallelimporteurInfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by
  decide +kernel

/-- Randtage: sechs Monate über den Jahreswechsel, Meldung am Tag der Kenntnis, Literaturliste ohne Fund. -/
theorem amg_meldefristen_randtage :
    sechsMonateNach ⟨2027, 6, 15⟩ = ⟨2027, 12, 15⟩ ∧ sechsMonateNach ⟨2027, 7, 15⟩ = ⟨2028, 1, 15⟩ ∧ sechsMonateNach ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ ∧
    fristZulassungsinhaber .uebergang ⟨false, true⟩ true false .oesterreich = .tage 15 .bundesamt ∧
    uebermittlungRechtzeitig (.tage 15 .bundesamt) ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ parallelimporteurInfoRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.AMG.Nebenwirkungsmeldung

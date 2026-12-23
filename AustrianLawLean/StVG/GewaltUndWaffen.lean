import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Unmittelbare Gewalt und Waffengebrauch (§§ 104, 105 und 105a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 104 (`NOR12038323`, seit 1. Jänner 1997), § 105 (`NOR40269739`, seit 1. September 2025), § 105a (`NOR12038325`, seit 1. Jänner 1997). Die Fassung des § 105 vor dem 1. September 2025 wurde nicht gelesen; davor gibt das Modell zum Waffengebrauch keine Antwort.

Zitate:
* **§ 104 StVG:**
  * § 104 Abs 1 Satz 1: „Die Strafvollzugsbediensteten dürfen unmittelbare Gewalt nur anwenden:“
  * § 104 Abs 1 Z 1: „im Falle der Notwehr (§ 3 des Strafgesetzbuches);“
  * § 104 Abs 1 Z 2: „zur Überwindung eines Widerstandes gegen die Staatsgewalt oder eines tätlichen Angriffes auf einen Beamten (§§ 269, 270 des Strafgesetzbuches);“
  * § 104 Abs 1 Z 3: „zur Verhinderung der Flucht eines Strafgefangenen oder zu seiner Wiederergreifung;“
  * § 104 Abs 1 Z 4: „gegenüber einer Person, die in die Anstalt eindringt oder einzudringen oder einen Strafgefangenen zu befreien versucht;“
  * § 104 Abs 1 Z 5: „zur Überwindung einer sonstigen die Sicherheit und Ordnung des Strafvollzuges gefährdenden Nichtbefolgung einer Anordnung.“
  * § 104 Abs 2 Satz 1: „Die Anwendung von Gewalt hat sich auf das notwendige Maß zu beschränken.“
  * § 104 Abs 2 Satz 2: „Sie darf nur nach vorheriger Androhung erfolgen, es sei denn, daß dadurch der Zweck der Gewaltanwendung gefährdet würde.“
* **§ 105 StVG:**
  * § 105 Abs 1 Satz 1: „Die Justizwachebediensteten, die Strafgefangene auszuführen oder zu überstellen oder über die Sicherung der Abschließung und der Ordnung in der Anstalt zu wachen haben (§§ 98, 101, 101b und 102), sind ermächtigt, bei Ausübung ihres Dienstes Dienstwaffen zu führen, soweit dies zur Aufrechterhaltung der Sicherheit und Ordnung geboten erscheint.“
  * § 105 Abs 1 Satz 2: „Inwieweit andere Vollzugsbedienstete Waffen führen und welche Waffen zu führen sind, bestimmt die Bundesministerin für Justiz mit Verordnung.“
  * § 105 Abs 2 Satz 1: „Dienstwaffen im Sinne dieses Bundesgesetzes sind“
  * § 105 Abs 2 Z 1: „Gummiknüppel und andere Einsatzstöcke,“
  * § 105 Abs 2 Z 2: „Tränengas und andere reizauslösende Mittel, die lediglich eine kurzfristige Beeinträchtigung des Gesundheitszustandes herbeiführen,“
  * § 105 Abs 2 Z 3: „Schusswaffen, einschließlich Distanz-Elektroimpulswaffen, mit Ausnahme der in Kategorie I, Z 3 des Annexes I zum Staatsvertrag betreffend die Wiederherstellung eines unabhängigen und demokratischen Österreich, BGBl. Nr. 152/1955, angeführten Art; soweit es sich um Langfeuerwaffen handelt, jedoch nur für den Postendienst in Anstalten, in denen dies im Hinblick auf die große Zahl oder die besondere Gefährlichkeit dort angehaltener Strafgefangener erforderlich erscheint,“
  * § 105 Abs 2 Schlussteil: „die den in Abs. 1 bezeichneten Organen zur Erfüllung ihrer Aufgaben von ihrer vorgesetzten Behörde oder Dienststelle zugewiesen sind.“
  * § 105 Abs 3: „Die Strafvollzugsbediensteten dürfen von ihren Waffen nur in den Fällen des § 104 Abs. 1 Z 1 bis 4 Gebrauch machen.“
  * § 105 Abs 4 Satz 1: „Der Waffengebrauch ist nur zulässig, wenn ungefährliche oder weniger gefährliche Maßnahmen, wie insbesondere die Aufforderung zur Herstellung des gesetzmäßigen Zustandes, die Androhung des Waffengebrauches, die Verfolgung eines Flüchtenden, die Anwendung von Körperkraft oder verfügbare gelindere Mittel, wie insbesondere Handfesseln oder technische Sperren, ungeeignet scheinen oder sich als wirkungslos erwiesen haben.“
  * § 105 Abs 4 Satz 2: „Stehen verschiedene Waffen zur Verfügung, darf nur von der am wenigsten gefährlichen, nach der jeweiligen Lage noch geeignet scheinenden Waffe Gebrauch gemacht werden.“
  * § 105 Abs 4 Satz 3: „Steht eine geeignet scheinende Dienstwaffe nicht zur Verfügung, dürfen unter sinngemäßer Anwendung der Bestimmungen dieses Bundesgesetzes auch andere Waffen gebraucht oder Mittel angewendet werden, deren Wirkung der einer Waffe gleichkommt.“
  * § 105 Abs 5 Satz 1: „Zweck des Waffengebrauches gegen Menschen darf nur sein, angriffs-, widerstands- oder fluchtunfähig zu machen.“
  * § 105 Abs 5 Satz 2: „In den Fällen des § 104 Abs. 1 Z. 2 bis 4 darf der durch den Waffengebrauch zu erwartende Schaden nicht offensichtlich außer Verhältnis zu dem beabsichtigten Erfolg stehen.“
  * § 105 Abs 5 Satz 3: „Jede Waffe ist mit möglichster Schonung von Menschen und Sachen zu gebrauchen.“
  * § 105 Abs 5 Satz 4: „Gegen Menschen dürfen Waffen nur angewendet werden, wenn der Zweck ihrer Anwendung nicht durch Waffenwirkung gegen Sachen erreicht werden kann.“
  * § 105 Abs 6 Satz 1: „Der mit Lebensgefährdung verbundene Gebrauch einer Waffe gegen Menschen ist nur zulässig:“
  * § 105 Abs 6 Z 1: „im Falle der Notwehr (§ 3 des Strafgesetzbuches) zur Verteidigung eines Menschen;“
  * § 105 Abs 6 Z 2: „zur Unterdrückung eines Aufstandes oder Aufruhrs;“
  * § 105 Abs 6 Z 3: „zur Verhinderung der Flucht oder zur Wiederergreifung eines Strafgefangenen, der wegen eines Verbrechens verurteilt worden ist, das ihn als einen für die Sicherheit des Staates, der Person oder des Eigentums allgemein gefährlichen Menschen kennzeichnet.“
  * § 105 Abs 7: „Der lebensgefährdende Waffengebrauch gegen Menschen ist außer dem Fall der Notwehr (§ 3 des Strafgesetzbuches) ausdrücklich, zeitlich unmittelbar vorangehend und deutlich wahrnehmbar anzudrohen; er ist nur dann zulässig, wenn dadurch Unbeteiligte voraussichtlich nicht gefährdet werden.“
* **§ 105a StVG:**
  * § 105a: „Die Strafvollzugsbediensteten, die Strafgefangene auszuführen, zu überstellen oder außerhalb der Anstalt zu bewachen haben, sind ermächtigt, Unbeteiligte aus der unmittelbaren Umgebung eines Strafgefangenen wegzuweisen, soweit dies zum Schutz des Strafgefangenen oder zur Hintanhaltung der Behinderung einer Amtshandlung erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter den Normen § 104 und § 105 StVG (je 1 Rechtssatz, derselbe) und § 105a (0 Treffer). VwGH und VfGH zu diesen Paragraphen nicht abgefragt.

* § 104 Abs 1 Z 2, OGH **RS0088407** (9Os44/72, 1972; nur der Rechtssatz gelesen, der Volltext war im RIS nicht abgerufen): »Gegen einen nach § 81 StG tatbildlich und rechtswidrig Widerstand leistenden Strafgefangenen ist die auf das notwendige Maß beschränkte Anwendung unmittelbarer Gewalt ebenso gerechtfertigt, wie insbesondere auch - wegen Vorliegens des Falles des § 104 Abs 1 Z 2 StVG bei Wirkungslosigkeit gelinderer Maßnahmen - der Gebrauch von Tränengas.« Zum früheren § 81 StG (Widerstand).

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 105 Abs 1 (Fassung seit 1. September 2025) nennt § 101b, den es erst seit 1. November 2026 gibt.
* § 105 Abs 7: Ob der zweite Halbsatz (Unbeteiligte nicht gefährden) auch bei Notwehr gilt, sagt der Wortlaut nicht ausdrücklich; das Modell wendet ihn auch dort an (Lesart).

## Befunde

* **Waffen nur in vier der fünf Gewaltfälle (`stvgWaffengebrauchNurZ1bis4`):** Die sonstige Nichtbefolgung einer Anordnung (§ 104 Abs 1 Z 5) rechtfertigt Gewalt, aber keinen Waffengebrauch.
* **Lebensgefährdender Gebrauch ist eng (`stvgLebensgefaehrdenderWaffengebrauch`):** Nur bei Notwehr zur Verteidigung eines Menschen, gegen Aufstand oder Aufruhr oder gegen die Flucht bestimmter Verurteilter; außer bei Notwehr vorher ausdrücklich anzudrohen und nur ohne voraussichtliche Gefährdung Unbeteiligter.

**Annahmen:** Die Voraussetzungen der §§ 3, 269 und 270 StGB, ‚notwendiges Maß‘, ‚ungeeignet‘ und die Gefährlichkeit sind Wertungen. Der mit dem Notwendigkeitsmaß verbundene Vorgang wird als eine Wertung genommen.

## Nicht modelliert

* @nicht-modelliert p105/abs1/satz2: Verordnung der Bundesministerin für Justiz über weitere Waffenträger und Waffen.
* @nicht-modelliert p105/abs5/satz3: ‚möglichste Schonung‘ ist eine Art des Vorgehens.
* Die §§ 3, 269 und 270 StGB selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104 bis 105a StVG (unmittelbare Gewalt, Waffengebrauch, Wegweisung) | `stvgWaffengebrauchNurZ1bis4`, `stvgLebensgefaehrdenderWaffengebrauch`, `stvgGewaltUndWaffenStichtage`, `stvgGewaltUndWaffenGrenzfaelle`

namespace AustrianLawLean.StVG.GewaltUndWaffen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb)

def standP105 : Datum := ⟨2025, 9, 1⟩

/-! ## § 104: unmittelbare Gewalt -/

/-- Die Fälle des § 104 Abs 1. -/
inductive Gewaltfall where
  /-- Z 1: Notwehr (§ 3 StGB). -/
  | notwehr
  /-- Z 2: Widerstand gegen die Staatsgewalt oder tätlicher Angriff auf einen Beamten (§§ 269, 270 StGB). -/
  | widerstandOderAngriff
  /-- Z 3: Verhinderung der Flucht oder Wiederergreifung. -/
  | fluchtOderWiederergreifung
  /-- Z 4: Eindringen in die Anstalt oder Befreiungsversuch. -/
  | eindringenOderBefreiung
  /-- Z 5: sonstige, die Sicherheit und Ordnung gefährdende Nichtbefolgung einer Anordnung. -/
  | sonstigeNichtbefolgung
  /-- Keiner der Fälle. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 104 Abs 1: Gewalt nur in den fünf Fällen.
@key p104/abs1/satz1
@key p104/abs1/z1
@key p104/abs1/z2
@key p104/abs1/z3
@key p104/abs1/z4
@key p104/abs1/z5 -/
def gewaltInEinemFall (fall : Gewaltfall) : Folge := Folge.nurWenn (Wertung.ofBool (fall != .keiner))

/-- § 104 Abs 2 Satz 1: Die Gewalt beschränkt sich auf das notwendige Maß.
@key p104/abs2/satz1 -/
def gewaltImNotwendigenMass (notwendigesMassEingehalten : Wertung) : Folge := Folge.nurWenn notwendigesMassEingehalten

/-- § 104 Abs 2 Satz 2: Gewalt nur nach Androhung, außer die Androhung gefährdet den Zweck.
@key p104/abs2/satz2 -/
def gewaltNachAndrohung (angedroht : Bool) (androhungGefaehrdetZweck : Wertung) : Folge :=
  Folge.nurWenn (Wertung.oder (Wertung.ofBool angedroht) androhungGefaehrdetZweck)

/-! ## § 105: Dienstwaffen -/

/-- § 105 Abs 1 Satz 1: Justizwachebedienstete mit Aufgaben nach §§ 98, 101, 101b und 102 dürfen Dienstwaffen führen, soweit es zur Sicherheit und Ordnung geboten erscheint.
@key p105/abs1/satz1 -/
def dienstwaffeFuehrbar (tag : Datum) (justizwache aufgabeNachDiesenParagraphen : Bool) (geboten : Wertung) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ =>
    if justizwache && aufgabeNachDiesenParagraphen then Folge.wenn geboten else .nichtGeregelt

/-- Waffen und Mittel nach § 105 Abs 2. -/
inductive Waffe where
  | einsatzstock
  /-- Tränengas und andere reizauslösende Mittel mit nur kurzfristiger Beeinträchtigung. -/
  | kurzfristigReizendesMittel
  /-- Schusswaffen einschließlich Distanz-Elektroimpulswaffen, ohne die nach dem Staatsvertrag ausgenommenen Arten. -/
  | schusswaffe
  /-- Langfeuerwaffen: nur für den Postendienst, wo erforderlich. -/
  | langfeuerwaffe (postendienstWoErforderlich : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 105 Abs 2: Dienstwaffe ist eine der Waffen der Z 1 bis 3, wenn sie dem Organ von der vorgesetzten Stelle zugewiesen ist.
@key p105/abs2/satz1
@key p105/abs2/s1
@key p105/abs2/z1
@key p105/abs2/z2
@key p105/abs2/z3 -/
def istDienstwaffe (tag : Datum) (w : Waffe) (zugewiesen nachStaatsvertragAusgenommen : Bool) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ =>
    let art := match w with
      | .einsatzstock | .kurzfristigReizendesMittel => true
      | .schusswaffe => !nachStaatsvertragAusgenommen
      | .langfeuerwaffe p => p && !nachStaatsvertragAusgenommen
      | .andere => false
    Folge.wenn (Wertung.ofBool (art && zugewiesen))

/-- § 105 Abs 3: Waffengebrauch nur in den Fällen des § 104 Abs 1 Z 1 bis 4.
@key p105/abs3 -/
def waffengebrauchImFall (tag : Datum) (fall : Gewaltfall) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (match fall with
      | .notwehr | .widerstandOderAngriff | .fluchtOderWiederergreifung | .eindringenOderBefreiung => true
      | .sonstigeNichtbefolgung | .keiner => false))

/-- § 105 Abs 4 Satz 1: Nur wenn ungefährlichere Maßnahmen ungeeignet scheinen oder sich als wirkungslos erwiesen haben.
@key p105/abs4/satz1 -/
def gelindereMittelErschoepft (tag : Datum) (gelindereUngeeignetScheinen gelindereWirkungslos : Wertung) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ => Folge.nurWenn (Wertung.oder gelindereUngeeignetScheinen gelindereWirkungslos)

/-- § 105 Abs 4 Satz 2: Von mehreren Waffen nur die am wenigsten gefährliche, noch geeignet scheinende.
@key p105/abs4/satz2 -/
def waffenwahlZulaessig (tag : Datum) (amWenigstenGefaehrlichUndGeeignet : Wertung) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ => Folge.nurWenn amWenigstenGefaehrlichUndGeeignet

/-- § 105 Abs 4 Satz 3: Andere Waffen oder gleichwirkende Mittel nur, wenn keine geeignet scheinende Dienstwaffe verfügbar ist.
@key p105/abs4/satz3 -/
def andereWaffeZulaessig (tag : Datum) (geeigneteDienstwaffeVerfuegbar : Bool) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ => Folge.nurWenn (Wertung.ofBool (!geeigneteDienstwaffeVerfuegbar))

/-- § 105 Abs 5 Satz 1, 2 und 4: Zweck nur Angriffs-, Widerstands- oder Fluchtunfähigkeit; bei den Fällen der Z 2 bis 4 kein offensichtlich außer Verhältnis stehender Schaden;
gegen Menschen nur, wenn der Zweck nicht durch Waffenwirkung gegen Sachen erreichbar ist.
@key p105/abs5/satz1
@key p105/abs5/satz2
@key p105/abs5/satz4 -/
def waffeGegenMenschen (tag : Datum) (fall : Gewaltfall) (nurUnfaehigMachenBezweckt schadenOffensichtlichAusserVerhaeltnis durchWirkungGegenSachenErreichbar : Wertung) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ =>
    let verhaeltnis := match fall with
      | .notwehr => Wertung.ja
      | _ => Wertung.nicht schadenOffensichtlichAusserVerhaeltnis
    Folge.nurWenn (Wertung.und nurUnfaehigMachenBezweckt (Wertung.und verhaeltnis (Wertung.nicht durchWirkungGegenSachenErreichbar)))

/-- Die Fälle des lebensgefährdenden Waffengebrauchs (§ 105 Abs 6). -/
structure Lebensgefahrfall where
  /-- Z 1: Notwehr zur Verteidigung eines Menschen. -/
  notwehrZurVerteidigungEinesMenschen : Wertung
  /-- Z 2: Unterdrückung eines Aufstandes oder Aufruhrs. -/
  aufstandOderAufruhr : Wertung
  /-- Z 3: Flucht oder Wiederergreifung eines wegen eines Verbrechens Verurteilten, das ihn als allgemein gefährlich kennzeichnet. -/
  fluchtEinesGefaehrlichenVerbrechers : Wertung

/-- § 105 Abs 6 und 7: Lebensgefährdender Gebrauch gegen Menschen nur in den drei Fällen; außer bei Notwehr ausdrücklich, unmittelbar vorher und deutlich wahrnehmbar angedroht; und nur, wenn Unbeteiligte voraussichtlich nicht gefährdet werden.
@key p105/abs6/satz1
@key p105/abs6/z1
@key p105/abs6/z2
@key p105/abs6/z3
@key p105/abs7 -/
def lebensgefaehrdenderGebrauch (tag : Datum) (f : Lebensgefahrfall) (ausdruecklichUnmittelbarDeutlichAngedroht unbeteiligteGefaehrdet : Wertung) : Option Folge :=
  (fassungAb standP105 standP105 tag).map fun _ =>
    let fall := Wertung.oder f.notwehrZurVerteidigungEinesMenschen (Wertung.oder f.aufstandOderAufruhr f.fluchtEinesGefaehrlichenVerbrechers)
    let androhung := Wertung.oder f.notwehrZurVerteidigungEinesMenschen ausdruecklichUnmittelbarDeutlichAngedroht
    Folge.nurWenn (Wertung.und fall (Wertung.und androhung (Wertung.nicht unbeteiligteGefaehrdet)))

/-! ## § 105a: Wegweisung -/

/-- § 105a: Bedienstete, die Gefangene ausführen, überstellen oder außerhalb der Anstalt bewachen, dürfen Unbeteiligte wegweisen, soweit es zum Schutz des Gefangenen oder gegen die Behinderung einer Amtshandlung erforderlich ist.
@key p105a -/
def wegweisungZulaessig (ausfuehrtUeberstelltOderBewachtAusserhalb : Bool) (schutzDesGefangenenErforderlich behinderungHintanhaltenErforderlich : Wertung) : Folge :=
  if ausfuehrtUeberstelltOderBewachtAusserhalb then Folge.wenn (Wertung.oder schutzDesGefangenenErforderlich behinderungHintanhaltenErforderlich)
  else .nichtGeregelt

/-! ## Sätze -/

/-- § 105 Abs 3: Die vier Fälle erlauben Waffengebrauch, die sonstige Nichtbefolgung nicht; vor dem 1. September 2025 keine Antwort. -/
theorem stvgWaffengebrauchNurZ1bis4 :
    waffengebrauchImFall ⟨2026, 12, 23⟩ .notwehr = some .nichtAusgeschlossen
      ∧ waffengebrauchImFall ⟨2026, 12, 23⟩ .eindringenOderBefreiung = some .nichtAusgeschlossen
      ∧ waffengebrauchImFall ⟨2026, 12, 23⟩ .sonstigeNichtbefolgung = some .ausgeschlossen
      ∧ gewaltInEinemFall .sonstigeNichtbefolgung = .nichtAusgeschlossen ∧ gewaltInEinemFall .keiner = .ausgeschlossen
      ∧ waffengebrauchImFall ⟨2025, 8, 31⟩ .notwehr = none := by
  decide

/-- Beispiel: Flucht eines gefährlichen Verbrechers. -/
def flucht : Lebensgefahrfall := ⟨.nein, .nein, .ja⟩
/-- Beispiel: Notwehr zur Verteidigung eines Menschen. -/
def notwehrFall : Lebensgefahrfall := ⟨.ja, .nein, .nein⟩

/-- § 105 Abs 6 und 7: Ohne Androhung nur bei Notwehr; Unbeteiligte schließen immer aus. -/
theorem stvgLebensgefaehrdenderWaffengebrauch :
    lebensgefaehrdenderGebrauch ⟨2026, 12, 23⟩ flucht .nein .nein = some .ausgeschlossen
      ∧ lebensgefaehrdenderGebrauch ⟨2026, 12, 23⟩ flucht .ja .nein = some .nichtAusgeschlossen
      ∧ lebensgefaehrdenderGebrauch ⟨2026, 12, 23⟩ notwehrFall .nein .nein = some .nichtAusgeschlossen
      ∧ lebensgefaehrdenderGebrauch ⟨2026, 12, 23⟩ notwehrFall .ja .ja = some .ausgeschlossen
      ∧ lebensgefaehrdenderGebrauch ⟨2026, 12, 23⟩ ⟨.nein, .nein, .nein⟩ .ja .nein = some .ausgeschlossen
      ∧ lebensgefaehrdenderGebrauch ⟨2025, 8, 31⟩ flucht .ja .nein = none := by
  decide

/-- §§ 104 bis 105a: die übrigen Voraussetzungen. -/
theorem stvgGewaltGrundsaetze :
    gewaltImNotwendigenMass .nein = .ausgeschlossen ∧ gewaltNachAndrohung false .ja = .nichtAusgeschlossen
      ∧ gewaltNachAndrohung false .nein = .ausgeschlossen
      ∧ dienstwaffeFuehrbar ⟨2026, 12, 23⟩ false true .ja = some .nichtGeregelt ∧ dienstwaffeFuehrbar ⟨2026, 12, 23⟩ true true .ja = some .besteht
      ∧ istDienstwaffe ⟨2026, 12, 23⟩ (.langfeuerwaffe false) true false = some .ausgeschlossen
      ∧ istDienstwaffe ⟨2026, 12, 23⟩ .schusswaffe true true = some .ausgeschlossen
      ∧ istDienstwaffe ⟨2026, 12, 23⟩ .einsatzstock false false = some .ausgeschlossen
      ∧ gelindereMittelErschoepft ⟨2026, 12, 23⟩ .nein .nein = some .ausgeschlossen
      ∧ waffenwahlZulaessig ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ andereWaffeZulaessig ⟨2026, 12, 23⟩ true = some .ausgeschlossen
      ∧ waffeGegenMenschen ⟨2026, 12, 23⟩ .widerstandOderAngriff .ja .ja .nein = some .ausgeschlossen
      ∧ waffeGegenMenschen ⟨2026, 12, 23⟩ .notwehr .ja .ja .nein = some .nichtAusgeschlossen
      ∧ waffeGegenMenschen ⟨2026, 12, 23⟩ .notwehr .ja .nein .ja = some .ausgeschlossen
      ∧ wegweisungZulaessig true .nein .nein = .ausgeschlossen ∧ wegweisungZulaessig true .ja .nein = .besteht
      ∧ wegweisungZulaessig false .ja .ja = .nichtGeregelt := by
  decide

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgGewaltUndWaffenStichtage :
    (dienstwaffeFuehrbar ⟨2025, 8, 31⟩ true true .ja).isNone = true ∧ (dienstwaffeFuehrbar ⟨2025, 9, 1⟩ true true .ja).isSome = true
      ∧ (istDienstwaffe ⟨2025, 8, 31⟩ .einsatzstock true true).isNone = true ∧ (istDienstwaffe ⟨2025, 9, 1⟩ .einsatzstock true true).isSome = true
      ∧ (waffengebrauchImFall ⟨2025, 8, 31⟩ .notwehr).isNone = true ∧ (waffengebrauchImFall ⟨2025, 9, 1⟩ .notwehr).isSome = true
      ∧ (gelindereMittelErschoepft ⟨2025, 8, 31⟩ .ja .ja).isNone = true ∧ (gelindereMittelErschoepft ⟨2025, 9, 1⟩ .ja .ja).isSome = true
      ∧ (waffenwahlZulaessig ⟨2025, 8, 31⟩ .ja).isNone = true ∧ (waffenwahlZulaessig ⟨2025, 9, 1⟩ .ja).isSome = true
      ∧ (andereWaffeZulaessig ⟨2025, 8, 31⟩ true).isNone = true ∧ (andereWaffeZulaessig ⟨2025, 9, 1⟩ true).isSome = true
      ∧ (waffeGegenMenschen ⟨2025, 8, 31⟩ .notwehr .ja .ja .ja).isNone = true ∧ (waffeGegenMenschen ⟨2025, 9, 1⟩ .notwehr .ja .ja .ja).isSome = true
      ∧ (lebensgefaehrdenderGebrauch ⟨2025, 8, 31⟩ notwehrFall .ja .ja).isNone = true ∧ (lebensgefaehrdenderGebrauch ⟨2025, 9, 1⟩ notwehrFall .ja .ja).isSome = true := by
  decide +kernel

/-- Grenzfälle: Welche Waffen Dienstwaffen sein können und dass eines der beiden gelinderen Merkmale genügt. -/
theorem stvgGewaltUndWaffenGrenzfaelle :
    istDienstwaffe ⟨2027, 1, 1⟩ .kurzfristigReizendesMittel true false = some .besteht
      ∧ istDienstwaffe ⟨2027, 1, 1⟩ (.langfeuerwaffe true) true false = some .besteht
      ∧ istDienstwaffe ⟨2027, 1, 1⟩ (.langfeuerwaffe true) true true = some .ausgeschlossen
      ∧ istDienstwaffe ⟨2027, 1, 1⟩ .andere true false = some .ausgeschlossen
      ∧ gelindereMittelErschoepft ⟨2027, 1, 1⟩ .ja .nein = some .nichtAusgeschlossen
      ∧ gelindereMittelErschoepft ⟨2027, 1, 1⟩ .nein .ja = some .nichtAusgeschlossen := by
  decide +kernel

end AustrianLawLean.StVG.GewaltUndWaffen

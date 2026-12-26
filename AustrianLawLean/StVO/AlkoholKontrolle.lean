import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StVO.Alkohol

/-!
# Alkohol- und Suchtgiftkontrolle (§§ 5 Abs 2 bis 12, 5a, 5b StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 5 (`NOR40276965`) in Kraft ab
24. April 2026, § 5a (`NOR40276966`) in Kraft ab 24. April 2026, § 5b (`NOR40030436`) in Kraft ab 25. Mai 2002.

* **Beim Fahren jederzeit:** Geschulte Polizisten und ermächtigte Organe dürfen Lenker ohne jeden Verdacht testen. Danach braucht es einen Verdacht. Wer aufgefordert wird, muss den Alkomattest machen.
* **Vortest:** Wer ihn verweigert, muss zum Alkomaten.
* **Blut:** Die Polizei darf nur zur Blutabnahme bringen, wenn das Blasen aus Gründen in der Person nicht möglich war, oder bei Drogen, nachdem ein Arzt eine passende Beeinträchtigung festgestellt hat. Dann muss man sie dulden, ebenso die ärztliche Untersuchung davor.
* **Auf eigenen Wunsch:** Wer nach einem Alkomattest einen zweiten Beweis will, kann im öffentlichen Spital eine Blutabnahme verlangen.
* **Weiterfahrt:** Ab 0,5 Promille darf die Polizei das Weiterfahren verhindern, auch mit dem Fahrrad, und nötigenfalls den Schlüssel abnehmen. Er kommt zurück, sobald man wieder nüchtern ist und den Führerschein noch hat oder eine geeignete andere Person fahren will.
* **Kosten** der Untersuchung zahlt der Untersuchte nur, wenn sie eine Beeinträchtigung ergibt.

Grenzwerte und Strafen: `StVO.Alkohol`.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §5“, „§5a“ und „§5b“, dazu nach § 5 Abs 2, 2a, 4a, 5, 8, 9, 9a und 10 einzeln; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

*Verdacht und Aufforderung*

* **VwGH Ra 2026/02/0231** (`ECLI:AT:VWGH:2026:RA2026020231.L05`): Nach der Fahrt genügt »bereits das Vorliegen eines Symptoms, das für eine Alkoholbeeinträchtigung typisch ist«. Ob man wirklich gefahren ist, woher das Symptom kommt und ob die Polizei den Verdacht mitgeteilt hat, ist egal (`ECLI:AT:VWGH:2026:RA2026020231.L03`, `ECLI:AT:VWGH:2026:RA2026020231.L06`).
* **OGH RS0073301** (`ECLI:AT:OGH0002:1980:RS0073301`): Der Test »kann noch einige Zeit nach Beendigung einer Fahrt abverlangt werden«, auch wenn man inzwischen etwas getrunken hat.
* **VwGH 2001/02/0019** (Dokumentnummer `JWR_2001020019_20031219X01`): Wo das Gesetz »verdächtig« sagt, reicht der Verdacht.
* **VwGH 2013/02/0003** (Dokumentnummer `JWR_2013020003_20131025X02`): Ein verweigerter Speichelvortest darf bei der Vermutung einer Beeinträchtigung durch Suchtgift mitberücksichtigt werden.

*Alkomat, Arzt und Blut*

* **VwGH Ra 2024/02/0148** (`ECLI:AT:VWGH:2024:RA2024020148.L02`): Die Blutuntersuchung »ist subsidiär und soll nur dort zum Zug kommen, wo die Durchführung eines Alkotests faktisch nicht möglich ist«. **Ro 2020/02/0011** (`ECLI:AT:VWGH:2020:RO2020020011.J08`): etwa wegen einer Verletzung. **Ra 2023/02/0141** (`ECLI:AT:VWGH:2025:RA2023020141.L03`): auch, wenn jemand zu betrunken ist, um kräftig genug zu blasen; darauf hinweisen muss man dann nicht.
* **VwGH Ra 2025/02/0051** (`ECLI:AT:VWGH:2025:RA2025020051.L01`): Ob vorgebrachte Gründe gegen den Alkomaten taugen, darf die Polizei selbst beurteilen.
* **VwGH 2013/02/0259** (Dokumentnummer `JWR_2013020259_20150529X01`): Auch ein gültiges Ergebnis unter 0,8 Promille hindert die Polizei nicht, jemanden wegen Verdachts zum Arzt zu bringen.
* **VwGH Ra 2025/02/0006** (`ECLI:AT:VWGH:2026:RA2025020006.L02`): Wer dem Alkomaten nicht glaubt, kann danach im Spital eine Blutabnahme verlangen; tut man das nicht, gilt das Ergebnis des Alkomaten. **2010/02/0256** (Dokumentnummer `JWR_2010020256_20110429X01`): Das geht auch bei Werten zwischen 0,5 und 0,8 Promille, und es genügt, das Ergebnis anzugeben.
* **VwGH Ra 2026/02/0099** (`ECLI:AT:VWGH:2026:RA2026020099.L02`): Stellt der Arzt eine Beeinträchtigung fest, die auf Suchtgift schließen lässt, »ist jedoch zwingend eine Blutabnahme vorzunehmen«. **Ro 2024/11/0005** (`ECLI:AT:VWGH:2025:RO2024110005.J01`): Eine Harnuntersuchung sieht das Gesetz nicht vor. **Ra 2024/02/0191** (`ECLI:AT:VWGH:2025:RA2024020191.L02`): Die Polizei muss vor einer Blutabnahme nicht darauf hinweisen, was bei einer Weigerung geschieht.
* **VwGH Ra 2023/02/0040** (`ECLI:AT:VWGH:2023:RA2023020040.L07`): Kosten nur, wenn eine Beeinträchtigung feststeht.

*Weiterfahrt*

* **VwGH 97/03/0267** (Dokumentnummer `JWR_1997030267_19980218X01`), zur Fassung des § 5b von 1998: Für den Eingriff genügt es, dass nach den Erfahrungen des täglichen Lebens »denkmöglich ein die Fahrtüchtigkeit ausschließender Zustand angenommen werden kann«.
* **VwGH 97/02/0328** (Dokumentnummer `JWR_1997020328_19971114X02`): Der Alkotest dient auch dazu, über das Verhindern der Weiterfahrt zu entscheiden.

## Befunde

* **Vortest verweigern bringt nichts** (`vortest_verweigert_fuehrt_zum_alkomaten`): Es führt direkt zum Alkomaten, und den darf man nicht verweigern.
* **Nur zwei Wege zur Blutabnahme gegen den Willen** (`blutabnahme_nur_ueber_abs4a_oder_abs10`): Wer den Alkomaten nur verweigert, kommt nicht zur Blutabnahme, wird aber wegen der Verweigerung bestraft.
* **Lücke zwischen 0,5 und 0,8 Promille beim Radfahren** (`zwangsmassnahme_grenze`): Die Polizei darf die Weiterfahrt verhindern, obwohl der Wert allein für Radfahrer noch nicht strafbar ist.
* **Drogenmissbrauch wird gemeldet, nicht angezeigt** (`kosten_und_mitteilung`): Statt der Anzeige nach dem Suchtmittelgesetz geht eine Mitteilung an die Gesundheitsbehörde. Die Strafe nach der StVO bleibt.

## Auslegung

* **Wer über den Speicheltest entscheidet:** Anders als beim Alkohol verlangt das Gesetz hier auch von der Bundespolizei eine Ermächtigung. Das Modell folgt dem Wortlaut.
* **Weitere Aufforderung nach defektem Gerät:** Der Weg zum Arzt setzt Gründe in der Person voraus. Bei anderen Hindernissen gibt das Modell `nein`; ein neuer Alkomattest bleibt möglich.
* **Fehler bei der Blutprobe:** Welche Folgen sie für den Beweis haben, sagt das Gesetz nicht.

## Zeitlicher Bereich

* In den §§ 5 und 5a änderten sich am 24. April 2026 nur die Namen der Ministerien.
* § 5b gilt seit 25. Mai 2002. Von 1994 an durfte die Polizei nur eingreifen, wenn jemand offenbar beeinträchtigt war, seit 6. Jänner 1998 auch ab 0,5 Promille. Diese älteren Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p5/abs1/satz1: Verbot, beeinträchtigt zu fahren; siehe `StVO.Alkohol`.
* @nicht-modelliert p5/abs1/satz2: Grenzwerte 0,8 Promille und 0,4 mg/l; siehe `StVO.Alkohol`.
* @nicht-modelliert p5/abs1a: Folgen in anderen Gesetzen; siehe `StGB.Verkehrsunfall.rauschNachStVO`.
* @nicht-modelliert p5/abs3: Beschreibung des Alkomaten.
* @nicht-modelliert p5/abs3a: Beschreibung des Vortestgeräts.
* @nicht-modelliert p5/abs6/satz2: Aufgehobener Abs 7.
* @nicht-modelliert p5/abs8/s1/satz3: Welche Stelle das Blut untersucht.
* @nicht-modelliert p5/abs9/satz2: Pflicht der Ärzte, zu untersuchen.
* @nicht-modelliert p5/abs9a/satz2: Beschreibung der Speicheltests.
* @nicht-modelliert p5/abs11: Verordnung über Geräte für Suchtgift.
* @nicht-modelliert p5a/abs1/satz1: Grundsatzbestimmung für die Krankenanstalten.
* @nicht-modelliert p5a/abs1/satz2: Frist für die Ausführungsgesetze der Länder.
* @nicht-modelliert p5a/abs2/satz3: Höhe der Kosten nach dem Gebührenanspruchsgesetz.
* @nicht-modelliert p5a/abs3/satz1: Verordnung über Schulung und Geräte.
* @nicht-modelliert p5a/abs3/satz2: Verordnung über den Schwellenwert der Vortestgeräte.
* @nicht-modelliert p5a/abs4: Verordnung über die Weiterbildung der Ärzte.
* Strafen für die Verweigerung (§ 99 Abs 1 lit b und c; siehe `StVO.Alkohol.strafeVerweigerung`) und Folgen für den Führerschein (§ 26 FSG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 2–12, 5a, 5b StVO | `vortest_verweigert_fuehrt_zum_alkomaten`, `blutabnahme_nur_ueber_abs4a_oder_abs10`, `speicheltest_beispiele`, `zwangsmassnahme_grenze`

namespace AustrianLawLean.StVO.AlkoholKontrolle

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open StVO.Alkohol (Messung Grenzwert erreicht)

/-! ## Wer darf testen, und wen? (Abs 2, 2a, 2b) -/

/-- Wer die Kontrolle vornimmt. -/
inductive Organ where
  /-- Organ des amtsärztlichen Dienstes. -/
  | amtsarzt
  /-- Organ der Straßenaufsicht aus der Bundespolizei. -/
  | bundespolizei (besondersGeschult : Bool)
  /-- Anderes Organ der Straßenaufsicht (etwa Gemeindepolizei); braucht auch die Ermächtigung der Behörde. -/
  | anderesOrgan (besondersGeschult ermaechtigt : Bool)
  deriving DecidableEq, Repr

/-- § 5 Abs 2 Satz 1 und Abs 2a Satz 1: Ist das Organ zur Untersuchung und zur Überprüfung der Atemluft befugt? Amtsärztliche Organe immer; Organe der
    Bundespolizei, wenn sie besonders geschult sind; andere Organe nur geschult **und** von der Behörde ermächtigt. -/
def Organ.befugt : Organ → Bool
  | .amtsarzt => true
  | .bundespolizei g => g
  | .anderesOrgan g e => g && e

/-- In welcher Lage die Person ist, deren Atemluft getestet werden soll. -/
inductive Anlass where
  /-- Sie lenkt ein Fahrzeug, nimmt es in Betrieb oder versucht das eine oder das andere. -/
  | lenktOderVersucht
  /-- Sie unterrichtet oder begleitet dabei: Fahrlehrer (§ 114 Abs 4 und 4a KFG), Begleiter (§ 122 Abs 2 und 5 KFG, § 19 Abs 3 und 6 FSG),
      Ausbildner (§ 122a Abs 2 KFG). -/
  | begleitetOderBildetAus
  /-- Sie hat früher gelenkt und ist verdächtig, dabei vermutlich durch Alkohol beeinträchtigt gewesen zu sein (Abs 2 Z 1). -/
  | verdachtGelenkt
  /-- Es besteht der Verdacht, dass ihr Verhalten am Unfallsort mit einem Verkehrsunfall ursächlich zusammenhängt (Abs 2 Z 2). -/
  | verhaltenAmUnfallsort
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und 2b: Darf die Atemluft mit dem Alkomaten **untersucht** werden? Beim Lenken (oder Begleiten) jederzeit und ohne Verdacht, danach nur bei
    Verdacht nach Z 1 oder Z 2.
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2
    * @key p5/abs2/z1
    * @key p5/abs2/z2
    * @key p5/abs2/s1/satz1
    * @key p5/abs2b/satz1
    * @key p5/abs2b/z1
    * @key p5/abs2b/z2
    * @key p5/abs2b/z3 -/
def untersuchungErlaubt (o : Organ) (a : Anlass) : Bool := o.befugt && a != .keiner

/-- § 5 Abs 2a Satz 1 und Abs 2b: Darf die Atemluft mit dem Vortestgerät **überprüft** werden? Jederzeit, aber nur bei Personen, die gerade lenken, in
    Betrieb nehmen oder es versuchen, und bei Fahrlehrern, Begleitern und Ausbildnern.
    * @key p5/abs2a/satz1 -/
def vortestErlaubt (o : Organ) (a : Anlass) : Bool := o.befugt && (a == .lenktOderVersucht || a == .begleitetOderBildetAus)

/-- Wie der Vortest (Abs 2a) ausgegangen ist. -/
inductive Vortest where
  | unauffaellig
  | verdacht
  | verweigert
  deriving DecidableEq, Repr

/-- § 5 Abs 2a Satz 2: **Muss** nach dem Vortest mit dem Alkomaten untersucht werden? Bei Verdacht und bei Verweigerung. `false` heißt nur, dass Abs 2a es
    nicht vorschreibt; erlaubt bleibt die Untersuchung nach Abs 2.
    * @key p5/abs2a/satz2 -/
def alkomatNachVortestPflicht (v : Vortest) : Bool := v != .unauffaellig

/-- § 5 Abs 2 letzter Satz: Muss sich die Person der Untersuchung der Atemluft unterziehen? Wer von einem befugten Organ in einem der Fälle des Abs 2 oder
    2b dazu aufgefordert wird, muss. Für den Vortest sagt Abs 2a das nicht; seine Verweigerung führt zum Alkomaten.
    * @key p5/abs2/s1/satz2 -/
def mussAlkomattestDulden (o : Organ) (a : Anlass) (aufgefordert : Bool) : Bool := untersuchungErlaubt o a && aufgefordert

/-- Befund: Die Polizei darf ohne jeden Verdacht testen, solange jemand lenkt oder losfahren will. Wer nur früher gefahren ist, darf bei Verdacht zum
    Alkomaten gebeten werden, zum Vortest nicht. Ein Organ der Gemeinde braucht Schulung und Ermächtigung. -/
theorem alkoholkontrolle_beispiele :
    untersuchungErlaubt (.bundespolizei true) .lenktOderVersucht = true ∧ untersuchungErlaubt (.bundespolizei false) .lenktOderVersucht = false ∧
    untersuchungErlaubt (.anderesOrgan true false) .lenktOderVersucht = false ∧ untersuchungErlaubt (.anderesOrgan false true) .lenktOderVersucht = false ∧
    untersuchungErlaubt (.anderesOrgan true true) .lenktOderVersucht = true ∧ untersuchungErlaubt .amtsarzt .verdachtGelenkt = true ∧
    untersuchungErlaubt .amtsarzt .verhaltenAmUnfallsort = true ∧ untersuchungErlaubt .amtsarzt .keiner = false ∧
    untersuchungErlaubt .amtsarzt .begleitetOderBildetAus = true ∧
    vortestErlaubt .amtsarzt .lenktOderVersucht = true ∧ vortestErlaubt .amtsarzt .begleitetOderBildetAus = true ∧
    vortestErlaubt .amtsarzt .verdachtGelenkt = false ∧ vortestErlaubt .amtsarzt .verhaltenAmUnfallsort = false ∧
    vortestErlaubt (.bundespolizei false) .lenktOderVersucht = false := by
  decide

/-- Befund: Wer den Vortest verweigert, kommt zum Alkomaten, und den darf er nicht verweigern, auch nicht bei einem Verdacht nach der Fahrt. -/
theorem vortest_verweigert_fuehrt_zum_alkomaten :
    alkomatNachVortestPflicht .verweigert = true ∧ alkomatNachVortestPflicht .verdacht = true ∧ alkomatNachVortestPflicht .unauffaellig = false ∧
    mussAlkomattestDulden (.bundespolizei true) .lenktOderVersucht true = true ∧
    mussAlkomattestDulden (.bundespolizei true) .lenktOderVersucht false = false ∧
    mussAlkomattestDulden (.bundespolizei true) .verdachtGelenkt true = true ∧ mussAlkomattestDulden (.bundespolizei true) .keiner true = false := by
  decide

/-! ## Dienststelle, Arzt und Blutabnahme bei Alkohol (Abs 4 bis 8) -/

/-- § 5 Abs 4: Darf die Person zum Alkomaten auf die nächste Dienststelle gebracht werden? Nur, wenn ihre Atemluft untersucht werden soll und vermutet werden
    kann, dass sie durch Alkohol beeinträchtigt ist oder beim Lenken war.
    * @key p5/abs4 -/
def zurDienststelleBringen (untersuchungNachAbs2 : Bool) (vermutung : Wertung) : Wertung := und (ofBool untersuchungNachAbs2) vermutung

/-- Ergebnis der Untersuchung der Atemluft nach Abs 2. -/
inductive Atemtest where
  /-- Gültiges Messergebnis. -/
  | gemessen (m : Messung)
  /-- Aus Gründen in der Person nicht möglich (etwa Krankheit). -/
  | personNichtMoeglich
  /-- Aus anderen Gründen nicht zustande gekommen (etwa Gerät defekt). -/
  | andererGrund
  /-- Verweigert. -/
  | verweigert
  deriving DecidableEq, Repr

/-- § 5 Abs 5: Darf die Person zur klinischen Untersuchung zum Arzt gebracht werden? Es muss vermutet werden können, dass sie durch Alkohol beeinträchtigt
    ist, und der Alkomat muss einen Wert unter 0,4 mg/l (0,8 ‰) ergeben haben oder aus Gründen in der Person nicht möglich gewesen sein.
    * @key p5/abs5/satz1
    * @key p5/abs5/z1
    * @key p5/abs5/z2 -/
def zumArztKlinisch (t : Atemtest) (vermutung : Wertung) : Wertung :=
  match t with
  | .gemessen m => if erreicht m .nullKommaAcht then nein else vermutung
  | .personNichtMoeglich => vermutung
  | .andererGrund | .verweigert => nein

/-- § 5 Abs 4a: Darf die Person zur Blutabnahme zum Arzt gebracht werden? Der Alkomat war aus Gründen in der Person nicht möglich, und sie ist verdächtig,
    durch Alkohol beeinträchtigt zu sein.
    * @key p5/abs4a -/
def zurBlutabnahme (t : Atemtest) (verdacht : Wertung) : Wertung :=
  match t with
  | .personNichtMoeglich => verdacht
  | _ => nein

/-- § 5 Abs 6 (Verfassungsbestimmung): Muss die Person die Blutabnahme zur Bestimmung des Blutalkohols vornehmen lassen? Ja, wenn sie nach Abs 4a zum Arzt
    gebracht wurde.
    * @key p5/abs6/satz1 -/
def mussBlutabnahmeAlkoholDulden (t : Atemtest) (verdacht : Wertung) (gebracht : Bool) : Wertung := und (ofBool gebracht) (zurBlutabnahme t verdacht)

/-- § 5 Abs 5 letzter Satz: Muss sich die Person vom Arzt untersuchen lassen? Ja, wenn sie zur Feststellung des Grades der Beeinträchtigung zu ihm
    gebracht wurde (Abs 5). Die Ärzte müssen untersuchen.
    * @key p5/abs5/s1 -/
def mussKlinischeUntersuchungDulden (t : Atemtest) (vermutung : Wertung) (gebracht : Bool) : Wertung := und (ofBool gebracht) (zumArztKlinisch t vermutung)

/-- Befund: Mit 0,39 mg/l kann noch der Arzt prüfen, ob jemand beeinträchtigt ist; ab 0,40 mg/l ist das nicht mehr vorgesehen, weil die Beeinträchtigung
    feststeht. Zur Blutabnahme kommt es nur, wenn das Blasen aus Gründen in der Person nicht möglich war, nicht bei einer Verweigerung. -/
theorem arzt_und_blut_beispiele :
    zumArztKlinisch (.gemessen (.atemluft 39)) ja = ja ∧ zumArztKlinisch (.gemessen (.atemluft 40)) ja = nein ∧
    zumArztKlinisch (.gemessen (.atemluft 39)) nein = nein ∧ zumArztKlinisch (.gemessen (.atemluft 39)) offen = offen ∧
    zumArztKlinisch .personNichtMoeglich ja = ja ∧ zumArztKlinisch .verweigert ja = nein ∧ zumArztKlinisch .andererGrund ja = nein ∧
    zurBlutabnahme .personNichtMoeglich ja = ja ∧ zurBlutabnahme .personNichtMoeglich nein = nein ∧ zurBlutabnahme .verweigert ja = nein ∧
    zurBlutabnahme (.gemessen (.atemluft 39)) ja = nein ∧
    mussBlutabnahmeAlkoholDulden .personNichtMoeglich ja true = ja ∧ mussBlutabnahmeAlkoholDulden .personNichtMoeglich ja false = nein ∧
    mussKlinischeUntersuchungDulden .personNichtMoeglich ja true = ja ∧ mussKlinischeUntersuchungDulden .personNichtMoeglich ja false = nein ∧
    mussKlinischeUntersuchungDulden (.gemessen (.atemluft 39)) ja true = ja ∧
    zurDienststelleBringen true ja = ja ∧ zurDienststelleBringen false ja = nein ∧ zurDienststelleBringen true offen = offen := by
  decide

/-- Warum jemand beim diensthabenden Arzt einer öffentlichen Krankenanstalt ist. -/
inductive ImSpital where
  /-- Von der Polizei zur Bestimmung des Blutalkohols gebracht (Abs 8 Z 1). -/
  | gebrachtAlkohol
  /-- Die Person verlangt die Blutabnahme selbst und gibt an, ein Alkomattest habe eine Beeinträchtigung ergeben (Abs 8 Z 2). -/
  | verlangtSelbst (gibtAlkomatergebnisAn : Bool)
  /-- Von der Polizei gebracht, weil die Untersuchung nach Abs 9 eine Beeinträchtigung ergab, die auf Suchtgift schließen lässt. -/
  | gebrachtSuchtgift
  deriving DecidableEq, Repr

/-- § 5 Abs 8: Muss der Arzt des Spitals Blut abnehmen? Auch auf eigenen Wunsch des Betroffenen, wenn er angibt, dass der Alkomat eine Beeinträchtigung
    ergeben hat.
    * @key p5/abs8/satz1
    * @key p5/abs8/z1
    * @key p5/abs8/z2
    * @key p5/abs8/s1/satz2 -/
def spitalMussBlutAbnehmen : ImSpital → Bool
  | .gebrachtAlkohol => true
  | .verlangtSelbst gibtAn => gibtAn
  | .gebrachtSuchtgift => true

/-- Wer die Blutprobe zur Polizei bringt. -/
inductive Ueberbringer where
  | arzt
  | probandSelbst
  deriving DecidableEq, Repr

/-- § 5 Abs 8: Ist die Blutprobe auf dem vorgesehenen Weg übermittelt? Der Arzt übermittelt sie der nächsten Polizeidienststelle ohne unnötigen Aufschub
    (`ohneAufschub`, Wertung); der Betroffene darf sie nicht selbst hinbringen. Welche Folge ein Fehler für den Beweis hat, sagt Abs 8 nicht.
    * @key p5/abs8/s1/satz1
    * @key p5/abs8/s1/satz4 -/
def uebermittlungOrdnungsgemaess (u : Ueberbringer) (ohneAufschub : Wertung) : Wertung :=
  match u with
  | .arzt => ohneAufschub
  | .probandSelbst => nein

/-- Befund: Wer dem Alkomaten nicht traut, kann im öffentlichen Spital eine Blutabnahme verlangen; das Blut darf er nicht selbst zur Polizei tragen. -/
theorem blutabnahme_auf_wunsch :
    spitalMussBlutAbnehmen (.verlangtSelbst true) = true ∧ spitalMussBlutAbnehmen (.verlangtSelbst false) = false ∧
    spitalMussBlutAbnehmen .gebrachtAlkohol = true ∧ spitalMussBlutAbnehmen .gebrachtSuchtgift = true ∧
    uebermittlungOrdnungsgemaess .arzt ja = ja ∧ uebermittlungOrdnungsgemaess .arzt nein = nein ∧ uebermittlungOrdnungsgemaess .probandSelbst ja = nein := by
  decide

/-! ## Suchtgift (Abs 9 bis 12) -/

/-- Ergebnis des Speicheltests (Abs 9a). -/
inductive Speicheltest where
  | nichtGemacht
  | negativ
  | positiv
  | verweigert
  deriving DecidableEq, Repr

/-- § 5 Abs 9a Satz 1: Darf der Speichel überprüft werden? Nur geschulte **und** ermächtigte Organe (auch die der Bundespolizei; anders Abs 2) oder
    amtsärztliche; keine Vermutung einer Suchtgiftbeeinträchtigung nach Abs 9 (dann geht es gleich zum Arzt), aber die Vermutung, dass die Person nicht
    fahrtauglich ist oder war (`verfassungZweifelhaft`). `personInAbs2` : eine der in Abs 2 und 2b genannten Personen.
    * @key p5/abs9a/satz1 -/
def speicheltestErlaubt (amtsarzt geschultUndErmaechtigt personInAbs2 : Bool) (vermutungSuchtgift verfassungZweifelhaft : Wertung) : Wertung :=
  if !(amtsarzt || geschultUndErmaechtigt) || !personInAbs2 then nein else und (nicht vermutungSuchtgift) verfassungZweifelhaft

/-- § 5 Abs 9 Satz 1 und Abs 9a Satz 3 und 4: Darf (und nach einem Speicheltest: muss) die Person wegen Suchtgifts zum Arzt gebracht werden? Bei einer
    Vermutung nach Abs 9; nach einem positiven oder verweigerten Speicheltest gilt die Beeinträchtigung als vermutet; nach einem negativen Test nicht. Besteht schon eine
    Vermutung nach Abs 9, darf kein Speicheltest gemacht werden (`speicheltestErlaubt`); ein negativer Test neben einer solchen Vermutung kommt daher nicht vor.
    * @key p5/abs9/satz1
    * @key p5/abs9a/satz3
    * @key p5/abs9a/satz4 -/
def zumArztSuchtgift (s : Speicheltest) (vermutungSuchtgift : Wertung) : Wertung :=
  match s with
  | .nichtGemacht => vermutungSuchtgift
  | .positiv | .verweigert => ja
  | .negativ => nein

/-- § 5 Abs 9 Satz 1 zweiter Halbsatz: Muss sich die Person vom Arzt auf Suchtgift untersuchen lassen? Ja, wenn sie nach Abs 9 zu ihm gebracht wurde.
    * @key p5/abs9/satz1 -/
def mussUntersuchungSuchtgiftDulden (s : Speicheltest) (vermutungSuchtgift : Wertung) (gebracht : Bool) : Wertung :=
  und (ofBool gebracht) (zumArztSuchtgift s vermutungSuchtgift)

/-- § 5 Abs 10 (Verfassungsbestimmung): Muss die Blutabnahme wegen Suchtgifts geduldet werden? Nur, wer nach Abs 9 zum Arzt gebracht wurde und bei wem der
    Arzt **vorher** eine Beeinträchtigung festgestellt hat, die auf Suchtgift schließen lässt.
    * @key p5/abs10/satz1
    * @key p5/abs10/satz2 -/
def mussBlutabnahmeSuchtgiftDulden (nachAbs9Gebracht : Bool) (arztStelltFest : Wertung) : Wertung := und (ofBool nachAbs9Gebracht) arztStelltFest

/-- Befund: Ein positiver oder verweigerter Speicheltest führt zum Arzt, ein negativer nicht. Besteht schon eine Vermutung, gibt es keinen Speicheltest. Wer deshalb
    zum Arzt gebracht wird, muss sich untersuchen lassen. -/
theorem speicheltest_beispiele :
    speicheltestErlaubt false true true nein ja = ja ∧ speicheltestErlaubt true false true nein ja = ja ∧
    speicheltestErlaubt false false true nein ja = nein ∧ speicheltestErlaubt false true false nein ja = nein ∧
    speicheltestErlaubt false true true ja ja = nein ∧ speicheltestErlaubt false true true nein nein = nein ∧
    zumArztSuchtgift .positiv nein = ja ∧ zumArztSuchtgift .verweigert nein = ja ∧ zumArztSuchtgift .negativ nein = nein ∧
    zumArztSuchtgift .nichtGemacht ja = ja ∧ zumArztSuchtgift .nichtGemacht nein = nein ∧
    mussUntersuchungSuchtgiftDulden .nichtGemacht ja true = ja ∧ mussUntersuchungSuchtgiftDulden .positiv nein true = ja ∧
    mussUntersuchungSuchtgiftDulden .nichtGemacht ja false = nein ∧ mussUntersuchungSuchtgiftDulden .negativ nein true = nein ∧
    mussUntersuchungSuchtgiftDulden .nichtGemacht offen true = offen := by
  decide

/-- Befund: Zur Duldung einer Blutabnahme verpflichten nur zwei Wege: Alkohol, wenn der Alkomat aus Gründen in der Person nicht möglich war, und Suchtgift,
    nachdem der Arzt eine passende Beeinträchtigung festgestellt hat. -/
theorem blutabnahme_nur_ueber_abs4a_oder_abs10 (t : Atemtest) (v : Wertung) (g : Bool) :
    (mussBlutabnahmeAlkoholDulden t v g = ja → t = .personNichtMoeglich ∧ v = ja ∧ g = true) ∧
    (mussBlutabnahmeSuchtgiftDulden g v = ja → g = true ∧ v = ja) := by
  cases t <;> cases v <;> cases g <;> simp [mussBlutabnahmeAlkoholDulden, mussBlutabnahmeSuchtgiftDulden, zurBlutabnahme, und, ofBool]

/-- § 5 Abs 12: Wem wird der Verdacht des Suchtgiftmissbrauchs aus der Verkehrskontrolle mitgeteilt? -/
inductive Mitteilung where
  /-- An die Bezirksverwaltungsbehörde als Gesundheitsbehörde am Hauptwohnsitz, an Stelle einer Strafanzeige. -/
  | gesundheitsbehoerdeStattAnzeige
  | keine
  deriving DecidableEq, Repr

/-- § 5 Abs 12: Ergibt die ärztliche Untersuchung nach Abs 9 oder die Blutprobe, dass die Person Suchtgift missbraucht, geht statt einer Strafanzeige nach dem
    Suchtmittelgesetz eine Mitteilung an die Gesundheitsbehörde. Das betrifft nur die Anzeige nach dem Suchtmittelgesetz, nicht die Strafe nach § 99.
    * @key p5/abs12/satz1
    * @key p5/abs12/z1
    * @key p5/abs12/z2
    * @key p5/abs12/s1 -/
def mitteilungAbs12 (nachAbs9Gebracht missbrauchAnzunehmen : Bool) : Mitteilung :=
  if nachAbs9Gebracht && missbrauchAnzunehmen then .gesundheitsbehoerdeStattAnzeige else .keine

/-! ## Kosten (§ 5a) -/

/-- § 5a Abs 2: Trägt der Untersuchte die Kosten der Untersuchung? Nur, wenn sie eine Beeinträchtigung durch Alkohol oder Suchtgift ergeben hat
    (`festgestellt`) und eine der Untersuchungen war, die Abs 2 nennt: nach § 5 Abs 2, 4a, 5, 6 oder 8 Z 2 (`abs2NenntUntersuchung`). `false` heißt nur, dass § 5a Abs 2 sie ihm nicht auferlegt.
    * @key p5a/abs2/satz1
    * @key p5a/abs2/satz2 -/
def kostenTraegtUntersuchter (abs2NenntUntersuchung festgestellt : Bool) : Bool := abs2NenntUntersuchung && festgestellt

/-- Befund: Wer nüchtern war, zahlt die Untersuchung nicht nach § 5a. Der Missbrauch von Suchtgift geht an die Gesundheitsbehörde statt zur Anzeige. -/
theorem kosten_und_mitteilung :
    kostenTraegtUntersuchter true true = true ∧ kostenTraegtUntersuchter true false = false ∧ kostenTraegtUntersuchter false true = false ∧
    mitteilungAbs12 true true = .gesundheitsbehoerdeStattAnzeige ∧ mitteilungAbs12 true false = .keine ∧ mitteilungAbs12 false true = .keine := by
  decide

/-! ## Weiterfahrt verhindern (§ 5b) -/

/-- Auf wen § 5b abstellt: den, der fahren will (Abs 1), oder seinen Fahrlehrer, Begleiter oder Ausbildner (Abs 2). Die Schwellen sind gleich. -/
structure Zustand where
  /-- „offenbar in einem durch Alkohol oder Suchtgift beeinträchtigten Zustand“. -/
  offenbarBeeintraechtigt : Wertung
  /-- Messwert, falls gemessen wurde. -/
  messung : Option Messung
  deriving DecidableEq, Repr

/-- § 5b Abs 1 Satz 1 und Abs 2 Satz 1: Darf die Polizei die Fahrt verhindern? Ab 0,5 ‰ oder 0,25 mg/l oder bei offenbarer Beeinträchtigung. Das gilt für
    jedes Fahrzeug, auch das Fahrrad, und beim Fahrschüler auch wegen des Zustands des Fahrlehrers oder Begleiters.
    * @key p5b/abs1/satz1
    * @key p5b/abs2/satz1 -/
def fahrtVerhindern (z : Zustand) : Wertung :=
  oder z.offenbarBeeintraechtigt (ofBool (match z.messung with | some m => erreicht m .nullKommaFuenf | none => false))

/-- § 5b Abs 1 Satz 2 und Abs 2 Satz 2: Sind Zwangsmaßnahmen (Schlüssel abnehmen, Fahrzeug absperren oder einstellen, technische Sperre) anzuwenden? Nur
    soweit sie erforderlich sind.
    * @key p5b/abs1/satz2
    * @key p5b/abs2/satz2 -/
def zwangsmassnahme (z : Zustand) (erforderlich : Wertung) : Wertung := und (fahrtVerhindern z) erforderlich

/-- § 5b Abs 1 Satz 3 und Abs 2 Satz 3: Sind die Zwangsmaßnahmen unverzüglich aufzuheben? Wenn die Beeinträchtigung vorbei ist **und** kein nötiger
    Führerschein abgenommen ist, oder wenn eine andere Person ohne Hinderungsgründe fahren will (Abs 2: fahren oder die Aufgabe des Begleiters übernehmen
    will). `beeintraechtigungVorbei` ist der Zustand jener Person, auf die der jeweilige Absatz abstellt.
    * @key p5b/abs1/satz3
    * @key p5b/abs2/satz3 -/
def aufzuheben (beeintraechtigungVorbei : Wertung) (noetigerFuehrerscheinAbgenommen : Bool) (geeigneterErsatz : Wertung) : Wertung :=
  oder (und beeintraechtigungVorbei (ofBool (!noetigerFuehrerscheinAbgenommen))) geeigneterErsatz

/-- Befund (Grenze beidseitig): Mit 0,49 ‰ darf die Polizei nur bei offenbarer Beeinträchtigung an der Fahrt hindern, ab 0,50 ‰ immer; in der Atemluft
    liegt die Grenze bei 0,25 mg/l. Auch der Radfahrer kann so aufgehalten werden, obwohl er erst ab 0,8 ‰ jedenfalls strafbar ist. -/
theorem zwangsmassnahme_grenze :
    fahrtVerhindern ⟨nein, some (.blut 49)⟩ = nein ∧ fahrtVerhindern ⟨nein, some (.blut 50)⟩ = ja ∧
    fahrtVerhindern ⟨nein, some (.atemluft 24)⟩ = nein ∧ fahrtVerhindern ⟨nein, some (.atemluft 25)⟩ = ja ∧
    fahrtVerhindern ⟨ja, none⟩ = ja ∧ fahrtVerhindern ⟨nein, none⟩ = nein ∧ fahrtVerhindern ⟨offen, some (.blut 20)⟩ = offen ∧
    zwangsmassnahme ⟨ja, none⟩ nein = nein ∧ zwangsmassnahme ⟨ja, none⟩ ja = ja ∧ zwangsmassnahme ⟨nein, none⟩ ja = nein ∧
    StVO.Alkohol.stufe { fahrzeug := .sonstigesFahrzeug } (.blut 50) = .keinVerstoss := by
  decide

/-- Befund: Den Autoschlüssel gibt es zurück, sobald eine geeignete andere Person fahren will, auch wenn der Betroffene noch betrunken ist. Ist er wieder
    nüchtern, aber der Führerschein abgenommen, reicht das für ein Auto nicht. -/
theorem schluessel_zurueck :
    aufzuheben nein true ja = ja ∧ aufzuheben ja false nein = ja ∧ aufzuheben ja true nein = nein ∧ aufzuheben nein false nein = nein ∧
    aufzuheben offen false nein = offen := by
  decide

end AustrianLawLean.StVO.AlkoholKontrolle

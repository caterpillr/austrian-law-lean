import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Uebergang11

/-!
# Gewerbeordnung: Wann die Gewerbeberechtigung endet, Zurücklegung, Urteil und Neueinstufung (§§ 85, 86, 90, 96 GewO 1994)

Eine Gewerbeberechtigung endet aus zwölf Gründen, und jeder hat seinen eigenen Zeitpunkt: manche von selbst (Tod, Untergang, Zeitablauf, bestimmte Ausschlussgründe), manche erst durch eine Entscheidung
der Behörde (‚Entziehung‘, also Wegnahme durch Bescheid). Wer sein Gewerbe freiwillig aufgibt, zeigt die ‚Zurücklegung‘ an.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 85 (`NOR40140947`), § 86 (`NOR40120002`), § 90 (`NOR12082353`), § 96 (`NOR40032603`). § 85 seit 14. September 2012, § 86 seit 1. August 2010, § 96
seit 1. August 2002, § 90 seit 19. März 1994. §§ 90 und 96 sind zitiert, aber nicht gerechnet. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 85 GewO 1994:**
  * § 85 Satz 1: „Die Gewerbeberechtigung endigt:“
  * § 85 Z 1: „mit dem Tod der natürlichen Person, im Falle von Fortbetrieben (§§ 41 bis 45) erst mit der Endigung des Fortbetriebsrechtes;“
  * § 85 Z 2: „mit Eintritt des Ausschlussgrundes gemäß § 13 Abs. 3 oder § 13 Abs. 5 erster Satz oder“
  * § 85 Z 3: „mit dem Untergang der juristischen Person (§ 11 Abs. 1);“
  * § 85 Z 4: „nach Maßgabe des § 11 Abs. 2 mit der Auflösung der eingetragenen Personengesellschaft, wenn keine Liquidation stattfindet, sonst im Zeitpunkt der Beendigung der Liquidation;“
  * § 85 Z 5: „mit Ablauf von sechs Monaten nach dem Ausscheiden des letzten Mitgesellschafters aus einer eingetragenen Personengesellschaft, wenn der verbleibende Gesellschafter die Anzeige gemäß § 11 Abs. 3 unterlassen hat oder im Fall des § 11 Abs. 5 letzter Satz kein Geschäftsführer innerhalb dieser Frist bestellt wurde;“
  * § 85 Z 6: „nach Ablauf von sechs Monaten nach der Eintragung eines der im § 11 Abs. 4 angeführten rechtserheblichen Umstände in das Firmenbuch, wenn der Nachfolgeunternehmer (Rechtsnachfolger) die Anzeige gemäß § 11 Abs. 5 unterlassen oder im Fall des § 11 Abs. 5 letzter Satz kein Geschäftsführer innerhalb dieser Frist bestellt wurde;“
  * § 85 Z 7: „mit der Zurücklegung der Gewerbeberechtigung, im Falle von Fortbetrieben gemäß § 41 Abs. 1 Z 1 bis 3 mit der Zurücklegung des Fortbetriebsrechtes;“
  * § 85 Z 8: „mit der Entziehung der Gewerbeberechtigung durch die Behörde (§§ 87, 88 und 91);“
  * § 85 Z 9: „durch das Urteil eines Gerichtes (§ 90);“
  * § 85 Z 10: „mit der Untersagung der Ausübung des in der Form eines Industriebetriebes angemeldeten Gewerbes (§ 347 Abs. 1);“
  * § 85 Z 11: „mit der Nichtigerklärung eines Bescheides (§ 363 Abs. 1) oder in den sonst gesetzlich vorgesehen Fällen;“
  * § 85 Z 12: „mit Zeitablauf oder mit Eintritt einer auflösenden Bedingung.“
* **§ 86 GewO 1994:**
  * § 86 Abs 1: „Die Zurücklegung einer Gewerbeberechtigung wird mit dem Tage wirksam, an dem die Anzeige über die Zurücklegung bei der Behörde (§ 345 Abs. 1) einlangt, sofern nicht der Gewerbeinhaber die Zurücklegung für einen späteren Tag anzeigt oder an den Eintritt einer Bedingung bindet.“
  * § 86 Abs 2 Satz 1: „Die Anzeige ist nach dem Zeitpunkt ihres Einlangens bei der Behörde unwiderruflich.“
  * § 86 Abs 2 Satz 2: „Ist die Anzeige unter der Bedingung abgegeben worden, daß eine bestimmte Person eine gleiche Gewerbeberechtigung erlangt, so ist die Anzeige hinfällig, wenn diese Person die Gewerbeanmeldung zurückzieht, wenn sie stirbt oder untergeht oder wenn rechtskräftig entschieden wird, daß diese Person die Gewerbeberechtigung nicht erlangt.“
  * § 86 Abs 2 Satz 3: „In den Fällen des § 11 Abs. 4 hat die Zurücklegung der Gewerbeberechtigung durch den bisherigen Gewerbeinhaber keinen Einfluß auf die Gewerbeberechtigung des Nachfolgeunternehmers (Rechtsnachfolgers).“
  * § 86 Abs 3: „Die Anzeige über die Zurücklegung der Gewerbeberechtigung durch den Gewerbeinhaber berührt nicht das etwaige Fortbetriebsrecht der Insolvenzmasse, des Zwangsverwalters oder des Zwangspächters.“
* **§ 90 GewO 1994:**
  * § 90 Abs 1 Satz 1: „Wenn der Gewerbeinhaber durch Urteil eines Gerichtes des Gewerbes verlustig erklärt wurde, so hat die Behörde (§ 361) mit Bescheid festzustellen, daß die Gewerbeberechtigung auf Grund dieses Urteiles erloschen ist.“
  * § 90 Abs 1 Satz 2: „Eine entsprechende Feststellung hat die Behörde auch dann zu treffen, wenn das gerichtliche Urteil den Gewerbeinhaber für eine bestimmte Zeit des Gewerbes verlustig erklärt hat.“
  * § 90 Abs 2: „Die in bundesrechtlichen Vorschriften vorgesehene Entziehung von Berechtigungen wird durch die Bestimmungen dieses Bundesgesetzes nicht berührt.“
* **§ 96 GewO 1994:**
  * § 96: „Durch die Neueinstufung einer Tätigkeit als reglementiertes Gewerbe wird der Berechtigungsumfang anderer reglementierter Gewerbe, von deren Berechtigungsumfang diese Tätigkeit auch schon bis zum In-Kraft-Treten der Neueinstufung umfasst war, nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Zurücklegung ist unwiderruflich.** VwGH Ro 2014/04/0045 (ECLI:AT:VWGH:2016:RO2014040045.J02): Die Gewerbeberechtigung endet mit der Zurücklegung; die Anzeige kann nicht zurückgenommen werden.
* **Wirkung mit dem Einlangen.** VwGH 2011/04/0186 (ECLI:AT:VWGH:2013:2011040186.X03); eine Zurücklegung nur eines Teils ist möglich (ECLI:AT:VWGH:2013:2011040186.X02).

## Befunde

* **Bei manchen Ausschlussgründen endet die Berechtigung von selbst, bei anderen erst durch Entziehung (`von_selbst_oder_entziehung`, `ausschlussgrund_endet_mit_eintritt`).** § 85 Z 2 nennt nur § 13 Abs 3 und den ersten Satz des § 13 Abs 5.
* **Stirbt der Inhaber und wird der Betrieb fortgeführt, endet die Berechtigung erst mit dem Ende des Fortbetriebsrechts (`tod_mit_fortbetrieb`).**
* **Bei Umgründung und beim letzten Gesellschafter gilt dieselbe Antwort wie bei der Frage, ob die Berechtigung übergeht (`sechs_monate_wie_uebergang`).**
* **Wer die Zurücklegung an die Bedingung knüpft, dass eine bestimmte Person die gleiche Berechtigung erhält, ist frei, wenn diese Person die Anmeldung zurückzieht, stirbt, untergeht oder rechtskräftig abgewiesen wird
  (`bedingung_hinfaellig`).**
* **Die Zurücklegung beeinflusst weder die Berechtigung des Nachfolgeunternehmers noch das Fortbetriebsrecht der Insolvenzmasse, des Zwangsverwalters oder Zwangspächters (`zuruecklegung_wirkt_nicht_auf_andere`).**

## Annahmen

* Am Tag des Ereignisses selbst ist offen, ob die Berechtigung noch besteht; das Gesetz nennt keine Uhrzeit. Gleiches gilt am Tag, an dem die Zurücklegung einlangt, für den Widerruf.
* Eine Anzeige, die für einen früheren Tag zurückgelegt werden soll, wirkt mit dem Einlangen (Lesart): § 86 Abs 1 erlaubt nur einen späteren Tag oder eine Bedingung.
* Welches Gesetz heute noch einen Verlust des Gewerbes durch Urteil vorsieht, ist nicht abgefragt. § 90 sagt nur, was die Behörde dann tut.

## Nicht modelliert

* @nicht-modelliert 10007517/p85/t1/satz1: Einleitungssatz; die Gründe stehen in den Ziffern.
* @nicht-modelliert 10007517/p90/abs1/satz1: Die Feststellung folgt aus jedem Urteil, das das Gewerbe nimmt; einzige Eingabe ist das Urteil selbst. Das Ende rechnet `standNachEreignisgrund` (§ 85 Z 9).
* @nicht-modelliert 10007517/p90/abs1/satz2: Auch das befristete Urteil; die Befristung ändert nichts, die Folge ist dieselbe wie in Satz 1.
* @nicht-modelliert 10007517/p96/t1: Ob die Tätigkeit schon vor der Neueinstufung vom Umfang umfasst war, ist genau die Frage, die der Satz beantwortet; sie ist aus den Gewerbewortlauten zu prüfen, nicht zu rechnen.
* @nicht-modelliert 10007517/p90/abs2: Vorbehalt für andere Bundesgesetze ohne eigene Rechtsfolge.

Die §§ 347 Abs 1 und 363 Abs 1 (Pakete 8 und 9) sind hier Eingabe und nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85, 86, 90, 96 GewO 1994 | `von_selbst_oder_entziehung`, `tod_mit_fortbetrieb`, `sechs_monate_wie_uebergang`, `bedingung_hinfaellig`, `zuruecklegung_wirkt_nicht_auf_andere`, `spaeterer_zeitpunkt_zaehlt`

namespace AustrianLawLean.GewO.Endigung85

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Voraussetzungen8 (Rechtsform)
open AustrianLawLean.GewO.Uebergang11 (Stand11 Folge11 Folgedaten11 Uebergang11Fall Abwicklung11 nachEreignis standJuristischePerson standPersonengesellschaft letzterGesellschafter nachfolger11)

/-- Beginn der gelesenen Fassung des § 85. -/
def fassung85 : Datum := ⟨2012, 9, 14⟩
/-- Beginn der gelesenen Fassung des § 86. -/
def fassung86 : Datum := ⟨2010, 8, 1⟩

/-! ## § 85 Z 2: welcher Ausschlussgrund von selbst wirkt -/

/-- Die Absätze des § 13, die wegen Vermögensverfalls oder Ähnlichem ausschließen. -/
inductive Finanzgrund where
  /-- § 13 Abs 3. -/
  | abs3
  /-- § 13 Abs 4. -/
  | abs4
  /-- § 13 Abs 5 erster Satz. -/
  | abs5Satz1
  /-- § 13 Abs 5 zweiter Satz. -/
  | abs5Satz2
  deriving DecidableEq, Repr

/-- Wie der Grund wirkt. -/
inductive Wirkweise where
  /-- Die Berechtigung endigt von selbst (§ 85 Z 2). -/
  | endetVonSelbst
  /-- Es braucht die Entziehung nach § 87 Abs 1 Z 2. -/
  | entziehungNoetig
  deriving DecidableEq, Repr

/-- **§ 85 Z 2:** Nur § 13 Abs 3 und Abs 5 erster Satz beenden die Berechtigung von selbst; § 13 Abs 4 und Abs 5 zweiter Satz brauchen die Entziehung nach § 87 Abs 1 Z 2.
    * @key 10007517/p85/z2 -/
def finanzgrundWirkung (tag : Datum) (g : Finanzgrund) : Option Wirkweise :=
  seit fassung85 tag (match g with
    | .abs3 | .abs5Satz1 => .endetVonSelbst
    | .abs4 | .abs5Satz2 => .entziehungNoetig)

/-- **§ 85 Z 2:** Der Stand am Tag `tag`, wenn der Ausschlussgrund am Tag `eintritt` eingetreten ist: bei § 13 Abs 3 und Abs 5 erster Satz endet die Berechtigung mit dem Eintritt, bei den anderen besteht sie insoweit fort.
    * @key 10007517/p85/z2 -/
def standNachAusschluss (tag eintritt : Datum) (g : Finanzgrund) : Option Stand11 :=
  seit fassung85 tag (match g with
    | .abs3 | .abs5Satz1 => nachEreignis tag eintritt
    | .abs4 | .abs5Satz2 => .besteht)

/-! ## § 85: die übrigen Gründe mit ihrem Zeitpunkt -/

/-- Tod der natürlichen Person (Z 1) und gegebenenfalls das Fortbetriebsrecht. -/
structure Todesfall where
  tod : Datum
  /-- Es besteht ein Fortbetrieb nach den §§ 41 bis 45. -/
  fortbetrieb : Bool
  /-- Ende des Fortbetriebsrechts, wenn es schon feststeht. -/
  endeFortbetrieb : Option Datum
  deriving DecidableEq, Repr

/-- **§ 85 Z 1:** Mit dem Tod, bei Fortbetrieb erst mit dem Ende des Fortbetriebsrechts.
    * @key 10007517/p85/z1 -/
def standNachTod (tag : Datum) (f : Todesfall) : Option Stand11 :=
  seit fassung85 tag (
    if !f.fortbetrieb then nachEreignis tag f.tod
    else match f.endeFortbetrieb with
      | none => .besteht
      | some e => nachEreignis tag e)

/-- **§ 85 Z 8 bis 12:** Entziehung (§§ 87, 88, 91), Urteil (§ 90), Untersagung des Industriebetriebs (§ 347 Abs 1), Nichtigerklärung (§ 363 Abs 1) und sonstige gesetzliche Fälle, Zeitablauf und auflösende
    Bedingung beenden die Berechtigung alle mit ihrem Eintritt. Ist das Ereignis noch nicht eingetreten (`none`), besteht sie insoweit.
    * @key 10007517/p85/z8
    * @key 10007517/p85/z9
    * @key 10007517/p85/z10
    * @key 10007517/p85/z11
    * @key 10007517/p85/z12 -/
def standNachEreignisgrund (tag : Datum) (ereignis : Option Datum) : Option Stand11 :=
  seit fassung85 tag (match ereignis with
    | none => .besteht
    | some e => nachEreignis tag e)

/-- **§ 85 Z 3 und 4:** Die juristische Person endet mit dem Untergang, die eingetragene Personengesellschaft mit der Auflösung oder dem Ende der Liquidation; wie § 11 Abs 1 und 2.
    * @key 10007517/p85/z3 -/
def standUntergang (tag : Datum) (form : Rechtsform) (untergang : Option Datum) : Option Stand11 :=
  seit fassung85 tag () |>.bind (fun _ => standJuristischePerson tag form untergang)

/-- **§ 85 Z 4:** Wie § 11 Abs 2: ohne Liquidation mit der Auflösung, sonst mit dem Ende der Liquidation.
    * @key 10007517/p85/z4 -/
def standAufloesung (tag : Datum) (form : Rechtsform) (aufgeloest : Option Datum) (abwicklung : Abwicklung11) : Option Stand11 :=
  seit fassung85 tag () |>.bind (fun _ => standPersonengesellschaft tag form aufgeloest abwicklung)

/-- **§ 85 Z 5:** Sechs Monate nach dem Ausscheiden des letzten Mitgesellschafters, wenn Anzeige oder Geschäftsführer fehlen. Dieselbe Rechnung wie § 11 Abs 3.
    * @key 10007517/p85/z5 -/
def standNachAusscheiden (tag ausscheiden : Datum) (f : Folgedaten11) : Option Folge11 :=
  seit fassung85 tag () |>.bind (fun _ => letzterGesellschafter tag ausscheiden f)

/-- **§ 85 Z 6:** Sechs Monate nach der Eintragung der Umgründung, wenn der Nachfolger die Anzeige unterlässt oder der Geschäftsführer fehlt. Dieselbe Rechnung wie § 11 Abs 5.
    * @key 10007517/p85/z6 -/
def standNachUmgruendung (tag : Datum) (f : Uebergang11Fall) : Option Folge11 :=
  seit fassung85 tag () |>.bind (fun _ => nachfolger11 tag f)

/-! ## §§ 85 Z 7 und 86: Zurücklegung -/

/-- Die Zurücklegung und was mit ihr verbunden ist. -/
structure Zuruecklegung where
  einlangen : Datum
  /-- Ein für die Wirkung angegebener Tag (§ 86 Abs 1). -/
  spaetererTag : Option Datum
  /-- Gebunden an eine Bedingung: Tag ihres Eintritts (`none`: nicht eingetreten). -/
  bedingung : Option (Option Datum)
  deriving DecidableEq, Repr

/-- Wann die Zurücklegung wirkt. -/
inductive Wirkung86 where
  | am (tag : Datum)
  /-- Die Bedingung ist noch nicht eingetreten. -/
  | bedingungAusstehend
  deriving DecidableEq, Repr

/-- **§ 86 Abs 1:** Die Zurücklegung wirkt mit dem Einlangen, mit einem angezeigten späteren Tag oder mit dem Eintritt der Bedingung; ist beides angegeben, mit dem späteren der beiden Zeitpunkte. Ein früherer Tag
    ändert nichts.
    * @key 10007517/p86/abs1 -/
def wirksamAm (tag : Datum) (z : Zuruecklegung) : Option Wirkung86 :=
  seit fassung86 tag (
    let frueh := match z.spaetererTag with
      | some t => if Datum.lt z.einlangen t then t else z.einlangen
      | none => z.einlangen
    match z.bedingung with
    | some none => .bedingungAusstehend
    | some (some e) => .am (if Datum.lt frueh e then e else frueh)
    | none => .am frueh)

/-- **§ 85 Z 7:** Die Berechtigung endigt mit der Zurücklegung; bei Fortbetrieb nach § 41 Abs 1 Z 1 bis 3 ist es die Zurücklegung des Fortbetriebsrechts, mit demselben Zeitpunkt.
    * @key 10007517/p85/z7 -/
def standNachZuruecklegung (tag : Datum) (z : Zuruecklegung) : Option Stand11 :=
  seit fassung85 tag () |>.bind (fun _ => (wirksamAm tag z).map (fun w => match w with
    | .bedingungAusstehend => .besteht
    | .am t => nachEreignis tag t))

/-- **§ 86 Abs 2 Satz 1:** Nach dem Einlangen ist die Anzeige unwiderruflich. Am Tag des Einlangens ist es offen; vorher regelt der Satz nichts.
    * @key 10007517/p86/abs2/satz1 -/
def widerrufbar (tag einlangen : Datum) : Option (Aussage Wertung) :=
  seit fassung86 tag (
    if Datum.lt einlangen tag then .gilt .nein else if tag = einlangen then .gilt .offen else .nichtGeregelt)

/-- Was aus der Person wird, deren Berechtigung die Bedingung ist. -/
inductive Schicksal86 where
  | ziehtAnmeldungZurueck
  | stirbtOderGehtUnter
  | rechtskraeftigAbgewiesen
  | erlangtBerechtigung
  | ausstehend
  deriving DecidableEq, Repr

/-- **§ 86 Abs 2 Satz 2:** Die an die Berechtigung einer bestimmten Person gebundene Anzeige wird hinfällig, wenn diese Person zurückzieht, stirbt, untergeht oder rechtskräftig abgewiesen wird.
    * @key 10007517/p86/abs2/satz2 -/
def anzeigeHinfaellig (tag : Datum) (s : Schicksal86) : Option Bool :=
  seit fassung86 tag (match s with
    | .ziehtAnmeldungZurueck | .stirbtOderGehtUnter | .rechtskraeftigAbgewiesen => true
    | .erlangtBerechtigung | .ausstehend => false)

/-- Wessen Rechte die Zurücklegung des bisherigen Inhabers berühren könnte. -/
inductive Betroffen where
  /-- Die Berechtigung des Nachfolgeunternehmers in den Fällen des § 11 Abs 4. -/
  | nachfolger
  /-- Das Fortbetriebsrecht der Insolvenzmasse, des Zwangsverwalters oder des Zwangspächters. -/
  | fortbetriebInsolvenzOderZwang
  /-- Ein anderes Recht. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 86 Abs 2 Satz 3 und Abs 3:** Die Zurücklegung durch den Inhaber hat keinen Einfluss auf den Nachfolger (§ 11 Abs 4) und berührt das Fortbetriebsrecht der Masse, des Verwalters und Pächters nicht.
    Für andere Rechte sagen diese Sätze nichts.
    * @key 10007517/p86/abs2/satz3
    * @key 10007517/p86/abs3 -/
def zuruecklegungBeruehrt (tag : Datum) (b : Betroffen) : Option (Aussage Wertung) :=
  seit fassung86 tag (match b with
    | .nachfolger | .fortbetriebInsolvenzOderZwang => .gilt .nein
    | .sonst => .nichtGeregelt)

/-! ## Sätze -/

/-- § 85 Z 2 und § 87 Abs 1 Z 2: nur § 13 Abs 3 und Abs 5 erster Satz wirken von selbst. -/
theorem von_selbst_oder_entziehung :
    finanzgrundWirkung ⟨2026, 1, 1⟩ .abs3 = some .endetVonSelbst ∧ finanzgrundWirkung ⟨2026, 1, 1⟩ .abs5Satz1 = some .endetVonSelbst ∧
    finanzgrundWirkung ⟨2026, 1, 1⟩ .abs4 = some .entziehungNoetig ∧ finanzgrundWirkung ⟨2026, 1, 1⟩ .abs5Satz2 = some .entziehungNoetig ∧
    finanzgrundWirkung ⟨2012, 9, 14⟩ .abs3 = some .endetVonSelbst ∧ finanzgrundWirkung ⟨2012, 9, 13⟩ .abs3 = none := by decide

/-- § 85 Z 2: mit dem Eintritt; am Tag selbst offen, davor besteht sie; bei den anderen Gründen endet sie nicht von selbst. -/
theorem ausschlussgrund_endet_mit_eintritt :
    standNachAusschluss ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ .abs3 = some .besteht ∧ standNachAusschluss ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ .abs3 = some .offen ∧
    standNachAusschluss ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ .abs5Satz1 = some .beendet ∧ standNachAusschluss ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ .abs4 = some .besteht ∧
    standNachAusschluss ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ .abs5Satz2 = some .besteht ∧ standNachAusschluss ⟨2012, 9, 13⟩ ⟨2012, 1, 1⟩ .abs3 = none := by decide

/-- § 85 Z 1: ohne Fortbetrieb endet die Berechtigung mit dem Tod, mit Fortbetrieb erst mit dessen Ende. -/
theorem tod_mit_fortbetrieb :
    standNachTod ⟨2026, 3, 2⟩ ⟨⟨2026, 3, 1⟩, false, none⟩ = some .beendet ∧
    standNachTod ⟨2026, 3, 2⟩ ⟨⟨2026, 3, 1⟩, true, none⟩ = some .besteht ∧
    standNachTod ⟨2026, 3, 2⟩ ⟨⟨2026, 3, 1⟩, true, some ⟨2027, 1, 1⟩⟩ = some .besteht ∧
    standNachTod ⟨2027, 1, 2⟩ ⟨⟨2026, 3, 1⟩, true, some ⟨2027, 1, 1⟩⟩ = some .beendet ∧
    standNachTod ⟨2026, 3, 1⟩ ⟨⟨2026, 3, 1⟩, false, none⟩ = some .offen ∧
    standNachTod ⟨2012, 9, 13⟩ ⟨⟨2012, 1, 1⟩, false, none⟩ = none := by decide

/-- § 85 Z 8 bis 12: mit dem Ereignis, davor besteht die Berechtigung. -/
theorem ereignisgruende :
    standNachEreignisgrund ⟨2026, 5, 31⟩ (some ⟨2026, 6, 1⟩) = some .besteht ∧
    standNachEreignisgrund ⟨2026, 6, 1⟩ (some ⟨2026, 6, 1⟩) = some .offen ∧
    standNachEreignisgrund ⟨2026, 6, 2⟩ (some ⟨2026, 6, 1⟩) = some .beendet ∧
    standNachEreignisgrund ⟨2026, 6, 2⟩ none = some .besteht := by decide

/-- § 85 Z 3 und 4 sagen dasselbe wie § 11 Abs 1 und 2. -/
theorem untergang_wie_uebergang :
    standUntergang ⟨2026, 3, 2⟩ .juristisch (some ⟨2026, 3, 1⟩) = some .beendet ∧
    standAufloesung ⟨2026, 3, 2⟩ .offeneGesellschaft (some ⟨2026, 3, 1⟩) .ohneLiquidation = some .beendet ∧
    standAufloesung ⟨2026, 3, 2⟩ .offeneGesellschaft (some ⟨2026, 3, 1⟩) (.liquidation none) = some .besteht := by decide

/-- § 85 Z 5 und 6 geben dieselbe Antwort wie die Übergangsregeln des § 11. -/
theorem sechs_monate_wie_uebergang :
    standNachAusscheiden ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ⟨.ja, none, false, none, false, none, false⟩ = some .beendet ∧
    standNachAusscheiden ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ⟨.ja, none, false, none, false, none, false⟩
      = letzterGesellschafter ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ⟨.ja, none, false, none, false, none, false⟩ ∧
    standNachUmgruendung ⟨2026, 9, 2⟩ ⟨⟨.ja, none, false, none, false, none, false⟩, .verschmelzung, ⟨2026, 3, 1⟩⟩ = some .beendet := by decide

/-- § 86 Abs 1: Einlangen, späterer Tag, Bedingung. -/
theorem wirksamkeit_der_zuruecklegung :
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, none, none⟩ = some (.am ⟨2026, 5, 4⟩) ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, none⟩ = some (.am ⟨2026, 7, 1⟩) ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 4, 1⟩, none⟩ = some (.am ⟨2026, 5, 4⟩) ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, none, some none⟩ = some .bedingungAusstehend ∧
    standNachZuruecklegung ⟨2026, 6, 30⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, none⟩ = some .besteht ∧
    standNachZuruecklegung ⟨2026, 7, 2⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, none⟩ = some .beendet ∧
    standNachZuruecklegung ⟨2026, 7, 2⟩ ⟨⟨2026, 5, 4⟩, none, some none⟩ = some .besteht := by decide

/-- § 86 Abs 1: Sind ein späterer Tag und eine Bedingung angegeben, wirkt die Zurücklegung mit dem späteren Zeitpunkt. -/
theorem spaeterer_zeitpunkt_zaehlt :
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, some (some ⟨2026, 6, 1⟩)⟩ = some (.am ⟨2026, 7, 1⟩) ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, some (some ⟨2026, 8, 1⟩)⟩ = some (.am ⟨2026, 8, 1⟩) ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, some none⟩ = some .bedingungAusstehend ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, none, some (some ⟨2026, 6, 1⟩)⟩ = some (.am ⟨2026, 6, 1⟩) ∧
    wirksamAm ⟨2026, 5, 4⟩ ⟨⟨2026, 5, 4⟩, none, some (some ⟨2026, 4, 1⟩)⟩ = some (.am ⟨2026, 5, 4⟩) := by decide

/-- § 86 Abs 2: widerrufen kann man nach dem Einlangen nicht mehr. -/
theorem unwiderruflich :
    widerrufbar ⟨2026, 5, 5⟩ ⟨2026, 5, 4⟩ = some (.gilt .nein) ∧ widerrufbar ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = some (.gilt .offen) ∧
    widerrufbar ⟨2026, 5, 3⟩ ⟨2026, 5, 4⟩ = some .nichtGeregelt := by decide

/-- § 86 Abs 2 Satz 2: vier Fälle machen die bedingte Anzeige hinfällig. -/
theorem bedingung_hinfaellig :
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .ziehtAnmeldungZurueck = some true ∧
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .stirbtOderGehtUnter = some true ∧
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .rechtskraeftigAbgewiesen = some true ∧
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .ausstehend = some false := by decide

/-- § 86 Abs 2 Satz 3 und Abs 3: kein Einfluss auf Nachfolger und auf den Fortbetrieb der Masse. -/
theorem zuruecklegung_wirkt_nicht_auf_andere :
    zuruecklegungBeruehrt ⟨2026, 5, 4⟩ .nachfolger = some (.gilt .nein) ∧
    zuruecklegungBeruehrt ⟨2026, 5, 4⟩ .fortbetriebInsolvenzOderZwang = some (.gilt .nein) ∧
    zuruecklegungBeruehrt ⟨2026, 5, 4⟩ .sonst = some .nichtGeregelt := by decide

/-- § 86 und § 85 Z 7: vor den gelesenen Fassungen keine Antwort; die Zurücklegung braucht die Fassung des § 85. -/
theorem stichtage_endigung :
    widerrufbar ⟨2010, 7, 31⟩ ⟨2010, 1, 1⟩ = none ∧ wirksamAm ⟨2010, 7, 31⟩ ⟨⟨2010, 1, 1⟩, none, none⟩ = none ∧
    widerrufbar ⟨2010, 8, 1⟩ ⟨2010, 1, 1⟩ = some (.gilt .nein) ∧ wirksamAm ⟨2010, 8, 1⟩ ⟨⟨2010, 1, 1⟩, none, none⟩ = some (.am ⟨2010, 1, 1⟩) ∧
    standNachZuruecklegung ⟨2012, 9, 13⟩ ⟨⟨2012, 1, 1⟩, none, none⟩ = none ∧
    standNachZuruecklegung ⟨2012, 9, 14⟩ ⟨⟨2012, 1, 1⟩, none, none⟩ = some .beendet := by decide

/-- **Jede Funktion antwortet ab ihrer Fassung.** -/
theorem beginn_und_bedingung_85 :
    ((standNachEreignisgrund ⟨2012, 9, 14⟩ none).isSome &&
    (standNachEreignisgrund ⟨2012, 9, 13⟩ none).isNone &&
    (standUntergang ⟨2012, 9, 14⟩ .juristisch none).isSome &&
    (standUntergang ⟨2012, 9, 13⟩ .juristisch none).isNone &&
    (standAufloesung ⟨2012, 9, 14⟩ .offeneGesellschaft none .ohneLiquidation).isSome &&
    (standAufloesung ⟨2012, 9, 13⟩ .offeneGesellschaft none .ohneLiquidation).isNone &&
    (standNachAusscheiden ⟨2012, 9, 14⟩ ⟨2012, 1, 1⟩ ⟨.ja, none, false, none, false, none, false⟩).isSome &&
    (standNachAusscheiden ⟨2012, 9, 13⟩ ⟨2012, 1, 1⟩ ⟨.ja, none, false, none, false, none, false⟩).isNone &&
    (standNachUmgruendung ⟨2012, 9, 14⟩ ⟨⟨.ja, none, false, none, false, none, false⟩, .verschmelzung, ⟨2012, 1, 1⟩⟩).isSome &&
    (standNachUmgruendung ⟨2012, 9, 13⟩ ⟨⟨.ja, none, false, none, false, none, false⟩, .verschmelzung, ⟨2012, 1, 1⟩⟩).isNone &&
    (anzeigeHinfaellig ⟨2010, 8, 1⟩ .ausstehend).isSome &&
    (zuruecklegungBeruehrt ⟨2010, 8, 1⟩ .nachfolger).isSome) = true := by decide +kernel

/-- **Am Tag vor der Fassung des § 86 gibt es keine Antwort.** -/
theorem vorher_keine_antwort_86 :
    ((anzeigeHinfaellig ⟨2010, 7, 31⟩ .ausstehend).isNone &&
    (zuruecklegungBeruehrt ⟨2010, 7, 31⟩ .nachfolger).isNone) = true := by decide +kernel

end AustrianLawLean.GewO.Endigung85

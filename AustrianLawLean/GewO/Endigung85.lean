import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Uebergang11

/-!
# Gewerbeordnung: Wann die Gewerbeberechtigung endet, Zurücklegung, Urteil und Neueinstufung (§§ 85, 86, 90, 96 GewO 1994)

Eine Gewerbeberechtigung endet aus zwölf Gründen, und jeder hat seinen eigenen Zeitpunkt: manche von selbst (Tod, Untergang, Zeitablauf, bestimmte Ausschlussgründe), manche erst durch eine Entscheidung
der Behörde (‚Entziehung‘, also Wegnahme durch Bescheid). Wer sein Gewerbe freiwillig aufgibt, zeigt die ‚Zurücklegung‘ an.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 85 (`NOR40140947`), § 86 (`NOR40120002`), § 90 (`NOR12082353`), § 96 (`NOR40032603`). § 85 seit 14. September 2012, § 86 seit 1. August 2010, § 96
seit 1. August 2002. Für die übrige Fassung des § 90 ist der Beginn im RIS mit 19. März 1994 angegeben; die Funktion antwortet ab 1. Jänner 2000. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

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

* **Zurücklegung ist unwiderruflich.** VwGH Ro 2014/04/0045 (ECLI:AT:VWGH:2015:RO2014040045.J02): Die Gewerbeberechtigung endet mit der Zurücklegung; die Anzeige kann nicht zurückgenommen werden.
* **Wirkung mit dem Einlangen.** VwGH 2011/04/0186 (ECLI:AT:VWGH:2013:2011040186.X03); eine Zurücklegung nur eines Teils ist möglich (ECLI:AT:VWGH:2013:2011040186.X02).

## Spannungen

* § 85 Z 2 nennt nur § 13 Abs 3 und den ersten Satz des § 13 Abs 5. Die Ausschlussgründe des § 13 Abs 4 und des zweiten Satzes des § 13 Abs 5 führen nicht von selbst zum Ende, sondern nur zur Entziehung
  nach § 87 Abs 1 Z 2. Derselbe Ausschlussgrund wirkt also je nach Absatz sofort oder erst mit einem Bescheid.

## Befunde

* **Bei manchen Ausschlussgründen endet die Berechtigung von selbst, bei anderen erst durch Entziehung (`von_selbst_oder_entziehung`).**
* **Stirbt der Inhaber und wird der Betrieb fortgeführt, endet die Berechtigung erst mit dem Ende des Fortbetriebsrechts (`tod_mit_fortbetrieb`).**
* **Bei Umgründung und beim letzten Gesellschafter gilt dieselbe Antwort wie bei der Frage, ob die Berechtigung übergeht (`sechs_monate_wie_uebergang`).**
* **Wer die Zurücklegung an die Bedingung knüpft, dass eine bestimmte Person die gleiche Berechtigung erhält, ist frei, wenn diese Person die Anmeldung zurückzieht, stirbt, untergeht oder rechtskräftig abgewiesen wird
  (`bedingung_hinfaellig`).**
* **Die Zurücklegung beeinflusst weder die Berechtigung des Nachfolgeunternehmers noch das Fortbetriebsrecht der Insolvenzmasse, des Zwangsverwalters oder Zwangspächters (`zuruecklegung_wirkt_nicht_auf_andere`).**
* **Auch wenn ein Urteil das Gewerbe nur für eine Zeit entzieht, stellt die Behörde das Erlöschen fest (`urteil_befristet_wie_unbefristet`).**

## Annahmen

* Am Tag des Ereignisses selbst ist offen, ob die Berechtigung noch besteht; das Gesetz nennt keine Uhrzeit. Gleiches gilt am Tag, an dem die Zurücklegung einlangt, für den Widerruf.
* Eine Anzeige, die für einen früheren Tag zurückgelegt werden soll, wirkt mit dem Einlangen (Lesart): § 86 Abs 1 erlaubt nur einen späteren Tag oder eine Bedingung.
* Welches Gesetz heute noch einen Verlust des Gewerbes durch Urteil vorsieht, ist nicht abgefragt. § 90 sagt nur, was die Behörde dann tut.

## Nicht modelliert

* @nicht-modelliert 10007517/p85/t1/satz1: Einleitungssatz; die Gründe stehen in den Ziffern.
* @nicht-modelliert 10007517/p90/abs2: Vorbehalt für andere Bundesgesetze ohne eigene Rechtsfolge.

Die §§ 347 Abs 1 und 363 Abs 1 (Pakete 8 und 9) sind hier Eingabe und nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85, 86, 90, 96 GewO 1994 | `von_selbst_oder_entziehung`, `tod_mit_fortbetrieb`, `sechs_monate_wie_uebergang`, `bedingung_hinfaellig`, `zuruecklegung_wirkt_nicht_auf_andere`, `urteil_befristet_wie_unbefristet`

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
/-- Ab hier antwortet das Modul zu § 90; die gelesene Fassung gilt seit 19. März 1994. -/
def fassung90 : Datum := ⟨2000, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 96. -/
def fassung96 : Datum := ⟨2002, 8, 1⟩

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
def finanzgrundWirkung : Finanzgrund → Wirkweise
  | .abs3 | .abs5Satz1 => .endetVonSelbst
  | .abs4 | .abs5Satz2 => .entziehungNoetig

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

/-- **§ 86 Abs 1:** Der Tag, an dem die Zurücklegung wirkt: das Einlangen, sofern kein späterer Tag angezeigt ist; bei einer Bedingung deren Eintritt (`none`: noch nicht eingetreten). Ein früherer Tag
    ändert nichts.
    * @key 10007517/p86/abs1 -/
def wirksamAm (z : Zuruecklegung) : Option Datum :=
  match z.bedingung with
  | some eintritt => eintritt.map (fun e => if Datum.lt e z.einlangen then z.einlangen else e)
  | none => match z.spaetererTag with
    | some t => if Datum.lt z.einlangen t then some t else some z.einlangen
    | none => some z.einlangen

/-- **§ 85 Z 7:** Die Berechtigung endigt mit der Zurücklegung; bei Fortbetrieb nach § 41 Abs 1 Z 1 bis 3 ist es die Zurücklegung des Fortbetriebsrechts, mit demselben Zeitpunkt.
    * @key 10007517/p85/z7 -/
def standNachZuruecklegung (tag : Datum) (z : Zuruecklegung) : Option Stand11 :=
  seit fassung86 tag (match wirksamAm z with
    | none => .besteht
    | some t => nachEreignis tag t)

/-- **§ 86 Abs 2 Satz 1:** Nach dem Einlangen ist die Anzeige unwiderruflich. Am Tag des Einlangens ist es offen; vorher regelt der Satz nichts.
    * @key 10007517/p86/abs2/satz1 -/
def widerrufbar (tag einlangen : Datum) : Option Wertung :=
  seit fassung86 tag () |>.bind (fun _ =>
    if Datum.lt einlangen tag then some .nein else if tag = einlangen then some .offen else none)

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
def zuruecklegungBeruehrt (tag : Datum) (b : Betroffen) : Option Wertung :=
  seit fassung86 tag () |>.bind (fun _ => match b with
    | .nachfolger | .fortbetriebInsolvenzOderZwang => some .nein
    | .sonst => none)

/-! ## § 90: Verlust durch Urteil -/

/-- Wie das Urteil das Gewerbe nimmt. -/
inductive Urteilsverlust where
  | unbefristet
  | fuerBestimmteZeit
  deriving DecidableEq, Repr

/-- **§ 90 Abs 1:** Die Behörde stellt mit Bescheid fest, dass die Berechtigung auf Grund des Urteils erloschen ist, auch wenn das Urteil nur für eine bestimmte Zeit gilt. Ohne Urteil stellt sie nach diesem
    Absatz nichts fest (`none`).
    * @key 10007517/p90/abs1/satz1
    * @key 10007517/p90/abs1/satz2 -/
def feststellungErloschen (tag : Datum) (urteil : Option Urteilsverlust) : Option Bool :=
  seit fassung90 tag () |>.bind (fun _ => urteil.map (fun _ => true))

/-! ## § 96: Neueinstufung -/

/-- **§ 96:** Wird eine Tätigkeit neu als reglementiertes Gewerbe eingestuft, bleibt der Umfang anderer reglementierter Gewerbe unberührt, die sie vor dem Inkrafttreten schon umfassten. Sonst sagt die
    Bestimmung nichts.
    * @key 10007517/p96/t1 -/
def umfangBleibt (tag : Datum) (vorherSchonUmfasst : Bool) : Option Bool :=
  seit fassung96 tag () |>.bind (fun _ => if vorherSchonUmfasst then some true else none)

/-! ## Sätze -/

/-- § 85 Z 2 und § 87 Abs 1 Z 2: nur § 13 Abs 3 und Abs 5 erster Satz wirken von selbst. -/
theorem von_selbst_oder_entziehung :
    finanzgrundWirkung .abs3 = .endetVonSelbst ∧ finanzgrundWirkung .abs5Satz1 = .endetVonSelbst ∧
    finanzgrundWirkung .abs4 = .entziehungNoetig ∧ finanzgrundWirkung .abs5Satz2 = .entziehungNoetig := by decide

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
    wirksamAm ⟨⟨2026, 5, 4⟩, none, none⟩ = some ⟨2026, 5, 4⟩ ∧
    wirksamAm ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, none⟩ = some ⟨2026, 7, 1⟩ ∧
    wirksamAm ⟨⟨2026, 5, 4⟩, some ⟨2026, 4, 1⟩, none⟩ = some ⟨2026, 5, 4⟩ ∧
    wirksamAm ⟨⟨2026, 5, 4⟩, none, some none⟩ = none ∧
    standNachZuruecklegung ⟨2026, 6, 30⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, none⟩ = some .besteht ∧
    standNachZuruecklegung ⟨2026, 7, 2⟩ ⟨⟨2026, 5, 4⟩, some ⟨2026, 7, 1⟩, none⟩ = some .beendet := by decide

/-- § 86 Abs 2: widerrufen kann man nach dem Einlangen nicht mehr. -/
theorem unwiderruflich :
    widerrufbar ⟨2026, 5, 5⟩ ⟨2026, 5, 4⟩ = some .nein ∧ widerrufbar ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    widerrufbar ⟨2026, 5, 3⟩ ⟨2026, 5, 4⟩ = none := by decide

/-- § 86 Abs 2 Satz 2: vier Fälle machen die bedingte Anzeige hinfällig. -/
theorem bedingung_hinfaellig :
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .ziehtAnmeldungZurueck = some true ∧
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .stirbtOderGehtUnter = some true ∧
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .rechtskraeftigAbgewiesen = some true ∧
    anzeigeHinfaellig ⟨2026, 5, 4⟩ .ausstehend = some false := by decide

/-- § 86 Abs 2 Satz 3 und Abs 3: kein Einfluss auf Nachfolger und auf den Fortbetrieb der Masse. -/
theorem zuruecklegung_wirkt_nicht_auf_andere :
    zuruecklegungBeruehrt ⟨2026, 5, 4⟩ .nachfolger = some .nein ∧
    zuruecklegungBeruehrt ⟨2026, 5, 4⟩ .fortbetriebInsolvenzOderZwang = some .nein ∧
    zuruecklegungBeruehrt ⟨2026, 5, 4⟩ .sonst = none := by decide

/-- § 90: auch bei befristetem Verlust wird das Erlöschen festgestellt. -/
theorem urteil_befristet_wie_unbefristet :
    feststellungErloschen ⟨2026, 5, 4⟩ (some .fuerBestimmteZeit) = some true ∧
    feststellungErloschen ⟨2026, 5, 4⟩ (some .unbefristet) = some true ∧
    feststellungErloschen ⟨2026, 5, 4⟩ none = none ∧
    feststellungErloschen ⟨1999, 12, 31⟩ (some .unbefristet) = none := by decide

/-- § 96: schon umfasste Tätigkeiten bleiben; sonst keine Aussage. -/
theorem stichtage_endigung :
    umfangBleibt ⟨2002, 8, 1⟩ true = some true ∧ umfangBleibt ⟨2002, 7, 31⟩ true = none ∧
    umfangBleibt ⟨2026, 1, 1⟩ false = none ∧ widerrufbar ⟨2010, 7, 31⟩ ⟨2010, 1, 1⟩ = none ∧
    standNachZuruecklegung ⟨2010, 7, 31⟩ ⟨⟨2010, 1, 1⟩, none, none⟩ = none := by decide

/-- **Jede Funktion antwortet ab ihrer Fassung; eine Bedingung vor dem Einlangen wirkt mit dem Einlangen, eine spätere mit ihrem Eintritt.** -/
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
    (zuruecklegungBeruehrt ⟨2010, 8, 1⟩ .nachfolger).isSome &&
    (feststellungErloschen ⟨2000, 1, 1⟩ (some .unbefristet)).isSome &&
    decide (wirksamAm ⟨⟨2026, 5, 4⟩, none, some (some ⟨2026, 6, 1⟩)⟩ = some ⟨2026, 6, 1⟩) &&
    decide (wirksamAm ⟨⟨2026, 5, 4⟩, none, some (some ⟨2026, 4, 1⟩)⟩ = some ⟨2026, 5, 4⟩)) = true := by decide +kernel

/-- **Am Tag vor der Fassung des § 86 gibt es keine Antwort.** -/
theorem vorher_keine_antwort_86 :
    ((anzeigeHinfaellig ⟨2010, 7, 31⟩ .ausstehend).isNone &&
    (zuruecklegungBeruehrt ⟨2010, 7, 31⟩ .nachfolger).isNone) = true := by decide +kernel

end AustrianLawLean.GewO.Endigung85

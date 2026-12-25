import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Feststellung, dass an einem Standort kein Gewerbe ausgeübt wird (§ 90a GewO 1994)

Wer eine Liegenschaft besitzt, verpachtet oder als Hauptmieter nutzt, kann bei der Behörde feststellen lassen, dass ein dort noch eingetragenes Gewerbe nicht mehr ausgeübt wird. Die Behörde sieht vor Ort nach,
und bei Bestätigung wird die Eintragung im Gewerbeinformationssystem (‚GISA‘) beendet. Betrifft es den Standort der Berechtigung selbst, hat der Gewerbeinhaber acht Wochen Zeit für einen neuen Standort, sonst
endet die Berechtigung.

Fassung: RIS, Fassung mit Inkrafttreten am 30. Oktober 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 90a (`NOR40281321`) (BGBl. I Nr. 100/2026). Vor dem 30. Oktober 2026 gibt das Modul keine
Antwort.

Zitate:
* **§ 90a GewO 1994:**
  * § 90a Abs 1 Satz 1: „Personen, die betreffend die Liegenschaft eines aufrechten Standortes oder einer aufrechten weiteren Betriebsstätte einer Gewerbeberechtigung dinglich verfügungsberechtigt, Pächter oder Hauptmieter sind, können bei der Behörde einen Antrag auf Feststellung der Nichtausübung des betreffenden Gewerbes in diesem Standort oder dieser weiteren Betriebsstätte stellen.“
  * § 90a Abs 1 Satz 2: „Der Antrag hat den Nachweis des dinglichen Rechts, der Pacht oder der Hauptmiete zu enthalten.“
  * § 90a Abs 1 Satz 3: „Dieser Antrag kann nicht gestellt werden, wenn ein zivilgerichtliches Verfahren, insbesondere aufgrund einer Besitzstörungsklage oder einer Eigentumsfreiheitsklage, gegen den Gewerbeinhaber, den dinglich Verfügungsberechtigungen, den Pächter oder den Hauptmieter betreffend die gewerbliche Nutzung des betreffenden Standortes oder der betreffenden weiteren Betriebsstätte anhängig und noch nicht rechtskräftig abgeschlossen ist.“
  * § 90a Abs 1 Satz 4: „Das Gericht hat der Behörde darüber Auskunft zu erteilen.“
  * § 90a Abs 2 Satz 1: „Die Behörde hat innerhalb von vier Wochen ab Einlangen des vollständigen und zulässigen Antrags gemäß Abs. 1 durch Augenschein an Ort und Stelle zu prüfen, ob der Gewerbeinhaber das Gewerbe im betreffenden Standort oder der betreffenden weiteren Betriebsstätte ausübt.“
  * § 90a Abs 2 Satz 2: „Die Behörde hat dem Antragsteller, ausgenommen im Fall des Abs. 6 letzter Satz, keine Kosten für die Durchführung des Augenscheins vorzuschreiben.“
  * § 90a Abs 3: „Die Behörde hat dem Antragsteller den Betretungstermin mindestens eine Woche vorab bekannt zu geben und gleichzeitig den Gewerbeinhaber zu verständigen.“
  * § 90a Abs 4 Satz 1: „Die Zustellung der Verständigung an den Gewerbeinhaber hat nach dem 3. Abschnitt des Zustellgesetzes (ZustG), BGBl. Nr. 200/1982 in der jeweils geltenden Fassung, elektronisch und ohne Zustellnachweis zu erfolgen.“
  * § 90a Abs 4 Satz 2: „Dabei gilt § 37 ZustG nicht.“
  * § 90a Abs 5 Satz 1: „Ist die elektronische Zustellung an den Gewerbeinhaber nicht möglich, hat die physische Zustellung an den Standort der betreffenden Gewerbeberechtigung und an eine allfällig im Firmenbuch eingetragene Geschäftsanschrift, die als Abgabestellen im Sinne des § 2 Z 4 ZustG gelten, ohne Zustellnachweis zu erfolgen.“
  * § 90a Abs 5 Satz 2: „Die physische Zustellung wird auch dann bewirkt, wenn die Voraussetzungen des ZustG in Bezug auf die Anwesenheit des Empfängers oder eines Vertreters nicht vorliegen oder das Dokument – insbesondere wegen Unauffindbarkeit des Empfängers – nicht in eine für die Abgabestelle bestimmte Abgabeeinrichtung eingelegt oder an der Abgabestelle zurückgelassen werden konnte.“
  * § 90a Abs 5 Satz 3: „Bei Zustellung durch einen Zustelldienst oder ein Organ einer Gemeinde gilt die Zustellung am dritten Werktag nach Übergabe an den Zustelldienst oder die Gemeinde als bewirkt.“
  * § 90a Abs 5 Satz 4: „§ 26 Abs. 2 zweiter Satz ZustG ist nicht anzuwenden.“
  * § 90a Abs 6 Satz 1: „Der Antragsteller hat der Behörde das Betreten des betreffenden Standortes oder der betreffenden weiteren Betriebsstätte und das Vornehmen von Ermittlungen im Sinne des § 338 zu gewähren.“
  * § 90a Abs 6 Satz 2: „Gewährt der Antragsteller der Behörde das Betreten und das Vornehmen von Ermittlungen im Sinne des § 338 zum von der Behörde bekannt gegebenen Termin nicht oder nur unvollständig, so hat die Behörde den Antrag ohne weiteres Verfahren zurückzuweisen und dem Antragsteller die Kosten für die Vornahme des vom Antragsteller verhinderten Augenscheins vorzuschreiben.“
  * § 90a Abs 7 Satz 1: „Wenn das Gewerbe vom Gewerbeinhaber am betreffenden Standort oder der betreffenden weiteren Betriebsstätte nicht ausgeübt und dessen Ausübung vom Antragsteller oder Dritten nicht entgegen einer rechtskräftigen zivilgerichtlichen Entscheidung im Sinne des Abs. 1 letzter Satz gehindert wird, so hat die Behörde innerhalb von zwei Wochen nach Durchführung des Augenscheins mit Bescheid festzustellen, dass das Gewerbe am betreffenden Standort oder der betreffenden weiteren Betriebsstätte nicht ausgeübt wird.“
  * § 90a Abs 7 Satz 2: „Sofern der Gewerbeinhaber nicht am Augenschein an Ort und Stelle teilnimmt, ist die Behörde in der Folge nicht verpflichtet, den Gewerbeinhaber vor Erlassung des Bescheides vom Ergebnis des Augenscheins zu verständigen und ihn unter Fristsetzung zur Stellungnahme aufzufordern.“
  * § 90a Abs 7 Satz 3: „Die Behörde hat nach Rechtskraft des Bescheides im GISA die Ausübung des Gewerbes im betreffenden Standort oder in der betreffenden weiteren Betriebsstätte mit Wirksamkeit ab Erlassung des erstinstanzlichen Bescheides als beendet einzutragen.“
  * § 90a Abs 8 Satz 1: „Sofern die Beendigung gemäß Abs. 7 den Standort der Gewerbeberechtigung betrifft, hat die Behörde gleichzeitig mit der Eintragung im GISA den Gewerbeinhaber aufzufordern, innerhalb einer nicht erstreckbaren Frist von acht Wochen einen neuen Standort der Gewerbeberechtigung zu bestimmen.“
  * § 90a Abs 8 Satz 2: „Kommt der Gewerbeinhaber dieser Aufforderung nicht fristgerecht nach, so endet die Gewerbeberechtigung mit Wirksamkeit des Ablaufs der versäumten Frist.“
  * § 90a Abs 8 Satz 3: „Die Behörde hat von dieser Beendigung das Amt für Betrugsbekämpfung (§ 3 Abs. 2 Z 1 SBBG) zu verständigen.“
  * § 90a Abs 9: „Die Behörde hat dem Gewerbeinhaber im Fall der Abweisung oder Zurückweisung des Antrags keine Kosten für die Durchführung des Augenscheins vorzuschreiben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 90a ist im RIS nichts abgefragt; die Bestimmung ist neu.

## Befunde

* **Den Antrag kann nur stellen, wer dinglich verfügungsberechtigt, Pächter oder Hauptmieter ist (`antrag_nur_bestimmte_personen`).**
* **Ein anhängiges Verfahren vor dem Zivilgericht über die gewerbliche Nutzung sperrt den Antrag (`verfahren_sperrt`).**
* **Die Behörde sagt den Termin mindestens eine Woche vorher an (`termin_eine_woche_vorher`).**
* **Bei der Zustellung ‚am dritten Werktag‘ hängt das Ergebnis davon ab, ob der Samstag als Werktag zählt (`dritter_werktag_samstag`).**
* **Lässt der Antragsteller die Behörde nicht hinein, wird der Antrag zurückgewiesen und er zahlt den Augenschein (`zutritt_verweigert`).**
* **Wird der Standort nicht innerhalb von acht Wochen neu bestimmt, endet die Berechtigung (`acht_wochen`).**

## Annahmen

* Der Begriff ‚Werktag‘ umfasst den Samstag nach einer Lesart, nach der anderen nicht; wenn beide verschieden sind, ist der Tag der Zustellung offen. Feiertage sind die des Arbeitsruhegesetzes;
  Karfreitag ist kein allgemeiner Feiertag.
* Eine Frist ‚mindestens eine Woche vorab‘ wird rückwärts gerechnet; fällt der letzte Tag auf einen freien Tag, ist zwischen ihm und dem vorangehenden Werktag offen.
* Der Antrag ist auch bei einem anhängigen Verfahren gegen den Antragsteller gesperrt, wenn er eine der im Gesetz genannten Personen ist.

## Nicht modelliert

* @nicht-modelliert 10007517/p90a/abs1/satz4: Auskunftspflicht des Gerichts.
* @nicht-modelliert 10007517/p90a/abs4/satz2: Ausschluss des § 37 ZustG (Verweis).
* @nicht-modelliert 10007517/p90a/abs8/satz3: Verständigung des Amtes für Betrugsbekämpfung.

Die Ermittlungen nach § 338 (Paket 7) sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 90a GewO 1994 | `antrag_nur_bestimmte_personen`, `verfahren_sperrt`, `termin_eine_woche_vorher`, `dritter_werktag_samstag`, `zutritt_verweigert`, `acht_wochen`

namespace AustrianLawLean.GewO.Nichtausuebung90a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung argKalender Fristfunktion)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO (Aussage)

/-- Inkrafttreten des § 90a. -/
def fassung90a : Datum := ⟨2026, 10, 30⟩

/-! ## Abs 1: Der Antrag -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  | dinglichVerfuegungsberechtigt
  | paechter
  | hauptmieter
  | andere
  deriving DecidableEq, Repr

/-- Der Antrag und die Lage. -/
structure Antrag90a where
  wer : Antragsteller
  /-- Der Standort oder die weitere Betriebsstätte ist aufrecht. -/
  aufrecht : Bool
  /-- Nachweis des dinglichen Rechts, der Pacht oder der Hauptmiete beigelegt. -/
  nachweis : Bool
  /-- Ein nicht rechtskräftig abgeschlossenes Zivilverfahren über die gewerbliche Nutzung gegen Inhaber, dinglich Berechtigten, Pächter oder Hauptmieter. -/
  zivilverfahrenAnhaengig : Bool
  deriving DecidableEq, Repr

/-- Ergebnis zum Antrag. -/
inductive Zulaessigkeit90a where
  | zulaessig
  | gesperrt
  | nachweisFehlt
  | nichtAusDiesemAbsatz
  deriving DecidableEq, Repr

/-- **§ 90a Abs 1 Satz 1 bis 3:** Antragsberechtigt sind die genannten Personen zu einem aufrechten Standort; der Nachweis gehört dazu; ein anhängiges Zivilverfahren sperrt.
    * @key 10007517/p90a/abs1/satz1
    * @key 10007517/p90a/abs1/satz2
    * @key 10007517/p90a/abs1/satz3 -/
def antragZulaessig (tag : Datum) (a : Antrag90a) : Option Zulaessigkeit90a :=
  seit fassung90a tag (
    if a.wer = .andere || !a.aufrecht then .nichtAusDiesemAbsatz
    else if a.zivilverfahrenAnhaengig then .gesperrt
    else if !a.nachweis then .nachweisFehlt else .zulaessig)

/-! ## Abs 2, 3 und 6: Augenschein -/

/-- **§ 90a Abs 2 Satz 1:** Die Behörde prüft innerhalb von vier Wochen ab Einlangen des vollständigen und zulässigen Antrags.
    * @key 10007517/p90a/abs2/satz1 -/
def augenscheinRechtzeitig (tag einlangenVollstaendig augenschein : Datum) : Option Wertung :=
  seit fassung90a tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage einlangenVollstaendig 28) augenschein)

/-- **§ 90a Abs 3:** Der Termin ist mindestens eine Woche vorab bekannt zu geben (und der Inhaber gleichzeitig zu verständigen). Rückwärts gerechnet.
    * @key 10007517/p90a/abs3 -/
def terminRechtzeitigBekannt (tag termin bekanntgabe : Datum) : Option Wertung :=
  seit fassung90a tag ((Fristfunktion.rueckwaerts.ende argKalender (termin.toTag - 7)).rechtzeitig bekanntgabe.toTag)

/-- **§ 90a Abs 9:** Dem Gewerbeinhaber sind bei Abweisung oder Zurückweisung keine Augenscheinkosten vorzuschreiben; sonst sagt der Absatz nichts.
    * @key 10007517/p90a/abs9 -/
def kostenGewerbeinhaber (tag : Datum) (abgewiesenOderZurueckgewiesen : Bool) : Option (Aussage Wertung) :=
  seit fassung90a tag (if abgewiesenOderZurueckgewiesen then .gilt .nein else .nichtGeregelt)

/-- Wie der Antragsteller das Betreten und die Ermittlungen gewährt. -/
inductive Zutritt where
  | vollstaendig
  | unvollstaendig
  | verweigert
  deriving DecidableEq, Repr

/-- **§ 90a Abs 6:** Zum bekannt gegebenen Termin ist Betreten und Ermitteln zu gewähren; sonst ist der Antrag ohne weiteres Verfahren zurückzuweisen. Unter derselben Bedingung trägt der Antragsteller die Kosten des
    verhinderten Augenscheins, sonst keine (Abs 2 Satz 2).
    * @key 10007517/p90a/abs2/satz2
    * @key 10007517/p90a/abs6/satz1
    * @key 10007517/p90a/abs6/satz2 -/
def antragZurueckweisen (tag : Datum) (z : Zutritt) : Option Bool :=
  seit fassung90a tag (decide (z ≠ .vollstaendig))

/-! ## Abs 4 und 5: Zustellung an den Gewerbeinhaber -/

/-- Wie zuzustellen ist. -/
inductive Zustellweg where
  | elektronischOhneNachweis
  | physischAnStandortUndFirmenbuchanschrift
  deriving DecidableEq, Repr

/-- **§ 90a Abs 4 Satz 1 und Abs 5 Satz 1:** Elektronisch ohne Zustellnachweis; ist das nicht möglich, physisch an den Standort und eine im Firmenbuch eingetragene Geschäftsanschrift.
    * @key 10007517/p90a/abs4/satz1
    * @key 10007517/p90a/abs5/satz1 -/
def zustellweg (tag : Datum) (elektronischMoeglich : Bool) : Option Zustellweg :=
  seit fassung90a tag (if elektronischMoeglich then .elektronischOhneNachweis else .physischAnStandortUndFirmenbuchanschrift)

/-- Hindernisse bei der physischen Zustellung. -/
inductive Zustellhindernis where
  | empfaengerAbwesend
  | nichtEinlegbar
  | anderes
  deriving DecidableEq, Repr

/-- **§ 90a Abs 5 Satz 2 und 4:** Abwesenheit oder Unmöglichkeit des Einlegens verhindern die physische Zustellung nicht, und § 26 Abs 2 Satz 2 ZustG gilt nicht. Zu anderen Hindernissen sagt der Absatz nichts.
    * @key 10007517/p90a/abs5/satz2
    * @key 10007517/p90a/abs5/satz4 -/
def hindernisSchadet (tag : Datum) (h : Zustellhindernis) : Option (Aussage Wertung) :=
  seit fassung90a tag (match h with
    | .empfaengerAbwesend | .nichtEinlegbar => .gilt .nein
    | .anderes => .nichtGeregelt)

/-- Ein Werktag: kein Sonntag, kein gesetzlicher Feiertag, und der Samstag je nach Lesart. -/
def werktag (samstagZaehlt : Bool) (t : Nat) : Bool :=
  let d := Datum.ofTag t
  decide (d.wochentag ≠ 6) && (samstagZaehlt || decide (d.wochentag ≠ 5)) && !AustrianLawLean.ARG.Feiertage.istFeiertag d

/-- Der Tag der Zustellung, wenn die Lesarten ihn offen lassen. -/
inductive Zustelltag where
  | am (tag : Datum)
  | offen (frueh spaet : Datum)
  deriving DecidableEq, Repr

/-- **§ 90a Abs 5 Satz 3:** Bei Zustellung durch Zustelldienst oder Gemeindeorgan gilt sie am dritten Werktag nach der Übergabe als bewirkt.
    * @key 10007517/p90a/abs5/satz3 -/
def zustelltag (tag uebergabe : Datum) : Option Zustelltag :=
  seit fassung90a tag (
    let mitSa := Datum.ofTag (AustrianLawLean.ZustG.Zustellung.werktagNach (werktag true) 60 3 uebergabe.toTag)
    let ohneSa := Datum.ofTag (AustrianLawLean.ZustG.Zustellung.werktagNach (werktag false) 60 3 uebergabe.toTag)
    if mitSa = ohneSa then .am mitSa else .offen mitSa ohneSa)

/-! ## Abs 7: Bescheid und Eintragung -/

/-- **§ 90a Abs 7 Satz 1:** Wird nicht ausgeübt und hindert weder Antragsteller noch Dritter die Ausübung entgegen einer rechtskräftigen zivilgerichtlichen Entscheidung, ist die Nichtausübung festzustellen.
    Sonst folgt die Feststellung nicht aus diesem Satz (`nichtGeregelt`).
    * @key 10007517/p90a/abs7/satz1 -/
def nichtausuebungFeststellen (tag : Datum) (ausgeuebt hinderungEntgegenRechtskraft : Bool) : Option (Aussage Bool) :=
  seit fassung90a tag (if !ausgeuebt && !hinderungEntgegenRechtskraft then .gilt true else .nichtGeregelt)

/-- **§ 90a Abs 7 Satz 1:** Der Bescheid ist innerhalb von zwei Wochen nach dem Augenschein zu erlassen.
    * @key 10007517/p90a/abs7/satz1 -/
def bescheidRechtzeitig (tag augenschein bescheid : Datum) : Option Wertung :=
  seit fassung90a tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage augenschein 14) bescheid)

/-- **§ 90a Abs 7 Satz 2:** Nimmt der Inhaber am Augenschein nicht teil, muss ihn die Behörde nicht vorher vom Ergebnis verständigen; für den Teilnehmer sagt der Satz nichts.
    * @key 10007517/p90a/abs7/satz2 -/
def vorherVerstaendigenPflicht (tag : Datum) (teilgenommen : Bool) : Option (Aussage Wertung) :=
  seit fassung90a tag (if teilgenommen then .nichtGeregelt else .gilt .nein)

/-- **§ 90a Abs 7 Satz 3:** Nach Rechtskraft wird die Ausübung mit Wirksamkeit ab Erlassung des erstinstanzlichen Bescheides als beendet eingetragen (vor der Rechtskraft sagt der Satz nichts).
    * @key 10007517/p90a/abs7/satz3 -/
def beendetAb (tag erlassung : Datum) (rechtskraeftig : Bool) : Option (Aussage Datum) :=
  seit fassung90a tag (if rechtskraeftig then .gilt erlassung else .nichtGeregelt)

/-! ## Abs 8: neuer Standort -/

/-- Was aus der Aufforderung wird. -/
inductive Stand90a where
  /-- Die Beendigung betraf nicht den Standort. -/
  | nichtBetroffen
  | neuerStandortRechtzeitig
  | fristLaeuft
  /-- Die Berechtigung endet mit Ablauf des angegebenen Tages. -/
  | endetMitAblauf (tag : Datum)
  | offen
  deriving DecidableEq, Repr

/-- **§ 90a Abs 8 Satz 1 und 2:** Betrifft die Beendigung den Standort, ist innerhalb einer nicht erstreckbaren Frist von acht Wochen ein neuer zu bestimmen; sonst endet die Berechtigung mit Ablauf der Frist.
    `bestimmt` ist der Tag, an dem der neue Standort bestimmt wurde (`none`: noch nicht).
    * @key 10007517/p90a/abs8/satz1
    * @key 10007517/p90a/abs8/satz2 -/
def standNachAufforderung (tag aufforderung : Datum) (standortBetroffen : Bool) (bestimmt : Option Datum) : Option Stand90a :=
  seit fassung90a tag (
    let ende := Datum.plusTage aufforderung 56
    if !standortBetroffen then .nichtBetroffen
    else match bestimmt.map (rechtzeitigMitOderOhneVerschiebung ende) with
      | some .ja => .neuerStandortRechtzeitig
      | some .offen => .offen
      | _ => match rechtzeitigMitOderOhneVerschiebung ende tag with
        | .ja => .fristLaeuft
        | .offen => .offen
        | .nein => .endetMitAblauf ende)

/-! ## Sätze -/

theorem antrag_nur_bestimmte_personen :
    antragZulaessig ⟨2026, 11, 2⟩ ⟨.hauptmieter, true, true, false⟩ = some .zulaessig ∧
    antragZulaessig ⟨2026, 11, 2⟩ ⟨.dinglichVerfuegungsberechtigt, true, false, false⟩ = some .nachweisFehlt ∧
    antragZulaessig ⟨2026, 11, 2⟩ ⟨.andere, true, true, false⟩ = some .nichtAusDiesemAbsatz ∧
    antragZulaessig ⟨2026, 11, 2⟩ ⟨.paechter, false, true, false⟩ = some .nichtAusDiesemAbsatz ∧
    antragZulaessig ⟨2026, 10, 29⟩ ⟨.paechter, true, true, false⟩ = none ∧
    antragZulaessig ⟨2026, 10, 30⟩ ⟨.paechter, true, true, false⟩ = some .zulaessig := by decide

theorem verfahren_sperrt :
    antragZulaessig ⟨2026, 11, 2⟩ ⟨.paechter, true, true, true⟩ = some .gesperrt ∧
    nichtausuebungFeststellen ⟨2026, 11, 2⟩ false false = some (.gilt true) ∧
    nichtausuebungFeststellen ⟨2026, 11, 2⟩ false true = some .nichtGeregelt ∧ nichtausuebungFeststellen ⟨2026, 11, 2⟩ true false = some .nichtGeregelt := by decide

/-- § 90a Abs 3: Termin am Dienstag 17. November 2026, die Bekanntgabe am Dienstag davor genügt, einen Tag später nicht mehr. -/
theorem termin_eine_woche_vorher :
    terminRechtzeitigBekannt ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ ⟨2026, 11, 10⟩ = some .ja ∧
    terminRechtzeitigBekannt ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ ⟨2026, 11, 11⟩ = some .nein := by decide +kernel

/-- § 90a Abs 2 und 7: vier Wochen für den Augenschein, zwei für den Bescheid. -/
theorem behoerdenfristen :
    augenscheinRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 30⟩ = some .ja ∧
    augenscheinRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩ = some .nein ∧
    bescheidRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ ⟨2026, 11, 30⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ ⟨2026, 12, 1⟩ = some .nein := by decide +kernel

/-- § 90a Abs 5 Satz 3: Übergabe am Freitag, 6. November 2026. Mit Samstag der Dienstag, ohne Samstag der Mittwoch: offen. Übergabe am Montag: beide Lesarten der Donnerstag. -/
theorem dritter_werktag_samstag :
    zustelltag ⟨2026, 11, 2⟩ ⟨2026, 11, 6⟩ = some (.offen ⟨2026, 11, 10⟩ ⟨2026, 11, 11⟩) ∧
    zustelltag ⟨2026, 11, 2⟩ ⟨2026, 11, 9⟩ = some (.am ⟨2026, 11, 12⟩) := by decide +kernel

theorem zustellung_ohne_anwesenheit :
    zustellweg ⟨2026, 11, 2⟩ true = some .elektronischOhneNachweis ∧
    zustellweg ⟨2026, 11, 2⟩ false = some .physischAnStandortUndFirmenbuchanschrift ∧
    hindernisSchadet ⟨2026, 11, 2⟩ .empfaengerAbwesend = some (.gilt .nein) ∧ hindernisSchadet ⟨2026, 11, 2⟩ .nichtEinlegbar = some (.gilt .nein) ∧
    hindernisSchadet ⟨2026, 11, 2⟩ .anderes = some .nichtGeregelt := by decide

theorem zutritt_verweigert :
    antragZurueckweisen ⟨2026, 11, 2⟩ .unvollstaendig = some true ∧ antragZurueckweisen ⟨2026, 11, 2⟩ .verweigert = some true ∧
    antragZurueckweisen ⟨2026, 11, 2⟩ .vollstaendig = some false ∧ kostenGewerbeinhaber ⟨2026, 11, 2⟩ true = some (.gilt .nein) ∧
    kostenGewerbeinhaber ⟨2026, 11, 2⟩ false = some .nichtGeregelt := by decide

theorem bescheid_und_eintragung :
    vorherVerstaendigenPflicht ⟨2026, 11, 2⟩ false = some (.gilt .nein) ∧ vorherVerstaendigenPflicht ⟨2026, 11, 2⟩ true = some .nichtGeregelt ∧
    beendetAb ⟨2026, 12, 1⟩ ⟨2026, 11, 20⟩ true = some (.gilt ⟨2026, 11, 20⟩) ∧ beendetAb ⟨2026, 12, 1⟩ ⟨2026, 11, 20⟩ false = some .nichtGeregelt := by decide

/-- § 90a Abs 8: acht Wochen ab der Aufforderung am Dienstag 1. Dezember 2026, das ist Dienstag 26. Jänner 2027. -/
theorem acht_wochen :
    standNachAufforderung ⟨2027, 1, 26⟩ ⟨2026, 12, 1⟩ true none = some .fristLaeuft ∧
    standNachAufforderung ⟨2027, 1, 27⟩ ⟨2026, 12, 1⟩ true none = some (.endetMitAblauf ⟨2027, 1, 26⟩) ∧
    standNachAufforderung ⟨2027, 1, 27⟩ ⟨2026, 12, 1⟩ true (some ⟨2027, 1, 26⟩) = some .neuerStandortRechtzeitig ∧
    standNachAufforderung ⟨2027, 1, 27⟩ ⟨2026, 12, 1⟩ true (some ⟨2027, 1, 27⟩) = some (.endetMitAblauf ⟨2027, 1, 26⟩) ∧
    standNachAufforderung ⟨2027, 1, 27⟩ ⟨2026, 12, 1⟩ false none = some .nichtBetroffen := by decide +kernel

theorem stichtage_nichtausuebung :
    zustelltag ⟨2026, 10, 29⟩ ⟨2026, 10, 1⟩ = none ∧ standNachAufforderung ⟨2026, 10, 29⟩ ⟨2026, 9, 1⟩ true none = none := by decide

end AustrianLawLean.GewO.Nichtausuebung90a

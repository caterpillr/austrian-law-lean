import AustrianLawLean.StmkTanzG.Bewilligung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Tanzschulgesetz 2014: Unterrichtsort, fachliche Eignung, Geschäftsführung, Umgründung, Fortbetrieb, Ruhen, Entziehung, Strafen

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001173, Fassung vom 25. Dezember 2026 (LGBl. Nr. 65/2014, zuletzt geändert durch
LGBl. Nr. 68/2025). Die hier modellierten Paragraphen gelten in dieser Fassung seit 24. Juni 2014 (§ 27 Abs 1; die RIS-Fassung des § 12 seit 26. November 2016;
nach § 27a Abs 1 ist damals dessen Abs 2 geändert worden). § 26a (LGBl. Nr. 68/2025, Bezeichnungen) betrifft die modellierten Regeln nicht.

Zitate (Dokumentnummern `LST…`):
* **§ 1 Abs 2** (`LST40016822`, Auszug): „die Unterweisung in künstlerischen Tänzen sowie in Bühnen- und Ausdruckstänzen, die nicht zu den
  Gesellschaftstänzen gehören“.
* **§ 3 Abs 2** (`LST40016824`, Auszug): „Die Geeignetheit ist durch ein Gutachten einer Ziviltechnikerin/eines Ziviltechnikers im Rahmen
  ihrer/seiner Befugnis zu bestätigen bzw. muss diese aus anderen behördlichen Genehmigungen unzweifelhaft ableitbar sein.“
* **§ 4** (`LST40016825`, Auszug): „eine mindestens dreijährige berufsmäßige Verwendung in einer gewerbsmäßig betriebenen Tanzschule und 2. die
  Unternehmerprüfung oder deren Ersatz nachweist sowie 3. die Ausbildung zur Tanzlehrerin/zum Tanzlehrer erfolgreich absolviert hat.“
* **§ 5 Abs 1 Z 3** (`LST40016826`, Auszug): „das Insolvenzverfahren über das Vermögen der/des Anzeigenden mangels kostendeckenden Vermögens
  rechtskräftig nicht eröffnet oder aufgehoben wurde und der Zeitraum, in dem in der Insolvenzdatei Einsicht in den genannten Insolvenzfall gewährt
  wird, noch nicht abgelaufen ist.“
* **§ 9 Abs 2** (`LST40016830`): „Zur Geschäftsführerin/Zum Geschäftsführer kann nur bestellt werden, wer noch nicht von einer anderen
  Tanzschulinhaberin/einem anderen Tanzschulinhaber zur Geschäftsführerin/zum Geschäftsführer bestellt worden ist.“
* **§ 9 Abs 3 Z 3** (`LST40016830`, Auszug): „eine/ein mindestens zur Hälfte der gesetzlichen Normalarbeitszeit im Betrieb
  beschäftigte/beschäftigter, nach den Bestimmungen des Sozialversicherungsrechtes voll versicherungspflichtige/versicherungspflichtiger
  Arbeitnehmerin/Arbeitnehmer zu sein.“
* **§ 9 Abs 5** (`LST40016830`, Auszug): „so ist binnen 3 Monaten eine neue Geschäftsführerin/ein neuer Geschäftsführer zu bestellen.“
* **§ 10** (`LST40016831`, Auszug): „Sie dürfen Tanzunterricht nur nach Maßgabe ihres Ausbildungsstandes erteilen, sofern der Tanzunterricht von
  einer Tanzlehrerin/von einem Tanzlehrer geleitet wird.“
* **§ 12 Abs 1** (`LST40020514`, Auszug): „Tanzlehrerinnen/Tanzlehrer haben alle zwei Jahre einen Fortbildungslehrgang zu besuchen.“
* **§ 14 Abs 1** (`LST40016835`, Auszug): „Der Rechtsübergang ist der Bezirksverwaltungsbehörde innerhalb einer Frist von sechs Monaten anzuzeigen.“
  und „endigt nach Ablauf von sechs Monaten ab Eintragung der Umgründung im Firmenbuch, wenn der Rechtsübergang innerhalb dieser Frist nicht angezeigt
  wurde.“
* **§ 15 Abs 5** (`LST40016836`, Auszug): „mit der Aufhebung des Insolvenzverfahrens“.
* **§ 16** (`LST40016837`, Auszug): „das Ruhen und die Wiederaufnahme des Tanzschulbetriebes binnen drei Wochen“.
* **§ 17 Abs 2** (`LST40016838`, Auszug): „die Voraussetzungen für den Betrieb einer Tanzschule nicht mehr gegeben sind“.
* **§ 24 Abs 2** (`LST40016845`, Auszug): „mit Geldstrafen bis zu 2200 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit Stichtag antworten mit `none`, wenn der Stichtag vor dem 24. Juni 2014 liegt (Vorgängergesetz LGBl. Nr. 17/2000, § 28). Nach § 26 gilt eine nach
den bisherigen Vorschriften erteilte Bewilligung als Berechtigung (keine eigene Funktion). Für § 12 antwortet das Modell erst ab 26. November 2016 (RIS-Fassung); frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026: `ris.py judikatur --suchworte "Tanzschulgesetz Steiermark"` (VwGH und LVwG: je 0 Treffer), `--suchworte Tanzschule
--gericht Vwgh` (9 Treffer, andere Gesetze). Keine Entscheidung zu den modellierten Stellen gefunden.

## Befunde

* **Insolvenz nur ohne Vermögen (`insolvenz_eroeffnet_schliesst_nicht`):** § 5 Abs 1 Z 3 nennt nur die Nichteröffnung und Aufhebung mangels
  kostendeckenden Vermögens. Ein eröffnetes Insolvenzverfahren steht nicht darin; anders das Wiener Tanzschulgesetz, § 4 Abs 1 Z 2.
* **Ende bei unterbliebener Anzeige (`umgruendung_grenze`):** Erfüllt die Rechtsnachfolgerin die Voraussetzungen, entsteht ihre Berechtigung mit der
  Eintragung ins Firmenbuch; wird der Übergang nicht binnen sechs Monaten angezeigt, endet sie nach Ablauf dieser Zeit.
* **Geschäftsführer für mehrere Schulen (`gf_bestellbar_faelle`):** Wer schon von einer anderen Inhaberin bestellt ist, kann nicht bestellt werden.

**Annahmen und Lesarten:**
* *Lesart (§ 4):* Die Voraussetzungen Z 1 bis 3 gelten nebeneinander („und“, „sowie“).
* *Fristen:* Die Fristen der §§ 9 Abs 5, 14 und 16 sind über `Grundlagen.Fristende` und `Datum` gerechnet; ob ein Ende am Samstag, Sonntag oder
  Feiertag verschoben wird, ist offen (§ 903 ABGB oder § 33 Abs 2 AVG; der Text sagt nichts).
* *Frühjahr 2020:* Ob das COVID-19-VwBG (BGBl. I Nr. 16/2020) solche Anzeigen erfasst, ist offen. Berührt die Frist die Zeit vom 22. März bis
  30. April 2020, ist eine sonst verspätete Anzeige bis zu dem nach § 2 Abs 1 Z 2 verlängerten spätesten Ende `offen` (`stmk_fristen_2020`).
* *Verjährung:* Für die Strafen gilt das VStG (§ 31: ein Jahr Verfolgungsverjährung, drei Jahre Strafbarkeitsverjährung); nicht modelliert.

## Nicht modelliert

§ 1 Abs 1 und 3, § 2 (Formen), § 3 Abs 3 Satz 1 (Aufenthaltsrecht), § 6 Abs 1 bis 3 im Einzelnen (gerechnet ist nur die Schließung nach Abs 2,
`schliessungAnzuordnen`), § 9 Abs 4 und 6, § 11 (Ausbildung durch Verordnung), § 17 Abs 3, § 19 Abs 1 bis 3, § 21, § 23 Abs 1 bis 4,
§§ 25 bis 28. Weitere Stellen stehen in `StmkTanzG.Fortbetrieb` und `StmkTanzG.Anerkennung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 5, 9, 10, 12, 14, 15, 16, 17, 24 Steiermärkisches Tanzschulgesetz 2014 | `insolvenz_eroeffnet_schliesst_nicht`, `gf_bestellbar_faelle`, `umgruendung_grenze`, `ruhendmeldung_grenze`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.StmkTanzG.Betrieb

/-! ## Fassung und Übergang -/

/-- Inkrafttreten (§ 27 Abs 1). -/
def fassungAb : Datum := ⟨2014, 6, 24⟩

/-- `some x` ab Inkrafttreten, sonst `none`. -/
def inFassung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le fassungAb stichtag then some x else none

/-- Vor dem 24. 6. 2014 keine Antwort. (§ 26: eine nach den bisherigen Vorschriften erteilte Bewilligung gilt als Berechtigung; das ist keine
Rechnung.) -/
theorem stmk_tanz_fassung_grenze : inFassung ⟨2014, 6, 23⟩ true = none ∧ inFassung ⟨2014, 6, 24⟩ true = some true := by decide

/-! ## Ausgenommene Tänze (§ 1 Abs 2) -/

/-- Unterweisungen, die § 1 Abs 2 ausnimmt. -/
inductive Tanz where
  | gesellschaftstanz | kuenstlerisch | volkstanz | turniersport
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Gilt das Gesetz für die Unterweisung? Künstlerische Tänze und Volkstänze sind nur ausgenommen, wenn sie nicht zu den
Gesellschaftstänzen gehören (`auchGesellschaftstanz`; **Lesart**: der Relativsatz der Z 1 gilt auch für die künstlerischen Tänze, nicht nur für Bühnen-
und Ausdruckstänze); das Turniertraining (mit dem Ziel der Teilnahme an offiziellen Turnieren) ist ausgenommen. -/
def erfasst (stichtag : Datum) (t : Tanz) (auchGesellschaftstanz : Bool) : Option Bool :=
  inFassung stichtag <|
    match t with
    | .gesellschaftstanz => true
    | .kuenstlerisch | .volkstanz => auchGesellschaftstanz
    | .turniersport => false

/-- Ausnahmen: Volkstanz, der Gesellschaftstanz ist, ist erfasst; Turniertraining nie. -/
theorem erfasst_faelle :
    erfasst ⟨2027, 1, 1⟩ .volkstanz false = some false ∧ erfasst ⟨2027, 1, 1⟩ .volkstanz true = some true ∧
    erfasst ⟨2027, 1, 1⟩ .kuenstlerisch false = some false ∧ erfasst ⟨2027, 1, 1⟩ .turniersport true = some false ∧
    erfasst ⟨2027, 1, 1⟩ .gesellschaftstanz false = some true := by decide

/-! ## Anzeige: Unterrichtsort und fachliche Eignung (§§ 3, 4) -/

/-- § 3 Abs 2: Für ständige Tanzschulen ist ein geeigneter Unterrichtsort anzuzeigen; die Eignung durch Gutachten bestätigt oder aus anderen
Genehmigungen unzweifelhaft ableitbar. Vorübergehende Tanzschulen ohne festen Unterrichtsort brauchen das nicht. -/
def unterrichtsortNachweisErbracht (stichtag : Datum) (staendig gutachten genehmigungenEindeutig : Bool) : Option Bool :=
  inFassung stichtag (!staendig || gutachten || genehmigungenEindeutig)

/-- Ein Nachweis genügt; ohne beide fehlt er nur bei der ständigen Schule. -/
theorem unterrichtsort_faelle :
    unterrichtsortNachweisErbracht ⟨2027, 1, 1⟩ true false false = some false ∧
    unterrichtsortNachweisErbracht ⟨2027, 1, 1⟩ true true false = some true ∧
    unterrichtsortNachweisErbracht ⟨2027, 1, 1⟩ true false true = some true ∧
    unterrichtsortNachweisErbracht ⟨2027, 1, 1⟩ false false false = some true := by decide

/-- § 4: Fachliche Eignung: mindestens 36 Monate berufsmäßige Verwendung in einer gewerbsmäßig betriebenen Tanzschule, Unternehmerprüfung oder
Ersatz und erfolgreich absolvierte Ausbildung zur Tanzlehrerin oder zum Tanzlehrer. -/
def fachlichGeeignet (stichtag : Datum) (verwendungMonate : Nat) (unternehmerpruefung ausbildung : Bool) : Option Bool :=
  inFassung stichtag (decide (36 ≤ verwendungMonate) && unternehmerpruefung && ausbildung)

/-- 36 Monate genügen, 35 nicht; jede der drei Voraussetzungen ist nötig. -/
theorem stmk_tanz_eignung_grenze :
    fachlichGeeignet ⟨2027, 1, 1⟩ 36 true true = some true ∧ fachlichGeeignet ⟨2027, 1, 1⟩ 35 true true = some false ∧
    fachlichGeeignet ⟨2027, 1, 1⟩ 36 false true = some false ∧ fachlichGeeignet ⟨2027, 1, 1⟩ 36 true false = some false := by decide

/-! ## Ausschluss wegen Insolvenz (§ 5 Abs 1 Z 3, Abs 2, 3) -/

/-- Wie das Insolvenzverfahren steht. -/
inductive Insolvenz where
  /-- Keines. -/
  | keines
  /-- Eröffnet. -/
  | eroeffnet
  /-- Mangels kostendeckenden Vermögens rechtskräftig nicht eröffnet oder aufgehoben. -/
  | mangelsVermoegen
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 3: Ausschließungsgrund nur bei Nichteröffnung oder Aufhebung mangels kostendeckenden Vermögens, solange die Einsicht in der
Insolvenzdatei gewährt wird. -/
def insolvenzGrund (stichtag : Datum) (i : Insolvenz) (einsichtAbgelaufen : Bool) : Option Bool :=
  inFassung stichtag (i == .mangelsVermoegen && !einsichtAbgelaufen)

/-- Befund: Ein bloß eröffnetes Insolvenzverfahren ist kein Grund der Z 3; mangels Vermögens nur bis zum Ablauf der Einsicht. -/
theorem insolvenz_eroeffnet_schliesst_nicht :
    insolvenzGrund ⟨2027, 1, 1⟩ .eroeffnet false = some false ∧ insolvenzGrund ⟨2027, 1, 1⟩ .mangelsVermoegen false = some true ∧
    insolvenzGrund ⟨2027, 1, 1⟩ .mangelsVermoegen true = some false ∧ insolvenzGrund ⟨2027, 1, 1⟩ .keines false = some false := by decide

/-- § 5 Abs 1 bis 3: Liegt ein Ausschließungsgrund vor? `eigenerGrund`: ein Grund des Abs 1 bei der oder dem Anzeigenden selbst (auch bei einer
Gesellschaft); `personenMitGrund`: bei juristischen Personen und Personengesellschaften je Person mit maßgebendem Einfluss (Abs 2, sonst leere
Liste); `andererTraegerZ3`: Abs 3, maßgebender Einfluss auf einen anderen Rechtsträger, bei dem Z 3 eintritt oder eingetreten ist. -/
def ausschluss (stichtag : Datum) (eigenerGrund : Bool) (personenMitGrund : List Bool) (andererTraegerZ3 : Bool) : Option Bool :=
  inFassung stichtag (eigenerGrund || personenMitGrund.any id || andererTraegerZ3)

/-- Jeder der drei Wege genügt; sonst nicht. -/
theorem ausschluss_faelle :
    ausschluss ⟨2027, 1, 1⟩ false [false, false] false = some false ∧ ausschluss ⟨2027, 1, 1⟩ true [false] false = some true ∧
    ausschluss ⟨2027, 1, 1⟩ false [false, true] false = some true ∧ ausschluss ⟨2027, 1, 1⟩ false [] true = some true := by decide

/-! ## Geschäftsführung (§§ 9, 10) -/

/-- § 9 Abs 1: Pflicht zur Bestellung bei juristischen Personen, Personengesellschaften und Personen ohne fachliche Eignung. -/
def gfPflicht (stichtag : Datum) (rechtstraeger fachlichGeeignet : Bool) : Option Bool :=
  inFassung stichtag (rechtstraeger || !fachlichGeeignet)

/-- Stellung der vorgesehenen Person im Unternehmen (§ 9 Abs 3). -/
inductive Stellung where
  /-- Gehört dem vertretungsbefugten Organ der juristischen Person an (Z 1). -/
  | organ
  /-- Vollhaftende Gesellschafterin der Personengesellschaft (Z 2). -/
  | vollhaftend
  /-- Arbeitnehmerin mit `anteilHundertstel` Hundertstel der gesetzlichen Normalarbeitszeit (Z 3), voll versicherungspflichtig oder nicht. -/
  | arbeitnehmer (anteilHundertstel : Nat) (vollVersicherungspflichtig : Bool)
  /-- Keine dieser Stellungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Wer die Tanzschule innehat. -/
inductive Traeger where
  | juristisch | personengesellschaft | natuerlich
  deriving DecidableEq, Repr

/-- § 9 Abs 3: Erfüllt die Stellung eine der drei Voraussetzungen? Z 1 setzt eine juristische Person voraus, Z 2 eine Personengesellschaft; die Z 3
verlangt „mindestens zur Hälfte“, also 50 von 100. -/
def stellungGenuegt (t : Traeger) : Stellung → Bool
  | .organ => t == .juristisch
  | .vollhaftend => t == .personengesellschaft
  | .arbeitnehmer anteil voll => decide (50 ≤ anteil) && voll
  | .keine => false

/-- § 9 Abs 1 bis 3: Bestellbar ist, wer die Anforderungen der §§ 4 und 5 erfüllt, nicht schon von einer anderen Inhaberin bestellt ist und eine
Stellung des Abs 3 hat. -/
def gfBestellbar (stichtag : Datum) (anforderungen4und5 schonAndersBestellt : Bool) (t : Traeger) (s : Stellung) : Option Bool :=
  inFassung stichtag (anforderungen4und5 && !schonAndersBestellt && stellungGenuegt t s)

/-- Grenzen: 50 Hundertstel genügen, 49 nicht, ohne Vollversicherung nie; eine schon anderswo bestellte Person kann nicht bestellt werden. -/
theorem gf_bestellbar_faelle :
    gfBestellbar ⟨2027, 1, 1⟩ true false .natuerlich (.arbeitnehmer 50 true) = some true ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .natuerlich (.arbeitnehmer 49 true) = some false ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .juristisch (.arbeitnehmer 100 false) = some false ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .juristisch .organ = some true ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .natuerlich .organ = some false ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .personengesellschaft .vollhaftend = some true ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .juristisch .vollhaftend = some false ∧
    gfBestellbar ⟨2027, 1, 1⟩ true false .juristisch .keine = some false ∧
    gfBestellbar ⟨2027, 1, 1⟩ true true .juristisch .organ = some false ∧
    gfBestellbar ⟨2027, 1, 1⟩ false false .juristisch .organ = some false ∧
    gfPflicht ⟨2027, 1, 1⟩ true true = some true ∧ gfPflicht ⟨2027, 1, 1⟩ false true = some false ∧
    gfPflicht ⟨2027, 1, 1⟩ false false = some true := by decide

/-- § 9 Abs 5: War die neue Bestellung am `tag` rechtzeitig (drei Monate ab Ausscheiden)? -/
def neubestellungRechtzeitig (stichtag ausgeschieden tag : Datum) : Option Wertung :=
  inFassung stichtag (GrundverkehrFrist.behoerdenfrist ausgeschieden (Datum.plusMonate ausgeschieden 3) tag)

/-- Drei Monate ab Montag, 1. 3. 2027: Dienstag, 1. 6. ist rechtzeitig, Mittwoch, 2. 6. nicht. -/
theorem neubestellung_grenze :
    neubestellungRechtzeitig ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    neubestellungRechtzeitig ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein := by decide +kernel

/-- Wer unterrichtet. -/
inductive Lehrperson where
  | tanzlehrer | assistent | sonstige
  deriving DecidableEq, Repr

/-- § 10: Unterrichten dürfen nur Tanzlehrerinnen und Tanzlehrer; Assistentinnen nach ihrem Ausbildungsstand und nur unter Leitung einer
Tanzlehrperson. -/
def unterrichtErlaubt (stichtag : Datum) (p : Lehrperson) (stofflichGedeckt unterLeitung : Bool) : Option Bool :=
  inFassung stichtag <|
    match p with
    | .tanzlehrer => true
    | .assistent => stofflichGedeckt && unterLeitung
    | .sonstige => false

/-- Die Assistentin braucht beides. -/
theorem unterricht_faelle :
    unterrichtErlaubt ⟨2027, 1, 1⟩ .assistent true true = some true ∧ unterrichtErlaubt ⟨2027, 1, 1⟩ .assistent true false = some false ∧
    unterrichtErlaubt ⟨2027, 1, 1⟩ .assistent false true = some false ∧ unterrichtErlaubt ⟨2027, 1, 1⟩ .sonstige true true = some false ∧
    unterrichtErlaubt ⟨2027, 1, 1⟩ .tanzlehrer false false = some true := by decide

/-! ## Fortbildung (§ 12 Abs 1) -/

/-- Fassung des § 12 (§ 27a Abs 1). -/
def fortbildungAb : Datum := ⟨2016, 11, 26⟩

/-- § 12 Abs 1: „alle zwei Jahre“. Ist seit dem letzten Lehrgang die Frist von zwei Jahren am `stichtag` eingehalten? Am zweiten Jahrestag und davor
`ja`; danach `offen` (ob ab dem letzten Besuch oder in Kalenderjahren gezählt wird, sagt der Text nicht; bei unverschuldeter Verhinderung genügt
außerdem der nächste Lehrgang). -/
def fortbildungEingehalten (stichtag letzter : Datum) : Option Wertung :=
  if Datum.le fortbildungAb stichtag then
    some (if Datum.le stichtag (Datum.plusJahre letzter 2) then .ja else .offen)
  else none

/-- Bis zum zweiten Jahrestag `ja`, danach `offen`; vor dem 26. 11. 2016 keine Antwort. -/
theorem stmk_tanz_fortbildung_grenze :
    fortbildungEingehalten ⟨2029, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    fortbildungEingehalten ⟨2029, 3, 2⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    fortbildungEingehalten ⟨2016, 11, 25⟩ ⟨2016, 1, 1⟩ = none := by decide +kernel

/-! ## Umgründung (§ 14 Abs 1) -/

/-- § 14 Abs 1: Die Berechtigung entsteht mit der Eintragung der Umgründung ins Firmenbuch, wenn die Rechtsnachfolgerin die Voraussetzungen erfüllt. -/
def umgruendungEntsteht (stichtag : Datum) (eingetragen voraussetzungen : Bool) : Option Bool :=
  inFassung stichtag (eingetragen && voraussetzungen)

/-- § 14 Abs 1 (und sinngemäß Abs 2 ab dem Ausscheiden der letzten Mitgesellschafterin): Endet die Berechtigung am `heute`? Ohne Anzeige binnen
sechs Monaten ab `ereignis` endet sie nach deren Ablauf. `angezeigtAm = none`: nicht angezeigt. `ja`: beendet; `nein`: besteht noch oder rechtzeitig
angezeigt; dazwischen `offen`. -/
def berechtigungEndet (stichtag ereignis heute : Datum) (angezeigtAm : Option Datum) : Option Wertung :=
  let ende := Datum.plusMonate ereignis 6
  inFassung stichtag <|
    match angezeigtAm with
    | some a => Wertung.nicht (GrundverkehrFrist.behoerdenfrist ereignis ende a)
    | none => Wertung.nicht (GrundverkehrFrist.behoerdenfrist ereignis ende heute)

/-- Sechs Monate ab Dienstag, 1. 6. 2027 enden am Mittwoch, 1. 12.: an diesem Tag besteht die Berechtigung noch (`nein`), am 2. 12. ist sie beendet; eine
Anzeige am 1. 12. erhält sie, eine am 2. 12. nicht. -/
theorem umgruendung_grenze :
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 1⟩ none = some .nein ∧
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 2⟩ none = some .ja ∧
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2028, 1, 1⟩ (some ⟨2027, 12, 1⟩) = some .nein ∧
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2028, 1, 1⟩ (some ⟨2027, 12, 2⟩) = some .ja ∧
    umgruendungEntsteht ⟨2028, 1, 1⟩ true false = some false ∧ umgruendungEntsteht ⟨2028, 1, 1⟩ true true = some true := by
  decide +kernel

/-! ## Fortbetrieb: Entstehen und Ende (§ 15 Abs 2, 5) -/

/-- Fortbetriebsberechtigte nach § 15 Abs 1. -/
inductive Berechtigte where
  | verlassenschaft | ehegatte | nachkomme | insolvenzmasse | zwangsverwaltung
  deriving DecidableEq, Repr

/-- Ereignisse, an die § 15 Abs 2 und 5 das Entstehen und Enden knüpft. -/
inductive Ereignis where
  | ableben | einantwortung | uebernahme | keineAbhandlung | insolvenzEroeffnet | insolvenzAufgehoben | verwalterBestellt | verwaltungEingestellt
  | pachtBeendet
  deriving DecidableEq, Repr

/-- § 15 Abs 5 Z 1: Einantwortung, Übernahme durch Vermächtnisnehmer oder auf den Todesfall Beschenkte, Verständigung, dass keine
Verlassenschaftsabhandlung von Amts wegen eingeleitet wird. -/
def endeVerlassenschaft : List Ereignis := [.einantwortung, .uebernahme, .keineAbhandlung]

/-- § 15 Abs 2: Mit welchen Ereignissen entsteht das Recht? Bei Ehegatten und Nachkommen mit dem Ende des Rechts der Verlassenschaft (Z 2). -/
def entstehtMit : Berechtigte → List Ereignis
  | .verlassenschaft => [.ableben]
  | .ehegatte | .nachkomme => endeVerlassenschaft
  | .insolvenzmasse => [.insolvenzEroeffnet]
  | .zwangsverwaltung => [.verwalterBestellt]

/-- § 15 Abs 5: Mit welchen Ereignissen endet das Recht? Z 3 nennt für die Zwangsverwaltung deren Einstellung ‚bzw.‘ die
Beendigung des Pachtverhältnisses (Zwangspacht). Für Ehegatten und Nachkommen nennt Abs 5 keines. -/
def endetMit : Berechtigte → List Ereignis
  | .verlassenschaft => endeVerlassenschaft
  | .insolvenzmasse => [.insolvenzAufgehoben]
  | .zwangsverwaltung => [.verwaltungEingestellt, .pachtBeendet]
  | .ehegatte | .nachkomme => []

/-- Das Recht der Ehegattin beginnt, wo das der Verlassenschaft endet; Abs 5 nennt für sie kein Ende. -/
theorem stmk_tanz_uebergang_auf_ehegatten :
    entstehtMit .ehegatte = endetMit .verlassenschaft ∧ Ereignis.keineAbhandlung ∈ entstehtMit .ehegatte ∧
    endetMit .ehegatte = [] ∧ endetMit .nachkomme = [] ∧ entstehtMit .verlassenschaft = [.ableben] ∧
    entstehtMit .insolvenzmasse = [.insolvenzEroeffnet] ∧ endetMit .insolvenzmasse = [.insolvenzAufgehoben] ∧
    endetMit .zwangsverwaltung = [.verwaltungEingestellt, .pachtBeendet] := by decide

/-! ## Ruhen (§ 16) -/

/-- § 16: War die Meldung des Ruhens oder der Wiederaufnahme am `tag` binnen drei Wochen nach `ereignis`? -/
def ruhendmeldungRechtzeitig (stichtag ereignis tag : Datum) : Option Wertung :=
  inFassung stichtag (GrundverkehrFrist.behoerdenfrist ereignis (Datum.plusTage ereignis 21) tag)

/-- Drei Wochen ab Montag, 1. 3. 2027: Montag, 22. 3. ist rechtzeitig, Dienstag, 23. 3. nicht. -/
theorem ruhendmeldung_grenze :
    ruhendmeldungRechtzeitig ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    ruhendmeldungRechtzeitig ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel

/-- Fristen, die das Frühjahr 2020 berühren: Ausscheiden am 10. Februar 2020 (Ende 10. Mai, ein Sonntag), Umgründung am 10. Dezember 2019 (Ende
10. Juni), Ruhen ab 10. März 2020 (Ende 31. März). Am Tag nach dem Ende `offen`, nach der Verlängerung verspätet bzw. beendet. -/
theorem stmk_fristen_2020 :
    neubestellungRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 2, 10⟩ ⟨2020, 5, 12⟩ = some .offen ∧
    neubestellungRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 2, 10⟩ ⟨2020, 7, 31⟩ = some .offen ∧
    neubestellungRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 2, 10⟩ ⟨2020, 8, 1⟩ = some .nein ∧
    berechtigungEndet ⟨2020, 8, 1⟩ ⟨2019, 12, 10⟩ ⟨2020, 6, 12⟩ none = some .offen ∧
    berechtigungEndet ⟨2020, 8, 1⟩ ⟨2019, 12, 10⟩ ⟨2020, 8, 1⟩ (some ⟨2020, 6, 12⟩) = some .offen ∧
    berechtigungEndet ⟨2020, 10, 1⟩ ⟨2019, 12, 10⟩ ⟨2020, 8, 31⟩ none = some .offen ∧
    berechtigungEndet ⟨2020, 10, 1⟩ ⟨2019, 12, 10⟩ ⟨2020, 9, 1⟩ none = some .ja ∧
    ruhendmeldungRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 3, 10⟩ ⟨2020, 4, 1⟩ = some .offen ∧
    ruhendmeldungRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 3, 10⟩ ⟨2020, 6, 2⟩ = some .offen ∧
    ruhendmeldungRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 3, 10⟩ ⟨2020, 6, 3⟩ = some .nein := by decide +kernel

/-! ## Endigung und Entziehung (§ 17) -/

/-- § 17 Abs 2: Entziehung ist geboten, wenn die Voraussetzungen nicht mehr gegeben sind oder Mängel des Unterrichtsorts (§ 6 Abs 2) nicht in der
gesetzten Frist behoben wurden. -/
def entziehungGeboten (stichtag : Datum) (voraussetzungenFehlen maengelNichtBehoben : Bool) : Option Bool :=
  inFassung stichtag (voraussetzungenFehlen || maengelNichtBehoben)

/-- Jeder der beiden Gründe genügt. -/
theorem entziehung_faelle :
    entziehungGeboten ⟨2027, 1, 1⟩ false false = some false ∧ entziehungGeboten ⟨2027, 1, 1⟩ true false = some true ∧
    entziehungGeboten ⟨2027, 1, 1⟩ false true = some true := by decide

/-- § 6 Abs 2: Bei Mängeln Auftrag zur Behebung binnen angemessener Frist; gefährden sie Sicherheit oder Gesundheit, Schließung bis zur Behebung. -/
def schliessungAnzuordnen (stichtag : Datum) (mangel gefaehrdet : Bool) : Option Bool :=
  inFassung stichtag (mangel && gefaehrdet)

/-- Nur gefährdende Mängel führen zur Schließung. -/
theorem schliessung_faelle :
    schliessungAnzuordnen ⟨2027, 1, 1⟩ true false = some false ∧ schliessungAnzuordnen ⟨2027, 1, 1⟩ true true = some true ∧
    schliessungAnzuordnen ⟨2027, 1, 1⟩ false true = some false := by decide

/-! ## Strafen (§ 24) -/

/-- § 24 Abs 2: Höchstbetrag der Geldstrafe in Cent. -/
def strafeHoechstensCent (stichtag : Datum) : Option Nat :=
  inFassung stichtag 220000

/-- 2 200 Euro ab Inkrafttreten. -/
theorem strafhoehe : strafeHoechstensCent ⟨2027, 1, 1⟩ = some 220000 ∧ strafeHoechstensCent ⟨2014, 6, 23⟩ = none := by decide

end AustrianLawLean.StmkTanzG.Betrieb

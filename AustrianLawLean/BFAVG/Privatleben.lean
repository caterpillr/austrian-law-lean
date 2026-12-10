import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.AsylG.Aufenthaltsberechtigung

/-!
# Schutz des Privat- und Familienlebens bei Aufenthaltsbeendigung (§ 9 BFA-VG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. BFA-Verfahrensgesetz (BFA-VG) § 9 (`NOR40278181`). Eine Abfrage mit
`--datum 2030-01-01` liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht. Die geltende Fassung
stammt aus dem Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate:
* **§ 9 Abs 1 BFA-VG:** „Wird durch eine aufenthaltsbeendende Maßnahme in das Privat- oder Familienleben des Fremden eingegriffen, so ist die
  Erlassung der Entscheidung zulässig, wenn dies zur Erreichung der im Art. 8 Abs. 2 EMRK genannten Ziele dringend geboten ist.“
* **§ 9 Abs 2 BFA-VG** (Einleitung, Z 1 bis 9 gekürzt): „Bei der Beurteilung des Privat- und Familienlebens im Sinne des Art. 8 EMRK sind insbesondere zu
  berücksichtigen: 1. die Art und Dauer des bisherigen Aufenthaltes und die Frage, ob der bisherige Aufenthalt des Fremden rechtswidrig war, 2. das tatsächliche
  Bestehen eines Familienlebens, 3. die Schutzwürdigkeit des Privatlebens, 4. der Grad der Integration, 5. die Bindungen zum Heimatstaat des Fremden, 6. die
  strafgerichtliche Unbescholtenheit, 7. Verstöße gegen die öffentliche Ordnung, insbesondere im Bereich des Asyl-, Fremdenpolizei- und Einwanderungsrechts, 8.
  die Frage, ob das Privat- und Familienleben des Fremden in einem Zeitpunkt entstand, in dem sich die Beteiligten ihres unsicheren Aufenthaltsstatus bewusst
  waren, 9. die Frage, ob die Dauer des bisherigen Aufenthaltes des Fremden in den Behörden zurechenbaren überlangen Verzögerungen begründet ist.“
* **§ 9 Abs 3 BFA-VG:** „Über die Zulässigkeit der aufenthaltsbeendenden Maßnahme ist jedenfalls begründet, insbesondere im Hinblick darauf, ob diese gemäß
  Abs. 1 auf Dauer unzulässig ist, abzusprechen. Die Unzulässigkeit einer aufenthaltsbeendenden Maßnahme ist nur dann auf Dauer, wenn die ansonsten drohende
  Verletzung des Privat- und Familienlebens auf Umständen beruht, die ihrem Wesen nach nicht bloß vorübergehend sind. Dies ist insbesondere dann der Fall, wenn
  die aufenthaltsbeendende Maßnahme schon allein auf Grund des Privat- und Familienlebens im Hinblick auf österreichische Staatsbürger oder Personen, die über ein
  unionsrechtliches Aufenthaltsrecht oder ein unbefristetes Niederlassungsrecht (§ 45 oder §§ 51 ff NAG) verfügen, unzulässig wäre.“
* **§ 9 Abs 5 BFA-VG:** „Gegen einen Drittstaatsangehörigen, der vor Verwirklichung des maßgeblichen Sachverhaltes bereits fünf Jahre, aber noch nicht acht Jahre
  ununterbrochen und rechtmäßig im Bundesgebiet niedergelassen war, darf mangels eigener Mittel zu seinem Unterhalt, mangels ausreichenden
  Krankenversicherungsschutzes, mangels eigener Unterkunft oder wegen der Möglichkeit der finanziellen Belastung einer Gebietskörperschaft eine
  Rückkehrentscheidung gemäß §§ 52 Abs. 4 iVm 53 FPG nicht erlassen werden. Dies gilt allerdings nur, wenn der Drittstaatsangehörige glaubhaft macht, die Mittel
  zu seinem Unterhalt und seinen Krankenversicherungsschutz durch Einsatz eigener Kräfte zu sichern oder eine andere eigene Unterkunft beizubringen, und dies
  nicht aussichtslos scheint.“
* **§ 9 Abs 6 BFA-VG:** „Gegen einen Drittstaatsangehörigen, der vor Verwirklichung des maßgeblichen Sachverhaltes bereits acht Jahre ununterbrochen und
  rechtmäßig im Bundesgebiet niedergelassen war, darf eine Rückkehrentscheidung gemäß § 52 Abs. 4 FPG nur mehr erlassen werden, wenn die Voraussetzungen gemäß
  § 53 Abs. 3 FPG vorliegen. § 73 Strafgesetzbuch (StGB), BGBl. Nr. 60/1974 gilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BFA-VG §9" --gericht Vwgh --text` und `ris.py judikatur "FPG 2005 §46a" --gericht Vwgh --text` (je die ersten zehn Rechtssätze).
* **VwGH Ra 2022/17/0201 (ECLI:AT:VWGH:2025:RA2022170201.L02, Stammrechtssatz):** „Wurde gemäß § 9 Abs. 3 BFA-VG 2014 die dauerhafte Unzulässigkeit der
  Rückkehrentscheidung gemäß § 52 FrPolG 2005 festgestellt, ist ein Aufenthaltstitel nach § 55 AsylG 2005 zu erteilen (VwGH 12.11.2015, Ra 2015/21/0101). Wurde hingegen nur die vorübergehende Unzulässigkeit der
  Rückkehrentscheidung festgestellt, weil zu erwarten ist, dass jene Gründe, auf denen die ansonsten drohende Verletzung des Privat- und Familienlebens beruht, in absehbarer Zeit wegfallen werden, ist der Aufenthalt des Fremden im Bundesgebiet für den entsprechenden Zeitraum gemäß § 46a Abs. 1 Z 4 FrPolG 2005 geduldet (VwGH 28.4.2015, Ra 2014/18/0146).“
  Das Modell trägt das als `folge` ein.
* **VwGH Ra 2026/20/0426 (ECLI:AT:VWGH:2026:RA2026200426.L01, Stammrechtssatz):** „Wenn eine Interessenabwägung im Sinn des Art. 8 MRK ein Überwiegen der privaten oder familiären Interessen des Fremden gegenüber dem öffentlichen Interesse an einer Aufenthaltsbeendigung ergibt, hat eine
  Rückkehrentscheidung zu unterbleiben; zugleich ist in einem solchen Fall auszusprechen, ob die Erlassung einer Rückkehrentscheidung nur vorübergehend oder auf Dauer unzulässig ist.“ Im Weiteren sagt derselbe Rechtssatz, dass die Erteilung eines Titels nach § 55 AsylG 2005 bei dauernder Unzulässigkeit „von Amts wegen ‚zu prüfen‘“ ist. Das Modell nennt die Folge deshalb `titelNachAsylG55Pruefen` und nicht „Titel erteilt“.
* **VwGH Ra 2023/17/0076 (ECLI:AT:VWGH:2026:RA2023170076.L02, Stammrechtssatz):** „Dem Umstand, dass der Aufenthaltsstatus des Fremden ein unsicherer war, kommt zwar Bedeutung zu, er hat aber nicht zur Konsequenz, dass der während unsicheren Aufenthaltes
  erlangten Integration überhaupt kein Gewicht beizumessen ist“. Die Abwägung nach Abs 2 bleibt im Modell ein Parameter (`Abwaegung.dringendGeboten`).

Am 10. Dezember 2026 zusätzlich gesichtet (VwGH Ra 2023/22/0017 vom 17. 11. 2026, zu §§ 11 und 21 NAG, und Ra 2024/22/0067 vom
4. 11. 2026; die Rechtssätze verweisen auf Stammrechtssätze). Sie betreffen die Abwägung nach Abs 1 und 2, die im Modell Parameter ist;
am Modell ändert sich nichts:
* **Aufenthaltsdauer** (ECLI:AT:VWGH:2026:RA2023220017.L05, zu Abs 2 Z 1): „Einer Aufenthaltsdauer von weniger als fünf Jahren kommt für sich
  betrachtet noch keine maßgebliche Bedeutung für die durchzuführende Interessenabwägung zu“; auch kann „nicht gesagt werden“, dass
  „bei Unterschreiten einer bestimmten Mindestdauer des Aufenthalts in Österreich jedenfalls von einem deutlichen Überwiegen der öffentlichen
  Interessen an der Beendigung des Aufenthalts im Bundesgebiet gegenüber den gegenteiligen privaten Interessen auszugehen ist“. Die Fristen
  des Modells (60 und 96 Monate, `sperre`) sind die gesetzlichen Sperren des Abs 5 und 6, keine Schwelle der Abwägung; `Sperre.keine`
  sagt nur, dass Abs 5 und 6 nicht entgegenstehen, und das Modell schließt aus einer kürzeren Niederlassung nichts auf die Zulässigkeit.
* **Unterbrechung** (ECLI:AT:VWGH:2026:RA2023220017.L06): „Bei einer mehrjährigen Unterbrechung des Inlandsaufenthalts ist nicht (mehr) von
  einer vergleichbaren ‚Verdichtung‘ der persönlichen Interessen an einem Verbleib in Österreich auszugehen, wie bei einem durchgehenden
  langjährigen Aufenthalt“. Abs 5 und 6 verlangen „ununterbrochen“; das Modell zählt nur die Monate ununterbrochener Niederlassung
  (`Niedergelassen.monate`).
* **Trennung der Ehepartner** (ECLI:AT:VWGH:2026:RA2023220017.L08): „Eine Trennung der Ehepartner ist nur dann gerechtfertigt, wenn dem
  öffentlichen Interesse an der Vornahme einer aufenthaltsbeendenden Maßnahme ein sehr großes Gewicht beizumessen ist, wie etwa bei
  Straffälligkeit des Fremden“ […] „oder bei einer von Anfang an beabsichtigten Umgehung der Regelungen über eine geordnete Zuwanderung
  und den ‚Familiennachzug‘“. Wertung im Einzelfall (Parameter `Abwaegung.dringendGeboten`).
* **Zurückliegende Verurteilungen** (ECLI:AT:VWGH:2026:RA2023220017.L09, zu Abs 2 Z 6 und 7): „Unabhängig von einer allfälligen Tilgung ist die
  Berücksichtigung auch länger zurückliegender Verurteilungen bzw. des zugrunde liegenden strafbaren Verhaltens bei der Beurteilung der
  Gesamtpersönlichkeit des Fremden nicht zu beanstanden, da gemäß § 9 Abs. 2 Z 6 BFA-VG die Frage der strafgerichtlichen Unbescholtenheit
  für die Beurteilung des Privat- und Familienlebens heranzuziehen ist, ohne dass das Gesetz insofern für das zeitliche Zurückliegen
  (allfälliger Verurteilungen bzw. des zugrunde liegenden strafbaren Verhaltens) eine Grenze setzt“. Die Tilgung wirkt also unterschiedlich:
  In Abs 6 Satz 2 ordnet das Gesetz § 73 StGB an (Parameter `Niedergelassen.voraussetzungenAbs53Abs3`, siehe „Nicht modelliert“); in der
  Abwägung nach Abs 2 Z 6 ist sie nach diesem Rechtssatz keine Grenze. Das Modell rechnet die Abwägung nicht und ändert sich nicht.
* **Gefährdungsprognose** (Ra 2024/22/0067, ECLI:AT:VWGH:2026:RA2024220067.L01, im RIS auch unter § 9 BFA-VG): „Die damit erforderliche, auf
  den konkreten Fall abstellende individuelle Prognosebeurteilung ist jeweils anhand der Umstände des Einzelfalles vorzunehmen“; siehe
  `FPG.Rueckkehr` und `NAG.Voraussetzungen`.

## Modellannahmen (Lesart)

* **Die Abwägung nach Abs 1 und 2 ist Parameter.** Die neun Kriterien des Abs 2 sind „insbesondere“ zu berücksichtigen und führen zu einer Gesamtabwägung im Einzelfall; das Modell rechnet sie nicht aus. `Abwaegung.dringendGeboten` ist das Ergebnis dieser Abwägung. `abwaegungAusEMRK` bildet es
  aus dem allgemeinen Schema von Art 8 EMRK (`EMRK.Eingriff.pruefe`): Das ist eine Anwendung, gleichgesetzt wird „dringend geboten“ mit „gerechtfertigt“ im Sinn des Schemas.
  Ist die Prüfung nach Art 8 EMRK **offen** (eine Wertung nicht entschieden), gibt es keine Abwägung und keinen Ausspruch (`abwaegungAusEMRK` ist `none`, `abwaegungAusEMRK_offen`): aus einer offenen Wertung folgt weder „zulässig“ noch „unzulässig“.
  `Abwaegung` selbst führt die Ergebnisse der Gesamtabwägung (`dringendGeboten`) und die Dauer der Umstände als entschiedene `Bool` ohne Voreinstellung; sie auf `Wertung` umzustellen ist nicht Teil der Umstellung der Schablone (siehe „Nicht modelliert“).
* **Dauer in Monaten.** „Fünf Jahre“ und „acht Jahre“ in Abs 5 und 6 rechnet das Modell als 60 und 96 Monate ununterbrochener, rechtmäßiger Niederlassung vor Verwirklichung des maßgeblichen Sachverhalts; Tagesgenauigkeit ist nicht modelliert.
* **`Sperre.keine` heißt nur, dass Abs 5 und 6 nicht entgegenstehen.** Ob die Rückkehrentscheidung im Ganzen zulässig ist, entscheidet die Abwägung nach Abs 1 und 3 (und das Fremdenpolizeigesetz).
* Dass der Ausspruch nach Abs 3 „jedenfalls“ zu treffen ist, bildet `ausspruch` ab: Jeder Eingriff führt zu einem der drei Ausgänge `zulaessig`, `unzulaessigVorUebergehend`, `unzulaessigAufDauer`.

## Befunde

* **Drei Ausgänge, nie „offen“ (`ausspruch_nie_offen`):** Greift die Maßnahme ins Privat- oder Familienleben ein, ist sie nach Abs 1 entweder zulässig oder (vorübergehend oder auf Dauer) unzulässig; „dauerhaft“ liegt nach Abs 3 Satz 3 schon dann vor, wenn die Maßnahme wegen der Beziehung zu Österreichern oder Dauerberechtigten unzulässig wäre
  (`bezug_dauerhaft_berechtigter_dauerhaft`).
* **Folge je Ausspruch (`folge_vorUebergehend`, `folge_dauerhaft`):** Nur die dauernde Unzulässigkeit führt zum Titel nach § 55 AsylG (`dauerhaft_fuehrt_zu_titel`), die vorübergehende zur Duldung nach § 46a Abs 1 Z 4 FPG, die Zulässigkeit zu keiner Folge.
* **Acht Jahre schützen vor der Rückkehrentscheidung nach § 52 Abs 4 (`acht_jahre_ohne_abs53_gesperrt`):** Wer vor dem maßgeblichen Sachverhalt acht Jahre ununterbrochen und rechtmäßig niedergelassen war, ist es ohne die Voraussetzungen des § 53 Abs 3 FPG, ganz gleich aus welchem Grund. Zwischen fünf und acht Jahren sperrt nur der Mangel an Mitteln, Versicherung oder Unterkunft
  (`fuenf_bis_acht_nur_mittel`), und nur bei glaubhaft gemachter eigener Kraft (`ohne_glaubhaftmachung_keine_sperre`).

## Nicht modelliert

* Die Kriterien des Abs 2 im Einzelnen und ihre Gewichtung, Abs 4 (aufgehoben), die Frage, ob eine Maßnahme „aufenthaltsbeendend“ ist, die Durchführung der Abwägung im Verfahren (Begründung, Verhandlung) und das Zusammenspiel mit den Schranken anderer Gesetze (etwa § 52 Abs 4 FPG und § 11 NAG im Einzelnen).
* Offene Wertungen in `Abwaegung` selbst (`dringendGeboten`, `umstaendeDauerhaft`, `bezugDauerhaftBerechtigter`): Sie sind entschiedene `Bool` ohne Voreinstellung; ein Offen-Ausgang für den `Ausspruch` besteht nur über `abwaegungAusEMRK` (offene Prüfung nach Art 8 EMRK ergibt keine Abwägung).
* Die Tilgung nach § 73 StGB (Abs 6 Satz 2): Der Parameter `voraussetzungenAbs53Abs3` setzt voraus, dass der Aufrufer sie schon berücksichtigt hat.
  Für die Abwägung nach Abs 2 Z 6 gilt das nicht: dort ist eine Tilgung nach VwGH Ra 2023/22/0017 (siehe Rechtsprechung) keine Grenze.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BFAVG.Privatleben

/-- Ausspruch nach § 9 Abs 1 und 3 BFA-VG über die Zulässigkeit einer aufenthaltsbeendenden Maßnahme. `keinEingriff` heißt nur, dass § 9 nicht zu prüfen ist; es ist keine Aussage,
    dass die Maßnahme sonst erlaubt wäre. -/
inductive Ausspruch where
  | keinEingriff
  | zulaessig
  | unzulaessigVorUebergehend
  | unzulaessigAufDauer
  deriving DecidableEq, Repr

/-- Sachverhalt für Abs 1 und 3; die Wertungen sind Parameter. -/
structure Abwaegung where
  /-- Greift die Maßnahme in das Privat- oder Familienleben des Fremden ein (Abs 1)? -/
  eingriff : Bool
  /-- Ergebnis der Gesamtabwägung nach Abs 1 und 2: Ist der Eingriff zur Erreichung der Ziele des Art 8 Abs 2 EMRK dringend geboten? -/
  dringendGeboten : Bool
  /-- Abs 3 Satz 2: Beruht die ansonsten drohende Verletzung auf Umständen, die „ihrem Wesen nach nicht bloß vorübergehend“ sind? -/
  umstaendeDauerhaft : Bool
  /-- Abs 3 Satz 3: Wäre die Maßnahme schon allein wegen des Privat- und Familienlebens im Hinblick auf österreichische Staatsbürger oder Personen mit unionsrechtlichem
      Aufenthaltsrecht oder unbefristetem Niederlassungsrecht unzulässig? -/
  bezugDauerhaftBerechtigter : Bool
  deriving DecidableEq, Repr

/-- Abs 3 Sätze 2 und 3: Die Unzulässigkeit ist auf Dauer, wenn die Umstände nicht bloß vorübergehend sind; „insbesondere“ (hinreichend) auch beim Bezug zu Österreichern und
    Dauerberechtigten. -/
def dauerhaft (a : Abwaegung) : Bool := a.umstaendeDauerhaft || a.bezugDauerhaftBerechtigter

/-- Abs 1 und 3: Greift die Maßnahme nicht ein, ist § 9 nicht einschlägig; sonst ist sie zulässig, wenn sie dringend geboten ist, und andernfalls unzulässig, auf Dauer oder
    vorübergehend. -/
def ausspruch (a : Abwaegung) : Ausspruch :=
  if a.eingriff = false then .keinEingriff
  else if a.dringendGeboten then .zulaessig
  else if dauerhaft a then .unzulaessigAufDauer
  else .unzulaessigVorUebergehend

/-- Folge des Ausspruchs nach der Rechtsprechung (VwGH Ra 2022/17/0201): Duldung nach § 46a Abs 1 Z 4 FPG bei vorübergehender, Prüfung eines Titels nach § 55 AsylG (§ 58 Abs 2 AsylG) bei dauernder Unzulässigkeit. -/
inductive Folge where
  | keine
  | duldungNach46aAbs1Z4
  | titelNachAsylG55Pruefen
  deriving DecidableEq, Repr

/-- Die Folge je Ausspruch (Rechtsprechung, nicht Gesetzeswortlaut des § 9). -/
def folge : Ausspruch → Folge
  | .unzulaessigVorUebergehend => .duldungNach46aAbs1Z4
  | .unzulaessigAufDauer => .titelNachAsylG55Pruefen
  | .zulaessig => .keine
  | .keinEingriff => .keine

/-- Anschluss an Art 8 EMRK: Die Abwägung aus dem allgemeinen Schema (`EMRK.Eingriff.pruefe` mit `EMRK.Eingriff.art8`): „dringend geboten“ gleichgesetzt mit „gerechtfertigt“ (Anwendung).
    Ist die Prüfung nach Art 8 EMRK **offen** (Schutzbereich, gesetzliche Grundlage, Zielverfolgung oder Verhältnismäßigkeit nicht entschieden), gibt es **keine** Abwägung (`none`):
    Aus einer offenen Wertung folgt weder „dringend geboten“ noch „nicht dringend geboten“, also auch kein Ausspruch. Bei entschiedenen Wertungen ist die Abwägung dieselbe wie
    bisher (Eingriff, wenn Schutzbereich und Eingriff gegeben sind; dringend geboten genau bei „gerechtfertigt“). Das ist **vorsichtig**: Ist der Schutzbereich
    offen und fehlt der Eingriff (`Sachverhalt.eingriff` ist `false`), stünde „kein Eingriff“ in jeder Verfeinerung fest, die Abwägung bleibt trotzdem `none`
    (Review vom 10. 12. 2026, Hinweis). **Stille Annahme (nicht Teil der Umstellung):** `bezugDauerhaftBerechtigter` ist hier fest `false`; ob die Maßnahme
    schon allein wegen des Privat- und Familienlebens im Hinblick auf Österreicher oder Dauerberechtigte unzulässig wäre (Abs 3 Satz 3), prüft diese Brücke nicht
    und nimmt „nein“ an; „auf Dauer“ hängt damit allein am Parameter `dauerhaft`. -/
def abwaegungAusEMRK (s : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel) (dauerhaft : Bool) : Option Abwaegung :=
  match EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s with
  | .offen _ => none
  | e => some
      { eingriff := !(decide (e = .nichtBetroffen) || decide (e = .keinEingriff))
        dringendGeboten := decide (e = .gerechtfertigt)
        umstaendeDauerhaft := dauerhaft
        bezugDauerhaftBerechtigter := false }

/-- Ist die Prüfung nach Art 8 EMRK offen, gibt es keine Abwägung und damit keinen Ausspruch (nie „zulässig“ aus „offen“). -/
theorem abwaegungAusEMRK_offen (s : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel) (dauerhaft : Bool) (st : EMRK.Eingriff.Stufe)
    (h : EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s = .offen st) : abwaegungAusEMRK s dauerhaft = none := by
  simp [abwaegungAusEMRK, h]

/-- Ist die Prüfung nach Art 8 EMRK entschieden (nicht offen), gibt es eine Abwägung, und deren „dringend geboten“ ist genau
    „gerechtfertigt“. -/
theorem abwaegungAusEMRK_entschieden (s : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel) (dauerhaft : Bool)
    (h : ∀ st, EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s ≠ .offen st) :
    ∃ a, abwaegungAusEMRK s dauerhaft = some a ∧
      (a.dringendGeboten = true ↔ EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s = .gerechtfertigt) := by
  unfold abwaegungAusEMRK
  generalize hp : EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s = e
  cases e with
  | offen st => exact absurd hp (h st)
  | nichtBetroffen => exact ⟨_, rfl, by simp⟩
  | keinEingriff => exact ⟨_, rfl, by simp⟩
  | verletzt m => exact ⟨_, rfl, by simp⟩
  | gerechtfertigt => exact ⟨_, rfl, by simp⟩

/-- Abs 1 und 3 („jedenfalls“): Der Ausspruch ist immer einer der vier Ausgänge, und wo ein Eingriff vorliegt, nie `keinEingriff`. -/
theorem ausspruch_nie_offen (a : Abwaegung) (h : a.eingriff = true) : ausspruch a ≠ .keinEingriff := by
  cases hd : a.dringendGeboten <;> cases hu : dauerhaft a <;> simp [ausspruch, h, hd, hu]

/-- Abs 3 Satz 3: Der Bezug zu Österreichern oder Dauerberechtigten macht die Unzulässigkeit stets zu einer auf Dauer. -/
theorem bezug_dauerhaft_berechtigter_dauerhaft (a : Abwaegung) (he : a.eingriff = true) (hd : a.dringendGeboten = false)
    (hb : a.bezugDauerhaftBerechtigter = true) : ausspruch a = .unzulaessigAufDauer := by
  simp [ausspruch, dauerhaft, he, hd, hb]

/-- Ist der Eingriff dringend geboten, so ist die Maßnahme zulässig, ob die Umstände dauerhaft sind oder nicht. -/
theorem dringend_geboten_zulaessig (a : Abwaegung) (he : a.eingriff = true) (hd : a.dringendGeboten = true) :
    ausspruch a = .zulaessig := by
  simp [ausspruch, he, hd]

/-- Befund: Die Folge `titelNachAsylG55Pruefen` gibt es nur bei dauernder Unzulässigkeit, die Duldung nur bei vorübergehender. -/
theorem folge_vorUebergehend : folge .unzulaessigVorUebergehend = .duldungNach46aAbs1Z4 := rfl

/-- Befund: Dauernde Unzulässigkeit führt zur Prüfung des Titels nach § 55 AsylG. -/
theorem folge_dauerhaft : folge .unzulaessigAufDauer = .titelNachAsylG55Pruefen := rfl

/-- Anschluss `AsylG.Aufenthaltsberechtigung`: Gilt die Rückkehrentscheidung auf Dauer als unzulässig, ist der Titel nach § 55 AsylG gegeben (mit Modul 1 oder Erwerb die „Aufenthaltsberechtigung plus“,
    sonst die „Aufenthaltsberechtigung“); bei bloß vorübergehender Unzulässigkeit gibt es keinen Titel nach § 55. -/
theorem dauerhaft_fuehrt_zu_titel (m : Bool) :
    AsylG.Aufenthaltsberechtigung.titel55
      (Grundlagen.Wertung.Wertung.ofBool (decide (folge .unzulaessigAufDauer = .titelNachAsylG55Pruefen))) m ≠ .keinTitel ∧
    AsylG.Aufenthaltsberechtigung.titel55
      (Grundlagen.Wertung.Wertung.ofBool (decide (folge .unzulaessigVorUebergehend = .titelNachAsylG55Pruefen))) m = .keinTitel := by
  cases m <;> decide

/-! ## Abs 5 und 6: Schutz nach langer Niederlassung -/

/-- Wer vor dem maßgeblichen Sachverhalt wie lange niedergelassen war (Abs 5, 6). -/
structure Niedergelassen where
  /-- Monate ununterbrochener, rechtmäßiger Niederlassung vor Verwirklichung des maßgeblichen Sachverhalts. -/
  monate : Nat
  /-- Abs 5 Satz 2: Hat der Drittstaatsangehörige glaubhaft gemacht, Mittel, Krankenversicherungsschutz oder Unterkunft durch eigene Kräfte zu sichern, und scheint das nicht aussichtslos? -/
  glaubhaftEigeneKraefte : Bool
  /-- Abs 6: Liegen die Voraussetzungen des § 53 Abs 3 FPG vor (unter Berücksichtigung der Tilgung nach § 73 StGB)? -/
  voraussetzungenAbs53Abs3 : Bool
  deriving DecidableEq, Repr

/-- Der Grund, auf den die Rückkehrentscheidung nach § 52 Abs 4 FPG gestützt werden soll. -/
inductive Grund where
  /-- Mangel an Mitteln zum Unterhalt, an Krankenversicherungsschutz oder an Unterkunft, oder Möglichkeit der finanziellen Belastung einer Gebietskörperschaft (Abs 5). -/
  | mangelMittelVersicherungUnterkunft
  | andererGrund
  deriving DecidableEq, Repr

/-- Ob Abs 5 oder Abs 6 der Rückkehrentscheidung nach § 52 Abs 4 FPG entgegensteht. `keine` heißt nur: kein Hindernis aus Abs 5 und 6. -/
inductive Sperre where
  | keine
  | durchAbs5
  | durchAbs6
  deriving DecidableEq, Repr

/-- Abs 5 und 6: Ab 96 Monaten (acht Jahre) nur mit den Voraussetzungen des § 53 Abs 3 FPG; ab 60 Monaten (fünf Jahre) nicht wegen Mangels an Mitteln, Versicherung oder Unterkunft, sofern glaubhaft gemacht. -/
def sperre (n : Niedergelassen) (g : Grund) : Sperre :=
  if 96 ≤ n.monate then (if n.voraussetzungenAbs53Abs3 then .keine else .durchAbs6)
  else if 60 ≤ n.monate then (if g = .mangelMittelVersicherungUnterkunft && n.glaubhaftEigeneKraefte then .durchAbs5 else .keine)
  else .keine

/-- Unter fünf Jahren hindert weder Abs 5 noch Abs 6. -/
theorem unter_fuenf_jahren_keine_sperre (n : Niedergelassen) (g : Grund) (h : n.monate < 60) : sperre n g = .keine := by
  unfold sperre
  have h1 : ¬ 96 ≤ n.monate := by omega
  have h2 : ¬ 60 ≤ n.monate := by omega
  simp [h1, h2]

/-- Acht Jahre: Ohne die Voraussetzungen des § 53 Abs 3 FPG darf die Rückkehrentscheidung nach § 52 Abs 4 FPG nicht erlassen werden, aus welchem Grund auch immer. -/
theorem acht_jahre_ohne_abs53_gesperrt (n : Niedergelassen) (g : Grund) (h : 96 ≤ n.monate)
    (hv : n.voraussetzungenAbs53Abs3 = false) : sperre n g = .durchAbs6 := by
  simp [sperre, h, hv]

/-- Fünf bis unter acht Jahre: Ein anderer Grund als der Mangel an Mitteln, Versicherung oder Unterkunft wird von Abs 5 nicht gesperrt. -/
theorem fuenf_bis_acht_nur_mittel (n : Niedergelassen) (h1 : 60 ≤ n.monate) (h2 : n.monate < 96) :
    sperre n .andererGrund = .keine := by
  have h3 : ¬ 96 ≤ n.monate := by omega
  simp [sperre, h1, h3]

/-- Abs 5 Satz 2: Ohne Glaubhaftmachung der eigenen Kraft sperrt der Mangel nicht. -/
theorem ohne_glaubhaftmachung_keine_sperre (n : Niedergelassen) (h1 : 60 ≤ n.monate) (h2 : n.monate < 96)
    (hg : n.glaubhaftEigeneKraefte = false) (g : Grund) : sperre n g = .keine := by
  have h3 : ¬ 96 ≤ n.monate := by omega
  simp [sperre, h1, h3, hg]

/-- Abs 6: Wer acht Jahre niedergelassen war und die Voraussetzungen des § 53 Abs 3 FPG erfüllt, wird von Abs 6 nicht gesperrt (er bleibt aber der Abwägung nach Abs 1 unterworfen). -/
theorem acht_jahre_mit_abs53_keine_sperre (n : Niedergelassen) (g : Grund) (h : 96 ≤ n.monate)
    (hv : n.voraussetzungenAbs53Abs3 = true) : sperre n g = .keine := by
  simp [sperre, h, hv]

/-! ## Beispiele (alle Ausgänge) -/

/-- Beispielsachverhalt: Eingriff, nicht dringend geboten, Umstände vorübergehend. -/
def vorUebergehend : Abwaegung := ⟨true, false, false, false⟩

/-- Beispiele für alle vier Ausgänge von `ausspruch` und die Folgen: kein Eingriff; zulässig; vorübergehend unzulässig (etwa Krankheit des Kindes, die enden wird); auf Dauer
    unzulässig (die Beziehung zu einer österreichischen Staatsbürgerin, unabhängig von der Abwägung der Umstände). -/
theorem ausspruch_beispiele :
    ausspruch ⟨false, false, false, false⟩ = .keinEingriff ∧
    ausspruch ⟨true, true, false, false⟩ = .zulaessig ∧
    ausspruch vorUebergehend = .unzulaessigVorUebergehend ∧
    ausspruch ⟨true, false, true, false⟩ = .unzulaessigAufDauer ∧
    ausspruch ⟨true, false, false, true⟩ = .unzulaessigAufDauer ∧
    folge (ausspruch vorUebergehend) = .duldungNach46aAbs1Z4 ∧
    folge (ausspruch ⟨true, false, true, false⟩) = .titelNachAsylG55Pruefen ∧
    folge (ausspruch ⟨true, true, false, false⟩) = .keine := by
  decide

/-- Beispiele für alle Ausgänge von `sperre`: 59 Monate keine Sperre; 60 Monate sperrt den Mangel (glaubhaft), nicht einen anderen Grund und nicht ohne Glaubhaftmachung; 95 Monate dasselbe; 96 Monate sperrt ohne § 53 Abs 3 FPG,
    mit § 53 Abs 3 FPG nicht. -/
theorem sperre_beispiele :
    sperre ⟨59, true, false⟩ .mangelMittelVersicherungUnterkunft = .keine ∧
    sperre ⟨60, true, false⟩ .mangelMittelVersicherungUnterkunft = .durchAbs5 ∧
    sperre ⟨60, true, false⟩ .andererGrund = .keine ∧
    sperre ⟨60, false, false⟩ .mangelMittelVersicherungUnterkunft = .keine ∧
    sperre ⟨95, true, false⟩ .mangelMittelVersicherungUnterkunft = .durchAbs5 ∧
    sperre ⟨96, true, false⟩ .andererGrund = .durchAbs6 ∧
    sperre ⟨96, true, true⟩ .andererGrund = .keine := by
  decide

/-- Anschluss an Art 8 EMRK (Anwendung): Ist die Rückkehrentscheidung nach dem Schema des Art 8 EMRK verhältnismäßig, ist sie nach § 9 Abs 1 „dringend geboten“ (zulässig); ist sie unverhältnismäßig, ist sie unzulässig, dauerhaft nur mit
    dauerhaften Umständen. Ist die Abwägung (Verhältnismäßigkeit) oder der Schutzbereich nicht entschieden, gibt es keinen Ausspruch (`none`). -/
theorem emrk_anschluss :
    (abwaegungAusEMRK (AsylG.Aufenthaltsberechtigung.rueckkehr .ja .ja) false).map ausspruch = some .zulaessig ∧
    (abwaegungAusEMRK (AsylG.Aufenthaltsberechtigung.rueckkehr .ja .nein) false).map ausspruch = some .unzulaessigVorUebergehend ∧
    (abwaegungAusEMRK (AsylG.Aufenthaltsberechtigung.rueckkehr .ja .nein) true).map ausspruch = some .unzulaessigAufDauer ∧
    (abwaegungAusEMRK (AsylG.Aufenthaltsberechtigung.rueckkehr .nein .nein) false).map ausspruch = some .keinEingriff ∧
    (abwaegungAusEMRK (AsylG.Aufenthaltsberechtigung.rueckkehr .ja .offen) false).map ausspruch = none ∧
    (abwaegungAusEMRK (AsylG.Aufenthaltsberechtigung.rueckkehr .offen .nein) false).map ausspruch = none := by
  decide

end AustrianLawLean.BFAVG.Privatleben

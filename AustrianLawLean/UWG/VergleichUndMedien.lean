import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Vergleichende Werbung und Haftung der Medien für fremde Werbung (§§ 2a und 3, § 2 Abs 7 und § 4 Abs 2 UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 2a (`NOR40245449`), § 3 (`NOR40091890`). Dazu § 2 Abs 7 (`NOR40279748`) und § 4 Abs 2 (`NOR40091891`).

* **Vergleichen ist erlaubt,** auch mit Namen des Mitbewerbers, solange der Vergleich nicht irreführt, herabsetzt oder sonst unlauter ist. Dass seine Tatsachen stimmen, muss der Werbende beweisen.
* **Zeitungen haften kaum für Inserate.** Verboten werden kann ihnen nur eine irreführende Empfehlung, die wie ein Beitrag der Redaktion aussieht.
* **Schadenersatz** schuldet ein Medium nur, wenn es die Anzeige prüfen musste. Bei klar erkennbaren bezahlten Anzeigen muss es das nicht. Ob es andere immer prüfen muss, ist offen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz): § 2a 9, § 3 11, § 4 2. VwGH und VfGH: je 0. Drei Treffer zu § 2a betreffen das Tabakgesetz.

* **OGH RS0124071:** Vergleichende Werbung ‚ist gemäß §2a Abs 1 UWG idgF zulässig, wenn sie nicht gegen § 2 UWG idgF verstößt‘.
* **OGH RS0116971 (zuletzt 4 Ob 223/22f):** Bei vergleichender Werbung trifft den Werbenden ‚in jedem Fall die Beweislast für die Richtigkeit von in der Werbung enthaltenen Tatsachenbehauptungen‘; sonst nur, wenn eine Interessenabwägung dafür spricht.
* **OGH RS0129971 (4 Ob 209/14k):** Der Vergleich muss sich auf ‚wesentliche, relevante, nachprüfbare und typische Eigenschaften‘ beziehen; reine Werturteile genügen nicht (Art 4 lit c der Richtlinie 2006/114/EG). Volltext gelesen: Mit „gutem Journalismus“ darf eine Zeitung werben, aber nicht mit besserem als dem der Konkurrentin. Ob das anders ist, wenn die Werbung konkrete Gründe nennt, hat der OGH offengelassen. »Ein anderer Maßstab« gilt, wenn ein Mitbewerber »an einer Debatte teilnimmt, die auch öffentliche Interessen betrifft« (mit Verweis auf 4 Ob 98/07a).
* **OGH RS0126783:** Die Marke des anderen zu nennen ist nur gerechtfertigt, wenn es für die sachliche Information nötig ist. **RS0126782:** Einen zulässigen Vergleich kann der Inhaber der Marke nicht verbieten.
* **OGH RS0078620 (zuletzt 4 Ob 117/21s):** § 3 schließt den Unterlassungsanspruch für Inserate aus, in denen ‚nicht die Zeitung, sondern der Inserent zum Publikum spricht‘, ob bezahlt oder nicht.
* **OGH RS0078612:** Das gilt auch, wenn den Herausgeber ein Verschulden trifft. **RS0078616:** Auch dann, wenn ihm bekannt war, dass die Anzeige falsch ist.
* **OGH RS0078583:** Klagen kann nur ein Mitbewerber des empfohlenen Unternehmens oder ein zuständiger Verband. Beteiligt sich die Zeitung an der Werbung, um den eigenen Absatz zu fördern, haftet sie selbst nach § 2.
* **OGH RS0124066:** § 3 greift auch, wenn der Artikel die Mitbewerber der empfohlenen Unternehmen pauschal herabsetzt.

## Befunde

* **Wer vergleicht, muss beweisen** (`uwg_vergleich_beweislast`): Bei anderer Werbung hängt die Beweislast vom Einzelfall ab, beim Vergleich nicht.
* **Der Umgang mit dem Inserat hängt nicht am Wissen der Zeitung** (`uwg_zeitung_empfehlung`): Auch wer weiß, dass das Inserat lügt, kann nach § 3 nicht auf Unterlassung geklagt werden.

## Auslegung

* **„erkennbar macht“** (§ 2a Abs 1): Lässt die Werbung keinen Mitbewerber erkennen, sagt § 2a nichts (`nichtGeregelt`); dann gelten nur die allgemeinen Regeln.
* **Objektiver Vergleich:** Das Erfordernis steht nicht im Text des § 2a. Der OGH liest es aus der Richtlinie (RS0129971); das Modell folgt ihm. In einer Debatte, die auch öffentliche Interessen betrifft, gilt ein anderer Maßstab; dann ist `objektiv` nicht streng zu prüfen.
* **§ 2 Abs 7 verweist auf § 4 Abs 2.** Dort steht nur, wann ein Medium **nicht** prüfen muss: wenn die Ankündigung deutlich als bezahlt zu erkennen ist. Ob es sonst immer prüfen muss, sagt der Text nicht. Das Modell antwortet dann `offen`.
* **§ 3** nennt nur Zeitungen. Für andere Medien ist das Ergebnis `offen`.

## Zeitlicher Bereich

* § 2a gilt seit 12. Dezember 2007 als eigener Paragraph (§ 44 Abs 7), seit 23. April 2015 ohne die Regel über Sonderangebote (alte Fassung `NOR40091889`). Am 20. Juli 2022 kam nur der Verweis auf § 16 Abs 2 dazu (§ 44 Abs 13). Das Modul rechnet die geltende Fassung.

## Nicht modelliert

* Ob ein Verstoß gegen §§ 1, 1a, 2, 7 oder 9 vorliegt, rechnen `UWG.Geschaeftspraktik` und `UWG.Ansprueche`; hier ist es eine Eingabe.
* Die Regel über den Vergleich mit Sonderangeboten, die bis 22. April 2015 galt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2a und 3, § 2 Abs 7, § 4 Abs 2 UWG (vergleichende Werbung, Beweislast, Haftung von Zeitungen und Medien) | `uwg_vergleich_erlaubt`, `uwg_vergleich_beweislast`, `uwg_ursprungsbezeichnung`, `uwg_zeitung_empfehlung`, `uwg_wer_klagt_bei_empfehlung`, `uwg_schadenersatz_medium`

namespace AustrianLawLean.UWG.VergleichUndMedien

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Vergleichende Werbung (§ 2a) -/

/-- Eine Werbung, die mit anderen vergleicht. -/
structure Vergleich where
  /-- Sie macht unmittelbar oder mittelbar einen Mitbewerber oder seine Waren oder Leistungen erkennbar. -/
  mitbewerberErkennbar : Wertung
  /-- Sie verstößt gegen §§ 1, 1a, 2, 7 oder 9 Abs 1 bis 3: Sie ist unlauter, aggressiv, irreführend, herabsetzend oder missbraucht ein Kennzeichen. -/
  verstoss : Wertung
  /-- Sie vergleicht wesentliche und nachprüfbare Eigenschaften, nicht nur Werturteile (RS0129971). Milder ist der Maßstab, wenn der Mitbewerber an einer Debatte von öffentlichem Interesse teilnimmt (4 Ob 209/14k). -/
  objektiv : Wertung
  deriving DecidableEq, Repr

/-- § 2a Abs 1: Ist die vergleichende Werbung zulässig? `besteht`: zulässig. `ausgeschlossen`: verboten. `nichtGeregelt`: kein Vergleich im Sinn des § 2a.
    * @key p2a/abs1 -/
def Vergleich.zulaessig (v : Vergleich) : Ausgang :=
  match v.mitbewerberErkennbar with
  | .nein => .nichtGeregelt
  | erkennbar => match und v.objektiv (nicht v.verstoss) with
    | .ja => if erkennbar = .ja then .besteht else .offen
    | .nein => if erkennbar = .ja then .ausgeschlossen else .offen
    | .offen => .offen

/-- ‚Unser Kaffee kostet 2 Euro weniger als der von Firma M‘, und das stimmt. -/
def preisvergleich : Vergleich := ⟨.ja, .nein, .ja⟩

/-- Der wahre Preisvergleich ist erlaubt. Ist er irreführend oder besteht er nur aus Werturteilen (‚schmeckt besser als M‘), ist er es nicht. Ohne erkennbaren Mitbewerber sagt § 2a nichts. -/
theorem uwg_vergleich_erlaubt :
    preisvergleich.zulaessig = .besteht ∧ { preisvergleich with verstoss := .ja }.zulaessig = .ausgeschlossen ∧ { preisvergleich with objektiv := .nein }.zulaessig = .ausgeschlossen ∧ { preisvergleich with mitbewerberErkennbar := .nein, verstoss := .ja }.zulaessig = .nichtGeregelt ∧
    { preisvergleich with verstoss := .offen }.zulaessig = .offen ∧ { preisvergleich with mitbewerberErkennbar := .offen }.zulaessig = .offen ∧ { preisvergleich with mitbewerberErkennbar := .offen, verstoss := .ja }.zulaessig = .offen := by
  decide

/-- § 2a Abs 4 mit § 1 Abs 5: Muss der Werbende beweisen, dass seine Tatsachen stimmen? Bei vergleichender Werbung immer (RS0116971), sonst wenn es nach den Umständen angemessen ist.
    * @key p2a/abs4 -/
def werbenderBeweist (vergleichend angemessen : Wertung) : Wertung := oder vergleichend angemessen

/-- Wer mit einem Mitbewerber vergleicht, muss die Zahlen beweisen, auch wenn das im Einzelfall unangemessen scheint. Bei anderer Werbung kommt es auf den Einzelfall an. -/
theorem uwg_vergleich_beweislast :
    werbenderBeweist .ja .nein = .ja ∧ werbenderBeweist .nein .nein = .nein ∧ werbenderBeweist .nein .ja = .ja ∧ werbenderBeweist .nein .offen = .offen := by
  decide

/-- Was jemand wegen eines Vergleichs verlangen kann. -/
inductive Verlangen where
  /-- Unterlassung. -/
  | unterlassung
  /-- Schadenersatz. -/
  | schadenersatz
  deriving DecidableEq, Repr

/-- § 2a Abs 2 und 3: Besteht der Anspruch, weil Waren mit Ursprungsbezeichnung (etwa ‚Steirisches Kürbiskernöl‘) mit Waren ohne dieselbe Bezeichnung verglichen werden? `imGeschaeftsverkehr`: im geschäftlichen Verkehr.
    * @key p2a/abs2
    * @key p2a/abs3 -/
def ursprungsvergleich (imGeschaeftsverkehr mitUrsprungsbezeichnung gleicheBezeichnung verschulden schaden : Wertung) (v : Verlangen) : Ausgang :=
  let verstoss := und imGeschaeftsverkehr (und mitUrsprungsbezeichnung (nicht gleicheBezeichnung))
  match v with
  | .unterlassung => folgeWenn verstoss
  | .schadenersatz => folgeWenn (und verstoss (und verschulden schaden))

/-- Vergleicht jemand sein Kürbiskernöl mit dem geschützten steirischen, kann das verboten werden. Schadenersatz gibt es nur bei Verschulden. Werden zwei steirische Öle verglichen, ist das kein Verstoß. -/
theorem uwg_ursprungsbezeichnung :
    ursprungsvergleich .ja .ja .nein .nein .ja .unterlassung = .besteht ∧ ursprungsvergleich .ja .ja .nein .nein .ja .schadenersatz = .nichtGeregelt ∧ ursprungsvergleich .ja .ja .nein .ja .ja .schadenersatz = .besteht ∧ ursprungsvergleich .ja .ja .nein .ja .nein .schadenersatz = .nichtGeregelt ∧ ursprungsvergleich .ja .ja .ja .ja .ja .unterlassung = .nichtGeregelt ∧ ursprungsvergleich .ja .nein .nein .ja .ja .unterlassung = .nichtGeregelt ∧ ursprungsvergleich .nein .ja .nein .ja .ja .unterlassung = .nichtGeregelt := by
  decide

/-! ## Zeitungen und andere Medien (§ 3, § 2 Abs 7, § 4 Abs 2) -/

/-- Eine Mitteilung in einer Zeitung oder einem anderen Medium. -/
structure Mitteilung where
  /-- Sie steht in einer Zeitung. -/
  inZeitung : Bool
  /-- Sie enthält eine falsche Angabe im Rahmen einer irreführenden Geschäftspraktik. -/
  irrefuehrend : Wertung
  /-- Sie empfiehlt ein anderes Unternehmen und sieht aus wie ein Beitrag der Redaktion. -/
  redaktionelleEmpfehlung : Wertung
  /-- Das Medium hat sich an der Werbung beteiligt, um den eigenen Absatz zu fördern (RS0078583). -/
  eigeneBeteiligung : Wertung
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Kann vom Herausgeber oder Eigentümer Unterlassung der Veröffentlichung verlangt werden? Bei bloßen Inseraten `ausgeschlossen`, auch wenn er sie als falsch kennt (RS0078616). Hat er sich beteiligt, haftet er nach § 2.
    * @key p3/abs1 -/
def Mitteilung.unterlassung (m : Mitteilung) : Ausgang :=
  match m.irrefuehrend, oder m.redaktionelleEmpfehlung m.eigeneBeteiligung with
  | .nein, _ => .nichtGeregelt
  | .ja, .ja => if m.inZeitung || m.eigeneBeteiligung = .ja then .besteht else .offen
  | .ja, .nein => if m.inZeitung then .ausgeschlossen else .offen
  | _, _ => .offen

/-- Ein falsches Inserat, erkennbar vom Inserenten. -/
def inserat : Mitteilung := ⟨true, .ja, .nein, .nein⟩

/-- Gegen die Zeitung kann man bei einem falschen Inserat nicht vorgehen, wohl aber bei einer falschen Empfehlung, die wie ein Artikel aussieht, oder wenn sie selbst mitwirbt. Ob das für andere Medien auch gilt, sagt § 3 nicht. -/
theorem uwg_zeitung_empfehlung :
    inserat.unterlassung = .ausgeschlossen ∧ { inserat with redaktionelleEmpfehlung := .ja }.unterlassung = .besteht ∧ { inserat with eigeneBeteiligung := .ja }.unterlassung = .besteht ∧ { inserat with redaktionelleEmpfehlung := .ja, irrefuehrend := .nein }.unterlassung = .nichtGeregelt ∧ { inserat with redaktionelleEmpfehlung := .offen }.unterlassung = .offen ∧
    { inserat with inZeitung := false }.unterlassung = .offen ∧ { inserat with inZeitung := false, redaktionelleEmpfehlung := .ja }.unterlassung = .offen ∧ { inserat with inZeitung := false, eigeneBeteiligung := .ja }.unterlassung = .besteht := by
  decide

/-- Wer gegen die Zeitung klagen will. -/
inductive Klaeger where
  /-- Mitbewerber des Unternehmens, das empfohlen wird. -/
  | mitbewerberDesEmpfohlenen
  /-- Mitbewerber der Zeitung, also eine andere Zeitung. -/
  | mitbewerberDerZeitung
  /-- Vereinigung zur Förderung wirtschaftlicher Interessen von Unternehmern, deren Interessen berührt sind. -/
  | unternehmerverband
  /-- Ein Verbraucher. -/
  | verbraucher
  deriving DecidableEq, Repr

/-- § 3 Abs 2 mit § 14 Abs 1 erster Satz: Kann diese Person nach § 3 klagen?
    * @key p3/abs2 -/
def Klaeger.nach3 (k : Klaeger) : Bool := decide (k = .mitbewerberDesEmpfohlenen ∨ k = .unternehmerverband)

/-- Empfiehlt eine Zeitung zu Unrecht ein Reisebüro, können andere Reisebüros klagen, eine andere Zeitung nicht und Leser auch nicht. -/
theorem uwg_wer_klagt_bei_empfehlung :
    [Klaeger.mitbewerberDesEmpfohlenen, .mitbewerberDerZeitung, .unternehmerverband, .verbraucher].map (·.nach3) = [true, false, true, false] := by
  decide

/-- Wer eine fremde Ankündigung verbreitet. -/
inductive Verbreiter where
  /-- Jemand, der gewerbsmäßig öffentliche Ankündigungen verbreitet, etwa ein Plakatunternehmen. `kannteUnrichtigkeit`: Er wusste, dass die Angaben falsch sind. -/
  | gewerbsmaessig (kannteUnrichtigkeit : Wertung)
  /-- Ein Medienunternehmen. `alsBezahltErkennbar`: Die Ankündigung ist deutlich als bezahlt zu erkennen; dann muss es sie nicht prüfen (§ 4 Abs 2). Sonst ist offen, ob es prüfen muss. -/
  | medium (alsBezahltErkennbar : Wertung)
  deriving DecidableEq, Repr

/-- § 2 Abs 7 mit § 4 Abs 2: Kann Schadenersatz verlangt werden? `sonstErfuellt`: Die übrigen Voraussetzungen liegen vor (irreführend, Schaden, Verschulden).
    * @key p2/abs7
    * @key p4/abs2 -/
def Verbreiter.schadenersatz (b : Verbreiter) (sonstErfuellt : Wertung) : Ausgang :=
  let schwelle := match b with
    | .gewerbsmaessig kannte => kannte
    | .medium erkennbar => und (nicht erkennbar) .offen
  match schwelle with
  | .nein => .ausgeschlossen
  | s => folgeWenn (und s sonstErfuellt)

/-- Ein Plakatunternehmen haftet nur, wenn es wusste, dass die Werbung falsch ist. Ein Medium haftet bei klar erkennbaren bezahlten Anzeigen nicht, bei anderen ist es offen. -/
theorem uwg_schadenersatz_medium :
    (Verbreiter.gewerbsmaessig .nein).schadenersatz .ja = .ausgeschlossen ∧ (Verbreiter.gewerbsmaessig .ja).schadenersatz .ja = .besteht ∧ (Verbreiter.medium .ja).schadenersatz .ja = .ausgeschlossen ∧ (Verbreiter.medium .nein).schadenersatz .ja = .offen ∧ (Verbreiter.medium .nein).schadenersatz .nein = .nichtGeregelt ∧ (Verbreiter.medium .offen).schadenersatz .ja = .offen ∧ (Verbreiter.gewerbsmaessig .offen).schadenersatz .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.UWG.VergleichUndMedien

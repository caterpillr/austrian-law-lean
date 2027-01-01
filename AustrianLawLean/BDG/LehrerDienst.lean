import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.BDG.Freistellung
import AustrianLawLean.BDG.Teilzeit
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundeslehrpersonen: Lehrverpflichtung, Teilzeit, Ferien, Pflegefreistellung, Amtstitel und Dienstpflichten (§§ 208 bis 221, 223, 224 BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 208 (`NOR40159614`), § 209 (`NOR12103316`), § 210 (`NOR40072450`), § 211 (`NOR12112537`),
§ 212 (`NOR40093384`), § 212a (`NOR40246019`), § 213 (`NOR40274186`), § 213a (`NOR40145380`), § 213b (`NOR40171909`),
§ 213d (`NOR12112929`), § 213e (`NOR40250380`), § 214 (`NOR40270945`), § 215 (`NOR12103322`), § 216 (`NOR12103324`),
§ 217 (`NOR40197735`), § 219 (`NOR40212020`), § 219a (`NOR12109485`), § 220 (`NOR40197736`), § 221 (`NOR40230036`),
§ 223 (`NOR40139771`), § 224 (`NOR40139793`).
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979). Die Fassungsliste zum 1. September 2028
nennt für diese Paragrafen dieselben Dokumente; eine Novelle vom Dezember 2026 dazu zeigt sie nicht.
Personenkreis: Lehrpersonen im öffentlich-rechtlichen Dienstverhältnis zum Bund; nicht Vertragslehrpersonen, Landeslehrpersonen (dazu
LDG) und Hochschullehrpersonen des 6a. Abschnitts. Für andere gibt keine Funktion eine Antwort.

Zitate:
* **§ 213 Abs 2 Satz 2 BDG:** „Die verbleibende Lehrverpflichtung darf nicht unter 10 und muß unter 20 Werteinheiten liegen.“
* **§ 215 Satz 2 BDG:** „Der während der Schulferien beurlaubte Lehrer hat die Adresse, unter der ihm im kürzesten Wege amtliche Verständigungen zukommen können, nur für die Zeit der Hauptferien zu melden.“
* **§ 219 Abs 3 BDG:** „… Anspruch auf einen Urlaub während der Hauptferien, der erst nach Abwicklung der Schlußgeschäfte beginnt und fünf Tage vor Anfang des folgenden Schuljahres endet.“
* **§ 219 Abs 5 Satz 1 BDG:** „Die §§ 64 bis 72, und § 77 Abs. 1 und 2 (soweit er die Verhinderung des Urlaubsantrittes betrifft) sind auf Lehrer nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §N" --gericht Vwgh --text` für §§ 213 (1 Treffer, zu § 44b LDG), 215 (1), 216 (0), 217 (1),
219 (5), 219a (0), 220 (8, nicht verwendet). Zu den übrigen Paragrafen nicht abgefragt.
* **VwGH 97/12/0202 (ECLI:AT:VWGH:1999:1997120202.X01):** »Aus § 219 Abs 1, 2 und 3 BDG 1979 folgt, dass der Lehrer während der Hauptferien
  kraft Gesetzes beurlaubt (= erlaubt vom Dienst abwesend) ist.« Dazu derselbe Akt: § 219 Abs 1 nennt „besondere Verpflichtungen“; darunter
  sind nur konkret, auch zeitlich, feststehende zu verstehen, nicht die bloße Möglichkeit, dass sie entstehen (X02, Aussage zur Abwesenheit
  vom Ort der Lehrtätigkeit).
* **VwGH 91/12/0165 (ECLI:AT:VWGH:1993:1991120165.X07):** Der Urlaub des Lehrers ist dem Ausmaß und der Lage im Jahr nach im Gesetz
  festgelegt; ein »Dienstantritt« während der Schulferien kann begrifflich nicht vorliegen.
* **VwGH Ra 2017/12/0111 (ECLI:AT:VWGH:2018:RA2017120111.L04):** Gegen die Beschränkung des Direktorenurlaubs auf die Hauptferien
  (§ 219 Abs 3) spricht § 215 letzter Satz. Das Modell entscheidet darüber nicht (siehe `ferienAnspruchLeitung`).

## Spannungen

### § 219 Abs 3: Haben Leiterinnen und Leiter nur in den Hauptferien Anspruch auf Urlaub?
* **Art:** Höchstgericht
* **Wortlaut:** Abs 3 nennt den Anspruch auf einen Urlaub „während der Hauptferien“.
* **Rechtsprechung:** VwGH Ra 2017/12/0111: Dagegen spricht § 215 Satz 3, nach dem Leiter auch Meldungen zu den Weihnachts-, Semester- und
  Osterferien erstatten.
* **Modell:** Für andere Ferien ist die Antwort offen.

**Reine Wortlautfragen.**
* § 219 Abs 5c verweist auf § 75a Abs 2 Z 2 lit a: Auslandsverwendungen in einem Lehreraustauschprogramm werden den Fällen dort gleichgehalten.
* § 213 Abs 8 spricht von den „letzten vier Monaten des Schuljahres“; das Modell zählt den Tag mit, nach dem vier Monate später das Schuljahr
  schon vorbei ist.

## Annahmen und Lesarten

* Das Schuljahresende ist Eingabe (Schulzeitgesetz).
* § 219 Abs 6 Z 2 bis 4: Höchstmaß in Wochenstunden; eine Verwaltungsstunde zählt als halbe Wochenstunde; bei herabgesetzter oder
  überschrittener Dienstzeit im Verhältnis `zaehler / nenner` (ungerundet).
* § 217 Abs 1: Besoldungsdienstalter in Monaten; 15 Jahre 6 Monate sind 186, 16 Jahre 6 Monate 198, 17 Jahre 204 Monate.

## Nicht modelliert

* Die Lehrverpflichtung selbst nach dem Bundeslehrer-Lehrverpflichtungsgesetz (BLVG) und die Vergütungen nach dem Gehaltsgesetz.
* Die Voraussetzungen der §§ 50a, 50b, 50f, 50g, 76 und 78a selbst; sie werden aus den Modulen zum Allgemeinen Teil übernommen.

Mutationsprüfung (`tools/mutiere.py`): 230 gültige Mutanten, 228 getötet. Zwei sind gleichwertig: `lehrerSabbatical` mit 11 statt 12 Monaten (beide
liegen im zulässigen Bereich) und der 0. statt 1. Oktober in `antragImOktober` (kein Kalendertag liegt dazwischen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 208 bis 221, 223, 224 BDG (Lehrverpflichtung, Teilzeit, Ferien, Pflegefreistellung, Amtstitel), VwGH 97/12/0202, Ra 2017/12/0111 | `bdg_lehrer_kein_erholungsurlaub`, `bdg_teilzeit_lehrer_unter_20`, `bdg_lehrer_sabbatical_nur_ganzes_jahr`, `bdg_pflege_lehrer_hoechstens_zwanzig`

namespace AustrianLawLean.BDG.LehrerDienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Ernennung (Disziplinarstand Verfahrensausgang)
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)
open AustrianLawLean.BDG

/-! ## Versetzung, Zuweisung und andere Dienststellen (§§ 208 bis 210) -/

/-- § 208 Abs 1: Kommt eine Dienststelle für Dienstzuteilung und Versetzung nach den §§ 36 bis 42 in Betracht, auch wenn sie nicht in der
    Verwaltung des Bundes steht?
    @key p208/abs1/satz1 @key p208/abs1/z1 @key p208/abs1/z2 @key p208/abs1/s1 -/
def alsDienststelleInBetracht (bundesDienststelle nichtBundesSchule privateHochschuleOderLehrgang : Bool) : Bool :=
  bundesDienststelle || nichtBundesSchule || privateHochschuleOderLehrgang

example : alsDienststelleInBetracht false true false = true ∧ alsDienststelleInBetracht false false true = true ∧
    alsDienststelleInBetracht true false false = true ∧ alsDienststelleInBetracht false false false = false := by decide

/-- § 209 Abs 1 und 2: Vorübergehende Zuweisung an eine Dienststelle der Bundesverwaltung unter Freistellung vom Unterricht („kann“).
    Ohne Zustimmung nur an eine Schulverwaltung und für die Zeit, in der ein amtsärztliches Zeugnis Untauglichkeit für den Schul-,
    nicht aber für den Verwaltungsdienst bestätigt.
    @key p209/abs1 @key p209/abs2 -/
def zuweisungVerwaltung (bedarf zustimmung schulverwaltung untauglichSchuldienst tauglichVerwaltung : Bool) : Gewaehrung :=
  if !bedarf then .ausgeschlossen
  else if zustimmung || (schulverwaltung && untauglichSchuldienst && tauglichVerwaltung) then .moeglich else .ausgeschlossen

example : zuweisungVerwaltung true true false false false = .moeglich ∧ zuweisungVerwaltung true false true true true = .moeglich ∧
    zuweisungVerwaltung true false false true true = .ausgeschlossen ∧ zuweisungVerwaltung true false true false true = .ausgeschlossen ∧
    zuweisungVerwaltung true false true true false = .ausgeschlossen ∧ zuweisungVerwaltung false true true true true = .ausgeschlossen := by
  decide

/-- § 210: Vorübergehende Verwendung auch an einer anderen Schule oder Pädagogischen Hochschule aus wichtigen dienstlichen Gründen.
    @key p210/t1 -/
def mitverwendung (wichtigeGruende : Wertung) (auftragDienstbehoerde : Bool) : Wertung := wichtigeGruende.und (.ofBool auftragDienstbehoerde)

example : mitverwendung .ja true = .ja ∧ mitverwendung .nein true = .nein ∧ mitverwendung .offen true = .offen ∧ mitverwendung .ja false = .nein := by
  decide

/-- § 212 Abs 2: Unterricht in Gegenständen ohne Lehrbefähigung vorübergehend aus wichtigen dienstlichen Gründen.
    @key p212/abs2 -/
def fachfremderUnterricht (lehrbefaehigt voruebergehend : Bool) (wichtigeGruende : Wertung) : Wertung :=
  if lehrbefaehigt then .ja else if !voruebergehend then .nein else wichtigeGruende

example : fachfremderUnterricht true false .nein = .ja ∧ fachfremderUnterricht false true .ja = .ja ∧ fachfremderUnterricht false false .ja = .nein ∧
    fachfremderUnterricht false true .offen = .offen ∧ fachfremderUnterricht false true .nein = .nein := by decide

/-- Bestimmungen des Allgemeinen Teils, die die Sonderbestimmungen für Lehrer ausschließen. -/
inductive Ausgeschlossene where
  /-- Dienstzeit (§§ 47a bis 50). -/
  | dienstzeit
  /-- §§ 45a und 45b. -/
  | p45a45b
  /-- Erholungsurlaub (§§ 64 bis 72). -/
  | erholungsurlaub
  /-- § 77 Abs 1 und 2, soweit er die Verhinderung des Urlaubsantritts betrifft. -/
  | p77Antritt
  /-- § 77 Abs 2, soweit er die Unterbrechung des Urlaubs betrifft (gilt, mit Ferien statt Urlaub). -/
  | p77Unterbrechung
  deriving DecidableEq, Repr

/-- § 212 Abs 3, § 213d, § 219 Abs 5: Gilt die Bestimmung für Lehrer?
    @key p212/abs3 @key p213d/t1 @key p219/abs5/satz1 @key p219/abs5/satz2 -/
def giltFuerLehrer : Ausgeschlossene → Bool
  | .dienstzeit | .p45a45b | .erholungsurlaub | .p77Antritt => false
  | .p77Unterbrechung => true

/-- Befund: Lehrpersonen haben keinen Erholungsurlaub nach den §§ 64 bis 72, sondern Schulferien. -/
theorem bdg_lehrer_kein_erholungsurlaub :
    giltFuerLehrer .erholungsurlaub = false ∧ giltFuerLehrer .p77Antritt = false ∧ giltFuerLehrer .p77Unterbrechung = true := by decide

example : giltFuerLehrer .dienstzeit = false ∧ giltFuerLehrer .p45a45b = false := by decide

/-! ## Sommerschule (§ 212a) -/

/-- § 212a Abs 1 Satz 1: Verwendung in der Sommerschule nur nach freiwilliger, verbindlicher Anmeldung mit den Schulen.
    @key p212a/abs1/satz1 -/
def sommerschuleVerwendung (freiwilligAngemeldet schulenAngegeben : Bool) : Bool := freiwilligAngemeldet && schulenAngegeben

/-- § 212a Abs 1 Satz 2: Verminderung der Unterrichtsverpflichtung statt Vergütung nur, wenn schon in der Anmeldung angegeben.
    @key p212a/abs1/satz2 -/
def verminderungStattVerguetung (angemeldet inAnmeldungAngegeben : Bool) : Bool := angemeldet && inAnmeldungAngegeben

/-- § 212a Abs 1 Satz 3: 36 Unterrichtsstunden sind eine Werteinheit. Ergebnis in ganzen Werteinheiten und Reststunden (der Text sagt
    nicht, was mit dem Rest geschieht).
    @key p212a/abs1/satz3 -/
def sommerschulWerteinheiten (stunden : Nat) : Nat × Nat := (stunden / 36, stunden % 36)

/-- § 212a Abs 5 Satz 2: Die Übertragung der Leitung ist spätestens sechs Wochen vor Beginn anzuzeigen.
    @key p212a/abs5/satz2 -/
def leitungAnzeigeRechtzeitig (anzeige beginn : Datum) : Bool := (anzeige.plusTage 42).le beginn

example : sommerschuleVerwendung true true = true ∧ sommerschuleVerwendung true false = false ∧ sommerschuleVerwendung false true = false ∧
    verminderungStattVerguetung true true = true ∧ verminderungStattVerguetung true false = false ∧ verminderungStattVerguetung false true = false ∧
    sommerschulWerteinheiten 35 = (0, 35) ∧ sommerschulWerteinheiten 36 = (1, 0) ∧ sommerschulWerteinheiten 75 = (2, 3) := by decide
example : leitungAnzeigeRechtzeitig ⟨2027, 7, 20⟩ ⟨2027, 8, 31⟩ = true ∧ leitungAnzeigeRechtzeitig ⟨2027, 7, 21⟩ ⟨2027, 8, 31⟩ = false := by
  decide +kernel

/-! ## Herabsetzung der Lehrverpflichtung (§ 213) -/

/-- § 213 Abs 2: Zulässiges Restmaß in Tausendstel Werteinheiten: ganze Unterrichtsstunden, mindestens 10 und unter 20 Werteinheiten.
    @key p213/abs2/satz1 @key p213/abs2/satz2 -/
def restmassZulaessig (ganzeStunden : Bool) (tausendstelWE : Nat) : Bool :=
  ganzeStunden && decide (10000 ≤ tausendstelWE) && decide (tausendstelWE < 20000)

/-- Befund: Eine herabgesetzte Lehrverpflichtung liegt immer unter 20 und nie unter 10 Werteinheiten. -/
theorem bdg_teilzeit_lehrer_unter_20 (g : Bool) (w : Nat) (h : restmassZulaessig g w = true) : 10000 ≤ w ∧ w < 20000 := by
  unfold restmassZulaessig at h
  simp at h
  omega

example : restmassZulaessig true 10000 = true ∧ restmassZulaessig true 9999 = false ∧ restmassZulaessig true 19999 = true ∧
    restmassZulaessig true 20000 = false ∧ restmassZulaessig false 15000 = false := by decide

/-- § 213 Abs 2a: Die amtswegige Absenkung für ein Schuljahr darf vom zuletzt beantragt gewährten Ausmaß um höchstens 2,5 Werteinheiten
    abweichen und nur, soweit nötig, um ein Absinken im Verhältnis zum letzten Beschäftigungsausmaß zu vermeiden.
    @key p213/abs2a/satz1 @key p213/abs2a/satz2 -/
def absenkungZulaessig (noetig : Wertung) (abweichungTausendstelWE : Nat) : Wertung :=
  if 2500 < abweichungTausendstelWE then .nein else noetig

example : absenkungZulaessig .ja 2500 = .ja ∧ absenkungZulaessig .ja 2501 = .nein ∧ absenkungZulaessig .offen 1000 = .offen := by decide

/-- § 213 Abs 2b: Anspruch auf Herabsetzung für ein Schuljahr, wenn die Lehrverpflichtung samt Einrechnungen (§§ 9, 10, 12 BLVG) höchstens
    eine Werteinheit unter 20 liegt und Vollbeschäftigung nur durch Mehrdienstleistungen erreichbar wäre.
    @key p213/abs2b/satz1 -/
def anspruchKleinerUnterschreitung (antrag : Bool) (lehrverpflichtungTausendstelWE : Nat) (nurMitMehrdienst : Bool) : Bool :=
  antrag && decide (19000 ≤ lehrverpflichtungTausendstelWE) && decide (lehrverpflichtungTausendstelWE < 20000) && nurMitMehrdienst

example : anspruchKleinerUnterschreitung true 19000 true = true ∧ anspruchKleinerUnterschreitung true 18999 true = false ∧
    anspruchKleinerUnterschreitung true 19999 true = true ∧ anspruchKleinerUnterschreitung true 20000 true = false ∧
    anspruchKleinerUnterschreitung true 19500 false = false ∧ anspruchKleinerUnterschreitung false 19500 true = false := by decide

/-- § 213 Abs 3: Die Herabsetzung endet mit Ablauf des Schuljahres, in dem (oder mit dessen Beginn) die Frist der §§ 50a Abs 3 oder 50b
    Abs 2 abläuft; schließt ein weiterer Zeitraum ohne Unterbrechung an, gilt das nicht (dann bleibt der Fristablauf).
    @key p213/abs3/satz1 @key p213/abs3/satz2 -/
def herabsetzungEnde (fristAblauf schuljahresende : Datum) (anschliessend : Bool) : Datum :=
  if anschliessend then fristAblauf else schuljahresende

example : herabsetzungEnde ⟨2027, 3, 15⟩ ⟨2027, 8, 31⟩ false = ⟨2027, 8, 31⟩ ∧ herabsetzungEnde ⟨2027, 3, 15⟩ ⟨2027, 8, 31⟩ true = ⟨2027, 3, 15⟩ := by
  decide

/-- § 213 Abs 8: § 50d Abs 1 wird in den letzten vier Monaten des Schuljahres nicht angewendet.
    @key p213/abs8 -/
def aenderungP50dGesperrt (tag schuljahresende : Datum) : Bool := schuljahresende.lt (tag.plusMonate 4) && tag.le schuljahresende

example : aenderungP50dGesperrt ⟨2027, 5, 1⟩ ⟨2027, 8, 31⟩ = true ∧ aenderungP50dGesperrt ⟨2027, 4, 30⟩ ⟨2027, 8, 31⟩ = false ∧
    aenderungP50dGesperrt ⟨2027, 8, 31⟩ ⟨2027, 8, 31⟩ = true ∧ aenderungP50dGesperrt ⟨2027, 9, 1⟩ ⟨2027, 8, 31⟩ = false := by decide +kernel

/-- § 213 Abs 9: § 50a (Herabsetzung ohne besonderen Grund) gilt nicht für Leitungsfunktionen (§ 8 Abs 1) und Schulaufsicht. Nur § 50a;
    über § 50b sagt Abs 9 nichts.
    @key p213/abs9 -/
def p50aAnwendbar (leitungsfunktion schulaufsicht : Bool) : Bool := !leitungsfunktion && !schulaufsicht

example : p50aAnwendbar false false = true ∧ p50aAnwendbar true false = false ∧ p50aAnwendbar false true = false := by decide

/-- § 213 Abs 10 Z 1: Statt der Herabsetzung auf die Hälfte (§ 50f) tritt eine Lehrverpflichtung von 45 bis 55 vH.
    @key p213/abs10/satz1 @key p213/abs10/z1 -/
def pflegeteilzeitMassZulaessig (prozent : Nat) : Bool := decide (45 ≤ prozent) && decide (prozent ≤ 55)

example : pflegeteilzeitMassZulaessig 45 = true ∧ pflegeteilzeitMassZulaessig 55 = true ∧ pflegeteilzeitMassZulaessig 44 = false ∧
    pflegeteilzeitMassZulaessig 56 = false := by decide

/-- § 213 Abs 11 Z 1 bis 3: Spanne in vH, wenn das genaue Teilpensionsmaß wegen ganzer Unterrichtsstunden nicht möglich ist; `none` für andere Maße.
    @key p213/abs11/z1 @key p213/abs11/z2 @key p213/abs11/z3 -/
def teilpensionSpanne (prozent : Nat) : Option (Nat × Nat) :=
  if prozent = 25 then some (25, 35) else if prozent = 50 then some (45, 55) else if prozent = 75 then some (65, 75) else none

/-- § 213 Abs 11: Ist `ist` als Maß für das angestrebte `ziel` zulässig? Das genaue Maß, sonst (wenn nicht in ganzen Stunden möglich)
    eines in der Spanne, mit ganzen Unterrichtsstunden.
    @key p213/abs11/satz1 @key p213/abs11/s1 -/
def teilpensionMassZulaessig (ziel ist : Nat) (genauMoeglich ganzeStunden : Bool) : Bool :=
  match teilpensionSpanne ziel with
  | none => false
  | some (u, o) => ganzeStunden && (if genauMoeglich then decide (ist = ziel) else decide (u ≤ ist) && decide (ist ≤ o))

example : teilpensionMassZulaessig 25 25 false true = true ∧ teilpensionMassZulaessig 25 35 false true = true ∧
    teilpensionMassZulaessig 25 36 false true = false ∧ teilpensionMassZulaessig 25 24 false true = false ∧
    teilpensionMassZulaessig 50 45 false true = true ∧ teilpensionMassZulaessig 50 55 false true = true ∧
    teilpensionMassZulaessig 75 65 false true = true ∧ teilpensionMassZulaessig 75 75 false true = true ∧
    teilpensionMassZulaessig 75 64 false true = false ∧ teilpensionMassZulaessig 50 50 true true = true ∧
    teilpensionMassZulaessig 50 45 true true = false ∧ teilpensionMassZulaessig 40 40 true true = false ∧
    teilpensionMassZulaessig 50 50 true false = false := by decide
example : teilpensionSpanne 25 = some (25, 35) ∧ teilpensionSpanne 50 = some (45, 55) ∧ teilpensionSpanne 75 = some (65, 75) := by decide

/-- § 213 Abs 12: Mehrdienstleistung während der Teilpensions-Herabsetzung nur zur Schadensabwehr, unverzüglich notwendig und ohne
    verfügbare nicht herabgesetzte Lehrperson; dieselbe Rechnung wie § 50c für die Teilpension.
    @key p213/abs12 -/
def mehrdienstTeilpension (unverzueglichNotwendig vollzeitkraftVerfuegbar : Bool) : Bool :=
  Teilzeit.mehrdienstZulaessig .p50g unverzueglichNotwendig vollzeitkraftVerfuegbar

example : mehrdienstTeilpension true false = true ∧ mehrdienstTeilpension true true = false ∧ mehrdienstTeilpension false false = false := by decide

/-! ## Vertretung der Leitung (§ 213a) -/

/-- § 213a Abs 1 und 2: Hat die Leitung eine herabgesetzte Lehrverpflichtung, ist eine Vertretung zu betrauen; eine weitere kann betraut
    werden, wenn die erste mit ihrer Einrechnung über 20 Werteinheiten käme, im Umfang des Überschusses (Tausendstel Werteinheiten).
    @key p213a/abs1/satz1 @key p213a/abs2 -/
def weitereVertretungTausendstelWE (einrechnungSumme : Nat) : Nat := einrechnungSumme - 20000

example : weitereVertretungTausendstelWE 20000 = 0 ∧ weitereVertretungTausendstelWE 22500 = 2500 := by decide

/-! ## Sabbatical (§ 213b) -/

/-- § 213b mit § 78e: Rahmenzeit und Freistellung sind volle Schuljahre (1. September bis 31. August). Nach § 78e Abs 1 dauert die
    Freistellung höchstens zwölf Monate, also genau ein Schuljahr. „kann“: Ermessen.
    @key p213b/t1/satz1 @key p213b/t1/satz2 -/
def lehrerSabbatical (antrag : Bool) (freistellungSchuljahre rahmenSchuljahre dienstJahre : Nat) (gruendeEntgegen : Wertung) : Gewaehrung :=
  if freistellungSchuljahre ≠ 1 then .ausgeschlossen
  else Freistellung.sabbatical antrag 12 rahmenSchuljahre dienstJahre gruendeEntgegen

/-- Befund: Ein halbes Schuljahr oder zwei Jahre Freistellung sind für Lehrpersonen ausgeschlossen. -/
theorem bdg_lehrer_sabbatical_nur_ganzes_jahr (a : Bool) (f r d : Nat) (g : Wertung) (h : f ≠ 1) :
    lehrerSabbatical a f r d g = .ausgeschlossen := by
  simp [lehrerSabbatical, h]

example : lehrerSabbatical true 1 5 10 .nein = .moeglich ∧ lehrerSabbatical true 0 5 10 .nein = .ausgeschlossen ∧
    lehrerSabbatical true 2 5 10 .nein = .ausgeschlossen ∧ lehrerSabbatical true 1 6 10 .nein = .ausgeschlossen ∧
    lehrerSabbatical true 1 5 4 .nein = .ausgeschlossen ∧ lehrerSabbatical true 1 5 10 .offen = .offen := by decide

/-- § 213b Satz 3 und 4: Beim Ruhestand im letzten Schuljahr der Rahmenzeit endet dieses mit dem Übertritt; die Rahmenzeit kann bis
    31. Dezember des Übertrittsjahres erstreckt werden. Liefert das späteste Ende.
    @key p213b/t1/satz3 @key p213b/t1/satz4 -/
def sabbaticalEndeBeiRuhestand (uebertritt : Datum) (erstreckt : Bool) : Datum := if erstreckt then ⟨uebertritt.jahr, 12, 31⟩ else uebertritt

example : sabbaticalEndeBeiRuhestand ⟨2030, 11, 30⟩ false = ⟨2030, 11, 30⟩ ∧ sabbaticalEndeBeiRuhestand ⟨2030, 11, 30⟩ true = ⟨2030, 12, 31⟩ := by
  decide

/-! ## Verschwiegenheit, Meldungen, Nebentätigkeit (§§ 214 bis 216) -/

/-- Wohin jemand berichtet (§ 214 Satz 2). -/
inductive Meldeweg where
  /-- Meldung nach § 5 Abs 3 BAK-G, Hinweisgebung nach §§ 6 und 12 oder 15 oder 14 Abs 2 HSchG. -/
  | geschuetzt
  /-- Anderer Weg. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 214: An Privatschulen zugewiesene Lehrpersonen schweigen auch über Tatsachen im Interesse der Privatschule; die gesetzlichen
    Meldewege verletzen das nicht. Ohne solches Interesse sagt § 214 nichts (dann § 46).
    @key p214/t1/satz1 @key p214/t1/satz2 -/
def verletztSchweigepflicht (privatschulInteresse : Bool) : Meldeweg → Wertung
  | .geschuetzt => .nein
  | .sonstiger => if privatschulInteresse then .ja else .offen

example : verletztSchweigepflicht true .sonstiger = .ja ∧ verletztSchweigepflicht true .geschuetzt = .nein ∧
    verletztSchweigepflicht false .geschuetzt = .nein ∧ verletztSchweigepflicht false .sonstiger = .offen := by decide

/-- Ferien, für die eine Adressmeldung gefragt ist. -/
inductive Ferien where
  | haupt
  | weihnacht
  | semester
  | ostern
  /-- Herbst-, Pfingst- oder andere Ferien. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 215 Satz 2 und 3: Muss die während der Schulferien beurlaubte Lehrperson ihre Adresse melden? Nur für die Hauptferien; Leiterinnen
    und Leiter auch für Weihnachts-, Semester- und Osterferien.
    @key p215/t1/satz2 @key p215/t1/satz3 -/
def adresseMelden (leitung : Bool) : Ferien → Bool
  | .haupt => true
  | .weihnacht | .semester | .ostern => leitung
  | .sonstige => false

example : adresseMelden false .haupt = true ∧ adresseMelden false .weihnacht = false ∧ adresseMelden true .weihnacht = true ∧
    adresseMelden true .semester = true ∧ adresseMelden true .ostern = true ∧ adresseMelden false .semester = false ∧
    adresseMelden false .ostern = false ∧ adresseMelden true .sonstige = false ∧ adresseMelden true .haupt = true := by decide

/-- Tätigkeit im Sinne des § 216. -/
inductive Privattaetigkeit where
  /-- Betrieb einer Privatschule oder Privatlehr- und Erziehungsanstalt. -/
  | privatschuleBetreiben
  /-- Privatunterricht für Schüler der eigenen Schule. -/
  | privatunterrichtEigeneSchueler
  /-- Aufnahme eigener Schüler in Kost und Quartier. -/
  | kostUndQuartier
  /-- Andere Tätigkeit. -/
  | andere
  deriving DecidableEq, Repr

/-- § 216: Braucht es vorher die Genehmigung der Dienstbehörde? Für andere Tätigkeiten sagt § 216 nichts (dann § 56).
    @key p216/t1 -/
def genehmigungVorherNoetig : Privattaetigkeit → Wertung
  | .privatschuleBetreiben | .privatunterrichtEigeneSchueler | .kostUndQuartier => .ja
  | .andere => .offen

example : genehmigungVorherNoetig .privatschuleBetreiben = .ja ∧ genehmigungVorherNoetig .privatunterrichtEigeneSchueler = .ja ∧
    genehmigungVorherNoetig .kostUndQuartier = .ja ∧ genehmigungVorherNoetig .andere = .offen := by decide

/-! ## Amtstitel (§ 217) -/

/-- Verwendungsgruppen der Tabelle des § 217 Abs 1. -/
inductive Lehrergruppe where
  | l1
  | l2a
  | l2b1
  | l3
  deriving DecidableEq, Repr

/-- § 217 Abs 1: Ab welchem Besoldungsdienstalter (Monate) gilt der höhere Titel („Ober…“)? `none` bei L 1 (nur Professorin oder Professor).
    @key p217/abs1 -/
def oberTitelAbMonaten : Lehrergruppe → Option Nat
  | .l1 => none
  | .l2a => some 186
  | .l2b1 => some 198
  | .l3 => some 204

/-- § 217 Abs 1: Führt die Lehrperson den höheren Titel? -/
def obertitel (g : Lehrergruppe) (bdaMonate : Nat) : Bool :=
  match oberTitelAbMonaten g with
  | none => false
  | some m => decide (m ≤ bdaMonate)

example : obertitel .l1 999 = false ∧ obertitel .l2a 185 = false ∧ obertitel .l2a 186 = true ∧ obertitel .l2b1 197 = false ∧
    obertitel .l2b1 198 = true ∧ obertitel .l3 203 = false ∧ obertitel .l3 204 = true := by decide

/-- Leitungsverwendung mit eigenem Amtstitel (§ 217 Abs 2). -/
inductive Leitungsverwendung where
  | schulcluster
  /-- Leitung einer Schule, eines Bundeskonvikts oder ernannte Leitung eines Universitäts-Sportinstituts. -/
  | schule
  | abteilung
  | fach
  | erziehung
  deriving DecidableEq, Repr

/-- § 217 Abs 2: Amtstitel in der Grundform.
    @key p217/abs2 -/
def leitungstitel : Leitungsverwendung → String
  | .schulcluster => "Schulcluster-Leiterin oder Schulcluster-Leiter"
  | .schule => "Direktorin oder Direktor"
  | .abteilung => "Abteilungsvorständin oder Abteilungsvorstand"
  | .fach => "Fachvorständin oder Fachvorstand"
  | .erziehung => "Erziehungsleiterin oder Erziehungsleiter"

example : leitungstitel .schulcluster = "Schulcluster-Leiterin oder Schulcluster-Leiter" ∧ leitungstitel .schule = "Direktorin oder Direktor" ∧
    leitungstitel .abteilung = "Abteilungsvorständin oder Abteilungsvorstand" ∧ leitungstitel .fach = "Fachvorständin oder Fachvorstand" ∧
    leitungstitel .erziehung = "Erziehungsleiterin oder Erziehungsleiter" := by decide

/-- § 217 Abs 3: Wann wirkt die Änderung des Titels bei einem Disziplinarverfahren? `heute`: Wirkt sie schon? Bei einem Verfahren erst nach
    rechtskräftigem Abschluss; nach Einstellung oder Freispruch rückwirkend; nach Schuldspruch ohne Strafe nur mit Bescheid, wenn Schuld
    gering, Folgen unbedeutend und keine dienstlichen Interessen entgegenstehen. Bei abgeschlossenem Verfahren ist gefragt, ob sie
    rückwirkend eintritt; ab dem Abschluss hemmt Satz 1 nicht mehr. Zur Rückwirkung nach einem Schuldspruch mit Strafe sagt der Absatz nichts.
    @key p217/abs3/satz1 @key p217/abs3/satz2 @key p217/abs3/satz3 @key p217/abs3/z1 @key p217/abs3/z2 @key p217/abs3/z3 -/
def titelWirkt (stand : Disziplinarstand) (bescheid schuldGering folgenUnbedeutend keineInteressenEntgegen : Bool) : Wertung :=
  match stand with
  | .keines => .ja
  | .anhaengig => .nein
  | .abgeschlossen _ .einstellung => .ja
  | .abgeschlossen _ .freispruch => .ja
  | .abgeschlossen _ .schuldspruchOhneStrafe => .ofBool (bescheid && schuldGering && folgenUnbedeutend && keineInteressenEntgegen)
  | .abgeschlossen _ .andere => .offen

example : titelWirkt .keines false false false false = .ja ∧ titelWirkt .anhaengig true true true true = .nein ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .einstellung) false false false false = .ja ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .freispruch) false false false false = .ja ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .schuldspruchOhneStrafe) true true true true = .ja ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .schuldspruchOhneStrafe) false true true true = .nein ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .schuldspruchOhneStrafe) true false true true = .nein ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .schuldspruchOhneStrafe) true true false true = .nein ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .schuldspruchOhneStrafe) true true true false = .nein ∧
    titelWirkt (.abgeschlossen ⟨2027, 1, 1⟩ .andere) true true true true = .offen := by decide

/-! ## Ferien (§ 219) -/

/-- § 219 Abs 1: Darf sich eine unmittelbar der Anstaltsleitung unterstehende Lehrperson in den Hauptferien vom Ort der Tätigkeit
    entfernen? `feststehendeVerpflichtung`: eine konkret, auch zeitlich, feststehende besondere Verpflichtung (VwGH 97/12/0202), etwa
    Vertretung oder Prüfung.
    @key p219/abs1 -/
def entfernenInHauptferien (feststehendeVerpflichtung : Bool) : Bool := !feststehendeVerpflichtung

/-- § 219 Abs 2: In den sonstigen Ferien gegen Meldung, außer besondere dienstliche Verhältnisse erfordern die Anwesenheit.
    @key p219/abs2 -/
def entfernenInSonstigenFerien (gemeldet anwesenheitErforderlich : Bool) : Bool := gemeldet && !anwesenheitErforderlich

example : entfernenInHauptferien false = true ∧ entfernenInHauptferien true = false ∧ entfernenInSonstigenFerien true false = true ∧
    entfernenInSonstigenFerien false false = false ∧ entfernenInSonstigenFerien true true = false := by decide

/-- § 219 Abs 3: Urlaubsanspruch der Leiterin oder des Leiters. In den Hauptferien, wenn für dringende Geschäfte vorgesorgt ist und keine
    besonderen dienstlichen Rücksichten die Anwesenheit erfordern; in anderen Ferien offen (siehe Spannungen).
    @key p219/abs3 -/
def ferienAnspruchLeitung (ferien : Ferien) (vorgesorgt ruecksichtenErfordern : Bool) : Wertung :=
  match ferien with
  | .haupt => .ofBool (vorgesorgt && !ruecksichtenErfordern)
  | _ => .offen

/-- § 219 Abs 3: Der Urlaub beginnt nach den Schlussgeschäften und endet fünf Tage vor Anfang des folgenden Schuljahres (der Text legt
    nicht fest, ob der Schuljahresbeginn mitzählt; das Modell zählt den fünften Tag davor als letzten Urlaubstag).
    @key p219/abs3 -/
def leitungUrlaubsEnde (schuljahresbeginn : Datum) : Datum := schuljahresbeginn.vortag.vortag.vortag.vortag.vortag

example : ferienAnspruchLeitung .haupt true false = .ja ∧ ferienAnspruchLeitung .haupt false false = .nein ∧
    ferienAnspruchLeitung .haupt true true = .nein ∧ ferienAnspruchLeitung .ostern true false = .offen := by decide
example : leitungUrlaubsEnde ⟨2027, 9, 6⟩ = ⟨2027, 9, 1⟩ := by decide

/-! ## Pflegefreistellung und Gemeindemandat (§§ 219, 219a) -/

/-- § 219 Abs 6 Z 2 bis 4: Höchstmaß eingehalten? Unterrichts-Wochenstunden und Verwaltungsstunden (halb gezählt) dürfen je Topf und
    Schuljahr 20 nicht übersteigen; bei herabgesetzter oder überschrittener Verpflichtung im Verhältnis `zaehler / nenner`.
    @key p219/abs6/satz1 @key p219/abs6/z2/satz1 @key p219/abs6/z2/lita @key p219/abs6/z2/litb @key p219/abs6/z2/s1
    @key p219/abs6/z3/satz1 @key p219/abs6/z3/satz2 @key p219/abs6/z4 -/
def pflegeHoechstmassEingehalten (unterricht verwaltung zaehler nenner : Nat) : Bool :=
  decide ((2 * unterricht + verwaltung) * nenner ≤ 40 * zaehler)

/-- Befund: Bei voller Verpflichtung sind je Topf höchstens 20 Unterrichtsstunden im Schuljahr möglich. -/
theorem bdg_pflege_lehrer_hoechstens_zwanzig (u v : Nat) (h : pflegeHoechstmassEingehalten u v 1 1 = true) : u ≤ 20 := by
  unfold pflegeHoechstmassEingehalten at h
  simp at h
  omega

example : pflegeHoechstmassEingehalten 20 0 1 1 = true ∧ pflegeHoechstmassEingehalten 21 0 1 1 = false ∧
    pflegeHoechstmassEingehalten 15 10 1 1 = true ∧ pflegeHoechstmassEingehalten 15 11 1 1 = false ∧
    pflegeHoechstmassEingehalten 10 0 1 2 = true ∧ pflegeHoechstmassEingehalten 11 0 1 2 = false ∧
    pflegeHoechstmassEingehalten 25 0 5 4 = true ∧ pflegeHoechstmassEingehalten 26 0 5 4 = false := by decide

/-- § 219 Abs 6 Z 2 lit b mit § 76 Abs 4: Steht der zweite Topf offen? Die erste Freistellung ist ausgeschöpft und die Voraussetzung des
    § 76 Abs 4 für das Kind liegt vor. Anlass und Kind wie dort. -/
def zweiterTopfOffen (ersterAusgeschoepft eigenesOderWahlPflege imHaushalt : Bool) (alter : Nat) (erhoehteBeihilfe : Bool) : Bool :=
  ersterAusgeschoepft && Freistellung.zweiteWocheKind eigenesOderWahlPflege imHaushalt alter erhoehteBeihilfe

example : zweiterTopfOffen true true false 5 false = true ∧ zweiterTopfOffen false true false 5 false = false ∧
    zweiterTopfOffen true false true 12 false = false := by decide
example : zweiterTopfOffen true false true 5 false = true := by decide

/-- § 219a Abs 2: § 78a gilt nicht für Leitungsfunktionen, Schulaufsicht und Klassenlehrer.
    @key p219a/abs2 -/
def mandatsRegelAnwendbar (leitung schulaufsicht klassenlehrer : Bool) : Bool := !leitung && !schulaufsicht && !klassenlehrer

/-- § 219a Abs 1 Z 1: Höchste Zahl der im Schuljahr durch freie Zeit entfallenden Unterrichtsstunden.
    @key p219a/abs1/z1 -/
def mandatFreieStundenJeSchuljahr (buergermeister : Bool) : Nat := if buergermeister then 72 else 36

/-- § 219a Abs 1 Z 2: Soll-Grenze im Monatsdurchschnitt eines Semesters.
    @key p219a/abs1/z2 -/
def mandatFreieStundenMonatsdurchschnitt (buergermeister : Bool) : Nat := if buergermeister then 8 else 4

/-- § 219a Abs 1 Z 3: Dienstfreistellung: höchstens 90 Unterrichtsstunden je Semester, in einer Kalenderwoche höchstens die Hälfte des
    festgelegten Monatsdurchschnitts.
    @key p219a/abs1/z3/satz1 @key p219a/abs1/z3/satz3 -/
def mandatFreistellungEingehalten (imSemester inDerWoche monatsdurchschnitt : Nat) : Bool :=
  decide (imSemester ≤ 90) && decide (2 * inDerWoche ≤ monatsdurchschnitt)

example : mandatsRegelAnwendbar false false false = true ∧ mandatsRegelAnwendbar true false false = false ∧
    mandatsRegelAnwendbar false true false = false ∧ mandatsRegelAnwendbar false false true = false ∧
    mandatFreieStundenJeSchuljahr false = 36 ∧ mandatFreieStundenJeSchuljahr true = 72 ∧
    mandatFreieStundenMonatsdurchschnitt false = 4 ∧ mandatFreieStundenMonatsdurchschnitt true = 8 ∧
    mandatFreistellungEingehalten 90 10 20 = true ∧ mandatFreistellungEingehalten 91 10 20 = false ∧
    mandatFreistellungEingehalten 90 11 20 = false := by decide

/-! ## Leistungsfeststellung und Disziplinarrecht (§§ 220, 221) -/

/-- § 220 Abs 1 Z 1: Bei Lehrpersonen tritt an die Stelle des Jänners der Oktober: Antrag nach § 86 im Oktober nach dem beurteilten
    Schuljahr (`endjahr`: Jahr, in dem dieses Schuljahr endet), verschoben nach § 33 Abs 2 AVG.
    @key p220/abs1/satz1 @key p220/abs1/z1 -/
def antragImOktober (antrag : Datum) (endjahr : Nat) : Bool :=
  Datum.le ⟨endjahr, 10, 1⟩ antrag && Datum.le antrag (Fristende.fristendeAvg33 ⟨endjahr, 10, 31⟩)

example : antragImOktober ⟨2027, 10, 1⟩ 2027 = true ∧ antragImOktober ⟨2027, 9, 30⟩ 2027 = false ∧ antragImOktober ⟨2027, 11, 2⟩ 2027 = true ∧
    antragImOktober ⟨2027, 11, 3⟩ 2027 = false := by decide +kernel
example : antragImOktober ⟨2027, 10, 2⟩ 2027 = true ∧ antragImOktober ⟨2027, 9, 29⟩ 2027 = false := by decide +kernel
example : antragImOktober ⟨2028, 10, 31⟩ 2028 = true ∧ antragImOktober ⟨2028, 11, 1⟩ 2028 = false := by decide +kernel

/-- § 221 Abs 3: Beim Schuldspruch spricht das Erkenntnis den Verlust der Rechte aus der schulfesten Stelle aus, sofern dienstliche
    Interessen das gebieten.
    @key p221/abs3 -/
def verlustSchulfesteStelle (schuldspruch : Bool) (geboten : Wertung) : Wertung := (Wertung.ofBool schuldspruch).und geboten

example : verlustSchulfesteStelle true .ja = .ja ∧ verlustSchulfesteStelle false .ja = .nein ∧ verlustSchulfesteStelle true .nein = .nein ∧
    verlustSchulfesteStelle true .offen = .offen := by decide

/-! ## Pädagogische Hochschulen (§§ 223, 224) -/

/-- § 223 Abs 1 Satz 2: Jahresurlaub in Stunden für vorübergehend zugewiesene Lehrpersonen, deren Zuteilung vor dem 1. September 2013
    begonnen hat und seither ununterbrochen andauert: 240. Sonst richtet er sich nach den Maßgaben des § 200l Abs 2 Z 4 (`none`).
    @key p223/abs1/satz2 -/
def phUrlaubsstunden (beginn : Datum) (ununterbrochen : Bool) : Option Nat :=
  if beginn.lt ⟨2013, 9, 1⟩ && ununterbrochen then some 240 else none

example : phUrlaubsstunden ⟨2013, 8, 31⟩ true = some 240 ∧ phUrlaubsstunden ⟨2013, 9, 1⟩ true = none ∧
    phUrlaubsstunden ⟨2013, 8, 31⟩ false = none := by decide

/-- § 224: Mitverwendung an einer Pädagogischen Hochschule auf Antrag des Rektorats, höchstens zehn Werteinheiten.
    @key p224/t1/satz2 -/
def phMitverwendungZulaessig (antragRektorat : Bool) (werteinheitenTausendstel : Nat) : Bool :=
  antragRektorat && decide (werteinheitenTausendstel ≤ 10000)

example : phMitverwendungZulaessig true 10000 = true ∧ phMitverwendungZulaessig true 10001 = false ∧ phMitverwendungZulaessig false 5000 = false := by
  decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p208/abs2: Verweis auf § 41 Abs 1 für Lehrer in Auslandsverwendung
@nicht-modelliert p209/abs3: Verweis auf die Bestimmungen der Beamten der Dienststelle über Dienstpflichten, Feiertagsruhe und Urlaub
@nicht-modelliert p211/t1: Pflicht zum regelmäßigen Unterricht und zu den lehramtlichen Obliegenheiten; ein Verstoß ist nach dem Disziplinarrecht zu beurteilen
@nicht-modelliert p212/abs1: Verweis auf das BLVG für das Ausmaß der Lehrverpflichtung
@nicht-modelliert p212a/abs2: Pflichten während der Sommerschule wie beim Unterricht
@nicht-modelliert p212a/abs3: Standort der Sommerschule ist Dienstort
@nicht-modelliert p212a/abs4: Vorgesetztenstellung und Aufsicht der Schulleitung
@nicht-modelliert p212a/abs5/satz1: Kann-Befugnis zur Übertragung der Leitung
@nicht-modelliert p212a/abs6: Aufgaben der übertragenen Leitung; zusätzlicher Unterricht nur ohne Beeinträchtigung
@nicht-modelliert p213/abs1: Einleitung: §§ 50a bis 50g gelten mit den folgenden Abweichungen
@nicht-modelliert p213/abs2b/satz2: § 50a Abs 3 (Gesamtzeitraum) gilt für solche Zeiten nicht
@nicht-modelliert p213/abs4: Anrechnung überschrittener Jahresfristen auf den Gesamtzeitraum des § 50a Abs 3
@nicht-modelliert p213/abs5: Fortbildungspflicht bleibt unberührt
@nicht-modelliert p213/abs6: ganze Unterrichtsstunden statt ganzer Stunden bei § 50c Abs 2
@nicht-modelliert p213/abs7/satz1: § 50c Abs 3 gilt für Lehrer nicht
@nicht-modelliert p213/abs7/satz2: Soll-Vorschrift zur geringeren Heranziehung von Teilzeitkräften ohne Rechtsfolge
@nicht-modelliert p213/abs10/z2: Die Supplierstunde steht der Pflegeteilzeit nicht entgegen (§ 50f Abs 4)
@nicht-modelliert p213a/abs1/satz2: Aufgaben der Vertretung während der Abwesenheit der Leitung
@nicht-modelliert p213a/abs3: Diensteinteilung zur dauernden Vertretung
@nicht-modelliert p213e: Planung der Fort- und Weiterbildung für drei Schuljahre mit schriftlicher Zusammenfassung und Beurteilung der digitalen Kompetenzen; Pflichten der Leitung ohne Rechnung
@nicht-modelliert p215/t1/satz1: Meldepflicht bei gerechtfertigter Abwesenheit nach § 53 an die unmittelbar vorgesetzte Stelle, ohne eigene Frist
@nicht-modelliert p219/abs4/satz1: Rückberufung aus dem Ferienurlaub aus wichtigen dienstlichen Gründen; die Wertung ist selbst die ganze Regel
@nicht-modelliert p219/abs4/satz2: Fortsetzung des Ferienurlaubs, sobald es der Dienst gestattet
@nicht-modelliert p219/abs5a: Rückkehrrecht an die bisherige Schule anstelle von § 75b Abs 3 und 4 sowie Aufhebungsvermerk
@nicht-modelliert p219/abs5c: Auslandsverwendung in einem Austauschprogramm wird § 75a Abs 2 Z 2 lit a gleichgehalten
@nicht-modelliert p219/abs6/z1: Verbrauch nur in vollen Unterrichtsstunden
@nicht-modelliert p219/abs6/z5: Schuljahr statt Kalenderjahr bei § 76 Abs 6 und 7
@nicht-modelliert p219/abs6/z6: § 76 Abs 8 und 9 gelten nicht
@nicht-modelliert p219a/abs1/satz1: Einleitung der Abweichungen zu § 78a
@nicht-modelliert p219a/abs1/z3/satz2: Soll-Grenze von 20 Stunden im Monatsdurchschnitt
@nicht-modelliert p219a/abs1/z4: keine weitere Lehrpflichtermäßigung für Gemeindemandatare
@nicht-modelliert p219a/abs1/z5: keine Festlegung nach § 78a Abs 5, wenn der Stundenplan die Freistellung schon berücksichtigt
@nicht-modelliert p220/abs1/z2: Feststellung auch bei möglichem Einfluss auf die Verleihung einer leitenden Funktion, abweichend von § 83 Abs 1
@nicht-modelliert p220/abs1/z3: Einrichtung der Kommissionen bei der Bildungsdirektion
@nicht-modelliert p220/abs2: Zusammensetzung des Senats bei Religionslehrern
@nicht-modelliert p221/abs1: Zusammensetzung des Disziplinarsenats bei Lehrpersonen
@nicht-modelliert p221/abs2: Religionslehrperson desselben Bekenntnisses im Senat
@nicht-modelliert p223/abs1/satz1: Verweis auf die §§ 200d bis 200l für Hochschullehrpersonen (anderes Paket)
@nicht-modelliert p223/abs2: Das BLVG gilt für sie nicht
@nicht-modelliert p224/t1/satz1: Zeitraum der Zuweisung vom 1. September bis 31. August des Folgejahres, in begründeten Fällen kürzer
-/

end AustrianLawLean.BDG.LehrerDienst

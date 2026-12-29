import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Höfe, gemeinsame Regeln: Volljährigkeit, Versorgung, Stundung, Nachtragserbteilung und Erlöschen

Keine Rechtsauskunft. Siehe README.

Gemeinsam für das Tiroler Höferechtsgesetz (Gesetzesnummer 10001710) und das Kärntner Erbhöfegesetz 1990 (Gesetzesnummer 10002891). Das Anerbengesetz
(Gesetzesnummer 10001969) ist nicht in diesem Paket; sein § 18 Abs 1 meint den „inneren Wert des seinerzeitigen Übernahmspreises“, nicht den Nennbetrag,
und fällt deshalb nicht unter diese Regel. Gleich ist der Wortlaut dieser Regeln:

* **Versorgung minderjähriger Abkömmlinge** „längstens bis zur Volljährigkeit“: THRG § 23 Abs 1 („längstens aber bis zum Eintritt der Volljährigkeit“),
  AnerbG § 13 Abs 1 („längstens bis zur Volljährigkeit“). Das KEHG (§ 16 Abs 1) ist anders gefasst und hier nicht eingeordnet (siehe dort).
* **Nachtragserbteilung**: „innerhalb von zehn Jahren nach dem Tod des Verstorbenen oder, falls er minderjährig ist, nach dem Eintritt der
  Volljährigkeit“ (THRG § 25 Abs 1; KEHG § 21 Abs 1 mit „binnen zehn Jahren“, sonst inhaltsgleich). Der Mehrbetrag ist der Erlös über den Übernahmswert, abzüglich der Verbesserungen
  (THRG § 25 Abs 1; KEHG § 21 Abs 1). Das Antragsrecht „erlischt drei Jahre nach der Einverleibung des Eigentumsrechts des
  Erwerbers“ (KEHG § 22 Abs 2; THRG § 25 Abs 5 sagt „des Eigentums des Erwerbers“). Die Ausnahme für den Erwerb durch Ehegatten, Elternteil oder Kind des
  Anerben (THRG § 25 Abs 3; KEHG § 21 Abs 3).
* **Stundung der Abfindung** „um höchstens drei Jahre ab der Rechtskraft der Einantwortung“ (THRG § 22 Abs 1), „höchstens drei Jahren ab Rechtskraft
  der Einantwortung“ (KEHG § 13 Abs 1); beide nur, wenn sich die Miterben nicht einigen. Bei Veräußerung vor Ablauf der Frist werden die Ansprüche in Tirol sogleich fällig (THRG § 22 Abs 3), in Kärnten
  können die Berechtigten die Auszahlung sogleich begehren (KEHG § 13 Abs 3); jeweils nicht beim Erwerb durch die genannten Angehörigen.

Fristen werden nie von Hand gerechnet: das Ende hängt an `Grundlagen/Fristende` (Art 5 EuFrÜb). Ob die Verschiebung auf den nächsten Werktag für
diese Fristen gilt, ist im Wortlaut nicht geregelt. Das Modell nimmt deshalb beide Enden (Lesart): den rechnerischen Tag und den nach Art 5 EuFrÜb
verschobenen; dazwischen ist das Ergebnis `offen`.

## Geltungsbeginn

Die Regeln gelten in den Fassungen, die das RIS für die drei Gesetze führt: THRG § 25 seit 31. 7. 2015, § 23 Abs 1 seit 1. 6. 2019; KEHG §§ 21 und 22
seit 1. 1. 2017 (§ 24 Abs 4), § 2 Abs 1 seit 1. 6. 2019; AnerbG § 18 seit 1. 1. 2017, § 13 Abs 1 seit 1. 6. 2019. Jede Funktion gibt für Vorgänge vor dem
1. Juni 2019 `offen` (`mitFassung`), weil die früheren Fassungen hier nicht gelesen sind. Die Übergangsbestimmungen (Art 2 THRG, Art 3 AnerbG,
§ 24 KEHG) knüpfen die Nachtragserbteilung an die Übertragung nach dem 1. Jänner 1990, nicht an den Erbfall.

## Annahmen

* **Volljährigkeit:** Die Volljährigkeit tritt mit dem 18. Geburtstag ein (`geburt.plusJahre 18`, Lesart; § 21 ABGB ist hier nicht gelesen). Am
  Geburtstag selbst ist die Person volljährig.
* **Minderjährig beim Tod:** „falls er minderjährig ist“ bezieht sich auf den Tod des Verstorbenen (Lesart); der Eingabe `minderjaehrigBeiTod`.
* **Jahresfristen:** Ein Jahr wird mit `Datum.plusJahre` gezählt (Jahrestag; der 29. Februar wird zum 28. Februar). Ob der Tag des Ereignisses mitzählt,
  ist nicht ausdrücklich geregelt; das Modell zählt ihn nicht mit.
* **Mehrbetrag:** Beträge sind in ganzen Cent (`Int`). Die Verbesserungen werden zum Übernahmswert hinzugerechnet (THRG § 25 Abs 1 und KEHG § 21 Abs 1
  ziehen sie vom Erlös ab; das ergibt dieselbe Zahl). Der Übernahmswert ist der Betrag, den die Gerichte festgesetzt haben, als Eingabe.
* **Verkauf am letzten Tag:** „vor Ablauf der Frist“ (§ 22 Abs 3 THRG, § 13 Abs 3 KEHG) heißt: bis einschließlich zum Tag `frist` (Lesart).

* **COVID-19 (2020-03-22 bis 2020-04-30):** Die Fristen dieser Regeln sind solche des materiellen Rechts (Nachtragserbteilung, Erlöschen des
  Antragsrechts, Stundung); die Hemmungsregeln der COVID-19-Gesetze für Fristen vor Behörden und Gerichten sind hier nicht angewandt, und Fristen, die
  in diese Zeit fielen, sind nicht geprüft.

## Modelliert

* `volljaehrigAm`, `versorgungW` (THRG § 23 Abs 1).
* `nachtragsBeginn`, `nachtragsfristRechnerisch`, `erloeschenRechnerisch` (THRG § 25; KEHG § 21, § 22 Abs 2).
* `fristEnde`, `rechtzeitig` (zwei Enden, dazwischen offen).
* `mehrbetrag`, `offenerBetrag`, `nachtragsPflicht` (THRG § 25 Abs 1, 3 und 4; KEHG § 21 Abs 1 und 3).
* `stundungsEnde`, `stundungZulaessigW` (THRG § 22 Abs 1; KEHG § 13 Abs 1).
* `sofortFaellig` (THRG § 22 Abs 3; KEHG § 13 Abs 3): Veräußerung bis zum letzten Tag der Frist (Lesart, siehe unten).

## Befunde

* **Die Nachtragserbteilung hat zwei Enden, wenn der Samstag oder Sonntag das Fristende ist.** Das Modell zeigt bei einem Tag nach dem rechnerischen
  Ende `offen`, nicht `nein`, solange offen ist, ob Art 5 EuFrÜb gilt (Fristende am Samstag 3. 1. 2026: Veräußerung am Montag 5. 1. 2026 offen).
* **Der Mehrbetrag ist nie negativ**, und ein Erlös bis zur Summe aus Übernahmswert und Verbesserungen ergibt null (Beispiele unten).

## Nicht modelliert

* Erlös und Verwendung nach der Rechtsprechung: der höhere tatsächlich erzielte Erlös zählt, Verkaufskosten sind abziehbar (RS0132993); Schuldentilgung und
  Eigenleistungen als Verwendung (RS0128826, RS0128827, Tirol): Eigenleistungen beim Neubau der Hofstelle zählen; Schuldentilgung kommt als Investition
  in Betracht, nicht aber die Tilgung der Ausgleichszahlung an die weichenden Erben bei Veräußerung der Hofstelle oder eines Teils des Hofs. Das Modell
  kennt nur die Eingaben.
* Übertragung durch den Anerben unter Lebenden als Tatbestand (eine Übertragung von Todes wegen erfüllt ihn nicht, RS0122789): die Eingabe `uebertragung`
  setzt sie voraus. Teilveräußerung eines Nebenteils (Hofteil, Unternehmen) und Nebenbedingungen sind nicht getrennt geprüft.
* Die Verwendung des Mehrbetrags (THRG § 25 Abs 4, KEHG § 22 Abs 1): Die Eingabe ist der bereits verwendete Betrag; ob eine Verwendung
  „gleichwertigen Grundstücken“ oder „Bewirtschaftung des Hofes“ betrifft, hängt vom Gesetz ab und steht in den Modulen der einzelnen Gesetze.
* Teile des Hofes (Verhältnis der Übernahmswerte): ohne Rundungsregel, deshalb nicht gerechnet.
* Zwangsversteigerung (THRG § 25 Abs 2, KEHG § 21 Abs 2): nicht modelliert.
* Verlust der Versorgung bei verweigerter Mithilfe (THRG § 23 Abs 1 Satz 3, KEHG § 16 Abs 2 Satz 2).
* Die weitere Übertragung des von Ehegatten, Elternteil oder Kind erworbenen Eigentums (THRG § 25 Abs 3, KEHG § 21 Abs 3).

## Rechtsprechung

Abfrage im RIS nach den Rechtssätzen zu § 21 des Kärntner Erbhöfegesetzes (Justiz, Treffer im Zwischenspeicher). Verwendet
werden nur die Rechtssätze, die über den Wortlaut hinausgehen; sie stehen unter den Spannungen.

## Spannungen

### Nachtragserbteilung braucht nach der Rechtsprechung eine Verkürzung des weichenden Miterben
**Art:** Ergänzung

**Wortlaut:** § 21 Abs 1 KEHG: „so hat er jenen Betrag zur Nachtragserbteilung herauszugeben, um den der bei einem Verkauf erzielbare
Erlös den Übernahmswert übersteigt“ (`NOR40173219`). Eine Verkürzung des Miterben nennt der Text nicht.

**Rechtsprechung:** OGH 6 Ob 11/93 und 6 Ob 275/07w, RS0050443 (ECLI:AT:OGH0002:1994:RS0050443): Voraussetzung einer Nachtragsabhandlung ist eine Verkürzung des
weichenden Miterben gegenüber der nichtbäuerlichen Erbfolge.

Der Rechtssatz nennt auch THRG § 25.

**Modell:** Die Verkürzung ist eine eigene Wertung (`verkuerzung`): Ohne sie ist die Pflicht zur Nachtragserbteilung offen oder verneint. Wie sie zu
berechnen ist, ist nicht modelliert. Wortlaut und Rechtssatz gehen hier nicht auseinander, der Rechtssatz geht nur weiter.

### Der Rechtssatz nimmt auch weitere Verwandte in gerader Linie von der Nachtragserbteilung aus
**Art:** Höchstgericht

**Wortlaut:** § 21 Abs 3 KEHG; § 25 Abs 3 THRG (Ehegatte, ein Elternteil oder ein Kind)

**Rechtsprechung:** OGH 6 Ob 275/07w, RS0124372 (ECLI:AT:OGH0002:2008:RS0124372): Der Erwerb durch den Ehegatten oder einen in gerader Linie Verwandten
des Anerben führt nicht zur Nachtragserbteilung; überträgt der Angehörige das erworbene Eigentum innerhalb der Frist an einen anderen, kommt es zu ihr.

**Modell:** Der Wortlaut nennt nur Ehegatte, Elternteil und Kind, der Rechtssatz alle Verwandten in gerader Linie. Für einen Erwerb durch Enkel oder
Großeltern (Eingabe für weitere Verwandte in gerader Linie) gibt das Modell deshalb `offen`, wo sonst eine Pflicht bestünde. Die weitere Übertragung durch den Angehörigen
regeln THRG § 25 Abs 3 und KEHG § 21 Abs 3 ausdrücklich („wohl aber“); sie ist hier nicht als eigene Rechnung modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Hoefe.Gemeinsam

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-- Der Tag der Volljährigkeit: der 18. Geburtstag (Lesart, siehe Annahmen). -/
def volljaehrigAm (geburt : Datum) : Datum := geburt.plusJahre 18

/-- Versorgung eines minderjährigen Abkömmlings (THRG § 23 Abs 1): Sie besteht, solange er auf dem Hof aufwächst bzw. dort lebt
    und Miterbe ist, sich nicht selbst erhalten kann und noch nicht volljährig ist (`stichtag` vor dem Tag der Volljährigkeit). `selbsterhaltend` ist
    eine Wertung: `ja` beendet die Versorgung, `offen` lässt sie offen. `vonAndererSeite`: ob der Unterhalt von anderer Seite erhältlich ist. -/
def versorgungW (volljaehrig stichtag : Datum) (aufHofUndMiterbe : Bool) (selbsterhaltend vonAndererSeite : Wertung) : Wertung :=
  if !aufHofUndMiterbe then .nein
  else if Datum.le volljaehrig stichtag then .nein
  else Wertung.und (Wertung.nicht selbsterhaltend) (Wertung.nicht vonAndererSeite)

/-- Der Beginn der Zehnjahresfrist der Nachtragserbteilung: der Tod, bei einem Anerben, der beim Tod minderjährig ist, die Volljährigkeit. -/
def nachtragsBeginn (tod volljaehrig : Datum) (minderjaehrigBeiTod : Bool) : Datum :=
  if minderjaehrigBeiTod then volljaehrig else tod

/-- Der rechnerische letzte Tag der Zehnjahresfrist „binnen zehn Jahren nach dem Tod“ (oder nach der Volljährigkeit), Jahrestag. -/
def nachtragsfristRechnerisch (tod volljaehrig : Datum) (minderjaehrigBeiTod : Bool) : Datum :=
  (nachtragsBeginn tod volljaehrig minderjaehrigBeiTod).plusJahre 10

/-- Der rechnerische Tag, an dem das Antragsrecht erlischt: drei Jahre nach der Einverleibung des Eigentumsrechts des Erwerbers. -/
def erloeschenRechnerisch (einverleibung : Datum) : Datum := einverleibung.plusJahre 3

/-- Das Ende einer Frist mit rechnerischem letztem Tag `rechnerisch`, wenn offen ist, ob Art 5 EuFrÜb den Tag auf den nächsten Werktag rückt. Der frühere
    Tag ist der rechnerische, der spätere der nach Art 5 EuFrÜb verschobene (Lesart: beide Enden, dazwischen offen). Fällt der rechnerische Tag auf
    einen Werktag, sind beide gleich, und das Ende steht fest. -/
def fristEnde (rechnerisch : Datum) : Option Ende :=
  if Datum.lt rechnerisch ⟨2000, 1, 1⟩ then none
  else
    let t := rechnerisch.toTag
    some (Ende.aus t (max t (Regel.art5.ende (argKalender .offen) t).spaet))

/-- Ob eine Handlung am Tag `tag` innerhalb der Frist mit rechnerischem Ende `rechnerisch` liegt (Wertung, siehe `fristEnde`). Vor dem Jahr 2000 rechnet
    `Datum.toTag` die Tage nicht; dort ist das Ergebnis `offen`. -/
def rechtzeitig (rechnerisch tag : Datum) : Wertung :=
  match fristEnde rechnerisch with
  | none => .offen
  | some e => e.rechtzeitig tag.toTag

/-- Der Mehrbetrag in Cent (THRG § 25 Abs 1, KEHG § 21 Abs 1): um wie viel der erzielbare Erlös den Übernahmswert zuzüglich der
    Verbesserungen übersteigt; nie negativ. -/
def mehrbetrag (erloes uebernahmswert verbesserungen : Int) : Int :=
  max 0 (erloes - (uebernahmswert + verbesserungen))

/-- Der Betrag, der nach Abzug einer zulässigen Verwendung herauszugeben bleibt (Eingabe `verwendet`, nur Verwendungen nach dem Gesetz). -/
def offenerBetrag (erloes uebernahmswert verbesserungen verwendet : Int) : Int :=
  max 0 (mehrbetrag erloes uebernahmswert verbesserungen - verwendet)

/-- Besteht eine Pflicht zur Nachtragserbteilung? Ein Erwerb durch Ehegatten, Elternteil oder Kind des Anerben ist ausgenommen; ist nichts herauszugeben,
    besteht keine Pflicht (feststehend schlägt offen). Sonst entscheidet die Rechtzeitigkeit der Veräußerung (`rechtzeitigW`) zusammen mit der
    Verkürzung des weichenden Miterben (`verkuerzung`, eine Wertung; RS0050443). -/
def nachtragsPflicht (rechtzeitigW : Wertung) (anFamilie : Bool) (betrag : Int) (verkuerzung : Wertung) : Wertung :=
  if anFamilie then .nein
  else if betrag = 0 then .nein
  else Wertung.und verkuerzung rechtzeitigW

/-- Das Ende der Stundung: drei Jahre ab der Rechtskraft der Einantwortung (THRG § 22 Abs 1, KEHG § 13 Abs 1). -/
def stundungsEnde (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 3

/-- Ist die Stundung bis `ende` zulässig? Der Antrag des Übernehmers (`antrag`) ist eine Wertung; eine Frist über drei Jahre ab der Rechtskraft ist
    nicht zulässig (`nein`). Ohne Antrag entscheidet das Gericht über die Auszahlung nach billigem Ermessen, deshalb dann `offen`. -/
def stundungZulaessigW (antrag : Wertung) (ende rechtskraft : Datum) : Wertung :=
  if Datum.le ende (stundungsEnde rechtskraft) then (match antrag with | .ja => .ja | _ => .offen) else .nein

/-- Werden die Abfindungsansprüche sofort fällig? Ja, wenn der Übernehmer den Hof bis einschließlich zum Tag `frist` (Lesart: noch vor Ablauf) an jemand
    anderen als Ehegatten, Elternteil oder Kind überträgt. -/
def sofortFaellig (uebertragung frist : Datum) (anFamilie : Bool) : Bool :=
  Datum.le uebertragung frist && !anFamilie


/-- Vor dem 1. Juni 2019 ist die Fassung der modellierten Paragraphen nicht gelesen (die Änderungen 2015, 2017, 2018 und 2019 betreffen die Höfe
    unterschiedlich). Die Funktionen der drei Gesetze geben dafür `offen`, nicht eine Antwort aus der jetzigen Fassung. Gilt für das Datum `d`
    (Todestag, Übertragung oder Rechtskraft, je nach Regel). -/
def vorFassung2019 (d : Datum) : Bool := Datum.lt d ⟨2019, 6, 1⟩

/-- Gibt eine Antwort, sofern die Fassung für das Datum `d` gelesen ist, sonst `offen`. -/
def mitFassung (d : Datum) (w : Wertung) : Wertung :=
  if vorFassung2019 d then .offen else w

/-! ## Beispiele -/

example : volljaehrigAm ⟨2008, 6, 15⟩ = ⟨2026, 6, 15⟩ := by decide
example : versorgungW ⟨2026, 6, 15⟩ ⟨2026, 6, 14⟩ true .nein .nein = .ja := by decide
example : versorgungW ⟨2026, 6, 15⟩ ⟨2026, 6, 15⟩ true .nein .nein = .nein := by decide
example : versorgungW ⟨2026, 6, 15⟩ ⟨2026, 6, 14⟩ false .nein .nein = .nein := by decide
example : versorgungW ⟨2026, 6, 15⟩ ⟨2026, 6, 14⟩ true .ja .nein = .nein := by decide

example : nachtragsfristRechnerisch ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ false = ⟨2030, 6, 15⟩ := by decide
example : nachtragsfristRechnerisch ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ true = ⟨2040, 1, 1⟩ := by decide
example : nachtragsfristRechnerisch ⟨2020, 2, 29⟩ ⟨2030, 1, 1⟩ false = ⟨2030, 2, 28⟩ := by decide
example : erloeschenRechnerisch ⟨2025, 1, 1⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Am Freitag 2. 1. 2026 ist eine Frist, die am Samstag 3. 1. 2026 endet, eingehalten; am Dienstag 6. 1. 2026 nicht mehr. Am Montag 5. 1. 2026
    ist es offen, ob die Frist nach Art 5 EuFrÜb bis dahin läuft. -/
example : rechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 2⟩ = .ja := by decide
example : rechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 5⟩ = .offen := by decide
example : rechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 6⟩ = .nein := by decide

example : mehrbetrag 1000 700 100 = 200 := by decide
example : mehrbetrag 800 700 100 = 0 := by decide
example : mehrbetrag 801 700 100 = 1 := by decide
example : mehrbetrag 500 700 100 = 0 := by decide
example : offenerBetrag 1000 700 100 150 = 50 := by decide
example : offenerBetrag 1000 700 100 300 = 0 := by decide

theorem mehrbetrag_nichtnegativ (e u v : Int) : 0 ≤ mehrbetrag e u v := by
  unfold mehrbetrag
  exact Int.le_max_left _ _

example : nachtragsPflicht .ja false 200 .ja = .ja := by decide
example : nachtragsPflicht .ja true 200 .ja = .nein := by decide
example : nachtragsPflicht .ja false 0 .ja = .nein := by decide
example : nachtragsPflicht .offen false 200 .ja = .offen := by decide
example : nachtragsPflicht .ja false 200 .offen = .offen := by decide
example : nachtragsPflicht .ja false 200 .nein = .nein := by decide

example : stundungZulaessigW .ja ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja := by decide
example : stundungZulaessigW .ja ⟨2029, 3, 3⟩ ⟨2026, 3, 2⟩ = .nein := by decide
example : sofortFaellig ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false = true := by decide
example : sofortFaellig ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ true = false := by decide
example : sofortFaellig ⟨2029, 3, 2⟩ ⟨2029, 3, 2⟩ false = true := by decide
example : sofortFaellig ⟨2029, 3, 3⟩ ⟨2029, 3, 2⟩ false = false := by decide
example : versorgungW ⟨2026, 6, 15⟩ ⟨2026, 6, 14⟩ true .nein .ja = .nein := by decide
example : stundungZulaessigW .nein ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = .offen := by decide
example : mitFassung ⟨2019, 5, 31⟩ .ja = .offen := by decide
example : mitFassung ⟨2019, 6, 1⟩ .ja = .ja := by decide

end AustrianLawLean.Hoefe.Gemeinsam

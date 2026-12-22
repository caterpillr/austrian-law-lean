import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Anweisung: Ermächtigung, Annahme, Einwendungen, Widerruf (§§ 1400 bis 1403 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1400 (`NOR12019145`, Überschrift „Anweisung (Assignation)“), § 1401 (`NOR12019146`), § 1402 (`NOR12019147`), § 1403 (`NOR12019148`). Die Anweisung ist vom Auftrag und von der Vollmacht zu unterscheiden (§ 1403 Abs 1 verweist auf die Bevollmächtigung, siehe die Module ABGB.Bevollmaechtigung und ABGB.VollmachtEnde).

Zitate:
* **§ 1400 ABGB:** „Durch die Anweisung auf eine Leistung eines Dritten wird der Empfänger der Anweisung (Assignatar) zur Einhebung der Leistung bei dem Angewiesenen (Assignat) und der letztere zur Leistung an ersteren für Rechnung des Anweisenden (Assignant) ermächtigt. Einen unmittelbaren Anspruch erlangt der Anweisungsempfänger gegen den Angewiesenen erst, wenn die Erklärung des Angewiesenen über die Annahme der Anweisung ihm zugekommen ist.“
* **§ 1401 ABGB:** „(1) Insoweit der Angewiesene das zu Leistende dem Anweisenden bereits schuldet, ist er diesem gegenüber verpflichtet, der Anweisung Folge zu leisten. Wenn durch die Anweisung eine Schuld des Anweisenden bei dem Empfänger, der die Anweisung angenommen hat, getilgt werden soll, ist der Empfänger verpflichtet, den Angewiesenen zur Leistung aufzufordern. (2) Will der Empfänger von der Anweisung keinen Gebrauch machen oder verweigert der Angewiesene die Annahme oder die Leistung, so hat der Empfänger dies dem Anweisenden ohne Verzug anzuzeigen. (3) Die Tilgung der Schuld erfolgt, wenn nichts anderes vereinbart ist, erst durch die Leistung.“
* **§ 1402 ABGB:** „Hat der Angewiesene die Anweisung dem Empfänger gegenüber angenommen, so kann er diesem nur solche Einwendungen entgegensetzen, welche die Gültigkeit der Annahme betreffen oder sich aus dem Inhalte der Anweisung oder aus seinen persönlichen Beziehungen zum Empfänger ergeben.“
* **§ 1403 ABGB:** „(1) Solange der Angewiesene die Anweisung noch nicht dem Empfänger gegenüber angenommen hat, kann sie der Anweisende widerrufen. Besteht zwischen dem Anweisenden und dem Angewiesenen kein anderer Rechtsgrund, so gelten für das Rechtsverhältnis zwischen beiden die Vorschriften über den Bevollmächtigungsvertrag; die Anweisung erlischt jedoch nicht durch den Tod des Anweisenden oder Angewiesenen. Inwiefern die Aufhebung der Anweisung auch gegenüber dem Empfänger rechtswirksam ist, bestimmt sich nach dem zwischen diesem und dem Anweisenden obwaltenden Rechtsverhältnis. (2) Der Anspruch des Empfängers gegen den Angewiesenen verjährt in drei Jahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1400" --text --anzahl 10`: 160 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1401: 13 Treffer, die ersten zehn gelesen (darunter drei Rechtssätze von Gerichten zweiter Instanz, RW0000819, RW0000821, RW0000824, hier nicht verwendet). Zu § 1402: 10 Treffer, alle gelesen. Zu § 1403: 8 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0019551** (`ECLI:AT:OGH0002:1979:RS0019551`, 3 Ob 526/79 und weitere, zuletzt 6 Ob 186/20a): Das abstrakte Geschäft der Anweisung bestehe in einer doppelten Ermächtigung: des Anweisungsempfängers zur Empfangnahme der Leistung und des Angewiesenen zur Leistung im eigenen Namen aus eigenem Vermögen für Rechnung des Anweisenden; im Unterschied zum Auftrag leiste der Angewiesene im eigenen Namen.
* **OGH RS0033178** (`ECLI:AT:OGH0002:1952:RS0033178`, 3 Ob 653/52 bis 9 Ob 102/06z): »Eine angenommene Anweisung wirkt als selbständiger Verpflichtungsgrund.« **RS0033174** (`ECLI:AT:OGH0002:1976:RS0033174`, 5 Ob 646/76 bis 9 Ob 102/06z): »Die Annahme der Anweisung erzeugt eine abstrakte Schuld. Einwendungen aus dem Deckungsverhältnis oder Valutaverhältnis kann der Angewiesene gegenüber dem Anweisungsempfänger nicht erheben.« **RS0033180** (`ECLI:AT:OGH0002:1927:RS0033180`, 1 Ob 1065/26 bis 9 Ob 102/06z): Der Angewiesene könne dem Empfänger einer titulierten Anweisung die Einwendungen entgegensetzen, die sich aus dem Inhalt der Anweisung ergeben.
* **OGH RS0033078** (`ECLI:AT:OGH0002:1957:RS0033078`, 7 Ob 316/57): »Im Zweifel ist die Anweisung zahlungshalber und nicht an Zahlungsstatt gegeben.« **RS0033076** (`ECLI:AT:OGH0002:1970:RS0033076`, 6 Ob 170/70): Der Anweisungsempfänger, der die Anweisung angenommen hat, müsse bei Verweigerung der Leistung durch den Angewiesenen dem Anweisenden unverzüglich Nachricht geben; bei Unterlassung hafte er für den verschuldeten Schaden und könne nicht auf das Valutaverhältnis zurückgreifen. **RS0032922** (`ECLI:AT:OGH0002:1979:RS0032922`, 4 Ob 569/79): Mängel des Valutaverhältnisses gäben dem Angewiesenen nicht das Recht, vom Empfänger zurückzufordern; er tilge auch dann seine Schuld gegenüber dem Anweisenden nach § 1401 Abs 3.
* **OGH RS0033084** (`ECLI:AT:OGH0002:1982:RS0033084`, 3 Ob 615/81, 6 Ob 383/97k): »Der Widerruf durch den Anweisenden nach Annahme der Anweisung gegenüber dem Empfänger ist wirkungslos.« **RS0033170** (`ECLI:AT:OGH0002:1929:RS0033170`, 2 Ob 355/29 bis 6 Ob 8/07f): Der Anweisende könne die Anweisung widerrufen, wenn zwar der Angewiesene, nicht aber der Anweisungsempfänger die Anweisung angenommen hat. **RS0109097** (`ECLI:AT:OGH0002:1997:RS0109097`, 3 Ob 2078/96a): Hat der Angewiesene die Anweisung auf Schuld angenommen, könne der Anweisende sie nicht widerrufen. **RS0121044** (`ECLI:AT:OGH0002:2006:RS0121044`, 8 Ob 38/06f): Beim Kreditkartengeschäft erfolge die Annahme vorweg und werde im Zeitpunkt der Unterzeichnung des Belegs wirksam; es fehle daher an der Möglichkeit eines Widerrufs vor Leistung.
* **OGH RS0032949** (`ECLI:AT:OGH0002:1981:RS0032949`, 1 Ob 506/81 und weitere, zuletzt 3 Ob 106/26y): Mit der Gutschrift entstehe ein unmittelbarer Anspruch des Kunden gegen die Bank; ein Überweisungsauftrag könne nur widerrufen werden, solange der Betrag nicht gutgeschrieben ist. **RS0033004** (`ECLI:AT:OGH0002:1988:RS0033004`, zuletzt 3 Ob 106/26y), **RS0032977** (`ECLI:AT:OGH0002:1981:RS0032977`), **RS0033030** (`ECLI:AT:OGH0002:1986:RS0033030`), **RS0032931** (`ECLI:AT:OGH0002:1975:RS0032931`), **RS0135423** (`ECLI:AT:OGH0002:2025:RS0135423`), **RS0017989** (`ECLI:AT:OGH0002:1992:RS0017989`), **RS0016460** (`ECLI:AT:OGH0002:1979:RS0016460`), **RS0010450** (`ECLI:AT:OGH0002:1980:RS0010450`): Giro-, Kreditkarten-, Garantie- und Anderkontofälle. Nicht modelliert.
* **OGH RS0033007** (`ECLI:AT:OGH0002:1979:RS0033007`, 4 Ob 569/79): Die Pflicht, der Anweisung Folge zu leisten, werde durch eine Änderung des Valutaverhältnisses nicht berührt; solange keine Annahme erfolgt ist, könne der Anweisende die Anweisung widerrufen. **RS0032722** (`ECLI:AT:OGH0002:1981:RS0032722`, 2 Ob 504/81): Werden alle Forderungen einer GmbH gegenüber der Beklagten an eine Dritte abgetreten, sei zumindest eine »Anweisung auf Schuld« im Sinne des § 1401 anzunehmen. Nicht modelliert.

## Spannungen

Keine Spannung belegt: Die gelesenen Rechtssätze bestätigen oder ergänzen den Wortlaut, ohne ihm zu widersprechen.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1400 Satz 2 knüpft den Anspruch an das „Zukommen“ der Annahmeerklärung, § 1403 Abs 1 Satz 1 den Widerruf an die Annahme „dem Empfänger gegenüber“. Ob der Widerruf auch zwischen Abgabe und Zugang der Annahmeerklärung noch möglich ist, sagt der Wortlaut nicht (RS0033084, RS0033170 und RS0109097 sagen es auch nicht ausdrücklich); das Modell gibt dann `none`.
* § 1401 Abs 1 Satz 1 sagt „Insoweit“; das Modell rechnet die Folgepflicht als Minimum von Schuld und Anweisungsbetrag.
* § 1401 Abs 3 sagt „wenn nichts anderes vereinbart ist“; RS0033078 sagt, die Anweisung sei im Zweifel zahlungshalber gegeben. Beides betrifft den Zeitpunkt der Tilgung, das Modell trennt „mit Annahme“ und „mit Leistung“ und nimmt die Vereinbarung als Eingabe.
* § 1402 sagt „nur solche Einwendungen“; das Modell rechnet die drei genannten Gruppen als zulässig und Deckungs- und Valutaverhältnis als nicht zulässig (RS0033174 bestätigt das); vor der Annahme sagt § 1402 nichts.
* § 1403 Abs 1 Satz 2 sagt „kein anderer Rechtsgrund“ und verweist auf das Vollmachtsrecht; das Modell erfasst nur das Nichterlöschen durch den Tod.
* § 1403 Abs 2 sagt „verjährt in drei Jahren“ ohne den Beginn der Frist; das Modell nimmt den Tag, an dem sie beginnt, als Eingabe.

## Befunde

* **§ 1400: Einen unmittelbaren Anspruch erlangt der Empfänger genau mit dem Zugang der Annahmeerklärung des Angewiesenen (`anspruch_gdw_zugekommen`).**
* **§ 1401: Der Angewiesene muss der Anweisung folgen, soweit er dem Anweisenden schuldet, höchstens bis zum Anweisungsbetrag (`folgepflicht_ist_min`, `folgepflicht_nie_ueber_anweisung`); der Empfänger muss auffordern, wenn die Anweisung seine Schuld tilgen soll und er sie angenommen hat (`aufforderungspflicht_gdw`); er muss unverzüglich anzeigen, wenn er nicht Gebrauch macht oder der Angewiesene verweigert (`anzeigepflicht_gdw`); mangels Vereinbarung tilgt erst die Leistung (`tilgung_mangels_vereinbarung_erst_durch_leistung`).**
* **§ 1402: Nach der Annahme sind nur Einwendungen gegen die Gültigkeit der Annahme, aus dem Inhalt der Anweisung und aus persönlichen Beziehungen zum Empfänger zulässig (`einwendung_gdw`, `deckung_valuta_nie_zulaessig`).**
* **§ 1403: Vor der Annahme kann der Anweisende widerrufen, nach ihr nicht (`widerruf_vor_und_nach_annahme`); der Tod beendet die Anweisung nicht (`tod_erlischt_nie`); der Anspruch des Empfängers verjährt mit Ablauf des letzten Tages der drei Jahre: Eine Klage an diesem Tag ist noch rechtzeitig (`verjaehrung_grenze`, `anspruch_verjaehrung_beispiele`).**

**Annahmen:** (1) Beträge in ganzen Cent. Die Verjährung rechnet in Kalendertagen. Eine Klage am letzten Tag ist rechtzeitig, erst am Tag danach ist verjährt. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist die Klage am nächsten Werktag rechtzeitig (Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`; Rechnung in `Grundlagen.MaterielleFrist`); der Karfreitag bleibt `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende `offen`. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. (2) Ob die Erklärung zugekommen ist, ist Tatsache als Eingabe. (3) Die Vereinbarung über den Zeitpunkt der Tilgung ist Eingabe (`none`: nichts vereinbart).

## Nicht modelliert

* § 1400: die Girokonto- und Überweisungsfälle (RS0032949, RS0033004, RS0032977, RS0033030, RS0032931, RS0135423), die Kreditkarte (RS0121044), die Garantie (RS0017989), die Abgrenzung zum Auftrag (RS0019551).
* § 1401: die Folgen unterlassener Anzeige (RS0033076), die Rückforderung bei Mängeln im Deckungs- oder Valutaverhältnis (RS0032922, RS0033073), die Anweisung auf Schuld bei Zession (RS0032722).
* § 1402: der Rückforderungsanspruch des Angewiesenen (RS0033146), die Titulierung (RS0033180).
* § 1403: das Rechtsverhältnis zwischen Anweisendem und Angewiesenem nach Vollmachtsrecht (Abs 1 Satz 2), die Wirkung der Aufhebung gegenüber dem Empfänger (Abs 1 Satz 3), der Beginn der Verjährung (Abs 2), die allgemeinen Verjährungsregeln im Modul ABGB.Verjaehrung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1400–1403 ABGB, OGH RS0032722, RS0033004 | `anspruch_gdw_zugekommen`, `folgepflicht_ist_min`, `einwendung_gdw`, `verjaehrung_grenze`

namespace AustrianLawLean.ABGB.Anweisung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-! ## Annahme und Anspruch (§ 1400 ABGB) -/

/-- Stand der Annahme der Anweisung durch den Angewiesenen: keine Annahme, Annahme erklärt, aber dem Empfänger noch nicht zugekommen, oder Erklärung dem Empfänger zugekommen. -/
inductive AnnahmeStand where
  | keine
  | erklaertNichtZugekommen
  | zugekommen
  deriving DecidableEq, Repr

/-- § 1400 Satz 2: Einen unmittelbaren Anspruch erlangt der Empfänger gegen den Angewiesenen erst, wenn die Annahmeerklärung ihm zugekommen ist. -/
def hatUnmittelbarenAnspruch (s : AnnahmeStand) : Bool :=
  s == .zugekommen

/-- **Befund (§ 1400 Satz 2):** Der Empfänger hat genau dann einen unmittelbaren Anspruch, wenn die Annahmeerklärung zugekommen ist. -/
theorem anspruch_gdw_zugekommen (s : AnnahmeStand) : hatUnmittelbarenAnspruch s = true ↔ s = .zugekommen := by
  cases s <;> simp [hatUnmittelbarenAnspruch]

/-! ## Pflichten (§ 1401 ABGB) -/

/-- § 1401 Abs 1 Satz 1: Soweit der Angewiesene dem Anweisenden das zu Leistende bereits schuldet, muss er der Anweisung Folge leisten; Betrag in Cent. -/
def folgepflichtCent (schuldetAnweisendemCent anweisungsbetragCent : Nat) : Nat :=
  min schuldetAnweisendemCent anweisungsbetragCent

/-- **Befund (§ 1401 Abs 1 Satz 1):** Die Folgepflicht ist das Minimum aus Schuld und Anweisungsbetrag. -/
theorem folgepflicht_ist_min (s a : Nat) : folgepflichtCent s a = min s a := rfl

/-- **Befund (§ 1401 Abs 1 Satz 1):** Die Folgepflicht übersteigt weder die Schuld noch den Anweisungsbetrag. -/
theorem folgepflicht_nie_ueber_anweisung (s a : Nat) : folgepflichtCent s a ≤ s ∧ folgepflichtCent s a ≤ a := by
  simp only [folgepflichtCent]
  omega

/-- § 1401 Abs 1 Satz 2: Der Empfänger muss den Angewiesenen zur Leistung auffordern, wenn durch die Anweisung eine Schuld des Anweisenden bei ihm getilgt werden soll und er die Anweisung angenommen hat. -/
def mussAuffordern (tilgungEinerSchuldBeimEmpfaenger empfaengerHatAngenommen : Bool) : Bool :=
  tilgungEinerSchuldBeimEmpfaenger && empfaengerHatAngenommen

/-- **Befund (§ 1401 Abs 1 Satz 2):** Aufzufordern ist genau bei beabsichtigter Tilgung und Annahme durch den Empfänger. -/
theorem aufforderungspflicht_gdw (t a : Bool) : mussAuffordern t a = true ↔ (t = true ∧ a = true) := by
  cases t <;> cases a <;> simp [mussAuffordern]

/-- § 1401 Abs 2: Der Empfänger muss dem Anweisenden ohne Verzug anzeigen, wenn er keinen Gebrauch machen will oder der Angewiesene die Annahme oder die Leistung verweigert. -/
def mussAnzeigen (empfaengerKeinGebrauch angewiesenerVerweigertAnnahme angewiesenerVerweigertLeistung : Bool) : Bool :=
  empfaengerKeinGebrauch || angewiesenerVerweigertAnnahme || angewiesenerVerweigertLeistung

/-- **Befund (§ 1401 Abs 2):** Anzuzeigen ist genau, wenn eine der drei Lagen vorliegt. -/
theorem anzeigepflicht_gdw (g a l : Bool) : mussAnzeigen g a l = true ↔ (g = true ∨ a = true ∨ l = true) := by
  cases g <;> cases a <;> cases l <;> simp [mussAnzeigen]

/-- Zeitpunkt der Tilgung der Schuld des Anweisenden beim Empfänger. -/
inductive Tilgung where
  | mitAnnahme
  | mitLeistung
  deriving DecidableEq, Repr

/-- § 1401 Abs 3: Mangels anderer Vereinbarung erfolgt die Tilgung erst durch die Leistung. -/
def tilgungszeitpunkt (vereinbart : Option Tilgung) : Tilgung :=
  vereinbart.getD .mitLeistung

/-- Ist die Schuld getilgt? Nach dem vereinbarten oder gesetzlichen Zeitpunkt; `angenommen`: der Angewiesene hat angenommen; `geleistet`: er hat geleistet. -/
def schuldGetilgt (vereinbart : Option Tilgung) (angenommen geleistet : Bool) : Bool :=
  match tilgungszeitpunkt vereinbart with
  | .mitAnnahme => angenommen
  | .mitLeistung => geleistet

/-- **Befund (§ 1401 Abs 3):** Ohne Vereinbarung tilgt erst die Leistung, nicht schon die Annahme. -/
theorem tilgung_mangels_vereinbarung_erst_durch_leistung (a g : Bool) : schuldGetilgt none a g = g := by
  simp [schuldGetilgt, tilgungszeitpunkt]

/-! ## Einwendungen (§ 1402 ABGB) -/

/-- Einwendung des Angewiesenen gegen den Empfänger: Gültigkeit der Annahme, Inhalt der Anweisung, persönliche Beziehungen zum Empfänger (§ 1402) sowie Einwendungen aus dem Deckungs- und dem
    Valutaverhältnis. -/
inductive Einwendung where
  | gueltigkeitAnnahme
  | inhaltAnweisung
  | persoenlicheBeziehung
  | deckungsverhaeltnis
  | valutaverhaeltnis
  deriving DecidableEq, Repr

/-- § 1402: Nach der Annahme kann der Angewiesene nur die drei genannten Einwendungen entgegensetzen (`some true`), alle anderen nicht (`some false`); vor der Annahme sagt § 1402 nichts (`none`). -/
def einwendungZulaessig (angenommen : Bool) (e : Einwendung) : Option Bool :=
  if angenommen then
    match e with
    | .gueltigkeitAnnahme => some true
    | .inhaltAnweisung => some true
    | .persoenlicheBeziehung => some true
    | .deckungsverhaeltnis => some false
    | .valutaverhaeltnis => some false
  else none

/-- **Befund (§ 1402):** Nach der Annahme sind genau die drei genannten Einwendungen zulässig. -/
theorem einwendung_gdw (e : Einwendung) :
    einwendungZulaessig true e = some true ↔
      (e = .gueltigkeitAnnahme ∨ e = .inhaltAnweisung ∨ e = .persoenlicheBeziehung) := by
  cases e <;> simp [einwendungZulaessig]

/-- **Befund (§ 1402, RS0033174):** Einwendungen aus Deckungs- und Valutaverhältnis sind nach der Annahme nie zulässig. -/
theorem deckung_valuta_nie_zulaessig :
    einwendungZulaessig true .deckungsverhaeltnis = some false ∧ einwendungZulaessig true .valutaverhaeltnis = some false := by
  exact ⟨rfl, rfl⟩

/-! ## Widerruf, Erlöschen und Verjährung (§ 1403 ABGB) -/

/-- § 1403 Abs 1 Satz 1: Solange der Angewiesene die Anweisung dem Empfänger gegenüber nicht angenommen hat, kann der Anweisende sie widerrufen. Zwischen Erklärung und Zugang der Annahme sagt der Wortlaut
    nichts (`none`). -/
def widerrufbar : AnnahmeStand → Option Bool
  | .keine => some true
  | .erklaertNichtZugekommen => none
  | .zugekommen => some false

/-- **Befund (§ 1403 Abs 1):** Vor der Annahme ist der Widerruf möglich, nach dem Zugang der Annahme nicht, dazwischen unentschieden. -/
theorem widerruf_vor_und_nach_annahme :
    widerrufbar .keine = some true ∧ widerrufbar .zugekommen = some false ∧ widerrufbar .erklaertNichtZugekommen = none := by
  exact ⟨rfl, rfl, rfl⟩

/-- Ereignis, das die Anweisung beenden könnte: Tod des Anweisenden, Tod des Angewiesenen oder Widerruf. -/
inductive Ereignis where
  | todAnweisender
  | todAngewiesener
  | widerruf
  deriving DecidableEq, Repr

/-- § 1403 Abs 1 Satz 2: Die Anweisung erlischt nicht durch den Tod des Anweisenden oder Angewiesenen; ein Widerruf wirkt, soweit er nach Satz 1 zulässig ist. -/
def anweisungErlischt (e : Ereignis) (s : AnnahmeStand) : Option Bool :=
  match e with
  | .todAnweisender => some false
  | .todAngewiesener => some false
  | .widerruf => widerrufbar s

/-- **Befund (§ 1403 Abs 1 Satz 2):** Der Tod des Anweisenden oder des Angewiesenen beendet die Anweisung nie, in jedem Stand der Annahme. -/
theorem tod_erlischt_nie (s : AnnahmeStand) :
    anweisungErlischt .todAnweisender s = some false ∧ anweisungErlischt .todAngewiesener s = some false := by
  exact ⟨rfl, rfl⟩

/-- § 1403 Abs 2: Ist der Anspruch des Empfängers gegen den Angewiesenen verjährt, wenn er am Tag `klage` klagt? Die drei Jahre laufen ab
    `beginn` (Eingabe, der Wortlaut nennt den Beginn nicht). Am letzten Tag `nein`, danach `ja`. -/
def anspruchVerjaehrt (k : Fristkalender) (beginn klage : Grundlagen.Datum) (hemmungBehauptet : Bool) : Wertung :=
  (inFristMitHemmung k (beginn.plusJahre 3) klage hemmungBehauptet).nicht

/-- **Befund (§ 1403 Abs 2):** Bis zum letzten Tag der drei Jahre, diesen eingeschlossen, ist der Anspruch nicht verjährt. -/
theorem verjaehrung_grenze (k : Fristkalender) (beginn klage : Grundlagen.Datum) (h : Bool)
    (hk : Grundlagen.Datum.le klage (beginn.plusJahre 3) = true) : anspruchVerjaehrt k beginn klage h = .nein := by
  rw [anspruchVerjaehrt, bis_zum_ende_mit_hemmung k _ klage h hk]; rfl

/-- **Befund (§ 1403 Abs 2):** Ist eine Hemmung oder Unterbrechung behauptet, meldet das Modell nie sicher „verjährt“. -/
theorem anspruch_mit_hemmung_nie_verjaehrt (k : Fristkalender) (beginn klage : Grundlagen.Datum) :
    anspruchVerjaehrt k beginn klage true ≠ .ja := by
  have h := mit_hemmung_nie_abgelaufen k (beginn.plusJahre 3) klage
  unfold anspruchVerjaehrt
  cases hc : inFristMitHemmung k (beginn.plusJahre 3) klage true <;> simp_all [Wertung.nicht]

/-- Beispiele. Beginn 10. 6. 2024: Klage am Donnerstag, 10. 6. 2027, nicht verjährt, am 11. 6. verjährt, bei behaupteter Hemmung `offen`.
    Beginn 14. 7. 2026, Ende am Samstag, 14. 7. 2029: Klage am Montag, 16. 7., nicht verjährt, am 17. 7. verjährt. Beginn 26. 3. 2024, Ende am
    Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`, am Mittwoch verjährt. Beginn 29. 2. 2024: Die drei Jahre
    enden am Sonntag, 28. 2. 2027; am Montag, 1. 3., nicht verjährt, am 2. 3. verjährt. -/
theorem anspruch_verjaehrung_beispiele :
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 16⟩ false = .nein ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 17⟩ false = .ja ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 31⟩ false = .ja ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ false = .nein ∧
    anspruchVerjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 2⟩ false = .ja := by
  decide +kernel

/-- Beispiele: Angewiesener schuldet 700, Anweisung über 1000: Folgepflicht 700; nach Annahme ist die Einwendung aus dem Valutaverhältnis nicht zulässig, die aus persönlicher Beziehung zulässig; ohne
    Vereinbarung ist die Schuld nach der bloßen Annahme nicht getilgt. -/
theorem anweisung_beispiele :
    folgepflichtCent 700 1000 = 700 ∧
    einwendungZulaessig true .valutaverhaeltnis = some false ∧ einwendungZulaessig true .persoenlicheBeziehung = some true ∧
    einwendungZulaessig false .inhaltAnweisung = none ∧
    schuldGetilgt none true false = false ∧ schuldGetilgt (some .mitAnnahme) true false = true ∧
    hatUnmittelbarenAnspruch .erklaertNichtZugekommen = false ∧ hatUnmittelbarenAnspruch .zugekommen = true ∧
    mussAuffordern true true = true ∧ mussAnzeigen false false true = true ∧ mussAnzeigen false false false = false := by
  decide

end AustrianLawLean.ABGB.Anweisung

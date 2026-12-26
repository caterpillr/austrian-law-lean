import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Agent, Makler, Angestellter: Wer handelt für den Versicherer? (§§ 43 bis 48 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 43 (`NOR40200788`), § 44 (`NOR40200789`), § 45 (`NOR40200790`), § 47 (`NOR40200791`), § 48 (`NOR40200792`). Frühere Fassungen: § 43 (`NOR12026462`, `NOR12037679`, `NOR40058545`, `NOR40118690`, `NOR40119967`, `NOR40138461`, `NOR40200813`), § 43a (`NOR12037680`), § 44 (`NOR12026463`, `NOR12037681`), § 45 (`NOR12026464`, `NOR40200814`), § 46 (`NOR12026465`), § 47 (`NOR12026466`, `NOR12037682`), § 48 (`NOR12026467`). § 43a und § 46 sind mit 30. September 2018 außer Kraft getreten.

* **Agenten** und angestellte Verkäufer stehen auf der Seite des Versicherers. Was man ihnen sagt oder zahlt, hat der Versicherer bekommen.
* **Makler** stehen auf der Seite des Kunden. Ihre Fehler und ihr Wissen treffen den Versicherer in der Regel nicht.
* **Pseudomakler** heißen Makler, sind aber vom Versicherer abhängig. Für ihre Fehler haftet der Versicherer.
* **Zusagen:** Ein Agent, der nur vermittelt, nimmt Anträge entgegen, kann sie aber nicht annehmen und auch keine Prämie stunden.
* **Klagen:** Den Versicherer kann man auch dort klagen, wo der Agent seinen Sitz hatte.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 43 bis 48 (Justiz), dazu Suche in den Entscheidungstexten.

* **OGH RS0080376** (`ECLI:AT:OGH0002:1975:RS0080376`) (Fassungen bis September 2018): Die Regeln gelten auch für »Gelegenheitsvermittler«.
* **OGH RS0115097** (`ECLI:AT:OGH0002:2001:RS0115097`): Für Angestellte galten sie vor Oktober 2018 nur, wenn sie »nach außen wie ein Vertreter auftreten«.
* **OGH RS0114041** (`ECLI:AT:OGH0002:2000:RS0114041`): Der Makler wird der Seite des Kunden zugerechnet, der Agent der des Versicherers.
* **OGH RS0080420** (`ECLI:AT:OGH0002:1984:RS0080420`): Der Agent, der nur vermittelt, ist Erfüllungsgehilfe des Versicherers, »auch bezüglich vorvertraglicher Aufklärungspflichten«. **OGH RS0080382** (`ECLI:AT:OGH0002:1991:RS0080382`): Das gilt auch für einen Makler, der zugleich Agent ist. Tritt er aber als Vertreter des Kunden auf, wird sein Wissen dem Versicherer nicht zugerechnet (T2).
* **OGH RS0106980** (`ECLI:AT:OGH0002:1997:RS0106980`): Der Versicherer muss »Fehlvorstellungen, die der Versicherungsnehmer über den Deckungsumfang äußert, richtigstellen«. **OGH RS0080898** (`ECLI:AT:OGH0002:1990:RS0080898`): Der Agent muss aber nicht von sich aus prüfen, ob die Bedingungen den Bedarf ganz abdecken.
* **OGH RS0106981** (`ECLI:AT:OGH0002:1997:RS0106981`): Bei verletzter Aufklärung wird der Kunde im Ergebnis so gestellt, als wäre er richtig versichert gewesen. **OGH RS0080386** (`ECLI:AT:OGH0002:1984:RS0080386`): Ein eigenes Mitverschulden, etwa weil er die Bedingungen nicht beachtet hat, wird berücksichtigt.
* **OGH RS0080361** (`ECLI:AT:OGH0002:1977:RS0080361`): Ein Agent, der nur vermittelt, kann keine Anträge annehmen und »keine Prämien stunden«; **OGH RS0080441** (`ECLI:AT:OGH0002:1977:RS0080441`): Ein Agent mit Abschlussvollmacht kann es.
* **OGH RS0115096** (`ECLI:AT:OGH0002:2001:RS0115096`): Eine Kündigung des Kunden kann der Agent nur mit besonderer Vollmacht zurückweisen.
* **OGH RS0080319** (`ECLI:AT:OGH0002:1959:RS0080319`): Einen Antrag auf ein Scheingeschäft nimmt der Agent nicht für den Versicherer entgegen.
* **OGH RS0080162** (`ECLI:AT:OGH0002:1934:RS0080162`): Mündliche Absprachen mit dem Agenten gelten, auch wenn sie nicht im Antrag stehen. **OGH RS0013998** (`ECLI:AT:OGH0002:1975:RS0013998`): Will der Versicherer das ausschließen, braucht es einen »auffallenden Aufdruck«.
* **OGH RS0117406** (`ECLI:AT:OGH0002:2003:RS0117406`) (Rechtslage 1995 bis September 2018): Privates Wissen eines Agenten, der nur vermittelt, zählt nur, wenn ihm die Bedeutung für den Versicherer bewusst war.
* **OGH RS0124345** (`ECLI:AT:OGH0002:2008:RS0124345`): Der Umfang der Vollmacht richtet sich auch gegenüber Verbrauchern nach §§ 43 ff, nicht nach § 10 KSchG.
* **OGH RS0124727** (`ECLI:AT:OGH0002:2009:RS0124727`): Am Sitz eines unabhängigen Maklers kann nicht geklagt werden, bei einem Anscheinsagenten oder Pseudomakler schon. **OGH RS0133381** (`ECLI:AT:OGH0002:2020:RS0133381`): Bei einem Subagenten zählt dessen Sitz. **OGH RS0080448** (`ECLI:AT:OGH0002:1965:RS0080448`): Der Agent muss im Inland sitzen.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 43 bis 44; 26 BlgNR XXVI. GP zu §§ 43 bis 46.

## Befunde

* **Dem Agenten gezahlt ist dem Versicherer gezahlt** (`versvg_vertreter_geld`): Behält der Agent das Geld, trägt der Versicherer den Verlust. Beim Makler gilt das nur, wenn ihm der Versicherer das Kassieren erlaubt hat. Umgekehrt hat der Kunde sein Geld erst, wenn es bei ihm ankommt.
* **Derselbe Irrtum, zwei Ergebnisse** (`versvg_vertreter_haftung`): Berät ein Agent falsch, haftet der Versicherer. Berät ein unabhängiger Makler falsch, haftet nur der Makler.
* **Der Pseudomakler ist kein Vertreter** (`versvg_vertreter_wer`): Der Versicherer haftet für seine Fehler, das Gesetz gibt dem Pseudomakler aber keine Vollmacht. Eine Kündigung in seinem Briefkasten ist daher noch nicht beim Versicherer.

## Spannungen

### Privates Wissen des Agenten
**Art:** Höchstgericht

**Wortlaut:** § 44 VersVG in der Fassung bis 30. September 2018: „Soweit nach den Vorschriften dieses Bundesgesetzes die Kenntnis des Versicherers erheblich ist, steht die Kenntnis eines nur mit der Vermittlung von Versicherungsgeschäften betrauten Agenten der Kenntnis des Versicherers nicht gleich.“ (`NOR12037681`). Ausgenommen waren nur Erklärungen des Kunden.

**Rechtsprechung:** **OGH RS0117406** (`ECLI:AT:OGH0002:2003:RS0117406`): Zuzurechnen ist auch das bei der Aufnahme des Antrags erlangte Wissen und privates Wissen, dessen Bedeutung dem Agenten bewusst war.

**Modell:** `wissenZaehlt` folgt dem OGH.

### Makler und Gericht am Sitz des Vermittlers
**Art:** Höchstgericht

**Wortlaut:** § 48 Abs 1 VersVG: „Hat ein Versicherungsvertreter den Vertrag vermittelt oder abgeschlossen, so ist für Klagen aus dem Versicherungsverhältnis gegen den Versicherer das Gericht zuständig, in dessen Sprengel der Versicherungsvertreter zur Zeit der Vermittlung oder des Abschlusses des Vertrages seine gewerbliche Niederlassung oder in deren Ermanglung seinen Wohnsitz hatte.“ (`NOR40200792`). Der Pseudomakler ist nach § 43 kein Versicherungsvertreter.

**Rechtsprechung:** **OGH RS0124727** (`ECLI:AT:OGH0002:2009:RS0124727`) (zu § 48 alt): Der Gerichtsstand gilt auch, wenn ein Pseudomakler vermittelt hat.

**Modell:** `gerichtAmSitz` folgt dem OGH auch für die Zeit ab Oktober 2018.

## Auslegung

* **§ 43, Angestellte:** Seit Oktober 2018 genügt es, dass der Angestellte Versicherungen vertreibt. Andere Angestellte, etwa im Schadensbüro, erfasst das Modell nicht.
* **Nur gelegentlich vermittelt:** RS0080376 stammt aus der Zeit vor der Neufassung. § 43 spricht heute vom „selbständigen Versicherungsagenten“, 26 BlgNR XXVI. GP hält eine Regel für den Gelegenheitsagenten für entbehrlich. Ob er seit Oktober 2018 noch erfasst ist, klärt das Modell nicht; `Rolle.agent` setzt die Einordnung voraus.
* **Geld beim Makler:** §§ 43 bis 45 regeln nur Versicherungsvertreter. Hat der Versicherer dem Makler das Kassieren erlaubt, ist nach § 1424 ABGB trotzdem gezahlt (**OGH RS0033510** (`ECLI:AT:OGH0002:1981:RS0033510`)). Ob eine Prämienrechnung des Versicherers dafür genügt, ist `offen`, ebenso die Zahlung an einen Pseudomakler.
* **§ 44 Abs 2** nennt nur Agenten und Pseudomakler. Hat ein Angestellter eine Pflicht verletzt, die nur ihn selbst trifft, antwortet das Modell `offen`.
* **Haftung vor Oktober 2018 für eigene Beratungspflichten des Agenten:** in der Lehre umstritten (26 BlgNR XXVI. GP), daher `offen`.
* **Wissen ab Oktober 2018:** § 44 alt ist aufgehoben, es gelten die allgemeinen Regeln über Vertreter. Ob nun auch privates Wissen zählt, dessen Bedeutung dem Agenten nicht bewusst war, ist nicht entschieden (`offen`).
* **Zurückweisung einer Kündigung:** Für Vertreter mit Abschlussvollmacht `offen`, weil sie nach § 45 Abs 3 selbst Kündigungen erklären dürfen.
* **Rechtsschein:** Hat der Versicherer den Eindruck erweckt, der Agent dürfe mehr, kann das nach dem ABGB genügen (**OGH RS0020516** (`ECLI:AT:OGH0002:1977:RS0020516`)). Das Modell gibt nur die gesetzliche Vollmacht wieder.

## Zeitlicher Bereich

Handlungen von Vermittlern ab 1995 (§ 191b Abs 2 Z 3); davor kein Ergebnis. Geldbeträge beim Agenten zählen seit 15. Jänner 2005 ohne Weiteres (§ 191c Abs 7), davor nur mit Prämienrechnung. Die neue Einteilung gilt seit 1. Oktober 2018 (§ 191c Abs 19).

## Nicht modelliert

* @nicht-modelliert p47/t1/satz3: Verweis auf § 10 KSchG. Der OGH wendet ihn auf den Umfang der Vollmacht nicht an (**OGH RS0124345** (`ECLI:AT:OGH0002:2008:RS0124345`)).
* Zuständigkeit nach EU-Recht: Einen Versicherer mit Sitz in einem anderen Mitgliedstaat kann der Kunde nach Art 11 der Verordnung (EU) Nr. 1215/2012 (EuGVVO) auch am eigenen Wohnsitz klagen. Ob § 48 daneben noch gilt, ist hier nicht geprüft.
* Was Agenten und Makler dem Kunden selbst schulden (§§ 137f bis 137h GewO 1994, § 28 MaklerG).
* Getrennte Konten für Kundengelder (§ 43 Abs 5 alt, jetzt § 138 Abs 2 GewO 1994).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 48 VersVG (Agent, Makler, Pseudomakler, Haftung, Vollmacht, Wissen, Gerichtsstand), OGH RS0080420, RS0114041, RS0117406, RS0124727 | `versvg_vertreter_wer`, `versvg_vertreter_haftung`, `versvg_vertreter_vollmacht`, `versvg_vertreter_bezirk`, `versvg_vertreter_geld`, `versvg_vertreter_wissen`, `versvg_vertreter_muendlich`, `versvg_vertreter_irrtum`, `versvg_vertreter_gericht`

namespace AustrianLawLean.VersVG.Vertreter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer ist Vertreter? -/

/-- Mit wem der Kunde zu tun hat. -/
inductive Rolle where
  /-- Selbständiger Agent, vom Versicherer mit dem Vermitteln oder Abschließen betraut. -/
  | agent
  /-- Tritt als Agent auf, und nach den Umständen billigt es der Versicherer. -/
  | anscheinsagent
  /-- Angestellter im Verkauf, der nach außen wie ein Vertreter auftritt. -/
  | angestellterAuftretend
  /-- Angestellter im Verkauf, der nicht wie ein Vertreter auftritt. -/
  | angestellter
  /-- Makler, der vom Versicherer wirtschaftlich so abhängt, dass zweifelhaft ist, ob er überwiegend für den Kunden arbeitet. -/
  | pseudomakler
  /-- Unabhängiger Makler, der den Kunden vertritt. -/
  | makler
  deriving DecidableEq, Repr

/-- Gilt am Tag `tag` schon die neue Einteilung (ab 1. Oktober 2018)? -/
def neueEinteilung (tag : Datum) : Bool := Datum.le ⟨2018, 10, 1⟩ tag

/-- Gelten am Tag `tag` überhaupt die hier modellierten Regeln (ab 1995)? -/
def imBereich (tag : Datum) : Bool := Datum.le ⟨1995, 1, 1⟩ tag

/-- **§ 43:** Ist die Person am Tag `tag` Vertreter des Versicherers?

* @key p43/t1/satz1
* @key p43/t1/satz2 -/
def istVertreter (tag : Datum) : Rolle → Bool
  | .agent | .anscheinsagent | .angestellterAuftretend => true
  | .angestellter => neueEinteilung tag
  | .pseudomakler | .makler => false

/-! ## Haftung für Fehler -/

/-- Wessen Pflicht der Vermittler verletzt hat. -/
inductive Pflicht where
  /-- Eine Pflicht des Versicherers, etwa Irrtümer richtigzustellen. -/
  | desVersicherers
  /-- Eine Pflicht zu Information oder Beratung, die nur den Vermittler selbst trifft. -/
  | nurDesVermittlers
  deriving DecidableEq, Repr

/-- **§ 44 (bis September 2018 § 43a) mit OGH RS0080420:** Haftet der Versicherer dem Kunden für das Verschulden dieser Person wie für sein eigenes?

* @key p43a/t1/satz1
* @key p44/abs1/satz1
* @key p44/abs2/satz1 -/
def haftet (tag : Datum) (r : Rolle) (p : Pflicht) : Option Wertung :=
  if imBereich tag then
    some (match r, p with
      | .makler, _ => .nein
      | _, .desVersicherers => .ja
      | .angestellter, _ | .angestellterAuftretend, _ => .offen
      | _, .nurDesVermittlers => if neueEinteilung tag then .ja else .offen)
  else none

/-- **OGH RS0106980, RS0080898:** Muss der Versicherer oder sein Agent den Kunden über eine Lücke im Schutz aufklären? Nur wenn erkennbar ist, dass der Kunde sich darüber irrt oder gerade diesen Schutz will. -/
def mussRichtigstellen (irrtumErkennbar willGenauDiesenSchutz : Bool) : Bool := irrtumErkennbar || willGenauDiesenSchutz

/-! ## Vollmacht -/

/-- Was der Vertreter für den Versicherer tut. -/
inductive Handlung where
  /-- Antrag oder dessen Widerruf entgegennehmen. -/
  | antragEntgegennehmen
  /-- Anzeige, Kündigung, Rücktritt oder andere Erklärung des Kunden entgegennehmen. -/
  | erklaerungEntgegennehmen
  /-- Polizze übermitteln. -/
  | polizzeUebermitteln
  /-- Vertrag abschließen, ändern oder verlängern. -/
  | abschliessenAendern
  /-- Für den Versicherer kündigen oder zurücktreten. -/
  | kuendigen
  /-- Prämie stunden. -/
  | stunden
  /-- Kündigung des Kunden zurückweisen. -/
  | kuendigungZurueckweisen
  /-- Antrag auf einen nur zum Schein geschlossenen Vertrag entgegennehmen. -/
  | scheingeschaeft
  deriving DecidableEq, Repr

/-- **§ 45 Abs 1 und 3:** Hat ein Vertreter diese Vollmacht nach dem Gesetz? `abschluss`: Er darf Verträge abschließen. `zweig`: Es geht um die Sparte, für die er bestellt ist, etwa Haushalt.

* @key p45/abs1/satz1
* @key p45/abs1/z1
* @key p45/abs1/z2
* @key p45/abs1/z3
* @key p45/abs3/satz1 -/
def vollmacht (tag : Datum) (r : Rolle) (abschluss zweig : Bool) (h : Handlung) : Option Wertung :=
  if imBereich tag then
    some (if !istVertreter tag r || !zweig then .nein
      else match h with
        | .antragEntgegennehmen | .erklaerungEntgegennehmen | .polizzeUebermitteln => .ja
        | .abschliessenAendern | .kuendigen | .stunden => Wertung.ofBool abschluss
        | .kuendigungZurueckweisen => if abschluss then .offen else .nein
        | .scheingeschaeft => .nein)
  else none

/-- **§ 46 alt (bis 30. September 2018):** War ein Agent, der ausdrücklich nur für einen Bezirk bestellt war, trotzdem bevollmächtigt? Außerhalb des Bezirks nur für Verträge, die er selbst vermittelt oder abgeschlossen hatte. Seither gilt für den Bezirk dasselbe wie für jede andere Beschränkung (`beschraenkungGilt`): kein Ergebnis.

* @key p46/t1/satz1
* @key p46/t1/satz2 -/
def imBezirkBevollmaechtigt (tag : Datum) (ausserhalb eigenerVertrag : Bool) : Option Bool :=
  if imBereich tag && !neueEinteilung tag then some (!ausserhalb || eigenerVertrag) else none

/-- Was der Kunde davon wusste, dass der Versicherer die Vollmacht beschränkt hat. -/
inductive Kenntnis where
  /-- Er wusste es. -/
  | bekannt
  /-- Er wusste es nur aus grober Fahrlässigkeit nicht. -/
  | grobFahrlaessigUnbekannt
  /-- Er wusste es nicht, höchstens leicht fahrlässig. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- **§ 47:** Muss der Kunde eine Beschränkung der Vollmacht gegen sich gelten lassen? Eine Klausel, nach der sie auch sonst gilt, hilft dem Versicherer nicht.

* @key p47/t1/satz1
* @key p47/t1/satz2 -/
def beschraenkungGilt : Kenntnis → Bool
  | .unbekannt => false
  | _ => true

/-- **OGH RS0080162, RS0013998:** Gehört zum Antrag auch, was der Kunde dem Vertreter nur mündlich gesagt oder mit ihm besprochen hat? `aufdruck`: Der Antrag warnt auffallend, dass Mündliches nicht gilt. -/
def muendlichesZaehlt (tag : Datum) (r : Rolle) (aufdruck : Bool) : Option Bool :=
  if imBereich tag then some (istVertreter tag r && !aufdruck) else none

/-! ## Geld -/

/-- Wohin das Geld gehen soll, das der Vertreter bekommen hat. -/
inductive Richtung where
  /-- Vom Kunden an den Versicherer. -/
  | anVersicherer
  /-- Vom Versicherer an den Kunden. -/
  | anKunden
  deriving DecidableEq, Repr

/-- **§ 45 Abs 1 Z 4 und Abs 2:** Gilt der Betrag als gezahlt, wenn ihn der Vermittler am Tag `tag` bekommen hat? `mitRechnung`: Er hatte eine vom Versicherer unterzeichnete Prämienrechnung. `ermaechtigt`: Wem das Geld zusteht, der hat dem Vermittler erlaubt, es entgegenzunehmen (§ 1424 ABGB). `angekommen`: Er hat das Geld weitergegeben.

* @key p45/abs1/z4
* @key p45/abs2/satz1
* @key p45/abs2/satz2 -/
def giltAlsGezahlt (tag : Datum) (r : Rolle) (w : Richtung) (mitRechnung ermaechtigt angekommen : Bool) : Option Wertung :=
  if imBereich tag then
    some (if angekommen then .ja
      else match w, istVertreter tag r with
        | _, false => if ermaechtigt then .ja
          else if w = .anVersicherer && (mitRechnung || r ≠ .makler) then .offen else .nein
        | .anVersicherer, true => if ermaechtigt || mitRechnung || Datum.le ⟨2005, 1, 15⟩ tag then .ja else .nein
        | .anKunden, true => if Datum.le ⟨2005, 1, 15⟩ tag then .nein else .offen)
  else none

/-! ## Wissen -/

/-- Woher der Vermittler etwas weiß. -/
inductive Quelle where
  /-- Der Kunde hat es ihm erklärt, etwa beim Antrag. -/
  | erklaerung
  /-- Bei der Aufnahme des Antrags bemerkt. -/
  | beimAntrag
  /-- Privat erfahren, und es war ihm bewusst, dass es für den Versicherer wichtig ist. -/
  | privatBewusst
  /-- Privat erfahren, ohne an den Versicherer zu denken. -/
  | privat
  deriving DecidableEq, Repr

/-- **§ 44 alt und § 45 mit OGH RS0117406, RS0080382:** Zählt das Wissen des Vermittlers als Wissen des Versicherers? -/
def wissenZaehlt (tag : Datum) (r : Rolle) (abschluss : Bool) (q : Quelle) : Option Wertung :=
  if imBereich tag then
    some (match istVertreter tag r, r, q with
      | false, .makler, _ => .nein
      | false, _, _ => .offen
      | true, _, .privat => if abschluss then .ja else if neueEinteilung tag then .offen else .nein
      | true, _, _ => .ja)
  else none

/-! ## Gericht -/

/-- **§ 48 mit OGH RS0124727, RS0080448:** Kann der Kunde den Versicherer dort klagen, wo der Vermittler damals seinen Sitz hatte? Eine Klausel kann das nicht ausschließen. `inland`: Der Sitz lag in Österreich.

* @key p48/abs1/satz1
* @key p48/abs2/satz1 -/
def gerichtAmSitz (vermittelt : Datum) (r : Rolle) (inland : Bool) : Option Bool :=
  if imBereich vermittelt then some ((istVertreter vermittelt r || r = .pseudomakler) && inland) else none

/-! ## Sätze -/

/-- **Agenten und angestellte Verkäufer sind Vertreter des Versicherers, Makler nicht.** Angestellte, die nicht wie Vertreter auftreten, erst seit Oktober 2018. -/
theorem versvg_vertreter_wer :
    let t : Datum := ⟨2026, 10, 1⟩
    istVertreter t .agent = true ∧ istVertreter t .anscheinsagent = true ∧ istVertreter t .angestellterAuftretend = true ∧
    istVertreter t .angestellter = true ∧ istVertreter t .pseudomakler = false ∧ istVertreter t .makler = false ∧
    istVertreter ⟨2018, 10, 1⟩ .angestellter = true ∧ istVertreter ⟨2018, 9, 30⟩ .angestellter = false ∧
    istVertreter ⟨2018, 9, 30⟩ .angestellterAuftretend = true ∧
    vollmacht t .pseudomakler false true .erklaerungEntgegennehmen = some .nein := by decide

/-- **Für Fehler des Agenten und des Pseudomaklers haftet der Versicherer,** für Fehler des unabhängigen Maklers nicht. -/
theorem versvg_vertreter_haftung :
    let t : Datum := ⟨2026, 10, 1⟩
    haftet t .agent .desVersicherers = some .ja ∧ haftet t .agent .nurDesVermittlers = some .ja ∧
    haftet t .anscheinsagent .nurDesVermittlers = some .ja ∧
    haftet t .pseudomakler .desVersicherers = some .ja ∧ haftet t .pseudomakler .nurDesVermittlers = some .ja ∧
    haftet t .makler .desVersicherers = some .nein ∧ haftet t .makler .nurDesVermittlers = some .nein ∧
    haftet t .angestellter .desVersicherers = some .ja ∧ haftet t .angestellter .nurDesVermittlers = some .offen ∧
    haftet t .angestellterAuftretend .nurDesVermittlers = some .offen ∧
    haftet ⟨2018, 9, 30⟩ .agent .nurDesVermittlers = some .offen ∧ haftet ⟨1995, 1, 1⟩ .pseudomakler .desVersicherers = some .ja ∧
    haftet ⟨1994, 12, 31⟩ .agent .desVersicherers = none := by decide

/-- **Wer nur vermittelt, nimmt entgegen, entscheidet aber nichts.** Abschließen, kündigen und stunden darf nur, wer Abschlussvollmacht hat. -/
theorem versvg_vertreter_vollmacht :
    let v := vollmacht ⟨2026, 10, 1⟩ .agent
    v false true .antragEntgegennehmen = some .ja ∧ v false true .erklaerungEntgegennehmen = some .ja ∧
    v false true .polizzeUebermitteln = some .ja ∧ v false true .abschliessenAendern = some .nein ∧
    v false true .kuendigen = some .nein ∧ v false true .stunden = some .nein ∧ v true true .abschliessenAendern = some .ja ∧
    v true true .kuendigen = some .ja ∧ v true true .stunden = some .ja ∧ v false true .kuendigungZurueckweisen = some .nein ∧
    v true true .kuendigungZurueckweisen = some .offen ∧ v true true .scheingeschaeft = some .nein ∧
    v true false .antragEntgegennehmen = some .nein ∧
    vollmacht ⟨2026, 10, 1⟩ .makler false true .antragEntgegennehmen = some .nein ∧
    vollmacht ⟨1995, 1, 1⟩ .agent false true .antragEntgegennehmen = some .ja ∧
    vollmacht ⟨1994, 12, 31⟩ .agent false true .antragEntgegennehmen = none := by decide

/-- **Beschränkungen gelten nur, wenn der Kunde sie kannte** oder grob fahrlässig nicht kannte. Bis September 2018 begrenzte ein ausdrücklich bestimmter Bezirk die Vollmacht. -/
theorem versvg_vertreter_bezirk :
    beschraenkungGilt .bekannt = true ∧ beschraenkungGilt .grobFahrlaessigUnbekannt = true ∧ beschraenkungGilt .unbekannt = false ∧
    imBezirkBevollmaechtigt ⟨2018, 9, 30⟩ true false = some false ∧ imBezirkBevollmaechtigt ⟨2018, 9, 30⟩ true true = some true ∧
    imBezirkBevollmaechtigt ⟨2018, 9, 30⟩ false false = some true ∧ imBezirkBevollmaechtigt ⟨2018, 10, 1⟩ true false = none ∧
    imBezirkBevollmaechtigt ⟨1994, 12, 31⟩ true false = none := by decide

/-- **Dem Agenten gezahlt ist dem Versicherer gezahlt,** beim Makler nur mit Erlaubnis des Versicherers. Umgekehrt zählt erst, was beim Kunden ankommt. -/
theorem versvg_vertreter_geld :
    let t : Datum := ⟨2026, 10, 1⟩
    let g := giltAlsGezahlt
    g t .agent .anVersicherer false false false = some .ja ∧ g t .makler .anVersicherer false false false = some .nein ∧
    g t .makler .anVersicherer false true false = some .ja ∧ g t .makler .anVersicherer false false true = some .ja ∧
    g t .makler .anVersicherer true false false = some .offen ∧ g t .pseudomakler .anVersicherer false false false = some .offen ∧
    g t .makler .anKunden true false false = some .nein ∧ g t .makler .anKunden false true false = some .ja ∧
    g t .pseudomakler .anKunden false false false = some .nein ∧
    g t .agent .anKunden false false false = some .nein ∧ g t .agent .anKunden false true false = some .nein ∧
    g t .agent .anKunden false false true = some .ja ∧
    g ⟨2005, 1, 15⟩ .agent .anVersicherer false false false = some .ja ∧ g ⟨2005, 1, 14⟩ .agent .anVersicherer false false false = some .nein ∧
    g ⟨2005, 1, 14⟩ .agent .anVersicherer true false false = some .ja ∧ g ⟨2005, 1, 14⟩ .agent .anVersicherer false true false = some .ja ∧
    g ⟨2005, 1, 15⟩ .agent .anKunden false false false = some .nein ∧ g ⟨2005, 1, 14⟩ .agent .anKunden false false false = some .offen ∧
    g ⟨1994, 12, 31⟩ .agent .anVersicherer true false false = none := by decide

/-- **Was der Kunde dem Agenten sagt, weiß der Versicherer.** Was der Agent nur privat erfahren hat, zählt, wenn ihm die Bedeutung bewusst war. Das Wissen des Maklers zählt nicht. -/
theorem versvg_vertreter_wissen :
    let w := wissenZaehlt ⟨2026, 10, 1⟩
    w .agent false .erklaerung = some .ja ∧ w .agent false .beimAntrag = some .ja ∧ w .agent false .privatBewusst = some .ja ∧
    w .agent false .privat = some .offen ∧ w .agent true .privat = some .ja ∧ w .makler false .erklaerung = some .nein ∧
    w .pseudomakler false .erklaerung = some .offen ∧
    wissenZaehlt ⟨2018, 9, 30⟩ .agent false .privat = some .nein ∧ wissenZaehlt ⟨2018, 9, 30⟩ .agent true .privat = some .ja ∧
    wissenZaehlt ⟨2018, 9, 30⟩ .agent false .privatBewusst = some .ja ∧
    wissenZaehlt ⟨2018, 9, 30⟩ .angestellter false .beimAntrag = some .offen ∧
    wissenZaehlt ⟨1994, 12, 31⟩ .agent false .erklaerung = none := by decide

/-- **Mündliches zählt,** wenn der Antrag nicht auffallend davor warnt, aber nur beim Vertreter des Versicherers. -/
theorem versvg_vertreter_muendlich :
    muendlichesZaehlt ⟨2026, 10, 1⟩ .agent false = some true ∧ muendlichesZaehlt ⟨2026, 10, 1⟩ .agent true = some false ∧
    muendlichesZaehlt ⟨2026, 10, 1⟩ .makler false = some false ∧ muendlichesZaehlt ⟨1995, 1, 1⟩ .agent false = some true ∧
    muendlichesZaehlt ⟨1994, 12, 31⟩ .agent false = none := by decide

/-- **Einen erkennbaren Irrtum über den Schutz muss der Agent richtigstellen,** von sich aus prüfen muss er nichts. -/
theorem versvg_vertreter_irrtum :
    mussRichtigstellen true false = true ∧ mussRichtigstellen false true = true ∧ mussRichtigstellen false false = false := by decide

/-- **Klagen am Sitz des Vermittlers** geht beim Agenten und beim Pseudomakler, nicht beim unabhängigen Makler und nicht bei einem Sitz im Ausland. -/
theorem versvg_vertreter_gericht :
    let g := gerichtAmSitz ⟨2026, 10, 1⟩
    g .agent true = some true ∧ g .pseudomakler true = some true ∧ g .makler true = some false ∧ g .agent false = some false ∧
    g .pseudomakler false = some false ∧ gerichtAmSitz ⟨1995, 1, 1⟩ .agent true = some true ∧
    gerichtAmSitz ⟨1994, 12, 31⟩ .agent true = none := by decide

end AustrianLawLean.VersVG.Vertreter

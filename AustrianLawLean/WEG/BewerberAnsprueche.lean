import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ABGB.VerjaehrungHemmung

/-!
# Schutz des Wohnungseigentumsbewerbers: Zahlungen, Ansprüche, Verwaltung, Rücktritt (§§ 37, 39 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 37 (`NOR40080396`), § 39 (`NOR40029924`).

Zitate:
* **§ 37 WEG 2002:**
  * § 37 Abs 1 Satz 1: „Vor Eintragung der Anmerkung der Einräumung von Wohnungseigentum (§ 40 Abs. 2) werden die mit dem Wohnungseigentumsbewerber vereinbarten Zahlungen nicht fällig; der Wohnungseigentumsorganisator darf sie vor Fälligkeit weder fordern noch annehmen.“
  * § 37 Abs 1 Satz 2: „Der Wohnungseigentumsbewerber kann alle Zahlungen, die entgegen diesem Verbot angenommen wurden, zurückfordern.“
  * § 37 Abs 1 Satz 3: „Der Wohnungseigentumsorganisator hat die angenommenen Beträge ab dem Zahlungstag mit einem den jeweiligen Basiszinssatz (§ 1 Abs. 1 1. Euro-JuBeG) um sechs Prozentpunkte übersteigenden Zinssatz zu verzinsen.“
  * § 37 Abs 2 Satz 1: „Hat der Wohnungseigentumsbewerber einem der Wohnungseigentumsorganisatoren die zahlenmäßig bestimmt vereinbarten, bis zur Vollendung der Bauführung zu entrichtenden Beträge an Grund-, Bau- und sonstigen Kosten bezahlt, so hat er gegen den verfügungsberechtigten Wohnungseigentumsorganisator den Anspruch,“
  * § 37 Abs 2 Z 1: „dass ihm das zugesagte wohnungseigentumstaugliche Objekt zur Nutzung übergeben wird, sobald es beziehbar ist, und“
  * § 37 Abs 2 Z 2: „dass nach Vollendung der Bauführung am Haus, in dem sich das zugesagte wohnungseigentumstaugliche Objekt befindet, ohne Verzug die für die Einverleibung seines Eigentumsrechts am Mindestanteil und für die – allenfalls noch durchzuführende – Begründung von Wohnungseigentum an allen dafür gewidmeten wohnungseigentumstauglichen Objekten erforderlichen Urkunden errichtet und Anträge gestellt werden.“
  * § 37 Abs 3 Satz 1: „Überdies haben die Wohnungseigentumsorganisatoren“
  * § 37 Abs 3 Z 1: „vor oder mit der Zusage der Einräumung des Wohnungseigentums dem Wohnungseigentumsbewerber bestimmt zu erklären, ob ein Nutzwertgutachten (§ 9 Abs. 1) oder eine Entscheidung über die gerichtliche Nutzwertfestsetzung (§ 9 Abs. 2) vorliegt und welches Verhältnis sich daraus zur Summe der Nutzwerte aller wohnungseigentumstauglichen Objekte der Liegenschaft ergibt,“
  * § 37 Abs 3 Z 2: „den Wohnungseigentumsbewerber in allen Verfahren zur gerichtlichen Nutzwertfestsetzung zu benennen und“
  * § 37 Abs 3 Z 3: „die Miteigentümer und die Wohnungseigentumsbewerber, die noch nicht Miteigentümer sind, ohne Verzug von der Vollendung der Bauführung zu verständigen.“
  * § 37 Abs 4 Satz 1: „Vor oder mit der Zusage der Einräumung des Wohnungseigentums an Teilen eines Hauses, dessen Baubewilligung zum Zeitpunkt der Zusage älter als 20 Jahre ist, haben die Wohnungseigentumsorganisatoren dem Wohnungseigentumsbewerber ein Gutachten eines für den Hochbau zuständigen Ziviltechnikers oder eines allgemein beeideten und gerichtlich zertifizierten Sachverständigen für das Hochbauwesen über den Bauzustand der allgemeinen Teile des Hauses, insbesondere über in absehbarer Zeit notwendig werdende Erhaltungsarbeiten, zu übergeben.“
  * § 37 Abs 4 Satz 2: „Das Gutachten darf zum Zeitpunkt der Zusage nicht älter als ein Jahr sein und ist in den Kaufvertrag über den Liegenschaftsanteil, an dem Wohnungseigentum erworben werden soll, einzubeziehen; mit seiner Einbeziehung gilt der darin beschriebene Bauzustand als bedungene Eigenschaft (§ 922 Abs. 1 ABGB).“
  * § 37 Abs 4 Satz 3: „Wird in den Kaufvertrag kein solches Gutachten einbezogen, so gilt ein Erhaltungszustand des Hauses als vereinbart, der in den nächsten zehn Jahren keine größeren Erhaltungsarbeiten erfordert.“
  * § 37 Abs 5 Satz 1: „Sobald eine Zusage der Einräumung des Wohnungseigentums im Grundbuch angemerkt ist und zumindest ein Wohnungseigentumsbewerber Miteigentum erworben hat, gelten für die Verwaltung der Liegenschaft und die Rechte der Miteigentümer die §§ 16 bis 34, 36 und 52.“
  * § 37 Abs 5 Satz 2: „Ein Wohnungseigentumsbewerber, der noch nicht Miteigentümer, zu dessen Gunsten aber eine solche Zusage angemerkt ist, hat ab Bezug des wohnungseigentumstauglichen Objekts die Rechte nach § 16 und § 52 Abs. 1 Z 2 sowie den Anspruch auf Rechnungslegung gemäß § 34.“
  * § 37 Abs 5 Satz 3: „Weiters hat ein solcher Wohnungseigentumsbewerber ab dem Zeitpunkt, zu dem sein späterer Miteigentumsanteil - insbesondere durch ein bereits vorliegendes Nutzwertgutachten - bekannt ist, die Rechte eines Miteigentümers, sofern zumindest ein anderer Wohnungseigentumsbewerber bereits Miteigentum erworben hat.“
  * § 37 Abs 6: „Die Regelungen der vorstehenden Absätze können nicht vertraglich abbedungen werden.“
* **§ 39 WEG 2002:**
  * § 39 Satz 1: „Macht der Wohnungseigentumsorganisator seinen Rücktritt wegen Zahlungsverzugs mit Klage geltend und ist die Höhe der vom Wohnungseigentumsbewerber oder Wohnungseigentümer noch zu leistenden Zahlungen strittig, so ist darüber abgesondert zu verhandeln und mit Beschluss zu entscheiden.“
  * § 39 Satz 2: „Zahlt der Wohnungseigentumsbewerber oder Wohnungseigentümer vor Schluss der dem erstinstanzlichen Urteil vorangehenden Verhandlung den geschuldeten Betrag, so ist die Klage abzuweisen; der Wohnungseigentumsbewerber oder Wohnungseigentümer hat jedoch dem Kläger die Kosten des Verfahrens zu ersetzen, soweit ihn ohne Zahlung eine Kostenersatzpflicht getroffen hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 37 (25), § 39 (0: unter dieser Norm nichts verzeichnet). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* § 37 Abs 4, OGH **RS0134789** (`ECLI:AT:OGH0002:2024:RS0134789`, 4Ob145/23m; 2024-04-26): »Auch wenn größere Erhaltungsarbeiten im Sinn des § 37 Abs 4 WEG 2002 aus der Rücklage finanziert werden könnten, kann der Wohnungseigentumsbewerber, der kein Gutachten über den Bauzustand der allgemeinen Teile des Hauses, insbesondere über in absehbarer Zeit (ungefähr zehn Jahre) notwendig werdende Erhaltungsarbeiten erhalten hat, den Wohnungseigentumsorganisator auf Zahlung des seiner Wohnung zugeordneten Anteils an den Sanierungskosten in Anspruch nehmen. Er muss nicht die Zahlung in die Rücklage fordern.«
* § 37 Abs 4, OGH **RS0131184** (`ECLI:AT:OGH0002:2016:RS0131184`, 5Ob218/16v; 4Ob145/23m; 2024-04-26): »§ 37 Abs 4 WEG 2002 ist bei sukzessivem Abverkauf von Wohnungen durch den Wohnungseigentumsorganisator auch dann anzuwenden, wenn die erstmalige Begründung des Wohnungseigentums ohne Einsatz eines Gründungshelfers im Sinn des § 49 Abs 2 WEG 2002 erfolgte oder kein vorläufiges Wohnungseigentum des Alleineigentümers begründet wurde.«
* § 37 Abs 4, OGH **RS0134590** (`ECLI:AT:OGH0002:2023:RS0134590`, 5Ob99/23d; 2023-11-13): »Dem Zweck dieser Regelung entspricht es, dass die Verjährungsfrist des § 933 ABGB für jede davon erfasste (größere) Erhaltungsarbeit mit deren objektiver Erkennbarkeit innerhalb von zehn Jahren gesondert in Gang gesetzt wird, und nicht schon die Manifestation einer bestimmten solchen Erhaltungsarbeit den Fristenlauf auch für zu diesem Zeitpunkt noch gar nicht erkennbare Mängel auslöst.«
* § 37 Abs 4, OGH **RS0130867** (`ECLI:AT:OGH0002:2016:RS0130867`, 6Ob56/16b; 5Ob207/18d; 2019-01-17): »Da sich die Notwendigkeit größerer Erhaltungsarbeiten unter Umständen erst mit einer deutlichen Verzögerung manifestiert, beginnt im Fall des § 37 Abs 4 WEG die dreijährige Gewährleistungsfrist erst zu dem Zeitpunkt zu laufen, zu dem - innerhalb von zehn Jahren - für den Erwerber die Fehlerhaftigkeit des Gutachtens bzw die Erforderlichkeit von „größeren“ Erhaltungsarbeiten zweifelsfrei feststeht.«
* § 37 Abs 5, OGH **RS0118026** (`ECLI:AT:OGH0002:2003:RS0118026`, 5Ob32/03x; 5Ob54/03g; 3Ob71/04v; 5Ob173/08i; 5Ob96/10v; 5Ob100/16s; 5Ob137/17h; 5Ob13/22f; 2022-04-06): »Die (Wohnungseigentümergemeinschaft) Eigentümergemeinschaft ist bereits als rechtlich existent zu fingieren, sobald eine Zusage der Einräumung des Wohnungseigentums im Grundbuch angemerkt ist und zumindest ein Wohnungseigentumsbewerber Miteigentum erworben hat.«
* § 37 Abs 5, OGH **RS0124155** (`ECLI:AT:OGH0002:2008:RS0124155`, 5Ob173/08i; 5Ob208/11s; 5Ob143/12h; 5Ob79/18f; 2018-06-12): »Dem Wohnungseigentumsbewerber steht vor der Verbücherung seines Eigentums die Eigentumsfreiheitsklage zur Abwehr eigenmächtiger Änderungen eines anderen Wohnungseigentumsbewerbers oder Wohnungseigentümers (allenfalls: eines anderen Mitglieds der Verwaltungsgemeinschaft nach § 37 Abs 5 WEG) nicht zu.«
* § 37 Abs 5, OGH **RS0130885** (`ECLI:AT:OGH0002:2016:RS0130885`, 5Ob100/16s; 2016-07-11): »Die Aufzählung der wohnungseigentumsrechtlichen Bestimmungen in § 37 Abs 5 Satz 1 WEG 2002 ist nicht analog um § 35 Abs 2 WEG 2002 zu erweitern. Diese Bestimmung steht einem Realteilungsbegehren nicht entgegen.«

Nicht übernommen:
* RS0130865 (§ 37 Abs 4 Satz 3 als gesetzlich typisierte Gewährleistungspflicht): Einordnung, keine eigene Rechenregel; die Folge rechnet `gewaehrleistungsBeginn`.
* RS0083126 (Antragslegitimation, § 26 WEG 1975): Verfahren des früheren Rechts.
* RS0127718 (Anmerkung zu Gunsten schlichter Miteigentümer): bei § 40 gerechnet (`BewerberGrundbuch.anmerkung40_miteigentuemer`).

## Spannungen

**Wortlautfragen und Lesarten**:
* § 37 Abs 4 Satz 3: Wann die Gewährleistungsfrist beginnt, ist nach RS0134590 (objektive Erkennbarkeit) und RS0130867 (zweifelsfreies Feststehen) verschieden formuliert; beide Lesarten, bei Abweichung offen (`gewaehrleistungsEnde37`). Die zehn Jahre gelten in jeder Lesart für den dort maßgebenden Tag.
* § 37 Abs 4 Satz 1: Eine Rechtsfolge der verspäteten Übergabe nennt der Text nicht (`uebergabeRechtzeitig37`).
* § 37 Abs 1 Satz 3 nennt den jeweiligen Basiszinssatz und sechs Prozentpunkte, aber keine Tageszählung.
* § 37 Abs 5 Satz 1 sagt nicht, was vorher gilt.
* § 39 Satz 2: Zahlt der Bewerber nicht vollständig, sagt der Satz nichts.

## Befunde

* **Fälligkeit und Rückforderung (`faellig37_beispiele`, `rueckforderung_beispiele`, `verzugszins37_beispiele`).**
* **Ansprüche und Pflichten (`anspruch37_beispiele`, `erklaerung_beispiele`).**
* **Bauzustandsgutachten (`gutachten_beispiele`, `uebergabe37_beispiele`, `sanierung37_beispiele`).**
* **Gewährleistung (`gewaehrleistungsBeginn_beispiele`, `gewaehrleistungsEnde37_beispiele`).**
* **Verwaltung (`verwaltung37_beispiele`, `rechte37_beispiele`).**
* **Rücktritt (`ruecktritt39_beispiele`).**

**Annahmen:** Zinsen nach Tagen mit 365 Tagen je Jahr, je Abschnitt mit dem damals geltenden Basiszinssatz (Eingabe), auf ganze Cent abgerundet. Die Altersgrenzen 20 Jahre und 1 Jahr zählen nach dem Jahrestag (§ 902 ABGB): am Jahrestag ist das Haus noch nicht älter, das Gutachten noch nicht älter als ein Jahr.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 142 Mutanten, 129 gültig, 129 getötet, 0 überlebt, 13 ungültig. Ohne brechenden Mutanten nur der Satz über die Rücklage; `inAllenVerfahrenBenannt` fällt mit einem von Hand gesetzten Mutanten.

## Nicht modelliert

* Der Inhalt des Gutachtens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 39 WEG 2002, OGH RS0134789, RS0131184, RS0134590, RS0130867, RS0118026, RS0124155, RS0130885 | `faellig37_beispiele`, `verzugszins37_beispiele`, `anspruch37_beispiele`, `gutachten_beispiele`, `gewaehrleistungsBeginn_beispiele`, `verwaltung37_beispiele`, `ruecktritt39_beispiele`

namespace AustrianLawLean.WEG.BewerberAnsprueche

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 37 Abs 1: Annahmeverbot, Rückforderung, Zinsen -/

/-- § 37 Abs 1 Satz 1: Vor der Eintragung der Anmerkung der Einräumung von Wohnungseigentum (§ 40 Abs 2) werden die Zahlungen nicht fällig; danach nach der
    Vereinbarung.

    @key p37/abs1/satz1 -/
def faellig37 (anmerkungEingetragen : Bool) (nachVereinbarungFaellig : Wertung) : Wertung :=
  if anmerkungEingetragen then nachVereinbarungFaellig else .nein

/-- Ohne Anmerkung nie, auch wenn vereinbart. -/
theorem faellig37_beispiele :
    faellig37 false .ja = .nein ∧ faellig37 true .ja = .ja ∧ faellig37 true .nein = .nein ∧ faellig37 true .offen = .offen := by decide

/-- Eine angenommene Zahlung in Cent mit der Lage bei der Annahme. -/
structure Zahlung37 where
  betrag : Nat
  anmerkungEingetragen : Bool
  nachVereinbarungFaellig : Wertung

/-- § 37 Abs 1 Satz 2: Zurückfordern kann der Bewerber, was entgegen dem Verbot angenommen wurde, also vor Fälligkeit (`faellig37`). Ergebnis: (sicher
    rückforderbar, bei offener Fälligkeit).

    @key p37/abs1/satz2 -/
def rueckforderbar (z : List Zahlung37) : Nat × Nat :=
  ((z.filter (fun x => faellig37 x.anmerkungEingetragen x.nachVereinbarungFaellig == .nein)).foldl (· + ·.betrag) 0,
   (z.filter (fun x => faellig37 x.anmerkungEingetragen x.nachVereinbarungFaellig == .offen)).foldl (· + ·.betrag) 0)

/-- Vor der Anmerkung und vor vereinbarter Fälligkeit rückforderbar, fällige nicht. -/
theorem rueckforderung_beispiele :
    rueckforderbar [] = (0, 0) ∧ rueckforderbar [⟨100, false, .ja⟩, ⟨250, true, .nein⟩, ⟨30, true, .ja⟩, ⟨7, true, .offen⟩] = (350, 7) := by
  decide

/-- § 37 Abs 1 Satz 3: Basiszinssatz plus sechs Prozentpunkte, in Basispunkten.

    @key p37/abs1/satz3 -/
def zinssatz37 (basiszinssatzBp : Int) : Int := basiszinssatzBp + 600

/-- Ein Zeitraum mit seinem Basiszinssatz und seinen Tagen ab dem Zahlungstag. -/
structure Zinsabschnitt37 where
  basisBp : Int
  tage : Nat

/-- Die Zinsen in Cent ab dem Zahlungstag, je Abschnitt mit dem jeweiligen Satz; ein negativer Satz zählt nicht. -/
def zinsen37 (betragCent : Nat) (abschnitte : List Zinsabschnitt37) : Nat :=
  betragCent * abschnitte.foldl (fun s a => s + (zinssatz37 a.basisBp).toNat * a.tage) 0 / (10000 * 365)

/-- 1 000 Euro, ein Jahr bei 2,00 Prozent Basis: 80 Euro; halbes Jahr 2,00 und halbes 1,00 Prozent: 74,98 Euro. -/
theorem verzugszins37_beispiele :
    zinssatz37 200 = 800 ∧ zinsen37 100000 [⟨200, 365⟩] = 8000 ∧ zinsen37 100000 [⟨200, 182⟩, ⟨100, 183⟩] = 7498 ∧
    zinsen37 100000 [⟨-700, 365⟩] = 0 ∧ zinsen37 100000 [] = 0 ∧ zinsen37 3650000 [] = 0 := by decide

/-! ## § 37 Abs 2: Ansprüche des Bewerbers -/

/-- Die Lage des Bewerbers. -/
structure Lage37 where
  /-- Alle bis zur Vollendung der Bauführung zu entrichtenden Beträge an einen der Organisatoren bezahlt. -/
  bezahlt : Bool
  /-- Der in Anspruch Genommene ist der verfügungsberechtigte Organisator. -/
  gegenVerfuegungsberechtigten : Bool
  beziehbar : Bool
  bauvollendet : Bool

/-- Welcher Anspruch. -/
inductive Anspruchsziel37 where
  /-- Übergabe zur Nutzung (Z 1). -/
  | uebergabe
  /-- Urkunden und Anträge ohne Verzug (Z 2). -/
  | urkundenUndAntraege
  deriving DecidableEq, Repr

/-- § 37 Abs 2 Satz 1 und Z 1 und 2: Hat der Bewerber bezahlt, hat er gegen den verfügungsberechtigten Organisator den Anspruch: Z 1 sobald beziehbar, Z 2 nach
    Vollendung der Bauführung. Sonst sagt der Satz nichts (`offen`).

    @key p37/abs2/satz1
    @key p37/abs2/z1
    @key p37/abs2/z2 -/
def anspruch37 (l : Lage37) (z : Anspruchsziel37) : Wertung :=
  if l.bezahlt && l.gegenVerfuegungsberechtigten && (match z with | .uebergabe => l.beziehbar | .urkundenUndAntraege => l.bauvollendet) then
    .ja
  else .offen

/-- Z 1 ab Beziehbarkeit, Z 2 ab Vollendung. -/
theorem anspruch37_beispiele :
    anspruch37 ⟨true, true, true, false⟩ .uebergabe = .ja ∧ anspruch37 ⟨true, true, true, false⟩ .urkundenUndAntraege = .offen ∧
    anspruch37 ⟨true, true, false, true⟩ .urkundenUndAntraege = .ja ∧ anspruch37 ⟨true, true, false, true⟩ .uebergabe = .offen ∧
    anspruch37 ⟨false, true, true, true⟩ .uebergabe = .offen ∧ anspruch37 ⟨true, false, true, true⟩ .uebergabe = .offen := by decide

/-! ## § 37 Abs 3: Pflichten der Organisatoren -/

/-- Die Erklärung zur Zusage. -/
structure Erklaerung37 where
  vorOderMitZusage : Bool
  obGesagt : Bool
  liegtVor : Bool
  verhaeltnisAngegeben : Bool

/-- § 37 Abs 3 Z 1: Vor oder mit der Zusage ist zu erklären, ob ein Nutzwertgutachten oder eine gerichtliche Entscheidung vorliegt, und gegebenenfalls das Verhältnis.

    @key p37/abs3/satz1
    @key p37/abs3/z1 -/
def erklaerungErfuellt (e : Erklaerung37) : Bool :=
  e.vorOderMitZusage && e.obGesagt && (!e.liegtVor || e.verhaeltnisAngegeben)

/-- § 37 Abs 3 Z 2: Der Bewerber ist in allen Verfahren zur gerichtlichen Nutzwertfestsetzung zu benennen.

    @key p37/abs3/z2 -/
def inAllenVerfahrenBenannt (verfahren : List Bool) : Bool := verfahren.all id

/-- Wer zu verständigen ist. -/
inductive Empfaenger37 where
  | miteigentuemer
  | bewerberNichtMiteigentuemer
  | sonstige
  deriving DecidableEq, Repr

/-- § 37 Abs 3 Z 3: Miteigentümer und noch nicht Miteigentümer gewordene Bewerber sind nach Vollendung der Bauführung ohne Verzug zu verständigen; `ohneVerzug`
    ist Wertung.

    @key p37/abs3/z3 -/
def verstaendigungErfuellt (e : Empfaenger37) (vollendet verstaendigt : Bool) (ohneVerzug : Wertung) : Wertung :=
  match e with
  | .sonstige => .offen
  | _ => if !vollendet then .offen else if !verstaendigt then .nein else ohneVerzug

/-- Jede Voraussetzung; die Verständigung nur der genannten Empfänger. -/
theorem erklaerung_beispiele :
    erklaerungErfuellt ⟨true, true, true, true⟩ = true ∧ erklaerungErfuellt ⟨true, true, false, false⟩ = true ∧
    erklaerungErfuellt ⟨true, true, true, false⟩ = false ∧ erklaerungErfuellt ⟨false, true, false, false⟩ = false ∧
    erklaerungErfuellt ⟨true, false, false, false⟩ = false ∧ inAllenVerfahrenBenannt [true, true] = true ∧
    inAllenVerfahrenBenannt [true, false] = false ∧ verstaendigungErfuellt .miteigentuemer true true .ja = .ja ∧
    verstaendigungErfuellt .bewerberNichtMiteigentuemer true false .ja = .nein ∧
    verstaendigungErfuellt .miteigentuemer false true .ja = .offen ∧ verstaendigungErfuellt .sonstige true true .ja = .offen := by
  decide

/-! ## § 37 Abs 4: Gutachten über den Bauzustand -/

/-- § 37 Abs 4 Satz 1: Gutachterpflicht nur, wenn die Baubewilligung zum Zeitpunkt der Zusage älter als 20 Jahre ist.

    @key p37/abs4/satz1 -/
def gutachtenPflicht (baubewilligung zusage : Datum) : Bool := Datum.lt (Datum.plusJahre baubewilligung 20) zusage

/-- Ein Gutachten. -/
structure Gutachten37 where
  /-- Ziviltechniker für den Hochbau oder allgemein beeideter und gerichtlich zertifizierter Sachverständiger. -/
  befugterGutachter : Bool
  datum : Datum
  imKaufvertragEinbezogen : Bool

/-- § 37 Abs 4 Satz 2: Ist das Gutachten vom befugten Gutachter, zum Zeitpunkt der Zusage schon erstellt und nicht älter als ein Jahr?

    @key p37/abs4/satz2 -/
def gutachtenTauglich (g : Gutachten37) (zusage : Datum) : Bool :=
  g.befugterGutachter && Datum.le g.datum zusage && Datum.le zusage (Datum.plusJahre g.datum 1)

/-- § 37 Abs 4 Satz 1: Wurde das Gutachten vor oder mit der Zusage übergeben (`uebergabe`; `none`: gar nicht)? Eine eigene Rechtsfolge eines Verstoßes nennt der
    Text nicht; Satz 3 knüpft an die Einbeziehung in den Kaufvertrag (`zustandsregel`). -/
def uebergabeRechtzeitig37 (uebergabe : Option Datum) (zusage : Datum) : Bool :=
  match uebergabe with
  | some u => Datum.le u zusage
  | none => false

/-- Am Tag der Zusage noch rechtzeitig, danach und ohne Übergabe nicht. -/
theorem uebergabe37_beispiele :
    uebergabeRechtzeitig37 (some ⟨2027, 3, 2⟩) ⟨2027, 3, 2⟩ = true ∧ uebergabeRechtzeitig37 (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = true ∧
    uebergabeRechtzeitig37 (some ⟨2027, 3, 3⟩) ⟨2027, 3, 2⟩ = false ∧ uebergabeRechtzeitig37 none ⟨2027, 3, 2⟩ = false := by decide

/-- Was nach dem Vertrag über den Bauzustand gilt. -/
inductive Zustandsregel37 where
  /-- Der im Gutachten beschriebene Zustand ist bedungene Eigenschaft (§ 922 Abs 1 ABGB). -/
  | gutachtenEigenschaft
  /-- Kein größerer Erhaltungsaufwand in den nächsten zehn Jahren gilt als vereinbart. -/
  | zehnJahreOhneGroessereArbeiten
  /-- Die Pflicht greift nicht. -/
  | keinePflicht
  deriving DecidableEq, Repr

/-- § 37 Abs 4 Satz 2 und 3 mit RS0131184: Gilt der beschriebene Zustand (Gutachten einbezogen), sonst die zehn Jahre. RS0131184: auch beim sukzessiven Abverkauf
    ohne Gründungshelfer; darum ist der Gründungshelfer keine Eingabe.

    @key p37/abs4/satz3 -/
def zustandsregel (baubewilligung zusage : Datum) (g : Option Gutachten37) : Zustandsregel37 :=
  if !gutachtenPflicht baubewilligung zusage then .keinePflicht
  else match g with
    | some gut => if gut.imKaufvertragEinbezogen && gutachtenTauglich gut zusage then .gutachtenEigenschaft else .zehnJahreOhneGroessereArbeiten
    | none => .zehnJahreOhneGroessereArbeiten

/-- Grenzen: genau 20 Jahre keine Pflicht, einen Tag mehr schon; Gutachten am Jahrestag noch tauglich; nicht einbezogen zählt nicht. -/
theorem gutachten_beispiele :
    gutachtenPflicht ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧ gutachtenPflicht ⟨2007, 3, 1⟩ ⟨2027, 3, 2⟩ = true ∧
    gutachtenTauglich ⟨true, ⟨2026, 3, 2⟩, true⟩ ⟨2027, 3, 2⟩ = true ∧ gutachtenTauglich ⟨true, ⟨2026, 3, 1⟩, true⟩ ⟨2027, 3, 2⟩ = false ∧
    gutachtenTauglich ⟨false, ⟨2027, 3, 2⟩, true⟩ ⟨2027, 3, 2⟩ = false ∧
    gutachtenTauglich ⟨true, ⟨2027, 3, 3⟩, true⟩ ⟨2027, 3, 2⟩ = false ∧
    gutachtenTauglich ⟨true, ⟨2027, 3, 2⟩, true⟩ ⟨2027, 3, 2⟩ = true ∧
    zustandsregel ⟨2000, 1, 1⟩ ⟨2027, 3, 2⟩ (some ⟨true, ⟨2027, 1, 1⟩, true⟩) = .gutachtenEigenschaft ∧
    zustandsregel ⟨2000, 1, 1⟩ ⟨2027, 3, 2⟩ (some ⟨true, ⟨2027, 1, 1⟩, false⟩) = .zehnJahreOhneGroessereArbeiten ∧
    zustandsregel ⟨2000, 1, 1⟩ ⟨2027, 3, 2⟩ (some ⟨true, ⟨2025, 1, 1⟩, true⟩) = .zehnJahreOhneGroessereArbeiten ∧
    zustandsregel ⟨2000, 1, 1⟩ ⟨2027, 3, 2⟩ none = .zehnJahreOhneGroessereArbeiten ∧
    zustandsregel ⟨2015, 1, 1⟩ ⟨2027, 3, 2⟩ none = .keinePflicht := by decide

/-- Die Lage bei Sanierungskosten ohne Gutachten. -/
structure Sanierung37 where
  /-- Der Anteil der Kosten, der der Wohnung zugeordnet ist, in Cent. -/
  anteilAnDenKosten : Nat
  ohneGutachten : Bool
  /-- Eine größere Erhaltungsarbeit wird in den zehn Jahren erforderlich (Wertung). -/
  groessereArbeitInZehnJahren : Wertung
  ausRuecklageFinanzierbar : Bool
  baubewilligung : Datum
  zusage : Datum

/-- Ergebnis der Prüfung des Sanierungsanspruchs. -/
inductive Sanierungsergebnis37 where
  /-- Anspruch auf den Anteil in Cent. -/
  | anspruch (betrag : Nat)
  /-- Der Rechtssatz sagt nichts. -/
  | nichtGeregelt
  /-- Ob größere Arbeiten erforderlich werden, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- RS0134789: Ohne Gutachten kann der Bewerber den Organisator auf den seiner Wohnung zugeordneten Anteil der Kosten größerer Arbeiten in Anspruch nehmen, auch
    wenn sie aus der Rücklage finanziert werden könnten. Die Pflicht zum Gutachten besteht nur, wenn die Baubewilligung zum Zeitpunkt der Zusage älter als
    20 Jahre ist (`gutachtenPflicht`); sonst und mit Gutachten sagt der Rechtssatz nichts. -/
def sanierungsanspruch (s : Sanierung37) : Sanierungsergebnis37 :=
  if !gutachtenPflicht s.baubewilligung s.zusage || !s.ohneGutachten then .nichtGeregelt
  else match s.groessereArbeitInZehnJahren with
    | .ja => .anspruch s.anteilAnDenKosten
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Die Rücklage ändert nichts (RS0134789). -/
theorem ruecklage_unerheblich (s : Sanierung37) :
    sanierungsanspruch { s with ausRuecklageFinanzierbar := true } = sanierungsanspruch { s with ausRuecklageFinanzierbar := false } := rfl

/-- Muster: altes Haus, ohne Gutachten, größere Arbeit. -/
def musterSanierung : Sanierung37 :=
  { anteilAnDenKosten := 500, ohneGutachten := true, groessereArbeitInZehnJahren := .ja, ausRuecklageFinanzierbar := true,
    baubewilligung := ⟨2000, 1, 1⟩, zusage := ⟨2027, 3, 2⟩ }

/-- Nur ohne Gutachten, bei größeren Arbeiten und wenn das Haus älter als 20 Jahre ist. -/
theorem sanierung37_beispiele :
    sanierungsanspruch musterSanierung = .anspruch 500 ∧
    sanierungsanspruch { musterSanierung with ausRuecklageFinanzierbar := false } = .anspruch 500 ∧
    sanierungsanspruch { musterSanierung with ohneGutachten := false } = .nichtGeregelt ∧
    sanierungsanspruch { musterSanierung with groessereArbeitInZehnJahren := .nein } = .nichtGeregelt ∧
    sanierungsanspruch { musterSanierung with groessereArbeitInZehnJahren := .offen } = .offen ∧
    sanierungsanspruch { musterSanierung with baubewilligung := ⟨2025, 1, 1⟩ } = .nichtGeregelt := by decide

/-- Wann die Gewährleistungsfrist beginnt. -/
inductive LesartBeginn37 where
  /-- RS0134590: mit der objektiven Erkennbarkeit. -/
  | erkennbar
  /-- RS0130867: wenn zweifelsfrei feststeht. -/
  | zweifelsfrei
  deriving DecidableEq, Repr

/-- § 37 Abs 4 Satz 3 mit RS0134590 und RS0130867: Das Ende der dreijährigen Gewährleistungsfrist (§ 933 ABGB, `ABGB.VerjaehrungHemmung.gewaehrleistungEnde`) je
    größerer Arbeit nach einer Lesart: der jeweils maßgebende Tag (Erkennbarkeit beziehungsweise zweifelsfreies Feststehen) muss in den zehn Jahren ab Zusage
    liegen; sonst keines. -/
def gewaehrleistungsBeginn (l : LesartBeginn37) (zusage erkennbar zweifelsfrei : Datum) : Option Nat :=
  let beginn := match l with | .erkennbar => erkennbar | .zweifelsfrei => zweifelsfrei
  if Datum.le beginn (Datum.plusJahre zusage 10) then some (ABGB.VerjaehrungHemmung.gewaehrleistungEnde .unbeweglich beginn) else none

/-- Jede Arbeit für sich; die Lesarten unterscheiden sich; nach zehn Jahren nichts. -/
theorem gewaehrleistungsBeginn_beispiele :
    gewaehrleistungsBeginn .erkennbar ⟨2020, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some (Datum.toTag ⟨2030, 3, 1⟩) ∧
    gewaehrleistungsBeginn .zweifelsfrei ⟨2020, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some (Datum.toTag ⟨2030, 9, 1⟩) ∧
    gewaehrleistungsBeginn .erkennbar ⟨2020, 1, 1⟩ ⟨2030, 1, 2⟩ ⟨2030, 1, 2⟩ = none ∧
    gewaehrleistungsBeginn .erkennbar ⟨2020, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2030, 1, 1⟩ = some (Datum.toTag ⟨2033, 1, 1⟩) ∧
    gewaehrleistungsBeginn .zweifelsfrei ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ = none := by
  decide +kernel

/-- Ergebnis beider Lesarten zusammen. -/
inductive Gewaehrleistung37 where
  /-- Die Frist endet an diesem Tag (`Datum.toTag`). -/
  | ende (tag : Nat)
  /-- Für diese Arbeit läuft keine Frist. -/
  | keine
  /-- Die Lesarten weichen ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 4 Satz 3: beide Lesarten (RS0134590, RS0130867); weichen sie ab, offen. -/
def gewaehrleistungsEnde37 (zusage erkennbar zweifelsfrei : Datum) : Gewaehrleistung37 :=
  let a := gewaehrleistungsBeginn .erkennbar zusage erkennbar zweifelsfrei
  if a = gewaehrleistungsBeginn .zweifelsfrei zusage erkennbar zweifelsfrei then
    match a with
    | some t => .ende t
    | none => .keine
  else .offen

/-- Gleich: Ende oder keine Frist; verschieden: offen. -/
theorem gewaehrleistungsEnde37_beispiele :
    gewaehrleistungsEnde37 ⟨2020, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ende (Datum.toTag ⟨2030, 3, 1⟩) ∧
    gewaehrleistungsEnde37 ⟨2020, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .offen ∧
    gewaehrleistungsEnde37 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ = .offen ∧
    gewaehrleistungsEnde37 ⟨2020, 1, 1⟩ ⟨2031, 1, 1⟩ ⟨2031, 1, 1⟩ = .keine := by
  decide +kernel

/-! ## § 37 Abs 5 und 6: Verwaltung vor der Verbücherung -/

/-- § 37 Abs 5 Satz 1: Nennt der Satz den Paragraphen (§§ 16 bis 34, 36 und 52)? -/
def genannteRegel (paragraph : Nat) : Bool := (16 ≤ paragraph && paragraph ≤ 34) || paragraph == 36 || paragraph == 52

/-- § 37 Abs 5 Satz 1 mit RS0118026: Sobald eine Zusage angemerkt ist und ein Bewerber Miteigentum erworben hat, gelten die genannten Paragraphen; nicht genannte
    (etwa § 35, RS0130885) und die Zeit davor bleiben offen.

    @key p37/abs5/satz1 -/
def verwaltungsregelnGelten (angemerkt einBewerberMiteigentuemer : Bool) (paragraph : Nat) : Wertung :=
  if angemerkt && einBewerberMiteigentuemer && genannteRegel paragraph then .ja else .offen

/-- Grenzen der Aufzählung; § 35 nicht. -/
theorem verwaltung37_beispiele :
    verwaltungsregelnGelten true true 16 = .ja ∧ verwaltungsregelnGelten true true 34 = .ja ∧
    verwaltungsregelnGelten true true 36 = .ja ∧ verwaltungsregelnGelten true true 52 = .ja ∧
    verwaltungsregelnGelten true true 15 = .offen ∧ verwaltungsregelnGelten true true 35 = .offen ∧
    verwaltungsregelnGelten false true 16 = .offen ∧ verwaltungsregelnGelten true false 16 = .offen := by decide

/-- Rechte des Bewerbers, der noch nicht Miteigentümer ist. -/
inductive Bewerberrecht37 where
  /-- Die Rechte nach § 16. -/
  | paragraph16
  /-- Die Rechte nach § 52 Abs 1 Z 2. -/
  | paragraph52z2
  /-- Der Anspruch auf Rechnungslegung nach § 34. -/
  | rechnungslegung
  /-- Alle Rechte eines Miteigentümers. -/
  | alleRechteMiteigentuemer
  deriving DecidableEq, Repr

/-- § 37 Abs 5 Satz 2 und 3: Angemerkt und bezogen: die drei Rechte; ist der spätere Anteil bekannt und hat ein anderer Bewerber Miteigentum, auch die Rechte eines
    Miteigentümers (Satz 3 spricht von ‚einem solchen‘ Bewerber, also dem angemerkten).

    @key p37/abs5/satz2
    @key p37/abs5/satz3 -/
def rechte37 (angemerkt bezogen anteilBekannt andererMiteigentuemer : Bool) : List Bewerberrecht37 :=
  if !angemerkt then []
  else (if bezogen then [.paragraph16, .paragraph52z2, .rechnungslegung] else []) ++
    (if anteilBekannt && andererMiteigentuemer then [.alleRechteMiteigentuemer] else [])

/-- Ab Bezug die drei; die Miteigentümerrechte unabhängig vom Bezug. -/
theorem rechte37_beispiele :
    rechte37 true true false false = [.paragraph16, .paragraph52z2, .rechnungslegung] ∧
    rechte37 true false true true = [.alleRechteMiteigentuemer] ∧
    rechte37 true true true true = [.paragraph16, .paragraph52z2, .rechnungslegung, .alleRechteMiteigentuemer] ∧
    rechte37 true false true false = [] ∧ rechte37 false true true true = [] := by decide

/-- RS0124155: Vor der Verbücherung keine Eigentumsfreiheitsklage gegen Änderungen anderer. -/
def eigentumsfreiheitsklage (verbuechert : Bool) : Wertung := if verbuechert then .offen else .nein

/-- § 37 Abs 6: Eine abweichende Vereinbarung zu den Abs 1 bis 5 bindet nicht.

    @key p37/abs6 -/
def abweichung37Bindet (weichtAb : Bool) : Wertung := if weichtAb then .nein else .offen

/-- Klage und Abbedingung. -/
theorem sperren37_beispiele :
    eigentumsfreiheitsklage false = .nein ∧ eigentumsfreiheitsklage true = .offen ∧ abweichung37Bindet true = .nein ∧
    abweichung37Bindet false = .offen := by decide

/-! ## § 39: Rücktritt wegen Zahlungsverzugs -/

/-- § 39 Satz 1: Klage auf Rücktritt wegen Zahlungsverzugs und strittige Höhe: abgesonderte Verhandlung und Beschluss.

    @key p39/t1/satz1 -/
def abgesondertZuEntscheiden (klageRuecktritt wegenZahlungsverzug hoeheStrittig : Bool) : Wertung :=
  if klageRuecktritt && wegenZahlungsverzug && hoeheStrittig then .ja else .offen

/-- Ergebnis der Zahlung vor Schluss der Verhandlung. -/
structure Ruecktrittslage39 where
  /-- Geschuldeter Betrag in Cent. -/
  geschuldet : Nat
  /-- Bis vor Schluss der erstinstanzlichen Verhandlung gezahlt. -/
  gezahltVorSchluss : Nat
  /-- Kostenersatz, den ohne Zahlung der Bewerber zu tragen hätte. -/
  kostenOhneZahlung : Nat

/-- § 39 Satz 2: Zahlt der Bewerber vor Schluss der dem erstinstanzlichen Urteil vorangehenden Verhandlung den geschuldeten Betrag, ist die Klage abzuweisen; die
    Kosten, soweit ihn ohne Zahlung eine Pflicht getroffen hätte, trägt er. Ergebnis: Kosten des Bewerbers; `none`, wenn der Betrag nicht vollständig gezahlt ist.

    @key p39/t1/satz2 -/
def abweisung39 (l : Ruecktrittslage39) : Option Nat :=
  if l.geschuldet ≤ l.gezahltVorSchluss then some l.kostenOhneZahlung else none

/-- Volle Zahlung: Abweisung mit Kosten; ein Cent weniger nicht. -/
theorem ruecktritt39_beispiele :
    abweisung39 ⟨500, 500, 70⟩ = some 70 ∧ abweisung39 ⟨500, 499, 70⟩ = none ∧ abweisung39 ⟨500, 600, 0⟩ = some 0 ∧
    abgesondertZuEntscheiden true true true = .ja ∧ abgesondertZuEntscheiden true true false = .offen ∧
    abgesondertZuEntscheiden true false true = .offen ∧ abgesondertZuEntscheiden false true true = .offen := by decide

end AustrianLawLean.WEG.BewerberAnsprueche

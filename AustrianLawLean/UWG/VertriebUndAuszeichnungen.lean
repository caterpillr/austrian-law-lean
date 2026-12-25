import AustrianLawLean.UWG.Strafbestimmungen
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.VStG.Verjaehrung

/-!
# Schneeballsysteme, Verlosungen, getarnte Rechnungen, falsche Titel (§§ 27 bis 29, 31, 34 und 40 UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 27 (`NOR40091901`), § 28 (`NOR12036001`), § 28a (`NOR40091902`), § 29 (`NOR40023666`), § 31 (`NOR40091903`), § 33 (`NOR40248263`), § 33c (`NOR40152570`), § 33d (`NOR40212417`), § 34 (`NOR40245459`), § 38 (`NOR12033611`), § 40 (`NOR12033613`). Frühere Fassungen: § 28 `NOR12033601`, § 34 `NOR12036013`, `NOR40152571`, `NOR40169935`. Dazu § 7 VStG (`NOR12063089`). Die Fristen des § 31 VStG rechnet `VStG.Verjaehrung`.

* **Schneeballsysteme sind verboten.** Der Vertrag ist nichtig, und Kunden bekommen ihr Geld zurück. Der Veranstalter kann nichts zurückfordern.
* **Werbung für einen Verzeichniseintrag, die wie eine Rechnung aussieht,** ist verboten, wenn nicht klar dasteht, dass es nur ein Angebot ist.
* **Falsche Titel und Auszeichnungen** („behördlich konzessioniert“) darf ein Unternehmen nicht führen.
* **Die Strafe** beträgt bis zu 2.900 Euro. Sie trifft auch, wer vorsätzlich dazu anstiftet oder dabei hilft. Ein Angestellter ist straffrei, wenn er im Auftrag gehandelt hat und sich nicht weigern konnte, weil er wirtschaftlich abhängig ist.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm: Zu §§ 27, 28a, 29, 31, 34 und 40 sind alle Treffer gelesen (Justiz, VwGH, VfGH), zu § 28 die Rechtssätze der Justiz. Volltexte: 9 Ob 40/18z und 4 Ob 10/19b.

* **OGH RS0132415** (zu § 27 Abs 4): Der OGH sagt, »dass grundsätzlich das Rückforderungsrecht allein dem Kunden zusteht, nicht aber dem Veranstalter des Schneeballsystems.« Was der Kunde schon bekommen hat, muss er zurückstellen; Geld wird abgezogen.
* **OGH 9 Ob 40/18z:** Solche Systeme sind »in der Regel dadurch charakterisiert, dass die Teilnehmer einen Einsatz zu leisten haben und durch Anwerbung weiterer Teilnehmer ein wirtschaftlicher Erfolg lukriert wird.«
* **OGH RS0102178** (zu Pyramidenspielen): Der ganze Vertrag ist nichtig, weil Gewinn und Verlust »ausschließlich oder vorwiegend vom Zufall abhängen«.
* **OGH RS0079626:** Die Verbote der §§ 27 ff sind »(überwiegend)« so gebaut, dass sie gelten, ohne dass es »im Einzelfall auf eine Täuschung und die Erzielung eines unlauteren Wettbewerbsvorsprunges« ankommt.
* **OGH RS0079667** (zu § 28): Vertrieb ist »nichts anderes als ihr entgeltlicher Absatz.« **RS0079807:** Es genügt, dass die Umstände »überwiegen«, die den Zufall bestimmen. Fast alle Rechtssätze zu § 28 betreffen die Fassung bis 31. März 1992. Damals erfasste er auch Prämien neben der Ware, also Gewinnspiele zum Kauf.
* **OGH RS0117484** (zu § 28a): Nicht verboten ist ein Schreiben, wenn »klar der Angebotscharakter des Schreibens erkennbar ist.« **RS0118367:** Ob die Werbung täuscht, darüber urteilt der OGH streng (»bedarf es … eines strengen Maßstabs«).
* **VwGH 2006/04/0100** (zu §§ 28a und 29, zur Frage, ob die Tat im Inland begangen ist): Von einem Handeln kann man erst sprechen, »wenn der Empfänger vom Angebot bzw. Werben Kenntnis erlangen kann.« Ob der Werbende damit Geld verdient, ist für den Tatbestand nicht nötig.
* **OGH RS0060601** (zu § 31): »behördlich konzessioniert« ist bei einem Anmeldungsgewerbe irreführend. **RS0061568:** Das gilt auch für den Firmennamen.
* **OGH RS0077867** (zu § 34): Auch wer selbst gleich verstoßen hat, darf klagen.

**Materialien** (Auslegungshilfe): ErläutRV 2338 BlgNR XXIV. GP zu § 34 Abs 3: Die Klagebestimmung ‚war im Sinne des EuGH-Urteils auf die genannten Fälle zu reduzieren‘. Warum § 28 fehlt, sagen sie nicht.

## Befunde

* **Der Kunde bekommt sein Geld, der Veranstalter nichts** (`uwg_schneeball_rueckforderung`).
* **Ware, die man nur durch Verlosung bekommt, darf man nicht verkaufen, aber klagen kann man wegen § 28 nicht mehr** (`uwg_klage_ohne_verlosung`): Seit 12. Juli 2013 steht § 28 nicht mehr in der Liste des § 34 Abs 3. Die Verwaltungsstrafe blieb.
* **Ein Firmenverzeichnis darf nicht wie eine Rechnung werben** (`uwg_verzeichnis_rechnung`).
* **Anstifter und Helfer zahlen wie der Täter, wenn sie vorsätzlich handeln** (`uwg_strafe_beteiligte`).
* **Wer im Auftrag seines Chefs handelt, ist nicht immer strafbar** (`uwg_strafe_beteiligte`): Konnte er sich wegen seiner wirtschaftlichen Abhängigkeit nicht weigern, bleibt er straffrei (§ 19 Abs 3).
* **Nach einem Jahr ohne Verfolgung ist es mit der Strafe vorbei** (`uwg_strafe_verjaehrt`), spätestens nach drei Jahren.

## Auslegung

* **Kein Anspruch nach § 34 heißt nicht: kein Anspruch.** Dieselbe Handlung kann nach §§ 1 bis 2 unlauter sein. Dann klagt man danach.
* **§ 29 „oder überhaupt durch schriftliche Mitteilungen, die für einen größeren Kreis von Personen bestimmt sind“:** Einladungen und Berechtigungsscheine sind Beispiele dafür. Das Modell verlangt immer den größeren Kreis.
* **§ 34 Abs 3 mit § 16 Abs 2:** Schadenersatz nach § 34 bekommt nur ein Unternehmer. § 16 Abs 1 über Verbraucher ist ausgenommen.
* **§ 34 Abs 1 mit § 19:** Der Inhaber ist strafbar, wenn er die Tat im Betrieb vorsätzlich nicht verhindert. Für Bedienstete gilt die Ausnahme des § 19 Abs 3 entsprechend.
* **§ 34 Abs 1 „anstiftet oder wer ihm dazu Beihilfe leistet“:** Den Vorsatz nennt § 34 nicht. Das Modell verlangt ihn, weil ihn § 7 VStG für Anstiftung und Beihilfe bei allen Verwaltungsübertretungen verlangt.
* **§ 40:** Angehörige von Staaten der Pariser Verbandsübereinkunft sind wie Inländer geschützt. Darauf weist die Anmerkung im RIS hin.

## Zeitlicher Bereich

* § 27 gilt inhaltlich seit 1984, § 28 so seit 1. April 1992, § 28a seit 1. April 2000. Der Strafrahmen in Euro gilt seit 1. Jänner 2002.
* § 34 Abs 3 zählt seit 12. Juli 2013 die Paragraphen auf. Von 1. April 1992 bis dahin galt er für den ganzen Abschnitt; das rechnet `Verstoss.klage` mit. Der Verweis auf § 16 Abs 2 gilt seit 20. Juli 2022.

## Nicht modelliert

* Zinsen und Verjährung der Rückforderung nach § 27 Abs 4. § 27 nennt keine Frist. Zur Rückforderung nach § 877 ABGB sagt OGH RS0127654: »Der Kondiktionsanspruch nach § 877 ABGB verjährt grundsätzlich erst in 30 Jahren.« Ob das für § 27 gilt, dazu ist keine Entscheidung gefunden.
* @nicht-modelliert p27/abs5, p28a/abs2, p31/abs4: Die Verbote stehen neben Z 14, 21 und 2 des Anhangs; diese rechnet `UWG.SchwarzeListe`.
* @nicht-modelliert p31/abs2: Ermächtigung zu einer Verordnung; laut RIS gibt es keine.
* @nicht-modelliert p34/abs3/satz2: Zuständig sind nur die ordentlichen Gerichte.
* @nicht-modelliert p38: Landwirtschaftliche Erzeugnisse zählen als Waren; das prüft, wer „Ware“ angibt.
* Das Ketten- oder Pyramidenspiel als Straftat: `StGB.PyramidenspielVergabe`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 28, 28a, 29, 31, 34, 40 UWG, OGH RS0132415, RS0079667, RS0079807, RS0117484, RS0118367, RS0060601, VwGH 2006/04/0100 (Schneeballsystem und Rückforderung, Vertrieb durch Verlosung, Werbung wie eine Rechnung, falsche Auszeichnungen, Strafen und Klage) | `uwg_schneeballvertrag`, `uwg_schneeball_nichtig`, `uwg_schneeball_rueckforderung`, `uwg_verlosung`, `uwg_verzeichnis_rechnung`, `uwg_falscher_titel`, `uwg_strafe_beteiligte`, `uwg_strafe_verjaehrt`, `uwg_klage_ohne_verlosung`, `uwg_schadenersatz_34`, `uwg_auslaender`

namespace AustrianLawLean.UWG.VertriebUndAuszeichnungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Schneeballsystem (§ 27) -/

/-- Ein Vertrag mit einem Kunden. -/
structure Kundenvertrag where
  /-- Der Kunde muss auf jeden Fall zahlen. -/
  unbedingtesEntgelt : Wertung
  /-- Die Ware oder Leistung bekommt er nur, wenn er dem Unternehmen weitere Abnehmer bringt, und zwar mit den Anweisungen oder Scheinen, die man ihm übergeben hat. -/
  nurBeiNeuenAbnehmern : Wertung
  /-- Die neuen Abnehmer schließen denselben Vertrag. -/
  gleicherVertrag : Wertung
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 2: Ist das ein verbotener Vertrag nach dem Schneeballsystem? `geschaeftsbetrieb`: Er wird in einem Geschäftsbetrieb geschlossen.
    * @key p27/abs1-2 -/
def Kundenvertrag.schneeball (v : Kundenvertrag) (geschaeftsbetrieb : Wertung) : Wertung :=
  und geschaeftsbetrieb (und v.unbedingtesEntgelt (und v.nurBeiNeuenAbnehmern v.gleicherVertrag))

/-- ‚Zahle 500 Euro. Dein Gerät bekommst du, sobald du drei Freunde bringst, die dasselbe tun.‘ -/
def dreiFreunde : Kundenvertrag := ⟨.ja, .ja, .ja⟩

/-- Der Vertrag mit den drei Freunden ist verboten. Bekommt man das Gerät auch ohne neue Kunden, ist er es nach § 27 nicht. -/
theorem uwg_schneeballvertrag :
    dreiFreunde.schneeball .ja = .ja ∧ { dreiFreunde with nurBeiNeuenAbnehmern := .nein }.schneeball .ja = .nein ∧ { dreiFreunde with unbedingtesEntgelt := .nein }.schneeball .ja = .nein ∧ { dreiFreunde with gleicherVertrag := .nein }.schneeball .ja = .nein ∧ dreiFreunde.schneeball .nein = .nein := by
  decide

/-- Wer den Vertrag geschlossen hat. -/
inductive Vertragsparteien where
  /-- Der Geschäftsmann und der Kunde. -/
  | geschaeftsmannUndKunde
  /-- Der Kunde und ein Dritter, etwa ein von ihm geworbener Abnehmer. -/
  | kundeUndDritter
  /-- Andere, etwa der Geschäftsmann und sein Lieferant. -/
  | andere
  deriving DecidableEq, Repr

/-- § 27 Abs 3: Ist der Vertrag nichtig? Bei anderen Parteien sagt Abs 3 nichts.
    * @key p27/abs3 -/
def Vertragsparteien.nichtig (p : Vertragsparteien) (schneeball : Wertung) : Ausgang :=
  if p = .andere then .nichtGeregelt else folgeWenn schneeball

/-- Der Schneeballvertrag ist nichtig, auch der Vertrag zwischen dem Kunden und dem Freund, den er geworben hat. -/
theorem uwg_schneeball_nichtig :
    Vertragsparteien.geschaeftsmannUndKunde.nichtig (dreiFreunde.schneeball .ja) = .besteht ∧ Vertragsparteien.kundeUndDritter.nichtig (dreiFreunde.schneeball .ja) = .besteht ∧ Vertragsparteien.andere.nichtig .ja = .nichtGeregelt ∧ Vertragsparteien.kundeUndDritter.nichtig .nein = .nichtGeregelt := by
  decide

/-- Wer etwas zurückfordert. -/
inductive Fordernder where
  /-- Der Kunde sein Geld. -/
  | kunde
  /-- Der Veranstalter, was er dem Kunden gegeben hat. -/
  | veranstalter
  deriving DecidableEq, Repr

/-- § 27 Abs 4: Kann er zurückfordern? `verzichtetOderStelltZurueck`: Der Kunde verzichtet auf Ware oder Leistung oder gibt die Ware zurück. Der Veranstalter hat kein eigenes Recht (OGH RS0132415).
    * @key p27/abs4 -/
def rueckforderung (schneeball : Wertung) (f : Fordernder) (verzichtetOderStelltZurueck : Wertung) : Ausgang :=
  match f with
  | .kunde => folgeWenn (und schneeball verzichtetOderStelltZurueck)
  | .veranstalter => match schneeball with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen

/-- OGH RS0132415: So viel Geld (in Cent) bekommt der Kunde heraus, wenn er schon Geld aus dem System erhalten hat. -/
def rueckzahlungCent (bezahlt erhalten : Nat) : Nat := bezahlt - erhalten

/-- Wer 500 Euro gezahlt und 120 Euro an Prämien erhalten hat, bekommt 380 Euro zurück. Hat er mehr erhalten als gezahlt, bekommt er nichts, und der Veranstalter kann den Rest nach § 27 nicht fordern. -/
theorem uwg_schneeball_rueckforderung :
    rueckforderung .ja .kunde .ja = .besteht ∧ rueckforderung .ja .kunde .nein = .nichtGeregelt ∧ rueckforderung .nein .kunde .ja = .nichtGeregelt ∧ rueckforderung .ja .veranstalter .ja = .ausgeschlossen ∧ rueckforderung .nein .veranstalter .ja = .nichtGeregelt ∧ rueckforderung .offen .veranstalter .ja = .offen ∧
    rueckzahlungCent 50000 12000 = 38000 ∧ rueckzahlungCent 50000 60000 = 0 := by
  decide

/-! ## Verlosung, getarnte Rechnung, Einladung (§§ 28, 28a und 29 Abs 1) -/

/-- § 28: Ist dieser Verkauf verboten, weil der Zufall entscheidet, ob man die Ware oder Leistung bekommt? `entgeltlich`: Vertrieb heißt entgeltlicher Absatz (OGH RS0079667). `zufallUeberwiegt`: Ob geliefert wird, hängt ganz oder überwiegend vom Los oder einem anderen Zufall ab (OGH RS0079807).
    * @key p28 -/
def zufallsvertrieb (entgeltlich zufallUeberwiegt : Wertung) : Wertung := und entgeltlich zufallUeberwiegt

/-- ‚Zahl 50 Euro, und das Los entscheidet, wer das Fahrrad bekommt‘ ist verboten. Eine Verlosung, für die niemand zahlt, nicht. -/
theorem uwg_verlosung : zufallsvertrieb .ja .ja = .ja ∧ zufallsvertrieb .nein .ja = .nein ∧ zufallsvertrieb .ja .nein = .nein := by
  decide

/-- § 28a Abs 1: Ist die Werbung für einen Verzeichniseintrag verboten? `wettbewerb`: im geschäftlichen Verkehr zu Zwecken des Wettbewerbs. `wieRechnung`: mit Zahlschein, Erlagschein, Rechnung, Korrekturangebot oder Ähnlichem. `alsAngebotErkennbar`: Es steht unmissverständlich und grafisch deutlich da, dass es nur ein Angebot ist.
    * @key p28a/abs1 -/
def verzeichniswerbung (wettbewerb verzeichnis wieRechnung alsAngebotErkennbar : Wertung) : Wertung :=
  und wettbewerb (und verzeichnis (und wieRechnung (nicht alsAngebotErkennbar)))

/-- Ein „Firmenregister“ schickt einem Betrieb einen ausgefüllten Zahlschein. Ohne deutlichen Hinweis ist das verboten, mit Hinweis nicht. -/
theorem uwg_verzeichnis_rechnung :
    verzeichniswerbung .ja .ja .ja .nein = .ja ∧ verzeichniswerbung .ja .ja .ja .ja = .nein ∧ verzeichniswerbung .ja .ja .nein .nein = .nein ∧ verzeichniswerbung .ja .nein .ja .nein = .nein ∧ verzeichniswerbung .nein .ja .ja .nein = .nein := by
  decide

/-- § 29 Abs 1: Ist schon die Einladung verboten? `schriftlich`: Zusenden von Einladungen, Berechtigungsscheinen oder anderen schriftlichen Mitteilungen. `groessererKreis`: für einen größeren Kreis von Personen bestimmt. `verbotenerVertrag`: Der beworbene Vertrag ist nach § 27 oder § 28 verboten.
    * @key p29/abs1 -/
def einladungVerboten (geschaeftlich schriftlich groessererKreis verbotenerVertrag : Wertung) : Wertung :=
  und geschaeftlich (und schriftlich (und groessererKreis verbotenerVertrag))

/-! ## Auszeichnungen und Vorrechte (§ 31) -/

/-- Womit sich ein Unternehmen schmückt. -/
inductive Schmuck where
  /-- Eine Auszeichnung, etwa eine Goldmedaille. -/
  | auszeichnung
  /-- Eine Befähigung, Befugnis oder Berechtigung, die eine Behörde anerkennt oder verleiht. -/
  | berechtigung
  deriving DecidableEq, Repr

/-- § 31 Abs 1: Ist das verboten? `stehtZu`: Der Inhaber oder das Unternehmen hat sie wirklich. `taeuschtUeberAnlass`: Sie wird so geführt, dass man falsch versteht, wofür es die Auszeichnung gab. `taeuschtUeberUmfang`: … wie weit die Berechtigung reicht. `bezeichnet`: Der verwendete Ausdruck bezeichnet überhaupt eine Auszeichnung oder Berechtigung dieser Art (OGH RS0060601).
    * @key p31/abs1 -/
def Schmuck.verboten (s : Schmuck) (bezeichnet stehtZu taeuschtUeberAnlass taeuschtUeberUmfang : Wertung) : Wertung :=
  und bezeichnet (oder (nicht stehtZu) (match s with | .auszeichnung => taeuschtUeberAnlass | .berechtigung => taeuschtUeberUmfang))

/-- „Behördlich konzessioniert“ ohne Konzession ist verboten. Wer die Medaille wirklich hat, darf sie zeigen, aber nicht so, als wäre sie für etwas anderes verliehen worden. -/
theorem uwg_falscher_titel :
    Schmuck.berechtigung.verboten .ja .nein .nein .nein = .ja ∧ Schmuck.auszeichnung.verboten .ja .ja .nein .nein = .nein ∧ Schmuck.auszeichnung.verboten .ja .ja .ja .nein = .ja ∧ Schmuck.auszeichnung.verboten .ja .ja .nein .ja = .nein ∧ Schmuck.berechtigung.verboten .ja .ja .nein .ja = .ja ∧ Schmuck.berechtigung.verboten .ja .ja .ja .nein = .nein ∧ Schmuck.berechtigung.verboten .nein .nein .nein .ja = .nein := by
  decide

/-! ## Strafe und Klage (§§ 29 Abs 2, 31 Abs 3, 34) -/

/-- Ein Verstoß gegen den II. Abschnitt des UWG. -/
inductive Verstoss where
  /-- § 27: Schneeballvertrag. -/
  | schneeball
  /-- § 28: Vertrieb durch Verlosung. -/
  | verlosung
  /-- § 28a: Werbung für ein Verzeichnis. -/
  | verzeichnis
  /-- § 29 Abs 1: Einladung zu einem verbotenen Vertrag. -/
  | einladung
  /-- § 31: falsche Auszeichnung oder Berechtigung. -/
  | auszeichnung
  /-- § 33 Abs 1 Z 1: gegen eine Kennzeichnungsverordnung nach § 32. -/
  | kennzeichnung
  /-- § 33 Abs 1 Z 2: gegen Pflichten der EU-Marktüberwachung. -/
  | marktueberwachung
  /-- § 33c: gegen die Regeln über den Ausverkauf. -/
  | ausverkauf
  /-- § 33d: Geoblocking. -/
  | geoblocking
  deriving DecidableEq, Repr

/-- Alle Verstöße, für Sätze. -/
def verstoesse : List Verstoss := [.schneeball, .verlosung, .verzeichnis, .einladung, .auszeichnung, .kennzeichnung, .marktueberwachung, .ausverkauf, .geoblocking]

/-- Wer an der Tat beteiligt ist (§ 34 Abs 1). -/
inductive Beteiligter where
  /-- Der Täter, der auf eigene Rechnung handelt. -/
  | taeter
  /-- Der Täter ist ein Bediensteter. `imAuftrag`: Er hat im Auftrag seines Dienstgebers gehandelt. `unzumutbar`: Er ist wirtschaftlich so abhängig, dass man eine Weigerung nicht verlangen konnte. -/
  | bediensteter (imAuftrag unzumutbar : Wertung)
  /-- Er hat den Täter angestiftet. `vorsatz`: mit Vorsatz (§ 7 VStG). -/
  | anstifter (vorsatz : Wertung)
  /-- Er hat dem Täter geholfen. `vorsatz`: mit Vorsatz (§ 7 VStG). -/
  | helfer (vorsatz : Wertung)
  /-- Der Inhaber des Unternehmens. Ein anderer hat die Tat im Betrieb begangen. -/
  | inhaber (vorsaetzlichZugelassen : Wertung)
  /-- Jemand anderer. -/
  | unbeteiligt
  deriving DecidableEq, Repr

/-- § 34 Abs 1 mit § 19 Abs 1 und 3 und § 7 VStG: Trifft ihn die Strafe?
    * @key p34/abs1
    * @key 10005770/p7/t1 -/
def Beteiligter.trifft : Beteiligter → Wertung
  | .taeter => .ja
  | .bediensteter a u => nicht (Strafbestimmungen.bediensteterStraffrei .werbung a u)
  | .anstifter v | .helfer v => v
  | .inhaber z => Strafbestimmungen.inhaberStrafbar .werbung .ja z
  | .unbeteiligt => .nein

/-- Die höchste Geldstrafe in Euro (§§ 29 Abs 2, 31 Abs 3, 33 Abs 1, 33c, 33d). -/
def hoechststrafeEuro : Nat := 2900

/-- § 29 Abs 2, § 31 Abs 3, § 34 Abs 1: Ist er bei der Bezirksverwaltungsbehörde strafbar? `gerichtlich`: Die Tat ist auch eine gerichtlich strafbare Handlung, etwa ein Pyramidenspiel. Dann bestraft nur das Gericht. Für §§ 27 bis 29 sagt das § 29 Abs 2, sonst § 22 Abs 1 VStG.
    * @key p29/abs2
    * @key p31/abs3 -/
def verwaltungsstrafbar (begangen gerichtlich : Wertung) (b : Beteiligter) : Wertung := und begangen (und (nicht gerichtlich) b.trifft)

/-- Ein Veranstalter lädt schriftlich zum Schneeballsystem ein: strafbar, auch für den, der ihm wissentlich hilft. Wer nicht ahnt, wobei er hilft, ist es nicht. Seine Sekretärin, die im Auftrag tippt und sich nicht weigern konnte, ist straffrei. Ist es ein gerichtlich strafbares Pyramidenspiel, straft nicht die Bezirksverwaltungsbehörde. Eine Einladung an einen einzelnen Freund ist nicht verboten. -/
theorem uwg_strafe_beteiligte :
    let vertrag := dreiFreunde.schneeball .ja
    verwaltungsstrafbar (einladungVerboten .ja .ja .ja vertrag) .nein .taeter = .ja ∧ verwaltungsstrafbar (einladungVerboten .ja .ja .ja vertrag) .nein (.helfer .ja) = .ja ∧ verwaltungsstrafbar .ja .nein (.helfer .nein) = .nein ∧ verwaltungsstrafbar .ja .nein (.anstifter .ja) = .ja ∧ verwaltungsstrafbar .ja .nein (.anstifter .nein) = .nein ∧ verwaltungsstrafbar .ja .nein (.anstifter .offen) = .offen ∧
    verwaltungsstrafbar .ja .nein (.bediensteter .ja .ja) = .nein ∧ verwaltungsstrafbar .ja .nein (.bediensteter .ja .nein) = .ja ∧ verwaltungsstrafbar .ja .nein (.bediensteter .nein .ja) = .ja ∧ verwaltungsstrafbar .ja .nein (.bediensteter .ja .offen) = .offen ∧ verwaltungsstrafbar .ja .ja .taeter = .nein ∧ verwaltungsstrafbar .ja .nein .unbeteiligt = .nein ∧
    verwaltungsstrafbar .ja .nein (.inhaber .ja) = .ja ∧ verwaltungsstrafbar .ja .nein (.inhaber .nein) = .nein ∧ verwaltungsstrafbar .nein .nein .taeter = .nein ∧ hoechststrafeEuro = 2900 ∧
    einladungVerboten .ja .ja .nein vertrag = .nein ∧ einladungVerboten .ja .nein .ja vertrag = .nein ∧ einladungVerboten .nein .ja .ja vertrag = .nein ∧ einladungVerboten .ja .ja .ja .nein = .nein := by
  decide

/-- § 31 VStG: Darf die Behörde ihn noch bestrafen? `strafbar`: Ergebnis von `verwaltungsstrafbar`. `verjaehrung`: Ergebnis von `VStG.Verjaehrung.pruefe`. -/
def nochStrafbar (strafbar : Wertung) (verjaehrung : VStG.Verjaehrung.Ausgang) : Wertung := und strafbar (ofBool (decide (verjaehrung = .nichtVerjaehrt)))

/-- Die Einladung zum Schneeballsystem ging am 6. Oktober 2026 hinaus. Die Behörde muss bis 6. Oktober 2027 gegen den Veranstalter vorgehen. Die Strafe muss sie bis 8. Oktober 2029 zustellen, weil der 6. ein Samstag ist. -/
theorem uwg_strafe_verjaehrt :
    let straf := fun (verfolgt bestraft : Datum) => nochStrafbar (verwaltungsstrafbar .ja .nein .taeter) (VStG.Verjaehrung.pruefe (some AVG.Fristen.kalender2026) { abgeschlossen := ⟨2026, 10, 6⟩ } 0 [verfolgt.toTag] bestraft.toTag)
    straf ⟨2027, 10, 6⟩ ⟨2028, 1, 10⟩ = .ja ∧ straf ⟨2027, 10, 7⟩ ⟨2028, 1, 10⟩ = .nein ∧ straf ⟨2026, 11, 3⟩ ⟨2029, 10, 8⟩ = .ja ∧ straf ⟨2026, 11, 3⟩ ⟨2029, 10, 9⟩ = .nein ∧ nochStrafbar .nein .nichtVerjaehrt = .nein ∧ nochStrafbar .offen .nichtVerjaehrt = .offen := by
  decide +kernel

/-- § 34 Abs 3: Gibt es bei diesem Verstoß die Klage auf Unterlassung nach dem II. Abschnitt? `nichtGeregelt`: § 34 gibt keine; §§ 1 bis 2 können trotzdem helfen. Von 1. April 1992 bis 11. Juli 2013 galt Abs 3 für den ganzen Abschnitt; beim Ausverkauf kam es aber darauf an, ob die Ankündigung unlauter war (OGH RS0128817), daher `offen`. `none`: Das Verbot oder diese Fassung gab es an diesem Tag noch nicht.
    * @key p34/abs3/satz1
    * @key p34/abs3/satz3 -/
def Verstoss.klage (v : Verstoss) (tag : Datum) : Option Ausgang :=
  let ab : Datum := match v with
    | .verzeichnis => ⟨2000, 4, 1⟩
    | .geoblocking => ⟨2018, 12, 29⟩
    | .marktueberwachung => ⟨2023, 4, 28⟩
    | _ => ⟨1992, 4, 1⟩
  if Datum.lt tag ab then none
  else some (match v with
    | .schneeball | .verzeichnis | .einladung | .auszeichnung | .kennzeichnung => .besteht
    | .verlosung => if Datum.lt tag ⟨2013, 7, 12⟩ then .besteht else .nichtGeregelt
    | .ausverkauf => if Datum.lt tag ⟨2013, 7, 12⟩ then .offen else .nichtGeregelt
    | .marktueberwachung | .geoblocking => .nichtGeregelt)

/-- Heute kann man nach § 34 wegen §§ 27, 28a, 29, 31 und wegen der Kennzeichnung klagen, wegen einer Verlosung nach § 28 seit 12. Juli 2013 nicht mehr. -/
theorem uwg_klage_ohne_verlosung :
    let t : Datum := ⟨2026, 12, 25⟩
    verstoesse.filter (fun v => v.klage t = some .besteht) = [.schneeball, .verzeichnis, .einladung, .auszeichnung, .kennzeichnung] ∧ verstoesse.filter (fun v => v.klage t = some .nichtGeregelt) = [.verlosung, .marktueberwachung, .ausverkauf, .geoblocking] ∧
    Verstoss.verlosung.klage ⟨2013, 7, 11⟩ = some .besteht ∧ Verstoss.verlosung.klage ⟨2013, 7, 12⟩ = some .nichtGeregelt ∧ Verstoss.ausverkauf.klage ⟨2013, 7, 11⟩ = some .offen ∧ Verstoss.ausverkauf.klage ⟨2013, 7, 12⟩ = some .nichtGeregelt ∧
    Verstoss.schneeball.klage ⟨1992, 3, 31⟩ = none ∧ Verstoss.schneeball.klage ⟨1992, 4, 1⟩ = some .besteht ∧ Verstoss.verzeichnis.klage ⟨2000, 3, 31⟩ = none ∧ Verstoss.verzeichnis.klage ⟨2000, 4, 1⟩ = some .besteht ∧ Verstoss.geoblocking.klage ⟨2018, 12, 28⟩ = none ∧ Verstoss.geoblocking.klage ⟨2018, 12, 29⟩ = some .nichtGeregelt ∧ Verstoss.marktueberwachung.klage ⟨2023, 4, 27⟩ = none ∧ Verstoss.marktueberwachung.klage ⟨2023, 4, 28⟩ = some .nichtGeregelt := by
  decide

/-- § 34 Abs 3 mit § 16 Abs 2: Bekommt der Geschädigte Schadenersatz nach § 34? Anders als bei der Unterlassung braucht es ein Verschulden. `unternehmer`: Der Geschädigte ist ein Unternehmer; für Verbraucher verweist § 34 nicht auf § 16 Abs 1. `klage`: Ergebnis von `Verstoss.klage`. -/
def schadenersatz34 (klage : Ausgang) (unternehmer : Bool) (geschaedigt verschulden : Wertung) : Ausgang :=
  if klage = .besteht && unternehmer then folgeWenn (und geschaedigt verschulden) else if klage = .offen && unternehmer && und geschaedigt verschulden != .nein then .offen else .nichtGeregelt

/-- Ein Mitbewerber bekommt Schadenersatz, wenn der andere schuld ist. Ein Verbraucher bekommt ihn nach § 34 nicht; er kann sich auf § 27 Abs 4 oder § 16 Abs 1 stützen. -/
theorem uwg_schadenersatz_34 :
    schadenersatz34 .besteht true .ja .ja = .besteht ∧ schadenersatz34 .besteht true .ja .nein = .nichtGeregelt ∧ schadenersatz34 .besteht true .nein .ja = .nichtGeregelt ∧ schadenersatz34 .besteht false .ja .ja = .nichtGeregelt ∧ schadenersatz34 .nichtGeregelt true .ja .ja = .nichtGeregelt ∧
    schadenersatz34 .offen true .ja .ja = .offen ∧ schadenersatz34 .offen true .ja .nein = .nichtGeregelt ∧ schadenersatz34 .offen false .ja .ja = .nichtGeregelt := by
  decide

/-! ## Ausländische Unternehmen (§ 40) -/

/-- § 40: Schützt das UWG auch diesen ausländischen Unternehmer? `niederlassungInland`: Er hat eine Hauptniederlassung in Österreich. `vereinbarung`: Ein Staatsvertrag regelt den Schutz, etwa die Pariser Verbandsübereinkunft; dann gilt dieser (`nachVertrag`). `gegenseitigkeit`: Laut Kundmachung im Bundesgesetzblatt schützt sein Staat Österreicher ebenso.
    * @key p40 -/
def auslaenderGeschuetzt (niederlassungInland : Bool) (vereinbarung : Option Bool) (gegenseitigkeit : Bool) : Bool :=
  niederlassungInland || vereinbarung.getD gegenseitigkeit

/-- Ein Unternehmer aus einem Vertragsstaat der Pariser Übereinkunft ist geschützt. Ohne Vertrag und ohne Kundmachung ist er es nicht, außer er hat seine Hauptniederlassung hier. -/
theorem uwg_auslaender :
    auslaenderGeschuetzt false (some true) false = true ∧ auslaenderGeschuetzt false none false = false ∧ auslaenderGeschuetzt false none true = true ∧ auslaenderGeschuetzt true none false = true ∧ auslaenderGeschuetzt false (some false) true = false := by
  decide

end AustrianLawLean.UWG.VertriebUndAuszeichnungen

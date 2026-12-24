import AustrianLawLean.IO.AbschoepfungObliegenheiten
import AustrianLawLean.IO.SanierungsplanWirkung

/-!
# Restschuldbefreiung und ihr Widerruf (§§ 213 bis 216 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 213 (`NOR40236994`), § 214 (`NOR40118534`), § 215 (`NOR12037296`), § 216 (`NOR40236995`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Laufzeit der Abtretung (§ 199 Abs 2) und Verurteilungen (§ 201 Abs 1 Z 1) in `IO.Abschoepfung`, Pflichten (§ 210) und Einstellung (§ 211) in `IO.AbschoepfungObliegenheiten`, ausgeschlossene Ansprüche (§ 58) in `IO.Insolvenzforderungen`, vergessene Gläubiger beim Plan (§ 156 Abs 4) in `IO.SanierungsplanWirkung`, Rechte am Lohn (§ 12a) in `IO.Absonderung`.

* **§ 213:** Läuft die Abtretung ab, erklärt das Gericht das Verfahren „für beendet“ und spricht „gleichzeitig“ aus, dass der Schuldner vom Rest befreit ist. Früher geht das, wenn alle, „die ihre Forderungen angemeldet haben, befriedigt wurden“. Liegt ein Antrag eines Insolvenzgläubigers auf Einstellung vor, wartet das Gericht, bis er „rechtskräftig abgewiesen wurde“.
* **§ 214:** Die Befreiung wirkt „gegen alle Insolvenzgläubiger“, auch wenn sie nichts angemeldet haben. Bürgen und Mitschuldner haften weiter, können sich aber beim Schuldner nichts zurückholen. Zahlt der Schuldner trotzdem, bekommt er das Geld nicht zurück.
* **§ 215:** Bestehen bleiben Schulden aus einer „vorsätzlich begangenen unerlaubten Handlung“ und solche, die „nur aus Verschulden des Schuldners unberücksichtigt geblieben sind“.
* **§ 216:** Das Gericht widerruft die Befreiung auf Antrag, wenn sich „nachträglich“ zeigt, dass der Schuldner eine Pflicht „vorsätzlich verletzt“ und die Gläubiger dadurch „erheblich beeinträchtigt“ hat, beim Tilgungsplan auch wegen bestimmter Verurteilungen. Der Antrag geht nur „innerhalb von zwei Jahren“ ab Rechtskraft.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 213 17/13, § 214 0/1, § 215 1/0, § 216 1/0; VwGH: § 213 1/1, § 214 0/1, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 103/24s, 8 Ob 63/19a, 8 Ob 48/18v, 8 Ob 104/15z, 4 Ob 235/17p, 3 Ob 221/14t, 3 Ob 181/17i, 10 Ob 16/20f, LG Feldkirch 2 R 371/11s.

* **OGH 8 Ob 103/24s** (2024): Nach dem Ende der Laufzeit spricht das Gericht die Befreiung von sich aus aus, ohne jemanden zu vernehmen und ohne Pflichtverletzungen zu suchen. »Nachträglich« stellt sich eine Verletzung heraus, »wenn sie bei der Entscheidung über die Restschuldbefreiung nicht mehr berücksichtigt werden konnte«.
* **OGH 8 Ob 63/19a, RS0132930** (2019): Offene Verfahrenskosten hindern die Befreiung nicht und sind kein Grund für den Widerruf. Eine Befreiung unter einer Bedingung gibt es nicht.
* **OGH RS0118321** (zur KO, 2003); **4 Ob 235/17p** (2017): Ein Bürge, der zahlen musste, kann danach vom Schuldner nichts verlangen, auch keine Quote. Wer vom Verfahren wusste und nichts anmeldete, kann sich nicht auf § 215 Z 2 berufen.
* **OGH 3 Ob 221/14t, RS0129958** (2015): § 215 Z 1 gilt nur für das Abschöpfungsverfahren. Nach einem erfüllten Zahlungsplan ist auch der Rest einer Schuld aus einer Straftat weg.
* **VwGH 2002/15/0014** (zur KO, 2002): Geldstrafen bleiben bestehen, hier nach dem Finanzstrafgesetz. **OGH 3 Ob 181/17i, RS0131767** (2017): Der Verfall nach § 20 StGB ist keine Geldstrafe und daher Insolvenzforderung.
* **OGH 8 Ob 48/18v** (2018): Gegen die Beendigung kann jeder Insolvenzgläubiger Rekurs erheben, der Treuhänder nicht.
* **LG Feldkirch 2 R 371/11s, RFE0100008** (2012, zum früheren Recht): Hat niemand etwas angemeldet, kann das Verfahren früher mit Befreiung enden.
* **OGH 8 Ob 104/15z** (2016): Ob ein Recht am Lohn wieder auflebt, entscheidet nicht das Insolvenzgericht, sondern der Zivilprozess.
* **OGH 10 Ob 16/20f** (2020): Beim Unterhaltsvorschuss kommt es nicht darauf an, ob der Unterhalt nach § 215 Z 1 bestehen bleibt.
* **VwGH 2006/04/0134** (zur KO, 2007) und **2013/04/0086** (2014): Bis zur Befreiung gelten die Verhältnisse des Schuldners nicht als geordnet, etwa für einen Gewerbeschein.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP: Befreit wird ‚unabhängig vom Erreichen einer bestimmten Mindestquote‘. ErläutRV 950 BlgNR XXVII. GP: ‚Dass Zinsen offen sind, steht dem nicht entgegen‘; der Widerruf wegen einer Verurteilung soll beim Tilgungsplan bewirken, dass sie wie früher fünf Jahre lang schadet.

## Befunde

* **Keine Mindestquote** (`nach_laufzeit_restschuldbefreiung`): Nach Ablauf der Zeit ist der Schuldner frei, auch wenn die Gläubiger nichts bekommen haben.
* **Schweigen schützt Gläubiger nicht** (`io_befreiung_schulden`): Auch wer nichts angemeldet hat, verliert den Rest.
* **Der Bürge trägt den Ausfall** (`io_befreiung_buerge`): Er zahlt und bekommt vom Schuldner nichts zurück.
* **Widerruf ist schwerer als Einstellung** (`io_widerruf_grund`): Dort genügt ein Verschulden und jeder Schaden, hier braucht es Vorsatz und einen erheblichen Schaden.
* **Neue Schulden:** Für die Einstellung reichen sie ohne Schaden aus, für den Widerruf nicht (`io_widerruf_grund`).

## Auslegung

* **Niemand hat angemeldet:** Dann sind im Modell alle angemeldeten Forderungen befriedigt. Die Entscheidung dazu betrifft das frühere Recht, der heutige Wortlaut passt dazu.
* **Zinsen seit der Eröffnung** fallen mit der Schuld weg. Bleibt die Schuld nach § 215 bestehen, bleiben im Modell auch ihre Zinsen, weil § 215 sie von der ganzen Wirkung des § 214 ausnimmt.
* **Beide schuld am Vergessen:** § 215 Z 2 verlangt, dass „nur“ der Schuldner schuld ist. Hätte auch der Gläubiger anmelden können, ist der Rest weg.
* **Zwei Jahre für den Widerruf:** Ob die Frist an einem freien Tag am Ende rückt, ist nicht entschieden; das Modell antwortet dort `offen`, ebenso bei einem Antrag vor der Rechtskraft.

## Spannungen

### Ein Antrag auf Einstellung hält die Befreiung nur auf, wenn er vor dem Ende da ist
**Art:** Einschränkung

**Wortlaut:** § 213 Abs 1 (`NOR40236994`): „Wenn ein Antrag eines Insolvenzgläubigers auf vorzeitige Einstellung vorliegt, hat das Gericht die Entscheidung“ „auszusetzen“.

**Rechtsprechung:** OGH 8 Ob 103/24s, RS0135278 (2024): »Nur wenn bei Ende der Laufzeit der Abtretungserklärung bereits ein (offener) Antrag« vorliegt, geht er vor. Sonst könnte das Gericht durch Zuwarten einen späteren Antrag erst möglich machen.

**Modell:** Ein Antrag nach dem Ende der Laufzeit ändert nichts (`io_befreiung_antrag`).

## Zeitlicher Bereich

* § 213 gilt so, wenn der Antrag auf Einleitung nach dem 16. Juli 2021 einlangte (§ 283 Abs 6, `NOR40237003`). Bei Anträgen seit 1. November 2017 gibt es die Befreiung ohne Mindestquote, aber nicht früher, wenn alle befriedigt sind (§ 279 Abs 3, `NOR40214130`; `NOR40194020`).
* Ältere Verfahren beurteilen sich nach § 280 (`NOR40194077`) und dem alten § 213 (`NOR40118533`); das Modell antwortet dort `none`, § 280 steht in `IO.InsolvenzUebergang`.
* Der Widerruf wegen einer Verurteilung betrifft nur Tilgungspläne, die es seit 17. Juli 2021 gibt (davor § 216 `NOR40118535`). § 215 gilt seit 1995 unverändert.

## Nicht modelliert

* Bekanntmachung, Vernehmung vor dem Widerruf, Wirkung des Widerrufs auf die einzelnen Schulden, Haftung des Treuhänders.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 213 bis 216 IO (Restschuldbefreiung, Wirkung für Gläubiger und Bürgen, ausgenommene Schulden, Widerruf), OGH 8 Ob 103/24s, 8 Ob 63/19a, 4 Ob 235/17p, 3 Ob 221/14t | `io_befreiung_zeitpunkt`, `io_befreiung_antrag`, `io_befreiung_alte_verfahren`, `nach_laufzeit_restschuldbefreiung`, `eingestellt_keine_restschuldbefreiung`, `io_befreiung_schulden`, `io_befreiung_vergessen`, `io_befreiung_buerge`, `io_widerruf_grund`, `io_widerruf_verurteilung`, `io_widerruf_frist`, `io_widerruf_antrag`

namespace AustrianLawLean.IO.Restschuldbefreiung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Abschoepfung (Plan Verurteilung)
open AustrianLawLean.IO.AbschoepfungObliegenheiten (Verstoss)
open AustrianLawLean.IO.SanierungsplanWirkung (Anspruch)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Ende und Befreiung (§ 213) -/

/-- Was aus einem Antrag eines Insolvenzgläubigers auf vorzeitige Einstellung geworden ist. -/
inductive Einstellungsantrag where
  /-- Es gibt keinen, oder alle sind rechtskräftig abgewiesen. -/
  | keiner
  /-- Einer ist offen. `tag`: An diesem Tag ist er eingelangt. -/
  | offen (tag : Datum)
  /-- Das Verfahren wurde rechtskräftig eingestellt. -/
  | eingestellt
  deriving DecidableEq, Repr

/-- Wie das Abschöpfungsverfahren steht. -/
structure Lage where
  /-- Antrag auf Durchführung des Abschöpfungsverfahrens, eingelangt bei Gericht. -/
  antrag : Datum
  /-- Letzter Tag der Abtretungserklärung. -/
  ende : Datum
  /-- Angemeldete Insolvenzforderungen: Betrag bei der Eröffnung und was darauf gezahlt wurde, in Cent. -/
  angemeldet : List (Nat × Nat)
  /-- Antrag auf vorzeitige Einstellung. -/
  einstellung : Einstellungsantrag
  deriving DecidableEq, Repr

/-- Letzter Tag der Abtretung (§ 199 Abs 2), wenn nichts aus einem früheren Zahlungsplan angerechnet wird (§ 198). `rechtskraft`: Rechtskraft des Beschlusses, mit dem das Verfahren eingeleitet wurde. -/
def laufzeitEnde (rechtskraft : Datum) (p : Plan) : Datum := rechtskraft.plusJahre p.laufzeitJahre

/-- Was das Gericht nach § 213 zu tun hat. -/
inductive Ergebnis where
  /-- Es beendet das Verfahren und spricht die Restschuldbefreiung aus. -/
  | befreit
  /-- Es wartet, bis über den Antrag auf Einstellung rechtskräftig entschieden ist. -/
  | ausgesetzt
  /-- Das Verfahren läuft weiter. -/
  | laeuft
  /-- Es gibt keine Befreiung, das Verfahren ist eingestellt. -/
  | keineBefreiung
  deriving DecidableEq, Repr

/-- § 213 Abs 1 mit 8 Ob 103/24s: Was gilt an diesem Tag? `none`: Der Antrag auf Einleitung langte vor dem 1. November 2017 ein (§ 280).
    * @key p213/abs1/satz1
    * @key p213/abs1/satz2
    * @nicht-modelliert p213/abs2: Bekanntmachung. -/
def Lage.ergebnis (l : Lage) (tag : Datum) : Option Ergebnis :=
  if Datum.lt l.antrag ⟨2017, 11, 1⟩ then none
  else some (
    if l.einstellung = .eingestellt then .keineBefreiung
    else if Datum.lt l.ende tag || (Datum.lt ⟨2021, 7, 16⟩ l.antrag && l.angemeldet.all fun (f, g) => decide (f ≤ g)) then
      match l.einstellung with
      | .offen t => if Datum.le t l.ende then .ausgesetzt else .befreit
      | _ => .befreit
    else .laeuft)

/-- Ein Beispiel: Der Schuldner beantragt am 10. Jänner 2027 den Abschöpfungsplan, die Einleitung wird am 1. März 2027 rechtskräftig. Angemeldet sind 40.000 und 10.000 Euro, gezahlt 4.000 und 1.000. -/
def beispiel : Lage := ⟨⟨2027, 1, 10⟩, laufzeitEnde ⟨2027, 3, 1⟩ .abschoepfungsplan, [(4000000, 400000), (1000000, 100000)], .keiner⟩

/-- Am 1. März 2032 läuft das Verfahren noch, am 2. März ist er zu befreien, auch wenn niemand etwas bekommen hat. Sind alle angemeldeten Forderungen bezahlt, geht es sofort, bei nur einer nicht. Mit dem Tilgungsplan wäre er 2030 so weit. -/
theorem io_befreiung_zeitpunkt :
    beispiel.ergebnis ⟨2032, 3, 1⟩ = some .laeuft ∧ beispiel.ergebnis ⟨2032, 3, 2⟩ = some .befreit ∧ ({ beispiel with angemeldet := [(4000000, 0)] }).ergebnis ⟨2032, 3, 2⟩ = some .befreit ∧ ({ beispiel with angemeldet := [(4000000, 4000000), (1000000, 1000000)] }).ergebnis ⟨2028, 6, 1⟩ = some .befreit ∧ ({ beispiel with angemeldet := [(4000000, 4000000), (1000000, 999999)] }).ergebnis ⟨2028, 6, 1⟩ = some .laeuft ∧ ({ beispiel with angemeldet := [] }).ergebnis ⟨2028, 6, 1⟩ = some .befreit ∧
    ({ beispiel with ende := laufzeitEnde ⟨2027, 3, 1⟩ .tilgungsplan }).ergebnis ⟨2030, 3, 1⟩ = some .laeuft ∧ ({ beispiel with ende := laufzeitEnde ⟨2027, 3, 1⟩ .tilgungsplan }).ergebnis ⟨2030, 3, 2⟩ = some .befreit := by
  decide

/-- Ein Antrag auf Einstellung vom letzten Tag hält die Befreiung auf, einer vom Tag danach nicht mehr. Ist das Verfahren eingestellt, gibt es keine. -/
theorem io_befreiung_antrag :
    let e := fun s t => ({ beispiel with einstellung := s }).ergebnis t
    e (.offen ⟨2032, 3, 1⟩) ⟨2032, 6, 1⟩ = some .ausgesetzt ∧ e (.offen ⟨2032, 3, 2⟩) ⟨2032, 6, 1⟩ = some .befreit ∧ e (.offen ⟨2030, 3, 1⟩) ⟨2030, 6, 1⟩ = some .laeuft ∧ e .eingestellt ⟨2032, 6, 1⟩ = some .keineBefreiung ∧ ({ beispiel with angemeldet := [], einstellung := .offen ⟨2028, 3, 1⟩ }).ergebnis ⟨2028, 6, 1⟩ = some .ausgesetzt := by
  decide

/-- Wer den Antrag bis 16. Juli 2021 stellte, muss das Ende der Laufzeit abwarten. Für Anträge bis Oktober 2017 gilt anderes Recht. -/
theorem io_befreiung_alte_verfahren :
    let e := fun a t => ({ beispiel with antrag := a, ende := ⟨2026, 9, 1⟩, angemeldet := [(100, 100)] }).ergebnis t
    e ⟨2021, 7, 17⟩ ⟨2022, 1, 1⟩ = some .befreit ∧ e ⟨2021, 7, 16⟩ ⟨2022, 1, 1⟩ = some .laeuft ∧ e ⟨2021, 7, 16⟩ ⟨2026, 9, 2⟩ = some .befreit ∧ e ⟨2017, 11, 1⟩ ⟨2026, 9, 2⟩ = some .befreit ∧ e ⟨2017, 10, 31⟩ ⟨2026, 9, 2⟩ = none := by
  decide

/-- Nach dem Ende der Laufzeit ist der Schuldner zu befreien, wenn kein Antrag auf Einstellung da ist, egal wie wenig gezahlt wurde. -/
theorem nach_laufzeit_restschuldbefreiung (l : Lage) (tag : Datum) (ha : Datum.lt l.antrag ⟨2017, 11, 1⟩ = false) (he : l.einstellung = .keiner) (ht : Datum.lt l.ende tag = true) :
    l.ergebnis tag = some .befreit := by
  simp [Lage.ergebnis, ha, he, ht]

/-- Ein eingestelltes Verfahren führt nie zur Restschuldbefreiung, auch nicht nach voller Zahlung. -/
theorem eingestellt_keine_restschuldbefreiung (l : Lage) (tag : Datum) (h : l.einstellung = .eingestellt) : l.ergebnis tag ≠ some .befreit := by
  unfold Lage.ergebnis
  rw [h]
  split <;> simp

/-! ## Welche Schulden wegfallen (§§ 214, 215) -/

/-- Warum eine Schuld ausgenommen sein kann. -/
structure Herkunft where
  /-- Sie stammt aus einer vorsätzlichen unerlaubten Handlung oder einer vorsätzlichen strafbaren Unterlassung. -/
  vorsatz : Wertung
  /-- Sie blieb durch Verschulden des Schuldners unberücksichtigt, etwa weil er sie nicht angegeben hat. -/
  schuldnerVergass : Wertung
  /-- Auch der Gläubiger ist schuld, etwa weil er vom Verfahren wusste und nichts angemeldet hat. -/
  glaeubigerAuch : Wertung
  deriving DecidableEq, Repr

/-- § 214 Abs 1 und § 215 mit RS0129958: Ist der Schuldner vom unbezahlten Rest befreit? `abschoepfung`: durch das Abschöpfungsverfahren; sonst durch einen erfüllten Zahlungsplan (§§ 193, 156). Geldstrafen und Geschenkversprechen bleiben: § 214 Abs 1 nennt nur die Insolvenzgläubiger und die Forderungen nach § 58 Z 1, nicht die nach Z 2 und 3 (zu Geldstrafen VwGH 2002/15/0014). Masseforderungen regelt § 214 nicht.
    * @key p214/abs1/satz1
    * @key p214/abs1/satz2
    * @key p215/t1/satz1
    * @key p215/z1
    * @key p215/z2
    * @key p215/s1 -/
def befreit (abschoepfung : Bool) (a : Anspruch) (h : Herkunft) : Ausgang := match a with
  | .insolvenzforderung | .zinsenOderKosten => befugnis ((((Wertung.ofBool abschoepfung).und h.vorsatz).oder (h.schuldnerVergass.und h.glaeubigerAuch.nicht)).nicht)
  | .strafeOderSchenkung => .ausgeschlossen
  | .masseforderung => .nichtGeregelt

/-- Ein Kredit ist weg, samt Zinsen. Schadenersatz für eine vorsätzliche Tat bleibt, nach einem Zahlungsplan nicht. Geldstrafen bleiben immer. -/
theorem io_befreiung_schulden :
    let kredit : Herkunft := ⟨.nein, .nein, .nein⟩
    let tat : Herkunft := { kredit with vorsatz := .ja }
    befreit true .insolvenzforderung kredit = .besteht ∧ befreit true .zinsenOderKosten kredit = .besteht ∧ befreit true .insolvenzforderung tat = .ausgeschlossen ∧ befreit true .zinsenOderKosten tat = .ausgeschlossen ∧ befreit false .insolvenzforderung tat = .besteht ∧ befreit true .insolvenzforderung { kredit with vorsatz := .offen } = .offen ∧ befreit true .strafeOderSchenkung kredit = .ausgeschlossen ∧ befreit true .masseforderung kredit = .nichtGeregelt := by
  decide

/-- Hat der Schuldner einen Gläubiger verschwiegen, bleibt dessen Forderung. Wusste der Gläubiger vom Verfahren, nicht. -/
theorem io_befreiung_vergessen :
    let v : Herkunft := ⟨.nein, .ja, .nein⟩
    befreit true .insolvenzforderung v = .ausgeschlossen ∧ befreit false .insolvenzforderung v = .ausgeschlossen ∧ befreit true .insolvenzforderung { v with glaeubigerAuch := .ja } = .besteht ∧ befreit true .insolvenzforderung { v with glaeubigerAuch := .offen } = .offen := by
  decide

/-- Was jemand nach der Restschuldbefreiung noch verlangen will. -/
inductive Verlangen where
  /-- Die Bank will den Rest von der Bürgin oder vom Mitschuldner. -/
  | bankVonBuergin
  /-- Die Bürgin hat gezahlt und will das Geld ganz oder zur Quote vom Schuldner. -/
  | buerginVonSchuldner
  /-- Der Schuldner will zurück, was er trotz der Befreiung gezahlt hat. -/
  | schuldnerZurueck
  deriving DecidableEq, Repr

/-- § 214 Abs 2 und 3 mit 4 Ob 235/17p: Geht das? Vorausgesetzt ist, dass die Schuld selbst nicht nach § 215 ausgenommen ist.
    * @key p214/abs2/satz1
    * @key p214/abs2/satz2
    * @key p214/abs3 -/
def Verlangen.moeglich : Verlangen → Bool
  | .bankVonBuergin => true
  | .buerginVonSchuldner | .schuldnerZurueck => false

/-- Die Mutter hat für den Kredit gebürgt: Sie muss zahlen und bekommt vom Sohn nichts zurück. -/
theorem io_befreiung_buerge : Verlangen.moeglich .bankVonBuergin = true ∧ Verlangen.moeglich .buerginVonSchuldner = false ∧ Verlangen.moeglich .schuldnerZurueck = false := by
  decide

/-! ## Widerruf (§ 216) -/

/-- Worauf ein Antrag auf Widerruf gestützt wird. -/
inductive Widerrufsgrund where
  /-- Auf eine Verletzung der Pflichten. `vorsatz`: Der Schuldner handelte vorsätzlich. `erheblich`: Die Insolvenzgläubiger bekamen dadurch erheblich weniger. -/
  | verstoss (v : Verstoss) (vorsatz erheblich : Wertung)
  /-- Auf eine Verurteilung. -/
  | verurteilt (v : Verurteilung)
  /-- Darauf, dass der Schuldner die Verfahrenskosten nicht nachgezahlt hat. -/
  | kostenOffen
  deriving DecidableEq, Repr

/-- § 216 Abs 1 mit RS0132930: Reicht der Grund?
    * @key p216/abs1 -/
def Widerrufsgrund.reicht (p : Plan) : Widerrufsgrund → Wertung
  | .verstoss v vorsatz erheblich => v.verletzt.und (vorsatz.und erheblich)
  | .verurteilt v => Wertung.ofBool (p = .tilgungsplan && v.schadet)
  | .kostenOffen => .nein

/-- Eine verheimlichte Erbschaft reicht, wenn es Vorsatz war und um viel ging. Neue Schulden ohne Schaden für die alten Gläubiger reichen hier nicht, für die Einstellung schon. -/
theorem io_widerruf_grund :
    let g := fun v e => (Widerrufsgrund.verstoss (.behalten .vonTodesWegen) v e).reicht .abschoepfungsplan
    g .ja .ja = .ja ∧ g .nein .ja = .nein ∧ g .ja .nein = .nein ∧ g .offen .ja = .offen ∧ g .ja .offen = .offen ∧ (Widerrufsgrund.verstoss (.behalten .anderes) .ja .ja).reicht .abschoepfungsplan = .nein ∧ Widerrufsgrund.kostenOffen.reicht .abschoepfungsplan = .nein ∧
    (Widerrufsgrund.verstoss (.neueSchulden true .nein) .ja .nein).reicht .abschoepfungsplan = .nein ∧ (AbschoepfungObliegenheiten.Grund.verstoss (.neueSchulden true .nein) .nein .nein false).reicht = .ja := by
  decide

/-- Eine Verurteilung schadet nur beim Tilgungsplan, und nur, solange sie nicht getilgt ist. -/
theorem io_widerruf_verurteilung :
    let v : Verurteilung := ⟨.betruegerischeKrida, true, false, false⟩
    (Widerrufsgrund.verurteilt v).reicht .tilgungsplan = .ja ∧ (Widerrufsgrund.verurteilt v).reicht .abschoepfungsplan = .nein ∧ (Widerrufsgrund.verurteilt { v with getilgt := true }).reicht .tilgungsplan = .nein := by
  decide

/-- Ein Antrag auf Widerruf. -/
structure Widerrufsantrag where
  /-- Er kommt von einem Insolvenzgläubiger. -/
  vonInsolvenzglaeubiger : Bool
  /-- Worauf er sich stützt. -/
  grund : Widerrufsgrund
  /-- Er hat sich „nachträglich“ herausgestellt: Bei der Entscheidung über die Befreiung konnte er nicht mehr berücksichtigt werden (8 Ob 103/24s). -/
  nachtraeglich : Wertung
  /-- Der Grund ist glaubhaft gemacht. -/
  glaubhaft : Wertung
  /-- Glaubhaft gemacht ist auch, dass der Gläubiger bis zum Ende der Laufzeit nichts davon wusste. -/
  unkenntnis : Wertung
  /-- An diesem Tag ist er bei Gericht. -/
  tag : Datum
  deriving DecidableEq, Repr

/-- § 216 Abs 2 Satz 1: Kommt der Antrag rechtzeitig? `rechtskraft`: Rechtskraft der Restschuldbefreiung.
    * @key p216/abs2/satz1 -/
def Widerrufsantrag.rechtzeitig (a : Widerrufsantrag) (rechtskraft : Datum) : Wertung :=
  if Datum.lt a.tag rechtskraft then .offen else inFristVerschiebungOffen (argKalender .offen) (rechtskraft.plusJahre 2) a.tag

/-- § 216: Widerruft das Gericht die Restschuldbefreiung?
    * @key p216/abs2/satz2
    * @nicht-modelliert p216/abs3: Vernehmung des Treuhänders und des Schuldners.
    * @nicht-modelliert p216/abs4: Bekanntmachung. -/
def Widerrufsantrag.erfolgreich (a : Widerrufsantrag) (p : Plan) (rechtskraft : Datum) : Wertung :=
  if a.vonInsolvenzglaeubiger then (a.rechtzeitig rechtskraft).und (a.glaubhaft.und (a.unkenntnis.und (a.nachtraeglich.und (a.grund.reicht p)))) else .nein

/-- Ein Beispiel: Der Schuldner hat eine große Erbschaft vorsätzlich verschwiegen. -/
def widerruf : Widerrufsantrag := ⟨true, .verstoss (.behalten .vonTodesWegen) .ja .ja, .ja, .ja, .ja, ⟨2033, 5, 2⟩⟩

/-- Rechtskraft am 1. April 2032: Der Antrag geht bis 1. April 2034, einem Samstag. Ob er am Montag danach noch geht, ist offen, am Dienstag nicht mehr. -/
theorem io_widerruf_frist :
    let r := fun t => ({ widerruf with tag := t }).rechtzeitig ⟨2032, 4, 1⟩
    r ⟨2034, 4, 1⟩ = .ja ∧ r ⟨2034, 4, 3⟩ = .offen ∧ r ⟨2034, 4, 4⟩ = .nein ∧ r ⟨2032, 4, 1⟩ = .ja ∧ r ⟨2032, 3, 31⟩ = .offen := by
  decide +kernel

/-- Der Antrag scheitert, wenn der Gläubiger schon vor dem Ende davon wusste, nichts glaubhaft macht, das Gericht die Sache schon vor der Befreiung geprüft hat oder er gar kein Insolvenzgläubiger ist. -/
theorem io_widerruf_antrag :
    let e := fun (a : Widerrufsantrag) => a.erfolgreich .abschoepfungsplan ⟨2032, 4, 1⟩
    e widerruf = .ja ∧ e { widerruf with unkenntnis := .nein } = .nein ∧ e { widerruf with glaubhaft := .nein } = .nein ∧ e { widerruf with vonInsolvenzglaeubiger := false } = .nein ∧ e { widerruf with tag := ⟨2034, 5, 2⟩ } = .nein ∧ e { widerruf with unkenntnis := .offen } = .offen ∧ e { widerruf with nachtraeglich := .nein } = .nein := by
  decide +kernel

end AustrianLawLean.IO.Restschuldbefreiung

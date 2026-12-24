import AustrianLawLean.IO.Schuldenregulierung

/-!
# Abschöpfungsverfahren: Antrag, Hindernisse, Einleitung (§§ 199 bis 202 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 199 (`NOR40236984`), § 200 (`NOR40118521`), § 201 (`NOR40236985`), § 202 (`NOR40236986`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Zahlungsplan und Versagung (§§ 194, 195) in `IO.Schuldenregulierung`, freie Verfügung nach der Aufhebung (§ 59) in `IO.AufhebungWirkungen`, Verbesserung eines Antrags und Amtsgelder (§§ 183, 184) in `IO.PrivatinsolvenzKosten`.

* **§ 199:** Der Schuldner kann das Verfahren „spätestens mit dem Antrag auf Annahme eines Zahlungsplans“ beantragen. Er tritt den pfändbaren Teil seines Einkommens an einen Treuhänder ab, beim Tilgungsplan „für die Zeit von drei Jahren“, beim Abschöpfungsplan „mit einer Frist von fünf Jahren“. Auf eine frühere Abtretung oder Verpfändung „ist in der Erklärung“ „hinzuweisen“.
* **§ 200 Abs 1:** Entschieden wird „erst“, wenn einem zulässigen Zahlungsplan „die Bestätigung versagt wurde“. Wird der Plan bestätigt, gilt der Antrag „als nicht gestellt“.
* **§ 200 Abs 2:** Davor gibt es eine Tagsatzung, „die öffentlich bekanntzumachen ist“. Das Gericht berichtet dort über die Hindernisse „nach § 201 Abs. 1 Z 1, 5 und 6“.
* **§ 201:** Abzuweisen ist der Antrag nur in den aufgezählten Fällen und „nur auf Antrag eines Insolvenzgläubigers“, der den Grund „glaubhaft zu machen“ hat. Für den Tilgungsplan kommen zwei Fälle dazu.
* **§ 202:** Ohne Hindernis leitet das Gericht ein, wenn die Kosten „voraussichtlich gedeckt“ sind, und bestellt einen Treuhänder.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 199 0/6, § 200 1/7, § 201 4/7, § 202 1/1; VwGH zur KO: § 199 3, § 200 1, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 135/12d, 8 Ob 82/16s, 8 Ob 63/19a, LG für ZRS Wien 46 R 627/11p.

* **OGH RS0112277** (zur KO, 1999): Aus § 200 Abs 1 folgt der »Grundsatz der Subsidiarität des Abschöpfungsverfahrens«: Zuerst kommt der Zahlungsplan. **RS0114757** (zur KO, 2001): Es genügt, dass die Gläubiger ihn nicht annehmen; ein eigener Beschluss über die Versagung ist nicht nötig.
* **LG für ZRS Wien 46 R 627/11p, RWZ0000172** (2012): Hat kein Gläubiger etwas angemeldet, steht das der Einleitung nicht entgegen.
* **OGH RS0111423** (zur KO, 1999): Wird die vorgeschriebene Tagsatzung missachtet, »liegt eine von Amtswegen wahrzunehmende Nichtigkeit vor«.
* **OGH RS0115313** (zur KO, 2001): Was in der Tagsatzung vorzubringen war, können ordnungsgemäß Geladene später nicht nachholen. Für fehlende Belege kann das Gericht noch eine Frist geben.
* **LG Salzburg 53 R 62/97t, RSA0000011** (zur KO, 1997): Ob eine Restschuldbefreiung zu erwarten ist, spielt keine Rolle. »Eine amtswegige Abweisung findet nicht statt.«
* **LG Eisenstadt 13 R 205/05b, RES0000080** (zur KO, 2005): Das Verfahren ist »zweistufig«: Zuerst muss der Gläubiger das Hindernis bescheinigen, dann prüft das Gericht von sich aus, ob es wirklich vorliegt.
* **OGH 8 Ob 135/12d, RS0128490** (2012): Zu Z 1 zählt die aktuelle Strafregisterauskunft. Weitere Verurteilungen zählen mit, weil sie die Tilgung hinausschieben können.
* **OGH 8 Ob 82/16s, RS0131029, RS0131030, RS0131031** (2016): Verschwiegenes Vermögen ist ein Hindernis nach Z 2, auch wenn es nicht verwertbar war, später richtiggestellt wird oder schon im Verzeichnis zum Eröffnungsantrag fehlte.
* **OGH RS0110968** (zur KO, 1998): Unverhältnismäßig (Z 3) sind Ausgaben, »die in keinem vernünftigen Verhältnis zu seiner Einkommenssituation stehen«.
* **LG Feldkirch 2 R 303/03d, RFE0000071** (zur KO, 2003): Eine Verurteilung nach § 156 StGB hindert nur das Abschöpfungsverfahren, nicht den Zahlungsplan.
* **OGH RS0119717** (zur KO, 2005): Abgetreten sind auch künftige Forderungen, soweit sie das Existenzminimum übersteigen.
* **OGH 8 Ob 63/19a** (2019): § 202 Abs 1 begnügt sich »mit der lediglich voraussichtlichen Kostendeckung«.
* **OGH RS0115407** (zur KO, 2001): Einen Treuhänder bestellt das Gericht auch dann, wenn es bisher keinen Verwalter gab. **LG für ZRS Wien 46 R 499/06g, RWZ0000133** (zur KO, 2006): Ein Rechtspfleger desselben Gerichts darf es nicht sein.

**Materialien** (Auslegungshilfe): ErläutRV 950 BlgNR XXVII. GP: Der Schuldner kann das Verfahren mit Abschöpfungsplan auch für den Fall beantragen, dass der Tilgungsplan scheitert. Zu § 201 Abs 3: Ein Verbraucher kann sich etwa bei einer Schuldenberatung anmelden, muss aber auch ‚aktiv an einer Lösung‘ mitwirken. Auch der Versuch einer außergerichtlichen Einigung ‚kann eine ausreichende Maßnahme sein‘. Zusätzlich kann es nötig sein, sich ernsthaft um Arbeit zu bemühen. Neue Verpflichtungen ‚zur Deckung des notwendigen Lebensbedarfs‘ schaden nicht. ErläutRV 988 BlgNR XXI. GP: Die Kosten prüft das Gericht von Amts wegen.

## Befunde

* **Tilgungsplan nicht mehr für Verbraucher** (`verbraucher_nach_stichtag_nur_abschoepfungsplan`, `verbraucher_heute_fuenf_jahre`, `unternehmer_immer_tilgungsplan`, `verbraucher_vor_stichtag_tilgungsplan`): Seit 17. Juli 2026 dauert die Abtretung für sie immer fünf Jahre (§ 283 Abs 9). Unternehmer können weiter drei Jahre wählen.
* **Ohne Antrag eines Gläubigers keine Abweisung** (`ohne_glaeubigerantrag_keine_abweisung`): Selbst eine Verurteilung wegen betrügerischer Krida hindert die Einleitung dann nicht.
* **Wer zu spät beantragt, verliert den zweiten Weg** (`io_abschoepfung_frist`): Der Antrag muss spätestens mit dem Zahlungsplan kommen.
* **Verschweigen lässt sich nicht reparieren** (`io_abschoepfung_pflichten`).
* **Zwanzig Jahre Pause** (`abschoepfung_sperre_laenger_als_zahlungsplan_sperre`): doppelt so lang wie beim Zahlungsplan, aber nur nach einer Restschuldbefreiung oder vorzeitigen Einstellung.

## Auslegung

* **Mehrere Anträge auf einen Zahlungsplan:** Ob „spätestens mit dem Antrag“ den ersten oder den letzten meint, ist nicht entschieden; dazwischen antwortet das Modell `offen`. Anträge vom selben Tag gelten als gleichzeitig.
* **Berechnung zurück:** Der Zeitraum von drei, fünf oder zwanzig Jahren endet am Tag des Antrags. Genau zwanzig Jahre sind nicht mehr „weniger als 20 Jahre“; eine Handlung genau drei Jahre vor dem Antrag liegt noch „innerhalb von drei Jahren“.
* **Ein früheres Abschöpfungsverfahren, das noch läuft,** macht die Antwort `offen` (§ 279 Abs 3 Satz 2, siehe `Schuldenregulierung.FrueheresEnde`).
* **Sperre von 20 Jahren:** Dass sie nur nach einer Restschuldbefreiung oder vorzeitigen Einstellung gilt, steht in § 279 Abs 3 (`NOR40214130`). Das Modell wendet das auch auf die Z 6 an, die 2021 neu gefasst wurde (Zählung bis zum Antrag auf das Abschöpfungsverfahren). Man kann auch sagen, dass die Einschränkung nur zur alten Fassung gehörte; dann sperrt jedes frühere Verfahren.
* **30 Tage** (§ 201 Abs 2 und 3): Sie zählen ab dem Tag nach der Bekanntmachung. Für den Antrag bei Gericht verschiebt ein freier Tag am Ende nach § 126 ZPO. Für eine Maßnahme außerhalb des Gerichts, etwa die Anmeldung bei der Schuldenberatung, sagt das Gesetz dazu nichts; dort antwortet das Modell `offen`. Der Antrag eines Gläubigers ersetzt den eigenen nicht.
* **Verfahren, die vor dem 1. Juli 2021 eröffnet wurden:** Nach § 282 Abs 2 zählten die drei Jahre der Z 3 vom Eröffnungsantrag, nach § 283 Abs 6 gilt die neue Fassung für spätere Anträge. Das Modell folgt § 283 Abs 6.
* **Nach dem Antrag:** Was der Schuldner erst nach dem Tag des Antrags verschleudert, liegt nicht „vor dem Antrag“ und zählt nicht (Abs 1 Z 3); am Tag selbst zählt es. Wurde erst nach dem Antrag ein anderes Abschöpfungsverfahren eingeleitet, bleibt die Antwort `offen` (Z 6).
* **Kosten nicht gedeckt:** § 202 sagt nur, wann eingeleitet wird. Das Modell nimmt an, dass sonst nicht eingeleitet wird.

## Spannungen

### Ohne Zahlungsplan ins Abschöpfungsverfahren
**Art:** Materialien

**Wortlaut:** § 200 Abs 1 (`NOR40118521`): „erst zu entscheiden, wenn einem Zahlungsplan“ „die Bestätigung versagt wurde“.

**Materialien:** ErläutRV 1588 BlgNR XXV. GP zu Schuldnern ohne pfändbares Einkommen: ‚Um auch diesen Schuldnern eine Restschuldbefreiung zu ermöglichen, brauchen sie einen Zahlungsplan nicht anzubieten.‘ ErläutRV 950 BlgNR XXVII. GP widerspricht: Der Vorrang des Zahlungsplans gelte ‚ausnahmslos‘.

**Modell:** `Stand.schritt` antwortet bei Schuldnern ohne pfändbares Einkommen `offen`, sonst wartet das Gericht (`io_abschoepfung_nach_zahlungsplan`).

## Zeitlicher Bereich

* Die Funktionen gelten für Anträge auf Durchführung, die nach dem 16. Juli 2021 einlangten (§ 283 Abs 6, `NOR40237003`); davor geben `entscheide` `none` und `offenePlaene` keine Pläne. Tilgungsplan und Abschöpfungsplan gab es davor nicht: Die Abtretung dauerte fünf Jahre, bei Anträgen bis 31. Oktober 2017 sieben (`laufzeiten`; § 279 Abs 3, `NOR40214130`; `NOR40194016`, `NOR40118520`).
* § 201 davor: `NOR40118522`, `NOR40194017`, `NOR40233190` (§ 282 Abs 2, `NOR40233199`). § 202 ohne Berichtspflicht: `NOR40030221`.

## Nicht modelliert

* Zustellung und Rechtskraft im Einzelnen, Anmerkung in der Insolvenzdatei, Rekurs, Pauschalgebühr (siehe `GGG.Insolvenz`), Tilgung von Verurteilungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 199, 200, 201, 202 IO (Abschöpfungsverfahren: Tilgungsplan und Abschöpfungsplan, Antragsfrist, Einleitungshindernisse, Einleitung), § 283 Abs 9 IO, OGH 8 Ob 135/12d, 8 Ob 82/16s, 8 Ob 63/19a, LG für ZRS Wien 46 R 627/11p | `laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan`, `verbraucher_nach_stichtag_nur_abschoepfungsplan`, `unternehmer_immer_tilgungsplan`, `verbraucher_vor_stichtag_tilgungsplan`, `verbraucher_heute_fuenf_jahre`, `io_abschoepfung_frist`, `io_abschoepfung_erklaerung`, `io_abschoepfung_nach_zahlungsplan`, `io_abschoepfung_tagsatzung`, `io_abschoepfung_verurteilung`, `io_abschoepfung_pflichten`, `io_abschoepfung_verschwendung`, `io_abschoepfung_dreissig_tage`, `abschoepfung_sperre_laenger_als_zahlungsplan_sperre`, `io_abschoepfung_einleitung`, `io_abschoepfung_zweiter_plan`, `ohne_glaeubigerantrag_keine_abweisung`, `io_abschoepfung_berichte`, `io_abschoepfung_treuhaender`

namespace AustrianLawLean.IO.Abschoepfung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Schuldenregulierung (FrueheresEnde)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Der Antrag (§ 199) -/

/-- Plan des Abschöpfungsverfahrens (§ 199 Abs 1). -/
inductive Plan where
  /-- Tilgungsplan: Abtretung für drei Jahre. -/
  | tilgungsplan
  /-- Abschöpfungsplan: Abtretung für fünf Jahre. -/
  | abschoepfungsplan
  deriving DecidableEq, Repr

/-- § 199 Abs 2: Laufzeit der Abtretungserklärung in Jahren.
    * @key p199/abs2/satz1
    * @key p199/abs2/satz2 -/
def Plan.laufzeitJahre : Plan → Nat
  | .tilgungsplan => 3
  | .abschoepfungsplan => 5

/-- Zwei Jahre Unterschied. -/
theorem laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan :
    Plan.laufzeitJahre .tilgungsplan = 3 ∧ Plan.laufzeitJahre .abschoepfungsplan = 5 := by
  decide

/-- § 283 Abs 9: Erster Tag ohne Tilgungsplan für Verbraucher. -/
def stichtagTilgungsplan : Datum := ⟨2026, 7, 17⟩

/-- § 199 Abs 1 mit § 283 Abs 6 und 9: Welche Pläne stehen offen? `antrag`: Tag, an dem der Antrag auf Durchführung bei Gericht eingelangt ist. Bei Anträgen bis 16. Juli 2021 keiner, siehe `laufzeiten`. -/
def offenePlaene (verbraucher : Bool) (antrag : Datum) : List Plan :=
  if Datum.lt antrag ⟨2021, 7, 17⟩ then []
  else if verbraucher && Datum.le stichtagTilgungsplan antrag then [.abschoepfungsplan]
  else [.tilgungsplan, .abschoepfungsplan]

/-- Für Verbraucher, deren Antrag ab 17. Juli 2026 einlangt, gibt es nur den Abschöpfungsplan. -/
theorem verbraucher_nach_stichtag_nur_abschoepfungsplan (d : Datum) (h : Datum.lt d ⟨2021, 7, 17⟩ = false) (h' : Datum.le stichtagTilgungsplan d = true) :
    offenePlaene true d = [.abschoepfungsplan] := by
  simp [offenePlaene, h, h']

/-- Wer kein Verbraucher ist, kann den Tilgungsplan wählen, seit es ihn gibt. -/
theorem unternehmer_immer_tilgungsplan (d : Datum) (h : Datum.lt d ⟨2021, 7, 17⟩ = false) : Plan.tilgungsplan ∈ offenePlaene false d := by
  simp [offenePlaene, h]

/-- Bei Anträgen vor dem 17. Juli 2026 bleibt der Tilgungsplan auch Verbrauchern. -/
theorem verbraucher_vor_stichtag_tilgungsplan (d : Datum) (h : Datum.lt d ⟨2021, 7, 17⟩ = false) (h' : Datum.le stichtagTilgungsplan d = false) :
    Plan.tilgungsplan ∈ offenePlaene true d := by
  simp [offenePlaene, h, h']

/-- § 199 Abs 2 in allen Fassungen: Wie viele Jahre kann die Abtretung laufen, je nach Tag des Antrags? -/
def laufzeiten (verbraucher : Bool) (antrag : Datum) : List Nat :=
  if Datum.lt antrag ⟨2017, 11, 1⟩ then [7]
  else if Datum.lt antrag ⟨2021, 7, 17⟩ then [5]
  else (offenePlaene verbraucher antrag).map Plan.laufzeitJahre

/-- Verbraucher heute: fünf Jahre. Am 16. Juli 2026 waren es noch wahlweise drei, vor November 2017 sieben. -/
theorem verbraucher_heute_fuenf_jahre :
    laufzeiten true ⟨2026, 12, 24⟩ = [5] ∧ laufzeiten true ⟨2026, 7, 17⟩ = [5] ∧ laufzeiten true ⟨2026, 7, 16⟩ = [3, 5] ∧ laufzeiten false ⟨2026, 12, 24⟩ = [3, 5] ∧ laufzeiten true ⟨2021, 7, 17⟩ = [3, 5] ∧ laufzeiten false ⟨2021, 7, 16⟩ = [5] ∧ laufzeiten false ⟨2017, 11, 1⟩ = [5] ∧ laufzeiten false ⟨2017, 10, 31⟩ = [7] ∧ offenePlaene false ⟨2021, 7, 16⟩ = [] := by
  decide

/-- § 199 Abs 1: Kann der Schuldner das Abschöpfungsverfahren an diesem Tag noch beantragen? `zahlungsplaene`: Tage, an denen er die Annahme eines Zahlungsplans beantragt hat. `aufgehoben`: Tag, an dem das Insolvenzverfahren aufgehoben war.
    * @key p199/abs1 -/
def rechtzeitig (zahlungsplaene : List Datum) (aufgehoben : Option Datum) (antrag : Datum) : Ausgang :=
  if aufgehoben.any (Datum.le · antrag) then .ausgeschlossen
  else if zahlungsplaene.all (Datum.le antrag ·) then .besteht
  else if zahlungsplaene.any (Datum.le antrag ·) then .offen
  else .ausgeschlossen

/-- Zahlungsplan beantragt am 1. März 2027: Der Antrag geht bis zu diesem Tag. Kommt später ein zweiter Zahlungsplan, ist es dazwischen nicht geklärt. -/
theorem io_abschoepfung_frist :
    let r := rechtzeitig [⟨2027, 3, 1⟩] none
    r ⟨2027, 3, 1⟩ = .besteht ∧ r ⟨2027, 3, 2⟩ = .ausgeschlossen ∧ rechtzeitig [] none ⟨2027, 3, 2⟩ = .besteht ∧ rechtzeitig [⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩] none ⟨2027, 2, 1⟩ = .besteht ∧ rechtzeitig [⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩] none ⟨2027, 5, 1⟩ = .offen ∧ rechtzeitig [⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩] none ⟨2027, 6, 1⟩ = .offen ∧ rechtzeitig [⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩] none ⟨2027, 6, 2⟩ = .ausgeschlossen ∧
    rechtzeitig [] (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .ausgeschlossen ∧ rechtzeitig [] (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = .besteht := by
  decide

/-- Was in der Abtretungserklärung steht. -/
structure Erklaerung where
  /-- Für so viele Jahre ab Rechtskraft der Einleitung tritt der Schuldner ab. -/
  jahre : Nat
  /-- Er hat dieselben Bezüge schon früher abgetreten oder verpfändet. -/
  fruehereAbtretung : Bool
  /-- Die Erklärung weist darauf hin. -/
  hinweis : Bool
  deriving DecidableEq, Repr

/-- § 199 Abs 2: Entspricht die Erklärung dem Plan?
    * @key p199/abs2/satz3 -/
def Erklaerung.passt (e : Erklaerung) (p : Plan) : Bool := decide (e.jahre = p.laufzeitJahre) && (!e.fruehereAbtretung || e.hinweis)

/-- Drei Jahre reichen beim Abschöpfungsplan nicht. Wer seinen Lohn schon der Bank verpfändet hat, muss das sagen. -/
theorem io_abschoepfung_erklaerung :
    (⟨5, false, false⟩ : Erklaerung).passt .abschoepfungsplan = true ∧ (⟨3, false, false⟩ : Erklaerung).passt .abschoepfungsplan = false ∧ (⟨3, false, false⟩ : Erklaerung).passt .tilgungsplan = true ∧ (⟨5, true, false⟩ : Erklaerung).passt .abschoepfungsplan = false ∧ (⟨5, true, true⟩ : Erklaerung).passt .abschoepfungsplan = true := by
  decide

/-! ## Wann entschieden wird (§ 200) -/

/-- Wie es um den Zahlungsplan steht. -/
inductive Stand where
  /-- Der Schuldner hat keinen angeboten. `ohneEinkommen`: Er hat voraussichtlich kein oder nur geringfügig pfändbares Einkommen (§ 194 Abs 1 Satz 3). -/
  | keiner (ohneEinkommen : Wertung)
  /-- Darüber ist noch nicht entschieden. -/
  | anhaengig
  /-- Er ist bestätigt. -/
  | bestaetigt (rechtskraeftig : Bool)
  /-- Er ist nicht angenommen oder nicht bestätigt. `zulaessig`: Er war zulässig. `vorschriften`: Die Verfahrensvorschriften sind beachtet worden. -/
  | gescheitert (zulaessig vorschriften : Wertung)
  /-- Kein Gläubiger hat eine Forderung angemeldet. -/
  | ohneAnmeldung
  deriving DecidableEq, Repr

/-- Was mit dem Antrag auf das Abschöpfungsverfahren geschieht. -/
inductive Schritt where
  /-- Das Gericht entscheidet darüber. -/
  | entscheiden
  /-- Es darf noch nicht entscheiden. -/
  | warten
  /-- Der Antrag gilt als nicht gestellt. -/
  | nichtGestellt
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 200 Abs 1 mit RS0114757 und 46 R 627/11p.
    * @key p200/abs1/satz1
    * @key p200/abs1/satz2 -/
def Stand.schritt : Stand → Schritt
  | .keiner .nein | .anhaengig | .bestaetigt false => .warten
  | .keiner _ => .offen
  | .bestaetigt true => .nichtGestellt
  | .ohneAnmeldung => .entscheiden
  | .gescheitert zulaessig vorschriften => match zulaessig.und vorschriften with
    | .ja => .entscheiden
    | .nein => .warten
    | .offen => .offen

/-- Erst muss ein zulässiger Zahlungsplan scheitern. Ist er bestätigt, braucht es das Abschöpfungsverfahren nicht mehr. -/
theorem io_abschoepfung_nach_zahlungsplan :
    (Stand.gescheitert .ja .ja).schritt = .entscheiden ∧ (Stand.gescheitert .nein .ja).schritt = .warten ∧ (Stand.gescheitert .ja .nein).schritt = .warten ∧ (Stand.gescheitert .offen .ja).schritt = .offen ∧ Stand.anhaengig.schritt = .warten ∧ (Stand.bestaetigt false).schritt = .warten ∧ (Stand.bestaetigt true).schritt = .nichtGestellt ∧ Stand.ohneAnmeldung.schritt = .entscheiden ∧ (Stand.keiner .nein).schritt = .warten ∧ (Stand.keiner .ja).schritt = .offen ∧ (Stand.keiner .offen).schritt = .offen := by
  decide

/-- RS0115313: Kann ein ordnungsgemäß Geladener das nach der Tagsatzung noch bringen? `vorgebracht`: Er hat den Grund schon in der Tagsatzung genannt. Dann kann das Gericht für Belege noch eine Frist geben. -/
def nachreichen (geladen vorgebracht : Bool) : Ausgang :=
  if vorgebracht then .besteht else if geladen then .ausgeschlossen else .offen

/-- Wer in der Tagsatzung schweigt, kann ein Hindernis nicht nachträglich geltend machen. Mit der Rechtskraft der Einleitung, hier am 15. Juli 2027, ist das Insolvenzverfahren aufgehoben; der Schuldner verfügt wieder, aber nur eingeschränkt.
    * @key p200/abs4/satz1
    * @key p200/abs4/satz3
    * @nicht-modelliert p200/abs2/satz1: Ladung und Bekanntmachung der Tagsatzung.
    * @nicht-modelliert p200/abs2/satz3: Verbindung mit der Tagsatzung über den Zahlungsplan.
    * @nicht-modelliert p200/abs3: Bekanntmachung und Zustellung des Beschlusses.
    * @nicht-modelliert p200/abs4/satz2: Anmerkung in der Insolvenzdatei. -/
theorem io_abschoepfung_tagsatzung :
    nachreichen true false = .ausgeschlossen ∧ nachreichen true true = .besteht ∧ nachreichen false false = .offen ∧
    AufhebungWirkungen.verfuegung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 14⟩ true = .nochNicht ∧ AufhebungWirkungen.verfuegung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 15⟩ true = .eingeschraenkt := by
  decide

/-! ## Hindernisse (§ 201) -/

/-- Weshalb der Schuldner verurteilt wurde. -/
inductive Delikt where
  /-- Betrügerische Krida (§ 156 StGB). -/
  | betruegerischeKrida
  /-- Begünstigung eines Gläubigers (§ 158 StGB). -/
  | beguenstigung
  /-- Vollstreckungsvereitelung (§ 162 StGB). -/
  | vollstreckungsvereitelung
  /-- Falsches Vermögensverzeichnis (§ 292a StGB). -/
  | falschesVerzeichnis
  /-- Eine andere Straftat, etwa Diebstahl. -/
  | andere
  deriving DecidableEq, Repr

/-- Eine Verurteilung, wie sie sich aus dem Strafregister ergibt. -/
structure Verurteilung where
  /-- Die Straftat. -/
  delikt : Delikt
  /-- Das Urteil ist rechtskräftig. -/
  rechtskraeftig : Bool
  /-- Sie ist getilgt. Andere Verurteilungen können die Tilgung hinausschieben. -/
  getilgt : Bool
  /-- Sie unterliegt der beschränkten Auskunft aus dem Strafregister. -/
  beschraenkt : Bool
  deriving DecidableEq, Repr

/-- § 201 Abs 1 Z 1, ebenso § 211 Abs 1 Z 1 und § 216: Schadet diese Verurteilung?
    * @key p201/abs1/z1 -/
def Verurteilung.schadet (v : Verurteilung) : Bool := v.delikt ≠ .andere && v.rechtskraeftig && !v.getilgt && !v.beschraenkt

/-- Es schadet nur eine der vier Straftaten, und nur, solange sie im Strafregister voll aufscheint. -/
theorem io_abschoepfung_verurteilung :
    let v : Verurteilung := ⟨.betruegerischeKrida, true, false, false⟩
    v.schadet = true ∧ ({ v with delikt := .beguenstigung }).schadet = true ∧ ({ v with delikt := .vollstreckungsvereitelung }).schadet = true ∧ ({ v with delikt := .falschesVerzeichnis }).schadet = true ∧ ({ v with delikt := .andere }).schadet = false ∧ ({ v with rechtskraeftig := false }).schadet = false ∧ ({ v with getilgt := true }).schadet = false ∧ ({ v with beschraenkt := true }).schadet = false := by
  decide

/-- Wie der Schuldner arbeitet (§ 201 Abs 1 Z 2a, § 210 Abs 1 Z 1). -/
inductive Erwerb where
  /-- Er arbeitet. `angemessen`: Die Arbeit entspricht dem, was von ihm zu erwarten ist. -/
  | arbeitet (angemessen : Wertung)
  /-- Er ist ohne Beschäftigung. `bemueht`: Er sucht Arbeit. `abgelehnt`: Er hat eine zumutbare Tätigkeit abgelehnt. -/
  | ohne (bemueht abgelehnt : Wertung)
  deriving DecidableEq, Repr

/-- Verletzt er damit seine Pflicht? -/
def Erwerb.verletzt : Erwerb → Wertung
  | .arbeitet angemessen => angemessen.nicht
  | .ohne bemueht abgelehnt => bemueht.nicht.oder abgelehnt

/-- Tage, von denen aus gerechnet wird. -/
structure Tage where
  /-- Eröffnung des Insolvenzverfahrens. -/
  eroeffnung : Datum
  /-- Antrag auf Durchführung des Abschöpfungsverfahrens, eingelangt bei Gericht. -/
  antrag : Datum
  deriving DecidableEq, Repr

/-- Was ein Gläubiger gegen die Einleitung vorbringt. `schuld`: Vorsatz oder grobe Fahrlässigkeit. -/
inductive Hindernis where
  /-- Verurteilungen (Abs 1 Z 1). -/
  | verurteilt (l : List Verurteilung)
  /-- Der Schuldner hat im Insolvenzverfahren Auskunfts- oder Mitwirkungspflichten verletzt, etwa Vermögen verschwiegen (Z 2). Später richtigstellen hilft nicht. -/
  | pflichten (verletzt schuld : Wertung)
  /-- Er hat während des Insolvenzverfahrens nicht angemessen gearbeitet oder gesucht (Z 2a). -/
  | erwerb (e : Erwerb)
  /-- Er war Organ einer Gesellschaft und hat in deren Insolvenz Pflichten verletzt (Z 2b). `bis`: Ende der Funktion; `none`, wenn er sie noch hat. -/
  | organ (bis : Option Datum) (verletzt schuld : Wertung)
  /-- Er hat an diesem Tag unverhältnismäßige Schulden gemacht oder Vermögen verschleudert (Z 3; Abs 2 Z 2). `geschmaelert`: Dadurch bekommen die Gläubiger weniger. -/
  | verschwendet (tag : Datum) (geschmaelert schuld : Wertung)
  /-- Er hat schriftlich falsche oder unvollständige Angaben über seine Lage gemacht, um die Leistung zu bekommen (Z 4). `glaeubigerWirkteMit`: Der Gläubiger hat vorsätzlich mitgewirkt. -/
  | falscheAngaben (schuld glaeubigerWirkteMit : Wertung)
  /-- Dem Zahlungsplan wurde die Bestätigung wegen einer Sonderabsprache versagt (Z 5; § 195 Z 3). -/
  | sonderabsprache
  /-- An diesem Tag wurde schon einmal ein Abschöpfungsverfahren eingeleitet (Z 6). -/
  | frueher (eingeleitet : Datum) (ende : FrueheresEnde)
  /-- Die offenkundige Zahlungsunfähigkeit wurde an diesem Tag bekannt gemacht (Abs 2 Z 1, Abs 3). `eigenerAntrag`: Tag, an dem der Schuldner selbst die Eröffnung beantragt hat. `unternehmen`: Er betrieb beim Vollzug davor ein Unternehmen. `massnahme`: Tag, an dem er etwas gegen die Zahlungsunfähigkeit oder zur Vorbereitung des Verfahrens unternommen hat. `neueSchulden`: Er hat bis zur Eröffnung neue Schulden gemacht, die er bei Fälligkeit nicht zahlen kann. -/
  | offenkundig (bekannt : Datum) (eigenerAntrag : Option Datum) (unternehmen : Wertung) (massnahme : Option Datum) (neueSchulden : Wertung)
  deriving DecidableEq, Repr

/-- § 201 Abs 2 Z 1: Letzter der 30 Tage für den Antrag bei Gericht, am freien Tag verschoben. -/
def dreissigTage (bekannt : Datum) : Nat := tagesfristEnde (argKalender .offen) bekannt.toTag 30

/-- § 201 Abs 1 bis 3 mit § 279 Abs 3: Liegt das Hindernis bei diesem Plan vor?
    * @key p201/abs1
    * @key p201/abs1/z2
    * @key p201/abs1/z2a
    * @key p201/abs1/z2b
    * @key p201/abs1/z3
    * @key p201/abs1/z4
    * @key p201/abs1/z5
    * @key p201/abs1/z6
    * @key p201/abs2
    * @key p201/abs2/z1
    * @key p201/abs2/z2
    * @key p201/abs3 -/
def Hindernis.liegtVor (p : Plan) (t : Tage) : Hindernis → Wertung
  | .verurteilt l => Wertung.ofBool (l.any Verurteilung.schadet)
  | .pflichten verletzt schuld => verletzt.und schuld
  | .erwerb e => e.verletzt
  | .organ bis verletzt schuld => (Wertung.ofBool (bis.all fun b => Datum.le t.eroeffnung (b.plusJahre 5))).und (verletzt.und schuld)
  | .verschwendet tag geschmaelert schuld =>
    (Wertung.ofBool (Datum.le tag t.antrag && Datum.le t.antrag (tag.plusJahre (if p = .tilgungsplan then 5 else 3)))).und (geschmaelert.und schuld)
  | .falscheAngaben schuld glaeubigerWirkteMit => schuld.und glaeubigerWirkteMit.nicht
  | .sonderabsprache => .ja
  | .frueher eingeleitet ende => if Datum.lt t.antrag eingeleitet then .offen else (Wertung.ofBool (Datum.lt t.antrag (eingeleitet.plusJahre 20))).und ende.zaehlt
  | .offenkundig bekannt eigenerAntrag unternehmen massnahme neueSchulden =>
    let beantragt := Wertung.ofBool (eigenerAntrag.any fun x => x.toTag ≤ dreissigTage bekannt)
    let ergriffen : Wertung := match massnahme with
      | none => .nein
      | some x => if x.toTag ≤ bekannt.toTag + 30 then .ja else if x.toTag ≤ dreissigTage bekannt then .offen else .nein
    if p = .tilgungsplan then beantragt.nicht.und (unternehmen.nicht.und (ergriffen.und neueSchulden.nicht)).nicht else .nein

/-- Eröffnet am 1. März 2027, Antrag am selben Tag. -/
def tage : Tage := ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 1⟩⟩

/-- Verschwiegenes Vermögen schadet bei Vorsatz und grober Fahrlässigkeit. Wer arbeitslos ist und sucht, hat nichts zu befürchten. Als früherer Geschäftsführer zählen die fünf Jahre vor der Eröffnung. -/
theorem io_abschoepfung_pflichten :
    let h := Hindernis.liegtVor .abschoepfungsplan tage
    h (.pflichten .ja .ja) = .ja ∧ h (.pflichten .ja .nein) = .nein ∧ h (.pflichten .nein .ja) = .nein ∧ h (.erwerb (.arbeitet .ja)) = .nein ∧ h (.erwerb (.arbeitet .nein)) = .ja ∧ h (.erwerb (.ohne .ja .nein)) = .nein ∧ h (.erwerb (.ohne .nein .nein)) = .ja ∧ h (.erwerb (.ohne .ja .ja)) = .ja ∧
    h (.organ none .ja .ja) = .ja ∧ h (.organ (some ⟨2022, 3, 1⟩) .ja .ja) = .ja ∧ h (.organ (some ⟨2022, 2, 28⟩) .ja .ja) = .nein ∧ h (.organ none .ja .nein) = .nein ∧ h (.organ none .nein .ja) = .nein ∧
    h (.falscheAngaben .ja .nein) = .ja ∧ h (.falscheAngaben .ja .ja) = .nein ∧ h (.falscheAngaben .nein .nein) = .nein ∧ h .sonderabsprache = .ja ∧ h (.verurteilt [⟨.andere, true, false, false⟩, ⟨.falschesVerzeichnis, true, false, false⟩]) = .ja ∧ h (.verurteilt [⟨.andere, true, false, false⟩]) = .nein ∧ h (.verurteilt []) = .nein := by
  decide

/-- Luxuskauf am 1. März 2024: Beim Abschöpfungsplan zählt er noch genau bis zum Antrag am 1. März 2027. Beim Tilgungsplan zählen fünf Jahre. Ein Kauf am Tag nach dem Antrag zählt nicht. -/
theorem io_abschoepfung_verschwendung :
    let a := Hindernis.liegtVor .abschoepfungsplan tage
    let t := Hindernis.liegtVor .tilgungsplan tage
    a (.verschwendet ⟨2024, 3, 1⟩ .ja .ja) = .ja ∧ a (.verschwendet ⟨2024, 2, 29⟩ .ja .ja) = .nein ∧ t (.verschwendet ⟨2024, 2, 29⟩ .ja .ja) = .ja ∧ t (.verschwendet ⟨2022, 3, 1⟩ .ja .ja) = .ja ∧ t (.verschwendet ⟨2022, 2, 28⟩ .ja .ja) = .nein ∧ a (.verschwendet ⟨2026, 1, 1⟩ .nein .ja) = .nein ∧ a (.verschwendet ⟨2026, 1, 1⟩ .ja .nein) = .nein ∧ a (.verschwendet ⟨2026, 1, 1⟩ .ja .offen) = .offen ∧ a (.verschwendet ⟨2027, 3, 1⟩ .ja .ja) = .ja ∧ a (.verschwendet ⟨2027, 3, 2⟩ .ja .ja) = .nein ∧ t (.verschwendet ⟨2027, 3, 2⟩ .ja .ja) = .nein := by
  decide

/-- Bekannt gemacht am 28. Jänner 2027: Der 30. Tag ist ein Samstag, also ist für den Antrag bis Montag, 1. März, Zeit. Wer kein Unternehmen hat, dem genügt eine Beratung in dieser Zeit, wenn er keine neuen Schulden macht; ob sie noch am Montag genügt, ist nicht geklärt. Beim Abschöpfungsplan spielt das alles keine Rolle. -/
theorem io_abschoepfung_dreissig_tage :
    let h := Hindernis.liegtVor .tilgungsplan tage
    let b : Datum := ⟨2027, 1, 28⟩
    h (.offenkundig b (some ⟨2027, 3, 1⟩) .ja none .nein) = .nein ∧ h (.offenkundig b (some ⟨2027, 3, 2⟩) .ja none .nein) = .ja ∧ h (.offenkundig ⟨2027, 1, 18⟩ (some ⟨2027, 2, 17⟩) .ja none .nein) = .nein ∧ h (.offenkundig ⟨2027, 1, 18⟩ (some ⟨2027, 2, 18⟩) .ja none .nein) = .ja ∧ h (.offenkundig b none .ja (some ⟨2027, 2, 5⟩) .nein) = .ja ∧ h (.offenkundig b none .nein (some ⟨2027, 2, 27⟩) .nein) = .nein ∧ h (.offenkundig b none .nein (some ⟨2027, 3, 1⟩) .nein) = .offen ∧ h (.offenkundig b none .nein (some ⟨2027, 3, 2⟩) .nein) = .ja ∧ h (.offenkundig ⟨2027, 1, 18⟩ none .nein (some ⟨2027, 2, 17⟩) .nein) = .nein ∧ h (.offenkundig ⟨2027, 1, 18⟩ none .nein (some ⟨2027, 2, 18⟩) .nein) = .ja ∧ h (.offenkundig b none .nein (some ⟨2027, 2, 5⟩) .ja) = .ja ∧ h (.offenkundig b none .nein none .nein) = .ja ∧ h (.offenkundig b none .offen (some ⟨2027, 2, 5⟩) .nein) = .offen ∧
    Hindernis.liegtVor .abschoepfungsplan tage (.offenkundig b none .ja none .ja) = .nein := by
  decide +kernel

/-- Eingeleitet am 1. März 2007, neuer Antrag am 1. März 2027: Die zwanzig Jahre sind vorbei, einen Tag früher noch nicht. Beim Zahlungsplan sind es zehn. Endete das alte Verfahren ohne Restschuldbefreiung, weil die frühere Quote nicht erreicht war, gibt es keine Sperre. -/
theorem abschoepfung_sperre_laenger_als_zahlungsplan_sperre :
    let h := Hindernis.liegtVor .abschoepfungsplan tage
    h (.frueher ⟨2007, 3, 1⟩ .restschuldbefreiung) = .nein ∧ h (.frueher ⟨2007, 3, 2⟩ .restschuldbefreiung) = .ja ∧ h (.frueher ⟨2015, 3, 1⟩ .eingestellt) = .ja ∧ h (.frueher ⟨2015, 3, 1⟩ .ohneBefreiung) = .nein ∧ h (.frueher ⟨2025, 3, 1⟩ .laeuft) = .offen ∧ h (.frueher ⟨2027, 3, 1⟩ .eingestellt) = .ja ∧ h (.frueher ⟨2027, 3, 2⟩ .eingestellt) = .offen ∧
    Schuldenregulierung.inZehnJahren (some (⟨2015, 3, 1⟩, .restschuldbefreiung)) ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide

/-- § 200 Abs 2 Satz 2: Muss das Gericht in der Tagsatzung von sich aus über dieses Hindernis berichten?
    * @key p200/abs2/satz2 -/
def Hindernis.berichtet : Hindernis → Bool
  | .verurteilt _ | .sonderabsprache | .frueher _ _ => true
  | _ => false

/-! ## Einleitung (§ 201 Abs 4, § 202) -/

/-- Ein Hindernis, das jemand geltend macht. -/
structure Einwand where
  /-- Worum es geht. -/
  hindernis : Hindernis
  /-- Ein Insolvenzgläubiger beantragt deshalb die Abweisung. -/
  vonInsolvenzglaeubiger : Bool
  /-- Er hat es glaubhaft gemacht. -/
  glaubhaft : Wertung
  deriving DecidableEq, Repr

/-- § 201 Abs 4 mit 13 R 205/05b: Führt der Einwand zur Abweisung? Das Gericht prüft nach der Bescheinigung selbst, ob das Hindernis vorliegt.
    * @key p201/abs4/satz1
    * @key p201/abs4/satz2 -/
def Einwand.greift (p : Plan) (t : Tage) (e : Einwand) : Wertung :=
  if e.vonInsolvenzglaeubiger then e.glaubhaft.und (e.hindernis.liegtVor p t) else .nein

/-- Was das Gericht über den Antrag entscheidet. -/
inductive Entscheidung where
  /-- Es leitet das Abschöpfungsverfahren ein. -/
  | eingeleitet
  /-- Es weist den Antrag wegen eines Hindernisses ab. -/
  | abgewiesen
  /-- Es leitet nicht ein, weil die Kosten voraussichtlich nicht gedeckt sind. -/
  | kostenNichtGedeckt
  /-- Diesen Plan gibt es für den Schuldner nicht (§ 283 Abs 9). -/
  | planNichtMoeglich
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 202 Abs 1 mit § 201: Entscheidung über einen Plan. `kostenGedeckt`: Was der Treuhänder bekommen wird, deckt voraussichtlich die Kosten; das prüft das Gericht selbst. `none`: Der Antrag langte vor dem 17. Juli 2021 ein.
    * @key p202/abs1 -/
def entscheide (verbraucher : Bool) (t : Tage) (p : Plan) (einwaende : List Einwand) (kostenGedeckt : Wertung) : Option Entscheidung :=
  if Datum.lt t.antrag ⟨2021, 7, 17⟩ then none
  else some (if p ∉ offenePlaene verbraucher t.antrag then .planNichtMoeglich
    else match einwaende.foldr (fun e w => (e.greift p t).oder w) .nein, kostenGedeckt with
      | .ja, _ => .abgewiesen
      | .nein, .ja => .eingeleitet
      | .nein, .nein => .kostenNichtGedeckt
      | _, _ => .offen)

/-- Vor zwölf Jahren gab es schon ein Verfahren: Abgewiesen wird nur, wenn ein Insolvenzgläubiger das beantragt und glaubhaft macht. -/
theorem io_abschoepfung_einleitung :
    let e := entscheide true tage .abschoepfungsplan
    let h : Einwand := ⟨.frueher ⟨2015, 3, 1⟩ .restschuldbefreiung, true, .ja⟩
    e [] .ja = some .eingeleitet ∧ e [h] .ja = some .abgewiesen ∧ e [{ h with vonInsolvenzglaeubiger := false }] .ja = some .eingeleitet ∧ e [{ h with glaubhaft := .nein }] .ja = some .eingeleitet ∧ e [{ h with glaubhaft := .offen }] .ja = some .offen ∧ e [{ h with glaubhaft := .nein }, h] .ja = some .abgewiesen ∧ e [] .nein = some .kostenNichtGedeckt ∧ e [] .offen = some .offen ∧ e [h] .nein = some .abgewiesen ∧
    entscheide true tage .tilgungsplan [] .ja = some .planNichtMoeglich ∧ entscheide false tage .tilgungsplan [] .ja = some .eingeleitet ∧ entscheide true ⟨⟨2021, 6, 1⟩, ⟨2021, 7, 16⟩⟩ .abschoepfungsplan [] .ja = none ∧ entscheide true ⟨⟨2021, 6, 1⟩, ⟨2021, 7, 17⟩⟩ .abschoepfungsplan [] .ja = some .eingeleitet ∧
    [Hindernis.verurteilt [], .sonderabsprache, .frueher ⟨2015, 3, 1⟩ .eingestellt, .pflichten .ja .ja].map Hindernis.berichtet = [true, true, true, false] := by
  decide

/-- Wer nie einen Antrag eines Insolvenzgläubigers gegen sich hat, wird nicht abgewiesen, welche Hindernisse es auch gibt. -/
theorem ohne_glaeubigerantrag_keine_abweisung (b : Bool) (t : Tage) (p : Plan) (l : List Einwand) (k : Wertung) (h : ∀ e ∈ l, e.vonInsolvenzglaeubiger = false) :
    entscheide b t p l k ≠ some .abgewiesen := by
  have hf : l.foldr (fun e w => (e.greift p t).oder w) .nein = .nein := by
    induction l with
    | nil => rfl
    | cons a l ih =>
      have ha : a.greift p t = .nein := by simp [Einwand.greift, h a (by simp)]
      rw [List.foldr_cons, ih fun e he => h e (by simp [he]), ha]; rfl
  unfold entscheide
  rw [hf]
  split
  · simp
  · split
    · simp
    · cases k <;> simp

/-- Der Schuldner nennt mehrere Pläne der Reihe nach, etwa zuerst den Tilgungsplan und für den Fall, dass er scheitert, den Abschöpfungsplan (ErläutRV 950 BlgNR XXVII. GP). Welcher wird eingeleitet, und wie endet es sonst? -/
def entscheideDerReihe (verbraucher : Bool) (t : Tage) (einwaende : List Einwand) (kostenGedeckt : Plan → Wertung) : List Plan → Option (Plan × Entscheidung)
  | [] => none
  | p :: rest => match entscheide verbraucher t p einwaende (kostenGedeckt p) with
    | none => none
    | some .eingeleitet => some (p, .eingeleitet)
    | some .offen => some (p, .offen)
    | some e => if rest = [] then some (p, e) else entscheideDerReihe verbraucher t einwaende kostenGedeckt rest

/-- Eine Unternehmerin hat vor vier Jahren Vermögen verschleudert: Der Tilgungsplan scheitert, der Abschöpfungsplan geht. Hat sie nur den Tilgungsplan beantragt, ist sie abgewiesen. -/
theorem io_abschoepfung_zweiter_plan :
    let h : Einwand := ⟨.verschwendet ⟨2023, 3, 1⟩ .ja .ja, true, .ja⟩
    let d := fun l => entscheideDerReihe false tage l (fun _ => .ja)
    d [h] [.tilgungsplan, .abschoepfungsplan] = some (.abschoepfungsplan, .eingeleitet) ∧ d [h] [.tilgungsplan] = some (.tilgungsplan, .abgewiesen) ∧ d [] [.tilgungsplan, .abschoepfungsplan] = some (.tilgungsplan, .eingeleitet) ∧ d [{ h with glaubhaft := .offen }] [.tilgungsplan, .abschoepfungsplan] = some (.tilgungsplan, .offen) ∧ d [] [] = none ∧
    entscheideDerReihe true tage [] (fun p => Wertung.ofBool (p = .tilgungsplan)) [.abschoepfungsplan, .tilgungsplan] = some (.tilgungsplan, .planNichtMoeglich) ∧
    entscheideDerReihe true tage [] (fun _ => .ja) [.tilgungsplan, .abschoepfungsplan] = some (.abschoepfungsplan, .eingeleitet) ∧ entscheideDerReihe true ⟨⟨2021, 6, 1⟩, ⟨2021, 7, 16⟩⟩ [] (fun _ => .ja) [.abschoepfungsplan] = none := by
  decide

/-- Was der Schuldner bei der Einleitung verdient. -/
inductive Bezug where
  /-- Nichts, einen unpfändbaren Bezug oder einen, der den Freibetrag nicht übersteigt. -/
  | nichtsPfaendbares
  /-- Einen Bezug mit pfändbarem Teil. -/
  | pfaendbar
  deriving DecidableEq, Repr

/-- § 202 Abs 2 Satz 2: Muss das Gericht dem Schuldner Berichte über seine Arbeitssuche auftragen? `kannVerletzung`: Dass er nichts Pfändbares hat, kann daran liegen, dass er sich nicht genug um Arbeit bemüht.
    * @key p202/abs2/satz2 -/
def berichtspflicht (b : Bezug) (kannVerletzung : Wertung) : Wertung :=
  match b with
  | .nichtsPfaendbares => kannVerletzung
  | .pfaendbar => .nein

/-- Bei einer Mindestpensionistin gibt es nichts zu berichten, bei einem Arbeitslosen mit 40 schon. -/
theorem io_abschoepfung_berichte : berichtspflicht .nichtsPfaendbares .ja = .ja ∧ berichtspflicht .nichtsPfaendbares .nein = .nein ∧ berichtspflicht .pfaendbar .ja = .nein := by
  decide

/-- Wer Treuhänder werden soll. -/
inductive Kandidat where
  /-- Ein bevorrechteter Gläubigerschutzverband. -/
  | glaeubigerschutzverband
  /-- Ein Rechtspfleger desselben Gerichts. -/
  | rechtspflegerDesGerichts
  /-- Jemand anderer. `geeignet`: verlässlich und unabhängig. -/
  | andere (geeignet : Wertung)
  deriving DecidableEq, Repr

/-- § 202 Abs 2 und 3 mit 46 R 499/06g: Kann das Gericht ihn bestellen?
    * @key p202/abs2/satz1
    * @key p202/abs3 -/
def Kandidat.bestellbar : Kandidat → Ausgang
  | .glaeubigerschutzverband | .andere .ja => .besteht
  | .rechtspflegerDesGerichts | .andere .nein => .ausgeschlossen
  | .andere .offen => .offen

/-- Meist wird es ein Gläubigerschutzverband. -/
theorem io_abschoepfung_treuhaender : Kandidat.glaeubigerschutzverband.bestellbar = .besteht ∧ Kandidat.rechtspflegerDesGerichts.bestellbar = .ausgeschlossen ∧ (Kandidat.andere .ja).bestellbar = .besteht ∧ (Kandidat.andere .nein).bestellbar = .ausgeschlossen ∧ (Kandidat.andere .offen).bestellbar = .offen := by
  decide

end AustrianLawLean.IO.Abschoepfung

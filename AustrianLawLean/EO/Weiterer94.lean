import AustrianLawLean.EO.Pfandrecht88

/-!
# Weitere Pfändung, Einschränkung und Liegenschaftsanteile (§§ 94 bis 96 EO)

Das Modul schließt die Erste Abteilung (Zwangsweise Pfandrechtsbegründung) ab: die Pfändung desselben Superädifikats zu Gunsten eines weiteren Gläubigers durch Anmerkung auf dem schon errichteten Protokoll (§ 94); die Aufhebung oder Einschränkung eines zwangsweise begründeten Pfandrechts auf Antrag des Verpflichteten, wenn der Gläubiger eine größere Sicherheit erlangt hat, als für die Anlegung von Mündelgeld nötig ist (§ 95); und die Anwendung der Bestimmungen über Liegenschaften auf Liegenschaftsanteile und Baurechte (§ 96). Die Bezeichnung der Forderung im Sinn des § 91 kommt aus `EO.Pfandrecht88.pfaendung91`, die Gegenstände aus `EO.Zwangsverwaltung97`. Die Vorschriften über die Anlegung von Mündelgeld (§§ 215 ff ABGB) sind nicht modelliert; ob sie erfüllt sind, ist eine Wertung.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 94 (`NOR40233601`), § 95 (`NOR40233602`), § 96 (`NOR40233603`).

Zitate:
* **§ 94 EO:**
  * § 94 Satz 1: „Eine später zu Gunsten anderer vollstreckbarer Forderungen bewilligte Pfändung desselben Superädifikats ist, solange die Richtigkeit und Vollständigkeit der ersten pfandweisen Beschreibung unbestritten ist, durch Anmerkung auf dem bereits errichteten Protokoll zu vollziehen.“
  * § 94 Satz 2: „In der Anmerkung ist der Gläubiger zu benennen, auf dessen Antrag die weitere Pfändung stattfindet, und es ist dessen vollstreckbare Forderung im Sinn des § 91 zu bezeichnen.“
* **§ 95 EO:**
  * § 95 Abs 1 Satz 1: „Hat der betreibende Gläubiger durch die zwangsweise Pfandrechtsbegründung allein oder in Verbindung mit anderen, von ihm schon früher für die vollstreckbare Forderung erworbenen Pfandrechten an Liegenschaften oder Superädifikaten eine größere Sicherheit erlangt, als das Gesetz für die Anlegung von Mündelgeld erfordert, so kann auf Antrag des Verpflichteten vom Exekutionsgericht die Aufhebung des zwangsweise begründeten Pfandrechts oder dessen Einschränkung, insbesondere auch die Einschränkung des für die vollstreckbare Forderung auf mehreren Liegenschaften oder Superädifikaten haftenden Pfandrechtes auf eine oder einzelne dieser Liegenschaften oder Superädifikate angeordnet werden, sofern die übrigbleibende Sicherheit den Vorschriften über die Anlegung von Mündelgeldern noch entspricht.“
  * § 95 Abs 1 Satz 2: „Bei dieser Einschränkung bleiben jedenfalls ursprünglich vertragsmäßige Pfandrechte aufrecht.“
  * § 95 Abs 2: „Der Verpflichtete hat die seinen Antrag begründenden Umstände zu beweisen.“
  * § 95 Abs 3: „Der Beschluss darf erst nach Eintritt der Rechtskraft in Vollzug gesetzt werden.“
* **§ 96 EO:**
  * § 96: „Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die zwangsweise Pfandrechtsbegründung von Liegenschaften auch auf einzelne Liegenschaftsanteile und Baurechte anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 94 (5 Treffer), § 95 (0 Treffer), § 96 (7 Treffer), alle gelesen; 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Zwei Rechtssätze zu ‚§ 96 EO‘ betreffen nach ihrem Inhalt die heutige Einschränkung nach § 95 (frühere Gliederung; aus dem Inhalt gefolgert, die Fassungsgeschichte ist nicht gelesen). Rechtssätze im Wortlaut:
* § 94, LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000044** (`ECLI:AT:LG00309:2004:RES0000044`, 13R207/04w; 2004-09-01): »Eine zwangsweise Pfandrechtsbegründung darf bei einem Veräußerungs- und Belastungsverbot, bei einer Gütergemeinschaft und bei einer fideikommissarischen Substitution grundsätzlich nicht bewilligt werden. Die vom Eigentümer übernommene Verpflichtung, eine Liegenschaft einem Dritten zu übergeben oder zu hinterlassen, wird in ihren Wirkungen von der Rechtsprechung ähnlich wie eine fideikommissarische Substitution behandelt. Sie wirkt, wenn es sich bei den Verbotsberechtigten um einen Personenkreis im Sinne des § 364 c ABGB handelt, zumindest als Veräußerungsverbot gegenüber jedem Dritten.« Einordnung: Sachlich zu § 88 (Hindernis der Bewilligung); gerechnet in `Pfandrecht88.hindernis88` und dort als Spannung geführt. Der zweite und der dritte Satz (Übergabe- oder Hinterlassungspflicht) sind nicht modelliert.
* § 94, OGH **RS0002736** (`ECLI:AT:OGH0002:1983:RS0002736`, 3Ob55/83; 1983-04-13): »Ob die Behörde, die zur Anweisung der Gehaltsbezüge des Verpflichteten berufen ist, nach dem jeweiligen Stand der Neuordnung des Besoldungsverfahrens des Bundes im Antrag richtig bezeichnet ist, ist bei der Exekutionsbewilligung nicht nachzuprüfen und kann nicht zum Anlaß genommen werden, die Exekutionsbewilligung zu verweigern, wenn namentlich die Stelle ohnehin an einem Ort gelegen ist und daher mit der Zumittlung an die richtige Dienststelle zu rechnen ist.« Einordnung: Exekution auf Gehaltsbezüge; nicht einschlägig.
* § 94, OGH **RS0005759** (`ECLI:AT:OGH0002:1959:RS0005759`, 2Ob594/59; 1959-11-18): »Schadenersatz wegen einstweiliger Verfügung durch ein Verbot an den Hauseigentümer, über eine bestimmte Wohnung zu verfügen, wenn sich herausstellt, daß kein Bestandvertrag vorliegt.« Einordnung: Schadenersatz nach einer einstweiligen Verfügung; nicht einschlägig.
* § 94, OGH **RS0004171** (`ECLI:AT:OGH0002:1955:RS0004171`, 1Ob818/54; 1955-01-12): »Die Zustellung an den inländischen Anwalt des Drittschuldners ist abgesehen von der Frage, ob sie gegen seinen Willen überhaupt möglich ist, unzulässig.« Einordnung: Zustellung an den Drittschuldner; nicht einschlägig.
* § 94, OGH **RS0004183** (`ECLI:AT:OGH0002:1927:RS0004183`, 2Ob819/27; 1927-08-12): »Erlassung von Zahlungsverboten, die im Auslande zuzustellen sind.« Einordnung: Zahlungsverbote bei der Forderungsexekution; nicht einschlägig.
* § 96, OGH **RS0001043** (`ECLI:AT:OGH0002:1951:RS0001043`, 2Ob191/51; 1Ob597/51; 3Ob459/56; 3Ob111/89; 3Ob82/89; 3Ob164/93; 5Ob103/06t; 3Ob206/15p; 3Ob167/18g; 3Ob22/20m; 2020-04-08): »Auch bei der zwangsweisen Pfandrechtsbegründung ist das Exekutionsverfahren erst mit der Einstellung beendet.« Einordnung: Ende des Exekutionsverfahrens; nicht modelliert.
* § 96, OGH **RS0000676** (`ECLI:AT:OGH0002:1966:RS0000676`, 3Ob95/66; 1Ob510/84; 1Ob647/85; 3Ob2/93; 1Ob505/94; 1Ob219/98g; 1998-09-29): »Der Verpflichtete soll in der Verfügung über sein Vermögen nicht in einem größerem Maß gehindert werden, als es der Zweck der Exekution, nämlich die Befriedigung der vollstreckbaren Forderung notwendig macht (so schon RZ 1936,200).« Einordnung: Zweck der Einschränkung nach § 95; keine eigene Eingabe.
* § 96, OGH **RS0001675** (`ECLI:AT:OGH0002:1956:RS0001675`, 3Ob459/56; 3Ob703/51; 3Ob31/59; 1959-02-18): »Eine vollzogene zwangsweise Pfandrechtsbegründung kann nicht aufgeschoben werden.« Einordnung: Aufschiebung; nicht modelliert.
* § 96, OGH **RS0002740** (`ECLI:AT:OGH0002:1956:RS0002740`, 3Ob504/56; 1956-11-07): »Rekursrecht des Eigentümers einer für die vollstreckbare Forderung als Nebeneinlage simultan haftenden Liegenschaft gegen Beschluß auf zwangsweise Pfandrechtsbegründung.« Einordnung: Rekursrecht bei Simultanhaftung; nicht modelliert.
* § 96, OGH **RS0002732** (`ECLI:AT:OGH0002:1955:RS0002732`, 1Ob986/54; 1955-01-26): »Das Verfügungsrecht des Eigentümers besteht auch bei exekutiven Pfandrechten.« Einordnung: Verfügung des Eigentümers; nicht modelliert (auch unter § 92 verzeichnet, siehe `EO.Pfandrecht88`).
* § 96, OGH **RS0001408** (`ECLI:AT:OGH0002:1953:RS0001408`, 1Ob239/53; 1953-04-01): »Von einer Pupillarsicherheit kann auch dann gesprochen werden, wenn das Pfandobjekt keine ganze Liegenschaft, sondern ein Liegenschaftsanteil ist. Wenn daher die übrigen Voraussetzungen für die Einschränkung der Exekution gegeben sind, dann darf diese nicht unter Hinweis darauf abgelehnt werden, daß § 230 ABGB nur von ganzen Liegenschaften spricht.« Einordnung: Rechtssatz zur früheren Gliederung (nach dem Inhalt heute § 95). Er steht im Einklang mit dem Wortlaut: § 96 wendet die Bestimmungen über Liegenschaften auf Anteile an (`einschraenkung95_anteil`); ob die Sicherheit genügt, bleibt eine Wertung.
* § 96, OGH **RS0002744** (`ECLI:AT:OGH0002:1933:RS0002744`, 2Ob776/33; 1933-09-05): »Die Bestimmung des § 96 EO findet auf Pfandrechte an Forderungen keine Anwendung.« Einordnung: Rechtssatz zur früheren Gliederung (nach dem Inhalt heute § 95). Im Einklang mit dem Wortlaut: § 95 nennt nur Pfandrechte an Liegenschaften oder Superädifikaten; ein Pfandrecht an einer Forderung ist kein `Gegenstand97`.

## Spannungen

Keine Spannung mit Rechtsprechung: Zu § 95 ist nichts verzeichnet; die zwei Rechtssätze, die nach ihrem Inhalt § 95 betreffen, stehen im Einklang mit dem Wortlaut, und die übrigen sind nicht einschlägig oder nicht modelliert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bestrittene erste Beschreibung (§ 94):** Satz 1 gilt nur, ‚solange‘ die erste Beschreibung unbestritten ist; was danach gilt, sagt § 94 nicht (eine neue Beschreibung nach § 93 liegt nahe, ist aber nicht modelliert): ‚nicht geregelt‘.
* **Wer den Antrag stellt (§ 95 Abs 1):** ‚auf Antrag des Verpflichteten‘; ob das Gericht von Amts wegen oder auf Antrag eines anderen einschränken kann, sagt § 95 nicht: ‚nicht geregelt‘ (kein Umkehrschluss).
* **Beweis (§ 95 Abs 2):** Die Last liegt beim Verpflichteten; unbewiesene Umstände tragen den Antrag nicht. Das ist als Bedingung der Befugnis gerechnet (nicht bewiesen: ‚nicht geregelt‘, nicht `ausgeschlossen`), weil § 95 Abs 2 keine Abweisung anordnet.
* **Tag der Rechtskraft (§ 95 Abs 3):** ‚erst nach Eintritt der Rechtskraft‘; am Tag des Eintritts selbst ist die Uhrzeit keine Eingabe: `offen`.
* **‚Soweit das Gesetz nichts anderes bestimmt‘ (§ 96):** Ob eine andere Bestimmung vorgeht, ist eine Wertung.

## Befunde

* **Abgleich mit `EO.Pfandrecht88` (`fehlend94_wie_91`):** Eine Forderung ohne ziffernmäßig bestimmte Geldsumme ist in der Anmerkung nicht ‚im Sinn des § 91‘ bezeichnet; die weitere Pfändung ist dann nach § 91 Abs 2 ausgeschlossen.
* **Vertragsmäßige Pfandrechte (`einschraenkung95_beispiele`, `einschraenkung95_vertrag`):** Ein ursprünglich vertragsmäßiges Pfandrecht bleibt aufrecht, auch wenn seine Vollstreckbarkeit nach § 90 angemerkt ist und die übrigen Voraussetzungen der Einschränkung erfüllt sind.
* **Beweislast (`einschraenkung95_beweis`):** Ohne bewiesene Umstände besteht die Befugnis zur Einschränkung für keine Eingabe.
* **§ 96 und Baurecht (`wirkung96_baurecht`):** § 89 Abs 3 Satz 2 nennt das Baurecht nicht (`wirkung89` ‚nicht geregelt‘); über § 96 wirkt die Einverleibung am Baurecht gegen spätere Erwerber wie bei dem in § 89 Abs 3 Satz 2 genannten Anteil, wenn nichts anderes bestimmt ist. Bei der Zwangsverwaltung ist § 131 die Regel wie § 96; ob § 98 Abs 2 mit dem Wort ‚Liegenschaft‘ etwas anderes bestimmt, ist dort wie hier Eingabe (`Zwangsverwaltung97.wirkung98` über `Zwangsverwaltung97.liegenschaft131`): ohne andere Bestimmung wirkt die Anmerkung am Baurecht wie das Pfandrecht über § 96, bei offener Frage `offen` (`wirkung96_beispiel`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚jedenfalls … aufrecht‘ (§ 95 Abs 1 Satz 2) und ‚erst nach‘ (§ 95 Abs 3) = `ausgeschlossen` im Gegenfall; Norm schweigt = ‚nicht geregelt‘.
* Tage als `KalenderTag`; Beträge in Cent.

## Mutationstest

Nachlauf nach dem Review (20. Dezember 2026): Keine Definition geändert; `einschraenkung95_vertrag` ist seitdem ein Satz über Beispiele, die die Herkunft des Pfandrechts wirken lassen, und `wirkung96_baurecht` vergleicht das Baurecht über § 96 mit dem in § 89 Abs 3 Satz 2 genannten Anteil. Handmutanten gegen die neuen Sätze (Kopien unter `~/scratch/eo/tmp-Weiterer94/fix2/`): vertragsmäßiges Pfandrecht ‚nicht geregelt‘ oder wie ein zwangsweise begründetes, in `verweis96` bei ‚nicht anders bestimmt‘ ‚nicht geregelt‘: 3 Mutanten, alle getötet (`einschraenkung95_vertrag`, `einschraenkung95_beispiele`, `wirkung96_baurecht`, `wirkung96_beispiel`).

Erster Lauf (`tools/mutiere.py` mit `-j 1`): 14 Mutanten, 12 gültig, 11 getötet, 1 überlebt, 2 ungültig. Der Überlebende ist gleichwertig: vertauschte Glieder des Kleene-‚und‘ in `einschraenkung95` (kommutativ). `wirkung96_baurecht` und `wirkung96_beispiel` hatten keinen brechenden Werkzeug-Mutanten; Handmutanten in `verweis96` (Kopien unter `~/scratch/eo/tmp-Weiterer94/hand/`): ohne Baurecht, bei ‚nicht anders bestimmt‘ immer `besteht`, bei ‚anders bestimmt‘ der Ausgang der Liegenschaft, bei offener Frage immer `offen`: 4 Mutanten, alle getötet (`einschraenkung95_anteil`, `verweis96_beispiele`, `wirkung96_baurecht`, `wirkung96_beispiel`).

## Nicht modelliert

Nicht abgebildet sind die Vorschriften über die Anlegung von Mündelgeld (als Wertungen eingegeben), die Art der Einschränkung im Einzelnen (Aufhebung, Einschränkung, Einschränkung auf einzelne Objekte: alle gleich gerechnet), das Ende des Exekutionsverfahrens (RS0001043), die Aufschiebung (RS0001675), das Rekursrecht bei Simultanhaftung (RS0002740) und die Verfügung des Eigentümers (RS0002732).

Alle Stellen der §§ 94 bis 96 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94, 95, 96 EO | `fehlend94_wie_91`, `einschraenkung95_vertrag`, `einschraenkung95_beweis`, `wirkung96_baurecht`

namespace AustrianLawLean.EO.Weiterer94

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 spaetererErwerber97)
open AustrianLawLean.EO.Pfandrecht88 (pfaendung91 wirkung89)

/-! ## Weitere Pfändung desselben Superädifikats (§ 94) -/

/-- **§ 94 Satz 1:** Ist die später bewilligte Pfändung desselben Superädifikats durch Anmerkung auf dem schon errichteten Protokoll zu vollziehen? Gibt es eine erste pfandweise Beschreibung (Tatsache) und ist ihre Richtigkeit und Vollständigkeit unbestritten (Wertung): `besteht`. Ohne erste Beschreibung oder bei Bestreitung sagt Satz 1 nichts (siehe Wortlautfragen).
    * @key p94/t1/satz1 -/
def anmerkung94 (ersteBeschreibung : Bool) (unbestritten : Wertung) : Ausgang :=
  if ersteBeschreibung then folgeWenn unbestritten else .nichtGeregelt

/-- Eine Angabe der Anmerkung nach § 94 Satz 2. -/
inductive Angabe94 where
  /-- Der Gläubiger, auf dessen Antrag die weitere Pfändung stattfindet. -/
  | glaeubiger
  /-- Seine vollstreckbare Forderung im Sinn des § 91 (ziffernmäßig bestimmte Geldsumme). -/
  | forderung
  deriving DecidableEq, Repr

/-- **§ 94 Satz 2:** Die fehlenden Angaben der Anmerkung. Die Forderung ist ‚im Sinn des § 91‘ bezeichnet, wenn sie als ziffernmäßig bestimmte Geldsumme angegeben ist (`pfaendung91` nicht `ausgeschlossen`); eine Summe von null Cent ist kein Betrag (`none`).
    * @key p94/t1/satz2 -/
def fehlend94 (glaeubigerBenannt : Bool) (summe : Option Nat) : Option (List Angabe94) :=
  (pfaendung91 summe).map fun a =>
    (if glaeubigerBenannt then [] else [Angabe94.glaeubiger]) ++ (if a = .ausgeschlossen then [.forderung] else [])

/-! ## Einschränkung der Exekution (§ 95) -/

/-- Wer die Aufhebung oder Einschränkung beantragt (§ 95 Abs 1 Satz 1). -/
inductive Antrag95 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein anderer, oder kein Antrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- Woher das Pfandrecht ursprünglich stammt (§ 95 Abs 1 Satz 2). -/
inductive Pfandrecht95 where
  /-- Zwangsweise begründet (§§ 88 ff). -/
  | zwangsweise
  /-- Ursprünglich vertragsmäßig, auch wenn seine Vollstreckbarkeit nach § 90 angemerkt ist. -/
  | vertragsmaessig
  deriving DecidableEq, Repr

/-- **§ 95 Abs 1 und 2:** Kann das Exekutionsgericht die Aufhebung oder Einschränkung des Pfandrechts anordnen? Ein ursprünglich vertragsmäßiges Pfandrecht bleibt ‚jedenfalls‘ aufrecht: `ausgeschlossen` (Abs 1 Satz 2). Sonst ‚kann auf Antrag des Verpflichteten‘: Hat der Gläubiger eine größere Sicherheit erlangt, als für Mündelgeld nötig ist, entspricht die übrigbleibende Sicherheit noch den Vorschriften über Mündelgeld (beides Wertungen) und hat der Verpflichtete die Umstände bewiesen (Abs 2, Wertung): `besteht` (Kleene-‚und‘). Für einen anderen Antragsteller sagt § 95 nichts.
    * @key p95/abs1/satz1
    * @key p95/abs1/satz2
    * @key p95/abs2 -/
def einschraenkung95 (a : Antrag95) (p : Pfandrecht95) (groessereSicherheit restMuendelsicher bewiesen : Wertung) : Ausgang :=
  if p = .vertragsmaessig then .ausgeschlossen
  else if a = .anderer then .nichtGeregelt
  else folgeWenn (Wertung.und (Wertung.und groessereSicherheit restMuendelsicher) bewiesen)

/-- **§ 95 Abs 3:** Darf der Beschluss am Tag des Vollzugs in Vollzug gesetzt werden? ‚erst nach Eintritt der Rechtskraft‘: noch nicht rechtskräftig (`none`) oder vor dem Tag der Rechtskraft `ausgeschlossen`; am Tag selbst `offen`; danach ‚nicht geregelt‘.
    * @key p95/abs3 -/
def vollzug95 (rechtskraft : Option KalenderTag) (vollzug : KalenderTag) : Ausgang :=
  match rechtskraft with
  | none => .ausgeschlossen
  | some r =>
    if vollzug.val.toTag < r.val.toTag then .ausgeschlossen
    else if vollzug.val.toTag = r.val.toTag then .offen else .nichtGeregelt

/-! ## Liegenschaftsanteile und Baurechte (§ 96) -/

/-- **§ 96:** Der Ausgang einer Bestimmung über die zwangsweise Pfandrechtsbegründung an Liegenschaften (eingegeben als ihr Ausgang für eine Liegenschaft) für den Gegenstand. Für einen Anteil oder ein Baurecht gilt dieser Ausgang, ‚soweit das Gesetz nichts anderes bestimmt‘ (Wertung): bestimmt es nichts anderes, der Ausgang für die Liegenschaft; bestimmt es anderes, sagt § 96 nichts; offen: `offen`, außer § 96 sagte ohnehin nichts. Für Liegenschaft und Superädifikat sagt § 96 nichts.
    * @key p96/t1 -/
def verweis96 (andersBestimmt : Wertung) (fuerLiegenschaft : Ausgang) (g : Gegenstand97) : Ausgang :=
  match g with
  | .anteil _ | .baurecht =>
    match andersBestimmt with
    | .nein => fuerLiegenschaft
    | .ja => .nichtGeregelt
    | .offen => if fuerLiegenschaft = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- **§ 94:** Erste Beschreibung unbestritten: Anmerkung `besteht`; bestritten oder ohne erste Beschreibung: ‚nicht geregelt‘; offen `offen`. Satz 2: ohne benannten Gläubiger oder ohne bestimmte Summe fehlen diese Angaben. -/
theorem anmerkung94_beispiele :
    anmerkung94 true .ja = .besteht ∧ anmerkung94 true .nein = .nichtGeregelt ∧ anmerkung94 true .offen = .offen ∧
    anmerkung94 false .ja = .nichtGeregelt ∧
    fehlend94 true (some 100000) = some [] ∧ fehlend94 false (some 100000) = some [.glaeubiger] ∧
    fehlend94 true none = some [.forderung] ∧ fehlend94 false none = some [.glaeubiger, .forderung] ∧
    fehlend94 true (some 0) = none := by decide

/-- **Abgleich mit `EO.Pfandrecht88` (§ 94 Satz 2 und § 91 Abs 2, für alle Eingaben):** Die Forderung fehlt in der Anmerkung genau dann, wenn die Pfändung mangels ziffernmäßig bestimmter Summe nach § 91 Abs 2 ausgeschlossen ist. -/
theorem fehlend94_wie_91 (b : Bool) (summe : Option Nat) (l : List Angabe94) (h : fehlend94 b summe = some l) :
    (Angabe94.forderung ∈ l ↔ pfaendung91 summe = some .ausgeschlossen) := by
  cases summe with
  | none => cases b <;> simp [fehlend94, pfaendung91] at h <;> subst h <;> decide
  | some n =>
    cases n with
    | zero => simp [fehlend94, pfaendung91] at h
    | succ m => cases b <;> simp [fehlend94, pfaendung91] at h <;> subst h <;> simp [pfaendung91]

/-- **§ 95 Abs 1 und 2:** Antrag des Verpflichteten, größere Sicherheit, Rest mündelsicher, bewiesen: `besteht`; Rest nicht mündelsicher ‚nicht geregelt‘; offen `offen`; anderer Antragsteller ‚nicht geregelt‘; vertragsmäßiges Pfandrecht `ausgeschlossen`. -/
theorem einschraenkung95_beispiele :
    einschraenkung95 .verpflichteter .zwangsweise .ja .ja .ja = .besteht ∧
    einschraenkung95 .verpflichteter .zwangsweise .ja .nein .ja = .nichtGeregelt ∧
    einschraenkung95 .verpflichteter .zwangsweise .nein .ja .ja = .nichtGeregelt ∧
    einschraenkung95 .verpflichteter .zwangsweise .offen .ja .ja = .offen ∧
    einschraenkung95 .anderer .zwangsweise .ja .ja .ja = .nichtGeregelt ∧
    einschraenkung95 .verpflichteter .vertragsmaessig .ja .ja .ja = .ausgeschlossen ∧
    einschraenkung95 .anderer .vertragsmaessig .offen .offen .offen = .ausgeschlossen := by decide

/-- **§ 95 Abs 1 Satz 2:** Die Herkunft des Pfandrechts entscheidet: Bei denselben übrigen Eingaben ist die Einschränkung eines zwangsweise begründeten Pfandrechts befugt, ‚nicht geregelt‘ oder `offen`, die eines ursprünglich vertragsmäßigen stets `ausgeschlossen`. -/
theorem einschraenkung95_vertrag :
    einschraenkung95 .verpflichteter .zwangsweise .ja .ja .ja = .besteht ∧
    einschraenkung95 .verpflichteter .vertragsmaessig .ja .ja .ja = .ausgeschlossen ∧
    einschraenkung95 .verpflichteter .zwangsweise .ja .ja .offen = .offen ∧
    einschraenkung95 .verpflichteter .vertragsmaessig .ja .ja .offen = .ausgeschlossen ∧
    einschraenkung95 .anderer .zwangsweise .ja .ja .ja = .nichtGeregelt ∧
    einschraenkung95 .anderer .vertragsmaessig .ja .ja .ja = .ausgeschlossen := by decide

/-- **§ 95 Abs 2 (für alle Eingaben):** Sind die Umstände nicht bewiesen, besteht die Befugnis nie. -/
theorem einschraenkung95_beweis (a : Antrag95) (p : Pfandrecht95) (g r : Wertung) :
    einschraenkung95 a p g r .nein ≠ .besteht := by
  cases a <;> cases p <;> cases g <;> cases r <;> decide

/-- **§ 95 Abs 3:** Rechtskraft am 9. 12. 2026: Vollzug am 7. 12. `ausgeschlossen`, am 9. 12. `offen`, am 10. 12. ‚nicht geregelt‘; ohne Rechtskraft `ausgeschlossen`. -/
theorem vollzug95_beispiele :
    vollzug95 (some (kt 2026 12 9)) (kt 2026 12 7) = .ausgeschlossen ∧
    vollzug95 (some (kt 2026 12 9)) (kt 2026 12 9) = .offen ∧
    vollzug95 (some (kt 2026 12 9)) (kt 2026 12 10) = .nichtGeregelt ∧
    vollzug95 none (kt 2026 12 10) = .ausgeschlossen := by decide +kernel

/-- **§ 95 mit § 96 (RS0001408 zur früheren Gliederung):** Bei einem Anteil gilt die Befugnis zur Einschränkung wie bei einer Liegenschaft, wenn das Gesetz nichts anderes bestimmt. -/
theorem einschraenkung95_anteil (w : Bool) :
    verweis96 .nein (einschraenkung95 .verpflichteter .zwangsweise .ja .ja .ja) (.anteil w) = .besteht ∧
    verweis96 .offen (einschraenkung95 .verpflichteter .zwangsweise .ja .ja .ja) (.anteil w) = .offen ∧
    verweis96 .ja (einschraenkung95 .verpflichteter .zwangsweise .ja .ja .ja) (.anteil w) = .nichtGeregelt := by
  cases w <;> decide

/-- **§ 96:** Für Liegenschaft und Superädifikat sagt § 96 nichts; sagt die Bestimmung für die Liegenschaft nichts, sagt § 96 auch bei offener Frage nichts. -/
theorem verweis96_beispiele :
    verweis96 .nein .besteht .liegenschaft = .nichtGeregelt ∧ verweis96 .nein .besteht .superaedifikat = .nichtGeregelt ∧
    verweis96 .nein .ausgeschlossen .baurecht = .ausgeschlossen ∧
    verweis96 .offen .nichtGeregelt .baurecht = .nichtGeregelt ∧ verweis96 .offen .ausgeschlossen .baurecht = .offen := by decide

/-- **§ 96 und § 89 Abs 3 Satz 2 (für alle Ränge):** Am Baurecht sagt § 89 Abs 3 Satz 2 nichts; über § 96 wirkt die Einverleibung am Baurecht gegen den Erwerber so, wie § 89 Abs 3 Satz 2 sie für den ausdrücklich genannten Liegenschaftsanteil rechnet, wenn das Gesetz nichts anderes bestimmt. -/
theorem wirkung96_baurecht (r : Nat) (ro : Option GBG.Rangordnung.Anmerkung) (x : Nat) (w : Bool) :
    wirkung89 .baurecht r ro x = .nichtGeregelt ∧
    verweis96 .nein (wirkung89 .liegenschaft r ro x) .baurecht = wirkung89 (.anteil w) r ro x := by
  cases h : spaetererErwerber97 r ro x <;> simp [wirkung89, verweis96, h]

/-- **§ 96, Beispiel:** Pfandrecht am Baurecht mit Rang 100, Erwerb mit Rang 101: über § 96 `besteht`, bei offener Frage nach einer anderen Bestimmung `offen`. Die angemerkte Zwangsverwaltung am Baurecht mit Rang 100 wirkt gegen denselben Erwerber über § 131 gleich: ohne andere Bestimmung `besteht`, bei offener Frage `offen` (`Zwangsverwaltung97.wirkung98`). -/
theorem wirkung96_beispiel :
    verweis96 .nein (wirkung89 .liegenschaft 100 none 101) .baurecht = .besteht ∧
    verweis96 .offen (wirkung89 .liegenschaft 100 none 101) .baurecht = .offen ∧
    verweis96 .nein (wirkung89 .liegenschaft 100 none 100) .baurecht = .nichtGeregelt ∧
    Zwangsverwaltung97.wirkung98 .nein { Zwangsverwaltung97.musterEinleitung97 with gegenstand := .baurecht } none 101 = .besteht ∧
    Zwangsverwaltung97.wirkung98 .offen { Zwangsverwaltung97.musterEinleitung97 with gegenstand := .baurecht } none 101 = .offen := by
  decide +kernel

end AustrianLawLean.EO.Weiterer94

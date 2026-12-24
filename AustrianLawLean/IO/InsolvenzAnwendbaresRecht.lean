import AustrianLawLean.IO.WirkungEroeffnung

/-!
# Welches Recht gilt bei einer Insolvenz mit Bezug zu Staaten außerhalb der EuInsVO (§§ 221 bis 235 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 221 (`NOR40194580`), § 222 (`NOR40041866`), § 223 (`NOR40041867`), § 224 (`NOR40041868`), § 225 (`NOR40041869`), § 226 (`NOR40166909`), § 227 (`NOR40041871`), § 228 (`NOR40041872`), § 229 (`NOR40041873`), § 230 (`NOR40194037`), § 231 (`NOR40041875`), § 232 (`NOR40166911`), § 233 (`NOR40166912`), § 234 (`NOR40166913`), § 235 (`NOR40041879`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Zahlung an den Schuldner bei einer österreichischen Insolvenz (§ 3 Abs 2) in `IO.WirkungEroeffnung`, Unterbrechung von Prozessen (§ 7) in `IO.RechtsstreitVerjaehrung`, Verfahren im Anwendungsbereich der EuInsVO (§§ 217 bis 220i) in `IO.InsolvenzInternational`.

Diese Paragraphen gelten, wenn die europäische Insolvenzverordnung (EuInsVO) nicht gilt, etwa im Verhältnis zur Schweiz. Sie betreffen österreichische und ausländische Verfahren.

* **§ 221:** Grundsätzlich gilt das Recht des Staates, „in dem das Verfahren eröffnet wird“. Abs 2 nennt dreizehn Beispiele.
* **§ 222:** Pfandrechte und andere dingliche Rechte an Sachen in einem anderen Staat werden „von der Eröffnung des Verfahrens nicht berührt“.
* **§ 223:** Wer nach dem Recht, das für die Forderung des Schuldners gilt, aufrechnen darf, darf es weiter.
* **§ 224:** Liegt die Sache in einem anderen Staat, bleiben der Eigentumsvorbehalt des Verkäufers und der Kauf einer schon gelieferten Sache aufrecht.
* **§§ 225 bis 228, 230 bis 234:** Für einzelne Fragen gilt ein anderes Recht, etwa das Recht der Lage beim Mietvertrag, das Recht des Arbeitsvertrags oder das Recht des Gerichts, bei dem ein Prozess läuft.
* **§ 229:** Eine Handlung, die die Gläubiger benachteiligt, bleibt aufrecht, wenn der Begünstigte „nachweist“, dass für sie ein anderes Recht gilt und sie danach „in keiner Weise“ „angreifbar ist“.
* **§ 235:** Wer irrtümlich an den Schuldner statt an den Verwalter zahlt, wird frei, wenn ihm die Eröffnung „nicht bekannt war“. Die Bekanntmachung im Staat der Leistung entscheidet, wer was beweisen muss.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 231 1/0, sonst je 0; VwGH zur KO: § 224 1, § 231 1, sonst je 0 (die eine Entscheidung zu § 224 betrifft anderes Recht); VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO). Im Volltext gelesen: 8 Ob 131/04d, 8 Ob 21/22d, 1 Ob 78/24p, 5 Ob 186/24z.

* **OGH RS0119846** (zur EuInsVO, zuletzt 2025; auf § 231 angewendet in 8 Ob 21/22d): »Das Recht des Mitgliedstaates, in dem das Verfahren anhängig ist (lex fori)« bestimmt, ob ein Prozess unterbrochen und wie er fortgesetzt wird.
* **OGH 8 Ob 131/04d** (2005, zur gleichlautenden Regel der alten EuInsVO): Ein Prozess betrifft die Masse, wenn es um »alle in die Konkursmasse fallenden Rechte und Verbindlichkeiten« geht, auch um eine angemeldete Forderung, nicht nur um Masseforderungen.
* **OGH 1 Ob 78/24p** (2024): Ein bloßer Antrag auf Insolvenz im Ausland unterbricht einen österreichischen Prozess nicht. Nötig ist eine »auf die Eröffnung des Insolvenzverfahrens lautenden gerichtlichen Entscheidung«.

**Materialien** (Auslegungshilfe): ErläutRV 33 BlgNR XXII. GP: Die Aufzählung in § 221 Abs 2 ist nur beispielhaft. Die Regeln gelten für österreichische und für ausländische Verfahren. Für einen Prozess in Österreich richten sich die Folgen nach § 7.

## Befunde

* **Pfand und Eigentumsvorbehalt schützt der Ort** (`io_auslandsrecht_sicherheiten`): Es zählt, wo die Sache am Tag der Eröffnung ist. Liegt sie im Staat der Eröffnung, gilt dessen Insolvenzrecht.
* **Zwei Wege zur Aufrechnung** (`io_auslandsrecht_aufrechnung`): Es genügt, wenn sie nach einem der beiden Rechte zulässig ist.
* **Der Schutz hält einer Anfechtung nicht stand** (`io_auslandsrecht_anfechtung_sicherheit`): Ein Pfandrecht im Ausland bleibt von der Eröffnung unberührt, kann aber anfechtbar sein.
* **Wer sorglos zahlt, steht hier besser** (`io_auslandszahlung_vergleich`): Bei einer österreichischen Insolvenz schadet es, wenn der Zahler die Eröffnung hätte kennen müssen (§ 3 Abs 2). § 235 fragt nur, ob er sie kannte.

## Auslegung

* **Prozesse, die die Masse nicht betreffen:** § 231 gilt für sie nicht, das Modell rechnet nur Prozesse über die Masse.
* **Dritterwerber (§ 230):** Hat der Schuldner die Sache verschenkt oder schon vor der Eröffnung verfügt, greift § 230 nicht; das Modell antwortet `none`. Das heißt nicht, dass das Recht der Eröffnung gilt: Für einen offenen Kaufvertrag über eine Wohnung gilt § 225, für Rechte, die in ein Register gehören, § 228. Ob § 228 auch die Schenkung nach der Eröffnung erfasst, ist nicht geklärt.
* **Zahler, der von der Eröffnung wusste** (§ 235): Nach § 235 wird er nicht frei. Ob er es aus einem anderen Grund ist, etwa weil das Geld beim Verwalter angekommen ist, sagt § 235 nicht; das Modell antwortet `nichtGeregelt`. Dann entscheidet das Recht der Eröffnung (§ 221).
* **Beweis nach § 229:** Bleibt eine der beiden Tatsachen unbewiesen, geht das zulasten des Begünstigten.
* **Zahlung am Tag der Bekanntmachung** (§ 235 Abs 2): Das Gesetz spricht nur von „vor“ und „nach“. Lässt sich nichts beweisen, antwortet das Modell für diesen Tag `offen`. Ohne Bekanntmachung im Staat der Leistung gilt die Vermutung für die Unkenntnis.

## Zeitlicher Bereich

* §§ 221 bis 235 gelten für Verfahren, die nach dem 30. Juni 2003 eröffnet wurden (Art VI BGBl I 36/2003, `NOR40041896`), bei Versicherungsunternehmen schon nach dem 18. April 2003, bei Kreditinstituten nach dem 4. Mai 2004. Die Funktionen fragen das nicht ab, sie setzen ein solches Verfahren voraus. Spätere Änderungen betrafen Verweise und Begriffe (§§ 226, 230, 232, 233). § 234 begann bis Ende 2014 mit „Unbeschadet § 232“ (`NOR40041878`); das steht nicht mehr da, das Verhältnis der beiden Regeln rechnet das Modell nicht. Dass sie nur für Verfahren gelten, die die EuInsVO nicht erfasst, sagt die Überschrift seit 2017.

## Nicht modelliert

* Welches Recht für einen Vertrag, eine Forderung oder einen Markt gilt (das sagt das internationale Privatrecht), was das ausländische Recht dann anordnet, und wie weit einzelne Übereinkommen vorgehen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 221 bis 235 IO (anwendbares Recht bei Insolvenzen außerhalb der EuInsVO, Sicherheiten im Ausland, Aufrechnung, Anfechtung, Zahlung nach der Eröffnung), OGH RS0119846, 8 Ob 131/04d, 1 Ob 78/24p | `io_auslandsrecht_grundsatz`, `io_auslandsrecht_ausnahmen`, `io_auslandsrecht_dritterwerber`, `io_auslandsrecht_sicherheiten`, `io_auslandsrecht_eigentumsvorbehalt`, `io_auslandsrecht_aufrechnung`, `io_auslandsrecht_anfechtung`, `io_auslandsrecht_anfechtung_sicherheit`, `io_auslandszahlung`, `io_auslandszahlung_vergleich`

namespace AustrianLawLean.IO.InsolvenzAnwendbaresRecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Das maßgebende Recht (§§ 221, 225 bis 228, 231 bis 234) -/

/-- Die Beispiele des § 221 Abs 2. -/
inductive Punkt where
  /-- Bei welchen Schuldnern ein Verfahren zulässig ist. -/
  | schuldnerart
  /-- Was zur Masse gehört. -/
  | masse
  /-- Was Schuldner und Verwalter dürfen. -/
  | befugnisse
  /-- Wann im Verfahren aufgerechnet werden darf. -/
  | aufrechnung
  /-- Was mit laufenden Verträgen geschieht. -/
  | vertraege
  /-- Was mit Exekutionen und anderen Schritten einzelner Gläubiger geschieht; nicht mit laufenden Prozessen (§ 231). -/
  | rechtsverfolgung
  /-- Welche Forderungen anzumelden sind und was mit späteren geschieht. -/
  | forderungen
  /-- Anmeldung, Prüfung und Feststellung. -/
  | anmeldung
  /-- Verteilung und Rang. -/
  | verteilung
  /-- Ende des Verfahrens, etwa durch einen Sanierungsplan. -/
  | beendigung
  /-- Rechte der Gläubiger danach. -/
  | danach
  /-- Wer die Kosten trägt. -/
  | kosten
  /-- Welche Handlungen nichtig oder anfechtbar sind. -/
  | anfechtung
  deriving DecidableEq, Repr

/-- Worum es geht. `σ` steht für die Staaten. -/
inductive Thema (σ : Type) where
  /-- Eine Frage aus der Liste des § 221 Abs 2. -/
  | liste (p : Punkt)
  /-- Eine andere Frage zur Eröffnung oder zu den Wirkungen, die nirgends genannt ist. -/
  | sonst
  /-- Ein Vertrag über Kauf oder Nutzung einer unbeweglichen Sache, die in diesem Staat liegt, etwa eine Miete (§ 225). -/
  | immobilienvertrag (lage : σ)
  /-- Rechte aus Geschäften an einem geregelten Markt, auch ob sie anfechtbar sind; für den Markt gilt das Recht dieses Staates (§ 226). -/
  | markt (recht : σ)
  /-- Ein Arbeitsvertrag, für den das Recht dieses Staates gilt (§ 227). -/
  | arbeitsvertrag (recht : σ)
  /-- Rechte des Schuldners an Grundstück, Schiff oder Flugzeug, die in ein Register dieses Staates gehören (§ 228). -/
  | registerrecht (register : σ)
  /-- Ein Prozess über die Masse, der in diesem Staat läuft (§ 231). -/
  | rechtsstreit (gericht : σ)
  /-- Rechte an Wertpapieren, die in diesem Staat eingetragen sind (§ 232). -/
  | wertpapierrecht (register : σ)
  /-- Eine Vereinbarung über das Saldieren von Forderungen, für deren Vertrag das Recht dieses Staates gilt (§ 233). -/
  | saldierung (recht : σ)
  /-- Ein Wertpapierpensionsgeschäft, für dessen Vertrag das Recht dieses Staates gilt (§ 234). -/
  | pension (recht : σ)
  deriving DecidableEq, Repr

/-- §§ 221, 225 bis 228, 231 bis 234: Das Recht welches Staates gilt? `eroeffnung`: Staat, in dem das Verfahren eröffnet wurde.
    * @key p221/abs1
    * @key p221/abs2/satz1
    * @key p221/abs2/z1
    * @key p221/abs2/z2
    * @key p221/abs2/z3
    * @key p221/abs2/z5
    * @key p221/abs2/z6
    * @key p221/abs2/z7
    * @key p221/abs2/z8
    * @key p221/abs2/z9
    * @key p221/abs2/z10
    * @key p221/abs2/z11
    * @key p221/abs2/z12
    * @key p221/abs2/z13
    * @key p225/t1
    * @key p226/abs1/satz1
    * @key p226/abs2
    * @key p227/t1
    * @key p228/t1
    * @key p231/t1
    * @key p232/t1
    * @key p233/t1
    * @key p234/t1
    * @nicht-modelliert p226/abs1/satz2: Pfandrechte (§ 222) und Rechte an Wertpapieren (§ 232) bleiben unberührt. -/
def massgebend {σ : Type} (eroeffnung : σ) : Thema σ → σ
  | .liste _ | .sonst => eroeffnung
  | .immobilienvertrag s | .markt s | .arbeitsvertrag s | .registerrecht s | .rechtsstreit s | .wertpapierrecht s | .saldierung s | .pension s => s

/-- Konkurs in der Schweiz: Was zur Masse gehört, wer angemeldet werden muss und wie verteilt wird, sagt Schweizer Recht, auch bei Fragen, die nicht auf der Liste stehen. -/
theorem io_auslandsrecht_grundsatz {σ : Type} (eroeffnung : σ) (p : Punkt) : massgebend eroeffnung (.liste p) = eroeffnung ∧ massgebend eroeffnung .sonst = eroeffnung := ⟨rfl, rfl⟩

/-- Konkurs in der Schweiz, aber die Mietwohnung liegt in Wien, der Arbeitsvertrag folgt österreichischem Recht und der Prozess läuft in Wien: Dafür gilt österreichisches Recht. -/
theorem io_auslandsrecht_ausnahmen :
    let r := massgebend "Schweiz"
    r (.immobilienvertrag "Österreich") = "Österreich" ∧ r (.arbeitsvertrag "Österreich") = "Österreich" ∧ r (.rechtsstreit "Österreich") = "Österreich" ∧ r (.registerrecht "Österreich") = "Österreich" ∧ r (.markt "Österreich") = "Österreich" ∧ r (.wertpapierrecht "Österreich") = "Österreich" ∧ r (.saldierung "Österreich") = "Österreich" ∧ r (.pension "Österreich") = "Österreich" ∧ r (.immobilienvertrag "Schweiz") = "Schweiz" := by
  decide

/-- Worüber der Schuldner verfügt hat (§ 230). -/
inductive Gegenstand where
  /-- Über ein Grundstück oder eine Wohnung. -/
  | unbeweglich
  /-- Über ein Schiff oder Flugzeug, das in einem öffentlichen Register steht. -/
  | schiffOderFlugzeug
  /-- Über Wertpapiere, die ein Register, ein Konto oder eine Verwahrstelle voraussetzen. -/
  | wertpapier
  /-- Über etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 230: Nach dem Recht welches Staates ist die Verfügung des Schuldners wirksam? `ort`: wo das Grundstück liegt oder wer das Register führt. `none`: § 230 greift nicht; andere Ausnahmen (§§ 225, 228) bleiben.
    * @key p230/t1
    * @key p230/z1
    * @key p230/z2
    * @key p230/z3
    * @key p230/s1 -/
def verfuegungWirksamNach {σ : Type} (g : Gegenstand) (nachEroeffnung entgeltlich : Bool) (ort : σ) : Option σ :=
  if g ≠ .anderes && nachEroeffnung && entgeltlich then some ort else none

/-- Der Schuldner verkauft nach der Eröffnung in der Schweiz seine Wiener Wohnung: Österreichisches Recht sagt, ob der Käufer sie bekommt. Hat er sie verschenkt, vorher verkauft oder geht es um ein Auto, hilft § 230 nicht. Für den vorher geschlossenen, noch offenen Kaufvertrag über die Wohnung gilt trotzdem österreichisches Recht, nach § 225. -/
theorem io_auslandsrecht_dritterwerber :
    let r := fun g n e => verfuegungWirksamNach g n e "Österreich"
    r .unbeweglich true true = some "Österreich" ∧ r .schiffOderFlugzeug true true = some "Österreich" ∧ r .wertpapier true true = some "Österreich" ∧ r .anderes true true = none ∧ r .unbeweglich true false = none ∧ r .unbeweglich false true = none ∧ massgebend "Schweiz" (.immobilienvertrag "Österreich") = "Österreich" := by
  decide

/-! ## Sicherheiten in einem anderen Staat (§§ 222, 224) -/

/-- Das Recht eines Gläubigers oder Dritten an einer Sache des Schuldners. -/
inductive Recht where
  /-- Er darf die Sache verwerten, etwa als Pfandgläubiger (Abs 2 Z 1). -/
  | verwerten
  /-- Er darf eine Forderung allein einziehen, etwa nach einer Abtretung zur Sicherung (Z 2). -/
  | einziehen
  /-- Er kann die Sache von jedem herausverlangen (Z 3). -/
  | herausverlangen
  /-- Er darf die Früchte ziehen (Z 4). -/
  | fruechte
  /-- Er kann erst ein dingliches Recht erlangen, etwa mit einem Vorkaufsrecht. `eingetragen`: Das steht in einem öffentlichen Register und wirkt gegen jeden (Abs 3). -/
  | anwartschaft (eingetragen : Bool)
  /-- Er hat nur einen Anspruch gegen den Schuldner. -/
  | nurForderung
  deriving DecidableEq, Repr

/-- § 222 Abs 2 und 3: Zählt das Recht als dingliches?
    * @key p222/abs2/satz1
    * @key p222/abs2/z1
    * @key p222/abs2/z2
    * @key p222/abs2/z3
    * @key p222/abs2/z4
    * @key p222/abs3 -/
def Recht.dinglich : Recht → Bool
  | .verwerten | .einziehen | .herausverlangen | .fruechte => true
  | .anwartschaft eingetragen => eingetragen
  | .nurForderung => false

/-- § 222 Abs 1: Bleibt das Recht von der Eröffnung unberührt? `eroeffnung`: Staat der Eröffnung. `ort`: Staat, in dem die Sache an diesem Tag ist. Sonst sagt § 222 nichts, und es gilt § 221.
    * @key p222/abs1 -/
def Recht.unberuehrt {σ : Type} [DecidableEq σ] (r : Recht) (eroeffnung ort : σ) : Ausgang :=
  if r.dinglich && ort ≠ eroeffnung then .besteht else .nichtGeregelt

/-- Konkurs in der Schweiz, die Maschine steht in Österreich: Die österreichische Bank mit dem Pfandrecht bleibt geschützt, der Lieferant mit einer bloßen Rechnung nicht. Steht die Maschine in der Schweiz, auch die Bank nicht. -/
theorem io_auslandsrecht_sicherheiten :
    ([Recht.verwerten, .einziehen, .herausverlangen, .fruechte, .anwartschaft true].all fun r => r.unberuehrt "Schweiz" "Österreich" = .besteht) = true ∧ (Recht.anwartschaft false).unberuehrt "Schweiz" "Österreich" = .nichtGeregelt ∧ Recht.nurForderung.unberuehrt "Schweiz" "Österreich" = .nichtGeregelt ∧ Recht.verwerten.unberuehrt "Schweiz" "Schweiz" = .nichtGeregelt := by
  decide

/-- Wer bei einem Kauf insolvent wird. -/
inductive Insolvent where
  /-- Der Käufer; der Verkäufer hat sich das Eigentum vorbehalten. -/
  | kaeufer
  /-- Der Verkäufer. `geliefert`: Die Sache war bei der Eröffnung schon geliefert. -/
  | verkaeufer (geliefert : Bool)
  deriving DecidableEq, Repr

/-- § 224: Bleibt die andere Seite geschützt? Beim insolventen Käufer behält der Verkäufer seine Rechte aus dem Eigentumsvorbehalt; beim insolventen Verkäufer bleibt der Vertrag aufrecht und der Käufer kann Eigentümer werden.
    * @key p224/abs1
    * @key p224/abs2 -/
def kaufGeschuetzt {σ : Type} [DecidableEq σ] (i : Insolvent) (eroeffnung ort : σ) : Ausgang :=
  if i ≠ .verkaeufer false && ort ≠ eroeffnung then .besteht else .nichtGeregelt

/-- Eine Schweizer Händlerin geht in Konkurs. Der Wagen, den sie auf Raten nach Linz geliefert hat, bleibt beim Käufer. War er noch nicht geliefert, hilft § 224 nicht. -/
theorem io_auslandsrecht_eigentumsvorbehalt :
    let g := fun i o => kaufGeschuetzt i "Schweiz" o
    g (.verkaeufer true) "Österreich" = .besteht ∧ g (.verkaeufer false) "Österreich" = .nichtGeregelt ∧ g (.verkaeufer true) "Schweiz" = .nichtGeregelt ∧ g .kaeufer "Österreich" = .besteht ∧ g .kaeufer "Schweiz" = .nichtGeregelt := by
  decide

/-! ## Aufrechnung und Anfechtung (§§ 223, 229) -/

/-- § 221 Abs 2 Z 4 und § 223: Darf ein Gläubiger aufrechnen? `nachEroeffnungsrecht`: Das Recht der Eröffnung erlaubt es. `nachForderungsrecht`: Das Recht, das für die Forderung des Schuldners gilt, erlaubt es.
    * @key p221/abs2/z4
    * @key p223/t1 -/
def aufrechnen (nachEroeffnungsrecht nachForderungsrecht : Wertung) : Wertung := nachEroeffnungsrecht.oder nachForderungsrecht

/-- Ein Recht genügt. Verbieten es beide, geht es nicht. -/
theorem io_auslandsrecht_aufrechnung : aufrechnen .nein .ja = .ja ∧ aufrechnen .ja .nein = .ja ∧ aufrechnen .nein .nein = .nein ∧ aufrechnen .nein .offen = .offen ∧ aufrechnen .offen .ja = .ja := by
  decide

/-- § 229 Abs 1: Kann eine benachteiligende Handlung angegriffen werden? `nachEroeffnungsrecht`: nach dem Recht der Eröffnung. `anderesRecht`: Der Begünstigte hat bewiesen, dass für die Handlung das Recht eines anderen Staates gilt. `unangreifbar`: Er hat bewiesen, dass sie danach in keiner Weise angreifbar ist.
    * @key p229/abs1/satz1
    * @key p229/abs1/z1
    * @key p229/abs1/z2
    * @key p229/abs1/s1 -/
def angreifbar (nachEroeffnungsrecht : Wertung) (anderesRecht unangreifbar : Bool) : Wertung :=
  if anderesRecht && unangreifbar then .nein else nachEroeffnungsrecht

/-- Beide Beweise sind nötig. Fehlt einer, gilt das Recht der Eröffnung. -/
theorem io_auslandsrecht_anfechtung : angreifbar .ja true true = .nein ∧ angreifbar .ja true false = .ja ∧ angreifbar .ja false true = .ja ∧ angreifbar .nein false false = .nein ∧ angreifbar .offen true false = .offen ∧ angreifbar .offen true true = .nein := by
  decide

/-- § 229 Abs 2: Behält der Gläubiger seine Sicherheit, die Aufrechnung oder den Eigentumsvorbehalt am Ende? `geschuetzt`: Die Eröffnung berührt sie nicht (§ 222 Abs 1, §§ 223, 224). `angegriffen`: Die Handlung, aus der sie stammt, ist angreifbar.
    * @key p229/abs2 -/
def behaelt (geschuetzt : Ausgang) (angegriffen : Wertung) : Ausgang := match geschuetzt, angegriffen with
  | .besteht, .ja => .ausgeschlossen
  | .besteht, .offen => .offen
  | g, _ => g

/-- Das Pfandrecht an der Maschine in Österreich wurde kurz vor dem Schweizer Konkurs bestellt und ist nach Schweizer Recht anfechtbar: Dass die Maschine in Österreich steht, hilft der Bank nicht. Sie muss beweisen, dass österreichisches Recht gilt und die Bestellung danach hält. -/
theorem io_auslandsrecht_anfechtung_sicherheit :
    let pfand := Recht.verwerten.unberuehrt "Schweiz" "Österreich"
    behaelt pfand (angreifbar .ja false false) = .ausgeschlossen ∧ behaelt pfand (angreifbar .ja true true) = .besteht ∧ behaelt pfand (angreifbar .offen false false) = .offen ∧ behaelt (Recht.verwerten.unberuehrt "Schweiz" "Schweiz") .nein = .nichtGeregelt := by
  decide

/-! ## Zahlung nach der Eröffnung (§ 235) -/

/-- Was sich darüber beweisen lässt, ob der Zahler von der Eröffnung wusste. -/
inductive Kenntnis where
  /-- Er wusste es. -/
  | wusste
  /-- Er wusste es nicht. -/
  | wussteNicht
  /-- Es lässt sich nicht beweisen. -/
  | unbewiesen
  deriving DecidableEq, Repr

/-- § 235: Ist von seiner Schuld frei, wer nach der Eröffnung im Ausland an den Schuldner zahlt, obwohl er an den Verwalter zahlen müsste? `bekanntmachung`: Tag der Bekanntmachung in dem Staat, in dem gezahlt wird; `none`: Es gab keine. `nichtGeregelt`: § 235 befreit ihn nicht.
    * @key p235/abs1
    * @key p235/abs2/satz1
    * @key p235/abs2/satz2
    * @nicht-modelliert p235/abs2/satz3: Bei Kreditinstituten ist die Bekanntmachung nach § 247 einzusetzen. -/
def befreit (k : Kenntnis) (bekanntmachung : Option Datum) (gezahlt : Datum) : Ausgang := match k, bekanntmachung with
  | .wussteNicht, _ => .besteht
  | .wusste, _ => .nichtGeregelt
  | .unbewiesen, none => .besteht
  | .unbewiesen, some b => if Datum.lt gezahlt b then .besteht else if gezahlt = b then .offen else .nichtGeregelt

/-- In Österreich am 10. Mai 2027 bekannt gemacht: Wer am 9. Mai zahlt, ist frei, wenn ihm niemand Kenntnis beweist. Wer am 11. Mai zahlt, muss beweisen, dass er nichts wusste. -/
theorem io_auslandszahlung :
    let b := some (⟨2027, 5, 10⟩ : Datum)
    befreit .unbewiesen b ⟨2027, 5, 9⟩ = .besteht ∧ befreit .unbewiesen b ⟨2027, 5, 10⟩ = .offen ∧ befreit .unbewiesen b ⟨2027, 5, 11⟩ = .nichtGeregelt ∧ befreit .wussteNicht b ⟨2027, 5, 11⟩ = .besteht ∧ befreit .wusste b ⟨2027, 5, 9⟩ = .nichtGeregelt ∧ befreit .unbewiesen none ⟨2027, 5, 11⟩ = .besteht := by
  decide

/-- Zwei Kunden wissen nichts von der Eröffnung, hätten sie aber bemerken müssen. Bei der österreichischen Insolvenz zahlt der eine noch einmal, bei der ausländischen ist der andere frei. -/
theorem io_auslandszahlung_vergleich :
    WirkungEroeffnung.befreit ⟨2027, 5, 10⟩ ⟨⟨2027, 5, 20⟩, 50000, 0, .nein, .ja⟩ = some .nein ∧ befreit .wussteNicht (some ⟨2027, 5, 10⟩) ⟨2027, 5, 20⟩ = .besteht := by
  decide +kernel

end AustrianLawLean.IO.InsolvenzAnwendbaresRecht

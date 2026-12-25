import AustrianLawLean.EO.Versagung418

/-!
# Geldbußen über die Grenze eintreiben (§§ 35a bis 35e KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 35a (`NOR40236055`), § 35b (`NOR40236056`), § 35c (`NOR40236057`), § 35d (`NOR40236058`), § 35e (`NOR40236059`), alle in Kraft seit 10. September 2021.

* **Hilfe zwischen den Behörden:** Wettbewerbsbehörden in der EU und im EWR helfen einander, Schriftstücke zuzustellen und Geldbußen einzutreiben. Das gilt nur für Verfahren zum Kartellrecht der EU.
* **Ein Formular genügt:** Die ausländische Behörde schickt einen ‚einheitlichen Titel‘ und eine Kopie der Entscheidung. Damit kann in Österreich Exekution geführt werden, ohne dass ein Gericht die Entscheidung erst anerkennt.
* **Ablehnen** darf das Kartellgericht nur aus wenigen Gründen. Fehlt etwas, muss es zuerst Gelegenheit zur Ergänzung geben.
* **Wer zahlen soll,** kann Mängel des Ersuchens hier geltend machen, Einwände gegen die Geldbuße selbst nur im anderen Staat.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 35a bis 35e (Justiz, VwGH, VfGH): ein Treffer.

* **OGH RS0135380** (16 Ok 1/25w): Der OGH beantragte, die Kostenregel für Übersetzungen (§ 35b Abs 4 Satz 3 zweiter Halbsatz) als verfassungswidrig aufzuheben. Der VfGH hat den Antrag am 1. Juli 2026 abgewiesen (G 70/2025, laut Beisatz T1 zu diesem Rechtssatz; das Erkenntnis selbst ist nicht gelesen). Die Regel gilt.

**Materialien** (Auslegungshilfe): ErläutRV 951 BlgNR XXVII. GP zu §§ 35a bis 35e.

## Befunde

* **Ein fehlendes Papier führt nicht sofort zur Ablehnung** (`kartg_ersuchen_pruefung`).
* **Verstößt die Eintreibung offensichtlich gegen die öffentliche Ordnung,** muss das Gericht trotzdem zuerst die andere Behörde hören (`kartg_ersuchen_pruefung`).
* **Übersetzungskosten zahlt das Unternehmen** (`kartg_uebersetzung`), auch wenn es die Übersetzung nicht verlangt hat.
* **Acht Wochen für den Einstellungsantrag** (`kartg_einstellungsantrag_frist`).
* **Österreich ersucht das Ausland erst, wenn hier nichts zu holen ist** (`kartg_ersuchen_ins_ausland`).

## Auslegung

* **§ 35d Abs 4:** Die Erläuterungen wollen nur wegen Angaben ablehnen, die für den Vollzug wesentlich sind. Im Text steht das nicht; ob eine Angabe erforderlich ist, ist deshalb Eingabe über die Liste.
* **§ 35d Abs 5:** Umgerechnet wird nach dem Kurs am Tag der Erlassung der Entscheidung. Die Erläuterungen sprechen vom Tag des Exekutionstitels; das Modell folgt dem Gesetz.
* **§ 35d Abs 7 „kann aufgeschoben werden“:** `besteht` heißt, dass das Gericht aufschieben darf.

## Nicht modelliert

* @nicht-modelliert p35a/abs2: Welche Behörden als Wettbewerbsbehörden bestimmt sind, legt jeder Staat fest. In Österreich gehören das Kartellgericht, der Bundeskartellanwalt und die Bundeswettbewerbsbehörde dazu.
* @nicht-modelliert p35b/abs4/satz1, p35b/abs4/satz2, p35b/abs4/satz4: Sprache und Form des Titels für das Ausland; sie richten sich nach dem Recht des anderen Staats.
* @nicht-modelliert p35b/abs5: Kosten der ausländischen Behörde trägt zunächst das Kartellgericht.
* @nicht-modelliert p35c: Das Kartellgericht kann auch im Ausland um Zustellung ersuchen; eine Verständigung genügt als Nachweis.
* @nicht-modelliert p35d/abs2/satz2, p35d/abs8, p35e/abs2: Pflichten zur raschen Erledigung und zur Verständigung zwischen den Behörden; der Erlös fällt dem Bund zu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35a bis 35e KartG, § 418 EO, OGH RS0135380 (Amtshilfe in EU und EWR, einheitlicher Titel, Ablehnung, Übersetzungskosten, Einstellung, Ersuchen ins Ausland) | `kartg_amtshilfe_wofuer`, `kartg_einheitlicher_titel`, `kartg_ersuchen_pruefung`, `kartg_ersuchen_weiterleiten`, `kartg_uebersetzung`, `kartg_umrechnung`, `kartg_einwendungen_wo`, `kartg_einstellungsantrag_frist`, `kartg_exekution_aufschub_einstellung`, `kartg_ersuchen_ins_ausland`

namespace AustrianLawLean.KartG.Amtshilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wofür es Amtshilfe gibt (§ 35a) -/

/-- Was die ausländische Behörde will. -/
inductive Ersuchen where
  /-- Abs 1 Z 1: ein Schriftstück zustellen. `euWettbewerbsrecht`: Es stammt aus einem Verfahren zu Art. 101 oder 102 AEUV. -/
  | zustellung (euWettbewerbsrecht : Bool)
  /-- Abs 1 Z 2: eine Geldbuße oder ein Zwangsgeld eintreiben. `euWettbewerbsrecht`: Es geht um einen Verstoß gegen Art. 101 oder 102 AEUV oder um Pflichten im Verfahren dazu (Nachprüfung, Auskunft, Siegel, Abstellung, einstweilige Maßnahme, Zusage). -/
  | einbringung (euWettbewerbsrecht : Bool)
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 35a Abs 1: Fällt das Ersuchen unter die Regeln der Amtshilfe? `wettbewerbsbehoerde`: Es kommt von einer nationalen Wettbewerbsbehörde eines Staats der EU oder des EWR.
    * @key p35a/abs1/satz1, p35a/abs1/z1/satz1, p35a/abs1/z1/lita, p35a/abs1/z1/litb, p35a/abs1/z1/litc
    * @key p35a/abs1/z2/satz1, p35a/abs1/z2/lita, p35a/abs1/z2/litb, p35a/abs1/z2/litc, p35a/abs1/z2/litd, p35a/abs1/z2/lite -/
def Ersuchen.erfasst (e : Ersuchen) (wettbewerbsbehoerde : Bool) : Bool :=
  wettbewerbsbehoerde && match e with
  | .zustellung eu | .einbringung eu => eu
  | .anderes => false

/-- Eine deutsche Kartellbehörde will eine Geldbuße nach Art. 101 AEUV eintreiben: erfasst. Eine Geldbuße nur nach nationalem Recht oder ein Ersuchen einer anderen Behörde ist es nicht. -/
theorem kartg_amtshilfe_wofuer :
    (Ersuchen.einbringung true).erfasst true = true ∧ (Ersuchen.einbringung false).erfasst true = false ∧ (Ersuchen.einbringung true).erfasst false = false ∧ (Ersuchen.zustellung true).erfasst true = true ∧ (Ersuchen.zustellung false).erfasst true = false ∧ Ersuchen.anderes.erfasst true = false := by
  decide

/-! ## Der einheitliche Titel (§ 35b) -/

/-- Beilagen und Angaben, die ein Ersuchen braucht. -/
inductive Angabe where
  /-- Abs 1: der einheitliche Titel selbst. -/
  | titel
  /-- Abs 1: Kopie des Dokuments, das zugestellt oder vollstreckt werden soll. -/
  | kopie
  /-- Abs 2 Z 1: Name und Anschrift des Empfängers oder Zahlungspflichtigen. -/
  | empfaenger
  /-- Abs 2 Z 2: Zusammenfassung der Fakten. -/
  | fakten
  /-- Abs 2 Z 3: Zusammenfassung des Dokuments oder der Entscheidung. -/
  | zusammenfassung
  /-- Abs 2 Z 4: Kontakt der ersuchten Behörde. -/
  | behoerde
  /-- Abs 2 Z 5: Zeitraum für die Erledigung. -/
  | zeitraum
  /-- Abs 3 Z 1: Datum der Rechtskraft und der Vollstreckbarkeit. -/
  | rechtskraft
  /-- Abs 3 Z 2: Betrag und Währung. -/
  | betrag
  deriving DecidableEq, Repr

/-- § 35b Abs 1 bis 3: Was muss beiliegen oder im Titel stehen? Datum der Rechtskraft und Betrag nur, wenn Geld eingetrieben werden soll.
    * @key p35b/abs1, p35b/abs2/satz1, p35b/abs2/z1, p35b/abs2/z2, p35b/abs2/z3, p35b/abs2/z4, p35b/abs2/z5
    * @key p35b/abs3/satz1, p35b/abs3/z1, p35b/abs3/z2 -/
def Ersuchen.erforderlich (e : Ersuchen) : List Angabe :=
  [.titel, .kopie, .empfaenger, .fakten, .zusammenfassung, .behoerde, .zeitraum] ++ match e with
  | .einbringung _ => [.rechtskraft, .betrag]
  | _ => []

/-- Für eine Zustellung braucht es sieben Dinge, für eine Eintreibung zwei mehr. -/
theorem kartg_einheitlicher_titel :
    (Ersuchen.zustellung true).erforderlich = [.titel, .kopie, .empfaenger, .fakten, .zusammenfassung, .behoerde, .zeitraum] ∧ (Ersuchen.einbringung true).erforderlich = [.titel, .kopie, .empfaenger, .fakten, .zusammenfassung, .behoerde, .zeitraum, .rechtskraft, .betrag] := by
  decide

/-! ## Prüfung durch das Kartellgericht (§ 35d) -/

/-- Was das Kartellgericht als Nächstes tun muss. -/
inductive Schritt where
  /-- Das Ersuchen ablehnen. -/
  | ablehnen
  /-- Die andere Behörde auffordern, Fehlendes in einer Frist zu ergänzen. -/
  | ergaenzenLassen
  /-- Eine Stellungnahme der anderen Behörde einholen. -/
  | stellungnahmeEinholen
  /-- Den Zahlungspflichtigen zur Zahlung auffordern. -/
  | zahlungsaufforderung
  deriving DecidableEq, Repr

/-- § 35d Abs 2, 4 und 5: Wie geht das Kartellgericht mit einem Ersuchen um Eintreibung um? `vorhanden`: beigelegte Beilagen und Angaben. `ergaenzungsfristAbgelaufen`: Eine Frist zur Ergänzung ist schon abgelaufen. `ordrePublic`: Die Eintreibung widerspricht offensichtlich der öffentlichen Ordnung. `stellungnahmeEingeholt`: Die andere Behörde wurde dazu schon gehört. `none`: Das ist offen.
    * @key p35d/abs2/satz1, p35d/abs4/satz1, p35d/abs4/satz2, p35d/abs4/satz3, p35d/abs5/satz1 -/
def Ersuchen.schritt (e : Ersuchen) (wettbewerbsbehoerde : Bool) (vorhanden : List Angabe) (ergaenzungsfristAbgelaufen : Bool) (ordrePublic : Wertung) (stellungnahmeEingeholt : Bool) : Option Schritt :=
  if !e.erfasst wettbewerbsbehoerde then some .ablehnen
  else if !e.erforderlich.all vorhanden.contains then some (if ergaenzungsfristAbgelaufen then .ablehnen else .ergaenzenLassen)
  else match ordrePublic with
    | .ja => some (if stellungnahmeEingeholt then .ablehnen else .stellungnahmeEinholen)
    | .nein => some .zahlungsaufforderung
    | .offen => if stellungnahmeEingeholt then none else some .stellungnahmeEinholen

/-- Ist alles beigelegt, fordert das Gericht zur Zahlung auf. Fehlt der Betrag, lässt es das zuerst ergänzen und lehnt erst nach Ablauf der Frist ab. Bei einem Widerspruch zur öffentlichen Ordnung hört es zuerst die andere Behörde. Was gar nicht unter die Amtshilfe fällt, lehnt es ab. -/
theorem kartg_ersuchen_pruefung :
    let e := Ersuchen.einbringung true
    let alles := e.erforderlich
    let ohneBetrag := (Ersuchen.zustellung true).erforderlich ++ [.rechtskraft]
    e.schritt true alles false .nein false = some .zahlungsaufforderung ∧ e.schritt true ohneBetrag false .nein false = some .ergaenzenLassen ∧ e.schritt true ohneBetrag true .nein false = some .ablehnen ∧
    e.schritt true alles false .ja false = some .stellungnahmeEinholen ∧ e.schritt true alles false .ja true = some .ablehnen ∧ e.schritt true alles false .offen false = some .stellungnahmeEinholen ∧ e.schritt true alles false .offen true = none ∧ (Ersuchen.einbringung false).schritt true alles false .nein false = some .ablehnen ∧ e.schritt false alles false .nein false = some .ablehnen := by
  decide

/-- Wohin ein Ersuchen gehört. -/
inductive Zustaendig where
  /-- Das Kartellgericht. -/
  | kartellgericht
  /-- Die Bundeswettbewerbsbehörde. -/
  | bundeswettbewerbsbehoerde
  /-- Die Behörde oder das Gericht, das Geldstrafen anderer EU-Staaten vollstreckt. -/
  | vollstreckungGeldstrafen
  deriving DecidableEq, Repr

/-- § 35b Abs 6, § 35d Abs 2: Wer erledigt ein Ersuchen, das beim Kartellgericht einlangt? Fehlgeleitetes gibt das Gericht von sich aus weiter. `rahmenbeschluss`: Das Ersuchen stützt sich auf den Rahmenbeschluss über Geldstrafen (2005/214/JI). `none`: Für andere Ersuchen sagt das Gesetz nichts.
    * @key p35b/abs6/satz1, p35b/abs6/satz2 -/
def Ersuchen.zustaendig (e : Ersuchen) (rahmenbeschluss : Bool) : Option Zustaendig :=
  if rahmenbeschluss then some .vollstreckungGeldstrafen else match e with
  | .zustellung _ => some .bundeswettbewerbsbehoerde
  | .einbringung _ => some .kartellgericht
  | .anderes => none

/-- Zustellungen erledigt die Bundeswettbewerbsbehörde, Eintreibungen das Kartellgericht. Stützt sich das Ersuchen auf die Regeln über Geldstrafen, geht es an die dafür zuständige Stelle. -/
theorem kartg_ersuchen_weiterleiten :
    (Ersuchen.zustellung true).zustaendig false = some .bundeswettbewerbsbehoerde ∧ (Ersuchen.einbringung true).zustaendig false = some .kartellgericht ∧ (Ersuchen.einbringung true).zustaendig true = some .vollstreckungGeldstrafen ∧ Ersuchen.anderes.zustaendig false = none := by
  decide

/-! ## Übersetzung und Umrechnung -/

/-- Wer eine Übersetzung beschaffen und wer sie am Ende bezahlen muss. -/
inductive Uebersetzung where
  /-- Die ausländische Behörde muss sie beilegen. -/
  | auslaendischeBehoerde
  /-- Das Kartellgericht darf sie selbst veranlassen; die Kosten trägt am Ende das Unternehmen. -/
  | gerichtAufKostenDesUnternehmens
  deriving DecidableEq, Repr

/-- § 35d Abs 3 Satz 1 bis 5: Muss die ausländische Behörde Titel und Entscheidung auf Deutsch vorlegen? `gegenseitig`: Sie verlangt vom Kartellgericht für vergleichbare Ersuchen auch keine Übersetzung und ersucht darum. `kostenGedeckt`: Die Übersetzungskosten sind voraussichtlich durch die Geldbuße gedeckt. `none`: Das ist offen.
    * @key p35d/abs3/satz1, p35d/abs3/satz2, p35d/abs3/satz3, p35d/abs3/satz4, p35d/abs3/satz5 -/
def uebersetzung (gegenseitig kostenGedeckt : Wertung) : Option Uebersetzung :=
  match oder gegenseitig kostenGedeckt with
  | .ja => some .gerichtAufKostenDesUnternehmens
  | .nein => some .auslaendischeBehoerde
  | .offen => none

/-- § 35b Abs 4 Satz 3, § 35d Abs 3 Satz 5: Was das Unternehmen am Ende zahlen soll, wenn das Kartellgericht die Übersetzung bezahlt hat.
    * @key p35b/abs4/satz3 -/
def gesamtCent (geldbusseCent uebersetzungCent : Nat) (vomGerichtVeranlasst : Bool) : Nat :=
  geldbusseCent + if vomGerichtVeranlasst then uebersetzungCent else 0

/-- Bei einer hohen Geldbuße kann das Gericht selbst übersetzen lassen. Zu 100 000 Euro Geldbuße kommen dann 4 000 Euro Übersetzungskosten dazu. Sonst muss die ausländische Behörde die Übersetzung vorlegen. -/
theorem kartg_uebersetzung :
    uebersetzung .nein .ja = some .gerichtAufKostenDesUnternehmens ∧ uebersetzung .ja .nein = some .gerichtAufKostenDesUnternehmens ∧ uebersetzung .nein .nein = some .auslaendischeBehoerde ∧ uebersetzung .offen .nein = none ∧ gesamtCent 10000000 400000 true = 10400000 ∧ gesamtCent 10000000 400000 false = 10000000 := by
  decide

/-- § 35d Abs 5 Satz 2: Der Betrag in Cent, wenn die Geldbuße auf eine andere Währung lautet. `kurse`: Euro je 10 000 Einheiten der fremden Währung, mit dem Tag, an dem der Kurs galt. Es zählt der Kurs am Tag der Erlassung der Entscheidung. Abgerundet auf Cent. `none`: Der Kurs dieses Tags fehlt.
    * @key p35d/abs5/satz2 -/
def inEuroCent (betragHundertstel : Nat) (erlassung : KalenderTag) (kurse : List (KalenderTag × Nat)) : Option Nat :=
  (kurse.find? (·.1 = erlassung)).map fun k => betragHundertstel * k.2 / 10000

/-- Eine Geldbuße von 1 Million Kronen wurde am 2. März 2026 erlassen, als 10 000 Kronen 900 Euro wert waren. Zu zahlen sind 90 000 Euro, auch wenn der Kurs bei der Eintreibung höher ist. (Die Kurse sind erfunden.) -/
theorem kartg_umrechnung :
    let kurse := [(kt 2026 3 2, 900), (kt 2026 9 1, 1000)]
    inEuroCent 100000000 (kt 2026 3 2) kurse = some 9000000 ∧ inEuroCent 100000000 (kt 2026 9 1) kurse = some 10000000 ∧ inEuroCent 100000000 (kt 2026 3 3) kurse = none := by
  decide

/-! ## Exekution und Einwendungen (§ 35d Abs 1, 5 bis 7) -/

/-- Wogegen sich der Zahlungspflichtige wendet. -/
inductive Einwand where
  /-- Mängel des Ersuchens, die das Kartellgericht zur Ablehnung berechtigen. -/
  | mangelDesErsuchens
  /-- Der einheitliche Titel ist nicht rechtmäßig. -/
  | titelRechtswidrig
  /-- Die Entscheidung besteht nicht oder ist nicht vollstreckbar. -/
  | entscheidungNichtVollstreckbar
  deriving DecidableEq, Repr

/-- § 35d Abs 6 Satz 3, Abs 7 Satz 1: Macht man den Einwand in Österreich geltend? Sonst bei der Behörde des Staats, aus dem das Ersuchen kommt.
    * @key p35d/abs6/satz3, p35d/abs7/satz1 -/
def Einwand.inOesterreich : Einwand → Bool
  | .mangelDesErsuchens => true
  | .titelRechtswidrig | .entscheidungNichtVollstreckbar => false

/-- Fehlt etwas im Ersuchen, wendet sich das Unternehmen an das österreichische Gericht. Hält es die Geldbuße selbst für falsch, muss es das im anderen Staat vorbringen. -/
theorem kartg_einwendungen_wo :
    Einwand.mangelDesErsuchens.inOesterreich = true ∧ Einwand.titelRechtswidrig.inOesterreich = false ∧ Einwand.entscheidungNichtVollstreckbar.inOesterreich = false := by
  decide

/-- § 35d Abs 6 Satz 4 mit § 418 Abs 2 EO: Der Einstellungsantrag wegen Mängeln des Ersuchens ist nur acht Wochen lang möglich. Zugestellt am 2. März 2026: Der 27. April 2026 ist der letzte Tag. Die Frist selbst rechnet `EO.Versagung418`.
    * @key p35d/abs6/satz4 -/
theorem kartg_einstellungsantrag_frist :
    EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 27) .schonBekannt = some .nichtGeregelt ∧ EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 28) .schonBekannt = some .ausgeschlossen := by
  decide

/-- Wie weit die Exekution einer ausländischen Geldbuße geht. -/
inductive Exekution where
  /-- Sie läuft. -/
  | laeuft
  /-- Sie kann auf Antrag aufgeschoben werden. -/
  | aufschubMoeglich
  /-- Sie ist einzustellen. `vonAmtsWegen`: auch ohne Antrag. -/
  | einzustellen (vonAmtsWegen : Bool)
  /-- Es ist noch keine Exekution möglich. -/
  | nochNicht
  deriving DecidableEq, Repr

/-- Was seit der Zahlungsaufforderung geschehen ist. -/
inductive Lage where
  /-- Nichts gezahlt, keine Einwendungen. -/
  | nichtGezahlt
  /-- Einwendungen im anderen Staat sind erhoben. -/
  | einwendungErhoben
  /-- Die Einwendungen hatten Erfolg. -/
  | einwendungErfolgreich
  /-- Die Entscheidung oder ihre Vollstreckbarkeit wurde aufgehoben, oder die Eintreibung wird nicht mehr begehrt. -/
  | weggefallen
  deriving DecidableEq, Repr

/-- § 35d Abs 1, Abs 5 Satz 3, Abs 6 Satz 1 und 2, Abs 7 Satz 2 bis 4: Der Stand der Exekution. `rechtskraeftigVollstreckbar`: Der Titel dokumentiert eine rechtskräftige und vollstreckbare Entscheidung. `titelUndEntscheidungBeigelegt`: beide mit Übersetzung. Eine Anerkennung ist nicht nötig.
    * @key p35d/abs1, p35d/abs5/satz3, p35d/abs6/satz1, p35d/abs6/satz2, p35d/abs7/satz2, p35d/abs7/satz3, p35d/abs7/satz4 -/
def Lage.exekution (l : Lage) (rechtskraeftigVollstreckbar titelUndEntscheidungBeigelegt : Bool) : Exekution :=
  if !(rechtskraeftigVollstreckbar && titelUndEntscheidungBeigelegt) then .nochNicht else match l with
  | .nichtGezahlt => .laeuft
  | .einwendungErhoben => .aufschubMoeglich
  | .einwendungErfolgreich => .einzustellen false
  | .weggefallen => .einzustellen true

/-- Zahlt das Unternehmen nicht, wird ohne eigenes Anerkennungsverfahren Exekution geführt. Einwendungen im anderen Staat stoppen sie nicht von selbst, das Gericht kann aber aufschieben. Haben sie Erfolg, wird auf Antrag eingestellt. Wird die Geldbuße aufgehoben, geschieht das auch ohne Antrag. -/
theorem kartg_exekution_aufschub_einstellung :
    Lage.nichtGezahlt.exekution true true = .laeuft ∧ Lage.einwendungErhoben.exekution true true = .aufschubMoeglich ∧ Lage.einwendungErfolgreich.exekution true true = .einzustellen false ∧ Lage.weggefallen.exekution true true = .einzustellen true ∧ Lage.nichtGezahlt.exekution false true = .nochNicht ∧ Lage.nichtGezahlt.exekution true false = .nochNicht := by
  decide

/-! ## Österreich ersucht das Ausland (§ 35e) -/

/-- § 35e Abs 1: Muss das Kartellgericht einen anderen Staat der EU oder des EWR um Eintreibung ersuchen? `antragAmtspartei`: Eine Amtspartei hat es beantragt. `erfolglos`, `aussichtslos`: Die Eintreibung im Inland, weil es hier zu wenig Vermögen gibt. `dortEinbringlich`: Im anderen Staat ist ein Erfolg zu erwarten. Die Schritte im Inland sind im Titel anzugeben.
    * @key p35e/abs1/satz1, p35e/abs1/satz2 -/
def ersuchenInsAusland (antragAmtspartei : Bool) (erfolglos aussichtslos dortEinbringlich : Wertung) : Ausgang :=
  folgeWenn (und (ofBool antragAmtspartei) (und (oder erfolglos aussichtslos) dortEinbringlich))

/-- Hat das Unternehmen in Österreich kein Vermögen, aber in Italien, ersucht das Kartellgericht dort um Eintreibung, wenn eine Amtspartei es beantragt. Einen Versuch im Inland braucht es nicht, wenn er aussichtslos wäre. -/
theorem kartg_ersuchen_ins_ausland :
    ersuchenInsAusland true .ja .nein .ja = .besteht ∧ ersuchenInsAusland true .nein .ja .ja = .besteht ∧ ersuchenInsAusland true .nein .nein .ja = .nichtGeregelt ∧ ersuchenInsAusland true .ja .nein .nein = .nichtGeregelt ∧ ersuchenInsAusland false .ja .ja .ja = .nichtGeregelt ∧ ersuchenInsAusland true .ja .nein .offen = .offen := by
  decide

end AustrianLawLean.KartG.Amtshilfe

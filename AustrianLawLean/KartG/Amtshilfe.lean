import AustrianLawLean.EO.Versagung418

/-!
# Geldbußen über die Grenze eintreiben (§§ 35a bis 35e KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 35a (`NOR40236055`), § 35b (`NOR40236056`), § 35c (`NOR40236057`), § 35d (`NOR40236058`), § 35e (`NOR40236059`), alle in Kraft seit 10. September 2021.

Dazu Wettbewerbsgesetz (Gesetzesnummer `20001898`), § 14a (`NOR40277153`): die Zustellung für ausländische Behörden.

* **Hilfe zwischen den Behörden:** Wettbewerbsbehörden in der EU und im EWR helfen einander, Schriftstücke zuzustellen und Geldbußen einzutreiben. Das gilt nur für Verfahren zum Kartellrecht der EU.
* **Ein Formular genügt:** Die ausländische Behörde schickt einen ‚einheitlichen Titel‘ und eine Kopie der Entscheidung. Damit kann in Österreich Exekution geführt werden, ohne dass ein Gericht die Entscheidung erst anerkennt.
* **Ablehnen** darf das Kartellgericht nur aus wenigen Gründen. Fehlt etwas, muss es zuerst Gelegenheit zur Ergänzung geben.
* **Zustellen** muss die Bundeswettbewerbsbehörde, eintreiben das Kartellgericht.
* **Wer zahlen soll,** kann Mängel des Ersuchens hier geltend machen, Einwände gegen die Geldbuße selbst nur im anderen Staat.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 35a bis 35e (Justiz, VwGH, VfGH): ein Treffer. Zu § 14a WettbG: keiner.

* **OGH RS0135380** (16 Ok 1/25w): Der OGH beantragte, die Kostenregel für Übersetzungen (§ 35b Abs 4 Satz 3 zweiter Halbsatz) als verfassungswidrig aufzuheben. Der VfGH hat den Antrag am 1. Juli 2026 abgewiesen (G 70/2025, laut Beisatz T1 zu diesem Rechtssatz; das Erkenntnis selbst ist nicht gelesen). Die Regel gilt.

**Materialien** (Auslegungshilfe): ErläutRV 951 BlgNR XXVII. GP zu §§ 35a bis 35e.

## Befunde

* **Ein fehlendes Papier führt nicht sofort zur Ablehnung** (`kartg_ersuchen_pruefung`).
* **Verstößt die Eintreibung offensichtlich gegen die öffentliche Ordnung,** muss das Gericht trotzdem zuerst die andere Behörde hören (`kartg_ersuchen_pruefung`).
* **Lässt das Kartellgericht übersetzen, zahlt am Ende das Unternehmen** (`kartg_uebersetzungskosten`), auch wenn es die Übersetzung nicht verlangt hat.
* **Acht Wochen für den Einstellungsantrag** (`kartg_einstellungsantrag_frist`).
* **Österreich ersucht das Ausland erst, wenn hier nichts zu holen ist** (`kartg_ersuchen_ins_ausland`), und nur bei Geldbußen wegen Verstößen gegen das Kartellrecht der EU. Bei einem Verstoß nur gegen das österreichische Gesetz sieht dieser Abschnitt kein Ersuchen vor.

## Auslegung

* **§ 35d Abs 4:** Die Erläuterungen wollen nur wegen Angaben ablehnen, die für den Vollzug wesentlich sind. Im Text steht das nicht; ob eine Angabe erforderlich ist, ist deshalb Eingabe über die Liste.
* **§ 35d Abs 5:** Umgerechnet wird nach dem Kurs am Tag der Erlassung der Entscheidung. Die Erläuterungen sprechen vom Tag des Exekutionstitels; das Modell folgt dem Gesetz.
* **Zustellung beim Kartellgericht:** Langt ein Ersuchen um Zustellung beim Kartellgericht ein, leitet es das Gericht an die Bundeswettbewerbsbehörde weiter (§ 35b Abs 6 mit § 14a Abs 1 WettbG; so auch die Erläuterungen). Vorher prüft es nur, ob das Ersuchen überhaupt unter § 35a fällt (§ 35d Abs 4 Satz 3).
* **§ 35d Abs 3 „kann“:** `besteht` heißt, dass das Gericht auf die Übersetzung verzichten darf, nicht dass es muss.
* **§ 35d Abs 7 „kann aufgeschoben werden“:** `besteht` heißt, dass das Gericht aufschieben darf.

## Nicht modelliert

* @nicht-modelliert 20004174/p35a/abs2: Welche Behörden als Wettbewerbsbehörden bestimmt sind, legt jeder Staat fest. In Österreich gehören das Kartellgericht, der Bundeskartellanwalt und die Bundeswettbewerbsbehörde dazu.
* @nicht-modelliert 20004174/p35b/abs4/satz1, 20004174/p35b/abs4/satz2, 20004174/p35b/abs4/satz4: Sprache und Form des Titels für das Ausland; sie richten sich nach dem Recht des anderen Staats.
* @nicht-modelliert 20004174/p35b/abs5: Kosten der ausländischen Behörde trägt zunächst das Kartellgericht.
* @nicht-modelliert 20004174/p35c: Das Kartellgericht kann auch im Ausland um Zustellung ersuchen; eine Verständigung genügt als Nachweis.
* @nicht-modelliert 20001898/p14a/abs2, 20001898/p14a/abs3, 20001898/p14a/abs5: Ersuchen der Bundeswettbewerbsbehörde an andere Staaten und Verordnung zur Durchführung.
* @nicht-modelliert 20004174/p35d/abs2/satz2, 20004174/p35d/abs8, 20004174/p35e/abs2: Pflichten zur raschen Erledigung und zur Verständigung zwischen den Behörden; der Erlös fällt dem Bund zu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35a bis 35e KartG, § 14a WettbG, § 418 EO, OGH RS0135380 (Amtshilfe in EU und EWR, einheitlicher Titel, Ablehnung, Zustellung, Übersetzungskosten, Einstellung, Ersuchen ins Ausland) | `kartg_amtshilfe_wofuer`, `kartg_einheitlicher_titel`, `kartg_ersuchen_pruefung`, `kartg_ersuchen_zustellung`, `kartg_ersuchen_weiterleiten`, `kartg_uebersetzung`, `kartg_uebersetzungskosten`, `kartg_umrechnung`, `kartg_einwendungen_wo`, `kartg_einstellungsantrag_frist`, `kartg_exekution_aufschub_einstellung`, `kartg_ersuchen_ins_ausland`, `kartg_titel_ins_ausland`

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
    * @key 20004174/p35a/abs1/satz1, 20004174/p35a/abs1/z1/satz1, 20004174/p35a/abs1/z1/lita, 20004174/p35a/abs1/z1/litb, 20004174/p35a/abs1/z1/litc
    * @key 20004174/p35a/abs1/z2/satz1, 20004174/p35a/abs1/z2/lita, 20004174/p35a/abs1/z2/litb, 20004174/p35a/abs1/z2/litc, 20004174/p35a/abs1/z2/litd, 20004174/p35a/abs1/z2/lite -/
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
  /-- § 35e Abs 1 Satz 2: die Schritte, mit denen das Kartellgericht die Eintreibung im Inland versucht hat. -/
  | schritteImInland
  /-- § 35e Abs 1 Satz 2: warum solche Schritte aussichtslos wären. -/
  | aussichtslosigkeit
  deriving DecidableEq, Repr

/-- § 35b Abs 1 bis 3: Was muss beiliegen oder im Titel stehen? Datum der Rechtskraft und Betrag nur, wenn Geld eingetrieben werden soll.
    * @key 20004174/p35b/abs1, 20004174/p35b/abs2/satz1, 20004174/p35b/abs2/z1, 20004174/p35b/abs2/z2, 20004174/p35b/abs2/z3, 20004174/p35b/abs2/z4, 20004174/p35b/abs2/z5
    * @key 20004174/p35b/abs3/satz1, 20004174/p35b/abs3/z1, 20004174/p35b/abs3/z2 -/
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
  /-- Das Ersuchen um Zustellung an die Bundeswettbewerbsbehörde weiterleiten. -/
  | weiterleiten
  /-- Den Zahlungspflichtigen zur Zahlung auffordern. -/
  | zahlungsaufforderung
  deriving DecidableEq, Repr

/-- § 35d Abs 2, 4 und 5: Wie geht das Kartellgericht mit einem Ersuchen um? Eine Zustellung leitet es weiter (§ 35b Abs 6 Satz 1); Mängel und öffentliche Ordnung prüft es nur bei einer Eintreibung. Was sich auf den Rahmenbeschluss über Geldstrafen stützt, behandelt `Ersuchen.zustaendig`. `vorhanden`: beigelegte Beilagen und Angaben. `ergaenzungsfristAbgelaufen`: Eine Frist zur Ergänzung ist schon abgelaufen. `ordrePublic`: Die Eintreibung widerspricht offensichtlich der öffentlichen Ordnung. `stellungnahmeEingeholt`: Die andere Behörde wurde dazu schon gehört. `none`: Das ist offen.
    * @key 20004174/p35d/abs2/satz1, 20004174/p35d/abs4/satz1, 20004174/p35d/abs4/satz2, 20004174/p35d/abs4/satz3, 20004174/p35d/abs5/satz1 -/
def Ersuchen.schritt (e : Ersuchen) (wettbewerbsbehoerde : Bool) (vorhanden : List Angabe) (ergaenzungsfristAbgelaufen : Bool) (ordrePublic : Wertung) (stellungnahmeEingeholt : Bool) : Option Schritt :=
  if !e.erfasst wettbewerbsbehoerde then some .ablehnen else match e with
  | .zustellung _ => some .weiterleiten
  | .anderes => some .ablehnen
  | .einbringung _ =>
    if !e.erforderlich.all vorhanden.contains then some (if ergaenzungsfristAbgelaufen then .ablehnen else .ergaenzenLassen)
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

/-- Ein Ersuchen um Zustellung führt nie zu einer Zahlungsaufforderung: Das Kartellgericht leitet es an die Bundeswettbewerbsbehörde weiter, was immer sonst vorliegt. Geht es nicht um das Kartellrecht der EU, lehnt es ab. -/
theorem kartg_ersuchen_zustellung :
    (∀ vorhanden frist op stellungnahme, (Ersuchen.zustellung true).schritt true vorhanden frist op stellungnahme = some .weiterleiten) ∧ (Ersuchen.zustellung false).schritt true [] false .nein false = some .ablehnen ∧ (Ersuchen.zustellung true).schritt false [] false .nein false = some .ablehnen ∧ Ersuchen.anderes.schritt true [] false .nein false = some .ablehnen := by
  refine ⟨fun _ _ _ _ => rfl, ?_, ?_, ?_⟩ <;> decide

/-- Wohin ein Ersuchen gehört. -/
inductive Zustaendig where
  /-- Das Kartellgericht. -/
  | kartellgericht
  /-- Die Bundeswettbewerbsbehörde. -/
  | bundeswettbewerbsbehoerde
  /-- Die Behörde oder das Gericht, das Geldstrafen anderer EU-Staaten vollstreckt. -/
  | vollstreckungGeldstrafen
  deriving DecidableEq, Repr

/-- § 35b Abs 6, § 35d Abs 2 KartG, § 14a Abs 1 und 4 WettbG: Wer erledigt ein eingehendes Ersuchen? Wer nicht zuständig ist, leitet es von sich aus weiter. `rahmenbeschluss`: Das Ersuchen stützt sich auf den Rahmenbeschluss über Geldstrafen (2005/214/JI). `none`: Für andere Ersuchen sagen diese Bestimmungen nichts.
    * @key 20004174/p35b/abs6/satz1, 20004174/p35b/abs6/satz2, 20004174/p35d/abs2/satz1
    * @key 20001898/p14a/abs1, 20001898/p14a/abs4 -/
def Ersuchen.zustaendig (e : Ersuchen) (rahmenbeschluss : Bool) : Option Zustaendig :=
  if rahmenbeschluss then some .vollstreckungGeldstrafen else match e with
  | .zustellung eu => if eu then some .bundeswettbewerbsbehoerde else none
  | .einbringung _ => some .kartellgericht
  | .anderes => none

/-- Zustellungen zum Kartellrecht der EU erledigt die Bundeswettbewerbsbehörde, Eintreibungen das Kartellgericht. Stützt sich das Ersuchen auf die Regeln über Geldstrafen, geht es an die dafür zuständige Stelle. -/
theorem kartg_ersuchen_weiterleiten :
    (Ersuchen.zustellung true).zustaendig false = some .bundeswettbewerbsbehoerde ∧ (Ersuchen.zustellung false).zustaendig false = none ∧ (Ersuchen.einbringung true).zustaendig false = some .kartellgericht ∧ (Ersuchen.einbringung true).zustaendig true = some .vollstreckungGeldstrafen ∧ Ersuchen.anderes.zustaendig false = none := by
  decide

/-! ## Übersetzung und Umrechnung -/

/-- § 35d Abs 3 Satz 1 bis 3: Darf das Kartellgericht darauf verzichten, dass die ausländische Behörde Titel und Entscheidung auf Deutsch vorlegt? `ersuchtImEinzelfall`: Sie hat im Einzelfall darum ersucht. `gegenseitig`: Sie verlangt vom Kartellgericht für vergleichbare Ersuchen auch keine Übersetzung. `kostenGedeckt`: Die Übersetzungskosten sind voraussichtlich durch die Geldbuße gedeckt; dafür braucht es kein Ersuchen. `ausgeschlossen`: Die Behörde muss die Übersetzung vorlegen.
    * @key 20004174/p35d/abs3/satz1, 20004174/p35d/abs3/satz2, 20004174/p35d/abs3/satz3 -/
def verzichtAufUebersetzung (ersuchtImEinzelfall : Bool) (gegenseitig kostenGedeckt : Wertung) : Ausgang :=
  match oder (und (ofBool ersuchtImEinzelfall) gegenseitig) kostenGedeckt with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Bei einer hohen Geldbuße darf das Gericht auf die Übersetzung verzichten. Es darf das auch, wenn die Behörde darum ersucht und selbst keine Übersetzungen verlangt. Ohne Ersuchen genügt die Gegenseitigkeit nicht. Sonst muss die ausländische Behörde die Übersetzung vorlegen. -/
theorem kartg_uebersetzung :
    verzichtAufUebersetzung false .nein .ja = .besteht ∧ verzichtAufUebersetzung true .ja .nein = .besteht ∧ verzichtAufUebersetzung false .ja .nein = .ausgeschlossen ∧ verzichtAufUebersetzung true .nein .nein = .ausgeschlossen ∧ verzichtAufUebersetzung true .offen .nein = .offen := by
  decide

/-- Für welches Ersuchen übersetzt wird. -/
inductive Uebersetzung where
  /-- Für ein Ersuchen aus dem Ausland. `ohneUebersetzungVorgelegt`: Das Gericht hat auf die Übersetzung der Behörde verzichtet; dann muss es selbst übersetzen lassen. -/
  | eingehend (ohneUebersetzungVorgelegt : Bool)
  /-- Für ein Ersuchen des Kartellgerichts an das Ausland. -/
  | ausgehend
  deriving DecidableEq, Repr

/-- § 35d Abs 3 Satz 4 und 5, § 35b Abs 4 Satz 3: Was das Unternehmen mit den Übersetzungskosten zahlen soll. Das Kartellgericht bezahlt sie zuerst und schreibt sie dann dem Unternehmen vor. Hat die ausländische Behörde selbst übersetzt, fallen beim Kartellgericht keine an.
    * @key 20004174/p35d/abs3/satz4, 20004174/p35d/abs3/satz5, 20004174/p35b/abs4/satz3 -/
def Uebersetzung.gesamtCent (u : Uebersetzung) (geldbusseCent kostenCent : Nat) : Nat :=
  if u = .eingehend false then geldbusseCent else geldbusseCent + kostenCent

/-- Zu 100 000 Euro Geldbuße kommen 4 000 Euro dazu, wenn das Kartellgericht übersetzen lässt, für ein Ersuchen aus dem Ausland ebenso wie für eines an das Ausland. Hat die ausländische Behörde eine Übersetzung vorgelegt, bleibt es bei 100 000 Euro. -/
theorem kartg_uebersetzungskosten :
    (Uebersetzung.eingehend true).gesamtCent 10000000 400000 = 10400000 ∧ Uebersetzung.ausgehend.gesamtCent 10000000 400000 = 10400000 ∧ (Uebersetzung.eingehend false).gesamtCent 10000000 400000 = 10000000 := by
  decide

/-- § 35d Abs 5 Satz 2: Der Betrag in Cent, wenn die Geldbuße auf eine andere Währung lautet. `kurse`: Euro je 10 000 Einheiten der fremden Währung, mit dem Tag, an dem der Kurs galt. Es zählt der Kurs am Tag der Erlassung der Entscheidung. Abgerundet auf Cent. `none`: Der Kurs dieses Tags fehlt.
    * @key 20004174/p35d/abs5/satz2 -/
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
    * @key 20004174/p35d/abs6/satz3, 20004174/p35d/abs7/satz1 -/
def Einwand.inOesterreich : Einwand → Bool
  | .mangelDesErsuchens => true
  | .titelRechtswidrig | .entscheidungNichtVollstreckbar => false

/-- Fehlt etwas im Ersuchen, wendet sich das Unternehmen an das österreichische Gericht. Hält es die Geldbuße selbst für falsch, muss es das im anderen Staat vorbringen. -/
theorem kartg_einwendungen_wo :
    Einwand.mangelDesErsuchens.inOesterreich = true ∧ Einwand.titelRechtswidrig.inOesterreich = false ∧ Einwand.entscheidungNichtVollstreckbar.inOesterreich = false := by
  decide

/-- § 35d Abs 6 Satz 4 mit § 418 Abs 2 EO: Der Einstellungsantrag wegen Mängeln des Ersuchens ist nur acht Wochen lang möglich. Zugestellt am 2. März 2026: Der 27. April 2026 ist der letzte Tag. Die Frist selbst rechnet `EO.Versagung418`.
    * @key 20004174/p35d/abs6/satz4 -/
theorem kartg_einstellungsantrag_frist :
    EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 27) .schonBekannt = some .nichtGeregelt ∧ EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 28) .schonBekannt = some .ausgeschlossen := by
  decide

/-- Wie weit die Exekution einer ausländischen Geldbuße geht. -/
inductive Exekution where
  /-- Sie läuft. -/
  | laeuft
  /-- Sie kann auf Antrag aufgeschoben werden. -/
  | aufschubMoeglich
  /-- Sie ist einzustellen, wenn sie schon läuft, und darf sonst nicht beginnen. `vonAmtsWegen`: auch ohne Antrag. -/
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

/-- § 35d Abs 1, Abs 5 Satz 3, Abs 6 Satz 1 und 2, Abs 7 Satz 2 bis 4: Der Stand der Exekution. `rechtskraeftigVollstreckbar`: Der Titel dokumentiert eine rechtskräftige und vollstreckbare Entscheidung. `titelUndEntscheidungBeigelegt`: beide mit Übersetzung. Eine Anerkennung ist nicht nötig. Der Wegfall und erfolgreiche Einwendungen gehen vor: Wurde die Vollstreckbarkeit aufgehoben, ist einzustellen.
    * @key 20004174/p35d/abs1, 20004174/p35d/abs5/satz3, 20004174/p35d/abs6/satz1, 20004174/p35d/abs6/satz2, 20004174/p35d/abs7/satz2, 20004174/p35d/abs7/satz3, 20004174/p35d/abs7/satz4 -/
def Lage.exekution (l : Lage) (rechtskraeftigVollstreckbar titelUndEntscheidungBeigelegt : Bool) : Exekution :=
  let moeglich := rechtskraeftigVollstreckbar && titelUndEntscheidungBeigelegt
  match l with
  | .weggefallen => .einzustellen true
  | .einwendungErfolgreich => .einzustellen false
  | .einwendungErhoben => if moeglich then .aufschubMoeglich else .nochNicht
  | .nichtGezahlt => if moeglich then .laeuft else .nochNicht

/-- Zahlt das Unternehmen nicht, wird ohne eigenes Anerkennungsverfahren Exekution geführt. Einwendungen im anderen Staat stoppen sie nicht von selbst, das Gericht kann aber aufschieben. Haben sie Erfolg, wird auf Antrag eingestellt. Wird die Geldbuße oder ihre Vollstreckbarkeit aufgehoben, geschieht das auch ohne Antrag. -/
theorem kartg_exekution_aufschub_einstellung :
    Lage.nichtGezahlt.exekution true true = .laeuft ∧ Lage.einwendungErhoben.exekution true true = .aufschubMoeglich ∧ Lage.einwendungErfolgreich.exekution true true = .einzustellen false ∧ Lage.weggefallen.exekution true true = .einzustellen true ∧ Lage.nichtGezahlt.exekution false true = .nochNicht ∧ Lage.nichtGezahlt.exekution true false = .nochNicht ∧
    Lage.weggefallen.exekution false true = .einzustellen true ∧ Lage.einwendungErfolgreich.exekution false true = .einzustellen false ∧ Lage.einwendungErhoben.exekution false true = .nochNicht := by
  decide

/-! ## Österreich ersucht das Ausland (§ 35e) -/

/-- § 35e Abs 1 Satz 1 mit § 35a Abs 1 Z 2: Muss das Kartellgericht einen anderen Staat der EU oder des EWR um Eintreibung ersuchen? `euWettbewerbsrecht`: Geldbuße oder Zwangsgeld wegen Art. 101 oder 102 AEUV; nur dafür gilt der Abschnitt. `antragAmtspartei`: Eine Amtspartei hat es beantragt. `erfolglos`, `aussichtslos`: Die Eintreibung im Inland, weil es hier zu wenig Vermögen gibt. `dortEinbringlich`: Im anderen Staat ist ein Erfolg zu erwarten.
    * @key 20004174/p35e/abs1/satz1 -/
def ersuchenInsAusland (euWettbewerbsrecht antragAmtspartei : Bool) (erfolglos aussichtslos dortEinbringlich : Wertung) : Ausgang :=
  folgeWenn (und (ofBool (euWettbewerbsrecht && antragAmtspartei)) (und (oder erfolglos aussichtslos) dortEinbringlich))

/-- Hat das Unternehmen in Österreich kein Vermögen, aber in Italien, ersucht das Kartellgericht dort um Eintreibung, wenn eine Amtspartei es beantragt. Einen Versuch im Inland braucht es nicht, wenn er aussichtslos wäre. Für eine Geldbuße, die nur auf dem österreichischen Kartellgesetz beruht, gilt das nicht. -/
theorem kartg_ersuchen_ins_ausland :
    ersuchenInsAusland true true .ja .nein .ja = .besteht ∧ ersuchenInsAusland true true .nein .ja .ja = .besteht ∧ ersuchenInsAusland false true .ja .ja .ja = .nichtGeregelt ∧ ersuchenInsAusland true true .nein .nein .ja = .nichtGeregelt ∧ ersuchenInsAusland true true .ja .nein .nein = .nichtGeregelt ∧ ersuchenInsAusland true false .ja .ja .ja = .nichtGeregelt ∧ ersuchenInsAusland true true .ja .nein .offen = .offen := by
  decide

/-- § 35e Abs 1 Satz 2: Was in den Titel für das Ausland gehört. Zu den Angaben des § 35b kommt, was im Inland versucht wurde (`versucht`) oder warum ein Versuch aussichtslos wäre.
    * @key 20004174/p35e/abs1/satz2 -/
def titelInsAusland (versucht : Bool) : List Angabe :=
  (Ersuchen.einbringung true).erforderlich ++ [if versucht then .schritteImInland else .aussichtslosigkeit]

/-- Ersucht Österreich das Ausland, muss der Titel zusätzlich sagen, was hier versucht wurde oder warum es aussichtslos ist. Ausländische Behörden müssen das bei einem Ersuchen an Österreich nicht angeben. -/
theorem kartg_titel_ins_ausland :
    titelInsAusland true = [.titel, .kopie, .empfaenger, .fakten, .zusammenfassung, .behoerde, .zeitraum, .rechtskraft, .betrag, .schritteImInland] ∧ titelInsAusland false = [.titel, .kopie, .empfaenger, .fakten, .zusammenfassung, .behoerde, .zeitraum, .rechtskraft, .betrag, .aussichtslosigkeit] ∧
    (∀ e : Ersuchen, .schritteImInland ∉ e.erforderlich ∧ .aussichtslosigkeit ∉ e.erforderlich) := by
  refine ⟨by decide, by decide, fun e => ?_⟩
  cases e <;> simp [Ersuchen.erforderlich]

end AustrianLawLean.KartG.Amtshilfe

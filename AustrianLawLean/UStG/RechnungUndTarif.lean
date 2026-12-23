import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Anlagen
import AustrianLawLean.UStG.OrtSonstigeLeistung
import AustrianLawLean.UStG.Vorsteuer

/-! # Rechnungsmerkmale und Steuersatzwechsel

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 10 (NOR40278068), § 11 (NOR40273699), § 19 (NOR40273700), § 26a (NOR40278069).

Zitate:
* **§ 10 Abs 1a Satz 1 UStG:** „Die Steuer ermäßigt sich auf 4,9% für die Lieferungen und die Einfuhr der in Anlage 3 aufgezählten Gegenstände.“
* **§ 10 Abs 1a Satz 2 UStG:** „Dies gilt nur, wenn die Lieferungen und die Einfuhr ausschließlich Gegenstände betreffen, die nur in der jeweiligen Position bzw. Unterposition der Kombinierten Nomenklatur der Anlage 3 aufgezählt sind.“
* **§ 10 Abs 4 Satz 3 UStG:** „Die Regelung gilt nicht für Umsätze, auf welche die Bestimmungen des Abs. 1a, 2 und 3 anzuwenden sind.“
* **§ 11 Abs 1 Z 2 Strich 1 UStG:** „der leistende Unternehmer sein Unternehmen vom Inland aus betreibt oder sich die Betriebsstätte, von der aus die Leistung erbracht wird, im Inland befindet,“
* **§ 11 Abs 1 Z 2a lit a UStG:** „der Unternehmer die Sonderregelung nach § 25b im Inland in Anspruch nimmt oder“
* **§ 11 Abs 1 Z 2a lit b Schlussteil UStG:** „In diesen Fällen kommt Abs. 6 nicht zur Anwendung.“
* **§ 11 Abs 6 Schlussteil Satz 2 UStG:** „Besteht nach Abs. 1 eine Verpflichtung zur Rechnungsausstellung für im übrigen Gemeinschaftsgebiet ausgeführte Lieferungen und sonstige Leistungen, ist eine vereinfachte Rechnungsausstellung ausgeschlossen.“
* **§ 11 Abs 6 Schlussteil Satz 3 UStG:** „Das gilt auch in den Fällen des § 19 Abs. 1 zweiter Satz und des § 19 Abs. 1c, wenn sich die Rechnungsausstellung nach den Vorschriften dieses Bundesgesetzes richtet.“
* **§ 19 Abs 1 Satz 2 UStG:** „Bei sonstigen Leistungen (ausgenommen die entgeltliche Duldung der Benützung von Bundesstraßen, die in § 3a Abs. 11a genannten Leistungen sowie die Vermietung von Grundstücken) und bei Werklieferungen wird die Steuer vom Empfänger der Leistung geschuldet, wenn“
* **§ 19 Abs 1 Strich 1 UStG:** „der leistende Unternehmer im Inland weder sein Unternehmen betreibt noch eine an der Leistungserbringung beteiligte Betriebsstätte hat und“
* **§ 19 Abs 1 Strich 2 UStG:** „der Leistungsempfänger Unternehmer im Sinne des § 3a Abs. 5 Z 1 und 2 ist oder eine juristische Person des öffentlichen Rechts ist, die Nichtunternehmer im Sinne des § 3a Abs. 5 Z 3 ist.“
* **§ 19 Abs 1c Satz 1 UStG:** „Bei der Lieferung von Gas über ein Erdgasnetz im Gebiet der Gemeinschaft oder jedes an ein solches Netz angeschlossene Netz, von Elektrizität oder von Wärme oder Kälte über Wärme- oder Kältenetze, wenn sich der Ort dieser Lieferung nach § 3 Abs. 13 oder 14 bestimmt und der liefernde Unternehmer im Inland weder sein Unternehmen betreibt noch eine an der Lieferung beteiligte Betriebsstätte hat, wird die Steuer vom Empfänger der Lieferung geschuldet, wenn er im Inland für Zwecke der Umsatzsteuer erfasst ist.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* UStG 1994 § 3a (NOR40263525)
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 28 (NOR40279898)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004873/p10/abs1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z1/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z1/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z1/s1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/litc: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/litd: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/litc: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/litd: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z5: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z6/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z6/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z7: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z8: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z9: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z10: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litc/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litc/strich1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litc/strich2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z2/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z2/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z4: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z5: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/lita/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/lita/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/litb/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/litb/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/litc: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z7: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z8: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z9/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z9/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z10: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z11/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z11/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z11/satz3: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z12: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs4/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs4/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p26a/abs4: Einfuhren im Rahmen der Sonderregelung des § 26a sind vor dem Aufruf auszuscheiden. Dort gilt § 10 Abs 1a bis 4 nicht; die Funktion `Anlagen.vorrang` prüft das nicht.
@nicht-modelliert 10004873/p11/abs1/z2/strich2, 10004873/p11/abs1/z2/strich3, 10004873/p11/abs1/z2/strich4: Die Voraussetzungen des Falls der übrigen Gemeinschaft (Unternehmer als Empfänger, Übergang der Steuerschuld, kein Unternehmen und keine beteiligte Betriebsstätte im anderen Mitgliedstaat) sind mit der Wahl des Falls vorab geklärt.
@nicht-modelliert 10004873/p11/abs1/z2a/litb/satz1, 10004873/p11/abs1/z2a/litb/strich1, 10004873/p11/abs1/z2a/litb/strich2: Die Voraussetzungen der lit b (keine Sonderregelung in einem Mitgliedstaat; Lieferung im Inland ausgeführt oder Beförderung endet im Inland, ohne Sitz in der EU) sind mit der Wahl des Falls vorab geklärt.

## Befunde

* **Der Schlussteil des Z 2a gilt sicher für lit b, für lit a ist es eine Lesart (`litA_ohne_lesart_offen`, `litA_nein_vereinfacht`):**
  „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“ steht nach lit b. Ob er auch lit a (Sonderregelung nach § 25b) erfasst,
  sagt der Wortlaut nicht. Das Modell trennt beide Fälle (`Fall.einfuhrVersandLitA`, `Fall.einfuhrVersandLitB`);
  für lit a ist die Lesart die Eingabe `Kontext.schlussteilAuchLitA` (Wertung), und bei `offen` bleibt der Ausgang
  `Ausgang.lesartOffen`.
* **Die vereinfachte Rechnung ist in den Fällen des § 19 Abs 1 Satz 2 und 1c ausgeschlossen (`vereinfachung_ausgeschlossen`):**
  § 11 Abs 6 Schlussteil Satz 3. In diesen Fällen, in Z 2a lit b und (nach der Lesart) lit a prüft das Modell nach den vollen
  Pflichtangaben, in den anderen Fällen nach `Rechnung.mangel`.
* **Die Fälle des § 19 sind an ihre Voraussetzungen gebunden (`satz2_braucht_auslandsunternehmer`, `abs1c_braucht_erfassung`):**
  Satz 2 gilt nicht für Bundesstraßen, § 3a Abs 11a und die Vermietung von Grundstücken (`Kontext.ausnahmeSatz2`) und nur, wenn der
  Leistende im Inland weder Unternehmen noch beteiligte Betriebsstätte hat (`Kontext.inlandBeteiligt`); Abs 1c setzt außerdem die
  inländische umsatzsteuerliche Erfassung des Empfängers voraus (`Kontext.empfaengerErfasst`). Sind sie nicht erfüllt, ist der
  Ausgang `Ausgang.fallGiltNicht`, nicht ein Ergebnis zum falschen Fall.
* **Eine inländische Betriebsstätte, die an der Leistung nicht beteiligt ist, ist ein eigener Fall:** Wohnsitz oder Betriebsstätte
  im Inland (`Kontext.leistenderInland`) schließt die Fälle des § 19 nicht aus; maßgebend ist die Beteiligung. Unmögliche Angaben
  (beteiligt, aber nichts im Inland) ergeben `Ausgang.unmoeglich` (`betriebsstaette_ohne_inland_unmoeglich`).
* **Ein inländischer Fall mit ausländischem Leistenden ist möglich** (Lieferung eines Ausländers mit Ort im Inland). Er wird nicht
  als widersprüchlich abgewiesen; `Fall.einfuhrVersandLitA` und `Fall.einfuhrVersandLitB` verlangen keinen bestimmten Sitz.
* **Der Vorrang der Anlage 3 gilt nur bei bestätigter Ausschließlichkeit (`nur_ausschliesslich_viereinhalbNeun`):** § 10 Abs 1a Satz 2
  ist eine notwendige Bedingung. Bei `nein` und bei fehlender Zuordnung gilt der anderweitig anwendbare Satz als Eingabe,
  einschließlich der 19 Prozent in Jungholz und Mittelberg (§ 10 Abs 4 gilt nach Satz 3 nur nicht, wo Abs 1a anzuwenden ist). Bei
  `offen` bleibt die Zuordnung offen (`Vorrang.wareOffen`). Fehlt der Alternativsatz, ist das ein eigener Ausgang
  (`Vorrang.alternativOffen`). Vor dem 1. Juli 2026 gibt es Abs 1a nicht; es gilt der anderweitige Satz auch vor 2026
  (`vor_stichtag_gilt_alternative`).
* **Annahme** (`pruefung`) — UStG § 11 Abs. 6 und § 19. Bezug zu #1045. Die Vollprüfung trennt den Ausschluss von der EU-Eigenschaft. Die bisherigen Rechnungspfade bleiben bestehen. Die Sachverhaltsmerkmale sind vorab zu belegen.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026): 61 Mutanten, 59 gültig, 59 getötet, 0 überlebt, 2 ungültig. Keine Zeile offen; Beispieldefinitionen (`muster`, `beispielBeleg`, `beispielOhneZahlung`) sind ausgenommen.

## Nicht modelliert

* Die Ausschlüsse der vereinfachten Rechnung kennt auch `UStG.Rechnung` (`Umstaende.sonderfall`); dieses Modul
  wählt den Weg weiter über `Kontext.voll`. Ferner: vollständige Kleinunternehmerprüfung (`Ausgang.kleinunternehmerGesondert`) und automatische Warenklassifikation.
-/
-- Modultabelle: Rechnungsmerkmale und Steuersatzwechsel | `satz2_braucht_auslandsunternehmer`, `abs1c_braucht_erfassung`, `vereinfachung_ausgeschlossen`, `litA_ohne_lesart_offen`, `litA_nein_vereinfacht`, `litA_ja_vollpruefung`, `keinAbzugAusland`, `betriebsstaette_ohne_inland_unmoeglich`, `schuldner_empfaenger_nur_unter_bedingung`, `vor_stichtag_gilt_alternative`, `nur_ausschliesslich_viereinhalbNeun`, `anlage3_ausschliesslich_viereinhalbNeun`


/- UStG §§ 11 Abs. 1 Z 2a, Abs. 6, 19 Abs. 1 Satz 2 und 1c, 3a Abs. 5. Stand 2026 nach § 28 Abs. 64. Österreichische
   Rechnungspflicht vorab geklärt, einschließlich Gutschrift. Keine Binnenmarktfälle nach Art. 11. Die Voraussetzungen der
   Fälle des § 19 stehen als Eingaben im Kontext. -/
namespace AustrianLawLean.UStG.Rechnungsfall
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Rechnung
open AustrianLawLean.UStG.Vorsteuer
open AustrianLawLean.UStG.OrtSonstigeLeistung

/-- Der Rechnungsfall. Z 2a ist in lit a (Sonderregelung § 25b im Inland) und lit b getrennt, weil der Schlussteil
    „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“ nach lit b steht. -/
inductive Fall where
  | inland | uebrigeEuRechnungspflicht
  | paragraph19Abs1Satz2 | paragraph19Abs1c
  /-- Z 2a lit a: Der Unternehmer nimmt die Sonderregelung nach § 25b im Inland in Anspruch. -/
  | einfuhrVersandLitA
  /-- Z 2a lit b. -/
  | einfuhrVersandLitB
  | sonstigerUebergang
  deriving DecidableEq, Repr

/-- Die fachlichen Eingaben. Die bisherigen RC-Schalter des Rechnungsmodells werden daraus abgeleitet. -/
structure Kontext where
  fall : Fall
  /-- Wohnsitz, Sitz oder Betriebsstätte des Leistenden im Inland (Rechnungsmodell). Auch ein ausländischer Leistender kann
      im Inland liefern, daher ist das beim Fall `inland` keine Bedingung. -/
  leistenderInland : Bool
  /-- Der leistende Unternehmer betreibt sein Unternehmen vom Inland aus oder hat im Inland eine an der Leistung beteiligte
      Betriebsstätte (Z 2 Strich 1; das Gegenteil ist § 19 Abs 1 Strich 1). -/
  inlandBeteiligt : Bool
  anUnternehmer : Bool
  abzugsrechtLeistender : Bool
  kleinunternehmer : Bool
  /-- Lesart (Wertung): Der Schlussteil „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“ erfasst auch lit a. -/
  schlussteilAuchLitA : Wertung
  /-- § 19 Abs 1 Satz 2 Klammer: Bundesstraßen, § 3a Abs 11a oder Vermietung von Grundstücken. -/
  ausnahmeSatz2 : Bool
  /-- § 19 Abs 1c: Der Empfänger ist im Inland für Zwecke der Umsatzsteuer erfasst. -/
  empfaengerErfasst : Bool
  deriving DecidableEq, Repr

/-- Hilfsprädikat: Fälle, in denen der Leistende im Inland nichts betreibt. -/
def Fall.auslandErforderlich : Fall → Bool
  | .paragraph19Abs1Satz2 | .paragraph19Abs1c => true
  | _ => false

/-- Die Voraussetzungen des Falls, soweit sie im Kontext stehen. -/
def Kontext.fallGilt (k : Kontext) : Bool :=
  match k.fall with
  | .uebrigeEuRechnungspflicht => k.inlandBeteiligt
  | .paragraph19Abs1Satz2 => !k.inlandBeteiligt && !k.ausnahmeSatz2
  | .paragraph19Abs1c => !k.inlandBeteiligt && k.empfaengerErfasst
  | _ => true

/-- Ob nach den vollen Pflichtangaben zu prüfen ist (Abs 6 ausgeschlossen): immer in den Fällen § 19 Abs 1 Satz 2 und 1c
    (Abs 6 Schlussteil Satz 3) und in Z 2a lit b; bei lit a nach der Lesart (`none` bei `offen`). -/
def Kontext.voll (k : Kontext) : Option Bool :=
  match k.fall with
  | .paragraph19Abs1Satz2 | .paragraph19Abs1c | .einfuhrVersandLitB => some true
  | .einfuhrVersandLitA =>
    match k.schlussteilAuchLitA with
    | .ja => some true
    | .nein => some false
    | .offen => none
  | .inland | .uebrigeEuRechnungspflicht | .sonstigerUebergang => some false

/-- Die Ausgänge der Prüfung, jeder mit einer Bedeutung. -/
inductive Ausgang where
  /-- Die Mängel der Rechnung und der Vorsteuerabzug des Beziehers. -/
  | geprueft (maengel : List Mangel) (abzug : Ergebnis)
  /-- Voraussetzungen des gewählten Falls (Betriebsstätte, Ausnahme, Erfassung) sind nicht erfüllt. -/
  | fallGiltNicht
  /-- Kleinunternehmerbefreiung (§ 6 Abs 1 Z 27): gesonderte Prüfung. -/
  | kleinunternehmerGesondert
  /-- Die Lesart zu Z 2a lit a ist offen. -/
  | lesartOffen
  /-- Die Angaben widersprechen sich (beteiligte Betriebsstätte, aber nichts im Inland). -/
  | unmoeglich
  deriving DecidableEq, Repr

private def umstaende (k : Kontext) : Umstaende :=
  let rc := match k.fall with
    | .inland | .einfuhrVersandLitA | .einfuhrVersandLitB => false
    | _ => true
  { leistenderInland := k.leistenderInland, anUnternehmer := k.anUnternehmer,
    vorsteuerabzugsrecht := k.abzugsrechtLeistender, kleinunternehmer := k.kleinunternehmer,
    reverseCharge := rc, reverseChargeEu := k.fall == .uebrigeEuRechnungspflicht, sonderfall := .keiner }

/-- § 11 Abs 1 Z 2 und Abs 1a: EU-Auslandsfall nur mit Übergang. § 12 Abs 1: Unternehmenseigenschaft des Empfängers für den
    Abzug separat von der Schuldnerschaft prüfen. Die Mängelliste deckt nur die Merkmale des Grundmodells ab.

    Annahme — UStG § 11 Abs. 6 und § 19. Bezug zu #1045. Die Vollprüfung trennt den Ausschluss von der EU-Eigenschaft. Die bisherigen Rechnungspfade bleiben bestehen. Die Sachverhaltsmerkmale sind vorab zu belegen.
    @key 10004873/p11/abs1/z2/strich1, 10004873/p11/abs1/z2a/lita, 10004873/p11/abs1/z2a/litb/s1,
         10004873/p11/abs6/s1/satz2, 10004873/p11/abs6/s1/satz3,
         10004873/p19/abs1/satz2, 10004873/p19/abs1/strich1, 10004873/p19/abs1/strich2, 10004873/p19/abs1c/satz1 -/
def pruefung (k : Kontext) (b : Bezug) : Ausgang :=
  if k.inlandBeteiligt && !k.leistenderInland then .unmoeglich
  else if !k.fallGilt then .fallGiltNicht
  else match k.voll with
  | none => .lesartOffen
  | some voll =>
    if k.kleinunternehmer then .kleinunternehmerGesondert
    else
      let u := umstaende k
      let fehler := if voll then mangelVoll u b.rechnung else mangel u b.rechnung
      let abzugAT : Ergebnis :=
        if k.fall == .uebrigeEuRechnungspflicht then .nichtAbziehbar .nichtImInland
        else if !k.anUnternehmer then .nichtAbziehbar .nichtFuerUnternehmen
        else
          -- Die Vollprüfung ersetzt nur die Rechnungsstufe in Vorsteuer.abzug.
          match abzug { b with umstaende := u } with
          | .abziehbar x =>
            if voll && !u.reverseCharge && !fehler.isEmpty then .nichtAbziehbar .rechnungMangelhaft
            else .abziehbar x
          | .nichtAbziehbar .zahlungFehlt =>
            if voll && !u.reverseCharge && !fehler.isEmpty then .nichtAbziehbar .rechnungMangelhaft
            else .nichtAbziehbar .zahlungFehlt
          | e => e
      .geprueft fehler abzugAT

/-- Notwendige Bedingungen des § 19 Abs 1 Satz 2: Wurde ein Ergebnis zum Fall geprüft, hat der Leistende im Inland weder Unternehmen
    noch beteiligte Betriebsstätte, und es liegt keine der Ausnahmen der Klammer vor. -/
theorem satz2_braucht_auslandsunternehmer (k : Kontext) (b : Bezug) (m : List Mangel) (e : Ergebnis)
    (h : k.fall = .paragraph19Abs1Satz2) (hg : pruefung k b = .geprueft m e) :
    k.inlandBeteiligt = false ∧ k.ausnahmeSatz2 = false := by
  unfold pruefung at hg
  by_cases h1 : (k.inlandBeteiligt && !k.leistenderInland) = true
  · simp [h1] at hg
  · by_cases h2 : k.fallGilt = true
    · simp only [Kontext.fallGilt, h, Bool.and_eq_true, Bool.not_eq_true'] at h2
      exact ⟨by simpa using h2.1, by simpa using h2.2⟩
    · simp [h1, h2] at hg

/-- Notwendige Bedingungen des § 19 Abs 1c Satz 1: Kein Unternehmen und keine beteiligte Betriebsstätte des Lieferers im
    Inland, und der Empfänger ist im Inland für Zwecke der Umsatzsteuer erfasst. -/
theorem abs1c_braucht_erfassung (k : Kontext) (b : Bezug) (m : List Mangel) (e : Ergebnis)
    (h : k.fall = .paragraph19Abs1c) (hg : pruefung k b = .geprueft m e) :
    k.inlandBeteiligt = false ∧ k.empfaengerErfasst = true := by
  unfold pruefung at hg
  by_cases h1 : (k.inlandBeteiligt && !k.leistenderInland) = true
  · simp [h1] at hg
  · by_cases h2 : k.fallGilt = true
    · simp only [Kontext.fallGilt, h, Bool.and_eq_true, Bool.not_eq_true'] at h2
      exact ⟨by simpa using h2.1, h2.2⟩
    · simp [h1, h2] at hg

/-- Abs 6 Schlussteil Satz 3 und Z 2a lit b Schlussteil: Wo die vereinfachte Rechnung ausgeschlossen ist, werden die vollen
    Pflichtangaben geprüft, auch bei einem Betrag unter 400 Euro. -/
theorem vereinfachung_ausgeschlossen (k : Kontext) (b : Bezug) (m : List Mangel) (e : Ergebnis)
    (h : k.fall = .paragraph19Abs1Satz2 ∨ k.fall = .paragraph19Abs1c ∨ k.fall = .einfuhrVersandLitB)
    (hg : pruefung k b = .geprueft m e) : m = mangelVoll (umstaende k) b.rechnung := by
  have hv : k.voll = some true := by rcases h with h | h | h <;> simp [Kontext.voll, h]
  unfold pruefung at hg
  simp only [hv] at hg
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  simp only [ite_true] at hg
  injection hg with h1 h2
  simp [← h1]

/-- Die Lesart zu lit a: Bleibt sie offen, bleibt der Ausgang offen. -/
theorem litA_ohne_lesart_offen (k : Kontext) (b : Bezug) (h : k.fall = .einfuhrVersandLitA)
    (hl : k.schlussteilAuchLitA = .offen) (hu : (k.inlandBeteiligt && !k.leistenderInland) = false) :
    pruefung k b = .lesartOffen := by
  have hv : k.voll = none := by simp [Kontext.voll, h, hl]
  have hf : k.fallGilt = true := by simp [Kontext.fallGilt, h]
  simp [pruefung, hu, hf, hv]

/-- Bejaht die Wertung, dass der Schlussteil auch lit a erfasst, sind die vollen Pflichtangaben zu prüfen. -/
theorem litA_ja_vollpruefung (k : Kontext) (b : Bezug) (m : List Mangel) (e : Ergebnis)
    (h : k.fall = .einfuhrVersandLitA) (hl : k.schlussteilAuchLitA = .ja)
    (hg : pruefung k b = .geprueft m e) : m = mangelVoll (umstaende k) b.rechnung := by
  have hv : k.voll = some true := by simp [Kontext.voll, h, hl]
  unfold pruefung at hg
  simp only [hv] at hg
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  simp only [ite_true] at hg
  injection hg with h1 h2
  simp [← h1]

/-- Verneint die Wertung, dass der Schlussteil auch lit a erfasst, bleibt die vereinfachte Rechnung nach Abs 6 möglich. -/
theorem litA_nein_vereinfacht (k : Kontext) (b : Bezug) (m : List Mangel) (e : Ergebnis)
    (h : k.fall = .einfuhrVersandLitA) (hl : k.schlussteilAuchLitA = .nein)
    (hg : pruefung k b = .geprueft m e) : m = mangel (umstaende k) b.rechnung := by
  have hv : k.voll = some false := by simp [Kontext.voll, h, hl]
  unfold pruefung at hg
  simp only [hv] at hg
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  simp only [Bool.false_eq_true, ite_false] at hg
  injection hg with h1 h2
  simp [← h1]

/-- Im Fall der übrigen Gemeinschaft ist die österreichische Vorsteuer nicht abziehbar. -/
theorem keinAbzugAusland (k : Kontext) (b : Bezug) (m : List Mangel) (e : Ergebnis)
    (h : k.fall = .uebrigeEuRechnungspflicht) (hg : pruefung k b = .geprueft m e) :
    e = .nichtAbziehbar .nichtImInland := by
  have hv : k.voll = some false := by simp [Kontext.voll, h]
  unfold pruefung at hg
  simp only [hv] at hg
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  split at hg <;> try contradiction
  simp only [h, beq_self_eq_true, ite_true] at hg
  injection hg with h1 h2
  exact h2.symm

/-- Beteiligte Betriebsstätte ohne jede Anknüpfung im Inland ist unmöglich. -/
theorem betriebsstaette_ohne_inland_unmoeglich (k : Kontext) (b : Bezug)
    (hb : k.inlandBeteiligt = true) (hi : k.leistenderInland = false) : pruefung k b = .unmoeglich := by
  simp [pruefung, hb, hi]

/-- Nur § 19 Abs 1 Satz 2. Unternehmerstatus nach § 3a Abs. 5 und öffentlich-rechtliche Eigenschaft dienen ausschließlich der
    Ermittlung des Schuldners. Sie begründen keinen Vorsteuerabzug. -/
inductive SchuldnerAusgang where
  | schuldner (s : Schuldner)
  /-- Die Empfängerart steht nicht fest. -/
  | empfaengerartOffen
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Satz 2 und Strich 1 und 2: Der Empfänger schuldet die Steuer nur bei einer sonstigen Leistung oder Werklieferung
    außerhalb der Ausnahmen der Klammer, wenn der Leistende im Inland weder Unternehmen noch beteiligte Betriebsstätte hat und der
    Empfänger Unternehmer nach § 3a Abs 5 Z 1 und 2 oder juristische Person des öffentlichen Rechts mit Z 3 ist. Sonst bleibt der
    Unternehmer Schuldner (Abs 1 Satz 1) und der weitere Weg (Abs 1a ff.) bleibt außer Betracht.
    @key 10004873/p19/abs1/satz2, 10004873/p19/abs1/strich1, 10004873/p19/abs1/strich2 -/
def schuldnerAusland (art : Option Empfaenger) (jpoer ausnahmeSatz2 inlandBeteiligt : Bool) : SchuldnerAusgang :=
  match (if jpoer then some true else art.map (· == .unternehmer)) with
  | none => .empfaengerartOffen
  | some erfasst => .schuldner (steuerschuldner
      { sonstigeOderWerk := !ausnahmeSatz2, leistenderAusland := !inlandBeteiligt, empfaengerUnternehmer := erfasst })

/-- Notwendige Bedingung: Schuldner ist der Empfänger nur außerhalb der Ausnahmen und ohne Unternehmen oder beteiligte
    Betriebsstätte des Leistenden im Inland. -/
theorem schuldner_empfaenger_nur_unter_bedingung (art : Option Empfaenger) (jpoer a i : Bool)
    (h : schuldnerAusland art jpoer a i = .schuldner .empfaenger) : a = false ∧ i = false := by
  unfold schuldnerAusland at h
  split at h <;> try contradiction
  simp only [SchuldnerAusgang.schuldner.injEq, steuerschuldner] at h
  revert h
  cases a <;> cases i <;> simp

private def muster (f : Fall) : Kontext :=
  { fall := f, leistenderInland := !f.auslandErforderlich, inlandBeteiligt := !f.auslandErforderlich,
    anUnternehmer := true, abzugsrechtLeistender := !f.auslandErforderlich, kleinunternehmer := false,
    schlussteilAuchLitA := .ja, ausnahmeSatz2 := false, empfaengerErfasst := true }
private def beispielBeleg : Bezug :=
  { rechnung := { gesamtbetrag := 30000, nummer := false }, steuer := 5000, umstaende := { sonderfall := .keiner } }
/-- Ein Bezug mit vollständiger Rechnung, bei dem allein die Zahlung fehlt. -/
private def beispielOhneZahlung : Bezug :=
  { rechnung := { gesamtbetrag := 30000, uidLeistender := true }, steuer := 5000, umstaende := { sonderfall := .keiner }, istbesteuerer := true }

example : (match pruefung (muster .uebrigeEuRechnungspflicht) beispielBeleg with | .geprueft _ e => some e | _ => none) =
      some (.nichtAbziehbar .nichtImInland) ∧
    pruefung { (muster .paragraph19Abs1Satz2) with leistenderInland := false, inlandBeteiligt := false, anUnternehmer := false } beispielBeleg = .geprueft (mangelVoll (umstaende (muster .paragraph19Abs1Satz2)) beispielBeleg.rechnung)
        (.nichtAbziehbar .nichtFuerUnternehmen) ∧
    pruefung { (muster .paragraph19Abs1Satz2) with inlandBeteiligt := true, leistenderInland := true } beispielBeleg = .fallGiltNicht ∧
    pruefung { (muster .paragraph19Abs1Satz2) with ausnahmeSatz2 := true } beispielBeleg = .fallGiltNicht ∧
    pruefung { (muster .paragraph19Abs1c) with empfaengerErfasst := false } beispielBeleg = .fallGiltNicht ∧
    pruefung { (muster .paragraph19Abs1Satz2) with inlandBeteiligt := true, leistenderInland := false } beispielBeleg = .unmoeglich ∧
    pruefung { (muster .inland) with kleinunternehmer := true } beispielBeleg = .kleinunternehmerGesondert ∧
    -- Betriebsstätte im Inland ohne Beteiligung: Fall des § 19 bleibt möglich.
    (pruefung { (muster .paragraph19Abs1Satz2) with leistenderInland := true } beispielBeleg ≠ .fallGiltNicht) := by decide

example :
    (match pruefung (muster .einfuhrVersandLitB) {beispielBeleg with imInland := false} with | .geprueft _ e => some e | _ => none) =
      some (.nichtAbziehbar .nichtImInland) ∧
    (match pruefung (muster .einfuhrVersandLitB) {beispielBeleg with fahrzeug := .pkw} with | .geprueft _ e => some e | _ => none) =
      some (.nichtAbziehbar .personenkraftwagen) ∧
    (match pruefung (muster .einfuhrVersandLitB) beispielBeleg with | .geprueft _ e => some e | _ => none) =
      some (.nichtAbziehbar .rechnungMangelhaft) ∧
    -- lit a: Die Lesart entscheidet, ob die vereinfachte Rechnung nach Abs 6 genügt.
    (match pruefung { (muster .einfuhrVersandLitA) with schlussteilAuchLitA := .nein } beispielBeleg with
      | .geprueft m _ => some m | _ => none) = some (mangel (umstaende (muster .einfuhrVersandLitA)) beispielBeleg.rechnung) ∧
    pruefung { (muster .einfuhrVersandLitA) with schlussteilAuchLitA := .offen } beispielBeleg = .lesartOffen ∧
    -- Fehlt allein die Zahlung, bleibt es dabei; sind zugleich Angaben mangelhaft, ist die Rechnung mangelhaft.
    pruefung (muster .einfuhrVersandLitB) beispielOhneZahlung = .geprueft [] (.nichtAbziehbar .zahlungFehlt) ∧
    (match pruefung (muster .einfuhrVersandLitB) { beispielOhneZahlung with rechnung := { gesamtbetrag := 30000, uidLeistender := true, nummer := false } } with
      | .geprueft _ e => some e | _ => none) = some (.nichtAbziehbar .rechnungMangelhaft) ∧
    -- lit a mit bejahter Lesart prüft voll, mit verneinter nach Abs 6 (Betrag unter 400 Euro).
    (match pruefung { (muster .einfuhrVersandLitA) with schlussteilAuchLitA := .ja } beispielBeleg with
      | .geprueft m _ => some m | _ => none) =
        some (mangelVoll (umstaende (muster .einfuhrVersandLitA)) beispielBeleg.rechnung) := by decide

example : schuldnerAusland (empfaengerart .nein false) true false false = .schuldner .empfaenger ∧
    schuldnerAusland (empfaengerart .nein false) false false false = .schuldner .leistender ∧
    schuldnerAusland (empfaengerart .nein true) false false false = .schuldner .empfaenger ∧
    schuldnerAusland none false false false = .empfaengerartOffen ∧
    -- Ausnahme der Klammer und beteiligte Betriebsstätte: der Leistende bleibt Schuldner.
    schuldnerAusland (empfaengerart .ja false) false true false = .schuldner .leistender ∧
    schuldnerAusland (empfaengerart .ja false) false false true = .schuldner .leistender ∧
    schuldnerAusland (empfaengerart .ja false) false false false = .schuldner .empfaenger ∧
    kleinbetrag (umstaende (muster .inland)) { gesamtbetrag := 40000 } = true ∧
    kleinbetrag (umstaende (muster .inland)) { gesamtbetrag := 40001 } = false ∧
    (match pruefung (muster .inland) beispielBeleg with | .geprueft _ e => some e | _ => none) = some (.abziehbar 5000) ∧
    (match pruefung (muster .paragraph19Abs1Satz2) beispielBeleg with | .geprueft m _ => some (m.contains .nummerFehlt) | _ => none) =
      some true ∧
    (match pruefung (muster .paragraph19Abs1Satz2) beispielBeleg with | .geprueft _ e => some e | _ => none) = some (.abziehbar 5000) := by decide
end AustrianLawLean.UStG.Rechnungsfall

/- UStG § 10 Abs. 1a, § 28 Abs. 69 und Anlage 3 (BGBl. I Nr. 37/2026). Stand ab 2026. Nur steuerpflichtige Lieferungen und
   Einfuhren; Einfuhren nach § 26a gehören nicht hierher (Aufrufer). Ereignisdatum, nicht Rechnungsdatum.
   Warenklassifikation vorab geprüft. -/
namespace AustrianLawLean.UStG.Anlagen
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Steuersatz

/-- Die anderweitig anwendbaren Sätze, wenn Anlage 3 nicht gilt (Eingabe). -/
inductive SonstigerSatz where
  | normal | zehn | dreizehn
  /-- § 10 Abs 4: 19 % in Jungholz und Mittelberg (gilt nach Abs 4 Satz 3 nicht, wo Abs 1a anzuwenden ist). -/
  | jungholzMittelberg
  deriving DecidableEq, Repr

def SonstigerSatz.satz : SonstigerSatz → Satz
  | .normal => .normal
  | .zehn => .zehn
  | .dreizehn => .dreizehn
  | .jungholzMittelberg => .jungholzMittelberg

/-- Keine Zuordnung zur Anlage 3 wird ausdrücklich von fehlenden Angaben unterschieden. Eine ungültige Ziffer hat einen eigenen
    Ausgang. -/
inductive Zuordnung where
  | keine | offen | position (z : Nat) (ausschliesslich : Wertung)
  deriving DecidableEq, Repr

def Zuordnung.gueltig : Zuordnung → Bool
  | .position z _ => Anlage.drei.hatZiffer z
  | _ => true

/-- Die Ausgänge, jeder mit einer Bedeutung. -/
inductive Vorrang where
  | satz (s : Satz)
  /-- Zuordnung oder Ausschließlichkeit stehen nicht fest. -/
  | wareOffen
  /-- Anlage 3 gilt nicht, der anderweitige Satz wurde nicht angegeben. -/
  | alternativOffen
  | datumUngueltig
  | zifferUngueltig
  deriving DecidableEq, Repr

/-- Der anderweitige Satz, soweit angegeben. -/
def alternative (sonst : Option SonstigerSatz) : Vorrang :=
  match sonst with
  | some s => .satz s.satz
  | none => .alternativOffen

/-- Der Satz nach dem Vorrang der Anlage 3: ab 1. Juli 2026 (Ereignisdatum) 4,9 %, wenn die Ware der Anlage 3 zugeordnet und die
    Ausschließlichkeit bestätigt ist (Abs 1a Satz 2: „nur, wenn“). Bei `nein`, ohne Zuordnung und vor dem Stichtag gilt der
    anderweitige Satz (Eingabe, auch Abs 4: dort greift Abs 1a nicht, Abs 4 Satz 3). Bei `offen` bleibt die Zuordnung offen.

    Modellabweichung — UStG § 10 Abs. 1a und Anlage 3. Der bisherige pauschale Vorrang der Anlage 3 wird auf bestätigte Ausschließlichkeit begrenzt. Bei .nein kommt nur ein gesondert bestimmter Alternativsatz in Betracht. Bei .offen bleibt der Satz offen.
    @key 10004873/p10/abs1a/satz1, 10004873/p10/abs1a/satz2, 10004873/p10/abs4/satz3 -/
def vorrang (tag : Datum) (ware : Zuordnung) (sonst : Option SonstigerSatz) : Vorrang :=
  if !tag.gueltig then .datumUngueltig
  else if !ware.gueltig then .zifferUngueltig
  else if tag.lt ⟨2026,7,1⟩ then alternative sonst
  else match ware with
    | .offen => .wareOffen
    | .keine => alternative sonst
    | .position _ .offen => .wareOffen
    | .position _ .nein => alternative sonst
    | .position _ .ja => .satz .viereinhalbNeun

/-- Vor dem 1. Juli 2026 gibt es Abs 1a nicht: Es gilt der anderweitige Satz, auch vor 2026. -/
theorem vor_stichtag_gilt_alternative (d : Datum) (w : Zuordnung) (s : Option SonstigerSatz)
    (hw : w.gueltig = true) (hg : d.gueltig = true) (h : d.lt ⟨2026,7,1⟩ = true) :
    vorrang d w s = alternative s := by simp [vorrang, hg, hw, h]

/-- Notwendige Bedingung (§ 10 Abs 1a Satz 2, Anwendung ab dem Stichtag): 4,9 % gibt es nur bei einer Position der Anlage 3 mit
    bestätigter Ausschließlichkeit. -/
theorem nur_ausschliesslich_viereinhalbNeun (d : Datum) (w : Zuordnung) (s : Option SonstigerSatz)
    (h : vorrang d w s = .satz .viereinhalbNeun) :
    (∃ z, w = .position z .ja) ∧ d.lt ⟨2026,7,1⟩ = false := by
  unfold vorrang at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  have hs : ∀ s : Option SonstigerSatz, alternative s ≠ .satz .viereinhalbNeun := by
    intro s
    cases s with
    | none => simp [alternative]
    | some x => cases x <;> simp [alternative, SonstigerSatz.satz]
  split at h
  · exact absurd h (hs _)
  · rename_i hlt
    refine ⟨?_, by simpa using hlt⟩
    cases w with
    | keine => exact absurd h (hs _)
    | offen => simp at h
    | position z v =>
      cases v with
      | ja => exact ⟨z, rfl⟩
      | nein => exact absurd h (hs _)
      | offen => simp at h

/-- Lieferung und Einfuhr der Waren der Anlage 3 mit bestätigter Ausschließlichkeit: 4,9 %, am Stichtag. -/
theorem anlage3_ausschliesslich_viereinhalbNeun (z : Nat) (h : Anlage.drei.hatZiffer z = true) :
    vorrang ⟨2026,7,1⟩ (.position z .ja) none = .satz .viereinhalbNeun ∧
    satzLieferung .drei z false .ja = some .viereinhalbNeun ∧
    satzEinfuhr .drei .ja = some .viereinhalbNeun := by
  have g : Datum.gueltig ⟨2026,7,1⟩ = true := by decide
  have l : Datum.lt ⟨2026,7,1⟩ ⟨2026,7,1⟩ = false := by decide
  simp [vorrang, Zuordnung.gueltig, g, l, h, satzLieferung, satzEinfuhr]

example : satzEinfuhr .drei .nein = none ∧ satzEinfuhr .drei .offen = none ∧
    satzLieferung .drei 1 false .nein = none ∧ satzLieferung .drei 1 false .offen = none ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .offen) (some .zehn) = .wareOffen ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .nein) (some .zehn) = .satz .zehn ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .nein) (some .jungholzMittelberg) = .satz .jungholzMittelberg ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .nein) none = .alternativOffen ∧
    vorrang ⟨2026,7,1⟩ .offen (some .zehn) = .wareOffen ∧
    vorrang ⟨2026,7,1⟩ .keine none = .alternativOffen := by decide

example : vorrang ⟨2026,6,30⟩ (.position 99 .ja) (some .zehn) = .zifferUngueltig ∧
    vorrang ⟨2026,13,1⟩ .keine (some .normal) = .datumUngueltig ∧
    vorrang ⟨1990,1,1⟩ .keine (some .normal) = .satz .normal := by decide

example : vorrang ⟨2026,6,30⟩ (.position 1 .ja) (some .zehn) = .satz .zehn ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .ja) (some .zehn) = .satz .viereinhalbNeun ∧
    vorrang ⟨2026,7,1⟩ .keine (some .normal) = .satz .normal ∧
    vorrang ⟨2026,7,1⟩ (.position 13 .ja) (some .zehn) = .zifferUngueltig ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .offen) (some .zehn) = .wareOffen := by decide
end AustrianLawLean.UStG.Anlagen

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Lieferung: Gleichstellung, Plattformen, Werklieferung, Ort und Reihengeschäft (§ 3 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 3 (`NOR40219073`).

Künftige Fassung (ab 1. Jänner 2027): § 3 `NOR40282575`.

Zitate:
* **§ 3 UStG 1994:**
  * § 3 Abs 1 Satz 1: „Lieferungen sind Leistungen, durch die ein Unternehmer den Abnehmer oder in dessen Auftrag einen Dritten befähigt, im eigenen Namen über einen Gegenstand zu verfügen.“
  * § 3 Abs 1 Satz 2: „Die Verfügungsmacht über den Gegenstand kann von dem Unternehmer selbst oder in dessen Auftrag durch einen Dritten verschafft werden.“
  * § 3 Abs 2 Satz 1: „Einer Lieferung gegen Entgelt gleichgestellt wird die Entnahme eines Gegenstandes durch einen Unternehmer aus seinem Unternehmen“
  * § 3 Abs 2 Strich 1: „für Zwecke, die außerhalb des Unternehmens liegen,“
  * § 3 Abs 2 Strich 2: „für den Bedarf seines Personals, sofern keine Aufmerksamkeiten vorliegen, oder“
  * § 3 Abs 2 Strich 3: „für jede andere unentgeltliche Zuwendung, ausgenommen Geschenke von geringem Wert und Warenmuster für Zwecke des Unternehmens.“
  * § 3 Abs 2 Schlussteil: „Eine Besteuerung erfolgt nur dann, wenn der Gegenstand oder seine Bestandteile zu einem vollen oder teilweisen Vorsteuerabzug berechtigt haben.“
  * § 3 Abs 3 Satz 1: „Beim Kommissionsgeschäft liegt zwischen dem Kommittenten und dem Kommissionär eine Lieferung vor.“
  * § 3 Abs 3 Satz 2: „Bei der Verkaufskommission gilt die Lieferung des Kommittenten erst mit der Lieferung durch den Kommissionär als ausgeführt.“
  * § 3 Abs 3a Z 1: „Unternehmer, die Einfuhr-Versandhandelsumsätze (§ 3 Abs. 8a), bei denen der Einzelwert der Waren je Sendung 150 Euro nicht übersteigt, durch die Nutzung einer elektronischen Schnittstelle, beispielsweise eines Marktplatzes, einer Plattform, eines Portals oder Ähnlichem, unterstützen, werden behandelt, als ob sie diese Gegenstände selbst erhalten und geliefert hätten.“
  * § 3 Abs 3a Z 2: „Unternehmer, die die Lieferung von Gegenständen innerhalb der Gemeinschaft durch einen Unternehmer, der im Gemeinschaftsgebiet weder sein Unternehmen betreibt noch eine Betriebsstätte hat, an einen Nichtunternehmer durch die Nutzung einer elektronischen Schnittstelle, beispielsweise eines Marktplatzes, einer Plattform, eines Portals oder Ähnlichem, unterstützen, werden behandelt, als ob sie diese Gegenstände selbst erhalten und geliefert hätten.“
  * § 3 Abs 3a Z 2 idF BGBl. I Nr. 129/2026, für Umsätze nach dem 31. Dezember 2026 (§ 28 Abs 72 Z 1): statt „an einen Nichtunternehmer“ heißt es „an einen Abnehmer gemäß Art. 3 Abs. 4“.
  * § 3 Abs 4 Satz 1: „Hat der Unternehmer die Bearbeitung oder die Verarbeitung eines vom Auftraggeber beigestellten Gegenstandes übernommen und verwendet er hiebei Stoffe, die er selbst beschafft, so ist die Leistung als Lieferung anzusehen, wenn es sich bei den Stoffen nicht nur um Zutaten oder sonstige Nebensachen handelt (Werklieferung).“
  * § 3 Abs 4 Satz 2: „Das gilt auch dann, wenn die Gegenstände mit dem Grund und Boden fest verbunden werden.“
  * § 3 Abs 5 Satz 1: „Hat ein Abnehmer dem Lieferer die Nebenerzeugnisse oder Abfälle, die bei der Bearbeitung oder Verarbeitung des ihm übergebenen Gegenstandes entstehen, zurückzugeben, so beschränkt sich die Lieferung auf den Gehalt des Gegenstandes an den Bestandteilen, die dem Abnehmer verbleiben.“
  * § 3 Abs 5 Satz 2: „Das gilt auch dann, wenn der Abnehmer an Stelle der bei der Bearbeitung oder Verarbeitung entstehenden Nebenerzeugnisse oder Abfälle Gegenstände gleicher Art zurückgibt, wie sie in seinem Unternehmen regelmäßig anfallen.“
  * § 3 Abs 6: „Als Bearbeitung oder Verarbeitung gilt jede Behandlung des Gegenstandes, durch welche nach der Verkehrsauffassung ein neues Verkehrsgut (ein Gegenstand anderer Marktgängigkeit) entsteht.“
  * § 3 Abs 7: „Eine Lieferung wird dort ausgeführt, wo sich der Gegenstand zur Zeit der Verschaffung der Verfügungsmacht befindet.“
  * § 3 Abs 8 Satz 1: „Wird der Gegenstand der Lieferung durch den Lieferer oder den Abnehmer befördert oder versendet, so gilt die Lieferung dort als ausgeführt, wo die Beförderung oder Versendung an den Abnehmer oder in dessen Auftrag an einen Dritten beginnt.“
  * § 3 Abs 8 Satz 2: „Versenden liegt vor, wenn der Gegenstand durch einen Frachtführer oder Verfrachter befördert oder eine solche Beförderung durch einen Spediteur besorgt wird.“
  * § 3 Abs 8 Satz 3: „Die Versendung beginnt mit der Übergabe des Gegenstandes an den Spediteur, Frachtführer oder Verfrachter.“
  * § 3 Abs 8a Satz 1: „Beim Einfuhr-Versandhandel gilt die Lieferung als dort ausgeführt, wo die Beförderung oder Versendung endet, wenn“
  * § 3 Abs 8a lit a: „der Gegenstand in einem anderen Mitgliedstaat eingeführt wird, als jenem, in dem die Beförderung oder Versendung endet, oder“
  * § 3 Abs 8a lit b: „der Unternehmer die Sonderregelung gemäß § 25b in Anspruch nimmt.“
  * § 3 Abs 8a Schlussteil Satz 1: „Ein Einfuhr-Versandhandel liegt vor bei Lieferungen an einen Abnehmer gemäß Art. 3 Abs. 4, bei denen Gegenstände durch den Lieferer oder für dessen Rechnung vom Drittlandsgebiet in einen Mitgliedstaat versandt oder befördert werden, einschließlich jene, an deren Beförderung oder Versendung der Lieferer indirekt beteiligt ist.“
  * § 3 Abs 8a Schlussteil Satz 2: „Dies gilt nicht für die Lieferung neuer Fahrzeuge.“
  * § 3 Abs 8a Schlussteil Satz 3: „Bei verbrauchsteuerpflichtigen Waren gilt dies nur für Lieferungen an Nichtunternehmer, die keine juristischen Personen sind.“
  * § 3 Abs 9: „Gelangt der Gegenstand der Lieferung bei der Beförderung oder Versendung an den Abnehmer oder in dessen Auftrag an einen Dritten aus dem Drittlandsgebiet in das Gebiet eines Mitgliedstaates, so ist diese Lieferung als im Einfuhrland ausgeführt zu behandeln, wenn der Lieferer oder sein Beauftragter Schuldner der bei der Einfuhr zu entrichtenden Umsatzsteuer ist.“
  * § 3 Abs 10: „Ein Tausch liegt vor, wenn das Entgelt für eine Lieferung in einer Lieferung besteht.“
  * § 3 Abs 11: „Wird ein Gegenstand an Bord eines Schiffes, in einem Luftfahrzeug oder in einer Eisenbahn während einer Beförderung innerhalb der Gemeinschaft geliefert, so gilt der Abgangsort des jeweiligen Personenbeförderungsmittels im Gemeinschaftsgebiet als Ort der Lieferung.“
  * § 3 Abs 12 Satz 1: „Als Beförderung innerhalb des Gemeinschaftsgebiets im Sinne des Abs. 11 gilt die Beförderung oder der Teil der Beförderung zwischen dem Abgangsort und dem Ankunftsort des Beförderungsmittels im Gemeinschaftsgebiet ohne Zwischenaufenthalt außerhalb des Gemeinschaftsgebiets.“
  * § 3 Abs 12 Satz 2: „Abgangsort im Sinne des ersten Satzes ist der erste Ort innerhalb des Gemeinschaftsgebiets, an dem Reisende in das Beförderungsmittel einsteigen können.“
  * § 3 Abs 12 Satz 3: „Ankunftsort im Sinne des ersten Satzes ist der letzte Ort innerhalb des Gemeinschaftsgebiets, an dem Reisende das Beförderungsmittel verlassen können.“
  * § 3 Abs 12 Satz 4: „Hin- und Rückfahrt gelten als gesonderte Beförderungen.“
  * § 3 Abs 13 Satz 1: „Die Lieferung von“
  * § 3 Abs 13 Strich 1: „Gas über ein Erdgasnetz im Gebiet der Gemeinschaft oder jedes an ein solches Netz angeschlossene Netz,“
  * § 3 Abs 13 Strich 2: „Elektrizität,“
  * § 3 Abs 13 Strich 3: „Wärme oder Kälte über Wärme- oder Kältenetze“
  * § 3 Abs 13 Schlussteil Satz 1: „an einen Unternehmer, dessen Haupttätigkeit in Bezug auf den Erwerb dieser Gegenstände in deren Weiterlieferung besteht und dessen eigener Verbrauch dieser Gegenstände von untergeordneter Bedeutung ist, gilt dort ausgeführt, wo der Abnehmer sein Unternehmen betreibt.“
  * § 3 Abs 13 Schlussteil Satz 2: „Wird die Lieferung jedoch an die Betriebsstätte des Unternehmers ausgeführt, so ist stattdessen der Ort der Betriebsstätte maßgebend.“
  * § 3 Abs 14 Satz 1: „Fällt die Lieferung von“
  * § 3 Abs 14 Strich 1: „Gas über ein Erdgasnetz im Gebiet der Gemeinschaft oder jedes an ein solches Netz angeschlossene Netz,“
  * § 3 Abs 14 Strich 2: „Elektrizität,“
  * § 3 Abs 14 Strich 3: „Wärme oder Kälte über Wärme- oder Kältenetze“
  * § 3 Abs 14 Schlussteil Satz 1: „nicht unter Abs. 13, so gilt die Lieferung dort ausgeführt, wo der Abnehmer die Gegenstände tatsächlich nutzt und verbraucht.“
  * § 3 Abs 14 Schlussteil Satz 2: „Soweit die Gegenstände von diesem Abnehmer nicht tatsächlich verbraucht werden, gelten sie an dem Ort genutzt oder verbraucht, wo der Abnehmer den Sitz seiner wirtschaftlichen Tätigkeit oder eine Betriebsstätte hat, an die die Gegenstände geliefert werden.“
  * § 3 Abs 14 Schlussteil Satz 3: „In Ermangelung eines solchen Sitzes oder einer solchen Betriebsstätte gelten sie an seinem Wohnsitz oder seinem gewöhnlichen Aufenthalt genutzt oder verbraucht.“
  * § 3 Abs 15 Z 1 Satz 1: „Bei Reihengeschäften wird die Beförderung oder Versendung folgender Lieferung zugeordnet:“
  * § 3 Abs 15 Z 1 lit a: „der Lieferung durch den ersten Lieferer in der Reihe, wenn er die Gegenstände befördert oder versendet;“
  * § 3 Abs 15 Z 1 lit b: „der Lieferung durch den Zwischenhändler, wenn er seinem Lieferer die Umsatzsteuer-Identifikationsnummer mitgeteilt hat, die ihm vom Mitgliedstaat, aus dem die Gegenstände befördert oder versandt werden, erteilt wurde;“
  * § 3 Abs 15 Z 1 lit c: „der Lieferung an den Zwischenhändler, wenn kein Fall der lit. b vorliegt;“
  * § 3 Abs 15 Z 1 lit d: „der Lieferung an den letzten Abnehmer (Empfänger), wenn er die Gegenstände befördert oder versendet.“
  * § 3 Abs 15 Z 2: „Bei Anwendung von Abs. 3a wird die Beförderung oder Versendung abweichend von Z 1 der Lieferung durch den Unternehmer gemäß Abs. 3a Z 1 bzw. 2 zugeordnet.“
  * § 3 Abs 15 Z 3: „Lieferungen in der Reihe vor der Lieferung, der die Beförderung oder Versendung zugeordnet wird, gelten dort als ausgeführt, wo die Beförderung oder Versendung beginnt.“
  * § 3 Abs 15 Z 4: „Lieferungen in der Reihe nach der Lieferung, der die Beförderung oder Versendung zugeordnet wird, gelten dort als ausgeführt, wo die Beförderung oder Versendung endet.“
  * § 3 Abs 15 Z 5: „Ein Reihengeschäft liegt vor, wenn dieselben Gegenstände nacheinander geliefert werden und diese Gegenstände unmittelbar vom ersten Lieferer bis zum letzten Abnehmer (Empfänger) in der Reihe befördert oder versandt werden.“
  * § 3 Abs 15 Z 6: „Zwischenhändler ist ein Lieferer innerhalb der Reihe (mit Ausnahme des ersten Lieferers), der die Gegenstände befördert oder versendet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §3“, 0 Treffer. Das heißt nur, dass unter dieser Norm im
RIS (Justiz) nichts verzeichnet ist; ob Rechtsprechung die Bestimmung anders zitiert, ist nicht geprüft. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen (nicht entschieden, im Modell sichtbar):

**Wortlautfragen:**
* Abs 8a und Abs 9 können beim Versand aus dem Drittland verschiedene Orte nennen (Ende der Beförderung bzw. Einfuhrland); der Text sagt nicht, welche Regel vorgeht. Das Modell liefert alle anwendbaren Orte als Liste (`ortskandidatenEinfuhr`, `ortsregeln_ohne_rangfolge`).
* Abs 14 Satz 2 nennt „den Sitz seiner wirtschaftlichen Tätigkeit oder eine Betriebsstätte hat, an die die Gegenstände geliefert werden“; welcher von beiden bei Vorliegen beider vorgeht, sagt der Text nicht. Das Modell nimmt die belieferte Betriebsstätte zuerst (Annahme).
* Abs 15 Z 1 lit b setzt voraus, dass der Zwischenhändler seinem Lieferer die UID des Abgangsstaates mitgeteilt hat; ob Mitteilung einer anderen UID genügt, regelt der Text nicht (die Eingabe `uidAbgangsstaatMitgeteilt` ist eine Tatsache).

## Befunde

* **Entnahmen werden nur besteuert, wenn der Gegenstand zum Vorsteuerabzug berechtigte (`ohne_vorsteuerabzug_keine_besteuerung`):** Die Gleichstellung (Abs 2 Satz 1) ist von der Besteuerung (letzter Satz) getrennt. Aufmerksamkeiten, Geschenke geringen Werts und Warenmuster gehören nicht zur Gleichstellung (`aufmerksamkeit_nicht_gleichgestellt`).
* **Die 150-Euro-Grenze gilt einschließlich (`plattform_grenze_einschliesslich`):** 150 Euro (15 000 Cent) pro Sendung sind noch erfasst, 150,01 Euro nicht.
* **Reihengeschäft: genau eine Lieferung ist bewegt (`bewegte_lieferung_in_der_reihe`), die davor beginnen und die danach enden am Ende (`ort_vor_bewegter`, `ort_nach_bewegter`).** Bei Beförderung durch den Zwischenhändler entscheidet die UID des Abgangsstaates (`zwischenhaendler_mit_uid_bewegt_eigene_lieferung`).
* **Hin- und Rückfahrt sind zwei Beförderungen (`hin_und_rueck_zwei_befoerderungen`);** ein Zwischenaufenthalt außerhalb des Gemeinschaftsgebiets trennt eine Fahrt in zwei Teile (`zwischenaufenthalt_trennt_teile`).
* **Gas, Strom und Wärme: Der Wiederverkäufer hat den Ort seines Unternehmens oder seiner belieferten Betriebsstätte (`wiederverkaeufer_unternehmensort`);** ob jemand Wiederverkäufer ist, ist eine Wertung (`offen` ergibt keinen Ort, `energie_offen_ohne_ort`).

**Annahmen:** Orte sind ein beliebiger Typ (die Gebietszuordnung In- oder Ausland, Gemeinschaftsgebiet ist Eingabe). Tatsachen sind Pflichtfelder; unbestimmte Begriffe (Aufmerksamkeit, geringer Wert, „nicht nur Zutaten“, neues Verkehrsgut, Wiederverkäufer) sind `Wertung` mit Voreinstellung `.offen`. Beträge in Cent.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 64 Mutanten, 59 gültig, 59 getötet, 0 überlebt, 5 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `feste_verbindung_unerheblich` (Unerheblichkeitssatz), `befoerderung_verlegt_ort`, `ohne_befoerderung_lage`, `energie_offen_ohne_ort` (definitionsnahe Aussagen über Auswahl und `none`-Zweige, durch `rfl` bewiesen; die Mutanten der zugehörigen Definitionen werden von anderen Sätzen getötet).
* Definitionen ohne gültigen Mutanten: `lieferort`, `teile`, `hinUndRueck`, `bordlieferungOrt`: das Werkzeug erzeugt keinen gültigen Mutanten (Typen oder Strukturfelder verhindern ihn); `lieferort` wurde von Hand mutiert (`getD lage` zu `lage`) und von `befoerderung_verlegt_ort` getötet.

`tools/mutiere.py` (30. Dezember 2026, nur `schnittstelleZ2Greift`): 14 Mutanten, 14 gültig, 14 getötet.

## Nicht modelliert

* @nicht-modelliert p3/abs1: Die Begriffsbestimmung der Lieferung (Befähigung zur Verfügung im eigenen Namen, auch durch Dritte) ist eine Wertung des Sachverhalts ohne Rechenschritt; das Modell nimmt die Lieferung als gegeben an und prüft Folgeregeln.
* @nicht-modelliert p3/abs8/satz2-3: Begriff des Versendens und Beginn der Versendung (Übergabe an Spediteur, Frachtführer oder Verfrachter) ist Tatsachenwürdigung; der Beginnort ist Eingabe von `lieferort`.
* @nicht-modelliert p3/abs15/z5-6: Die Begriffe Reihengeschäft und Zwischenhändler sind Eingaben (`istReihengeschaeft` rechnet nur die beiden genannten Merkmale; der Zwischenhändler ist die Person `k` im Beförderer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 UStG 1994 | `ohne_vorsteuerabzug_keine_besteuerung`, `aufmerksamkeit_nicht_gleichgestellt`, `plattform_grenze_einschliesslich`, `feste_verbindung_unerheblich`, `lieferumfang_hoechstens_gehalt`

namespace AustrianLawLean.UStG.Lieferung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Tausch (Abs 10) -/

/-- Worin das Entgelt für eine Lieferung oder sonstige Leistung besteht. -/
inductive Entgeltart where
  /-- Geld -/
  | geld
  /-- eine Lieferung -/
  | lieferung
  /-- eine sonstige Leistung -/
  | sonstigeLeistung
  deriving DecidableEq, Repr

/-- Abs 10: Ein Tausch liegt vor, wenn das Entgelt für eine Lieferung in einer Lieferung besteht.
    @key p3/abs10 -/
def istTausch (e : Entgeltart) : Bool := e == .lieferung

/-- Nicht-Leerheit: Geld und sonstige Leistung als Entgelt sind kein Tausch einer Lieferung, die Lieferung als Entgelt schon. -/
theorem tausch_beispiele : istTausch .lieferung = true ∧ istTausch .geld = false ∧ istTausch .sonstigeLeistung = false := by decide

/-! ## Gleichgestellte Entnahmen (Abs 2) -/

/-- Zweck der Entnahme eines Gegenstandes aus dem Unternehmen (Abs 2 Satz 1, Strich 1 bis 3). -/
inductive Entnahmezweck where
  /-- Strich 1: Zwecke, die außerhalb des Unternehmens liegen -/
  | ausserhalbUnternehmen
  /-- Strich 2: Bedarf des Personals -/
  | personalbedarf
  /-- Strich 3: jede andere unentgeltliche Zuwendung -/
  | unentgeltlicheZuwendung
  deriving DecidableEq, Repr

/-- Eine Entnahme mit den Merkmalen des Abs 2. -/
structure Entnahme where
  /-- Zweck der Entnahme -/
  zweck : Entnahmezweck
  /-- Strich 2: Es liegen Aufmerksamkeiten vor (nur beim Personalbedarf bedeutsam). -/
  aufmerksamkeit : Wertung := .offen
  /-- Strich 3: Geschenk von geringem Wert oder Warenmuster für Zwecke des Unternehmens (nur bei Zuwendungen bedeutsam). -/
  geringerWertOderMuster : Wertung := .offen
  /-- Der Gegenstand oder seine Bestandteile haben zu einem vollen oder teilweisen Vorsteuerabzug berechtigt. -/
  vorsteuerabzugBerechtigt : Bool

/-- Abs 2 Satz 1: Der Lieferung gegen Entgelt gleichgestellt wird die Entnahme außerhalb des Unternehmens, für den Bedarf des Personals,
    sofern keine Aufmerksamkeiten vorliegen, und jede andere unentgeltliche Zuwendung, ausgenommen Geschenke von geringem Wert und
    Warenmuster.
    @key p3/abs2/satz1, p3/abs2/strich1-3 -/
def gleichgestellt (e : Entnahme) : Wertung :=
  match e.zweck with
  | .ausserhalbUnternehmen => ja
  | .personalbedarf => nicht e.aufmerksamkeit
  | .unentgeltlicheZuwendung => nicht e.geringerWertOderMuster

/-- Abs 2 letzter Teil: Eine Besteuerung erfolgt nur dann, wenn der Gegenstand oder seine Bestandteile zu einem vollen oder teilweisen
    Vorsteuerabzug berechtigt haben.
    @key p3/abs2/s1 -/
def besteuert (e : Entnahme) : Wertung := und (gleichgestellt e) (ofBool e.vorsteuerabzugBerechtigt)

/-- **Satz:** Ohne Berechtigung zum Vorsteuerabzug wird die Entnahme nie besteuert, auch wenn die Gleichstellung offen ist. -/
theorem ohne_vorsteuerabzug_keine_besteuerung (e : Entnahme) (h : e.vorsteuerabzugBerechtigt = false) : besteuert e = nein := by
  unfold besteuert
  rw [h]
  cases gleichgestellt e <;> rfl

/-- **Satz:** Aufmerksamkeiten für das Personal sind nicht gleichgestellt (Strich 2). -/
theorem aufmerksamkeit_nicht_gleichgestellt (v : Bool) :
    gleichgestellt ⟨.personalbedarf, ja, .offen, v⟩ = nein := rfl

/-- Nicht-Leerheit: jede Zweckart in beiden Richtungen und mit offener Wertung. -/
theorem entnahme_beispiele :
    besteuert ⟨.ausserhalbUnternehmen, .offen, .offen, true⟩ = ja ∧
    gleichgestellt ⟨.ausserhalbUnternehmen, .offen, .offen, false⟩ = ja ∧
    besteuert ⟨.ausserhalbUnternehmen, .offen, .offen, false⟩ = nein ∧
    gleichgestellt ⟨.personalbedarf, nein, .offen, true⟩ = ja ∧
    gleichgestellt ⟨.personalbedarf, .offen, .offen, true⟩ = offen ∧
    gleichgestellt ⟨.unentgeltlicheZuwendung, .offen, ja, true⟩ = nein ∧
    besteuert ⟨.unentgeltlicheZuwendung, .offen, nein, true⟩ = ja := by decide

/-! ## Kommission (Abs 3) -/

/-- Art des Kommissionsgeschäfts. -/
inductive Kommission where
  /-- Einkaufskommission -/
  | einkauf
  /-- Verkaufskommission -/
  | verkauf
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2: Bei der Verkaufskommission gilt die Lieferung des Kommittenten erst mit der Lieferung durch den Kommissionär als
    ausgeführt. `some b` heißt: ausgeführt (`true`) oder noch nicht ausgeführt (`false`); für die Einkaufskommission trifft Satz 2
    keine Aussage (`none`). Satz 1 (Lieferung zwischen Kommittent und Kommissionär) ist die Voraussetzung und nicht eigens gerechnet.
    @key p3/abs3/satz1, p3/abs3/satz2 -/
def kommittentLieferungAusgefuehrt : Kommission → Bool → Option Bool
  | .verkauf, durchKommissionaerGeliefert => some durchKommissionaerGeliefert
  | .einkauf, _ => none

/-- Nicht-Leerheit: Verkaufskommission nach und vor der Lieferung des Kommissionärs, Einkaufskommission ohne Aussage. -/
theorem kommission_beispiele :
    kommittentLieferungAusgefuehrt .verkauf true = some true ∧ kommittentLieferungAusgefuehrt .verkauf false = some false ∧
    kommittentLieferungAusgefuehrt .einkauf true = none := by decide

/-! ## Elektronische Schnittstellen (Abs 3a) -/

/-- Einzelwertgrenze je Sendung beim Einfuhr-Versandhandel in Cent (Abs 3a Z 1: „150 Euro“). -/
def sendungsgrenzeCent : Nat := 15000

/-- Abs 3a Z 1: Wer Einfuhr-Versandhandelsumsätze mit einem Einzelwert der Waren je Sendung bis einschließlich 150 Euro über eine
    elektronische Schnittstelle unterstützt, wird behandelt, als hätte er die Gegenstände selbst erhalten und geliefert.
    `false` heißt nur, dass Z 1 nicht greift.
    @key p3/abs3a/z1 -/
def schnittstelleZ1Greift (unterstuetzt einfuhrVersandhandel : Bool) (einzelwertCent : Nat) : Bool :=
  unterstuetzt && einfuhrVersandhandel && decide (einzelwertCent ≤ sendungsgrenzeCent)

/-- Abs 3a Z 2: Wer die Lieferung innerhalb der Gemeinschaft durch einen Unternehmer ohne Unternehmen und Betriebsstätte im
    Gemeinschaftsgebiet an einen Nichtunternehmer (Umsatz ab 2027: an einen Abnehmer gemäß Art 3 Abs 4) über eine elektronische
    Schnittstelle unterstützt, wird ebenso behandelt. Beide Eigenschaften des Abnehmers sind Eingaben; welche zählt, bestimmt der Tag `d`
    des Umsatzes. Wer Nichtunternehmer ist, ist nicht immer Abnehmer gemäß Art 3 Abs 4 (etwa eine juristische Person, die die
    Erwerbsschwelle überschreitet), und umgekehrt.
    @key p3/abs3a/z2 -/
def schnittstelleZ2Greift (d : AustrianLawLean.Grundlagen.Datum)
    (unterstuetzt lieferantOhneGemeinschaftsunternehmen abnehmerNichtunternehmer abnehmerArt3Abs4 lieferungInnerhalbGemeinschaft : Bool) :
    Bool :=
  unterstuetzt && lieferantOhneGemeinschaftsunternehmen &&
    (if AustrianLawLean.Grundlagen.Datum.le ⟨2027, 1, 1⟩ d then abnehmerArt3Abs4 else abnehmerNichtunternehmer) &&
    lieferungInnerhalbGemeinschaft

/-- **Satz (Grenze einschließlich):** 150 Euro je Sendung sind noch erfasst, 150,01 Euro nicht. -/
theorem plattform_grenze_einschliesslich :
    schnittstelleZ1Greift true true 15000 = true ∧ schnittstelleZ1Greift true true 15001 = false ∧
    schnittstelleZ1Greift true true 14999 = true := by decide

/-- Nicht-Leerheit für Z 2: alle Merkmale nötig. -/
theorem schnittstelle_z2_beispiele :
    schnittstelleZ2Greift ⟨2026, 12, 31⟩ true true true false true = true ∧
    schnittstelleZ2Greift ⟨2026, 12, 31⟩ true false true false true = false ∧
    schnittstelleZ2Greift ⟨2026, 12, 31⟩ true true false true true = false ∧
    schnittstelleZ2Greift ⟨2026, 12, 31⟩ false true true false true = false ∧
    schnittstelleZ2Greift ⟨2026, 12, 31⟩ true true true false false = false ∧
    schnittstelleZ2Greift ⟨2027, 1, 1⟩ true true false true true = true ∧
    schnittstelleZ2Greift ⟨2027, 1, 1⟩ true true true false true = false ∧ schnittstelleZ1Greift false true 100 = false ∧
    schnittstelleZ1Greift true false 100 = false := by decide

/-! ## Werklieferung (Abs 4 bis 6) -/

/-- Die Merkmale einer Bearbeitung oder Verarbeitung eines beigestellten Gegenstandes. -/
structure Werkleistung where
  /-- Der Auftraggeber hat den Gegenstand beigestellt. -/
  beigestellterGegenstand : Bool
  /-- Der Unternehmer verwendet Stoffe, die er selbst beschafft. -/
  stoffeSelbstBeschafft : Bool
  /-- Die Stoffe sind nicht nur Zutaten oder sonstige Nebensachen (unbestimmter Rechtsbegriff). -/
  stoffeMehrAlsNebensachen : Wertung := .offen
  /-- Abs 6: Durch die Behandlung entsteht nach der Verkehrsauffassung ein neues Verkehrsgut. -/
  neuesVerkehrsgut : Wertung := .offen
  /-- Abs 4 Satz 2: Die Gegenstände werden mit dem Grund und Boden fest verbunden (für das Ergebnis unerheblich). -/
  festMitGrundVerbunden : Bool

/-- Abs 4 Satz 1 und Abs 6: Die Bearbeitung eines beigestellten Gegenstandes mit selbst beschafften Stoffen ist eine Lieferung
    (Werklieferung), wenn die Stoffe nicht nur Zutaten oder Nebensachen sind; Abs 4 Satz 2: auch bei fester Verbindung mit dem Grund
    und Boden. `nein` heißt nur, dass die Voraussetzungen des Abs 4 nicht vorliegen.
    @key p3/abs4/satz1, p3/abs4/satz2, p3/abs6 -/
def werklieferung (w : Werkleistung) : Wertung :=
  und (und (ofBool (w.beigestellterGegenstand && w.stoffeSelbstBeschafft)) w.stoffeMehrAlsNebensachen) w.neuesVerkehrsgut

/-- **Satz (Abs 4 Satz 2):** Die feste Verbindung mit dem Grund und Boden ändert das Ergebnis nicht. -/
theorem feste_verbindung_unerheblich (w : Werkleistung) :
    werklieferung { w with festMitGrundVerbunden := true } = werklieferung { w with festMitGrundVerbunden := false } := rfl

/-- Abs 5: Gibt der Abnehmer Nebenerzeugnisse oder Abfälle (oder Gegenstände gleicher Art, wie sie in seinem Unternehmen regelmäßig
    anfallen) zurück, beschränkt sich die Lieferung auf den Gehalt an den Bestandteilen, die dem Abnehmer verbleiben.
    @key p3/abs5 -/
def lieferumfang (gehalt zurueckgegeben : Nat) : Nat := gehalt - zurueckgegeben

/-- **Satz:** Der Umfang der Lieferung übersteigt nie den Gehalt, und die Rückgabe des ganzen Gehalts lässt nichts zu liefern. -/
theorem lieferumfang_hoechstens_gehalt (g r : Nat) : lieferumfang g r ≤ g := Nat.sub_le g r

/-- Nicht-Leerheit der Werklieferung und des Lieferumfangs. -/
theorem werklieferung_beispiele :
    werklieferung ⟨true, true, ja, ja, false⟩ = ja ∧ werklieferung ⟨true, true, nein, ja, false⟩ = nein ∧
    werklieferung ⟨true, true, .offen, ja, true⟩ = offen ∧ werklieferung ⟨false, true, .offen, .offen, false⟩ = nein ∧
    lieferumfang 100 30 = 70 ∧ lieferumfang 100 100 = 0 := by decide

/-! ## Ort der Lieferung (Abs 7 bis 9) -/

/-- Abs 7 und 8: Eine Lieferung wird dort ausgeführt, wo sich der Gegenstand bei Verschaffung der Verfügungsmacht befindet; wird er
    befördert oder versendet, dort, wo die Beförderung oder Versendung beginnt.
    @key p3/abs7, p3/abs8/satz1 -/
def lieferort {Ort : Type} (lage : Ort) (beginnBefoerderung : Option Ort) : Ort := beginnBefoerderung.getD lage

/-- **Satz:** Eine Beförderung verlegt den Ort an ihren Beginn. -/
theorem befoerderung_verlegt_ort {Ort : Type} (lage beginn : Ort) : lieferort lage (some beginn) = beginn := rfl

/-- **Satz:** Ohne Beförderung gilt die Lage des Gegenstandes. -/
theorem ohne_befoerderung_lage {Ort : Type} (lage : Ort) : lieferort lage none = lage := rfl

/-- Abs 8a Satz 2 und 3 (Begriff des Einfuhr-Versandhandels): Lieferung an einen Abnehmer nach Art. 3 Abs. 4 aus dem Drittlandsgebiet;
    nicht für neue Fahrzeuge; bei verbrauchsteuerpflichtigen Waren nur an Nichtunternehmer, die keine juristischen Personen sind.
    @key p3/abs8a/s1/satz1-3 -/
def einfuhrVersandhandel (lieferungAnAbnehmerArt3Abs4AusDrittland neuesFahrzeug verbrauchsteuerpflichtigeWare
    abnehmerNichtunternehmerKeineJuristischePerson : Bool) : Bool :=
  lieferungAnAbnehmerArt3Abs4AusDrittland && !neuesFahrzeug && (!verbrauchsteuerpflichtigeWare || abnehmerNichtunternehmerKeineJuristischePerson)

/-- Abs 8a, Abs 8 und Abs 9: Orte, an denen eine Lieferung aus dem Drittland nach den anwendbaren Regeln ausgeführt gilt. Beim
    Einfuhr-Versandhandel gilt als Ort das Ende der Beförderung, wenn der Gegenstand in einem anderen Mitgliedstaat eingeführt wird
    als dem, in dem die Beförderung endet (lit a), oder die Sonderregelung nach § 25b angewendet wird (lit b); nach Abs 9 gilt als Ort das
    Einfuhrland, wenn der Lieferer Schuldner der Einfuhrumsatzsteuer ist; sonst der Beginn der Beförderung (Abs 8). Ein Rang
    zwischen Abs 8a und Abs 9 steht nicht im Text.
    @key p3/abs8a/satz1, p3/abs8a/lita, p3/abs8a/litb, p3/abs9 -/
def ortskandidatenEinfuhr {Ort : Type} (beginn ende einfuhrland : Ort)
    (einfuhrversandhandel einfuhrAndererMitgliedstaat sonderregelung25b lieferantSchuldnerEust : Bool) : List Ort :=
  let a := if einfuhrversandhandel && (einfuhrAndererMitgliedstaat || sonderregelung25b) then [ende] else []
  let b := if lieferantSchuldnerEust then [einfuhrland] else []
  if (a ++ b).isEmpty then [beginn] else a ++ b

/-- **Satz (Wortlautfrage):** Treffen Abs 8a und Abs 9 zusammen, nennt der Text zwei Orte ohne Rangfolge. -/
theorem ortsregeln_ohne_rangfolge :
    ortskandidatenEinfuhr (0 : Nat) 1 2 true true false true = [1, 2] := by decide

/-- Nicht-Leerheit: kein Sonderfall (Beginn), nur Abs 8a (Ende), nur Abs 9 (Einfuhrland), Abs 8a ohne Voraussetzung (Beginn). -/
theorem ortskandidaten_beispiele :
    ortskandidatenEinfuhr (0 : Nat) 1 2 true false false false = [0] ∧ ortskandidatenEinfuhr (0 : Nat) 1 2 true true false false = [1] ∧
    ortskandidatenEinfuhr (0 : Nat) 1 2 true false true false = [1] ∧ ortskandidatenEinfuhr (0 : Nat) 1 2 false false false true = [2] ∧
    ortskandidatenEinfuhr (0 : Nat) 1 2 false true true false = [0] ∧
    einfuhrVersandhandel true false false false = true ∧ einfuhrVersandhandel true true false false = false ∧
    einfuhrVersandhandel true false true false = false ∧ einfuhrVersandhandel true false true true = true ∧
    einfuhrVersandhandel false false false false = false := by decide

/-! ## Beförderungsmittel (Abs 11 und 12) -/

/-- Ein Halt eines Personenbeförderungsmittels. -/
structure Halt (Ort : Type) where
  /-- Ort des Halts -/
  ort : Ort
  /-- Der Ort liegt im Gemeinschaftsgebiet. -/
  gemeinschaft : Bool
  /-- Reisende können einsteigen. -/
  einsteigen : Bool
  /-- Reisende können aussteigen. -/
  aussteigen : Bool
  deriving DecidableEq, Repr

/-- Hilfsfunktion zu `teile`: sammelt aufeinanderfolgende Halte im Gemeinschaftsgebiet. -/
def teileAkku {Ort : Type} : List (Halt Ort) → List (Halt Ort) → List (List (Halt Ort))
  | akku, [] => if akku.isEmpty then [] else [akku.reverse]
  | akku, h :: t =>
    if h.gemeinschaft then teileAkku (h :: akku) t
    else (if akku.isEmpty then [] else [akku.reverse]) ++ teileAkku [] t

/-- Abs 12 Satz 1: Eine Beförderung innerhalb des Gemeinschaftsgebiets ist die Beförderung oder der Teil der Beförderung ohne
    Zwischenaufenthalt außerhalb des Gemeinschaftsgebiets: die zusammenhängenden Halte im Gemeinschaftsgebiet.
    @key p3/abs12/satz1 -/
def teile {Ort : Type} (halte : List (Halt Ort)) : List (List (Halt Ort)) := teileAkku [] halte

/-- Abs 12 Satz 4: Hin- und Rückfahrt gelten als gesonderte Beförderungen.
    @key p3/abs12/satz4 -/
def hinUndRueck {Ort : Type} (hin rueck : List (Halt Ort)) : List (List (Halt Ort)) := teile hin ++ teile rueck

/-- Abs 12 Satz 2: Abgangsort ist der erste Ort innerhalb des Gemeinschaftsgebiets, an dem Reisende einsteigen können.
    @key p3/abs12/satz2 -/
def abgangsort {Ort : Type} (teil : List (Halt Ort)) : Option Ort :=
  (teil.find? (fun h => h.gemeinschaft && h.einsteigen)).map (·.ort)

/-- Abs 12 Satz 3: Ankunftsort ist der letzte Ort innerhalb des Gemeinschaftsgebiets, an dem Reisende das Beförderungsmittel verlassen können.
    @key p3/abs12/satz3 -/
def ankunftsort {Ort : Type} (teil : List (Halt Ort)) : Option Ort :=
  (teil.reverse.find? (fun h => h.gemeinschaft && h.aussteigen)).map (·.ort)

/-- Abs 11: Wird ein Gegenstand an Bord während einer Beförderung innerhalb der Gemeinschaft geliefert, gilt der Abgangsort des
    Personenbeförderungsmittels im Gemeinschaftsgebiet als Ort der Lieferung (Eingabe: der Teil, in dem geliefert wird).
    @key p3/abs11 -/
def bordlieferungOrt {Ort : Type} (teil : List (Halt Ort)) : Option Ort := abgangsort teil

/-- Beispielfahrt Wien, Istanbul (außerhalb), Paris. -/
def beispielFahrt : List (Halt Nat) :=
  [⟨1, true, true, true⟩, ⟨2, false, true, true⟩, ⟨3, true, true, true⟩]

/-- **Satz:** Ein Zwischenaufenthalt außerhalb des Gemeinschaftsgebiets trennt die Fahrt in zwei Teile. -/
theorem zwischenaufenthalt_trennt_teile : (teile beispielFahrt).length = 2 := by decide

/-- **Satz:** Hin- und Rückfahrt innerhalb der Gemeinschaft sind zwei Beförderungen, zusammen als eine Fahrt wären sie nur eine. -/
theorem hin_und_rueck_zwei_befoerderungen :
    (hinUndRueck [⟨1, true, true, true⟩, ⟨2, true, true, true⟩] [⟨2, true, true, true⟩, ⟨1, true, true, true⟩]).length = 2 ∧
    (teile [⟨1, true, true, true⟩, ⟨2, true, true, true⟩, ⟨2, true, true, true⟩, ⟨1, true, true, true⟩]).length = 1 := by decide

/-- Nicht-Leerheit: Abgangs- und Ankunftsort des ersten Teils, Ort der Bordlieferung. -/
theorem bord_beispiele :
    abgangsort [(⟨1, true, true, true⟩ : Halt Nat), ⟨2, true, false, true⟩] = some 1 ∧
    abgangsort [(⟨1, true, false, true⟩ : Halt Nat), ⟨2, true, true, true⟩] = some 2 ∧
    ankunftsort [(⟨1, true, true, true⟩ : Halt Nat), ⟨2, true, true, false⟩] = some 1 ∧
    bordlieferungOrt [(⟨5, true, true, true⟩ : Halt Nat)] = some 5 ∧
    abgangsort ([] : List (Halt Nat)) = none := by decide

/-! ## Gas, Elektrizität, Wärme und Kälte (Abs 13 und 14) -/

/-- Der Abnehmer einer Lieferung von Gas über das Erdgasnetz, Elektrizität, Wärme oder Kälte über Netze. -/
structure Energieabnehmer (Ort : Type) where
  /-- Abs 13: Haupttätigkeit des Unternehmers ist die Weiterlieferung, eigener Verbrauch von untergeordneter Bedeutung. -/
  wiederverkaeufer : Wertung := .offen
  /-- Ort, von dem aus der Abnehmer sein Unternehmen betreibt. -/
  unternehmensort : Ort
  /-- Betriebsstätte, an die geliefert wird. -/
  betriebsstaette : Option Ort
  /-- Abs 14 Satz 1: Ort, an dem der Abnehmer die Gegenstände tatsächlich nutzt und verbraucht. -/
  verbrauchsort : Option Ort
  /-- Abs 14 Satz 2: Sitz der wirtschaftlichen Tätigkeit. -/
  sitz : Option Ort
  /-- Abs 14 Satz 3: Wohnsitz oder gewöhnlicher Aufenthalt. -/
  wohnsitz : Ort

/-- Abs 13 und 14: Ort der Lieferung von Gas, Elektrizität, Wärme oder Kälte über Netze: an den Wiederverkäufer dort, wo er sein
    Unternehmen betreibt, bei Lieferung an die Betriebsstätte dort; an andere dort, wo tatsächlich genutzt und verbraucht wird, sonst am
    Sitz der wirtschaftlichen Tätigkeit oder der belieferten Betriebsstätte, sonst am Wohnsitz. `none`: Die Eigenschaft als
    Wiederverkäufer ist offen.
    @key p3/abs13, p3/abs14 -/
def energielieferort {Ort : Type} (a : Energieabnehmer Ort) : Option Ort :=
  match a.wiederverkaeufer with
  | .ja => some (a.betriebsstaette.getD a.unternehmensort)
  | .nein => some (a.verbrauchsort.getD (a.betriebsstaette.getD (a.sitz.getD a.wohnsitz)))
  | .offen => none

/-- **Satz:** Der Wiederverkäufer hat den Ort seines Unternehmens, bei Lieferung an die Betriebsstätte deren Ort. -/
theorem wiederverkaeufer_unternehmensort (a : Energieabnehmer Nat) (h : a.wiederverkaeufer = ja) :
    energielieferort a = some (a.betriebsstaette.getD a.unternehmensort) := by
  simp [energielieferort, h]

/-- **Satz:** Ist offen, ob der Abnehmer Wiederverkäufer ist, ergibt sich kein Ort. -/
theorem energie_offen_ohne_ort (a : Energieabnehmer Nat) (h : a.wiederverkaeufer = offen) : energielieferort a = none := by
  simp [energielieferort, h]

/-- Nicht-Leerheit: Wiederverkäufer mit und ohne Betriebsstätte; Nichtwiederverkäufer mit Verbrauch, nur mit Sitz und nur mit Wohnsitz. -/
theorem energie_beispiele :
    energielieferort (⟨ja, 1, some 2, some 3, some 4, 5⟩ : Energieabnehmer Nat) = some 2 ∧
    energielieferort (⟨ja, 1, none, some 3, some 4, 5⟩ : Energieabnehmer Nat) = some 1 ∧
    energielieferort (⟨nein, 1, some 2, some 3, some 4, 5⟩ : Energieabnehmer Nat) = some 3 ∧
    energielieferort (⟨nein, 1, some 2, none, some 4, 5⟩ : Energieabnehmer Nat) = some 2 ∧
    energielieferort (⟨nein, 1, none, none, some 4, 5⟩ : Energieabnehmer Nat) = some 4 ∧
    energielieferort (⟨nein, 1, none, none, none, 5⟩ : Energieabnehmer Nat) = some 5 ∧
    energielieferort (⟨.offen, 1, none, none, none, 5⟩ : Energieabnehmer Nat) = none := by decide

/-! ## Reihengeschäft (Abs 15) -/

/-- Wer in der Reihe befördert oder versendet. Die Personen der Reihe sind von `0` (erster Lieferer) bis `n` (letzter Abnehmer)
    durchnummeriert; Lieferung `i` geht von Person `i` an Person `i + 1`. -/
inductive Befoerderer where
  /-- Z 1 lit a: der erste Lieferer -/
  | ersterLieferer
  /-- Z 1 lit b und c: ein Zwischenhändler (Person `k`), mit Angabe, ob er seinem Lieferer die UID des Abgangsstaates mitgeteilt hat -/
  | zwischenhaendler (k : Nat) (uidAbgangsstaatMitgeteilt : Bool)
  /-- Z 1 lit d: der letzte Abnehmer (Person `n`) -/
  | letzterAbnehmer (n : Nat)
  deriving DecidableEq, Repr

/-- Abs 15 Z 1 und Z 2: Welcher Lieferung (Nummer in der Reihe) wird die Beförderung oder Versendung zugeordnet? Bei einer elektronischen
    Schnittstelle nach Abs 3a (`some i`) der Lieferung durch diesen Unternehmer.
    @key p3/abs15/z1, p3/abs15/z2 -/
def bewegteLieferung (b : Befoerderer) (schnittstelleLieferung : Option Nat) : Nat :=
  match schnittstelleLieferung with
  | some i => i
  | none =>
    match b with
    | .ersterLieferer => 0
    | .zwischenhaendler k true => k
    | .zwischenhaendler k false => k - 1
    | .letzterAbnehmer n => n - 1

/-- Abs 15 Z 3 und 4 sowie Abs 8: Lieferungen vor der bewegten Lieferung und diese selbst gelten dort als ausgeführt, wo die
    Beförderung beginnt, die nachfolgenden dort, wo sie endet.
    @key p3/abs15/z3, p3/abs15/z4 -/
def reihenOrt {Ort : Type} (bewegt i : Nat) (beginn ende : Ort) : Ort := if i ≤ bewegt then beginn else ende

/-- Abs 15 Z 5: Ein Reihengeschäft liegt vor, wenn dieselben Gegenstände nacheinander geliefert und unmittelbar vom ersten Lieferer
    bis zum letzten Abnehmer befördert oder versandt werden.
    @key p3/abs15/z5 -/
def istReihengeschaeft (nacheinanderGeliefert unmittelbarBefoerdert : Bool) : Bool := nacheinanderGeliefert && unmittelbarBefoerdert

/-- **Satz:** In einer Reihe von `n` Lieferungen (mit `n ≥ 1`) liegt die bewegte Lieferung bei Zwischenhändler und letztem Abnehmer
    innerhalb der Reihe, sofern deren Nummer passt. -/
theorem bewegte_lieferung_in_der_reihe (n k : Nat) (hk : 1 ≤ k) (hkn : k < n) (u : Bool) :
    bewegteLieferung (.zwischenhaendler k u) none < n := by
  cases u <;> simp [bewegteLieferung] <;> omega

/-- **Satz:** Mit mitgeteilter UID des Abgangsstaates wird die Lieferung durch den Zwischenhändler bewegt, sonst die Lieferung an ihn. -/
theorem zwischenhaendler_mit_uid_bewegt_eigene_lieferung (k : Nat) :
    bewegteLieferung (.zwischenhaendler k true) none = k ∧ bewegteLieferung (.zwischenhaendler k false) none = k - 1 := by
  simp [bewegteLieferung]

/-- **Satz:** Die Lieferungen bis zur bewegten beginnen am Beginnort. -/
theorem ort_vor_bewegter {Ort : Type} (bewegt i : Nat) (beginn ende : Ort) (h : i ≤ bewegt) :
    reihenOrt bewegt i beginn ende = beginn := by simp [reihenOrt, h]

/-- **Satz:** Die Lieferungen nach der bewegten enden am Endort. -/
theorem ort_nach_bewegter {Ort : Type} (bewegt i : Nat) (beginn ende : Ort) (h : bewegt < i) :
    reihenOrt bewegt i beginn ende = ende := by simp [reihenOrt, Nat.not_le.mpr h]

/-- Nicht-Leerheit: Reihe mit drei Lieferungen (Personen 0 bis 3). -/
theorem reihe_beispiele :
    bewegteLieferung .ersterLieferer none = 0 ∧ bewegteLieferung (.zwischenhaendler 1 true) none = 1 ∧
    bewegteLieferung (.zwischenhaendler 1 false) none = 0 ∧ bewegteLieferung (.letzterAbnehmer 3) none = 2 ∧
    bewegteLieferung .ersterLieferer (some 2) = 2 ∧
    reihenOrt 1 0 "A" "B" = "A" ∧ reihenOrt 1 1 "A" "B" = "A" ∧ reihenOrt 1 2 "A" "B" = "B" ∧
    istReihengeschaeft true true = true ∧ istReihengeschaeft true false = false ∧ istReihengeschaeft false true = false := by decide

end AustrianLawLean.UStG.Lieferung

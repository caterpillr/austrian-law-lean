import AustrianLawLean.StPO.Protokollierung
import AustrianLawLean.StPO.GerichtErmittlungsverfahren
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Augenschein und Tatrekonstruktion (§§ 149, 150 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 149 (`NOR40050608`), § 150 (`NOR40050609`).

Das Modul rechnet, **was ein Augenschein und was eine Tatrekonstruktion ist** (§ 149 Abs 1), **wer den Augenschein durchführen kann, wann ein Sachverständiger beauftragt werden darf und was festzuhalten ist** (§ 149 Abs 2), **dass das Gericht die Tatrekonstruktion auf Antrag der Staatsanwaltschaft durchführt** (§ 149 Abs 3) sowie **wem Gelegenheit zur Beteiligung an der Tatrekonstruktion zu geben ist, wann Beschuldigter, Opfer und Privatbeteiligte vorübergehend auszuschließen sind und was für den Verteidiger gilt** (§ 150). Es bindet sich an `StPO.Protokollierung` (§ 95, § 97) und `StPO.GerichtErmittlungsverfahren` (§ 104 Abs 1 Satz 1).

Zitate:
* **§ 149 StPO:**
  * § 149 Abs 1 Satz 1: „Im Sinne dieses Gesetzes ist“
  * § 149 Abs 1 Z 1: „Augenschein … jede unmittelbare sinnliche Wahrnehmung und deren Dokumentation durch Ton- oder Bildaufnahme, soweit es sich nicht um eine Vernehmung handelt,“
  * § 149 Abs 1 Z 2: „Tatrekonstruktion … die Vernehmung einer Person im Zuge eines Nachstellens des wahrscheinlichen Verlaufs der Tat am Tatort oder an einem anderen mit der Straftat im Zusammenhang stehenden Ort sowie die Ton- oder Bildaufnahme über diese Vorgänge.“
  * § 149 Abs 2 Satz 1: „Ein Augenschein kann durch die Kriminalpolizei durchgeführt werden.“
  * § 149 Abs 2 Satz 2: „Wenn er besondere Sachkunde erfordert, über welche Kriminalpolizei oder Staatsanwaltschaft nicht durch besondere Einrichtungen oder deren Organe verfügen, kann mit seiner Durchführung auch ein Sachverständiger im Rahmen der Befundaufnahme beauftragt werden.“
  * § 149 Abs 2 Satz 3: „Art und Weise der Durchführung des Augenscheines und seine Ergebnisse sind in einem Amtsvermerk (§ 95) festzuhalten.“
  * § 149 Abs 3: „Eine Tatrekonstruktion hat auf Antrag der Staatsanwaltschaft durch das Gericht zu erfolgen (§ 104).“
* **§ 150 StPO:**
  * § 150 Abs 1 Satz 1: „Der Staatsanwaltschaft, dem Beschuldigten, dem Opfer, dem Privatbeteiligten und deren Vertretern ist Gelegenheit zu geben, sich an der Tatrekonstruktion zu beteiligen.“
  * § 150 Abs 1 Satz 2: „Sie haben das Recht, Fragen zu stellen sowie ergänzende Ermittlungen und Feststellungen zu verlangen.“
  * § 150 Abs 1 Satz 3: „Soweit die Kriminalpolizei nicht an der Durchführung beteiligt wird, ist sie vom Termin zu verständigen.“
  * § 150 Abs 2 Satz 1: „Der Beschuldigte kann von der Teilnahme vorübergehend ausgeschlossen werden, wenn seine Anwesenheit den Zweck des Verfahrens gefährden könnte oder besondere Interessen dies erfordern (§ 250 Abs. 1).“
  * § 150 Abs 2 Satz 2: „Dem Opfer und dem Privatbeteiligten ist die Beteiligung vorübergehend zu versagen, wenn zu besorgen ist, dass seine Anwesenheit den Beschuldigten oder Zeugen bei der Ablegung einer freien und vollständigen Aussage beeinflussen könnte.“
  * § 150 Abs 2 Satz 3: „In diesen Fällen ist den betroffenen Beteiligten sogleich eine Kopie des Protokolls zu übermitteln.“
  * § 150 Abs 2 Satz 4: „Die Beteiligung des Verteidigers darf jedoch in keinem Fall eingeschränkt werden.“
  * § 150 Abs 2 Satz 5: „Im Übrigen ist § 97 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 149: 3 Treffer, § 150: 33 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: § 150 (23 Rechtssätze nicht abgefragt). Kein Rechtssatz betrifft den Wortlaut der heutigen §§ 149 und 150: Zu § 149 stammen alle drei aus dem Jahr 1994 oder 1995 und betreffen die Überwachung des Fernmeldeverkehrs nach den §§ 149a ff (frühere Fassung); die zehn gespeicherten zu § 150 betreffen die frühere Zeugenvorschrift (§ 150 alt) und Eventualfragen.
Gelesen und nicht übernommen: RS0097519, RS0097526 und RS0060977 (Fernmeldeüberwachung, §§ 149a ff alt), RS0100625 (Eventualfrage an die Geschworenen; frühere Gliederung), RS0097545, RS0097540 und RS0097573 (Gegenstand der Zeugenaussage, sinnliche Wahrnehmungen von Tatsachen; § 150 alt, gerechnet in `StPO.ZeugenAussagepflichtBefreiung.gegenstandDerAussage` bei § 154), RS0107370 und RS0097584 (psychiatrische Untersuchung von Zeugen; § 150 alt, gerechnet in `StPO.ZeugenAussagepflichtBefreiung.untersuchungDesZeugen`), RS0097491 (sachverständiger Zeuge; § 150 alt), RS0097663 (Zeuge, der vor dem Untersuchungsrichter auf das Entschlagungsrecht verzichtet hat; § 150 alt), RS0038794 (Schutzgesetz § 1311 ABGB für die Erscheinens- und Aussagepflicht der Zeugen; Zivilrecht). RS0097675 (Vernehmung als Zeuge in der gegen den Zeugen geführten Hauptverhandlung) betrifft § 154 und steht in `StPO.ZeugenAussagepflichtBefreiung`. 23 weitere Rechtssätze zu § 150 sind nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Im Übrigen ist § 97 anzuwenden‘ (§ 150 Abs 2 Satz 5) und ‚unbeschadet besonderer gesetzlicher Bestimmungen (§§ 150, 165, …)‘ (§ 97 Abs 1 Satz 2):** § 150 verweist für die Aufnahme der Tatrekonstruktion auf § 97, § 97 Abs 1 Satz 2 nimmt § 150 von der Regel aus, dass die Aufnahme bei Widerspruch des Zeugen unterbleibt. Das Modell rechnet den Verweis über `Protokollierung` (Brücke `tatrekonstruktion_im_uebrigen_97`): Die Aufnahmeregel des Satzes 1 gilt, der Widerspruch des Zeugen nach Satz 2 ändert wegen der Sonderbestimmung nichts (`nichtGeregelt`). Was ‚im Übrigen‘ heißt (nach der Regel der Sätze 1 bis 4), ist nicht gerechnet, weil sie keine Aufnahme betreffen.
* **‚Vertretern‘ in Satz 1 und Verteidiger in Satz 4 (§ 150 Abs 1 und 2):** Satz 4 nennt den Verteidiger, Satz 1 die Vertreter der Beteiligten; das Modell liest den Verteidiger als Vertreter des Beschuldigten, dem Gelegenheit zur Beteiligung zu geben ist (`gelegenheitZurBeteiligung`). Das ist eine Lesart, die der Text nicht ausdrücklich sagt.
* **‚Zweck des Verfahrens gefährden könnte … besondere Interessen‘ (§ 150 Abs 2 Satz 1) und ‚zu besorgen ist … beeinflussen könnte‘ (Satz 2):** Wertungen als Eingaben; ob die Gefährdung ‚nur‘ so den Ausschluss rechtfertigt, sagt der Text nicht (hinreichende Bedingung; das Gegenteil ‚nicht geregelt‘). Für den Beschuldigten verweist Satz 1 auf § 250 Abs 1; dessen Gründe sind nicht gerechnet.
* **‚Sogleich eine Kopie des Protokolls‘ (§ 150 Abs 2 Satz 3):** ‚Sogleich‘ nennt keine Frist mit Kalender; das Modell rechnet die Pflicht, nicht den Zeitpunkt.
* **‚Auf Antrag der Staatsanwaltschaft‘ (§ 149 Abs 3):** Ohne Antrag sagt der Absatz nichts (‚nicht geregelt‘); dass die Tatrekonstruktion nur auf Antrag stattfinden kann, folgt aus dem Text nicht.
* **‚Kann durch die Kriminalpolizei durchgeführt werden‘ (§ 149 Abs 2 Satz 1):** Eine Befugnis; ob auch Staatsanwaltschaft und Gericht einen Augenschein durchführen können, sagt der Satz nicht (‚nicht geregelt‘).

## Befunde

* **Begriffe (`augenschein_begriff_beispiele`, `tatrekonstruktion_begriff_beispiele`):** Der Augenschein ist die unmittelbare sinnliche Wahrnehmung und ihre Dokumentation, soweit keine Vernehmung vorliegt; die Tatrekonstruktion ist eine Vernehmung im Zuge des Nachstellens des Tatverlaufs an einem Ort mit Tatzusammenhang oder die Aufnahme darüber.
* **Augenschein (`augenschein_durchfuehrung_beispiele`):** Die Kriminalpolizei kann ihn durchführen; ein Sachverständiger nur bei besonderer Sachkunde, über die weder Kriminalpolizei noch Staatsanwaltschaft verfügen; Art, Weise und Ergebnisse stehen in einem Amtsvermerk (Brücke zu `Protokollierung.vermerkMaengel`).
* **Tatrekonstruktion durch das Gericht (`tatrekonstruktion_gericht_beispiele`, `tatrekonstruktion_wie_104`):** Auf Antrag der Staatsanwaltschaft durch das Gericht (Brücke zu `GerichtErmittlungsverfahren.beweisaufnahmeDurchzufuehren`).
* **Beteiligung (`beteiligung_beispiele_149`):** Staatsanwaltschaft, Beschuldigter, Opfer, Privatbeteiligte und ihre Vertreter erhalten Gelegenheit zur Beteiligung und haben Frage- und Verlangensrecht; die Kriminalpolizei ist zu verständigen, wenn sie nicht beteiligt ist.
* **Ausschluss (`ausschluss_beispiele_149`):** Der Beschuldigte kann vorübergehend ausgeschlossen werden, Opfer und Privatbeteiligte sind vorübergehend auszuschließen, wenn zu besorgen ist, dass sie die Aussage beeinflussen; das Protokoll geht an die Ausgeschlossenen; die Beteiligung des Verteidigers darf nie eingeschränkt werden.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Ausschluss nach § 250 Abs 1 und die Beschaffenheit des Amtsvermerks (§ 95) liegen außerhalb dieses Moduls beziehungsweise in `StPO.Protokollierung`.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 30 Mutanten, 27 gültig, 25 getötet, 2 überlebt, 3 ungültig. Die 2 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen die Einzelheiten der Sachkunde (Eingabe), der Zeitpunkt von ‚sogleich‘ und die Gründe des § 250 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149, 150 StPO | `augenschein_begriff_beispiele`, `tatrekonstruktion_begriff_beispiele`, `augenschein_durchfuehrung_beispiele`, `tatrekonstruktion_gericht_beispiele`, `tatrekonstruktion_wie_104`, `beteiligung_beispiele_149`, `ausschluss_beispiele_149`, `tatrekonstruktion_im_uebrigen_97`

namespace AustrianLawLean.StPO.AugenscheinTatrekonstruktion

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Protokollierung (Amtsvermerkinhalt Sonderbestimmung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- § 149 Abs 1 Z 1: ‚Augenschein‘ ist jede unmittelbare sinnliche Wahrnehmung und deren Dokumentation durch Ton- oder Bildaufnahme, soweit es sich nicht um eine Vernehmung handelt (`besteht`, wenn die Wahrnehmung vorliegt und keine Vernehmung ist); sonst sagt die Definition nichts (`nichtGeregelt`).
    * @key p149/abs1/satz1
    * @key p149/abs1/z1 -/
def istAugenschein (unmittelbareSinnlicheWahrnehmungOderDokumentation istVernehmung : Bool) : Ausgang :=
  if unmittelbareSinnlicheWahrnehmungOderDokumentation && !istVernehmung then .besteht else .nichtGeregelt

/-- § 149 Abs 1 Z 2: ‚Tatrekonstruktion‘ ist die Vernehmung einer Person im Zuge eines Nachstellens des wahrscheinlichen Verlaufs der Tat am Tatort oder an einem anderen mit der Straftat im Zusammenhang stehenden Ort sowie die Ton- oder Bildaufnahme über diese Vorgänge (`besteht`, wenn alle drei Merkmale der Vernehmung vorliegen oder eine Aufnahme über solche Vorgänge); sonst sagt die Definition nichts (`nichtGeregelt`).
    * @key p149/abs1/satz1
    * @key p149/abs1/z2 -/
def istTatrekonstruktion (vernehmungEinerPerson nachstellenDesWahrscheinlichenTatverlaufs amTatortOderOrtMitTatzusammenhang aufnahmeUeberDieseVorgaenge : Bool) : Ausgang :=
  if (vernehmungEinerPerson && nachstellenDesWahrscheinlichenTatverlaufs && amTatortOderOrtMitTatzusammenhang) || aufnahmeUeberDieseVorgaenge then .besteht else .nichtGeregelt

/-- § 149 Abs 2 Satz 1: Ein Augenschein kann durch die Kriminalpolizei durchgeführt werden (`besteht` als Befugnis); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p149/abs2/satz1 -/
def augenscheinDurchfuehrbarDurch : Stelle → Ausgang
  | .kriminalpolizei => .besteht
  | _ => .nichtGeregelt

/-- § 149 Abs 2 Satz 2: Erfordert der Augenschein besondere Sachkunde, über die Kriminalpolizei und Staatsanwaltschaft nicht durch besondere Einrichtungen oder deren Organe verfügen, kann auch ein Sachverständiger im Rahmen der Befundaufnahme mit der Durchführung beauftragt werden (hinreichende Bedingung der Befugnis, `besteht`); fehlt eine Voraussetzung, ist die Beauftragung nicht ausgeschlossen, der Satz sagt nur nichts (`nichtGeregelt`); offene Wertungen bleiben `offen`.
    * @key p149/abs2/satz2 -/
def sachverstaendigerBeauftragbar (besondereSachkundeErforderlich kriminalpolizeiVerfuegtDarueber staatsanwaltschaftVerfuegtDarueber : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und besondereSachkundeErforderlich (Wertung.und (Wertung.nicht kriminalpolizeiVerfuegtDarueber) (Wertung.nicht staatsanwaltschaftVerfuegtDarueber)))

/-- § 149 Abs 2 Satz 3: Art und Weise der Durchführung des Augenscheins und seine Ergebnisse sind in einem Amtsvermerk (§ 95) festzuhalten (`besteht`); der Vermerk selbst wird nach `Protokollierung.vermerkMaengel` gerechnet.
    * @key p149/abs2/satz3 -/
def amtsvermerkFestzuhalten (augenscheinDurchgefuehrt : Bool) : Ausgang :=
  if augenscheinDurchgefuehrt then .besteht else .nichtGeregelt

/-- § 149 Abs 3: Eine Tatrekonstruktion hat auf Antrag der Staatsanwaltschaft durch das Gericht zu erfolgen (§ 104): Die Stelle ist das Gericht (`some .gericht`), wenn der Antrag gestellt ist; sonst sagt der Absatz nichts (`none`).
    * @key p149/abs3 -/
def tatrekonstruktionDurch (antragDerStaatsanwaltschaft : Bool) : Option Stelle :=
  if antragDerStaatsanwaltschaft then some .gericht else none

/-- Die Beteiligten der Tatrekonstruktion nach § 150: Staatsanwaltschaft, Beschuldigter, Opfer, Privatbeteiligter, deren Vertreter, Verteidiger (als Vertreter des Beschuldigten gelesen) oder andere. -/
inductive Beteiligter where
  | staatsanwaltschaft
  | beschuldigter
  | opfer
  | privatbeteiligter
  | vertreter
  | verteidiger
  | andere
  deriving DecidableEq, Repr

/-- § 150 Abs 1 Satz 1: Der Staatsanwaltschaft, dem Beschuldigten, dem Opfer, dem Privatbeteiligten und deren Vertretern ist Gelegenheit zu geben, sich an der Tatrekonstruktion zu beteiligen (`besteht`); der Verteidiger ist als Vertreter des Beschuldigten gelesen (Satz 4 setzt seine Beteiligung voraus); für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p150/abs1/satz1 -/
def gelegenheitZurBeteiligung : Beteiligter → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- § 150 Abs 1 Satz 2: Die Beteiligten haben das Recht, Fragen zu stellen sowie ergänzende Ermittlungen und Feststellungen zu verlangen (`besteht`): Das Recht folgt der Gelegenheit zur Beteiligung (‚sie‘ in Satz 2 meint die Genannten des Satzes 1).
    * @key p150/abs1/satz2 -/
def fragerechtUndVerlangen (b : Beteiligter) : Ausgang := gelegenheitZurBeteiligung b

/-- § 150 Abs 1 Satz 3: Soweit die Kriminalpolizei nicht an der Durchführung beteiligt wird, ist sie vom Termin zu verständigen (`besteht`); ist sie beteiligt, sagt der Satz nichts (`nichtGeregelt`).
    * @key p150/abs1/satz3 -/
def verstaendigungDerKriminalpolizei (anDurchfuehrungBeteiligt : Bool) : Ausgang :=
  if anDurchfuehrungBeteiligt then .nichtGeregelt else .besteht

/-- § 150 Abs 2 Satz 1: Der Beschuldigte kann vorübergehend von der Teilnahme ausgeschlossen werden, wenn seine Anwesenheit den Zweck des Verfahrens gefährden könnte oder besondere Interessen dies erfordern (§ 250 Abs 1): hinreichende Bedingung der Befugnis (`besteht`; keine der Wertungen `ja` ergibt `nichtGeregelt`); offen bleibt offen.
    * @key p150/abs2/satz1 -/
def ausschlussDesBeschuldigten (zweckDesVerfahrensGefaehrdet besondereInteressenErfordernDas : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder zweckDesVerfahrensGefaehrdet besondereInteressenErfordernDas)

/-- § 150 Abs 2 Satz 2: Dem Opfer und dem Privatbeteiligten ist die Beteiligung vorübergehend zu versagen, wenn zu besorgen ist, dass seine Anwesenheit den Beschuldigten oder Zeugen bei der Ablegung einer freien und vollständigen Aussage beeinflussen könnte (hinreichende Bedingung der Pflicht, `besteht`; sonst `nichtGeregelt`); für andere Beteiligte sagt der Satz nichts (`nichtGeregelt`).
    * @key p150/abs2/satz2 -/
def beteiligungZuVersagen (b : Beteiligter) (beeinflussungDerAussageZuBesorgen : Wertung) : Ausgang :=
  match b with
  | .opfer | .privatbeteiligter => vonWertungHinreichend beeinflussungDerAussageZuBesorgen
  | _ => .nichtGeregelt

/-- § 150 Abs 2 Satz 3: In diesen Fällen (Ausschluss nach Satz 1 oder Versagung nach Satz 2) ist den betroffenen Beteiligten sogleich eine Kopie des Protokolls zu übermitteln (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p150/abs2/satz3 -/
def protokollkopieZuUebermitteln (ausgeschlossenOderVersagt : Bool) : Ausgang :=
  if ausgeschlossenOderVersagt then .besteht else .nichtGeregelt

/-- § 150 Abs 2 Satz 4: Die Beteiligung des Verteidigers darf in keinem Fall eingeschränkt werden (`ausgeschlossen`, die Einschränkung); für andere Beteiligte sagt der Satz nichts (`nichtGeregelt`).
    * @key p150/abs2/satz4 -/
def einschraenkungDerBeteiligung : Beteiligter → Ausgang
  | .verteidiger => .ausgeschlossen
  | _ => .nichtGeregelt

/-- § 150 Abs 2 Satz 5: Im Übrigen ist § 97 anzuwenden: Für die Aufnahme der Tatrekonstruktion gilt § 97 Abs 1 Satz 1 (`Protokollierung.aufnahmeZulaessig`: nach ausdrücklicher Information und nur zur Gänze). Satz 2 des § 97 Abs 1 (Widerspruch des Zeugen) gilt nicht, weil § 97 Abs 1 Satz 2 die Sonderbestimmung § 150 ausnimmt (Brücke `tatrekonstruktion_im_uebrigen_97`).
    * @key p150/abs2/satz5 -/
def aufnahmeImUebrigen (ausdruecklichInformiert zurGaenzeAufgenommen : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Protokollierung.aufnahmeZulaessig ausdruecklichInformiert zurGaenzeAufgenommen

/-- Beispiele zu § 149 Abs 1: Der Augenschein braucht die Wahrnehmung und keine Vernehmung; die Tatrekonstruktion braucht alle drei Merkmale der Vernehmung oder eine Aufnahme darüber. -/
theorem augenschein_begriff_beispiele :
    istAugenschein true false = .besteht ∧ istAugenschein true true = .nichtGeregelt ∧ istAugenschein false false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 149 Abs 1 Z 2 (Tatrekonstruktion): Sie braucht die Vernehmung, das Nachstellen des Tatverlaufs und den Ort mit Tatzusammenhang zugleich; alternativ genügt die Aufnahme darüber. Fehlt ein Merkmal, sagt die Begriffsbestimmung nichts (`nichtGeregelt`). -/
theorem tatrekonstruktion_begriff_beispiele :
    istTatrekonstruktion true true true false = .besteht ∧ istTatrekonstruktion true true false false = .nichtGeregelt ∧
    istTatrekonstruktion true false true false = .nichtGeregelt ∧ istTatrekonstruktion false true true false = .nichtGeregelt ∧
    istTatrekonstruktion false false false true = .besteht ∧ istTatrekonstruktion false false false false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 149 Abs 2: Die Kriminalpolizei kann den Augenschein durchführen; ein Sachverständiger nur bei besonderer Sachkunde, über die weder Kriminalpolizei noch Staatsanwaltschaft verfügen (offen bleibt offen); der Amtsvermerk ist festzuhalten. Brücke zu § 95: Ein vollständiger Vermerk hat keinen Mangel. -/
theorem augenschein_durchfuehrung_beispiele :
    augenscheinDurchfuehrbarDurch .kriminalpolizei = .besteht ∧ augenscheinDurchfuehrbarDurch .staatsanwaltschaft = .nichtGeregelt ∧ augenscheinDurchfuehrbarDurch .gericht = .nichtGeregelt ∧
    sachverstaendigerBeauftragbar .ja .nein .nein = .besteht ∧ sachverstaendigerBeauftragbar .ja .ja .nein = .nichtGeregelt ∧
    sachverstaendigerBeauftragbar .ja .nein .ja = .nichtGeregelt ∧ sachverstaendigerBeauftragbar .nein .nein .nein = .nichtGeregelt ∧
    sachverstaendigerBeauftragbar .ja .offen .nein = .offen ∧ sachverstaendigerBeauftragbar .ja .nein .offen = .offen ∧
    amtsvermerkFestzuhalten true = .besteht ∧ amtsvermerkFestzuhalten false = .nichtGeregelt ∧
    AustrianLawLean.StPO.Protokollierung.vermerkMaengel ⟨true, true, true⟩ = [] := by
  decide

/-- Beispiele zu § 149 Abs 3: Mit Antrag der Staatsanwaltschaft erfolgt die Tatrekonstruktion durch das Gericht, ohne Antrag sagt der Absatz nichts. -/
theorem tatrekonstruktion_gericht_beispiele :
    tatrekonstruktionDurch true = some .gericht ∧ tatrekonstruktionDurch false = none := by
  decide

/-- Brücke zu § 104 Abs 1 Satz 1 (`GerichtErmittlungsverfahren.beweisaufnahmeDurchzufuehren`): Die Pflicht des Gerichts zur Tatrekonstruktion besteht dort bei Vorliegen der gesetzlichen Voraussetzungen; § 149 Abs 3 nennt als Voraussetzung den Antrag der Staatsanwaltschaft (`tatrekonstruktionDurch`). Mit dem Antrag und erfüllten Voraussetzungen ist das Gericht die Stelle und die Pflicht besteht. -/
theorem tatrekonstruktion_wie_104 :
    tatrekonstruktionDurch true = some .gericht ∧
    AustrianLawLean.StPO.GerichtErmittlungsverfahren.beweisaufnahmeDurchzufuehren .tatrekonstruktion .ja = .besteht ∧
    AustrianLawLean.StPO.GerichtErmittlungsverfahren.beweisaufnahmeDurchzufuehren .tatrekonstruktion .nein = .nichtGeregelt := by
  decide

/-- Beispiele zu § 150 Abs 1: Gelegenheit zur Beteiligung, Frage- und Verlangensrecht, Verständigung der Kriminalpolizei. -/
theorem beteiligung_beispiele_149 :
    gelegenheitZurBeteiligung .staatsanwaltschaft = .besteht ∧ gelegenheitZurBeteiligung .beschuldigter = .besteht ∧ gelegenheitZurBeteiligung .opfer = .besteht ∧
    gelegenheitZurBeteiligung .privatbeteiligter = .besteht ∧ gelegenheitZurBeteiligung .vertreter = .besteht ∧ gelegenheitZurBeteiligung .verteidiger = .besteht ∧
    gelegenheitZurBeteiligung .andere = .nichtGeregelt ∧ fragerechtUndVerlangen .opfer = .besteht ∧ fragerechtUndVerlangen .andere = .nichtGeregelt ∧
    verstaendigungDerKriminalpolizei false = .besteht ∧ verstaendigungDerKriminalpolizei true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 150 Abs 2: Ausschluss des Beschuldigten bei Zweckgefährdung oder besonderen Interessen; Versagung für Opfer und Privatbeteiligte bei zu besorgender Beeinflussung (nicht für andere); Protokollkopie; der Verteidiger darf nie eingeschränkt werden. -/
theorem ausschluss_beispiele_149 :
    ausschlussDesBeschuldigten .ja .nein = .besteht ∧ ausschlussDesBeschuldigten .nein .ja = .besteht ∧ ausschlussDesBeschuldigten .nein .nein = .nichtGeregelt ∧
    ausschlussDesBeschuldigten .offen .nein = .offen ∧ ausschlussDesBeschuldigten .offen .ja = .besteht ∧
    beteiligungZuVersagen .opfer .ja = .besteht ∧ beteiligungZuVersagen .privatbeteiligter .ja = .besteht ∧ beteiligungZuVersagen .opfer .nein = .nichtGeregelt ∧
    beteiligungZuVersagen .opfer .offen = .offen ∧ beteiligungZuVersagen .beschuldigter .ja = .nichtGeregelt ∧
    protokollkopieZuUebermitteln true = .besteht ∧ protokollkopieZuUebermitteln false = .nichtGeregelt ∧
    einschraenkungDerBeteiligung .verteidiger = .ausgeschlossen ∧ einschraenkungDerBeteiligung .beschuldigter = .nichtGeregelt := by
  decide

/-- Brücke zu § 97 Abs 1 (`Protokollierung.aufnahmeUnterbleibt`): Der Widerspruch eines Zeugen ändert an der Aufnahme der Tatrekonstruktion nichts, weil § 150 eine Sonderbestimmung im Sinn des § 97 Abs 1 Satz 2 ist (`nichtGeregelt`, mit und ohne Widerspruch); die Regel des Satzes 1 gilt. -/
theorem tatrekonstruktion_im_uebrigen_97 :
    aufnahmeImUebrigen .ja .ja = .besteht ∧ aufnahmeImUebrigen .ja .nein = .ausgeschlossen ∧ aufnahmeImUebrigen .nein .ja = .nichtGeregelt ∧
    AustrianLawLean.StPO.Protokollierung.aufnahmeUnterbleibt true true .paragraph150 = .nichtGeregelt ∧
    AustrianLawLean.StPO.Protokollierung.aufnahmeUnterbleibt true false .paragraph150 = .nichtGeregelt ∧
    AustrianLawLean.StPO.Protokollierung.aufnahmeUnterbleibt true true .keine = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.AugenscheinTatrekonstruktion

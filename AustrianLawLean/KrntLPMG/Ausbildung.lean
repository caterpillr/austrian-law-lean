import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landes-Pflanzenschutzmittelgesetz: Ausbildungsbescheinigung, Verlässlichkeit und Fristen (§ 6 Abs 4, 9 und 9a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Landes-Pflanzenschutzmittelgesetz (K-LPG, Gesetzesnummer `10000134`), in Kraft seit 20. Februar 1991
(§ 14 Abs 1). Die geltende Fassung enthält Änderungen bis zum 1. Jänner 2026 (§ 3 u. a.); Anlage 1 gilt seit 22. Mai 2026. Dokumentnummern: § 6 `LKT40013311` (Fassung seit 18. Oktober 2019),
§ 6 Abs 9 und 9a in dieser Fassung.

Zitate (wörtlich, Fassung seit 18. 10. 2019):
* **§ 6 Abs 4:** „Als verlässlich nach Abs. 2 lit. b gilt eine Person nicht, sofern sie in den letzten fünf Jahren
  a) von einem ordentlichen Gericht wegen eines Verbrechens oder Vergehens, das unter Gebrauch von Pflanzenschutzmitteln,
  Chemikalien, Pestiziden oder sonstigen giftigen Stoffen verübt wurde, rechtskräftig verurteilt worden ist, oder
  b) mehr als einmal wegen Übertretung dieses Gesetzes oder von pflanzenschutzmittel- oder chemikalienrechtlichen Vorschriften
  bestraft wurde und der Ausschluss von der Ausstellung der Ausbildungsbescheinigung im Hinblick auf die Auswirkungen der
  Verwaltungsübertretung nicht unverhältnismäßig ist.“
* **§ 6 Abs 9, Satz 1 und 2:** „Die erstmalige Ausbildungsbescheinigung (Abs. 2) wird auf die Dauer von sechs Jahren ausgestellt.
  Die Ausbildungsbescheinigung verlängert sich um weitere sechs Jahre, wenn die Teilnahme an einem Fortbildungskurs im Ausmaß
  von mindestens fünf Stunden nachgewiesen wird, der nicht mehr als vier Jahre vor Ablauf der Gültigkeit der
  Ausbildungsbescheinigung absolviert worden ist.“
* **§ 6 Abs 9a:** „Nach Ablauf der Gültigkeit einer Ausbildungsbescheinigung ist die Ausbildungsbescheinigung auf Antrag auf die
  Dauer von sechs Jahren neu auszustellen, wenn die Teilnahme an einem Fortbildungskurs im Ausmaß von mindestens fünf Stunden
  nachgewiesen wird, der nicht mehr als zwei Jahre vor Antragstellung absolviert worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung seit 18. Oktober 2019 (RIS, § 6 `LKT40013311`) hat diese Absätze. Vor diesem Tag galten frühere Fassungen
(2014 und 2012, nicht modelliert); `neuausstellungAm` und `verlaengerungAbs9` geben dafür `none` aus. Für § 6 nennt die Versionsliste des RIS
keine spätere Fassung; das ist die Annahme des Moduls für Abs 9 und 9a.

## Lesarten und Annahmen

* **Zählweise der Jahresfristen:** Ein Jahr wird als Jahrestag gerechnet, ein Tag, den der Monat nicht hat, fällt auf den letzten
  Tag des Monats (`Datum.plusJahre`). Ob der Tag des Ablaufs selbst noch gilt, sagt der Text nicht: das Modell rechnet den Ablauf als
  Jahrestag der Ausstellung und nimmt die Grenztage in die Frist auf (Annahme).
* **„In den letzten fünf Jahren“ (Abs 4):** Der Text sagt nicht, auf welchen Tag die Frist zu beziehen ist. Das Modell nimmt den
  Prüftag als Eingabe. Der Zeitraum gilt nach dem Wortlaut für lit a und lit b gleichermaßen.
* **„Mehr als einmal“ (Abs 4 lit b):** zwei oder mehr Bestrafungen innerhalb der fünf Jahre.
* **Verhältnismäßigkeit (Abs 4 lit b):** ist eine Wertung, keine Tatsache. Sie wird als Eingabe übergeben und nicht entschieden.
* **Verlängerung kraft Gesetzes (Abs 9):** Die Bescheinigung „verlängert sich“, wenn der Kurs nachgewiesen wird. Die Verlässlichkeit nennt
  dieser Satz nicht; wer sie verliert, dem ist die Bescheinigung nach Abs 10 mit Bescheid zu entziehen (nicht modelliert).
* **Verlässlichkeit bei der Neuausstellung (Abs 9a), Lesart:** Die neue Ausstellung setzt wie die erste die Voraussetzungen des Abs 2
  voraus; das Modell nimmt die Verlässlichkeit als Wertung entgegen und verknüpft sie mit „und“.
* **Abs 9 und 9a nennen die Voraussetzung einer Verlängerung („wenn“), nicht ausdrücklich ihre einzige Voraussetzung.** Ein
  Ergebnis „nein“ auf einem der beiden Wege sagt nur, dass dieser Weg nicht offensteht; das Modell sagt deshalb nicht „nein“, wo der Text
  keine Folge nennt (Abs 9: `offen`).

## Befunde

* **Ausschluss wegen Verurteilung oder mehrfacher Bestrafung (`Verlaesslichkeit.unverlaesslich`):** Wer in den letzten fünf Jahren
  rechtskräftig verurteilt wurde, gilt nicht als verlässlich (lit a). Wer zweimal bestraft wurde, und der Ausschluss ist nicht
  unverhältnismäßig, ebenfalls (lit b). Die Verhältnismäßigkeit ist eine Wertung; ohne sie bleibt der Befund `offen`.
* **Fünf Jahre auf den Tag (`innerhalbFuenfJahre`):** Ein Ereignis am selben Tag vor fünf Jahren liegt noch im Zeitraum; einen Tag
  früher nicht mehr.
* **Verlängerung um sechs Jahre (`verlaengerungAbs9`):** Ein nachgewiesener Kurs von mindestens fünf Stunden nicht mehr als vier Jahre vor Ablauf
  verlängert die Bescheinigung; eine Entziehung nach Abs 10 bleibt möglich. Liegt der Kurs nach dem Ablauf, ist es offen (der Text sagt „vor Ablauf“).
* **Neuausstellung nach Ablauf (`neuausstellung`, Abs 9a):** Nach dem Ablauf wird neu ausgestellt, wenn der Kurs nicht mehr als zwei
  Jahre vor dem Antrag liegt. Liegt er länger zurück, ist dieser Weg verschlossen (`nein`), nicht die Bescheinigung insgesamt.

## Nicht modelliert

* **Abs 1 bis 3 (Tätigkeiten, Anwendungen unter Aufsicht, Voraussetzungen der Fachkenntnis):** nur Verlässlichkeit, Dauer und Fristen sind
  hier modelliert. Die Nachweise des Abs 3 sind Eingabe.
* **Abs 1a (Anerkennung der Bescheinigungen anderer Länder):** nicht modelliert.
* **Abs 5 (Nachweis durch schriftliche Erklärung, Fortbildung bei jedem weiteren Antrag):** nicht modelliert.
* **Abs 10 (Entziehung) und Abs 11 (Übertragung der Zuständigkeit):** Bescheide und Verordnung; nicht modelliert.
* **Verschiebung eines Ablauftags auf einen Werktag:** nicht gerechnet; das Verwaltungsverfahrensrecht ist Eingabe, nicht Teil dieses Moduls.
* **§ 7 Abs 1 (erster Satz): Änderung zum 1. Jänner 2027** (Art I Z 5 des Änderungsgesetzes): betrifft die Aufzeichnungen, nicht diese Funktionen.

## Ausprobieren

Die Beispiele zeigen je Vorschrift Grenzfälle auf beiden Seiten: am Tag der Frist, einen Tag danach, und vor dem Geltungsbeginn.
-/

namespace AustrianLawLean.KrntLPMG.Ausbildung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Geltungsbeginn der Fassung von § 6 (RIS `LKT40013311`, seit 18. 10. 2019). -/
def geltungsbeginn : Datum := ⟨2019, 10, 18⟩

/-- Liegt ein Ereignis am Tag `d` innerhalb der letzten fünf Jahre vor dem Prüftag `pruef`? (Grenztage eingeschlossen.) -/
def innerhalbFuenfJahre (d pruef : Datum) : Bool :=
  Datum.le d pruef && Datum.le pruef (d.plusJahre 5)

/-- Tatsachen zur Verlässlichkeit nach § 6 Abs 4. -/
structure Verlaesslichkeit where
  /-- Tage rechtskräftiger Verurteilungen durch ein ordentliches Gericht (lit a). -/
  verurteilungen : List Datum
  /-- Tage der Bestrafungen wegen Übertretungen dieses Gesetzes oder pflanzenschutzmittel- oder chemikalienrechtlicher Vorschriften (lit b). -/
  bestrafungen : List Datum
  /-- Der Ausschluss ist im Hinblick auf die Auswirkungen nicht unverhältnismäßig (lit b): eine Wertung, Eingabe. -/
  nichtUnverhaeltnismaessig : Wertung
  /-- Prüftag; die fünf Jahre werden auf ihn bezogen (Lesart, siehe Kopf). -/
  pruefTag : Datum

/-- Lit a: `ja`, wenn eine Verurteilung innerhalb der fünf Jahre liegt; `none`, wenn ein Tag nach dem Prüftag liegt. -/
def Verlaesslichkeit.litA (v : Verlaesslichkeit) : Option Wertung :=
  if v.verurteilungen.any (fun d => !(Datum.le d v.pruefTag)) then none
  else if v.verurteilungen.any (fun d => innerhalbFuenfJahre d v.pruefTag) then some .ja
  else some .nein

/-- Lit b: mindestens zwei Bestrafungen innerhalb der fünf Jahre und der Ausschluss ist nicht unverhältnismäßig. -/
def Verlaesslichkeit.litB (v : Verlaesslichkeit) : Option Wertung :=
  if v.bestrafungen.any (fun d => !(Datum.le d v.pruefTag)) then none
  else
    let innen := (v.bestrafungen.filter (fun d => innerhalbFuenfJahre d v.pruefTag)).length
    if 2 ≤ innen then some (Wertung.und .ja v.nichtUnverhaeltnismaessig) else some .nein

/-- Nicht verlässlich nach § 6 Abs 4 (`ja`), verlässlich (`nein`), offen. `none` bei einem Tag nach dem Prüftag.

@key 10000134/p6/abs2/litb
@key 10000134/p6/abs4
@nicht-modelliert 10000134/p6/abs1: Pflicht zur Bescheinigung und Verwendung unter Aufsicht; wer sie braucht, behandelt dieses Modul nicht (nur Verlässlichkeit, Ausstellung und Fristen)
@nicht-modelliert 10000134/p6/abs1a: Bescheinigungen anderer Länder gelten bis zum Ablauf; bei Entziehungsgründen Verbot durch Bescheid
@nicht-modelliert 10000134/p6/abs2/satz1: Ausstellung auf Antrag; geprüft wird die Verlässlichkeit, die Kenntnisse sind Tatsache
@nicht-modelliert 10000134/p6/abs2/lita: Kenntnisse nach den Nachweisen des Abs 3, die Tatsachen sind
@nicht-modelliert 10000134/p6/abs3: Liste der Nachweise; ob einer vorliegt, ist eine Tatsache
@nicht-modelliert 10000134/p6/abs5: Beilagen zum Antrag: Formvorschrift
@nicht-modelliert 10000134/p6/abs6: Veranstalter und Inhalt der Ausbildungskurse
@nicht-modelliert 10000134/p6/abs7/satz2: Genehmigung des Lehrplans durch die Landesregierung
@nicht-modelliert 10000134/p6/abs7/satz3: Verordnungsermächtigung zur Gleichwertigkeit
@nicht-modelliert 10000134/p6/abs7/satz4: Anhörung vor der Verordnung
@nicht-modelliert 10000134/p6/abs8: Anerkennung von Ausbildungen nach dem K-BQAG, nicht gelesen
@nicht-modelliert 10000134/p6/abs9/satz3: Veranstalter und Inhalt der Fortbildungskurse
@nicht-modelliert 10000134/p6/abs9/satz4: sinngemäße Geltung der Abs 6 bis 8 für Fortbildungskurse
@nicht-modelliert 10000134/p6/abs10: Entziehung durch Bescheid und Rückgabe
@nicht-modelliert 10000134/p6/abs11: Verordnungsermächtigung zur Zuständigkeit
@nicht-modelliert 10000134/p6/abs12: kostendeckendes Kursentgelt ohne Betrag -/
def Verlaesslichkeit.unverlaesslich (v : Verlaesslichkeit) : Option Wertung :=
  match v.litA, v.litB with
  | some a, some b => some (Wertung.oder a b)
  | _, _ => none

/-- Beispiel: eine Verurteilung von 2019 liegt außerhalb der fünf Jahre: nicht unverlässlich (Verlässlichkeit nach lit a und b). -/
example : Verlaesslichkeit.unverlaesslich ⟨[⟨2019, 1, 1⟩], [], .nein, ⟨2026, 12, 29⟩⟩ = some .nein := by
  decide

/-- Beispiel: eine rechtskräftige Verurteilung vor zwei Jahren schließt aus. -/
example : Verlaesslichkeit.unverlaesslich ⟨[⟨2024, 6, 1⟩], [], .nein, ⟨2026, 12, 29⟩⟩ = some .ja := by
  decide

/-- Beispiel: zwei Bestrafungen innerhalb der Frist; die Verhältnismäßigkeit ist offen: das Ergebnis ist offen. -/
example : Verlaesslichkeit.unverlaesslich ⟨[], [⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩], .offen, ⟨2026, 12, 29⟩⟩ = some .offen := by
  decide

/-- Beispiel: zwei Bestrafungen innerhalb der Frist und der Ausschluss ist unverhältnismäßig nicht: ausgeschlossen. -/
example : Verlaesslichkeit.unverlaesslich ⟨[], [⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩], .ja, ⟨2026, 12, 29⟩⟩ = some .ja := by
  decide

/-- Beispiel: eine Bestrafung allein genügt nicht für lit b. -/
example : Verlaesslichkeit.unverlaesslich ⟨[], [⟨2026, 1, 1⟩], .ja, ⟨2026, 12, 29⟩⟩ = some .nein := by
  decide

/-- Grenztag: die Verurteilung am 29. 12. 2021 liegt am 29. 12. 2026 noch in den letzten fünf Jahren. -/
example : innerhalbFuenfJahre ⟨2021, 12, 29⟩ ⟨2026, 12, 29⟩ = true := by decide

/-- Einen Tag früher liegt sie nicht mehr darin. -/
example : innerhalbFuenfJahre ⟨2021, 12, 28⟩ ⟨2026, 12, 29⟩ = false := by decide

/-- § 6 Abs 7 Satz 1: Ein Ausbildungskurs muss mindestens 20 Stunden dauern.

@key 10000134/p6/abs7/satz1 -/
def ausbildungskursDauerReicht (stunden : Nat) : Bool := 20 ≤ stunden

example : ausbildungskursDauerReicht 20 = true ∧ ausbildungskursDauerReicht 19 = false := by decide

/-- § 6 Abs 9 Satz 1: Die erste Bescheinigung gilt sechs Jahre; das Ende ist als Jahrestag gerechnet (**Annahme**, siehe Kopf).

@key 10000134/p6/abs9/satz1 -/
def ablaufErstmalig (ausstellung : Datum) : Datum := ausstellung.plusJahre 6

example : ablaufErstmalig ⟨2027, 3, 10⟩ = ⟨2033, 3, 10⟩ ∧ ablaufErstmalig ⟨2028, 2, 29⟩ = ⟨2034, 2, 28⟩ := by decide

/-- Verlängerung nach § 6 Abs 9 Satz 2: Teilnahme an einem Fortbildungskurs, nachgewiesen (`nachgewiesen`), mindestens fünf Stunden, nicht
    mehr als vier Jahre vor Ablauf absolviert. `ja`: die Bescheinigung verlängert sich kraft Gesetzes. Ohne einen solchen Kurs: `offen` (der
    Text nennt für diesen Weg keine Folge der Nichterfüllung). Die Entziehung nach Abs 10 ist nicht modelliert. `none` vor der Fassung seit
    18. 10. 2019 (`stichtag`).

@key 10000134/p6/abs9/satz2 -/
def verlaengerungAbs9 (stichtag ablauf teilnahme : Datum) (stunden : Nat) (nachgewiesen : Bool) : Option Wertung :=
  if Datum.le geltungsbeginn stichtag then
    some (if nachgewiesen && decide (5 ≤ stunden) && Datum.le teilnahme ablauf && Datum.le ablauf (teilnahme.plusJahre 4) then .ja
      else .offen)
  else none

/-- Beispiel: Kurs drei Jahre vor Ablauf, sechs Stunden: die Bescheinigung verlängert sich. -/
example : verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2027, 6, 1⟩ 6 true = some .ja := by decide

/-- Beispiel: ohne Nachweis, mit vier Stunden oder nach dem Ablauf: offen. -/
example : verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2027, 6, 1⟩ 6 false = some .offen ∧
    verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2027, 6, 1⟩ 4 true = some .offen ∧
    verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2030, 7, 1⟩ 6 true = some .offen := by decide

/-- Beispiel: genau vier Jahre vor Ablauf genügt, ein Tag mehr nicht. -/
example : verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2026, 6, 1⟩ 5 true = some .ja ∧
    verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2026, 5, 31⟩ 5 true = some .offen := by decide

/-- Beispiel: Ein Kurs am Tag des Ablaufs zählt noch. -/
example : verlaengerungAbs9 ⟨2027, 7, 1⟩ ⟨2030, 6, 1⟩ ⟨2030, 6, 1⟩ 6 true = some .ja := by decide

/-- Am Tag vor dem Beginn der Fassung wird nichts gesagt. -/
example : verlaengerungAbs9 ⟨2019, 10, 17⟩ ⟨2022, 1, 1⟩ ⟨2019, 1, 1⟩ 6 true = none ∧
    verlaengerungAbs9 ⟨2019, 10, 18⟩ ⟨2022, 1, 1⟩ ⟨2019, 1, 1⟩ 6 true = some .ja := by decide

/-- Neuausstellung nach Ablauf (§ 6 Abs 9a): Antrag nach dem Ablauf, Kurs mit mindestens fünf Stunden, nicht mehr als zwei Jahre
    vor dem Antrag, und Verlässlichkeit (Abs 2 lit b, Eingabe). Ein Antrag vor dem Ablauf oder ein Kurs nach dem Antrag: `offen`.
    `nein` heißt nur: dieser Weg ist nicht offen.

@key 10000134/p6/abs9a -/
def neuausstellung (ablauf antrag teilnahme : Datum) (stunden : Nat) (verlaesslich : Wertung) : Wertung :=
  if !(Datum.lt ablauf antrag) then .offen
  else if !(Datum.le teilnahme antrag) then .offen
  else if 5 ≤ stunden && Datum.le antrag (teilnahme.plusJahre 2) then Wertung.und .ja verlaesslich
  else .nein

/-- Neuausstellung am Tag `stichtag`: vor dem Geltungsbeginn nichts (`none`). -/
def neuausstellungAm (stichtag ablauf antrag teilnahme : Datum) (stunden : Nat) (verlaesslich : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn stichtag then some (neuausstellung ablauf antrag teilnahme stunden verlaesslich) else none

/-- Beispiel: Schaltjahr. Ablauf 1. 1. 2026, Kurs am 29. 2. 2024, Antrag am 28. 2. 2026 (Klemmregel): ja; am 1. 3. 2026: nein. -/
example : neuausstellung ⟨2026, 1, 1⟩ ⟨2026, 2, 28⟩ ⟨2024, 2, 29⟩ 5 .ja = .ja ∧
    neuausstellung ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2024, 2, 29⟩ 5 .ja = .nein := by
  decide

/-- Beispiel: Antrag noch vor dem Ablauf: dieser Weg ist nicht offen, es bleibt offen. -/
example : neuausstellung ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ ⟨2025, 6, 1⟩ 5 .ja = .offen := by decide

/-- Beispiel: nicht verlässlich: die Neuausstellung scheitert. -/
example : neuausstellung ⟨2026, 1, 1⟩ ⟨2026, 2, 28⟩ ⟨2024, 2, 29⟩ 5 .nein = .nein := by decide

/-- Am Tag vor dem Geltungsbeginn wird keine Aussage gemacht. -/
theorem neuausstellung_vor_geltungsbeginn (ablauf antrag teilnahme : Datum) (stunden : Nat) (v : Wertung) :
    neuausstellungAm ⟨2019, 10, 17⟩ ablauf antrag teilnahme stunden v = none := by
  unfold neuausstellungAm geltungsbeginn
  rfl

end AustrianLawLean.KrntLPMG.Ausbildung

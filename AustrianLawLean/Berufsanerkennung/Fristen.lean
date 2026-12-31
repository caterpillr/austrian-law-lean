import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufsanerkennung: gemeinsame Fristen der Landesgesetze zur Dienstleistung und zur Anerkennung von Berufsqualifikationen

Gemeinsam für das Vorarlberger Landes-Dienstleistungs- und Berufsrechtsgesetz (`VbgLDBG`) und das Tiroler
EU-Berufsangelegenheiten-Gesetz (`TirEUBAG`). Enthält nur, was beide gleich rechnen: eine Entscheidungsfrist in
Monaten ab einem Tag, die Verlängerung um höchstens zwei Wochen und die Fiktion nach Fristablauf. Die Fassung und
die Stichtage jedes Gesetzes stehen in dessen Modul.

## Lesarten

* **Monate (Annahme).** Gezählt werden vollendete Monate. Die Frist endet am Tag mit derselben Zahl im Zielmonat;
  fehlt er (31. Jänner plus ein Monat), am letzten Tag dieses Monats (`Datum.plusMonate`). Der Tag des Ereignisses
  zählt nicht mit. Die Landesgesetze sagen dazu nichts; ob § 32 AVG gilt, ist nicht geprüft.
* **Freier Endtag.** Die Landesgesetze schweigen dazu, ob ein Ende auf einem Samstag, Sonntag oder Feiertag auf den
  nächsten Werktag rückt. Für Fristen im Verwaltungsverfahren gilt § 33 Abs 2 AVG, nach dem VwGH auch für die Behörde:
  Ra 2018/14/0286 (Erkenntnis vom 28. 3. 2019, zu einem anderen Verfahren) »Mangels gegenteiliger gesetzlicher Anordnung, gilt diese Bestimmung auch für von der Behörde einzuhaltende Fristen«.
  Das Modell folgt dem (`verfahrensfrist`, wie `WKlG.Verfahren`): Samstag, Sonntag und Feiertag rücken. Der Karfreitag und
  der 24. Dezember bleiben `offen`, weil Art 5 EuFrÜb dort anders ausgeht. Dasselbe gilt für Parteifristen (`antragsfrist`).
  Keine Fristen im Verfahren sind die beiden des Tiroler § 9 (Ergänzungsprüfung, Absolvierung): Dort bleibt die
  Verschiebung `offen` (`behoerdenfrist`).
* **Frühjahr 2020.** Das COVID-19-Verwaltungsrechtliche Begleitgesetz verlängert oder unterbricht Fristen um die Zeit vom
  22. März bis 30. April 2020. `Grundlagen.GrundverkehrFrist` gibt in diesen Fällen bis zum spätesten verlängerten Ende `offen`.
* **Verlängerung.** Ob und wie oft die Behörde verlängert hat, ist eine Tatsache und wird eingegeben. Beim Europäischen
  Berufsausweis ist jede Verlängerung mit höchstens zwei Wochen begrenzt, ihre Länge aber nicht eingegeben; die
  Verlängerung der Entscheidungsfrist ist nur als angemessen bestimmt.

## Geltungsbeginn

Die Bausteine haben keine eigene Fassung und kein eigenes Inkrafttreten. Jedes Gesetzesmodul gibt den Stichtag der
angewendeten Bestimmung selbst an (`VbgLDBG.inkraftGenehmigung`, `VbgLDBG.inkraftBerufsausweis`, `TirEUBAG.inkraft`) und
antwortet vor diesem Tag mit `none`. Die Funktionen hier rechnen nur die Frist ab einem gegebenen Tag.

## Rechtsprechung

* Zu den Landesgesetzen selbst (Titel, Stichwörter „Anpassungslehrgang“ und „Berufsausweis“ im Landesverwaltungsgericht
  Vorarlberg und Tirol): kein Erkenntnis, das diese Fristen auslegt. Nicht abgefragt: „Genehmigungsfiktion“,
  „Entscheidungsfrist“ und der Vwgh und Vfgh für diese Gesetze. Deshalb kein Rechtssatz zu den Fristen in den Modulen.
* Zur Fristberechnung: Ra 2018/14/0286 (oben, Verschiebung nach § 33 Abs 2 AVG) und Ro 2015/02/0003 (5. 3. 2015:
  »Die für die Berechnung der Frist des § 43 Abs 1 VwGVG 2014 sind die §§ 32 und 33 AVG … maßgeblich«, Verwaltungsgericht,
  anderes Verfahren; nur als Hinweis).

## Nicht modelliert

* Wortlaut der Anträge und Mängel (AVG § 13 Abs 3): die Entscheidungsfrist beginnt mit dem mängelfreien Antrag,
  das Modell nimmt dieses Datum als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Berufsanerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (spaetestesEnde offenBis beruehrt2020 endeMitOderOhne verlaengertEntscheidung)

/-- Die Antwort `x` gilt nur, wenn der Stichtag (der Tag, an dem der Antrag vorliegt oder einlangt) nicht vor dem
    Inkrafttreten der angewendeten Fassung liegt; sonst `none` (kein Modell für diesen Fall). -/
def abFassung {α : Type} (inkraft stichtag : Datum) (x : α) : Option α :=
  if Datum.le inkraft stichtag then some x else none

/-- Das Ende einer Entscheidungsfrist von `monate` Monaten ab dem Tag, an dem der Antrag vollständig vorliegt. -/
def entscheidungsEnde (vollstaendig : Datum) (monate : Nat) : Datum :=
  vollstaendig.plusMonate monate

/-- Eine Frist der Behörde im Verwaltungsverfahren, die am `ereignis` beginnt und rechnerisch am `ende` abläuft: Ist sie am Tag
    `tag` noch offen (`ja`)? Samstag, Sonntag und Feiertag rücken auf den nächsten Werktag (§ 33 Abs 2 AVG, VwGH Ra 2018/14/0286);
    Karfreitag und 24. Dezember bleiben `offen`. Frühjahr 2020 wie in `behoerdenfrist` (§ 2 Abs 1 Z 2 COVID-19-VwBG).
    Der Kalender zählt erst ab dem Jahr 2000; liegt eines der Daten davor, ist das Ergebnis `offen`. -/
def verfahrensfrist (ereignis ende tag : Datum) : Wertung :=
  if ereignis.jahr < 2000 ∨ ende.jahr < 2000 ∨ tag.jahr < 2000 then .offen else
  offenBis ((Fristende.endeAvgOderArt5 ende).rechtzeitig tag.toTag) (beruehrt2020 ereignis ende)
    (endeMitOderOhne (verlaengertEntscheidung ereignis ende)) tag

/-- Beispiel (Grenze des Kalenders): Vor dem Jahr 2000 bleibt die Antwort `offen`, ab dem 1. Jänner 2000 wird gerechnet. -/
example : verfahrensfrist ⟨1999, 12, 31⟩ ⟨2000, 3, 31⟩ ⟨2000, 4, 3⟩ = .offen ∧
    verfahrensfrist ⟨2000, 1, 1⟩ ⟨2000, 4, 3⟩ ⟨2000, 4, 3⟩ = .ja ∧
    verfahrensfrist ⟨2000, 1, 1⟩ ⟨2000, 4, 3⟩ ⟨2000, 4, 4⟩ = .nein := by
  decide +kernel

/-- Ob die Behörde am Tag `tag` rechtzeitig (`ja`) entschieden hat, wenn die Frist von `monate` Monaten ab
    `vollstaendig` läuft. Ist eine Verlängerung ausgesprochen (`verlaengert`), ist das neue Ende nicht festgelegt
    (Angemessenheit, Begründung): bis zum ursprünglichen Ende (samt Verschiebung) `ja`, danach `offen`. Ohne Verlängerung
    entscheidet `verfahrensfrist`. -/
def rechtzeitigEntschieden (vollstaendig tag : Datum) (monate : Nat) (verlaengert : Bool) : Wertung :=
  if verlaengert then
    (if Datum.le tag (entscheidungsEnde vollstaendig monate) ||
      verfahrensfrist vollstaendig (entscheidungsEnde vollstaendig monate) tag == .ja then .ja else .offen)
  else
    verfahrensfrist vollstaendig (entscheidungsEnde vollstaendig monate) tag

/-- Gilt die Genehmigung am Tag `tag` als erteilt, weil bis dahin kein Bescheid ergangen ist? Voraussetzung (Tatsache,
    nicht gerechnet): bis zum Tag `tag` ist kein Bescheid erlassen worden. `vorgesehen` ist eine Eingabe: sieht das
    Landesgesetz, das den Beruf regelt, die Fiktion vor? Sieht es sie nicht vor, gilt nichts
    (`nein`). Die Fiktion tritt nur nach dem Ende der Frist ein: Ist die Entscheidung rechtzeitig (`ja`), ist sie `nein`,
    und zwar auch bei ungeklärter Vorsehung. Dazwischen (Verlängerung, Karfreitag, 24. Dezember) ist sie `offen`. -/
def fiktionEingetreten (vorgesehen : Wertung) (vollstaendig tag : Datum) (monate : Nat) (verlaengert : Bool) : Wertung :=
  Wertung.und vorgesehen (rechtzeitigEntschieden vollstaendig tag monate verlaengert).nicht

/-- Ausstellung eines Europäischen Berufsausweises innerhalb von `monate` Monaten nach dem Einlangen des Antrags
    (VbgLDBG § 22 Abs 5, TirEUBAG § 16 Abs 7). Die Behörde kann die Frist höchstens zweimal um zwei Wochen verlängern
    (`verlaengerungen`); die zweite Verlängerung nur aus besonderen Gründen (`zweiteBegruendet`). Die Länge jeder
    Verlängerung ist nicht eingegeben, nur die Grenze: Das Ende liegt zwischen dem Monatsende und dem um höchstens
    `14 * verlaengerungen` Tage späteren Tag (jede Verlängerung kann an das auf den Werktag gerückte Ende der vorigen anschließen). Beide Grenzen werden gerechnet; stimmen sie überein, steht das Ergebnis
    fest, sonst ist es `offen`. Unmögliche Eingaben (keine oder mehr als zwei Monate, mehr als zwei Verlängerungen, zweite
    ohne Grund) ergeben `none`. -/
def ausstellungRechtzeitig (einlangen tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if monate == 0 || decide (2 < monate) || decide (2 < verlaengerungen) || (verlaengerungen == 2 && !zweiteBegruendet) then none
  else
    let rechnerisch := einlangen.plusMonate monate
    let verlaengere := fun e : Datum => (spaetestesEnde e).plusTage 14
    let hoechstens := match verlaengerungen with
      | 0 => rechnerisch
      | 1 => verlaengere rechnerisch
      | _ => verlaengere (verlaengere rechnerisch)
    let frueh := verfahrensfrist einlangen rechnerisch tag
    let spaet := verfahrensfrist einlangen hoechstens tag
    some (if frueh = spaet then frueh else .offen)

/-- Beispiel (zwei Verlängerungen): Einlangen 30. März 2026, ein Monat. Das erste Ende kann von 30. April auf 14. Mai
    (Christi Himmelfahrt) und damit den 15. Mai rücken; mit der zweiten Verlängerung ist der 29. Mai noch nicht verspätet. -/
example : ausstellungRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 5, 29⟩ 1 2 true = some .offen := by decide +kernel

/-- Die Fiktion der Ausstellung: Gilt der Europäische Berufsausweis als ausgestellt, weil die Frist ohne Ausstellung
    und ohne Abweisung abgelaufen ist (VbgLDBG § 22 Abs 6, TirEUBAG § 16 Abs 8)? Die Gegenseite von
    `ausstellungRechtzeitig`; dieselbe Voraussetzung wie bei `fiktionEingetreten` (kein Ausweis bis zum Tag). -/
def ausstellungFiktiv (einlangen tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  (ausstellungRechtzeitig einlangen tag monate verlaengerungen zweiteBegruendet).map Wertung.nicht

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): Eine Verlängerung ändert nichts an einer Entscheidung vor dem ursprünglichen Ende. -/
theorem verlaengert_ja_bis_ende (v t : Datum) (n : Nat) (h : Datum.le t (entscheidungsEnde v n) = true) :
    rechtzeitigEntschieden v t n true = .ja := by
  simp [rechtzeitigEntschieden, h]

/-- Beispiel: Entscheidung am 30. April 2026 bei Frist bis 30. April 2026 (drei Monate ab dem 31. Jänner), auch mit Verlängerung. -/
example : rechtzeitigEntschieden ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ 3 true = .ja :=
  verlaengert_ja_bis_ende ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ 3 (by decide +kernel)

/-- Ausgewiesen (entfaltet die Definition): Eine zweite Verlängerung ohne besonderen Grund ist unmöglich. -/
theorem zweite_verlaengerung_ohne_grund (e t : Datum) (m : Nat) :
    ausstellungRechtzeitig e t m 2 false = none := by
  unfold ausstellungRechtzeitig
  exact ite_eq_left (by simp)

/-- Beispiel: Zwei Verlängerungen ohne besonderen Grund gibt es nicht; das Modell sagt `none`. -/
example : ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 2 false = none :=
  zweite_verlaengerung_ohne_grund ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1

/-- Beispiel: Die Entscheidungsfrist von drei Monaten ab dem 31. Jänner 2026 endet am 30. April 2026; eine Entscheidung
    am 1. Mai 2026 ist verspätet, am 30. April rechtzeitig (der Monat hat keinen 31. April). -/
example : entscheidungsEnde ⟨2026, 1, 31⟩ 3 = ⟨2026, 4, 30⟩ ∧
    rechtzeitigEntschieden ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ 3 false = .ja ∧
    rechtzeitigEntschieden ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ 3 false = .nein := by
  decide +kernel

/-- Beispiel (Verschiebung): Das Ende fiel auf Samstag, den 15. August 2026 (Mariä Himmelfahrt). Eine
    Entscheidung am Montag, dem 17. August, ist noch rechtzeitig, am 18. August verspätet; mit Verlängerung ist es dann offen.
    Endet die Frist am Karfreitag, dem 3. April 2026, bleibt der Dienstag nach Ostern offen. -/
example : rechtzeitigEntschieden ⟨2026, 5, 15⟩ ⟨2026, 8, 14⟩ 3 false = .ja ∧
    rechtzeitigEntschieden ⟨2026, 5, 15⟩ ⟨2026, 8, 17⟩ 3 false = .ja ∧
    rechtzeitigEntschieden ⟨2026, 5, 15⟩ ⟨2026, 8, 17⟩ 3 true = .ja ∧
    rechtzeitigEntschieden ⟨2026, 5, 15⟩ ⟨2026, 8, 18⟩ 3 true = .offen ∧
    rechtzeitigEntschieden ⟨2026, 1, 3⟩ ⟨2026, 4, 7⟩ 3 false = .offen ∧
    rechtzeitigEntschieden ⟨2026, 5, 15⟩ ⟨2026, 8, 18⟩ 3 false = .nein := by
  decide +kernel

/-- Beispiel: Die Fiktion tritt am 1. Mai 2026 ein, wenn das Gesetz sie vorsieht und kein Bescheid ergangen ist;
    am 30. April 2026 noch nicht. Sieht das Gesetz sie nicht vor, gilt nichts. -/
example : fiktionEingetreten .ja ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ 3 false = .ja ∧
    fiktionEingetreten .ja ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ 3 false = .nein ∧
    fiktionEingetreten .offen ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ 3 false = .offen ∧
    fiktionEingetreten .nein ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ 3 false = .nein := by
  decide +kernel

/-- Beispiel (Ausstellung): Einlangen am 10. März 2026, eine Frist von einem Monat endet am 10. April 2026 (Freitag).
    Eine Verlängerung um höchstens zwei Wochen lässt das Ende bis zum 24. April offen (zwischen dem 10. und dem
    24. April ist es `offen`, ab dem 25. April `nein`); eine zweite Verlängerung ohne Grund ist unmöglich, zwei
    Verlängerungen mit Grund lassen das Ende bis zum 8. Mai offen. -/
example : ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false = some .ja ∧
    ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false = some .nein ∧
    ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 1 false = some .offen ∧
    ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 25⟩ 1 1 false = some .nein ∧
    ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ 1 2 true = some .offen ∧
    ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ 1 2 false = none ∧
    ausstellungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 8⟩ 1 3 true = none := by
  decide +kernel

end AustrianLawLean.Berufsanerkennung


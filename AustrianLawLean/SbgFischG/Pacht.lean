import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SbgFischG.Novelle2027

/-!
# Salzburger Fischereigesetz 2002: Verpachtung, Auflösung und Bewirtschafter (§§ 4, 5, 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fischereigesetz 2002 (Gesetzesnummer 20000203), geltende Fassung am 27. Dezember 2026:
§ 4 (`LSB40023713`), § 5 (`LSB40023714`), § 8 (`LSB40023716`), alle ab 24. März 2020; § 55
(`LSB40004174`).

Zitate (Wortlaut aus dem RIS-Text):
* **§ 4 Abs 2 lit a:** „an eine natürliche Person, die entscheidungsfähig und volljährig ist, die fischereifachliche
  Bewirtschaftereignung aufweist und im Besitz einer gültigen Jahresfischerkarte ist;“
* **§ 4 Abs 3:** „Der Pachtvertrag bedarf der Schriftform und ist auf mindestens neun Kalenderjahre abzuschließen. Eine
  Ausfertigung des Pachtvertrages sowie jede Änderung des Pachtvertrages ist binnen vier Wochen ab Unterfertigung durch
  Verpächter und Pächter dem Landesfischereiverband zu übermitteln.“
* **§ 4 Abs 4:** „Nach Ablauf von sechs Wochen ab Vorlage des Pachtvertrages gemäß Abs 3 kann ein solcher Auftrag nicht
  mehr ergehen; der Pachtvertrag gilt als endgültig zur Kenntnis genommen.“
* **§ 4 Abs 5 Satz 2:** „Ein Unterpachtvertrag ist stets auf die (restliche) Dauer des zugrunde liegenden
  Pachtvertrages abzuschließen.“
* **§ 5 Abs 1:** „Der Pachtvertrag kann vom Landesfischereiverband aufgelöst werden, wenn der Pächter … c) nicht bis
  spätestens 30. April jedes Jahres im Besitz einer gültigen Salzburger Jahresfischerkarte ist;“ und: „Ist ein
  Bewirtschafter bestellt, kann die Auflösung nur ausgesprochen werden, wenn der Pächter das Vorliegen der
  Auflösungsgründe der lit d bis f mitzuverantworten hat.“
* **§ 8 Abs 1:** „Das Fischwasser darf nur durch eine entscheidungsfähige volljährige Person bewirtschaftet werden, die
  die fischereifachliche Bewirtschaftereignung aufweist und im Besitz einer gültigen Jahresfischerkarte ist
  (Bewirtschafter).“
* **§ 8 Abs 3:** „Nach Ablauf von drei Monaten ab Einlangen der Anzeige kann eine Unwirksamerklärung nicht mehr
  erfolgen; die Bestellung gilt als endgültig zur Kenntnis genommen.“
* **§ 55 Abs 3:** „Zum Zeitpunkt des Inkrafttretens dieses Gesetzes bestehende Pachtverträge gelten als Pachtverträge
  im Sinn dieses Gesetzes. Die darin vereinbarte Pachtdauer bleibt von diesem Gesetz unberührt. Solche Pachtverträge
  dürfen nur verlängert werden, wenn sie den Bestimmungen dieses Gesetzes entsprechen.“

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 133/2026)

§ 4 (`LSB40032279`), § 8 (`LSB40032281`), Beginn nach § 57 Abs 17 (LGBl. Nr. 133/2026, Z 30); Überblick in `SbgFischG/Novelle2027.lean`.
§ 8 verlangt neu die Bestellung binnen vier Wochen und lässt die Unwirksamerklärung nur nach einem erfolglosen Auftrag zu:
`bestellungRechtzeitig`, `anzeigeRechtzeitig`, `auftragBewirtschafterZulaessig`, `nachweisRechtzeitig`,
`verlaengerungZulaessig`. `unwirksamErklaerbar` ist die alte Regel und gibt ab 2027 `none`. Von § 4 ändert die Novelle keine
der hier gerechneten Fristen; die Bekanntgabe des Bewirtschafters mit dem Pachtvertrag entfällt. Nicht gerechnet: die Folge
eines erfolglosen Auftrags (§ 8 Abs 3 Satz 5, Unwirksamerklärung mit Bescheid).

## Geltungsbeginn

Die modellierten Fassungen der §§ 4, 5 und 8 gelten seit 24. März 2020 (`inkraft`). Frühere Fassungen sind nicht
gelesen: Jede Funktion mit Stichtag gibt davor `none` (`unterpachtDauerPasst` vergleicht nur zwei Enddaten).

## Rechtsprechung

RIS-Abfragen am 27. Dezember 2026. Norm ‚FischereiG Slbg 2002‘ (VwGH, Rechtssätze; LVwG): kein Treffer. Norm ‚FischereiG Slbg 1969‘ (VwGH): drei
Rechtssätze zum früheren Gesetz (dingliches Recht, Fischereibuch), keiner zu den hier gerechneten Regeln. Kein Rechtssatz
ist zitiert.

## Befunde

* **Neun Kalenderjahre sind nicht neun Jahre (`dauerGenuegt_mitten_im_jahr`):** Ein Vertrag vom 1. Juni 2026 bis 31.
  Mai 2035 läuft neun Jahre, erfasst aber nur acht volle Kalenderjahre und berührt zehn: Das Modell sagt `offen`.
* **Sechs Wochen Schweigen wirken (`auftragNochZulaessig`):** Danach gilt der Pachtvertrag als endgültig zur Kenntnis
  genommen, auch wenn er Mängel hat.
* **Die Mitverantwortung ist nur für lit d bis f verlangt (`aufloesungMoeglich_bewirtschafter`):** Lit a wirkt auch ohne
  sie, lit b setzt voraus, dass kein Bewirtschafter bestellt ist. Ob lit c (Jahresfischerkarte) einen Pächter mit Bewirtschafter trifft, der nach § 4 Abs 2 gar keine Karte
  braucht, lässt der Text offen.

## Nicht modelliert

* § 3 Abs 3 und 4 (Teilung nur mit Bewilligung; Löschung aus dem Fischereibuch): ohne eigene Rechnung.
* § 4 Abs 4 im Übrigen (Inhalt des Bescheids, Beschwerde), Abs 6 (Eintritt des Pächters in Rechte und Pflichten), § 5
  Abs 2 (Insolvenz) und Abs 3 (Haftung für den Ausfall).
* Ob „Gewähr für die ordnungsgemäße Bewirtschaftung“ besteht (§ 8 Abs 2): Eingabe.
* Alte Verträge (§ 55 Abs 3): Für Verträge, die beim Inkrafttreten am 1. Jänner 2003 bestanden, bleibt die vereinbarte
  Dauer unberührt; verlängert werden dürfen sie nur, wenn sie dem Gesetz entsprechen. `dauerGenuegt` sagt für sie `none`.
-/

-- Modultabelle: Slbg FischereiG 2002 §§ 4, 5, 8 (Verpachtung, Auflösung, Bewirtschafter) | `dauerGenuegt`, `aufloesungMoeglich`

namespace AustrianLawLean.SbgFischG.Pacht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)

/-- Ab diesem Tag gelten die modellierten Fassungen der §§ 4, 5 und 8. -/
def inkraft : Datum := ⟨2020, 3, 24⟩

/-- `none` vor dem Geltungsbeginn der gelesenen Fassung. -/
def abGeltung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag inkraft then none else some x

/-! ## Pächter (§ 4 Abs 2) -/

/-- Wer pachtet. -/
inductive Paechter where
  /-- Natürliche Person mit allen Voraussetzungen des § 4 Abs 2 lit a außer Entscheidungsfähigkeit und Volljährigkeit, die
  eigens Felder sind. -/
  | natuerlich (entscheidungsfaehig volljaehrig eignung karte : Bool)
  /-- Juristische Person oder Personenmehrheit (lit c). -/
  | juristisch
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Darf an diese Person verpachtet werden? `bewirtschafter` heißt, dass ein Bewirtschafter bestellt wird. -/
def verpachtbar : Paechter → (bewirtschafter : Bool) → Bool
  | .natuerlich e v eig karte, bew => e && v && ((eig && karte) || bew)
  | .juristisch, bew => bew

/-- Lit b: Wer entscheidungsfähig und volljährig ist, aber keine Eignung hat, braucht einen Bewirtschafter. -/
theorem ohne_eignung_braucht_bewirtschafter (karte : Bool) :
    verpachtbar (.natuerlich true true false karte) false = false ∧
    verpachtbar (.natuerlich true true false karte) true = true := by
  cases karte <;> decide

/-- Lit a und b: Ein Minderjähriger kann nie pachten, auch nicht mit Bewirtschafter. -/
theorem sbg_minderjaehrig_nie (e eig karte bew : Bool) : verpachtbar (.natuerlich e false eig karte) bew = false := by
  cases e <;> cases eig <;> cases karte <;> cases bew <;> rfl

/-- Lit c: Eine juristische Person braucht immer einen Bewirtschafter. -/
theorem juristisch_gdw (bew : Bool) : verpachtbar .juristisch bew = bew := rfl

example : verpachtbar (.natuerlich true true true true) false = true := by decide

/-! ## Dauer des Pachtvertrags (§ 4 Abs 3) -/

/-- Die vollen Kalenderjahre zwischen `beginn` und `ende` (beide Tage eingeschlossen). -/
def volleKalenderjahre (beginn ende : Datum) : Nat :=
  let erstes := if beginn.monat = 1 ∧ beginn.tag = 1 then beginn.jahr else beginn.jahr + 1
  let letztes := if ende.monat = 12 ∧ ende.tag = 31 then ende.jahr + 1 else ende.jahr
  letztes - erstes

/-- Die berührten Kalenderjahre. -/
def beruehrteKalenderjahre (beginn ende : Datum) : Nat := ende.jahr + 1 - beginn.jahr

/-- § 4 Abs 3 Satz 1: „auf mindestens neun Kalenderjahre“. `ja`, wenn neun volle Kalenderjahre erfasst sind, `nein`,
wenn höchstens acht berührt werden, sonst `offen` (ob angebrochene Jahre zählen, sagt der Text nicht; Lesart).
`schriftlich` ist eine Tatsache. Nicht für Unterpachtverträge: Sie laufen auf die restliche Dauer (§ 4 Abs 5,
`unterpachtDauerPasst`). Vor dem Geltungsbeginn (nach dem Beginn des Vertrags) `none`. -/
def dauerGenuegt (beginn ende : Datum) (schriftlich : Bool) : Option Wertung :=
  abGeltung beginn
    (if !schriftlich then nein
     else if 9 ≤ volleKalenderjahre beginn ende then ja
     else if beruehrteKalenderjahre beginn ende < 9 then nein
     else offen)

/-- Von 1. Jänner 2026 bis 31. Dezember 2034 sind es neun Kalenderjahre, bis 30. Dezember 2034 nur noch acht volle. -/
theorem dauerGenuegt_grenze :
    dauerGenuegt ⟨2026, 1, 1⟩ ⟨2034, 12, 31⟩ true = some ja ∧
    dauerGenuegt ⟨2026, 1, 1⟩ ⟨2034, 12, 30⟩ true = some offen ∧
    dauerGenuegt ⟨2026, 1, 1⟩ ⟨2033, 12, 31⟩ true = some nein := by decide

/-- Neun Jahre ab Jahresmitte sind nicht neun volle Kalenderjahre. -/
theorem dauerGenuegt_mitten_im_jahr :
    dauerGenuegt ⟨2026, 6, 1⟩ ⟨2035, 5, 31⟩ true = some offen ∧
    dauerGenuegt ⟨2026, 6, 1⟩ ⟨2035, 12, 31⟩ true = some ja := by decide

/-- Ohne Schriftform genügt auch eine lange Dauer nicht, und vor dem 24. März 2020 macht das Modell keine Aussage. -/
theorem dauerGenuegt_form_und_alt :
    dauerGenuegt ⟨2026, 1, 1⟩ ⟨2040, 12, 31⟩ false = some nein ∧
    dauerGenuegt ⟨2020, 3, 23⟩ ⟨2040, 12, 31⟩ true = none ∧
    dauerGenuegt ⟨2020, 3, 24⟩ ⟨2029, 12, 31⟩ true = some ja := by decide

/-! ## Fristen des § 4 Abs 3 und 4 -/

/-- § 4 Abs 3 Satz 2: Übermittlung „binnen vier Wochen ab Unterfertigung“. Ein Ende am freien Tag ist nach
`rechtzeitigAvgOderArt5` offen. -/
def uebermittlungRechtzeitig (unterfertigung eingang : Datum) : Option Wertung :=
  abGeltung unterfertigung (rechtzeitigAvgOderArt5 (unterfertigung.plusTage 28) eingang)

/-- Am 28. Tag (30. März 2026, Montag) rechtzeitig, am 29. nicht mehr. -/
theorem uebermittlung_grenze :
    uebermittlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some ja ∧
    uebermittlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some nein := by decide +kernel

/-- § 4 Abs 4 Satz 3: Kann der Verband an diesem Tag noch eine Änderung auftragen? Nach sechs Wochen ab Vorlage „kann
ein solcher Auftrag nicht mehr ergehen“. Höchstfrist der Behörde: Ob ein Ende am freien Tag verschoben wird, ist offen. -/
def auftragNochZulaessig (vorlage auftrag : Datum) : Option Wertung :=
  abGeltung vorlage (rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 42) auftrag)

/-- Am 42. Tag ja, am 43. nicht mehr; dann gilt der Vertrag als zur Kenntnis genommen. -/
theorem auftrag_grenze :
    auftragNochZulaessig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some ja ∧
    auftragNochZulaessig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some nein := by decide +kernel

/-- Fristende am Samstag, 18. April 2026: Am Montag ist es offen. -/
theorem auftrag_wochenende :
    auftragNochZulaessig ⟨2026, 3, 7⟩ ⟨2026, 4, 18⟩ = some ja ∧
    auftragNochZulaessig ⟨2026, 3, 7⟩ ⟨2026, 4, 20⟩ = some offen ∧
    auftragNochZulaessig ⟨2026, 3, 7⟩ ⟨2026, 4, 21⟩ = some nein := by decide +kernel

/-- § 4 Abs 4 Satz 2 und 4: Frist von drei Monaten, den geänderten Vertrag vorzulegen oder den Bewirtschafter bekannt zu
geben; sonst wird der Vertrag für unwirksam erklärt. Ab 2027 (LGBl. Nr. 133/2026) entfällt die Bekanntgabe des
Bewirtschafters an dieser Stelle. -/
def nachreichungRechtzeitig (auftrag eingang : Datum) : Option Wertung :=
  abGeltung auftrag (rechtzeitigAvgOderArt5 (auftrag.plusMonate 3) eingang)

theorem nachreichung_grenze :
    nachreichungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some ja ∧
    nachreichungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some nein := by decide +kernel

/-! ## Unterpacht (§ 4 Abs 5) -/

/-- § 4 Abs 5 Satz 2: Der Unterpachtvertrag muss auf die restliche Dauer des Pachtvertrags abgeschlossen sein, also mit
ihm enden. -/
def unterpachtDauerPasst (pachtEnde unterpachtEnde : Datum) : Bool := decide (unterpachtEnde = pachtEnde)

theorem unterpacht_grenze :
    unterpachtDauerPasst ⟨2034, 12, 31⟩ ⟨2034, 12, 31⟩ = true ∧
    unterpachtDauerPasst ⟨2034, 12, 31⟩ ⟨2034, 12, 30⟩ = false := by decide

/-- § 4 Abs 5 Satz 1 und 2: Prüfung eines Unterpachtvertrags. Die Abs 1 bis 4 gelten sinngemäß: Unterpächter nach Abs 2 (bei
Bedarf mit Bewirtschafter, `verpachtbar`), Schriftform (Abs 3), ordnungsgemäße Bewirtschaftung (Abs 1, `bedingungen`); statt
der neun Jahre gilt die restliche Dauer (`unterpachtDauerPasst`). Ein Verstoß gibt `nein`, sonst `offen`: Die Überprüfung des
Vertrags durch den Verband (Abs 4) und die Vorlage (Abs 3, `uebermittlungRechtzeitig`) sind nicht gerechnet. Vor dem
Geltungsbeginn (nach dem Beginn) `none`. `bewirtschafter = false` heißt: Es wird keiner bestellt (§ 4 Abs 2 lit c), nicht
bloß: beim Vertragsschluss noch nicht bestellt (§ 4 Abs 4 ab 2027). -/
def unterpachtPruefung (beginn : Datum) (p : Paechter) (bewirtschafter schriftlich : Bool)
    (pachtEnde unterpachtEnde : Datum) (bedingungen : Wertung) : Option Wertung :=
  abGeltung beginn
    (if verpachtbar p bewirtschafter && schriftlich && unterpachtDauerPasst pachtEnde unterpachtEnde then
       Wertung.und offen bedingungen
     else nein)

theorem unterpacht_pruefung_faelle :
    unterpachtPruefung ⟨2026, 1, 1⟩ (.natuerlich true true false false) false true ⟨2034, 12, 31⟩ ⟨2034, 12, 31⟩ ja = some nein ∧
    unterpachtPruefung ⟨2026, 1, 1⟩ (.natuerlich true true false false) true true ⟨2034, 12, 31⟩ ⟨2034, 12, 31⟩ ja = some offen ∧
    unterpachtPruefung ⟨2026, 1, 1⟩ .juristisch true false ⟨2034, 12, 31⟩ ⟨2034, 12, 31⟩ ja = some nein ∧
    unterpachtPruefung ⟨2026, 1, 1⟩ .juristisch true true ⟨2034, 12, 31⟩ ⟨2033, 12, 31⟩ ja = some nein ∧
    unterpachtPruefung ⟨2026, 1, 1⟩ .juristisch true true ⟨2034, 12, 31⟩ ⟨2034, 12, 31⟩ nein = some nein ∧
    unterpachtPruefung ⟨2019, 1, 1⟩ .juristisch true true ⟨2034, 12, 31⟩ ⟨2034, 12, 31⟩ ja = none := by decide

/-! ## Auflösung (§ 5 Abs 1) -/

/-- Die Gründe des § 5 Abs 1. -/
inductive Grund where
  | voraussetzungenWeg
  | keinBewirtschafter
  /-- lit c: nicht bis spätestens 30. April im Besitz der Salzburger Jahresfischerkarte. -/
  | keineKarte
  | schutzvorschriften
  | massnahmenNichtDurchgefuehrt
  | gesetzwidrigeAusuebung
  deriving DecidableEq, Repr

/-- Die Gründe der lit d bis f. -/
def Grund.ausDbisF : Grund → Bool
  | .schutzvorschriften | .massnahmenNichtDurchgefuehrt | .gesetzwidrigeAusuebung => true
  | _ => false

/-- § 5 Abs 1: Kann der Verband den Vertrag auflösen? „kann“: Ermessen, kein Zwang. Bei bestelltem Bewirtschafter wirken
lit d bis f nur, wenn der Pächter sie mitzuverantworten hat (`mitverantwortet`). `vorliegt` sagt, ob der Grund
verwirklicht ist (bei lit b, d, e, f mit der dort verlangten Aufforderung, Wiederholung oder Ermahnung). Lit b (kein
Bewirtschafter bestellt) scheidet bei bestelltem Bewirtschafter aus. Lit c bei bestelltem Bewirtschafter ist `offen`
(Lesart): § 4 Abs 2 lit b und c lassen die Pacht ohne Karte zu (eine juristische Person kann keine haben), lit c nennt
aber jeden Pächter. -/
def aufloesungMoeglich (g : Grund) (vorliegt bewirtschafterBestellt : Bool) (mitverantwortet : Wertung) : Wertung :=
  if !vorliegt then nein
  else if g = .keinBewirtschafter && bewirtschafterBestellt then nein
  else if g = .keineKarte && bewirtschafterBestellt then offen
  else if g.ausDbisF && bewirtschafterBestellt then mitverantwortet
  else ja

/-- Lit d bis f brauchen bei bestelltem Bewirtschafter die Mitverantwortung, lit a nicht; lit b scheidet dann aus, lit c ist
offen. -/
theorem aufloesungMoeglich_bewirtschafter (m : Wertung) :
    aufloesungMoeglich .voraussetzungenWeg true true m = ja ∧
    aufloesungMoeglich .keinBewirtschafter true true m = nein ∧
    aufloesungMoeglich .keinBewirtschafter true false m = ja ∧
    aufloesungMoeglich .keineKarte true true m = offen ∧
    aufloesungMoeglich .keineKarte true false m = ja ∧
    aufloesungMoeglich .schutzvorschriften true true m = m ∧
    aufloesungMoeglich .schutzvorschriften true false m = ja := by
  cases m <;> decide

/-- Ohne verwirklichten Grund keine Auflösung. -/
theorem kein_grund_keine_aufloesung (g : Grund) (b : Bool) (m : Wertung) :
    aufloesungMoeglich g false b m = nein := rfl

/-- § 5 Abs 1 lit c: Liegt der Grund in diesem Jahr vor? `karte` ist die Jahresfischerkarte als Paar aus dem Kalenderjahr,
für das sie gilt (§ 16 Abs 1), und dem Tag, ab dem sie besessen wird (`none`: keine); eine Karte für ein anderes Jahr zählt
nicht. Bis zum 30. April kann der Grund nicht vorliegen. -/
def karteFehlt (karte : Option (Nat × Datum)) (jahr : Nat) (stichtag : Datum) : Option Wertung :=
  abGeltung stichtag
    (if Datum.le stichtag ⟨jahr, 4, 30⟩ then nein
     else
      let seit := match karte with
        | some (j, s) => if j = jahr && Datum.le s stichtag then s else stichtag
        | none => stichtag
      Wertung.nicht (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 30⟩ seit))

/-- Mit Karte vom 30. April liegt nichts vor, mit Karte ab 1. Mai 2026 schon (der 30. April 2026 ist ein Donnerstag). Eine
Karte für 2025 zählt 2026 nicht. -/
theorem karteFehlt_grenze :
    karteFehlt (some (2026, ⟨2026, 4, 30⟩)) 2026 ⟨2026, 6, 1⟩ = some nein ∧
    karteFehlt (some (2026, ⟨2026, 5, 1⟩)) 2026 ⟨2026, 6, 1⟩ = some ja ∧
    karteFehlt (some (2025, ⟨2025, 4, 1⟩)) 2026 ⟨2026, 6, 1⟩ = some ja ∧
    karteFehlt none 2026 ⟨2026, 4, 30⟩ = some nein ∧
    karteFehlt none 2026 ⟨2026, 5, 1⟩ = some ja := by decide +kernel

/-- Fällt der 30. April auf einen Sonntag (2028, der 1. Mai ist Feiertag), sagt der Text nicht, ob eine Karte ab Dienstag,
2. Mai, noch genügt (`offen`, Lesart); ab 3. Mai fehlt sie jedenfalls. -/
theorem karteFehlt_sonntag :
    karteFehlt (some (2028, ⟨2028, 4, 30⟩)) 2028 ⟨2028, 6, 1⟩ = some nein ∧
    karteFehlt none 2028 ⟨2028, 5, 2⟩ = some offen ∧
    karteFehlt (some (2028, ⟨2028, 5, 2⟩)) 2028 ⟨2028, 6, 1⟩ = some offen ∧
    karteFehlt (some (2028, ⟨2028, 5, 3⟩)) 2028 ⟨2028, 6, 1⟩ = some ja ∧
    karteFehlt none 2028 ⟨2028, 5, 3⟩ = some ja := by decide +kernel

/-! ## Bewirtschafter (§ 8) -/

/-- § 8 Abs 1: die Voraussetzungen der Person. -/
def alsBewirtschafterGeeignet (entscheidungsfaehig volljaehrig eignung karte : Bool) : Bool :=
  entscheidungsfaehig && volljaehrig && eignung && karte

theorem geeignet_braucht_alles (e v f k : Bool) :
    alsBewirtschafterGeeignet e v f k = true ↔ e = true ∧ v = true ∧ f = true ∧ k = true := by
  cases e <;> cases v <;> cases f <;> cases k <;> decide

/-- § 8 Abs 2: Muss ein Bewirtschafter bestellt werden? Wenn der Berechtigte (oder Pächter) die Voraussetzungen nicht
erfüllt oder nicht selbst bewirtschaften will. -/
def bewirtschafterNoetig (selbstGeeignet willSelbst : Bool) : Bool := !(selbstGeeignet && willSelbst)

theorem noetig_gdw (g w : Bool) : bewirtschafterNoetig g w = true ↔ g = false ∨ w = false := by
  cases g <;> cases w <;> decide

/-- Wen die Pflichten des Bewirtschafters treffen (§ 8 Abs 2 letzter Satz, Abs 4). -/
inductive Pflichtentraeger where
  | berechtigter
  | paechter
  | bewirtschafter
  deriving DecidableEq, Repr

/-- § 8 Abs 2 letzter Satz und Abs 4: Bis zur wirksamen Bestellung der Berechtigte oder (bei Verpachtung) der Pächter,
danach der Bewirtschafter. -/
def pflichtentraeger (wirksamBestellt verpachtet : Bool) : Pflichtentraeger :=
  if wirksamBestellt then .bewirtschafter else if verpachtet then .paechter else .berechtigter

theorem pflichtentraeger_faelle :
    pflichtentraeger false false = .berechtigter ∧ pflichtentraeger false true = .paechter ∧
    pflichtentraeger true false = .bewirtschafter ∧ pflichtentraeger true true = .bewirtschafter := by decide

/-- § 8 Abs 3 letzter Satz in der Fassung bis 31. Dezember 2026: Kann die Bestellung noch für unwirksam erklärt werden? Drei
Monate ab Einlangen der Anzeige. Höchstfrist der Behörde: Ob ein Ende am freien Tag verschoben wird, ist offen. Ab der
Fassung LGBl. Nr. 133/2026 (`novelle2027`) gibt es diese Frage nicht mehr (siehe `auftragBewirtschafterZulaessig`): `none`
für Anzeigen ab 2027 und für Bescheide ab 2027, solange die drei Monate nicht schon vor 2027 abgelaufen waren. -/
def unwirksamErklaerbar (einlangen bescheid : Datum) : Option Wertung :=
  if Datum.lt einlangen novelle2027 &&
      (Datum.lt bescheid novelle2027 || Datum.lt (einlangen.plusMonate 3) novelle2027) then
    abGeltung einlangen (rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 3) bescheid)
  else none

theorem unwirksam_grenze :
    unwirksamErklaerbar ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some ja ∧
    unwirksamErklaerbar ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some nein := by decide +kernel

/-- Fristende am Samstag, 4. Juli 2026: Am Montag ist es offen. -/
theorem unwirksam_wochenende :
    unwirksamErklaerbar ⟨2026, 4, 4⟩ ⟨2026, 7, 4⟩ = some ja ∧ unwirksamErklaerbar ⟨2026, 4, 4⟩ ⟨2026, 7, 6⟩ = some offen ∧
    unwirksamErklaerbar ⟨2026, 4, 4⟩ ⟨2026, 7, 7⟩ = some nein := by decide +kernel

/-- Ein Bescheid ab 2027 über eine Anzeige vom Herbst 2026: Lief die Dreimonatsfrist noch, gibt das Modell keine Antwort
(die Novelle hat keine Übergangsbestimmung); war sie vorher abgelaufen, bleibt es beim Nein. -/
theorem unwirksam_novelle :
    unwirksamErklaerbar ⟨2026, 11, 2⟩ ⟨2027, 1, 7⟩ = none ∧
    unwirksamErklaerbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = none ∧
    unwirksamErklaerbar ⟨2026, 9, 1⟩ ⟨2027, 1, 7⟩ = some nein := by decide +kernel

/-! ## Bewirtschafter in der Fassung LGBl. Nr. 133/2026 (§ 8 Abs 2 und 3, ab 1. Jänner 2027)

Wortlaut (`LSB40032281`): § 8 Abs 2 verlangt die Bestellung „binnen vier Wochen ab Eintritt der Erforderlichkeit“, Abs 3
die Anzeige „binnen vier Wochen“; fehlt eine Voraussetzung, trägt der Verband auf, sie „binnen drei Monaten“ nachzuweisen
oder einen anderen Bewirtschafter zu bestellen, er kann die Frist „auf höchstens ein Jahr verlängern“, und „Nach Ablauf
von sechs Wochen ab Einlangen der Anzeige kann ein solcher Auftrag nicht mehr erfolgen“. -/

/-- § 8 Abs 2 Satz 1: Ist der Bewirtschafter rechtzeitig bestellt? Vier Wochen ab dem Tag, an dem die Bestellung erforderlich
wurde. Die Bestellung ist eine Handlung des Berechtigten oder Pächters, keine Eingabe an eine Behörde: Ob ein Ende am freien
Tag auf den nächsten Werktag rückt, ist offen (`rechtzeitigMitOderOhneVerschiebung`). `none`, wenn das Erforderliche vor 2027
eintrat. -/
def bestellungRechtzeitig (erforderlich bestellt : Datum) : Option Wertung :=
  if Datum.lt erforderlich novelle2027 then none
  else some (rechtzeitigMitOderOhneVerschiebung (erforderlich.plusTage 28) bestellt)

/-- Vier Wochen ab dem 2. März 2027 enden am Dienstag, 30. März. Ab dem 1. März enden sie am Ostermontag, 29. März: Dann ist
der 30. März `offen`. -/
theorem sbgfischg_bestellung_grenze :
    bestellungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = some ja ∧
    bestellungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = some nein ∧
    bestellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some ja ∧
    bestellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some offen ∧
    bestellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some nein ∧
    bestellungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ = none ∧
    bestellungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ = some ja := by decide +kernel

/-- § 8 Abs 3 Satz 1: Ist die Bestellung rechtzeitig angezeigt? Vier Wochen; den Beginn nennt der Satz nicht, das Modell
zählt ab der Bestellung (Lesart). Die Anzeige geht an den Landesfischereiverband, der sie prüft und Aufträge mit Bescheid
durchsetzt: Fristenende wie bei Eingaben an eine Behörde (`rechtzeitigAvgOderArt5`, Lesart). `none` für Bestellungen vor 2027. -/
def anzeigeRechtzeitig (bestellt eingang : Datum) : Option Wertung :=
  if Datum.lt bestellt novelle2027 then none
  else some (rechtzeitigAvgOderArt5 (bestellt.plusTage 28) eingang)

theorem sbgfischg_anzeige_grenze :
    anzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = some ja ∧
    anzeigeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = some nein ∧
    anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2027, 1, 4⟩ = none := by decide +kernel

/-- § 8 Abs 3 Satz 6: Kann der Verband an diesem Tag noch einen Auftrag erteilen? Sechs Wochen ab Einlangen der Anzeige.
`none` für Anzeigen vor 2027. -/
def auftragBewirtschafterZulaessig (einlangen auftrag : Datum) : Option Wertung :=
  if Datum.lt einlangen novelle2027 then none
  else some (rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 42) auftrag)

theorem auftrag_bewirtschafter_grenze :
    auftragBewirtschafterZulaessig ⟨2027, 3, 2⟩ ⟨2027, 4, 13⟩ = some ja ∧
    auftragBewirtschafterZulaessig ⟨2027, 3, 2⟩ ⟨2027, 4, 14⟩ = some nein ∧
    auftragBewirtschafterZulaessig ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ = none := by decide +kernel

/-- § 8 Abs 3 Satz 3: Ist der Auftrag innerhalb der drei Monate erfüllt (ohne Verlängerung)? `none` für Aufträge vor 2027. -/
def nachweisRechtzeitig (auftrag eingang : Datum) : Option Wertung :=
  if Datum.lt auftrag novelle2027 then none
  else some (rechtzeitigAvgOderArt5 (auftrag.plusMonate 3) eingang)

theorem sbgfischg_nachweis_grenze :
    nachweisRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 6, 2⟩ = some ja ∧
    nachweisRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 6, 3⟩ = some nein := by decide +kernel

/-- § 8 Abs 3 Satz 4: Darf der Verband die Frist bis `neuesEnde` verlängern? Nur aus berücksichtigungswürdigen Gründen
(Wertung) und „auf höchstens ein Jahr“: die ganze Frist ab dem Auftrag (Lesart). Ein Ende innerhalb der drei Monate ist
keine Verlängerung. `none` für Aufträge vor 2027. -/
def verlaengerungZulaessig (auftrag neuesEnde : Datum) (gruende : Wertung) : Option Wertung :=
  if Datum.lt auftrag novelle2027 then none
  else some (Wertung.und gruende
    (Wertung.ofBool (Datum.lt (auftrag.plusMonate 3) neuesEnde && Datum.le neuesEnde (auftrag.plusMonate 12))))

theorem sbgfischg_verlaengerung_grenze :
    verlaengerungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ ja = some ja ∧
    verlaengerungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ ja = some nein ∧
    verlaengerungZulaessig ⟨2027, 3, 2⟩ ⟨2027, 6, 2⟩ ja = some nein ∧
    verlaengerungZulaessig ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ offen = some offen := by decide +kernel

end AustrianLawLean.SbgFischG.Pacht

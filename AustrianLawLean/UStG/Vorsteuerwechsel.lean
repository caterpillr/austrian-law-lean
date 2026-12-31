import AustrianLawLean.UStG.Veranlagung

/-!
# Änderung der Nutzung und Erstattungsantrag
§ 12 Abs 10 bis 13 UStG. Bewegliche Anlage, keine Grundstücke.
§ 21 Abs 11 UStG und Art 15–18 RL 2008/9/EG. Formale Vorprüfung
für in Österreich Ansässige, keine ausländische Abzugsentscheidung.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 12 (NOR40263528).

§ 12 Abs 10 Satz 1 (Auszug): „Ändern sich bei einem Gegenstand, den der Unternehmer in seinem Unternehmen als Anlagevermögen verwendet oder nutzt,“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 21 (NOR40265464; ab 1. Jänner 2027 NOR40273701)

## Geprüfte Werte

Am 20.12.2026 gegen den Wortlaut gelesen: vier Folgejahre nach dem Jahr der erstmaligen Verwendung (§ 12 Abs 10 Satz 1), Fünftel der gesamten Vorsteuer und Berichtigung des restlichen Zeitraums in der letzten Voranmeldung des Lieferjahres (Satz 5), „60 Euro nicht übersteigt“ (Abs 13). Aus der Richtlinie 2008/9/EG (CELLAR, 20.12.2026): Antrag bis 30. September des Folgejahres, Pflichtangaben nach Art 8, 9 und 11 (Art 15 Abs 1), Zeitraum mindestens drei Kalendermonate und höchstens ein Jahr, kürzer nur als Rest eines Kalenderjahres (Art 16), Mindestbeträge 400 Euro oder Gegenwert in Landeswährung bei weniger als einem Jahr, 50 Euro oder Gegenwert bei einem Jahr oder dem Rest des Jahres (Art 17).

## Verwaltungslesart

UStR 2000 Rz 2121 (Fassung Nr. 23, gültig ab 25.11.2026, abgerufen 20.12.2026; kein Eintrag im Richtlinienregister) stellt für die 60-Euro-Grenze auf den jährlich zu berichtigenden Vorsteuerbetrag ab. Das ist die Jahreslesart (jeJahr); sie deckt sich mit dem Wortlaut „für das Kalenderjahr“. Für den Lieferfall (Berichtigung des gesamten Restzeitraums auf einmal) sagt die Randzahl nichts; ob die Grenze dort am Gesamtbetrag gemessen wird, ist die Lesart gesamterRest. Das Modell nimmt die Lesart als Eingabe und lässt das Ergebnis offen, wo beide verschieden ausgehen.

## Rechtsprechung
VwGH Ro 2021/15/0017 (ECLI:AT:VWGH:2022:RO2021150017.J00) grenzt die Korrektur einer ursprünglichen Fehlbeurteilung ab (nicht gelesen; der Ausgang neubewertungKeinWechsel folgt der Fassung im PR-Text). EuGH C-80/20 Wilo betrifft den Erstattungsweg, keine Entscheidung über die Betragsgrenze im Restjahr.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`, 20.12.2026): 118 Mutanten, 118 gültig, 114 getötet, 4 überlebt, 0 ungültig. Die Überlebenden sind gleichwertig: der 31. September (es gibt kein gültiges Datum zwischen dem 30. September und dem 1. Oktober) und drei Abwandlungen der Betragsgrenze im Restjahr, die der Fall mindestbetragOffen davor mit demselben Ergebnis erfasst.

## Nicht modelliert
Nur bewegliche Wirtschaftsgüter und die Vorprüfung des ausgehenden EU-Antrags. Andere Verfahren und das ausländische Abzugsrecht bleiben getrennt. Ob ein Gegenstand Anlagevermögen ist, ist Voraussetzung der Fünftelregel und wird vorab geprüft (Abs 10 Satz 1).
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p12/abs1-9, 10004873/p12/abs10/satz2-4, 10004873/p12/abs10/satz6, 10004873/p12/abs14-15, 10004873/p21/abs1-6, 10004873/p21/abs8-10: Nur bewegliche Wirtschaftsgüter und die Vorprüfung des ausgehenden EU-Antrags. Andere Verfahren und das ausländische Abzugsrecht bleiben getrennt.
@nicht-modelliert 10004873/p21/abs10a, 10004873/p21/abs11/satz2-3, 10004873/p21/abs11/satz6: Nur bewegliche Wirtschaftsgüter und die Vorprüfung des ausgehenden EU-Antrags. Andere Verfahren und das ausländische Abzugsrecht bleiben getrennt.
## Befunde
Bei Lieferung im Erstjahr bleibt die Prüfung außerhalb der Fünftelregel offen (eigener Ausgang). Bei Veräußerung kann die Bagatellprüfung je Jahr oder am Gesamtbetrag unterschiedliche Resultate liefern; die Lesart ist Eingabe, bei Lesart offen bleibt der Unterschied sichtbar. Das ausländische materielle Abzugsrecht ist nicht entschieden. Bei bestätigtem Restjahr von drei bis elf Monaten und 50 bis unter 400 Euro bleiben die überlappenden Betragsregeln in Art 17 RL 2008/9/EG sichtbar. Bei Erstattungsstaaten außerhalb des Euro-Raums entscheidet der Gegenwert in Landeswährung, den der Staat festlegt; das Modell lässt dort die Grenze offen. Der Erstattungsstaat entscheidet. Anträge ab Erstattungsjahr 2010. Bei Fristüberschreitung zuerst die Frist prüfen. Ein Antrag vor Ende des Erstattungszeitraums ist in Art 15 bis 18 nicht ausdrücklich geregelt und bleibt offen. Die Fünftelregel setzt einen tatsächlichen Wechsel voraus. § 12 Abs 11 setzt voraus, dass Abs 10 nicht anwendbar ist und der Gegenstand oder die Leistung für das Unternehmen bezogen wurde; beides ist Eingabe.

## Spannungen

* **Wortlaut gegen offene Lesart** (korrekturbetrag) — § 12 Abs 13 („für das Kalenderjahr zu berichtigen“) und UStR 2000 Rz 2121 (Jahresbetrag) gegen den Lieferfall nach Abs 10 Satz 5 (gesamter Restzeitraum in der letzten Voranmeldung): Die Randzahl äußert sich zum Lieferfall nicht. Bei Lieferung können beide Lesarten verschieden ausgehen; das Ergebnis ist dann bagatellLesartOffen.
-/
-- Modultabelle: Berichtigung beweglicher Anlagen und EU-Erstattungsantrag | `beweglich_nach_frist`, `bagatell_je_jahr_keine_berichtigung`, `lesart_offen_bei_lieferung_unterschied`, `neubewertung_keine_berichtigung`, `erstattung_nicht_euro_staat_offen`
namespace AustrianLawLean.UStG.Vorsteuerwechsel
open AustrianLawLean.Grundlagen

/-- Bagatellgrenze des § 12 Abs 13: 60 Euro in Fünfzigtausendstel Cent. -/
def bagatellgrenze : Nat := 6000 * 50000

/-- Wie die 60-Euro-Grenze des Abs 13 bei Lieferung gemessen wird: am Betrag eines Jahresfünftels (Verwaltungslesart nach
    UStR 2000 Rz 2121 und Wortlaut „für das Kalenderjahr“) oder am gesamten Restbetrag. -/
inductive Lesart where
  | jeJahr | gesamterRest | offen
  deriving Repr, DecidableEq

/-- Ergebnis der Berichtigung nach Abs 10. -/
inductive Korrektur where
  /-- Betrag in Fünfzigtausendstel Cent; positiv erhöht den Abzug, null heißt keine Berichtigung. -/
  | betrag (wert : Int)
  /-- Lieferung im Jahr der erstmaligen Verwendung: Die Fünftelregel gilt erst in den folgenden Jahren; die Prüfung bleibt
      offen. -/
  | lieferungImErstjahrOffen
  /-- Die Lesarten der Bagatellgrenze gehen verschieden aus (Jahresfünftel, gesamter Rest). -/
  | bagatellLesartOffen (jeJahr gesamterRest : Int)
  deriving Repr, DecidableEq

/-- Berichtigung des Vorsteuerabzugs nach § 12 Abs 10 und 13, signierter Betrag in Fünfzigtausendstel Cent. Positiv erhöht den
    Abzug. Bezugsgröße ist stets die ursprüngliche Quote in Basispunkten. Im Erstjahr keine Fünftelberichtigung; ein Wechsel
    nach Abs 11 ist separat zu prüfen. Bei Lieferung wird der Rest im Lieferjahr zusammengefasst. Die Bagatellprüfung
    bezieht sich je nach Lesart auf ein Jahresfünftel oder auf den gesamten Rest. Außerhalb der vier Folgejahre (Jahr ab
    erstem Jahr plus fünf) bleibt der Betrag null. none heißt nur: unmögliche Eingabe (Jahr vor erstmaliger Verwendung,
    Quote über 100 Prozent). Der Gegenstand muss Anlagevermögen sein (vorab geprüft).
    @key 10004873/p12/abs10/satz1, 10004873/p12/abs10/satz5, 10004873/p12/abs13
    -/
def korrekturbetrag (lesart : Lesart) (erst jahr vst alt neu : Nat) (lieferung : Bool) : Option Korrektur := do
  guard (erst ≤ jahr ∧ alt ≤ 10000 ∧ neu ≤ 10000)
  if erst = jahr then
    return (if lieferung then .lieferungImErstjahrOffen else .betrag 0)
  let rest : Nat := if jahr < erst + 5 then (if lieferung then erst + 5 - jahr else 1) else 0
  let jahresbetrag : Int := (vst : Int) * ((neu : Int) - alt)
  let gesamt : Int := jahresbetrag * rest
  let je : Int := if jahresbetrag.natAbs ≤ bagatellgrenze then 0 else gesamt
  let ges : Int := if gesamt.natAbs ≤ bagatellgrenze then 0 else gesamt
  return (match lesart with
    | .jeJahr => .betrag je
    | .gesamterRest => .betrag ges
    | .offen => if je = ges then .betrag je else .bagatellLesartOffen je ges)

example : korrekturbetrag .offen 2026 2026 7000000 10000 0 true = some .lieferungImErstjahrOffen ∧
    korrekturbetrag .offen 2026 2026 7000000 10000 0 false = some (.betrag 0) := by decide

theorem beweglich_nach_frist (l : Lesart) (e j v a b : Nat) (lief : Bool)
    (h : e+5 ≤ j) (ha : a ≤ 10000) (hb : b ≤ 10000) :
    korrekturbetrag l e j v a b lief = some (.betrag 0) := by
  have he : e < j := by omega
  have hn : ¬ j < e + 5 := by omega
  cases l <;> simp [korrekturbetrag, Nat.le_of_lt he, Nat.ne_of_lt he, ha, hb, hn, guard]

/-- Liegt der Betrag eines Jahresfünftels höchstens bei 60 Euro, so entfällt die Berichtigung nach der Jahreslesart, auch bei
    Lieferung (genau 60 Euro: keine Berichtigung; „nicht übersteigt“). -/
theorem bagatell_je_jahr_keine_berichtigung (e j v a b : Nat) (lief : Bool) (hej : e < j) (ha : a ≤ 10000) (hb : b ≤ 10000)
    (hg : ((v : Int) * ((b : Int) - a)).natAbs ≤ bagatellgrenze) :
    korrekturbetrag .jeJahr e j v a b lief = some (.betrag 0) := by
  simp [korrekturbetrag, Nat.le_of_lt hej, Nat.ne_of_lt hej, ha, hb, hg, guard]

/-- Bei Lieferung können die Lesarten verschieden ausgehen: Ein Jahresfünftel unter 60 Euro, der Gesamtrest darüber. -/
theorem lesart_offen_bei_lieferung_unterschied :
    korrekturbetrag .jeJahr 2025 2026 30000 10000 0 true = some (.betrag 0) ∧
    korrekturbetrag .gesamterRest 2025 2026 30000 10000 0 true = some (.betrag (-1200000000)) ∧
    korrekturbetrag .offen 2025 2026 30000 10000 0 true = some (.bagatellLesartOffen 0 (-1200000000)) := by decide

example : korrekturbetrag .offen 2025 2026 30000 10000 0 false = some (.betrag 0) ∧
    korrekturbetrag .offen 2025 2026 30005 10000 0 false = some (.betrag (-300050000)) ∧
    korrekturbetrag .offen 2025 2026 30005 0 10000 true = some (.betrag 1200200000) ∧
    korrekturbetrag .offen 2026 2025 30005 0 10000 true = none ∧
    korrekturbetrag .offen 2025 2026 30005 0 10001 true = none := by decide

/-- Sonstige Gegenstände oder Leistungen außerhalb Abs 10, auch außerhalb des Betriebsvermögens: Geänderte
    Abzugsberechtigung im Änderungsjahr, signierte Cent (Abzug jetzt minus Abzug bisher). -/
def wechsel (bisher jetzt : Nat) : Int := (jetzt : Int) - bisher

/-- Anlass der Änderung. Nach VwGH 23.11.2022, Ro 2021/15/0017 (nicht gelesen) ist eine bloße Neubewertung des von Anfang an
    unveränderten Sachverhalts kein nachträglicher Wechsel. -/
inductive Anlass where
  /-- Änderung der Voraussetzungen des Abzugs (Abs 11) -/
  | neueUmstaende
  /-- Wechsel zwischen den allgemeinen Vorschriften und § 22 (Abs 12 Satz 2) -/
  | besteuerungswechsel
  | nurRechtsirrtum
  deriving Repr, DecidableEq

/-- Folge einer Änderung nach Abs 11 und 12. -/
inductive Folge where
  /-- Berichtigung für den Veranlagungszeitraum der Änderung, signierte Cent. -/
  | berichtigung (cent : Int)
  /-- Abs 10 ist anwendbar; die Berichtigung folgt der Fünftelregel (korrekturbetrag). -/
  | nachAbs10
  /-- Der Gegenstand oder die Leistung wurde nicht für das Unternehmen hergestellt, erworben oder ausgeführt: Abs 11 ist
      nicht erfüllt, hier nicht geregelt. -/
  | voraussetzungAbs11Fehlt
  /-- Eine bloße Neubewertung ist kein Wechsel: keine Berichtigung nach Abs 11 und 12. Die Behandlung der ursprünglichen
      Fehlbeurteilung selbst ist hier nicht geregelt. -/
  | neubewertungKeinWechsel
  deriving Repr, DecidableEq

/-- § 12 Abs 11 und 12. Voraussetzungen: Abs 10 ist nicht anwendbar und der Gegenstand oder die Leistung ist für das Unternehmen
    hergestellt, erworben oder ausgeführt worden. Beides ist Eingabe, ebenso der Anlass.
    @key 10004873/p12/abs11, 10004873/p12/abs12/satz1, 10004873/p12/abs12/satz2
    -/
def folge (grund : Anlass) (abs10Anwendbar fuerUnternehmen : Bool) (alt neu : Nat) : Folge :=
  if !fuerUnternehmen then .voraussetzungAbs11Fehlt
  else if abs10Anwendbar then .nachAbs10
  else match grund with
    | .nurRechtsirrtum => .neubewertungKeinWechsel
    | .neueUmstaende | .besteuerungswechsel => .berichtigung (wechsel alt neu)

/-- Bei bloßer Neubewertung gibt es keine Berichtigung nach Abs 11, solange Abs 10 nicht anwendbar und die Leistung für das
    Unternehmen ist; bei einem echten Wechsel dagegen die Differenz. -/
theorem neubewertung_keine_berichtigung (a b : Nat) :
    folge .nurRechtsirrtum false true a b = .neubewertungKeinWechsel ∧
    folge .neueUmstaende false true a b = .berichtigung (wechsel a b) ∧
    folge .neueUmstaende true true a b = .nachAbs10 ∧
    folge .neueUmstaende false false a b = .voraussetzungAbs11Fehlt := by
  simp [folge]

inductive Antrag where
  | andererWeg | falscherKanal
  | ungueltig | unbeachtlich | gesperrt | unterGrenze | mindestbetragOffen | fristPruefen | vorpruefungPositiv
  /-- Antrag vor Ende des Erstattungszeitraums: Art 15 bis 18 nennen nur die späteste Frist (30. September), keinen frühesten
      Zeitpunkt. -/
  | vorPeriodenendeOffen
  /-- Erstattungsstaat außerhalb des Euro-Raums: Die Mindestbeträge gelten als Gegenwert in Landeswährung, den der Staat
      festlegt (Art 17). -/
  | gegenwertInLandeswaehrungOffen
  deriving Repr, DecidableEq

/-- Ganze Kalendermonate eines Jahres. Restjahr ist extern bestätigt. Der Betrag cent ist der Erstattungsbetrag in Euro-Cent.
    Der 30. September des Folgejahres ist ein EU-Stichtag, kein Fristende nach BAO; keine Verschiebung bei Wochenende.
    Nach dem 30. September keine automatische Ablehnung.
    Art 18 ist eine vorgeprüfte Sperre. Der Erstattungsstaat liegt im Euro-Raum (euroStaat) oder nicht.
    @key 10004873/p21/abs11/satz1, 10004873/p21/abs11/satz4, 10004873/p21/abs11/satz5
    -/
def erstattung (jahr von bis cent : Nat) (eingang : Datum)
    (restjahr elektronisch angaben sperre sitzAT andererEUStaat euroStaat : Bool) : Antrag :=
  if jahr < 2010 || !eingang.gueltig || von < 1 || bis > 12 || von > bis || (restjahr && bis != 12) then .ungueltig
  else if eingang.le ⟨jahr,bis,Datum.tageImMonat jahr bis⟩ then .vorPeriodenendeOffen
  else if !sitzAT || !andererEUStaat then .andererWeg
  else if bis-von < 2 && !restjahr then .ungueltig
  else if !elektronisch then .falscherKanal
  else if !angaben then .unbeachtlich
  else if sperre then .gesperrt
  else if !(eingang.le ⟨jahr+1,9,30⟩) then .fristPruefen
  else if !euroStaat then .gegenwertInLandeswaehrungOffen
  -- Art 17 RL 2008/9/EG erfasst hier sowohl mindestens drei Monate
  -- als auch den Rest des Kalenderjahrs. Die Antragsprüfung im Zielstaat
  -- darf weder eine Ablehnung noch eine positive Antwort vorwegnehmen.
  else if restjahr && 2 ≤ bis-von && bis-von < 11 && 5000 ≤ cent && cent < 40000 then .mindestbetragOffen
  else if cent < (if (restjahr && bis-von < 2) || bis-von == 11 then 5000 else 40000) then .unterGrenze
  else .vorpruefungPositiv

/-- Außerhalb des Euro-Raums bleiben die Mindestbeträge offen, sobald Form und Frist stimmen (Art 17: Gegenwert in
    Landeswährung). -/
theorem erstattung_nicht_euro_staat_offen :
    erstattung 2026 10 12 50000 ⟨2027,9,30⟩ true true true false true true false = .gegenwertInLandeswaehrungOffen ∧
    erstattung 2026 10 12 1 ⟨2027,9,30⟩ true true true false true true false = .gegenwertInLandeswaehrungOffen ∧
    erstattung 2026 10 12 50000 ⟨2027,10,1⟩ true true true false true true false = .fristPruefen := by decide

example : erstattung 2026 10 12 5000 ⟨2032,12,31⟩ true true true false true true true = .fristPruefen ∧
    erstattung 0 1 12 5000 ⟨1,1,1⟩ false true true false true true true = .ungueltig := by decide

example : korrekturbetrag .offen 2026 2026 70000 10000 0 false = some (.betrag 0) ∧
    erstattung 2026 1 1 5000 ⟨2027,1,1⟩ false true true false true false true = .andererWeg := by decide

example : erstattung 2026 10 12 5000 ⟨2027,9,30⟩ true true true false true true true = .mindestbetragOffen ∧
    erstattung 2026 10 12 4999 ⟨2027,9,30⟩ true true true false true true true = .unterGrenze ∧
    erstattung 2026 10 12 40000 ⟨2027,9,30⟩ true true true false true true true = .vorpruefungPositiv ∧
    erstattung 2026 10 12 5000 ⟨2026,12,31⟩ true true true false true true true = .vorPeriodenendeOffen ∧
    erstattung 2026 10 12 5000 ⟨2027,1,1⟩ true true true false true true true = .mindestbetragOffen ∧
    wechsel 5000 2000 = -3000 := by decide

example : erstattung 2026 1 3 39999 ⟨2027,9,30⟩ false true true false true true true = .unterGrenze ∧
    erstattung 2026 12 12 5000 ⟨2027,9,30⟩ true true true false true true true = .vorpruefungPositiv := by decide

-- Grenzfälle der Bagatellgrenze (60 Euro in Fünfzigtausendstel Cent) und der Formprüfung des Erstattungsantrags.
example : korrekturbetrag .jeJahr 2025 2026 300000000 0 1 false = some (.betrag 0) ∧
    korrekturbetrag .jeJahr 2025 2026 300000001 0 1 false = some (.betrag 300000001) := by decide

example : erstattung 2010 1 12 5000 ⟨2011,9,30⟩ false true true false true true true = .vorpruefungPositiv ∧
    erstattung 2009 1 12 5000 ⟨2010,9,30⟩ false true true false true true true = .ungueltig ∧
    erstattung 2026 0 12 5000 ⟨2027,9,30⟩ false true true false true true true = .ungueltig ∧
    erstattung 2026 1 13 5000 ⟨2027,9,30⟩ false true true false true true true = .ungueltig ∧
    erstattung 2026 5 3 5000 ⟨2027,9,30⟩ false true true false true true true = .ungueltig ∧
    erstattung 2026 13 12 5000 ⟨2027,9,30⟩ true true true false true true true = .ungueltig ∧
    erstattung 2026 1 12 5000 ⟨2027,13,30⟩ false true true false true true true = .ungueltig ∧
    erstattung 2026 1 2 5000 ⟨2027,9,30⟩ false true true false true true true = .ungueltig ∧
    erstattung 2026 1 3 5000 ⟨2027,9,30⟩ false true true false true true true = .unterGrenze := by decide

-- Rest des Kalenderjahres: zwei Monate und ein Jahr gelten die 50 Euro, drei bis elf Monate die überlappenden Beträge.
example : erstattung 2026 11 12 5000 ⟨2027,9,30⟩ true true true false true true true = .vorpruefungPositiv ∧
    erstattung 2026 11 12 4999 ⟨2027,9,30⟩ true true true false true true true = .unterGrenze ∧
    erstattung 2026 1 12 5000 ⟨2027,9,30⟩ true true true false true true true = .vorpruefungPositiv ∧
    erstattung 2026 1 12 5000 ⟨2027,9,30⟩ false true true false true true true = .vorpruefungPositiv ∧
    erstattung 2026 1 12 4999 ⟨2027,9,30⟩ false true true false true true true = .unterGrenze ∧
    erstattung 2026 2 12 5000 ⟨2027,9,30⟩ true true true false true true true = .mindestbetragOffen ∧
    erstattung 2026 2 12 5000 ⟨2027,9,30⟩ false true true false true true true = .unterGrenze ∧
    erstattung 2026 10 12 39999 ⟨2027,9,30⟩ true true true false true true true = .mindestbetragOffen := by decide

end AustrianLawLean.UStG.Vorsteuerwechsel

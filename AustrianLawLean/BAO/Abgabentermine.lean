import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Energieabgaben.Gemeinsam
import AustrianLawLean.FLAG.Dienstgeberbeitrag
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KommStG.Kommunalsteuer

/-! # Fristen und Lohnabgaben

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, seit 1. Jänner 2027: KommStG 1993 § 9 (NOR40282828), § 10 (NOR40104704), § 11 (NOR40178486), FLAG 1967 § 41 (NOR40283073, ab 2028 NOR40283074), § 43 (NOR40217821), § 55 (NOR40280955), BAO § 204 (NOR40246305), § 210 (NOR40013957). Die Kalendermonate bis 2026 rechnen die Vorfassungen (KommStG § 9 NOR40025065 und FLAG § 41 NOR40279689, beide mit Freibetrag).

§ 9 KommStG: „Die Steuer beträgt 3% der Bemessungsgrundlage.“ Satz 2 der Vorfassung bis 31. Dezember 2026: „Übersteigt bei einem Unternehmen die Bemessungsgrundlage im Kalendermonat nicht 1 460 Euro, wird von ihr 1 095 Euro abgezogen.“

§ 204 Abs 2 BAO: „Für die Selbstberechnung von Abgaben (§ 201) gilt Abs. 1 sinngemäß.“ Abs 1 Satz 2: „Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“

§ 210 Abs 3 BAO: „Werden Abgaben, ausgenommen Eingangs- oder Ausgangsabgaben, an einem Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember fällig, so gilt als Fälligkeitstag der nächste Tag, der nicht einer der vorgenannten Tage ist.“

## Was das Modul rechnet

Es rechnet je Zahlung den Termin der Kommunalsteuer und des Dienstgeberbeitrags (`BAO.Lohntermine`), die Selbstberechnung der Kommunalsteuer und des Dienstgeberbeitrags (`BAO.Lohnabgaben`) und die Zerlegung bei einem Wanderunternehmen (`BAO.Abgabentermine`). Die Fristen laufen über `BAO.Fristen` (§ 108 und § 210 Abs 3 BAO nennen dieselben freien Tage), der Kalender ist Eingabe.

## Spannungen

**Rundung der Selbstberechnung: Abrunden oder kaufmännisch runden.** § 204 Abs 2 mit Abs 1 BAO rundet die selbstberechnete Abgabe kaufmännisch auf volle Cent (unter 0,5 Cent ab, ab 0,5 Cent auf). `KommStG.Kommunalsteuer.steuer` und `FLAG.Dienstgeberbeitrag.beitrag` schneiden die Bruchteile eines Cents dagegen ab. Dieses Modul rechnet nur mit der Rundung nach § 204 BAO (`Lohnabgaben.steuerSelbstberechnet`, `Lohnabgaben.beitragMonat`); `Lohnabgaben.rundung_zwischen_abrundung` hält fest, dass beide höchstens einen Cent auseinanderliegen. Das Grundmodul bleibt unverändert (Vorschlag im Fix-Bericht).

**Lesart: Freibetrag vor oder nach der Zerlegung (nur bis 2026).** § 9 Satz 2 KommStG (Vorfassung) zieht den Freibetrag ‚bei einem Unternehmen‘ von ‚der Bemessungsgrundlage‘ ab; § 10 Abs 2 zerlegt ‚die Bemessungsgrundlage‘ bei Wanderunternehmen im Verhältnis der Betriebsdauer. Der Wortlaut sagt nicht, ob der Abzug vor oder nach der Zerlegung wirkt, und eine Rechtsprechung dazu wurde nicht gefunden. Das Modul wählt keine Seite: Die Lesart ist Eingabe von `Abgabentermine.nachDauer` (`Freibetragslesart`); sie unterscheiden sich im Grenzfall (`Abgabentermine.freibetragslesarten_beispiel`). Ab 2027 gibt es keinen Freibetrag, die Lesart ist dann ohne Wirkung (`Abgabentermine.lesart_ab_2027_ohne_wirkung`).

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Befunde

* **Modellabweichung** (`Lohnabgaben.steuerSelbstberechnet`) — KommStG § 9 und BAO § 204. Bei 109.517 Cent und einem Monat 2026 ergibt die gerundete Selbstberechnung einen Cent, die Abrundung im Grundmodul null. Der Satz `Lohnabgaben.rundung_zwischen_abrundung` begrenzt die Differenz auf einen Cent. Das Modell rechnet ab dem Jahr 2012: Der Wortlaut des § 9 ist in den RIS-Fassungen vom 1. 6. 2011 und vom 20. 12. 2026 gleich, die Fassungen dazwischen wurden nicht einzeln abgerufen.
* **Annahme** (`Lohnabgaben.beitragMonat`) — FLAG §§ 41 und 43. Das Modell rechnet ab dem Jahr 2025 (der Satz des § 41 Abs 5 Satz 3); davor ist der Fall nicht geprüft (`none`). Den Bezugsmonat vor dem Tarifwechsel 2027/28 zuerst zuordnen. Über die Meldung der einzelnen Lohnbestandteile entscheidet diese Funktion nicht.
* **Annahme** (`Lohntermine.effektiv`) — BAO §§ 108 und 210. Der Kalender ist Eingabe; das Modell liefert nur für die Jahre des Kalenderbereichs ein Ergebnis. Die vorgelagerte Monatszuordnung bleibt kalendarisch.
* **Das Vorjahresfenster hängt an der Art des Bezugs (`Lohntermine.laufendGleich`):** Für laufende Bezüge fallen die Termine der Kommunalsteuer (§ 11 Abs 2 Satz 2) und des Dienstgeberbeitrags (§ 43 Satz 3) zusammen; für andere Arbeitslöhne gilt das Fenster 16. Jänner bis 15. Februar nur beim Dienstgeberbeitrag (`Lohntermine.nur_db_fenster`).

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 191 Mutanten, 175 gültig, 157 getötet, 18 überlebt, 16 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.
* Die 18 Überlebenden sind gleichwertig oder betreffen nur Testdaten: Bei den Freibetragsgrenzen (`grundlageNachFreibetrag`, `nachDauer`) ändert der Mutant am Rand nichts, weil die Differenz 0 ergibt (Nat-Subtraktion kürzt am Rand auf 0, mehrere Mutanten von `nachDauer` führen zu denselben Werten); `index` mit 13 statt 12 Monaten je Jahr erhält die Ordnung (nur sie geht ein); die übrigen sind Änderungen der privaten Beispieldaten `maerz`, `vorjahr`, `juli`, die die Beispiele nicht unterscheiden.

## Nicht modelliert

* Die Zerlegung bei mehrgemeindlichen Betriebsstätten (§ 10 Abs 1), die Einigung der Gemeinden (Abs 3), die Zerlegungs- und Zuteilungsbescheide (Abs 4 bis 6), der Zuschlag zum Dienstgeberbeitrag und die weiteren Ausnahmen der Beitragsgrundlage (§ 41 Abs 4 lit a bis e und g bis j).

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004841/p10/abs1: Mehrgemeindliche Betriebsstätten werden nach den örtlichen Verhältnissen zerlegt; das Modul zerlegt nur nach der Betriebsdauer (Wanderunternehmen).
@nicht-modelliert 10004841/p10/abs3-6: Einigung der Gemeinden, Zerlegungs- und Zuteilungsbescheid sind Verfahren, keine Rechenregel.
@nicht-modelliert 10004841/p11/abs3-5: Vollstreckbarkeit der Selbstberechnung, Festsetzung, Steuererklärung und Aufzeichnungen sind Verfahren.
@nicht-modelliert 10008220/p41/abs1-2: Wer Dienstgeber und Dienstnehmer ist, setzt das Modul voraus (siehe `FLAG.Dienstgeberbeitrag`).
@nicht-modelliert 10008220/p41/abs3/satz2: Was Arbeitslohn ist, setzt das Modul voraus: die Beträge sind Eingabe.
@nicht-modelliert 10008220/p41/abs4/satz1: Die Beitragsgrundlage umfasst nur, was nicht ausgenommen ist: Die Beträge sind schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/lita: Ausnahme von der Beitragsgrundlage: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/litb: Ausnahme von der Beitragsgrundlage: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/litc: Ausnahme von der Beitragsgrundlage: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/litd: Ausnahme von der Beitragsgrundlage: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/lite: Begünstigte Behinderte: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/litg: Zulage oder Prämie aus einem Sonderfall: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/lith: Zulage oder Prämie aus einem Sonderfall: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/liti: Zulage oder Prämie aus einem Sonderfall: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs4/litj: Zulage oder Prämie aus einem Sonderfall: Der Betrag ist schon bereinigt (Eingabe).
@nicht-modelliert 10008220/p41/abs5/satz1-2: Sätze vor 2025: das Modell rechnet erst ab 2025 (`none` davor).
@nicht-modelliert 10008220/p41/abs5/satz5: Anmerkung zu einer aufgehobenen Bestimmung.
@nicht-modelliert 10008220/p41/abs6-7: Neugründungsförderung und Bundesbahnen sind Befreiungen, die vorab auszusondern sind.
@nicht-modelliert 10008220/p43/abs2: Der Steuerabzug vom Arbeitslohn gilt sinngemäß, ist aber nicht Gegenstand.
@nicht-modelliert 10008220/p55/abs1-58: Inkrafttreten früherer Fassungen.
@nicht-modelliert 10008220/p55/abs59/satz2: Inkrafttreten und Außerkrafttreten des Abs 5a (nur 2023 und 2024, vor dem Modell).
@nicht-modelliert 10008220/p55/abs60-71: Inkrafttreten anderer Bestimmungen.
@nicht-modelliert 10008220/p55/abs72/satz1: Einleitungssatz zu Abs 72.
@nicht-modelliert 10008220/p55/abs72/z1/satz2: § 42a (Zuschlag) ist nicht Gegenstand.
@nicht-modelliert 10008220/p55/abs72/z2/satz1: § 39 Abs 2 lit b ist nicht Gegenstand.
@nicht-modelliert 10008220/p55/abs72/z3: Inkrafttreten des Abs 68, nicht Gegenstand.
@nicht-modelliert 10008220/p55/abs73: Inkrafttreten weiterer Bestimmungen, nicht Gegenstand.
@nicht-modelliert 10008220/p55/abs75: Inkrafttreten der Änderungen des § 41 zum 1. Jänner 2027; dort mit dem Jahr gerechnet (`FLAG.Dienstgeberbeitrag`).
@nicht-modelliert 10003940/p204/abs3-4: Haftung für Abzugsteuern und Zinsen sind nicht Gegenstand.
@nicht-modelliert 10003940/p210/abs1-2: Fälligkeit nach Bescheid und nach Aufhebung eines Bescheides, nicht Gegenstand (die Lohnabgaben sind selbstberechnet).
@nicht-modelliert 10003940/p210/abs4-6: Nachfristen nach Bescheiden und Verrechnung, nicht Gegenstand.
@nicht-modelliert 10003940/p108/abs1-2: Die Termine sind Kalendertage (15. des Monats), keine nach Tagen, Wochen, Monaten oder Jahren gerechneten Fristen.
@nicht-modelliert 10003940/p108/abs4: Der Postenlauf spielt beim Fälligkeitstag keine Rolle.
-/
-- Modultabelle: Fristen und Lohnabgaben | `laufendGleich`, `nur_db_fenster`, `vorjahrFenster`, `vorjahrFensterGrenzen`, `rundung_zwischen_abrundung`, `nullgrenze`, `anteil_einer_gemeinde`, `zerlegung_summe_gleich_unternehmen`, `freibetragslesarten_beispiel`

/-! ## Termine -/

namespace AustrianLawLean.BAO.Lohntermine
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender)

/-- Die Abgabe, deren Termin gefragt ist: Kommunalsteuer oder Dienstgeberbeitrag zum FLAG. -/
inductive Abgabe where
  | komm | db
  deriving DecidableEq, Repr

/-- Eine Zahlung von Arbeitslohn: der Zahltag, der Bezugsmonat (erster Kalendertag des Monats, für den gezahlt wird), ob der Lohn
    regelmäßig wiederkehrend ist (§ 11 Abs 1 Satz 2 KommStG, § 43 Satz 2 FLAG) und ob es sich um laufende Bezüge handelt
    (§ 11 Abs 2 Satz 2 KommStG). Ein Bezugsmonat nach dem Zahltag (Vorschuss) ist möglich: Die Steuerschuld entsteht im Monat der
    Zahlung (§ 11 Abs 1 Satz 1). -/
structure Zahlung where
  datum : Datum
  bezugsmonat : Datum
  regelmaessig : Bool
  laufend : Bool
  deriving DecidableEq, Repr

/-- Gültige Eingaben: Zahltag und Bezugsmonat sind Kalendertage (der Bezugsmonat der erste eines Monats), beide ab dem Jahr 2000
    (die Tageszählung der Fristrechnung beginnt dort). -/
def gueltig (z : Zahlung) : Bool :=
  z.datum.gueltig && z.bezugsmonat.gueltig && z.bezugsmonat.tag == 1 &&
  2000 ≤ z.datum.jahr && 2000 ≤ z.bezugsmonat.jahr

/-- Der Monat, dem die Zahlung zuzurechnen ist: der Bezugsmonat, wenn regelmäßig wiederkehrende Löhne bis zum 15. eines Monats für
    den vorangegangenen Monat gezahlt werden, sonst der Monat der Zahlung. Nur bei gültigen Zahlungen.
    @key 10004841/p11/abs1/satz1, 10004841/p11/abs1/satz2, 10008220/p43/t1/satz2 -/
private def zuordnung (z : Zahlung) : Datum :=
  let erster : Datum := ⟨z.datum.jahr, z.datum.monat, 1⟩
  if z.regelmaessig && z.bezugsmonat.plusMonate 1 == erster && z.datum.tag ≤ 15 then
    z.bezugsmonat
  else erster

/-- Der nominelle Fälligkeitstag: der 15. des Monats nach dem zugerechneten Monat (§ 11 Abs 2 Satz 1 KommStG, § 43 Satz 1 FLAG);
    Löhne für das Vorjahr, die nach dem 15. Jänner bis zum 15. Februar gezahlt werden, sind bis zum 15. Februar abzuführen
    (§ 11 Abs 2 Satz 2 KommStG nur für laufende Bezüge, § 43 Satz 3 FLAG für alle Arbeitslöhne). `none`: ungültige Zahlung. Die
    Grenzen 15. Jänner und 15. Februar bleiben für die Zuordnung kalendarisch. Vorschüsse gelten mit Zahlung, sofern als
    Arbeitslohn qualifiziert.
    @key 10004841/p11/abs2/satz1, 10004841/p11/abs2/satz2, 10008220/p43/t1/satz1, 10008220/p43/t1/satz3 -/
def nominell (art : Abgabe) (z : Zahlung) : Option Datum :=
  let d := z.datum
  if !gueltig z then none
  else if z.bezugsmonat.jahr + 1 == d.jahr && (art == .db || z.laufend) &&
      (decide (d.monat = 1 ∧ 15 < d.tag) || decide (d.monat = 2 ∧ d.tag ≤ 15)) then
    some ⟨d.jahr, 2, 15⟩
  else some { (zuordnung z).plusMonate 1 with tag := 15 }

/-- Die Jahre, für die der Aufrufer die freien Tage im Kalender vollständig angegeben hat. Außerhalb liefert `effektiv` kein
    Ergebnis (der Kalender weiß dort nichts von Feiertagen). -/
structure Kalenderbereich where
  von : Nat
  bisJahr : Nat

/-- Der wirksame Fälligkeitstag: Fällt der nominelle auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, gilt der
    nächste andere Tag (§ 210 Abs 3 BAO; `BAO.Fristen.fristEnde` mit einer Frist von null Tagen, dieselben Tage wie § 108 Abs 3 BAO).
    Der Kalender `k` und sein Bereich sind Eingabe. `none`: ungültige Zahlung oder ein Termin außerhalb des Kalenderbereichs.
    @key 10003940/p210/abs3, 10003940/p108/abs3 -/
def effektiv (k : Kalender) (b : Kalenderbereich) (art : Abgabe) (z : Zahlung) : Option Datum := do
  let d ← nominell art z
  if d.jahr < b.von || b.bisJahr < d.jahr then none else
    let ende := Datum.ofTag (BAO.Fristen.fristEnde k (.tage 0) d)
    if b.bisJahr < ende.jahr then none else some ende

/-- Für laufende Bezüge fallen die Termine der Kommunalsteuer und des Dienstgeberbeitrags zusammen. -/
theorem laufendGleich (z : Zahlung) (h : z.laufend = true) :
    nominell .db z = nominell .komm z := by simp [nominell, h]

/-- Das Vorjahresfenster gilt für den Dienstgeberbeitrag auch bei nicht laufenden Bezügen (§ 43 Satz 3 FLAG nennt „Arbeitslöhne“), für
    die Kommunalsteuer nur bei laufenden (§ 11 Abs 2 Satz 2 KommStG): Eine nicht laufende Zahlung vom 1. bis 15. Februar für den
    Vorjahresmonat ist beim Dienstgeberbeitrag am 15. Februar fällig; für die Kommunalsteuer gilt das Fenster nicht
    (`nur_db_fenster_beispiel`). -/
theorem nur_db_fenster (z : Zahlung) (hg : gueltig z = true)
    (hj : z.bezugsmonat.jahr + 1 = z.datum.jahr) (hm : z.datum.monat = 2) (ht : z.datum.tag ≤ 15) :
    nominell .db z = some ⟨z.datum.jahr, 2, 15⟩ := by
  simp [nominell, hg, hj, hm, ht]

/-- Beispiel zu `nur_db_fenster`: Zahlung am 10. Februar 2026 für Dezember 2025, nicht laufend: Dienstgeberbeitrag 15. Februar,
    Kommunalsteuer 15. März. -/
theorem nur_db_fenster_beispiel :
    nominell .db ⟨⟨2026, 2, 10⟩, ⟨2025, 12, 1⟩, false, false⟩ = some ⟨2026, 2, 15⟩ ∧
    nominell .komm ⟨⟨2026, 2, 10⟩, ⟨2025, 12, 1⟩, false, false⟩ = some ⟨2026, 3, 15⟩ := by decide

/-- Ein Termin entsteht nur bei gültiger Zahlung. -/
theorem keineFristBeiFehler (k : Kalender) (b : Kalenderbereich) (art : Abgabe)
    (z : Zahlung) (h : gueltig z = false) : effektiv k b art z = none := by
  simp [effektiv, nominell, h]

/-- Das Vorjahresfenster (Löhne für das Vorjahr, gezahlt nach dem 15. Jänner bis zum 15. Februar): Jede gültige Zahlung für das
    Vorjahr, die vom 16. bis 31. Jänner oder vom 1. bis 15. Februar erfolgt, ist am 15. Februar fällig (Dienstgeberbeitrag stets,
    Kommunalsteuer bei laufenden Bezügen). -/
theorem vorjahrFenster (art : Abgabe) (z : Zahlung) (hg : gueltig z = true)
    (hj : z.bezugsmonat.jahr + 1 = z.datum.jahr) (ha : art = .db ∨ z.laufend = true)
    (hf : (z.datum.monat = 1 ∧ 15 < z.datum.tag) ∨ (z.datum.monat = 2 ∧ z.datum.tag ≤ 15)) :
    nominell art z = some ⟨z.datum.jahr, 2, 15⟩ := by
  have h1 : (art == .db || z.laufend) = true := by rcases ha with h | h <;> simp [h]
  have h2 : (decide (z.datum.monat = 1 ∧ 15 < z.datum.tag) || decide (z.datum.monat = 2 ∧ z.datum.tag ≤ 15)) = true := by
    rcases hf with h | h <;> simp [h]
  have hj' : (z.bezugsmonat.jahr + 1 == z.datum.jahr) = true := by simp [hj]
  have hcond : (z.bezugsmonat.jahr + 1 == z.datum.jahr && (art == .db || z.laufend) &&
      (decide (z.datum.monat = 1 ∧ 15 < z.datum.tag) || decide (z.datum.monat = 2 ∧ z.datum.tag ≤ 15))) = true := by
    simp only [hj', h1, h2, Bool.and_self]
  simp only [nominell, hg, hcond, Bool.not_true, Bool.false_eq_true, ite_false, ite_true]

/-- Die Fenstergrenzen: Am 15. Jänner gilt das Fenster noch nicht (Termin 15. Jänner bei regelmäßigem Lohn für Dezember), am 16. Jänner
    ja (15. Februar); am 15. Februar gilt es noch, am 16. Februar nicht mehr (15. März). -/
theorem vorjahrFensterGrenzen :
    nominell .db ⟨⟨2026, 1, 15⟩, ⟨2025, 12, 1⟩, true, true⟩ = some ⟨2026, 1, 15⟩ ∧
    nominell .db ⟨⟨2026, 1, 16⟩, ⟨2025, 12, 1⟩, true, true⟩ = some ⟨2026, 2, 15⟩ ∧
    nominell .db ⟨⟨2026, 2, 15⟩, ⟨2025, 12, 1⟩, false, true⟩ = some ⟨2026, 2, 15⟩ ∧
    nominell .db ⟨⟨2026, 2, 16⟩, ⟨2025, 12, 1⟩, false, true⟩ = some ⟨2026, 3, 15⟩ := by decide

end AustrianLawLean.BAO.Lohntermine

/-! ## Beispiele zu den Terminen -/

namespace AustrianLawLean.BAO.Lohntermine
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)

private def maerz (t : Nat) : Zahlung := ⟨⟨2026,3,t⟩,⟨2026,2,1⟩,true,true⟩
private def vorjahr : Zahlung := ⟨⟨2026,2,15⟩,⟨2025,12,1⟩,false,false⟩

/-- Die Kalenderjahre 2026 und 2027, für die `kalender2026` die freien Tage kennt. -/
private def beispielBereich : Kalenderbereich := ⟨2026, 2027⟩

/-- Ein Kalender nur mit dem Feiertag 15. August 2025 (Mariä Himmelfahrt, ein Freitag). -/
private def kalenderAugust2025 : Kalender := { freieTage := [AVG.Fristen.tagNr 2025 8 15] }

private def juli : Zahlung := ⟨⟨2025,7,31⟩,⟨2025,7,1⟩,true,true⟩

/-- Termine: Zahlung am 31. März für April (nicht regelmäßig bis zum 15.): Kommunalsteuer 15. April; Dezember-Lohn am 30. Dezember
    für Jänner (Vorschuss): Dienstgeberbeitrag 15. Jänner. Der 15. März 2026 ist ein Sonntag: Der wirksame Termin ist Montag, der
    16. März. -/
example : nominell .komm ⟨⟨2026,3,31⟩,⟨2026,4,1⟩,true,true⟩ = some ⟨2026,4,15⟩ ∧
    nominell .db ⟨⟨2025,12,30⟩,⟨2026,1,1⟩,true,true⟩ = some ⟨2026,1,15⟩ ∧
    nominell .db (maerz 15) = some ⟨2026,3,15⟩ ∧
    nominell .db (maerz 16) = some ⟨2026,4,15⟩ ∧
    nominell .db vorjahr = some ⟨2026,2,15⟩ ∧
    nominell .komm vorjahr = some ⟨2026,3,15⟩ ∧
    nominell .db ⟨⟨2026,1,15⟩,⟨2025,12,1⟩,true,true⟩ = some ⟨2026,1,15⟩ ∧
    nominell .db ⟨⟨2026,1,16⟩,⟨2025,12,1⟩,true,true⟩ = some ⟨2026,2,15⟩ := by decide

example : effektiv kalender2026 beispielBereich .db (maerz 15) = some ⟨2026,3,16⟩ ∧
    effektiv kalender2026 beispielBereich .komm (maerz 16) = some ⟨2026,4,15⟩ ∧
    effektiv kalender2026 beispielBereich .db vorjahr = some ⟨2026,2,16⟩ := by decide +kernel

/-- Der Kalender nur für 2026 und 2027 gibt für einen Termin 2025 nichts aus; mit dem Kalender des Aufrufers (15. August 2025 ist ein
    Freitag und Feiertag) ist der wirksame Termin Montag, der 18. August 2025. -/
example : effektiv kalender2026 beispielBereich .db juli = none ∧
    effektiv kalenderAugust2025 ⟨2025, 2025⟩ .db juli = some ⟨2025,8,18⟩ := by decide +kernel

/-- Gültigkeit der Eingaben: Das Jahr 2000 ist die untere Grenze, ein Bezugsmonat muss der Erste sein, beide Daten müssen Kalendertage sein. -/
example : gueltig ⟨⟨2000,1,1⟩,⟨2000,1,1⟩,true,true⟩ = true ∧
    gueltig ⟨⟨1999,12,31⟩,⟨2000,1,1⟩,true,true⟩ = false ∧
    gueltig ⟨⟨2000,1,1⟩,⟨1999,12,1⟩,true,true⟩ = false ∧
    gueltig ⟨⟨2026,2,30⟩,⟨2026,2,1⟩,true,true⟩ = false ∧
    gueltig ⟨⟨2026,2,28⟩,⟨2026,13,1⟩,true,true⟩ = false ∧
    gueltig ⟨⟨2026,2,28⟩,⟨2026,2,2⟩,true,true⟩ = false := by decide

end AustrianLawLean.BAO.Lohntermine

/-! ## Selbstberechnung der Kommunalsteuer und des Dienstgeberbeitrags -/

namespace AustrianLawLean.BAO.Lohnabgaben
open AustrianLawLean.Energieabgaben.Gemeinsam (inCentGerundet)
open AustrianLawLean.FLAG.Dienstgeberbeitrag (satzAbs5Pcm grundlage befreitAlter)

/-- Die Bemessungsgrundlage nach dem Freibetrag, für Kalenderjahre bis 2026 (§ 9 Satz 2 KommStG der Vorfassung): Übersteigt sie im
    Kalendermonat nicht 1 460 Euro (146 000 Cent), werden 1 095 Euro (109 500 Cent) abgezogen; der Abzug macht sie nicht negativ (ein
    Freibetrag, kein Verlust). Dieselben Beträge nannte § 41 Abs 4 Schlussteil FLAG (`FLAG.Dienstgeberbeitrag.grundlage`). Ab 2027
    bleibt die Bemessungsgrundlage unverändert. -/
def grundlageNachFreibetrag (jahr basisCent : Nat) : Nat :=
  if jahr < 2027 then
    (if basisCent ≤ 146000 then (if basisCent ≤ 109500 then 0 else basisCent - 109500) else basisCent)
  else basisCent

/-- Die selbstberechnete Kommunalsteuer eines Unternehmens und Kalendermonats in Cent: 3 % der Bemessungsgrundlage nach dem Freibetrag
    (§ 9), kaufmännisch auf volle Cent gerundet (§ 204 Abs 2 mit Abs 1 BAO). Die Rundung rechnet in Millicent (3 % von einem Cent
    sind 30 Millicent). Das Modell rechnet ab dem Jahr 2012 (siehe „Befunde“); davor `none`.
    @key 10004841/p9/t1, 10003940/p204/abs1/satz1, 10003940/p204/abs1/satz2, 10003940/p204/abs2 -/
def steuerSelbstberechnet (jahr basisCent : Nat) : Option Nat :=
  if jahr < 2012 then none else some (inCentGerundet (grundlageNachFreibetrag jahr basisCent * 30))

/-- Die Selbstberechnung weicht von der Abrundung im Grundmodul (`KommStG.Kommunalsteuer.steuer`) um höchstens einen Cent nach oben ab
    und liegt nie darunter. -/
theorem rundung_zwischen_abrundung (jahr b s : Nat) (h : steuerSelbstberechnet jahr b = some s) :
    KommStG.Kommunalsteuer.steuer jahr b ≤ s ∧ s ≤ KommStG.Kommunalsteuer.steuer jahr b + 1 := by
  unfold steuerSelbstberechnet at h
  split at h
  · simp at h
  · have hs : inCentGerundet (grundlageNachFreibetrag jahr b * 30) = s := Option.some.inj h
    subst hs
    unfold grundlageNachFreibetrag KommStG.Kommunalsteuer.steuer inCentGerundet
    split
    · split <;> (try split) <;> omega
    · omega

/-- Die Nullgrenze bis 2026: Ab einer Bemessungsgrundlage von 1 095,17 Euro (109 517 Cent) fällt ein Cent an, bis 1 095,16 Euro
    nichts. -/
theorem nullgrenze (jahr b : Nat) (hj : 2012 ≤ jahr) (hk : jahr < 2027) :
    steuerSelbstberechnet jahr b = some 0 ↔ b ≤ 109516 := by
  have hj' : ¬ jahr < 2012 := by omega
  unfold steuerSelbstberechnet grundlageNachFreibetrag inCentGerundet
  simp only [hj', hk, ite_false, ite_true, Option.some.injEq]
  split <;> (try split) <;> omega

/-- Ein Kalendermonat (Jahr und Monat 1 bis 12). -/
structure Kalendermonat where
  jahr : Nat
  monat : Nat
  deriving DecidableEq, Repr

def Kalendermonat.gueltig (m : Kalendermonat) : Bool :=
  0 < m.jahr && 1 ≤ m.monat && m.monat ≤ 12

private def index (m : Kalendermonat) := m.jahr * 12 + m.monat

/-- Ein Arbeitslohn des Monats (Cent) und der Monat, in dem der Dienstnehmer das 60. Lebensjahr vollendet (für § 41 Abs 4 lit f). -/
structure Bezug where
  lohnCent : Nat
  monat60 : Kalendermonat
  deriving DecidableEq, Repr

/-- Der selbstberechnete Dienstgeberbeitrag eines Dienstgebers für einen Kalendermonat in Cent: Beitragsgrundlage (bis 2026 nach dem
    Freibetrag, § 41 Abs 4 Schlussteil der Vorfassung) mal Satz (3,7 % 2025 und 2026, 3,615 % 2027, 2,615 % 2028 und 2029, 2,7 % ab 2030:
    § 41 Abs 5, § 55 Abs 59 und 72 Z 1), kaufmännisch
    gerundet (§ 204 Abs 2 BAO). Bis 2027 sind Löhne ab dem Monat nach der Vollendung des 60. Lebensjahres ausgenommen (lit f), ab 2028
    nicht mehr (§ 55 Abs 72 Z 2). `none`: Jahr vor 2025 (das Modell rechnet erst ab dem Satz des Satzes 3) oder ein ungültiger Monat.

    Annahme — FLAG §§ 41 und 43. Den Bezugsmonat vor dem Tarifwechsel 2027/28 zuerst zuordnen. Über die Meldung der einzelnen
    Lohnbestandteile entscheidet diese Funktion nicht.
    @key 10008220/p41/abs3/satz1, 10008220/p41/abs4/litf, 10008220/p41/abs5/satz3, 10008220/p41/abs5/satz4, 10008220/p41/abs5/satz5, 10008220/p41/abs5/satz6, 10008220/p55/abs59/satz1, 10008220/p55/abs72/z1/satz1, 10008220/p55/abs72/z2/satz2, 10003940/p204/abs2 -/
def beitragMonat (zeit : Kalendermonat) (posten : List Bezug) : Option Nat :=
  if zeit.jahr < 2025 || !zeit.gueltig then none
  else if !(posten.all (fun p => p.monat60.gueltig)) then none
  else if 2028 ≤ zeit.jahr then
    some (inCentGerundet (grundlage zeit.jahr (posten.map Bezug.lohnCent).sum * satzAbs5Pcm zeit.jahr / 100))
  else
    let aktiv := posten.filter fun p => !befreitAlter (index p.monat60) (index zeit)
    some (inCentGerundet (grundlage zeit.jahr (aktiv.map Bezug.lohnCent).sum * satzAbs5Pcm zeit.jahr / 100))

/-- Ab 2028 gilt der Satz des Jahres (2,615 % bzw. 2,7 % ab 2030) auf die ganze Summe, unabhängig vom Alter (lit f ist außer Kraft). -/
theorem ab2028 (m : Kalendermonat) (ps : List Bezug) (h : 2028 ≤ m.jahr) (g : m.gueltig = true)
    (gp : ps.all (fun p => p.monat60.gueltig) = true) :
    beitragMonat m ps = some (inCentGerundet ((ps.map Bezug.lohnCent).sum * satzAbs5Pcm m.jahr / 100)) := by
  simp [beitragMonat, grundlage, h, g, gp, show ¬ m.jahr < 2025 by omega, show ¬ m.jahr < 2027 by omega]

/-- Beispiele zur Kommunalsteuer: Grenzen 109 516 und 109 517 Cent, die Sprungstelle bei 1 460 Euro (bis 2026), der Jahreswechsel. -/
example : steuerSelbstberechnet 2026 109517 = some 1 ∧ steuerSelbstberechnet 2026 109516 = some 0 ∧
    steuerSelbstberechnet 2026 146000 = some 1095 ∧ steuerSelbstberechnet 2026 146001 = some 4380 ∧
    steuerSelbstberechnet 2011 146000 = none ∧ steuerSelbstberechnet 2027 109516 = some 3285 ∧
    steuerSelbstberechnet 2027 146000 = some 4380 := by decide

/-- Grenzen des Freibetrags (bis 2026): bis 1 095 Euro nichts, ein Cent mehr ergibt einen Cent; bis 1 460 Euro abzüglich 1 095 Euro, ein Cent mehr
    ohne Abzug. -/
example : grundlageNachFreibetrag 2026 0 = 0 ∧ grundlageNachFreibetrag 2026 109500 = 0 ∧ grundlageNachFreibetrag 2026 109501 = 1 ∧
    grundlageNachFreibetrag 2026 146000 = 36500 ∧ grundlageNachFreibetrag 2026 146001 = 146001 ∧
    grundlageNachFreibetrag 2027 109500 = 109500 := by decide

/-- Gültigkeit des Kalendermonats (`Kalendermonat.gueltig`): Jahr ab 1, Monat 1 bis 12. -/
example : Kalendermonat.gueltig ⟨1,1⟩ = true ∧ Kalendermonat.gueltig ⟨0,1⟩ = false ∧ Kalendermonat.gueltig ⟨2026,0⟩ = false ∧
    Kalendermonat.gueltig ⟨2026,12⟩ = true ∧ Kalendermonat.gueltig ⟨2026,13⟩ = false := by decide

/-- Beispiele zum Dienstgeberbeitrag. -/
example : beitragMonat ⟨2024,12⟩ [] = none ∧
    beitragMonat ⟨2027,12⟩ [⟨200000,⟨2026,13⟩⟩] = none ∧
    beitragMonat ⟨2028,1⟩ [⟨200000,⟨2026,13⟩⟩] = none := by decide

example : beitragMonat ⟨2026,1⟩ [⟨120000,⟨2030,1⟩⟩,⟨120000,⟨2030,1⟩⟩] = some 8880 ∧
    beitragMonat ⟨2026,1⟩ [⟨120000,⟨2030,1⟩⟩,⟨200000,⟨2025,1⟩⟩] = some 389 ∧
    beitragMonat ⟨2028,1⟩ [⟨120000,⟨2030,1⟩⟩,⟨200000,⟨2025,1⟩⟩] = some 8368 ∧
    beitragMonat ⟨2026,12⟩ [⟨200000,⟨2026,12⟩⟩] = some 7400 ∧
    beitragMonat ⟨2027,1⟩ [⟨200000,⟨2026,12⟩⟩] = some 0 ∧
    beitragMonat ⟨2026,0⟩ [] = none ∧ beitragMonat ⟨2026,13⟩ [] = none := by decide

/-- Jahresgrenzen: 2026 mit Freibetrag, 2027 ohne und zu 3,615 %, 2029 zu 2,615 %, 2030 zu 2,7 %. -/
example : beitragMonat ⟨2026,12⟩ [⟨109500,⟨2030,1⟩⟩] = some 0 ∧
    beitragMonat ⟨2027,1⟩ [⟨109500,⟨2030,1⟩⟩] = some 3958 ∧
    beitragMonat ⟨2029,12⟩ [⟨200000,⟨2030,1⟩⟩] = some 5230 ∧
    beitragMonat ⟨2030,1⟩ [⟨200000,⟨2030,1⟩⟩] = some 5400 := by decide

/-- Innerhalb desselben Jahres entscheidet der Monat: Wer im Mai 2026 das 60. Lebensjahr vollendet, ist ab Juni befreit, im Mai selbst nicht;
    wer im Juni vollendet, ist im Mai nicht befreit. -/
example : beitragMonat ⟨2026,6⟩ [⟨200000,⟨2026,5⟩⟩] = some 0 ∧
    beitragMonat ⟨2026,5⟩ [⟨200000,⟨2026,5⟩⟩] = some 7400 ∧
    beitragMonat ⟨2026,5⟩ [⟨200000,⟨2026,6⟩⟩] = some 7400 ∧
    beitragMonat ⟨2026,12⟩ [⟨200000,⟨2026,11⟩⟩] = some 0 := by decide

end AustrianLawLean.BAO.Lohnabgaben

/-! ## Zerlegung bei Wanderunternehmen -/

namespace AustrianLawLean.BAO.Abgabentermine
open AustrianLawLean.BAO.Lohnabgaben
open AustrianLawLean.Energieabgaben.Gemeinsam (inCentGerundet)

/-- Wie der Freibetrag (§ 9 Satz 2 KommStG) und die Zerlegung (§ 10 Abs 2) zusammenspielen (Lesart, siehe „Spannungen“). -/
inductive Freibetragslesart where
  /-- Der Freibetrag wird am Unternehmen abgezogen (Schwelle 1 460 Euro an der ganzen Bemessungsgrundlage), dann zerlegt. -/
  | amUnternehmen
  /-- Die Bemessungsgrundlage wird zerlegt, Schwelle und Freibetrag gelten je Gemeindeanteil. -/
  | jeGemeinde
  deriving DecidableEq, Repr

/-- Die Zerlegung als Zähler je Gemeinde über einem gemeinsamen Nenner (Cent mal Nenner): Die Anteile sind exakte Bruchteile vor
    Rundung. -/
structure Zerlegung where
  erste : Nat
  zweite : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Die Zerlegung bei einem Wanderunternehmen mit zwei Gemeinden im Verhältnis der Betriebsdauer `a` zu `b` (§ 10 Abs 2): Zähler und
    Nenner der Anteile an der Bemessungsgrundlage (Cent) nach der Lesart zum Freibetrag. `none`: eine Betriebsdauer ist null (dann
    gibt es keine zwei beteiligten Gemeinden). Keine abweichende Einigung der Gemeinden (Abs 3).

    Annahme — KommStG § 10 Abs 2. Zwei Gemeinden bei einem Wanderunternehmen. Die Lesart zum Freibetrag ist Eingabe.
    @key 10004841/p10/abs2 -/
def nachDauer (jahr : Nat) (l : Freibetragslesart) (cent a b : Nat) : Option Zerlegung :=
  if a = 0 ∨ b = 0 then none else
  if 2027 ≤ jahr then some ⟨cent * a, cent * b, a + b⟩ else
  match l with
  | .amUnternehmen => some ⟨grundlageNachFreibetrag jahr cent * a, grundlageNachFreibetrag jahr cent * b, a + b⟩
  | .jeGemeinde =>
    let teil := fun x : Nat =>
      if cent * x ≤ 146000 * (a + b) then (if cent * x ≤ 109500 * (a + b) then 0 else cent * x - 109500 * (a + b))
      else cent * x
    some ⟨teil a, teil b, a + b⟩

/-- Je Gemeinde bis 2026: Der Anteil über der Grenze bleibt ganz, der mittlere um den Freibetrag gekürzt. -/
example : nachDauer 2026 .jeGemeinde 130000 7 1 = some ⟨34000, 0, 8⟩
    ∧ nachDauer 2026 .jeGemeinde 300000 1 3 = some ⟨0, 900000, 4⟩ := by decide

/-- Am Unternehmen abgezogen und zerlegt: Die beiden Anteile ergeben zusammen die Grundlage des Unternehmens nach dem Freibetrag
    (mal Nenner). -/
theorem zerlegung_summe_gleich_unternehmen (jahr cent a b : Nat) (z : Zerlegung)
    (h : nachDauer jahr .amUnternehmen cent a b = some z) :
    z.erste + z.zweite = grundlageNachFreibetrag jahr cent * z.nenner := by
  unfold nachDauer at h
  split at h
  · simp at h
  · split at h
    · have hz := Option.some.inj h
      subst hz
      simp [grundlageNachFreibetrag, show ¬ jahr < 2027 by omega, Nat.mul_add]
    · have hz := Option.some.inj h
      subst hz
      simp [Nat.mul_add]

/-- Ab 2027 (kein Freibetrag) hängt die Zerlegung nicht an der Lesart. -/
theorem lesart_ab_2027_ohne_wirkung (jahr cent a b : Nat) (l : Freibetragslesart) (h : 2027 ≤ jahr) :
    nachDauer jahr l cent a b = nachDauer jahr .amUnternehmen cent a b := by
  simp [nachDauer, h]

/-- Die Kommunalsteuer einer Gemeinde aus ihrem Anteil in Cent: 3 % des exakten Bruchteils (Zähler durch Nenner), kaufmännisch auf
    volle Cent gerundet (§ 204 BAO, je Gemeinde; eine Aufteilung von Rundungsresten ist nicht modelliert). -/
def steuerAnteil (zaehler nenner : Nat) : Nat := (6 * zaehler + 100 * nenner) / (200 * nenner)

/-- Hat eine Gemeinde den ganzen Anteil (Nenner 1), ist die Steuer die Selbstberechnung des Unternehmens (ab 2012) ohne den Freibetrag
    des Anteils: für eine Grundlage `x` nach dem Freibetrag gleich dem gerundeten Wert von 3 %. -/
theorem anteil_einer_gemeinde (x : Nat) :
    steuerAnteil x 1 = inCentGerundet (x * 30) := by
  unfold steuerAnteil inCentGerundet
  omega

/-- Grenzfälle der Lesarten (2026): Bei 1 460 Euro Bemessungsgrundlage und zwei gleich langen Betriebsdauern bleibt nach der einen Lesart
    ein Betrag (36 500 Cent mal 1 je Gemeinde), nach der anderen nichts (jede Gemeinde bekäme 730 Euro und läge unter dem Freibetrag).
    Bei 1 460,01 Euro entfällt der Freibetrag am Unternehmen, je Gemeinde bleibt er. Die Rundung je Gemeinde kann von der Rundung der
    Summe abweichen: 17 Cent Grundlage zu je einer Hälfte geben je 0 Cent, im Ganzen 0,51 Cent (also 1 Cent). -/
theorem freibetragslesarten_beispiel :
    nachDauer 2026 .amUnternehmen 146000 1 1 = some ⟨36500, 36500, 2⟩ ∧
    nachDauer 2026 .jeGemeinde 146000 1 1 = some ⟨0, 0, 2⟩ ∧
    nachDauer 2026 .amUnternehmen 146001 1 2 = some ⟨146001, 292002, 3⟩ ∧
    nachDauer 2026 .jeGemeinde 146001 1 2 = some ⟨0, 0, 3⟩ ∧
    nachDauer 2026 .amUnternehmen 146000 0 1 = none ∧
    steuerAnteil 17 2 = 0 ∧ steuerAnteil 17 2 + steuerAnteil 17 2 = 0 ∧ steuerSelbstberechnet 2026 109517 = some 1 ∧
    nachDauer 2027 .jeGemeinde 146000 1 1 = some ⟨146000, 146000, 2⟩ ∧
    nachDauer 2027 .amUnternehmen 146000 0 1 = none := by
  decide

/-- Grenzen der Lesart ‚je Gemeinde‘ bei gleich langen Betriebsdauern (Nenner 2): bis 2 190 Euro Grundlage entfällt der Anteil, jeder
    Cent mehr bleibt; ab dem Anteil über 1 460 Euro entfällt der Freibetrag. -/
example : nachDauer 2026 .jeGemeinde 219000 1 1 = some ⟨0, 0, 2⟩ ∧ nachDauer 2026 .jeGemeinde 219001 1 1 = some ⟨1, 1, 2⟩ ∧
    nachDauer 2026 .jeGemeinde 292000 1 1 = some ⟨73000, 73000, 2⟩ ∧ nachDauer 2026 .jeGemeinde 292001 1 1 = some ⟨292001, 292001, 2⟩ ∧
    nachDauer 2026 .jeGemeinde 292000 0 1 = none ∧ nachDauer 2026 .jeGemeinde 292000 1 0 = none ∧
    nachDauer 2026 .jeGemeinde 300000 1 2 = some ⟨0, 600000, 3⟩ ∧ nachDauer 2026 .jeGemeinde 300000 2 1 = some ⟨600000, 0, 3⟩ ∧
    steuerAnteil 1 1 = 0 ∧ steuerAnteil 17 1 = 1 ∧ steuerAnteil 0 3 = 0 ∧
    steuerAnteil 33 2 = 0 ∧ steuerAnteil 34 2 = 1 := by decide

end AustrianLawLean.BAO.Abgabentermine

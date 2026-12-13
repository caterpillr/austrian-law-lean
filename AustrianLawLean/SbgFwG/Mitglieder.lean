import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Feuerwehrgesetz 2018: Ortsklassen und Gruppenstärke, Mitgliedschaft nach Alter, Wahl der Ortsfeuerwehrkommandantin oder des Ortsfeuerwehrkommandanten

Fassung: RIS, Salzburger Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20001154, Salzburger Feuerwehrgesetz 2018, zuletzt geändert durch LGBl Nr 32/2021).
Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 3 Abs 1** (`LSB40020764`, Tabelle so, wie das RIS sie als Text liefert): „In Gemeinden mit haben mindestens zu bestehen Einwohnern * 1) Bauten * 2) Gästebetten * 3) Ortsklassen
  Gruppen bis 800 bis 240 bis 500 1 2 801 – 2.800 241 – 600 501 – 2.000 2 jedenfalls 3 tunlichst 4 2.801 – 6.200 601 – 1.100 2.001 – 4.000 3 4 6.201 – 12.000 1.101 – 2.000 4.001 – 6.000 4
  jedenfalls 4 tunlichst 5 ab 12.001 ab 2.001 ab 6.001 5 jedenfalls 5 tunlichst 6“
* **§ 3 Abs 2** (`LSB40020764`): „Die Einordnung in die jeweilige Ortsklasse hat das Vorliegen sämtlicher Kriterien im Sinn des Abs 1 zur Voraussetzung. Lässt die Einwohnerzahl, die Zahl der Bauten und
  der Gästebetten keine Einordnung in derselben Ortsklasse zu, ist die Einstufung über Antrag der Gemeinde im Landesfeuerwehrrat vorzunehmen. Für eine höhere Einstufung müssen zumindest zwei der drei
  Parameter erfüllt sein.“
* **§ 3 Abs 3 Satz 5 und 6** (`LSB40020764`): „Ein Zug besteht aus zwei Gruppen sowie einer Zugtruppe. Eine Gruppe besteht aus neun Personen, ein Zugtrupp aus vier.“
* **§ 5 Abs 3 Satz 1** (`LSB40020766`): „Die Mitgliedschaft zur Feuerwehrjugend beginnt auf Grund einer schriftlichen Beitrittserklärung frühestens ab dem vollendeten 10. Lebensjahr mit der Aufnahme in die
  Feuerwehr durch den Ortsfeuerwehrkommandanten bzw die Ortsfeuerwehrkommandantin.“
* **§ 5 Abs 6** (`LSB40020766`): „Ein aktives Mitglied ist in die nicht aktive Mitgliedschaft zu überstellen, wenn es a) das 70. Lebensjahr vollendet hat; b) als Folge eines in der Ausübung des Feuerwehrdienstes
  als aktives Mitglied erlittenen Unfalles oder einer solchen Erkrankung oder nach mindestens zehnjähriger ununterbrochener und einwandfreier Dienstleistung in der Freiwilligen Feuerwehr aus sonstiger Ursache
  die körperliche Eignung zum Feuerwehrdienst als aktives Mitglied verloren hat oder c) nach mindestens fünfundzwanzigjähriger ununterbrochener und einwandfreier Dienstleistung aus anderen wichtigen und
  berücksichtigungswürdigen Gründen darum ersucht.“
* **§ 5 Abs 9 Satz 2** (`LSB40020766`): „Im Fall eines Ausschlusses eines aktiven Mitgliedes gemäß § 7 Abs 1 lit c kann der Antrag frühestens nach Ablauf von drei Jahren ab Rechtskraft des Ausschlusses gestellt werden.“
* **§ 7 Abs 1 lit a** (`LSB40020768`): „Für den aktiven Feuerwehrdienst ist eine Person geeignet, wenn sie a) mindestens das 15. und noch nicht das 70. Lebensjahr vollendet hat;“
* **§ 9 Abs 1** (`LSB40020770`): „Der Ortsfeuerwehrkommandant bzw die Ortsfeuerwehrkommandantin wird von den aktiven Mitgliedern der Freiwilligen Feuerwehr der Gemeinde aus ihrer Mitte auf die Dauer von fünf Jahren in geheimer
  Wahl gewählt. Die Wahl erfolgt in einer Versammlung dieser Mitglieder, die durch den Bürgermeister bzw die Bürgermeisterin mindestens zwei Wochen vorher schriftlich und nachweislich einzuberufen und von ihm bzw
  ihr oder einem von ihm bzw ihr bestellten Vertreter bzw Vertreterin zu leiten ist. Die Wahl kann nur vorgenommen werden, wenn mindestens zwei Drittel der wahlberechtigten Mitglieder anwesend sind. Ist dies
  nicht der Fall, so ist eine halbe Stunde zuzuwarten. Nach Ablauf dieser Zeitspanne ist die Wahl ohne Rücksicht auf die Anzahl der Anwesenden vorzunehmen.“
* **§ 9 Abs 3 Satz 1** (`LSB40020770`): „Wahlvorschläge können von jedem wahlberechtigten Mitglied der Freiwilligen Feuerwehr bis spätestens drei Tage vor der Wahl beim Bürgermeister bzw bei der Bürgermeisterin
  schriftlich eingebracht werden.“
* **§ 9 Abs 4 Satz 1** (`LSB40020770`): „Als gewählt gilt, wer mehr als die Hälfte der abgegebenen gültigen Stimmen auf sich vereinigt.“
* **§ 10 Abs 1, 3 und 4** (`LSB40020771`): „(1) Der Ortsfeuerwehrkommandant bzw die Ortsfeuerwehrkommandantin kann vom Bürgermeister bzw der Bürgermeisterin auf Vorschlag bzw nach Anhörung des
  Bezirksfeuerwehrkommandanten bzw der Bezirksfeuerwehrkommandantin vorübergehend beurlaubt werden (Beurlaubung), wenn er bzw sie wegen Erkrankung oder aus anderen Ursachen an der Ausübung der Funktion
  voraussichtlich längere, sechs Monate übersteigende Zeit verhindert ist. […] (3) Der Ortsfeuerwehrkommandant bzw die Ortsfeuerwehrkommandantin ist vom Bürgermeister bzw der Bürgermeisterin abzuberufen, wenn
  zwei Drittel der Wahlberechtigten dies schriftlich verlangen. (4) Im Fall der Abberufung oder der sonstigen Erledigung der Funktion ist innerhalb eines Monats eine Neuwahl des Ortsfeuerwehrkommandanten
  bzw der Ortsfeuerwehrkommandantin vorzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "FwG 2018 §37" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Aufnahme Mitglied" --gericht Vwgh` (0 Treffer). Zu §§ 3, 5, 7, 9 oder 10 wurde kein Rechtssatz gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Die höchste zulässige Einstufung ist der Median der drei Klassen (`hoechste_einstufung_median`):** Passen Einwohner, Bauten und Gästebetten nicht in dieselbe Ortsklasse, darf der Landesfeuerwehrrat nach Abs 2 höher einstufen,
  wenn zumindest zwei der drei Parameter die höhere Klasse erreichen; die höchste solche Klasse ist die mittlere der drei Klassen. Das ist eine **Lesart** von „erfüllt“ (der Parameter erreicht die Klasse oder liegt darüber).
* **Ein Zug hat 22 Personen (`zug_22_personen`):** zwei Gruppen zu je neun und ein Zugtrupp zu vier.
* **Wahl nur bei Anwesenheit oder nach Wartezeit (`wahl_quorum_grenzen`):** Zwei Drittel der Wahlberechtigten genügen; eine Person weniger nicht, es sei denn, die halbe Stunde ist abgewartet. Gewählt ist, wer mehr als die Hälfte der gültigen
  Stimmen hat (`mehrheit_grenzen`).
* **Das aktive Alter ist ein halboffenes Fenster (`aktivalter_grenzen`):** Aktiv geeignet ist, wer das 15. Lebensjahr vollendet und das 70. noch nicht vollendet hat; am 70. Geburtstag ist die Altersvoraussetzung nach § 903 Satz 1
  ABGB schon nicht mehr erfüllt.

**Annahmen:** Alter nach § 903 Satz 1 ABGB (mit Beginn des Geburtstags). Fristen in vollen Tagen, Wochen und Monaten ohne Verlängerung durch Sonn- und Feiertage.

## Nicht modelliert

* § 3 Abs 3 Satz 1 bis 4, Abs 4 bis 6 (Bezeichnung, gemeinsamer Löschzug), die Überprüfung der Einstufung alle fünf Jahre; § 4 (Feuerwehrjugend: Zweck), § 5 Abs 1, 2, 4, 5, 7 und 8 (Aufnahme, Austritt, Ausschluss), § 6, § 7 Abs 1 lit b bis d, Abs 2 und 3 (Eignung, ärztliches Gutachten, Verlässlichkeit),
  § 8, § 9 Abs 2 und 5, § 9a, § 10 Abs 2, § 11, § 12 und alle Teile II bis VIII außer den Kosten.
* Was körperlich und geistig gewachsen, „Verlässlichkeit“ und wichtige und berücksichtigungswürdige Gründe bedeuten (Wertungen); das Stichwahlverfahren und das Los.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 3: Ortsklassen und Gruppen -/

/-- § 3 Abs 1: Ortsklasse nach der Einwohnerzahl (bis 800: 1; bis 2 800: 2; bis 6 200: 3; bis 12 000: 4; darüber 5). -/
def klasseEinwohner (n : Nat) : Nat :=
  if n ≤ 800 then 1 else if n ≤ 2800 then 2 else if n ≤ 6200 then 3 else if n ≤ 12000 then 4 else 5

/-- § 3 Abs 1: Ortsklasse nach der Zahl der Bauten (bis 240: 1; bis 600: 2; bis 1 100: 3; bis 2 000: 4; darüber 5). -/
def klasseBauten (n : Nat) : Nat :=
  if n ≤ 240 then 1 else if n ≤ 600 then 2 else if n ≤ 1100 then 3 else if n ≤ 2000 then 4 else 5

/-- § 3 Abs 1: Ortsklasse nach der Zahl der Gästebetten (bis 500: 1; bis 2 000: 2; bis 4 000: 3; bis 6 000: 4; darüber 5). -/
def klasseGaestebetten (n : Nat) : Nat :=
  if n ≤ 500 then 1 else if n ≤ 2000 then 2 else if n ≤ 4000 then 3 else if n ≤ 6000 then 4 else 5

/-- § 3 Abs 1: „haben mindestens zu bestehen“: Gruppen je Ortsklasse als Paar (jedenfalls, tunlichst). Ortsklasse 1: 2 Gruppen; Klasse 2: jedenfalls 3, tunlichst 4; Klasse 3: 4;
    Klasse 4: jedenfalls 4, tunlichst 5; Klasse 5: jedenfalls 5, tunlichst 6. Wo die Tabelle nur eine Zahl nennt, sind „jedenfalls“ und „tunlichst“ gleich (**Lesart** der flachen Tabelle). -/
def gruppen : Nat → Nat × Nat
  | 1 => (2, 2)
  | 2 => (3, 4)
  | 3 => (4, 4)
  | 4 => (4, 5)
  | _ => (5, 6)

/-- § 3 Abs 2: Zahl der Parameter (von drei), die mindestens die Klasse `k` erreichen. -/
def parameterAb (e b g k : Nat) : Nat :=
  (if k ≤ klasseEinwohner e then 1 else 0) + (if k ≤ klasseBauten b then 1 else 0) + (if k ≤ klasseGaestebetten g then 1 else 0)

/-- § 3 Abs 2 Satz 3: „Für eine höhere Einstufung müssen zumindest zwei der drei Parameter erfüllt sein.“ **Lesart:** Ein Parameter ist für die Klasse `k` erfüllt, wenn er mindestens die Klasse `k` erreicht. -/
def hoehereEinstufungMoeglich (e b g k : Nat) : Bool := decide (2 ≤ parameterAb e b g k)

/-- § 3 Abs 2: Ergebnis der Einordnung: eindeutig in eine Klasse (alle drei Parameter in derselben), sonst über Antrag im Landesfeuerwehrrat zu entscheiden. -/
inductive Einordnung where
  /-- Alle drei Parameter verlangen dieselbe Ortsklasse. -/
  | eindeutig (klasse : Nat)
  /-- Der Landesfeuerwehrrat stuft über Antrag der Gemeinde ein; die niedrigste und die höchste der drei Klassen. -/
  | landesfeuerwehrrat (niedrigste hoechste : Nat)
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Satz 1 und 2: Einordnung einer Gemeinde. -/
def einordnung (e b g : Nat) : Einordnung :=
  let a := klasseEinwohner e
  let c := klasseBauten b
  let d := klasseGaestebetten g
  if a = c ∧ c = d then .eindeutig a else .landesfeuerwehrrat (min a (min c d)) (max a (max c d))

/-- Die mittlere der drei Klassen (Median). -/
def median3 (a b c : Nat) : Nat := max (min a b) (min (max a b) c)

/-- Befund: Die Klasse `k` darf nach Abs 2 Satz 3 (zwei von drei Parametern) genau dann gewählt werden, wenn sie höchstens der Median der drei Klassen ist. -/
theorem hoechste_einstufung_median (e b g k : Nat) :
    hoehereEinstufungMoeglich e b g k = true ↔ k ≤ median3 (klasseEinwohner e) (klasseBauten b) (klasseGaestebetten g) := by
  unfold hoehereEinstufungMoeglich parameterAb median3
  simp only [decide_eq_true_eq]
  split <;> split <;> split <;> omega

/-- Beispiel (beide Seiten der Grenzen): 800 Einwohner sind Klasse 1, 801 Klasse 2; 240 Bauten Klasse 1, 241 Klasse 2; 500 Gästebetten Klasse 1, 501 Klasse 2; 2 800 Einwohner Klasse 2, 2 801 Klasse 3; ebenso an den übrigen Grenzen der Tabelle (6 200/6 201 Einwohner, 600/601 und 1 100/1 101 Bauten, 2 000/2 001 und 4 000/4 001 Gästebetten). -/
theorem klassen_grenzen :
    klasseEinwohner 800 = 1 ∧ klasseEinwohner 801 = 2 ∧ klasseEinwohner 2800 = 2 ∧ klasseEinwohner 2801 = 3 ∧
    klasseEinwohner 12000 = 4 ∧ klasseEinwohner 12001 = 5 ∧
    klasseEinwohner 6200 = 3 ∧ klasseEinwohner 6201 = 4 ∧
    klasseBauten 240 = 1 ∧ klasseBauten 241 = 2 ∧ klasseBauten 600 = 2 ∧ klasseBauten 601 = 3 ∧ klasseBauten 1100 = 3 ∧ klasseBauten 1101 = 4 ∧
    klasseBauten 2000 = 4 ∧ klasseBauten 2001 = 5 ∧
    klasseGaestebetten 500 = 1 ∧ klasseGaestebetten 501 = 2 ∧ klasseGaestebetten 2000 = 2 ∧ klasseGaestebetten 2001 = 3 ∧
    klasseGaestebetten 4000 = 3 ∧ klasseGaestebetten 4001 = 4 ∧ klasseGaestebetten 6000 = 4 ∧ klasseGaestebetten 6001 = 5 := by
  decide

/-- Beispiel (Einordnung, beide Ausgänge): 700 Einwohner, 200 Bauten und 400 Gästebetten sind eindeutig Klasse 1; 3 000 Einwohner, 700 Bauten und 300 Gästebetten gehören in die Klassen 3, 3 und 1, also in
    den Landesfeuerwehrrat; zwei von drei erreichen die Klasse 3, die höchste zulässige Einstufung ist also 3, die Klasse 4 nicht. -/
theorem einordnung_beispiele :
    einordnung 700 200 400 = .eindeutig 1 ∧ einordnung 3000 700 300 = .landesfeuerwehrrat 1 3 ∧
    hoehereEinstufungMoeglich 3000 700 300 3 = true ∧ hoehereEinstufungMoeglich 3000 700 300 4 = false := by
  decide

/-- Beispiel (Gruppenzahl nach Klasse): Klasse 1 hat 2, Klasse 2 jedenfalls 3 und tunlichst 4, Klasse 5 jedenfalls 5 und tunlichst 6 Gruppen. -/
theorem gruppen_beispiele : gruppen 1 = (2, 2) ∧ gruppen 2 = (3, 4) ∧ gruppen 5 = (5, 6) := by decide

/-- Befund: „Jedenfalls“ ist nie mehr als „tunlichst“, und die Mindestzahl wächst mit der Ortsklasse. -/
theorem gruppen_monoton : (∀ k, (gruppen k).1 ≤ (gruppen k).2) ∧ (∀ k, 1 ≤ k → k ≤ 4 → (gruppen k).1 ≤ (gruppen (k + 1)).1) := by
  refine ⟨?_, ?_⟩
  · intro k
    rcases k with _ | _ | _ | _ | _ | k <;> simp [gruppen]
  · intro k h1 h4
    rcases k with _ | _ | _ | _ | _ | k <;> simp [gruppen] <;> omega

/-- § 3 Abs 3: Personen in einem Zug: „zwei Gruppen sowie einer Zugtruppe“, eine Gruppe neun, ein Zugtrupp vier. -/
def zugPersonen : Nat := 2 * 9 + 4

/-- Befund: Ein Zug besteht aus 22 Personen. -/
theorem zug_22_personen : zugPersonen = 22 := by decide

/-! ## §§ 5 und 7: Mitgliedschaft nach dem Alter -/

/-- § 5 Abs 3 Satz 1: Frühester Tag des Beginns der Mitgliedschaft in der Feuerwehrjugend: der 10. Geburtstag („ab dem vollendeten 10. Lebensjahr“). -/
def jugendFruehestens (geburt : Datum) : Datum := Datum.geburtstag geburt 10

/-- § 7 Abs 1 lit a: „mindestens das 15. und noch nicht das 70. Lebensjahr vollendet“. -/
def aktivalterErfuellt (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag 15 && !Datum.vollendetAmAnfang geburt stichtag 70

/-- Beispiel (beide Seiten): Geboren am 20. Juni 2011 ist man am 19. Juni 2026 noch nicht, am 20. Juni 2026 (15. Geburtstag) aktiv geeignet; geboren am 1. April 1956 am 31. März 2026 noch, am 1. April 2026 (70. Geburtstag) nicht mehr. -/
theorem aktivalter_grenzen :
    aktivalterErfuellt ⟨2011, 6, 20⟩ ⟨2026, 6, 19⟩ = false ∧ aktivalterErfuellt ⟨2011, 6, 20⟩ ⟨2026, 6, 20⟩ = true ∧
    aktivalterErfuellt ⟨1956, 4, 1⟩ ⟨2026, 3, 31⟩ = true ∧ aktivalterErfuellt ⟨1956, 4, 1⟩ ⟨2026, 4, 1⟩ = false := by
  decide

/-- Beispiel: Der Beitritt zur Feuerwehrjugend ist für ein am 29. Februar 2016 geborenes Kind frühestens am 28. Februar 2026 (Klemmregel für den Geburtstag). -/
theorem jugend_beispiel : jugendFruehestens ⟨2016, 2, 29⟩ = ⟨2026, 2, 28⟩ := by decide

/-- § 5 Abs 6: Ist das aktive Mitglied in die nicht aktive Mitgliedschaft zu überstellen? lit a: 70. Lebensjahr vollendet; lit b: körperliche Eignung verloren durch Dienstunfall oder Erkrankung im Dienst, oder
    nach mindestens zehn Jahren ununterbrochener einwandfreier Dienstleistung aus sonstiger Ursache; lit c: nach mindestens 25 Jahren ununterbrochener einwandfreier Dienstleistung „aus anderen wichtigen und
    berücksichtigungswürdigen Gründen“ darum ersucht (Wertung `wichtigeGruende`). lit a bis c sind durch „oder“ verbunden (Kleene-Verknüpfung): Ein feststehendes `ja` aus lit a oder b entscheidet, auch wenn die Wertung zu lit c offen ist; ohne lit a und b
    bleibt das Ergebnis bei offener Wertung `offen`. -/
def ueberstellungGeboten (siebzigVollendet eignungVerloren dienstunfall : Bool) (dienstjahre : Nat) (ersuchen : Bool)
    (wichtigeGruende : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (siebzigVollendet || (eignungVerloren && (dienstunfall || 10 ≤ dienstjahre))))
    (Wertung.und (Wertung.ofBool (ersuchen && 25 ≤ dienstjahre)) wichtigeGruende)

/-- Beispiel (beide Seiten der Dienstzeitgrenzen, alle Ausgänge): Ohne Dienstunfall ist ein Mitglied mit Eignungsverlust nach neun Dienstjahren nicht (`nein`), nach zehn zu überstellen (`ja`); auf Ersuchen nach 24 Jahren nicht, nach 25 Jahren mit
    bejahten wichtigen Gründen `ja`, mit offenen `offen`, mit verneinten `nein`. -/
theorem ueberstellung_grenzen :
    ueberstellungGeboten false true false 9 false .nein = .nein ∧ ueberstellungGeboten false true false 10 false .nein = .ja ∧
    ueberstellungGeboten false false false 24 true .ja = .nein ∧ ueberstellungGeboten false false false 25 true .ja = .ja ∧
    ueberstellungGeboten false false false 25 true .offen = .offen ∧ ueberstellungGeboten false false false 25 true .nein = .nein ∧
    ueberstellungGeboten false true true 1 false .nein = .ja ∧ ueberstellungGeboten true false false 0 false .nein = .ja := by
  decide

/-- § 5 Abs 9 Satz 2: Frühester Tag des Antrags auf Wiederaufnahme nach einem Ausschluss wegen § 7 Abs 1 lit c: „nach Ablauf von drei Jahren ab Rechtskraft“. **Lesart:** Die Frist endet mit dem dritten Jahrestag der
    Rechtskraft; frühestens zulässig ist der Tag danach. -/
def wiederaufnahmeAntragFruehestens (rechtskraft : Datum) : Datum := Datum.folgetag (Datum.plusJahre rechtskraft 3)

/-- Beispiel: Bei Rechtskraft am 15. Mai 2026 ist der Antrag frühestens am 16. Mai 2029 zulässig. -/
theorem wiederaufnahme_beispiel : wiederaufnahmeAntragFruehestens ⟨2026, 5, 15⟩ = ⟨2029, 5, 16⟩ := by
  unfold wiederaufnahmeAntragFruehestens
  decide +kernel

/-! ## §§ 9 und 10: Wahl und Abberufung -/

/-- § 9 Abs 1 Satz 3 bis 5: Die Wahl kann vorgenommen werden, wenn mindestens zwei Drittel der Wahlberechtigten anwesend sind, oder (Satz 4 und 5) nachdem eine halbe Stunde zugewartet wurde. -/
def wahlMoeglich (wahlberechtigte anwesende : Nat) (halbeStundeGewartet : Bool) : Bool :=
  decide (2 * wahlberechtigte ≤ 3 * anwesende) || halbeStundeGewartet

/-- § 9 Abs 4 Satz 1: „Als gewählt gilt, wer mehr als die Hälfte der abgegebenen gültigen Stimmen auf sich vereinigt.“ -/
def gewaehlt (stimmen gueltige : Nat) : Bool := decide (gueltige < 2 * stimmen)

/-- § 9 Abs 1 Satz 2: Die Einberufung ist „mindestens zwei Wochen vorher“ erfolgt: zwischen Einberufung und Wahl liegen mindestens 14 Tage (**Lesart**: der Wahltag ist frühestens der Tag, der 14 Tage nach dem Einberufungstag liegt). -/
def einberufungRechtzeitig (einberufung wahltag : Datum) : Bool := Datum.le (Datum.plusTage einberufung 14) wahltag

/-- § 9 Abs 3 Satz 1: Ein Wahlvorschlag ist rechtzeitig, wenn er „bis spätestens drei Tage vor der Wahl“ eingebracht wird: spätestens am dritten Tag davor. -/
def wahlvorschlagRechtzeitig (vorschlag wahltag : Datum) : Bool := Datum.le (Datum.plusTage vorschlag 3) wahltag

/-- § 10 Abs 1: Beurlaubung ist möglich, wenn die Verhinderung „voraussichtlich längere, sechs Monate übersteigende Zeit“ dauert (Prognose in Monaten, hier ganzzahlig). -/
def beurlaubungMoeglich (verhindertMonate : Nat) : Bool := decide (6 < verhindertMonate)

/-- § 10 Abs 3: Die Abberufung ist vorzunehmen, „wenn zwei Drittel der Wahlberechtigten dies schriftlich verlangen“. -/
def abberufungGeboten (verlangende wahlberechtigte : Nat) : Bool := decide (2 * wahlberechtigte ≤ 3 * verlangende)

/-- § 10 Abs 4: Spätester Tag der Neuwahl: „innerhalb eines Monats“ (Klemmregel). -/
def neuwahlSpaetestens (erledigung : Datum) : Datum := Datum.plusMonate erledigung 1

/-- Beispiel (beide Seiten der Grenzen, 30 Wahlberechtigte): 20 Anwesende genügen, 19 nicht (es sei denn, die halbe Stunde ist abgewartet); 20 Verlangende erzwingen die Abberufung, 19 nicht. -/
theorem wahl_quorum_grenzen :
    wahlMoeglich 30 20 false = true ∧ wahlMoeglich 30 19 false = false ∧ wahlMoeglich 30 19 true = true ∧
    abberufungGeboten 20 30 = true ∧ abberufungGeboten 19 30 = false := by
  decide

/-- Beispiel (Mehrheit): Bei 30 gültigen Stimmen sind 16 eine Mehrheit, 15 nicht. -/
theorem mehrheit_grenzen : gewaehlt 16 30 = true ∧ gewaehlt 15 30 = false := by decide

/-- Beispiel (Fristen, beide Seiten): Bei Wahl am 28. März 2026 ist die Einberufung am 14. März noch rechtzeitig, am 15. nicht; der Wahlvorschlag am 25. März noch, am 26. nicht. Beurlaubung bei sechs Monaten nicht, bei sieben ja;
    Neuwahl bei Erledigung am 31. Jänner 2026 spätestens am 28. Februar 2026. -/
theorem fristen_beispiele :
    einberufungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 28⟩ = true ∧ einberufungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 28⟩ = false ∧
    wahlvorschlagRechtzeitig ⟨2026, 3, 25⟩ ⟨2026, 3, 28⟩ = true ∧ wahlvorschlagRechtzeitig ⟨2026, 3, 26⟩ ⟨2026, 3, 28⟩ = false ∧
    beurlaubungMoeglich 6 = false ∧ beurlaubungMoeglich 7 = true ∧ neuwahlSpaetestens ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ := by
  unfold einberufungRechtzeitig wahlvorschlagRechtzeitig neuwahlSpaetestens
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.SbgFwG.Mitglieder

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sicherheitstechnische und arbeitsmedizinische Zentren (§§ 75, 80, 89 bis 91 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 75 (`NOR40145555`), § 80 (`NOR40145556`), § 84 (`NOR40144434`), § 89 (`NOR40210310`), § 90 (`NOR40144404`), § 91 (`NOR40210311`).
Dazu aus der Verordnung über sicherheitstechnische Zentren (BGBl. II Nr. 450/1998): § 1 (`NOR40153543`), § 2 (`NOR12115248`), § 3 (`NOR12115250`). Aus der Verordnung über arbeitsmedizinische Zentren (BGBl. Nr. 441/1996): § 1 (`NOR40244751`), § 2 (`NOR40244752`), § 3 (`NOR12115235`).

* **Was ein Zentrum braucht:** eine hauptberufliche Leitung mit der richtigen Ausbildung, weitere Fachkräfte, Personal und Geräte. Zusammen müssen die Fachkräfte regelmäßig mindestens 70 Stunden in der Woche betreuen können. Wer weniger als acht Stunden in der Woche dort arbeitet, zählt nicht mit.
* **Personal:** Die Leitung arbeitet mindestens 20 Stunden in der Woche. Dazu kommen Fachpersonal und Hilfspersonal mit je mindestens 38 Stunden, beim Fachpersonal mindestens halb so viel wie bei den Fachkräften.
* **Melden statt bewilligen:** Das Zentrum meldet sich spätestens vier Wochen vor dem Start beim Ministerium. Das Arbeitsinspektorat prüft dann.
* **Liste im Internet:** Das Ministerium veröffentlicht jährlich eine Liste der geprüften Zentren. Nach einer rechtskräftigen Strafe wegen fehlender Voraussetzungen wird ein Zentrum gestrichen.
* **Seit wann:** §§ 75, 80 und 84 gelten in dieser Fassung seit 1. Jänner 2013, §§ 89 und 91 seit 1. Jänner 2020, § 90 seit 29. Dezember 2012. Aus den Verordnungen gilt § 1 über sicherheitstechnische Zentren seit 1. August 2013, §§ 2 und 3 seit 1. Jänner 1999, §§ 1 und 2 über arbeitsmedizinische Zentren seit 1. Juli 2022, § 3 seit 18. Dezember 1998. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §75`, `§80`, `§84` und `§89` bis `§91`. Der Treffer zu § 80 (VwGH 21. 4. 1998, 97/11/0382) betrifft die alte Bewilligung für Zentren, die Treffer zu § 84 stehen in `Praeventivpflichten`.

## Zweifel

* **Nur eine weitere Fachkraft:** Das Gesetz spricht von „weiteren“ Fachkräften in der Mehrzahl. Ob neben der Leitung eine genügt, wenn die 70 Stunden erreicht sind, ist `offen`. Beide Verordnungen helfen nicht weiter, auch sie sprechen von „weiteren“.
* **Änderungen und Ende:** Für diese Meldungen nennt das Gesetz keine Frist.

## Nicht modelliert

* @nicht-modelliert 10008910/p75/abs3/satz1: Prüfung durch das Arbeitsinspektorat nach der Meldung.
* @nicht-modelliert 10008910/p75/abs3/satz2: Aufforderung, Mängel vor dem Start zu beheben.
* @nicht-modelliert 10008910/p75/abs3/satz3: Strafanzeige durch das Arbeitsinspektorat.
* @nicht-modelliert 10008910/p75/abs3/satz4: Verweis auf das Arbeitsinspektionsgesetz.
* @nicht-modelliert 10008910/p75/abs3/satz5: Beteiligung der Interessenvertretungen.
* @nicht-modelliert 10008910/p75/abs3/z1: Teilnahme an der Überprüfung.
* @nicht-modelliert 10008910/p75/abs3/z2: Kopie der Aufforderung.
* @nicht-modelliert 10008910/p75/abs3/z3: Mitteilung des Ergebnisses.
* @nicht-modelliert 10008910/p75/abs4/satz1: jährliche Liste im Internet.
* @nicht-modelliert 10008910/p75/abs4/satz2: Inhalt der Liste.
* @nicht-modelliert 10008910/p80/abs3: Prüfung durch das Arbeitsinspektorat, wie bei § 75.
* @nicht-modelliert 10008910/p80/abs4/satz1: jährliche Liste im Internet.
* @nicht-modelliert 10008910/p80/abs4/satz2: Inhalt der Liste.
* @nicht-modelliert 10008910/p89: Zentren der Unfallversicherungsträger durch Verordnung.
* @nicht-modelliert 10008910/p90: Ermächtigungen für Verordnungen.
* @nicht-modelliert 10008910/p91: Arbeitnehmerschutzbeirat.
* @nicht-modelliert 10009106/p1/abs3: was zur sicherheitstechnischen Betreuung zählt.
* @nicht-modelliert 10009106/p2/abs1: Aufgabe des Fachpersonals.
* @nicht-modelliert 10009106/p2/abs2: nötige Fachgebiete (Maschinenbau oder Elektrotechnik, Chemie oder Biologie), hier in `personalReicht`.
* @nicht-modelliert 10009106/p2/abs3: Ausbildung des Fachpersonals.
* @nicht-modelliert 10009106/p2/abs4: Fachpersonal in Ausbildung.
* @nicht-modelliert 10009106/p3/abs1: geeignetes Hilfspersonal.
* @nicht-modelliert 10009106/p3/abs2: wer zum Hilfspersonal zählt.
* @nicht-modelliert 10009020/p1/abs3: was zur arbeitsmedizinischen Betreuung zählt.
* @nicht-modelliert 10009020/p2/abs1: Aufgabe des Fachpersonals.
* @nicht-modelliert 10009020/p2/abs2: wer als Fachpersonal gilt.
* @nicht-modelliert 10009020/p2/abs3: Ausbildung des Fachpersonals.
* @nicht-modelliert 10009020/p2/abs5: anzustrebende Mischung beim Fachpersonal.
* @nicht-modelliert 10009020/p3/abs1: geeignetes Hilfspersonal.
* @nicht-modelliert 10009020/p3/abs2: wer zum Hilfspersonal zählt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 75, 80, 84 Abs 4 ASchG: Voraussetzungen für Zentren, Meldung vor dem Start, Liste, Auskunft | `zentrum_70_stunden`, `zentrum_vier_wochen_vorher_melden`, `liste_nur_geprueft_und_ohne_strafe`

namespace AustrianLawLean.ASchG.Praeventivzentren

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Ein sicherheitstechnisches oder arbeitsmedizinisches Zentrum. Die Regeln in § 75 und § 80 sind gleich gebaut. -/
structure Zentrum where
  /-- Die Leitung hat die nötige Ausbildung und übt die Betreuung hauptberuflich aus. -/
  leitungAusgebildetHauptberuflich : Bool
  /-- Wochenstunden der Leitung für die Betreuung. -/
  leitungStunden : Nat
  /-- Regelmäßige Wochenstunden der weiteren Fachkräfte mit der nötigen Ausbildung. In arbeitsmedizinischen Zentren, die als Ausbildungsstätte anerkannt sind, können auch Ärztinnen und Ärzte in Facharztausbildung zählen, wenn sie den Lehrgang abgeschlossen haben. -/
  weitereStunden : List Nat
  /-- Wochenstunden des geeigneten Fachpersonals. -/
  fachpersonalStunden : Nat
  /-- Wochenstunden des Hilfspersonals, etwa im Sekretariat. -/
  hilfspersonalStunden : Nat
  /-- Das Personal reicht auch sonst für die Unterstützung der Fachkräfte. -/
  personalReicht : Bool
  /-- Einrichtungen, Geräte und Mittel sind da. -/
  ausstattung : Bool
  deriving DecidableEq, Repr

/-- § 75 Abs 1 Z 2 und § 80 Abs 1 Z 2: anrechenbare Wochenstunden. Wer regelmäßig weniger als acht Stunden beschäftigt ist, zählt nicht. -/
def wochenstunden (z : Zentrum) : Nat := ((z.leitungStunden :: z.weitereStunden).filter (8 ≤ ·)).sum

/-- § 2 Abs 5 und § 3 Abs 3 der Verordnung über sicherheitstechnische Zentren, § 2 Abs 4 und § 3 Abs 3 der Verordnung über arbeitsmedizinische Zentren: Ist genug Personal da? Das Fachpersonal braucht mindestens die Hälfte der Arbeitszeit aller Fachkräfte, jedenfalls 38 Stunden. Beim sicherheitstechnischen Zentrum muss es außerdem bestimmte Fachgebiete abdecken. Das gehört hier zu `personalReicht`.
    * @key 10009106/p2/abs5
    * @key 10009106/p3/abs3
    * @key 10009020/p2/abs4
    * @key 10009020/p3/abs3 -/
def genugPersonal (z : Zentrum) : Bool :=
  z.personalReicht && 38 ≤ z.fachpersonalStunden && (z.leitungStunden :: z.weitereStunden).sum ≤ 2 * z.fachpersonalStunden && 38 ≤ z.hilfspersonalStunden

/-- § 75 Abs 1 und § 80 Abs 1, jeweils mit § 1 der Verordnung: Erfüllt das Zentrum die Voraussetzungen?
    * @key 10008910/p75/abs1
    * @key 10008910/p80/abs1
    * @key 10009106/p1/abs1
    * @key 10009106/p1/abs2
    * @key 10009020/p1/abs1
    * @key 10009020/p1/abs2
    * @key 10009020/p1/abs2a -/
def voraussetzungen (z : Zentrum) : Wertung :=
  let weitere : Wertung := match z.weitereStunden with
    | [] => .nein
    | [_] => .offen
    | _ => .ja
  und (ofBool (z.leitungAusgebildetHauptberuflich && 20 ≤ z.leitungStunden && 70 ≤ wochenstunden z && genugPersonal z && z.ausstattung)) weitere

/-- § 75 Abs 2 Z 1 und § 80 Abs 2 Z 1: letzter Tag, um den Start dem Ministerium zu melden.
    * @key 10008910/p75/abs2/z1
    * @key 10008910/p80/abs2/z1 -/
def startMeldenBis (start : Datum) : Datum := Datum.ofTag (start.toTag - 28)

/-- Was sich nach dem Start ereignet. -/
inductive Ereignis where
  /-- Zeitpunkt, Bezeichnung, Leitung, Anschrift oder Telefonnummer ändern sich. -/
  | angabenGeaendert
  | taetigkeitBeendet
  /-- Etwas anderes, etwa ein neuer Kunde. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 75 Abs 2 Z 2 und 3, § 80 Abs 2 Z 2 und 3: Muss das Zentrum das dem Ministerium melden?
    * @key 10008910/p75/abs2/satz1
    * @key 10008910/p75/abs2/z2
    * @key 10008910/p75/abs2/z3
    * @key 10008910/p80/abs2/satz1
    * @key 10008910/p80/abs2/z2
    * @key 10008910/p80/abs2/z3 -/
def melden : Ereignis → Bool
  | .angabenGeaendert | .taetigkeitBeendet => true
  | .anderes => false

/-- § 75 Abs 4 und § 80 Abs 4: Gehört das Zentrum auf die Liste im Internet? `geprueft`: Die Prüfung hat ergeben, dass es die Voraussetzungen erfüllt. `bestraft`: rechtskräftige Strafe nach § 130 Abs 6 Z 1 oder 2.
    * @key 10008910/p75/abs4/satz3
    * @key 10008910/p75/abs4/satz4
    * @key 10008910/p80/abs4/satz3
    * @key 10008910/p80/abs4/satz4 -/
def aufListe (geprueft bestraft : Bool) : Bool := geprueft && !bestraft

/-- Was das Arbeitsinspektorat vom Zentrum wissen will. -/
inductive Frage where
  | werDortArbeitet
  | welcheBetriebeBetreutWerden
  | geleistetePraeventionszeit
  /-- Etwas anderes, zum Beispiel die Preise. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 84 Abs 4: Muss das Zentrum dem Arbeitsinspektorat auf Verlangen diese Auskunft geben? Für andere Fragen sagt der Absatz nichts.
    * @key 10008910/p84/abs4 -/
def auskunft : Frage → Wertung
  | .werDortArbeitet | .welcheBetriebeBetreutWerden | .geleistetePraeventionszeit => .ja
  | .anderes => .offen

/-- **70 Stunden in der Woche:** Leitung mit 38 Stunden und zwei Fachkräfte mit je 16 genügen. Eine Kraft mit sieben Stunden zählt nicht mit. -/
theorem zentrum_70_stunden :
    voraussetzungen ⟨true, 38, [16, 16], 38, 38, true, true⟩ = .ja ∧ voraussetzungen ⟨true, 38, [16, 15], 38, 38, true, true⟩ = .nein ∧ voraussetzungen ⟨true, 38, [25, 7], 38, 38, true, true⟩ = .nein ∧ voraussetzungen ⟨true, 38, [24, 8], 38, 38, true, true⟩ = .ja ∧
    voraussetzungen ⟨true, 38, [32], 38, 38, true, true⟩ = .offen ∧ voraussetzungen ⟨true, 70, [], 38, 38, true, true⟩ = .nein := by decide

/-- **Leitung, Personal, Geräte:** Fehlt eines davon, darf das Zentrum nicht betrieben werden. -/
theorem zentrum_ohne_ausstattung_unzulaessig :
    voraussetzungen ⟨false, 38, [16, 16], 38, 38, true, true⟩ = .nein ∧ voraussetzungen ⟨true, 38, [16, 16], 38, 38, false, true⟩ = .nein ∧ voraussetzungen ⟨true, 38, [16, 16], 38, 38, true, false⟩ = .nein := by decide

/-- **Leitung in Teilzeit:** Zwanzig Stunden in der Woche sind das Minimum. -/
theorem zentrum_leitung_mindestens_20_stunden :
    voraussetzungen ⟨true, 20, [30, 20], 38, 38, true, true⟩ = .ja ∧ voraussetzungen ⟨true, 19, [31, 20], 38, 38, true, true⟩ = .nein := by decide

/-- **Personal:** Je 38 Stunden Fachpersonal und Hilfspersonal sind das Minimum. Arbeiten die Fachkräfte zusammen 100 Stunden, braucht es 50 Stunden Fachpersonal. -/
theorem zentrum_braucht_personal :
    voraussetzungen ⟨true, 38, [16, 16], 37, 38, true, true⟩ = .nein ∧ voraussetzungen ⟨true, 38, [16, 16], 38, 37, true, true⟩ = .nein ∧
    voraussetzungen ⟨true, 40, [30, 30], 50, 38, true, true⟩ = .ja ∧ voraussetzungen ⟨true, 40, [30, 30], 49, 38, true, true⟩ = .nein := by decide

/-- **Start melden:** Wer am 1. April 2027 beginnt, muss das bis 4. März melden. Auch Änderungen und das Ende sind zu melden. -/
theorem zentrum_vier_wochen_vorher_melden :
    startMeldenBis ⟨2027, 4, 1⟩ = ⟨2027, 3, 4⟩ ∧ melden .angabenGeaendert = true ∧ melden .taetigkeitBeendet = true ∧ melden .anderes = false := by decide +kernel

/-- **Liste:** Darauf stehen nur geprüfte Zentren. Nach einer rechtskräftigen Strafe wegen fehlender Voraussetzungen wird das Zentrum gestrichen. -/
theorem liste_nur_geprueft_und_ohne_strafe : aufListe true false = true ∧ aufListe true true = false ∧ aufListe false false = false := by decide

/-- **Auskunft:** Wer dort arbeitet, welche Betriebe betreut werden und wie viele Stunden, muss das Zentrum dem Arbeitsinspektorat sagen. -/
theorem zentrum_gibt_auskunft : [Frage.werDortArbeitet, .welcheBetriebeBetreutWerden, .geleistetePraeventionszeit].all (fun f => auskunft f == .ja) = true ∧ auskunft .anderes = .offen := by decide

end AustrianLawLean.ASchG.Praeventivzentren

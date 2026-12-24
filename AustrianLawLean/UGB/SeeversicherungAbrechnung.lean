import AustrianLawLean.UGB.SeeversicherungEntschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Seeversicherung: Grenze der Zahlung, Franchise, Befreiung durch Zahlung (§§ 840 bis 847 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 840 (`NOR12022377`), § 841 (`NOR12022378`), § 842 (`NOR12022379`), § 843 (`NOR12022380`), § 844 (`NOR12022381`), § 845 (`NOR12022382`), § 846 (`NOR12022383`), § 847 (`NOR12022384`).

Weiter zitiert (nicht Gegenstand dieses Moduls), in den geltenden Fassungen: § 757, § 834 (`NOR12022371`). Zum Fristende: ABGB § 902 (`NOR12018626`), § 903 (`NOR12018627`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt, Siebenter Titel. Laut RIS in Kraft seit 1. März 1939 (je eine Fassung). **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Reihenfolge der Abrechnung.** Zuerst gilt die Franchise des § 845 (bzw. § 847): Die besondere Haverei einer Reise (ohne die Feststellungskosten) zählt erst über der Schwelle, dann ganz. Dann gilt die Unterversicherung: beim Schaden § 792, bei Beiträgen, Aufopferungen und Kosten § 843, der die Kosten ausdrücklich mitnennt. Zuletzt die Versicherungssumme: § 840 Abs 1 begrenzt Schaden, Beiträge und Aufopferungen (§ 834 Z 1 und 2); die Kosten nach § 834 Z 3 und 4 sind nach § 840 Abs 2 darüber hinaus ‚vollständig‘ zu ersetzen, also ohne diesen Deckel, aber nach dem Verhältnis des § 843. Alle Verhältnisrechnungen laufen über `SeeversicherungEntschaedigung.entschaedigung`; wo nicht glatt geteilt wird, entsteht eine Spanne, weil die Rundung nicht geregelt ist.

**Lesarten.**
* Die besonderen Havereien einer Reise werden zusammengezählt (§ 845 Abs 1 spricht in der Mehrzahl), verschiedene Reisen nie (Abs 2; Reise nach § 757).
* § 842: Der dritte Tag nach dem Tag der vollständigen Anzeige ist der letzte Tag der Frist; fällt er auf einen Samstag, Sonn- oder Feiertag, verschiebt er sich (Erklärung bis zu einem Tag, `Fristende.Regel.zivilrecht`).

Zitate:
* **§ 840 UGB:**
  * § 840 Abs 1: „Der Versicherer haftet für den Schaden nur bis zur Höhe der Versicherungssumme.“
  * § 840 Abs 2: „Er hat jedoch die im § 834, Nr. 3, 4, erwähnten Kosten vollständig zu erstatten, wenngleich die hiernach im ganzen zu zahlende Vergütung die Versicherungssumme übersteigt.“
  * § 840 Abs 3: „Sind infolge eines Unfalls solche Kosten bereits aufgewendet, zum Beispiel Loskaufs- oder Reklamekosten verausgabt, oder sind zur Wiederherstellung oder Ausbesserung der durch den Unfall beschädigten Sache bereits Verwendungen geschehen, zum Beispiel zu einem solchen Zwecke Havereigelder verausgabt, oder sind von dem Versicherten Beiträge zur großen Haverei bereits entrichtet oder ist eine persönliche Verpflichtung des Versicherten zur Entrichtung solcher Beiträge bereits entstanden und ereignet sich später ein neuer Unfall, so haftet der Versicherer für den durch den späteren Unfall entstehenden Schaden bis zur Höhe der ganzen Versicherungssumme ohne Rücksicht auf die ihm zur Last fallenden früheren Aufwendungen und Beiträge.“
* **§ 841 UGB:**
  * § 841 Abs 1: „Der Versicherer ist nach dem Eintritt eines Unfalls berechtigt, sich durch Zahlung der vollen Versicherungssumme von allen weiteren Verbindlichkeiten aus dem Versicherungsvertrage zu befreien, insbesondere von der Verpflichtung, die Kosten zu erstatten, welche zur Rettung, Erhaltung und Wiederherstellung der versicherten Sachen erforderlich sind.“
  * § 841 Abs 2: „War zur Zeit des Eintritt des Unfalls ein Teil der versicherten Sachen der vom Versicherer zu tragenden Gefahr bereits entzogen, so hat der Versicherer, welcher von dem Rechte des Abs. 1 Gebrauch macht, den auf jenen Teil fallenden Teil der Versicherungssumme nicht zu entrichten.“
  * § 841 Abs 3: „Der Versicherer erlangt durch Zahlung der Versicherungssumme keinen Anspruch auf die versicherten Sachen.“
  * § 841 Abs 4: „Ungeachtet der Zahlung der Versicherungssumme bleibt der Versicherer zum Ersatze derjenigen Kosten verpflichtet, welche auf die Rettung, Erhaltung oder Wiederherstellung der versicherten Sachen verwendet worden sind, bevor seine Erklärung, von dem Rechte Gebrauch zu machen, dem Versicherten zugegangen ist.“
* **§ 842 UGB:**
  * § 842: „Der Versicherer muß seinen Entschluß, von dem im § 841 bezeichneten Rechte Gebrauch zu machen, bei Verlust dieses Rechtes dem Versicherten spätestens am dritten Tage nach dem Ablaufe desjenigen Tages erklären, an welchem ihm der Versicherte den Unfall unter Bezeichnung seiner Beschaffenheit und seiner unmittelbaren Folgen angezeigt und alle sonstigen auf den Unfall sich beziehenden Umstände mitgeteilt hat, soweit die letzteren dem Versicherten bekannt sind.“
* **§ 843 UGB:**
  * § 843: „Ist nicht zum vollen Werte versichert, so haftet der Versicherer für die im § 834 erwähnten Beiträge, Aufopferungen und Kosten nur nach dem Verhältnisse der Versicherungssumme zum Versicherungswerte.“
* **§ 844 UGB:**
  * § 844: „Die Verpflichtung des Versicherers, einen Schaden zu ersetzen, wird dadurch nicht wieder aufgehoben oder geändert, daß später infolge einer Gefahr, die der Versicherer nicht zu tragen hat, ein neuer Schaden und selbst ein Totalverlust eintritt.“
* **§ 845 UGB:**
  * § 845 Abs 1: „Besondere Havereien hat der Versicherer nicht zu ersetzen, wenn sie ohne die Kosten der Ermittelung und Feststellung des Schadens (§ 834, Nr. 4) drei Prozent des Versicherungswerts nicht übersteigen; betragen sie mehr als drei Prozent, so sind sie ohne Abzug der drei Prozent zu vergüten.“
  * § 845 Abs 2 Satz 1: „Ist das Schiff auf Zeit oder auf mehrere Reisen versichert, so sind die drei Prozent für jede einzelne Reise zu berechnen.“
  * § 845 Abs 2 Satz 2: „Der Begriff der Reise bestimmt sich nach § 757.“
* **§ 846 UGB:**
  * § 846 Satz 1: „Die im § 834 unter Nr. 1 bis 3 erwähnten Beiträge, Aufopferungen und Kosten muß der Versicherer ersetzen, auch wenn sie drei Prozent des Versicherungswerts nicht erreichen.“
  * § 846 Satz 2: „Sie kommen jedoch bei der Ermittelung der im § 845 bezeichneten drei Prozent nicht in Berechnung.“
* **§ 847 UGB:**
  * § 847: „Ist vereinbart, daß der Versicherer von bestimmten Prozenten frei sein soll, so kommen die Vorschriften der §§ 845, 846 mit der Maßgabe zur Anwendung, daß an die Stelle der dort erwähnten drei Prozent die im Vertrag angegebene Anzahl von Prozenten tritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): Justiz-Rechtssätze je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen 815 bis 849; Treffer nur zu ‚HGB §821‘ (zwei Rechtssätze aus 7Ob16/91). Wortsuchen in Rechtssätzen und Entscheidungstexten von Justiz, VwGH und VfGH: ‚Seeversicherung‘ (Justiz 0 Rechtssätze, 2 Entscheidungstexte: 6Ob590/88 und 1Ob517/52), ‚Transportversicherung Seegefahr‘ (1 Entscheidungstext, 7Ob116/17k), ‚Dispache‘ (1 Entscheidungstext, 7Ob42/88), ‚Kriegsklausel‘ (3 Justiz-Rechtssätze, 2 Entscheidungstexte); ‚große Haverei‘, ‚besondere Haverei‘, ‚Haverei UND Versicherer‘, ‚Franchise UND Seeversicherung‘, ‚Abandon UND Versicherung‘, ‚Kriegsmolest‘, ‚frei von Kriegsmolest‘ und ‚nur für Seegefahr‘: keine Treffer. VwGH und VfGH zu keinem dieser Suchworte.

Zu den Paragraphen dieses Moduls ergab sich nichts Einschlägiges.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 840 Abs 3 nennt Aufwendungen und Beiträge, aber keinen früher bezahlten Schadenersatz; ob dieser die Summe für einen neuen Unfall mindert, sagt der Text nicht.
* § 844 spricht nur von einer Gefahr, die der Versicherer nicht trägt; bei einer getragenen Gefahr sagt er nichts.

## Befunde

* **Befund:** Gezahlt wird bis zur Versicherungssumme; Rettungs- und Feststellungskosten kommen obendrauf (`grenze_840`, `kosten_ohne_deckel_840`).
* **Befund:** Ist zu niedrig versichert, gibt es auch bei Beiträgen, Aufopferungen und Kosten nur den Anteil (`unterversicherung_843`).
* **Befund:** Kleine Schäden am Schiff oder an den Gütern zahlt der Versicherer nicht: bis drei Prozent des Werts nichts, darüber alles; bei mehreren Reisen je Reise gerechnet. Havereibeiträge und Rettungskosten zählen dafür nicht (`franchise_845`, `immer_846`).
* **Befund:** Nach einem Unfall kann der Versicherer die ganze Summe zahlen und sich damit von allem Weiteren befreien; er muss das binnen drei Tagen nach der vollständigen Meldung erklären (`befreiung_841`, `frist_842`).

## Nicht modelliert

* Ob Kosten notwendig oder zweckmäßig waren (§ 834; SeeversicherungHavereiLast) und welche Beiträge die Dispache ergibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 840 bis 847 UGB (Seeversicherung: Grenze der Zahlung, Unterversicherung, Franchise, Befreiung durch Zahlung) | `grenze_840`, `unterversicherung_843`, `franchise_845`, `befreiung_841`, `frist_842`

namespace AustrianLawLean.UGB.SeeversicherungAbrechnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.UGB.SeeversicherungEntschaedigung (entschaedigung wirksameSumme Spanne)

/-! ## Franchise (§§ 845 bis 847) -/

/-- § 847: die an die Stelle von drei tretende Prozentzahl des Vertrags, ohne Abrede drei.

@key 10001702/p847/t1 -/
def franchiseProzent (vereinbart : Option Nat) : Nat := vereinbart.getD 3

/-- § 845 Abs 1: Übersteigen die besonderen Havereien (ohne Feststellungskosten) den Prozentsatz des Versicherungswerts? Genau der Prozentsatz reicht nicht.

@key 10001702/p845/abs1 -/
def ueberschreitetFranchise (vereinbart : Option Nat) (wertCent havereiCent : Nat) : Bool :=
  decide (franchiseProzent vereinbart * wertCent < 100 * havereiCent)

/-- § 845 Abs 1: was von den besonderen Havereien einer Reise zu ersetzen ist: nichts oder alles (ohne Abzug). -/
def haverieNachFranchiseCent (vereinbart : Option Nat) (wertCent havereiCent : Nat) : Nat :=
  if ueberschreitetFranchise vereinbart wertCent havereiCent then havereiCent else 0

/-- § 845 Abs 2: Bei Versicherung auf Zeit oder auf mehrere Reisen wird für jede Reise (§ 757) gesondert gerechnet.

@key 10001702/p845/abs2/satz1
@key 10001702/p845/abs2/satz2 -/
def haverieReisenCent (vereinbart : Option Nat) (wertCent : Nat) (jeReiseCent : List Nat) : Nat :=
  (jeReiseCent.map (haverieNachFranchiseCent vereinbart wertCent)).sum

/-! ## Unterversicherung der Beiträge und Kosten (§ 843) -/

/-- § 843: Beiträge, Aufopferungen und Kosten des § 834 nur nach dem Verhältnis der Summe zum Wert, auch wenn sie den Wert übersteigen (die Rechnung des § 792, auf ein Vielfaches des Werts gestreckt).

@key 10001702/p843/t1 -/
def anteil843 (summeCent wertCent betragCent : Nat) : Spanne :=
  entschaedigung (summeCent * (betragCent / wertCent + 1)) (wertCent * (betragCent / wertCent + 1)) betragCent

/-! ## Die Abrechnung (§§ 840, 843, 845, 846) -/

/-- Die Posten einer Abrechnung in Cent. -/
structure Posten where
  /-- Besondere Havereien dieser Reise, ohne Feststellungskosten. -/
  besondereHavereiCent : Nat
  /-- § 834 Z 1 und 2: Beiträge zur großen Haverei und Aufopferungen. -/
  beitraegeUndAufopferungenCent : Nat
  /-- § 834 Z 3: Rettungs- und Abwendungskosten. -/
  rettungskostenCent : Nat
  /-- § 834 Z 4: Kosten der Ermittlung und Feststellung. -/
  ermittlungskostenCent : Nat
  deriving DecidableEq, Repr

/-- Der Teil, den der Deckel trifft: Havarieschaden nach der Franchise mit § 792 und die Beiträge nach § 843; untere und obere Grenze. -/
def schadenTeil (summeCent wertCent : Nat) (vereinbart : Option Nat) (p : Posten) : Spanne :=
  let h := entschaedigung summeCent wertCent (haverieNachFranchiseCent vereinbart wertCent p.besondereHavereiCent)
  let b := anteil843 summeCent wertCent p.beitraegeUndAufopferungenCent
  ⟨h.untereCent + b.untereCent, h.obereCent + b.obereCent⟩

/-- Die Kosten nach § 834 Z 3 und 4: nach § 843 anteilig, ohne Deckel (§ 840 Abs 2). `traegtSchaden`: es fällt dem Versicherer überhaupt ein Schaden, Beitrag oder Rettungsaufwand zur Last; sonst ist offen, ob die Feststellungskosten (‚des dem Versicherer zur Last fallenden Schadens‘, § 834 Z 4) zu ersetzen sind (Spanne ab null). -/
def kostenTeil (summeCent wertCent : Nat) (traegtSchaden : Bool) (p : Posten) : Spanne :=
  let r := anteil843 summeCent wertCent p.rettungskostenCent
  let e := anteil843 summeCent wertCent p.ermittlungskostenCent
  ⟨r.untereCent + (if traegtSchaden then e.untereCent else 0), r.obereCent + e.obereCent⟩

/-- **Die Abrechnung:** Schaden und Beiträge bis zur wirksamen Versicherungssumme (§ 840 Abs 1), Kosten nach § 834 Z 3 und 4 zusätzlich (Abs 2); die Franchise trifft nur die besondere Haverei (§ 846: Beiträge, Aufopferungen und Kosten nach Z 1 bis 3 auch unterhalb; sie zählen nicht mit).

@key 10001702/p840/abs1
@key 10001702/p840/abs2
@key 10001702/p846/t1/satz1
@key 10001702/p846/t1/satz2 -/
def abrechnung (summeCent wertCent : Nat) (vereinbart : Option Nat) (p : Posten) : Spanne :=
  let d := schadenTeil summeCent wertCent vereinbart p
  let k := kostenTeil summeCent wertCent (decide (0 < d.obereCent) || decide (0 < p.rettungskostenCent)) p
  let s := wirksameSumme summeCent wertCent
  ⟨min d.untereCent s + k.untereCent, min d.obereCent s + k.obereCent⟩

/-- § 840 Abs 3: Bis wohin haftet der Versicherer für den Schaden eines späteren Unfalls, wenn zu dem früheren bereits Aufwendungen geschehen oder Beiträge entrichtet oder geschuldet sind? Bis zur ganzen Versicherungssumme, ohne Rücksicht darauf; ein früher bezahlter Schadenersatz ist dort nicht genannt: offen.

@key 10001702/p840/abs3 -/
def obergrenzeSpaeterUnfall840 (summeCent _fruehereAufwendungenUndBeitraegeCent fruehererErsatzCent : Nat) : Option Nat :=
  if fruehererErsatzCent = 0 then some summeCent else none

/-- Eine spätere Gefahr (§ 844). -/
inductive SpaetereGefahr where
  | nichtGetragen
  | getragen
  deriving DecidableEq, Repr

/-- § 844: Ein späterer Schaden aus nicht getragener Gefahr, selbst ein Totalverlust, lässt die Ersatzpflicht unberührt; bei getragener Gefahr sagt der Paragraph nichts.

@key 10001702/p844/t1 -/
def ersatzNachSpaeterem844 (ersatzCent : Nat) : SpaetereGefahr → Option Nat
  | .nichtGetragen => some ersatzCent
  | .getragen => none

/-! ## Befreiung durch Zahlung der Summe (§§ 841, 842) -/

/-- § 842: Letzter Tag, an dem der Versicherer seinen Entschluss erklären kann: der dritte Tag nach dem Tag der vollständigen Anzeige; an einem freien Tag verschoben. ‚none‘: vor 2000 (keine Tageszählung).

@key 10001702/p842/t1 -/
def fristende842 (karfreitag : Wertung) (vollstaendigeAnzeige : Datum) : Option Ende :=
  if decide (2000 ≤ vollstaendigeAnzeige.jahr) then some (Regel.zivilrecht.ende (argKalender karfreitag) (vollstaendigeAnzeige.toTag + 3))
  else none

/-- § 842: Ist die Erklärung vom `zugang` rechtzeitig? Solange die vollständige Anzeige (Art, unmittelbare Folgen, sonstige bekannte Umstände) fehlt, läuft die Frist nicht. -/
def erklaerungRechtzeitig842 (karfreitag : Wertung) (vollstaendigeAnzeige : Option Datum) (zugang : Datum) : Option Wertung :=
  match vollstaendigeAnzeige with
  | none => some .ja
  | some a => (fristende842 karfreitag a).map fun e => e.rechtzeitig zugang.toTag

/-- § 841 Abs 2: Was der Versicherer zahlen muss: die volle Summe weniger den Teil, der auf die schon aus der Gefahr entzogenen Sachen fällt (nach dem Verhältnis ihres Werts). Untere und obere Grenze wegen der Rundung. -/
def zahlbetrag841 (summeCent wertCent entzogenerWertCent : Nat) : Spanne :=
  let t := entschaedigung summeCent wertCent entzogenerWertCent
  let s := wirksameSumme summeCent wertCent
  ⟨s - t.obereCent, s - t.untereCent⟩

/-- § 841 Abs 1, 2 mit § 842: Befreit die Zahlung von allen weiteren Verbindlichkeiten? Nur die Zahlung der vollen (um den entzogenen Teil gekürzten) Summe nach rechtzeitiger Erklärung.

@key 10001702/p841/abs1
@key 10001702/p841/abs2 -/
def befreit841 (nachUnfall : Bool) (rechtzeitig : Wertung) (summeCent wertCent entzogenerWertCent gezahltCent : Nat) : Wertung :=
  if !nachUnfall then .nein else
  let z := zahlbetrag841 summeCent wertCent entzogenerWertCent
  let voll : Wertung := if z.obereCent ≤ gezahltCent then .ja else if gezahltCent < z.untereCent then .nein else .offen
  Wertung.und rechtzeitig voll

/-- § 841 Abs 3: Die Zahlung gibt keinen Anspruch auf die versicherten Sachen.

@key 10001702/p841/abs3 -/
def anspruchAufSachen841 (befreit : Wertung) : Wertung := if befreit = .ja then .nein else .offen

/-- § 841 Abs 4: Trotz Zahlung sind die Kosten zu ersetzen, die vor Zugang der Erklärung für Rettung, Erhaltung oder Wiederherstellung verwendet wurden (Zeitpunkt, Cent).

@key 10001702/p841/abs4 -/
def kostenVorZugang841Cent (zugang : Nat) (kosten : List (Nat × Nat)) : Nat :=
  (kosten.filterMap fun k => if k.1 < zugang then some k.2 else none).sum

/-! ## Sätze -/

/-- **Befund (§ 845 Abs 1):** Genau drei Prozent nicht, ein Cent darüber ganz; die Kosten der Feststellung zählen nicht (sie stehen nicht in der Haverei). -/
theorem franchise_845 :
    haverieNachFranchiseCent none 100000 3000 = 0 ∧ haverieNachFranchiseCent none 100000 3001 = 3001 ∧
      haverieNachFranchiseCent none 100000 2999 = 0 ∧ haverieNachFranchiseCent (some 5) 100000 5000 = 0 ∧
      haverieNachFranchiseCent (some 5) 100000 5001 = 5001 ∧ haverieNachFranchiseCent (some 0) 100000 1 = 1 ∧
      haverieReisenCent none 100000 [2000, 2000] = 0 ∧ haverieReisenCent none 100000 [2000, 4000] = 4000 := by decide

/-- **Befund (§ 845 Abs 1):** Nichts oder alles. -/
theorem nichts_oder_alles_845 (v : Option Nat) (w h : Nat) :
    haverieNachFranchiseCent v w h = 0 ∨ haverieNachFranchiseCent v w h = h := by
  unfold haverieNachFranchiseCent; split <;> simp

/-- **Befund (§ 843):** Anteil auch über dem Wert. -/
theorem anteil_843 :
    anteil843 8000 10000 5000 = ⟨4000, 4000⟩ ∧ anteil843 10000 10000 5000 = ⟨5000, 5000⟩ ∧
      anteil843 5000 10000 30000 = ⟨15000, 15000⟩ ∧ anteil843 2 3 1 = ⟨0, 1⟩ ∧ anteil843 12000 10000 5000 = ⟨5000, 5000⟩ := by decide

/-- **Befund (§ 843):** Bei Versicherung zum vollen Wert bleibt jeder Betrag ungekürzt. -/
theorem voll_versichert_843 (w k : Nat) (hw : 0 < w) : anteil843 w w k = ⟨k, k⟩ := by
  unfold anteil843 entschaedigung wirksameSumme
  have hn : 0 < k / w + 1 := Nat.succ_pos _
  have hm : 0 < w * (k / w + 1) := Nat.mul_pos hw hn
  have hk : k ≤ w * (k / w + 1) := by
    have h1 := Nat.mod_add_div k w
    have h2 := Nat.mod_lt k hw
    rw [Nat.mul_succ]
    omega
  simp only [Nat.min_self, Nat.min_eq_left hk, Spanne.mk.injEq]
  refine ⟨Nat.mul_div_cancel k hm, ?_⟩
  rw [Nat.add_sub_assoc hm, Nat.mul_comm k, Nat.mul_add_div hm, Nat.div_eq_of_lt (Nat.sub_lt hm Nat.one_pos)]
  rfl

/-- Muster: Schaden 4 000, Beiträge 2 000, Rettung 500, Feststellung 300, Wert 10 000. -/
def musterPosten : Posten := ⟨4000, 2000, 500, 300⟩

/-- **Befund (§ 840 Abs 1, 2):** Voll versichert, Summe 5 000: Schaden und Beiträge (6 000) nur bis 5 000, die Kosten 800 dazu. -/
theorem grenze_840 :
    abrechnung 10000 10000 none musterPosten = ⟨6800, 6800⟩ ∧ abrechnung 5000 5000 none musterPosten = ⟨5800, 5800⟩ ∧
      abrechnung 5000 10000 none musterPosten = ⟨3400, 3400⟩ ∧ abrechnung 0 10000 none musterPosten = ⟨0, 0⟩ := by decide

/-- **Befund (§ 840 Abs 1, 2):** Allgemein: nie mehr als die Summe plus die anteiligen Kosten. -/
theorem hoechstens_summe_plus_kosten_840 (s w : Nat) (v : Option Nat) (p : Posten) :
    (abrechnung s w v p).obereCent ≤ s + (kostenTeil s w true p).obereCent := by
  have h : wirksameSumme s w ≤ s := Nat.min_le_left _ _
  have : (abrechnung s w v p).obereCent = min (schadenTeil s w v p).obereCent (wirksameSumme s w) + (kostenTeil s w true p).obereCent := rfl
  omega

/-- **Befund (§ 840 Abs 2):** Voll versichert kommen die Kosten ungekürzt über den Deckel hinaus. -/
theorem kosten_ohne_deckel_840 (w : Nat) (hw : 0 < w) (p : Posten) :
    kostenTeil w w true p = ⟨p.rettungskostenCent + p.ermittlungskostenCent, p.rettungskostenCent + p.ermittlungskostenCent⟩ := by
  simp [kostenTeil, voll_versichert_843 w _ hw]

/-- **Befund (§ 843, § 792):** Zur Hälfte versichert, wird jeder Posten halbiert. -/
theorem unterversicherung_843 :
    abrechnung 5000 10000 none ⟨4000, 0, 0, 0⟩ = ⟨2000, 2000⟩ ∧ abrechnung 5000 10000 none ⟨0, 2000, 0, 0⟩ = ⟨1000, 1000⟩ ∧
      abrechnung 5000 10000 none ⟨0, 0, 500, 0⟩ = ⟨250, 250⟩ ∧ abrechnung 5000 10000 none ⟨0, 0, 0, 300⟩ = ⟨0, 150⟩ ∧ abrechnung 5000 10000 none ⟨4000, 0, 0, 300⟩ = ⟨2150, 2150⟩ ∧
      abrechnung 5000 10000 none ⟨0, 0, 100, 300⟩ = ⟨200, 200⟩ := by decide

/-- **Befund (§ 846):** Beiträge und Kosten unter der Franchise werden ersetzt und heben eine zu kleine Haverei nicht über die Schwelle. -/
theorem immer_846 :
    abrechnung 100000 100000 none ⟨2000, 100, 0, 0⟩ = ⟨100, 100⟩ ∧ abrechnung 100000 100000 none ⟨2000, 5000, 1000, 1000⟩ = ⟨7000, 7000⟩ ∧
      abrechnung 10000 10000 none ⟨0, 1, 0, 300⟩ = ⟨301, 301⟩ ∧ abrechnung 10000 10000 none ⟨0, 0, 1, 300⟩ = ⟨301, 301⟩ := by decide

/-- **Befund (§ 846 Satz 2):** Beiträge und Kosten ändern die Franchiserechnung nicht. -/
theorem beitraege_zaehlen_nicht_846 (s w : Nat) (v : Option Nat) (h : Nat) (a b c : Nat) :
    (schadenTeil s w v ⟨h, a, b, c⟩).untereCent =
      (entschaedigung s w (haverieNachFranchiseCent v w h)).untereCent + (anteil843 s w a).untereCent := rfl

/-- **Befund (§ 840 Abs 3):** Die früheren Aufwendungen kürzen die Summe nicht. -/
theorem spaeterer_unfall_840 (s a : Nat) : obergrenzeSpaeterUnfall840 s a 0 = some s := rfl

theorem spaeter_beispiele_840 :
    obergrenzeSpaeterUnfall840 1000 800 0 = some 1000 ∧ obergrenzeSpaeterUnfall840 1000 800 1 = none ∧
      ersatzNachSpaeterem844 500 .nichtGetragen = some 500 ∧ ersatzNachSpaeterem844 500 .getragen = none := by decide

/-- **Befund (§ 842):** Anzeige am Mittwoch, 1. Juli 2026: Ende Montag, 6. Juli (der dritte Tag ist ein Samstag); ohne Anzeige läuft nichts. -/
theorem frist_842 :
    erklaerungRechtzeitig842 .nein (some ⟨2026, 7, 1⟩) ⟨2026, 7, 4⟩ = some .ja ∧
      erklaerungRechtzeitig842 .nein (some ⟨2026, 7, 1⟩) ⟨2026, 7, 6⟩ = some .ja ∧
      erklaerungRechtzeitig842 .nein (some ⟨2026, 7, 1⟩) ⟨2026, 7, 7⟩ = some .nein ∧
      erklaerungRechtzeitig842 .nein (some ⟨2026, 6, 8⟩) ⟨2026, 6, 11⟩ = some .ja ∧
      erklaerungRechtzeitig842 .nein (some ⟨2026, 6, 8⟩) ⟨2026, 6, 12⟩ = some .nein ∧
      erklaerungRechtzeitig842 .nein none ⟨2030, 1, 1⟩ = some .ja ∧
      erklaerungRechtzeitig842 .nein (some ⟨1999, 1, 1⟩) ⟨2026, 1, 1⟩ = none ∧
      erklaerungRechtzeitig842 .nein (some ⟨2000, 6, 1⟩) ⟨2000, 6, 2⟩ = some .ja := by decide

/-- **Befund (§ 841 Abs 1, 2):** Volle Summe, abzüglich des entzogenen Teils; zu wenig gezahlt befreit nicht. -/
theorem befreiung_841 :
    zahlbetrag841 10000 10000 0 = ⟨10000, 10000⟩ ∧ zahlbetrag841 8000 10000 5000 = ⟨4000, 4000⟩ ∧
      befreit841 true .ja 8000 10000 5000 4000 = .ja ∧ befreit841 true .ja 8000 10000 5000 3999 = .nein ∧
      befreit841 true .nein 8000 10000 0 8000 = .nein ∧ befreit841 true .offen 8000 10000 0 8000 = .offen ∧
      befreit841 false .ja 8000 10000 0 8000 = .nein ∧
      befreit841 true .ja 2 3 1 1 = .offen ∧ befreit841 true .ja 2 3 1 2 = .ja ∧ befreit841 true .ja 2 3 1 0 = .nein ∧
      anspruchAufSachen841 .ja = .nein ∧ anspruchAufSachen841 .offen = .offen := by decide

/-- **Befund (§ 841 Abs 4):** Nur was vor dem Zugang verwendet wurde. -/
theorem kosten_841 : kostenVorZugang841Cent 10 [(9, 100), (10, 200), (11, 400)] = 100 ∧ kostenVorZugang841Cent 10 [] = 0 := by decide

end AustrianLawLean.UGB.SeeversicherungAbrechnung

import AustrianLawLean.EStG.Jahresausgleich
import AustrianLawLean.Grundlagen.Fristende

/-!
# Jahresausgleich (§§ 72, 73, 74 EStG 1988): Allaussagen

Ergänzt `EStG.Jahresausgleich` um Sätze für **alle** Eingaben. Das Modul `EStG.Jahresausgleich` prüft die Zuständigkeit, die Kürzungen, die Gegenüberstellung
und die Fristen an einzelnen Fällen (und beweist nur `monatsteil_zwoelf` und `nicht_geregelt_unerreichbar` allgemein). Die Definitionen bleiben unverändert; dieses Modul fügt nur
Sätze und eine Lesart zur Fristverschiebung hinzu.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 72 (`NOR12051440`), § 73 (`NOR12052255`), § 74 (`NOR12050395`); Wortlaut dieser Bestimmungen im Kopf von
`EStG.Jahresausgleich`. Bundesabgabenordnung (BAO, Gesetzesnummer `10003940`): § 108 (`NOR12043881`).
Die Beträge des Textes stehen in Schilling; das Modell rechnet in ganzen Schilling.
**Bezugszeitraum:** Die RIS-Dokumente der §§ 72, 73 und 74 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen). Beispiele mit späteren Jahren (2026, 2027) sind reine Rechenbeispiele des Modells.

Zitat (nur für die Lesart zur Fristverschiebung):
* **§ 108 Abs 3 Satz 2 BAO:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage zu §§ 72 bis 74; die Abfrage steht im Kopf von `EStG.Jahresausgleich` (0 Treffer). Zu § 108 BAO wurden nur die ersten 10 VwGH-Treffer gesichtet (siehe unten). Keine Rechtsprechungssätze in diesem Modul.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (zu §§ 72 bis 74 keine Rechtsprechung gelesen).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 72 Abs 2 Schlussteil Satz 2: „bis zum Ende des zweitfolgenden Kalenderjahres“. Ob ein Fristende an einem Sonntag oder Feiertag auf den nächsten Werktag rückt
  (§ 108 Abs 3 BAO), sagt der Text nicht. `EStG.Jahresausgleich.antragRechtzeitig` rechnet ohne Verschiebung; `antragRechtzeitigW` führt beide Lesarten (Lesart, mit
  `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`): bis zum rechnerischen Ende `ja`, nach dem verschobenen `nein`, dazwischen `offen`.
  Das Beispiel ist das Jahr 2026: rechnerisches Ende am Sonntag, dem 31. Dezember 2028, verschoben auf Dienstag, den 2. Jänner 2029 (Neujahr ist ein Feiertag).
* § 72 Abs 2 Schlussteil Satz 2: Die Anwendbarkeit des § 108 Abs 3 BAO auf diese Frist ist nicht belegt (Rechtsprechung dazu nicht gefunden: die ersten 10 VwGH-Treffer zu BAO § 108 betreffen Abs 4). Gerechnet wird mit `fristendeAvg33` als Ersatz für die Regel der BAO, die im Wortlaut übereinstimmt (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember).
* § 73 Abs 3 Satz 4: Der Deckel gilt nur bei Bezügen nach § 72 Abs 3 Z 1 und 2. Bei einer Summe bis 120 000 S entfiele er, und die Vorschreibung wäre der volle Unterschied; das Modell gibt dort `0` (`vorschreibung_null_ohne_summenueberschuss`, Eigenschaft der Rechenform, nicht des Textes).
* § 72 Abs 3 Z 3 und 4 lesen wir als Alternativen zu Z 1 und 2 (`EStG.Jahresausgleich.amtswegig`); `amtswegig_ohne_summe` zeigt, dass die Summengrenze dann keine Rolle spielt.

## Befunde

Alle Aussagen gelten im Modell von `EStG.Jahresausgleich` (Eingaben als Tatsachen, Lohnsteuer nach Tarif als Eingabe).

* **Gegenüberstellung (`erstattung_gdw`, `keineDifferenz_gdw`, `vorschreibung_gdw`, `ausgleich_saldo`, `vorschreibung_hoechstens_unterschied`):** Erstattung genau dann, wenn
  die einbehaltene Lohnsteuer höher ist, und zwar in Höhe des Unterschieds; Vorschreibung genau dann, wenn sie niedriger ist, nie über dem Unterschied und bei zwei oder mehr
  Bezügen nie über dem 120 000 S übersteigenden Betrag. Ob die Nachforderung festgesetzt wird, ist eine eigene Frage: Bis 100 S unterbleibt die Festsetzung (§ 72 Abs 5, `festsetzungUnterbleibt`), die Sätze hier rechnen nur den Unterschied. Die Vorschreibung `0` kommt vor, wenn die Summe die Grenze nicht übersteigt (`vorschreibung_null_ohne_summenueberschuss`); das ist
  eine Folge der Rechenform (Abzug in `Nat`) und kein Text des Gesetzes.
* **Kürzungen (`kuerzungen_vollstaendig`, `unterschiedsbetrag_eq`):** Jede Kürzung gehört genau einer Stelle (Finanzamt oder Arbeitgeber); die Summe beider Stellen
  ist die Summe aller Beträge. Wer kürzt, ändert den Unterschiedsbetrag nicht (Aussage über die Rechenform: gilt für jede Zuordnung in `wer`; die Zuordnung selbst steht nur in `wer_zuordnung`; alle Posten werden einzeln und ohne Höchstgrenze abgezogen).
  Mehr Kürzungen machen den Unterschiedsbetrag nie größer (`unterschiedsbetrag_antiton_kuerzung`), ein höherer Arbeitslohn nie kleiner (`unterschiedsbetrag_mono_lohn`).
* **Siebentel (`siebentel_schranken`, `siebentel_mono`):** Das Siebentel ist (Lesart: der Text sagt nichts zur Rundung) abgerundet; die als einbehalten geltende Lohnsteuer ist nie mehr als 6 % davon und höchstens einen
  Schilling weniger (abgerundet).
* **Zuständigkeit (`zustaendigkeit_arbeitgeber_gdw`, `arbeitgeber_nur_ohne_stoerung`, `unterbleibt_bei_veranlagung`, `amtswegig_vorrang_vor_antrag`):** Arbeitgeber nur ohne Störung; Veranlagung sticht
  Amts wegen und Antrag; Amts wegen sticht den Antrag (diese Sätze sind ausgewiesen: Entfaltung der Fallkette von `zustaendigkeit`). **Lesart:** Der Arbeitgeber geht der Veranlagung vor (`arbeitgeber_vor_veranlagung`; § 72 Abs 4 nennt nur Abs 2 und 3).
* **Summengrenze (`amtswegig_mono_summe`, `amtswegig_grenze_genau`, `amtswegig_ohne_summe`, `amtswegig_mit_antrag_nur_summe`):** Z 1 und 2 hängen genau an „über 120 000 S“ (nicht „ab“); Z 3 und 4 nicht an der Summe.
* **Fristen für jedes gültige Datum (`antragRechtzeitig_gdw_jahr`, `antragRechtzeitig_mono`, `lohnzettelFrist_gdw`, `austauschAntrag_gdw`, `offene_ausgaenge_nie_nein`):** Der Antrag ist rechtzeitig genau dann, wenn das Jahr
  höchstens das zweitfolgende ist (auch Daten vor dem Kalenderjahr zählen als rechtzeitig); 31. Jänner und 31. März sind jeweils der letzte Tag **ohne Verschiebung** auf einen Werktag (die Lesart zur Verschiebung ist nur für die Antragsfrist geführt, `antragRechtzeitigW`; der 31. Jänner 2027 ist ein Sonntag). Die Sätze zu den Fristen als Jahreszahl setzen gültige Daten voraus (Tag 1 bis 31, Monat 1 bis 12); `antragRechtzeitig_mono` und `offene_ausgaenge_nie_nein` brauchen das nicht.
* **Keine stillen Nein (`offene_ausgaenge_nie_nein`):** Wo der Text nur eine Bedingung nennt (Belege später, Vorlage später, Aufbewahrung, Datenträgeraustausch), lautet das Ergebnis nie `nein`.

**Annahmen:** Gültige Daten (Tag 1 bis 31) nur dort, wo der Satz es verlangt; kein Feiertagskalender außer im Beispiel `antragRechtzeitigW`.

## Mutationstest

`tools/mutiere.py` nicht ausgeführt; die neuen Sätze betreffen unveränderte Definitionen. Gedanklich geprüft (Reviewbericht): Die Grenze 120 000 (`amtswegig_grenze_genau`), 6 % und 7 (`siebentel_schranken`) und die Fristen sind durch Sätze gebunden; **nicht** gebunden sind die Zuordnung in `wer` (nur durch `wer_zuordnung`, ausgewiesen als Entfaltung), die Zahl 12 in `monatsteil` und die Grenze 100 in `festsetzungUnterbleibt` (dort prüft nur das Basismodul).

## Nicht modelliert

* @nicht-modelliert 10004570/p72/abs3/s1/satz3: Verordnungsermächtigung des Bundesministers für Finanzen, keine Rechenregel; ebenso wie in `EStG.Jahresausgleich` nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 73, 74 EStG 1988 (Allaussagen zum Jahresausgleich) | `erstattung_gdw`, `kuerzungen_vollstaendig`, `amtswegig_grenze_genau`, `antragRechtzeitig_gdw_jahr`

namespace AustrianLawLean.EStG.JahresausgleichAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.Jahresausgleich

/-! ## § 73 Abs 3: die Gegenüberstellung -/

/-- **Satz (Erstattung, für alle Beträge):** Erstattung genau dann, wenn die neu berechnete Lohnsteuer niedriger ist als die einbehaltene, und zwar in Höhe des Unterschieds (§ 73 Abs 3 Satz 2). -/
theorem erstattung_gdw (e n : Nat) (s : Option Nat) (b : Nat) :
    ausgleich e n s = .erstattung b ↔ n < e ∧ b = e - n := by
  unfold ausgleich
  by_cases h1 : n < e
  · simp [h1]; omega
  · by_cases h2 : e < n <;> simp [h1, h2]

/-- **Satz (keine Differenz, für alle Beträge):** Genau bei gleichen Beträgen. -/
theorem keineDifferenz_gdw (e n : Nat) (s : Option Nat) : ausgleich e n s = .keineDifferenz ↔ e = n := by
  unfold ausgleich
  by_cases h1 : n < e
  · simp [h1]; omega
  · by_cases h2 : e < n
    · simp [h1, h2]; omega
    · simp [h1, h2]; omega

/-- **Satz (Vorschreibung, für alle Beträge):** Vorschreibung genau dann, wenn die einbehaltene Lohnsteuer niedriger ist; der Betrag ist der Unterschied, bei zwei oder mehr Bezügen (§ 72 Abs 3 Z 1 und 2) höchstens der
    120 000 S übersteigende Betrag (§ 73 Abs 3 Satz 4; `120000 < s` heißt: die Summe übersteigt die Grenze). -/
theorem vorschreibung_gdw (e n : Nat) (s : Option Nat) (b : Nat) :
    ausgleich e n s = .vorschreibung b ↔
      e < n ∧ b = (match s with | some t => min (n - e) (t - grenzeSchilling) | none => n - e) := by
  unfold ausgleich
  by_cases h1 : n < e
  · have : ¬ e < n := by omega
    simp [h1, this]
  · by_cases h2 : e < n
    · simp [h1, h2]
      constructor <;> intro h <;> exact h.symm
    · simp [h1, h2]

/-- **Satz (Saldo ohne Deckel):** Ohne Deckel ist der Saldo die Differenz: Erstattung `b` heißt `n + b = e`, Vorschreibung `b` heißt `e + b = n`. -/
theorem ausgleich_saldo (e n b : Nat) :
    (ausgleich e n none = .erstattung b → n + b = e) ∧ (ausgleich e n none = .vorschreibung b → e + b = n) := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := (erstattung_gdw e n none b).1 h
    omega
  · intro h
    obtain ⟨h1, h2⟩ := (vorschreibung_gdw e n none b).1 h
    simp at h2
    omega

/-- **Satz (Vorschreibung nie über dem Unterschied; mit mehreren Bezügen auch nie über dem Überschuss):** Gilt für jeden Deckel. -/
theorem vorschreibung_hoechstens_unterschied (e n : Nat) (s : Option Nat) (b : Nat)
    (h : ausgleich e n s = .vorschreibung b) :
    b ≤ n - e ∧ ∀ t, s = some t → b ≤ t - grenzeSchilling := by
  obtain ⟨_, hb⟩ := (vorschreibung_gdw e n s b).1 h
  cases s with
  | none => simp at hb; exact ⟨by omega, by simp⟩
  | some t =>
    simp at hb
    refine ⟨by omega, ?_⟩
    intro t' ht'
    cases ht'
    omega

/-- **Satz (Vorschreibung `0` ohne Überschuss):** Übersteigt die angegebene Summe 120 000 S nicht, ist die Vorschreibung bei niedrigerer einbehaltener Lohnsteuer null, nicht „keine Differenz“. Das folgt aus der Rechenform (`Nat`-Abzug),
    nicht aus dem Text: Der Deckel des Satzes 4 betrifft Bezüge nach § 72 Abs 3 Z 1 und 2, bei denen die Summe nach dem Text über 120 000 S liegt; wer `summeMehrere` mit einer kleineren Summe übergibt, gibt eine Eingabe, die der Text nicht vorsieht. -/
theorem vorschreibung_null_ohne_summenueberschuss (e n t : Nat) (h : e < n) (ht : t ≤ grenzeSchilling) :
    ausgleich e n (some t) = .vorschreibung 0 := by
  rw [vorschreibung_gdw]
  refine ⟨h, ?_⟩
  simp
  omega

example : ausgleich 800 1000 (some 100000) = .vorschreibung 0 := vorschreibung_null_ohne_summenueberschuss 800 1000 100000 (by decide) (by decide)

/-- **Satz (Erstattung fällt, wenn die neue Lohnsteuer steigt):** Je höher die neu berechnete Lohnsteuer, desto niedriger oder gleich die Erstattung (bei gleicher einbehaltener). -/
theorem erstattung_antiton (e n n' b b' : Nat) (s s' : Option Nat) (h : n ≤ n')
    (h1 : ausgleich e n s = .erstattung b) (h2 : ausgleich e n' s' = .erstattung b') : b' ≤ b := by
  obtain ⟨_, hb⟩ := (erstattung_gdw e n s b).1 h1
  obtain ⟨_, hb'⟩ := (erstattung_gdw e n' s' b').1 h2
  omega

example : ∀ b b', ausgleich 1000 800 none = .erstattung b → ausgleich 1000 900 none = .erstattung b' → b' ≤ b :=
  fun b b' h1 h2 => erstattung_antiton 1000 800 900 b b' none none (by decide) h1 h2

/-! ## § 73 Abs 2: die Kürzungen -/

/-- Hilfssatz: `foldl` mit Startwert. -/
theorem foldl_start (l : List (Kuerzung × Nat)) (k : Nat) :
    l.foldl (fun a p => a + p.2) k = k + l.foldl (fun a p => a + p.2) 0 := by
  induction l generalizing k with
  | nil => simp
  | cons p l ih =>
    simp only [List.foldl_cons]
    rw [ih (k + p.2), ih (0 + p.2)]
    omega

/-- Hilfssatz: `summeDurch` über eine Liste mit erstem Eintrag. -/
theorem summeDurch_cons (s : Stelle) (p : Kuerzung × Nat) (l : List (Kuerzung × Nat)) :
    summeDurch s (p :: l) = (if wer p.1 == s then p.2 else 0) + summeDurch s l := by
  unfold summeDurch
  simp only [List.filter_cons]
  by_cases h : (wer p.1 == s) = true
  · simp only [h, ↓reduceIte, List.foldl_cons]
    rw [foldl_start]
    omega
  · simp [h]

/-- **Satz (Kürzungen vollständig, für jede Liste):** Jede Kürzung wird genau einer Stelle zugeordnet: die Summe der Kürzungen des Finanzamts und die des Arbeitgebers ergeben zusammen die Summe aller
    Beträge (§ 73 Abs 2 Z 1 und Z 2). Nichts geht verloren, nichts wird doppelt abgezogen. -/
theorem kuerzungen_vollstaendig (l : List (Kuerzung × Nat)) :
    summeDurch .finanzamt l + summeDurch .arbeitgeber l = (l.map (·.2)).sum := by
  induction l with
  | nil => simp [summeDurch]
  | cons p l ih =>
    rw [summeDurch_cons, summeDurch_cons]
    simp only [List.map_cons, List.sum_cons]
    cases p with
    | mk k b =>
      cases k <;> simp [wer] <;> omega

/-- **Satz (Unterschiedsbetrag, für jede Liste):** Der Unterschiedsbetrag ist der Arbeitslohn abzüglich der Summe aller Kürzungen (nicht unter null); wer kürzt (Finanzamt oder Arbeitgeber), ändert ihn nicht
    (Annahme: jeder Posten wird einzeln abgezogen, ohne Höchstgrenze). -/
theorem unterschiedsbetrag_eq (lohn : Nat) (l : List (Kuerzung × Nat)) :
    unterschiedsbetrag lohn l = lohn - (l.map (·.2)).sum := by
  unfold unterschiedsbetrag
  have := kuerzungen_vollstaendig l
  omega

example : unterschiedsbetrag 100000 [(.werbungskosten, 3000), (.pauschbetraege, 2000)] = 100000 - 5000 := by
  rw [unterschiedsbetrag_eq]
  rfl

/-- **Satz (mehr Kürzungen, kein höherer Unterschiedsbetrag):** Ein weiterer Posten macht den Unterschiedsbetrag nie größer. -/
theorem unterschiedsbetrag_antiton_kuerzung (lohn : Nat) (p : Kuerzung × Nat) (l : List (Kuerzung × Nat)) :
    unterschiedsbetrag lohn (p :: l) ≤ unterschiedsbetrag lohn l := by
  rw [unterschiedsbetrag_eq, unterschiedsbetrag_eq]
  simp only [List.map_cons, List.sum_cons]
  omega

/-- **Satz (höherer Arbeitslohn, kein kleinerer Unterschiedsbetrag):** Bei gleichen Kürzungen. -/
theorem unterschiedsbetrag_mono_lohn (lohn lohn' : Nat) (l : List (Kuerzung × Nat)) (h : lohn ≤ lohn') :
    unterschiedsbetrag lohn l ≤ unterschiedsbetrag lohn' l := by
  rw [unterschiedsbetrag_eq, unterschiedsbetrag_eq]
  omega

example : unterschiedsbetrag 1000 [(.sonderausgaben, 300)] ≤ unterschiedsbetrag 1000 [] :=
  unterschiedsbetrag_antiton_kuerzung 1000 (.sonderausgaben, 300) []

/-- **Satz (Monatsteil wächst mit dem Unterschiedsbetrag):** Der abgerundete Zwölftel ist monoton im Unterschiedsbetrag. -/
theorem monatsteil_mono (u u' : Nat) (h : u ≤ u') : monatsteil u ≤ monatsteil u' := by
  unfold monatsteil
  omega

example : monatsteil 94500 ≤ monatsteil 100000 := monatsteil_mono 94500 100000 (by decide)

/-- **Satz (Zuordnung der Kürzungen, ausgewiesen als Entfaltung von `wer`):** Das Finanzamt kürzt Werbungskosten, Sonderausgaben, außergewöhnliche Belastungen, Landarbeiterfreibetrag und Freibetrag nach § 105; der Arbeitgeber die übrigen vier (§ 73 Abs 2 Z 1 und 2). -/
theorem wer_zuordnung :
    wer .werbungskosten = .finanzamt ∧ wer .sonderausgaben = .finanzamt ∧ wer .aussergewoehnlicheBelastungen = .finanzamt ∧
    wer .landarbeiterfreibetrag = .finanzamt ∧ wer .freibetrag105 = .finanzamt ∧ wer .pauschbetraege = .arbeitgeber ∧
    wer .betraegeNach62Abs2 = .arbeitgeber ∧ wer .kirchenbeitraege = .arbeitgeber ∧ wer .berufsverbandsbeitraege = .arbeitgeber := by decide

/-! ## § 73 Abs 1 Satz 3: das Siebentel -/

/-- **Satz (Siebentel, für alle Beträge):** Das Siebentel ist abgerundet (siebenmal das Siebentel höchstens der Betrag, weniger als sieben Schilling darunter); die als einbehalten geltende Lohnsteuer ist
    abgerundet 6 % des Siebentels (hundertmal die Lohnsteuer höchstens sechsmal das Siebentel, weniger als hundert darunter). Rundung ist Lesart (der Text sagt „ein Siebentel“ und „6%“ ohne Rundung). -/
theorem siebentel_schranken (b : Nat) :
    7 * (siebentelAlsFesterBezug b).1 ≤ b ∧ b < 7 * (siebentelAlsFesterBezug b).1 + 7 ∧
    100 * (siebentelAlsFesterBezug b).2 ≤ 6 * (siebentelAlsFesterBezug b).1 ∧
    6 * (siebentelAlsFesterBezug b).1 < 100 * (siebentelAlsFesterBezug b).2 + 100 := by
  unfold siebentelAlsFesterBezug
  simp only
  omega

example : 7 * (siebentelAlsFesterBezug 700).1 ≤ 700 ∧ 100 * (siebentelAlsFesterBezug 700).2 ≤ 6 * (siebentelAlsFesterBezug 700).1 :=
  ⟨(siebentel_schranken 700).1, (siebentel_schranken 700).2.2.1⟩

/-- **Satz (Siebentel wächst mit den Bezügen):** Beide Komponenten. -/
theorem siebentel_mono (b b' : Nat) (h : b ≤ b') :
    (siebentelAlsFesterBezug b).1 ≤ (siebentelAlsFesterBezug b').1 ∧ (siebentelAlsFesterBezug b).2 ≤ (siebentelAlsFesterBezug b').2 := by
  unfold siebentelAlsFesterBezug
  simp only
  constructor
  · omega
  · have h1 : b / 7 ≤ b' / 7 := by omega
    have h2 : b / 7 * 6 ≤ b' / 7 * 6 := Nat.mul_le_mul_right 6 h1
    omega

example : (siebentelAlsFesterBezug 700).2 ≤ (siebentelAlsFesterBezug 7000).2 := (siebentel_mono 700 7000 (by decide)).2

/-! ## § 72: wer durchführt -/

/-- **Satz (Zuständigkeit Arbeitgeber, für alle Fälle):** (Ausgewiesen: Entfaltung von `zustaendigkeit`.) Der Arbeitgeber ist zuständig genau dann, wenn seine Voraussetzungen erfüllt sind (Abs 1). -/
theorem zustaendigkeit_arbeitgeber_gdw (f : Fall) : zustaendigkeit f = .arbeitgeber ↔ arbeitgeberZustaendig f = true := by
  unfold zustaendigkeit
  by_cases h1 : arbeitgeberZustaendig f = true
  · simp [h1]
  · by_cases h2 : f.veranlagt = true
    · simp [h1, h2]
    · by_cases h3 : amtswegig f = true
      · simp [h1, h2, h3]
      · by_cases h4 : antragsgrund f = true <;> simp [h1, h2, h3, h4]

/-- **Satz (Arbeitgeber nur ohne Störung, für alle Fälle):** Ist der Arbeitgeber zuständig, wurde eine Lohnsteuerkarte ohne Ordnungszahl vorgelegt, keine Freibeträge nach § 63 berücksichtigt und nach Ablauf des Kalenderjahres kein Lohnzettel ausgestellt. -/
theorem arbeitgeber_nur_ohne_stoerung (f : Fall) (h : arbeitgeberZustaendig f = true) :
    f.lohnsteuerkarteOhneOrdnungszahl = true ∧ f.freibetraegeNach63 = false ∧ f.lohnzettelNachAblaufAusgestellt = false := by
  unfold arbeitgeberZustaendig at h
  cases h1 : f.lohnzettelNachAblaufAusgestellt <;> cases h2 : f.lohnsteuerkarteOhneOrdnungszahl <;>
    cases h3 : f.freibetraegeNach63 <;> simp_all

/-- **Satz (Veranlagung sticht, wenn der Arbeitgeber nicht zuständig ist):** (Ausgewiesen: Entfaltung von `zustaendigkeit`.) Der Jahresausgleich des Finanzamts unterbleibt (Abs 4), gleich ob Antrag oder Amts-wegen-Gründe vorliegen. -/
theorem unterbleibt_bei_veranlagung (f : Fall) (h1 : arbeitgeberZustaendig f = false) (h2 : f.veranlagt = true) :
    zustaendigkeit f = .unterbleibt := by
  unfold zustaendigkeit
  simp [h1, h2]

/-- **Satz (Amts wegen vor Antrag):** (Ausgewiesen: Entfaltung von `zustaendigkeit`.) Ohne Zuständigkeit des Arbeitgebers und ohne Veranlagung gilt, wenn die Voraussetzungen von Amts wegen vorliegen, die Zuständigkeit von Amts wegen, auch wenn ein Antrag gestellt ist (Abs 2 Satz 1: „Liegen die Voraussetzungen … von Amts wegen (Abs. 3) nicht vor“). -/
theorem amtswegig_vorrang_vor_antrag (f : Fall) (h1 : arbeitgeberZustaendig f = false) (h2 : f.veranlagt = false)
    (h3 : amtswegig f = true) : zustaendigkeit f = .finanzamtVonAmtsWegen := by
  unfold zustaendigkeit
  simp [h1, h2, h3]

/-- **Satz (Lesart: der Arbeitgeber geht der Veranlagung vor):** (Ausgewiesen: Entfaltung von `zustaendigkeit`.) Ist der Arbeitgeber nach Abs 1 zuständig, bleibt es dabei, auch wenn die Einkünfte veranlagt werden; Abs 4 nennt nur den Jahresausgleich nach Abs 2 oder 3
    (Wortlautfrage im Kopf von `EStG.Jahresausgleich`). Die Lesart, Abs 4 gelte auch für Abs 1, führte zu `.unterbleibt`. -/
theorem arbeitgeber_vor_veranlagung (f : Fall) (h : arbeitgeberZustaendig f = true) : zustaendigkeit f = .arbeitgeber :=
  (zustaendigkeit_arbeitgeber_gdw f).2 h

example : zustaendigkeit { einArbeitgeber with veranlagt := true } = .arbeitgeber :=
  arbeitgeber_vor_veranlagung _ (by decide)

/-- Gegenlesart (Abs 4 gilt auch für Abs 1): Dann wäre bei Veranlagung `.unterbleibt`; das Modell folgt ihr nicht. -/
example : zustaendigkeit { einArbeitgeber with veranlagt := true } ≠ .unterbleibt := by decide

/-! ## § 72 Abs 3: die Summengrenze -/

/-- **Satz (Summengrenze, monoton):** Hat ein Fall die Voraussetzungen von Amts wegen, behält er sie bei einer höheren Summe der Einkünfte. -/
theorem amtswegig_mono_summe (f : Fall) (s : Nat) (h : amtswegig f = true) (hs : f.summeEinkuenfteSchilling ≤ s) :
    amtswegig { f with summeEinkuenfteSchilling := s } = true := by
  unfold amtswegig at h ⊢
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  have hg : grenzeSchilling < f.summeEinkuenfteSchilling → grenzeSchilling < s := by omega
  rcases h with ((⟨x, y⟩ | ⟨x, y⟩) | c) | d
  · exact Or.inl (Or.inl (Or.inl ⟨x, hg y⟩))
  · exact Or.inl (Or.inl (Or.inr ⟨x, hg y⟩))
  · exact Or.inl (Or.inr c)
  · exact Or.inr d

example : amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 130000 } = true :=
  amtswegig_mono_summe { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120001 } 130000 (by decide) (by decide)

/-- **Satz (Summengrenze genau, für alle Summen):** Wo nur Z 1 oder Z 2 in Betracht kommt (Z 3 und Z 4 treffen nicht zu), liegen die Voraussetzungen von Amts wegen genau dann vor, wenn die Summe 120 000 S **übersteigt**
    (120 000 S selbst genügen nicht; Abs 3 Z 1 Satz 1 und Z 2). -/
theorem amtswegig_grenze_genau (f : Fall) (h1 : f.freibetragsbescheidNichtInHoehe = false) (h2 : f.absetzbetragZuUnrecht = false)
    (h3 : f.gleichzeitigMehrere = true ∨ f.bezuegeNach69Abs2Und3 = true) :
    amtswegig f = true ↔ 120000 < f.summeEinkuenfteSchilling := by
  unfold amtswegig
  rcases h3 with h3 | h3 <;> by_cases hp : 120000 < f.summeEinkuenfteSchilling <;> simp [h1, h2, h3, hp, grenzeSchilling]

/-- **Satz (Summe ohne Wirkung):** Ohne gleichzeitige Bezüge und ohne Bezüge nach § 69 Abs 2 und 3 ändert die Summe nichts an den Voraussetzungen von Amts wegen (nur Z 3 und Z 4 bleiben). -/
theorem amtswegig_ohne_summe (f : Fall) (h1 : f.gleichzeitigMehrere = false) (h2 : f.bezuegeNach69Abs2Und3 = false) (s s' : Nat) :
    amtswegig { f with summeEinkuenfteSchilling := s } = amtswegig { f with summeEinkuenfteSchilling := s' } := by
  unfold amtswegig
  simp [h1, h2]

/-- **Satz (Antrag oder Veranlagung lässt nur die Summengrenze übrig):** Ist ein Antrag gestellt oder eine Veranlagung durchzuführen, gilt Z 3 und Z 4 nicht; von Amts wegen bleibt der Fall nur über Z 1 oder Z 2 und damit nur mit einer Summe über 120 000 S. -/
theorem amtswegig_mit_antrag_nur_summe (f : Fall) (h : f.antragGestellt = true ∨ f.veranlagungDurchzufuehren = true)
    (ha : amtswegig f = true) : 120000 < f.summeEinkuenfteSchilling := by
  unfold amtswegig at ha
  rcases h with h | h <;> simp [h, grenzeSchilling] at ha <;> rcases ha with ⟨_, ha⟩ | ⟨_, ha⟩ <;> exact of_decide_eq_true ha

example : ∀ f : Fall, f.antragGestellt = true → amtswegig f = true → 120000 < f.summeEinkuenfteSchilling :=
  fun f h => amtswegig_mit_antrag_nur_summe f (Or.inl h)

/-! ## Fristen und Tage: für jedes gültige Datum -/

/-- **Satz (Antragsfrist, für jedes gültige Datum):** Der Antrag auf Jahresausgleich für das Kalenderjahr `kj` ist (ohne Verschiebung des Fristendes) rechtzeitig genau dann, wenn er im Jahr `kj + 2` oder früher gestellt wird: „bis zum Ende des
    zweitfolgenden Kalenderjahres“ (§ 72 Abs 2 Schlussteil Satz 2). Gültig für Daten mit Monat höchstens 12 und Tag höchstens 31; Daten vor dem Kalenderjahr selbst zählen als rechtzeitig (der Satz sagt nichts über den Beginn). -/
theorem antragRechtzeitig_gdw_jahr (kj : Nat) (d : Datum) (hm : d.monat ≤ 12) (ht : d.tag ≤ 31) :
    antragRechtzeitig kj d = true ↔ d.jahr ≤ kj + 2 := by
  unfold antragRechtzeitig antragsfristEnde Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

example : antragRechtzeitig 2026 ⟨2028, 12, 31⟩ = true ∧ antragRechtzeitig 2026 ⟨2029, 1, 1⟩ = false :=
  ⟨(antragRechtzeitig_gdw_jahr 2026 _ (by decide) (by decide)).2 (by decide),
   by simpa using mt (antragRechtzeitig_gdw_jahr 2026 ⟨2029, 1, 1⟩ (by decide) (by decide)).1 (by decide)⟩

/-- **Satz (Antragsfrist, monoton):** Wer früher stellt, ist auch rechtzeitig (für beliebige Daten, ohne Gültigkeit). -/
theorem antragRechtzeitig_mono (kj : Nat) (a b : Datum) (hab : Datum.le a b = true) (h : antragRechtzeitig kj b = true) :
    antragRechtzeitig kj a = true := by
  unfold antragRechtzeitig antragsfristEnde Datum.le at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

example : antragRechtzeitig 2026 ⟨2028, 6, 1⟩ = true :=
  antragRechtzeitig_mono 2026 ⟨2028, 6, 1⟩ ⟨2028, 12, 31⟩ (by decide) (by decide)

/-- **Satz (Lohnzettel bis 31. Jänner, für jedes gültige Datum):** Die Übermittlung nach § 72 Abs 3 Schlussteil Satz 1 ist rechtzeitig genau dann, wenn sie im Kalenderjahr selbst oder im Jänner des Folgejahres geschieht
    (Monat 1 bis 12, Tag höchstens 31); auch frühere Jahre zählen als rechtzeitig. Ohne Verschiebung auf einen Werktag. -/
theorem lohnzettelFrist_gdw (kj : Nat) (d : Datum) (hm1 : 1 ≤ d.monat) (hm : d.monat ≤ 12) (ht : d.tag ≤ 31) :
    lohnzettelFristAbs3 kj d = true ↔ d.jahr ≤ kj ∨ (d.jahr = kj + 1 ∧ d.monat = 1) := by
  unfold lohnzettelFristAbs3 Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

example : lohnzettelFristAbs3 2026 ⟨2027, 1, 31⟩ = true :=
  (lohnzettelFrist_gdw 2026 _ (by decide) (by decide) (by decide)).2 (Or.inr ⟨rfl, rfl⟩)

/-- **Satz (Austausch bis 31. März, für jedes gültige Datum):** Der Antrag auf Austausch der Lohnsteuerkarte ist rechtzeitig genau dann, wenn er im Kalenderjahr bis einschließlich März gestellt wird (§ 74 Abs 5 Satz 2; Tag höchstens 31). -/
theorem austauschAntrag_gdw (kj : Nat) (d : Datum) (ht : d.tag ≤ 31) :
    austauschAntragRechtzeitig kj d = true ↔ d.jahr = kj ∧ d.monat ≤ 3 := by
  unfold austauschAntragRechtzeitig Datum.le
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

example : austauschAntragRechtzeitig 2027 ⟨2027, 3, 31⟩ = true :=
  (austauschAntrag_gdw 2027 _ (by decide)).2 ⟨rfl, by decide⟩

/-- **Satz (Belege und Vorlage nie „nein“, für alle Daten):** Wo der Text nur eine Bedingung nennt, liefern die Modelle nie `nein`: die Belege später als der 31. Jänner (§ 72 Abs 1 Satz 2), die Vorlage später als bis zur erstmaligen Auszahlung (§ 74 Abs 1 Satz 1), die
    Aufbewahrung (Abs 1 Satz 2), die Versteuerung nach dem Tod und die Berücksichtigung beim Jahresausgleich des Verstorbenen (Abs 6) und die Übermittlung bei Datenträgeraustausch (§ 72 Abs 3). -/
theorem offene_ausgaenge_nie_nein (kj : Nat) (d d' : Datum) (b b' c : Bool) :
    beitraegeZuBeruecksichtigen kj d ≠ .nein ∧ vorlageRechtzeitig d d' ≠ .nein ∧ aufbewahrenErforderlich b ≠ .nein ∧
    versteuerungNachTodAufKarte b ≠ .nein ∧ beiJahresausgleichDesVerstorbenen b ≠ .nein ∧
    lohnzettelAnWohnsitzfinanzamt b' c ≠ .nein := by
  unfold beitraegeZuBeruecksichtigen vorlageRechtzeitig aufbewahrenErforderlich versteuerungNachTodAufKarte
    beiJahresausgleichDesVerstorbenen lohnzettelAnWohnsitzfinanzamt
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> split <;> simp_all

example : vorlageRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ ≠ .nein := (offene_ausgaenge_nie_nein 2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true true true).2.1

/-- **Satz (Austausch während des Jahres nie „ja“):** Die Bedingung des Satzes 3 ist nur notwendig (`nur`); das Modell sagt nie `ja`. -/
theorem austauschWaehrendJahr_nie_ja (b : Bool) : austauschWaehrendJahr b ≠ .ja := by
  unfold austauschWaehrendJahr
  split <;> simp

example : austauschWaehrendJahr false ≠ .ja := austauschWaehrendJahr_nie_ja false

/-! ## Lesart: Fristende der Antragsfrist an einem freien Tag -/

/-- **Lesart (Fristverschiebung; die BAO-Regel wird durch `fristendeAvg33` mit gleichem Wortlaut ersetzt, ihre Anwendbarkeit auf diese Frist ist nicht belegt):** Ob der Antrag nach § 72 Abs 2 Schlussteil Satz 2 am Tag `tag` rechtzeitig ist, wenn offen ist, ob ein Fristende an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten Werktag
    rückt (§ 108 Abs 3 BAO, der Text des EStG sagt es nicht): bis zum rechnerischen Ende `ja`, nach dem verschobenen Ende `nein`, dazwischen `offen`. -/
def antragRechtzeitigW (kj : Nat) (tag : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (antragsfristEnde kj) tag

/-- **Satz (Sonntag als Fristende, Beispiel Jahr 2026):** Das rechnerische Fristende für 2026 ist Sonntag, der 31. Dezember 2028; bis dahin `ja`, am Montag, dem 1. Jänner 2029 (Feiertag) und am 2. Jänner 2029 `offen`, danach `nein`
    (am 3. Jänner 2029 `nein`). Der Unterschied zu `antragRechtzeitig` (am 1. Jänner 2029 `false`) ist die Lesart. -/
theorem antragRechtzeitigW_beispiel_2026 :
    (antragsfristEnde 2026).wochentag = 6 ∧
    antragRechtzeitigW 2026 ⟨2028, 12, 31⟩ = .ja ∧ antragRechtzeitigW 2026 ⟨2029, 1, 1⟩ = .offen ∧
    antragRechtzeitigW 2026 ⟨2029, 1, 2⟩ = .offen ∧ antragRechtzeitigW 2026 ⟨2029, 1, 3⟩ = .nein ∧
    antragRechtzeitig 2026 ⟨2029, 1, 1⟩ = false := by decide +kernel

/-- **Satz (Wochentag, Gegenprobe Jahr 2027):** Das Fristende für 2027 (31. Dezember 2029) ist ein Montag und rückt nicht; beide Lesarten stimmen überein. -/
theorem antragRechtzeitigW_beispiel_2027 :
    (antragsfristEnde 2027).wochentag = 0 ∧ antragRechtzeitigW 2027 ⟨2029, 12, 31⟩ = .ja ∧
    antragRechtzeitigW 2027 ⟨2030, 1, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.EStG.JahresausgleichAllaussagen

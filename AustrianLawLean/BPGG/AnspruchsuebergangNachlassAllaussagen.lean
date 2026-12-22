import AustrianLawLean.BPGG.AnspruchsuebergangNachlass

/-!
# Allaussagen zu Anspruchsübergang, Vorschuss und Tod des Anspruchsberechtigten (Ergänzung zu `BPGG/AnspruchsuebergangNachlass.lean`)

Fassung: wie `BPGG/AnspruchsuebergangNachlass.lean` (RIS, geltende Fassung vom 16. Dezember 2026; BPGG, Gesetzesnummer `10008859`: § 14a `NOR40130112`,
§ 16 `NOR40205188`, § 17 `NOR40154074`, § 18a `NOR40277592`, § 19 `NOR12107014`; die Wortlaute stehen im Kopf von `BPGG/AnspruchsuebergangNachlass.lean`).
Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. Das Ausgangsmodul prüft seine Rechenregeln an einzelnen Werten (die Sätze heißen dort `…_beispiele`) und
beweist allgemein nur `anrechnung_und_rest`; hier stehen Aussagen **für alle Beträge, Monate und Personenlisten**. Am Ende des Moduls wendet
je ein `example` die allgemeinen Sätze auf Zahlen oder Personenlisten an.

## Was bewiesen ist (Aussagen mit `∀`)

* **§ 14a und § 16, Übergang nie über die Grenzen des Gesetzes:** Der Übergang auf Bund oder Träger ist nie größer als die Minderung und nie größer als der
  nachzuzahlende Betrag (`uebergang14a_le_minderung`, `uebergang14a_le_nachzuzahlen`), ohne Geltendmachung null und mit ihr genau dann null, wenn Minderung oder Nachzahlung
  null sind (`uebergang14a_gdw_null`; der Sonderfall ohne Geltendmachung steht in `uebergang14a_ohne_geltendmachung`); beide Beträge wirken nie gegen den Übergang
  (`uebergang14a_mono`). Beim Schadenersatz gilt dasselbe für Ersatzanspruch und Pflegegeld (`uebergangSchadenersatz_le_ersatz`, `…_le_pflegegeld`, `…_mono`).
* **§ 16 Abs 2, Anrechnung und Rest:** Die Anrechnung übersteigt weder die Zahlung in Unkenntnis noch den übergegangenen Betrag (`angerechneterErsatz_le`); der Rest ist
  genau dann null, wenn die Zahlung den übergegangenen Betrag deckt (`rest_gdw_null`), und steigt nie, wenn mehr gezahlt wurde (`rest_anti`). Auch zusammen mit dem
  Pflegegeld-Deckel bleibt der Rest höchstens beim Pflegegeld aus dem Anlass (`rest_le_pflegegeld`).
* **Fristen der §§ 14a und 19 im AVG-Zweig** (§ 24 BPGG macht den ASVG-Zweig zum Regelfall, die Sätze gelten für den AVG-Zweig; die Fristen der §§ 16 Abs 4 und 18a Abs 4 haben hier keinen Satz): Das Ende der Vierwochenfrist liegt nie vor dem gleichen Wochentag vier Wochen später (`geltendmachungEnde_ge`); wer
  binnen 28 Tagen geltend macht, ist bei jedem Kalender rechtzeitig (`rechtzeitig_binnen_28_tagen`); ein früheres Datum ist nie schlechter (`rechtzeitig_anti`). Im
  ASVG-Zweig bleibt die Rechtzeitigkeit für jeden Kalender und jedes Datum offen (`rechtzeitig_asvg_offen`). Das Ende der Sechsmonatsfrist des § 19 liegt nie vor dem rechnerischen
  Tag (`antragEnde_ge`).
* **§ 18a, Monate:** Auszahlung beginnt nie vor dem Monat nach dem Antrag und nie vor dem Beginn der Karenz (`auszahlungAbMonat_ge_antrag`, `auszahlungAbMonat_ge_beginn`); der Vorschuss
  beginnt nie später als die Auszahlung und höchstens einen Monat früher (`vorschuss_le_auszahlung`, `auszahlung_le_vorschuss_plus_eins`), und zwar genau dann einen Monat früher,
  wenn die Karenz nicht in einem späteren Monat als der Antrag beginnt (`auszahlung_gdw_vorschuss_plus_eins`).
* **§ 18a, Vorschuss:** Zusammen mit Zuerkanntem und anrechenbaren Leistungen deckt der Mindestvorschuss im Modell (Lesart Abzug) immer den Betrag, den das Gesetz nennt (Stufe 4 bei zuerkannter Stufe 3 bis 7,
  sonst Stufe 3; `mindestvorschuss_deckt`), ist null genau dann, wenn schon das Zuerkannte und Anrechenbare ihn deckt (`mindestvorschuss_gdw_null`), und steigt nie, wenn mehr zuerkannt oder angerechnet
  wird (`mindestvorschuss_anti_zuerkannt`, `mindestvorschuss_anti_anrechenbar`). Mit den Beträgen 2026 und der Lesart des Ausgangsmoduls (Abzug des Zuerkannten) gibt es bei zuerkannter Stufe 4 bis 7 einen **Mindest**vorschuss von null, gleich welche
  anrechenbare Leistung (`mindestvorschuss_2026_ab_stufe_4`), und bei Stufe 3 einen Mindestvorschuss von höchstens dem Unterschied zur Stufe 4 (`mindestvorschuss_2026_stufe_3`); über einen höheren Vorschuss (§ 18a Abs 3: ‚mindestens‘) sagt das Modell nichts. Der Rest nach dem Vorschuss
  (`restNachVorschuss`): Rest und Vorschuss ergeben mindestens das Gebührende, bei nicht überzahltem Vorschuss genau (`rest_nach_vorschuss_le`, `rest_nach_vorschuss_gdw`).
* **§ 19, Rangordnung beim Tod, für jede Personenliste:** Wer allein überwiegend ohne Entgelt gepflegt hat (natürliche Person, Z 1) und rechtzeitig beantragt, ist allein berechtigt, gleich welche
  anderen Personen mit oder ohne Antrag in der Liste stehen (`berechtigte_z1_vorrang`; ohne den Vorrang der Personen in Familienhospizkarenz nach § 18a Abs 5, der nicht modelliert ist). Ein rechtzeitiger Antrag eines Rangberechtigten führt immer zu Personen, nie zu Nachlass oder
  `offen` (`berechtigte_antrag_im_rang`); `offen` gibt es nur, wenn kein Rangberechtigter beantragt hat (`berechtigte_offen_ohne_rangantrag`); ohne jeden Antrag fällt immer der Nachlass an
  (`berechtigte_nachlass_ohne_antrag`). Die berechtigten Personen stehen in der Liste, haben beantragt und gehören zur Rangordnung, und es sind nie null Personen
  (`berechtigte_personen_gehoeren_zur_liste`, `berechtigte_personen_nicht_leer`).

Alle Sätze sind Aussagen über das Modell (Rechnung in Cent, Monatszähler, Tageszahlen); die Lesarten des Ausgangsmoduls (Abzug des Zuerkannten beim Vorschuss, Fristbeginn bei § 16 Abs 4,
Obergrenze der Anrechnung) bleiben dort ausgewiesen. Sätze, die nur eine Definition umschreiben, sind **ausgewiesen**: `uebergang14a_*`, `uebergangSchadenersatz_*`, `angerechneterErsatz_le`, `auszahlungAbMonat_ge_*`, `vorschussAbMonat_ge`,
`mindestvorschuss_eq`, `_deckt`, `_gdw_null`, `_anti_*`, `rest_nach_vorschuss_*`, `auszahlungNachParagraph18a_gdw` und `auszahlungsart_gdw_uebrige`.

## Rechtsprechung

Keine eigene. Zu § 16 gibt der Ausgangsmodul-Kopf RS0133405 (OGH 2Ob67/20x, `ECLI:AT:OGH0002:2020:RS0133405`): »Bei unfallbedingter Erhöhung eines schon zuvor bezogenen Pflegegelds tritt die Legalzession nach § 16 BPGG nur im Umfang der Erhöhung ein.« `uebergangSchadenersatz_bei_erhoehung` wendet das an, wenn der Aufrufer als `pflegegeldAusAnlass` die Erhöhung (Unterschied zweier Pflegegelder) einsetzt (Anwendung, die Rechnung Erhöhung gleich Unterschied ist eine Annahme); die Rechtssätze zu § 19 stehen im Ausgangsmodul.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

## Befunde

* **Der Übergang kann nie mehr nehmen, als nachzuzahlen ist** (ausgewiesen: `uebergang14a_le_nachzuzahlen`, `uebergang14a_laesst_dem_bezieher` ist ausgewiesen: Folgerung im Modell, § 14a sagt nichts über den Rest der Nachzahlung). Annahme: Die Geltendmachung ist eine Tatsache
  (Parameter), der Entscheidungsträger macht den Übergang geltend; die Rechtzeitigkeit prüft `geltendmachungRechtzeitig`.
* **Im Modell (Lesart Abzug des Zuerkannten) ist der Mindestvorschuss nach § 18a bei Stufe 4 und höher null** (`mindestvorschuss_2026_ab_stufe_4`): Unter der Lesart des Ausgangsmoduls (das zuerkannte Pflegegeld wird vom Mindestbetrag abgezogen) ist der Mindestvorschuss dann null, weil das
  zuerkannte Pflegegeld den Betrag der Stufe 4 schon erreicht. Damit läuft der Halbsatz „Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 4“ (§ 18a Abs 3) für Stufe 4 bis 7 leer; das ist ein Hinweis, dass die Lesart fraglich ist (Vorschuss als Erhöhung statt Aufstockung bis zum Mindestbetrag). Die Gegenlesart ist hier nicht modelliert; das Gesetz entscheidet nicht. Das gilt für die Beträge 2026; für andere Jahre verlangt der Satz `mindestvorschuss_gdw_null` die Prüfung `Betrag ≤ Zuerkanntes + Anrechenbares`.
* **Die Lücke zwischen Vorschuss und Auszahlung ist höchstens ein Monat** (`vorschuss_le_auszahlung`, `auszahlung_le_vorschuss_plus_eins`): Beginnt die Karenz nicht nach dem Antragsmonat (`auszahlung_gdw_vorschuss_plus_eins`), bekommt der Antragsmonat nur den Vorschuss, nicht die geänderte Auszahlung; beginnt sie später, beide erst ab Karenzbeginn.
* **Ein Antrag in der Rangordnung schließt `offen` und Nachlass aus** (`berechtigte_antrag_im_rang`). `offen` heißt im Modell, dass nur Personen der Z 2 oder bloß Beteiligte beantragt haben, ohne berechtigt zu sein; das Ausgangsmodul entscheidet diesen Fall nicht (für bloß Beteiligte bei vorliegendem Überwiegen liegt nach dem Wortlaut Abs 2, Nachlass, nahe; nicht modelliert), und der Satz zeigt, dass diese Lücke nie entsteht, sobald ein
  Rangberechtigter beantragt.
* **§ 18a Abs 3 Satz 4 und 5 regeln die Überzahlung durch Vorschuss nicht** (`restNachVorschuss` rechnet nie unter null; ob § 11 BPGG, Rückforderung, einen überzahlten Vorschuss erfasst, ist nicht geprüft): Ist der Vorschuss höher als das gebührende Pflegegeld, sagt § 18a Abs 3 Satz 4 und 5 nichts über die Rückforderung des Überschusses; der Satz `rest_nach_vorschuss_gdw` gilt deshalb nur für nicht überzahlte Vorschüsse (Voraussetzung `vorschuss ≤ gebuehrend`).

**Annahmen:** wie im Ausgangsmodul (Beträge und Jahr Parameter, Fristen im AVG-Zweig mit § 33 Abs 2 AVG als Parameter `Kalender`, ASVG-Fristen offen).

## Nicht modelliert

* Alles, was im Ausgangsmodul unter »Nicht modelliert« steht (§ 14a Abs 2 Satz 1 und Abs 3, § 15, § 16 Abs 3 und 5, § 18a Abs 2 Satz 1 und Abs 5).
* Eine Obergrenze für die Dauer der Verschiebung des Fristendes (`maxVerschiebung` des AVG-Bausteins): Für Fristende-Sätze mit oberer Schranke fehlt eine Voraussetzung an den Kalender; hier stehen nur untere Schranken.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 16, 18a, 19 BPGG (Allaussagen zu `BPGG/AnspruchsuebergangNachlass.lean`) | `uebergang14a_le_nachzuzahlen`, `mindestvorschuss_2026_ab_stufe_4`, `berechtigte_antrag_im_rang`

namespace AustrianLawLean.BPGG.AnspruchsuebergangNachlassAllaussagen

open AustrianLawLean.BPGG.AnspruchsuebergangNachlass
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)
open AustrianLawLean.AVG.Fristen (Tag Kalender kalender2026 tagNr verschiebe_nie_frueher maxVerschiebung fristEndeWochen fristEndeMonate)
open AustrianLawLean.BPGG.Pflegegeld (Betraege Stufe betrag betraege2026)

/-! ## § 14a: Übergang auf Bund und Träger -/

/-- **§ 14a Abs 1 Satz 2:** Der Übergang ist nie größer als die Minderung.
@key p14a/abs1/satz2 -/
theorem uebergang14a_le_minderung (g : Bool) (m n : Nat) : uebergang14a g m n ≤ m := by
  unfold uebergang14a
  split <;> omega

/-- **§ 14a Abs 1 Satz 2:** Der Übergang ist nie größer als der nachzuzahlende Betrag.
@key p14a/abs1/satz2 -/
theorem uebergang14a_le_nachzuzahlen (g : Bool) (m n : Nat) : uebergang14a g m n ≤ n := by
  unfold uebergang14a
  split <;> omega

/-- Ohne Geltendmachung geht nichts über (für alle Beträge). -/
theorem uebergang14a_ohne_geltendmachung (m n : Nat) : uebergang14a false m n = 0 := by
  simp [uebergang14a]

/-- Der Übergang ist genau dann null, wenn nicht geltend gemacht wurde oder Minderung oder Nachzahlung null sind. -/
theorem uebergang14a_gdw_null (g : Bool) (m n : Nat) : uebergang14a g m n = 0 ↔ (g = false ∨ m = 0 ∨ n = 0) := by
  cases g <;> simp [uebergang14a] <;> omega

/-- Mehr Minderung oder mehr Nachzahlung verkleinern den Übergang nie. -/
theorem uebergang14a_mono (g : Bool) {m m' n n' : Nat} (hm : m ≤ m') (hn : n ≤ n') : uebergang14a g m n ≤ uebergang14a g m' n' := by
  unfold uebergang14a
  split <;> omega

/-- Ausgewiesen (Folgerung aus `uebergang14a_le_nachzuzahlen`; § 14a sagt nichts über den Rest): Übergang und die um ihn gekürzte Nachzahlung ergeben genau die Nachzahlung. -/
theorem uebergang14a_laesst_dem_bezieher (g : Bool) (m n : Nat) : (n - uebergang14a g m n) + uebergang14a g m n = n := by
  have := uebergang14a_le_nachzuzahlen g m n
  omega

example : uebergang14a true 9000 8000 ≤ 8000 ∧ (8000 - uebergang14a true 9000 8000) + uebergang14a true 9000 8000 = 8000 ∧
    uebergang14a true 5000 0 = 0 ∧ uebergang14a false 5000 8000 = 0 := by
  decide

/-! ## § 16: Schadenersatz und Anrechnung -/

/-- **§ 16 Abs 1:** Der Übergang ist nie größer als der Ersatzanspruch ohne Schmerzengeld.
@key p16/abs1/satz1 -/
theorem uebergangSchadenersatz_le_ersatz (e p : Nat) : uebergangSchadenersatz e p ≤ e := by
  unfold uebergangSchadenersatz; omega

/-- **§ 16 Abs 1:** Der Übergang ist nie größer als das aus dem Anlass zu leistende Pflegegeld.
@key p16/abs1/satz1 -/
theorem uebergangSchadenersatz_le_pflegegeld (e p : Nat) : uebergangSchadenersatz e p ≤ p := by
  unfold uebergangSchadenersatz; omega

/-- Mehr Ersatzanspruch oder mehr Pflegegeld verkleinern den Übergang nie. -/
theorem uebergangSchadenersatz_mono {e e' p p' : Nat} (he : e ≤ e') (hp : p ≤ p') :
    uebergangSchadenersatz e p ≤ uebergangSchadenersatz e' p' := by
  unfold uebergangSchadenersatz; omega

/-- Ausgewiesen (Instanz von `uebergangSchadenersatz_le_pflegegeld` und `uebergangSchadenersatz_mono`; der Rechtssatz steckt allein in der Wahl der Eingabe). Zu RS0133405 (OGH 2Ob67/20x, Anwendung): Bei einer unfallbedingten Erhöhung eines schon bezogenen Pflegegeldes `p₀` auf `p₁` (der Aufrufer setzt als `pflegegeldAusAnlass` den
Unterschied ein: Anwendung; Annahme: die ganze Erhöhung ist unfallbedingt) geht höchstens der Erhöhungsbetrag über und nie mehr, als bei Zugrundelegung des ganzen Pflegegeldes `p₁` überginge. -/
theorem uebergangSchadenersatz_bei_erhoehung (e p0 p1 : Nat) :
    uebergangSchadenersatz e (p1 - p0) ≤ p1 - p0 ∧ uebergangSchadenersatz e (p1 - p0) ≤ uebergangSchadenersatz e p1 := by
  unfold uebergangSchadenersatz; omega

/-- **§ 16 Abs 2 Satz 1:** Die Anrechnung übersteigt weder die Zahlung in Unkenntnis noch den übergegangenen Betrag.
@key p16/abs2/satz1 -/
theorem angerechneterErsatz_le (e u : Nat) : angerechneterErsatz e u ≤ e ∧ angerechneterErsatz e u ≤ u := by
  unfold angerechneterErsatz; omega

/-- **§ 16 Abs 2 Satz 2:** Der Rest ist genau dann null, wenn die Zahlung in Unkenntnis den übergegangenen Betrag deckt.
@key p16/abs2/satz2 -/
theorem rest_gdw_null (e u : Nat) : restUebergegangenerAnspruch e u = 0 ↔ u ≤ e := by
  unfold restUebergegangenerAnspruch angerechneterErsatz; omega

/-- Je mehr in Unkenntnis gezahlt wurde, desto kleiner der Rest (nie größer). -/
theorem rest_anti {e e' : Nat} (u : Nat) (h : e ≤ e') : restUebergegangenerAnspruch e' u ≤ restUebergegangenerAnspruch e u := by
  unfold restUebergegangenerAnspruch angerechneterErsatz; omega

/-- Der Rest des übergegangenen Anspruchs ist nie größer als der übergegangene Anspruch und damit, bei Übergang nach § 16 Abs 1, nie größer als das Pflegegeld aus dem Anlass. -/
theorem rest_le_pflegegeld (x ersatz p : Nat) : restUebergegangenerAnspruch x (uebergangSchadenersatz ersatz p) ≤ p := by
  unfold restUebergegangenerAnspruch angerechneterErsatz uebergangSchadenersatz; omega

example : uebergangSchadenersatz 100000 59260 ≤ 59260 ∧ uebergangSchadenersatz 20000 59260 ≤ 20000 ∧
    uebergangSchadenersatz 100000 (88850 - 59260) ≤ 88850 - 59260 ∧ restUebergegangenerAnspruch 70000 59260 = 0 ∧
    restUebergegangenerAnspruch 10000 (uebergangSchadenersatz 100000 59260) ≤ 59260 := by
  decide

/-! ## Fristen (AVG-Zweig) -/

/-- **§ 14a Abs 2 Satz 2:** Das Ende der Vierwochenfrist liegt nie vor dem gleichen Wochentag vier Wochen später (28 Tage), für jeden Kalender und jeden Beginn.
@key p14a/abs2/satz2 -/
theorem geltendmachungEnde_ge (k : Kalender) (t e : Tag) (h : geltendmachungEnde .avg k t = some e) : t + 28 ≤ e := by
  simp [geltendmachungEnde, nachVerfahren] at h
  subst h
  have := verschiebe_nie_frueher k maxVerschiebung (t + 7 * 4)
  unfold fristEndeWochen; omega

/-- Wer spätestens 28 Tage nach Einlangen der Verständigung geltend macht, ist im AVG-Zweig bei jedem Kalender rechtzeitig. -/
theorem rechtzeitig_binnen_28_tagen (k : Kalender) (t a : Tag) (h : a ≤ t + 28) :
    geltendmachungRechtzeitig .avg k t a = some true := by
  have hg := geltendmachungEnde_ge k t (fristEndeWochen k t 4) rfl
  simp only [geltendmachungRechtzeitig, geltendmachungEnde, nachVerfahren, Option.map_some]
  simp only [decide_eq_true_eq, Option.some.injEq]
  exact Nat.le_trans h hg

/-- Ein früheres Datum der Geltendmachung ist nie schlechter. -/
theorem rechtzeitig_anti (k : Kalender) (t : Tag) {a a' : Tag} (h : a ≤ a') (hr : geltendmachungRechtzeitig .avg k t a' = some true) :
    geltendmachungRechtzeitig .avg k t a = some true := by
  simp only [geltendmachungRechtzeitig, geltendmachungEnde, nachVerfahren, Option.map_some, Option.some.injEq, decide_eq_true_eq] at hr ⊢
  exact Nat.le_trans h hr

/-- Ausgewiesen (folgt aus `nachVerfahren`): Im ASVG-Zweig bleibt die Rechtzeitigkeit für jeden Kalender und jedes Datum offen (`none`), nie „ja“ oder „nein“. -/
theorem rechtzeitig_asvg_offen (k : Kalender) (t a : Tag) : geltendmachungRechtzeitig .asvg k t a = none := by
  simp [geltendmachungRechtzeitig, geltendmachungEnde, nachVerfahren]

/-- **§ 19 Abs 2:** Das Ende der Sechsmonatsfrist liegt nie vor dem rechnerischen Tag des sechsten Folgemonats.
@key p19/abs2 -/
theorem antragEnde_ge (k : Kalender) (tod : AustrianLawLean.AVG.Fristen.Datum) (e : Tag) (h : antragEnde .avg k tod = some e) :
    (AustrianLawLean.AVG.Fristen.plusMonate tod 6).toTag ≤ e := by
  simp [antragEnde, nachVerfahren] at h
  subst h
  have := verschiebe_nie_frueher k maxVerschiebung (AustrianLawLean.AVG.Fristen.plusMonate tod 6).toTag
  unfold fristEndeMonate; omega

/-- Zum Satz `rechtzeitig_binnen_28_tagen`: Einlangen Mittwoch, 2. 12. 2026; das Ende ist Mittwoch, 30. 12. 2026 (28 Tage später); am 30. 12. ist es rechtzeitig,
am 31. 12. nicht. -/
example :
    geltendmachungRechtzeitig .avg kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 2 + 28) = some true ∧
    geltendmachungRechtzeitig .avg kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 2 + 29) = some false ∧
    geltendmachungRechtzeitig .asvg kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 2) = none := by
  decide +kernel

/-- Mit Feiertag: Einlangen Freitag, 4. 12. 2026; die vier Wochen enden rechnerisch am Freitag, 1. 1. 2027 (Neujahr), das Ende verschiebt sich auf Montag, 4. 1. 2027; die
Geltendmachung am 4. 1. ist rechtzeitig, am 5. 1. nicht. Die Sechsmonatsfrist nach dem Tod am 14. 11. 2025 endet am 15. 5. 2026 (Christi Himmelfahrt verschoben). -/
example :
    geltendmachungEnde .avg kalender2026 (tagNr 2026 12 4) = some (tagNr 2027 1 4) ∧
    geltendmachungRechtzeitig .avg kalender2026 (tagNr 2026 12 4) (tagNr 2027 1 4) = some true ∧
    geltendmachungRechtzeitig .avg kalender2026 (tagNr 2026 12 4) (tagNr 2027 1 5) = some false ∧
    antragEnde .avg kalender2026 ⟨2025, 11, 14⟩ = some (tagNr 2026 5 15) := by
  decide +kernel

/-! ## § 18a: Monate und Vorschuss -/

/-- **§ 18a Abs 2 Satz 2:** Die geänderte Auszahlung beginnt nie vor dem Monat nach dem Antrag.
@key p18a/abs2/satz2 -/
theorem auszahlungAbMonat_ge_antrag (a b : Nat) : a + 1 ≤ auszahlungAbMonat a b := by
  unfold auszahlungAbMonat; omega

/-- **§ 18a Abs 2 Satz 2:** … und nie vor dem Monat, in dem die Karenz beginnt. -/
theorem auszahlungAbMonat_ge_beginn (a b : Nat) : b ≤ auszahlungAbMonat a b := by
  unfold auszahlungAbMonat; omega

/-- **§ 18a Abs 3 Satz 3:** Der Vorschuss beginnt nie vor dem Antragsmonat und nie vor dem Beginn der Karenz.
@key p18a/abs3/satz3 -/
theorem vorschussAbMonat_ge (a b : Nat) : a ≤ vorschussAbMonat a b ∧ b ≤ vorschussAbMonat a b := by
  unfold vorschussAbMonat; omega

/-- Der Vorschuss beginnt nie später als die geänderte Auszahlung. -/
theorem vorschuss_le_auszahlung (a b : Nat) : vorschussAbMonat a b ≤ auszahlungAbMonat a b := by
  unfold vorschussAbMonat auszahlungAbMonat; omega

/-- … und höchstens einen Monat früher. -/
theorem auszahlung_le_vorschuss_plus_eins (a b : Nat) : auszahlungAbMonat a b ≤ vorschussAbMonat a b + 1 := by
  unfold vorschussAbMonat auszahlungAbMonat; omega

/-- Einen Monat früher beginnt der Vorschuss genau dann, wenn die Karenz nicht in einem späteren Monat als der Antrag beginnt. -/
theorem auszahlung_gdw_vorschuss_plus_eins (a b : Nat) : auszahlungAbMonat a b = vorschussAbMonat a b + 1 ↔ b ≤ a := by
  unfold vorschussAbMonat auszahlungAbMonat; omega

example : auszahlungAbMonat 3 2 = vorschussAbMonat 3 2 + 1 ∧ auszahlungAbMonat 3 5 = vorschussAbMonat 3 5 ∧ auszahlungAbMonat 3 3 = vorschussAbMonat 3 3 + 1 := by
  decide

/-- Hilfssatz: Der Mindestbetrag je zuerkannter Stufe (Stufe 3 bis 7: Stufe 4, sonst Stufe 3) abzüglich Zuerkanntem und Anrechenbarem (ausgewiesen: Umschreibung von `mindestvorschuss`). -/
theorem mindestvorschuss_eq (b : Betraege) (s : Stufe) (z a : Nat) :
    mindestvorschuss b s z a = (if 3 ≤ s.nr then b.s4 else b.s3) - (z + a) := by
  cases s <;> simp [mindestvorschuss, betrag, Stufe.nr]

/-- **§ 18a Abs 3 Satz 1 und 2:** Mindestvorschuss und das, was die Person schon aus Pflegegeld und anrechenbaren Leistungen bezieht, ergeben immer mindestens den Betrag des Gesetzes.
@key p18a/abs3/satz1
@key p18a/abs3/satz2 -/
theorem mindestvorschuss_deckt (b : Betraege) (s : Stufe) (z a : Nat) :
    (if 3 ≤ s.nr then b.s4 else b.s3) ≤ mindestvorschuss b s z a + (z + a) := by
  rw [mindestvorschuss_eq]; omega

/-- Der Mindestvorschuss ist genau dann null, wenn Zuerkanntes und Anrechenbares den Betrag schon decken. -/
theorem mindestvorschuss_gdw_null (b : Betraege) (s : Stufe) (z a : Nat) :
    mindestvorschuss b s z a = 0 ↔ (if 3 ≤ s.nr then b.s4 else b.s3) ≤ z + a := by
  rw [mindestvorschuss_eq]; omega

/-- Mehr Zuerkanntes vergrößert den Vorschuss nie (Lesart des Ausgangsmoduls: Abzug). -/
theorem mindestvorschuss_anti_zuerkannt (b : Betraege) (s : Stufe) {z z' : Nat} (a : Nat) (h : z ≤ z') :
    mindestvorschuss b s z' a ≤ mindestvorschuss b s z a := by
  rw [mindestvorschuss_eq, mindestvorschuss_eq]; omega

/-- Mehr anrechenbare Leistungen vergrößern den Vorschuss nie. -/
theorem mindestvorschuss_anti_anrechenbar (b : Betraege) (s : Stufe) (z : Nat) {a a' : Nat} (h : a ≤ a') :
    mindestvorschuss b s z a' ≤ mindestvorschuss b s z a := by
  rw [mindestvorschuss_eq, mindestvorschuss_eq]; omega

/-- Mit den Beträgen 2026: Bei zuerkannter Stufe 4 bis 7 und dem Betrag dieser Stufe gibt es für jede anrechenbare Leistung keinen Mindestvorschuss. -/
theorem mindestvorschuss_2026_ab_stufe_4 (s : Stufe) (h : 4 ≤ s.nr) (a : Nat) :
    mindestvorschuss betraege2026 s (betrag betraege2026 s) a = 0 := by
  cases s <;> simp_all [mindestvorschuss_eq, Stufe.nr, betrag, betraege2026] <;> omega

/-- Mit den Beträgen 2026: Bei zuerkannter Stufe 3 beträgt der Mindestvorschuss höchstens den Unterschied zur Stufe 4 (29 590 Cent) und genau ihn abzüglich der anrechenbaren Leistung. -/
theorem mindestvorschuss_2026_stufe_3 (a : Nat) :
    mindestvorschuss betraege2026 .s3 (betrag betraege2026 .s3) a = 29590 - a := by
  simp [mindestvorschuss_eq, Stufe.nr, betrag, betraege2026]
  omega

/-- **§ 18a Abs 3 Satz 4:** Der Rest nach dem Vorschuss ist nie größer als das Gebührende, und Rest und Vorschuss ergeben mindestens das Gebührende.
@key p18a/abs3/satz4 -/
theorem rest_nach_vorschuss_le (g v : Nat) : restNachVorschuss g v ≤ g ∧ g ≤ restNachVorschuss g v + v := by
  unfold restNachVorschuss; omega

/-- Ist der Vorschuss nicht höher als das Gebührende, ergeben Rest und Vorschuss genau das Gebührende; ein höherer Vorschuss (Überzahlung) ist im Wortlaut nicht geregelt
(Rückforderung des Überschusses: nicht modelliert). -/
theorem rest_nach_vorschuss_gdw (g v : Nat) : restNachVorschuss g v + v = g ↔ v ≤ g := by
  unfold restNachVorschuss; omega

example : mindestvorschuss betraege2026 .s5 (betrag betraege2026 .s5) 5000 = 0 ∧ mindestvorschuss betraege2026 .s3 (betrag betraege2026 .s3) 10000 = 19590 ∧
    restNachVorschuss 59260 20000 + 20000 = 59260 ∧ restNachVorschuss 20000 59260 + 59260 ≠ 20000 := by
  decide

/-! ## § 17 und § 18a Abs 1 (ausgewiesen: Umschreibungen der Definitionen) -/

/-- Ausgewiesen (Umschreibung von `auszahlungNachParagraph18a`): Auszahlung nach § 18a Abs 1 genau bei Karenz und Antrag ohne stationäre Pflege nach § 13 Abs 1 Z 1 bis 5. -/
theorem auszahlungNachParagraph18a_gdw (h : Hospizkarenz) :
    auszahlungNachParagraph18a h = true ↔ (h.familienhospizkarenz = true ∧ h.antrag = true ∧ h.stationaerNachParagraph13 = false) := by
  unfold auszahlungNachParagraph18a; simp [and_assoc]

/-- Ausgewiesen (Umschreibung von `auszahlungsart`): Nur der übrige Personenkreis zahlt nach den Regeln des Entscheidungsträgers; jede andere Gruppe hat eine feste Auszahlungsart (§ 17 Abs 2 und 3). -/
theorem auszahlungsart_gdw_uebrige (g : Gruppe) : auszahlungsart g = .nachRegelnDesTraegers ↔ g = .uebrige := by
  cases g <;> simp [auszahlungsart]

/-! ## § 19: Rangordnung beim Tod -/

/-- Hilfssatz: Wer zur Rangordnung gehört, steht in der Liste. -/
theorem bezugsberechtigte_sub (ps : List Person) (p : Person) (h : p ∈ bezugsberechtigte ps) : p ∈ ps := by
  unfold bezugsberechtigte at h
  dsimp only at h
  rcases h1 : ps.filter (fun p => p.natuerlich && p.pflegteUeberwiegendOhneEntgelt) with _ | ⟨a, _ | ⟨b, l⟩⟩ <;>
  rcases h2 : ps.filter (fun p => p.kamUeberwiegendAuf) with _ | ⟨c, _ | ⟨d, m⟩⟩ <;>
  simp [h1, h2] at h <;>
  first
  | exact h.1
  | (have hm : p ∈ ps.filter (fun p => p.natuerlich && p.pflegteUeberwiegendOhneEntgelt) := by rw [h1, h]; simp
     exact (List.mem_filter.mp hm).1)
  | (have hm : p ∈ ps.filter (fun p => p.kamUeberwiegendAuf) := by rw [h2, h]; simp
     exact (List.mem_filter.mp hm).1)

/-- Hilfssatz: Berechtigt sind genau die Rangberechtigten mit Antrag, und es sind nie null Personen. -/
theorem berechtigte_personen_eq (ps : List Person) (ids : List Nat) (h : berechtigte ps = .personen ids) :
    ids = ((bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten)).map (fun p => p.id) ∧ ids ≠ [] := by
  rcases hq : (bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten) with _ | ⟨q, qs⟩
  · simp [berechtigte, hq] at h; split at h <;> simp at h
  · simp [berechtigte, hq] at h; simp [hq, ← h]

/-- **§ 19 Abs 1:** Wenn `berechtigte` Personen nennt, sind es nie null.
@key p19/abs1 -/
theorem berechtigte_personen_nicht_leer (ps : List Person) (ids : List Nat) (h : berechtigte ps = .personen ids) : ids ≠ [] :=
  (berechtigte_personen_eq ps ids h).2

/-- Jede genannte Person steht in der Liste, hat rechtzeitig beantragt und gehört zur Rangordnung des Abs 1. -/
theorem berechtigte_personen_gehoeren_zur_liste (ps : List Person) (ids : List Nat) (h : berechtigte ps = .personen ids) (i : Nat) (hi : i ∈ ids) :
    ∃ p, p ∈ ps ∧ p ∈ bezugsberechtigte ps ∧ p.id = i ∧ p.antragBinnenSechsMonaten = true := by
  rw [(berechtigte_personen_eq ps ids h).1] at hi
  simp only [List.mem_map, List.mem_filter] at hi
  obtain ⟨p, ⟨hp, hant⟩, hid⟩ := hi
  exact ⟨p, bezugsberechtigte_sub ps p hp, hp, hid, hant⟩

/-- **§ 19 Abs 1 Z 1:** Gibt es genau eine natürliche Person, die überwiegend ohne Entgelt gepflegt hat, und hat sie rechtzeitig beantragt, ist sie allein berechtigt, gleich welche anderen Personen
(mit oder ohne Antrag, Z 2 oder Beteiligte) in der Liste stehen.
@key p19/abs1 -/
theorem berechtigte_z1_vorrang (ps : List Person) (p : Person)
    (h1 : ps.filter (fun q => q.natuerlich && q.pflegteUeberwiegendOhneEntgelt) = [p]) (ha : p.antragBinnenSechsMonaten = true) :
    berechtigte ps = .personen [p.id] := by
  simp [berechtigte, bezugsberechtigte, h1, ha]

/-- Ein rechtzeitiger Antrag eines Rangberechtigten führt immer zu berechtigten Personen, nie zu Nachlass oder `offen`. -/
theorem berechtigte_antrag_im_rang (ps : List Person) (h : ∃ p ∈ bezugsberechtigte ps, p.antragBinnenSechsMonaten = true) :
    ∃ ids, berechtigte ps = .personen ids := by
  obtain ⟨p, hp, ha⟩ := h
  have hne : (bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten) ≠ [] := by
    intro he
    have : p ∈ (bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten) := List.mem_filter.mpr ⟨hp, ha⟩
    rw [he] at this; simp at this
  rcases hq : (bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten) with _ | ⟨q, qs⟩
  · exact absurd hq hne
  · exact ⟨(q :: qs).map (fun p => p.id), by simp [berechtigte, hq]⟩

/-- `offen` gibt es nur, wenn kein Rangberechtigter rechtzeitig beantragt hat. -/
theorem berechtigte_offen_ohne_rangantrag (ps : List Person) (h : berechtigte ps = .offen) :
    ∀ p ∈ bezugsberechtigte ps, p.antragBinnenSechsMonaten = false := by
  intro p hp
  cases hc : p.antragBinnenSechsMonaten
  · rfl
  have ha : p.antragBinnenSechsMonaten = true := hc
  obtain ⟨ids, hids⟩ := berechtigte_antrag_im_rang ps ⟨p, hp, ha⟩
  rw [h] at hids; cases hids

/-- Hat niemand in der Liste rechtzeitig beantragt, fällt immer der Nachlass (bzw. die Verlassenschaft) an. -/
theorem berechtigte_nachlass_ohne_antrag (ps : List Person) (h : ∀ p ∈ ps, p.antragBinnenSechsMonaten = false) :
    berechtigte ps = .nachlass := by
  have hf : (bezugsberechtigte ps).filter (fun p => p.antragBinnenSechsMonaten) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro p hp
    simp [h p (bezugsberechtigte_sub ps p hp)]
  have hany : ps.any (fun p => p.antragBinnenSechsMonaten && (p.kamUeberwiegendAuf || p.beteiligt)) = false := by
    simp only [List.any_eq_false]
    intro p hp
    simp [h p hp]
  simp [berechtigte, hf, hany]

/-- Beispiele zu den Sätzen: Z 1 mit Antrag verdrängt Z 2 mit Antrag; Antrag eines Beteiligten ohne Antrag des Z-1-Pflegers ist `offen`; kein Antrag ist Nachlass. -/
example :
    berechtigte [person 1 true true false true true, person 2 true false true true true] = .personen [1] ∧
    berechtigte [person 1 true true false true false, person 2 true false false true true] = .offen ∧
    berechtigte [person 1 true true false true false, person 2 true false true true false] = .nachlass := by
  decide

/-! ## Anwendungen der allgemeinen Sätze auf Daten -/

example := uebergang14a_le_minderung true 9000 8000
example := uebergang14a_le_nachzuzahlen true 9000 8000
example := uebergang14a_ohne_geltendmachung 9000 8000
example := (uebergang14a_gdw_null true 0 8000).2 (Or.inr (Or.inl rfl))
example := uebergang14a_mono true (m := 5000) (m' := 9000) (n := 4000) (n' := 8000) (by decide) (by decide)
example := uebergang14a_laesst_dem_bezieher true 9000 8000
example := uebergangSchadenersatz_le_ersatz 20000 59260
example := uebergangSchadenersatz_le_pflegegeld 100000 59260
example := uebergangSchadenersatz_mono (e := 20000) (e' := 100000) (p := 19000) (p' := 59260) (by decide) (by decide)
example := uebergangSchadenersatz_bei_erhoehung 100000 59260 88850
example := angerechneterErsatz_le 70000 59260
example := (rest_gdw_null 70000 59260).2 (by decide)
example := rest_anti (e := 10000) (e' := 70000) 59260 (by decide)
example := rest_le_pflegegeld 10000 100000 59260
example := geltendmachungEnde_ge kalender2026 (tagNr 2026 12 2) _ rfl
example := rechtzeitig_binnen_28_tagen kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 2 + 20) (Nat.add_le_add_left (by decide) _)
example := rechtzeitig_anti kalender2026 (tagNr 2026 12 2) (a := tagNr 2026 12 2) (a' := tagNr 2026 12 2 + 28) (Nat.le_add_right _ _) (rechtzeitig_binnen_28_tagen _ _ _ (Nat.le_refl _))
example := rechtzeitig_asvg_offen kalender2026 (tagNr 2026 12 2) (tagNr 2026 12 2)
example := antragEnde_ge kalender2026 ⟨2025, 11, 14⟩ _ rfl
example := auszahlungAbMonat_ge_antrag 3 5
example := auszahlungAbMonat_ge_beginn 3 5
example := vorschussAbMonat_ge 3 5
example := vorschuss_le_auszahlung 3 5
example := auszahlung_le_vorschuss_plus_eins 3 5
example := (auszahlung_gdw_vorschuss_plus_eins 3 2).2 (by decide)
example := mindestvorschuss_eq betraege2026 .s3 29000 0
example := mindestvorschuss_deckt betraege2026 .s3 29000 0
example := mindestvorschuss_gdw_null betraege2026 .s3 29000 0
example := mindestvorschuss_anti_zuerkannt betraege2026 .s3 (z := 1000) (z' := 2000) 0 (by decide)
example := mindestvorschuss_anti_anrechenbar betraege2026 .s3 1000 (a := 0) (a' := 500) (by decide)
example := mindestvorschuss_2026_ab_stufe_4 .s5 (by decide) 5000
example := mindestvorschuss_2026_stufe_3 10000
example := rest_nach_vorschuss_le 59260 20000
example := (rest_nach_vorschuss_gdw 59260 20000).2 (by decide)
example := (auszahlungNachParagraph18a_gdw ⟨true, true, false⟩).2 ⟨rfl, rfl, rfl⟩
example := (auszahlungsart_gdw_uebrige .uebrige).2 rfl
example := berechtigte_personen_nicht_leer [person 1 true true false true true] [1] (by decide)
example := berechtigte_personen_gehoeren_zur_liste [person 1 true true false true true] [1] (by decide) 1 (by decide)
example := berechtigte_z1_vorrang [person 1 true true false true true, person 2 true false true true true] _ rfl rfl
example := berechtigte_antrag_im_rang [person 1 true true false true true] ⟨person 1 true true false true true, by decide, rfl⟩
example := berechtigte_offen_ohne_rangantrag [person 1 true true false true false, person 2 true false false true true] (by decide)
example := berechtigte_nachlass_ohne_antrag [person 1 true true false true false] (by decide)

end AustrianLawLean.BPGG.AnspruchsuebergangNachlassAllaussagen

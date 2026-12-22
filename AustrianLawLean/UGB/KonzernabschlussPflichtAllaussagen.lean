import AustrianLawLean.UGB.KonzernabschlussPflicht

/-!
# Pflicht zum Konzernabschluss: Allaussagen statt Einzelwerte (§§ 244 bis 246 UGB)

Fassung: wie `UGB.KonzernabschlussPflicht` (RIS, geltende Fassung vom 16. Dezember 2026; UGB, Gesetzesnummer `10001702`: § 244 `NOR40275564`,
§ 245 `NOR40275565`, § 246 `NOR40167681`). Der Wortlaut der Bestimmungen und die Rechtsprechung stehen im Kopf von `UGB.KonzernabschlussPflicht`;
dieses Modul ändert dort nichts, es beweist nur mehr über dieselben Definitionen.

`UGB.KonzernabschlussPflicht` prüft Stimmrechtsmehrheit, Minderheitsschwellen, Größenmerkmale und die Stufe des § 246 Abs 2 an einzelnen Werten (`decide`).
Hier stehen Aussagen für **alle** Eingaben:

* **Stimmrechtsmehrheit (§ 244 Abs 2 Z 1, Abs 4, Abs 5):** `mehrheit_zugerechnete_helfen`, `mehrheit_eigene_anteile_helfen`, `mehrheit_abzug_schadet`
  (Richtung jeder Größe), `mehrheit_nie_zwei_direkte` (zwei Gesellschafter, deren unmittelbare Rechte sich nicht überschneiden, haben nicht beide die Mehrheit),
  `beherrschung_ja_bei_mehrheit` (feststehend schlägt offen), `beherrschung_nein_gdw`, `beherrschung_ja_gdw` (beide ausgewiesen).
* **Pflicht (§ 244 Abs 1, 2):** `pflicht_unterschied_nur_privatstiftung` (nur eine Privatstiftung mit Sitz im Inland unterscheidet Wortlaut und Rechtsprechung,
  RS0124997), `pflicht_privatstiftung_gdw` (und genau dann, wenn nicht beide, Leitung und Beherrschung, verneint sind), `pflicht_feststehend_trotz_offen`.
* **Minderheit (§ 244 Abs 7 Satz 2, § 245 Abs 1 Z 1 lit c, Z 2):** `antrag_minderheit_gdw_drittland` (die Antragsschwelle ist die der qualifizierten Minderheit
  bei Sitz im Drittland), `qualifiziert_eu_impl_drittland`, `qualifiziert_mono_anteil`, `qualifiziert_anti_nennkapital`, und der Wechsel der Schwelle bei
  **14 Millionen Euro Nennkapital** (`schwelle_eu_bis_14_mio`, `schwelle_eu_ab_14_mio`, `schwelle_drittland_bis_14_mio`, `schwelle_drittland_ab_14_mio`;
  `schwelle_antrag_ab_14_mio`): bis dahin entscheidet allein der Prozentsatz, danach allein der Betrag.
* **Größenmerkmale (§ 246 Abs 1, Abs 4):** `merkmale_mono_schwellen`, `merkmale_anti_kennzahlen`, `merkmale_arbeitnehmer_ueber_beide_noetig`,
  `merkmale_arbeitnehmer_im_rahmen`, `schwellen_ordnung` (die Sätze ab 2024 sind bei Bilanzsumme und Umsatzerlösen höher als die bis 2023, die Arbeitnehmerzahl bleibt; netto nicht höher als brutto; *ausgewiesen*, Vergleich der Konstanten),
  `schwellen_fuenf_viertel`, `befreit_alt_impl_neu` (wer nach den Schwellen bis 2023 befreit war, ist es bei denselben Kennzahlen nach denen ab 2024),
  `befreit_neu_nicht_impl_alt` (die Umkehrung gilt nicht), `befreit_mono_schwellen`, `befreit_anti_kennzahlen`, `netto_impl_brutto_schwellen`.
* **Stufe nach § 246 Abs 2 (RS0125598):** `wirksam_aendert_nur_bei_zwei_gleichen`, `wirksam_gleich_unabhaengig_von_bisher`,
  `wirksam_einzelnes_abweichendes_jahr`, `wirksam_nach_wechsel_haelt_ein_jahr` (jeder Wechsel braucht zwei übereinstimmende Stichtage und hält danach mindestens ein Jahr; ein einzelnes
  Ausreißerjahr ändert nichts).
* **Befreiung (§ 245 Abs 1 bis 3, § 246 Abs 3):** `voraussetzungenAbs2_nein_gdw`, `voraussetzungenAbs2_ja_gdw` (beide ausgewiesen; alle fünf Voraussetzungen nötig; Z 3, die Prüfung, verlangt der Text nur für das Mutterunternehmen nach Abs 1 Z 2, im Fall der EU und des EWR ist sie als `.ja` zu übergeben; ein `nein` entscheidet
  auch bei offenen übrigen), `befreiung_ausgeschlossen_bei_abs2_nein` (feststehend schlägt offen), `befreiung_besteht_gdw`, `befreiung_kapitalmarkt_ausgeschlossen`,
  `voraussetzungAbs1_drittland_unabhaengig`, `voraussetzungAbs1_drittland_ja_impl_eu_ja`, `voraussetzungAbs1_ohne_einbeziehung`,
  `groessenbefreiung_oeffentliches_interesse` (*ausgewiesen*, folgt unmittelbar aus der Definition).

Alle Sätze gelten im Modell. **Lesarten**, die sie voraussetzen: „oder“ in „10% des Nennkapitals oder den anteiligen Betrag von 1 400 000 Euro“ (§ 245 Abs 1 Z 1 lit c) und in „den zwanzigsten Teil des Nennkapitals oder den anteiligen Betrag von 700 000 Euro“ (§ 244 Abs 7 Satz 2) heißt: jede der beiden
Größen genügt (diese Lesart steht erst hier, nicht in `UGB.KonzernabschlussPflicht`, wo `qualifizierteMinderheit` sie voraussetzt; die andere Lesart „jeweils der höhere Wert“ verlangte bei 100 Millionen Euro Nennkapital 10 Millionen statt 1,4 Millionen Euro, siehe `lesart_oder_gegen_hoeherer_wert`); die beiden Stichtage des § 246 Abs 1 und die zwei Geschäftsjahre des Abs 2 sind dieselbe Folge von Stichtagen; welcher Schwellensatz gilt, wählt der Aufrufer.
Die Sätze zu den Schwellen ab 2024 sagen nichts darüber, ab wann die Anmerkungen gelten.

## Befunde

* **Die Schwelle der Minderheit wechselt bei 14 Millionen Euro Nennkapital (`schwelle_eu_bis_14_mio`, `schwelle_eu_ab_14_mio`, `schwelle_drittland_bis_14_mio`,
  `schwelle_drittland_ab_14_mio`, `schwelle_antrag_ab_14_mio`).** Unter der Annahme, dass „oder“ jede der beiden Größen genügen lässt: Bei einem Nennkapital bis 14 Millionen Euro entscheidet
  nur der Hundertsatz (10 % bei Sitz in der EU oder im EWR, 5 % im Drittland und beim Antrag nach § 244 Abs 7), ab 14 Millionen Euro nur der Betrag (1 400 000 beziehungsweise 700 000 Euro);
  bei genau 14 Millionen Euro fallen beide zusammen. Der Betrag wirkt also als Deckel des Hundertsatzes. Das folgt aus den Zahlen des Gesetzes, die Rechtsprechung dazu wurde nicht gesucht.
* **Die Antragsschwelle des § 244 Abs 7 und die qualifizierte Minderheit des § 245 Abs 1 Z 2 (Sitz im Drittland) sind im Modell dieselbe Schwelle (`antrag_minderheit_gdw_drittland`).** Das Gesetz
  nennt zweimal „den zwanzigsten Teil des Nennkapitals oder den anteiligen Betrag von 700 000 Euro“ beziehungsweise „5 % … oder 700 000 Euro“; das Modell hat dafür zwei Funktionen, die dasselbe
  rechnen. Kein Befund über das Recht, sondern über die Konsistenz des Modells: Ändert eine Novelle eine der beiden Schwellen, bricht dieser Satz.
* **Wer im EU-Fall verlangen kann, kann es auch im Drittland (`qualifiziert_eu_impl_drittland`):** Die EU-Schwelle ist die höhere; eine Minderheit, die sie erreicht, erreicht die niedrigere auch.
* **Die höheren Schwellen ab 2024 sind bei Bilanzsumme und Umsatzerlösen das Fünffache durch vier der früheren, die Arbeitnehmerzahl bleibt bei 250 (`schwellen_fuenf_viertel`, *ausgewiesen*: Vergleich der Konstanten des Modells); sie sind niemals strenger (`befreit_alt_impl_neu`).** Mit den Schwellen ab 2024 ist
  bei gleichen Kennzahlen jede Befreiung gegeben, die es mit denen bis 2023 gab; umgekehrt nicht (`befreit_neu_nicht_impl_alt`). Welcher Satz für welches Geschäftsjahr gilt, sagt das Modell nicht.
* **Ein einzelnes abweichendes Geschäftsjahr ändert die Stufe der Befreiung in der Reihe `z, !z, z` nie (`wirksam_einzelnes_abweichendes_jahr`, `wirksam_nach_wechsel_haelt_ein_jahr`).** Wechsel gibt es nur,
  wenn die Merkmale an zwei aufeinanderfolgenden Stichtagen gleich ausgehen; das ist die Lesart des Modells von § 246 Abs 2 mit RS0125598, nicht mehr.
* **Feststehend schlägt offen:** Fehlt eine der fünf Voraussetzungen des § 245 Abs 2 sicher, ist die Befreiung ausgeschlossen, auch wenn die übrigen offen sind und auch wenn Abs 1 offen ist
  (`befreiung_ausgeschlossen_bei_abs2_nein`). Hat das Mutterunternehmen sicher die Stimmrechtsmehrheit, ist die Beherrschung `ja`, gleich was bei Z 2 bis 4 offen ist
  (`beherrschung_ja_bei_mehrheit`, *ausgewiesen*).
* **Im Modell gehen Wortlaut- und Rechtsprechungsfassung der Pflicht nur bei der Privatstiftung auseinander (`pflicht_unterschied_nur_privatstiftung`).** Der Wortlaut schweigt dort
  (`nichtGeregelt`), die Rechtsprechung (RS0124997) bejaht die Pflicht oder lässt sie offen, sobald nicht beide, Leitung und Beherrschung, verneint sind (`pflicht_privatstiftung_gdw`). Der Satz hängt am Modell, das den Wortlaut
  für Kapitalgesellschaften unverändert lässt.

## Mutationstest

Nachtrag 22. Dezember 2026: `schwellenLe` mit `tools/mutiere.py` mutiert, 3 Mutanten, 3 gültig, 3 getötet, 0 überlebt.

## Nicht modelliert

Wie in `UGB.KonzernabschlussPflicht`. Neu hier nicht hinzugekommen. Nicht bewiesen: Exaktheit des Offen-Ausgangs (`WertungSchnittstelle.Exakt`) von `beherrschung`, `befreiung` und `voraussetzungAbs1`
(jede Wertung kommt in `befreiung` zwar einmal, in `voraussetzungAbs1` aber der Wert `rechtzeitigVerlangt` auch in einer Verneinung und in einer Oder-Verknüpfung vor; der Beweis braucht eine
Übersetzung der Struktur in einen `Ausdruck`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 244, 245, 246 UGB (Ergänzung zu `UGB/KonzernabschlussPflicht.lean`; Rechtsprechung dort) | `schwelle_eu_ab_14_mio`, `antrag_minderheit_gdw_drittland`, `befreit_alt_impl_neu`, `wirksam_nach_wechsel_haelt_ein_jahr`, `befreiung_ausgeschlossen_bei_abs2_nein`, `pflicht_unterschied_nur_privatstiftung`

namespace AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform wennDann)
open AustrianLawLean.UGB.KonzernabschlussPflicht

/-! ## § 244: Stimmrechtsmehrheit und Beherrschung -/

/-- § 244 Abs 4 Satz 1: Zugerechnete Rechte helfen: Hat das Mutterunternehmen die Mehrheit, hat es sie auch mit mehr zugerechneten Rechten (für jeden Zuwachs `k`). -/
theorem mehrheit_zugerechnete_helfen (s : Stimmrechte) (k : Nat) (h : s.mehrheit = true) :
    ({ s with zugerechnet := s.zugerechnet + k } : Stimmrechte).mehrheit = true := by
  simp only [Stimmrechte.mehrheit, decide_eq_true_eq] at h ⊢
  omega

/-- § 244 Abs 5 Satz 1: Eigene Anteile des Tochterunternehmens helfen: Je mehr Stimmrechte aus eigenen Anteilen von der Gesamtzahl abzuziehen sind, desto eher besteht die Mehrheit
    (für jeden Zuwachs `k`; die Gesamtzahl wird in `Int` verringert, kann also auch unter null rechnen, ohne dass die Aussage falsch wird). -/
theorem mehrheit_eigene_anteile_helfen (s : Stimmrechte) (k : Nat) (h : s.mehrheit = true) :
    ({ s with ausEigenenAnteilen := s.ausEigenenAnteilen + k } : Stimmrechte).mehrheit = true := by
  simp only [Stimmrechte.mehrheit, decide_eq_true_eq] at h ⊢
  omega

/-- § 244 Abs 4 Satz 2 Z 1 und Z 2: Abzuziehende Rechte schaden: Wer mit mehr Rechten für fremde Rechnung oder als Sicherheit die Mehrheit hat, hat sie auch mit weniger
    (Umkehrung der Richtung: Der Zuwachs `k` der abzuziehenden Rechte erhält die Mehrheit höchstens, wenn sie schon ohne ihn bestand). -/
theorem mehrheit_abzug_schadet (s : Stimmrechte) (k l : Nat)
    (h : ({ s with fuerRechnungAnderer := s.fuerRechnungAnderer + k, alsSicherheit := s.alsSicherheit + l } : Stimmrechte).mehrheit = true) :
    s.mehrheit = true := by
  simp only [Stimmrechte.mehrheit, decide_eq_true_eq] at h ⊢
  omega

/-- § 244 Abs 2 Z 1: Zwei Gesellschafter können nicht beide die Mehrheit der Stimmrechte aus ihren **unmittelbaren** Rechten haben: Haben beide (ohne zugerechnete oder abzuziehende Rechte)
    dieselbe Gesamtzahl und dieselben eigenen Anteile des Tochterunternehmens vor sich, und machen ihre Rechte zusammen nicht mehr als die verbleibenden Stimmrechte aus, hat höchstens einer die Mehrheit.
    Die Aussage gilt nur für die Mehrheit nach Z 1; Z 2 bis 4 können zu mehreren Mutterunternehmen führen (Beherrschung ist keine Ausschließlichkeit). -/
theorem mehrheit_nie_zwei_direkte (s t : Stimmrechte)
    (hs : s.zugerechnet = 0 ∧ s.fuerRechnungAnderer = 0 ∧ s.alsSicherheit = 0)
    (ht : t.zugerechnet = 0 ∧ t.fuerRechnungAnderer = 0 ∧ t.alsSicherheit = 0)
    (hg : s.gesamt = t.gesamt) (he : s.ausEigenenAnteilen = t.ausEigenenAnteilen)
    (hv : s.eigene + t.eigene + s.ausEigenenAnteilen ≤ s.gesamt) :
    ¬ (s.mehrheit = true ∧ t.mehrheit = true) := by
  rintro ⟨h1, h2⟩
  simp only [Stimmrechte.mehrheit, decide_eq_true_eq] at h1 h2
  omega

/-- Beispiel zu `mehrheit_nie_zwei_direkte`: Bei 100 Stimmen haben 60 und 40 nicht beide die Mehrheit; nur die 60 haben sie, bei 50 und 50 hat keiner sie. -/
example : (Stimmrechte.mk 60 0 0 0 100 0).mehrheit = true ∧ (Stimmrechte.mk 40 0 0 0 100 0).mehrheit = false ∧
    (Stimmrechte.mk 50 0 0 0 100 0).mehrheit = false := by decide

/-- § 244 Abs 2 Z 1 bis 4: Hat das Mutterunternehmen sicher die Stimmrechtsmehrheit, ist die Beherrschung `ja`, was auch immer bei Z 2 bis 4 offen ist (feststehend schlägt offen; *ausgewiesen*, folgt aus der Definition). -/
theorem beherrschung_ja_bei_mehrheit (s : Stimmrechte) (h : s.mehrheit = true) (z2 z3 z4 : Wertung) :
    beherrschung s z2 z3 z4 = .ja := by
  unfold beherrschung
  rw [h]
  rfl

/-- § 244 Abs 2: Die Beherrschung steht genau dann als „nein“ fest, wenn keine Stimmrechtsmehrheit besteht und Z 2 bis 4 sämtlich verneint sind. (ausgewiesen: entfaltet die Definition). -/
theorem beherrschung_nein_gdw (s : Stimmrechte) (z2 z3 z4 : Wertung) :
    beherrschung s z2 z3 z4 = .nein ↔ (s.mehrheit = false ∧ z2 = .nein ∧ z3 = .nein ∧ z4 = .nein) := by
  unfold beherrschung
  cases hm : s.mehrheit <;> cases z2 <;> cases z3 <;> cases z4 <;> simp [Wertung.ofBool, Wertung.oder]

/-- § 244 Abs 2: Die Beherrschung steht genau dann als „ja“ fest, wenn die Stimmrechtsmehrheit besteht oder eines der Merkmale Z 2 bis 4 bejaht ist. (ausgewiesen: entfaltet die Definition). -/
theorem beherrschung_ja_gdw (s : Stimmrechte) (z2 z3 z4 : Wertung) :
    beherrschung s z2 z3 z4 = .ja ↔ (s.mehrheit = true ∨ z2 = .ja ∨ z3 = .ja ∨ z4 = .ja) := by
  unfold beherrschung
  cases hm : s.mehrheit <;> cases z2 <;> cases z3 <;> cases z4 <;> simp [Wertung.ofBool, Wertung.oder]

/-! ## § 244 Abs 1 und 2: Pflicht nach Wortlaut und mit Rechtsprechung -/

/-- § 244 Abs 1 Satz 1 mit RS0124997: Wortlaut und Rechtsprechung unterscheiden sich nur bei einer Privatstiftung mit Sitz im Inland, die keine Kapitalgesellschaft ist (`Rechtsform.andere`);
    für jede andere Kombination von Rechtsform, Stiftungseigenschaft und Sitz ist das Ergebnis dasselbe. Das ist, wie im Kopf von `UGB.KonzernabschlussPflicht` gesagt, eine Eigenschaft des Modells
    (die Rechtsprechung wird nur für `Rechtsform.andere` angewandt), nicht eine Aussage über das Recht. -/
theorem pflicht_unterschied_nur_privatstiftung (r : Rechtsform) (p s : Bool) (e b : Wertung)
    (h : pflichtMitRechtsprechung r p s e b ≠ pflichtWortlaut r s e b) : p = true ∧ s = true ∧ r = .andere := by
  cases r <;> cases p <;> cases s <;>
    simp_all [pflichtMitRechtsprechung, pflichtWortlaut, istKapitalgesellschaft]

/-- § 244 Abs 1 Satz 1 mit RS0124997: Bei einer Privatstiftung mit Sitz im Inland (keine Kapitalgesellschaft) weicht die Rechtsprechung vom Wortlaut ab genau dann, wenn nicht beide, einheitliche Leitung und
    Beherrschung, verneint sind: Der Wortlaut schweigt dort immer (`nichtGeregelt`); die Rechtsprechung bejaht die Pflicht oder lässt sie offen, sobald eine der beiden Wertungen nicht `nein` ist. -/
theorem pflicht_privatstiftung_gdw (e b : Wertung) :
    pflichtMitRechtsprechung .andere true true e b ≠ pflichtWortlaut .andere true e b ↔ Wertung.oder e b ≠ .nein := by
  cases e <;> cases b <;> simp [pflichtMitRechtsprechung, pflichtWortlaut, istKapitalgesellschaft, wennDann, Wertung.oder]

/-- § 244 Abs 1 und Abs 2 Satz 1 („stets“): Steht die einheitliche Leitung oder die Beherrschung fest, besteht für eine inländische Kapitalgesellschaft die Pflicht, auch wenn die andere Wertung offen ist. -/
theorem pflicht_feststehend_trotz_offen (r : Rechtsform) (hr : r ≠ .andere) (e b : Wertung) (h : e = .ja ∨ b = .ja) :
    pflichtWortlaut r true e b = .besteht := by
  cases r <;> cases e <;> cases b <;> simp_all [pflichtWortlaut, istKapitalgesellschaft, wennDann, Wertung.oder]

/-! ## Minderheiten: § 244 Abs 7 Satz 2, § 245 Abs 1 Z 1 lit c und Z 2 -/

/-- § 244 Abs 7 Satz 2 und § 245 Abs 1 Z 2: Die Antragsberechtigung einer Minderheit besteht genau dann, wenn sie die Schwelle der qualifizierten Minderheit bei Sitz im Drittland erreicht
    (der zwanzigste Teil des Nennkapitals oder 700 000 Euro). Im Modell sind das zwei Funktionen mit gleicher Schwelle; der Satz hält sie zusammen. -/
theorem antrag_minderheit_gdw_drittland (anteil nennkapital : Nat) :
    antragsberechtigtWortlaut (.minderheit anteil nennkapital) = .besteht ↔ qualifizierteMinderheit .drittland anteil nennkapital = true := by
  unfold antragsberechtigtWortlaut qualifizierteMinderheit minderheitBetragCent
  by_cases h : nennkapital ≤ 20 * anteil ∨ 70000000 ≤ anteil <;> simp [h]

/-- § 245 Abs 1 Z 1 lit c und Z 2: Erreicht eine Minderheit die Schwelle bei Sitz in der EU oder im EWR (10 % oder 1 400 000 Euro), erreicht sie auch die bei Sitz im Drittland (5 % oder 700 000 Euro). -/
theorem qualifiziert_eu_impl_drittland (anteil nennkapital : Nat) (h : qualifizierteMinderheit .euOderEwr anteil nennkapital = true) :
    qualifizierteMinderheit .drittland anteil nennkapital = true := by
  simp only [qualifizierteMinderheit, decide_eq_true_eq] at h ⊢
  omega

/-- Die Schwelle der qualifizierten Minderheit ist monoton im Anteil: Wer sie mit einem Anteil erreicht, erreicht sie mit jedem größeren (für beide Sitze). -/
theorem qualifiziert_mono_anteil (sitz : Sitz) (a a' n : Nat) (hle : a ≤ a') (h : qualifizierteMinderheit sitz a n = true) :
    qualifizierteMinderheit sitz a' n = true := by
  cases sitz <;> simp only [qualifizierteMinderheit, decide_eq_true_eq] at h ⊢ <;> omega

/-- Die Schwelle der qualifizierten Minderheit ist antiton im Nennkapital: Wer sie bei einem Nennkapital erreicht, erreicht sie bei jedem kleineren (für beide Sitze). -/
theorem qualifiziert_anti_nennkapital (sitz : Sitz) (a n n' : Nat) (hle : n' ≤ n) (h : qualifizierteMinderheit sitz a n = true) :
    qualifizierteMinderheit sitz a n' = true := by
  cases sitz <;> simp only [qualifizierteMinderheit, decide_eq_true_eq] at h ⊢ <;> omega

/-- § 245 Abs 1 Z 1 lit c (EU oder EWR): Bis einschließlich 14 Millionen Euro Nennkapital (1 400 000 000 Cent) entscheidet nur der Hundertsatz: 10 % des Nennkapitals
    (Lesart: „oder“ lässt jede der beiden Größen genügen). -/
theorem schwelle_eu_bis_14_mio (a n : Nat) (hn : n ≤ 1400000000) :
    qualifizierteMinderheit .euOderEwr a n = true ↔ n ≤ 10 * a := by
  simp only [qualifizierteMinderheit, decide_eq_true_eq]
  omega

/-- § 245 Abs 1 Z 1 lit c (EU oder EWR): Ab einem Nennkapital von 14 Millionen Euro entscheidet nur der Betrag von 1 400 000 Euro (140 000 000 Cent); der Hundertsatz ist dann nie der Engpass. -/
theorem schwelle_eu_ab_14_mio (a n : Nat) (hn : 1400000000 ≤ n) :
    qualifizierteMinderheit .euOderEwr a n = true ↔ 140000000 ≤ a := by
  simp only [qualifizierteMinderheit, decide_eq_true_eq]
  omega

/-- § 245 Abs 1 Z 2 (Drittland): Bis zu einem Nennkapital von 14 Millionen Euro entscheidet nur der Hundertsatz: 5 % des Nennkapitals. -/
theorem schwelle_drittland_bis_14_mio (a n : Nat) (hn : n ≤ 1400000000) :
    qualifizierteMinderheit .drittland a n = true ↔ n ≤ 20 * a := by
  simp only [qualifizierteMinderheit, decide_eq_true_eq]
  omega

/-- § 245 Abs 1 Z 2 (Drittland): Ab einem Nennkapital von 14 Millionen Euro entscheidet nur der Betrag von 700 000 Euro (70 000 000 Cent). -/
theorem schwelle_drittland_ab_14_mio (a n : Nat) (hn : 1400000000 ≤ n) :
    qualifizierteMinderheit .drittland a n = true ↔ 70000000 ≤ a := by
  simp only [qualifizierteMinderheit, decide_eq_true_eq]
  omega

/-- § 244 Abs 7 Satz 2: Ab einem Nennkapital von 14 Millionen Euro ist eine Minderheit mit 700 000 Euro antragsberechtigt, davor entscheidet der zwanzigste Teil
    (dieselbe Wende wie bei § 245, für den Bereich davor siehe `schwelle_drittland_bis_14_mio`; zusammen mit `antrag_minderheit_gdw_drittland`). -/
theorem schwelle_antrag_ab_14_mio (a n : Nat) (hn : 1400000000 ≤ n) :
    antragsberechtigtWortlaut (.minderheit a n) = .besteht ↔ 70000000 ≤ a := by
  rw [antrag_minderheit_gdw_drittland]
  exact schwelle_drittland_ab_14_mio a n hn

/-- Beispiel zu `schwelle_eu_ab_14_mio` und `schwelle_eu_bis_14_mio`: Bei 100 Millionen Euro Nennkapital (10 000 000 000 Cent) genügen 1 400 000 Euro (obwohl nur 1,4 %), bei 5 Millionen Euro
    (500 000 000 Cent) braucht es 500 000 Euro (10 %), und 499 999,99 Euro (49 999 999 Cent) genügen nicht. -/
example : qualifizierteMinderheit .euOderEwr 140000000 10000000000 = true ∧ qualifizierteMinderheit .euOderEwr 139999999 10000000000 = false ∧
    qualifizierteMinderheit .euOderEwr 50000000 500000000 = true ∧ qualifizierteMinderheit .euOderEwr 49999999 500000000 = false := by decide

/-- Bei genau 14 Millionen Euro Nennkapital fallen Hundertsatz und Betrag zusammen: Die Schwelle ist dort 1 400 000 Euro (EU) beziehungsweise 700 000 Euro (Drittland), nach beiden Formen. -/
theorem schwelle_bei_14_mio :
    (∀ a, qualifizierteMinderheit .euOderEwr a 1400000000 = true ↔ 140000000 ≤ a) ∧ (∀ a, qualifizierteMinderheit .drittland a 1400000000 = true ↔ 70000000 ≤ a) :=
  ⟨fun a => schwelle_eu_ab_14_mio a _ (by omega), fun a => schwelle_drittland_ab_14_mio a _ (by omega)⟩

/-- Beispiel zu `schwelle_eu_bis_14_mio` und `schwelle_eu_ab_14_mio` an der Grenze: Bei 14 000 000,01 Euro Nennkapital genügen 1 400 000 Euro, obwohl 10 % davon mehr wären. -/
example : qualifizierteMinderheit .euOderEwr 140000000 1400000001 = true ∧ ¬ (1400000001 ≤ 10 * 140000000) := by decide

/-- Gegenlesart zu „oder“ (kein Satz des Gesetzes): Verlangte man den **höheren** der beiden Werte, bräuchte es bei 100 Millionen Euro Nennkapital 10 Millionen Euro statt 1,4 Millionen Euro; das Modell folgt der „oder“-Lesart
    (`qualifizierteMinderheit`). -/
theorem lesart_oder_gegen_hoeherer_wert :
    qualifizierteMinderheit .euOderEwr 140000000 10000000000 = true ∧ ¬ (10000000000 ≤ 10 * 140000000) := by decide

/-! ## § 246: Größenmerkmale und Schwellen -/

/-- Die Schwellen `s` sind je Merkmal nicht höher als `s'` (Hilfsbegriff dieses Moduls). -/
def schwellenLe (s s' : Schwellen) : Prop := s.bilanzsumme ≤ s'.bilanzsumme ∧ s.umsatz ≤ s'.umsatz ∧ s.arbeitnehmer ≤ s'.arbeitnehmer

/-- Beispiel zu `schwellenLe`: Jeder Schwellensatz ist nicht höher als er selbst (Gleichheit zählt). -/
example : schwellenLe bruttoBis2023 bruttoBis2023 := by unfold schwellenLe; decide

/-- § 246 Abs 1: Monotonie in den Schwellen: Treffen zwei von drei Merkmale bei den Schwellen `s` zu, treffen sie bei höheren Schwellen `s'` (je Merkmal) erst recht zu. -/
theorem merkmale_mono_schwellen (s s' : Schwellen) (hle : schwellenLe s s') (b u a : Nat) (h : merkmaleZutreffen s b u a = true) :
    merkmaleZutreffen s' b u a = true := by
  obtain ⟨h1, h2, h3⟩ := hle
  simp only [merkmaleZutreffen, decide_eq_true_eq] at h ⊢
  by_cases h1 : b ≤ s.bilanzsumme <;> by_cases h2 : u ≤ s.umsatz <;> by_cases h3 : a ≤ s.arbeitnehmer <;>
    by_cases h4 : b ≤ s'.bilanzsumme <;> by_cases h5 : u ≤ s'.umsatz <;> by_cases h6 : a ≤ s'.arbeitnehmer <;>
    simp [h1, h2, h3, h4, h5, h6] at h ⊢ <;> omega

/-- § 246 Abs 1: Antitonie in den Kennzahlen: Treffen zwei von drei Merkmale zu, treffen sie auch bei kleinerer Bilanzsumme, kleineren Umsatzerlösen und weniger Arbeitnehmern zu. -/
theorem merkmale_anti_kennzahlen (s : Schwellen) (b b' u u' a a' : Nat) (hb : b' ≤ b) (hu : u' ≤ u) (ha : a' ≤ a)
    (h : merkmaleZutreffen s b u a = true) : merkmaleZutreffen s b' u' a' = true := by
  simp only [merkmaleZutreffen, decide_eq_true_eq] at h ⊢
  by_cases h1 : b ≤ s.bilanzsumme <;> by_cases h2 : u ≤ s.umsatz <;> by_cases h3 : a ≤ s.arbeitnehmer <;>
    by_cases h4 : b' ≤ s.bilanzsumme <;> by_cases h5 : u' ≤ s.umsatz <;> by_cases h6 : a' ≤ s.arbeitnehmer <;>
    simp [h1, h2, h3, h4, h5, h6] at h ⊢ <;> omega

/-- § 246 Abs 1 Z 1 und 2 lit a bis c: Hat das Unternehmen mehr Arbeitnehmer als die Schwelle, müssen **beide** übrigen Merkmale (Bilanzsumme und Umsatzerlöse) im Rahmen bleiben. -/
theorem merkmale_arbeitnehmer_ueber_beide_noetig (s : Schwellen) (b u a : Nat) (ha : s.arbeitnehmer < a) :
    merkmaleZutreffen s b u a = true ↔ (b ≤ s.bilanzsumme ∧ u ≤ s.umsatz) := by
  simp only [merkmaleZutreffen, decide_eq_true_eq]
  by_cases h1 : b ≤ s.bilanzsumme <;> by_cases h2 : u ≤ s.umsatz <;> by_cases h3 : a ≤ s.arbeitnehmer <;>
    simp [h1, h2, h3] <;> omega

/-- § 246 Abs 1 Z 1 und 2 lit a bis c: Bleibt die Arbeitnehmerzahl im Rahmen, genügt **eines** der beiden übrigen Merkmale (Bilanzsumme oder Umsatzerlöse). -/
theorem merkmale_arbeitnehmer_im_rahmen (s : Schwellen) (b u a : Nat) (ha : a ≤ s.arbeitnehmer) :
    merkmaleZutreffen s b u a = true ↔ (b ≤ s.bilanzsumme ∨ u ≤ s.umsatz) := by
  simp only [merkmaleZutreffen, decide_eq_true_eq]
  by_cases h1 : b ≤ s.bilanzsumme <;> by_cases h2 : u ≤ s.umsatz <;> by_cases h3 : a ≤ s.arbeitnehmer <;>
    simp [h1, h2, h3] <;> omega

/-- Beispiel zu `merkmale_arbeitnehmer_im_rahmen` und `merkmale_arbeitnehmer_ueber_beide_noetig` (Bruttoschwellen bis 2023): Mit 250 Arbeitnehmern genügt die Bilanzsumme im Rahmen allein, mit 251 nicht. -/
example : merkmaleZutreffen bruttoBis2023 2400000000 9000000000 250 = true ∧ merkmaleZutreffen bruttoBis2023 2400000000 9000000000 251 = false := by decide

/-- § 246 Abs 1 Z 1 und 2 mit Abs 4 (Anm. 1 bis 4): Die Schwellen ab 2024 sind je Merkmal nicht niedriger als die bis 2023, und die der Nettomethode je Merkmal nicht höher als die der Bruttomethode (je Zeitraum). -/
theorem schwellen_ordnung :
    schwellenLe bruttoBis2023 bruttoAb2024 ∧ schwellenLe nettoBis2023 nettoAb2024 ∧
    schwellenLe nettoBis2023 bruttoBis2023 ∧ schwellenLe nettoAb2024 bruttoAb2024 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> unfold schwellenLe <;> decide

/-- § 246 Abs 4 Anm. 1 bis 4: Die Beträge ab 2024 sind bei Bilanzsumme und Umsatzerlösen je das Fünffache durch vier der früheren (30 : 24, 60 : 48, 25 : 20, 50 : 40), die Arbeitnehmerzahl ist unverändert 250.
    *Ausgewiesen:* eine Aussage über die im Modell stehenden Zahlen (Anmerkungen BGBl. II Nr. 318/2024), nicht über die Verordnungsermächtigung. -/
theorem schwellen_fuenf_viertel :
    4 * bruttoAb2024.bilanzsumme = 5 * bruttoBis2023.bilanzsumme ∧ 4 * bruttoAb2024.umsatz = 5 * bruttoBis2023.umsatz ∧
    4 * nettoAb2024.bilanzsumme = 5 * nettoBis2023.bilanzsumme ∧ 4 * nettoAb2024.umsatz = 5 * nettoBis2023.umsatz ∧
    bruttoAb2024.arbeitnehmer = bruttoBis2023.arbeitnehmer ∧ nettoAb2024.arbeitnehmer = nettoBis2023.arbeitnehmer := by decide

/-- § 246 Abs 1 mit Abs 4: Befreiung nach Kennzahlen ist monoton in den Schwellen beider Methoden (Brutto und Netto): Höhere Schwellen erhalten jede Befreiung. -/
theorem befreit_mono_schwellen (brutto brutto' netto netto' : Schwellen) (hb : schwellenLe brutto brutto') (hn : schwellenLe netto netto')
    (ba bv na nv : Kennzahlen) (h : befreitNachKennzahlen brutto netto ba bv na nv = true) :
    befreitNachKennzahlen brutto' netto' ba bv na nv = true := by
  unfold befreitNachKennzahlen befreitNachMerkmalen at h ⊢
  have m := fun (s s' : Schwellen) (hle : schwellenLe s s') (k : Kennzahlen) =>
    merkmale_mono_schwellen s s' hle k.bilanzsumme k.umsatz k.arbeitnehmer
  simp only [Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl ⟨m _ _ hb _ h1, m _ _ hb _ h2⟩
  · exact Or.inr ⟨m _ _ hn _ h1, m _ _ hn _ h2⟩

/-- § 246 Abs 1 mit Abs 4: Befreiung nach Kennzahlen ist antiton in den Kennzahlen aller vier Messpunkte (je Stichtag und Methode): Kleinere Zahlen erhalten jede Befreiung. -/
theorem befreit_anti_kennzahlen (brutto netto : Schwellen) (ba bv na nv ba' bv' na' nv' : Kennzahlen)
    (h1 : ba'.bilanzsumme ≤ ba.bilanzsumme ∧ ba'.umsatz ≤ ba.umsatz ∧ ba'.arbeitnehmer ≤ ba.arbeitnehmer)
    (h2 : bv'.bilanzsumme ≤ bv.bilanzsumme ∧ bv'.umsatz ≤ bv.umsatz ∧ bv'.arbeitnehmer ≤ bv.arbeitnehmer)
    (h3 : na'.bilanzsumme ≤ na.bilanzsumme ∧ na'.umsatz ≤ na.umsatz ∧ na'.arbeitnehmer ≤ na.arbeitnehmer)
    (h4 : nv'.bilanzsumme ≤ nv.bilanzsumme ∧ nv'.umsatz ≤ nv.umsatz ∧ nv'.arbeitnehmer ≤ nv.arbeitnehmer)
    (h : befreitNachKennzahlen brutto netto ba bv na nv = true) :
    befreitNachKennzahlen brutto netto ba' bv' na' nv' = true := by
  unfold befreitNachKennzahlen befreitNachMerkmalen at h ⊢
  have m := fun (k k' : Kennzahlen) (hk : k'.bilanzsumme ≤ k.bilanzsumme ∧ k'.umsatz ≤ k.umsatz ∧ k'.arbeitnehmer ≤ k.arbeitnehmer) (s : Schwellen) =>
    merkmale_anti_kennzahlen s k.bilanzsumme k'.bilanzsumme k.umsatz k'.umsatz k.arbeitnehmer k'.arbeitnehmer hk.1 hk.2.1 hk.2.2
  simp only [Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with ⟨g1, g2⟩ | ⟨g1, g2⟩
  · exact Or.inl ⟨by simpa using m ba ba' h1 brutto |> fun f => f g1, by simpa using m bv bv' h2 brutto |> fun f => f g2⟩
  · exact Or.inr ⟨by simpa using m na na' h3 netto |> fun f => f g1, by simpa using m nv nv' h4 netto |> fun f => f g2⟩

/-- § 246 Abs 1 mit Abs 4 (Anm. 1 bis 4): Wer nach den Schwellen bis 2023 befreit war, ist es bei denselben Kennzahlen nach denen ab 2024 (kein Fall wird strenger). -/
theorem befreit_alt_impl_neu (ba bv na nv : Kennzahlen) (h : befreitNachKennzahlen bruttoBis2023 nettoBis2023 ba bv na nv = true) :
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ba bv na nv = true :=
  befreit_mono_schwellen _ _ _ _ schwellen_ordnung.1 schwellen_ordnung.2.1 ba bv na nv h

/-- § 246 Abs 4 (Anm. 1 bis 4): Die Umkehrung von `befreit_alt_impl_neu` gilt nicht: Bei 100 Arbeitnehmern an beiden Stichtagen, Summen aus Mutter- und Tochterunternehmen von
    28 Millionen Euro Bilanzsumme und 55 Millionen Euro Umsatz (Bruttomethode) und konsolidierten Werten von 27 und 54 Millionen Euro (Nettomethode) befreien nach den Schwellen ab 2024, nicht nach denen bis 2023. -/
theorem befreit_neu_nicht_impl_alt :
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨2800000000, 5500000000, 100⟩ ⟨2800000000, 5500000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ = true ∧
    befreitNachKennzahlen bruttoBis2023 nettoBis2023 ⟨2800000000, 5500000000, 100⟩ ⟨2800000000, 5500000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ = false := by decide

/-- Beispiel zu `befreit_alt_impl_neu`: 20 Millionen Euro Bilanzsumme, 40 Millionen Euro Umsatz, 200 Arbeitnehmer an allen vier Messpunkten sind nach den Schwellen bis 2023 befreit und daher
    auch nach denen ab 2024. -/
example : befreitNachKennzahlen bruttoBis2023 nettoBis2023 ⟨2000000000, 4000000000, 200⟩ ⟨2000000000, 4000000000, 200⟩ ⟨2000000000, 4000000000, 200⟩ ⟨2000000000, 4000000000, 200⟩ = true ∧
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨2000000000, 4000000000, 200⟩ ⟨2000000000, 4000000000, 200⟩ ⟨2000000000, 4000000000, 200⟩ ⟨2000000000, 4000000000, 200⟩ = true := by decide

/-- § 246 Abs 1 Z 1 und 2 (Netto gegen Brutto): Bei **denselben** Kennzahlen treffen die Merkmale nach den (niedrigeren) Netto-Schwellen eines Zeitraums auch nach den Brutto-Schwellen zu.
    Die Kennzahlen der beiden Methoden sind in der Wirklichkeit verschieden (Summe gegen Konzern); der Satz sagt nur etwas über die Schwellen. -/
theorem netto_impl_brutto_schwellen (b u a : Nat) :
    (merkmaleZutreffen nettoBis2023 b u a = true → merkmaleZutreffen bruttoBis2023 b u a = true) ∧
    (merkmaleZutreffen nettoAb2024 b u a = true → merkmaleZutreffen bruttoAb2024 b u a = true) :=
  ⟨merkmale_mono_schwellen _ _ schwellen_ordnung.2.2.1 b u a, merkmale_mono_schwellen _ _ schwellen_ordnung.2.2.2 b u a⟩

/-! ## § 246 Abs 2: die Stufe der Befreiung -/

/-- § 246 Abs 2 mit RS0125598: Der Stand der Befreiung ändert sich nur, wenn die Merkmale an zwei aufeinanderfolgenden Stichtagen gleich ausgehen, und dann zum Ergebnis dieser Stichtage. -/
theorem wirksam_aendert_nur_bei_zwei_gleichen (bisher zVorjahr zJahr : Bool) (h : wirksamBefreit bisher zVorjahr zJahr ≠ bisher) :
    zVorjahr = zJahr ∧ zJahr ≠ bisher := by
  unfold wirksamBefreit at h
  by_cases hz : zVorjahr = zJahr
  · simp only [hz, ite_true] at h
    exact ⟨hz, h⟩
  · simp [hz] at h

/-- § 246 Abs 2 mit RS0125598 (*ausgewiesen*, folgt aus der Definition): Stimmen die zwei Stichtage überein, hängt der neue Stand nicht vom bisherigen ab. -/
theorem wirksam_gleich_unabhaengig_von_bisher (bisher bisher' z : Bool) :
    wirksamBefreit bisher z z = wirksamBefreit bisher' z z := by
  simp [wirksamBefreit]

/-- § 246 Abs 2 mit RS0125598: Ein einzelnes abweichendes Geschäftsjahr ändert den Stand in dieser Reihe nie (Stand `z`, Stichtage `z`, `!z`, `z`; andere Reihen folgen aus `wirksam_aendert_nur_bei_zwei_gleichen`): Dass auch das Nichtzutreffen erst nach zwei Jahren wirkt, ist RS0125598, nicht der Wortlaut des Abs 2. War der Stand `z`, und ist ein Jahr `!z` und das nächste wieder `z`, bleibt der Stand
    über beide Jahre `z`. -/
theorem wirksam_einzelnes_abweichendes_jahr (z : Bool) :
    wirksamBefreit z z (!z) = z ∧ wirksamBefreit (wirksamBefreit z z (!z)) (!z) z = z := by
  cases z <;> decide

/-- § 246 Abs 2 mit RS0125598: Nach einem Wechsel hält der neue Stand mindestens ein weiteres Jahr: Hat sich der Stand im Jahr der Stichtage `z`, `z'` geändert (und damit stimmten die Merkmale an beiden überein),
    ändert das nächste Jahr ihn für jedes Ergebnis `z''` des folgenden Stichtags nicht (Lesart des Modells von Abs 2, kein Satz des Gesetzes). -/
theorem wirksam_nach_wechsel_haelt_ein_jahr (bisher z z' : Bool) (h : wirksamBefreit bisher z z' ≠ bisher) (z'' : Bool) :
    wirksamBefreit (wirksamBefreit bisher z z') z' z'' = wirksamBefreit bisher z z' := by
  cases bisher <;> cases z <;> cases z' <;> cases z'' <;> simp_all [wirksamBefreit]

/-- § 246 Abs 3: Ist eines der verbundenen Unternehmen ein Unternehmen von öffentlichem Interesse, ist die Befreiung nach Abs 1 ausgeschlossen, gleich wie die Merkmale ausgehen (*ausgewiesen*, folgt aus der Definition). -/
theorem groessenbefreiung_oeffentliches_interesse (befreit : Bool) : groessenbefreiung true befreit = .ausgeschlossen := by
  simp [groessenbefreiung]

/-! ## § 245: befreiender Konzernabschluss -/

/-- § 245 Abs 2: Die Voraussetzungen des Abs 2 stehen genau dann als „nein“ fest, wenn mindestens eine der fünf verneint ist, auch wenn die anderen offen sind (feststehend schlägt offen). (ausgewiesen: entfaltet die Definition). -/
theorem voraussetzungenAbs2_nein_gdw (z1 z2 z3 z4 z5 : Wertung) :
    voraussetzungenAbs2 z1 z2 z3 z4 z5 = .nein ↔ (z1 = .nein ∨ z2 = .nein ∨ z3 = .nein ∨ z4 = .nein ∨ z5 = .nein) := by
  cases z1 <;> cases z2 <;> cases z3 <;> cases z4 <;> cases z5 <;> decide

/-- § 245 Abs 2 Satz 1 („alle nachstehenden Voraussetzungen“): Die Voraussetzungen stehen genau dann als „ja“ fest, wenn alle fünf bejaht sind. (ausgewiesen: entfaltet die Definition). -/
theorem voraussetzungenAbs2_ja_gdw (z1 z2 z3 z4 z5 : Wertung) :
    voraussetzungenAbs2 z1 z2 z3 z4 z5 = .ja ↔ (z1 = .ja ∧ z2 = .ja ∧ z3 = .ja ∧ z4 = .ja ∧ z5 = .ja) := by
  cases z1 <;> cases z2 <;> cases z3 <;> cases z4 <;> cases z5 <;> decide

/-- § 245 Abs 1 und 2: Fehlt eine Voraussetzung des Abs 2 sicher, ist die Befreiung ausgeschlossen, auch wenn Abs 1 offen ist (feststehend schlägt offen; Abs 3 nicht eingerechnet, es gilt `false`). *Ausgewiesen:* folgt durch Entfalten der Definition. -/
theorem befreiung_ausgeschlossen_bei_abs2_nein (abs1 : Wertung) : befreiung false abs1 .nein = .ausgeschlossen := by
  cases abs1 <;> rfl

/-- § 245 Abs 3: Für eine Gesellschaft im Sinn des § 189a Z 1 lit a (kapitalmarktorientiert) ist die Befreiung ausgeschlossen, gleich wie Abs 1 und 2 ausgehen. *Ausgewiesen:* folgt durch Entfalten der Definition. -/
theorem befreiung_kapitalmarkt_ausgeschlossen (abs1 abs2 : Wertung) : befreiung true abs1 abs2 = .ausgeschlossen := by
  simp [befreiung]

/-- § 245 Abs 1 bis 3: Die Befreiung besteht genau dann, wenn die Gesellschaft nicht kapitalmarktorientiert ist und Abs 1 und Abs 2 bejaht sind. *Ausgewiesen:* folgt durch Entfalten der Definition. -/
theorem befreiung_besteht_gdw (kapitalmarkt : Bool) (abs1 abs2 : Wertung) :
    befreiung kapitalmarkt abs1 abs2 = .besteht ↔ (kapitalmarkt = false ∧ abs1 = .ja ∧ abs2 = .ja) := by
  cases kapitalmarkt <;> cases abs1 <;> cases abs2 <;> decide

/-- § 245 Abs 1 Z 2 (Drittland): Der Anteilsbesitz und die Zustimmung der anderen Anteilsinhaber sind unerheblich; nur das Verlangen der Minderheit oder des Aufsichtsrats zählt. *Ausgewiesen:* folgt durch Entfalten der Definition. -/
theorem voraussetzungAbs1_drittland_unabhaengig (einbezogen : Bool) (a a' : Nat) (z z' : Bool) (v : Wertung) :
    voraussetzungAbs1 einbezogen .drittland a z v = voraussetzungAbs1 einbezogen .drittland a' z' v := by
  cases einbezogen <;> rfl

/-- § 245 Abs 1 Z 1 und Z 2: Ist die Voraussetzung bei Sitz im Drittland sicher erfüllt (niemand hat rechtzeitig verlangt), ist sie es auch bei Sitz in der EU oder im EWR, bei jedem Anteilsbesitz, **bei demselben Verlangen** `v` (in der Wirklichkeit hängt das Verlangen vom Sitz ab, siehe `qualifiziert_eu_impl_drittland`). -/
theorem voraussetzungAbs1_drittland_ja_impl_eu_ja (einbezogen : Bool) (a a' : Nat) (z z' : Bool) (v : Wertung)
    (h : voraussetzungAbs1 einbezogen .drittland a z v = .ja) : voraussetzungAbs1 einbezogen .euOderEwr a' z' v = .ja := by
  have oj : ∀ x : Wertung, Wertung.oder x .ja = .ja := by intro x; cases x <;> rfl
  cases einbezogen
  · simp [voraussetzungAbs1] at h
  · have hv : Wertung.nicht v = .ja := by simpa [voraussetzungAbs1] using h
    simp only [voraussetzungAbs1, Bool.true_eq_false, ite_false, hv, oj]

/-- § 245 Abs 1 Satz 1: Ist das Mutterunternehmen in keinen übergeordneten Konzernabschluss einbezogen, ist die Voraussetzung für jeden Sitz, Anteilsbesitz, jede Zustimmung und jedes Verlangen verneint. *Ausgewiesen:* folgt durch Entfalten der Definition. -/
theorem voraussetzungAbs1_ohne_einbeziehung (sitz : Sitz) (a : Nat) (z : Bool) (v : Wertung) :
    voraussetzungAbs1 false sitz a z v = .nein := by
  cases sitz <;> rfl

end AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen

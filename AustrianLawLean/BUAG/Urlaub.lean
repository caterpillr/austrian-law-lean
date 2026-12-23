import AustrianLawLean.AVG.Fristen
import AustrianLawLean.UrlG.Anspruch

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Urlaubsanspruch, Anwartschaftswoche, Schichturlaub, Verbrauch und Verfall (§§ 4, 4b, 6, 7 BUAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275), § 4 (`NOR40225163`), § 4b (`NOR40144376`), § 6 (`NOR40119892`), § 7 (`NOR40153926`). Eine Abfrage mit `--datum 2027-06-01` liefert für diese vier
Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 4 Abs 1 BUAG:** „Dem Arbeitnehmer gebührt für jedes Kalenderjahr (Urlaubsjahr) ein Urlaubsanspruch. Für Beschäftigungszeiten von 52 Anwartschaftswochen (Anwartschaftsperiode) in einem Kalenderjahr gebührt dem Arbeitnehmer ein Urlaub von 30 Werktagen. Der Urlaubsanspruch erhöht sich auf
  36 Werktage, wenn Beschäftigungszeiten von mindestens 1 040 Anwartschaftswochen erreicht wurden.“
* **§ 4 Abs 1a BUAG:** „Der Anspruch auf Urlaub entsteht im Verhältnis zu den im Urlaubsjahr zurückgelegten Beschäftigungswochen bzw. Teilen von Beschäftigungswochen. Das am Ende des Urlaubsjahres bestehende Urlaubsausmaß ist auf ganze Tage kaufmännisch zu runden.“
* **§ 4b BUAG:** „[…] gebührt für je acht Wochen Schichtarbeit innerhalb der Anwartschaftsperiode (§ 4 Abs. 1) ein zusätzlicher Urlaub von einem Arbeitstag. § 4a gilt sinngemäß.“
* **§ 6 Abs 1 BUAG:** „Als Anwartschaftswoche gilt eine Kalenderwoche, in die an fünf Arbeitstagen Beschäftigungszeiten nach § 5 fallen.“ **Abs 3:** „Beschäftigungszeiten, die wegen des Beginnes oder Endes des Arbeitsverhältnisses bzw. des Zeitraumes nach § 5 lit. c während der Kalenderwoche oder wegen des
  Entfalls von einzelnen Arbeitstagen, an denen keine Entgeltpflicht des Arbeitgebers besteht, keine volle Kalenderwoche umfassen, werden mit solchen anderen Beschäftigungszeiten innerhalb desselben Kalenderjahres zusammengerechnet und daraus entstehende volle Anwartschaftswochen berücksichtigt.“
* **§ 7 Abs 1 BUAG:** „Der Urlaub kann nur während des Bestandes eines Arbeitsverhältnisses verbraucht werden. Er kann in Teilen verbraucht werden, wobei ein Teil mindestens sechs Werktage oder ein Vielfaches davon betragen muss. Der Urlaub kann nur in ganzen Tagen verbraucht werden.“
* **§ 7 Abs 6 BUAG:** „Der Urlaubsanspruch verfällt, wenn der Arbeitnehmer den Urlaub nicht bis zum 31. März des drittfolgenden Jahres nach dem Kalenderjahr, in dem der Urlaubsanspruch entstanden ist, verbraucht hat. Diese Frist verlängert sich bei Inanspruchnahme einer Karenz gemäß dem Väter-Karenzgesetz (VKG),
  BGBl. Nr. 651/1989 oder gemäß dem Mutterschutzgesetz 1979, BGBl. Nr. 22/1979.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BUAG §4" --gericht Justiz --text` (ein Rechtssatz, RS0029058, betrifft die Anrechnung für die Abfertigung, siehe `BUAG.Abfertigung`) und `"BUAG §7"` (ein Rechtssatz). Aus dem Wortlaut:
* **OGH RS0124724** (Norm ABGB § 1435; BUAG § 7): »Im BUAG ist ein Urlaubsvorgriff nicht vorgesehen.« Das Modell kennt keinen Vorgriff: Das Ausmaß folgt allein den zurückgelegten Anwartschaftswochen (`ausmassWerktage`). Der Rest des Rechtssatzes (freiwillige Vereinbarung über Freistellung unter Entgeltfortzahlung)
  ist nicht modelliert.

Zu § 4 Abs 1a und § 6 wurde keine Rechtsprechung gefunden (Abfrage zu § 4 ergab nur RS0029058). Rechtssätze mit Zahlen gibt es nicht; kein Praxisfall.

## Normgeschichte und Materialien (Issue #136, teilweise)

Gelesen an der Quelle (RIS, `ris.py` mit `--datum`, BGBl-PDF, parlament.gv.at):
* **Stammfassung** (BGBl. Nr. 414/1972, Bauarbeiter-Urlaubsgesetz 1972, § 7 Abs 1, Seite 3235): „Der Urlaub kann nur während des Bestandes eines Arbeitsverhältnisses verbraucht werden; er kann in zwei Teilen verbraucht werden, wobei ein Teil mindestens sechs Werktage oder ein Vielfaches hievon betragen muß.“ Der Urlaub betrug damals 18, 24 oder 30 Werktage (§ 4 Abs 1, Seite 3234), also drei, vier oder fünf Wochen. Die Wendung steht seit der Stammfassung im Gesetz; geändert wurden die Zahl der Teile („in zwei Teilen“, später „in Teilen“) und der Satzbau.
* **BGBl. I Nr. 44/2000** (ARÄG 2000, Art 11 Z 6, ausgegeben 7. Juli 2000, in Kraft ab 1. Jänner 2001; RIS-Fassung `NOR40040260`, gültig 2. Juli 2001 bis 31. Dezember 2010): „§ 7 Abs. 1 und 2 lauten: (1) Der Urlaub kann nur während des Bestandes eines Arbeitsverhältnisses verbraucht werden. Er kann in Teilen verbraucht werden, wobei ein Teil mindestens sechs Werktage oder ein Vielfaches davon betragen muss.“ Der Satz „Der Urlaub kann nur in ganzen Tagen verbraucht werden.“ kam später dazu (Fassung `NOR40119893`, 1. Jänner 2011 bis 31. Dezember 2014, Satz 2 wortgleich; der geltende § 7 `NOR40153926` gilt seit 1. Jänner 2015). Das RIS führt für die Zeit vor dem 2. Juli 2001 keine konsolidierte Fassung dieses Paragraphen.
* **Materialien:** Die Regierungsvorlage (91 der Beilagen XXI. GP) enthält die Änderung des § 7 noch nicht. Der Ausschussbericht des Ausschusses für Arbeit und Soziales (189 der Beilagen XXI. GP, Scan Seite 22 von 39, „Zu § 7 Abs. 1 und 2 Bauarbeiter-Urlaubs- und Abfertigungsgesetz“) sagt: „Der Urlaub kann in Teilen verbraucht werden. Ein Urlaubsteil muss – im Hinblick auf den Erholungszweck – jedenfalls mindestens eine Woche (oder ein Vielfaches davon) umfassen; der Rest des Urlaubs kann in kürzeren Teilen, daher auch tageweise, verbraucht werden.“ Materialien binden die Gerichte nicht.
* **Parallelnorm** § 4 Abs 3 UrlG (`NOR40137145`): „Der Urlaub kann in zwei Teilen verbraucht werden, doch muß ein Teil mindestens sechs Werktage betragen.“ Dort steht bei gleichem Satzbau ohne „Vielfaches“ nur die Untergrenze für einen der beiden Teile.
* **Rechtsprechung:** keine. Der OGH hat zu § 7 BUAG nur RS0124724 (Urlaubsvorgriff; Entscheidungen 8 ObA 85/08w, 8 ObA 86/10w, 9 ObA 145/17i, deren Entscheidungstexte weder „Vielfaches“ noch „sechs Werktage“ enthalten); eine Volltextsuche (Justiz, VwGH) nach „Vielfaches“, „sechs Werktage“, „Urlaubsteil“ zusammen mit BUAG ergab keinen einschlägigen Treffer.

## Annahmen (Lesart)

* **Ausmaß im Jahr (§ 4 Abs 1a):** Das Vollausmaß (30 oder 36 Werktage) entsteht „im Verhältnis“ zu den im Urlaubsjahr zurückgelegten Wochen; das Modell rechnet Vollausmaß mal Wochen durch 52, kaufmännisch gerundet auf ganze Tage (`ausmassWerktage`), mit höchstens 52 Wochen. Wann das Vollausmaß 36 gilt, ist Lesart: Das Modell
  nimmt an, dass es genügt, wenn die Summe der Anwartschaftswochen einschließlich der des Urlaubsjahres mindestens 1 040 beträgt (`vollausmass`); der Wortlaut „erreicht wurden“ sagt nicht, ob die Wochen des laufenden Jahres schon zählen.
* **Teilwochen (§ 6 Abs 3):** Teile einer Woche werden zu Arbeitstagen zusammengerechnet, fünf Arbeitstage ergeben eine Anwartschaftswoche (`anwartschaftswochen`); das Gesetz sagt, dass „daraus entstehende volle Anwartschaftswochen“ berücksichtigt werden, den Umrechnungsfaktor fünf nennt es nicht ausdrücklich (Lesart, folgt aus § 6 Abs 1 „an fünf Arbeitstagen“).
* **Teile des Urlaubs (§ 7 Abs 1):** „mindestens sechs Werktage oder ein Vielfaches davon“ wird gelesen als: ein Vielfaches von sechs Werktagen (`teilZulaessig`). Lesart ohne Rechtsprechung (Issue #136, teilweise: Die Materialien zur Fassung BGBl. I Nr. 44/2000 lesen die Stelle anders, siehe die Abschnitte „Normgeschichte und Materialien“ und „Spannungen“; die Gegenlesart „mindestens sechs Werktage“ steht als `teilMindestensEineWoche` daneben, das Modell bleibt bei `teilZulaessig`).
* **Verfall (§ 7 Abs 6):** Der Anspruch verfällt mit Ablauf des 31. März des Jahres `Entstehungsjahr + 3`. Die Rechtsfolge tritt nach § 903 Satz 2 ABGB mit Ablauf des letzten Tages ein; die Verlängerung bei Karenz ist nicht modelliert, weil das Gesetz kein Maß nennt.

## Befunde

* Ein volles Jahr (52 Wochen) gibt das Vollausmaß, nie mehr (`ausmass_hoechstens_vollausmass`), jede weitere Woche nie weniger Urlaub (`ausmass_monoton`); mit weniger als 52 Wochen ist es proportional und kaufmännisch gerundet (`beispiel_ausmass`: 26 Wochen ergeben 15 Werktage, 13 Wochen 8 Werktage, 1 Woche 1 Werktag).
* Der Schichturlaub steigt in Schritten zu je acht Wochen, bei 52 Wochen sind es sechs Arbeitstage (`schichturlaub_je_acht_wochen`).
* Der Urlaub nach BUAG verfällt am 31. März des drittfolgenden Jahres, der Urlaub nach UrlG verjährt zwei Jahre nach dem Ende des Urlaubsjahres: Für Urlaub aus 2026 endet die Frist nach UrlG am Sonntag, 31. Dezember 2028; wegen Neujahr genügt die Klage am 2. Jänner 2029, danach ist er verjährt, wenn der Arbeitgeber darauf hingewiesen hat (`UrlG.Verjaehrung.verjaehrt`, Lesart zum freien letzten Tag dort; ohne Hinweis `AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt`), nach BUAG noch bis 31. März 2029 verbrauchbar (`buag_laenger_als_urlg`).

## Spannungen

### Ein Urlaubsteil nach § 7 Abs 1 BUAG: Vielfaches von sechs Werktagen oder mindestens eine Woche?
**Art:** Materialien

**Wortlaut:** § 7 Abs 1 BUAG (`NOR40153926`, seit BGBl. I Nr. 44/2000 gleich): „Er kann in Teilen verbraucht werden, wobei ein Teil mindestens sechs Werktage oder ein Vielfaches davon betragen muss.“

**Materialien:** Ausschussbericht 189 der Beilagen XXI. GP (ARÄG 2000), Scan Seite 22 von 39: „Ein Urlaubsteil muss – im Hinblick auf den Erholungszweck – jedenfalls mindestens eine Woche (oder ein Vielfaches davon) umfassen; der Rest des Urlaubs kann in kürzeren Teilen, daher auch tageweise, verbraucht werden.“ Die Stammfassung (BGBl. Nr. 414/1972, § 7 Abs 1) und die Parallelnorm § 4 Abs 3 UrlG sprechen ebenfalls von „ein Teil“ mit Untergrenze sechs Werktage. Rechtsprechung dazu wurde nicht gefunden. Die Materialien binden die Gerichte nicht, und der Wortlaut lässt auch die engere Lesart (jeder Teil ein Vielfaches von sechs) zu.

**Modell:** `teilZulaessig` folgt der engen Lesart (jeder Teil ist ein Vielfaches von sechs Werktagen, 8 Werktage in einem Stück sind nicht zulässig); `teilMindestensEineWoche` bildet die Lesart der Materialien vereinfacht ab (ein Teil von mindestens sechs Werktagen, 8 Werktage sind zulässig). Die Materialien verlangen die Untergrenze nur für einen Teil („ein Urlaubsteil“, „der Rest“); ob dieser eine Teil selbst ein Vielfaches sein muss, sagen auch sie nicht eindeutig („(oder ein Vielfaches davon)“). Der Unterschied zeigt sich bei 8 Werktagen: `beispiel_lesarten_teil`. Die weitere Aussage der Materialien, dass der Rest des Urlaubs in kürzeren Teilen, auch tageweise, genommen werden kann, ist nicht modelliert (das Modell beurteilt nur einen einzelnen Teil).

## Nicht modelliert

* § 6 Abs 2 (Anwartschaftswoche auch bei anderer Verteilung der Normalarbeitszeit auf weniger oder mehr als fünf Arbeitstage: das Modell zählt Wochen und Arbeitstage als gegeben), die Verlängerung des Verfalls bei Karenz (§ 7 Abs 6 Satz 2), die Verbrauchsvereinbarung (§ 7 Abs 2 bis 4: Einvernehmen, Antritt nach sechs Wochen), Erkrankung im Urlaub (Abs 3), die Aufzeichnungen (Abs 7), § 4a (Verlust bei Zuschlagsrückständen, acht Zuschlagszeiträume), § 4 Abs 3 und 4 (Anrechnung von Zeiten wie Zivildienst für die Bemessung der Urlaubsdauer), § 5 (Beschäftigungszeiten).
* Der Zusatzurlaub für Schichtarbeit im Einzelnen (Dreischicht und Zweischicht über neun Stunden; welche Betriebe nach § 2 Abs 1a erfasst sind); das Modell nimmt die Wochen Schichtarbeit als gegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4b, 6, 7 BUAG (Urlaubsausmaß, Anwartschaftswochen, Schichturlaub, Verbrauch und Verfall), OGH RS0124724 | `ausmass_hoechstens_vollausmass`, `ausmass_monoton`, `ausmass_volles_jahr`, `schichturlaub_je_acht_wochen`, `teilwochen_monoton`, `verbraucht_nie_verfallen`, `buag_laenger_als_urlg`

namespace AustrianLawLean.BUAG.Urlaub

open AustrianLawLean.AVG.Fristen (Datum tagNr)

/-! ## § 4 Abs 1 und 1a: Ausmaß -/

/-- § 4 Abs 1: Das Vollausmaß des Urlaubs in Werktagen: 30, ab 1 040 erreichten Anwartschaftswochen (Summe einschließlich des Urlaubsjahres, Lesart) 36. -/
def vollausmass (anwartschaftswochenGesamt : Nat) : Nat :=
  if 1040 ≤ anwartschaftswochenGesamt then 36 else 30

/-- § 4 Abs 1 Satz 2 und Abs 1a: Das Urlaubsausmaß in Werktagen, das im Urlaubsjahr aus `wochen` Anwartschaftswochen entsteht (höchstens 52 zählen): das Vollausmaß mal Wochen durch 52, kaufmännisch auf ganze Tage gerundet (halbe Tage werden aufgerundet). -/
def ausmassWerktage (anwartschaftswochenGesamt wochen : Nat) : Nat :=
  (2 * (vollausmass anwartschaftswochenGesamt * min wochen 52) + 52) / 104

/-- Befund (§ 4 Abs 1): Das Ausmaß übersteigt nie das Vollausmaß. -/
theorem ausmass_hoechstens_vollausmass (g w : Nat) : ausmassWerktage g w ≤ vollausmass g := by
  unfold ausmassWerktage
  have h1 : min w 52 ≤ 52 := Nat.min_le_right _ _
  have h2 : vollausmass g * min w 52 ≤ vollausmass g * 52 := Nat.mul_le_mul_left _ h1
  have h3 : (2 * (vollausmass g * min w 52) + 52) < 104 * (vollausmass g + 1) := by
    have h4 : vollausmass g * 52 = 52 * vollausmass g := Nat.mul_comm _ _
    omega
  exact Nat.lt_succ_iff.mp (Nat.div_lt_of_lt_mul h3)

/-- Befund (§ 4 Abs 1a): Jede weitere Anwartschaftswoche im Jahr bringt nie weniger Urlaub (schwach monoton). -/
theorem ausmass_monoton (g : Nat) {w w' : Nat} (h : w ≤ w') : ausmassWerktage g w ≤ ausmassWerktage g w' := by
  unfold ausmassWerktage
  apply Nat.div_le_div_right
  have : min w 52 ≤ min w' 52 := by omega
  have h2 : vollausmass g * min w 52 ≤ vollausmass g * min w' 52 := Nat.mul_le_mul_left _ this
  omega

/-- Befund (§ 4 Abs 1 Satz 2): 52 Anwartschaftswochen geben das Vollausmaß (30 bzw. 36 Werktage). -/
theorem ausmass_volles_jahr (g : Nat) : ausmassWerktage g 52 = vollausmass g := by
  unfold ausmassWerktage vollausmass
  split <;> simp

/-- Beispiele (Nicht-Leerheit): 52 Wochen ergeben 30 Werktage (weniger als 1 040 Wochen insgesamt), 26 Wochen 15, 13 Wochen 8 (7,5 aufgerundet), 1 Woche 1 (0,58 aufgerundet), 0 Wochen 0; mit 1 040 Wochen insgesamt ergeben 52 Wochen 36 Werktage, 26 Wochen 18,
    mehr als 52 Wochen im Jahr zählen nicht. -/
theorem beispiel_ausmass :
    ausmassWerktage 100 52 = 30 ∧ ausmassWerktage 100 26 = 15 ∧ ausmassWerktage 100 13 = 8 ∧ ausmassWerktage 100 1 = 1 ∧ ausmassWerktage 100 0 = 0 ∧
    ausmassWerktage 1040 52 = 36 ∧ ausmassWerktage 1040 26 = 18 ∧ ausmassWerktage 1040 60 = 36 ∧ ausmassWerktage 1039 52 = 30 := by
  decide

/-! ## § 4b: Zusatzurlaub für Schichtarbeit -/

/-- § 4b: Je acht Wochen Schichtarbeit innerhalb der Anwartschaftsperiode ein Arbeitstag zusätzlicher Urlaub (ganze Achtwochenblöcke). -/
def schichtZusatzArbeitstage (wochenSchichtarbeit : Nat) : Nat := wochenSchichtarbeit / 8

/-- Befund (§ 4b): Der Schichturlaub steigt mit der Dauer nie ab und bei 52 Wochen sind es sechs Arbeitstage; 7 Wochen geben noch keinen. -/
theorem schichturlaub_je_acht_wochen :
    schichtZusatzArbeitstage 52 = 6 ∧ schichtZusatzArbeitstage 7 = 0 ∧ schichtZusatzArbeitstage 8 = 1 ∧ schichtZusatzArbeitstage 16 = 2 ∧
    (∀ a b, a ≤ b → schichtZusatzArbeitstage a ≤ schichtZusatzArbeitstage b) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  intro a b h
  exact Nat.div_le_div_right h

/-! ## § 6: Anwartschaftswoche -/

/-- § 6 Abs 1 und 3: Die Zahl der Anwartschaftswochen aus vollWochen Wochen mit Beschäftigung an fünf Arbeitstagen und teilArbeitstage Arbeitstagen aus unvollständigen Wochen (innerhalb desselben Kalenderjahres): fünf Arbeitstage ergeben eine Woche (Lesart). -/
def anwartschaftswochen (vollWochen teilArbeitstage : Nat) : Nat := vollWochen + teilArbeitstage / 5

/-- Befund (§ 6 Abs 3): Teilwochen können nie Wochen wegnehmen: mehr Arbeitstage in Teilwochen geben nie weniger Anwartschaftswochen. -/
theorem teilwochen_monoton (w : Nat) {t t' : Nat} (h : t ≤ t') : anwartschaftswochen w t ≤ anwartschaftswochen w t' := by
  unfold anwartschaftswochen
  have := Nat.div_le_div_right (c := 5) h
  omega

/-- Beispiele (§ 6 Abs 3): 10 volle Wochen und 12 Arbeitstage aus Teilwochen ergeben 12 Anwartschaftswochen; 4 Arbeitstage ergeben keine zusätzliche. -/
theorem beispiel_teilwochen : anwartschaftswochen 10 12 = 12 ∧ anwartschaftswochen 10 4 = 10 ∧ anwartschaftswochen 0 5 = 1 := by
  decide

/-! ## § 7: Verbrauch und Verfall -/

/-- § 7 Abs 1 Satz 2: Ein Teil des Urlaubs hat mindestens sechs Werktage oder ein Vielfaches davon zu betragen (Lesart: ein Vielfaches von sechs Werktagen). -/
def teilZulaessig (werktage : Nat) : Bool := decide (0 < werktage ∧ werktage % 6 = 0)

/-- § 7 Abs 1 Satz 2, Gegenlesart (Issue #136): Ein Teil des Urlaubs hat mindestens sechs Werktage zu betragen, also mindestens eine Woche. Vereinfachte Fassung der Materialien (189 der Beilagen XXI. GP): „jedenfalls mindestens eine Woche (oder ein Vielfaches davon)“, „der Rest des Urlaubs kann in kürzeren Teilen, daher auch tageweise, verbraucht werden“; ein Stück von 8 Werktagen ist danach möglich. Ob der eine Teil selbst ein Vielfaches sein muss, lassen die Materialien offen. Das Modell nimmt die Gegenlesart nicht als Maßstab, sie steht zum Vergleich neben `teilZulaessig`. -/
def teilMindestensEineWoche (werktage : Nat) : Bool := decide (6 ≤ werktage)

/-- Befund (Issue #136): Die enge Lesart `teilZulaessig` ist strenger als die Lesart der Materialien: Jeder Teil, den `teilZulaessig` zulässt, genügt auch `teilMindestensEineWoche`. Die Umkehrung gilt nicht (siehe `beispiel_lesarten_teil`). -/
theorem teilZulaessig_impl_mindestens (w : Nat) (h : teilZulaessig w = true) : teilMindestensEineWoche w = true := by
  simp only [teilZulaessig, teilMindestensEineWoche, decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel aus Issue #136 an der Grenze, beide Lesarten: 8 Werktage in einem Stück sind nach der engen Lesart (Vielfaches von sechs) nicht zulässig, nach der Lesart der Materialien (mindestens sechs) schon; 6 und 12 sind nach beiden zulässig, 5 nach keiner. -/
theorem beispiel_lesarten_teil :
    teilZulaessig 8 = false ∧ teilMindestensEineWoche 8 = true ∧
    teilZulaessig 6 = true ∧ teilMindestensEineWoche 6 = true ∧
    teilZulaessig 12 = true ∧ teilMindestensEineWoche 12 = true ∧
    teilZulaessig 5 = false ∧ teilMindestensEineWoche 5 = false := by
  decide

/-- § 7 Abs 6: Der letzte Tag, an dem der Urlaub aus einem Anspruch, der im Jahr `entstehungsjahr` entstanden ist, noch verbraucht werden kann: der 31. März des drittfolgenden Jahres. -/
def verfallstag (entstehungsjahr : Nat) : Datum := ⟨entstehungsjahr + 3, 3, 31⟩

/-- § 7 Abs 6, § 903 Satz 2 ABGB: Ob ein am Tag `heute` nicht verbrauchter Anspruch aus dem Jahr `entstehungsjahr` verfallen ist: ab dem Tag nach dem 31. März (ohne Karenz). -/
def verfallen (entstehungsjahr : Nat) (verbraucht : Bool) (heute : Nat) : Bool :=
  !verbraucht && decide ((verfallstag entstehungsjahr).toTag < heute)

/-- Befund (§ 7 Abs 6): Wer den Urlaub rechtzeitig verbraucht hat, hat nie einen verfallenen Anspruch. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verbraucht_nie_verfallen (j h : Nat) : verfallen j true h = false := by
  simp [verfallen]

/-- Beispiele (§ 7): 6 und 12 Werktage sind zulässige Teile, 5, 7 und 0 nicht. Anspruch aus 2026: Am 31. März 2029 noch nicht verfallen, am 1. April 2029 verfallen. -/
theorem beispiel_verbrauch :
    teilZulaessig 6 = true ∧ teilZulaessig 12 = true ∧ teilZulaessig 5 = false ∧ teilZulaessig 7 = false ∧ teilZulaessig 0 = false ∧
    verfallen 2026 false (tagNr 2029 3 31) = false ∧ verfallen 2026 false (tagNr 2029 4 1) = true ∧ verfallen 2026 true (tagNr 2029 4 1) = false := by
  decide

/-- Befund (Vergleich mit UrlG): Urlaub aus 2026 ist nach der Frist des UrlG am 3. Jänner 2029 verjährt (am 2. Jänner noch nicht, weil der 31. Dezember 2028 ein Sonntag ist), nach dem BUAG am 3. Jänner 2029 noch nicht verfallen (Verfall erst nach dem 31. März 2029). -/
theorem buag_laenger_als_urlg :
    UrlG.Verjaehrung.verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ none false = .nein ∧
    UrlG.Verjaehrung.verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none false = .ja ∧
    verfallen 2026 false (tagNr 2029 1 3) = false := by
  decide +kernel

end AustrianLawLean.BUAG.Urlaub

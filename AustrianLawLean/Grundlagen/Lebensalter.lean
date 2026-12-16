import AustrianLawLean.Grundlagen.Datum

/-!
# Lebensalter und Vollendung von Lebensjahren (§§ 902, 903 ABGB)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 902 ABGB: NOR12018626, § 903 ABGB: NOR12018627.

§ 902 Abs 2 ABGB: „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen
Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des
Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat
fehlt, auf den letzten Tag dieses Monats.“

§ 903 ABGB: „Ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang
dieses Tages erworben. Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines
Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein. […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Der Datumstyp `Datum`, `folgetag` und die Tageszählung liegen im Kalendermodul `Grundlagen/Datum.lean`.

## Rechtsprechung

* **OGH RS0103987** (11Os85/96; 11Os86/96; 12Ns33/22g, `ECLI:AT:OGH0002:1996:RS0103987`):
  „Die Strafmündigkeit beginnt mit dem Ende jenes Tages, an dem das 14. Lebensjahr vollendet wird,
  also mit Ablauf des 14. Geburtstages.“
* **VwGH 95/08/0240** (Rechtssatz, 19. 3. 1996, `ECLI:AT:VWGH:1996:1995080240.X02`; ebenso 94/08/0041):
  „Nach dem der Verkehrsauffassung entsprechenden allgemeinen Sprachgebrauch ist der Tag der Geburt der
  erste Tag des ersten Lebensjahres des Kindes, der zweite Geburtstag als der erste Tag des dritten
  Lebensjahres. Demnach ist das zweite Lebensjahr des Kindes mit Ablauf des dem zweiten Geburtstag
  VORANGEHENDEN Tages vollendet.“ Und: „in die Berechnung von Fristen in Dauerschuldverhältnissen (zB
  Mietverhältnissen und Arbeitsverhältnissen) und betreffend Dauerzustände (Ersitzungsbesitz, aber auch
  das Alter) der fristauslösende Tag einzubeziehen ist“. Das ist derselbe Zeitpunkt wie der Anfang des
  Geburtstags (`vollendetAmAnfang`).
* **VwGH 84/03/0354, Rechtssatz zu § 4 Abs 1 VStG** (13. 3. 1985, `ECLI:AT:VWGH:1985:1984030354.X01`):
  „Die Strafmündigkeit tritt erst am Tag NACH dem 14. Geburtstag ein. Eine am Geburtstag begangene Tat
  ist daher noch nicht strafbar.“ Ein Rechtssatz zu Ra 2024/01/0281 (12. 3. 2026) sagt nur: „Personen,
  die zur Tatzeit das 14. Lebensjahr vollendet haben, sind gemäß § 4 Abs. 1 VStG grundsätzlich
  deliktsfähig (vgl. VwGH 13.3.1985, 84/03/0354).“ Er verweist auf dieselbe Entscheidung und
  widerspricht ihr nicht.
* **VwGH 84/03/0354** (Rechtssatz, 13. 3. 1985, `ECLI:AT:VWGH:1985:1984030354.X02`, Stammrechtssatz
  aus 2601/77): „Ein Lebensjahr wird am Geburtstag vollendet, sodaß der an die Vollendung des
  Geburtsjahres anknüpfende Rechtsverlust erst mit Ende dieses Tages (24 Uhr) eintritt“. Das gilt für
  Rechtsverlust und entspricht § 903 Satz 2 ABGB und der Lesart des OGH zum JGG; VwGH 95/08/0240
  weicht für das Alter als Dauerzustand davon ab.
* **OGH RS0117587** (1Ob9/03k; 10ObS90/20p; 10ObS184/21p, `ECLI:AT:OGH0002:2003:RS0117587`):
  „Der Ablauf einer materiell-rechtlichen Frist des Verwaltungsrechts ist an sich in analoger Anwendung
  der §§ 902f ABGB zu ermitteln, soweit es an spezifischen verwaltungsrechtlichen Regeln mangelt.“

## Spannungen

### Vollendung des Lebensjahres: Der VwGH rechnet für § 4 Abs 1 VStG erst ab dem Tag nach dem Geburtstag, anderswo mit Ablauf des Vortags
**Art:** Gerichte

**Wortlaut:** § 4 Abs 1 VStG: „Nicht strafbar ist, wer zur Zeit der Tat das 14. Lebensjahr noch nicht zurückgelegt hat.“ (`NOR40034169`). §§ 902 Abs 2, 903 Satz 1 ABGB (siehe oben, `NOR12018626`, `NOR12018627`): Das Fristende fällt auf den Tag, der dem Tag des Ereignisses entspricht; ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird „mit dem Anfang dieses Tages erworben“.

**Rechtsprechung:** VwGH 84/03/0354, 13. 3. 1985 (Rechtssatz X01, `ECLI:AT:VWGH:1985:1984030354.X01`, https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Vwgh&Dokumentnummer=JWR_1984030354_19850313X01): „Die Strafmündigkeit tritt erst am Tag NACH dem 14. Geburtstag ein. Eine am Geburtstag begangene Tat ist daher noch nicht strafbar.“ Im Erkenntnis (`JWT_1984030354_19850313X00`): „Ein Lebensjahr wird am Geburtstag vollendet, wobei ein an die Vollendung des Geburtsjahres anknüpfender Rechtsverlust erst mit Ende dieses Tages (24.00 Uhr) eintritt. (Vgl. das hg. Erkenntnis vom 29. September 1978, Zl. 2601/77.) Auch nach den gleichgelagerten Bestimmungen des Jugendgerichtsgesetzes wird ein Unmündiger erst am Tage nach seinem 14. Geburtstag strafmündig, da die Frist nicht a momento ad momentum, sondern nach dem Kalenderjahr zu berechnen ist.“ VwGH 95/08/0240, 19. 3. 1996 (Rechtssatz X02, `ECLI:AT:VWGH:1996:1995080240.X02`, https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Vwgh&Dokumentnummer=JWR_1995080240_19960319X02; Fristende nach Karenzurlaubserweiterungsgesetz und AlVG): „Demnach ist das zweite Lebensjahr des Kindes mit Ablauf des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet. Mit diesem Zeitpunkt endet aber auch die durch die Wendung „zwei Jahre vom Tag der Geburt des Kindes an“ bestimmte Frist des § 31 AlVG, weil in die Berechnung von Fristen in Dauerschuldverhältnissen (zB Mietverhältnissen und Arbeitsverhältnissen) und betreffend Dauerzustände (Ersitzungsbesitz, aber auch das Alter) der fristauslösende Tag einzubeziehen ist und die Frist daher um 0,00 Uhr des nach § 902 Abs 2 ABGB errechneten letzten Tages endet (anders E 29.9.1978, 2601/1977, VwSlg 5301 F/1978, ergangen zu § 5 Abs 1 FamLAG).“ Zu § 4 VStG äußert sich 95/08/0240 nicht; 2601/77 ist der Stammrechtssatz, auf den 84/03/0354 verweist. Zum JGG: OGH RS0103987 (`ECLI:AT:OGH0002:1996:RS0103987`): „Die Strafmündigkeit beginnt mit dem Ende jenes Tages, an dem das 14. Lebensjahr vollendet wird, also mit Ablauf des 14. Geburtstages.“ Beide Erkenntnisse des VwGH ergingen in verschiedenen Rechtsgebieten (Verwaltungsstrafrecht; Arbeitslosenversicherung und Karenzurlaub). Eine Entscheidung, die 84/03/0354 zu § 4 VStG aufgibt oder bestätigt, wurde nicht gefunden (RIS, 5. 12. 2026).

**Modell:** Das Modell rechnet Mindestalter zivilrechtlich mit dem Anfang des Geburtstags (`vollendetAmAnfang`, entspricht dem Ablauf des Vortags nach 95/08/0240). Für die Strafmündigkeit gilt die tagesgenaue Regel nach 84/03/0354 und OGH RS0103987 (`vollendetNachAblauf`; `JGG.Strafmuendigkeit.strafmuendigAmTag`, `WrJSchG.strafmuendigAmTag`); das ganzzahlige `WrJSchG.strafmuendig` bleibt ein bloßes Mindestalter. Ob 84/03/0354 oder 95/08/0240 für Pflichten „bis zur Vollendung“ gilt, bleibt offen. Der Unterschied am Beispiel: `vwgh_84_03_0354_ne_95_08_0240` (am 14. Geburtstag ist das Lebensjahr nach `vollendetAmAnfang` vollendet, nach `vollendetNachAblauf` nicht; die Höchstgrenze endet entsprechend am Geburtstag oder erst am Tag danach).

## Befunde

* Wann jemand ein Lebensjahr „vollendet“ hat, hängt vom Rechtsgebiet ab: Für den Erwerb von Rechten
  im Zivilrecht (§ 903 Satz 1 ABGB) zählt der **Anfang** des Geburtstags (`vollendetAmAnfang`), im
  Jugendstrafrecht nach OGH RS0103987 erst der **Ablauf** des Geburtstags, also der Tag danach
  (`vollendetNachAblauf`). Genau am 14. Geburtstag ist man zivilrechtlich schon mündig, nach dem JGG
  aber noch nicht strafmündig (`geburtstag_zivil_vs_jgg`).
* **Die Konvention des Repositories (Stand 5. 12. 2026, Querschnittsreview):** Alle Module, die eine
  Mindestaltersgrenze oder ‚ab Vollendung des n. Lebensjahres‘ aus einem Geburtsdatum berechnen,
  verwenden `vollendetAmAnfang` beziehungsweise `lebensalter`: Am Geburtstag gilt das Alter schon. Das
  ist der Zeitpunkt „mit Ablauf des Vortags“ (VwGH 95/08/0240, gleicher Zeitpunkt wie der Anfang des
  Geburtstags nach § 903 Satz 1 ABGB). Nur die Strafmündigkeit im JGG hat wegen OGH RS0103987 eine
  eigene Regel (`vollendetNachAblauf`, Ablauf des Geburtstags). Für Höchstgrenzen (‚bis zur Vollendung
  des n. Lebensjahres‘) nutzen die Module `!vollendetAmAnfang`, das heißt, die Rechtsfolge endet schon am
  Geburtstag. Das trägt VwGH 95/08/0240 (das Alter als Dauerzustand: der fristauslösende Tag zählt mit);
  der ältere VwGH 84/03/0354 (Stammrechtssatz aus 2601/77, zu § 5 FamLAG) ließ den Rechtsverlust erst
  mit dem Ende des Geburtstags eintreten, und 95/08/0240 nennt 2601/77 ausdrücklich als abweichend.
  **Issue 81 (gelöst für § 4 Abs 1 VStG):** Für die Verwaltungsstrafmündigkeit (§ 4 Abs 1 VStG) liegt eine
  Fundstelle vor (VwGH 84/03/0354, Rechtssatz X01, siehe oben): Sie tritt erst am Tag nach dem 14.
  Geburtstag ein, wie im JGG. Das **widerspricht** der Konvention (14 am Geburtstag) für
  das ganzzahlige Alter in `WrJSchG.strafmuendig` und `Altersgrenzen.verwaltungsstrafmuendig`;
  dort ist es als Mindestalter (notwendige Bedingung) vermerkt, und die tagesgenaue Regel steht in
  `WrJSchG.strafmuendigAmTag` (`am_vierzehnten_geburtstag_straflos`). Für die Wehrpflicht (WG 2001), die
  Ausbildungspflicht (APflG) und die Jugendschutzgesetze wurde bei VwGH, VfGH und OGH (RIS, Abfrage
  5. Dezember 2026) keine Entscheidung zur Geburtstagsfrage gefunden. Die Regel für das Ende einer
  Pflicht ‚bis zur Vollendung‘ bleibt zwischen 84/03/0354 (Ende des Geburtstags) und 95/08/0240
  (Ablauf des Vortags) ungeklärt.
* **Stichtage wie ‚bis zum 31. August vollendet‘ (`vollendetBisAblauf`):** Wer ein Lebensjahr
  ‚bis zum‘ Tag `d` vollendet haben muss, hat es spätestens mit dem Ablauf von `d` vollendet, also
  spätestens am Anfang des Tages danach. Für den 31. August heißt das: Geburtstag am oder vor dem
  1. September (`bis_31_august`). Wer am 1. September geboren ist, vollendet das Lebensjahr mit Ablauf
  des 31. August und erfüllt damit ‚bis zum 31. August vollendet‘ (`vollendetBisAblauf_erster_september`).
* Schalttag-Regel (§ 902 Abs 2 letzter Halbsatz ABGB): Wer am 29. Februar geboren ist, vollendet ein
  Lebensjahr in einem Nicht-Schaltjahr am **28. Februar**, weil der 29. Februar in diesem Monat fehlt
  (`schaltjahr_29_februar`).
* `lebensalter geb stichtag` entspricht exakt der Frage, welche Geburtstage bis zum Stichtag erreicht
  wurden (`lebensalter_charakterisierung`), und steigt mit späterem Stichtag nie ab (`lebensalter_monoton`).
* **Allaussagen zum Wechselpunkt (für jedes gültige Geburtsdatum und jeden gültigen Stichtag nicht vor der Geburt, nicht nur Beispiele; `lebensalter_jahresdifferenz` gilt ohne jede Voraussetzung):**
  Das Lebensalter ist genau `n` vom `n`-ten Geburtstag (einschließlich) bis zum `(n+1)`-ten (ausschließlich)
  (`lebensalter_wechselpunkt`), am `n`-ten Geburtstag selbst also `n` (`lebensalter_am_geburtstag`; auch bei
  Schalttagskindern, deren Geburtstag im Nicht-Schaltjahr der 28. Februar ist). Es weicht von der Differenz der
  Kalenderjahre um höchstens eins nach unten ab (`lebensalter_jahresdifferenz`) und steigt von einem Tag zum
  Folgetag um höchstens ein Jahr (`lebensalter_hoechstens_ein_jahr_je_tag`). Für das Prädikat der Ablaufregel nach OGH RS0103987
  gilt: `vollendetNachAblauf` ist genau dann wahr, wenn der Folgetag des Geburtstags am oder vor dem Stichtag liegt (`nach_ablauf_gdw_folgetag`). Das sind
  Folgerungen aus den Modelldefinitionen (**ausgewiesen**, nicht neu aus dem Gesetz begründet; die Lesart steckt in den Definitionen);
  Hilfssätze: `lt_iff_le_folgetag`, `folgetag_gueltig`, `lt_folgetag`, `geburtstag_streng_monoton`, `geburtstag_null`.

## Nicht modelliert

* Uhrzeiten innerhalb eines Tages (etwa Geburtsstunde oder Tatzeitpunkt am Geburtstag). Das Modell
  rechnet in ganzen Kalendertagen.
* Sonn- und Feiertagsregelung des § 903 Satz 3 ABGB (gilt für Erklärungen und Leistungen, nicht für
  den Erwerb von Lebensalter).
* Zeitzonen und historische Kalenderwechsel (das Modell verwendet den gregorianischen Kalender).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

namespace Datum

/-- Der `n`-te Geburtstag nach § 902 Abs 2 ABGB: derselbe Monat und derselbe Tag im Jahr
    `geb.jahr + n`; fehlt dieser Tag im Monat (29. Februar in einem Nicht-Schaltjahr), der letzte Tag
    dieses Monats (28. Februar). -/
def geburtstag (geb : Datum) (n : Nat) : Datum :=
  let j := geb.jahr + n
  let t := min geb.tag (tageImMonat j geb.monat)
  ⟨j, geb.monat, t⟩

/-- Ein Geburtstag eines gültigen Geburtsdatums ist wieder ein gültiges Datum. -/
theorem geburtstag_gueltig (geb : Datum) (n : Nat) (h : geb.gueltig = true) :
    (geburtstag geb n).gueltig = true := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  dsimp only [geburtstag]
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]
  have h1 : 1 ≤ tageImMonat (geb.jahr + n) geb.monat := by
    match hm : geb.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [tageImMonat]
    | 4 | 6 | 9 | 11 => simp [tageImMonat]
    | 2 => simp [tageImMonat]; split <;> omega
    | 0 => omega
    | k + 13 => omega
  exact ⟨⟨⟨h.1.1.1, h.1.1.2⟩, by omega⟩, Nat.min_le_right _ _⟩

/-- Außer im Februar fällt der Geburtstag auf denselben Tag des Monats wie die Geburt (für ein gültiges
    Geburtsdatum). -/
theorem geburtstag_tag_eq (geb : Datum) (n : Nat) (hg : geb.gueltig = true) (hne : geb.monat ≠ 2) :
    (geburtstag geb n).tag = geb.tag := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have h := hg.2
  dsimp only [geburtstag]
  apply Nat.min_eq_left
  match hm : geb.monat with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm, tageImMonat] at h ⊢; omega
  | 4 | 6 | 9 | 11 => simp [hm, tageImMonat] at h ⊢; omega
  | 2 => exact absurd hm hne
  | 0 => omega
  | k + 13 => omega

/-- Spätere Geburtstage liegen kalendarisch später (oder gleich, wenn `m = n`). -/
theorem geburtstag_monoton (geb : Datum) {m n : Nat} (hmn : m ≤ n) :
    le (geburtstag geb m) (geburtstag geb n) = true := by
  by_cases heq : m = n
  · subst heq
    simp [le]
  · have hlt : geb.jahr + m < geb.jahr + n := by omega
    simp [le, geburtstag, hlt]

/-- § 902 Abs 2 + § 903 Satz 1 ABGB: Ist das `n`-te Lebensjahr am `stichtag` (mit Beginn des
    Geburtstages) vollendet? -/
def vollendetAmAnfang (geb stichtag : Datum) (n : Nat) : Bool :=
  le (geburtstag geb n) stichtag

/-- OGH RS0103987 (JGG): Ist das `n`-te Lebensjahr am `stichtag` bereits *mit Ablauf* des `n`-ten
    Geburtstages vollendet (also erst ab dem Tag nach dem Geburtstag)? -/
def vollendetNachAblauf (geb stichtag : Datum) (n : Nat) : Bool :=
  lt (geburtstag geb n) stichtag

/-- Ist das `n`-te Lebensjahr „bis zum Tag `d`“ vollendet, das heißt spätestens mit dem Ablauf von `d`
    (nach VwGH 95/08/0240 vollendet man das Lebensjahr mit Ablauf des Vortags des Geburtstags)? Das ist
    gleichwertig mit `vollendetAmAnfang geb (folgetag d) n`. Verwenden, wo das Gesetz einen Stichtag mit
    „bis zum“ nennt (Art. 5 Abs 1 der Elementarpädagogik-Vereinbarung: „bis zum 31. August“). -/
def vollendetBisAblauf (geb d : Datum) (n : Nat) : Bool :=
  le (geburtstag geb n) (folgetag d)

/-- Vollendete Lebensjahre am `stichtag` nach der zivilrechtlichen Regel (§ 903 Satz 1 ABGB: ab
    Beginn des Geburtstags). Liegt der Stichtag vor der Geburt, ist das Ergebnis 0. -/
def lebensalter (geb stichtag : Datum) : Nat :=
  if stichtag.jahr ≤ geb.jahr then 0
  else
    let diff := stichtag.jahr - geb.jahr
    if le (geburtstag geb diff) stichtag then diff else diff - 1

/-- Wer das `n`-te Lebensjahr nach Ablauf des Geburtstags vollendet hat, hat es erst recht am Anfang
    dieses Tages vollendet. -/
theorem nach_ablauf_impliziert_am_anfang (geb stichtag : Datum) (n : Nat)
    (h : vollendetNachAblauf geb stichtag n = true) :
    vollendetAmAnfang geb stichtag n = true := by
  simp only [vollendetNachAblauf, vollendetAmAnfang, lt, le, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-- Genau am `n`-ten Geburtstag gilt das Lebensjahr nach § 903 Satz 1 ABGB bereits als vollendet,
    nach der Ablaufregel (OGH RS0103987 für das JGG) aber noch nicht. -/
theorem am_geburtstag_unterschied (geb : Datum) (n : Nat) :
    vollendetAmAnfang geb (geburtstag geb n) n = true ∧
    vollendetNachAblauf geb (geburtstag geb n) n = false := by
  simp [vollendetAmAnfang, vollendetNachAblauf, le, lt]

/-- Spannung (VwGH 84/03/0354 gegen VwGH 95/08/0240): Am 14. Geburtstag (15. Mai 2026) ist das 14.
    Lebensjahr mit Ablauf des Vortags vollendet (`vollendetAmAnfang`), nach 84/03/0354 aber erst am Tag
    danach (`vollendetNachAblauf`). Für eine Pflicht „bis zur Vollendung“ heißt das: Sie endet nach
    `vollendetAmAnfang` schon am Geburtstag, nach `vollendetNachAblauf` erst mit dessen Ende. -/
theorem vwgh_84_03_0354_ne_95_08_0240 :
    vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false ∧
    (!vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14) = false ∧
    (!vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14) = true := by
  decide

/-- Schalttag-Befund (§ 902 Abs 2 ABGB): Wer am 29. Februar 2008 geboren ist, vollendet im
    Nicht-Schaltjahr 2026 das 18. Lebensjahr am 28. Februar 2026: am 27. Februar noch 17, am
    28. Februar bereits 18. -/
theorem schaltjahr_29_februar :
    geburtstag ⟨2008, 2, 29⟩ 18 = ⟨2026, 2, 28⟩ ∧
    lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ = 17 ∧
    lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ = 18 := by
  decide

/-- Befund zu OGH RS0103987: Wer am 15. Mai 2012 geboren ist, ist am 15. Mai 2026 (seinem 14.
    Geburtstag) nach Zivilrecht schon 14, nach der Rechtsprechung zum JGG aber erst am 16. Mai 2026
    strafmündig. -/
theorem geburtstag_zivil_vs_jgg :
    vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ 14 = true := by
  decide

/-- ‚Bis zum 31. August vollendet‘ heißt: Geburtstag am oder vor dem 1. September (Ablauf des
    31. August gleich Anfang des 1. September). -/
theorem bis_31_august (geb : Datum) (y n : Nat) :
    vollendetBisAblauf geb ⟨y, 8, 31⟩ n = vollendetAmAnfang geb ⟨y, 9, 1⟩ n := by
  simp [vollendetBisAblauf, vollendetAmAnfang, folgetag, tageImMonat]

/-- Befund: Wer am 1. September 2021 geboren ist, hat das fünfte Lebensjahr bis zum 31. August 2026
    (mit dessen Ablauf) vollendet, wer am 2. September 2021 geboren ist, nicht. Am 31. August 2026
    selbst gilt es noch nicht als vollendet (`vollendetAmAnfang`), erst am 1. September 2026. -/
theorem vollendetBisAblauf_erster_september :
    vollendetBisAblauf ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ 5 = true ∧
    vollendetBisAblauf ⟨2021, 9, 2⟩ ⟨2026, 8, 31⟩ 5 = false ∧
    vollendetAmAnfang ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ 5 = false ∧
    vollendetAmAnfang ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ 5 = true := by
  decide

/-- Charakterisierung von `lebensalter`: Ab der Geburt gilt `n ≤ lebensalter geb stichtag` genau
    dann, wenn der `n`-te Geburtstag am oder vor dem Stichtag liegt. -/
theorem lebensalter_charakterisierung (geb stichtag : Datum) (n : Nat)
    (hgeb : geb.gueltig = true) (hgeb_le : le geb stichtag = true) :
    vollendetAmAnfang geb stichtag n = true ↔ n ≤ lebensalter geb stichtag := by
  have hgeb0 : geburtstag geb 0 = geb := by
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgeb
    simp [geburtstag, Nat.min_eq_left hgeb.2]
  dsimp only [vollendetAmAnfang, lebensalter]
  by_cases hj : stichtag.jahr ≤ geb.jahr
  · simp only [hj, ite_true]
    constructor
    · intro h
      dsimp only [geburtstag] at h
      simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
      omega
    · intro hn
      have : n = 0 := by omega
      subst this
      rw [hgeb0]
      exact hgeb_le
  · simp only [hj, ite_false]
    by_cases hd : le (geburtstag geb (stichtag.jahr - geb.jahr)) stichtag = true
    · simp only [hd, ite_true]
      constructor
      · intro h
        dsimp only [geburtstag] at h
        simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
        omega
      · intro hn
        by_cases hlt : n < stichtag.jahr - geb.jahr
        · dsimp only [geburtstag]
          simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
          omega
        · have : n = stichtag.jahr - geb.jahr := by omega
          subst this
          exact hd
    · simp only [hd, Bool.false_eq_true, ite_false]
      constructor
      · intro h
        by_cases hlt : n < stichtag.jahr - geb.jahr
        · omega
        · by_cases heq : n = stichtag.jahr - geb.jahr
          · subst heq; exact absurd h hd
          · dsimp only [geburtstag] at h
            simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
            omega
      · intro hn
        dsimp only [geburtstag]
        simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
        omega

/-- Monotonie: Ein späterer Stichtag bedeutet nie ein geringeres Lebensalter. -/
theorem lebensalter_monoton (geb s1 s2 : Datum)
    (hgeb : geb.gueltig = true) (hs1 : s1.gueltig = true) (hs2 : s2.gueltig = true)
    (h12 : le s1 s2 = true) :
    lebensalter geb s1 ≤ lebensalter geb s2 := by
  by_cases h0 : le geb s1 = true
  · have hgeb2 : le geb s2 = true := by
      rw [le_iff_schluessel geb s2 hgeb hs2]
      rw [le_iff_schluessel geb s1 hgeb hs1] at h0
      rw [le_iff_schluessel s1 s2 hs1 hs2] at h12
      omega
    rw [← lebensalter_charakterisierung geb s2 (lebensalter geb s1) hgeb hgeb2]
    have hself : vollendetAmAnfang geb s1 (lebensalter geb s1) = true :=
      (lebensalter_charakterisierung geb s1 (lebensalter geb s1) hgeb h0).mpr (Nat.le_refl _)
    simp only [vollendetAmAnfang] at hself ⊢
    have hgg := geburtstag_gueltig geb (lebensalter geb s1) hgeb
    rw [le_iff_schluessel _ s2 hgg hs2]
    rw [le_iff_schluessel _ s1 hgg hs1] at hself
    rw [le_iff_schluessel s1 s2 hs1 hs2] at h12
    omega
  · -- s1 liegt vor geb, also lebensalter geb s1 = 0
    have hlt : s1.jahr ≤ geb.jahr := by
      simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h0
      omega
    simp [lebensalter, hlt]

/-! ## Allaussagen: wann sich das Lebensalter ändert

Die folgenden Sätze gelten für jedes gültige Geburtsdatum und jeden gültigen Stichtag, soweit nicht
„ab der Geburt“ verlangt ist (Allaussagen, keine Stichproben; wo der Stichtag nicht vor der Geburt liegen darf,
steht `le geb stichtag` als Voraussetzung). Sie sind Folgerungen aus der Definition von `geburtstag` (§ 902 Abs 2 ABGB) und
`lebensalter`; sie lesen nichts Neues in das Gesetz hinein. -/

/-- Spätere Geburtstage liegen echt später: Der `m`-te Geburtstag liegt vor dem `n`-ten, wenn `m < n`
    (die Jahre sind verschieden). -/
theorem geburtstag_streng_monoton (geb : Datum) {m n : Nat} (hmn : m < n) :
    lt (geburtstag geb m) (geburtstag geb n) = true := by
  have hlt : geb.jahr + m < geb.jahr + n := by omega
  simp [lt, geburtstag, hlt]

/-- Der 0. Geburtstag ist der Tag der Geburt (für ein gültiges Geburtsdatum). -/
theorem geburtstag_null (geb : Datum) (hg : geb.gueltig = true) : geburtstag geb 0 = geb := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  simp [geburtstag, Nat.min_eq_left hg.2]

/-- Der Folgetag eines gültigen Datums ist ein gültiges Datum. -/
theorem folgetag_gueltig (d : Datum) (hd : d.gueltig = true) : (folgetag d).gueltig = true := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  unfold folgetag
  by_cases hc1 : d.tag < tageImMonat d.jahr d.monat
  · simp only [hc1, ↓reduceIte, gueltig, Bool.and_eq_true, decide_eq_true_eq]
    omega
  · by_cases hc2 : d.monat < 12
    · have hp := tageImMonat_pos d.jahr (d.monat + 1) (by omega) (by omega)
      simp only [hc1, hc2, ↓reduceIte, gueltig, Bool.and_eq_true, decide_eq_true_eq]
      omega
    · have hp := tageImMonat_pos (d.jahr + 1) 1 (by omega) (by omega)
      simp only [hc1, hc2, ↓reduceIte, gueltig, Bool.and_eq_true, decide_eq_true_eq]
      omega

/-- Der Folgetag liegt echt nach dem Tag (für ein gültiges Datum). -/
theorem lt_folgetag (d : Datum) (hd : d.gueltig = true) : lt d (folgetag d) = true := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  unfold folgetag
  by_cases hc1 : d.tag < tageImMonat d.jahr d.monat
  · simp only [hc1, ↓reduceIte, lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, true_and]
    omega
  · by_cases hc2 : d.monat < 12
    · simp only [hc1, hc2, ↓reduceIte, lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, true_and]
      omega
    · simp only [hc1, hc2, ↓reduceIte, lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
      omega

/-- Zwischen zwei aufeinanderfolgenden Kalendertagen liegt kein Datum: `a` liegt genau dann vor `b`, wenn
    der Folgetag von `a` am oder vor `b` liegt (für gültige Daten). -/
theorem lt_iff_le_folgetag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) :
    lt a b = true ↔ le (folgetag a) b = true := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  obtain ⟨⟨⟨ha1, ha2⟩, ha3⟩, ha4⟩ := ha
  obtain ⟨⟨⟨hb1, hb2⟩, hb3⟩, hb4⟩ := hb
  have hbt : b.jahr = a.jahr → b.monat = a.monat → b.tag ≤ tageImMonat a.jahr a.monat := by
    intro hj hm; rw [hj, hm] at hb4; exact hb4
  unfold folgetag
  by_cases hc1 : a.tag < tageImMonat a.jahr a.monat
  · simp only [hc1, ↓reduceIte]
    simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  · simp only [hc1, ↓reduceIte]
    by_cases hc2 : a.monat < 12
    · simp only [hc2, ↓reduceIte]
      simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
      by_cases hj : b.jahr = a.jahr
      · by_cases hm : b.monat = a.monat
        · have := hbt hj hm
          omega
        · omega
      · omega
    · simp only [hc2, ↓reduceIte]
      simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
      by_cases hj : b.jahr = a.jahr
      · by_cases hm : b.monat = a.monat
        · have := hbt hj hm
          omega
        · omega
      · omega

/-- **Genau am Geburtstag ändert sich das Lebensalter (`lebensalter_wechselpunkt`):** Für jedes gültige
    Geburtsdatum und jeden gültigen Stichtag ab der Geburt gilt `lebensalter geb stichtag = n` genau
    dann, wenn der `n`-te Geburtstag am oder vor dem Stichtag liegt und der `(n+1)`-te Geburtstag nach
    ihm. Das Alter `n` gilt also an jedem Tag des Zeitraums vom `n`-ten Geburtstag (einschließlich) bis
    zum `(n+1)`-ten (ausschließlich), und an keinem anderen. -/
theorem lebensalter_wechselpunkt (geb stichtag : Datum) (n : Nat)
    (hgeb : geb.gueltig = true) (hs : stichtag.gueltig = true) (hgeb_le : le geb stichtag = true) :
    lebensalter geb stichtag = n ↔
      le (geburtstag geb n) stichtag = true ∧ lt stichtag (geburtstag geb (n + 1)) = true := by
  have hn := lebensalter_charakterisierung geb stichtag n hgeb hgeb_le
  have hn1 := lebensalter_charakterisierung geb stichtag (n + 1) hgeb hgeb_le
  have hg1 := geburtstag_gueltig geb (n + 1) hgeb
  have hnot : lt stichtag (geburtstag geb (n + 1)) = true ↔
      ¬ le (geburtstag geb (n + 1)) stichtag = true := by
    rw [lt_iff_schluessel _ _ hs hg1, le_iff_schluessel _ _ hg1 hs]
    omega
  simp only [vollendetAmAnfang] at hn hn1
  rw [hnot]
  constructor
  · intro h
    refine ⟨hn.mpr (by omega), fun hc => ?_⟩
    have := hn1.mp hc
    omega
  · rintro ⟨h1, h2⟩
    have h3 := hn.mp h1
    have h4 : ¬ n + 1 ≤ lebensalter geb stichtag := fun hc => h2 (hn1.mpr hc)
    omega

/-- Am `n`-ten Geburtstag selbst ist das Lebensalter genau `n` (zivilrechtlich: § 903 Satz 1 ABGB). -/
theorem lebensalter_am_geburtstag (geb : Datum) (n : Nat) (hgeb : geb.gueltig = true) :
    lebensalter geb (geburtstag geb n) = n := by
  have hg := geburtstag_gueltig geb n hgeb
  have hle : le geb (geburtstag geb n) = true := by
    have := geburtstag_monoton geb (Nat.zero_le n)
    rwa [geburtstag_null geb hgeb] at this
  rw [lebensalter_wechselpunkt geb _ n hgeb hg hle]
  refine ⟨by simp [le], ?_⟩
  exact geburtstag_streng_monoton geb (Nat.lt_succ_self n)

/-- Das Lebensalter weicht nie um mehr als ein Jahr von der Differenz der Kalenderjahre ab: Es ist
    `stichtag.jahr - geb.jahr` oder um eins kleiner (und 0, solange der Stichtag nicht in einem späteren
    Jahr liegt als die Geburt). -/
theorem lebensalter_jahresdifferenz (geb stichtag : Datum) :
    stichtag.jahr - geb.jahr - 1 ≤ lebensalter geb stichtag ∧
    lebensalter geb stichtag ≤ stichtag.jahr - geb.jahr := by
  dsimp only [lebensalter]
  by_cases hj : stichtag.jahr ≤ geb.jahr
  · simp only [hj, ↓reduceIte]; omega
  · simp only [hj, ↓reduceIte]
    by_cases hd : le (geburtstag geb (stichtag.jahr - geb.jahr)) stichtag = true
    · simp only [hd, ↓reduceIte]; omega
    · simp only [hd, Bool.false_eq_true, ↓reduceIte]; omega

/-- **An einem Tag steigt das Lebensalter um höchstens ein Jahr (`lebensalter_hoechstens_ein_jahr_je_tag`):**
    Für jeden gültigen Stichtag ab der Geburt ist `lebensalter geb (folgetag stichtag)` höchstens
    `lebensalter geb stichtag + 1`. -/
theorem lebensalter_hoechstens_ein_jahr_je_tag (geb stichtag : Datum)
    (hgeb : geb.gueltig = true) (hs : stichtag.gueltig = true) (hgeb_le : le geb stichtag = true) :
    lebensalter geb (folgetag stichtag) ≤ lebensalter geb stichtag + 1 := by
  have hf := folgetag_gueltig stichtag hs
  have hlt := lt_folgetag stichtag hs
  have hle_f : le geb (folgetag stichtag) = true := by
    rw [le_iff_schluessel _ _ hgeb hf]
    rw [le_iff_schluessel _ _ hgeb hs] at hgeb_le
    rw [lt_iff_schluessel _ _ hs hf] at hlt
    omega
  have hw := (lebensalter_wechselpunkt geb stichtag _ hgeb hs hgeb_le).mp rfl
  have hn := lebensalter_charakterisierung geb (folgetag stichtag) (lebensalter geb stichtag + 2) hgeb hle_f
  have h1 := (lt_iff_le_folgetag stichtag _ hs (geburtstag_gueltig geb _ hgeb)).mp hw.2
  by_cases hc : lebensalter geb stichtag + 2 ≤ lebensalter geb (folgetag stichtag)
  · exfalso
    have h2 := hn.mpr hc
    simp only [vollendetAmAnfang] at h2
    simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2
    dsimp only [geburtstag] at h1 h2
    omega
  · omega

/-- Die Ablaufregel (OGH RS0103987, `vollendetNachAblauf`) ist die zivilrechtliche Regel, um einen Tag
    verschoben: Das `n`-te Lebensjahr gilt nach Ablauf des Geburtstags genau dann als vollendet, wenn der
    Folgetag des `n`-ten Geburtstags am oder vor dem Stichtag liegt (für gültige Daten). -/
theorem nach_ablauf_gdw_folgetag (geb stichtag : Datum) (n : Nat)
    (hgeb : geb.gueltig = true) (hs : stichtag.gueltig = true) :
    vollendetNachAblauf geb stichtag n = true ↔
      le (folgetag (geburtstag geb n)) stichtag = true :=
  lt_iff_le_folgetag _ _ (geburtstag_gueltig geb n hgeb) hs

/-! ### Beispiele zu den Allaussagen -/

/-- Beispiel zu `geburtstag_streng_monoton` und `geburtstag_null`: Geburt am 15. Mai 2012. -/
example :
    lt (geburtstag ⟨2012, 5, 15⟩ 13) (geburtstag ⟨2012, 5, 15⟩ 14) = true ∧
    geburtstag ⟨2012, 5, 15⟩ 0 = ⟨2012, 5, 15⟩ := by decide

/-- Beispiel zu `lt_iff_le_folgetag` an einem Monats- und einem Jahreswechsel: Zwischen dem
    31. Dezember 2026 und dem 1. Januar 2027 liegt kein Tag. -/
example :
    lt ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = true ∧ le (folgetag ⟨2026, 12, 31⟩) ⟨2027, 1, 1⟩ = true ∧
    lt ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = false ∧ le (folgetag ⟨2026, 12, 31⟩) ⟨2026, 12, 31⟩ = false ∧
    lt ⟨2028, 2, 28⟩ ⟨2028, 2, 29⟩ = true ∧ le (folgetag ⟨2028, 2, 28⟩) ⟨2028, 2, 29⟩ = true := by
  decide

/-- Beispiel zu `lebensalter_wechselpunkt`: Geburt am 15. Mai 2012. Am 14. Mai 2026 ist das
    Lebensalter 13, am 15. Mai 2026 (14. Geburtstag) 14, am 14. Mai 2027 noch 14 und am 15. Mai 2027 15. -/
example :
    lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ = 13 ∧ lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = 14 ∧
    lebensalter ⟨2012, 5, 15⟩ ⟨2027, 5, 14⟩ = 14 ∧ lebensalter ⟨2012, 5, 15⟩ ⟨2027, 5, 15⟩ = 15 := by
  decide

/-- Beispiel zu `lebensalter_am_geburtstag` bei einem Schalttagskind: Der 18. Geburtstag des am
    29. Februar 2008 Geborenen ist im Nicht-Schaltjahr 2026 der 28. Februar, im Schaltjahr 2028 (20.
    Geburtstag) der 29. Februar. -/
example :
    lebensalter ⟨2008, 2, 29⟩ (geburtstag ⟨2008, 2, 29⟩ 18) = 18 ∧
    lebensalter ⟨2008, 2, 29⟩ (geburtstag ⟨2008, 2, 29⟩ 20) = 20 ∧
    geburtstag ⟨2008, 2, 29⟩ 20 = ⟨2028, 2, 29⟩ := by decide

/-- Beispiel zu `lebensalter_jahresdifferenz`: Vor dem Geburtstag eines Jahres ist das Alter die
    Jahresdifferenz minus eins (13 am 14. Mai 2026 bei Geburt 2012), danach die Jahresdifferenz (14). -/
example :
    lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ = 2026 - 2012 - 1 ∧
    lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = 2026 - 2012 := by decide

/-- Beispiel zu `lebensalter_hoechstens_ein_jahr_je_tag`: Der Sprung von 13 auf 14 geschieht in der
    Nacht auf den 15. Mai 2026 (ein Jahr, nicht mehr); an allen anderen Tagen um den Geburtstag bleibt
    das Alter gleich. -/
example :
    lebensalter ⟨2012, 5, 15⟩ (folgetag ⟨2026, 5, 14⟩) = lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ + 1 ∧
    lebensalter ⟨2012, 5, 15⟩ (folgetag ⟨2026, 5, 15⟩) = lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ := by
  decide

/-- Beispiel zu `nach_ablauf_gdw_folgetag`: Wer am 15. Mai 2012 geboren ist, ist nach der Ablaufregel am
    16. Mai 2026 vierzehn, und der 16. Mai 2026 ist der Folgetag des 14. Geburtstags. -/
example :
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ 14 = true ∧
    le (folgetag (geburtstag ⟨2012, 5, 15⟩ 14)) ⟨2026, 5, 16⟩ = true ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false ∧
    le (folgetag (geburtstag ⟨2012, 5, 15⟩ 14)) ⟨2026, 5, 15⟩ = false := by decide

end Datum
end AustrianLawLean.Grundlagen

import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Verjährung: Mitwirkung im Erwerb des Ehegatten, erbrechtliche Ansprüche, Verweise auf kürzere Fristen (§§ 1486a, 1487a, 1491, 1492 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 1486a (`NOR12041157`), § 1487a (`NOR40173068`, Überschrift „Verjährung erbrechtlicher Ansprüche“), § 1491 (`NOR12019238`), § 1492 (`NOR12019239`). Die übrigen kurzen Fristen (§§ 1480, 1486, 1487, 1489) stehen im Modul `ABGB.Verjaehrung`, die Unterbrechung und Hemmung in `ABGB.VerjaehrungHemmung`, die Rechnung von Fristen nach § 902 in `ABGB.Verjaehrung` (`endeNach`).

Zitate:
* **§ 1486a ABGB:** „Der Anspruch eines Ehegatten auf Abgeltung seiner Mitwirkung im Erwerb des anderen (§ 98) verjährt in sechs Jahren vom Ende des Monats, in dem die Leistung erbracht worden ist.“
* **§ 1495 Satz 2 ABGB** (`NOR40193085`): „Das gilt nicht für die Ansprüche eines Ehegatten oder eines eingetragenen Partners auf Abgeltung der Mitwirkung im Erwerb des anderen Teils, doch wird die Verjährung so lange gehemmt, als zwischen den Ehegatten oder eingetragenen Partnern ein gerichtliches Verfahren zur Entscheidung über einen Anspruch auf Abgeltung anhängig ist und gehörig fortgesetzt wird.“
* **§ 1486a ABGB in der Fassung bis 31. 12. 1999** (`NOR12019233`, in Kraft seit 1. 7. 1978, BGBl. Nr. 280/1978): „verjährt in drei Jahren vom Ende des Monats, in dem die Leistung erbracht worden ist“. BGBl. I Nr. 125/1999, Art. I Z 5, ersetzt ‚drei‘ durch ‚sechs‘, in Kraft seit 1. 1. 2000 (Art. VII Z 1).
* **§ 1487a ABGB:** „(1) Das Recht, eine Erklärung des letzten Willens umzustoßen, den Geldpflichtteil zu fordern, letztwillige Bedingungen oder Belastungen von Zuwendungen anzufechten, nach erfolgter Einantwortung ein besseres oder gleiches Recht geltend zu machen, den Geschenknehmer wegen Verkürzung des Pflichtteils in Anspruch zu nehmen oder sonstige Rechte aus einem Geschäft von Todes wegen zu fordern, muss binnen drei Jahren ab Kenntnis der für das Bestehen des Anspruchs maßgebenden Tatsachen gerichtlich geltend gemacht werden. Unabhängig von dieser Kenntnis verjähren diese Rechte dreißig Jahre nach dem Tod des Verstorbenen. (2) Abs. 1 gilt sinngemäß für die Aneignung durch den Bund.“
* **§ 1491 ABGB:** „Einige Rechte sind von den Gesetzen auf eine noch kürzere Zeit eingeschränkt. Hierüber kommen die Vorschriften an den Orten, wo diese Rechte abgehandelt werden, vor.“
* **§ 1492 ABGB:** „Wie lange das Wechselrecht einem Wechselbriefe zu Statten komme, ist in der Wechselordnung bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1486a einer (gelesen), § 1487a zehn (alle gelesen), § 1491 fünfzig (die ersten zehn gelesen, weitere nicht abgefragt), § 1492 zwei (beide gelesen, ohne Bezug zur Frist des Wechselrechts). Gelesen, hier verwendet:
* **OGH RS0009618** (`ECLI:AT:OGH0002:1980:RS0009618`, zu §§ 98, 1486a): »Die angeordnete Rückwirkung der Bestimmungen des § 98 ABGB sollte dadurch begrenzt werden, daß auch die Verjährungsregelung des § 1486 a ABGB anzuwenden ist, um so einen gleitenden Übergang zur neuen Rechtslage herbeizuführen.«
* **OGH RS0133859** (`ECLI:AT:OGH0002:2021:RS0133859`, zu §§ 765, 1487a): »Die kurze Verjährungsfrist des § 1487a ABGB beginnt für Pflichtteilsansprüche frühestens ein Jahr nach dem Tod des Erblassers zu laufen.« **OGH RS0133836** (`ECLI:AT:OGH0002:2021:RS0133836`): »Die kenntnisabhängige Frist in § 1487a ABGB ist mit derjenigen in § 1489 ABGB völlig gleich gelagert. […] Die allfällige Rechtsunkenntnis des Klägers könnte somit den Beginn des Laufs der kenntnisabhängigen Frist des § 1487a ABGB nicht hinausschieben.« **OGH RS0133039** (`ECLI:AT:OGH0002:2019:RS0133039`): »§ 1487a ABGB umfasst – infolge der analogen Anwendung des § 823 ABGB – auch die Klage gegen den Staat (Bund) auf Abtretung des heimgefallenen (nunmehr: sich von ihm angeeigneten) Nachlasses.« **OGH RS0134174** (`ECLI:AT:OGH0002:2022:RS0134174`): »Die Bestimmung des § 1487a ABGB umfasst Anrechnungsansprüche auf den Erbteil.«
* **OGH RS0133185** (`ECLI:AT:OGH0002:2020:RS0133185`, zu § 1487a): »Wird ein Recht, das sicher (Befristung) oder unter Umständen (Bedingung) erst mehr als 30 Jahre nach dem Tod des Erblassers geltend gemacht werden kann, in einer Vereinbarung anerkannt oder in einer gerichtlichen Entscheidung festgestellt, so kann der Ablauf der 30-jährigen Frist nicht zur Verjährung des noch gar nicht fälligen oder mangels Bedingungseintritts noch nicht bestehenden Rechts führen. Vielmehr ist insofern ausschließlich die dreijährige kenntnisabhängige Frist des § 1487a ABGB anzuwenden.«
* **OGH RS0132882** (`ECLI:AT:OGH0002:2019:RS0132882`, zu §§ 1487a, 1503 Abs 7 Z 9) und **OGH RS0134175** (`ECLI:AT:OGH0002:2022:RS0134175`): Übergangsrecht für Altsachverhalte vor dem 1. 1. 2017 (nur zitiert). **OGH RS0133925** (`ECLI:AT:OGH0002:2022:RS0133925`): § 1487 aF und § 1487a seien auf Ansprüche aus dem konstitutiven Anerkenntnis eines sonst nicht bestehenden Pflichtteilsanspruchs nicht anzuwenden; sie verjährten nach § 1478 in 30 Jahren (nur zitiert).
* **OGH RS0034591** (`ECLI:AT:OGH0002:1978:RS0034591`, zu § 1491): »Der Rechtsverlust tritt bei einer Präklusivfrist auch dann ein, wenn die Geltendmachung des Rechtes während ihrer Laufzeit unverschuldet unterbleiben ist.« **OGH RS0016824** (`ECLI:AT:OGH0002:1978:RS0016824`, zu §§ 879, 1491, 1502): »Eine gegen Treu und Glauben verstoßende Berufung auf den Ablauf einer Ausschlussfrist liegt nicht schon dann vor, wenn die Frist unverschuldet versäumt wurde. Erforderlich ist vielmehr ein solches Verhalten des Anspruchsgegners, durch das der Anspruchsberechtigte veranlasst wurde, seine Forderung nicht fristgerecht geltend zu machen.« **OGH RS0016788** (`ECLI:AT:OGH0002:1978:RS0016788`): Der durch den Ablauf einer Präklusivfrist Begünstigte müsse die Ausübung des Rechtes auch nach verstrichener Frist noch zulassen, »wenn seine Berufung auf diese Ausschlußfrist gegen Treu und Glauben verstoßen würde«. **OGH RS0034551** (`ECLI:AT:OGH0002:1957:RS0034551`): Fallfristen seien von Amts wegen wahrzunehmen, die tatsächlichen Voraussetzungen müssten aber im Verfahren erster Instanz behauptet und bewiesen werden. **OGH RS0034533** (`ECLI:AT:OGH0002:1986:RS0034533`): Verfallsklauseln in Kollektivverträgen seien nichtig, wenn sie »durch eine unangemessen kurze Ausschlussfrist die Geltendmachung von Ansprüchen ohne sachlichen Grund übermäßig erschweren« oder zum Nachteil des Dienstnehmers gegen zwingende Fristbestimmungen verstoßen.

## Spannungen

### Der Wortlaut des § 1487a lässt jedes Recht nach dreißig Jahren verjähren, nach der Rechtsprechung nicht ein erst später entstehendes
**Art:** Einschränkung

**Wortlaut:** § 1487a Abs 1 Satz 2 „Unabhängig von dieser Kenntnis verjähren diese Rechte dreißig Jahre nach dem Tod des Verstorbenen.“ (`NOR40173068`)

**Rechtsprechung:** OGH RS0133185 (`ECLI:AT:OGH0002:2020:RS0133185`): Ein Recht, das sicher (Befristung) oder unter Umständen (Bedingung) erst mehr als dreißig Jahre nach dem Tod geltend gemacht werden könne, werde nicht durch den Ablauf der dreißigjährigen Frist verjährt, vielmehr sei ausschließlich die dreijährige kenntnisabhängige Frist anzuwenden.

**Modell:** `LesartLang` führt beide: Nach `wortlaut` endet die Frist spätestens dreißig Jahre nach dem Tod, nach `rechtsprechung` entfällt die lange Frist für ein erst mehr als dreißig Jahre nach dem Tod geltend zu machendes, anerkanntes oder festgestelltes Recht (`spaetesRecht`). Die Lesarten weichen höchstens bei einem solchen Recht ab (`lesarten_gleich_ohne_spaetes_recht`, `lange_lesart_beispiel`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1486a sagt „vom Ende des Monats, in dem die Leistung erbracht worden ist“; wie die Frist zu rechnen ist (der Tag des Monatsendes zählt nicht mit, die Frist endet am gleichen Tag des Monats), sagt der Paragraph nicht. Das Modell rechnet wie `ABGB.Verjaehrung.endeNach` (Klemmregel: fehlt der Tag im Zielmonat, der letzte Tag des Monats), nicht neu. Zwei Lesarten gibt es bei einer Leistung im Februar mit 28 Tagen, wenn das letzte Jahr ein Schaltjahr ist: Ende am 28. Februar (Tag mit derselben Zahl, § 902 Abs 2 ABGB) oder am 29. (wieder das Monatsende). Beide werden gerechnet, wo sie auseinandergehen, ist es `offen`.
* Drei oder sechs Jahre: BGBl. I Nr. 125/1999 nennt § 1486a in den Übergangsbestimmungen (Art. VII) nicht. War die Frist von drei Jahren am 31. 12. 1999 schon abgelaufen (Leistung bis Dezember 1996), bleibt der Anspruch verjährt (§ 5 ABGB, `NOR12017695`). Für Leistungen von Jänner 1997 bis Dezember 1999 rechnet das Modell beide Fristen, dazwischen ist es `offen`; entschieden ist es nach der Suche vom 23. 12. 2026 (Rechtssätze zur Norm; Entscheidungstexte der Justiz mit ‚1486a‘ und ‚sechs Jahre‘ und mit ‚1486a‘ und ‚125/1999‘) nicht. Für die sechs Jahre spricht OGH 3 Ob 292/04v (27. 7. 2005, `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20050727_OGH0002_0030OB00292_04V0000_000`), der es dem Erstgericht vorhält, einen Anspruch erst ab 1. Oktober 1998 zuerkannt zu haben, »weil es die Novellierung des § 1486a ABGB außer Acht ließ, wonach nunmehr seit 1. Jänner 2000 die Verjährungsfrist sechs Jahre beträgt (BGBl I 1999/125)«; der Satz trägt die Entscheidung nicht (der Umstand war nicht gerügt), darum bleibt es `offen`.
* § 1487a Abs 1 verlangt Kenntnis der „für das Bestehen des Anspruchs maßgebenden Tatsachen“. Ob Rechtsunkenntnis den Beginn hinausschiebt, beantwortet RS0133836 mit nein (die Kenntnis der Tatsachen genügt), im Anschluss an die Rechtsprechung zu § 1489; das Modell führt nur die Kenntnis der Tatsachen (`kenntnis`).
* § 1487a Abs 1 sagt „muss binnen drei Jahren … gerichtlich geltend gemacht werden“; ob die Klage fristwahrend wirkt und was bei Verfahrensfehlern gilt, sagt der Wortlaut nicht; das Modell rechnet nur das Fristende, nicht die Unterbrechung (Modul `ABGB.VerjaehrungHemmung`).
* § 1491 sagt, „einige Rechte“ seien auf eine „noch kürzere Zeit“ eingeschränkt, und verweist auf andere Orte; welche Rechte das sind, steht dort. RS0034591 und RS0016824 legen fest, wie sich eine Ausschlussfrist auswirkt, ohne die Norm selbst auszulegen.

## Befunde

* **§ 1486a (`ende_1486a_unabhaengig_vom_tag`, `ende_1486a_beispiele`, `verjaehrt_1486a_grenze`):** Das Ende der Frist hängt nur vom Monat der Leistung ab, nicht vom Tag; sie endet sechs Jahre nach dem letzten Tag des Monats (28. Februar 2030 bei einer Leistung im Februar 2024) und tritt erst am Tag danach ein. Lief die Frist am 22. März 2020, kommen bis zu 40 Tage dazu (§ 2 1. COVID-19-JuBG, `verjaehrt_1486a_covid`). Für Leistungen bis 1999 galten drei Jahre (`verjaehrt_1486a_vor_2000`). Ein freier letzter Tag rückt auf den nächsten Werktag. Die Frist läuft auch während der Ehe (§ 1495 Satz 2). Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende `offen` (`abgeltung1486a_mit_hemmung_nie_verjaehrt`). `EPG.Pflichten` rechnet für eingetragene Partner mit derselben Funktion.
* **§ 1487a (`ende_hoechstens_dreissig_jahre`, `ohne_kenntnis_nur_lang`, `pflichtteil_beginn_fruehestens_ein_jahr`, `lesarten_gleich_ohne_spaetes_recht`):** Die Frist endet spätestens dreißig Jahre nach dem Tod; mit Kenntnis drei Jahre nach der Kenntnis, wenn das früher ist; bei Pflichtteilsansprüchen beginnt die kurze Frist frühestens ein Jahr nach dem Tod.
* **§ 1491 (`unverschuldet_aendert_nichts`, `veranlasst_offen`):** Der Ablauf einer Ausschlussfrist wirkt auch bei unverschuldeter Versäumung; steht ein veranlassendes Verhalten des Gegners fest, bleibt die Berufung auf den Ablauf offen.
* **Nicht-Leerheit:** `ende_1486a_beispiele`, `pflichtteil_beispiel`, `lange_lesart_beispiel` und `berufung_beispiele` erreichen jeden Ausgang.

**Annahmen:** (1) Daten als gültige Kalendertage (`Grundlagen.Datum`); die Frist endet an dem Tag, der entsteht, wenn man die Jahre zum Beginn addiert (Klemmregel), und tritt mit Ablauf dieses Tages ein. (2) Alle Angaben sind Tatsachen als Eingabe: Tag des Todes, Kenntnis, ob ein Pflichtteilsanspruch vorliegt, ob ein spätes Recht vorliegt. (3) Die Kenntnis betrifft die maßgebenden Tatsachen, nicht die Rechtslage (RS0133836). (4) § 1486a: Ein letzter Tag an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`), am Karfreitag ist es `offen`; zu § 1486a selbst ist keine Entscheidung dazu gefunden. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. Eine Klage vor der Leistung passt nicht zu den Eingaben, vor dem 1. 7. 1978 gab es den Anspruch noch nicht: beides `offen`. Leistungen vor dem 1. 7. 1978 erfasst Art XXIII § 3 Abs 1 BGBl 280/1978 (`NOR12160196`, zum EheG) rückwirkend, mit Beginn der Verjährung am Monatsende (RS0009618). Bei § 1487a rechnet das Modell nur das rechnerische Fristende, ohne Verschiebung und ohne die Tage des § 2 1. COVID-19-JuBG. (5) Altsachverhalte vor dem 1. 1. 2017 (Übergangsrecht, RS0132882, RS0134175) sind nicht modelliert.

## Nicht modelliert

* § 1486a: der Anspruch nach § 98 ABGB selbst.
* § 1487a: Welche Rechte unter Abs 1 fallen (RS0133039, RS0134174, RS0133925, nur zitiert); die Aneignung durch den Bund (Abs 2) nur als „sinngemäß“; die Unterbrechung der Frist.
* § 1491: nur Verweisnorm; welche Rechte eine kürzere Frist haben, steht an anderen Stellen (Kollektivverträge RS0034533, RS0034517; Verfallsklauseln RS0016688; Beweis der Voraussetzungen RS0034551; die Berufung auf Treu und Glauben nur als Wertung, nicht als Entscheidung).
* § 1492: nur Verweisnorm auf die Wechselordnung; sie wurde nicht gelesen. Die beiden Rechtssätze zu § 1492 betreffen Weideservituten und Postsparbücher, nicht die Frist des Wechselrechts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1486a (auch Fassung bis 1999 und § 2 1. COVID-19-JuBG), 1487a, 1491, 1492 ABGB, OGH RS0009618, RS0133859, RS0133185, RS0034591, RS0016824 | `ende_1486a_unabhaengig_vom_tag`, `verjaehrt_1486a_grenze`, `ende_hoechstens_dreissig_jahre`, `ohne_kenntnis_nur_lang`, `pflichtteil_beginn_fruehestens_ein_jahr`, `lesarten_gleich_ohne_spaetes_recht`, `unverschuldet_aendert_nichts`, `veranlasst_offen`

namespace AustrianLawLean.ABGB.VerjaehrungKurzeFristen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ABGB.VerjaehrungKlage (verjaehrtBeiKlage klage_bis_zum_letzten_tag klage_mit_hemmung_nie_verjaehrt)

/-! ## Mitwirkung im Erwerb des anderen (§ 1486a) -/

/-- Der letzte Tag des Monats, in dem die Leistung erbracht wurde (§ 1486a „vom Ende des Monats“). -/
def monatsende (leistung : Datum) : Datum :=
  ⟨leistung.jahr, leistung.monat, Datum.tageImMonat leistung.jahr leistung.monat⟩

/-- § 1486a (seit 1. 1. 2000): Die Frist von sechs Jahren endet sechs Jahre nach dem Monatsende (Klemmregel für den 29. Februar). -/
def ende1486a (leistung : Datum) : Datum := Datum.plusJahre (monatsende leistung) 6

/-- § 1486a: Wie viele Jahre die Frist haben kann: sechs, für Leistungen bis Dezember 1996 drei (Frist am 31. 12. 1999 abgelaufen), für Leistungen
    der Jahre 1997 bis 1999 drei oder sechs (keine Übergangsbestimmung). -/
def fristjahre1486a (leistung : Datum) : List Nat :=
  if 2000 ≤ leistung.jahr then [6] else if leistung.jahr ≤ 1996 then [3] else [3, 6]

/-- § 1486a: Die möglichen rechnerischen letzten Tage: je Dauer der Tag mit derselben Zahl und der letzte Tag des Monats. Sie unterscheiden sich nur,
    wenn die Leistung in einen Februar mit 28 Tagen fällt und das letzte Jahr ein Schaltjahr ist. -/
def letzteTage1486a (leistung : Datum) : List Datum :=
  (fristjahre1486a leistung).flatMap fun n =>
    [Datum.plusJahre (monatsende leistung) n, monatsende (Datum.plusJahre (monatsende leistung) n)]

/-- § 1486a: Ist der Anspruch verjährt, wenn am Tag `klage` geklagt wird? Am letzten Tag `nein`; ein freier letzter Tag rückt auf den nächsten
    Werktag, die Tage des § 2 1. COVID-19-JuBG kommen dazu (`VerjaehrungKlage.verjaehrtBeiKlage`). Sind mehrere letzte Tage möglich
    (`letzteTage1486a`), steht das Ergebnis nur fest, wo alle übereinstimmen. Ist eine Hemmung oder Unterbrechung behauptet, ist es nach dem Ende
    `offen`; ebenso, wenn die Klage vor der Leistung oder vor dem 1. 7. 1978 liegt (den Anspruch gab es noch nicht). Leistungen vor dem 1. 7. 1978
    sind erfasst: Art XXIII § 3 Abs 1 BGBl 280/1978 lässt die Regeln rückwirkend gelten und die Verjährung am Ende des Monats der Leistung beginnen
    (RS0009618: gleitender Übergang). Gilt mit demselben Wortlaut für eingetragene Partner (§ 11 Abs 3 EPG, `EPG.Pflichten.verjaehrt`). -/
def verjaehrt1486a (k : Fristkalender) (leistung klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  if Datum.lt klage leistung || Datum.lt klage ⟨1978, 7, 1⟩ then offen
  else
    let e := (letzteTage1486a leistung).map fun t => verjaehrtBeiKlage k (monatsende leistung) t klage hemmungBehauptet
    if e.all (· == nein) then nein else if e.all (· == ja) then ja else offen

/-- Hilfssatz: Das Ende nach sechs Jahren liegt nicht nach dem letzten Tag seines Monats. -/
theorem ende1486a_le_monatsende (leistung : Datum) : Datum.le (ende1486a leistung) (monatsende (ende1486a leistung)) = true := by
  have h : (ende1486a leistung).tag ≤ Datum.tageImMonat (ende1486a leistung).jahr (ende1486a leistung).monat := by
    simp only [ende1486a, Datum.plusJahre, Datum.plusMonate]
    exact Nat.min_le_right _ _
  simp [Datum.le, monatsende, h]

/-- **Befund (§ 1486a):** Bis zum letzten Tag der sechs Jahre ist der Anspruch für eine Leistung ab 2000 nicht verjährt, für jeden Kalender. -/
theorem abgeltung1486a_bis_zum_letzten_tag (k : Fristkalender) (leistung klage : Datum) (h : Bool) (hn : Datum.lt klage leistung = false)
    (hj : 2000 ≤ leistung.jahr) (hz : Datum.le klage (ende1486a leistung) = true) : verjaehrt1486a k leistung klage h = nein := by
  have hz' : Datum.le klage (monatsende (ende1486a leistung)) = true := by
    have h1 := ende1486a_le_monatsende leistung
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
    omega
  have ha : Datum.lt klage ⟨1978, 7, 1⟩ = false := by
    simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at *
    omega
  have e1 := klage_bis_zum_letzten_tag k (monatsende leistung) _ klage h hz
  have e2 := klage_bis_zum_letzten_tag k (monatsende leistung) _ klage h hz'
  unfold ende1486a at e1 e2
  simp [verjaehrt1486a, hn, ha, letzteTage1486a, fristjahre1486a, hj, e1, e2]

/-- Ist eine Hemmung oder Unterbrechung behauptet, ist der Anspruch im Modell nie sicher verjährt. -/
theorem abgeltung1486a_mit_hemmung_nie_verjaehrt (k : Fristkalender) (leistung klage : Datum) : verjaehrt1486a k leistung klage true ≠ ja := by
  have hk := fun t => klage_mit_hemmung_nie_verjaehrt k (monatsende leistung) t klage
  have hl : ∃ t r, letzteTage1486a leistung = t :: r := by
    unfold letzteTage1486a fristjahre1486a
    split
    · exact ⟨_, _, rfl⟩
    · split <;> exact ⟨_, _, rfl⟩
  obtain ⟨t, r, hr⟩ := hl
  unfold verjaehrt1486a
  split
  · simp
  · simp only [hr, List.map_cons, List.all_cons]
    split
    · simp
    · split
      · rename_i h
        simp only [Bool.and_eq_true, beq_iff_eq] at h
        exact absurd h.1 (hk t)
      · simp

/-- **Befund (§ 1486a):** Das Fristende hängt nur von Jahr und Monat der Leistung ab, nicht vom Tag. -/
theorem ende_1486a_unabhaengig_vom_tag (j m t1 t2 : Nat) : ende1486a ⟨j, m, t1⟩ = ende1486a ⟨j, m, t2⟩ := by
  simp [ende1486a, monatsende]

/-- **Befund (§ 1486a):** Leistung am 15. März 2020: Fristende 31. März 2026; Leistung im Februar 2024: 28. Februar 2030 (der 29. fehlt im Februar 2030);
    Leistung im Dezember 2020: 31. Dezember 2026. -/
theorem ende_1486a_beispiele :
    ende1486a ⟨2020, 3, 15⟩ = ⟨2026, 3, 31⟩ ∧ ende1486a ⟨2024, 2, 10⟩ = ⟨2030, 2, 28⟩ ∧
    ende1486a ⟨2020, 12, 1⟩ = ⟨2026, 12, 31⟩ := by decide

/-- **Befund (§ 1486a, Grenzfall):** Leistung am 10. 3. 2022, Ende am Freitag, 31. 3. 2028: an diesem Tag nicht verjährt, am 1. 4. verjährt, bei
    behaupteter Hemmung `offen`. Leistung im Dezember 2022, Ende am Sonntag, 31. 12. 2028: am Dienstag, 2. 1. 2029, nicht verjährt (Neujahr ist frei),
    am 3. 1. verjährt. Leistung im März 2045, Ende am Karfreitag, 31. 3. 2051: am Dienstag nach Ostern `offen`, am Mittwoch verjährt. Klage am Tag vor
    der Leistung `offen`, am selben Tag nicht verjährt. -/
theorem verjaehrt_1486a_grenze :
    verjaehrt1486a (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2028, 3, 31⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2028, 4, 1⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2028, 4, 1⟩ true = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 12, 5⟩ ⟨2029, 1, 2⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 12, 5⟩ ⟨2029, 1, 3⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2045, 3, 10⟩ ⟨2051, 4, 4⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨2045, 3, 10⟩ ⟨2051, 4, 5⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2022, 3, 9⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2022, 3, 10⟩ false = .nein := by
  decide +kernel

/-- **Beispiele (§ 1486a, Leistung im Februar):** Februar 2022, Ende am Montag, 28. 2., oder am Dienstag, 29. 2. 2028: am 28. 2. nicht verjährt, am
    29. 2. `offen`, am 1. 3. verjährt. Februar 2014, Ende am Freitag, 28. 2., oder am Samstag, 29. 2. 2020: bis Montag, 2. 3., `offen`, am 3. 3.
    verjährt. Februar 2026, letztes Jahr 2032 (Schaltjahr), Samstag, 28. 2., oder Sonntag, 29. 2.: am Montag, 1. 3., nach beiden nicht verjährt, am 2. 3.
    verjährt. Februar 2024 mit 29 Tagen: Ende am Donnerstag, 28. 2. 2030, am 1. 3. verjährt. -/
theorem verjaehrt_1486a_februar :
    verjaehrt1486a (argKalender .offen) ⟨2022, 2, 10⟩ ⟨2028, 2, 28⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 2, 10⟩ ⟨2028, 2, 29⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨2022, 2, 10⟩ ⟨2028, 3, 1⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2014, 2, 10⟩ ⟨2020, 3, 2⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨2014, 2, 10⟩ ⟨2020, 3, 3⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2026, 2, 10⟩ ⟨2032, 3, 1⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2026, 2, 10⟩ ⟨2032, 3, 2⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2024, 2, 10⟩ ⟨2030, 2, 28⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2024, 2, 10⟩ ⟨2030, 3, 1⟩ false = .ja := by
  decide +kernel

/-- **Beispiele (§ 1486a mit § 2 1. COVID-19-JuBG):** Leistung im Mai 2014, rechnerisches Ende 31. 5. 2020: 40 Tage länger, am Freitag, 10. 7. 2020,
    nicht verjährt, am 11. 7. verjährt. Leistung am 15. 3. 2020, die Frist läuft ab 31. 3. 2020: 30 Tage länger, statt 31. 3. bis Donnerstag, 30. 4. 2026.
    Leistung im April 2020: keine Verlängerung, Ende am Donnerstag, 30. 4. 2026. -/
theorem verjaehrt_1486a_covid :
    verjaehrt1486a (argKalender .offen) ⟨2014, 5, 10⟩ ⟨2020, 6, 10⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2014, 5, 10⟩ ⟨2020, 7, 10⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2014, 5, 10⟩ ⟨2020, 7, 11⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2020, 3, 15⟩ ⟨2026, 4, 30⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2020, 3, 15⟩ ⟨2026, 5, 1⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2020, 4, 15⟩ ⟨2026, 4, 30⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨2020, 4, 15⟩ ⟨2026, 5, 1⟩ false = .ja := by
  decide +kernel

/-- **Beispiele (§ 1486a, Fassung bis 1999):** Leistung im Mai 1993: Ende 31. 5. 1996, am 5. 6. 1996 verjährt. Leistung im Dezember 1996: Ende am
    31. 12. 1999, am 5. 1. 2000 verjährt. Leistung im Jänner 1997: am Montag, 31. 1. 2000, nicht verjährt, am 1. 2. 2000 und am Freitag, 31. 1. 2003,
    `offen`, am 1. 2. 2003 verjährt. Leistung im Dezember 1999: am Dienstag, 31. 12. 2002, nicht verjährt, am 1. 1. 2003 `offen` und am Montag,
    2. 1. 2006, noch `offen` (das Ende, 31. 12. 2005, ist ein Samstag), am 3. 1. 2006 verjährt. Leistung im Jänner 2000: sechs Jahre, am Dienstag,
    31. 1. 2006, nicht verjährt. Leistung am 30. 6. 1978 (rückwirkend, Art XXIII § 3 Abs 1 BGBl 280/1978): am Dienstag, 30. 6. 1981, nicht verjährt, 1990 verjährt; Klage vor dem
    1. 7. 1978 `offen`. Leistung am 1. 7. 1978 drei Jahre. -/
theorem verjaehrt_1486a_vor_2000 :
    verjaehrt1486a (argKalender .offen) ⟨1993, 5, 10⟩ ⟨1996, 6, 5⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨1996, 12, 10⟩ ⟨2000, 1, 5⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨1997, 1, 10⟩ ⟨2000, 1, 31⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨1997, 1, 10⟩ ⟨2000, 2, 1⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨1997, 1, 10⟩ ⟨2003, 1, 31⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨1997, 1, 10⟩ ⟨2003, 2, 1⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨1999, 12, 10⟩ ⟨2002, 12, 31⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨1999, 12, 10⟩ ⟨2003, 1, 1⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨1999, 12, 10⟩ ⟨2006, 1, 2⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨1999, 12, 10⟩ ⟨2006, 1, 3⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨2000, 1, 10⟩ ⟨2006, 1, 31⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨1978, 6, 30⟩ ⟨1990, 1, 1⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨1978, 6, 30⟩ ⟨1981, 6, 30⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨1970, 6, 30⟩ ⟨1978, 7, 3⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨1970, 6, 30⟩ ⟨1978, 6, 30⟩ false = .offen ∧
    verjaehrt1486a (argKalender .offen) ⟨1970, 6, 30⟩ ⟨1978, 7, 1⟩ false = .ja ∧
    verjaehrt1486a (argKalender .offen) ⟨1978, 7, 1⟩ ⟨1981, 7, 31⟩ false = .nein ∧
    verjaehrt1486a (argKalender .offen) ⟨1978, 7, 1⟩ ⟨1981, 8, 5⟩ false = .ja := by
  decide +kernel

/-! ## Erbrechtliche Ansprüche (§ 1487a) -/

/-- Tatsachen zu einem erbrechtlichen Anspruch. Keine Voreinstellungen. -/
structure Erbanspruch where
  /-- Todestag des Verstorbenen. -/
  tod : Datum
  /-- Tag, an dem der Berechtigte die für das Bestehen des Anspruchs maßgebenden Tatsachen kannte (`none`: noch nicht). -/
  kenntnis : Option Datum
  /-- Es geht um einen Pflichtteilsanspruch (RS0133859). -/
  pflichtteil : Bool
  /-- Das Recht ist sicher (Befristung) oder unter Umständen (Bedingung) erst mehr als dreißig Jahre nach dem Tod geltend zu machen und anerkannt oder
      festgestellt (RS0133185). -/
  spaetesRecht : Bool
  deriving DecidableEq, Repr

/-- Lesarten zur langen Frist (Spannung im Dateikopf). -/
inductive LesartLang where
  /-- Jedes Recht verjährt spätestens dreißig Jahre nach dem Tod. -/
  | wortlaut
  /-- Ein spätes Recht (`spaetesRecht`) unterliegt nur der kenntnisabhängigen Frist (RS0133185). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Beginn der kurzen Frist: die Kenntnis, bei Pflichtteilsansprüchen frühestens ein Jahr nach dem Tod (RS0133859). -/
def kurzBeginn (e : Erbanspruch) : Option Datum :=
  e.kenntnis.map fun k => if e.pflichtteil then spaeter k (Datum.plusJahre e.tod 1) else k

/-- Ende der kurzen Frist: drei Jahre nach dem Beginn (§ 1487a Abs 1 Satz 1). -/
def endeKurz (e : Erbanspruch) : Option Datum := (kurzBeginn e).map fun b => Datum.plusJahre b 3

/-- Ende der langen Frist: dreißig Jahre nach dem Tod (§ 1487a Abs 1 Satz 2). -/
def endeLang (e : Erbanspruch) : Datum := Datum.plusJahre e.tod 30

/-- Das Ende der Frist nach § 1487a: das frühere von kurzem und langem Ende; `none`: Nach der Rechtsprechung läuft noch keine Frist
    (spätes Recht ohne Kenntnis). -/
def ende (l : LesartLang) (e : Erbanspruch) : Option Datum :=
  match l, e.spaetesRecht with
  | .rechtsprechung, true => endeKurz e
  | _, _ =>
    match endeKurz e with
    | none => some (endeLang e)
    | some k => some (if Datum.le k (endeLang e) then k else endeLang e)

/-- **Befund (§ 1487a Abs 1 Satz 2):** Nach dem Wortlaut endet die Frist nie nach dem Ende der langen Frist. -/
theorem ende_hoechstens_dreissig_jahre (e : Erbanspruch) :
    ∃ d, ende .wortlaut e = some d ∧ Datum.le d (endeLang e) = true := by
  unfold ende
  cases hk : endeKurz e with
  | none => exact ⟨endeLang e, by simp, by simp [Datum.le]⟩
  | some k =>
    by_cases h : Datum.le k (endeLang e) = true
    · exact ⟨k, by simp [h], h⟩
    · exact ⟨endeLang e, by simp [h], by simp [Datum.le]⟩

/-- **Befund (§ 1487a):** Ohne Kenntnis läuft nach dem Wortlaut nur die lange Frist. -/
theorem ohne_kenntnis_nur_lang (e : Erbanspruch) (h : e.kenntnis = none) : ende .wortlaut e = some (endeLang e) := by
  simp [ende, endeKurz, kurzBeginn, h]

/-- Hilfssatz: Der spätere von zwei Tagen liegt nicht vor dem zweiten. -/
theorem le_spaeter (a p : Datum) : Datum.le p (spaeter a p) = true := by
  unfold spaeter
  cases h : Datum.le a p
  · simp only [Bool.false_eq_true, ↓reduceIte]
    simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h
    simp only [Datum.le, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq]
    omega
  · simp only [↓reduceIte]
    simp [Datum.le]

/-- **Befund (RS0133859):** Bei Pflichtteilsansprüchen beginnt die kurze Frist nie vor dem Ablauf eines Jahres nach dem Tod. -/
theorem pflichtteil_beginn_fruehestens_ein_jahr (e : Erbanspruch) (k : Datum) (hk : e.kenntnis = some k)
    (hp : e.pflichtteil = true) :
    ∃ b, kurzBeginn e = some b ∧ Datum.le (Datum.plusJahre e.tod 1) b = true :=
  ⟨spaeter k (Datum.plusJahre e.tod 1), by simp [kurzBeginn, hk, hp], le_spaeter _ _⟩

/-- **Befund (Spannung zu § 1487a):** Die Lesarten stimmen überein, wenn kein spätes Recht vorliegt. -/
theorem lesarten_gleich_ohne_spaetes_recht (e : Erbanspruch) (h : e.spaetesRecht = false) :
    ende .wortlaut e = ende .rechtsprechung e := by
  simp [ende, h]

/-- Tod am 10. Mai 2020, Kenntnis am 1. Juni 2020, Pflichtteilsanspruch: Die Frist beginnt erst am 10. Mai 2021 und endet am 10. Mai 2024; ohne Pflichtteil
    beginnt sie am 1. Juni 2020 und endet am 1. Juni 2023; ohne Kenntnis nur dreißig Jahre nach dem Tod. -/
theorem pflichtteil_beispiel :
    ende .wortlaut ⟨⟨2020, 5, 10⟩, some ⟨2020, 6, 1⟩, true, false⟩ = some ⟨2024, 5, 10⟩ ∧
    ende .wortlaut ⟨⟨2020, 5, 10⟩, some ⟨2020, 6, 1⟩, false, false⟩ = some ⟨2023, 6, 1⟩ ∧
    ende .wortlaut ⟨⟨2020, 5, 10⟩, none, false, false⟩ = some ⟨2050, 5, 10⟩ := by decide

/-- **Befund (Spannung zu § 1487a):** Ein spätes Recht ohne Kenntnis: nach dem Wortlaut endet die Frist dreißig Jahre nach dem Tod, nach der
    Rechtsprechung läuft noch keine Frist. -/
theorem lange_lesart_beispiel :
    ende .wortlaut ⟨⟨2020, 5, 10⟩, none, false, true⟩ = some ⟨2050, 5, 10⟩ ∧
    ende .rechtsprechung ⟨⟨2020, 5, 10⟩, none, false, true⟩ = none := by decide

/-! ## Ausschlussfristen (§ 1491) -/

/-- Tatsachen zum Ablauf einer Ausschlussfrist. Keine Voreinstellungen. -/
structure Ablauf where
  /-- Die Ausschlussfrist (Präklusivfrist) ist abgelaufen. -/
  abgelaufen : Bool
  /-- Die Frist wurde unverschuldet versäumt. -/
  unverschuldetVersaeumt : Bool
  /-- Der Anspruchsgegner hat durch sein Verhalten veranlasst, dass der Berechtigte die Forderung nicht fristgerecht geltend machte. -/
  vomGegnerVeranlasst : Bool
  deriving DecidableEq, Repr

/-- RS0034591 und RS0016824: Darf sich der Anspruchsgegner auf den Ablauf der Ausschlussfrist berufen? Ohne Ablauf gibt es nichts, worauf er sich berufen kann
    (`nein`). Ein veranlassendes Verhalten des Gegners ist nach RS0016824 erforderlich, aber nicht ausdrücklich hinreichend für eine gegen Treu und Glauben
    verstoßende Berufung: `offen`. Die unverschuldete Versäumung allein ändert nichts. -/
def berufungAufAblauf (a : Ablauf) : Wertung :=
  if a.abgelaufen = false then nein else if a.vomGegnerVeranlasst = true then offen else ja

/-- **Befund (RS0034591):** Die unverschuldete Versäumung ändert nichts am Ergebnis. -/
theorem unverschuldet_aendert_nichts (a : Ablauf) :
    berufungAufAblauf { a with unverschuldetVersaeumt := true } = berufungAufAblauf { a with unverschuldetVersaeumt := false } := by
  rfl

/-- **Befund (RS0016824):** Steht ein veranlassendes Verhalten des Gegners fest, bleibt die Berufung auf den Ablauf offen. -/
theorem veranlasst_offen (a : Ablauf) (h1 : a.abgelaufen = true) (h2 : a.vomGegnerVeranlasst = true) :
    berufungAufAblauf a = offen := by
  simp [berufungAufAblauf, h1, h2]

/-- Beispiele: abgelaufen und nicht veranlasst: ja; abgelaufen und veranlasst: offen; nicht abgelaufen: nein. -/
theorem berufung_beispiele :
    berufungAufAblauf ⟨true, true, false⟩ = ja ∧ berufungAufAblauf ⟨true, false, true⟩ = offen ∧
    berufungAufAblauf ⟨false, false, false⟩ = nein := by decide

end AustrianLawLean.ABGB.VerjaehrungKurzeFristen

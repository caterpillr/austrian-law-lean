import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.UrlG.Antritt2
import AustrianLawLean.LAG.Entgeltfortzahlung

/-!
# Landarbeitsgesetz 2021: Urlaub, Ausmaß, Verbrauch, Verjährung und Kostvergütung (§§ 98 bis 103 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 98 (`NOR40232717`), § 99 (`NOR40232718`),
§ 100 (`NOR40232719`), § 101 (`NOR40232720`), § 102 (`NOR40232721`), § 103 (`NOR40232722`). Alle sechs lauten in der Fassung vom
1. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz, es gibt keine
Landes-Ausführungsgesetze zu modellieren (Begründung im Dateikopf von `LAG.Arbeitszeit`). Die Ersatzleistung bei Beendigung (§ 105) steht in
`LAG.Urlaubsersatz`.

Zitate:
* **§ 98 Abs 1 LAG:** „Der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt für jedes Arbeitsjahr ein ununterbrochener bezahlter Urlaub. Das
  Urlaubsausmaß beträgt bei einer Dienstzeit von weniger als 25 Jahren 30 Werktage und erhöht sich nach Vollendung des 25. Jahres auf 36
  Werktage.“
* **§ 98 Abs 2 LAG:** „Der Anspruch auf Urlaub entsteht in den ersten sechs Monaten des ersten Arbeitsjahres im Verhältnis zu der im
  Arbeitsjahr zurückgelegten Dienstzeit, nach sechs Monaten in voller Höhe. Ab dem zweiten Arbeitsjahr entsteht der gesamte Urlaubsanspruch
  mit Beginn des Arbeitsjahres. Der Urlaubsanspruch wird durch Zeiten, in denen kein Anspruch auf Entgelt besteht, nicht verkürzt, sofern
  nicht gesetzlich ausdrücklich anderes bestimmt wird.“
* **§ 99 Abs 1 LAG:** „Für die Bemessung des Urlaubsausmaßes sind Dienstzeiten bei derselben Arbeitgeberin bzw. beim selben Arbeitgeber,
  die keine längeren Unterbrechungen als jeweils drei Monate aufweisen, zusammenzurechnen. Diese Zusammenrechnung unterbleibt jedoch, wenn
  die Unterbrechung durch eine Arbeitnehmerkündigung, durch einen vorzeitigen Austritt ohne wichtigen Grund oder eine von der
  Arbeitnehmerin bzw. vom Arbeitnehmer verschuldete Entlassung eingetreten ist.“
* **§ 99 Abs 3 LAG:** „Zeiten nach Abs. 2 Z 1, 5 und 6 sind insgesamt nur bis zum Höchstausmaß von fünf Jahren anzurechnen. Zeiten nach Z 2
  sind darüber hinaus bis zu einem Höchstausmaß von weiteren zwei Jahren anzurechnen.“
* **§ 100 Abs 2 LAG:** „Die Arbeitnehmerin bzw. der Arbeitnehmer kann den Zeitpunkt des Antritts eines Tages des zustehenden Urlaubs einmal
  pro Urlaubsjahr einseitig bestimmen. Die Arbeitnehmerin bzw. der Arbeitnehmer hat den Zeitpunkt spätestens drei Monate im Vorhinein
  schriftlich bekannt zu geben.“
* **§ 100 Abs 3 LAG:** „Es steht der Arbeitnehmerin bzw. dem Arbeitnehmer frei, auf Ersuchen der Arbeitgeberin bzw. des Arbeitgebers den
  bekannt gegebenen Urlaubstag nicht anzutreten. In diesem Fall hat die Arbeitnehmerin bzw. der Arbeitnehmer weiterhin Anspruch auf diesen
  Urlaubstag. Weiters hat sie bzw. er für den bekannt gegebenen Tag außer dem Urlaubsentgelt Anspruch auf das für die geleistete Arbeit
  gebührende Entgelt, insgesamt daher das doppelte Entgelt, womit das Recht gemäß Abs. 2 erster Satz konsumiert ist.“
* **§ 100 Abs 5 LAG:** „Der Urlaub kann in zwei Teilen verbraucht werden, doch muss ein Teil mindestens sechs Werktage betragen.“
* **§ 100 Abs 7 LAG:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist.
  Diese Frist verlängert sich bei Inanspruchnahme einer Karenz gemäß den §§ 35 bis 39 um den Zeitraum der Karenz.“
* **§ 101 Abs 1 LAG:** „Erkrankt oder verunglückt eine Arbeitnehmerin bzw. ein Arbeitnehmer während des Urlaubes, ohne dies vorsätzlich oder
  grob fahrlässig herbeigeführt zu haben, so werden auf Werktage fallende Tage der Erkrankung, an denen die Arbeitnehmerin bzw. der
  Arbeitnehmer durch die Erkrankung arbeitsunfähig war, auf das Urlaubsausmaß nicht angerechnet, wenn die Erkrankung länger als drei
  Kalendertage gedauert hat.“
* **§ 102 Abs 3 LAG:** „In allen anderen Fällen ist für die Urlaubsdauer das regelmäßige Entgelt zu zahlen. Regelmäßiges Entgelt ist jenes
  Entgelt, das der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt hätte, wenn der Urlaub nicht angetreten worden wäre.“
* **§ 102 Abs 5 LAG:** „Ist Kost vereinbart und nimmt sie die Arbeitnehmerin bzw. der Arbeitnehmer während des Urlaubes nicht in Anspruch, so
  gebührt ihr bzw. ihm an ihrer Stelle für jeden Urlaubstag einschließlich der in den Urlaub fallenden Sonn- und Feiertage eine Vergütung in
  der Höhe des Eineinhalbfachen der für Zwecke der Sozialversicherung festgesetzten Bewertungssätze.“
* **§ 102 Abs 7 LAG:** „Das Urlaubsentgelt ist bei Antritt des Urlaubes für die ganze Urlaubsdauer im Voraus zu zahlen.“
* **§ 103 LAG:** „Vereinbarungen zwischen Arbeitgeberin bzw. Arbeitgeber und Arbeitnehmerin bzw. Arbeitnehmer, die für den Nichtverbrauch des
  Urlaubes Geld oder sonstige vermögenswerte Leistungen der Arbeitgeberin bzw. des Arbeitgebers vorsehen, sind rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG" --gericht Justiz --text` (20 Treffer) und `"LAG 2021 §98"`, `"LAG 2021 §105"` (je 0 Treffer). Keine Entscheidung zu den §§ 98 ff LAG 2021. Der OGH
hat 1982 zu „LAG §65b“ und „§68“ des damals geltenden (früheren) Landarbeitsgesetzes entschieden (RS0063938, `ECLI:AT:OGH0002:1982:RS0063938`): »Auch das neue UrlG bindet die Übertragung von
Ansprüchen auf Urlaub oder Resturlaub an keine besonderen Voraussetzungen, also auch nicht an eine Geltendmachung des Urlaubsanspruches durch den
Arbeitnehmer.« Das betrifft das UrlG und Vorgängerbestimmungen vor dem LAG 1984 (die Paragrafen sind weder die §§ 98 ff LAG 2021 noch die Bestimmungen des LAG 1984 gleicher Nummer); eine Übertragung auf § 100 Abs 7 LAG 2021 wäre
eine Analogie und ist nicht modelliert. Das Modul `AngG.Arbeitsvertrag` führt die Spannung des unionsrechtlich gesicherten Urlaubs (OGH RS0134421) für
§ 4 Abs 5 UrlG; ob sie für § 100 Abs 7 LAG gilt, ist offen (Issue #178, teilweise): Eine Entscheidung zu § 100 Abs 7 LAG oder zu einer anderen
Landarbeits-Urlaubsverjährung gibt es im RIS nicht (am 9. 12. 2026 gesucht: Norm „LAG“ 20 Treffer, nur alte Paragraphen; „LAG 2021“ 0 Treffer; Volltext
zu Landarbeitsgesetz, Urlaub, Hinweispflicht, Verjährung ohne Entscheidung zum LAG). Die Begründung der Entscheidung OGH 8 ObA 23/23z, 27. 6. 2023
(`JJT_20230627_OGH0002_008OBA00023_23Z0000_000`) stützt sich aber nicht auf das UrlG, sondern auf das Unionsrecht: „Nach Art 31 Abs 2 GRC hat jeder
Arbeitnehmer das Recht auf bezahlten Jahresurlaub. Nach Art 7 Abs 1 der Arbeitszeit-Richtlinie 2003/88/EG gebührt dem Arbeitnehmer ein bezahlter
Mindestjahresurlaub von vier Wochen.“ (Rz 10) und: „Aufgrund dieser Entscheidung des EuGH steht nunmehr fest, dass der unionsrechtlich gesicherte
Urlaubsanspruch nicht verjähren kann, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber dem Arbeitnehmer nicht nachgekommen ist.“
(Rz 13, nach EuGH C-120/21). Beide Vorgaben unterscheiden nach ihrem Wortlaut nicht nach Branchen; eine Übertragung auf die vier Wochen
Mindesturlaub im LAG liegt daher nahe, ist aber eine **Analogie** (eigene Überlegung, keine Entscheidung zum LAG). `verjaehrt` fragt deshalb, ob der Betrieb zum
Verbrauch aufgefordert und auf die Verjährung hingewiesen hat: Mit Hinweis gilt die Frist nach dem Wortlaut, ohne Hinweis ist es nach ihrem Ende `offen`. Wie § 4 Abs 5 UrlG kennt der
Wortlaut von § 100 Abs 7 LAG keine Hinweis-Ausnahme (Satz 1 ist wortgleich; Satz 2 verweist auf die Karenz nach den §§ 35 bis 39 LAG).

## Befunde

* **Wie im UrlG: 30 Werktage, 36 ab 25 Jahren (`ausmass_grenzen`):** Das Ausmaß springt bei 300 Monaten Dienstzeit; Vordienstzeiten zählen mit, mit
  denselben Höchstgrenzen (`anrechnung_hoechstens_84`, Lesart des Moduls `UrlG.Anspruch`; das LAG nennt zusätzlich die „Beschäftigung als Arbeitskraft
  nach § 2 Abs 3“ in Z 1, sie ist im Modell ein Eintrag der Zeiten nach Z 1).
* **Ein einziger Urlaubstag darf einseitig bestimmt werden (`einseitiger_tag_grenzen`):** nur einmal pro Urlaubsjahr, schriftlich, und die Bekanntgabe muss
  drei Monate vorher erfolgen. Wer am 1. 3. für den 1. 6. bekannt gibt, ist rechtzeitig, am 2. 3. nicht mehr (Lesart zu „spätestens drei Monate im
  Vorhinein“, siehe Annahmen). Verzichtet die Arbeitnehmerin auf Ersuchen der Arbeitgeberin, ist der Tag doppelt zu bezahlen (`verzicht_doppelt`).
* **Verjährung nach zwei Jahren (`lag_urlaub_klage_beispiele`):** Ob der Anspruch bei einer Klage verjährt ist, sagt `verjaehrt`: Für ein Urlaubsjahr, das am
  31. 12. 2026 endet, läuft die Frist rechnerisch bis Sonntag, 31. 12. 2028 (`ablauf_grenzen`); weil auch Neujahr frei ist, genügt die Klage am Dienstag,
  2. 1. 2029, am 3. 1. ist der Anspruch verjährt, wenn der Betrieb hingewiesen hat, sonst ist es `offen` (Lesart zum freien letzten Tag, Annahme 3). Eine Karenz
  verlängert die Frist um ihre Dauer.
* **Rechnerischer Ablauf allgemein (`karenz_nie_frueher`, `ablauf_tage`):** Dieser Befund und die Sätze zu `rechnerischAbgelaufen` meinen mit
  ‚verjährt‘ nur, dass der letzte Tag der Frist rechnerisch vorbei ist; ein freier letzter Tag und eine Hemmung sind darin nicht enthalten. Für jedes gültige Ende des Urlaubsjahres ab 1600 und jeden
  gültigen Stichtag (für `ablauf_tage` ab 1600) im Modell: Eine längere Karenz lässt den Anspruch nie früher verjähren (das sagt schon der Wortlaut: die Frist „verlängert sich“);
  ohne Karenz ist der Anspruch bis 730 Tage nach dem Ende des Urlaubsjahres nie verjährt und ab dem 732. Tag immer; am 731. Tag kommen beide Ausgänge
  vor (`ablauf_tag_731`: verjährt bei Ende 31. 12. 2025, nicht verjährt bei Ende 31. 12. 2026, dessen Frist den 29. 2. 2028 umfasst). Verjährt
  bleibt verjährt (`abgelaufen_bleibt`, Hilfssatz). Das folgt aus der Monatsrechnung in `Grundlagen.Datum` (`Grundlagen.Datum.plusMonate_mono_monate`,
  `Grundlagen.Datum.zwei_jahre_laenge`). Die Tageszahlen 730, 731 und 732 hängen an der Lesart der Fristberechnung (Annahme 3), die der Wortlaut nicht vorgibt. Ob die Verjährung ohne Hinweis des Betriebs
  überhaupt eintritt, sagt diese Rechnung nicht; `verjaehrt` antwortet dann `offen` (Abschnitt „Rechtsprechung“).
* **Der Ablöseverbot-Satz sagt nur „unwirksam“ (`abloese_unwirksam`):** § 103 macht Vereinbarungen unwirksam, die Geld für den Nichtverbrauch vorsehen; für
  andere Vereinbarungen sagt er nichts.
* **Krankheit im Urlaub (`krankheit_grenze`):** drei Kalendertage unschädlich, ab dem vierten werden die Werktage der Erkrankung nicht angerechnet (Wortlaut
  gleich § 5 Abs 1 UrlG; Modell von `UrlG.Anspruch` verwendet).

## Annahmen und Lesarten

1. Zeiten sind ganze Monate (Dienstzeit) bzw. Kalendertage (Fristen); das Ausmaß richtet sich nach den Dienstmonaten zu Beginn des Arbeitsjahres.
2. **„Spätestens drei Monate im Vorhinein“ (§ 100 Abs 2 Satz 2):** gelesen als mindestens drei Monate vor dem Urlaubstag, mit der Monatsrechnung des
   Tages gleicher Benennung (Bekanntgabe am 1. 3. für den 1. 6. genügt). Wörtlich „spätestens“ könnte auch „frühestens“ gemeint sein; Rechtsprechung dazu gibt es im
   RIS nicht (Issue-Kandidat).
3. **Verjährung:** „Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres“: die Frist endet mit Ablauf des Tages, der durch seine Benennung dem Ende des
   Urlaubsjahres zwei Jahre später entspricht (Klemmregel am Monatsende, `Datum.plusMonate`); eine Karenz verlängert sie um ihre Dauer in ganzen Monaten
   (Lesart; das LAG ordnet keine Fristberechnung an, die Lesart folgt dem Grundsatz des § 902 Abs 2 ABGB). `verjaehrt` rechnet die Karenz auch in
   Kalendertagen und lässt einen freien letzten Tag rücken. Lesart, Gegenlesart, Rechtsprechung zum gleichlautenden § 4 Abs 5 UrlG und die Abfragen
   stehen in `UrlG.Verjaehrung`; zu § 100 Abs 7 LAG selbst ist keine Entscheidung gefunden.
4. **Urlaubsjahre, die vor dem 1. 7. 2021 endeten, mit Karenz:** Damals galten die Landarbeitsordnungen der Länder. Bis 2012 verlängerte nach der Grundsatzbestimmung
   nur der Teil der Karenz über zehn Monate (§ 69 Abs 5 LAG 1984, `NOR40075999`); BGBl. I Nr. 19/2012 Art 2 änderte nur diese Grundsatzbestimmung (`NOR40137148`),
   wirksam wurde das erst durch die Gesetze der Länder. Wann jedes Land nachgezogen hat, ist nicht geprüft. Das Modell rechnet deshalb ohne Karenz und mit der
   ganzen Karenz; gehen die Rechnungen auseinander, ist es `offen`.
5. Die Kostvergütung (§ 102 Abs 5) rechnet mit dem Bewertungssatz je Tag als Parameter; die Sätze der Sozialversicherung sind nicht gelesen. Das
   Eineinhalbfache wird in Cent abgerundet (höchstens ein halber Cent).
6. Die Durchschnittsbildung der 13 Wochen (§ 102 Abs 4) und die abweichenden Regelungen durch Kollektivvertrag (Abs 6) sind nicht modelliert.

## Nicht modelliert

* `@nicht-modelliert 20011524/p98/abs4/satz1: Kollektivvertrag oder Betriebsvereinbarung kann ein anderes Urlaubsjahr vereinbaren (Inhalt der Vereinbarung); Rechenregeln Z 1 und 3 stehen oben`
* `@nicht-modelliert 20011524/p98/abs4/satz2: Ermächtigung, was die Vereinbarung vorsehen kann (Z 1 bis 3); ohne eigene Rechengröße`
* `@nicht-modelliert 20011524/p98/abs4/z3/satz1: Ansprüche der seit mindestens einem Jahr Beschäftigten für den Umstellungszeitraum gesondert berechnet (Inhalt der Vereinbarung); Rechnung in Satz 2 bis 4 oben`
* `@nicht-modelliert 20011524/p98/abs4/z2: höheres Ausmaß erst im überwiegenden Kalenderjahr, wenn vereinbart, ohne Rechengröße`
* `@nicht-modelliert 20011524/p98/abs5: zusätzlicher Urlaub für begünstigte Behinderte durch Kollektivvertrag und Fortgelten alter Ansprüche aus den Ausführungsgesetzen (Inhalte, nicht modelliert; ein höherer Anspruch kann daneben bestehen)`
* `@nicht-modelliert 20011524/p99/abs4: zusammenfallende Zeiten zählen einmal; die Eingaben führen keine Überlappung`
* `@nicht-modelliert 20011524/p100/abs1: Antritt nach Vereinbarung unter Rücksichtnahme, Wertung ohne Rechengröße`
* `@nicht-modelliert 20011524/p101/abs3/satz1: Mitteilung der Erkrankung; Folge der Versäumnis in Satz 6 (Eingabe `meldeUndNachweisErfuellt`)`
* `@nicht-modelliert 20011524/p101/abs3/satz2: Rechtzeitigkeit der nachgeholten Mitteilung, Eingabe`
* `@nicht-modelliert 20011524/p101/abs3/satz3: Vorlage des Zeugnisses, Eingabe`
* `@nicht-modelliert 20011524/p101/abs3/satz4: behördliche Bestätigung bei Erkrankung im Ausland, Eingabe`
* `@nicht-modelliert 20011524/p101/abs3/satz5: Ausnahme bei Behandlung in einer Krankenanstalt, Eingabe`
* `@nicht-modelliert 20011524/p102/abs6: Kollektivvertrag kann Begriff und Berechnung abweichend regeln (Inhalt)`
* Teilzeit und der Mindesturlaub nach der Richtlinie 2003/88/EG. Aufzeichnungen (§ 104) in `LAG.Schutz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98 bis 103 LAG (Ausmaß, Vordienstzeiten, Verbrauch, einseitiger Urlaubstag, Verjährung, Kostvergütung, Ablöseverbot) | `ausmass_wie_urlg`, `einseitiger_tag_grenzen`, `lag_urlaub_klage_beispiele`, `lag_urlaub_karenz_vor_2021`, `karenz_nie_frueher`, `ablauf_tage`, `teilung_grenzen`, `abloese_unwirksam`

namespace AustrianLawLean.LAG.Urlaub

open AustrianLawLean.Grundlagen

/-- § 98 Abs 1 LAG: Urlaubsausmaß in Werktagen bei `monate` Dienstmonaten: 30 Werktage bei weniger als 25 Jahren (300 Monaten), nach
    Vollendung des 25. Jahres 36.
    @key 20011524/p98/abs1/satz1
    @key 20011524/p98/abs1/satz2 -/
def ausmass (monate : Nat) : Nat := if 300 ≤ monate then 36 else 30

/-- Befund (§ 98 Abs 1, beidseitig): 299 Monate (24 Jahre und 11 Monate) 30 Werktage, 300 Monate 36 Werktage. -/
theorem ausmass_grenzen : ausmass 299 = 30 ∧ ausmass 300 = 36 ∧ ausmass 0 = 30 := by decide

/-- Befund (§ 98 Abs 1): Das Ausmaß ist immer 30 oder 36 Werktage. -/
theorem ausmass_nur_30_oder_36 (m : Nat) : ausmass m = 30 ∨ ausmass m = 36 := by
  unfold ausmass; split <;> simp

/-- Befund (§ 98 Abs 1): Mehr Dienstzeit gibt nie weniger Urlaub. -/
theorem ausmass_monoton (a b : Nat) (h : a ≤ b) : ausmass a ≤ ausmass b := by
  unfold ausmass; split <;> split <;> omega

/-- Befund (Vergleich mit § 2 Abs 1 UrlG): Das Ausmaß ist dasselbe wie im UrlG-Modell (`UrlG.Anspruch.ausmass`) für jede Dienstzeit. -/
theorem ausmass_wie_urlg (m : Nat) : ausmass m = UrlG.Anspruch.ausmass m := by
  unfold ausmass UrlG.Anspruch.ausmass AngG.Arbeitsvertrag.jahresurlaubWerktage
  have : 25 ≤ m / 12 ↔ 300 ≤ m := by omega
  by_cases h : 300 ≤ m <;> simp [h, this]

/-- § 99 Abs 1 LAG: Dienstzeiten bei derselben Arbeitgeberin bzw. demselben Arbeitgeber werden für das Urlaubsausmaß zusammengerechnet, wenn
    die Unterbrechung höchstens drei Monate dauerte und nicht von der Arbeitnehmerin bzw. dem Arbeitnehmer verursacht wurde (Kündigung,
    Austritt ohne wichtigen Grund, verschuldete Entlassung).
    @key 20011524/p99/abs1/satz1
    @key 20011524/p99/abs1/satz2 -/
def zusammenrechnung (unterbrechungMonate : Nat) (vomArbeitnehmerVerursacht : Bool) : Bool :=
  decide (unterbrechungMonate ≤ 3) && !vomArbeitnehmerVerursacht

/-- Befund (§ 99 Abs 1, beidseitig): Drei Monate Unterbrechung werden noch zusammengerechnet, vier nicht mehr, und auch drei nicht, wenn die
    Arbeitnehmerin bzw. der Arbeitnehmer gekündigt hat. -/
theorem zusammenrechnung_grenze :
    zusammenrechnung 3 false = true ∧ zusammenrechnung 4 false = false ∧ zusammenrechnung 3 true = false := by decide

/-- Dienstzeit für das Ausmaß in Monaten: Dienstzeit bei der Arbeitgeberin bzw. dem Arbeitgeber (schon zusammengerechnet) plus angerechnete
    Zeiten nach § 99 Abs 2 und 3 (Lesart von `UrlG.Anspruch.Anrechnung.monate`, wortgleiche Regel).
    @key 20011524/p99/abs2/satz1
    @key 20011524/p99/abs2/z1
    @key 20011524/p99/abs2/z2
    @key 20011524/p99/abs2/z3
    @key 20011524/p99/abs2/z4
    @key 20011524/p99/abs2/z5
    @key 20011524/p99/abs2/z6
    @key 20011524/p99/abs3/satz1
    @key 20011524/p99/abs3/satz2 -/
def dienstzeitMonate (beimArbeitgeber : Nat) (a : UrlG.Anspruch.Anrechnung) : Nat := beimArbeitgeber + a.monate

/-- Befund (§ 99 Abs 3, Lesart): Ohne Hochschulstudium und Haftzeit werden höchstens 84 Monate (sieben Jahre) angerechnet; Anwendung des Satzes
    von `UrlG.Anspruch.anrechnung_hoechstens_84_ohne_hochschule`. Beispiel: 18 Jahre im Betrieb, 5 Jahre Selbständigkeit, 4 Jahre Oberstufe
    ergeben 300 Monate, also 36 Werktage; mit 17 Jahren im Betrieb 30. -/
theorem anrechnung_hoechstens_84 (a : UrlG.Anspruch.Anrechnung) (h3 : a.hochschule = 0) (h4 : a.haft = 0) : a.monate ≤ 84 :=
  UrlG.Anspruch.anrechnung_hoechstens_84_ohne_hochschule a h3 h4

/-- Beispiel zu § 99: Vordienstzeiten ziehen die Schwelle von 25 Jahren vor (216 Monate im Betrieb, 60 Monate selbständig, 48 Monate Oberstufe:
    60 + 24 angerechnet, zusammen 300 Monate). -/
theorem vordienstzeiten_vorziehen_die_schwelle :
    ausmass (dienstzeitMonate 216 { selbstaendig := [60], schule := 48 }) = 36 ∧
    ausmass (dienstzeitMonate 216 {}) = 30 ∧ ausmass (dienstzeitMonate 204 { selbstaendig := [60], schule := 48 }) = 30 := by
  decide

/-- § 98 Abs 2 LAG: Anspruch im ersten Arbeitsjahr als Bruch (Zähler, Nenner) in Werktagen: in den ersten sechs Monaten im Verhältnis der
    zurückgelegten Dienstzeit (`tage` von `jahrestage`), nach sechs Monaten in voller Höhe (`sechsMonateErreicht`).
    @key 20011524/p98/abs2/satz1
    @key 20011524/p98/abs2/satz2
    @key 20011524/p98/abs2/satz3 -/
def anspruchErstesJahr (ausmassWerktage tage jahrestage : Nat) (sechsMonateErreicht : Bool) : Nat × Nat :=
  if sechsMonateErreicht then (ausmassWerktage * jahrestage, jahrestage) else (ausmassWerktage * tage, jahrestage)

/-- Beispiel (§ 98 Abs 2): Nach drei Monaten (91 von 365 Tagen) ein Viertel von 30 Werktagen (Bruch 2730/365), nach sechs Monaten voll
    (30 · 365/365). -/
example : anspruchErstesJahr 30 91 365 false = (30 * 91, 365) ∧ anspruchErstesJahr 30 200 365 true = (30 * 365, 365) := by decide

/-- § 100 Abs 5 LAG: Der Urlaub kann in zwei Teilen verbraucht werden, ein Teil mindestens sechs Werktage; `teile` sind die Teile in Werktagen.
    @key 20011524/p100/abs5 -/
def teilungZulaessig (teile : List Nat) : Bool :=
  decide (teile.length ≤ 2) && (decide (teile.length < 2) || teile.any (fun t => decide (6 ≤ t)))

/-- Befund (§ 100 Abs 5, beidseitig): 6 + 24 zulässig, 5 + 5 und 5 + 25 nicht (ein Teil muss mindestens sechs Werktage haben; 5 + 25 hat 25), drei Teile nie. -/
theorem teilung_grenzen :
    teilungZulaessig [30] = true ∧ teilungZulaessig [6, 24] = true ∧ teilungZulaessig [3, 27] = true ∧
    teilungZulaessig [5, 5] = false ∧ teilungZulaessig [10, 10, 10] = false := by decide

/-- Befund (§ 100 Abs 5): Drei oder mehr Teile sind nie zulässig; die Teilung ist wie im UrlG-Modell (`UrlG.Anspruch.teilungZulaessig`). -/
theorem teilung_wie_urlg (teile : List Nat) : teilungZulaessig teile = UrlG.Anspruch.teilungZulaessig teile := rfl

/-- § 100 Abs 2 LAG: Kann die Arbeitnehmerin bzw. der Arbeitnehmer einen Urlaubstag einseitig bestimmen? Nur einmal pro Urlaubsjahr
    (`schonGenutzt`), schriftlich, und die Bekanntgabe am `bekanntgabe` muss mindestens drei Monate vor dem Urlaubstag `tag` liegen (Lesart,
    Annahme 2: `plusMonate bekanntgabe 3 ≤ tag`).
    @key 20011524/p100/abs2/satz1
    @key 20011524/p100/abs2/satz2 -/
def einseitigerTagMoeglich (schonGenutzt schriftlich : Bool) (bekanntgabe tag : Datum) : Bool :=
  !schonGenutzt && schriftlich && Datum.le (bekanntgabe.plusMonate 3) tag

/-- Befund (§ 100 Abs 2, beidseitig): Bekanntgabe am 1. 3. 2027 für den 1. 6. 2027 genügt (genau drei Monate), am 2. 3. 2027 nicht mehr; nicht
    schriftlich oder schon genutzt geht nicht. -/
theorem einseitiger_tag_grenzen :
    einseitigerTagMoeglich false true ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = true ∧
    einseitigerTagMoeglich false true ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ = false ∧
    einseitigerTagMoeglich false false ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = false ∧
    einseitigerTagMoeglich true true ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = false := by decide

/-- § 100 Abs 3 LAG: Entgelt in Cent für einen bekannt gegebenen Urlaubstag, den die Arbeitnehmerin bzw. der Arbeitnehmer auf Ersuchen der
    Arbeitgeberin bzw. des Arbeitgebers nicht antritt: Urlaubsentgelt plus das für die geleistete Arbeit gebührende Entgelt („insgesamt daher das
    doppelte Entgelt“). Der Anspruch auf den Urlaubstag selbst bleibt.
    @key 20011524/p100/abs3/satz1
    @key 20011524/p100/abs3/satz2
    @key 20011524/p100/abs3/satz3 -/
def entgeltBeiVerzichtCent (urlaubsentgeltCent arbeitsentgeltCent : Nat) : Nat := urlaubsentgeltCent + arbeitsentgeltCent

/-- Befund (§ 100 Abs 3): Bei gleichem Tagesentgelt (9 600 Cent) ergibt der Verzicht das Doppelte. -/
theorem verzicht_doppelt : entgeltBeiVerzichtCent 9600 9600 = 19200 ∧ entgeltBeiVerzichtCent 9600 9600 = 2 * 9600 := by decide

/-- § 100 Abs 7 LAG: Ist der Urlaubsanspruch aus dem Urlaubsjahr, das am `ende` endet, verjährt, wenn am Tag `klage` geklagt wird? Satz 1 lautet wie § 4 Abs 5
    UrlG, darum rechnet `UrlG.Verjaehrung`: zwei Jahre, verlängert um eine Karenz nach den §§ 35 bis 39 (in Tagen und Monaten), ein freier letzter Tag rückt.
    Eine Klage vor dem 1. 7. 2021 ist `offen` (das LAG 2021 galt noch nicht). Endete das Urlaubsjahr vor diesem Tag, zählt eine Karenz nur, soweit es
    ohne sie und mit der ganzen Karenz gleich ausgeht (Annahme 4). `arbeitgeberHinweisErfolgt`: Der Betrieb hat zum Verbrauch aufgefordert und auf die Verjährung
    hingewiesen; ohne Hinweis ist es nach dem Ende der Frist `offen`, weil dazu beim LAG nichts entschieden ist (Kopf).
    @key 20011524/p100/abs7/satz1
    @key 20011524/p100/abs7/satz2 -/
def verjaehrt (k : Fristende.Fristkalender) (ende klage : Datum) (karenz : Option UrlG.Verjaehrung.Karenz)
    (hemmungBehauptet arbeitgeberHinweisErfolgt : Bool) : Wertung.Wertung :=
  if Datum.lt klage ⟨2021, 7, 1⟩ then .offen
  else UrlG.Verjaehrung.mitHinweis
    (if Datum.lt ende ⟨2021, 7, 1⟩ then
      UrlG.Verjaehrung.mitKarenz k ende klage karenz hemmungBehauptet (fun z =>
        Lesarten.zusammen (UrlG.Verjaehrung.verjaehrt k ende klage none hemmungBehauptet) (UrlG.Verjaehrung.mitGanzerKarenz k ende klage z hemmungBehauptet))
     else UrlG.Verjaehrung.verjaehrt k ende klage karenz hemmungBehauptet) arbeitgeberHinweisErfolgt

/-- Befund (§ 100 Abs 7), Urlaubsjahr bis 31. 12. 2026, mit Hinweis des Betriebs: Das rechnerische Ende ist Sonntag, der 31. 12. 2028; am Dienstag, 2. 1. 2029, ist
    der Anspruch nicht verjährt, am 3. 1. verjährt, bei behaupteter Hemmung `offen`. Ohne Hinweis ist er am 2. 1. ebenso wenig verjährt, am 3. 1. aber `offen`. Mit
    zwölf Monaten Karenz (365 Tage) endet die Frist am Montag, 31. 12. 2029: an diesem Tag nicht verjährt, am 1. 1. 2030 verjährt. Mit zwei Monaten (62 Tagen)
    gehen die Rechnungen am 1. 3. 2029 auseinander: `offen`. Urlaubsjahr bis 31. 12. 2018: am 30. 6. 2021 `offen` (LAG 2021 noch nicht in Kraft), am 1. 7. 2021
    verjährt. -/
theorem lag_urlaub_klage_beispiele :
    verjaehrt (Fristende.argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 6, 30⟩ none false true = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 7, 1⟩ none false true = .ja ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ none false true = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none false true = .ja ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none true true = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ none false false = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none false false = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ (some ⟨12, false, 365, none⟩) false true = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ (some ⟨12, false, 365, none⟩) false true = .ja ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 1⟩ (some ⟨2, false, 62, none⟩) false true = .offen := by
  decide +kernel

/-- Befund (Annahme 4), zwölf Monate Karenz (365 Tage), mit Hinweis. Urlaubsjahr bis Mittwoch, 30. 6. 2021: Ohne Karenz endete die Frist am Freitag, 30. 6. 2023, mit der ganzen am
    Sonntag, 30. 6. 2024; bis 30. 6. 2023 nicht verjährt, dann bis Montag, 1. 7. 2024, `offen`, am 2. 7. verjährt. Endet das Urlaubsjahr einen Tag später, gilt das LAG
    2021: am 1. 7. 2024 nicht verjährt, am 2. 7. verjährt. -/
theorem lag_urlaub_karenz_vor_2021 :
    verjaehrt (Fristende.argKalender .offen) ⟨2021, 6, 30⟩ ⟨2023, 6, 30⟩ (some ⟨12, false, 365, none⟩) false true = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2021, 6, 30⟩ ⟨2023, 7, 1⟩ (some ⟨12, false, 365, none⟩) false true = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2021, 6, 30⟩ ⟨2024, 7, 1⟩ (some ⟨12, false, 365, none⟩) false true = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2021, 6, 30⟩ ⟨2024, 7, 2⟩ (some ⟨12, false, 365, none⟩) false true = .ja ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2021, 7, 1⟩ ⟨2024, 7, 1⟩ (some ⟨12, false, 365, none⟩) false true = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2021, 7, 1⟩ ⟨2024, 7, 2⟩ (some ⟨12, false, 365, none⟩) false true = .ja := by
  decide +kernel

/-- § 100 Abs 7 LAG, nur die Rechnung: Liegt der `stichtag` nach dem rechnerischen letzten Tag der Frist? Zwei Jahre ab dem Ende des Urlaubsjahres
    `ende`, verlängert um die Monate einer Karenz nach den §§ 35 bis 39 (`karenzMonate`), bis zum Ablauf des Tages gleicher Benennung (Lesart, Annahme 3).
    Das ist nicht die Antwort auf die Frage, ob der Anspruch verjährt ist: Ein freier letzter Tag und eine Hemmung fehlen; dafür gibt es `verjaehrt`. -/
def rechnerischAbgelaufen (ende stichtag : Datum) (karenzMonate : Nat) : Bool := Datum.lt (ende.plusMonate (24 + karenzMonate)) stichtag

/-- Befund (§ 100 Abs 7, beidseitig): Ende des Urlaubsjahres 31. 12. 2026: Am 31. 12. 2028 noch nicht verjährt, am 1. 1. 2029 verjährt; mit zwölf Monaten
    Karenz am 31. 12. 2029 noch nicht, am 1. 1. 2030 verjährt; im Schaltjahr: Ende 29. 2. 2024, Frist bis 28. 2. 2026 (Klemmregel). -/
theorem ablauf_grenzen :
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2028, 12, 31⟩ 0 = false ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 0 = true ∧
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ 12 = false ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ 12 = true ∧
    rechnerischAbgelaufen ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ 0 = false ∧ rechnerischAbgelaufen ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ 0 = true := by decide

/-- Befund (§ 100 Abs 7): Eine Karenz verlängert die Frist, kürzt sie nie: am Tag nach Ablauf der Zweijahresfrist ist der Anspruch ohne Karenz verjährt,
    mit sechs Monaten Karenz nicht (Beispiel 31. 12. 2026; allgemein für jedes Ende des Urlaubsjahres ab 1600 und jeden gültigen Stichtag:
    `karenz_nie_frueher`). -/
theorem karenz_verlaengert :
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 0 = true ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 6 = false := by decide

/-- Hilfssatz (ausgewiesen: Übersetzung von `rechnerischAbgelaufen` in Tageszahlen): Für ein gültiges Ende des Urlaubsjahres und einen gültigen
    Stichtag, beide ab 1600, ist die Frist genau dann rechnerisch abgelaufen, wenn der Stichtag eine größere Tageszahl hat als das rechnerische
    Ende der Frist (`Grundlagen.Datum.toTag_lt` und `Grundlagen.Datum.lt_of_toTag_lt`). -/
theorem rechnerisch_abgelaufen_gdw (ende stichtag : Datum) (k : Nat) (he : ende.gueltig = true) (he2 : 1600 ≤ ende.jahr)
    (hs : stichtag.gueltig = true) (hs2 : 1600 ≤ stichtag.jahr) :
    rechnerischAbgelaufen ende stichtag k = true ↔ Datum.toTag (ende.plusMonate (24 + k)) < Datum.toTag stichtag := by
  have hk := (Datum.plusMonate_klemmt ende (24 + k) he).1
  have hj : 1600 ≤ (ende.plusMonate (24 + k)).jahr := by simp only [Datum.plusMonate]; omega
  constructor
  · intro h
    exact Datum.toTag_lt _ _ hk hs hj h
  · intro h
    exact Datum.lt_of_toTag_lt _ _ hk hs hs2 h

/-- **Befund (§ 100 Abs 7, allgemein): Eine Karenz lässt die Verjährung nie früher eintreten.** Für jedes gültige Ende des Urlaubsjahres ab
    2000, jeden gültigen Stichtag und jede Zahl von Karenzmonaten `k ≤ k'`: Ist der Anspruch mit `k'` Monaten Karenz am Stichtag verjährt,
    dann auch mit `k` Monaten. Umgekehrt gelesen: Wer mit kürzerer Karenz noch nicht verjährt ist, ist es mit längerer auch nicht. Der Satz
    folgt aus der Monotonie der Monatsrechnung (`Grundlagen.Datum.plusMonate_mono_monate`) und gilt im Modell, also mit der Lesart der
    Fristberechnung (Annahme 3: Karenz in ganzen Monaten, Tag gleicher Benennung) und nach dem Wortlaut (ob die Verjährung ohne Hinweis
    des Betriebs eintritt, sagt das Modell nicht, siehe Kopf). Inhaltlich ist der Satz die Übertragung von
    `Grundlagen.Datum.plusMonate_mono_monate` auf `rechnerischAbgelaufen`: Weil das Gesetz die Karenz als Verlängerung der Frist anordnet, ist er die
    Monotonie der Monatsrechnung, keine eigene Wertung. -/
theorem karenz_nie_frueher (ende stichtag : Datum) (k k' : Nat) (hk : k ≤ k') (he : ende.gueltig = true)
    (he2 : 1600 ≤ ende.jahr) (hs : stichtag.gueltig = true) (h : rechnerischAbgelaufen ende stichtag k' = true) :
    rechnerischAbgelaufen ende stichtag k = true := by
  have hj : 1600 ≤ (ende.plusMonate (24 + k')).jahr := by simp only [Datum.plusMonate]; omega
  have hs2 : 1600 ≤ stichtag.jahr := by
    unfold rechnerischAbgelaufen Datum.lt at h
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    omega
  have h1 := (rechnerisch_abgelaufen_gdw ende stichtag k' he he2 hs hs2).1 h
  have h2 := Datum.plusMonate_mono_monate ende (24 + k) (24 + k') he he2 (by omega)
  exact (rechnerisch_abgelaufen_gdw ende stichtag k he he2 hs hs2).2 (Nat.lt_of_le_of_lt h2 h1)

/-- Beispiel zu `karenz_nie_frueher`: Ende des Urlaubsjahres 31. 12. 2026, Stichtag 1. 7. 2029: mit sechs Monaten Karenz verjährt (die Frist
    endete am 30. 6. 2029), also auch ohne Karenz. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 7, 1⟩ 0 = true :=
  karenz_nie_frueher _ _ 0 6 (by decide) (by decide) (by decide) (by decide) (by decide)

/-- Hilfssatz (§ 100 Abs 7): **Verjährt bleibt verjährt.** Ist der Anspruch an einem Stichtag verjährt, dann auch an jedem späteren
    Tag (für beliebige Werte; reine Ordnung der Daten, ausgewiesen: entfaltet `rechnerischAbgelaufen`, `Datum.lt` und `Datum.le`). -/
theorem abgelaufen_bleibt (ende stichtag spaeter : Datum) (k : Nat) (hle : Datum.le stichtag spaeter = true)
    (h : rechnerischAbgelaufen ende stichtag k = true) : rechnerischAbgelaufen ende spaeter k = true := by
  unfold rechnerischAbgelaufen Datum.lt at *
  unfold Datum.le at hle
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Beispiel zu `abgelaufen_bleibt`: Ende des Urlaubsjahres 31. 12. 2026, ohne Karenz am 1. 1. 2029 verjährt, also auch am 15. 3. 2030. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2030, 3, 15⟩ 0 = true :=
  abgelaufen_bleibt _ ⟨2029, 1, 1⟩ _ 0 (by decide) (by decide)

/-- **Befund (§ 100 Abs 7, allgemein, ohne Karenz): Die Verjährung tritt am 731. oder 732. Tag nach dem Ende des Urlaubsjahres ein.** Für jedes
    gültige Ende des Urlaubsjahres und jeden gültigen Stichtag, beide ab 1600: Liegt der Stichtag höchstens 730 Tage nach dem Ende, ist der
    Anspruch nicht verjährt; liegt er 732 Tage oder mehr danach, ist er verjährt. Grund: Zwei Jahre sind rechnerisch 730 oder 731 Tage
    (`Grundlagen.Datum.zwei_jahre_laenge`). Am 731. Tag kommen beide Ausgänge vor (`ablauf_tag_731`).
    Gilt im Modell, also mit der Lesart der Fristberechnung (Annahme 3), die der Wortlaut nicht vorgibt; ob die Verjährung ohne Hinweis des
    Betriebs eintritt, sagt das Modell nicht, siehe Kopf. -/
theorem ablauf_tage (ende stichtag : Datum) (he : ende.gueltig = true) (he2 : 1600 ≤ ende.jahr)
    (hs : stichtag.gueltig = true) (hs2 : 1600 ≤ stichtag.jahr) :
    (Datum.toTag stichtag ≤ Datum.toTag ende + 730 → rechnerischAbgelaufen ende stichtag 0 = false) ∧
    (Datum.toTag ende + 732 ≤ Datum.toTag stichtag → rechnerischAbgelaufen ende stichtag 0 = true) := by
  have hz := Datum.zwei_jahre_laenge ende he he2
  have hi := rechnerisch_abgelaufen_gdw ende stichtag 0 he he2 hs hs2
  rw [show 24 + 0 = 24 by rfl] at hi
  constructor
  · intro h
    cases hv : rechnerischAbgelaufen ende stichtag 0 with
    | false => rfl
    | true => have := hi.1 hv; omega
  · intro h
    exact hi.2 (by omega)

/-- Beispiel zu `ablauf_tage`: Ende des Urlaubsjahres 31. 12. 2026, Stichtag 31. 12. 2028 (731 Tage danach, unter 732): Die Aussage für
    730 Tage greift nicht, die für 732 Tage auch nicht; `ablauf_tag_731` rechnet den Fall aus. Hier angewendet auf den Stichtag
    1. 1. 2029, 732 Tage danach: verjährt. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 0 = true :=
  (ablauf_tage _ _ (by decide) (by decide) (by decide) (by decide)).2 (by decide)

/-- Beispiel zum ersten Teil von `ablauf_tage`: Ende des Urlaubsjahres 31. 12. 2025, Stichtag 31. 12. 2027, genau 730 Tage danach (letzter
    Tag der Frist): nicht verjährt. -/
example : Datum.toTag ⟨2027, 12, 31⟩ = Datum.toTag ⟨2025, 12, 31⟩ + 730 ∧
    rechnerischAbgelaufen ⟨2025, 12, 31⟩ ⟨2027, 12, 31⟩ 0 = false :=
  ⟨by decide, (ablauf_tage _ _ (by decide) (by decide) (by decide) (by decide)).1 (by decide)⟩

/-- Befund (§ 100 Abs 7, beidseitig zu `ablauf_tage`): Am 731. Tag nach dem Ende des Urlaubsjahres kommen beide Ausgänge vor (an zwei Beispielen). Ende
    31. 12. 2025: die Frist endet am 31. 12. 2027 (730 Tage), am 1. 1. 2028 (731 Tage danach) ist der Anspruch verjährt. Ende 31. 12. 2026: die
    Frist umfasst den 29. 2. 2028 und endet am 31. 12. 2028 (731 Tage), an diesem 731. Tag ist er noch nicht verjährt. Ohne Karenz. -/
theorem ablauf_tag_731 :
    Datum.toTag ⟨2028, 1, 1⟩ = Datum.toTag ⟨2025, 12, 31⟩ + 731 ∧ rechnerischAbgelaufen ⟨2025, 12, 31⟩ ⟨2028, 1, 1⟩ 0 = true ∧
    Datum.toTag ⟨2028, 12, 31⟩ = Datum.toTag ⟨2026, 12, 31⟩ + 731 ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2028, 12, 31⟩ 0 = false := by
  decide

/-- § 101 Abs 1 LAG: Von `urlaubWerktage` Urlaub gelten nach einer Erkrankung während des Urlaubs so viele als verbraucht; die Krankheitswerktage
    werden nicht angerechnet, wenn die Erkrankung länger als drei Kalendertage dauerte und die Voraussetzungen der Absätze 1 bis 3 vorliegen. Der Wortlaut
    ist gleich § 5 UrlG; verwendet wird `UrlG.Anspruch.urlaubstageAngerechnet`.
    @key 20011524/p101/abs1
    @key 20011524/p101/abs2
    @key 20011524/p101/abs3/satz6 -/
def urlaubstageAngerechnet (urlaubWerktage krankheitWerktage krankheitsKalendertage : Nat)
    (vorsatzOderGrobeFahrlaessigkeit erwerbstaetigkeit meldeUndNachweisErfuellt : Bool) : Nat :=
  UrlG.Anspruch.urlaubstageAngerechnet urlaubWerktage krankheitWerktage krankheitsKalendertage
    vorsatzOderGrobeFahrlaessigkeit erwerbstaetigkeit meldeUndNachweisErfuellt

/-- Befund (§ 101 Abs 1, beidseitig): Bei drei Kalendertagen Krankheit bleiben alle zwölf Urlaubstage verbraucht, bei vier (mit vier Werktagen) werden
    vier nicht angerechnet; ohne Meldung und Nachweis bleibt es bei zwölf (Delegation an `UrlG.Anspruch`, kein eigener Beweis der Regel). -/
theorem krankheit_grenze :
    urlaubstageAngerechnet 12 3 3 false false true = 12 ∧ urlaubstageAngerechnet 12 4 4 false false true = 8 ∧
    urlaubstageAngerechnet 12 4 4 false false false = 12 := by decide

/-- § 102 Abs 5 LAG: Vergütung in Cent für nicht in Anspruch genommene Kost: für jeden Urlaubstag einschließlich der Sonn- und Feiertage im Urlaub
    (`kalendertage`) das Eineinhalbfache des Bewertungssatzes der Sozialversicherung je Tag (`bewertungssatzCent`, Parameter), abgerundet.
    @key 20011524/p102/abs5 -/
def kostVerguetungCent (bewertungssatzCent kalendertage : Nat) : Nat := bewertungssatzCent * kalendertage * 3 / 2

/-- Befund (§ 102 Abs 5, Rechenbeispiel mit exaktem Ergebnis): Bei einem angenommenen Bewertungssatz von 400 Cent und 14 Kalendertagen im Urlaub
    (zwei Wochen einschließlich Sonntage) sind es 8 400 Cent; ein einzelner Tag zu 401 Cent ergibt 601 (abgerundet von 601,5). -/
theorem kost_beispiele : kostVerguetungCent 400 14 = 8400 ∧ kostVerguetungCent 401 1 = 601 := by decide

/-- Befund (§ 102 Abs 5): Die Kostvergütung ist immer mindestens der einfache Bewertungssatz je Tag (nie weniger als das Einfache). -/
theorem kost_mindestens_einfach (satz tage : Nat) : satz * tage ≤ kostVerguetungCent satz tage := by
  unfold kostVerguetungCent
  omega

/-- § 103 LAG: Wirkung einer Vereinbarung über den Nichtverbrauch des Urlaubs. -/
inductive Wirkung where
  /-- Die Vereinbarung sieht für den Nichtverbrauch Geld oder sonstige vermögenswerte Leistungen vor: rechtsunwirksam. -/
  | rechtsunwirksam
  /-- Die Vereinbarung sieht das nicht vor; § 103 sagt über sie nichts (andere Bestimmungen können sie unwirksam machen). -/
  | nichtVonParagraph103Erfasst
  deriving DecidableEq, Repr

/-- § 103 LAG: Ablöseverbot.
    @key 20011524/p103/t1 -/
def abloeseWirkung (sieht_leistung_fuer_nichtverbrauch_vor : Bool) : Wirkung :=
  if sieht_leistung_fuer_nichtverbrauch_vor then .rechtsunwirksam else .nichtVonParagraph103Erfasst

/-- Befund (§ 103, beide Ausgänge): Eine Ablöse ist unwirksam, eine Vereinbarung ohne Ablöse nicht von § 103 erfasst (und nicht „wirksam“). -/
theorem abloese_unwirksam :
    abloeseWirkung true = Wirkung.rechtsunwirksam ∧ abloeseWirkung false = Wirkung.nichtVonParagraph103Erfasst := by decide

/-! ## Ergänzungen: Urlaubsjahr, Antritt, Entgelt (§§ 98 Abs 3 und 4, 100 Abs 4 und 6, 102) -/

/-- § 98 Abs 3: Zeiten in unmittelbar vorangegangenen Arbeits- oder Lehrverhältnissen zur selben Arbeitgeberin bzw. zum selben Arbeitgeber zählen für Wartezeit, Ausmaß und Urlaubsjahr.
    @key 20011524/p98/abs3 -/
def dienstzeitGleicherArbeitgeber (aktuellMonate vorherMonate : Nat) (unmittelbarVorangegangen : Bool) : Nat :=
  if unmittelbarVorangegangen then aktuellMonate + vorherMonate else aktuellMonate

/-- § 98 Abs 4 Z 1: Anteil (Zähler, Nenner 12) bei Umstellung auf ein anderes Urlaubsjahr für im laufenden Jahr Eingetretene, **wenn die Vereinbarung das vorsieht**: ein Zwölftel je begonnenem Monat, nach erfüllter Wartezeit der volle Urlaub.
    @key 20011524/p98/abs4/z1 -/
def umstellungEintritt (ausmassWerktage begonneneMonate : Nat) (wartezeitErfuellt : Bool) : Nat × Nat :=
  if wartezeitErfuellt then (ausmassWerktage * 12, 12) else (ausmassWerktage * begonneneMonate, 12)

/-- § 98 Abs 4 Z 3: Mindestanspruch im Umstellungszeitraum (Zähler, Nenner 12): voller Urlaub plus Anteil für die Monate vom Beginn des Arbeitsjahres bis zum neuen Urlaubsjahr, minus schon verbrauchter Urlaub des Arbeitsjahres vor der Umstellung.
    @key 20011524/p98/abs4/z3/satz2
    @key 20011524/p98/abs4/z3/satz3
    @key 20011524/p98/abs4/z3/satz4 -/
def umstellungMindest (ausmassWerktage monateBisNeu verbraucht : Nat) : Nat × Nat :=
  (ausmassWerktage * 12 + ausmassWerktage * monateBisNeu - verbraucht * 12, 12)

/-- § 100 Abs 4: Darf der Urlaubsantritt in die Verhinderung gelegt werden, und zählt der Zeitraum dann? War die Verhinderung (Krankheit, Unfall oder sonst mit Entgeltfortzahlung) bei der Vereinbarung bekannt, zählt er nicht als Urlaub; sonst sagt der Absatz nichts (§ 101).
    @key 20011524/p100/abs4/satz1
    @key 20011524/p100/abs4/satz2 -/
def zaehltAlsUrlaub (verhindertMitEntgeltanspruch beiVereinbarungBekannt : Bool) : Wertung.Wertung :=
  if verhindertMitEntgeltanspruch && beiVereinbarungBekannt then .nein else .offen

/-- § 100 Abs 6: Antritt ohne Einigung mit Betriebsrat (mindestens zwölf Werktage, drei Monate vorher, keine Klage der Arbeitgeberseite sechs bis acht Wochen vor Antritt): wortgleich mit § 4 Abs 4 UrlG.
    @key 20011524/p100/abs6/satz1
    @key 20011524/p100/abs6/satz2 -/
def antrittOhneEinigung (betriebsrat : Bool) (teilWerktage : Nat) (bekannt antritt : Datum) (keineEinigung : Bool)
    (klage : Option Datum) : Option Wertung.Wertung :=
  UrlG.Antritt2.antrittOhneEinigung betriebsrat teilWerktage bekannt antritt keineEinigung klage

/-- § 102 Abs 2 und 3: Urlaubsentgelt: nach Wochen, Monaten oder längeren Zeiträumen bemessenes Entgelt wird nicht gemindert (`zeitraumCent` ist das ungeminderte), sonst das Entgelt ohne Urlaubsantritt (`regelmaessigCent`).
    @key 20011524/p102/abs1
    @key 20011524/p102/abs2
    @key 20011524/p102/abs3/satz1
    @key 20011524/p102/abs3/satz2 -/
def urlaubsentgeltCent (nachZeitraumBemessen : Bool) (zeitraumCent regelmaessigCent : Nat) : Nat :=
  if nachZeitraumBemessen then zeitraumCent else regelmaessigCent

/-- § 102 Abs 4: Bei Akkord- und Leistungslöhnen der Durchschnitt der letzten 13 voll gearbeiteten Wochen (wie § 24 Abs 5; bei anderer Wochenzahl `none`).
    @key 20011524/p102/abs4 -/
def urlaubsLeistungsentgelt (wochenentgelte : List Nat) : Option Nat := LAG.Entgeltfortzahlung.leistungsentgeltDurchschnitt wochenentgelte

/-- § 102 Abs 7: Das Urlaubsentgelt ist bei Antritt für die ganze Dauer im Voraus zu zahlen: rechtzeitig, wenn spätestens am Antrittstag.
    @key 20011524/p102/abs7 -/
def urlaubsentgeltRechtzeitig (antritt gezahlt : Datum) : Bool := Datum.le gezahlt antritt

/-- Befund (§§ 98 Abs 3 und 4, 100 Abs 4 und 6, 102): Grenzen der neuen Funktionen. -/
theorem lag_urlaub_ergaenzungen :
    dienstzeitGleicherArbeitgeber 12 6 true = 18 ∧ dienstzeitGleicherArbeitgeber 12 6 false = 12 ∧
    umstellungEintritt 30 3 false = (90, 12) ∧ umstellungEintritt 30 3 true = (360, 12) ∧
    umstellungMindest 30 6 0 = (540, 12) ∧ umstellungMindest 30 6 10 = (420, 12) ∧
    zaehltAlsUrlaub true true = .nein ∧ zaehltAlsUrlaub true false = .offen ∧ zaehltAlsUrlaub false true = .offen ∧
    antrittOhneEinigung true 12 ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ true none = some .ja ∧
    antrittOhneEinigung true 11 ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ true none = some .nein ∧
    antrittOhneEinigung false 12 ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ true none = some .nein ∧
    urlaubsentgeltCent true 200 100 = 200 ∧ urlaubsentgeltCent false 200 100 = 100 ∧
    urlaubsLeistungsentgelt (List.replicate 13 50000) = some 50000 ∧ urlaubsLeistungsentgelt (List.replicate 12 50000) = none ∧
    urlaubsentgeltRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ = true ∧ urlaubsentgeltRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 2⟩ = false := by decide +kernel

end AustrianLawLean.LAG.Urlaub

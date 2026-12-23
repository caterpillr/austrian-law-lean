import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.HeimarbG.Entgelt

/-!
# Heimarbeitsgesetz 1960: Urlaub (§§ 20, 20a, 21, 22a HeimarbG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961), CC BY 4.0.
§ 20 (`NOR40108518`, seit 1. 8. 2009), § 20a (`NOR12094757`, seit 1. 1. 1977), § 21 (`NOR12094758`, seit 30. 12. 1992), § 22a (`NOR12094761`,
seit 1. 1. 1977). Heimarbeiter erwerben Urlaub nach dem **Beschäftigungsmonat**: Nach sechs Monaten gibt es den ersten Anspruch, das Ausmaß wächst mit jedem
Monat. Das Urlaubsentgelt (§ 22) steht in `HeimarbG.Entgelt`.

Zitate:
* **§ 20 Abs 1 HeimarbG:** „Der Heimarbeiter erwirbt auf Grund eines ununterbrochenen Beschäftigungsverhältnisses in der Dauer von jeweils mindestens
  sechs Monaten einen Anspruch auf Urlaub. Bei Ermittlung des Urlaubsanspruches verbleibende Teile von Beschäftigungsmonaten zählen auf den nächsten
  Urlaubsanspruch.“
* **§ 20 Abs 2 HeimarbG:** „Der Urlaubszeitraum umfaßt nur volle Beschäftigungsmonate.“
* **§ 20 Abs 3 HeimarbG:** „Das Ausmaß des Urlaubes beträgt für jeden Monat des Beschäftigungsverhältnisses, für den ein Urlaubsanspruch nicht verbraucht
  wurde, zweieinhalb Werktage; hat das Beschäftigungsverhältnis ununterbrochen mehr als 25 Jahre (300 Monate) gedauert, so erhöht sich das Urlaubsausmaß auf
  drei Werktage.“
* **§ 20 Abs 4 HeimarbG:** „Steht der Heimarbeiter zu mehreren Auftraggebern in einem Beschäftigungsverhältnis, so ist der Urlaubsanspruch gegenüber jeder
  einzelnen dieser Personen gesondert zu beurteilen.“
* **§ 20a Abs 1 HeimarbG:** „Für die Bemessung des Urlaubsausmaßes sind Beschäftigungsverhältnisse und Zeiten eines Arbeitsverhältnisses bei demselben
  Auftraggeber (Arbeitgeber), die keine längeren Unterbrechungen als jeweils drei Monate aufweisen, zusammenzurechnen. Diese Zusammenrechnung unterbleibt
  jedoch, wenn die Unterbrechung des Beschäftigungsverhältnisses dadurch eingetreten ist, daß es der Heimarbeiter ohne wichtigen Grund vorzeitig aufgelöst
  hat oder die Unterbrechung des Arbeitsverhältnisses durch eine Kündigung des Arbeitsverhältnisses seitens des Arbeitnehmers, durch einen vorzeitigen Austritt
  ohne wichtigen Grund oder eine vom Arbeitnehmer verschuldete Entlassung eingetreten ist.“
* **§ 21 Abs 3 HeimarbG:** „Der Urlaub kann in Teilen gewährt werden, doch darf kein Teil weniger als sechs Werktage betragen.“
* **§ 21 Abs 5 HeimarbG:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab Ende des Beschäftigungsjahres, in dem er entstanden ist.“
* **§ 21 Abs 6 HeimarbG:** „Für die Dauer des Urlaubes und während dessen Ablaufes darf Heimarbeit an den Heimarbeiter nicht ausgegeben werden.“
* **§ 22a HeimarbG:** „Vereinbarungen zwischen Auftraggeber und Heimarbeiter, die für den Nichtverbrauch des Urlaubes Geld oder sonstige vermögenswerte
  Leistungen des Auftraggebers vorsehen, sind rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (13. 12. 2026): `ris.py judikatur "HeimarbG" --gericht Justiz --text` (23 Treffer, zehn gezeigt; keiner zum Urlaub), `"HeimArbG §22"` (0 Treffer);
`"HeimArbG §20"` und `"HeimArbG §21"` wurden nicht gesondert abgefragt. **Keine Entscheidung zum Urlaub der Heimarbeiter gefunden**; die Rechenregeln dieses Moduls
stützen sich auf den Wortlaut. Der Begriff »Beschäftigungsverhältnis« des Heimarbeiters ist nach OGH RS0108698 (`ECLI:AT:OGH0002:1997:RS0108698`) »kein
Arbeitsverhältnis (Dienstverhältnis) aufgrund eines Arbeitsvertrages«; das gilt auch für den Urlaub.

**Fehlender Hinweis des Auftraggebers:** Nach OGH RS0134421 verjährt der unionsrechtlich gesicherte Urlaub eines Arbeitnehmers nicht, solange der Arbeitgeber nicht zum
Verbrauch aufgefordert und auf die Verjährung hingewiesen hat. Ob das auch für Heimarbeiter gilt, die keinen Arbeitsvertrag haben, ist nicht entschieden und hier nicht
untersucht; ohne Hinweis ist es nach dem Ende der Frist `offen`.

## Befunde

* **Der erste Urlaubsanspruch entsteht nach sechs Monaten mit 15 Werktagen (`urlaub_grenzen`):** Fünf volle Beschäftigungsmonate geben keinen Anspruch (die Monate zählen auf den
  nächsten), sechs 15 Werktage, zwölf 30 Werktage.
* **Nach mehr als 25 Jahren drei Werktage je Monat (`urlaub_ab_25_jahren`):** Der Sprung liegt wörtlich bei „mehr als 25 Jahre (300 Monate)“, also erst ab dem 301. Monat; das Landarbeitsgesetz
  stellt auf die Vollendung des 25. Jahres ab und springt bei 300 Monaten (`LAG.Urlaub.ausmass`). Das Modell folgt dem Wortlaut des HeimarbG (Lesart, Annahme 2).
* **Zwei Halbjahre sind ein Jahr (`zwei_halbjahre_ein_jahr`)** und **das Ausmaß wird nie kleiner, wenn das Verhältnis länger dauert (`ausmass_je_monat_monoton`);** die Sätze des § 22 Abs 2 passen genau zu den beiden Ausmaßen (`satz_passt_zum_ausmass`).
* **Mehrere Teile erlaubt (`teilung_mehr_als_zwei_teile`):** Anders als im LAG (höchstens zwei Teile) verlangt § 21 Abs 3 HeimarbG nur, dass kein Teil unter sechs Werktagen liegt.
* **Verjährung nach zwei Jahren (`heimarb_urlaub_klage_beispiele`):** Ob der Anspruch bei einer Klage verjährt ist, sagt `verjaehrt`: Endet das Beschäftigungsjahr am 31. 12. 2026,
  endet die Frist am Sonntag, 31. 12. 2028, und die Klage am Dienstag, 2. 1. 2029, genügt noch; ohne Hinweis des Auftraggebers ist es danach `offen`. Den rechnerischen Ablauf (`heimarb_ablauf_grenzen`, `ablauf_wie_lag`) rechnet das Modul wie
  § 100 Abs 7 LAG ohne Karenz; die allgemeinen Sätze über 730 bis 732 Tage gelten daher auch hier (`heimarb_ablauf_tage`).

## Annahmen und Lesarten

1. **Monate als Einheit:** Zeiten sind ganze Beschäftigungsmonate (§ 20 Abs 2); wie ein Monat gezählt wird, sagt das Gesetz nicht.
2. **„Mehr als 25 Jahre (300 Monate)“ (§ 20 Abs 3):** gelesen als mehr als 300 Monate (Lesart nach dem Wortlaut „mehr als“); die Klammer „(300 Monate)“ könnte auch als „ab 300 Monaten“ gemeint
   sein. Rechtsprechung dazu fand sich nicht.
3. **Ausmaß bei Gesamtdauer:** Die Erhöhung auf drei Werktage hängt an der Dauer des **ununterbrochenen** Beschäftigungsverhältnisses; `ausmassHalbeWerktage` bekommt sie als Parameter
   `gesamtMonate` (bis zum Ende des Urlaubszeitraums; Lesart). Ob die drei Werktage für den ganzen Zeitraum gelten, in dem die 300 Monate überschritten werden, oder nur für die Monate danach, sagt § 20 Abs 3 nicht
   ausdrücklich; das Modell nimmt den ganzen Zeitraum.
4. **Verjährung wie im LAG:** Die Frist endet mit Ablauf des Tages gleicher Benennung zwei Jahre nach dem Ende des Beschäftigungsjahres (Klemmregel am Monatsende, `Datum.plusMonate`); das HeimarbG ordnet
   keine Fristberechnung an (Lesart). Ein freier letzter Tag rückt auf den nächsten Werktag; Lesart, Gegenlesart, Rechtsprechung zum gleichlautenden § 4 Abs 5 Satz 1 UrlG und die Abfragen
   stehen in `UrlG.Verjaehrung`. Das **Beschäftigungsjahr** ist der Parameter `ende`; das Ende des Beschäftigungsjahres wird nicht berechnet.
5. **Werktage:** Für die Teile nach § 21 Abs 3 zählen Werktage (Montag bis Samstag); das Modell nimmt die Zahlen als gegeben.

## Nicht modelliert

* Anrechnung von Vordienstzeiten, Schul- und Studienzeiten und anderen Zeiten (§ 20a Abs 2 bis 4; im Modell nur die Zusammenrechnung nach Abs 1, siehe `UrlG.Anspruch` für den
  gleichlautenden Katalog beim Arbeitnehmer); Erkrankung während des Urlaubs (§ 21a); Vereinbarung des Urlaubsantritts, Verfahren mit Betriebsrat (§ 21 Abs 1, 2 und 4); Urlaubsabfindung und
  Urlaubsentschädigung bei Beendigung (§ 23); Verbot der Ausgabe von Heimarbeit während des Urlaubs (§ 21 Abs 6) als Pflicht (siehe `HeimarbG.Pflichten` für die Ausgabeverbote an Sonn- und Feiertagen).
* Mehrere Auftraggeber (§ 20 Abs 4): Jedes Verhältnis wird gesondert betrachtet; das Modell rechnet je Auftraggeber, ohne Zusammenfassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 20a, 21, 22a HeimarbG | `urlaub_grenzen`, `zwei_halbjahre_ein_jahr`, `teilung_mehr_als_zwei_teile`, `heimarb_urlaub_klage_beispiele`, `heimarb_ablauf_tage`

namespace AustrianLawLean.HeimarbG.Urlaub

open AustrianLawLean.Grundlagen

/-! ## Entstehen und Ausmaß (§ 20) -/

/-- § 20 Abs 3 HeimarbG: Urlaubsausmaß je Beschäftigungsmonat in halben Werktagen: 5 (zweieinhalb Werktage) und, wenn das Beschäftigungsverhältnis ununterbrochen mehr als
    25 Jahre (300 Monate) gedauert hat, 6 (drei Werktage). Lesart: „mehr als 300 Monate“ (Annahme 2). -/
def halbeWerktageJeMonat (gesamtMonate : Nat) : Nat := if 300 < gesamtMonate then 6 else 5

/-- § 20 Abs 1 bis 3 HeimarbG: Urlaubsanspruch in halben Werktagen für einen Urlaubszeitraum von `zeitraumMonate` vollen Beschäftigungsmonaten bei einer Gesamtdauer des
    ununterbrochenen Beschäftigungsverhältnisses von `gesamtMonate` Monaten. `none`: noch kein Anspruch (weniger als sechs Monate; die Monate zählen auf den nächsten
    Anspruch, Abs 1 Satz 2), nicht „0 Tage Urlaub“. -/
def ausmassHalbeWerktage (zeitraumMonate gesamtMonate : Nat) : Option Nat :=
  if 6 ≤ zeitraumMonate then some (zeitraumMonate * halbeWerktageJeMonat gesamtMonate) else none

/-- Befund (§ 20 Abs 1 und 3, beidseitig): Fünf Monate geben keinen Anspruch, sechs 15 Werktage (30 halbe), zwölf 30 Werktage (60 halbe). -/
theorem urlaub_grenzen :
    ausmassHalbeWerktage 5 5 = none ∧ ausmassHalbeWerktage 6 6 = some 30 ∧ ausmassHalbeWerktage 12 12 = some 60 := by decide

/-- Befund (§ 20 Abs 3, beidseitig, Lesart Annahme 2): Bei einer Gesamtdauer von 300 Monaten gelten zweieinhalb Werktage je Monat (12 Monate: 30 Werktage), bei 301
    Monaten drei (12 Monate: 36 Werktage). -/
theorem urlaub_ab_25_jahren :
    ausmassHalbeWerktage 12 300 = some 60 ∧ ausmassHalbeWerktage 12 301 = some 72 := by decide

/-- Befund (§ 20 Abs 1 Satz 2 und Abs 3): Zwei Blöcke zu je sechs Monaten geben zusammen genau so viel Urlaub wie ein Zeitraum von zwölf Monaten: Die Aufteilung in Blöcke
    verliert nichts (bei gleicher Gesamtdauer). (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem zwei_halbjahre_ein_jahr (g : Nat) :
    ∃ a, ausmassHalbeWerktage 6 g = some a ∧ ausmassHalbeWerktage 12 g = some (a + a) := by
  refine ⟨6 * halbeWerktageJeMonat g, by simp [ausmassHalbeWerktage], ?_⟩
  simp [ausmassHalbeWerktage]
  omega

/-- Befund (§ 20 Abs 3 gegenüber § 22 Abs 2): Das Urlaubsentgelt hat für jedes Urlaubsausmaß einen Satz: 10 vH bei 2,5 Werktagen je Monat und 12 vH bei drei, die Sätze
    des § 22 Abs 2 passen also genau zu den beiden Ausmaßen des § 20 Abs 3. -/
theorem satz_passt_zum_ausmass (gesamt : Nat) :
    Entgelt.urlaubsentgeltSatz (halbeWerktageJeMonat gesamt) = some (if 300 < gesamt then 12 else 10) := by
  unfold halbeWerktageJeMonat Entgelt.urlaubsentgeltSatz
  by_cases h : 300 < gesamt <;> simp [h]

/-- Befund (§ 20 Abs 3, nie weniger): Ein längeres Beschäftigungsverhältnis bringt nie weniger Urlaub je Monat. -/
theorem ausmass_je_monat_monoton (a b : Nat) (h : a ≤ b) : halbeWerktageJeMonat a ≤ halbeWerktageJeMonat b := by
  unfold halbeWerktageJeMonat
  by_cases ha : 300 < a
  · have hb : 300 < b := by omega
    simp [ha, hb]
  · by_cases hb : 300 < b <;> simp [ha, hb]

/-! ## Zusammenrechnung (§ 20a Abs 1) -/

/-- § 20a Abs 1 HeimarbG: Beschäftigungsverhältnisse bei demselben Auftraggeber werden für das Ausmaß zusammengerechnet, wenn die Unterbrechung höchstens drei Monate dauerte
    und nicht vom Heimarbeiter verursacht wurde (vorzeitige Auflösung ohne wichtigen Grund). -/
def zusammenrechnung (unterbrechungMonate : Nat) (vomHeimarbeiterVerursacht : Bool) : Bool :=
  decide (unterbrechungMonate ≤ 3) && !vomHeimarbeiterVerursacht

/-- Befund (§ 20a Abs 1, beidseitig): Drei Monate Unterbrechung zählen noch zusammen, vier nicht, und auch drei nicht, wenn der Heimarbeiter ohne wichtigen Grund vorzeitig aufgelöst hat. -/
theorem zusammenrechnung_grenze :
    zusammenrechnung 3 false = true ∧ zusammenrechnung 4 false = false ∧ zusammenrechnung 3 true = false := by decide

/-- Befund (§ 20a Abs 1 HeimarbG und § 99 Abs 1 LAG): Dieselbe Regel wie im LAG (ausgewiesen: gleiche Definition, `rfl`). -/
theorem zusammenrechnung_wie_lag (m : Nat) (b : Bool) : zusammenrechnung m b = LAG.Urlaub.zusammenrechnung m b := rfl

/-! ## Verbrauch (§ 21) -/

/-- § 21 Abs 3 HeimarbG: Der Urlaub kann in Teilen gewährt werden, kein Teil darf weniger als sechs Werktage betragen (`teile` in Werktagen). Eine Höchstzahl von Teilen
    nennt die Vorschrift nicht; ohne Teile (leere Liste) ist es keine Teilung (`false`). -/
def teilungZulaessig (teile : List Nat) : Bool := !teile.isEmpty && teile.all (fun t => decide (6 ≤ t))

/-- Befund (§ 21 Abs 3, beidseitig): Sechs Werktage je Teil genügen, fünf nicht; auch fünf Teile zu je sechs Werktagen sind zulässig. -/
theorem teilung_grenzen :
    teilungZulaessig [6, 24] = true ∧ teilungZulaessig [5, 25] = false ∧ teilungZulaessig [6, 6, 6, 6, 6] = true ∧ teilungZulaessig [] = false := by decide

/-- Befund (§ 21 Abs 3 HeimarbG gegenüber § 100 Abs 5 LAG): Im LAG sind höchstens zwei Teile zulässig, im HeimarbG nach dem Wortlaut auch mehr; 6 + 6 + 18 ist zulässig, nach dem LAG nicht. -/
theorem teilung_mehr_als_zwei_teile :
    teilungZulaessig [6, 6, 18] = true ∧ LAG.Urlaub.teilungZulaessig [6, 6, 18] = false := by decide

/-! ## Verjährung (§ 21 Abs 5) -/

/-- § 21 Abs 5 HeimarbG: Ist der Urlaubsanspruch aus dem Beschäftigungsjahr, das am `ende` endet, verjährt, wenn am Tag `klage` geklagt wird? Zwei Jahre wie in § 4 Abs 5 Satz 1 UrlG
    (`UrlG.Verjaehrung.verjaehrt`); ein freier letzter Tag rückt, bei behaupteter Hemmung ist es nach dem Ende `offen`, ebenso, wenn der Auftraggeber nicht zum Verbrauch aufgefordert und auf
    die Verjährung hingewiesen hat (`auftraggeberHinweisErfolgt`, siehe Kopf). Eine Verlängerung durch Karenz kennt § 21 HeimarbG nicht. -/
def verjaehrt (k : Fristende.Fristkalender) (ende klage : Datum) (hemmungBehauptet auftraggeberHinweisErfolgt : Bool) : Wertung.Wertung :=
  UrlG.Verjaehrung.mitHinweis (UrlG.Verjaehrung.verjaehrt k ende klage none hemmungBehauptet) auftraggeberHinweisErfolgt

/-- Befund (§ 21 Abs 5), Ende des Beschäftigungsjahres 31. 12. 2026, mit Hinweis des Auftraggebers: rechnerisches Ende am Sonntag, 31. 12. 2028; am Dienstag, 2. 1. 2029, nicht verjährt (Neujahr ist frei), am 3. 1.
    verjährt, bei behaupteter Hemmung `offen`. Ohne Hinweis ist es am 3. 1. `offen`. Ende 31. 12. 2025: am Freitag, 31. 12. 2027, nicht verjährt, am 1. 1. 2028 verjährt. -/
theorem heimarb_urlaub_klage_beispiele :
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ false true = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ false true = .ja ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ true true = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ false false = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ false false = .offen ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2025, 12, 31⟩ ⟨2027, 12, 31⟩ false true = .nein ∧
    verjaehrt (Fristende.argKalender .offen) ⟨2025, 12, 31⟩ ⟨2028, 1, 1⟩ false true = .ja := by
  decide +kernel

/-- § 21 Abs 5 HeimarbG, nur die Rechnung: Liegt der `stichtag` nach dem rechnerischen letzten Tag der Frist? Zwei Jahre ab dem Ende des Beschäftigungsjahres `ende`, bis zum Ablauf des
    Tages gleicher Benennung (Annahme 4). Ein freier letzter Tag und eine Hemmung fehlen; ob der Anspruch verjährt ist, sagt `verjaehrt`. In den Sätzen dazu heißt ‚verjährt‘ nur
    rechnerisch abgelaufen. -/
def rechnerischAbgelaufen (ende stichtag : Datum) : Bool := Datum.lt (ende.plusMonate 24) stichtag

/-- Befund (§ 21 Abs 5, beidseitig): Ende des Beschäftigungsjahres 31. 12. 2026: bis 31. 12. 2028 nicht verjährt, am 1. 1. 2029 verjährt; im Schaltjahr: Ende 29. 2. 2024, Frist bis
    28. 2. 2026 (Klemmregel). -/
theorem heimarb_ablauf_grenzen :
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2028, 12, 31⟩ = false ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ = true ∧
    rechnerischAbgelaufen ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = false ∧ rechnerischAbgelaufen ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = true := by decide

/-- Befund (§ 21 Abs 5 HeimarbG und § 100 Abs 7 LAG): Dieselbe Rechnung wie im LAG ohne Karenz (ausgewiesen: Entfaltung der beiden Definitionen, `rfl`); damit gelten die
    Sätze von `LAG.Urlaub` über die Frist (`LAG.Urlaub.ablauf_tage`, `LAG.Urlaub.abgelaufen_bleibt`) auch hier. -/
theorem ablauf_wie_lag (ende stichtag : Datum) : rechnerischAbgelaufen ende stichtag = LAG.Urlaub.rechnerischAbgelaufen ende stichtag 0 := rfl

/-- Befund (§ 21 Abs 5, allgemein): Für jedes gültige Ende des Beschäftigungsjahres und jeden gültigen Stichtag, beide ab 2000: Höchstens 730 Tage danach ist der Anspruch nie verjährt,
    ab dem 732. Tag danach immer (über `LAG.Urlaub.ablauf_tage`, Annahme 4). -/
theorem heimarb_ablauf_tage (ende stichtag : Datum) (he : ende.gueltig = true) (he2 : 2000 ≤ ende.jahr)
    (hs : stichtag.gueltig = true) (hs2 : 2000 ≤ stichtag.jahr) :
    (Datum.toTag stichtag ≤ Datum.toTag ende + 730 → rechnerischAbgelaufen ende stichtag = false) ∧
    (Datum.toTag ende + 732 ≤ Datum.toTag stichtag → rechnerischAbgelaufen ende stichtag = true) :=
  LAG.Urlaub.ablauf_tage ende stichtag he he2 hs hs2

/-- Befund (§ 21 Abs 5): Verjährt bleibt verjährt (über `LAG.Urlaub.abgelaufen_bleibt`). -/
theorem heimarb_abgelaufen_bleibt (ende stichtag spaeter : Datum) (hle : Datum.le stichtag spaeter = true)
    (h : rechnerischAbgelaufen ende stichtag = true) : rechnerischAbgelaufen ende spaeter = true :=
  LAG.Urlaub.abgelaufen_bleibt ende stichtag spaeter 0 hle h

/-- Beispiel zu `heimarb_abgelaufen_bleibt`: Ende 31. 12. 2026, am 1. 1. 2029 verjährt, also auch am 15. 3. 2030. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2030, 3, 15⟩ = true :=
  heimarb_abgelaufen_bleibt _ ⟨2029, 1, 1⟩ _ (by decide) (by decide)

/-- Beispiel zu `heimarb_ablauf_tage`: Ende 31. 12. 2026, Stichtag 30. 12. 2028 (730 Tage danach, 2028 ist ein Schaltjahr): nicht verjährt. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2028, 12, 30⟩ = false :=
  (heimarb_ablauf_tage ⟨2026, 12, 31⟩ ⟨2028, 12, 30⟩ (by decide) (by decide) (by decide) (by decide)).1 (by decide)

/-! ## Ablöseverbot (§ 22a) -/

/-- § 22a HeimarbG: Wirkung einer Vereinbarung über den Nichtverbrauch des Urlaubs. Nur ihre Unwirksamkeit ist geregelt. -/
inductive Wirkung where
  /-- Die Vereinbarung ist rechtsunwirksam (§ 22a). -/
  | unwirksam
  /-- § 22a regelt diese Vereinbarung nicht; ob sie wirkt, folgt aus anderen Vorschriften (nicht modelliert). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 22a HeimarbG: Eine Vereinbarung, die für den Nichtverbrauch des Urlaubs Geld oder sonstige vermögenswerte Leistungen des Auftraggebers vorsieht, ist rechtsunwirksam. -/
def abloeseWirkung (siehtLeistungFuerNichtverbrauchVor : Bool) : Wirkung :=
  if siehtLeistungFuerNichtverbrauchVor then .unwirksam else .nichtGeregelt

/-- Befund (§ 22a): Beide Ausgänge kommen vor; eine Ablöse ist unwirksam, für andere Vereinbarungen sagt § 22a nichts. -/
theorem abloese_unwirksam :
    abloeseWirkung true = .unwirksam ∧ abloeseWirkung false = .nichtGeregelt := by decide

end AustrianLawLean.HeimarbG.Urlaub

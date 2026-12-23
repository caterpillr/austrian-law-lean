import AustrianLawLean.UrlG.Verjaehrung
/-!
# Arbeitsrecht für Arbeitnehmer (AngG, ABGB § 1159, UrlG, AZG, AVRAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026.
* **Angestelltengesetz (AngG):**
  * Art 1 § 20 (`NOR40198599`): Kündigungsfristen und Kündigungstermine
  * Art 1 § 22 (`NOR40210629`): Freizeit während der Kündigungsfrist (Postensuchtage)
  * Art 1 §§ 25 (`NOR12092394`), 26 (`NOR12092395`), 27 (`NOR12092396`): Vorzeitige Auflösung aus
    wichtigem Grund (Austritt und Entlassung)
* **ABGB § 1159 (`NOR40273789`):** Kündigung von Arbeitsverhältnissen (Abs 1–5, an § 20 AngG
  angeglichen) sowie zwingende Kündigungsfristen für **freie Dienstnehmer** nach § 4 Abs 4 ASVG
  (Abs 6, Novelle 2026); Übergangsbestimmungen in **ABGB § 1503 Abs 29 (BGBl. I Nr. 75/2025) und
  Abs 30 (BGBl. I Nr. 111/2025, `NOR40279769`)** (Bestandsschutz für vor 1. Jänner 2026 bestehende
  freie Dienstverträge sowie für zwischen 1. Jänner 2018 und 30. Juni 2025 kundgemachte
  Saisonbranchen-KV-Regelungen mit mindestens einer Woche Frist).
* **Urlaubsgesetz (UrlG):**
  * § 2 (`NOR40144614`): Urlaubsausmaß (30 bzw. 36 Werktage nach vollendetem 25. Dienstjahr)
  * § 4 (`NOR40137145`): Verbrauch und Verjährung (Abs 5: 2 Jahre ab Ende des Urlaubsjahres,
    Verlängerung um Karenz)
  * § 5 (`NOR12097974`): Erkrankung während des Urlaubs (> 3 Kalendertage)
  * § 7 (`NOR12097976`): Ablöseverbot
  * § 12 (`NOR12097982`): Unabdingbarkeit
* **Arbeitszeitgesetz (AZG):**
  * § 3 (`NOR12095918`): Normalarbeitszeit (8 Stunden täglich, 40 Stunden wöchentlich)
  * § 9 (`NOR40206201`): Höchstgrenzen (12 Stunden täglich, 60 Stunden wöchentlich, 48 Stunden im
    17-Wochen-Durchschnitt; KV-Verlängerung auf 26 bzw. 52 Wochen)
  * § 10 (`NOR40206202`): Überstundenvergütung (50 % Zuschlag; Wahlrecht ab > 10 h/Tag oder
    > 50 h/Woche nach Abs 4)
  * § 11 (`NOR40196082`): Ruhepausen (mind. 30 Minuten bei > 6 Stunden Tagesarbeitszeit)
  * § 12 (`NOR40206203`): Tägliche (11 h; per KV bis 8 h mit Ausgleich) und wöchentliche (36 h)
    Ruhezeit
* **Arbeitsvertragsrechts-Anpassungsgesetz (AVRAG):**
  * § 2 (`NOR40260833`, i. d. F. 2024): Schriftliche Aufzeichnung des Arbeitsvertrags (Dienstzettel)
    mit allen 15 Pflichtangaben (Abs 2 Z 1–15), 6 Auslandsangaben (Abs 3 Z 1–6) und Verweisungs-
    Schranken (Abs 5)

**Wichtiger Vorbehalt zu Kollektivverträgen:** Kollektivverträge sind nicht Teil des RIS und weichen
in Österreich häufig vom Gesetz ab (z. B. kürzere Normalarbeitszeit von 38,5 h, höhere Zuschläge,
abweichende Postensuchtage nach § 22 Abs 3 AngG, verlängerter Durchrechnungszeitraum nach § 9 Abs 4
AZG, verkürzte Ruhezeit mit Ausgleich nach § 12 Abs 2 AZG oder kollektivvertragliche
Günstigkeitsregeln). Wo das Gesetz Kollektivvertrags-Abweichungen ausdrücklich zulässt, führt das
Modell dafür eigene Parameter; alle übrigen Befunde gelten unter der Annahme, dass kein günstigerer
oder gesetzlich ermächtigter abweichender Kollektivvertrag greift.

Zitate (gekürzt, vollständiger Wortlaut im RIS):
* **AngG § 20 Abs 2–4 & ABGB § 1159 Abs 2–4:** „Die Kündigungsfrist beträgt sechs Wochen und erhöht
  sich nach dem vollendeten zweiten Dienstjahr auf zwei Monate, nach dem vollendeten fünften
  Dienstjahr auf drei, nach dem vollendeten fünfzehnten Dienstjahr auf vier und nach dem vollendeten
  fünfundzwanzigsten Dienstjahr auf fünf Monate.“ Kündigungstermin ist mangels Vereinbarung das
  Kalendervierteljahr; vereinbart werden darf der 15. oder Letzte des Kalendermonats (Abs 3).
  Arbeitnehmerkündigung: 1 Monat zum Monatsletzten, ausdehnbar auf höchstens 6 Monate, „doch darf
  die vom Dienstgeber einzuhaltende Frist nicht kürzer sein als die mit dem Angestellten
  vereinbarte Kündigungsfrist“ (Abs 4).
* **ABGB § 1159 Abs 6:** Freies Dienstverhältnis (§ 4 Abs 4 ASVG): Kündigung zum 15. oder Letzten
  eines Kalendermonats, Frist 4 Wochen, nach vollendetem 2. Dienstjahr 6 Wochen; 1 Monat Probezeit
  vereinbar; Rechte sind unabdingbar.
* **AngG § 22 Abs 1 und 3:** Bei Dienstgeberkündigung auf Verlangen wöchentlich mindestens ein
  Fünftel der regelmäßigen wöchentlichen Arbeitszeit ohne Entgeltschmälerung (sofern kein
  Pensionsanspruch mit Bescheinigung nach Abs 2); Kollektivvertrag kann abweichend regeln (Abs 3).
* **AngG §§ 25–27:** Vorzeitige Auflösung ohne Frist aus „wichtigen Gründen“ (unbestimmter
  Rechtsbegriff als Parameter; demonstrative Aufzählungen in §§ 26, 27).
* **UrlG § 2 Abs 1:** „Das Urlaubsausmaß beträgt bei einer Dienstzeit von weniger als 25 Jahren
  30 Werktage und erhöht sich nach Vollendung des 25. Jahres auf 36 Werktage.“
* **UrlG § 4 Abs 5:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des
  Urlaubsjahres, in dem er entstanden ist.“ Verlängerung um VKG/MSchG-Karenz.
* **UrlG § 5 Abs 1:** Erkrankung ohne Vorsatz/grobe Fahrlässigkeit unterbricht die Anrechnung auf
  das Urlaubsausmaß, „wenn die Erkrankung länger als drei Kalendertage gedauert hat“ (Melde- und
  Nachweispflicht nach Abs 3; Ausnahme nach Abs 2 bei erholungszweckwidriger Erwerbstätigkeit).
* **UrlG § 7:** „Vereinbarungen zwischen Arbeitgeber und Arbeitnehmer, die für den Nichtverbrauch
  des Urlaubes Geld oder sonstige vermögenswerte Leistungen des Arbeitgebers vorsehen, sind
  rechtsunwirksam.“ (Unabdingbarkeit: § 12 UrlG.)
* **AZG § 3 Abs 1:** „Die tägliche Normalarbeitszeit darf acht Stunden, die wöchentliche
  Normalarbeitszeit vierzig Stunden nicht überschreiten, soweit im folgenden nicht anderes bestimmt
  wird.“
* **AZG § 9 Abs 1 und 4:** „Die Tagesarbeitszeit darf zwölf Stunden und die Wochenarbeitszeit
  60 Stunden nicht überschreiten“; im 17-Wochen-Durchschnitt höchstens 48 Stunden (KV: bis 26 bzw.
  52 Wochen).
* **AZG § 10 Abs 1 und 4:** „Für Überstunden gebührt 1. ein Zuschlag von 50% oder 2. eine Abgeltung
  durch Zeitausgleich.“ Ab > 10 h/Tag oder > 50 h/Woche hat der Arbeitnehmer das einseitige
  Wahlrecht zwischen Geld und Zeitausgleich (Abs 4).
* **AZG § 11 Abs 1:** „Beträgt die Gesamtdauer der Tagesarbeitszeit mehr als sechs Stunden, so ist
  die Arbeitszeit durch eine Ruhepause von mindestens einer halben Stunde zu unterbrechen.“
* **AZG § 12 Abs 1–3:** Mindestens 11 Stunden tägliche Ruhezeit (KV: bis 8 Stunden mit Ausgleich,
  Abs 2) und 36 Stunden ununterbrochene Wochenruhe (Abs 3).
* **AVRAG § 2 Abs 2 Z 1–15, Abs 3 Z 1–6, Abs 4–5:** 15 Pflichtangaben im Dienstzettel bzw.
  schriftlichen Arbeitsvertrag (Abs 4 Z 1), 6 Auslandsangaben bei > 1 Monat Auslandstätigkeit;
  Verweisung auf Gesetz/KV nach Abs 5 u. a. beim Grundgehalt oder -lohn **ausdrücklich
  ausgeschlossen** („ausgenommen die Angaben zum Grundgehalt oder -lohn“).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0028854** (`4Ob105/85; 8ObA167/97k; 9ObA4/25s`, `ECLI:AT:OGH0002:1985:RS0028854`, Norm:
  `AngG §20 Abs4`) und **OGH RS0028265** (`9ObA142/92; …; 9ObA4/25s`,
  `ECLI:AT:OGH0002:1992:RS0028265`, Norm: `AngG §20`): Die Lösbarkeit des Dienstverhältnisses darf
  dem Arbeitnehmer nicht schwerer gemacht werden als dem Arbeitgeber — weder durch längere Fristen
  noch durch wirtschaftlich erhebliche Nachteile wie Vertragsstrafen oder Kautionsverfall bei
  Kündigung (`kuendigungsfrist_symmetrie_und_erschwerungsverbot`).
* **OGH RS0028327** (`9ObA118/88; …; 8ObA14/26f`, 22. April 2026,
  `ECLI:AT:OGH0002:1988:RS0028327`, Norm: `AngG §20 Abs1`): Kettenarbeitsverträge sind nur dann
  rechtmäßig, wenn die Aneinanderreihung befristeter Verträge im Einzelfall durch besondere soziale
  oder wirtschaftliche Gründe gerechtfertigt ist (`kettenarbeitsvertrag_ohne_grund_unwirksam`).
* **OGH RS0134935** (`8Obs5/23b`, 26. Juni 2024, `ECLI:AT:OGH0002:2024:RS0134935`, Norm:
  `AngG §20 Abs2`): Stichtag für das Erreichen einer längeren Dienstzeit-Kündigungsfrist ist nicht
  der Tag der Kündigungserklärung, sondern der letztmögliche Kündigungszeitpunkt für den
  anvisierten Endtermin (`stichtag_entscheidend_nicht_erklaerungstag`).
* **OGH RS0134421** (`8ObA23/23z`, 27. Juni 2023, `ECLI:AT:OGH0002:2023:RS0134421`, Norm:
  `UrlG §4 Abs5; RL 2003/88/EG Art7 Abs1`): Der unionsrechtlich gesicherte Urlaubsanspruch kann
  **nicht verjähren**, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber dem
  Arbeitnehmer nicht nachgekommen ist (`urlaub_verjaehrt_nicht_ohne_hinweispflicht`). Ob auch der
  darüber hinausgehende österreichische Zusatzurlaub (5./6. Woche) unverjährbar ist, wird damit
  nicht behauptet.
* **OGH RS0077517** (`4Ob28/84`, `ECLI:AT:OGH0002:1984:RS0077517`, Norm: `UrlG §4 Abs5`): Eine
  Arbeitsvertragsklausel über vorzeitigen Urlaubsverfall (etwa am 30. April des Folgejahres) steht im
  Widerspruch zum unabdingbaren § 4 Abs 5 UrlG und ist nach § 12 UrlG rechtsunwirksam
  (`urlaubsverfall_klausel_unwirksam`).
* **OGH RS0077534** (`4Ob190/82`, `ECLI:AT:OGH0002:1983:RS0077534`, Norm: `UrlG §5 Abs1`): Die
  Unterbrechung der Urlaubsanrechnung durch Krankheit (> 3 Kalendertage) führt zu keiner
  Verlängerung des vereinbarten Urlaubszeitraumes (`urlaub_krankheit_3_vs_4_tage`).
* **OGH RS0027889** (`9ObA126/87; …; 9ObA15/20a`, `ECLI:AT:OGH0002:1987:RS0027889`, Norm:
  `AVRAG §2`): Dienstzettel sind keine Willenserklärungen, sondern nur Wissenserklärungen über
  schon vorher vereinbarte Vertragsbedingungen (im Dateikopf und in `Pruefungen/Arbeitsvertrag.lean`
  berücksichtigt).

## Befunde

* **Gleichlauf AngG § 20 und ABGB § 1159 Abs 1–5 (`angg_und_abgb_kuendigungsfrist_identisch`):**
  Im geltenden Gesetzestext (2026) sind die gesetzlichen Arbeitgeber-Kündigungsfristen für
  Angestellte und Arbeiter in allen fünf Dienstzeitstufen exakt identisch (6 Wochen → 2 → 3 → 4 →
  5 Monate); die frühere Saisonbranchen-KV-Ausnahme in § 1159 Abs 2 und 4 ABGB (`NOR40198684`,
  bis 30. 6. 2025) ist seit 1. 7. 2025 entfallen (`NOR40273790`, wobei nach § 1503 Abs 30 ABGB
  idF BGBl. I Nr. 111/2025, `NOR40279769`, zwischen 1. 1. 2018 und 30. 6. 2025 kundgemachte
  KV-Abweichungen mit mind. 1 Woche Frist unter engen Schranken fortgelten). Für **freie Dienstnehmer** (§ 1159 Abs 6 ABGB,
  `NOR40273789`, ab 1. 1. 2026) gelten zwingend 4 Wochen, nach dem vollendeten 2. Dienstjahr
  6 Wochen zum 15. oder Monatsletzten (Altvertrags-Bestandsschutz nach § 1503 Abs 29 ABGB).
* **Kündigungs-Stufen sind schwach monoton (`ag_kuendigungsfrist_monoton`):** Mit steigenden
  vollendeten Dienstjahren sinkt die gesetzliche Arbeitgeber-Kündigungsfrist niemals; innerhalb einer
  Stufe bleibt sie gleich.
* **3-zu-4-Kalendertage-Kante bei Krankheit im Urlaub (`urlaub_krankheit_3_vs_4_tage`):** Eine
  dreitägige Erkrankung unterbricht den Urlaub nach § 5 Abs 1 UrlG *nicht* (alle 3 Tage bleiben
  Urlaub); ab dem **vierten** Kalendertag unterbricht sie die Anrechnung aller auf Werktage
  fallenden Krankheitstage — ohne den Urlaubszeitraum zu verlängern (OGH RS0077534).
* **Keine Verjährung ohne Arbeitgeber-Hinweis (`urlaub_verjaehrt_nicht_ohne_hinweispflicht`):**
  Selbst nach Ablauf der 2-Jahres-Frist des § 4 Abs 5 UrlG tritt für den unionsrechtlich
  gesicherten Urlaubsanspruch (Art 7 Abs 1 RL 2003/88/EG: 4 Wochen) keine Verjährung ein, wenn der
  Arbeitgeber seiner Aufforderungs- und Hinweispflicht nicht nachgekommen ist (OGH RS0134421). Die Frist
  selbst rechnet `UrlG.Verjaehrung` in Kalendertagen; dort stehen die Lesarten zum freien letzten Tag und zur Karenz.
* **Überstunden-Wahlrecht ab Stunde 11 bzw. 51 (`ueberstunden_wahlrecht_ab_10_und_50`):** Bis
  10 h/Tag und 50 h/Woche kann ein Kollektivvertrag oder eine Betriebsvereinbarung Zeitausgleich
  oder Geld vorgeben (§ 10 Abs 2 AZG); für Überstunden *darüber* (> 10 h/Tag oder > 50 h/Woche)
  entscheidet nach § 10 Abs 4 AZG zwingend der Arbeitnehmer!
* **AVRAG § 2 Abs 5 Verweisungsschranke (`grundgehalt_nie_nur_verweis`):** Anders als bei
  Kündigungsfristen oder Urlaubsausmaß darf die betragsmäßige Höhe des Grundgehalts oder -lohns
  (§ 2 Abs 2 Z 9 AVRAG) niemals bloß durch Verweis auf Gesetz oder Kollektivvertrag angegeben
  werden.

## Nicht modelliert

* **Kollektivverträge und Betriebsvereinbarungen:** Kollektivverträge (z. B. 38,5-Stunden-Woche,
  höhere Überstundenzuschläge, Sonderzahlungen/13. und 14. Gehalt, kollektivvertragliche
  Verfallsfristen oder branchenspezifische Arbeitszeitmodelle) stehen nicht im RIS; Abweichungen
  sind nur über explizite Parameter dort erfasst, wo das Gesetz den KV ausdrücklich nennt.
* **Gleitzeit (§ 4b AZG), Durchrechnung der Normalarbeitszeit (§ 4 AZG), Sonderregeln für
  Lenker/Verkehr/Apotheken/Krankenanstalten (§§ 5a, 7, 13b, 18, 19a AZG, KA-AZG).**
* **Kündigungsschutz (§§ 105 ff ArbVG, MSchG, VKG, BEinstG), Abfertigung Alt/Neu (BMSVG),
  Entgeltfortzahlung im Krankheitsfall (EFZG / § 8 AngG), Pflegefreistellung (§ 16 UrlG) und
  All-in-Deckungsprüfung (§ 2g AVRAG).**
* **Unbestimmte Rechtsbegriffe** wie das Vorliegen von „wichtigen Gründen“ für vorzeitigen Austritt
  oder Entlassung (§§ 25–27 AngG) oder „besondere soziale oder wirtschaftliche Gründe“ bei
  Kettenarbeitsverträgen (OGH RS0028327) werden als Parameter modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 22, 25–27 AngG, § 1159 ABGB (inkl. Abs 6 freie Dienstnehmer 2026), §§ 2, 4, 5, 7, 12 UrlG, §§ 3, 9–12 AZG, § 2 AVRAG (2024), acht OGH-Rechtssätze | `angg_und_abgb_kuendigungsfrist_identisch`, `ag_kuendigungsfrist_monoton`, `kuendigungsfrist_symmetrie_und_erschwerungsverbot`, `stichtag_entscheidend_nicht_erklaerungstag`, `urlaub_verjaehrt_nicht_ohne_hinweispflicht`, `urlaub_krankheit_3_vs_4_tage`, `ueberstunden_wahlrecht_ab_10_und_50`, `grundgehalt_nie_nur_verweis`

namespace AustrianLawLean.AngG.Arbeitsvertrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Kündigungsfristen und -termine (§ 20 AngG, § 1159 ABGB) -/

/-- Art des Dienstverhältnisses (§ 20 AngG, § 1159 Abs 1–5 und Abs 6 ABGB). -/
inductive DienstverhaeltnisArt where
  /-- Angestellter (§ 20 AngG). -/
  | angestellter
  /-- Arbeiter / sonstiger Arbeitnehmer (§ 1159 Abs 1–5 ABGB). -/
  | arbeiter
  /-- Freier Dienstnehmer nach § 4 Abs 4 ASVG (§ 1159 Abs 6 ABGB, Novelle 2026). -/
  | freierDienstnehmer
  deriving DecidableEq, Repr

/-- Kündigungsfrist in ganzen Tagen (exakter Vergleich zwischen Wochen und Monaten:
    1 Woche = 7 Tage, 1 Monat = 30 Tage als Rechenmaßstab für Fristvergleiche; für genaue
    Kalendermonate wird zusätzlich `FristDauer` geführt). -/
inductive FristDauer where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Umrechnung von `FristDauer` in Tage (1 Woche = 7 Tage, 1 Monat = 30 Tage als Rechenmaßstab)
    für Vergleiche zwischen Wochen- und Monatsfristen. In Kalendermonaten (28–31 Tage) bleibt die
    Ordnung aller gesetzlichen Stufen identisch: 4 Wochen (28) ≤ 1 Monat (28–31) < 6 Wochen (42)
    < 2 Monate (59–62) < 3 Monate < 4 Monate < 5 Monate < 6 Monate. -/
def FristDauer.inTagen : FristDauer → Nat
  | .wochen w => 7 * w
  | .monate m => 30 * m

/-- Gesetzliche Arbeitgeber-Kündigungsfrist für Angestellte (§ 20 Abs 2 AngG) und Arbeiter
    (§ 1159 Abs 2 ABGB) in Abhängigkeit von den am maßgeblichen Stichtag (OGH RS0134935:
    letztmöglicher Kündigungstag für den anvisierten Endtermin) vollendeten Dienstjahren:
    * < 2 Jahre: 6 Wochen
    * ab vollendetem 2. Jahr: 2 Monate
    * ab vollendetem 5. Jahr: 3 Monate
    * ab vollendetem 15. Jahr: 4 Monate
    * ab vollendetem 25. Jahr: 5 Monate -/
def agKuendigungsfristRegulaer (vollendeteDienstjahre : Nat) : FristDauer :=
  if 25 ≤ vollendeteDienstjahre then .monate 5
  else if 15 ≤ vollendeteDienstjahre then .monate 4
  else if 5 ≤ vollendeteDienstjahre then .monate 3
  else if 2 ≤ vollendeteDienstjahre then .monate 2
  else .wochen 6

/-- Gesetzliche Mindest-Kündigungsfrist des Arbeitgebers nach Art des Dienstverhältnisses
    (§ 20 Abs 2 AngG, § 1159 Abs 2 und Abs 6 ABGB). -/
def gesetzlicheAgFrist (art : DienstverhaeltnisArt) (vollendeteDienstjahre : Nat) : FristDauer :=
  match art with
  | .angestellter => agKuendigungsfristRegulaer vollendeteDienstjahre
  | .arbeiter => agKuendigungsfristRegulaer vollendeteDienstjahre
  | .freierDienstnehmer =>
    -- § 1159 Abs 6 ABGB: 4 Wochen, nach vollendetem 2. Dienstjahr 6 Wochen
    if 2 ≤ vollendeteDienstjahre then .wochen 6 else .wochen 4

/-- Gesetzliche Regel-Kündigungsfrist bei Kündigung durch den Arbeitnehmer bzw. freien Dienstnehmer
    mangels abweichender zulässiger Vereinbarung (§ 20 Abs 4 AngG, § 1159 Abs 4 und Abs 6 ABGB). -/
def gesetzlicheAnFrist (art : DienstverhaeltnisArt) (vollendeteDienstjahre : Nat) : FristDauer :=
  match art with
  | .angestellter => .monate 1
  | .arbeiter => .monate 1
  | .freierDienstnehmer =>
    if 2 ≤ vollendeteDienstjahre then .wochen 6 else .wochen 4

/-- Gesetzessatz (§ 20 Abs 2 AngG vs. § 1159 Abs 2 ABGB): Die gesetzlichen Arbeitgeber-Fristen für
    Angestellte und Arbeiter sind für alle Dienstzeiten identisch. -/
theorem angg_und_abgb_kuendigungsfrist_identisch (dj : Nat) :
    gesetzlicheAgFrist .angestellter dj = gesetzlicheAgFrist .arbeiter dj :=
  rfl

private theorem agKuendigungsfristRegulaer_monoton (d1 d2 : Nat) (h : d1 ≤ d2) :
    (agKuendigungsfristRegulaer d1).inTagen ≤ (agKuendigungsfristRegulaer d2).inTagen := by
  unfold agKuendigungsfristRegulaer
  by_cases h1 : 25 ≤ d1
  · have h2 : 25 ≤ d2 := by omega
    simp [h1, h2, FristDauer.inTagen]
  · by_cases h2 : 25 ≤ d2
    · simp only [h1, h2, ↓reduceIte, FristDauer.inTagen]
      by_cases a1 : 15 ≤ d1
      · simp [a1]
      · by_cases b1 : 5 ≤ d1
        · simp [a1, b1]
        · by_cases c1 : 2 ≤ d1 <;> simp [a1, b1, c1]
    · simp only [h1, h2, ↓reduceIte]
      by_cases a1 : 15 ≤ d1
      · have a2 : 15 ≤ d2 := by omega
        simp [a1, a2, FristDauer.inTagen]
      · by_cases a2 : 15 ≤ d2
        · simp only [a1, a2, ↓reduceIte, FristDauer.inTagen]
          by_cases b1 : 5 ≤ d1
          · simp [b1]
          · by_cases c1 : 2 ≤ d1 <;> simp [b1, c1]
        · simp only [a1, a2, ↓reduceIte]
          by_cases b1 : 5 ≤ d1
          · have b2 : 5 ≤ d2 := by omega
            simp [b1, b2, FristDauer.inTagen]
          · by_cases b2 : 5 ≤ d2
            · simp only [b1, b2, ↓reduceIte, FristDauer.inTagen]
              by_cases c1 : 2 ≤ d1 <;> simp [c1]
            · simp only [b1, b2, ↓reduceIte]
              by_cases c1 : 2 ≤ d1
              · have c2 : 2 ≤ d2 := by omega
                simp [c1, c2, FristDauer.inTagen]
              · by_cases c2 : 2 ≤ d2 <;> simp [c1, c2, FristDauer.inTagen]

/-- Befund (§ 20 Abs 2 AngG, § 1159 Abs 2 und Abs 6 ABGB): Mit steigenden vollendeten Dienstjahren
    sinkt die gesetzliche Arbeitgeber-Kündigungsfrist niemals. -/
theorem ag_kuendigungsfrist_monoton (art : DienstverhaeltnisArt) (d1 d2 : Nat) (h : d1 ≤ d2) :
    (gesetzlicheAgFrist art d1).inTagen ≤ (gesetzlicheAgFrist art d2).inTagen := by
  cases art
  · exact agKuendigungsfristRegulaer_monoton d1 d2 h
  · exact agKuendigungsfristRegulaer_monoton d1 d2 h
  · simp only [gesetzlicheAgFrist]
    split <;> split <;> simp [FristDauer.inTagen] <;> omega

/-- Vereinbarter Kündigungstermin bei Arbeitgeberkündigung (§ 20 Abs 2–3 AngG, § 1159 Abs 2–3 & 6). -/
inductive Kuendigungstermin where
  | quartalsende
  | fuenfzehnterOderLetzter
  | monatsletzter
  /-- Unzulässig bei AG-Kündigung außerhalb von Probezeit / vorübergehendem Bedarf (§ 20 Abs 5). -/
  | jederTag
  deriving DecidableEq, Repr

/-- Ist eine vertragliche Kündigungsvereinbarung nach § 20 Abs 2–4 AngG / § 1159 Abs 2–4 & 6 ABGB
    samt OGH RS0028854 und RS0028265 zulässig (unter der Annahme: kein abweichender Kollektivvertrag,
    keine Probezeit / kein vorübergehender Bedarf nach Abs 5)? -/
def kuendigungsvereinbarungZulaessig (art : DienstverhaeltnisArt) (vollendeteDienstjahre : Nat)
    (agFrist anFrist : FristDauer) (agTermin : Kuendigungstermin)
    (wirtschaftlicheErschwerungBeiAnKuendigung : Bool) : Bool :=
  let mindestAg := gesetzlicheAgFrist art vollendeteDienstjahre
  let agFristOk := mindestAg.inTagen ≤ agFrist.inTagen
  let terminOk := agTermin != .jederTag
  -- § 20 Abs 4 AngG / § 1159 Abs 4 ABGB: AN-Frist max. 6 Monate (180 Tage) und AG-Frist nicht kürzer als AN-Frist
  -- § 1159 Abs 6 ABGB: Rechte des freien DN unabdingbar (AN-Frist darf nicht zulasten des freien DN über 4/6 Wochen verlängert werden)
  let anFristOk :=
    match art with
    | .freierDienstnehmer =>
      anFrist.inTagen ≤ mindestAg.inTagen
    | _ =>
      anFrist.inTagen ≤ 180 && anFrist.inTagen ≤ agFrist.inTagen
  -- OGH RS0028265 / RS0028854: keine wirtschaftlich erhebliche Erschwerung der AN-Kündigung (z. B. Vertragsstrafe)
  agFristOk && terminOk && anFristOk && !wirtschaftlicheErschwerungBeiAnKuendigung

/-- Rechtsprechungssatz (OGH RS0028854, `ECLI:AT:OGH0002:1985:RS0028854` & OGH RS0028265,
    `ECLI:AT:OGH0002:1992:RS0028265`):
    Eine kürzere Arbeitgeber- als Arbeitnehmer-Kündigungsfrist oder eine wirtschaftliche Erschwerung
    der Arbeitnehmer-Kündigung (z. B. Vertragsstrafe / Kautionsverfall) ist unzulässig. -/
theorem kuendigungsfrist_symmetrie_und_erschwerungsverbot (art : DienstverhaeltnisArt)
    (dj : Nat) (agF anF : FristDauer) (t : Kuendigungstermin) :
    (agF.inTagen < anF.inTagen → kuendigungsvereinbarungZulaessig art dj agF anF t false = false) ∧
    kuendigungsvereinbarungZulaessig art dj agF anF t true = false := by
  constructor
  · intro hlt
    unfold kuendigungsvereinbarungZulaessig
    cases art
    · have hnot : ¬ (anF.inTagen ≤ agF.inTagen) := by omega
      simp [hnot]
    · have hnot : ¬ (anF.inTagen ≤ agF.inTagen) := by omega
      simp [hnot]
    · by_cases h1 : (gesetzlicheAgFrist .freierDienstnehmer dj).inTagen ≤ agF.inTagen
      · have hnot : ¬ (anF.inTagen ≤ (gesetzlicheAgFrist .freierDienstnehmer dj).inTagen) := by omega
        simp [hnot]
      · simp [h1]
  · simp [kuendigungsvereinbarungZulaessig]

/-- Stichtag für die Arbeitgeber-Kündigungsfrist nach OGH RS0134935 (`8Obs5/23b`,
    `ECLI:AT:OGH0002:2024:RS0134935`, Norm: `AngG §20 Abs2`): Maßgeblich sind nicht die am Tag
    der Kündigungserklärung vollendeten Dienstjahre (`dienstjahreBeiErklaerung`), sondern die am
    letztmöglichen Kündigungszeitpunkt für den anvisierten Endtermin vollendeten Dienstjahre
    (`dienstjahreAmLetztmoeglichenTag`). -/
def agFristNachStichtag (_dienstjahreBeiErklaerung dienstjahreAmLetztmoeglichenTag : Nat) :
    FristDauer :=
  agKuendigungsfristRegulaer dienstjahreAmLetztmoeglichenTag

/-- Rechtsprechungssatz (OGH RS0134935, `8Obs5/23b`, `ECLI:AT:OGH0002:2024:RS0134935`):
    Wird die Kündigung vorzeitig ausgesprochen (z. B. noch im 2. Dienstjahr, also 1 vollendetes
    Dienstjahr), das 2. Dienstjahr aber bis zum letztmöglichen Kündigungszeitpunkt für den
    anvisierten Endtermin vollendet, gilt bereits die längere Frist (2 Monate statt 6 Wochen);
    allgemein steigt die maßgebliche Frist durch den späteren Stichtag nie unter die Frist am
    Erklärungstag. -/
theorem stichtag_entscheidend_nicht_erklaerungstag :
    agFristNachStichtag 1 2 = .monate 2 ∧
    agFristNachStichtag 4 5 = .monate 3 ∧
    (∀ dErkl dStichtag, dErkl ≤ dStichtag →
      (agKuendigungsfristRegulaer dErkl).inTagen ≤
      (agFristNachStichtag dErkl dStichtag).inTagen) := by
  refine ⟨by decide, by decide, ?_⟩
  intro dErkl dStichtag h
  exact agKuendigungsfristRegulaer_monoton dErkl dStichtag h

/-- Stufensprünge der gesetzlichen Kündigungsfristen (§ 20 Abs 2 AngG, § 1159 Abs 2 und Abs 6 ABGB). -/
theorem stichtag_dienstjahre_kuendigungsfrist :
    gesetzlicheAgFrist .angestellter 1 = .wochen 6 ∧
    gesetzlicheAgFrist .angestellter 2 = .monate 2 ∧
    gesetzlicheAgFrist .angestellter 4 = .monate 2 ∧
    gesetzlicheAgFrist .angestellter 5 = .monate 3 ∧
    gesetzlicheAgFrist .freierDienstnehmer 1 = .wochen 4 ∧
    gesetzlicheAgFrist .freierDienstnehmer 2 = .wochen 6 := by
  decide

/-! ## Postensuchtage (§ 22 AngG) & vorzeitige Auflösung (§§ 25–27 AngG) -/

/-- Ergebnis für Freizeit während der Kündigungsfrist (§ 22 AngG). -/
inductive PostensuchtageErgebnis where
  | anspruchEinFuenftelWoche
  | keinAnspruchAnKuendigung
  | keinAnspruchPensionsbescheinigung
  | abweichendDurchKvGeregelt
  deriving DecidableEq, Repr

/-- § 22 Abs 1–3 AngG: Bei Dienstgeberkündigung gebührt auf Verlangen wöchentlich mindestens 1/5
    der regelmäßigen Arbeitszeit (ohne Pensionsanspruch nach Abs 2 und ohne abweichende
    KV-Regelung nach Abs 3). -/
def pruefePostensuchtage (arbeitgeberKuendigung pensionsBescheinigungAbs2 kvRegeltAnders : Bool) :
    PostensuchtageErgebnis :=
  if kvRegeltAnders then .abweichendDurchKvGeregelt
  else if !arbeitgeberKuendigung then .keinAnspruchAnKuendigung
  else if pensionsBescheinigungAbs2 then .keinAnspruchPensionsbescheinigung
  else .anspruchEinFuenftelWoche

/-- Vorzeitige Auflösung ohne Frist (§§ 25–27 AngG): Der unbestimmte Rechtsbegriff der „wichtigen
    Gründe“ (demonstrative Beispiele in § 26 für Austritt und § 27 für Entlassung) wird ehrlich als
    Parameter geführt. -/
def vorzeitigeAufloesungBerechtigt (wichtigerGrundVorhanden : Bool) : Bool :=
  wichtigerGrundVorhanden

/-- Kettenarbeitsvertrag nach OGH RS0028327 (`ECLI:AT:OGH0002:1988:RS0028327`):
    Eine Aneinanderreihung befristeter Verträge ist nur rechtmäßig, wenn im Einzelfall besondere
    soziale oder wirtschaftliche Gründe vorliegen (allgemeine Personalreduktion genügt nicht). -/
def kettenarbeitsvertragZulaessig (anzahlBefristungen : Nat)
    (besondereSozialeOderWirtschaftlicheGruende : Bool) : Bool :=
  anzahlBefristungen ≤ 1 || besondereSozialeOderWirtschaftlicheGruende

/-- Rechtsprechungssatz (OGH RS0028327, `9ObA118/88; …; 8ObA14/26f`,
    `ECLI:AT:OGH0002:1988:RS0028327`): Ohne besondere soziale oder wirtschaftliche Gründe ist ein
    Kettenarbeitsvertrag (ab 2 aneinandergereihten Befristungen) rechtswidrig. -/
theorem kettenarbeitsvertrag_ohne_grund_unwirksam (n : Nat) (hn : 2 ≤ n) :
    kettenarbeitsvertragZulaessig n false = false := by
  unfold kettenarbeitsvertragZulaessig
  have : ¬ (n ≤ 1) := by omega
  simp [this]

/-! ## Urlaubsrecht (§§ 2, 4, 5, 7, 12 UrlG + OGH RS0134421, RS0077517, RS0077534) -/

/-- § 2 Abs 1 UrlG: Gesetzlicher Jahresurlaub in Werktagen (bei 6-Tage-Woche; 30 Werktage = 5
    Wochen, nach vollendetem 25. Dienstjahr 36 Werktage = 6 Wochen). -/
def jahresurlaubWerktage (vollendeteDienstjahre : Nat) : Nat :=
  if 25 ≤ vollendeteDienstjahre then 36 else 30

/-- Ist der unionsrechtlich gesicherte Teil des Urlaubs verjährt, wenn am Tag `klage` geklagt wird (§ 4 Abs 5 UrlG + OGH RS0134421)?
    * Mit Aufforderung und Hinweis des Arbeitgebers gilt die Frist des § 4 Abs 5 UrlG: zwei Jahre ab dem `ende` des Urlaubsjahres, verlängert um eine
      Karenz, in Kalendertagen (`UrlG.Verjaehrung.verjaehrt`: freier letzter Tag, Karenz und Hemmung dort).
    * **OGH RS0134421** (`8ObA23/23z`): Der unionsrechtlich gesicherte Mindesturlaub (4 Wochen nach
      RL 2003/88/EG) verjährt **nicht**, wenn der Arbeitgeber seiner Aufforderungs- und
      Hinweispflicht nicht nachgekommen ist! -/
def unionsrechtlicherUrlaubVerjaehrt (k : Grundlagen.Fristende.Fristkalender) (ende klage : Grundlagen.Datum)
    (karenz : Option UrlG.Verjaehrung.Karenz) (hemmungBehauptet arbeitgeberHinweisErfolgt : Bool) : Wertung :=
  if arbeitgeberHinweisErfolgt then UrlG.Verjaehrung.verjaehrt k ende klage karenz hemmungBehauptet else .nein

/-- Rechtsprechungssatz (OGH RS0134421, `8ObA23/23z`, `ECLI:AT:OGH0002:2023:RS0134421`):
    Kommt der Arbeitgeber seiner Aufforderungs- und Hinweispflicht nicht nach, verjährt der
    unionsrechtlich gesicherte Urlaubsanspruch niemals, an welchem Tag auch immer geklagt wird. -/
theorem urlaub_verjaehrt_nicht_ohne_hinweispflicht (k : Grundlagen.Fristende.Fristkalender) (ende klage : Grundlagen.Datum)
    (karenz : Option UrlG.Verjaehrung.Karenz) (hemmung : Bool) :
    unionsrechtlicherUrlaubVerjaehrt k ende klage karenz hemmung false = .nein := by
  simp [unionsrechtlicherUrlaubVerjaehrt]

/-- Beispiele zur Urlaubsverjährung mit Hinweis des Arbeitgebers, Urlaubsjahr bis 30. 9. 2024: am Mittwoch, 30. 9. 2026, nicht verjährt, am 1. 10. 2026
    verjährt, bei behaupteter Hemmung (Krankenstand) `offen`; ohne Hinweis auch dann nicht verjährt. -/
theorem unionsurlaub_mit_hinweis_beispiele :
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 9, 30⟩ none false true = .nein ∧
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 10, 1⟩ none false true = .ja ∧
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 10, 1⟩ none true true = .offen ∧
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 10, 1⟩ none true false = .nein := by
  decide +kernel

/-- Prüfung einer Erkrankung während des Urlaubs (§ 5 Abs 1–3 UrlG + OGH RS0077534):
    Ergebnis unterscheidet ehrlich zwischen Unterbrechung der Anrechnung (ohne Verlängerung des
    Urlaubszeitraumes nach OGH RS0077534) und fehlender Unterbrechung. -/
inductive UrlaubKrankheitErgebnis where
  /-- § 5 Abs 1: Kalendertage > 3, kein Vorsatz/grobe Fahrlässigkeit, keine verbotene
      Erwerbstätigkeit (Abs 2), Melde- und Nachweispflicht erfüllt (Abs 3): Krankheitstage auf
      Werktagen werden *nicht* als Urlaub angerechnet; der Urlaubszeitraum verlängert sich aber
      *nicht* (OGH RS0077534). -/
  | unterbrochenKeineVerlaengerung
  /-- Keine Unterbrechung (Krankheit ≤ 3 Kalendertage, grobes Verschulden, Abs 2 oder Melde-
      und Nachweispflicht verletzt). -/
  | keineUnterbrechung
  deriving DecidableEq, Repr

/-- Prüfung nach § 5 Abs 1–3 UrlG und OGH RS0077534. -/
def pruefeKrankheitImUrlaub (krankheitsKalendertage : Nat)
    (vorsatzOderGrobeFahrlassigkeit erwerbstaetigkeitAbs2 meldeUndNachweisErfuellt : Bool) :
    UrlaubKrankheitErgebnis :=
  if 3 < krankheitsKalendertage && !vorsatzOderGrobeFahrlassigkeit &&
     !erwerbstaetigkeitAbs2 && meldeUndNachweisErfuellt then
    .unterbrochenKeineVerlaengerung
  else
    .keineUnterbrechung

/-- Befund (§ 5 Abs 1 UrlG) & Rechtsprechung (OGH RS0077534, `4Ob190/82`,
    `ECLI:AT:OGH0002:1983:RS0077534`): 3 Kalendertage Krankheit unterbrechen den Urlaub nicht; ab
    4 Kalendertagen werden die Krankheitstage nicht auf das Urlaubsausmaß angerechnet, der
    vereinbarte Urlaubszeitraum verlängert sich dadurch aber nicht. -/
theorem urlaub_krankheit_3_vs_4_tage :
    pruefeKrankheitImUrlaub 3 false false true = .keineUnterbrechung ∧
    pruefeKrankheitImUrlaub 4 false false true = .unterbrochenKeineVerlaengerung ∧
    pruefeKrankheitImUrlaub 5 false false false = .keineUnterbrechung := by
  decide

/-- Gesetzessatz zu §§ 7, 12 UrlG & Rechtsprechung OGH RS0077517 (`4Ob28/84`,
    `ECLI:AT:OGH0002:1984:RS0077517`): Urlaubsklauseln im Arbeitsvertrag sind nur zulässig, wenn
    mindestens das gesetzliche Ausmaß gewährt wird, kein vorzeitiger Verfall vereinbart ist
    (RS0077517) und keine Urlaubsablöse in Geld (§ 7 UrlG) vereinbart ist. -/
def urlaubsklauselZulaessig (dienstjahre urlaubWerktage : Nat)
    (vorzeitigerVerfallVereinbart abloeseVereinbart : Bool) : Bool :=
  jahresurlaubWerktage dienstjahre ≤ urlaubWerktage &&
  !vorzeitigerVerfallVereinbart &&
  !abloeseVereinbart

/-- Rechtsprechungssatz (OGH RS0077517, `4Ob28/84`, `ECLI:AT:OGH0002:1984:RS0077517`):
    Eine Klausel über vorzeitigen Urlaubsverfall (etwa zum 30. April des Folgejahres) macht die
    Urlaubsregelung zwingend unzulässig (§ 4 Abs 5, § 12 UrlG). -/
theorem urlaubsverfall_klausel_unwirksam (dj wt : Nat) (ab : Bool) :
    urlaubsklauselZulaessig dj wt true ab = false := by
  simp [urlaubsklauselZulaessig]

/-! ## Arbeitszeit, Überstunden, Pausen & Ruhezeiten (§§ 3, 9, 10, 11, 12 AZG) -/

/-- Prüfung der Grundgrenzen des AZG (§§ 3, 9, 10, 11, 12 AZG) mit expliziten
    Kollektivvertrags-Parametern (ohne Sonderbranchen §§ 4c, 5a, 7 Abs 3–5, 13b, 18, 19a AZG). -/
structure ArbeitszeitModell where
  /-- Vereinbarte tägliche Normalarbeitszeit in Stunden (§ 3 Abs 1: max. 8 h ohne andere Verteilung). -/
  normalTagStunden : Nat
  /-- Vereinbarte wöchentliche Normalarbeitszeit in Stunden (§ 3 Abs 1: max. 40 h). -/
  normalWocheStunden : Nat
  /-- Tatsächliche maximale Tagesarbeitszeit in Stunden (§ 9 Abs 1: max. 12 h). -/
  maxTagStunden : Nat
  /-- Tatsächliche maximale Wochenarbeitszeit in Stunden (§ 9 Abs 1: max. 60 h). -/
  maxWocheStunden : Nat
  /-- Durchschnittliche Wochenarbeitszeit im Durchrechnungszeitraum (§ 9 Abs 4: max. 48 h). -/
  durchschnittWocheStunden : Nat
  /-- Überstundenzuschlag in Prozent (§ 10 Abs 1 Z 1: mind. 50 %). -/
  ueberstundenZuschlagProzent : Nat
  /-- Gewährte Ruhepause in Minuten bei Tagesarbeitszeit > 6 h (§ 11 Abs 1: mind. 30 min;
      Betriebsvereinbarung/Arbeitsinspektorat kann nach Abs 5 auf 15 min verkürzen). -/
  ruhepauseMinuten : Nat
  /-- Verkürzung der Pause auf ≥ 15 min nach § 11 Abs 5 zugelassen? -/
  pausenverkuerzung11Abs5 : Bool
  /-- Ununterbrochene tägliche Ruhezeit in Stunden (§ 12 Abs 1: mind. 11 h). -/
  taeglicheRuhezeitStunden : Nat
  /-- Erlaubt der Kollektivvertrag eine Verkürzung der täglichen Ruhezeit auf ≥ 8 h mit Ausgleich
      binnen 10 Kalendertagen nach § 12 Abs 2 AZG? Wichtig (§ 12 Abs 2 Satz 3 AZG): Eine Verkürzung
      auf **weniger als 10 Stunden** ist nur zulässig, wenn der Kollektivvertrag zusätzlich weitere
      Maßnahmen zur Sicherstellung der Erholung der Arbeitnehmer vorsieht (`true` setzt auch diese
      Voraussetzung mit voraus). -/
  kvRuhezeitverkuerzung12Abs2 : Bool
  /-- Ununterbrochene Wochenruhe in Stunden (§ 12 Abs 3: mind. 36 h). -/
  wochenruheStunden : Nat
  /-- Greift eine gesetzlich zulässige andere Verteilung der Normalarbeitszeit (z. B. §§ 4, 4b AZG
      oder KV)? Falls `true`, gilt nicht die starre 8-h-Tagesnormalgrenze des § 3 Abs 1. -/
  andereVerteilungNormalarbeitszeit : Bool
  deriving DecidableEq, Repr

/-- Prüfung der gesetzlichen Arbeitszeit- und Ruhezeitgrenzen (§§ 3, 9, 10, 11, 12 AZG). -/
def arbeitszeitZulaessig (a : ArbeitszeitModell) : Bool :=
  let normalOk := (a.andereVerteilungNormalarbeitszeit || a.normalTagStunden ≤ 8) &&
                  a.normalWocheStunden ≤ 40
  let hoechstOk := a.maxTagStunden ≤ 12 && a.maxWocheStunden ≤ 60 && a.durchschnittWocheStunden ≤ 48
  let zuschlagOk := 50 ≤ a.ueberstundenZuschlagProzent
  let pauseMin := if a.pausenverkuerzung11Abs5 then 15 else 30
  let pauseOk := a.maxTagStunden ≤ 6 || pauseMin ≤ a.ruhepauseMinuten
  let ruheMin := if a.kvRuhezeitverkuerzung12Abs2 then 8 else 11
  let ruheOk := ruheMin ≤ a.taeglicheRuhezeitStunden && 36 ≤ a.wochenruheStunden
  normalOk && hoechstOk && zuschlagOk && pauseOk && ruheOk

/-- § 10 Abs 4 AZG: Besteht das einseitige Wahlrecht des Arbeitnehmers zwischen Geldabgeltung und
    Zeitausgleich für Überstunden? (Zwingend ab > 10 h Tagesarbeitszeit oder > 50 h
    Wochenarbeitszeit — auch wenn ein KV sonst Zeitausgleich oder Geld vorsieht!) -/
def hatUeberstundenWahlrecht10Abs4 (tagesStunden wochenStunden : Nat) : Bool :=
  10 < tagesStunden || 50 < wochenStunden

/-- Befund zu § 10 Abs 4 AZG: Ab der 11. Tagesstunde oder 51. Wochenstunde entscheidet zwingend
    der Arbeitnehmer zwischen Geld (samt 50 % Zuschlag) und Zeitausgleich; bis 10 h / 50 h gilt
    die Grundregel des § 10 Abs 2 (KV / BV / sonst Geld). -/
theorem ueberstunden_wahlrecht_ab_10_und_50 :
    hatUeberstundenWahlrecht10Abs4 10 50 = false ∧
    hatUeberstundenWahlrecht10Abs4 11 45 = true ∧
    hatUeberstundenWahlrecht10Abs4 9 51 = true := by
  decide

/-! ## Dienstzettel & schriftlicher Arbeitsvertrag (§ 2 AVRAG, Fassung 2024, `NOR40260833`) -/

/-- Alle 15 Pflichtangaben nach § 2 Abs 2 Z 1–15 AVRAG (`NOR40260833`) sowie 6 Auslandsangaben
    nach § 2 Abs 3 Z 1–6 AVRAG (bei Auslandstätigkeit > 1 Monat) und Prüfung der
    Verweisungsschranke des § 2 Abs 5 AVRAG. -/
structure DienstzettelInhalt where
  /-- Z 1: Name und Anschrift des Arbeitgebers. -/
  z1Arbeitgeber : Bool
  /-- Z 2: Name und Anschrift des Arbeitnehmers. -/
  z2Arbeitnehmer : Bool
  /-- Z 3: Beginn des Arbeitsverhältnisses. -/
  z3Beginn : Bool
  /-- Handelt es sich um ein befristetes Arbeitsverhältnis? -/
  istBefristet : Bool
  /-- Z 4: Ende des Arbeitsverhältnisses (Pflicht bei Befristung). -/
  z4EndeBeiBefristung : Bool
  /-- Z 5 (neu 2024): Kündigungsfrist, Kündigungstermin und Hinweis auf Kündigungsverfahren. -/
  z5KuendigungUndVerfahren : Bool
  /-- Z 6 (neu 2024): Gewöhnlicher Arbeits(Einsatz)ort (bzw. wechselnde Orte) und Sitz des Unternehmens. -/
  z6ArbeitsortUndSitz : Bool
  /-- Z 7: Allfällige Einstufung in ein generelles Schema. -/
  z7Einstufung : Bool
  /-- Z 8 (neu 2024): Vorgesehene Verwendung und kurze Beschreibung der Arbeitsleistung. -/
  z8VerwendungUndBeschreibung : Bool
  /-- Z 9 (neu 2024): Betragsmäßige Höhe des Grundgehalts oder -lohns (ausdrücklich, nie bloßer
      Verweis nach Abs 5!), weitere Entgeltbestandteile, Überstundenvergütung, Fälligkeit und
      Auszahlungsart. -/
  z9GrundgehaltBetragsmaessig : Bool
  z9WeitereEntgeltUndFaelligkeit : Bool
  /-- Z 10: Ausmaß des jährlichen Erholungsurlaubes. -/
  z10Urlaubsausmass : Bool
  /-- Z 11 (neu 2024): Vereinbarte tägliche/wöchentliche Normalarbeitszeit (ggf. Schichtplanänderung). -/
  z11Normalarbeitszeit : Bool
  /-- Z 12: Anzuwendende kollektive Normen (KV, BV) und Hinweis auf den Auflageraum im Betrieb. -/
  z12KollektivvertragUndAuflageraum : Bool
  /-- Z 13 (neu 2024): Name und Anschrift des Trägers der Sozialversicherung und der BV-Kasse (bzw. BUAK). -/
  z13SvTraegerUndBvKasse : Bool
  /-- Z 14 (neu 2024): Dauer und Bedingungen einer vereinbarten Probezeit (sofern vereinbart). -/
  probezeitVereinbart : Bool
  z14ProbezeitDauerUndBedingungen : Bool
  /-- Z 15 (neu 2024): Gegebenenfalls Anspruch auf vom Arbeitgeber bereitgestellte Fortbildung. -/
  fortbildungsAnspruchVorhanden : Bool
  z15Fortbildung : Bool
  /-- § 2 Abs 3: Dauert eine Auslandstätigkeit länger als 1 Monat? -/
  auslandUeber1Monat : Bool
  /-- § 2 Abs 3 Z 1–6 (Staat/Dauer, Währung, Rückführung, Zusatzvergütung, Aufwandersatz, Website). -/
  abs3AlleSechsAuslandsangaben : Bool
  deriving DecidableEq, Repr

/-- Fehlende Pflichtpunkte eines Dienstzettels bzw. schriftlichen Arbeitsvertrags nach § 2 Abs 2–5
    AVRAG (`NOR40260833`). -/
inductive DienstzettelMangel where
  | z1ArbeitgeberFehlt
  | z2ArbeitnehmerFehlt
  | z3BeginnFehlt
  | z4EndeFehltBeiBefristung
  | z5KuendigungOderVerfahrenFehlt
  | z6ArbeitsortOderSitzFehlt
  | z7EinstufungFehlt
  | z8VerwendungOderBeschreibungFehlt
  | z9GrundgehaltNichtBetragsmaessig
  | z9WeitereEntgeltOderFaelligkeitFehlt
  | z10UrlaubFehlt
  | z11NormalarbeitszeitFehlt
  | z12KvOderAuflageraumFehlt
  | z13SvTraegerOderBvKasseFehlt
  | z14ProbezeitFehlt
  | z15FortbildungFehlt
  | abs3AuslandsangabenFehlen
  deriving DecidableEq, Repr

/-- Vollständigkeitsprüfung eines Dienstzettels / schriftlichen Arbeitsvertrags nach § 2 Abs 2–5
    AVRAG (`NOR40260833`). -/
def dienstzettelMaengel (d : DienstzettelInhalt) : List DienstzettelMangel :=
  (if d.z1Arbeitgeber then [] else [.z1ArbeitgeberFehlt]) ++
  (if d.z2Arbeitnehmer then [] else [.z2ArbeitnehmerFehlt]) ++
  (if d.z3Beginn then [] else [.z3BeginnFehlt]) ++
  (if !d.istBefristet || d.z4EndeBeiBefristung then [] else [.z4EndeFehltBeiBefristung]) ++
  (if d.z5KuendigungUndVerfahren then [] else [.z5KuendigungOderVerfahrenFehlt]) ++
  (if d.z6ArbeitsortUndSitz then [] else [.z6ArbeitsortOderSitzFehlt]) ++
  (if d.z7Einstufung then [] else [.z7EinstufungFehlt]) ++
  (if d.z8VerwendungUndBeschreibung then [] else [.z8VerwendungOderBeschreibungFehlt]) ++
  (if d.z9GrundgehaltBetragsmaessig then [] else [.z9GrundgehaltNichtBetragsmaessig]) ++
  (if d.z9WeitereEntgeltUndFaelligkeit then [] else [.z9WeitereEntgeltOderFaelligkeitFehlt]) ++
  (if d.z10Urlaubsausmass then [] else [.z10UrlaubFehlt]) ++
  (if d.z11Normalarbeitszeit then [] else [.z11NormalarbeitszeitFehlt]) ++
  (if d.z12KollektivvertragUndAuflageraum then [] else [.z12KvOderAuflageraumFehlt]) ++
  (if d.z13SvTraegerUndBvKasse then [] else [.z13SvTraegerOderBvKasseFehlt]) ++
  (if !d.probezeitVereinbart || d.z14ProbezeitDauerUndBedingungen then [] else [.z14ProbezeitFehlt]) ++
  (if !d.fortbildungsAnspruchVorhanden || d.z15Fortbildung then [] else [.z15FortbildungFehlt]) ++
  (if !d.auslandUeber1Monat || d.abs3AlleSechsAuslandsangaben then [] else [.abs3AuslandsangabenFehlen])

/-- Gesetzessatz zu § 2 Abs 2 Z 9 iVm Abs 5 AVRAG (`NOR40260833`): Fehlt die betragsmäßige Angabe
    des Grundgehalts oder -lohns (bloßer Verweis auf den Kollektivvertrag), ist der Dienstzettel
    niemals vollständig. -/
theorem grundgehalt_nie_nur_verweis (d : DienstzettelInhalt)
    (h : d.z9GrundgehaltBetragsmaessig = false) :
    DienstzettelMangel.z9GrundgehaltNichtBetragsmaessig ∈ dienstzettelMaengel d := by
  simp [dienstzettelMaengel, h]

end AustrianLawLean.AngG.Arbeitsvertrag

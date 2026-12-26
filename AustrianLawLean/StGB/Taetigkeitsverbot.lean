import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tätigkeitsverbot (§ 220b StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 220b (`NOR40256407`).

Zitat:
* **§ 220b StGB:** „Hat der Täter zum Nachteil einer minderjährigen Person eine vorsätzlich begangene, mit mehr als einjähriger Freiheitsstrafe bedrohte strafbare Handlung gegen Leib und Leben oder die Freiheit oder eine strafbare Handlung gegen die sexuelle Integrität und Selbstbestimmung begangen, so ist ihm für unbestimmte Zeit die Ausübung einer Erwerbstätigkeit oder sonstigen Tätigkeit in einem Verein oder einer anderen Einrichtung, welche die Erziehung, Ausbildung oder Beaufsichtigung Minderjähriger oder sonst intensive Kontakte mit Minderjährigen einschließt, und vergleichbarer Tätigkeiten zu untersagen, sofern die Gefahr besteht, dass er sonst unter Ausnützung einer ihm durch eine solche Tätigkeit gebotenen Gelegenheit eine weitere derartige strafbare Handlung begehen werde. […] Hat der Täter eine strafbare Handlung nach Abs. 1 zum Nachteil einer wegen Gebrechlichkeit, Krankheit oder einer geistigen Behinderung wehrlosen Person begangen, so ist ihm für unbestimmte Zeit die Ausübung einer Erwerbstätigkeit oder sonstigen Tätigkeit in einem Verein oder einer anderen Einrichtung, welche die Betreuung solcher wehrlosen Personen oder sonst intensive Kontakte mit solchen wehrlosen Personen einschließt, und vergleichbarer Tätigkeiten zu untersagen, sofern die Gefahr besteht, dass er sonst unter Ausnützung einer ihm durch eine solche Tätigkeit gebotenen Gelegenheit eine weitere derartige strafbare Handlung begehen werde. […] Das Tätigkeitsverbot beginnt mit Rechtskraft der Entscheidung, mit der das Verbot ausgesprochen wird. Das Gericht hat mindestens alle fünf Jahre zu überprüfen, ob die Gefahr, wegen der das Tätigkeitsverbot verhängt wurde, noch besteht. Wenn nachträglich Umstände eintreten oder bekannt werden, bei deren Vorliegen im Zeitpunkt des Urteils kein Tätigkeitsverbot ausgesprochen worden wäre, hat das Gericht das Tätigkeitsverbot aufzuheben. […] Wer einer Tätigkeit nachgeht, obwohl ihm deren Ausübung nach den vorstehenden Bestimmungen untersagt wurde, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Tätigkeitsverbot ist eine vorbeugende Maßnahme, keine Strafe (RS0128602). Das Modell gibt an, ob das Verbot nach Abs 1 und 2 zu verhängen ist (`verbotGeboten`, eine Wertung: ja, nein oder offen),
ob ein bestehendes Verbot nach Abs 3 aufzuheben ist, wann die Überprüfung fällig ist und welche Strafdrohung bei Zuwiderhandeln nach Abs 4 gilt. Voraussetzungen nicht erfüllt ist ein eigener Ausgang
und nie „straflos“ oder „erlaubt“; fehlende Angaben (Wertungen) führen zu `offen`. Das Modul legt keinen allgemeinen Baustein an; `Rahmen` ist lokal und schmal. Es enthält keine Beratung zu Straftaten.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 220b (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 220b, OGH **RS0128602** (`ECLI:AT:OGH0002:2013:RS0128602`, 14Os107/12k; 15Os103/13f; 2013-08-21): »Das unbefristete Tätigkeitsverbot nach § 220b Abs 2 StGB stellt eine vorbeugende Maßnahme dar, die zunächst voraussetzt, dass der Angeklagte eine nach dem Zehnten Abschnitt des Besonderen Teiles des StGB strafbare Handlung zum Nachteil einer minderjährigen Person begangen und im Tatzeitpunkt eine in § 220b Abs 1 StGB genannte Tätigkeit ausgeübt hat (Anlasstat). Besteht darüber hinaus die Gefahr, dass er bei Ausübung einer derartigen Tätigkeit strafbare Handlungen (mindestens zwei) der genannten Art (also solcher gegen die sexuelle Integrität und Selbstbestimmung Minderjähriger) mit schweren Folgen begehen werde (Prognosetaten), so ist das Tätigkeitsverbot auf unbestimmte Zeit auszusprechen. Da der Begriff „Gefahr“ nichts anderes meint als „Befürchtung“ im Sinn der §§ 21 bis 23 StGB, erfordert die Gefährlichkeitsprognose auch hier ein hohes Maß an Wahrscheinlichkeit für die Tatwiederholung.« Voraussetzungen des Verbots: Anlasstat, Tätigkeit im Tatzeitpunkt, Gefahr mit hohem Maß an Wahrscheinlichkeit (siehe Spannungen). Das Modell führt die Tätigkeit zur Tatzeit (`taetigkeitZurTatzeit`) als zusätzliche Lesart neben dem Wortlaut und die Gefahr (`gefahr`) als Wertung.
* § 220b, OGH **RS0128997** (`ECLI:AT:OGH0002:2013:RS0128997`, 15Os103/13f; 15Os43/14h; 11Os50/16m; 2016-05-10): »Das unbefristete Tätigkeitsverbot nach § 220b Abs 2 StGB stellt eine vorbeugende Maßnahme dar, die zunächst voraussetzt, dass der Angeklagte eine nach dem Zehnten Abschnitt des Besonderen Teils des StGB strafbare Handlung zum Nachteil einer minderjährigen Person begangen und im Tatzeitpunkt eine in § 220b Abs 1 StGB genannte Tätigkeit ausgeübt hat (Anlasstat). Besteht darüber hinaus die Gefahr, dass er bei Ausübung einer derartigen Tätigkeit strafbare Handlungen (mindestens zwei) der genannten Art mit schweren Folgen begehen werde (Prognosetaten), so ist das Tätigkeitsverbot auszusprechen. Da der Begriff „Gefahr“ nichts anderes meint als „Befürchtung“ im Sinn der §§ 21 bis 23 StGB, erfordert die Gefährlichkeitsprognose auch hier ein hohes Maß an Wahrscheinlichkeit für die Tatwiederholung.« Gleiche Aussage wie RS0128602, ohne den Klammerzusatz zu den Prognosetaten (siehe Spannungen).
* § 220b, OGH **RS0135416** (`ECLI:AT:OGH0002:2025:RS0135416`, 13Os25/25p; 2025-06-04): »Die Prognoseentscheidung nach § 220b StGB ist - anders als bei den freiheitsentziehenden vorbeugenden Maßnahmen der §§ 21 bis 23 StGB - mangels eines konkret genannten gesetzlichen Bezugspunkts bloß Gegenstand der Berufung.« Verfahrensrecht (Prognose nur Gegenstand der Berufung): nicht modelliert.

## Spannungen

### Tätigkeit zur Tatzeit und Gefährlichkeitsprognose: Der Rechtssatz verlangt mehr als der Wortlaut von § 220b Abs 1
**Art:** Ergänzung

**Wortlaut:** § 220b Abs 1 StGB verlangt eine Anlasstat gegen Leib und Leben, die Freiheit oder die sexuelle Integrität und Selbstbestimmung zum Nachteil einer minderjährigen Person und die Gefahr einer weiteren derartigen Handlung unter Ausnützung einer durch eine solche Tätigkeit gebotenen Gelegenheit; dass der Täter schon zur Tatzeit eine solche Tätigkeit ausgeübt hat, steht nicht im Text.

**Rechtsprechung:** OGH 14Os107/12k, 21. 8. 2013, RS0128602: »Das unbefristete Tätigkeitsverbot nach § 220b Abs 2 StGB stellt eine vorbeugende Maßnahme dar, die zunächst voraussetzt, dass der Angeklagte eine nach dem Zehnten Abschnitt des Besonderen Teiles des StGB strafbare Handlung zum Nachteil einer minderjährigen Person begangen und im Tatzeitpunkt eine in § 220b Abs 1 StGB genannte Tätigkeit ausgeübt hat (Anlasstat).«

**Modell:** Das Modell führt die Prüfung nach dem Wortlaut als Hauptantwort und die Lesart des Rechtssatzes (zusätzlich Tätigkeit zur Tatzeit) daneben. Stimmen beide überein, gilt das Ergebnis; fehlt die Tätigkeit zur Tatzeit oder ist sie offen und der Wortlaut ist erfüllt, weichen die Lesarten ab und das Ergebnis bleibt offen. Nicht abgebildet sind die weiteren Aussagen des Rechtssatzes (Anlasstat nur nach dem Zehnten Abschnitt, mindestens zwei Prognosetaten mit schweren Folgen, hohes Maß an Wahrscheinlichkeit); der Rechtssatz nennt noch Abs 2 als Verbot, ob er auf den heutigen Aufbau passt, ist nicht geprüft.

## Befunde

* **Verbot nur bei erfüllten Voraussetzungen (`beispiele_verbot`):** Anlasstat gegen Leib, Leben, Freiheit oder sexuelle Integrität, vorsätzlich, mit mehr als einem Jahr bedroht (13 Monate genügen, 12 nicht), Minderjährige (Abs 1) oder wehrlose Person (Abs 2) als Opfer und Gefahr; sonst „nein“, bei offenen Wertungen „offen“. Fehlt die Tätigkeit zur Tatzeit bei erfülltem Wortlaut, weichen die Lesarten ab und das Ergebnis ist „offen“ (nicht „nein“).
* **Überprüfung (`pruefung_ueberfaellig`):** Die Überprüfung ist spätestens am fünften Jahrestag der letzten fällig, ab dem Tag danach
  überfällig; fällt der Jahrestag auf einen freien Tag, bleibt der Zeitraum bis zum nächsten Werktag offen.
* **Aufhebung (`aufhebung_beispiele`):** Fällt eine Voraussetzung nachträglich weg, ist das Verbot aufzuheben; besteht sie weiter, nicht; bei abweichenden Lesarten (Tätigkeit zur Tatzeit fehlt) bleibt die Aufhebung offen.
* **Zuwiderhandeln (`beispiele_zuwiderhandeln`):** sechs Monate oder 360 Tagessätze, nur bei bestehendem Verbot und ausgeübter Tätigkeit.

**Annahmen:**
* Unbestimmte Begriffe (Anlasstat, Tätigkeit, Gefahr, Wehrlosigkeit, Vorsatz) sind Wertungen mit der Voreinstellung `offen`; die Obergrenze der Strafdrohung der Anlasstat steht in Monaten als Eingabe.
* Die fünf Jahre des Abs 3 Satz 2 sind nach § 902 Abs 2 ABGB gezählt; COVID-Sonderrecht ist nicht gerechnet.
* Das Verbot wird nur als Ergebnis „geboten“ geführt; die Entscheidung des Gerichts (Zuständigkeit, Verfahren, Berufung) ist nicht modelliert.

## Nicht modelliert

* Die Zuständigkeit und das Verfahren (Rechtskraft, Berufung), die Kontrolle durch Bewährungshilfe und Weisungen, Verbote nach anderen Gesetzen (zum Beispiel Disziplinarrecht).
* Der Beginn des Verbots mit Rechtskraft (Abs 3 Satz 1) ist als Satz `verbot_ab_rechtskraft` gefasst: ein Verbot wirkt erst ab Rechtskraft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 220b StGB (Tätigkeitsverbot), OGH RS0128602, RS0128997, RS0135416 | `wortlaut_ohne_taetigkeit_weiter`, `pruefung_ueberfaellig`, `aufhebung_beispiele`

namespace AustrianLawLean.StGB.Taetigkeitsverbot

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis zu Abs 4: kein Tatbestand ist etwas anderes als offen. -/
inductive Folge where
  /-- Der Tatbestand ist nicht erfüllt (nicht: straflos). -/
  | keinTatbestand
  /-- Tatbestand erfüllt, Strafdrohung nach dem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art der Anlasstat. -/
inductive Anlasstat where
  /-- Strafbare Handlung gegen Leib und Leben oder die Freiheit. -/
  | leibLebenFreiheit
  /-- Strafbare Handlung gegen die sexuelle Integrität und Selbstbestimmung. -/
  | sexuelleIntegritaet
  /-- Andere strafbare Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer ist das Opfer der Anlasstat: eine minderjährige Person (Abs 1) oder eine wegen Gebrechlichkeit, Krankheit oder geistiger Behinderung wehrlose Person (Abs 2)? -/
inductive Opfer where
  /-- Minderjährige Person (Abs 1). -/
  | minderjaehrig
  /-- Wegen Gebrechlichkeit, Krankheit oder geistiger Behinderung wehrlose Person (Abs 2). -/
  | wehrlos
  /-- Anderes Opfer. -/
  | anderes
  deriving DecidableEq, Repr

/-- Sachverhalt zu den Absätzen 1 und 2. -/
structure Anlass where
  /-- Art der Anlasstat. -/
  anlasstatArt : Anlasstat
  /-- Opfer der Anlasstat. -/
  opfer : Opfer
  /-- Die Anlasstat wurde vorsätzlich begangen (Wertung). -/
  anlasstatVorsaetzlich : Wertung := .offen
  /-- Obergrenze der Strafdrohung der Anlasstat in Monaten („mit mehr als einjähriger Freiheitsstrafe bedroht“ bei Obergrenze über zwölf Monaten; Leib, Leben, Freiheit). -/
  strafdrohungObergrenzeMonate : Nat
  /-- Der Täter übte im Tatzeitpunkt eine Tätigkeit im Sinn der Absätze 1 und 2 aus (RS0128602; Wertung). -/
  taetigkeitZurTatzeit : Wertung := .offen
  /-- Es besteht die Gefahr, dass der Täter unter Ausnützung einer ihm durch eine solche Tätigkeit gebotenen Gelegenheit eine weitere derartige strafbare Handlung begehen wird (Wertung). -/
  gefahr : Wertung := .offen
  deriving Repr

/-- Ist die Anlasstat taugliche Anlasstat? Abs 1: Leib, Leben, Freiheit (mit mehr als einjähriger Freiheitsstrafe bedroht und vorsätzlich) oder sexuelle Integrität (ohne Strafdrohungsgrenze, nach dem Wortlaut „oder eine strafbare Handlung gegen …“);
    Abs 2: eine Handlung „nach Abs. 1“.
    @key p220b/abs1
    @key p220b/abs2 -/
def anlasstatTauglich (s : Anlass) : Wertung :=
  match s.anlasstatArt with
  | .leibLebenFreiheit => und s.anlasstatVorsaetzlich (ofBool (decide (12 < s.strafdrohungObergrenzeMonate)))
  | .sexuelleIntegritaet => ja
  | .andere => nein

/-- Prüfung nach dem Wortlaut: taugliche Anlasstat, minderjähriges oder wehrloses Opfer und Gefahr.
    @key p220b/abs1
    @key p220b/abs2 -/
def verbotGebotenWortlaut (s : Anlass) : Wertung :=
  und (und (anlasstatTauglich s) (ofBool (s.opfer != .anderes))) s.gefahr

/-- Lesart des Rechtssatzes (RS0128602): zusätzlich muss der Täter im Tatzeitpunkt eine solche Tätigkeit ausgeübt haben. -/
def verbotGebotenRechtssatz (s : Anlass) : Wertung :=
  und (verbotGebotenWortlaut s) s.taetigkeitZurTatzeit

/-- Das Tätigkeitsverbot ist zu verhängen (Wertung): Stimmen Wortlaut und Lesart des Rechtssatzes überein, gilt das Ergebnis; weichen sie ab, ist das Ergebnis `offen`. -/
def verbotGeboten (s : Anlass) : Wertung :=
  match verbotGebotenWortlaut s, verbotGebotenRechtssatz s with
  | nein, _ => nein
  | ja, ja => ja
  | _, _ => offen

/-- Beginn: Das Verbot beginnt mit Rechtskraft der Entscheidung (Abs 3 Satz 1): Vor der Rechtskraft besteht kein Verbot.
    @key p220b/abs3/satz1 -/
def verbotBesteht (rechtskraftErreicht aufgehoben : Bool) : Bool :=
  rechtskraftErreicht && !aufgehoben

/-- Überprüfung (Abs 3 Satz 2): Das Gericht hat mindestens alle fünf Jahre zu überprüfen; `letzte` ist die letzte Überprüfung
    (oder die Rechtskraft). Überfällig nach dem Ablauf des fünften Jahrestags. Fällt er auf einen freien Tag, ist offen, ob die
    Frist (eine Pflicht des Gerichts) rückt: bis zum Jahrestag nein, nach dem nächsten Werktag ja, dazwischen `offen`.
    @key p220b/abs3/satz2 -/
def pruefungUeberfaellig (letzte heute : Datum) : Wertung :=
  nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 5) heute)

/-- Aufhebung (Abs 3 Satz 3): Treten nachträglich Umstände ein oder werden sie bekannt, bei deren Vorliegen im Zeitpunkt des Urteils kein Verbot ausgesprochen worden wäre, ist es aufzuheben:
    das Verbot ist aufzuheben, wenn es mit dem nachträglich geänderten Sachverhalt nicht mehr geboten wäre.
    @key p220b/abs3/satz3 -/
def aufhebungGeboten (neuerSachverhalt : Anlass) : Wertung :=
  nicht (verbotGeboten neuerSachverhalt)

/-- Zuwiderhandeln (Abs 4): Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen, bei bestehendem Verbot und ausgeübter Tätigkeit mit Vorsatz.
    @key p220b/abs4 -/
def zuwiderhandeln (verbotBesteht : Bool) (taetigkeitAusgeuebt vorsatz : Wertung) : Folge :=
  match und (und (ofBool verbotBesteht) taetigkeitAusgeuebt) vorsatz with
  | ja => .strafbar ⟨6, some 360⟩
  | nein => .keinTatbestand
  | offen => .offen

/-- Ein Sachverhalt, in dem das Verbot nach Abs 1 geboten ist (Beispiel). -/
def voll : Anlass :=
  { anlasstatArt := .sexuelleIntegritaet, opfer := .minderjaehrig, anlasstatVorsaetzlich := .ja, strafdrohungObergrenzeMonate := 24,
    taetigkeitZurTatzeit := .ja, gefahr := .ja }

/-- Befund (Verbot): geboten bei Anlasstat (Leib, Leben, Freiheit mit mehr als zwölf Monaten, oder sexuelle Integrität), minderjährigem oder wehrlosem Opfer, Tätigkeit zur Tatzeit und Gefahr; 12 Monate genügen nicht, 13 schon;
    jede fehlende Voraussetzung ergibt „nein“, jede offene „offen“. -/
theorem beispiele_verbot :
    verbotGeboten voll = ja ∧
    verbotGeboten { voll with opfer := .wehrlos } = ja ∧
    verbotGeboten { voll with opfer := .anderes } = nein ∧
    verbotGeboten { voll with anlasstatArt := .andere } = nein ∧
    verbotGeboten { voll with anlasstatArt := .leibLebenFreiheit, strafdrohungObergrenzeMonate := 13 } = ja ∧
    verbotGeboten { voll with anlasstatArt := .leibLebenFreiheit, strafdrohungObergrenzeMonate := 12 } = nein ∧
    verbotGeboten { voll with anlasstatArt := .leibLebenFreiheit, anlasstatVorsaetzlich := .nein } = nein ∧
    verbotGeboten { voll with anlasstatArt := .leibLebenFreiheit, anlasstatVorsaetzlich := .offen } = offen ∧
    verbotGeboten { voll with taetigkeitZurTatzeit := .nein } = offen ∧
    verbotGeboten { voll with taetigkeitZurTatzeit := .offen } = offen ∧
    verbotGeboten { voll with taetigkeitZurTatzeit := .nein, gefahr := .nein } = nein ∧
    verbotGeboten { voll with gefahr := .nein } = nein ∧
    verbotGeboten { voll with gefahr := .offen } = offen ∧
    verbotGeboten { voll with gefahr := .offen, opfer := .anderes } = nein := by
  decide

/-- **Satz (Wortlaut schlägt ab):** Ist der Wortlaut nicht erfüllt, ist auch die Lesart des Rechtssatzes nicht erfüllt, und das Verbot ist nicht geboten. -/
theorem wortlaut_nein_dann_nein (s : Anlass) (h : verbotGebotenWortlaut s = nein) : verbotGeboten s = nein := by
  unfold verbotGeboten
  rw [h]

/-- Der Unterschied zwischen den Lesarten an einem Sachverhalt: Ohne Tätigkeit zur Tatzeit wäre das Verbot nach dem Wortlaut geboten, nach dem Rechtssatz nicht; das Gesamtergebnis ist offen. -/
theorem wortlaut_ohne_taetigkeit_weiter :
    verbotGebotenWortlaut { voll with taetigkeitZurTatzeit := .nein } = ja ∧ verbotGebotenRechtssatz { voll with taetigkeitZurTatzeit := .nein } = nein ∧
    verbotGeboten { voll with taetigkeitZurTatzeit := .nein } = offen := by
  decide

/-- Befund (Abs 3 Satz 1): Vor Rechtskraft oder nach Aufhebung besteht kein Verbot. -/
theorem verbot_ab_rechtskraft :
    verbotBesteht true false = true ∧ verbotBesteht false false = false ∧ verbotBesteht true true = false := by
  decide

/-- Befund (Abs 3 Satz 2): Am fünften Jahrestag ist die Überprüfung noch nicht überfällig, am Tag danach schon. Ist der
    Jahrestag ein Samstag (13. 3. 2027), ist der folgende Montag offen, der Dienstag überfällig. -/
theorem pruefung_ueberfaellig :
    pruefungUeberfaellig ⟨2022, 3, 11⟩ ⟨2027, 3, 11⟩ = nein ∧ pruefungUeberfaellig ⟨2022, 3, 11⟩ ⟨2027, 3, 12⟩ = ja ∧
    pruefungUeberfaellig ⟨2022, 3, 13⟩ ⟨2027, 3, 13⟩ = nein ∧ pruefungUeberfaellig ⟨2022, 3, 13⟩ ⟨2027, 3, 15⟩ = offen ∧
    pruefungUeberfaellig ⟨2022, 3, 13⟩ ⟨2027, 3, 16⟩ = ja := by
  decide +kernel

/-- Befund (Abs 3 Satz 3): Fällt die Gefahr nachträglich weg, ist das Verbot aufzuheben; besteht sie fort, nicht; ist sie offen, bleibt es offen. -/
theorem aufhebung_beispiele :
    aufhebungGeboten { voll with taetigkeitZurTatzeit := .nein } = offen ∧
    aufhebungGeboten { voll with gefahr := .nein } = ja ∧ aufhebungGeboten voll = nein ∧ aufhebungGeboten { voll with gefahr := .offen } = offen := by
  decide

/-- Befund (Abs 4): Zuwiderhandeln ist mit sechs Monaten oder 360 Tagessätzen bedroht, nur bei bestehendem Verbot, ausgeübter Tätigkeit und Vorsatz; sonst `none` (nicht: straflos). -/
theorem beispiele_zuwiderhandeln :
    zuwiderhandeln true .ja .ja = .strafbar ⟨6, some 360⟩ ∧
    zuwiderhandeln false .ja .ja = .keinTatbestand ∧
    zuwiderhandeln true .nein .ja = .keinTatbestand ∧
    zuwiderhandeln true .ja .nein = .keinTatbestand ∧
    zuwiderhandeln true .ja .offen = .offen ∧
    zuwiderhandeln true .offen .ja = .offen ∧
    zuwiderhandeln false .offen .offen = .keinTatbestand := by
  decide

/-- Befund (Wortlaut ohne Tätigkeit zur Tatzeit): Die Prüfung nach dem bloßen Wortlaut verlangt weiter Anlasstat, Opfer und Gefahr. -/
theorem wortlaut_pruefung :
    verbotGebotenWortlaut voll = ja ∧
    verbotGebotenWortlaut { voll with opfer := .anderes } = nein ∧
    verbotGebotenWortlaut { voll with anlasstatArt := .andere } = nein ∧
    verbotGebotenWortlaut { voll with gefahr := .nein } = nein ∧
    verbotGebotenWortlaut { voll with gefahr := .offen } = offen := by
  decide

end AustrianLawLean.StGB.Taetigkeitsverbot

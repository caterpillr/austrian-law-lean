import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.IO.Glaeubigerausschuss

/-!
# Auskunft, Vermögensverzeichnis und Haft des Schuldners (§§ 99 bis 101 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 99 (`NOR40236947`), § 100 (`NOR40236948`), § 100a (`NOR40118028`), § 101 (`NOR40236949`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 90 (`NOR40236941`, gerechnet in `IO.Glaeubigerausschuss`), § 273 (`NOR40118062`).

* **§ 99:** Der Schuldner muss „alle zur Geschäftsführung erforderlichen Aufklärungen“ erteilen.
* **§ 100 Abs 1:** Hat er vor der Eröffnung „ein genaues Vermögensverzeichnis nicht überreicht“, hat ihn das Gericht „zu dessen unverzüglicher Vorlage anzuhalten“.
* **§ 100 Abs 3 bis 5:** Eine vorgelegte Bilanz prüft und berichtigt der Verwalter; sonst „kann das Insolvenzgericht dem Insolvenzverwalter auftragen“, eine aufzustellen. Der Schuldner unterschreibt eigenhändig. Ist der Stand durch das Inventar richtiggestellt, unterfertigt er das Verzeichnis vor Gericht, wenn es der Verwalter oder ein Gläubiger beantragt oder das Gericht anordnet.
* **§ 100a Abs 1:** Das Verzeichnis enthält alle Vermögensstücke und Schulden mit Betrag oder Wert, Person, Anschrift, Schuldgrund, Fälligkeit und Sicherheiten, dazu die Einbringlichkeit, den Streit, den Ausfall und Hinweise auf nahe Angehörige.
* **§ 100a Abs 2:** Dazu kommt eine Erklärung über Verfügungen „innerhalb der letzten zwei Jahre vor Stellung des Antrags zugunsten seiner nahen Angehörigen“.
* **§ 101 Abs 1:** Wer Ladungen nicht folgt, kann vorgeführt werden. Haft ist möglich, wenn er die Auskunft „beharrlich und ohne hinreichenden Grund“ verweigert, das Verzeichnis nicht vorlegt oder nicht unterfertigt, oder wenn es „zur Sicherung der Masse oder zur Hintanhaltung von Umtrieben notwendig ist“.
* **§ 101 Abs 2 und 3:** Alle nach der Eröffnung verhängte Haft zusammen „darf sechs Monate nicht übersteigen“. Vorher ist „soweit dies tunlich ist, der Gläubigerausschuß zu vernehmen“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 99 2/5, § 100 0/7, § 101 2/1; VwGH und VfGH zur IO: je 0. Alle Rechtssätze der Justiz sind gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 8/88, OLG Wien 6 R 329/24g, 6 R 331/24a, 6 R 378/23m.

* **OGH 8 Ob 8/88, RS0065409** (zur KO, 1988): Der Schuldner muss »vorhandene Aufzeichnungen und schriftliche Unterlagen« vorlegen; eine darüber hinausgehende Mitwirkungspflicht besteht nicht. **RS0065413:** Unterlagen, die bei Dritten liegen, muss er nicht beschaffen. **RS0065411** (zuletzt 2017): Die Auskunft umfasst auch die Zeit vor der Eröffnung und Umstände, die eine Anfechtung begründen könnten.
* **OGH 7 Ob 537/88, RS0065414** (zur KO, zuletzt 2017): Er muss die Auskünfte »unaufgefordert erteilen«. **RS0065431** (zuletzt 2007): Eine Bilanz muss der Verwalter nur im Auftrag des Gerichts aufstellen.
* **OGH 8 Ob 8/88** (zur KO, 1988): Haft wegen verweigerter Auskunft »kann […] nur erfolgen, wenn diese Pflicht beharrlich und ohne zureichenden Grund nicht erfüllt wird«. Bestreitet der Schuldner, Unterlagen zu haben, genügt eine bloße Vermutung nicht.
* **OGH 9 Ob 63/01g, RS0115539** (zur KO, 2001): § 99 schützt das Verfahren, ist aber keine »Schutznorm zugunsten einzelner Gläubiger«.
* **OLG Wien 6 R 331/24a** (2024), **6 R 329/24g** (2025): Ein Vermögensverzeichnis nach § 47 EO ersetzt das Verzeichnis nach §§ 100, 100a nicht. Kommt der Schuldner trotz ordnungsgemäßer Ladung nicht, ist das Gericht »befugt und verpflichtet«, ihn vorführen zu lassen; beide Entscheidungen betreffen das Verfahren über den Eröffnungsantrag.
* **OLG Wien 6 R 378/23m** (2024): § 99 gibt dem Verwalter Auskunft, einzelnen Gläubigern kein Recht auf Einsicht.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 100a: ‚Zur Verhinderung von Missbrauch ist eine umfangreiche Darstellung des Vermögens geboten.‘

## Befunde

* **Der Schuldner muss von sich aus reden, auch über früher** (`io_auskunft_umfang`), aber keine Papiere von anderen besorgen.
* **Ein Verzeichnis aus der Pfändung reicht nicht** (`io_verzeichnis_vorlage`).
* **Geschenke an die Familie aus den letzten zwei Jahren gehören ins Verzeichnis** (`io_verzeichnis_angehoerige`).
* **Haft ist nur aus den drei Gründen des § 101 möglich, zusammen höchstens sechs Monate** (`io_haft_grund`, `io_haft_dauer`). Wer eine Auskunft nicht geben kann, darf dafür nicht eingesperrt werden.

## Auslegung

* **Sechs Monate Haft in mehreren Teilen** (§ 101 Abs 2): Sechs Monate haben 181 bis 184 Tage. Dazwischen bleibt `offen`, ob die Grenze überschritten ist.
* **Sechs Monate Haft ohne Unterbrechung:** nach dem Kalender gerechnet, bis zum Tag mit derselben Zahl (so § 902 Abs 2 ABGB und § 125 Abs 2 ZPO, auf den § 252 verweist). Ob der Schuldner an diesem Tag noch angehalten werden darf, sagt § 101 nicht; er ist `offen`, wie bei der Haft nach der EO (`EO.Haft360.entlassung361`). Auf den nächsten Werktag verschiebt sich das Ende nicht: § 126 Abs 2 ZPO betrifft Fristen für Handlungen, nicht die Dauer einer Haft.
* **Haft ohne Grund nach § 101:** `ausgeschlossen`, weil ein Eingriff in die Freiheit ein Gesetz braucht.
* **Vorführung im eröffneten Verfahren:** § 101 sagt „kann“. Das Modell sagt nur, dass sie zulässig ist, nicht, dass sie sein muss.
* **Vernehmung des Ausschusses** (§ 101 Abs 3): Ist keiner bestellt, tritt das Gericht an seine Stelle (§ 90); es ist dann niemand zu vernehmen. Ob die Vernehmung „tunlich“ ist, muss das Gericht werten; ist das unklar, bleibt das Ergebnis `offen`.
* **Zwei Jahre vor dem Antrag** (§ 100a Abs 2): Der gleiche Kalendertag zwei Jahre vorher und der Tag des Antrags zählen mit.
* **Unentgeltliche Verfügungen** nach § 29 Z 1 bleiben außer Betracht: Erfüllung einer gesetzlichen Pflicht, gebräuchliche Gelegenheitsgeschenke, angemessene Verfügungen zu gemeinnützigen Zwecken oder aus sittlicher Pflicht oder Anstand. Die Erklärung, ob es Verfügungen gab, ist trotzdem immer beizufügen. Ob das auch die Auseinandersetzung des Vermögens betrifft, ist hier nicht gefragt.

## Zeitlicher Bereich

* § 100a gilt für Verfahren, die ab 1. Juli 2010 eröffnet sind (§ 273 Abs 1); davor antwortet `verfuegungAnzugeben` mit `none`. In §§ 99 bis 101 kennen die Funktionen den Stichtag nicht; die Texte vor 2010 waren im Kern gleich, der Offenbarungseid hieß noch so.

## Nicht modelliert

* Vollzug der Haft (§§ 360 bis 366 EO), Verfahren über den Eröffnungsantrag (§ 70, in `IO.Eroeffnungsantrag`), das Verzeichnis im Schuldenregulierungsverfahren (§ 185), Strafrecht.
* Ob der Schuldner eine Auskunft verweigern darf, weil er sich damit der Strafverfolgung aussetzt. Bei der Haft ist das eine Frage des „hinreichenden Grundes“ und als Wertung einzusetzen. Rechtsprechung dazu ist nicht gefunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 99 bis 101 IO (Auskunft, Vermögensverzeichnis, Bilanz, Vorführung und Haft des Schuldners), OGH 8 Ob 8/88, OLG Wien 6 R 331/24a | `io_auskunft_umfang`, `io_verzeichnis_vorlage`, `io_verzeichnis_unterfertigung`, `io_bilanz_verwalter`, `io_verzeichnis_inhalt`, `io_verzeichnis_angehoerige`, `io_vorfuehrung`, `io_haft_grund`, `io_haft_dauer`, `io_haft_ohne_unterbrechung`, `io_haft_ausschuss`

namespace AustrianLawLean.IO.AuskunftSchuldner

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Auskunft (§ 99) -/

/-- Was der Verwalter vom Schuldner will. -/
inductive Verlangt where
  /-- Eine Auskunft, auch über die Zeit vor der Eröffnung. `erforderlich`: für die Geschäftsführung des Verwalters. -/
  | auskunft (erforderlich : Wertung)
  /-- Unterlagen, die der Schuldner hat. -/
  | eigeneUnterlagen
  /-- Unterlagen, die jemand anderer hat. -/
  | unterlagenDritter
  deriving DecidableEq, Repr

/-- § 99 mit 8 Ob 8/88: Muss der Schuldner das leisten?
    * @key p99/t1 -/
def pflicht : Verlangt → Ausgang
  | .auskunft erforderlich => folgeWenn erforderlich
  | .eigeneUnterlagen => .besteht
  | .unterlagenDritter => .ausgeschlossen

/-- Auskunft und eigene Unterlagen ja, Beschaffung bei Dritten nein. -/
theorem io_auskunft_umfang :
    pflicht (.auskunft .ja) = .besteht ∧ pflicht (.auskunft .nein) = .nichtGeregelt ∧ pflicht (.auskunft .offen) = .offen ∧ pflicht .eigeneUnterlagen = .besteht ∧ pflicht .unterlagenDritter = .ausgeschlossen := by
  decide

/-! ## Vermögensverzeichnis und Bilanz (§§ 100, 100a) -/

/-- Was vor der Eröffnung schon vorgelegt wurde. -/
inductive Vorgelegt where
  /-- Nichts. -/
  | nichts
  /-- Ein Vermögensverzeichnis nach § 47 EO aus einer Exekution. -/
  | nachEO
  /-- Ein Verzeichnis nach § 100a. `genau`: Es ist genau. -/
  | nach100a (genau : Wertung)
  deriving DecidableEq, Repr

/-- § 100 Abs 1: Hat das Gericht den Schuldner zur Vorlage anzuhalten?
    * @key p100/abs1/satz1
    * @nicht-modelliert p100/abs1/satz2: Zahl der Abschriften.
    * @nicht-modelliert p100/abs1/satz3: Anmerkung des RIS (Abs 2 aufgehoben durch BGBl. I Nr. 29/2010), keine Rechtsvorschrift. -/
def vorlageAnordnen : Vorgelegt → Ausgang
  | .nichts | .nachEO => .besteht
  | .nach100a genau => folgeWenn genau.nicht

/-- Nur ein genaues Verzeichnis nach § 100a erspart die Anordnung. -/
theorem io_verzeichnis_vorlage :
    vorlageAnordnen .nichts = .besteht ∧ vorlageAnordnen .nachEO = .besteht ∧ vorlageAnordnen (.nach100a .ja) = .nichtGeregelt ∧ vorlageAnordnen (.nach100a .nein) = .besteht ∧ vorlageAnordnen (.nach100a .offen) = .offen := by
  decide

/-- § 100 Abs 5: Muss der Schuldner das Verzeichnis vor Gericht unterfertigen? `inventarFertig`: Das Inventar hat den Aktivstand richtiggestellt.
    * @key p100/abs5/satz1
    * @nicht-modelliert p100/abs4: Unterschrift und Bereitschaft zur Unterfertigung.
    * @nicht-modelliert p100/abs5/satz2: Ladung zur Tagsatzung.
    * @nicht-modelliert p100/abs6: Wer für eine Verlassenschaft, Gesellschaft oder juristische Person unterfertigt. -/
def unterfertigen (inventarFertig antragVerwalter antragGlaeubiger anordnung : Bool) : Ausgang :=
  if inventarFertig && (antragVerwalter || antragGlaeubiger || anordnung) then .besteht else .nichtGeregelt

/-- Ein einzelner Gläubiger kann es verlangen, aber erst nach dem Inventar. -/
theorem io_verzeichnis_unterfertigung :
    unterfertigen true false true false = .besteht ∧ unterfertigen true true false false = .besteht ∧ unterfertigen true false false true = .besteht ∧ unterfertigen true false false false = .nichtGeregelt ∧ unterfertigen false true true true = .nichtGeregelt := by
  decide

/-- Was der Verwalter mit der Bilanz zu tun hat. -/
inductive Bilanzaufgabe where
  /-- Prüfen und berichtigen. -/
  | pruefen
  /-- Selbst aufstellen. -/
  | aufstellen
  /-- Nichts. -/
  | keine
  deriving DecidableEq, Repr

/-- § 100 Abs 3 mit RS0065431.
    * @key p100/abs3/satz1
    * @key p100/abs3/satz2 -/
def bilanz (vorgelegt auftrag : Bool) : Bilanzaufgabe := if vorgelegt then .pruefen else if auftrag then .aufstellen else .keine

/-- Ohne Bilanz des Schuldners und ohne Auftrag des Gerichts muss der Verwalter keine aufstellen. -/
theorem io_bilanz_verwalter : bilanz true false = .pruefen ∧ bilanz true true = .pruefen ∧ bilanz false true = .aufstellen ∧ bilanz false false = .keine := by
  decide

/-- Ein Posten im Verzeichnis. -/
inductive Posten where
  /-- Eine Sache oder ein Recht. -/
  | vermoegensstueck
  /-- Jemand schuldet dem Schuldner etwas. -/
  | forderung
  /-- Der Schuldner schuldet etwas. `pfand`: Der Gläubiger hat ein Absonderungsrecht. -/
  | verbindlichkeit (pfand : Bool)
  deriving DecidableEq, Repr

/-- Angaben zu einem Posten. -/
inductive Angabe where
  /-- Betrag oder Wert. -/
  | betrag
  /-- Name des anderen Teils. -/
  | person
  /-- Anschrift des anderen Teils. -/
  | anschrift
  /-- Schuldgrund. -/
  | grund
  /-- Fälligkeit. -/
  | faelligkeit
  /-- Bestehende Sicherheiten. -/
  | sicherheiten
  /-- Voraussichtliche Einbringlichkeit. -/
  | einbringlichkeit
  /-- Höhe des mutmaßlichen Ausfalls. -/
  | ausfall
  /-- Dass der Posten streitig ist. -/
  | streit
  /-- Dass der andere Teil naher Angehöriger, Angestellter oder Mitgesellschafter ist. -/
  | naheverhaeltnis
  deriving DecidableEq, Repr

/-- § 100a Abs 1: Welche Angaben braucht dieser Posten? `streitig`, `nahe`: Der Posten ist streitig; der andere Teil steht dem Schuldner nahe.
    * @key p100a/abs1/satz1
    * @key p100a/abs1/satz2
    * @key p100a/abs1/satz3
    * @key p100a/abs1/satz4
    * @key p100a/abs1/satz5
    * @key p100a/abs1/satz6
    * @key p100a/abs1/satz7 -/
def angaben (p : Posten) (streitig nahe : Bool) : List Angabe :=
  let gemeinsam := [.betrag, .person, .anschrift, .grund, .faelligkeit, .sicherheiten] ++ (if streitig then [.streit] else []) ++ (if nahe then [.naheverhaeltnis] else [])
  match p with
  | .vermoegensstueck => [.betrag]
  | .forderung => gemeinsam ++ [.einbringlichkeit]
  | .verbindlichkeit pfand => gemeinsam ++ (if pfand then [.ausfall] else [])

/-- Bei Schulden der Ausfall des Pfandgläubigers, bei Forderungen die Einbringlichkeit. -/
theorem io_verzeichnis_inhalt :
    angaben .vermoegensstueck false false = [.betrag] ∧ angaben .forderung false false = [.betrag, .person, .anschrift, .grund, .faelligkeit, .sicherheiten, .einbringlichkeit] ∧ angaben (.verbindlichkeit false) true false = [.betrag, .person, .anschrift, .grund, .faelligkeit, .sicherheiten, .streit] ∧
    angaben (.verbindlichkeit true) false true = [.betrag, .person, .anschrift, .grund, .faelligkeit, .sicherheiten, .naheverhaeltnis, .ausfall] := by
  decide

/-- § 100a Abs 2: Muss der Schuldner diese Verfügung zugunsten naher Angehöriger oder diese Auseinandersetzung mit ihnen angeben? Die Erklärung, ob es so etwas gab, gehört immer ins Verzeichnis. `ausgenommen`: eine unentgeltliche Verfügung, die nach § 29 Z 1 nicht anfechtbar ist. `none`: Das Verfahren wurde vor dem 1. Juli 2010 eröffnet.
    * @key p100a/abs2/satz1
    * @key p100a/abs2/satz2 -/
def verfuegungAnzugeben (eroeffnung antrag verfuegung : Datum) (nahe ausgenommen : Bool) : Option Ausgang :=
  if Datum.lt eroeffnung ⟨2010, 7, 1⟩ then none
  else if nahe && !ausgenommen && Datum.le (monateZurueck antrag 24) verfuegung && Datum.le verfuegung antrag then some .besteht else some .nichtGeregelt

/-- Antrag am 1. März 2027: Schenkungen an Angehörige ab 1. März 2025 sind anzugeben. -/
theorem io_verzeichnis_angehoerige :
    let e := verfuegungAnzugeben ⟨2027, 3, 20⟩ ⟨2027, 3, 1⟩
    e ⟨2025, 3, 1⟩ true false = some .besteht ∧ e ⟨2025, 2, 28⟩ true false = some .nichtGeregelt ∧ e ⟨2027, 3, 1⟩ true false = some .besteht ∧ e ⟨2027, 3, 2⟩ true false = some .nichtGeregelt ∧ e ⟨2026, 5, 1⟩ false false = some .nichtGeregelt ∧ e ⟨2026, 5, 1⟩ true true = some .nichtGeregelt ∧
    verfuegungAnzugeben ⟨2010, 6, 30⟩ ⟨2010, 6, 1⟩ ⟨2010, 1, 1⟩ true false = none ∧ verfuegungAnzugeben ⟨2010, 7, 1⟩ ⟨2010, 6, 1⟩ ⟨2010, 1, 1⟩ true false = some .besteht := by
  decide

/-! ## Vorführung und Haft (§ 101) -/

/-- § 101 Abs 1 Satz 1: Ist die zwangsweise Vorführung zulässig?
    * @key p101/abs1/satz1 -/
def vorfuehrung (ordnungsgemaessGeladen erschienen : Bool) : Ausgang := if ordnungsgemaessGeladen && !erschienen then .besteht else .nichtGeregelt

/-- Nur wer geladen war und nicht kam. -/
theorem io_vorfuehrung : vorfuehrung true false = .besteht ∧ vorfuehrung true true = .nichtGeregelt ∧ vorfuehrung false false = .nichtGeregelt := by
  decide

/-- Umstände für die Haft. Keine Voreinstellung. -/
structure Haftlage where
  /-- Der Schuldner erfüllt die Pflicht nach § 99 nicht. -/
  auskunftVerweigert : Wertung
  /-- Er tut das beharrlich. -/
  beharrlich : Wertung
  /-- Er hat dafür einen hinreichenden Grund. -/
  grund : Wertung
  /-- Er legt das Verzeichnis trotz Auftrags nicht vor oder unterfertigt es nicht vor Gericht. -/
  verzeichnisVerweigert : Wertung
  /-- Haft ist notwendig, um die Masse zu sichern oder schädliche Umtriebe zu verhindern. -/
  sicherungNotwendig : Wertung
  deriving DecidableEq, Repr

/-- § 101 Abs 1 Satz 2: Darf das Gericht den Schuldner in Haft nehmen?
    * @key p101/abs1/satz2 -/
def haft (h : Haftlage) : Ausgang :=
  match (h.auskunftVerweigert.und (h.beharrlich.und h.grund.nicht)).oder (h.verzeichnisVerweigert.oder h.sicherungNotwendig) with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Jeder der drei Gründe genügt. Bei der Auskunft muss die Weigerung beharrlich und grundlos sein; steht das nicht fest, ist es offen. -/
theorem io_haft_grund :
    haft ⟨.ja, .ja, .nein, .nein, .nein⟩ = .besteht ∧ haft ⟨.ja, .nein, .nein, .nein, .nein⟩ = .ausgeschlossen ∧ haft ⟨.ja, .ja, .ja, .nein, .nein⟩ = .ausgeschlossen ∧ haft ⟨.ja, .ja, .offen, .nein, .nein⟩ = .offen ∧ haft ⟨.nein, .ja, .nein, .nein, .nein⟩ = .ausgeschlossen ∧ haft ⟨.nein, .nein, .nein, .ja, .nein⟩ = .besteht ∧ haft ⟨.nein, .nein, .nein, .nein, .ja⟩ = .besteht ∧ haft ⟨.nein, .nein, .nein, .nein, .nein⟩ = .ausgeschlossen := by
  decide

/-- § 101 Abs 2 Satz 2: Ist die Höchstdauer eingehalten, wenn die Haft unterbrochen war? `tage`: Dauer jeder „nach der Eröffnung des Insolvenzverfahrens verhängten Haft“, in Tagen; eine früher verhängte Haft zählt nicht. Für eine Haft ohne Unterbrechung ist `haftAmTag` genauer.
    * @key p101/abs2/satz2
    * @nicht-modelliert p101/abs2/satz1: Vollzug nach §§ 360 bis 366 EO.
    * @nicht-modelliert p101/abs2/satz3: Kosten der Haft als Kosten des Verfahrens. -/
def hoechstdauerEingehalten (tage : List Nat) : Wertung := if tage.sum ≤ 181 then .ja else if tage.sum ≤ 184 then .offen else .nein

/-- Mehrere Zeiten werden zusammengezählt. -/
theorem io_haft_dauer :
    hoechstdauerEingehalten [90, 91] = .ja ∧ hoechstdauerEingehalten [90, 92] = .offen ∧ hoechstdauerEingehalten [184] = .offen ∧ hoechstdauerEingehalten [100, 85] = .nein ∧ hoechstdauerEingehalten [] = .ja := by
  decide

/-- § 101 Abs 2 Satz 2: Darf eine Haft, die nach der Eröffnung verhängt wurde und seit `beginn` ohne Unterbrechung dauert, an diesem Tag noch andauern? Es gibt keine andere nach der Eröffnung verhängte Haft. `none`: Der Tag liegt vor dem Beginn.
    * @key p101/abs2/satz2 -/
def haftAmTag (beginn tag : Datum) : Option Wertung :=
  let ende := beginn.plusMonate 6
  if Datum.lt tag beginn then none else if Datum.lt tag ende then some .ja else if tag = ende then some .offen else some .nein

/-- Haft ab 10. März 2027: bis 9. September zulässig, am 10. offen, danach nicht mehr. Beginnt sie am 31. August, ist es der letzte Februartag. -/
theorem io_haft_ohne_unterbrechung :
    let h := haftAmTag ⟨2027, 3, 10⟩
    h ⟨2027, 3, 9⟩ = none ∧ h ⟨2027, 3, 10⟩ = some .ja ∧ h ⟨2027, 9, 9⟩ = some .ja ∧ h ⟨2027, 9, 10⟩ = some .offen ∧ h ⟨2027, 9, 11⟩ = some .nein ∧ haftAmTag ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = some .offen ∧ haftAmTag ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ = some .nein := by
  decide

/-- § 101 Abs 3 mit § 90: Ist das Verfahren vor der Haft richtig? `vernommen`: Der Gläubigerausschuss wurde vernommen; `none`: Es ist keiner bestellt. `tunlich`: Die Vernehmung war möglich und zumutbar, etwa weil die Zeit reichte.
    * @key p101/abs3 -/
def ausschussVernommen (vernommen : Option Bool) (tunlich : Wertung) : Wertung := if ausschussOderGericht vernommen true then .ja else tunlich.nicht

/-- Eilt es oder gibt es keinen Ausschuss, geht es ohne ihn. Ist unklar, ob die Vernehmung tunlich war, ist es offen. -/
theorem io_haft_ausschuss :
    ausschussVernommen (some true) .ja = .ja ∧ ausschussVernommen (some false) .ja = .nein ∧ ausschussVernommen (some false) .nein = .ja ∧ ausschussVernommen (some false) .offen = .offen ∧ ausschussVernommen none .ja = .ja := by
  decide

end AustrianLawLean.IO.AuskunftSchuldner

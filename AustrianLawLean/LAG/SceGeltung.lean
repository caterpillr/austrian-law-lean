import AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254
import AustrianLawLean.ArbVG.EuropaGruppe176
import AustrianLawLean.ArbVG.SeGeltung208
import AustrianLawLean.ArbVG.SeSitze215
import AustrianLawLean.ArbVG.SeEntsendung217

/-!
# Landarbeitsgesetz 2021: Europäische Genossenschaft, Geltung, Begriffe und besonderes Verhandlungsgremium (§§ 370 bis 381 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 370 (`NOR40232989`), § 371 (`NOR40232990`), § 372 (`NOR40232991`), § 373 (`NOR40232992`), § 374 (`NOR40232993`), § 375 (`NOR40232994`), § 376 (`NOR40232995`), § 377 (`NOR40232996`), § 378 (`NOR40232997`), § 379 (`NOR40232998`), § 380 (`NOR40232999`), § 381 (`NOR40233000`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Funktionen ohne Datum gelten für Sachverhalte ab diesem Tag.

Zitate:
* **§ 372 Abs 2:** „Unter Tochtergesellschaft einer beteiligten juristischen Person oder einer Europäischen Genossenschaft im Sinne des Abschnitts 24 ist ein Unternehmen zu verstehen, auf das die betreffende juristische Person oder die betreffende Europäische Genossenschaft einen beherrschenden Einfluss ausübt.“
* **§ 377 Abs 4:** „Für die Ermittlung der Zahl der beschäftigten Arbeitnehmerinnen und Arbeitnehmer ist der Zeitpunkt der Aufforderung gemäß Abs. 1 maßgebend.“
* **§ 380 Abs 1 Satz 2:** „Besteht kein Betriebsausschuss, so nimmt diese Aufgabe der Betriebsrat wahr.“

## Rechtsprechung

RIS Justiz, abgerufen am 2027-01-01: keine Rechtssätze zu „LAG 2021 §N“ (Stichproben §§ 416, 423, 424); Volltextsuche ‚Europäische Genossenschaft UND Arbeitnehmer*‘ ohne Treffer. VwGH und VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

§§ 370 bis 381 folgen den §§ 254 bis 257, 210 bis 219 und 176 ArbVG; dort wird gerechnet. Abweichend (eigene Funktion):

* § 377 Abs 2 nennt Verschmelzung und Umwandlung selbst (§ 257 Abs 2 ArbVG verweist dafür auf § 215 Abs 2).
* § 380 hat keine Konzernvertretung (§ 218 Abs 3 ArbVG) und keine Entsendung durch die Interessenvertretung ohne Betriebsrat (§ 218 Abs 3a ArbVG).

## Nicht modelliert

* `@nicht-modelliert 20011524/p373/t1: Pflicht, ein Verhandlungsgremium einzusetzen und einen SCE-Betriebsrat oder ein anderes Verfahren zu schaffen; die Einzelheiten stehen in den folgenden Paragrafen`
* `@nicht-modelliert 20011524/p374/abs3/satz1: Begriffsbestimmung der Anhörung; die Anforderung daran steht in Satz 2`
* `@nicht-modelliert 20011524/p375/t1/satz1: Pflicht der Leitungsorgane; die Strafe dafür ist in LAG.Behoerden gerechnet`
* `@nicht-modelliert 20011524/p375/z1: Voraussetzungen und Mittel für das Verhandlungsgremium, ohne eigenes Tatbestandsmerkmal`
* `@nicht-modelliert 20011524/p375/z2: Voraussetzungen und Mittel für den SCE-Betriebsrat oder das Verfahren, ohne eigenes Tatbestandsmerkmal`
* `@nicht-modelliert 20011524/p375/s1: Fortsetzung von Satz 1`
* `@nicht-modelliert 20011524/p376/t1/satz1: Gebot der Zusammenarbeit, ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p376/z1: Anknüpfung an die beteiligten juristischen Personen`
* `@nicht-modelliert 20011524/p376/z2: Anknüpfung an die Europäische Genossenschaft`
* `@nicht-modelliert 20011524/p376/s1: Fortsetzung von Satz 1`
* `@nicht-modelliert 20011524/p377/abs1: Form und Adressaten der Aufforderung; Termin und Angaben sind in Abs 2 und 3 gerechnet`
* `@nicht-modelliert 20011524/p377/abs4: Stichtag der Arbeitnehmerzahl; die Zahlen sind Eingaben zu diesem Tag`
* `@nicht-modelliert 20011524/p377/abs5: Verständigung der Berufsvereinigung, ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p379/abs2/satz2: Bedachtnahme, dass alle Beschäftigten vertreten sind`
* `@nicht-modelliert 20011524/p379/abs3: Soll-Bedachtnahme auf jede beteiligte juristische Person`
* `@nicht-modelliert 20011524/p379/abs5: Soll-Bedachtnahme auf die Gruppen`
* `@nicht-modelliert 20011524/p380/abs3: Bekanntgabe ‚unverzüglich‘, ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p381/abs1: Einladungspflicht ‚unverzüglich‘; die Strafe dafür ist in LAG.Behoerden gerechnet`
* `@nicht-modelliert 20011524/p381/abs2/satz2: Geschäftsordnung, ohne Vorgabe`
* `@nicht-modelliert 20011524/p381/abs3: Unterrichtung ‚unverzüglich‘, ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p381/abs4: Pflicht zur Einberufung ‚unverzüglich‘; die Strafe dafür ist in LAG.Behoerden gerechnet`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 370 bis 381 LAG (Europäische Genossenschaft: Geltung, Begriffe, Verhandlungsgremium, Entsendung) | `lag_sce_geltung`, `lag_sce_sitze`, `lag_sce_entsendeorgan`

namespace AustrianLawLean.LAG.SceGeltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254 (Sce Geltung arbvgMbSceGeltung254 arbvgMbSceBeteiligte255 arbvgMbSceBetroffen255 arbvgMbSceForm)
open AustrianLawLean.ArbVG.SeSitze215 (Staatenzahlen Kandidat Angabe seFehlendeAngaben seMitbestimmungsangabeVollstaendig seSitze seSitzeJeStaat
  seZusatzSitze seZusatzDeckel seZusatzKandidaten)
open AustrianLawLean.ArbVG.SeEntsendung217 (Vertretungslage Zustaendig seOrganBetrieb seOrganUnternehmen)
open AustrianLawLean.ArbVG.SeGeltung208 (SeRegel Regelgeltung seRegelGilt Beteiligungsform Einflussart)
open AustrianLawLean.ArbVG.EuropaGruppe176 (Beteiligung Bewerber arbvgBeherrscht arbvgVorrang arbvgAnwendbaresRecht arbvgInlandsregelVerdraengt)

/-- § 430 Abs 1 LAG: Das Gesetz gilt seit diesem Tag. -/
def lag_sceAb : Datum := ⟨2021, 7, 1⟩

/-! ## Geltungsbereich (§§ 370, 371) -/

/-- § 370: Gelten die Bestimmungen des Abschnitts 24 für die Genossenschaft? Gleich § 254 ArbVG, ab dem 1. Juli 2021. `abschnitt23`: das Unternehmen fällt unter den Abschnitt 23.
    @key 20011524/p370/abs1/satz1, 20011524/p370/abs1/z1, 20011524/p370/abs1/z2, 20011524/p370/abs1/z3, 20011524/p370/abs1/s1
    @key 20011524/p370/abs2/satz1, 20011524/p370/abs2/z1, 20011524/p370/abs2/z2, 20011524/p370/abs2/s1
    @key 20011524/p370/abs3/satz1, 20011524/p370/abs3/z1, 20011524/p370/abs3/z2, 20011524/p370/abs3/s1/satz1
    @nicht-modelliert 20011524/p370/abs3/s1/satz2: Begriffsersetzung ohne eigene Rechtsfolge -/
def lag_sceGeltung (s : Sce) (stichtag : Datum) (abschnitt23 sitzInland eingetragen : Bool) (jeStaat antrag : List Nat) : Geltung :=
  if Datum.lt stichtag lag_sceAb then .nichtInKraft
  else arbvgMbSceGeltung254 s stichtag abschnitt23 sitzInland eingetragen jeStaat antrag

/-- § 371: Gilt die Regelung auch bei Sitz im Ausland? Die Liste ist die des § 209 ArbVG.
    @key 20011524/p371/t1 -/
def lag_sceRegelGilt (sitzInland : Bool) (r : SeRegel) : Regelgeltung := seRegelGilt sitzInland r

/-! ## Begriffe (§§ 372 bis 374) -/

/-- § 370 Abs 4 und § 372 Abs 1: Zahl der beteiligten juristischen Personen (natürliche Gründer zählen gleich).
    @key 20011524/p370/abs4, 20011524/p372/abs1/satz1, 20011524/p372/abs1/satz2, 20011524/p372/abs1/z1, 20011524/p372/abs1/z2, 20011524/p372/abs1/z3 -/
def lag_sceBeteiligte (s : Sce) : Nat := arbvgMbSceBeteiligte255 s

/-- § 372 Abs 2, 11 und 12: Betroffene Tochtergesellschaft oder betroffener Betrieb.
    @key 20011524/p372/abs2, 20011524/p372/abs11, 20011524/p372/abs12 -/
def lag_sceBetroffen (vonBeteiligter : Wertung) (wirdTeilDerSce : Bool) : Wertung := arbvgMbSceBetroffen255 vonBeteiligter wirdTeilDerSce

/-- § 372 Abs 3 bis 8: Beherrschender Einfluss; Vermutung (Bestellrecht, Stimmen- oder Kapitalmehrheit samt Zurechnung), Gegenbeweis, sonstige Gründe, Ausnahmen für
    Institute und Abwicklung. Gleich § 176 Abs 2, 3, 5 bis 7 ArbVG.
    @key 20011524/p372/abs3, 20011524/p372/abs4/satz1, 20011524/p372/abs4/z1, 20011524/p372/abs4/z2, 20011524/p372/abs4/z3, 20011524/p372/abs6, 20011524/p372/abs7, 20011524/p372/abs8 -/
def lag_sceBeherrscht (b : Beteiligung) (widerlegt sonst : Wertung) (nurInstitutsanteile nurAbwicklung : Bool) : Wertung :=
  arbvgBeherrscht b widerlegt sonst nurInstitutsanteile nurAbwicklung

/-- § 372 Abs 5: Welches von zwei Unternehmen geht vor (Bestellrecht vor Stimmen vor Kapital)? `none`: nicht entschieden.
    @key 20011524/p372/abs5/satz1, 20011524/p372/abs5/satz2 -/
def lag_sceVorrang (a b : Bewerber) : Option Bool := arbvgVorrang a b

/-- § 372 Abs 9: Das Recht welches Staates entscheidet?
    @key 20011524/p372/abs9/satz1, 20011524/p372/abs9/satz2 -/
def lag_sceAnwendbaresRecht (sitz vertreter : Option String) (meisteArbeitnehmer : String) : String :=
  arbvgAnwendbaresRecht sitz vertreter meisteArbeitnehmer

/-- § 372 Abs 10: Sind Abs 3 und 4 verdrängt, weil ein ausländisches Recht das Unternehmen als herrschend behandelt?
    @key 20011524/p372/abs10 -/
def lag_sceInlandsregelVerdraengt (auslaendischHerrschend vorrangig bewiesen : Bool) : Bool :=
  arbvgInlandsregelVerdraengt auslaendischHerrschend vorrangig bewiesen

/-- § 374 Abs 1: Ist die Form in jedem Fall vom Beteiligungsrecht umfasst? Bei der Mitbestimmung nach Maßgabe des Abschnitts (`offen`).
    @key 20011524/p374/abs1/satz1, 20011524/p374/abs1/satz2 -/
def lag_sceBeteiligungUmfasst (f : Beteiligungsform) : Wertung := AustrianLawLean.ArbVG.SeGeltung208.seBeteiligungUmfasst f

/-- § 374 Abs 2 Satz 1: Gegenstand der Unterrichtung.
    @key 20011524/p374/abs2/satz1 -/
def lag_sceUnterrichtungGegenstand (betrifftSce anderswo uebersteigtBefugnisse : Bool) : Bool :=
  AustrianLawLean.ArbVG.SeGeltung208.seUnterrichtungGegenstand betrifftSce anderswo uebersteigtBefugnisse

/-- § 374 Abs 2 Satz 2 und Abs 3 Satz 2: Zeitpunkt, Form und Inhalt müssen Prüfung oder Stellungnahme ermöglichen.
    @key 20011524/p374/abs2/satz2, 20011524/p374/abs3/satz2 -/
def lag_sceOrdnungsgemaess (zeitpunkt form inhalt : Wertung) : Wertung := AustrianLawLean.ArbVG.SeGeltung208.seOrdnungsgemaess zeitpunkt form inhalt

/-- § 374 Abs 4: Ist die Einflussart Mitbestimmung?
    @key 20011524/p374/abs4 -/
def lag_sceIstMitbestimmung (e : Einflussart) : Bool := AustrianLawLean.ArbVG.SeGeltung208.seIstMitbestimmung e

/-! ## Aufforderung (§ 377) -/

/-- Wann zur Errichtung des Verhandlungsgremiums aufzufordern ist. -/
inductive Aufforderung where
  /-- Mindestens vier Wochen vor Unterzeichnung der Satzung: spätestens an diesem Tag. -/
  | spaetestens (tag : Nat)
  /-- Unmittelbar nach Offenlegung des Verschmelzungsplans. -/
  | nachOffenlegung
  /-- Unmittelbar nach Vereinbarung des Umwandlungsplans. -/
  | nachVereinbarungPlan
  /-- Unmittelbar nach Antrag oder Erreichen der 50 Arbeitnehmerinnen und Arbeitnehmer. -/
  | nachSchwelle
  /-- Der Termin oder das Ereignis läge vor dem 1. Juli 2021. -/
  | nichtInKraft
  deriving DecidableEq, Repr

/-- § 377 Abs 2 Z 1 bis 4: Bei Neugründung (auch § 370 Abs 2) mindestens vier Wochen vor Unterzeichnung der Satzung, ohne Verschiebung. `abs2Fall`: Es liegt ein Fall des § 370 Abs 2 vor.
    `ereignis`: Tag der Unterzeichnung; bei Z 2 und 3 der Offenlegung bzw. Vereinbarung des Plans, bei Z 4 des Antrags oder der erreichten Schwelle.
    @key 20011524/p377/abs2/satz1, 20011524/p377/abs2/z1, 20011524/p377/abs2/z2, 20011524/p377/abs2/z3, 20011524/p377/abs2/z4, 20011524/p377/abs2/s1 -/
def lag_sceAufforderung (s : Sce) (abs2Fall : Bool) (ereignis : Datum) : Aufforderung :=
  let vierWochen : Aufforderung := if ereignis.toTag < lag_sceAb.toTag + 28 then .nichtInKraft else .spaetestens (ereignis.toTag - 28)
  if Datum.lt ereignis lag_sceAb then .nichtInKraft else match s with
  | .neugruendung _ _ _ => vierWochen
  | .natuerliche _ _ => if abs2Fall then vierWochen else .nachSchwelle
  | .verschmelzung _ _ _ => .nachOffenlegung
  | .umwandlung _ _ => .nachVereinbarungPlan

/-- § 377 Abs 3 Z 1 bis 4 und Z 6: Welche der sechs Angaben fehlen?
    @key 20011524/p377/abs3/satz1, 20011524/p377/abs3/z1, 20011524/p377/abs3/z2, 20011524/p377/abs3/z3, 20011524/p377/abs3/z4, 20011524/p377/abs3/z6 -/
def lag_sceFehlendeAngaben (vorhanden : List Angabe) : List Angabe := seFehlendeAngaben vorhanden

/-- § 377 Abs 3 Z 5: Zahl der von der Mitbestimmung Erfassten; sind nicht alle erfasst, auch das Verhältnis.
    @key 20011524/p377/abs3/z5/satz1, 20011524/p377/abs3/z5/satz2 -/
def lag_sceMitbestimmungsangabe (zahlGenannt alleErfasst verhaeltnisGenannt : Bool) : Bool :=
  seMitbestimmungsangabeVollstaendig zahlGenannt alleErfasst verhaeltnisGenannt

/-! ## Zusammensetzung (§ 378) -/

/-- § 378 Abs 1: Sitze eines Staates: je angefangene 10 % der Gesamtzahl eines. `none`: unmögliche Zahlen.
    @key 20011524/p378/abs1 -/
def lag_sceSitze (imStaat gesamt : Nat) : Option Nat := seSitze imStaat gesamt

/-- § 378 Abs 2 bis 4: Zusätzliche Sitze, nur bei der Verschmelzung; höchstens 20 % der Mitglieder nach Abs 1, bei mehr Bewerbern nach Beschäftigtenzahl. `mitglieder`: Zahl nach Abs 1.
    `none`: nicht entschieden. Bei anderer Gründung keine zusätzlichen Sitze.
    @key 20011524/p378/abs2, 20011524/p378/abs3, 20011524/p378/abs4/satz1, 20011524/p378/abs4/satz2 -/
def lag_sceZusatzSitze (s : Sce) (mitglieder : Nat) (kandidaten : List Kandidat) : Option (List (String × String)) :=
  match arbvgMbSceForm s with
  | .verschmelzung => seZusatzSitze (seZusatzDeckel mitglieder) (seZusatzKandidaten .verschmelzung kandidaten)
  | _ => some []

/-- § 378 Abs 5 Satz 1: Muss neu zusammengesetzt werden? Ja, wenn sich die Sitze je Staat oder die zusätzlichen Sitze ändern.
    @key 20011524/p378/abs5/satz1
    @nicht-modelliert 20011524/p378/abs5/satz2: Informationspflicht ‚unverzüglich‘; die Strafe dafür ist in LAG.Behoerden gerechnet -/
def lag_sceNeuZusammenzusetzen (s : Sce) (bisher neu : AustrianLawLean.ArbVG.SeSitze215.Gremiumslage) : Wertung :=
  AustrianLawLean.ArbVG.SeSitze215.seNeuZusammenzusetzen (AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244.arbvgMbForm227 (arbvgMbSceForm s)) bisher neu

/-! ## Entsendung (§§ 379 bis 381) -/

/-- § 379 Abs 1: Betriebsratsmitglied oder statt dessen Funktionärin oder Arbeitnehmer der Berufsvereinigung.
    @key 20011524/p379/abs1/satz1, 20011524/p379/abs1/satz2 -/
def lag_sceKandidat (betriebsratsmitglied berufsvereinigung : Bool) : Bool :=
  AustrianLawLean.ArbVG.SeEntsendung217.seKandidatGremium betriebsratsmitglied berufsvereinigung

/-- § 379 Abs 2 Satz 1: Bei mehreren österreichischen Mitgliedern ist auch über die vertretenen Beschäftigten zu beschließen.
    @key 20011524/p379/abs2/satz1 -/
def lag_sceVertretungsbeschlussNoetig (oesterreichischeSitze : Nat) : Bool :=
  AustrianLawLean.ArbVG.SeEntsendung217.seVertretungsbeschlussNoetig oesterreichischeSitze

/-- § 379 Abs 4: Beschluss mit mindestens der Hälfte der Mitglieder anwesend und Zustimmung jener, die mehr als die Hälfte der Beschäftigten vertreten. `none`: unmögliche Zahlen.
    @key 20011524/p379/abs4/satz1, 20011524/p379/abs4/satz2, 20011524/p379/abs4/satz3 -/
def lag_sceEntsendungsbeschluss (mitglieder anwesend vertretenDafuer arbeitnehmer : Nat) : Option Bool :=
  AustrianLawLean.ArbVG.SeEntsendung217.seEntsendungsbeschluss mitglieder anwesend vertretenDafuer arbeitnehmer

/-- § 380: Welches Organ entsendet? `unternehmen`: auf Ebene eines Unternehmens (Abs 2), sonst eines Betriebs (Abs 1). Ohne jeden Betriebsrat sagt das LAG nichts (`offen`); für Konzerne hat es keine Regel.
    @key 20011524/p380/abs1/satz1, 20011524/p380/abs1/satz2, 20011524/p380/abs1/satz3, 20011524/p380/abs2/satz1, 20011524/p380/abs2/satz2, 20011524/p380/abs2/satz3 -/
def lag_sceEntsendeorgan (l : Vertretungslage) (unternehmen : Bool) : Zustaendig :=
  if !l.irgendeinBetriebsrat then .offen else if unternehmen then seOrganUnternehmen l else seOrganBetrieb l

/-- § 380 Abs 2 Satz 4: Zahl der Mitglieder der Versammlung, wenn Vorsitzende und Stellvertreter nicht vertretener Betriebsräte mit eingeladen werden.
    @key 20011524/p380/abs2/satz4 -/
def lag_sceVersammlungsMitglieder (zentralbetriebsraete nichtVertretene : Nat) : Nat :=
  AustrianLawLean.ArbVG.SeEntsendung217.seVersammlungsMitglieder zentralbetriebsraete nichtVertretene

/-- § 381 Abs 2 Satz 1: Genau eine Vorsitzende oder ein Vorsitzender und mindestens eine Stellvertretung.
    @key 20011524/p381/abs2/satz1 -/
def lag_sceVorsitzGewaehlt (vorsitzende stellvertreter : Nat) : Bool :=
  AustrianLawLean.ArbVG.SeEntsendung217.seVorsitzGewaehlt vorsitzende stellvertreter

/-! ## Sätze -/

/-- Zwei juristische Personen aus zwei Rechtsordnungen genügen; vor dem 1. Juli 2021 gab es den Abschnitt nicht. -/
theorem lag_sce_geltung :
    lag_sceGeltung (.neugruendung 2 2 0) ⟨2027, 1, 1⟩ true true true [1] [0] = .gilt ∧
    lag_sceGeltung (.neugruendung 2 2 0) ⟨2021, 7, 1⟩ true true true [1] [0] = .gilt ∧
    lag_sceGeltung (.neugruendung 2 2 0) ⟨2021, 6, 30⟩ true true true [1] [0] = .nichtInKraft ∧
    lag_sceGeltung (.neugruendung 2 2 0) ⟨2027, 1, 1⟩ false true true [1] [0] = .nichtErfasst := by decide +kernel

/-- Bei natürlichen Gründern zählen 50 Beschäftigte in zwei Staaten; 49 genügen ohne Antrag noch nicht. -/
theorem lag_sce_geltung_fuenfzig :
    lag_sceGeltung (.natuerliche 0 5) ⟨2027, 1, 1⟩ true true false [49, 1] [0, 0] = .gilt ∧
    lag_sceGeltung (.natuerliche 0 5) ⟨2027, 1, 1⟩ true true false [48, 1] [0, 0] = .nochNicht := by decide +kernel

/-- Die Entsendung gilt auch bei Sitz im Ausland, anderes nur bei Sitz im Inland. -/
theorem lag_sce_auslandssitz :
    lag_sceRegelGilt false .entsendungGremium = .gilt ∧ lag_sceRegelGilt false .sonstige = .nichtAngeordnet ∧
    lag_sceRegelGilt true .sonstige = .gilt := by decide

/-- Zehn Prozent: 10 von 100 geben einen Sitz, 11 zwei. -/
theorem lag_sce_sitze :
    lag_sceSitze 10 100 = some 1 ∧ lag_sceSitze 11 100 = some 2 ∧ lag_sceSitze 100 100 = some 10 ∧ lag_sceSitze 1 0 = none := by decide

/-- Aufforderung: Bei Unterzeichnung am 29. Jänner 2027 spätestens am 1. Jänner. -/
theorem lag_sce_aufforderung :
    lag_sceAufforderung (.neugruendung 2 2 0) false ⟨2027, 1, 29⟩ = .spaetestens (Datum.toTag ⟨2027, 1, 1⟩) ∧
    lag_sceAufforderung (.neugruendung 2 2 0) false ⟨2021, 6, 30⟩ = .nichtInKraft ∧
    lag_sceAufforderung (.neugruendung 2 2 0) false ⟨2021, 7, 28⟩ = .nichtInKraft ∧
    lag_sceAufforderung (.neugruendung 2 2 0) false ⟨2021, 7, 29⟩ = .spaetestens (Datum.toTag ⟨2021, 7, 1⟩) ∧
    lag_sceAufforderung (.natuerliche 0 5) false ⟨2021, 6, 30⟩ = .nichtInKraft ∧ lag_sceAufforderung (.natuerliche 0 5) false ⟨2021, 7, 1⟩ = .nachSchwelle ∧
    lag_sceAufforderung (.natuerliche 0 5) true ⟨2027, 1, 29⟩ = .spaetestens (Datum.toTag ⟨2027, 1, 1⟩) ∧
    lag_sceAufforderung (.natuerliche 0 5) false ⟨2027, 1, 29⟩ = .nachSchwelle ∧
    lag_sceAufforderung (.verschmelzung 2 2 true) false ⟨2027, 1, 29⟩ = .nachOffenlegung ∧
    lag_sceAufforderung (.umwandlung true ⟨2020, 1, 1⟩) false ⟨2027, 1, 29⟩ = .nachVereinbarungPlan := by decide +kernel

/-- Ohne jeden Betriebsrat ist die Entsendung offen; mit Zentralbetriebsrat benennt dieser. -/
theorem lag_sce_entsendeorgan :
    lag_sceEntsendeorgan ⟨false, false, false, false, 0, false⟩ false = .offen ∧
    lag_sceEntsendeorgan ⟨true, false, false, false, 0, false⟩ false = .organ .betriebsrat ∧
    lag_sceEntsendeorgan ⟨true, true, false, false, 0, false⟩ false = .organ .betriebsausschuss ∧
    lag_sceEntsendeorgan ⟨true, false, false, false, 1, false⟩ true = .organ .zentralbetriebsrat ∧
    lag_sceEntsendeorgan ⟨true, false, false, false, 1, false⟩ false = .organ .betriebsrat := by decide

/-- Nur bei der Verschmelzung gibt es zusätzliche Sitze; für die Neugründung keine. -/
theorem lag_sce_zusatzsitze :
    lag_sceZusatzSitze (.neugruendung 2 2 0) 10 [⟨"A", "AT", 5, true, false⟩] = some [] ∧
    lag_sceZusatzSitze (.verschmelzung 2 2 true) 10 [⟨"A", "AT", 5, true, false⟩] = some [("A", "AT")] := by decide +kernel

/-- Geltung: die Eintragung zählt beim Antrag der Belegschaft; vor dem 1. Juli 2021 nicht in Kraft. -/
theorem lag_sce_geltung_eingetragen :
    lag_sceGeltung (.natuerliche 1 5) ⟨2026, 1, 1⟩ true true true [30, 3] [10, 1] = .gilt ∧
    lag_sceGeltung (.natuerliche 1 5) ⟨2026, 1, 1⟩ true true false [30, 3] [10, 1] = .nochNicht ∧
    lag_sceGeltung (.natuerliche 1 5) ⟨2021, 6, 30⟩ true true true [30, 3] [10, 1] = .nichtInKraft := by decide

/-- Übernommene Regeln der §§ 372, 374: Herrschaft, Vorrang, Verdrängung, Unterrichtung, Ordnungsgemäßheit. -/
theorem lag_sce_begriffe :
    let stimmt : AustrianLawLean.ArbVG.EuropaGruppe176.Beteiligung := ⟨3, 0, 0, 100, 60, 0, 100, 60, 0⟩
    let besitzt : AustrianLawLean.ArbVG.EuropaGruppe176.Beteiligung := ⟨3, 0, 0, 100, 0, 0, 100, 60, 0⟩
    let w (b : AustrianLawLean.ArbVG.EuropaGruppe176.Beteiligung) : AustrianLawLean.ArbVG.EuropaGruppe176.Bewerber := ⟨b, .nein, false, false⟩
    lag_sceBeherrscht stimmt .nein .nein false false = .ja ∧ lag_sceBeherrscht stimmt .nein .nein true false = .nein ∧
    lag_sceBeherrscht stimmt .nein .nein false true = .nein ∧
    lag_sceVorrang (w stimmt) (w besitzt) = some true ∧ lag_sceVorrang (w besitzt) (w stimmt) = some false ∧
    lag_sceInlandsregelVerdraengt true true false = true ∧ lag_sceInlandsregelVerdraengt true false true = true ∧
    lag_sceInlandsregelVerdraengt true false false = false ∧ lag_sceInlandsregelVerdraengt false true true = false ∧
    lag_sceBetroffen .ja true = .ja ∧ lag_sceBetroffen .nein true = .nein ∧
    lag_sceUnterrichtungGegenstand true false false = true ∧ lag_sceUnterrichtungGegenstand false true false = true ∧
    lag_sceUnterrichtungGegenstand false false true = true ∧ lag_sceUnterrichtungGegenstand false false false = false ∧
    lag_sceOrdnungsgemaess .ja .ja .nein = .nein ∧ lag_sceOrdnungsgemaess .offen .ja .ja = .offen ∧ lag_sceOrdnungsgemaess .ja .ja .ja = .ja := by decide +kernel

/-- Übernommene Regeln der §§ 377, 379, 381: Angaben, Kandidaten, Beschlüsse, Versammlung, Vorsitz. -/
theorem lag_sce_entsendung_faelle :
    lag_sceMitbestimmungsangabe true true false = true ∧ lag_sceMitbestimmungsangabe true false true = true ∧
    lag_sceMitbestimmungsangabe true false false = false ∧ lag_sceMitbestimmungsangabe false true true = false ∧
    lag_sceKandidat true false = true ∧ lag_sceKandidat false true = true ∧ lag_sceKandidat false false = false ∧
    lag_sceEntsendungsbeschluss 10 5 501 1000 = some true ∧ lag_sceEntsendungsbeschluss 10 4 501 1000 = some false ∧
    lag_sceVersammlungsMitglieder 7 2 = 9 ∧ lag_sceVorsitzGewaehlt 1 2 = true ∧ lag_sceVorsitzGewaehlt 2 1 = false := by decide +kernel

end AustrianLawLean.LAG.SceGeltung

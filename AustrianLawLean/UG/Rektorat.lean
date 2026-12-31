import AustrianLawLean.UG.Kollegialorgane

/-!
# Rektorat, Rektorswahl, Findungskommission, Vizerektorate (§§ 22 bis 24 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 22 (`NOR40237370`), § 23 (`NOR40269709`), § 23a (`NOR40232320`), § 23b (`NOR40232321`), § 24 (`NOR40109711`).

Zitate:
* **§ 22 UG:**
  * § 22 Abs 2 Satz 2: „Das Rektorat kann Entscheidungen anderer Organe mit Ausnahme der Beschlüsse des Universitätsrats zurückverweisen, wenn diese Entscheidungen nach Auffassung des Rektorats im Widerspruch zu Gesetzen und Verordnungen einschließlich der Satzung stehen.“
  * § 22 Abs 3 Satz 1: „Das Rektorat besteht aus der Rektorin oder dem Rektor und bis zu vier Vizerektorinnen oder Vizerektoren.“
  * § 22 Abs 3 Satz 3: „Ist gemäß dem Organisationsplan der Universität eine Medizinische Fakultät eingerichtet, so ist jedenfalls eine Vizerektorin oder ein Vizerektor für den medizinischen Bereich vorzusehen, wodurch sich abweichend vom ersten Satz die Anzahl der Mitglieder des Rektorats entsprechend erhöhen kann.“
  * § 22 Abs 5 Satz 1: „Das Rektorat entscheidet mit Stimmenmehrheit, sofern in der Geschäftsordnung nicht anderes bestimmt ist.“
  * § 22 Abs 5 Satz 2: „Bei Stimmengleichheit gibt die Stimme der Rektorin oder des Rektors den Ausschlag.“
  * § 22 Abs 6 Satz 3: „Entscheidungen in wirtschaftlichen Angelegenheiten sind jedenfalls von mindestens zwei Mitgliedern des Rektorats zu treffen.“
* **§ 23 UG:**
  * § 23 Abs 2 Satz 1: „Die Funktion der Rektorin oder des Rektors ist vom Universitätsrat nach Zustimmung des Senats, spätestens zehn Monate vor dem voraussichtlichen Freiwerden der Funktion bzw. innerhalb von zwei Monaten ab dem Zeitpunkt der Abberufung oder der Rücktrittserklärung, öffentlich auszuschreiben.“
  * § 23 Abs 2 Satz 2: „Zur Rektorin oder zum Rektor kann nur eine Person mit internationaler Erfahrung, Kenntnissen des österreichischen und europäischen Universitätssystems und der Fähigkeit zur organisatorischen und wirtschaftlichen Leitung einer Universität gewählt werden.“
  * § 23 Abs 3 Satz 1: „Die Rektorin oder der Rektor ist vom Universitätsrat aus einem Dreiervorschlag des Senats für eine Funktionsperiode von vier Jahren zu wählen.“
  * § 23 Abs 3 Satz 2: „Stehen dem Universitätsrat weniger als drei geeignete Kandidatinnen bzw. Kandidaten für seine Auswahlentscheidung zur Verfügung, kann der Universitätsrat eine Neuausschreibung vornehmen.“
  * § 23 Abs 3 Satz 3: „Die zweimalige unmittelbar aufeinanderfolgende Wiederwahl ist zulässig.“
  * § 23 Abs 5 Satz 1: „Die Rektorin oder der Rektor kann vom Universitätsrat wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung, wegen mangelnder gesundheitlicher Eignung oder wegen eines begründeten Vertrauensverlusts durch Bescheid von der Funktion abberufen werden.“
  * § 23 Abs 5 Satz 2: „Die Abberufung kann auf Antrag des Senats oder von Amts wegen durch den Universitätsrat erfolgen.“
  * § 23 Abs 5 Satz 3: „Im ersten Fall ist in beiden Organen jeweils die einfache Mehrheit aller Mitglieder erforderlich; im zweiten Fall bedarf der Beschluss im Universitätsrat der Zweidrittelmehrheit aller Mitglieder, der Senat ist anzuhören.“
  * § 23 Abs 5 Satz 4: „Mit der Wirksamkeit der Abberufung endet das Arbeitsverhältnis der Rektorin oder des Rektors zur Universität.“
* **§ 23a UG:**
  * § 23a Abs 1 Satz 1: „Zur Wahl der Rektorin oder des Rektors ist spätestens vier Wochen nach der Ausschreibung eine Findungskommission einzurichten.“
  * § 23a Abs 1 Satz 2: „Der Findungskommission gehören folgende fünf Mitglieder an:“
  * § 23a Abs 1 Z 1: „die oder der Vorsitzende des Universitätsrats sowie ein weiteres vom Universitätsrat zu bestellendes Mitglied des Universitätsrats,“
  * § 23a Abs 1 Z 2: „die oder der Vorsitzende des Senats sowie ein weiteres vom Senat zu bestellendes Mitglied des Senats,“
  * § 23a Abs 1 Z 3: „eine weitere Person, die von den Mitgliedern gemäß Z 1 und 2 als Mitglied einvernehmlich bestellt wird.“
  * § 23a Abs 1 Schlussteil Satz 1: „§ 20a Abs. 1 und 2 ist anzuwenden.“
  * § 23a Abs 1 Schlussteil Satz 3: „Einigen sich die Mitglieder gemäß Z 1 und 2 nicht innerhalb von zwei Wochen ab Einrichtung der Findungskommission auf das Mitglied gemäß Z 3, ist § 21 Abs. 7 sinngemäß anzuwenden.“
  * § 23a Abs 2 Z 3 Satz 1: „Erstellung eines Vorschlages für die Wahl der Rektorin oder des Rektors an den Senat innerhalb von längstens vier Monaten ab der Ausschreibung.“
  * § 23a Abs 2 Z 3 Satz 2: „Der Vorschlag hat die drei für die Besetzung der Funktion am besten geeigneten Kandidatinnen und Kandidaten zu enthalten; die Findungskommission ist berechtigt, auch Kandidatinnen und Kandidaten, die sich nicht beworben haben, mit deren Zustimmung in den Vorschlag aufzunehmen.“
  * § 23a Abs 5: „Die Findungskommission entscheidet mit Zweidrittelmehrheit.“
  * § 23a Abs 6 Satz 1: „Ist die Findungskommission im Sinne des Abs. 2 Z 3 säumig, hat der Universitätsrat innerhalb von vier Wochen die Ersatzvornahme vorzunehmen.“
* **§ 23b UG:**
  * § 23b Abs 1: „Gibt die amtierende Rektorin oder der amtierende Rektor rechtzeitig vor der Ausschreibung der Funktion ihr oder sein Interesse bekannt, die Funktion für eine zweite Funktionsperiode auszuüben, kann eine Wiederbestellung ohne Ausschreibung erfolgen, wenn der Senat und der Universitätsrat dies mit jeweils einfacher Mehrheit beschließen.“
  * § 23b Abs 2: „Gibt die amtierende Rektorin oder der amtierende Rektor rechtzeitig vor der Ausschreibung der Funktion ihr oder sein Interesse bekannt, diese Funktion für eine dritte Funktionsperiode auszuüben, kann eine Wiederbestellung ohne Ausschreibung erfolgen, wenn der Senat und der Universitätsrat jeweils mit Zweidrittelmehrheit zustimmen, wobei der Senat zuerst abzustimmen hat.“
* **§ 24 UG:**
  * § 24 Abs 2 Satz 1: „Die Vizerektorinnen und Vizerektoren sind vom Universitätsrat auf Vorschlag der Rektorin oder des Rektors und nach Anhörung des Senats für eine Funktionsperiode zu wählen, die jener der Rektorin oder des Rektors entspricht.“
  * § 24 Abs 3: „Scheidet die Rektorin oder der Rektor vor Ablauf der Funktionsperiode aus dem Amt aus oder ist zum Zeitpunkt des Ablaufes der Funktionsperiode noch keine neue Rektorin oder kein neuer Rektor gewählt, endet die Funktion der Vizerektorinnen und Vizerektoren mit dem Zeitpunkt des Amtsantritts der auf Vorschlag der neuen Rektorin oder des neuen Rektors gewählten Vizerektorinnen und Vizerektoren.“
  * § 24 Abs 4 Satz 1: „Eine Vizerektorin oder ein Vizerektor kann vom Universitätsrat wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung, wegen mangelnder gesundheitlicher Eignung oder wegen eines begründeten Vertrauensverlusts von der Funktion abberufen werden.“
  * § 24 Abs 4 Satz 3: „Die Abberufung bedarf der Zweidrittelmehrheit aller Mitglieder des Universitätsrats, der Senat ist anzuhören.“
  * § 24 Abs 4 Satz 4: „Mit der Wirksamkeit der Abberufung endet das Arbeitsverhältnis der Vizerektorin oder des Vizerektors zur Universität.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 23 Abs 2 und 3, § 23a und § 23b in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61, 62; § 23 Abs 2 und 3 wurden 2024 und 2025 nochmals geändert, die gerechneten Sätze sind nicht ältere Fassungen verglichen); die Ausschreibungs-, Findungs- und Wiederbestellungsfunktionen rechnen erst ab diesem Tag. Die übrigen Sätze sind ohne Tag gerechnet.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Gelesen sind Rechtssätze, nicht die Volltexte. 

* **VwGH 2011/10/0193** (23. Oktober 2012, idF BGBl I 2009/81): Der Vorschlag der Findungskommission bindet den Senat nicht (auch nicht bei Wiederbewerbung); der Dreiervorschlag des Senats bindet den Universitätsrat; der Senat hat ein Bewertungsermessen, das die Aufsicht nicht ersetzen darf. Zu den Ausschreibungsfolgen siehe `UG.Senat`.
* **VwGH 2008/10/0252** (9. September 2009, idF BGBl I 2007/87): Die Abberufung ist ein öffentlich-rechtlicher Akt durch Bescheid; mit ihr endet das Arbeitsverhältnis von Gesetzes wegen (`arbeitsverhaeltnisEndet`). Ein administrativer Instanzenzug zum Ministerium besteht nicht.
* **VwGH 2013/10/0258** (18. Februar 2015): Auch die Abberufung eines Vizerektorats erfolgt durch Bescheid.
* **VwGH 2010/11/0079** (17. Juni 2013): Dem Rektorat kommt die oberste Leitungsbefugnis (§ 22 Abs 2) zu; dessen Mitglieder sind verwaltungsstrafrechtlich verantwortlich (hier KA-AZG). Nicht gerechnet.
* **VwGH 2012/10/0104** (28. Oktober 2015): Verfahrensfragen zur Abberufung nach § 23 Abs 5. Nicht gerechnet.
* **OGH 9 ObA 30/17b**, RS0131922 (30. Jänner 2018): Die Beendigung von Arbeitsverhältnissen fällt in die Kompetenz der Rektorin oder des Rektors. In `UG.Zustaendigkeiten` nicht eigens geführt.
* **VwGH 2013/10/0258** (`ECLI:AT:VWGH:2015:2013100258.X01`): Ein begründeter Vertrauensverlust (§ 24 Abs 4) braucht objektive Gründe; auch schwere Störungen der Kommunikation mit anderen Organen zählen. Die Gründe sind hier Eingaben. Vor dem Bescheid ist rechtzeitig Parteiengehör zu geben (X03).
* **VfGH B574/08** (2011): Vor Abschluss des Arbeitsvertrags hat eine bloß gewählte Person die Rechtsstellung als Rektor nicht; die Aufhebung der Wahl ist kein Bescheid. Die Bestellung besteht aus Wahl und Vertrag.
* Weitere Treffer zu §§ 22, 23a, 23b, 24 sind nicht alle gelesen.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Die dritte Amtszeit ohne Ausschreibung braucht zwei Drittel in Senat und Universitätsrat (`uni_wiederbestellung`).**

## Annahmen

* Abberufungsgründe und Mehrheiten sind Eingaben; die Abberufung von Amts wegen braucht die Anhörung des Senats.
* Fristen am Wochenende: beide Lesarten, dazwischen offen. Die Frist von zehn Monaten vor dem Freiwerden ist rückwärts ohne Verschiebung gerechnet.

## Nicht modelliert

* @nicht-modelliert 20002128/p22/abs1: Zuständigkeiten des Rektorats; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p22/abs2/satz1: Unterstellung aller Einrichtungen (Organisation).
* @nicht-modelliert 20002128/p22/abs2/satz3: Information des Universitätsrats.
* @nicht-modelliert 20002128/p22/abs3/satz2: Anforderung an die Kompetenzen des Rektorats, unbestimmt.
* @nicht-modelliert 20002128/p22/abs3/satz4: Doppelfunktion kraft Gesetzes, ohne Voraussetzung.
* @nicht-modelliert 20002128/p22/abs3/satz5: Anmerkung zur Aufhebung.
* @nicht-modelliert 20002128/p22/abs4: Vorsitz und Sprecheramt.
* @nicht-modelliert 20002128/p22/abs6/satz1: Erlass der Geschäftsordnung mit Genehmigung.
* @nicht-modelliert 20002128/p22/abs6/satz2: Inhalt der Geschäftsordnung.
* @nicht-modelliert 20002128/p22/abs6/satz4: Vertretungsbefugnis in der Geschäftsordnung.
* @nicht-modelliert 20002128/p22/abs7: Weisungsfreiheit und Sorgfaltspflicht ohne eigene Rechtsfolge.
* @nicht-modelliert 20002128/p23/abs1: Aufgaben der Rektorin oder des Rektors; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p23/abs4: Vertrag und Zielvereinbarung schließt der Universitätsrat; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p23a/abs2/satz1: Einleitung.
* @nicht-modelliert 20002128/p23a/abs2/z1: Aufgabe der Kommission.
* @nicht-modelliert 20002128/p23a/abs2/z2: Aufgabe der Kommission.
* @nicht-modelliert 20002128/p23a/abs1/s1/satz2: Verweis auf die Unvereinbarkeit des § 21 Abs 4; gerechnet in `UG.Universitaetsrat.ausgeschlossenDurchVorfunktion`.
* @nicht-modelliert 20002128/p23a/abs3: Der Vorschlag bindet nicht; die Folge (schriftliche Begründung) rechnet `UG.Senat.abweichenVomFindungsvorschlag`.
* @nicht-modelliert 20002128/p23a/abs4: Diskriminierungsverbot nach B-GlBG (Verweis).
* @nicht-modelliert 20002128/p23a/abs6/satz2: Der Ersatzvorschlag bindet ebenso wenig.
* @nicht-modelliert 20002128/p24/abs1: Zahl und Ausmaß bestimmt die Rektorin oder der Rektor; Stellungnahme des Senats ohne Bindung.
* @nicht-modelliert 20002128/p24/abs4/satz2: Anregungsrecht der Rektorin oder des Rektors.
* @nicht-modelliert 20002128/p24/abs2/satz2: Zulässigkeit der Wiederwahl ohne Grenze.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 22–24 UG: Rektorat, Ausschreibung, Findungskommission, Wiederwahl, Abberufung | `uni_rektorswahl_fristen`, `uni_rektor_abberufung`, `uni_wiederbestellung`

set_option autoImplicit false

namespace AustrianLawLean.UG.Rektorat

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.UG.Kollegialorgane

/-- § 23 Abs 3 und § 23a, § 23b in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61, 62). -/
def ab : Datum := ⟨2021, 10, 1⟩

/-- § 22 Abs 3 Satz 1 bis 3: Das Rektorat besteht aus Rektorin oder Rektor und bis zu vier Vizerektorinnen oder Vizerektoren;
    mit Medizinischer Fakultät braucht es eine Vizerektorin oder einen Vizerektor für den medizinischen Bereich, wodurch ein
    fünfter Platz hinzukommen kann.
    * @key 20002128/p22/abs3/satz1
    * @key 20002128/p22/abs3/satz3 -/
def zusammensetzungZulaessig (vizerektoren : Nat) (medizinischeFakultaet medizinVizerektor : Bool) : Bool :=
  if medizinischeFakultaet then medizinVizerektor && decide (vizerektoren ≤ 5)
  else !medizinVizerektor && decide (vizerektoren ≤ 4)

/-- § 22 Abs 2 Satz 2: Das Rektorat kann Entscheidungen anderer Organe zurückverweisen, wenn sie nach seiner Auffassung
    gesetz- oder satzungswidrig sind, nicht aber Beschlüsse des Universitätsrats. Sonst sagt der Satz nichts.
    * @key 20002128/p22/abs2/satz2 -/
def zurueckverweisungMoeglich (beschlussUniversitaetsrat : Bool) (rechtswidrigNachAuffassung : Wertung) : Wertung :=
  if beschlussUniversitaetsrat then .nein else if rechtswidrigNachAuffassung == .ja then .ja else .offen

/-- § 22 Abs 5: Mehrheit der Stimmen, bei Gleichstand die der Rektorin oder des Rektors. Die Geschäftsordnung kann anderes
    bestimmen (dann offen).
    * @key 20002128/p22/abs5/satz1
    * @key 20002128/p22/abs5/satz2 -/
def rektoratBeschluss (geschaeftsordnungAbweichend : Bool) (ja nein : Nat) (rektorStimmtJa : Bool) : Wertung :=
  if geschaeftsordnungAbweichend then .offen
  else ofBool (decide (nein < ja) || (ja == nein && rektorStimmtJa))

/-- § 22 Abs 6 Satz 3: Wirtschaftliche Angelegenheiten entscheiden jedenfalls mindestens zwei Mitglieder.
    * @key 20002128/p22/abs6/satz3 -/
def wirtschaftsentscheidungZulaessig (mitwirkende : Nat) : Wertung := if decide (mitwirkende < 2) then .nein else .offen

/-- § 23 Abs 2 Satz 1: Ausschreibung spätestens zehn Monate vor dem voraussichtlichen Freiwerden. Rückwärts gerechnet, ohne
    Wochenendverschiebung (Lesart). `zustimmungSenat`: ohne Zustimmung des Senats keine Ausschreibung durch den
    Universitätsrat (siehe `UG.Senat.ausschreibungsZustimmung`).
    * @key 20002128/p23/abs2/satz1 -/
def ausschreibungRechtzeitig (ausschreibung freiwerden : Datum) : Wertung :=
  if !ab.le ausschreibung then .offen else ofBool ((ausschreibung.plusMonate 10).le freiwerden)

/-- § 23 Abs 2 Satz 1: nach Abberufung oder Rücktritt innerhalb von zwei Monaten.
    * @key 20002128/p23/abs2/satz1 -/
def ausschreibungNachAusscheidenRechtzeitig (erklaerung tag : Datum) : Wertung :=
  if !ab.le erklaerung || tag.lt erklaerung then .offen else rechtzeitigMitOderOhneVerschiebung (erklaerung.plusMonate 2) tag

/-- § 23 Abs 2 Satz 2: Nur wer internationale Erfahrung, Kenntnisse des österreichischen und europäischen Universitätssystems
    und die Fähigkeit zur organisatorischen und wirtschaftlichen Leitung hat, kann gewählt werden. Alle drei sind noch keine
    Wahl (`offen`).
    * @key 20002128/p23/abs2/satz2 -/
def waehlbar (internationaleErfahrung systemkenntnisse leitungsfaehigkeit : Wertung) : Wertung :=
  if internationaleErfahrung == .nein || systemkenntnisse == .nein || leitungsfaehigkeit == .nein then .nein else .offen

/-- § 23 Abs 3 Satz 1: Funktionsperiode vier Jahre. Ergebnis: letzter Tag ab Amtsantritt.
    * @key 20002128/p23/abs3/satz1 -/
def periodenEnde (antritt : Datum) : Datum := (antritt.plusJahre 4).vortag

/-- § 23 Abs 3 Satz 2: Mit weniger als drei geeigneten Personen kann der Universitätsrat neu ausschreiben.
    * @key 20002128/p23/abs3/satz2 -/
def neuausschreibungMoeglich (geeignete : Nat) : Wertung := if decide (geeignete < 3) then .ja else .offen

/-- § 23 Abs 3 Satz 3: Zwei unmittelbar aufeinanderfolgende Wiederwahlen sind zulässig. `vorherige`: die unmittelbar
    vorangegangenen Perioden dieser Person, ohne solche, die vor dem 1. Oktober 2021 abgeschlossen waren (§ 143 Abs 62). Für
    eine dritte Wiederwahl (dritte vorangegangene Periode) erlaubt der Satz nichts, verbietet sie aber auch nicht ausdrücklich:
    offen.
    * @key 20002128/p23/abs3/satz3 -/
def wiederwahlZulaessig (vorherige : Nat) : Wertung := if decide (vorherige ≤ 2) then .ja else .offen

/-- Wie die Abberufung der Rektorin oder des Rektors zustande kommt (§ 23 Abs 5 Satz 2 und 3). -/
inductive Abberufungsweg where
  /-- Auf Antrag des Senats: in beiden Organen einfache Mehrheit aller Mitglieder. -/
  | antragSenat (senatJa senatMitglieder : Nat)
  /-- Von Amts wegen: Zweidrittel aller Mitglieder des Universitätsrats, der Senat ist anzuhören. -/
  | vonAmtsWegen (senatAngehoert : Bool)
  deriving DecidableEq, Repr

/-- § 23 Abs 5 Satz 1 bis 3: Abberufung aus den vier Gründen mit Bescheid. Ohne Mehrheit ausgeschlossen; ohne Grund trägt der
    Satz nichts (`offen`).
    * @key 20002128/p23/abs5/satz1
    * @key 20002128/p23/abs5/satz2
    * @key 20002128/p23/abs5/satz3 -/
def rektorAbberufbar (g : Abberufungsgrund) (weg : Abberufungsweg) (uniratJa uniratMitglieder : Nat) : Wertung :=
  let mehrheit : Bool := match weg with
    | .antragSenat sj sm => mehrheitAller sj sm && mehrheitAller uniratJa uniratMitglieder
    | .vonAmtsWegen angehoert => angehoert && zweidrittelAller uniratJa uniratMitglieder
  if !mehrheit then .nein else if g.liegtVor == .ja then .ja else .offen

/-- § 23 Abs 5 Satz 4 und § 24 Abs 4 Satz 4: Mit Wirksamkeit der Abberufung endet das Arbeitsverhältnis.
    * @key 20002128/p23/abs5/satz4
    * @key 20002128/p24/abs4/satz4 -/
def arbeitsverhaeltnisEndet (wirksam tag : Datum) : Wertung := if wirksam.le tag then .ja else .offen

/-- § 23a Abs 1 Satz 1: Die Findungskommission ist spätestens vier Wochen nach der Ausschreibung einzurichten.
    * @key 20002128/p23a/abs1/satz1 -/
def findungskommissionRechtzeitig (ausschreibung tag : Datum) : Wertung :=
  if !ab.le ausschreibung || tag.lt ausschreibung then .offen else rechtzeitigMitOderOhneVerschiebung (ausschreibung.plusTage 28) tag

/-- § 23a Abs 1: fünf Mitglieder: Vorsitz des Universitätsrats und ein weiteres Mitglied, Vorsitz des Senats und ein weiteres
    Mitglied, eine Person, die diese vier einvernehmlich bestellen; § 20a Abs 1 und 2 gelten.
    * @key 20002128/p23a/abs1/satz2
    * @key 20002128/p23a/abs1/z1
    * @key 20002128/p23a/abs1/z2
    * @key 20002128/p23a/abs1/z3
    * @key 20002128/p23a/abs1/s1/satz1 -/
def findungskommissionRichtig (vomUniversitaetsrat vomSenat weitere frauen : Nat) : Bool :=
  vomUniversitaetsrat == 2 && vomSenat == 2 && weitere == 1
    && frauenanteilGewahrt false 5 frauen == .ja

/-- § 23a Abs 1 Schlussteil Satz 3: Einigen sich die vier nicht binnen zwei Wochen ab Einrichtung, gilt § 21 Abs 7 sinngemäß.
    * @key 20002128/p23a/abs1/s1/satz3 -/
def ersatzbestellungGreift (einrichtung einigung : Datum) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung (einrichtung.plusTage 14) einigung with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- § 23a Abs 2 Z 3 Satz 1: Vorschlag an den Senat längstens vier Monate ab Ausschreibung.
    * @key 20002128/p23a/abs2/z3/satz1 -/
def vorschlagRechtzeitig (ausschreibung tag : Datum) : Wertung :=
  if !ab.le ausschreibung || tag.lt ausschreibung then .offen else rechtzeitigMitOderOhneVerschiebung (ausschreibung.plusMonate 4) tag

/-- § 23a Abs 2 Z 3 Satz 2: Die drei am besten Geeigneten; wer sich nicht beworben hat, nur mit Zustimmung.
    * @key 20002128/p23a/abs2/z3/satz2 -/
def vorschlagspersonZulaessig (beworben zustimmung : Bool) : Wertung := if beworben || zustimmung then .offen else .nein

/-- § 23a Abs 5: Die Findungskommission entscheidet mit Zweidrittelmehrheit.
    * @key 20002128/p23a/abs5 -/
def findungsBeschluss (s : Stimmen) : Wertung := zweidrittelMehrheit s

/-- § 23a Abs 6 Satz 1: Ist die Kommission säumig, nimmt der Universitätsrat innerhalb von vier Wochen die Ersatzvornahme vor.
    Ergebnis: Ist der Tag noch in diesen vier Wochen, gerechnet ab dem Ablauf der vier Monate?
    * @key 20002128/p23a/abs6/satz1 -/
def ersatzvornahmeRechtzeitig (ablaufFindungsfrist tag : Datum) : Wertung :=
  if tag.lt ablaufFindungsfrist then .offen
  else rechtzeitigMitOderOhneVerschiebung (ablaufFindungsfrist.plusTage 28) tag

/-- § 23b: Wiederbestellung ohne Ausschreibung für die `periode` (zweite oder dritte). Rechtzeitige Interessenbekundung
    vorausgesetzt; zweite Periode: einfache Mehrheit in Senat und Universitätsrat; dritte: Zweidrittel in beiden, der Senat
    zuerst. `ja` heißt: ohne Ausschreibung zulässig, nicht geschuldet. Für andere Perioden sagt § 23b nichts.
    * @key 20002128/p23b/abs1
    * @key 20002128/p23b/abs2 -/
def wiederbestellungOhneAusschreibung (tag : Datum) (periode : Nat) (interesseRechtzeitig senatZuerst : Bool)
    (senat unirat : Stimmen) : Wertung :=
  if !ab.le tag then .offen
  else match periode with
    | 2 => if !interesseRechtzeitig then .offen else und (einfacheMehrheit senat) (einfacheMehrheit unirat)
    | 3 => if !interesseRechtzeitig then .offen
      else if !senatZuerst then .nein else und (zweidrittelMehrheit senat) (zweidrittelMehrheit unirat)
    | _ => .offen

/-- § 24 Abs 1 Satz 1: Die Rektorin oder der Rektor bestimmt Zahl und Ausmaß der Vizerektorinnen und Vizerektoren, der Senat
    nimmt Stellung. § 24 Abs 2: Gewählt werden sie vom Universitätsrat auf Vorschlag und nach Anhörung des Senats. `nein`, wenn
    ein Schritt fehlt.
    * @key 20002128/p24/abs2/satz1 -/
def vizewahlZulaessig (vorschlagRektor senatAngehoert waehltUniversitaetsrat : Bool) : Wertung :=
  if vorschlagRektor && senatAngehoert && waehltUniversitaetsrat then .offen else .nein

/-- § 24 Abs 3: Scheidet die Rektorin oder der Rektor vorzeitig aus oder ist beim Ablauf keine neue Person gewählt, endet die
    Funktion erst mit dem Amtsantritt der neuen Vizerektorinnen und Vizerektoren.
    * @key 20002128/p24/abs3 -/
def vizeFunktionBesteht (ausscheidenOderKeineNachwahl : Bool) (neueAmtsantritt : Option Datum) (tag : Datum) : Wertung :=
  if !ausscheidenOderKeineNachwahl then .offen
  else match neueAmtsantritt with
    | none => .ja
    | some a => ofBool (tag.lt a)

/-- § 24 Abs 4: Abberufung einer Vizerektorin oder eines Vizerektors: die vier Gründe, Zweidrittel aller Mitglieder des
    Universitätsrats, Anhörung des Senats. Die Anregung der Rektorin oder des Rektors ist nicht Voraussetzung.
    * @key 20002128/p24/abs4/satz1
    * @key 20002128/p24/abs4/satz3 -/
def vizeAbberufbar (g : Abberufungsgrund) (senatAngehoert : Bool) (uniratJa uniratMitglieder : Nat) : Wertung :=
  if !(senatAngehoert && zweidrittelAller uniratJa uniratMitglieder) then .nein else if g.liegtVor == .ja then .ja else .offen

/-- **Zusammensetzung und Beschlüsse.** -/
theorem uni_rektorat_zusammensetzung :
    zusammensetzungZulaessig 4 false false = true ∧ zusammensetzungZulaessig 5 false false = false ∧
    zusammensetzungZulaessig 5 true true = true ∧ zusammensetzungZulaessig 6 true true = false ∧
    zusammensetzungZulaessig 3 true false = false ∧ zusammensetzungZulaessig 3 false true = false ∧
    zurueckverweisungMoeglich true .ja = .nein ∧ zurueckverweisungMoeglich false .ja = .ja ∧
    zurueckverweisungMoeglich false .nein = .offen ∧ zurueckverweisungMoeglich false .offen = .offen ∧
    rektoratBeschluss false 3 2 false = .ja ∧ rektoratBeschluss false 2 2 true = .ja ∧ rektoratBeschluss false 2 2 false = .nein ∧
    rektoratBeschluss false 2 3 true = .nein ∧ rektoratBeschluss true 5 0 true = .offen ∧
    wirtschaftsentscheidungZulaessig 1 = .nein ∧ wirtschaftsentscheidungZulaessig 2 = .offen := by decide

/-- **Ausschreibung und Wahl der Rektorin oder des Rektors.** -/
theorem uni_rektorswahl_fristen :
    ausschreibungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = .ja ∧ ausschreibungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 12, 31⟩ = .nein ∧
    ausschreibungRechtzeitig ⟨2021, 9, 30⟩ ⟨2023, 1, 1⟩ = .offen ∧ ausschreibungRechtzeitig ⟨2021, 10, 1⟩ ⟨2022, 8, 1⟩ = .ja ∧
    ausschreibungNachAusscheidenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = .offen ∧
    ausschreibungNachAusscheidenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = .ja ∧
    ausschreibungNachAusscheidenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 5⟩ = .nein ∧
    ausschreibungNachAusscheidenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    ausschreibungNachAusscheidenRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    waehlbar .ja .ja .ja = .offen ∧ waehlbar .nein .ja .ja = .nein ∧ waehlbar .ja .nein .ja = .nein ∧ waehlbar .ja .ja .nein = .nein ∧
    periodenEnde ⟨2027, 10, 1⟩ = ⟨2031, 9, 30⟩ ∧ neuausschreibungMoeglich 2 = .ja ∧ neuausschreibungMoeglich 3 = .offen ∧
    wiederwahlZulaessig 0 = .ja ∧ wiederwahlZulaessig 2 = .ja ∧ wiederwahlZulaessig 3 = .offen := by decide +kernel

/-- **Abberufung:** in beiden Organen die Hälfte aller, oder zwei Drittel des Universitätsrats. -/
theorem uni_rektor_abberufung :
    rektorAbberufbar ⟨.ja, false, .nein, .nein⟩ (.antragSenat 10 18) 4 7 = .ja ∧
    rektorAbberufbar ⟨.ja, false, .nein, .nein⟩ (.antragSenat 9 18) 4 7 = .nein ∧
    rektorAbberufbar ⟨.ja, false, .nein, .nein⟩ (.antragSenat 10 18) 3 7 = .nein ∧
    rektorAbberufbar ⟨.nein, false, .nein, .nein⟩ (.antragSenat 18 18) 7 7 = .offen ∧
    rektorAbberufbar ⟨.nein, false, .nein, .ja⟩ (.vonAmtsWegen true) 5 7 = .ja ∧
    rektorAbberufbar ⟨.nein, false, .nein, .ja⟩ (.vonAmtsWegen true) 4 7 = .nein ∧
    rektorAbberufbar ⟨.nein, false, .nein, .ja⟩ (.vonAmtsWegen false) 7 7 = .nein ∧
    arbeitsverhaeltnisEndet ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ arbeitsverhaeltnisEndet ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide

/-- **Findungskommission.** -/
theorem uni_findungskommission :
    findungskommissionRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ = .ja ∧ findungskommissionRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ = .nein ∧
    findungskommissionRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧ findungskommissionRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    findungskommissionRichtig 2 2 1 2 = true ∧ findungskommissionRichtig 2 2 1 5 = true ∧ findungskommissionRichtig 2 2 1 1 = false ∧ findungskommissionRichtig 3 2 1 2 = false ∧
    findungskommissionRichtig 2 3 1 2 = false ∧ findungskommissionRichtig 2 2 2 2 = false ∧
    ersatzbestellungGreift ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .nein ∧ ersatzbestellungGreift ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .ja ∧
    ersatzbestellungGreift ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = .offen ∧
    vorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ vorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧
    vorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧ vorschlagRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    vorschlagspersonZulaessig false false = .nein ∧ vorschlagspersonZulaessig false true = .offen ∧
    vorschlagspersonZulaessig true false = .offen ∧ findungsBeschluss ⟨4, 1, 0⟩ = .ja ∧ findungsBeschluss ⟨3, 2, 0⟩ = .nein ∧
    ersatzvornahmeRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 29⟩ = .ja ∧ ersatzvornahmeRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 30⟩ = .nein ∧
    ersatzvornahmeRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ = .offen := by decide +kernel

/-- **Wiederbestellung ohne Ausschreibung:** die dritte Periode braucht zwei Drittel. -/
theorem uni_wiederbestellung :
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 2 true false ⟨10, 8, 0⟩ ⟨4, 3, 0⟩ = .ja ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 3 true true ⟨10, 8, 0⟩ ⟨4, 3, 0⟩ = .nein ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 3 true true ⟨12, 6, 0⟩ ⟨5, 2, 0⟩ = .ja ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 3 true false ⟨12, 6, 0⟩ ⟨5, 2, 0⟩ = .nein ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 3 true true ⟨12, 6, 0⟩ ⟨4, 3, 0⟩ = .nein ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 2 false true ⟨18, 0, 0⟩ ⟨7, 0, 0⟩ = .offen ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 3 false true ⟨18, 0, 0⟩ ⟨7, 0, 0⟩ = .offen ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 4 true true ⟨18, 0, 0⟩ ⟨7, 0, 0⟩ = .offen ∧
    wiederbestellungOhneAusschreibung ⟨2027, 1, 1⟩ 2 true false ⟨8, 10, 0⟩ ⟨7, 0, 0⟩ = .nein ∧
    wiederbestellungOhneAusschreibung ⟨2021, 9, 30⟩ 2 true false ⟨18, 0, 0⟩ ⟨7, 0, 0⟩ = .offen ∧
    wiederbestellungOhneAusschreibung ⟨2021, 10, 1⟩ 2 true false ⟨18, 0, 0⟩ ⟨7, 0, 0⟩ = .ja := by decide +kernel

/-- **Vizerektorinnen und Vizerektoren.** -/
theorem uni_vizerektorat :
    vizewahlZulaessig true true true = .offen ∧ vizewahlZulaessig false true true = .nein ∧
    vizewahlZulaessig true false true = .nein ∧ vizewahlZulaessig true true false = .nein ∧
    vizeFunktionBesteht false none ⟨2027, 1, 1⟩ = .offen ∧ vizeFunktionBesteht true none ⟨2027, 1, 1⟩ = .ja ∧
    vizeFunktionBesteht true (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = .ja ∧ vizeFunktionBesteht true (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .nein ∧
    vizeAbberufbar ⟨.ja, false, .nein, .nein⟩ true 5 7 = .ja ∧ vizeAbberufbar ⟨.ja, false, .nein, .nein⟩ true 4 7 = .nein ∧
    vizeAbberufbar ⟨.ja, false, .nein, .nein⟩ false 7 7 = .nein ∧ vizeAbberufbar ⟨.nein, false, .nein, .nein⟩ true 7 7 = .offen := by decide +kernel

end AustrianLawLean.UG.Rektorat
